---
sow: creative-record-lineage
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DECISION-RECORD
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-07
branch: principal/dtp3/resume-20260907
incarnation: principal-ducktyper-dtp3-20260907-codex
issue_first: true
last_head_sow_repo: c7dbe728df40806a316b3be07cea38f07e137a7a
last_head_work_repo: da2c58956aa23992cd98233c4f5e8ce1e179cfb2
last_host: Mac-mini.local
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp3-resume-20260907
---

# SOW-01: Phase A creative records and deterministic lineage

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `HELD`

## Commission and authority

Principal DTP3 releases this bounded DuckTyper implementation packet under the
Operator-directed successor handover and Runtime Principal decision
`msg_c8778156-30ed-4878-b3f1-bb0d36a271ac` (org issue #224 comment 5560111936).
Master assigns execution and exclusive files; Sparring independently reviews.
The packet rests HELD pending that assignment, not on another architecture vote.
Record-only Phase A is already authorized alongside LCA. Phase B remains held.

The implementation work repository is rodriveracom/ducktyper. Governance files
remain in org. This stream owns immutable creative schemas/storage/lineage and
fixture replay in DuckTyper; it does not own App, Runtime, Newsroom, Creator or
Connect code. Those boundaries need their own repository streams.

## Problem and verified existing seam

At DuckTyper origin/main da2c58956aa23992cd98233c4f5e8ce1e179cfb2:
- `packages/quality-scorecard/src/types.ts:56` defines QualityScorecard with
  contentHash, rubricVersion, evidence and NOT-CALIBRATED status.
- `packages/quality-scorecard/src/types.ts:71` defines SelectionDecision with
  selected candidate, rankings, policy weights and scorecard hashes.
- `packages/quality-scorecard/src/select.ts:27` selects deterministically from
  scorecards and optional audience evidence, rejecting insufficient candidates,
  invalid weights, mismatched candidates and no eligible winner.
- `packages/audience-panel/src/variantPanel.ts:17` defines a candidate as ID and
  content; its vote ledger records model/persona/input identities and anonymous
  rankings. `aggregateVariantPreferences` replays retained votes, whereas
  `runVariantPanel` invokes an injected LlmClient.

These existing result shapes are not the Runtime-required tenant/project-scoped,
append-only revision records. Wrap and reference their actual outputs through
one canonical record layer; do not duplicate scoring algorithms or invent a
second selection policy. The general Runtime record name AudiencePanelVerdict
maps explicitly to the existing VariantPanelVerdict payload.

## Binding contract

DuckTyper owns immutable revisions of CreativeBrief, VariantCandidate,
QualityScorecard, AudiencePanelVerdict and SelectionDecision. Each revision is
schema-versioned, tenant/project-scoped, content-addressed and append-only.
It binds stable Runtime run ID, parent revision, artifact digest, prompt/model
policy reference, rubric/persona revisions, and applicable Runtime
effect-authorization and receipt IDs. Store exact identifiers and digests, never
reconstruct a chosen deliverable from chat or a mutable current pointer.

Root revisions have an explicit root-parent representation. Not-applicable
model/persona/effect references are explicit discriminated cases, not omitted
information or invented IDs. Terminal creative revisions require a matching
Runtime terminal receipt. Phase A tests use clearly labeled immutable fixtures;
they are never represented as real Runtime acceptance or effect receipts.
Runtime stores references/digests and remains authoritative for run, admission,
control, retry budgets, reconciliation, cancellation, credentials and effects.

Define canonical serialization and digest domain/schema rules before storage.
The same key plus the same canonical input converges on the same revision and
lineage; changed input under that key refuses. Scope the idempotency key by
tenant/project/run and requested step. Concurrent identical writes must converge;
concurrent conflicting writes must not replace an existing revision. Persist
atomically and demonstrate restart recovery from durable bytes. Do not couple
content identity to incidental wall-clock timestamps or ordering of object keys.

## Implementation and demonstration

Master selects the smallest existing storage primitive satisfying append-only
atomic persistence; no new dependency is authorized by this packet. Use a
single canonical creative-record module and adapters to the shipped quality and
audience exports. Keep policy, rubric/persona, prompt/model and artifact revisions
explicit so replay cannot silently use current defaults.

Demonstrate one fixture-driven chain: immutable brief -> two candidate revisions
-> scorecards and retained blinded vote ledger -> replayed audience verdict ->
selection -> matching terminal fixture receipt -> terminal creative revision.
Restart the process, reload by tenant/project/run references and reproduce the
same lineage and output digests. Derive opaque progress/preview data from these
records, with artifact references only; no App code or live adapter is added.

Invoke only pure scoring, selection and vote aggregation on recorded evidence.
Do not call runVariantPanel, select a provider, create a session, read credentials,
launch an actor or issue an effect. A dependency-boundary check and runtime
sentinels must prove this Phase A path cannot reach those operations. A fake
provider passed to a live orchestration path is not a substitute for this boundary.

## Required adverse cases

- Empty or one-candidate comparison, empty votes and duplicate candidate IDs
  refuse through the existing contracts. Distinct IDs with identical content
  remain distinct candidates; record equal content digests without inventing
  a winner or changing the shipped deterministic tie policy.
- Reordered object keys preserve canonical record identity; changed content,
  artifact, policy or parent under an existing idempotency key refuses.
- Missing parent, wrong tenant/project/run, stale schema/rubric/persona reference,
  mismatched artifact digest, corrupted bytes and conflicting concurrent writes
  cannot enter an accepted lineage. A root has no phantom parent.
- Missing, nonterminal, mismatched or wrong-run Runtime receipt cannot authorize
  a terminal creative revision. Timeout/response loss remains ambiguous;
  DuckTyper cannot manufacture success or blind-retry it.
- A selection never references absent scorecards, a different candidate set or
  a different vote ledger. Identical replay after restart converges.
- Synthetic votes and all derived results remain NOT-CALIBRATED. No advisory
  score becomes publication approval, real reach/retention evidence or safety
  certification. No raw credential or provider-session authority enters records.

## Exit and continuation boundary

The executing SOW names exact tests proving the chain and every adverse case,
with planted negative controls, an explicit zero-effects receipt, a restart
proof, and complete `dt verify` at the immutable reviewed head. Sparring verifies
record integrity, cross-scope isolation and inability to execute effects.
Principal accepts only independent receipts, never this charter as completion.

The Runtime execution adapter and any live vertical remain HELD until current
receipts prove both TRIAD_ACTIVATED and accepted LCA-P1C. This filing asserts
neither predicate and changes no Runtime admission or restoration work. A later
integration request binds an immutable schema and exact Runtime contract revision.

Next act: Master acknowledges on issue #412, assigns this DuckTyper-only scope,
and returns the implementation SOW/head for independent review. The parent
app-newsroom-creator-production-control stream remains open for its complete
cross-repository DoD; Phase A does not close it.

All decisions/ruling-requests for this front are filed in the SOW chain: yes.
