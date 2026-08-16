---
sow: T-6
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 87703cb
last_head_work_repo: 87703cb
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'T14' projects/ducktyper/sow/T-6/T6_SOW_phase-e2-paper-anchor.md → hit at line 374; grep -n 'T14' projects/ducktyper/sow/T-6/T6-source-card-SOW.md → no match (absent from the final, most-superseding chain document)"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — T-6 (`phase-e2-paper-anchor` → source-card pivot)

RULING-241 chain-archaeology program. This stream was DARK (`pre-schema`, confirmed via
`zeo --locate T-6`: "latest: none carry an integer n: - walk the chain by hand"; `zeo --triage .`
lists it under `pre-schema ducktyper/T-6 (5 files)`). 5 files, NONE carrying schema frontmatter,
NONE carrying a dated §5 status header — pure pre-schema prose throughout. All 5 read to EOF this
session (183 + 376 + 216 + 293 + 542 = 1610 lines total, per `wc -l`). Count matches disk (`ls`
shows exactly 5 files in the dir).

`zeo --inbox T-6`: 5 documents, 0 readable by the board (all pre-schema/invisible), 0 open ·
0 answered-by-ruling · 0 resolved · 0 by-supersession — no ruling-request machinery ever touched
this chain. No `learnings/T-6/` dir exists (checked via `find`).

## Birth order — git corpus-entry order is a single tie, content order breaks it

`git log --diff-filter=A --format='%h %ad %s' --date=short` on each of the 5 files returns the
**identical** commit for all five: `9ea53bc 2026-08-02` (the `projects/` restructure). `--follow`
resolves all five to the same earlier bulk-import commit too: `2995b5d 2026-06-16 "adding all the
sows that were before there"`. Git birth order is **useless** here — five files, one shared
corpus-entry commit, exactly the lie this program's method warns about. True order is recovered
from each document's own supersession claims and one embedded timestamp:

1. **`SOW-T6.md`** — "Tarball Specification: T6 `phase-e2-paper-anchor`" (line 1). No status
   header, no dated claims. Named explicitly as "the original single-primitive spec" by every
   later document (`SOW-T6-status-handoff.md:6`, `T6-source-card-SOW.md`'s "original tarball
   spec"). Assumes an overlay pipeline spine already exists — it did not (confirmed by the next
   doc's recon).
2. **`T6_SOW_phase-e2-paper-anchor.md`** — line 4: `**Supersedes:** the original single-primitive
   T6 tarball spec (which assumed an overlay spine already existed — it does not; see §1).`
   Self-dates via its own recon-basis filenames, line 6: `t6-recon-20260601-224948.txt` /
   `t6-recon2-20260601-230752.txt` → 2026-06-01. Status line 3: "Revised — Decision B locked
   (stable placement); ... Decision A ... remains open." Nothing shipped yet at this rev (T6-1..
   T6-9 are a *plan*, §9).
3. **`SOW-T6-status-handoff.md`** — line 3: "Where this doc and the prior SOWs disagree, this doc
   wins — it reflects what is actually committed and verify-full-green." Line 5-7 explicitly names
   both priors as "now historical": the original single-primitive spec, and "SOW — T6 ·
   phase-e2-paper-anchor (Revised, Decision B locked)" = doc 2 above. Status table (lines 17-29):
   T6-1 through T6-4-wiring shipped/committed, T6-5 "verify-full green (pending commit)", T6-6
   marked **next**. No absolute date embedded, but its title carries no "post-T6-N" rev marker,
   consistent with an earlier position than doc 4.
4. **`T6-HANDOFF-SOW.md`** — title line 1: "STATUS & HANDOFF (Rev: post-T6-7)". Line 6: "It
   supersedes any earlier T6 handoff" (= doc 3, which stopped at T6-5). §9 (lines 216-246) shows
   T6-6, T6-7, T6-8, and harness ergonomics DONE; T6-9 "NOT STARTED"; T6-10 BLOCKED on Decision A.
5. **`T6-source-card-SOW.md`** — title line 1: "phase-e2 Overlay Visuals → Source-Card Pivot —
   STATUS & HANDOFF". Line 3: "Rev: post-T6-9, source-card pivot locked... This document
   supersedes all earlier T6 handoffs and specs — where it disagrees with the original tarball
   spec, the Decision-B SOW, or the post-T6-7 handoff, this wins" — naming docs 1, 2, and 4 by
   description, transitively superseding doc 3 as well. Embeds the chain's only absolute
   timestamp, line 57: `2026-06-03T15:05:51Z` (the T6-fix apply time), confirming this is the
   latest-dated document. Status table (lines 46-64): T6-1..T6-9 all shipped/green, T6-10
   CANCELLED, and the new SC-1..SC-5 chain all **todo/next** — none of the pivot's own work has
   shipped as of this document.

