package authorization

import (
	"errors"
	"fmt"
	"strings"
	"time"
)

// This file implements Boundary 2's bounded controller protocol: durable,
// atomic ownership and state transitions for one AttemptID, modeled
// directly on organization.Store.Cutover's own already-proven mechanism
// (internal/organization/organization.go:204-263) -- a real flock-based
// mutex held for the whole read-check-write sequence (withAttemptLock,
// store.go, mirroring withBindingLock), a fencing check against the prior
// head (mirroring SupersedesEventID/LeaseEpoch), an exclusive append
// (mirroring bindLocked's writeExclusive), and a post-write readback that
// PROVES exclusivity rather than trusting the write's own success
// (mirroring Cutover's own after-Status() recount). No generic distributed
// lease system anywhere in this file, and no elapsed-time-based proof --
// every transition below compares only AttemptID (implicit: the chain
// being mutated), ExecutorGeneration, and the CURRENT persisted State.

// Claim performs Boundary 1 resolution (ResolveAuthority) and, only if that
// succeeds, appends the first OwnershipRecord (CLAIMED) for a brand-new
// AttemptID. Claim is first-claim-wins under the per-attempt lock: if a
// chain already exists for this AttemptID -- whether from a genuine
// concurrent claim race or a caller mistakenly reusing an AttemptID -- this
// call refuses with ErrFenceLost rather than silently joining or
// overwriting it. A caller that lost the race must reconcile (start a new
// AttemptID, or read the existing Head and follow it), never retry the same
// call expecting a different outcome.
func (s Store) Claim(auth EffectAuthorization, deps AuthorityDeps, attemptID string, generation uint64, now time.Time) (AttemptClaim, error) {
	var result AttemptClaim
	err := s.withAttemptLock(attemptID, func() error {
		if err := ResolveAuthority(auth, deps, now); err != nil {
			return err
		}
		if _, exists, err := s.head(attemptID); err != nil {
			return err
		} else if exists {
			return ErrFenceLost
		}
		rec := OwnershipRecord{
			SchemaVersion:      SchemaVersion,
			AttemptID:          attemptID,
			AuthorizationID:    auth.AuthorizationID,
			ExecutorGeneration: generation,
			State:              StateClaimed,
			RecordedAt:         now.UTC(),
		}
		rec.RecordID = recordID([]byte(strings.Join([]string{attemptID, auth.AuthorizationID, fmt.Sprint(generation), string(StateClaimed)}, ":")))
		if err := s.appendRecord(attemptID, 0, rec); err != nil {
			return err
		}
		head, ok, err := s.head(attemptID)
		if err != nil {
			return err
		}
		if !ok || head.RecordID != rec.RecordID || head.State != StateClaimed {
			return errors.New("authorization.claim_exclusivity_unproven")
		}
		result = AttemptClaim{AttemptID: attemptID, AuthorizationID: auth.AuthorizationID, ExecutorGeneration: generation, State: StateClaimed, ClaimedAt: rec.RecordedAt}
		return nil
	})
	return result, err
}

// StartExecution implements Boundary 2's atomic CLAIMED -> EXECUTION_STARTED
// transition: it compares, under the SAME lock as the read, the caller's
// ExecutorGeneration against the CURRENT persisted head state and
// generation. Ownership transfer (a DIFFERENT generation taking over) is
// legal ONLY through the explicit TransferOwnership call below, and only
// while the head is still CLAIMED -- StartExecution itself never adopts
// ownership on a mismatched generation.
//
//   - Old executor wins START first (reaches EXECUTION_STARTED before any
//     transfer): a later StartExecution from a different generation returns
//     ErrFenceLost -- the successor must reconcile, never silently retry.
//   - Successor wins ownership first (via TransferOwnership, while still
//     CLAIMED): the old generation's own StartExecution call now sees a
//     mismatched generation on a still-CLAIMED head and is refused with
//     ErrFenceLost -- it cannot start.
//   - Same generation calling twice while already EXECUTION_STARTED gets
//     ErrAlreadyStarted -- an idempotent detection, not a race, safe to
//     treat as a resume signal.
//
// Every effect adapter using this package must call StartExecution and
// confirm it returned nil error IMMEDIATELY before its own effect call --
// a standalone check performed earlier, with the actual effect issued
// later and unfenced, provides none of this guarantee (Boundary 2, named
// as the shape of most defects this fleet has already fixed).
//
// The authorization's own liveness (expiry + revocation) is re-checked
// HERE, not only at Claim -- Master's semantic correction that SOW-33's
// "new claims only" wording must not narrow the expiry check.
func (s Store) StartExecution(attemptID string, generation uint64, deps AuthorityDeps, executionEvidenceRef string, now time.Time) (TransitionReceipt, error) {
	var result TransitionReceipt
	err := s.withAttemptLock(attemptID, func() error {
		head, ok, err := s.head(attemptID)
		if err != nil {
			return err
		}
		if !ok {
			return ErrOwnershipNotClaimed
		}
		switch {
		case head.State == StateClaimed && head.ExecutorGeneration == generation:
			// normal path: continue below.
		case head.State == StateExecutionStarted && head.ExecutorGeneration == generation:
			return ErrAlreadyStarted
		default:
			// Covers: CLAIMED-but-different-generation (must TransferOwnership
			// first, never silently adopted here), EXECUTION_STARTED-by-a-
			// different-generation (old generation cannot start), and any
			// terminal state (RESULT_KNOWN / UNKNOWN_RECONCILIATION) -- no
			// further START is ever legal from those.
			return ErrFenceLost
		}
		auth, exists, err := s.LoadAuthorization(head.AuthorizationID)
		if err != nil {
			return err
		}
		if !exists {
			return ErrUnavailableAuthority
		}
		if err := CheckLive(auth, deps.Revocations, now); err != nil {
			return err
		}
		next := OwnershipRecord{
			SchemaVersion:        SchemaVersion,
			AttemptID:            attemptID,
			AuthorizationID:      head.AuthorizationID,
			ExecutorGeneration:   generation,
			State:                StateExecutionStarted,
			SupersedesRecordID:   head.RecordID,
			ExecutionEvidenceRef: executionEvidenceRef,
			RecordedAt:           now.UTC(),
		}
		next.RecordID = recordID([]byte(strings.Join([]string{attemptID, head.RecordID, fmt.Sprint(generation), string(StateExecutionStarted)}, ":")))
		return s.appendAndVerify(attemptID, head.RecordID, next, StateExecutionStarted, &result)
	})
	return result, err
}

