---
sow: arch-sep
project: ducktyper
rev: a
created: 2026-07-12
updated: 2026-07-12
supersedes: none                # new thread; chains conceptually from SEAM-2-layer1-shipped.md (rev b)
schema_rev: 11                  # authored against CLAUDE.md Rev 11 (naming-convention drift flagged in E.1 below)
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform          # CANONICAL; the seam-2 worktree is a worktree OF this
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: 7ba847d63ed0b313ad0d3242ae829c3fdef748eb              # sows head this SOW was filed against (durability tripwire)
last_head_work_repo: sovereignagents-platform@09d30210f49bc03f1aaef75f03d45c1fca2308c1   # adapter commit -- LOCAL, push/merge pending Master (S4)
issue_first: true
ledger:
  - claim: comic-primitives-fail-closed-adapter
    state: SHIPPED
    commit: sovereignagents-platform@09d30210f49bc03f1aaef75f03d45c1fca2308c1
    check: "scoped gate (Scoped-Verify-Gate-Rev2, touched pkg @sa/comic-primitives): cd packages/comic-primitives && npx tsc -p tsconfig.json --noEmit -> rc0, 0 error TS; npx eslint packages/comic-primitives/src/brand/descriptor.ts --max-warnings=0 -> rc0; npx tsx packages/comic-primitives/descriptor.proof.ts -> PROOF GREEN: SA resolves 8/8 comic refs (captionBg->cardCream = hsl(40 25% 95%), golden->cream pinned delta), AIPE (no comic slice) throws fail-closed 'no comic surface'"
    gate: "Scoped-Verify-Gate-Rev2 Part A (typecheck; source-first pkg, no build) + Part B (isolated lint, touched file) + behavioral proof (fail-closed run, not presence)"
---

# SEAM-2 — Comic Adapter SHIPPED (rev a) · the fail-closed enforcement contract

