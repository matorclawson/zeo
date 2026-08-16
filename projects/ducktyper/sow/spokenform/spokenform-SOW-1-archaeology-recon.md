---
sow: spokenform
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
last_head_sow_repo: 9de632942ff8ad9e02a988853972fce08dfeff8e
last_head_work_repo: 9de632942ff8ad9e02a988853972fce08dfeff8e
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'bubble shows raw' projects/ducktyper/sow/spokenform/rev-g-stage2-verdict.md → hit at line 113"
    gate: "none — recon filing, no code-landing gate applies"
---

# RECON — spokenform chain archaeology (RULING-241)

## 0. What was read

11 files, ALL read to EOF. All 11 are pre-schema (no frontmatter). Genre-first
(RULING-098): every file's body records work-state (a kickoff SOW, ratified design
revs, build-progress chapters, a stage-close verdict, two handover docs) — each is a
SOW by content and is read/cited identically to a schema-era file.

**Git birth-COMMIT order lies for 3 of the 11 files** (the seven-project restructure
commit `9ea53bc` re-adds every file in the dir on the same date, and one earlier
batch-import commit adds several more on the same day). `git log --follow
--diff-filter=A` per file recovers the true first-add commit, and for the two files
whose first-add commits land on the same calendar day (`SOW-phase-sp-spoken-form-HANDOVER.md`
at `6df14b3` and `SOW-phase-sp-spoken-form-rev-f-stage2-purecore.md` at `65936ae`, both
`2026-06-24`), `git show -s --format='%ai'` resolved the tie by time-of-day
(`6df14b3` 02:42 vs `65936ae` 19:01) and `git merge-base --is-ancestor 6df14b3 65936ae`
confirmed HANDOVER is an ancestor of rev-f. Content cross-checks agree with the git
order: HANDOVER's "EXACT NEXT ACTION" recon block (`SOW-phase-sp-spoken-form-HANDOVER.md:109-127`)
is the same recon rev-f's own §5 lists as partially answered ("Emit recon ... `stableTimeSort`
body (it is NOT exported ...)", `SOW-phase-sp-spoken-form-rev-f-stage2-purecore.md:69`) —
i.e. HANDOVER poses the question, rev-f has begun answering it, so HANDOVER precedes rev-f
by content as well as by commit time.

**True content order** (11 files):
1. `SOW-phase-sp-spoken-form-rev-a.md` — kickoff; the design-fork recon assignment.
2. `SOW-phase-sp-spoken-form-rev-b.md` (`5cbe569`) — ratified design: seam, engine, two stages.
3. `SOW-phase-sp-spoken-form-rev-b1.md` (`8adc270`) — amendment: two-producer seam correction.
4. `SOW-phase-sp-spoken-form-rev-b2.md` (`ac16ccb`) — build-start chapter; sandbox pure-core proof.
5. `SOW-phase-sp-spoken-form-rev-c-stage1-close.md` (`9b9e286`) — STAGE-1 CLOSE; the listen verdict.
6. `SOW-phase-sp-spoken-form-rev-d-stage2-design.md` (`8c4359e`) — stage-2 design + the architecture fork.
7. `SOW-phase-sp-spoken-form-rev-e-stage2-buildplan.md` (`68b763d`) — ratified stage-2 build plan.
8. `SOW-phase-sp-spoken-form-HANDOVER.md` (`6df14b3`, 2026-06-24 02:42) — session-boundary handover, recon posed not yet run.
9. `SOW-phase-sp-spoken-form-rev-f-stage2-purecore.md` (`65936ae`, 2026-06-24 19:01) — stage-2 pure core, sandbox-proven; anchor fork for Master.
10. `rev-g-stage2-verdict.md` (`6e6598e`) — stage-2 sync proven, presentation judged inadequate; card fork for Master.
11. `phase-sp-HANDOVER.md` (`10b3292`, 2026-07-02) — final handover: stage 1+2 merged; open threads redirected/reprioritized.

