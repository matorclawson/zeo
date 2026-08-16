---
sow: render-quality
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: SOW-phase-rq-render-quality-probe-Rev-A.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 1f0cb0c
last_head_work_repo: 1f0cb0c
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'KB recon confirms' projects/ducktyper/sow/render-quality/SOW-phase-rq-render-quality-probe-Rev-A.md → hit at line 29"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — render-quality (`phase-rq-render-quality-probe`, Rev A)

RULING-241 chain-archaeology program. This stream is DARK on the board (`zeo --triage` reports
`UNKNOWN-rev  ducktyper/render-quality`; `zeo --board | grep render-quality` shows
`UNKNOWN  UNKNOWN  -`). It is a **single-file chain**: one file on disk,
`SOW-phase-rq-render-quality-probe-Rev-A.md`, 119 lines, read to EOF this session. `zeo <file>`
confirms the file already carries schema frontmatter (migrated 2026-08-02 by `gemma4:latest ·
sow-lint 0.25.0`) but is WARN-pending-promote: `n: unknown - pre-schema prose` with a legacy
filename, and `schema_rev:16 < canonical 17`. That WARN state — not missing frontmatter — is why
the board can't assign a numeric LATEST; this recon/stub pair is what makes it board-visible.

## Birth order

`git log --diff-filter=A` on the current path returns only the restructure commit; `git log
--follow` recovers the true history: `2995b5d 2026-06-16` (added, matches the file's own
`created: 2026-06-16`) → `a0ed539 2026-07-16` (moved into `ducktyper/`) → `9ea53bc 2026-08-02`
(projects/ restructure) → `7abb349 2026-08-02` (archive-arch batch-1 schema migration, frontmatter
added, body untouched — `ARCHIVE-ARCH-SOW-18-batch-1-migration-and-two-tool-defects.md:107-147`
records this file as one of five migrated that batch, disposition "HANDOVER / HANDOVER — agrees").
One file, one logical revision, four commits of custody — no internal rev-b/rev-c exists anywhere
in this dir (`ls projects/ducktyper/sow/render-quality/` → the one file only).

`zeo --inbox render-quality`: 1 document, all readable, 0 open · 0 answered-by-ruling · 0 resolved
· 0 by-supersession — no ruling-request machinery ever touched this stream. No
`learnings/render-quality/` dir exists (`find … -ipath '*learnings*render-quality*'` → nothing).

## 3a — The DoD as first stated, and what the last rev claims

Since N=1, "first stated" and "last rev claims" are the same bytes. `SOW-phase-rq-render-quality-
probe-Rev-A.md:17`: "**Status:** NEW program, handed off from Phase FX/BR. Owned by the receiving
Claude." The DoD, stated at `:32-36`: build a render-time measurement-and-correction loop
(recolor rendered elements to detect sub-pixel defects, then make targeted geometric corrections),
split out from Phase BR because it is "a different discipline from, and much larger than, the
bubble redesign." The immediate, concrete first act is stated at `:115-119` (§7): make the
seam-probe a proper OFF-by-default debug flag in `SpeechBubble.tsx`, render the 905 side fixture
with it ON, confirm `sa-probe-harness.mjs --axis=side … --json` reports real magenta bboxes — then
RQ-02 (the correction loop) "is the program proper."

**The chain's own last word is the handoff itself, never advanced.** `status: HANDOVER` /
`lifecycle: HANDOVER` is the frontmatter's own terminal claim (added at migration, agreeing with
the body's `:17` — `ARCHIVE-ARCH-SOW-18:147` independently verifies this agreement). No file in
this dir records RQ-01 being built, the fixture being rendered, or the harness reporting real
bboxes.

**External corroboration of the chain's origin (source of its central factual claim), not owned by
this stream:** `SOW-phase-rq-render-quality-probe-Rev-A.md:29-30` asserts "KB recon confirms: zero
`#FF00FF` in `SpeechBubble.tsx`, not in the applied-tarballs log" — this is a close paraphrase of
`projects/ducktyper/sow/speechbubble/SOW-phase-br-bubble-redesign-Rev-E.md:189`, "the magenta
seam-probe … that BR-T's pixel-scan measures is **gone from the tree** — zero `#FF00FF` in
`SpeechBubble.tsx`, not in the applied-tarballs log," and Rev-E:196-197 is the literal handoff act:
"Handed off: `SOW-phase-rq-render-quality-probe-Rev-A.md`. RQ inherits BR-T's working measurement
half." So render-quality's founding finding is not independently re-derived in this file — it is
carried over from a sibling chain's recon, uncited by filename inside render-quality's own bytes.

**No evidence anywhere in the corpus that RQ-01/02/03 were ever picked up.** `grep -rln
'RQ-01\|RQ-02\|RQ-03' --include='*.md' .` returns only this file itself, the archive-arch
migration record, and one later Sparring memo (see 3e). `grep -rn 'SEAM_PROBE' --include='*.md'
.` returns only this file's own proposal at `:59` — the flag was never built anywhere the corpus
can see.