// TransferOwnership reassigns ownership of an AttemptID to a new
// ExecutorGeneration -- permitted ONLY while the head is still CLAIMED,
// under the same atomic serialization as every other transition here. Once
// StartExecution has moved the head past CLAIMED, transfer is refused
// (ErrOwnershipNotClaimed): ownership is fixed the instant execution
// starts, matching Boundary 2's "ownership transfer is permitted only
// while still CLAIMED."
func (s Store) TransferOwnership(attemptID string, fromGeneration, toGeneration uint64, now time.Time) (TransitionReceipt, error) {
	var result TransitionReceipt
	err := s.withAttemptLock(attemptID, func() error {
		head, ok, err := s.head(attemptID)
		if err != nil {
			return err
		}
		if !ok || head.State != StateClaimed {
			return ErrOwnershipNotClaimed
		}
		if head.ExecutorGeneration != fromGeneration {
			// The caller's belief about who currently holds the claim is
			// already stale -- refuse rather than transferring away from
			// whichever generation actually holds it.
			return ErrFenceLost
		}
		next := OwnershipRecord{
			SchemaVersion:      SchemaVersion,
			AttemptID:          attemptID,
			AuthorizationID:    head.AuthorizationID,
			ExecutorGeneration: toGeneration,
			State:              StateClaimed,
			SupersedesRecordID: head.RecordID,
			RecordedAt:         now.UTC(),
		}
		next.RecordID = recordID([]byte(strings.Join([]string{attemptID, head.RecordID, fmt.Sprint(toGeneration), "TRANSFER"}, ":")))
		return s.appendAndVerify(attemptID, head.RecordID, next, StateClaimed, &result)
	})
	return result, err
}

// RecordResult appends the terminal RESULT_KNOWN record once independent
// evidence of the effect's outcome exists. Only the generation currently
// holding EXECUTION_STARTED may record a result -- a mismatched generation
// is refused (ErrFenceLost), never silently accepted, because accepting it
// would let a reconciling successor overwrite the true outcome of the
// generation that actually ran the effect.
func (s Store) RecordResult(attemptID string, generation uint64, outcome Outcome, evidenceRef string, now time.Time) (TransitionReceipt, error) {
	if !validOutcome(outcome) {
		return TransitionReceipt{}, errors.New("authorization.unknown_outcome")
	}
	var result TransitionReceipt
	err := s.withAttemptLock(attemptID, func() error {
		head, ok, err := s.head(attemptID)
		if err != nil {
			return err
		}
		if !ok || head.State != StateExecutionStarted || head.ExecutorGeneration != generation {
			return ErrFenceLost
		}
		next := OwnershipRecord{
			SchemaVersion:        SchemaVersion,
			AttemptID:            attemptID,
			AuthorizationID:      head.AuthorizationID,
			ExecutorGeneration:   generation,
			State:                StateResultKnown,
			SupersedesRecordID:   head.RecordID,
			ExecutionEvidenceRef: evidenceRef,
			Outcome:              outcome,
			RecordedAt:           now.UTC(),
		}
		next.RecordID = recordID([]byte(strings.Join([]string{attemptID, head.RecordID, string(outcome)}, ":")))
		return s.appendAndVerify(attemptID, head.RecordID, next, StateResultKnown, &result)
	})
	return result, err
}

