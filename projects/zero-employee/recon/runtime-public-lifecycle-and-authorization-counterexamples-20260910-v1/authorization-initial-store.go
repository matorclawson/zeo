package authorization

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"sort"
	"strings"
)

// Store persists EffectAuthorization grants, RevocationRecords, and the
// per-AttemptID OwnershipRecord chains that implement Boundary 2's
// controller protocol (see controller.go). Layout mirrors
// organization.Store's own directory discipline -- one exclusive file per
// identity, never overwritten:
//
//	<Root>/grants/<AuthorizationID>.json
//	<Root>/revocations/<AuthorizationID>.json
//	<Root>/attempts/<AttemptID>/<NNNN>-<RecordID>.json   (ownership chain, append-only)
//	<Root>/attempts/<AttemptID>/.attempt.lock             (per-attempt flock)
type Store struct{ Root string }

func recordID(data []byte) string {
	sum := sha256.Sum256(data)
	return "attrec_" + hex.EncodeToString(sum[:8])
}

func canonical(v any) ([]byte, error) {
	data, err := json.MarshalIndent(v, "", "  ")
	if err != nil {
		return nil, err
	}
	return append(data, '\n'), nil
}

// writeExclusive is the same atomic-write idiom already proven at
// internal/organization/organization.go:506-514 and
// internal/nativecourier/guard.go: create-or-fail, never truncate, never
// overwrite. Reused unchanged rather than reinvented.
func writeExclusive(path string, data []byte) error {
	f, err := os.OpenFile(path, os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0o600)
	if err != nil {
		return err
	}
	defer f.Close()
	_, err = f.Write(data)
	return err
}

// Mint persists a new EffectAuthorization. Grants are write-once: a second
// Mint for the same AuthorizationID is refused (os.ErrExist), never
// overwritten -- immutability once minted is this whole contract's point
// (types.go). Validate() runs here so an invalid grant can never reach
// disk regardless of caller discipline.
func (s Store) Mint(auth EffectAuthorization) error {
	if err := auth.Validate(); err != nil {
		return err
	}
	dir := filepath.Join(s.Root, "grants")
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return err
	}
	data, err := canonical(auth)
	if err != nil {
		return err
	}
	return writeExclusive(filepath.Join(dir, auth.AuthorizationID+".json"), data)
}

// LoadAuthorization reads a minted grant. ok=false (not an error) means
// no grant with this id has ever been minted -- distinct from a real read
// failure, matching operator.Store's own not-found-vs-error separation.
func (s Store) LoadAuthorization(id string) (EffectAuthorization, bool, error) {
	data, err := os.ReadFile(filepath.Join(s.Root, "grants", id+".json"))
	if errors.Is(err, os.ErrNotExist) {
		return EffectAuthorization{}, false, nil
	}
	if err != nil {
		return EffectAuthorization{}, false, err
	}
	var auth EffectAuthorization
	if err := json.Unmarshal(data, &auth); err != nil {
		return EffectAuthorization{}, false, err
	}
	return auth, true, nil
}

// Revoke persists a RevocationRecord. Append-only, first-recorded-wins: a
// second Revoke for an already-revoked AuthorizationID is refused
// (os.ErrExist) rather than overwriting the first record's RevokedAt /
// RevokedBy / Reason -- the FIRST revocation is the one that actually
// stopped future use, and a later call must not rewrite that history.
func (s Store) Revoke(rec RevocationRecord) error {
	if rec.AuthorizationID == "" || rec.RevokedAt.IsZero() || rec.RevokedBy == "" {
		return errors.New("authorization.invalid_revocation")
	}
	dir := filepath.Join(s.Root, "revocations")
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return err
	}
	data, err := canonical(rec)
	if err != nil {
		return err
	}
	return writeExclusive(filepath.Join(dir, rec.AuthorizationID+".json"), data)
}

// LoadRevocation implements RevocationLister (resolve.go).
func (s Store) LoadRevocation(authorizationID string) (RevocationRecord, bool, error) {
	data, err := os.ReadFile(filepath.Join(s.Root, "revocations", authorizationID+".json"))
	if errors.Is(err, os.ErrNotExist) {
		return RevocationRecord{}, false, nil
	}
	if err != nil {
		return RevocationRecord{}, false, err
	}
	var rec RevocationRecord
	if err := json.Unmarshal(data, &rec); err != nil {
		return RevocationRecord{}, false, err
	}
	return rec, true, nil
}