`zeo --inbox spokenform` this session: `11 documents · 0 readable · 11 INVISIBLE
(pre-schema)` → `0 truly open · 0 answered-by-ruling · 0 resolved · 0 by-supersession`.
No ruling was ever formally requested by this chain through the ruling system — every
fork in this chain was resolved by an in-chain "Master ruled" line, informal to the
schema, never a numbered RULING. No `learnings/spokenform/` dir existed before this
session. `spokenform` does not appear in `zeo --board` output at all (confirmed DARK,
per the spawning brief).

## 3a. DoD as first stated, and what the last rev claims

**First stated** (`SOW-phase-sp-spoken-form-rev-a.md:178`): "close the notation-narration
gap so math reaches the voice as spoken English, not raw characters — the most audible
end-to-end quality gap and a T15 prerequisite. Your first deliverable is the §3 recon +
a Rev B design rev answering the seam fork ... the engine fork ... and the Thing-3
highlight interaction — for Master's ruling. Build only on the ratification." The
concrete acceptance bar (`rev-a.md:155-161`) requires (1) a golden-asserted spoken
string, (2) display text byte-unchanged, (3) the highlight still works, (4) an actual
synth+listen confirming the voice, (5) any LLM port cached and injected, (6) full gate
+ listen.

**Last rev's claim** (`phase-sp-HANDOVER.md:5,14-15,96-107`): "Stage 1 and Stage 2 are
built and MERGED into `feat/54-arxiv`." §3 states the data/sync layer is "proven"
(`dead-highlight (925)`: 4 anchors, 0 dead; `905-noclobber`: 0 synthetic) and "the full
materializer suite is green beyond the documented baseline." No commit sha for the
merge, and no runnable command/log, is pasted anywhere in this chain to back either
claim (see §3c). The DoD's voice half (items 1, 2, 4 of the rev-a bar) is claimed met
with an in-chain listen verdict (`SOW-phase-sp-spoken-form-rev-c-stage1-close.md:11`:
"the voice says 'the query matrix Q'"). The DoD's visual half (item 3, the highlight)
is claimed proven by gate (`rev-g-stage2-verdict.md:18-21`: dead-highlight 4/4, 0 dead)
but the chain's own last two files record the presentation as NOT met to the
operator's bar — bare, uncontained KaTeX (`rev-g-stage2-verdict.md:31-36`) — and a
second, never-fixed display defect (the caption bubble; §3d below) that directly
contradicts an earlier "done" claim.

## 3b. Ideas raised and ABSENT from every later rev, or ruled-then-silently-not-delivered (the dropped set)

