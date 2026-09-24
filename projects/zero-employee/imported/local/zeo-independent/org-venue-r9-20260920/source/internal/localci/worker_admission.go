package localci

import (
	"context"
	"errors"
	"fmt"
	"sync"
	"time"
)

// WorkerAdmissionBackend owns the live boundaries. In particular Fence must
// close the transport before attempting the provider pause: an unavailable
// provider must not leave scheduling reachable. Reserve retains storage until
// Quiescent proves that the old execution no longer owns it.
type WorkerAdmissionBackend interface {
	Fence(context.Context) error
	Reserve(context.Context) (func(), error)
	PriorOwnership(context.Context) (bool, error)
	Claim(context.Context) error
	Prepare(context.Context) error
	Check(context.Context) error
	OpenTransport(context.Context, func(context.Context) error) error
	Enable(context.Context) error
	Quiescent(context.Context) error
	ReleaseOwnership(context.Context) error
	Record(context.Context, WorkerAdmissionState) error
}

type WorkerAdmissionState struct {
	State  string    `json:"state"`
	Reason string    `json:"reason,omitempty"`
	At     time.Time `json:"at"`
}

// WorkerAdmission is an admission gate, not a job scheduler. A durable claim
// precedes every enable. A process crash closes the transport it owns, while
// the claim survives to forbid an automatic second attempt.
type WorkerAdmission struct {
	Backend  WorkerAdmissionBackend
	Interval time.Duration
}

func (a WorkerAdmission) record(ctx context.Context, state string, cause error) error {
	s := WorkerAdmissionState{State: state, At: time.Now().UTC()}
	if cause != nil {
		s.Reason = cause.Error()
	}
	return a.Backend.Record(ctx, s)
}

func (a WorkerAdmission) Serve(ctx context.Context) (result error) {
	if a.Backend == nil || a.Interval < time.Second || a.Interval > 10*time.Second {
		return errors.New("ci.worker_admission_options_invalid")
	}
	b := a.Backend
	// This operation is deliberately first, even for an unreadable old claim.
	if err := b.Fence(ctx); err != nil {
		_ = a.record(ctx, "BLOCKED", err)
		return err
	}
	prior, err := b.PriorOwnership(ctx)
	if err != nil || prior {
		if err == nil {
			err = errors.New("ci.worker_prior_execution_requires_reconciliation")
		}
		_ = a.record(ctx, "BLOCKED", err)
		return err
	}
	release, err := b.Reserve(ctx)
	if err != nil {
		_ = a.record(ctx, "BLOCKED", err)
		return err
	}
	claimed := false
	var gate sync.Mutex
	closed := false
	defer func() {
		gate.Lock()
		closed = true
		gate.Unlock()
		cleanup, cancel := context.WithTimeout(context.Background(), 30*time.Second)
		defer cancel()
		fenceErr := b.Fence(cleanup)
		if claimed {
			// Even a successful pause says nothing about an already active job.
			if fenceErr == nil {
				fenceErr = b.Quiescent(cleanup)
			}
			if fenceErr == nil {
				fenceErr = b.ReleaseOwnership(cleanup)
			}
		}
		// The durable claim retains the reservation obligation after process
		// exit; every new reservation must consult it under the same lock.
		release()
		// A requested shutdown may interrupt a check already in flight. Only
		// that exact cancellation is a normal stop; cleanup failures still
		// block and retain ownership through the independent cleanup context.
		if result == context.Canceled && ctx.Err() == context.Canceled {
			result = nil
		}
		result = errors.Join(result, fenceErr)
		state := "STOPPED"
		if result != nil {
			state = "BLOCKED"
		}
		result = errors.Join(result, a.record(cleanup, state, result))
	}()
	if err = b.Quiescent(ctx); err != nil {
		return err
	}
	if err = b.Claim(ctx); err != nil {
		return err
	}
	claimed = true
	if err = a.record(ctx, "PREPARING", nil); err != nil {
		return err
	}
	if err = b.Prepare(ctx); err != nil {
		return err
	}
	check := func(c context.Context) error {
		gate.Lock()
		defer gate.Unlock()
		if closed {
			return errors.New("ci.worker_admission_closed")
		}
		return b.Check(c)
	}
	if err = check(ctx); err != nil {
		return err
	}
	if err = b.OpenTransport(ctx, check); err != nil {
		return err
	}
	// Check again after transport establishment; connecting is not admission.
	if err = check(ctx); err != nil {
		return err
	}
	if err = b.Enable(ctx); err != nil {
		return err
	}
	if err = a.record(ctx, "ENABLED", nil); err != nil {
		return err
	}
	ticker := time.NewTicker(a.Interval)
	defer ticker.Stop()
	for {
		select {
		case <-ctx.Done():
			return nil
		case <-ticker.C:
			if err = check(ctx); err != nil {
				return err
			}
		}
	}
}

// Reconcile never starts work. It only retires the old durable claim after
// fencing and independently proving the provider and venue are quiescent.
func (a WorkerAdmission) Reconcile(ctx context.Context) error {
	if a.Backend == nil {
		return errors.New("ci.worker_admission_options_invalid")
	}
	b := a.Backend
	if err := b.Fence(ctx); err != nil {
		_ = a.record(ctx, "BLOCKED", err)
		return err
	}
	prior, err := b.PriorOwnership(ctx)
	if err != nil {
		return err
	}
	if !prior {
		return errors.New("ci.worker_no_prior_ownership")
	}
	// Reserve implementations distinguish reconciliation of their own claim
	// from competing reservations; neither path may ignore an active flock.
	release, err := b.Reserve(ctx)
	if err != nil {
		return err
	}
	defer release()
	if err = b.Quiescent(ctx); err != nil {
		_ = a.record(ctx, "BLOCKED", err)
		return fmt.Errorf("ci.worker_reconciliation_refused: %w", err)
	}
	if err = b.ReleaseOwnership(ctx); err != nil {
		return err
	}
	return a.record(ctx, "RECONCILED", nil)
}