func (s Store) attemptDir(attemptID string) string {
	return filepath.Join(s.Root, "attempts", attemptID)
}

// withAttemptLock serializes all ownership-chain mutation for ONE
// AttemptID -- deliberately scoped per-attempt, unlike
// organization.Store's single global withBindingLock keyed by the whole
// project+seat space (organization.go:436-451). Attempts are independent
// fencing domains by construction, so a global lock here would serialize
// unrelated work for no correctness benefit; organization.Cutover's lock is
// global because a project+seat binding IS the one shared resource being
// fenced. Same primitive (lockFile/unlockFile, a real flock(2) advisory
// lock -- see lock_unix.go/lock_other.go, copied in shape from
// organization/filelock_unix.go and operator/lock_unix.go, each of which
// already keeps its own unexported copy rather than sharing one), scoped to
// match the actual shared resource here.
func (s Store) withAttemptLock(attemptID string, fn func() error) error {
	if attemptID == "" {
		return errors.New("authorization.missing_attempt_id")
	}
	dir := s.attemptDir(attemptID)
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return err
	}
	lockPath := filepath.Join(dir, ".attempt.lock")
	lock, err := os.OpenFile(lockPath, os.O_CREATE|os.O_RDWR, 0o600)
	if err != nil {
		return err
	}
	defer lock.Close()
	if err := lockFile(lock); err != nil {
		return err
	}
	defer unlockFile(lock)
	return fn()
}

// chain reads every OwnershipRecord for an AttemptID in append order.
// Filenames carry a zero-padded monotonic sequence prefix precisely so this
// read never depends on filesystem directory-entry order (unspecified by
// POSIX) -- sorting by name equals append order because of that prefix.
func (s Store) chain(attemptID string) ([]OwnershipRecord, error) {
	entries, err := os.ReadDir(s.attemptDir(attemptID))
	if errors.Is(err, os.ErrNotExist) {
		return nil, nil
	}
	if err != nil {
		return nil, err
	}
	names := make([]string, 0, len(entries))
	for _, e := range entries {
		if e.IsDir() || !strings.HasSuffix(e.Name(), ".json") {
			continue
		}
		names = append(names, e.Name())
	}
	sort.Strings(names)
	records := make([]OwnershipRecord, 0, len(names))
	for _, name := range names {
		data, err := os.ReadFile(filepath.Join(s.attemptDir(attemptID), name))
		if err != nil {
			return nil, err
		}
		var rec OwnershipRecord
		if err := json.Unmarshal(data, &rec); err != nil {
			return nil, err
		}
		records = append(records, rec)
	}
	return records, nil
}

// head returns the most recently appended OwnershipRecord for an
// AttemptID, or ok=false if the chain is empty (no claim yet). Callers of
// head/chain in controller.go always hold withAttemptLock -- this method
// itself does not lock, matching organization.Status's own
// called-while-locked convention inside Cutover.
func (s Store) head(attemptID string) (OwnershipRecord, bool, error) {
	records, err := s.chain(attemptID)
	if err != nil {
		return OwnershipRecord{}, false, err
	}
	if len(records) == 0 {
		return OwnershipRecord{}, false, nil
	}
	return records[len(records)-1], true, nil
}

// Head exposes the current OwnershipRecord for an AttemptID read-only, for
// callers and tests that need to observe state without mutating it. Takes
// its own lock (unlike the unexported head) since an external caller is
// not assumed to already hold one.
func (s Store) Head(attemptID string) (OwnershipRecord, bool, error) {
	var rec OwnershipRecord
	var ok bool
	err := s.withAttemptLock(attemptID, func() error {
		var innerErr error
		rec, ok, innerErr = s.head(attemptID)
		return innerErr
	})
	return rec, ok, err
}

// appendRecord writes the next OwnershipRecord under the given zero-padded
// sequence number, exclusively -- a collision (two records computed for the
// same sequence slot) fails loudly (os.ErrExist) rather than overwriting,
// the same writeExclusive discipline organization.go and guard.go already
// use for exactly this reason.
func (s Store) appendRecord(attemptID string, seq int, rec OwnershipRecord) error {
	data, err := canonical(rec)
	if err != nil {
		return err
	}
	name := fmt.Sprintf("%04d-%s.json", seq, rec.RecordID)
	return writeExclusive(filepath.Join(s.attemptDir(attemptID), name), data)
}