**True birth order: `SOW-T6.md` → `T6_SOW_phase-e2-paper-anchor.md` → `SOW-T6-status-handoff.md`
→ `T6-HANDOFF-SOW.md` → `T6-source-card-SOW.md`.** Every step is confirmed by an explicit,
named supersession claim in the succeeding document — no filename or git-order guessing was
needed once the prose was read.

## 3a — The DoD as first stated, and what the last rev claims

**First-stated** (`SOW-T6.md:1,3`): "Introduce the `paper-anchor` primitive to drop recognizable
arXiv paper screenshots into the frame... operationalizes the Sticker Policy: real screenshots
are permitted *only* for recognition anchors... while pedagogical explanations must use native
primitives." The mechanism specified is a live Playwright screenshot of `arxiv.org/abs/<id>`
(`SOW-T6.md:82-87`).

**Last rev's claim** (`T6-source-card-SOW.md:22-40`): the screenshot mechanism it was built to
ship is now judged a failure — "the rendered result is a dud: the full arXiv abstract page,
shrunk to sticker size on a 9×16 mobile frame, is an unreadable decorative prop (see Episode 903
render)" (line 26). The DoD is redefined mid-chain: "stop screenshotting. Render our own source
cards from authored YAML" (line 29-30), generalizing `paper-anchor` into a `source-card`
primitive with `arxiv`/`x` presets. **At the chain's end this new DoD is unshipped**: the status
table (lines 60-64) marks all five `SC-*` tarballs `⬜ todo`/`⬜ next`, and §7 (lines 335-346)
states recon must run and "build nothing" before `SC-1` is even cut. The original DoD (arXiv
screenshot anchor) is fully shipped and green (T6-1..T6-9, lines 48-58) but explicitly disowned
as inadequate by the same document that reports it shipped.

## 3b — Ideas raised and dropped

**i. IR consolidation deferred to a "T14" concern.** Raised `T6_SOW_phase-e2-paper-anchor.md:374`:
"IR consolidation of `overlays`/`paperAnchor` into the unified schema is a **T14** concern
(compile-integration); T6 adds them incrementally." `grep -n "T14"` across every later file in
this chain (`SOW-T6-status-handoff.md`, `T6-HANDOFF-SOW.md`, `T6-source-card-SOW.md`) returns
zero hits — the referenced follow-up stream is never named again, and the source-card pivot
(which *does* touch IR consolidation territory, adding a `source-card` member and debating
whether to collapse `paper-anchor` out of the IR enum, `T6-source-card-SOW.md:218-224`) does not
cite T14 or explain why it no longer applies.

**ii. `typescript-eslint` `projectService` migration.** Raised `T6-HANDOFF-SOW.md:194-197`:
"Noted-not-done: typescript-eslint is 8.59.3, which supports `parserOptions.projectService` —
migrating from the ~30-entry hand-maintained `project: []` array would kill this whole
false-positive class repo-wide. Its own branch + verify-full; explicitly NOT bundled into feature
work." `grep -n "projectService"` in `T6-source-card-SOW.md` (the only later file) → no match.
Explicitly scoped out at the time it was raised ("NOT bundled into feature work"), but never
recorded as picked up, scheduled, or abandoned anywhere later in this chain.

**iii. Squash three near-identical early commits.** Raised `T6-HANDOFF-SOW.md:268-270`:
"Optional history tidy: three near-identical early commits (`a2bc1211` / `907d5b47` /
`78e74234`, all 'phase-e2 overlay wiring'...) can be squashed via `git rebase -i
origin/feat/54-arxiv`." Explicitly marked "Optional polish, not a blocker." `grep -n "squash"` in
`T6-source-card-SOW.md` → no match. Minor, but never mentioned again.

**iv. `normalize-stickers` — a build gated on an unmade decision.** Raised
`SOW-T6-status-handoff.md:76` and restated `T6-HANDOFF-SOW.md:225-232`: "**DEFERRED, needs a
DECISION, not a build.** There is NO sticker source convention in the codebase... Before
building it, someone must specify: (a) where author sticker source images live, (b) how an
authored `source` string maps to a source file, (c) the transform to `anchors/<cacheKey>.png`."
`grep -n "normalize-stickers"` in `T6-source-card-SOW.md` → no match, even though
`sticker-image` itself is explicitly carried forward unchanged by the pivot
(`T6-source-card-SOW.md:208`: "`sticker-image` is **untouched**"). The decision this idea was
waiting on is never made anywhere in the chain, and the idea itself is not restated as still
pending in the final document.

