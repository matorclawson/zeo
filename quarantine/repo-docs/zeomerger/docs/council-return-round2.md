# External council return — round two, 7 November 2026

This extends the first council checkpoint `dfdca015d559454a66dda3e694020e5bb44a048d`.
The original source remains the supplied gold council archive. Local commits are
review checkpoints, not upstream merges or deployments.

## Implemented

- Complete paginated GitHub PR inventory with two-scan consistency checks,
  numeric repository identity, explicit closure inspection and unregistered work.
- Durable, locked, atomic/checksummed state; bounded fair ticks, retries, generation
  invalidation, cancellation, deduplicated/resolved notices and restart recovery.
- Signed worker jobs/results binding exact source/base/result/tree, limits,
  allocation, network policy, gate command and bundle bytes. Executable broker
  adapter protocol plus a Linux in-VM executor that separates signing from the
  unprivileged gate account. VM provisioning remains a deployment integration.
- Mechanical ordinary-PR integration preparation and rescue review commit
  attribution, exact-lease pushes, idempotent discovery of managed PRs, evidence
  updates and separate preparation/merge roles. No council self-approval.
- Final worker evidence fence in the existing merger. All original approval,
  veto, provenance, register and repository checks still apply.
- Uncertain push/PR outcome inspection without blind replay; hash-approved
  branch restore with verified archive and absent-target lease.
- Selected covered-only drop plans; atomic history refs preserve duplicate
  witnesses across a concurrent keeper change/deletion.
- Cached ancestry bitsets from one graph traversal, bounded memory, cleaner
  residual hunks for clean integrations, conservative conflict fallback.
- Strict typed JSON rejects unknown/wrong-case/duplicate keys; structured runtime
  errors, CLI catalogue, task-oriented README, worker and controller runbooks.

## Validation and acceptance limits

`make verify` includes formatting, vet and all tests under the race detector.
The return package includes final and clean-checkout logs, structured test events,
exact skipped tests and a qualification summary. Tests cover local Git forks,
archive/drop/restore and keeper races, mock paginated GitHub and role separation,
uncertain creation recovery, fairness, invalidation, cancellation, evidence
signatures and final merger fencing. No live repository was mutated.

The original eight manually identified production branches are not in the
supplied local Git history. The eight-branch ancestry fixture passes, but this
is NOT acceptance against those actual production branches. Run a fresh read-only
reconcile with real rescue refs and compare its results to the architect's eight
hashes before declaring that acceptance complete.

This environment is Linux and maps only UID/GID 0. Apple Silicon release tests
and the full unprivileged VM execution test are explicitly skipped, alongside
existing environment-dependent tests. Cross-compilation does not replace signed
macOS release execution. Real Pomar VM provisioning, enforced quotas, signer
custody, network isolation and real GitHub credentials require deployment
qualification. The executable adapter is a contract, not a claim of an installed
Pomar integration. No daemon, timer, credential or production config was installed.

## Maintainer absorption

1. Apply `changes.patch` to the supplied original source, or use the full source.
   If round one is already absorbed, apply `round2.patch` instead. Never apply both.
2. Run `make verify` on the target host and review schema/config changes.
3. Bind and qualify the worker adapter against the actual Pomar service. Verify
   fail-closed behavior for bad signatures, expired/moved inputs and lost replies.
4. Run workflow inventory with `live: false`; compare complete PR inventory with
   GitHub and the original register. Resolve unknown ownership and blockers.
5. Run the actual eight-branch read-only acceptance. Archive and verify every
   fetched rescue ref before approving any exact-hash deletion plan.
6. Provision separate read/preparation/merge/cleanup identities; preserve normal
   council approval. Enable a bounded periodic tick only after qualification.

Remaining practical limits are documented in workflow.md: full pairwise output
size, bounded Git output, evidence expiry/retesting, no distributed transaction
across GitHub reads/writes, and simultaneous human PR body edits. Notices are a
local outbox; no zeoapp/zeoagenda message delivery was installed.
