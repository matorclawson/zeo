---
sow: T-10
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 8bbebf595671f93cadc5b8b167e46cd35ecbcd2e
last_head_work_repo: 8bbebf595671f93cadc5b8b167e46cd35ecbcd2e
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'wordStart' projects/ducktyper/sow/T-10/SOW-T10-S14-code-narrator-addendum.md → hit at line 104"
    gate: "none — recon filing, no code-landing gate applies"
---

# RECON — T-10 chain archaeology (RULING-241)

## 0. What was read

9 files, ALL read to EOF. All 9 are pre-schema (no frontmatter). Genre-first (RULING-098):
every file's body records work-state (a draft SOW, a recon dump, an addendum, an as-built
closeout) — each is a SOW by content and is read/cited identically to a schema-era file.

**Git birth order lies completely for this chain.** All 9 files were added in the SAME
bulk-import commit: `2995b5d 2026-06-16 "adding all the sows that were before there"`
(`git log --follow --diff-filter=A` on every file in the dir returns this one commit as the
add — confirmed per-file, all 9 identical). There is no line-level or per-file add-order signal
to lean on; birth order had to be reconstructed entirely from content cross-references.

**True content order**, reconstructed from supersession statements, "shipped" ledgers, and
recon-basis citations each file makes about the others:

1. `SOW-T10-phase-e6-code-block.md` — original draft SOW. Decision B (reveal-timing location)
   left open (§3.2).
2. `SOW-T10-phase-e6-code-block-rev-2.md` — Rev 2. Decision B now DECIDED (dispatcher resolves
   anchor→ms at render time, §3.1); header states "the grid/layout resolver and the live font
   wiring are still not freshly grepped" (line 6), gating E6-0.
3. `T10-E6-0-recon-dump.md` — closes E6-0. Its §1 table (lines 11-18) directly answers rev-2's
   §0.1 open-verification table row-for-row, and its §4 independently re-derives and confirms
   rev-2's dispatcher-resolves-timing design (line 65: "CodeBlockDispatcher resolves anchor → ms
   at render time"). Line 3: "E6-0 source-design recon CLOSED."
4. `SOW-T10-S14-code-narrator-addendum.md` — §14 first draft. Line 4: "The *structures* shipped
   in E6-1…E6-6 stay intact" — asserts E6-1 through E6-6 were already shipped by this point,
   which requires E6-0 (recon-dump) to have closed first (E6-0 gates the first E6-1 cut per
   rev-2 header line 6).
5. `SOW-T10-S14-code-narrator-addendum-2.md` — "Rev A — review hardening" (header line 7): drops
   the `wordStart` generation-time index from addendum-1 in favor of render-time subsequence
   matching (§3b below).
6. `SOW-T10-S14-code-narrator-addendum-3.md` — "Rev B — two-pass narration" (header line 8):
   adds pass-2 DELIVER on top of Rev A's pass-1 EXPLAIN. §14.11 table (lines 186,189) marks
   E6-1′ and E6-3.5a **SHIPPED**, E6-2′/E6-3.5b/E6-7 **not built** — a snapshot strictly between
   addendum-2 and the next file.
7. `SOW-T10-phase-e6-codenarrator-handoff.md` — "STATUS & HANDOFF," line 3: "Rev: post-E6-9
   first-render." Line 5: "This document supersedes the original T10 §14 / E6 SOW." All of
   E6-1…E6-9 plus the code-narrator service/stage now ✅ shipped (§1 table, lines 65-77) —
   strictly later than addendum-3's "not built" list. Wave 1 (i/ii/iii) and Wave 2 (E7) items
   are TODO here.
8. `SOW-T10-15-codeblock-presentation.md` — §15, line 3: "Wave 1 ... is shipped and
   eyeball-passing on episode 904 ... Wave 2 (three tarballs) is specced, not built." Wave 1's
   tarball list (§15.1, lines 31-40) includes `phase-e6-anchor-fit` and `phase-e6-grid`, neither
   named in the handoff's Wave-1 TODO list — later than #7.
9. `SOW-T10-codeblock-FINAL-as-built.md` — line 3: "Status: Shipped." Line 8: "Supersedes: every
   prior T10 draft and handoff — the two Rev 2 `phase-e6-code-block` spine SOWs, all four §14
   `CodeNarrator` revisions ... the §15 presentation handoff, and the post-E6-9 STATUS doc."
   Explicitly names and supersedes every one of files #1-8. Terminal document.

