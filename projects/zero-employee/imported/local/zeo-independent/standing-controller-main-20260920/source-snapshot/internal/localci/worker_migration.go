package localci

import (
	"context"
	"errors"
	"os"
	"time"
)

type workerMigrationRecord struct {
	Schema string `json:"schema"`
	From   string `json:"from_policy_digest"`
	To     string `json:"to_policy_digest"`
}

func (b *hostWorker) transitionSource() WorkerPolicy {
	if b.previous != nil {
		return *b.previous
	}
	return b.p
}
func (b *hostWorker) migrationPath() string {
	return b.s.dir("workers", b.transitionSource().ID, "migrations", b.next.ID+".json")
}
func (b *hostWorker) migrationRecord() workerMigrationRecord {
	return workerMigrationRecord{"zeo.worker-label-migration/v1", Digest(b.transitionSource()), Digest(*b.next)}
}
func (b *hostWorker) migrationRecorded() (bool, error) {
	path := b.migrationPath()
	if _, err := os.Lstat(path); os.IsNotExist(err) {
		return false, nil
	}
	var record workerMigrationRecord
	if err := read(path, &record); err != nil || record != b.migrationRecord() {
		return false, errors.New("ci.worker_migration_record_mismatch")
	}
	return true, nil
}

// A label migration may only change the admission set and the exact labels
// line. Credential references, executable/unit/firewall pins, transport and
// resource limits must remain identical. Other input migration needs its own
// explicit implementation; it cannot inherit this permission.
func workerLabelMigrationBounded(from, to WorkerPolicy) bool {
	normalized := to
	normalized.ID = from.ID
	normalized.Schema = from.Schema
	normalized.Repository = from.Repository
	normalized.RepositoryID = from.RepositoryID
	normalized.Repositories = from.Repositories
	normalized.Labels = from.Labels
	normalized.EnvironmentSHA256 = from.EnvironmentSHA256
	return Digest(normalized) == Digest(from)
}

func (b *hostWorker) preflightLabelMigration(ctx context.Context) error {
	from, to := b.transitionSource(), *b.next
	if !b.migrateLabels || !workerLabelMigrationBounded(from, to) {
		return errors.New("ci.worker_transition_migration_required")
	}
	recorded, err := b.migrationRecorded()
	if err != nil {
		return err
	}
	state, err := b.ssh(ctx, workerMigrationScript(from, to, false))
	if err != nil {
		return err
	}
	switch state {
	case "outgoing":
		if Digest(b.p) != Digest(from) {
			return errors.New("ci.worker_migration_owner_input_mismatch")
		}
		b.transitionInputs = &from
	case "incoming":
		if !recorded {
			return errors.New("ci.worker_migration_unrecorded_inputs")
		}
		b.transitionInputs = &to
	default:
		return errors.New("ci.worker_migration_observation_invalid")
	}
	return b.verifyWorkerInputs(ctx)
}

func (b *hostWorker) migrateEnvironment(ctx context.Context) error {
	from, to := b.transitionSource(), *b.next
	if from.Labels == to.Labels && from.EnvironmentSHA256 == to.EnvironmentSHA256 {
		return nil
	}
	if !b.migrateLabels || !workerLabelMigrationBounded(from, to) {
		return errors.New("ci.worker_transition_migration_required")
	}
	// Immutable intent precedes the first guest write. It binds both policies,
	// survives an uncertain SSH response, and is never removed on failure.
	if err := write(b.migrationPath(), b.migrationRecord()); err != nil {
		return err
	}
	state, err := b.ssh(ctx, workerMigrationScript(from, to, true))
	if err != nil {
		return err
	}
	if state != "incoming" {
		return errors.New("ci.worker_migration_observation_invalid")
	}
	b.transitionInputs = &to
	return b.verifyWorkerInputs(ctx)
}

// RegisterTransition observes an authenticated registration while scheduling
// stays paused. The temporary transport admits only checks that explicitly
// require the provider pause; stale labels are permitted only until the new
// heartbeat, and the final ordinary Check must see the incoming labels.
func (b *hostWorker) RegisterTransition(ctx context.Context) error {
	return b.registerTransition(ctx, func(c context.Context) error { return b.check(c, true) }, b.OpenTransport)
}
func (b *hostWorker) registerTransition(ctx context.Context, registrationCheck func(context.Context) error, open func(context.Context, func(context.Context) error) error) error {
	if err := b.pause(ctx, true); err != nil {
		return err
	}
	if err := b.Prepare(ctx); err != nil {
		return err
	}
	if err := registrationCheck(ctx); err != nil {
		return err
	}
	if err := open(ctx, registrationCheck); err != nil {
		return err
	}
	return b.awaitAuthentication(ctx)
}

// The one-shot transition never hands an open transport to an exited process.
// It finishes fenced and quiescent with the durable incoming claim retained.
// A separate reconcile/serve operation governs subsequent scheduling.
func (b *hostWorker) CloseTransition(ctx context.Context) error {
	if err := b.Fence(ctx); err != nil {
		return err
	}
	return b.Quiescent(ctx)
}

func (b *hostWorker) recordSuperseded(state WorkerAdmissionState) error {
	if state.State != "TRANSITIONED" || b.previous == nil || b.previous.ID == b.p.ID {
		return nil
	}
	old := *b.previous
	record := WorkerAdmissionState{State: "SUPERSEDED", Reason: "SUPERSEDED-BY " + b.p.ID + " " + Digest(b.p), At: time.Now().UTC()}
	oldBackend := &hostWorker{s: b.s, p: old}
	return oldBackend.Record(context.Background(), record)
}
