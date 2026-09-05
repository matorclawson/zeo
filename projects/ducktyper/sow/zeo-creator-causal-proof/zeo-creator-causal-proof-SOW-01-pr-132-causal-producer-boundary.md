---
sow: zeo-creator-causal-proof
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: The new Principal brief is lint-clean, committed, remotely preserved, and
  circulated before PR 132 changes.; `dt producer run --brief ./accepted-content-brief.json
  --output ./attempt-output` → One released attempt emits only fresh causal bytes,
  real gate receipts, and a Creator-valid manifest without provider effects.; All
  named substitution, digest, identity, brand, media, attestation, placeholder, and
  post-proof mutation negative controls refuse.
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: intake:2026-09-05-ducktyper-pr132-causal-producer-proof
---

# SOW-01: PR 132 causal producer boundary and immutable proof

_Promoted from intake `intake/2026-09-05-ducktyper-pr132-causal-producer-proof.md` (grounded proposal)._

## Problem

The current integration can bless unrelated existing bytes and invented gate success as if an accepted Creator brief caused them.

## Desired invariant

No ArtifactManifest is eligible for production review unless one attempt bound to exact public and private schemas, immutable engine/assets/fonts identities, and one brief caused every enumerated output and every positive attestation is backed by a digest-bound command receipt.

## Approach

- Preserve the installed-wheel, exported-schema, opaque-extension, public-manifest, review, destination-variant, and provider-free plumbing.
- Replace the handwritten partial brief validator with validation against the exact installed public contract and current canonical digest.
- Define a real private extension schema and digest; lower to DuckTyper id, slug, title, targets, cast, brand, and Story conventions.
- Implement dt producer run as orchestration over an isolated attempt workspace and existing derive and governed run kernels.
- Replace free artifact inputs and SA_MEDIA scans with attempt-local output enumeration plus before and after censuses.
- Replace asserted attestations with an allow-listed gate registry and command receipt artifacts; unknown required checks refuse.
- Land the fail-closed implementation without calling P0 complete, cut an immutable release containing it, then execute and file the causal proof from that release.
- Repair writers-room identity, timeout, draft lifecycle, and memory in a separate immediate packet before creative-runtime migration.

## Files expected to change

- `packages/zeo-creator-adapter/**`
- `packages/cli/src/commands/producer.ts`
- `packages/cli/src/catalog.ts`
- `services/character-agents/orchestrator/src/orchestrate_episode.py`
- `services/character-agents/shared/**`

## Non-goals

- Provider publication effects
- Public campaign or strategy abstractions before P0 and P1
- DuckTyper-specific cast names in ZEO Runtime
- Claiming a development branch is an immutable production engine

## Grounded observations

- PR 132 scans SA_MEDIA_ROOT and selects pre-existing files rather than outputs caused by its brief. (`/private/tmp/ducktyper-zeocreator-integration-20260905/scripts/zeo-creator-integration-proof.py:146-155`)
- PR 132 constructs result true for every requested attestation without executing a gate. (`/private/tmp/ducktyper-zeocreator-integration-20260905/packages/zeo-creator-adapter/src/adapter.ts:244-253`)
- PR 132 lowers target singular and omits DuckTyper targets and id frontmatter. (`/private/tmp/ducktyper-zeocreator-integration-20260905/packages/zeo-creator-adapter/src/adapter.ts:178-200`)
- DuckTyper brief-derive requires a non-empty targets array. (`/private/tmp/ducktyper-zeocreator-integration-20260905/packages/cli/src/ops/brief-derive.ts:31-60`)
- DuckTyper HUD and comic lowering require id, slug, title, and a non-empty Story section. (`/private/tmp/ducktyper-zeocreator-integration-20260905/packages/narrative-author/src/brief-to-comic-slides.ts:289-310`)
- DuckTyper already has a staged, hash-observing, review-pending episode run kernel. (`/private/tmp/ducktyper-zeocreator-integration-20260905/packages/cli/src/commands/run.ts:647-837`)
- Release-cut refuses branch heads and can freeze only commits already on origin main. (`/private/tmp/ducktyper-zeocreator-integration-20260905/packages/cli/src/commands/release.ts:183-198`)
- The current writers room admits placeholder drafts, omits timed-out participants, sends empty memory, and uses process-randomized slug identity. (`/private/tmp/ducktyper-zeocreator-integration-20260905/services/character-agents/orchestrator/src/orchestrate_episode.py:110-300`)

## Interpretations

- PR 132 proves contract-envelope plumbing but is incompatible with the real DuckTyper brief boundary and proves no causal production.
- The producer should orchestrate existing DuckTyper run kernels and emit receipts rather than introduce parallel renderers.
- A released causal proof cannot precede landing the producer implementation under the current release contract; P0 must have a code-admission stage and a later immutable-release proof stage.
- Writers-room correctness is immediate but belongs to a separate atomic packet from producer-boundary repair.

## Done when

- inspection: The new Principal brief is lint-clean, committed, remotely preserved, and circulated before PR 132 changes.
- command: `dt producer run --brief ./accepted-content-brief.json --output ./attempt-output` expect One released attempt emits only fresh causal bytes, real gate receipts, and a Creator-valid manifest without provider effects.
- inspection: All named substitution, digest, identity, brand, media, attestation, placeholder, and post-proof mutation negative controls refuse.

## Hold

Implementation is held pending review of Principal brief 02. No change to PR
#132 is authorized by this promoted intake alone.