`zeo --inbox T-10` this session: `9 documents · 0 readable · 9 INVISIBLE (pre-schema)` →
`0 truly open · 0 answered-by-ruling · 0 resolved · 0 by-supersession`. No ruling was ever
requested by this chain. No `learnings/T-10/` dir exists (`ls learnings/` this session lists
20 stream dirs; T-10 is not among them). T-10 does not appear in `zeo --board` output at all
(confirmed DARK, per the spawning brief).

## 3a. DoD as first stated, and what the last rev claims

**First stated** (`SOW-T10-phase-e6-code-block.md:12`): "T10 ships `CodeBlock` — the premium
code-explanation primitive: multiline source, syntax-highlighted, with an audio-bound line
reveal (lines highlight as their anchor word is spoken, earlier lines dim), an annotated mode
(arrow + side-card sticker pointing at the active lines) and a diff mode (+/- gutter). Syntax
tokenization runs in the compiler via Shiki ... zero grammar bundles, zero Shiki, ship to any
renderer." Acceptance criteria at `SOW-T10-phase-e6-code-block.md:76-80` (4 items: harness
cases, ±1-frame audio-bound reveal, `tsc`/`lint:ci`/`make verify` green, no Shiki in the render
bundle).

**Last rev's claim** (`SOW-T10-codeblock-FINAL-as-built.md:3-6`): "Status: Shipped. The
CodeBlock pedagogical primitive, the two-pass CodeNarrator, the presentation/pacing layer, and
the supporting compiler refactor are all built and `make verify-full`-green on the real repo."
§6 "Acceptance — met" (`SOW-T10-codeblock-FINAL-as-built.md:260-274`) restates all 4 original
criteria as satisfied, plus a 5th (the validate-split refactor's behavior-preservation). The
DoD as first stated is claimed met, though the concrete mechanism changed substantially along
the way (annotated-mode arrow/sticker and diff +/- gutter — the two visual details named in the
DoD's own first sentence — are among the items in §3b that never resurface in the "as built"
acceptance list).

## 3b. Ideas raised and ABSENT from every later rev (the dropped set)

1. **Generation-time `wordStart` word-index field.** Raised `SOW-T10-S14-code-narrator-addendum.md:104`
   ("it emits `wordStart: number` per beat") and `:152` (schema field). Dropped explicitly in the
   very next rev, `SOW-T10-S14-code-narrator-addendum-2.md:109`: "Why matching, not a stored
   index (Rev A — the critical fix). A generation-time word index (`wordStart`) is brittle
   exactly where it matters: ASR tokenizes independently of how the LLM counted words ...
   **there is no stored index** in the IR." Confirmed absent from every later file: `grep -n
   wordStart` on addendum-3, the handoff, §15, and FINAL returns nothing. This is a
   well-reasoned, explicitly-stated drop (not silent) — flagged here because it is
   doctrine-shaped (§Diary below).
2. **Decision A2 — cache tokenized code to disk under `$SA_MEDIA_ROOT`.** Raised as the
   documented escape hatch in `SOW-T10-phase-e6-code-block.md:96,179,342` and repeated verbatim
   in `SOW-T10-phase-e6-code-block-rev-2.md:115,192,369` ("flag A2 as the escape hatch if block
   size becomes a problem"). `grep -n "Decision A2\|cache to disk"` across all four §14
   addenda, the handoff, §15, and FINAL → **empty**. Never revisited, never explicitly killed —
   A1 (inline tokens) simply became the only design discussed from addendum-1 onward.
3. **Annotated-mode arrow + `StickerWrapper` side-card pointing at active lines.** Named in the
   DoD's own opening sentence (`SOW-T10-phase-e6-code-block.md:12`) and specified in detail at
   `:233` ("an arrow + a `StickerWrapper`-wrapped side-card pointing at `annotation.targetRows`")
   and `:243`; repeated in rev-2 at `:12,260,270`. `grep -n "StickerWrapper\|arrow"` across the
   handoff, §15, and FINAL → **empty** (§15's all-present highlight/dim reveal model,
   `SOW-T10-15-codeblock-presentation.md:80`, appears to have superseded the arrow/sticker
   concept, but no document ever says so explicitly).
4. **`staticHold`/`neutral-hold` prop and harness case.** Planned as one of the E6-6 deliverable
   harness cases in `SOW-T10-phase-e6-code-block.md:72,235,245,267,296` and rev-2's matching
   lines (`:262,272,294,323` — "the `neutral-hold` case ... for the `@sa/render-diagnostics`
   pixel-diff convention"). `grep -n "neutral-hold"` across the handoff, §15, and FINAL →
   **empty**. FINAL's own acceptance list (`SOW-T10-codeblock-FINAL-as-built.md:262-263`) names
   exactly 4 harness cases (annotated TS, annotated Python w/ skipped lines, diff, all-at-once)
   — no neutral-hold, no staticHold.
5. **Per-line `diffKind` (`add`/`del`/`context`) and the diff-mode "+/- gutter" visual.** Spec'd
   at `SOW-T10-phase-e6-code-block.md:175,188,221,234,328`, mirrored in rev-2, and confirmed
   present in the E6-0 recon's schema draft (`T10-E6-0-recon-dump.md:101`). `grep -n "diffKind"`
   across the handoff, §15, and FINAL → **empty**. The `mode: annotated|diff` enum survives into
   FINAL's IR description (`SOW-T10-codeblock-FINAL-as-built.md:137`), but the per-line
   diff-rendering mechanism and gutter visual are never confirmed built anywhere after rev-2.
6. **Character "auto-flow to the opposite column."** The original grid-mode design: the moment's
   `gridMode` signal would drive the placement resolver to auto-flow existing characters to
   whichever column the code panel didn't occupy (rev-2:`26,132,202,227,340`). The E6-0 recon
   explicitly deferred it — `T10-E6-0-recon-dump.md:44`: "ship the code dispatcher rendering
   into a fixed `panel` half first ... and treat auto-flow + a real split-screen/grid resolver
   as a separate, later piece," and `:159` lists it as an E6-7 sub-item. `grep -n "auto-flow"`
   across the handoff, §15, and FINAL → **empty**. What actually shipped (`phase-e6-grid`,
   `SOW-T10-15-codeblock-presentation.md:40-51`) is a different mechanism — a per-beat
   tall(3×2)/wide(2×3) layout **choice** with the character in a fixed cell of whichever grid is
   picked — not characters flowing to whichever column the panel isn't in. No document states
   that auto-flow was abandoned in favor of the dynamic grid; the dynamic grid simply appears
   with no reference back to the auto-flow concept it replaces.

## 3c. Claims asserted without a runnable check

This chain predates the SOW schema's `check:` keystone — no ledger entries exist to grade
directly. Representative prose claims of "shipped"/"green" with no command output or artifact
path pasted into the document itself:
- `SOW-T10-phase-e6-codenarrator-handoff.md:87`: "`make verify-full` is **green** as of this
  session." — asserted; no test/build log shown.
- `SOW-T10-codeblock-FINAL-as-built.md:3-6`: "Status: Shipped. ... all built and
  `make verify-full`-green on the real repo." — asserted; the document's own §6/§10 restate the
  claim in prose but no run is pasted.
- `SOW-T10-codeblock-FINAL-as-built.md:111`: "`phase-e7-anchored-group` (→ r3) ... 8
  pure-insertion edits across 4 files; no schema bump, no renderer edit." — a specific,
  falsifiable count (8 edits, 4 files) stated with no diff or file list shown.
- `SOW-T10-codeblock-FINAL-as-built.md:117`: "Operator gate green: **typecheck + lint:ci +
  92/92 tests + fixture compile + `make verify-full`**." — five distinct behavioral claims
  bundled into one sentence, none with pasted output; `PRESENT_BEHAVIOR_UNVERIFIED` by CLAUDE.md
  §6's standard (the era's own doctrine had not yet mandated the `check:` field — a factual gap
  in the record, not necessarily an accusation that the runs didn't happen).

## 3d. Open questions answered in prose

- Rev 2's §0.1 table (`SOW-T10-phase-e6-code-block-rev-2.md:24-28`) poses four "must verify
  against the live repo (E6-0)" questions. All four answered in `T10-E6-0-recon-dump.md`'s §1
  table:
  - Q: orchestrator seam / stage order (rev-2:24) → A: "TRUE. `orchestrator.ts` `compile()` runs
    resolve (stage 4) → `runResolveOverlaysStage` ... `resolve-code-blocks` slots in beside
    resolve-overlays" (`T10-E6-0-recon-dump.md:13`).
  - Q: where word timings become available (rev-2:25) → A: "FALSE, as the SOW now assumes ...
    word timings are mutated onto the already-emitted IR by a stage that runs after `compile()`"
    (`T10-E6-0-recon-dump.md:14`).
  - Q: the grid/panel/auto-flow mechanism (rev-2:26) → A: "Partially. No `gridMode` field exists
    yet ... but the rendering of panels is a stub" (`T10-E6-0-recon-dump.md:15`).
  - Q: `SCHEMA_VERSION` conflict — 2 vs 4 vs 5 (rev-2:27) → A: "**5.** `constants.ts:220 export
    const SCHEMA_VERSION = 5`" (`T10-E6-0-recon-dump.md:16`).
  - Q: JetBrains Mono font wiring (rev-2:28) → A: "`fonts.mono` **ALREADY EXISTS**"
    (`T10-E6-0-recon-dump.md:18`).
- Open impl-gate (a) — "translate reword vs bypass" — raised `SOW-T10-S14-code-narrator-addendum.md:214`,
  narrowed (not closed) in addendum-2:`228`, and finally closed in
  `SOW-T10-S14-code-narrator-addendum-3.md:202`: "(a) Translate reword — **MOOT under Rev B.**
  `05.4` produces both dialects; `05.5-translate` skips code-narrator events (§14.3). **Closed.**"
- §15.6.c's open question — whether the act-spanning anchored-group panel needs a new IR field
  (`SOW-T10-15-codeblock-presentation.md:152`: "If it needs an IR field, stop and confirm") — is
  answered in `SOW-T10-codeblock-FINAL-as-built.md:111`: "no schema bump, no renderer edit
  (carried events omit narrations → `resolveCodeBlockReveal` returns all-at-once = held)."

## 3e. Blocked / held / deferred items, and whether a ruling landed

No item in this chain is ever framed as `RULING-REQUESTED`, and `zeo --inbox T-10` confirms
zero traffic (0 open / answered / resolved) — this chain predates the ruling-citation
convention entirely. Items still open at the chain's terminal document, never resolved within
the chain:
- **`SCHEMA_VERSION` cross-track relay to Phase-MS** (`SOW-T10-codeblock-FINAL-as-built.md:336-343`,
  §9.1, explicitly headed "open, action needed"): live IR is at 8; the parallel Phase-MS SOW is
  flagged stale (declares `SCHEMA_VERSION=7` frozen). FINAL states "this is the one item
  requiring cross-team comms before MS touches the schema or goldens" — no confirmation this
  happened is present anywhere in this chain.
- **Beat→line accuracy in `05.4-narrate-code`** (`SOW-T10-codeblock-FINAL-as-built.md:346-348`,
  marked "★ highest value"): flagged as early as
  `SOW-T10-phase-e6-codenarrator-handoff.md:154-160` (§2.4) and restated unresolved in FINAL's
  forward plan.
- **Narrator audition** (`SOW-T10-codeblock-FINAL-as-built.md:349-352`): "fill real Rime
  voiceIds in `narrator-palette.yaml` (human task; do not fabricate voiceIds)" — explicitly
  named a human checkpoint (CLAUDE.md §8 category 2), never closed within the chain.
- **Right-panel character mirror bug** (`SOW-T10-codeblock-FINAL-as-built.md:353-354`):
  "profrod's sprite + 'Rod' label render mirrored even with `flip:false`. Pre-existing; fix when
  next touching layout." First flagged `SOW-T10-phase-e6-codenarrator-handoff.md:455-457`,
  restated at `SOW-T10-15-codeblock-presentation.md:113`, still open in FINAL.
- **`focus`/`lang` enrichment** (`SOW-T10-codeblock-FINAL-as-built.md:355-356`): authored `focus`
  never reaches the compiled `codeBlockVisual` event; "inert until wired." Never resolved.

## Diary

Filed — three doctrine-shaped ideas surfaced in §3b/§3c, grounded in citations above.
