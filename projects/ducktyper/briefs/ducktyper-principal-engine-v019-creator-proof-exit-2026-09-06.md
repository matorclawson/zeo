---
brief: ducktyper-principal-engine-v019-creator-proof-exit
n: 01
slug: engine-v019-release-and-p0b-causal-proof
project: ducktyper
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: ACTIVE
prepared_by: 'Principal (DuckTyper) dtp2'
provenance: >-
  Operator directive and post-merge recon on 2026-09-06 at org 9673b140 and
  DuckTyper d4dbb5c2. GitHub PR 141 is merged; Git tag and Release listings were
  read live. No tag, release, provider call, or publication effect was performed.
---

# Principal brief: cut engine v0.1.9 and close the Creator causal proof

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `ACTIVE`

## Outcome and priority

This is Priority 3 and the nearest shippable exit. PR 141 is merged at DuckTyper
trunk `d4dbb5c20488e76f100f752ce67b41489624d348`. The prior exact-head review hold is
therefore discharged. The stream is not shipped: `engine/v0.1.9` has no local or
remote tag and no GitHub Release; `engine/v0.1.8` remains latest. The released P0B
producer attempt and its negative controls have not run on v0.1.9.

## Hard-byte ground

- The v0.1.9 changelog records the Nebius model repair and explicitly says P0B
  remains incomplete until the successor release executes the full causal attempt
  and required negative controls (`ducktyper@CHANGELOG.md:19-39`).
- The current tag list ends at `engine/v0.1.8`; GitHub Release listing also reports
  v0.1.8 as latest.
- `dt producer run` refuses an unreleased engine unless the P0A-only development
  override is supplied (`ducktyper@packages/zeo-creator-adapter/src/producer.ts:302-365`).
- The terminal SOW-05 continuation already names the correct sequence: immutable
  v0.1.9, launcher-routed fresh attempt, then every SOW-04 negative control
  (`projects/ducktyper/sow/zeo-creator-causal-proof/zeo-creator-causal-proof-SOW-05-successor-recon-holds-p0b-on.md:41-52`).

## Exact continuation

1. From reviewed protected trunk, run the release preflight and cut annotated
   `engine/v0.1.9` through the existing `release-cut` mechanism.
2. Require the tag-owned full release workflow to pass and publish the GitHub
   Release. A tag alone is not the release proof.
3. Use a new detached v0.1.9 checkout and a new output directory. Invoke the
   packaged `dt` launcher, never the TypeScript source entry directly.
4. Run the accepted Creator brief through the exact pinned wheel/catalog and retain
   attempt-local artifacts, command receipts, asset/font/engine identities,
   `ArtifactManifest`, Creator validation, and provider-effects-zero result.
5. Execute every SOW-04 negative control. File `SHIPPED` only if the positive proof
   and the full refusal set both pass.

## Must not

- Do not move, retag, or reinterpret v0.1.8.
- Do not use `--allow-dev-engine` as P0B evidence.
- Do not reuse either retained v0.1.8 attempt directory.
- Do not call release CI alone a causal producer proof.
- Do not mix the Creator pin refresh or rich-prop migration into v0.1.9.

## Done when

- Annotated `engine/v0.1.9` is origin-durable, its full tag-owned workflow is green,
  and the GitHub Release is published.
- One fresh launcher-routed attempt produces only causally derived bytes, validates
  through the pinned Creator wheel, and records zero provider effects.
- Every named negative control refuses for its intended reason.
- A new terminal SOW closes the existing `zeo-creator-causal-proof` chain as
  `SHIPPED`, with immutable artifact and receipt references.

## Returning-seat note

Master can commission this immediately because the review/merge prerequisite is now
grounded complete. Sparring should independently sample the released tag identity,
launcher causation, manifest byte proofs, and the complete negative-control log.
