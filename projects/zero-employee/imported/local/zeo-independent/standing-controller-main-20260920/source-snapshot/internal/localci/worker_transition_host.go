package localci

import (
	"bytes"
	"context"
	"errors"
	"os"
	"path/filepath"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

// replaceOwnerBlob atomically REWRITES an existing owner record in place
// (temp + rename + directory sync). It never deletes the record and refuses
// to create one: rewriting is only legal over a proven-ours claim, creation
// stays Claim's exclusive-create job.
func replaceOwnerBlob(path string, b []byte) error {
	if len(b) > maxSourceBytes || seatprofile.ValidatePrivateDirectory(filepath.Dir(path)) != nil {
		return errors.New("ci.blob_unsafe")
	}
	if _, err := os.Lstat(path); err != nil {
		return errors.New("ci.worker_owner_unreadable")
	}
	f, err := os.CreateTemp(filepath.Dir(path), ".ci-owner-*")
	if err != nil {
		return err
	}
	defer os.Remove(f.Name())
	if _, err := f.Write(b); err != nil {
		f.Close()
		return err
	}
	if err := f.Sync(); err != nil {
		f.Close()
		return err
	}
	if err := f.Close(); err != nil {
		return err
	}
	if err := os.Rename(f.Name(), path); err != nil {
		return err
	}
	dir, err := os.Open(filepath.Dir(path))
	if err != nil {
		return err
	}
	defer dir.Close()
	return dir.Sync()
}

// OwnershipCertain reports whether the durable owner record is EXACTLY this
// worker's own claim. An unreadable or mismatching record is UNCERTAIN or
// FOREIGN — never an error to be retried into, and never touched.
func (b *hostWorker) OwnershipCertain(context.Context) (bool, error) {
	var old workerOwner
	if err := read(b.ownerPath(), &old); err != nil {
		return false, nil
	}
	return old == b.owner(), nil
}

// TransitionPreflight proves the installed guest inputs before any fence. A
// policy-only swap cannot migrate labels or executable inputs; refuse rather
// than stop the worker and discover that gap after rewriting its owner.
func (b *hostWorker) TransitionPreflight(ctx context.Context) error {
	if b.next == nil {
		return errors.New("ci.worker_transition_target_missing")
	}
	n := *b.next
	if err := n.validate(); err != nil {
		return err
	}
	if n.AgentID != b.p.AgentID || n.URL != b.p.URL || n.Storage != b.p.Storage || n.SocketDirectory != b.p.SocketDirectory || n.GuestRoot != b.p.GuestRoot {
		return errors.New("ci.worker_transition_unbounded")
	}
	from := b.transitionSource()
	if n.Labels != from.Labels || n.EnvironmentSHA256 != from.EnvironmentSHA256 || n.AgentSHA256 != from.AgentSHA256 || n.ServiceSHA256 != from.ServiceSHA256 || n.FirewallSHA256 != from.FirewallSHA256 {
		return b.preflightLabelMigration(ctx)
	}
	if !workerLabelMigrationBounded(from, n) {
		return errors.New("ci.worker_transition_unbounded")
	}
	return b.verifyWorkerInputs(ctx)
}

// ReplaceProfile performs the bounded v(N) -> v(N+1) swap while the caller
// (WorkerAdmission.Transition) has already fenced scheduling, proven our
// exact claim and proven set-wide quiescence. The venue identity is pinned:
// only the admission set and exact labels/environment pin may change. The owner record is
// atomically REWRITTEN to the incoming policy digest — the one global claim
// continues, it is never deleted or duplicated. Idempotent: re-running after
// a crash rewrites the same bytes and reinstalls the same immutable policy.
func (b *hostWorker) ReplaceProfile(ctx context.Context) error {
	if b.next == nil {
		return errors.New("ci.worker_transition_target_missing")
	}
	n := *b.next
	if err := n.validate(); err != nil {
		return err
	}
	if n.AgentID != b.p.AgentID || n.URL != b.p.URL || n.Storage != b.p.Storage || n.SocketDirectory != b.p.SocketDirectory || n.GuestRoot != b.p.GuestRoot {
		return errors.New("ci.worker_transition_unbounded")
	}
	certain, err := b.OwnershipCertain(ctx)
	incoming := workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(n)}
	if err != nil || !certain {
		return errors.New("ci.worker_foreign_ownership")
	}
	if b.migrateLabels {
		if err := b.migrateEnvironment(ctx); err != nil {
			return err
		}
	}
	if err := b.s.InstallWorker(n); err != nil {
		return err
	}
	raw := mustWorkerJSON(incoming)
	var current workerOwner
	if err := read(b.ownerPath(), &current); err != nil {
		return errors.New("ci.worker_owner_unreadable")
	}
	if current != b.owner() && current != incoming {
		return errors.New("ci.worker_foreign_ownership")
	}
	if current != incoming {
		if err := replaceOwnerBlob(b.ownerPath(), raw); err != nil {
			return err
		}
	} else if existing, err := readBlob(b.ownerPath(), maxSourceBytes); err != nil || !bytes.Equal(existing, raw) {
		// Same logical owner but different bytes would be an ambiguous
		// record; refuse rather than normalize someone else's write.
		if err == nil {
			err = errors.New("ci.worker_owner_unreadable")
		}
		return err
	}
	// From here the incoming policy IS the profile: the exact incoming
	// revalidation (Check) that Transition runs next grades v(N+1).
	b.p = n
	return nil
}

// transitionAlreadySwapped is the interrupted-transition recovery predicate:
// the durable owner record already names the incoming policy, so a crash
// landed between the owner rewrite and completion and the re-run must
// continue UNDER the incoming policy rather than refuse it as foreign.
func transitionAlreadySwapped(ownerPath, root string, next WorkerPolicy) bool {
	var old workerOwner
	return read(ownerPath, &old) == nil && old == workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: root, PolicyDigest: Digest(next)}
}

// TransitionWorker replaces worker plan `id` with already-installed plan
// `nextID` under the full SOW43 invariant set enforced by
// WorkerAdmission.Transition. Recovery: if the durable owner record already
// names the incoming policy (a crash landed between the owner rewrite and
// completion), the transition re-runs UNDER the incoming policy — same one
// claim, idempotent completion, no new admission.
func (s Store) TransitionWorker(ctx context.Context, id, nextID string) error {
	return s.transitionWorker(ctx, id, nextID, false)
}

// TransitionWorkerLabels explicitly opts into the bounded guest label migration.
func (s Store) TransitionWorkerLabels(ctx context.Context, id, nextID string) error {
	return s.transitionWorker(ctx, id, nextID, true)
}
func (s Store) transitionWorker(ctx context.Context, id, nextID string, migrate bool) error {
	if id == nextID {
		return errors.New("ci.worker_transition_target_invalid")
	}
	next, err := s.WorkerPolicy(nextID)
	if err != nil {
		return err
	}
	current, err := s.workerBackend(id)
	if err != nil {
		return err
	}
	defer func() { current.token = "" }()
	current.next = &next
	original := current.p
	current.previous = &original
	current.migrateLabels = migrate
	if transitionAlreadySwapped(current.ownerPath(), s.Root, next) {
		recovered, err := s.workerBackend(nextID)
		if err != nil {
			return err
		}
		defer func() { recovered.token = "" }()
		recovered.next = &next
		recovered.previous = &original
		recovered.migrateLabels = migrate
		return (WorkerAdmission{Backend: recovered, Interval: time.Second}).Transition(ctx)
	}
	return (WorkerAdmission{Backend: current, Interval: time.Second}).Transition(ctx)
}
