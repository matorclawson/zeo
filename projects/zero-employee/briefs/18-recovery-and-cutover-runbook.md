---
brief: zero-employee-go-remaining-program
n: 18
slug: recovery-and-cutover-runbook
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'principal zep1-predecessor (runtime lost 2026-08-31; roles/ORG-CHART.md)'
provenance: 'Operator-stored Principal estate. Body bytes are the original document, unmodified. Frontmatter added by sparring/zes2 for gate conformance only and carries no endorsement: PERSUASIVE until the live Principal re-decides (PRINCIPAL-SEAT-MEMORY-2026-08-31.md).'
---

# Recovery, shadowing and Go-primary cutover runbook

Status: **PRINCIPAL DRAFT — no cutover authority**.

## 1. Disaster reconstruction order

1. Stop new external effects; do not terminate unknown provider processes yet.
2. Identify organization from explicit state root/registry, never cwd.
3. Verify journal segment chain and content-body digests.
4. Preserve corrupt/unverified files under exact quarantine; never edit originals.
5. Recreate empty SQLite projection and replay all verified records.
6. Reconstruct seats/bindings, mandates, packets, attempts, messages/delivery, leases, effects, verdicts and acceptance in dependency order.
7. Re-observe Git repositories, worktrees, refs, forge PR/reviews/checks, credentials and live provider processes.
8. Produce reconciliation findings for every difference; external observation never rewrites journal truth.
9. Mark effects with ambiguous completion and block retry.
10. Issue RecoveryHandovers for seats whose runtime bindings are gone.
11. Resume only packets whose authority, ownership, exact bytes and effect state are coherent.
12. Publish reconstruction receipt and Operator exception briefing.

## 2. Shadow phases

### `PYTHON_PRIMARY_GO_SHADOW`

Python remains authorized writer. Go imports/observes the same governed inputs and predicts decisions without effects. Every comparison records normalized input digests, Python result, Go result and classification. Go cannot write compatibility artifacts that Python later treats as authority.

### Go-primary readiness

Blocking criteria: any authority/effect divergence; unknown legacy field loss; incorrect acceptance status; receipt identity mismatch; inability to rollback; credentials exposed; provider adapter tied to one vendor; Operator relay required.

Nonblocking only by explicit ruling: representation/order differences with identical semantics; unsupported obsolete advisory metadata preserved raw.

### `GO_PRIMARY_PYTHON_SHADOW`

Go is sole writer. Python receives exported read-only fixtures and reports compatibility differences. Python commands that could mutate governed state refuse with an explicit migration message. No silent fallback from Go failure to Python effect.

### `GO_ONLY`

Separate Unit 11 decision after support window, adoption/rollback evidence and archived reproducible Python reader. Removal is not implied by Go-primary success.

## 3. Cutover transaction

Preflight: exact release/version; all kernel predicates; open packet inventory; no ambiguous effects; backup; projection replay; capability subjects; rollback binary/config; Operator decision receipt.

Transaction:

1. append `CUTOVER_STARTED` and quiesce new packets;
2. checkpoint active attempts and delivery queues;
3. freeze Python writer via local policy fence;
4. replay Go projection at exact journal cutoff;
5. compare canonical state digests;
6. append `GO_PRIMARY_AUTHORIZED` consuming Operator/Principal decision;
7. enable Go writer and Python read-only mode atomically;
8. execute one low-risk real mandate through review/integration;
9. verify receipts/reconstruction and append `CUTOVER_VERIFIED`;
10. release queued work and brief Operator.

If any step fails before authorization, unquiesce Python and record aborted cutover. After Go effects begin, rollback requires an explicit receipt and imports every Go journal event; never discard the interval.

## 4. Rollback drill

Use disposable cloned state and then bounded dogfood. Inject failure after each transaction step. Prove no dual writer, no lost message/effect, no reused idempotency key, no projection-only truth and no Python mutation during Go-primary. Measure recovery time and Operator actions; routine rollback mechanics must require none.

## 5. Evidence pack

Corpus fixture inventory; normalization rules; every discrepancy; shadow duration/volume; provider mix; handover/retry/reconciliation incidents; secret scan; backup/restore; cutover and rollback traces; exact release digests; open limitations; support/retirement decision boundary; signed Principal/Operator transition receipt.