> Layer 1 (`4504e024`) gave the descriptor its comic vocabulary; this unit makes
> "no comic slice => cannot render comics" real at the consumer boundary. The
> adapter is the CONTRACT only -- comic-primitives' 13 imports are NOT swapped
> here (that is conversion #2). Scoped gate green; pixel verdict deferred to the
> comic cluster. This SOW is how Master hears the unit landed.

## A. What shipped (byte-grounded)
`packages/comic-primitives/src/brand/descriptor.ts` -- a PURE, exported
`buildComicColors(d: BrandDescriptor): ComicColors`:
- **Fail-closed on the whole slice:** `if (d.comic === undefined) throw "…no comic
  surface — cannot render comics"` (brand-named). AIPE has no comic slice by
  design, so this throw is genuinely exercised, not theoretical.
- **Fail-closed per ref:** each of the 8 comic entries (`panelBorder, captionBg,
  captionText, narratorBg, narratorText, bubbleBg, thoughtBg, shoutBg`) is a
  palette-key REF resolved via `colorOf(d, ref)`, which throws on an unknown key.
  The Layer-1 schema carries no comic-ref superRefine by design (load-time
  missing-value feedback is Layer 2), so this resolution IS the ref-level guard.
- **Idiom mirrored from the bytes**, not memory: HUD's `buildHudBrand` +
  `color()` (`hud-sm-shorts/src/brand/descriptor.ts`) and conversion #1's
  `buildComicEpisodesColors` + `colorOf` (`comic-episodes/src/brand/descriptor.ts`)
  -- colocated contract, per-context `presentColor` (duplicated-not-shared, same
  judgment recorded in boundary §3.6), brand-named throws.
- `@sa/brand-descriptor` added to comic-primitives `dependencies` (an existing
  workspace package, not an external install -- not a §8 dependency checkpoint).

## B. The gate (behavior, not presence)
Scoped to the touched package per `Scoped-Verify-Gate-Rev2` (ACTIVE). comic-primitives
is source-first (`"build": echo`), so Part A is the typecheck.
- **Part A** `tsc -p tsconfig.json --noEmit` -> rc0, 0 `error TS`.
- **Part B** `eslint packages/comic-primitives/src/brand/descriptor.ts --max-warnings=0`
  -> rc0 (isolated single-file lint; avoids the bulk-run `projectService` condition, §10).
- **Behavioral proof** `npx tsx packages/comic-primitives/descriptor.proof.ts` ->
  PROOF GREEN: SA resolves 8/8 comic refs with `captionBg -> cardCream = hsl(40 25%
  95%)` (the pinned golden->cream D-delta), and AIPE throws fail-closed. This proves
  BEHAVIOR (the contract accepts/rejects correctly), not mere presence.

The proof is a standalone `tsx` run, not wired into `npm test` (comic-primitives has
a `vitest run` script but no config; conversion #1 set the run-proof precedent, and
committed-test wiring is Layer 2's charter). The ledger check names the exact runnable
command so a fresh Claude can re-verify -- the deferred-pixel verdict stays visible.

## C. Scope boundary (what this is NOT)
This is the adapter CONTRACT, not conversion #2. comic-primitives' 13 `@sa/brand/*`
source imports are UNCHANGED; the completeness-ledger `comic-primitives (13)` row is
unchanged and its acceptance grep is not yet 0. The module-scope active-brand
resolution + virtual-yaml injection land with the import swaps in conversion #2, gated
by bundle-completes (comic-primitives has no `remotion.config.ts` of its own, so the
adapter here is additive + unimported and cannot alter any bundle). The `@sa/brand`
config alias is untouched (R-alias-lifetime; alias-delete is the final phase).

## D. What was recorded, not fixed (circle of control, §7)
- **preview<->comic-episodes TS2307:** not touched, not surfaced here (isolated
  single-file lint), still routed to its owner. Unchanged.
- **Completeness-ledger prose is stale:** boundary §5 still reads "all six unconverted
  at r2" / "Converted: (none)", not refreshed after conversion #1 (r4). Flagged in the
  boundary r5 changelog for a ledger-refresh pass; NOT corrected in this unit's commits
  (comic-episodes' ledger row is conversion #1's bookkeeping, out of my scope).

## E. Open for Master (does NOT gate this SHIPPED unit)
> **E.1 -- LIVE PROPOSAL: arch-sep SOW naming convention.** The whole arch-sep chain
> uses `SEAM-2-<Name>-Rev<N>.md` descriptive naming (and older docs use the prose
> `Created/Last-updated/Status` header, not YAML frontmatter); none carry the Rev-11
> `n:` identity or the `<stream>-SOW-<n>-<slug>.md` filename. This SOW matches the live
> chain (repo wins; consistency for a resuming Claude) and flags the drift rather than
> switching the scheme mid-chain unilaterally. **Requesting a ruling:** migrate the
> arch-sep dir to the Rev-11 `SOW-<n>` filename convention (and backfill `n:`), or
> grandfather the existing `SEAM-2-*-Rev*` convention for this stream? Either is fine
> for me; I need the ruling before adopting `n:` so the linter's filename<->n check
> passes. Filed as a proposal, not a blocker -- the adapter is SHIPPED regardless.

## F. Carry-forward (smallest-next, unchanged order)
1. **Conversion #2:** comic-slides (8) -> comic-primitives (13) -- swap the source
   imports onto this adapter (`colors.*` -> `buildComicColors`-derived surface),
   inject the descriptor path + `brand-yaml.d.ts` per package, keep the alias, gate
   each by Parts A-C source-grep->0 + bundle-completes D-proxy.
2. Then render-remotion (7, incl. tokens.dead delete).
3. **Comic-cluster pixel D-verdict** when comic-episodes + comic-primitives +
   render-remotion are all converted: SA pixel with the pinned captionBg golden->cream
   delta + AIPE fail-closed surface-aware assertion.
4. office-hours-scenes (23), image (11, incl. pillarMaps + build-bundle alias).
5. Final phase: alias-delete (all six converted), gated by full-bundle render-verify.

## G. Resume pointer (fresh Claude)
Work worktree `sovereignagents-seam-2` @ the adapter commit (LOCAL, push/merge pending
Master, §4). Adapter contract placed + gate-green. Next action: conversion #2
(comic-slides -> comic-primitives import swaps against `buildComicColors`). The gate:
`SEAM-2-Scoped-Verify-Gate-Rev2.md`. The alias: `SEAM-2-Alias-Lifetime-Finding-Rev1.md`.
The boundary: `docs/BRAND-ENGINE-BOUNDARY.md` §3.7. Blocks this session: AS3-BOOT-01,
-CHAIN-02, -ADAPTER-RECON-03, -COMIC-CONSUMER-RECON-04, -GATE-MECH-RECON-05,
-DESCRIPTOR-API-RECON-06, -COMIC-ADAPTER-APPLY-09, -BOUNDARY-CHANGELOG-RECON-10,
-COMIC-ADAPTER-COMMIT-11.

## H. Changelog
- **rev a -- 2026-07-12:** comic adapter contract SHIPPED (`buildComicColors`,
  fail-closed on absent slice + per-ref) under the ratified scoped gate (typecheck +
  isolated lint + behavioral tsx proof, all green). Contract only -- conversion #2 (13
  imports) not done; ledger row unchanged. Recorded the boundary ledger-prose staleness
  (r4 not refreshed) for a follow-up pass. Flagged the arch-sep SOW naming-convention
  drift to Master as a live proposal (E.1).
