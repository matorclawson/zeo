package localci

import (
	"context"
	"errors"
	"time"
)

// WorkerTransitionBackend extends the admission backend for a bounded
// profile transition (SOW43: replacing the installed plan, e.g. v4 -> v5,
// without a second claim and without disturbing anything not provably ours).
//
// OwnershipCertain distinguishes OUR durable claim from a foreign or
// uncertain one: a transition only ever proceeds on certain self-ownership.
// ReplaceProfile atomically swaps the installed plan profile while the
// worker is fenced and provably quiescent; it must be idempotent because an
// interrupted transition is re-run from its durable TRANSITIONING record.
type WorkerTransitionBackend interface {
	WorkerAdmissionBackend
	OwnershipCertain(context.Context) (bool, error)
	TransitionPreflight(context.Context) error
	ReplaceProfile(context.Context) error
	RegisterTransition(context.Context) error
	CloseTransition(context.Context) error
}

// Transition replaces the worker's installed profile under the recorded
// SOW43 invariants:
//
//   - ONE global claim: the existing durable claim is kept across the
//     transition; Claim is never called here, and absence of prior
//     ownership refuses the transition (that is an admission, not a
//     transition).
//   - Foreign or uncertain ownership is never disturbed: no mutation runs
//     unless OwnershipCertain proves the claim is ours.
//   - Paused registration: Fence closes scheduling FIRST; ReplaceProfile
//     only runs after set-wide Quiescent proof. Registration then runs with
//     scheduling paused. Its transport is closed and the guest stopped before
//     terminal completion; only a separate Serve may enable scheduling.
//   - Interrupted-transition recovery: a durable TRANSITIONING record is
//     written BEFORE the profile swap; a crash between record and completion
//     re-runs Transition, whose steps are idempotent.
//   - Exact incoming revalidation: the replaced profile is revalidated via
//     Check before the transition is recorded complete. Enable never runs
//     here; enabling remains Serve's decision under its own checks.
//   - No transition inside Check's mutex: this is a standalone operation,
//     never invoked from the serve loop's check closure.
func (a WorkerAdmission) Transition(ctx context.Context) (result error) {
	if a.Backend == nil {
		return errors.New("ci.worker_admission_options_invalid")
	}
	b, ok := a.Backend.(WorkerTransitionBackend)
	if !ok {
		return errors.New("ci.worker_transition_unsupported")
	}
	prior, err := b.PriorOwnership(ctx)
	if err != nil {
		return err
	}
	if !prior {
		// A transition without an existing claim would mint a second
		// admission path; refuse and leave admission to Serve.
		err = errors.New("ci.worker_transition_requires_ownership")
		_ = a.record(ctx, "BLOCKED", err)
		return err
	}
	certain, err := b.OwnershipCertain(ctx)
	if err != nil {
		return err
	}
	if !certain {
		// Never stop a foreign owner, never clear an uncertain claim.
		err = errors.New("ci.worker_transition_foreign_or_uncertain_ownership")
		_ = a.record(ctx, "BLOCKED", err)
		return err
	}
	release, err := b.Reserve(ctx)
	if err != nil {
		_ = a.record(ctx, "BLOCKED", err)
		return err
	}
	defer release()
	// Recheck under the reservation before touching shared scheduling,
	// transport or the guest service. Ownership may change while reserving.
	certain, err = b.OwnershipCertain(ctx)
	if err != nil {
		return err
	}
	if !certain {
		err = errors.New("ci.worker_transition_foreign_or_uncertain_ownership")
		_ = a.record(ctx, "BLOCKED", err)
		return err
	}
	if err := b.TransitionPreflight(ctx); err != nil {
		_ = a.record(ctx, "BLOCKED", err)
		return err
	}
	if err := b.Fence(ctx); err != nil {
		_ = a.record(ctx, "BLOCKED", err)
		return err
	}
	if err = b.Quiescent(ctx); err != nil {
		_ = a.record(ctx, "BLOCKED", err)
		return err
	}
	// Durable BEFORE the swap: this record is the interrupted-transition
	// recovery point. A re-run after a crash repeats from Fence and finds
	// the same certain claim.
	if err = a.record(ctx, "TRANSITIONING", nil); err != nil {
		return err
	}
	if err = b.ReplaceProfile(ctx); err != nil {
		_ = a.record(ctx, "BLOCKED", err)
		return err
	}
	// Registration may open transport or start a service. On every result,
	// close it under an independent context before recording completion.
	defer func() {
		cleanup, cancel := context.WithTimeout(context.Background(), 30*time.Second)
		defer cancel()
		result = errors.Join(result, b.CloseTransition(cleanup))
		if result != nil {
			_ = a.record(cleanup, "BLOCKED", result)
		} else {
			result = a.record(cleanup, "TRANSITIONED", nil)
		}
	}()
	if err = b.RegisterTransition(ctx); err != nil {
		return err
	}
	return b.Check(ctx)
}