**v. `seedRotation(seed, factor)` sticker-tilt mechanism.** Raised
`T6_SOW_phase-e2-paper-anchor.md:60,211`: "Deterministic tilt via `seedRotation(seed, factor)`
from `stickerUtils.ts`... `<StickerWrapper rotation={seedRotation(seed, 1.2)} strength="full">`."
Still spec'd as the intended shape in `SOW-T6-status-handoff.md:136,138` ("wrapped in
`<StickerWrapper strength="full" rotation={seedRotation(seed,1.2)}>`"). Vanishes as a plan and is
overridden by the as-built fact recorded in `T6-HANDOFF-SOW.md:150-153`: "`rotation` is a plain
number (NOT the older SOW's `seedRotation(seed,1.2)`)." Reason given is only that this is what
was actually built ("copied verbatim from VideoOverlay"), not a design rationale for abandoning
the deterministic-seed approach.

**vi. `<TITLE_BLOCK_SELECTOR>` element-crop capture mode.** Raised
`T6_SOW_phase-e2-paper-anchor.md:149,155,364` as the `header-crop` capture mechanism (a tunable
DOM selector against the arXiv abstract page, flagged as an unverified watch-item). Declared
"moot" in `SOW-T6-status-handoff.md:73` when the as-built capture turned out to be full-page
(`fullPage: true`, no element selector, "operator decision in T6-3"). Finally retired outright by
`T6-source-card-SOW.md:306-308` as part of "What the pivot RETIRES": "the arXiv live screenshot...
including the `<TITLE_BLOCK_SELECTOR>` watch-item and arXiv DOM/rate-limit risk." Unlike i-iv,
this one **is** explained at every step it changes — recorded here for completeness, not as a
silent drop.

## 3c — Claims asserted without a check

- `SOW-T6-status-handoff.md:17-24` (status table): six tarballs (T6-1 through T6-4-wiring) marked
  "✅ shipped, committed, verify-full green" — no pasted command output, log, or commit-diff
  accompanies any row in this document.
- `T6-HANDOFF-SOW.md:219-224` (§9 roadmap): T6-6/T6-7/T6-8/harness-ergonomics all marked "DONE...
  Committed" — again asserted table entries, no runnable check pasted in this file. Line 222 does
  qualify one row ("operator confirmed verify-full green") but that qualifier is absent from the
  other three DONE rows on the same list.
- `T6-source-card-SOW.md:48-58` (status table): nine tarballs plus a harness cut marked "✅
  shipped, committed, green"; line 58 additionally asserts Episode 903 "renders end-to-end" and
  line 85 asserts "Renders correctly" — none of these carry a pasted render log or gate output in
  this document. `T6-source-card-SOW.md:492` names one specific known-failing pre-existing test
  pair (`@sa/studio` audio disk-cache LRU eviction) as "confirmed unrelated" by the operator, which
  is the one place in the whole chain a verification claim cites an operator confirmation by name
  rather than asserting bare.

## 3d — Open questions answered in prose

- `T6-source-card-SOW.md:503-508` (§12): the implicit question "is it acceptable to render a card
  that looks screenshotted from a real outlet but contains fully hand-authored, unverified
  content (a fake tweet, a fake headline)?" is answered in prose, not by a guardrail or ruling:
  "The operator accepted this (decision 5: authored authenticity, no provenance). No guardrail is
  built; flagged here so it's a conscious standing choice, not an oversight." The chain records
  this as a standing, unenforced risk at its own tail — no later document exists to check whether
  it was revisited.

## 3e — Blocked / held / deferred to a ruling

`zeo --inbox T-6` returns 0 open · 0 answered-by-ruling · 0 resolved · 0 by-supersession — no
formal ruling ever engaged this chain; every "open decision" in it was addressed to the operator
directly, never filed as a ruling-request.

1. **Decision A (`first-page` PDF→raster).** Raised `T6_SOW_phase-e2-paper-anchor.md:64-70` as
   "STILL OPEN" with three named options (A1 defer / A2 poppler / A3 pdfium), continuing "This SOW
   continues to assume A2" as a working default. Restated open in `SOW-T6-status-handoff.md:159-
   166` and `T6-HANDOFF-SOW.md:243-246` ("BLOCKED on Decision A (operator's call)... Not yet
   chosen"). **Never resolved by an operator pick anywhere in this chain** — instead the whole
   question is mooted by the source-card pivot, which retires it outright:
   `T6-source-card-SOW.md:39-40,306-312` ("the entire deferred PDF-raster decision (Decision A /
   E251 / T6-10) are **retired**... entirely cancelled. No poppler, no pdfium, no PDF
   rasterization."). The decision was closed by architecture change, not by being answered.
2. **The `@sa/image` SSR→PNG contract and the current `overlayCacheKey`/`04-resolve` signature.**
   `T6-source-card-SOW.md:335-338` (§7, "Pending recon — RUN BEFORE CUTTING SC-1"): "Two unknowns
   must be pinned against current bytes... Build nothing [until these return]" (line 338). This is the chain's
   final document, and both items are stated as unresolved at the point the chain stops — the
   entire `SC-1` tarball, and by extension the redefined DoD (3a), is gated on recon that has not
   yet been run inside this chain.
