# SOW43: bounded worker admission and transition reconciliation

Created: 2026-09-16. Updated: 2026-09-21.
Status: implementation incorporated into main; this document records PR #131's reconciliation.

## Reconciliation against current main

PR #131 originally introduced bounded multi-repository admission and worker profile
transition. Main at `6f26535b63460b25665f5b4ea17f1dcd72e05b35` already contains that
implementation and subsequent safety corrections. The reconciliation preserves main's
versions of all five conflicting files. It introduces no runtime code changes relative
to that main commit.

The retained implementation includes:

- Policy schema v2 with one or two explicitly admitted repositories; v1 keeps its
  single-repository representation (`internal/localci/worker_admission_host.go`).
- Certain ownership checked before fencing and again under reservation, followed by
  transition preflight, set-wide quiescence and durable transition observations
  (`internal/localci/worker_transition.go`).
- Quiescence across outgoing, incoming and recovered policy repository sets, and an
  atomic owner rewrite rather than deletion (`worker_admission_host.go` and
  `worker_transition_host.go` in `internal/localci`).
- Explicit bounded label migration, paused registration and cleanup under an
  independent context before recording terminal completion. Enabling remains a
  separate serve operation (`worker_transition.go`, `worker_transition_host.go`,
  and the worker label-migration implementation).
- The read-only control-port source root and CLI `--migrate-labels` option already
  present on main (`worker_admission_host.go` and `cmd/zeo/ci_worker.go`).

The pool label is a scheduling boundary, not an exact repository authorization
fence. Repository identity checks and the bounded admitted repository set remain
necessary; `repo=*` alone does not restrict execution to those repositories.

## CI and operational status

The merge retains main's GitHub Actions retirement: every workflow in
`.github/workflows` has only a manual `workflow_dispatch` trigger. No PR or push
trigger is reintroduced. Historical Actions results on the old PR head do not
qualify the reconciled head.

The current CI route is the runtime-owned Woodpecker gate and receipt-gated App
check `ci/zeo/runtime`. Source publication still requires a passing signed receipt
for the exact candidate commit under the repository's publication policy. Static
merge checks are not that receipt.

Issue #717 tracks worker readiness, controller recovery and the first standing
attestation on PR #132. Updating this PR does not install a worker policy, change
the qualified binary, activate a service, revoke authority or merge either PR.
The earlier September 16 v5/canary activation sketch is historical and is not an
instruction to operate the current venue. Current operational steps belong to
issue #717's reviewed runbook.

R-21 records a separate controller discovery defect: the current binary compares
PR base snapshots with live main and can hold the entire pass. This reconciliation
brings PR #131 onto current main for recovery; the permanent predicate correction
requires its own reviewed and qualified SOW-02 change.