// MarkUnknownReconciliation parks an attempt in UNKNOWN_RECONCILIATION --
// the state for exactly the crash-after-START-before-the-call case: start
// intent was durably recorded, but the effect call's own outcome could not
// be observed. Master, verbatim: "once start intent exists, never
// auto-transfer the right to perform that effect on timeout or presumed
// death. It may have happened." This function does not decide what
// happened; it records that the question is open and blocks every further
// transition except the explicit, evidenced ReconcileKnownOutcome below.
// There is deliberately no elapsed-time parameter anywhere in this call.
func (s Store) MarkUnknownReconciliation(attemptID string, now time.Time) (TransitionReceipt, error) {
	var result TransitionReceipt
	err := s.withAttemptLock(attemptID, func() error {
		head, ok, err := s.head(attemptID)
		if err != nil {
			return err
		}
		if !ok || head.State != StateExecutionStarted {
			return ErrFenceLost
		}
		next := OwnershipRecord{
			SchemaVersion:      SchemaVersion,
			AttemptID:          attemptID,
			AuthorizationID:    head.AuthorizationID,
			ExecutorGeneration: head.ExecutorGeneration,
			State:              StateUnknownReconciliation,
			SupersedesRecordID: head.RecordID,
			RecordedAt:         now.UTC(),
		}
		next.RecordID = recordID([]byte(strings.Join([]string{attemptID, head.RecordID, "UNKNOWN"}, ":")))
		return s.appendAndVerify(attemptID, head.RecordID, next, StateUnknownReconciliation, &result)
	})
	return result, err
}

// ReconcileKnownOutcome is the ONLY exit from UNKNOWN_RECONCILIATION. It
// requires an explicit, independently-sourced outcome plus its evidence
// reference -- there is no "assume failure," no "assume success," and no
// elapsed-time parameter anywhere in this signature. Calling this is a
// deliberate act by whatever mechanism actually established ground truth
// (destination-side fencing or idempotency where the real adapter supports
// it and it has been tested, or an operator/Master ruling) -- never this
// package's own inference from a timeout.
func (s Store) ReconcileKnownOutcome(attemptID string, outcome Outcome, evidenceRef string, now time.Time) (TransitionReceipt, error) {
	if !validOutcome(outcome) {
		return TransitionReceipt{}, errors.New("authorization.unknown_outcome")
	}
	if evidenceRef == "" {
		return TransitionReceipt{}, errors.New("authorization.missing_reconciliation_evidence")
	}
	var result TransitionReceipt
	err := s.withAttemptLock(attemptID, func() error {
		head, ok, err := s.head(attemptID)
		if err != nil {
			return err
		}
		if !ok || head.State != StateUnknownReconciliation {
			return ErrFenceLost
		}
		next := OwnershipRecord{
			SchemaVersion:        SchemaVersion,
			AttemptID:            attemptID,
			AuthorizationID:      head.AuthorizationID,
			ExecutorGeneration:   head.ExecutorGeneration,
			State:                StateResultKnown,
			SupersedesRecordID:   head.RecordID,
			ExecutionEvidenceRef: evidenceRef,
			Outcome:              outcome,
			RecordedAt:           now.UTC(),
		}
		next.RecordID = recordID([]byte(strings.Join([]string{attemptID, head.RecordID, "RECONCILED", string(outcome)}, ":")))
		return s.appendAndVerify(attemptID, head.RecordID, next, StateResultKnown, &result)
	})
	return result, err
}

func validOutcome(o Outcome) bool {
	return o == OutcomeSuccess || o == OutcomeFailure || o == OutcomeAmbiguous
}

// appendAndVerify appends next as the chain's new head and then re-reads
// the chain to PROVE, from a post-write readback, that exactly this record
// -- not some concurrently-written other record -- is now the sole head.
// This is the exact discipline organization.Cutover applies after its own
// bindLocked call (organization.go:225-235: re-read Status(), recount, and
// refuse with cutover_exclusivity_unproven / cutover_projection_mismatch on
// any surprise) -- reused here unchanged in shape. Called only from inside
// withAttemptLock, matching Cutover's own call inside withBindingLock.
func (s Store) appendAndVerify(attemptID, predecessorRecordID string, next OwnershipRecord, wantState AttemptState, result *TransitionReceipt) error {
	records, err := s.chain(attemptID)
	if err != nil {
		return err
	}
	if err := s.appendRecord(attemptID, len(records), next); err != nil {
		return err
	}
	after, ok, err := s.head(attemptID)
	if err != nil {
		return err
	}
	if !ok || after.RecordID != next.RecordID || after.State != wantState {
		return fmt.Errorf("authorization.transition_exclusivity_unproven: want %s", wantState)
	}
	*result = TransitionReceipt{
		SchemaVersion:        SchemaVersion,
		AttemptID:            attemptID,
		PredecessorRecordID:  predecessorRecordID,
		SuccessorRecordID:    next.RecordID,
		SuccessorState:       wantState,
		ExclusivityConfirmed: true,
	}
	return nil
}
