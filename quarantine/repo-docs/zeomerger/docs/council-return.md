# External council return — round one, 7 November 2026

Historical checkpoint. See [round two](council-return-round2.md) for cumulative changes and current qualification.

## Delivered

The source baseline is the `zeomerger-src` tree supplied in
`zeo-council-zeomerger-gold-20261107.zip`, described by its brief as canonical main
`db3faed`. Local packaging commits are review checkpoints, not upstream commits.

New Go-only commands, registered through the existing CLI kit:

- `reconcile`: private fresh fetches, pinned main and all canonical/fork refs;
  all six classes; all-pairs comparison evidence; current-content checks that
  include mode/type/object; historical matches retained only as evidence;
  residual paths/bytes, author/date/prefix hints and index-apply result;
  deterministic report ID, JSON, TSV and residual packets; offline bundle heads.
- `prepare`: materialize a residual review commit on pinned main, with explicit
  opt-in make verify execution, gate log/exit/state and dirty-result detection.
  It requires an already isolated worker; it never provisions a sandbox or pushes.
- `archive`: all fetched refs in a complete bundle; fresh-store verification,
  restore/fetch, head equality, fsck, SHA256 manifest.
- `drop-plan`: exact covered-only list; every duplicate witness is retained.
- `drop`: approved byte hash, recomputed plan, fresh classification, verified
  archive, durable intent, atomic per-head leased deletions, exact post-state
  verification, durable outcome and no automatic replay.
- `backlog`: pending register entries oldest first, total/state age, stale flag,
  dependencies, pre-merge conditions, held/withdrawn status and next actions.

All merger approval, provenance, condition, register, veto, intent and custody
production code remains unchanged. Rescue imports none of the App credential
machinery. No merge can follow just from a classification. The new code adds no
external dependencies. Git output is capped at 64 MiB per subprocess (diagnostics
at 1 MiB), failing closed on oversized output instead of exhausting memory;
large media branches may need separate review. Tree/history caches and quadratic
pairwise subprocess work remain a scaling limit to measure on the real fleet.

README now starts with task-oriented command selection and executable sequences.
The original detailed safety documentation is preserved in `docs/merge-policy.md`.
AGENTS, the rescue runbook and example inventory/config describe actual command
behavior and limitations. The inventory deduplicates all three alias pairs in
the supplied register, including the broadcasting assets alias.

## Existing supplied patches

The three kit/release patches' changes are already represented in the supplied
source by inspection (failure RESULT handling, test isolation, reproducible
release script, explicit fixture main). They were not blindly applied again.
The separate PR23 TMPDIR-realpath patch was absent and was applied cleanly.

The release fixture executes a darwin/arm64 binary. Unchanged baseline release
tests fail with Exec format error on Linux. The fixture now explicitly skips
on hosts that cannot execute that binary; it is unchanged on Apple Silicon macOS.
Observation tests also require secure temp parents; validation used a private
real TMPDIR under `/root`, without weakening production path checks.

## Verification

The return package contains clean-checkout gate logs and structured test results.
The gate is gofmt, go vet and `go test -count=1 -race ./...`, with vendored code.
Synthetic tests never contact production remotes or credentials. They exercise:

- Eight distinct ancestor branch tips, deterministic repeated reports and the
  full pairwise matrix.
- Squash, cherry-pick, rebase, rename, deletion, mode-only differences and empty
  commits; historical squash followed by revert and reapplication.
- Partial coverage, conflicting residual patches, retained duplicate witnesses,
  unrelated histories and all three rescue namespaces.
- HEAD-only bundle import, complete archive verification, local deletion and
  restoration, wrong approval hash, moved refs, corrupt archives and replay.
- Atomic rejection of a mixed-valid/stale leased deletion transaction.
- Prepared result parent/head checks, passing/failing/dirty gates and no gate
  execution on conflicting patches.
- Output bounds, owned-remote validation, CLI discovery/grammar, merger-config
  rejection by rescue and backlog age/hold ordering.

## Acceptance not claimed

1. No real GitHub fetch, delete, restoration, PR creation, council approval,
   merge, deployment or scheduling was performed. The supplied archive does not
   contain rescue branch object history or credentials. The real eight merged
   branches still need identification and live acceptance by the Architect.
2. Initial residual packets contain path-granular uncovered diffs and an
   index-apply check. `prepare --run-gate` constructs and tests a new review
   commit; it is not a commit-series rebase. Synthetic passing, failing, dirty
   and conflicting gate cases were tested. No real residual gate was run.
   Provision an isolated Pomar worker externally; automatic worker allocation
   and PR opening are not implemented. PRs still need normal council approval.
3. macOS release signing/execution tests are skipped on Linux and must run on
   Apple Silicon before release. Linux gate success does not prove signing.
4. Backlog covers the council register only; PRs absent from the register,
   GitHub creation ages, fleet-wide collection, notifications and recurring
   scheduling are not implemented. The strict backlog parser also refuses
   malformed historical lines; it does not load merger-config acknowledgments.
5. Alias deduplication is supplied inventory data, not repository-ID discovery.
   Loose patches and unprovided Pomar histories need a separate import step.
6. Git bundles do not preserve external LFS objects, ignored/uncommitted files,
   or nested repository contents. Back those up separately before cleanup.
7. No cross-repository transaction fences canonical main or concurrent witness
   writers. Target leases prevent stale-target deletion; post-state mismatches
   become unclear and are never auto-retried. Coordinate other fork writers.

## Council decisions

Keep reconciliation inside zeomerger, with a separate internal package, config
and credential path. This meets the operator's preference while leaving the
merge authority code unchanged. Use current content, not historical blobs, for
content-based deletion. Treat bundles as explicit inputs imported into private
namespaces, never as fabricated remote branches. Keep conservative residuals
where equivalence cannot be proved; the goal is accountable mechanical evidence,
not an optimistic semantic merge engine.