1. **E-RULES via KaTeX→MathML→Speech-Rule-Engine.** Raised `SOW-phase-sp-spoken-form-rev-a.md:72`
   as a candidate realization of the deterministic engine. Killed one rev later,
   explicitly: `SOW-phase-sp-spoken-form-rev-b.md:32`, "No math-to-speech library is a
   dependency anywhere ... adding a heavy dependency, which fights invariant 4." `grep -n
   "speech-rule-engine\|SRE\b"` across every later file (b1, b2, c, d, e, HANDOVER, f, g,
   final HANDOVER) → **only rev-a and rev-b hit; empty thereafter.** A well-reasoned,
   explicitly-stated drop, not silent — recorded here because it decided the whole
   engine shape.
2. **S-FIELD (a persisted `spokenText` IR field, `SCHEMA_VERSION` bump).** Raised as
   the seam-fork alternative `SOW-phase-sp-spoken-form-rev-a.md:65`. Rejected the same
   rev it was resolved: `SOW-phase-sp-spoken-form-rev-b.md:49`, "S-FIELD is rejected on
   the consumer trace (no renderer needs a spoken form distinct from display)." `grep -n
   "S-FIELD"` across every later file → **empty after rev-b.**
3. **A sanctioned IR field as the stage-2 span carrier.** `SOW-phase-sp-spoken-form-rev-d-stage2-design.md:50-51`
   leans "(b)" — persist the verbalizer's span record (latex+anchor) as a new IR field,
   "for auditability." Overruled the very next rev: `SOW-phase-sp-spoken-form-rev-e-stage2-buildplan.md:11`,
   "Q2 carrier -> `ctx`, NOT an IR field (Master overruled SP's lean) ... 'May add a
   field' != 'should'." Recorded, not silent.
4. **The base-symbol anchor policy (`x^2` → anchor `x`).** Recommended
   `SOW-phase-sp-spoken-form-rev-f-stage2-purecore.md:56` ("`x` ... is the ONLY uniform
   choice ... Recommendation: `x`"). Overridden at the chain's end:
   `phase-sp-HANDOVER.md:115-118`, "was ruled by Master: the OPERATION WORD
   (`squared`/`cubed`/`power`) ... Rev F's own recommendation (`x`) was overridden."
   Recorded, not silent — the override is explicit and dated to "implemented and
   shipped."
5. **A `NotationPanel` card built from `CodeBlock`'s chrome.** Proposed
   `rev-g-stage2-verdict.md:90-98` ("A shared notation card wrapper ... reusing the
   `codePanelLayout` / card tokens for visual consistency with the code block") with
   three open questions (Q-G1/G2/G3) for Master. Superseded, not answered on its own
   terms: `phase-sp-HANDOVER.md:128`, "The card fork (§5) is SUPERSEDED by §31 below. Do
   not build a `NotationCard` from `CodeBlock`," redirected instead to "extract the HUD's
   existing KaTeX component" (`phase-sp-HANDOVER.md:19-20,146-170`). `grep -n
   "NotationPanel"` in the final handover → **empty** (replaced by "extract the engine,
   inject the brand," no named component).
6. **Stage-1.5 (verbalize the code-narrated producer) — RULED into stage 2's scope,
   never shipped, never explicitly un-ruled.** Named as a deferred-but-destined item at
   `SOW-phase-sp-spoken-form-rev-b1.md:62-63` ("likely folds into stage 2"), repeated as
   a lean at `SOW-phase-sp-spoken-form-rev-d-stage2-design.md:55-57`, and formally
   RULED at `SOW-phase-sp-spoken-form-rev-e-stage2-buildplan.md:12`: "Q3 fold stage-1.5
   -> CONFIRMED, separately TESTED." Listed as stage-2 build component #5
   (`rev-e:32`, mid-chain `HANDOVER:95`). But the chain's own post-build verdict never
   reports it delivered: `rev-g-stage2-verdict.md:139` lists it under "Deferred
   (unchanged from prior revs): stage-1.5 code-narrated fold (guard hard-fails it; 925
   has none)" — i.e. after the stage-2 tarball that was supposed to include it, the
   guard STILL hard-fails code-narrated math and the fixture still has no case for it.
   `phase-sp-HANDOVER.md:136-138` repeats the same "still deferred" status at the
   chain's very end. **No document between the Q3 ruling and the chain's end ever
   states the ruling was reversed or the fold was descoped** — it is simply absent from
   every "what shipped" list after rev-e.

## 3c. Claims asserted without a runnable check

This chain predates the SOW schema's `check:` keystone — no ledger entries exist to
grade directly.
- `phase-sp-HANDOVER.md:5,96`: "Stage 1 and Stage 2 are built and MERGED into
  `feat/54-arxiv`" — asserted twice, no commit sha, no `git log`/`git show` output
  pasted anywhere in this chain for the merge.
- `phase-sp-HANDOVER.md:104-107`: "The full materializer suite is green beyond the
  documented baseline. (During the merge, stale pre-stage-2 test assertions ... were
  brought up to the shipped shape. That work is done; it is not yours to redo.)" —
  asserted; no test-run log pasted in this document.
- `SOW-phase-sp-spoken-form-rev-c-stage1-close.md:30-32`, "The caption is correct by
  ruling (not a defect)": derived from a code trace (`BubbleDispatcher` renders
  `event.text`, now verbalized) plus the operator's ruling on stale screenshots — no
  fresh render/screenshot is pasted confirming the live caption at time of writing.
  **This specific claim is directly falsified two revs later**: `rev-g-stage2-verdict.md:113-119`,
  "Separate sub-issue — bubble shows raw `$...$`. The speech bubble displays the
  authored text with raw `$Q$` / `$\sum...$`. The verbalizer rewrote the VOICE (TTS)
  but not the bubble's display text." Confirmed still open at the chain's end
  (`phase-sp-HANDOVER.md:132-135`, "STILL OPEN"). A code-trace-based "correct by
  ruling" claim, unverified by a fresh render at the time, was reversed by the next
  visual verdict — the render is the verdict, not the trace (CLAUDE.md §6).

## 3d. Open questions answered in prose

- Rev D's four-question fork (`SOW-phase-sp-spoken-form-rev-d-stage2-design.md:69-72`,
  Q1-Q4) is answered exhaustively in the very next rev,
  `SOW-phase-sp-spoken-form-rev-e-stage2-buildplan.md:8-13` ("Master's four rulings
  (banked)"): Q1→Option 2, Q2→`ctx` not an IR field, Q3→fold stage-1.5 confirmed,
  Q4→anchor reframed as a property of the verbalization carried in the LA table.
- Rev F's structural-path anchor fork (`SOW-phase-sp-spoken-form-rev-f-stage2-purecore.md:49-58`,
  "(a) the power/single-letter anchor `x` vs `squared`") is answered at the chain's end:
  `phase-sp-HANDOVER.md:115-118`, "ruled by Master: the OPERATION WORD."
- Rev G's three card-fork questions (`rev-g-stage2-verdict.md:99-109`, Q-G1
  ownership/scope, Q-G2 re-skinning-905, Q-G3 breadth) are answered — but by
  dissolution, not by a direct yes/no — at `phase-sp-HANDOVER.md:128-131`: "The
  ownership / re-skin-905 / breadth questions are dissolved by the extract-engine-inject-brand
  split: a per-consumer injected box lets 905 / HUD / SP each style their own, so
  nothing shared gets re-skinned."
- Rev G's bubble-`$` sub-issue (`rev-g-stage2-verdict.md:113-119`) is explicitly NOT
  answered — restated verbatim as still open at `phase-sp-HANDOVER.md:132-135`, with a
  next action assigned (§3e).

## 3e. Blocked / held / deferred items, and whether a ruling landed

No item in this chain is ever framed through the numbered-ruling system, and `zeo
--inbox spokenform` confirms zero traffic — this chain predates the ruling-citation
convention; every fork here was closed by an in-document "Master ruled" line instead.
Items still open at the chain's terminal document, never resolved within the chain:
- **The notation-card presentation** (`rev-g-stage2-verdict.md:90-98`,
  Q-G1/G2/G3) — redirected, not closed, by `phase-sp-HANDOVER.md`'s §31: "extract the
  HUD's existing KaTeX component ... before writing a line of card code" (lines
  146-170). The extraction itself is unbuilt; `phase-sp-HANDOVER.md:224-226` assigns it
  as first action #3 for the next session.
- **Bubble shows raw `$...$`** (`rev-g-stage2-verdict.md:113-119`) — still open,
  assigned as first action #4 (`phase-sp-HANDOVER.md:227-228`, "recon the bubble
  dispatcher; decide inline-KaTeX vs verbalized-text").
- **Stage-1.5 code-narrated fold** — ruled into scope (`rev-e:12`) but never shipped;
  still listed deferred at the chain's end (`phase-sp-HANDOVER.md:136-138`). See §3b
  item 6.
- **FallbackPort anchor-growth** (the LLM fallback's anchor-selection contract) —
  named shape-only from `SOW-phase-sp-spoken-form-rev-e-stage2-buildplan.md:28` onward,
  still deferred at the end: `phase-sp-HANDOVER.md:137`, "FallbackPort anchor-growth
  (lands with the live LLM port)" — no live LLM port exists anywhere in this chain
  (`phase-sp-HANDOVER.md:89-90`: "shape-only today; no live LLM wired").
- **Confirm current priority with the operator/Master** — the final handover itself
  flags its own open-thread list as provisional: `phase-sp-HANDOVER.md:140-142`,
  "Now that everything is integrated in `feat/54-arxiv`, confirm current priority with
  the operator/Master before starting — the order below may have shifted." No later
  document in this chain records that confirmation happening.

## Diary

Filed — three doctrine-shaped ideas surfaced in §3b/§3c, grounded in citations above.
