---
brief: zero-employee-go-remaining-program
n: 03
slug: unit-2d-iv
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'principal zep1-predecessor (runtime lost 2026-08-31; roles/ORG-CHART.md)'
provenance: 'Operator-stored Principal estate. Body bytes are the original document, unmodified. Frontmatter added by sparring/zes2 for gate conformance only and carries no endorsement: PERSUASIVE until the live Principal re-decides (PRINCIPAL-SEAT-MEMORY-2026-08-31.md).'
---

# Unit 2D-IV implementation charter — reconciliation, stranded-risk accounting and conservative collection

Status: **PRINCIPAL DRAFT — IMPLEMENTATION NOT AUTHORIZED**  
Precondition: 2D-III operative and used for this packet’s messages/handover.  
Boundary: reconciliation/classification only; Unit 7 owns provisioning, exact-SHA execution and credentialed effects.

## 1. Outcome and safety rule

ZEO answers for every packet: owner, repository/worktree, exact reviewed head, delivery/integration state, unique remaining bytes and lawful retirement. Operator never discovers abandoned work by comparing SOW prose, branches and worktrees.

> Uncertainty preserves bytes. Only a complete exact-target retirement proof authorizes removal.

ZEO never toggles `core.bare` to repair a hybrid, switches a dirty canonical checkout, hides work in an unnamed stash, or treats a merged PR as proof all local work was delivered.

## 2. Schemas

### RepositoryRegistryEntry

`repository_id`, organization, canonical remote, provider adapter, canonical local path, protected base, topology profile (`CANONICAL_WORKTREE`; future `BARE_HUB`), hooks/verification policy, allowed workspace root, case-sensitivity observation and registry version.

### RepositoryObservation

Observation ID/time, explicit repository ID/path, resolved git/common dirs/toplevel, bare flag, current ref/head, fetched protected base, remote refs, worktrees, hooks path, dirty digest and target-match proof. No evidence emits before registered target and observed Git relationship agree.

### WorkClaim

Packet, attempt, seat/binding, ownership lease/fence, repository, worktree, branch, declared base/head, publication, dirty paths with digests, checkpoints, delivery, review, integration and handover refs.

### ReconciliationFinding

Stable ID/code, severity, claimed/observed values, affected bytes/effects, owning seat, cure authority, first/last observation and append-only status stream.

### StrandedRisk

Exact paths/refs, value hypothesis, uniqueness status, reachability, owner, last packet, dirty digest, loss scenario, quarantine disposition and decision required. Unknown value is sufficient to preserve.

### RetirementReceipt

Exact absolute target + repository ID, precondition observation, cleanliness/uniqueness/reachability proofs, authorization, recovery location/ref, effect digest, postcondition and reversibility deadline.

## 3. Reconciliation algorithm

1. Resolve explicit repository ID and verify requested path; mismatch refuses before claims.
2. Fetch provider/local observations without mutating worktrees.
3. Type every object: canonical worktree, linked worktree, future bare store, sandbox, quarantine or unknown.
4. Load 2D-II packets/attempts and 2D-III handovers/messages.
5. Join by immutable IDs, never directory, branch name or “latest”.
6. Compare base/head/delivery/review/integration claims with Git/provider observations.
7. Enumerate dirty/untracked bytes with safe paths and digests; redact secrets.
8. Classify: `ACTIVE`, `DELIVERED_UNINTEGRATED`, `INTEGRATED_RETAIN`, `CLEAN_REDUNDANT`, `STRANDED_RISK`, `QUARANTINED`, `UNKNOWN`.
9. Emit findings/proposed dispositions. `reconcile` never deletes.
10. `collect` accepts an exact candidate, revalidates immediately, performs one effect, receipts and re-observes.
11. Uncertain material moves to quarantine where safe. Only clean redundant objects are deleted.

## 4. Stable findings

`HYBRID_BARE_REPOSITORY` (fatal), `WORKTREE_COMMAND_FROM_BARE`, `CANONICAL_WORKTREE_OFF_BASE`, `REPOSITORY_TARGET_MISMATCH`, `PUSH_SHA_NOT_GATED`, `REF_ONLY_NOT_CODE_VERIFIED`, `HANDOVER_HEAD_UNREACHABLE`, `HEAD_CLAIM_MISMATCH`, `DIRTY_BYTES_UNACCOUNTED`, `DELIVERY_NOT_INTEGRATED`, `INTEGRATION_NOT_CONTAINED`, `OWNER_LEASE_MISSING`, `LEASE_EXPIRED_WITH_DIRTY_BYTES`, `DUPLICATE_PACKET_WORK`, `COLLECTION_PROOF_INCOMPLETE`, `COLLECTION_OBSERVATION_STALE`.

## 5. Collection proof

A worktree is removable only when: explicit repository; not canonical; no active packet/lease; clean under governed untracked policy; head reachable from identified retained/archived ref; no unique stash; no unreported submodule/LFS state; delivery claims reconcile; no handover references it; target unchanged; recovery statement exists.

Branch and worktree retirements are separate. Archive publication without exact-head code gate is labeled `REF_ONLY_NOT_CODE_VERIFIED`.

## 6. CLI

```text
zeo repository register --file ENTRY --format json
zeo repository doctor --repository ID --format json
zeo reconcile repository --repository ID --format json
zeo reconcile packet --packet ID --format json
zeo stranded list --organization ID --format json
zeo collect plan --finding ID --output FILE --format json
zeo collect execute --candidate FILE --authorization RECEIPT --format json
zeo quarantine inspect --id ID --format json
```

Inspect/plan are write-free. Execute has one exact effect. Refusal exits 2 with deterministic receipt; internal failure exits 1 without partial JSON.

## 7. Packets

- **2D-IV-A**: registry, targeting, observation, Doctor.
- **2D-IV-B**: packet/worktree/ref reconciliation and stranded projection.
- **2D-IV-C**: collection candidate/receipt and quarantine.
- **2D-IV-D**: estate-wide dogfood, crash/replay and Operator projection.

## 8. Acceptance matrix

| Scenario | Required disposition |
|---|---|
| missing `cd` | target mismatch; no evidence |
| hybrid bare + stale files | fatal; no project command |
| canonical on seat branch | policy failure; preserve bytes |
| clean stale reachable worktree | candidate allowed |
| dirty abandoned worktree | stranded/quarantine |
| unpushed handover commit | preserve and alert owner |
| PR merged + uncommitted local file | not integrated/stranded |
| archive ref without code gate | ref-only label |
| target changes after plan | stale refusal |
| symlink escapes root | fatal refusal |
| death after quarantine move before receipt | replay receipts once |
| repeated collection | same receipt; no second effect |
| broken worktree metadata | preserve and propose repair |
| SQLite deleted | identical findings after replay |

## 9. Closure evidence

Healthy/hybrid fixtures; exact false-green reproduction; canonical-off-base; wrong-directory; active/clean/dirty/unpushed cases; interrupted collection; quarantine recovery; estate-wide inventory; secret scan; and post-merge Operator projection. Closure requires zero unclassified worktrees/branches in registered dogfood repositories and zero byte loss.