## 3b — Ideas raised and dropped

**Not applicable in the strict within-chain sense.** N=1: there is no next rev of this stream to
check a proposal's absence against, so the "raised in rev X, absent from rev X+1" test cannot run.
Everything in the file (RQ-01, RQ-02, RQ-03) is simultaneously "raised" and "never carried
forward," because no rev ever followed. Recorded here rather than left silent, since a reader
might otherwise assume 3b was skipped by omission rather than by this file's own topology.

**The nearest analogue — RQ-03 named, explicitly out-of-scope, never actioned:** `:82-86` (§4)
"generalize beyond the bubble seam … Out of scope for Rev A; noted so the architecture doesn't
foreclose it." No `render-quality`-owned file ever returns to it. It resurfaces only in another
stream's document (3e).

## 3c — Claims asserted without a check

- `:42-49` — "`scripts/sa-probe-harness.mjs` (shipped, FX-owned, `phase-br-probe-harness-1`): the
  honest measurement core … it is correct and validated (synthetic-PNG goldens)." This file is
  pre-schema-authored (no `ledger:`, confirmed by `zeo` output showing only the migration-added
  claim) — the SHIPPED/validated assertion carries no inline, runnable check anywhere in this
  file's own bytes. (Corroborated outside this chain at
  `speechbubble/SOW-phase-br-bubble-redesign-Rev-E.md:93`, "BR-T (`sa-probe-harness`) — BUILT,
  VALIDATED, SHIPPED" — but that check, if it exists, lives in BR's chain, not RQ's.)
- `:29-30` — the "KB recon confirms" claim (see 3a) is asserted with no re-runnable grep command
  in this file; its source command, if any, lives only in the sibling BR chain.
- `:63` — the proposed probe recipe, `fill="#FF00FF" fillOpacity="0.6"`, is stated as the
  recoloring plan with no cross-check against a directly relevant, already-paid-for pitfall
  recorded in a sibling chain: `speechbubble/SOW-phase-fx-side-tail-finish-Rev-A.md:232-233` —
  "SUSPECT YOUR OWN PROBE/THRESHOLD/THEORY before the fixture. A magenta detector assuming pure
  `#FF00FF` matched nothing because the 0.6-opacity probe renders to `(254,100,252)`. The fixture
  was never wrong — the detector was." RQ-01's design, as written, specifies the exact
  color+opacity combination that sibling chain already found does not survive rendering as pure
  `#FF00FF`. This is a genuine gap in the chain's own bytes, not a resolved question — see the
  learnings entry filed alongside this recon.

## 3d — Open questions answered in prose

**None found inside this chain.** The one explicit open question the file poses — `:74-80` (§3),
"**The hard determinism question RQ must answer:** … RQ must decide whether corrections are (a)
measured once, then frozen as constants … or (b) computed live at render … RQ should justify any
move toward (b) explicitly" — is posed and left open; no later text in this file (there is none)
or this dir answers it. See 3e for its only known engagement, outside this chain.

## 3e — Blocked / held / deferred to a ruling

Nothing in this chain was formally deferred to a ruling at authoring time, and `zeo --inbox
render-quality` confirms zero open/answered/resolved ruling traffic ever attached to this stream.
Two items were deferred without a ruling mechanism:
- The determinism question (§3, `:74-80`, see 3d) — left for "RQ" (an actor that never continued
  this chain) to decide; never decided in this dir.
- RQ-03, generalization beyond the bubble seam (§4, `:82-86`) — explicitly out of scope for Rev A,
  never re-opened here.

**Found outside this chain, engaging with RQ's content without ever landing as a ruling filed to
this stream:** `projects/ducktyper/ruling/SPARRING-MEMO-EP01-POSTRENDER-01.md:47-50` (a Sparring
memo, `Status: ACTIVE`, not a `RULING-*` doc) states: "The render-space backstop (RQ's chartered
loop) … its Rev-A determinism lean (measure once, freeze constants) stands. RQ-03's 'generalize
beyond the bubble seam' was written for exactly this: prop alignment, character-band collisions,
overlay registration." and sequences it (`:106-111`, §3 steps 3-4) as future work gated behind an
unrelated defect-harvest sitting. This treats RQ-01/02/03 as still-valid, still-unbuilt intent —
consistent with the HANDOVER status — but it is a memo citing render-quality, not a ruling
resolving it; `zeo --inbox render-quality` correctly shows it as unlanded. Separately,
`projects/ducktyper/sow/worldprops/worldprops-SOW-12-phase-wp-world-props.md:120-127` proposes
generalizing the same `sa-probe-harness.mjs` core into a shared cross-track instrument (a WP
initiative, not RQ's) — another signal that RQ's underlying tooling is alive and used by other
streams while `render-quality/` itself has produced no further SOW since Rev A.
