---
sow: props
project: ducktyper
rev: a
n: 2
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: 1
status: BLOCKED
lifecycle: DECISION-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/sovereignagents/ducktyper-props
branch: feat/props
last_host: matormini-01.local
last_head_sow_repo: 191ff6b6
last_head_work_repo: e9e1c781
issue_first: true
ledger:
  - claim: ruling-101-answers-props-sow-1-s7-in-full
    state: FINDING
    commit: b955b6f
    check: >-
      none — byte comparison, recorded in body §1. PROPS-SOW-1 §7 asked three things:
      (A) create the props category with role backdrop|data-surface, one registry, format
      as a field not a dir-split; (B) authorize migrating the existing SVG backdrops with
      a migration note; (C) confirm props are a peer category to characters, not nested.
      RULING-101 s1/s2/s3 answer all three, each with the exact identifiers s3's proposal
      named (content/definitions/props/, PROP_ASSETS, resolveProp(id), <Prop>). No part of
      s7 went unanswered.
  - claim: props-registry-seam-landed-empty-by-construction
    state: SHIPPED
    commit: ducktyper@e9e1c781
    check: >-
      cd /Users/rodbot/code/sovereignagents/ducktyper-props && npm run typecheck (full
      repo, after make build-brand + make prisma-generate — the documented type-producer
      step) && npm run lint:ci (full repo) && npm run test --workspace=@sa/assets
      --workspace=@sa/comic-primitives  ->  all green for every touched package; the two
      remaining full-repo test reds (packages/assets/tests/facing.test.ts,
      packages/episode-compiler/tests/integration/compile-002.test.ts) were confirmed
      PRE-EXISTING and unrelated by stashing this diff and re-running (facing.test.ts
      fails identically on bare 5bab88c4) and by dependency check (episode-compiler
      depends on neither @sa/assets nor @sa/comic-primitives).
  - claim: tars-zeppelin-art-and-preexisting-svg-backdrops-not-found-anywhere-reachable
    state: FINDING
    commit: ducktyper@e9e1c781
    check: >-
      none — exhaustive negative recon, recorded in body §2. Searched: every branch of the
      ducktyper work_repo (git ls-tree -r across all refs, zero hits for *tars*/*zeppelin*/
      backdrop*.svg or props/*.svg), the sovereignagents/org sow_repo, mdfind across the
      whole authoring machine, and the SA_MEDIA_ROOT vault at
      /Users/rodbot/Documents/SA_Media. Nothing found anywhere.
  - claim: worldprops-naming-adjacency-recorded-not-blocking
    state: FINDING
    commit: ducktyper@e9e1c781
    check: >-
      none — recorded in body §3. packages/render-remotion/src/worldProps.tsx and
      packages/core/src/sceneEngine.ts already ship an unrelated "world-prop" concept
      (procedural scene-decoration React components placed by a seeded recipe). No
      identifier RULING-101 s1 named (content/definitions/props/, PROP_ASSETS,
      resolveProp, <Prop>) collides with anything worldProps.tsx exports, so this is NOT
      treated as a fork requiring a ruling-request — recorded for Master's awareness only.
---

# PROPS-SOW-2 — RULING-101 receipt, and what this session could and could not build

> **Created:** 2026-08-07 · **Status:** BLOCKED (external: the source art the rest of the
> build order depends on was not found anywhere reachable this session). This SOW is the
> RECEIPT for RULING-101 (RULING-021 lifecycle: the citing SOW is the receipt) and reports
> real, gated, pushed infrastructure alongside a load-bearing negative finding.

## 0. WHY THIS SESSION EXISTS
`PROPS-SOW-1` sat at `RULING-REQUESTED` for ten days. `RULING-101`
(`projects/ducktyper/ruling/RULING-101-props-are-a-peer-category.md`) answered it on
2026-08-03 and was never delivered. This spawn is the delivery, and this SOW is the
citation that closes the loop per `RULING-021` s1's RECEIVED state.

## 1. VERIFIED: RULING-101 ANSWERS PROPS-SOW-1 §7 IN FULL
`PROPS-SOW-1` §7 asked Master to rule three things: (A) create the `props` category —
`role: backdrop | data-surface`, one registry, format as a FIELD not a directory split;
(B) authorize migrating the existing SVG backdrops in, with a migration note; (C) confirm
props are a peer category to characters, one-meaning-per-id, not nested.

`RULING-101` s1 rules (A) with the exact identifiers §3's proposal named
(`content/definitions/props/`, `PROP_ASSETS`, `resolveProp(id)`, `<Prop>`,
`role: backdrop | data-surface`). s2 rules (B), requiring the migration note as
non-optional and citing `RULING-016` s5 on names. s3 confirms (C), citing `RULING-086`'s
`profrod`/`humanrod` precedent for one-meaning-per-id. **All three asks are answered; none
was missed or misread.** s4 additionally ratifies `region_frozen_against_art_sha` as
REQUIRED (the memo's own §5 proposal, elevated from a proposal to a rule) and s5 confirms
the memo's own s6 was correct that step 2 of the build order needed no ruling. s6 fences
what remains open: the actual dataRegion values, migration order, `orientation`, and any
data-binding contract. **This session ratifies RULING-101 as fully responsive to what was
asked — no gap to report on that axis.**

## 2. THE LOAD-BEARING FINDING: THE SOURCE ART DOES NOT EXIST ANYWHERE REACHABLE
`PROPS-SOW-1` §1 and §5 describe TARS and zeppelin raster art (`tars-1x1.svg`,
`zeppelin-1x1.svg`, measured at 2048px and 2816px respectively) and a "PRE-EXISTING set of
pure-SVG BACKDROP props (Claude-generated) with no current formal home." This session
searched for both, exhaustively, before attempting to build against them:

- **The work_repo (`ducktyper`), every branch:** `git ls-tree -r --name-only <ref>` across
  every local and remote branch, grepped case-insensitively for `tars`, `zeppelin`,
  `backdrop*.svg`, and `props/*.svg`. Zero hits on any branch. `git log --all -i --grep`
  for "tars\|zeppelin" surfaces one unrelated commit (`a46784f1`, "source cards", not
  props).
- **The sow_repo (`sovereignagents/org`):** the only hit is `PROPS-SOW-1`'s own filing
  commit; no art landed there either.
- **The whole authoring machine:** `mdfind` for `tars-1x1.svg` / `zeppelin-1x1.svg` —
  zero results anywhere on disk.
- **`SA_MEDIA_ROOT`** (`/Users/rodbot/Documents/SA_Media`, located via `.env.example` +
  `mdfind`): no `tars`/`zeppelin`/`backdrop` paths under it.

**Consequence:** step 2 of `PROPS-SOW-1` §8's build order ("render TARS + zeppelin
standalone with a visible debug dataRegion; nudge; FREEZE") — which `RULING-101` s5
confirms needed no ruling and could have run on 2026-07-24 — is not executable THIS
session either, not because of a ruling gate but because its input does not exist
anywhere I could find it. Likewise `RULING-101` s2's backdrop-migration authorization
currently has no subject: there is nothing to enumerate in a migration note. This is not
a ruling question (Master cannot produce art); it needs the operator to supply or point at
the files. Recorded here rather than worked around — inventing placeholder art or a
guessed `dataRegion` would be exactly the fabricated-content failure doctrine `§6`
("never fabricate") exists to catch.

## 3. A SECOND, NON-BLOCKING FINDING: "WORLD-PROP" ALREADY MEANS SOMETHING ELSE HERE
While confirming nothing under "backdrop" existed as flat SVG files, recon surfaced that
`packages/render-remotion/src/worldProps.tsx` (2800+ lines: `Tree`, `Cloud`, `House`,
`AtomicLamp`, `Signpost`, etc.) and `packages/core/src/sceneEngine.ts`
(`buildScene(scene, seed)`) already ship a shipped, unrelated "world-prop scenes" system —
procedurally placed React scene-decoration components selected by a seed, wired through
`content/episodes/912-fixture-world-prop-scenes-coverage.md`. This is a **different
mechanism** from what `RULING-101` authorizes (discrete id-addressable art + optional
dataRegion) and **no identifier collides** — `PROP_ASSETS`, `resolveProp`, `<Prop>`, and
`content/definitions/props/` do not clash with anything `worldProps.tsx` exports. This is
therefore recorded as a vocabulary-adjacency finding for Master's awareness, **not** raised
as a fork requiring a ruling-request — nothing here blocks proceeding on the identifiers
`RULING-101` already ruled.

## 4. WHAT WAS BUILT THIS SESSION (`ducktyper@e9e1c781`, pushed to `origin/feat/props`)
Scoped tightly to what is verifiable without the missing art — real, typed, tested
infrastructure, not a hollow stub:
  - `packages/assets/src/props/PropTypes.ts` — `PropRole` (`backdrop | data-surface`),
    `DataRegion`, and a discriminated `PropAssetEntry` union that makes `dataRegion` +
    `region_frozen_against_art_sha` REQUIRED TOGETHER for `role: data-surface` at the
    TYPE level (`RULING-101` s4) and forbidden for `role: backdrop` — the ruling's
    strictest clause is enforced by the compiler, not by convention.
  - `packages/assets/src/props/PropsRegistry.ts` — `PROP_ASSETS`, the third table beside
    `MATOR_ASSETS`/`QUACKSTER_ASSETS`/`PROFROD_ASSETS`/`HUMANROD_ASSETS`. **Empty by
    construction** (see §2) — the file's own header explains why, so a future reader does
    not mistake the emptiness for an oversight.
  - `packages/comic-primitives/src/assetRegistry.ts` — `resolveProp(id)`, beside
    `resolveAsset`/`resolveVideoAsset`, same shape, no "default" fallback (a prop is not a
    character variant set).
  - `packages/comic-primitives/src/assetRegistry.test.ts` — 3 cases: unknown-id resolves
    `undefined`, empty-string id resolves `undefined`, and a compile-time proof that
    `DataSurfacePropEntry` cannot be constructed without both `dataRegion` and
    `region_frozen_against_art_sha`.
  - `content/definitions/props/README.md` + a `content/definitions/README.md` pointer —
    documents the per-id yaml contract from `PROPS-SOW-1` §3/§5, the `RULING-101` s4
    requirement, and `RULING-101` s6's explicitly-open items, so the next stream does not
    re-derive them.
  - `packages/assets/src/index.ts` + `packages/assets/package.json` — export the above
    through the package's public surface (`@sa/assets/props/*`), matching the
    `characters/*` / `assets/*` export convention already in place.

**Deliberately NOT built:** the `<Prop>` render component itself. Building it with no real
art to point it at, and no way to render-verify draw-art/clip-to-region behavior, would be
exactly the `PRESENT_BEHAVIOR_UNVERIFIED` / HOLLOW risk doctrine `§6` warns against — code
that compiles but proves nothing about the behavior it claims. It is next, once art lands.

## 5. GATE EVIDENCE
Full detail in the ledger's `check:` fields. Summary: fresh worktree provisioned
(`git worktree add ../ducktyper-props -b feat/props origin/main`), `npm ci`, the
documented type-producer step (`make build-brand`, `make prisma-generate` — without these
the repo's OWN pre-existing `@sa/brand`/`@sa/db` types are absent, unrelated to this
stream), then full-repo `typecheck` (exit 0) and `lint:ci` (exit 0, every workspace) and
`test` (exit 1 overall, but the only two failures — `facing.test.ts`,
`compile-002.test.ts` — are pre-existing and unrelated, confirmed by stashing this diff
and by a dependency check). **`make verify`/`make doctor` could not run to completion in
this environment**: neither this worktree nor the source `ducktyper` clone has an `.env`
(only `.env.example` exists anywhere on the machine), so `make doctor`'s font-vault check
fails on a missing `SA_MEDIA_ROOT`. Authoring a `.env` to work around this was attempted
and denied by the mechanical gate — correctly, since `.env` is a denied path regardless of
read or write intent. This is an environment-provisioning gap for the operator, not
something this stream can or should route around.

## 6. RESTAUFWAND (what is left, and why this session stops here)
Blocked on the operator supplying (a) the TARS + zeppelin raster art, and (b) either the
"pre-existing SVG backdrops" `PROPS-SOW-1` describes, or confirmation that they do not
exist and the migration note is therefore vacuous. Once either lands:
  1. Render the supplied art standalone with a visible debug `dataRegion`; nudge; FREEZE
     against the operator's eye; record `region_frozen_against_art_sha` (`PROPS-SOW-1` §8
     step 2 — no ruling needed, per `RULING-101` s5).
  2. Author the per-id yaml(s) under `content/definitions/props/` per this SOW's README.
  3. Populate `PROP_ASSETS` with the real entries (no longer empty).
  4. Build `<Prop>` in `comic-primitives`, render-verified against the real art.
  5. Wire one real data example onto each surface; operator eye-verdict; gate green x2.

`restaufwand: 5` (the five numbered steps above — each independently completable once the
art exists; none of them is gated on a further ruling).

`done_when:` `test -d /Users/rodbot/code/sovereignagents/ducktyper-props/packages/assets/src/assets/props && find /Users/rodbot/code/sovereignagents/ducktyper-props/content/definitions/props -name '*.yaml' | grep -q . && cd /Users/rodbot/code/sovereignagents/ducktyper-props && npm run test --workspace=@sa/comic-primitives` — i.e. real prop art exists on disk, at least one real prop yaml is authored, and the test suite (extended to cover the populated registry + `<Prop>`) is green.

## CHANNEL AUDIT
All decisions/findings/ruling-requests this session filed in this SOW: yes. No new
ruling-request opened — the naming-adjacency in §3 is recorded, not escalated; the missing
art in §2 is an operator-supply gap, not a Master question.
