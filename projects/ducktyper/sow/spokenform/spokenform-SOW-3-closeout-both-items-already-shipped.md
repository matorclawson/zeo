---
sow: spokenform
project: ducktyper
rev: c
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: spokenform-SOW-2-archaeology-stub.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
requested_by: projects/ducktyper/sow/spokenform/spokenform-SOW-2-archaeology-stub.md
branch: main
last_host: rodbot
last_head_sow_repo: TBD-at-commit
last_head_work_repo: a10d0b0a428e4e0cd794c8c531daba4d9f749dff
carry_forward:
  - "F-3-remainder / FORK-COLORS / R6-format-atom / AIPE-coordination — four small unlanded remainders on the SIBLING seam chain, not this stream's scope; carried in seam-SOW-2-archaeology-stub.md's own carry_forward, re-noted here only because §31's redirect (which this closeout verifies landed) is the seam chain's deliverable, not spokenform's own"
ledger:
  - claim: bubble-bug-already-fixed-on-main-by-a-different-later-stream
    state: SHIPPED
    commit: ducktyper@166902b2
    check: >
      jq '.stageTimeline[] | select(.kind=="bubble") | {momentId, text, spoken}'
      .episode-cache/925-fixture-spoken-form-notation.ir.json (run this session, ducktyper repo,
      main @ a10d0b0a) returns spoken:"You hand it a question, the query matrix Q, and the team
      writes itself." against text:"You hand it a question $Q$..." for inline-query-01, and
      analogous verbalized/raw pairs for inline-sum-02 and inline-power-03. BubbleDispatcher.tsx's
      bubbleDisplayText() (packages/comic-episodes/src/dispatchers/BubbleDispatcher.tsx:290-304)
      reads event.spoken first. The routing stage (05.48-emit-spoken-bubble) and fail-closed guard
      (05.56-no-raw-notation-in-bubble) are wired into the canonical stage chain
      (packages/episode-materializer/src/materialize.ts:48,335-336) and covered by
      compose-materialize.test.ts's CHAIN-order assertion.
    gate: "npm run typecheck -w @sa/episode-materializer; npm run test -w @sa/episode-materializer (191/191 green); npm run lint -w @sa/episode-materializer (clean); npm run typecheck -w @sa/comic-episodes; npm run lint -w @sa/comic-episodes; make hygiene-check — all run this session, all green, no code changed"
  - claim: bubble-bug-fix-confirmed-by-a-real-render-not-just-ir-json
    state: SHIPPED
    commit: self
    check: >
      make episode-midpoints episode=925-fixture-spoken-form-notation ratio=9x16, run this
      session. 01-inline-query-01.png shows the caption bubble reading "You hand it a question,
      the query matrix Q," (viewed directly) while the notation overlay above the character
      independently renders the typeset "Q" glyph — the caption is prose, the frame is math, no
      raw "$...$" reaches either. 02-inline-sum-02.png shows a mid-reveal caption ("equals tw...")
      consistent with the typewriter's word-driven reveal at that timestamp, not a raw-notation
      leak. Renders saved under
      /Users/rodbot/Documents/SA_Media/renders/episodes/925-fixture-spoken-form-notation/midpoints/.
    gate: "none beyond the render itself — this is the perceptual/operator-eye half of the DoD, not a CI gate"
  - claim: notation-card-visual-redirect-31-already-executed-by-the-seam-stream
    state: SHIPPED
    commit: ducktyper@1c0d6314
    check: >
      packages/render-remotion/src/viz/notation/Equation.tsx exists, headed "Decision 0001 (r3)
      §3" and "the two-driver interface (Decision 0001 r3 §3.2 / SOW §6A)" naming comic-episodes'
      IR-driven termEvents and hud-sm-shorts' schedule-driven termTimeline as the two consumers —
      exactly the engine-extraction §31 mandated. packages/comic-episodes/src/dispatchers/
      NotationDispatcher.tsx:36,141 imports and renders this same Equation primitive (grep-
      confirmed this session). git log shows commit 1c0d6314 "Merge SEAM (the brand/engine seam)
      into feat/54-arxiv", and feat/54-arxiv is confirmed an ancestor of current main (git
      merge-base --is-ancestor 1b8ad26d main, and 1c0d6314 sits after it in the same merge
      sequence). The sibling seam-SOW-2-archaeology-stub.md (filed same day, this org, a
      different seat) independently confirms: status CLOSEOUT, "MERGED, certified, retiring."
    gate: "none run by this stream — no code changed; verified by grep + git log + the render above, which exercises this exact primitive"
---

# CLOSEOUT — spokenform: both assigned next-actions were already shipped by other streams

## What this session was asked to do, and what it found

Spawned to fix two items the `phase-sp` chain left open at its 2026-07-02 handover: (1) the
speech-bubble caption showing raw `$...$` instead of verbalized text, and (2) the notation-card
visual-presentation redirect (§31, "extract the engine, inject the brand").

**Neither needed building this session. Both were already fully shipped on `main`, by different,
later, independently-ruled streams — read real current source per this repo's own discipline,
not the stale handover claims.**

## Item 1 — the bubble bug: fixed by the `spoken-bubble` stream (RULING-87/104/105), not this one

`phase-sp`'s handover (dated 2026-07-02) assigned "recon the bubble dispatcher; decide inline-KaTeX
vs verbalized-text" as its 4th first-action. A **separate** stream, `spoken-bubble` (SOW-01
through SOW-12, chartered under RULING-098 after SOW-12's own closeout, opened 2026-07-23 — three
weeks after phase-sp's handover), took this exact defect as its charter, built the fix under
RULING-87 (routing) with RULING-105 ratifying the shipped shape, and closed with an
operator-verified render quote: *"historically we weren't able to render the matrix Q in the
speech bubble, we would instead have the money signs wrapping it"* — now fixed. A same-day sibling
archaeology recon, `spoken-bubble/SPOKEN-BUBBLE-SOW-14-archaeology-recon.md`, independently
confirms this arc from the SOW side.

This session re-verified the claim against current bytes rather than trusting either chain's prose:

- **Code path.** `BubbleDispatcher.tsx`'s `bubbleDisplayText()` (`:290-304`) reads
  `event.spoken` first, falling through to `event.text`/`voiceEvent.text` only when absent. The
  `spoken` field is written by the `05.48-emit-spoken-bubble` MaterializeStage
  (`packages/episode-materializer/src/emit-spoken-bubble/stage.ts`), which copies the same
  notation-free string the voice speaks (`debug.cleanDialect ?? text`) onto the matching bubble by
  `momentId`. A fail-closed guard, `05.56-no-raw-notation-in-bubble`
  (`emit-spoken-bubble/guard.ts`), hard-errors at materialize time if a notation-bearing bubble
  has no spoken account, or if the spoken account itself still leaks notation — so this cannot
  silently regress to the pre-fix bug. Both stages are wired into the canonical chain
  (`materialize.ts:48,335-336`) and the chain order is asserted by
  `compose-materialize.test.ts`.
- **Data.** `jq`'d the committed `925-fixture-spoken-form-notation.ir.json` this session: every
  notation-bearing bubble carries a `spoken` field with the verbalized sentence
  (`"You hand it a question, the query matrix Q, and the team writes itself."`,
  `"And we know that the summation from n equals two to five equals..."`, etc.) while `text`
  correctly still carries the raw `$...$` (consumed elsewhere, for the frame notation, not the
  caption).
- **Render.** Ran `make episode-midpoints episode=925-fixture-spoken-form-notation ratio=9x16`
  this session (a real Remotion render, not a code trace) and viewed the output PNGs directly.
  The `inline-query-01` still shows the caption bubble reading "You hand it a question, the query
  matrix Q," in plain English, with the typeset "Q" appearing only in the separate notation
  overlay above the character. No raw `$` anywhere in the bubble.
- **Gates.** `npm run typecheck -w @sa/episode-materializer` clean; `npm run test -w
  @sa/episode-materializer` — 191/191 green, including the chain-order test; `npm run lint -w
  @sa/episode-materializer` clean (0 warnings); `npm run typecheck -w @sa/comic-episodes` clean;
  `npm run lint -w @sa/comic-episodes` clean; `make hygiene-check` clean. No code was changed, so
  no branch was opened and nothing needs to land — the fix is already on `main`
  (`166902b2`, merged via `671c5741`).

**Verdict: item 1 is closed. No further action.**

## Item 2 — the notation-card §31 redirect: executed by the `seam` stream (SEAM-01, Rev1-9)

`phase-sp-HANDOVER.md` §31 redirected the notation-card work from "build a `NotationCard` from
`CodeBlock`" to "extract the HUD's existing KaTeX engine into a shared primitive, inject
per-consumer brand/box styling" — and left it unexecuted, assigned as first-action #3.

A **separate** stream, `seam` (SEAM-01, Rev1 through Rev9, pre-schema, its own archaeology
already closed out today by a different seat as `seam-SOW-2-archaeology-stub.md`), independently
built exactly this: a brand/engine seam design (Rev2-3), a byte-identical migration gate (Rev4), a
two-brand render verdict (Rev5), a declared-chrome design + pass (Rev7-8), reporting the branch
merged and certified at Rev9. Confirmed this session against current bytes, not the seam chain's
own prose:

- `packages/render-remotion/src/viz/notation/Equation.tsx` exists, headed "The Equation primitive
  — Decision 0001 (r3) §3," with an explicit two-driver interface documented in its own comments:
  `comic-episodes`' IR-driven `termEvents` and `hud-sm-shorts`' schedule-driven `termTimeline`
  both resolve through the one shared component — precisely the "extract the engine, inject the
  brand" split §31 mandated, with the HUD and SP (via comic-episodes) both named as consumers.
- `NotationDispatcher.tsx` (`comic-episodes`, lines 36 and 141) imports and renders this exact
  `Equation` primitive — grep-confirmed this session — so the extraction is not just present in
  the tree but is the live render path SP's own notation beats go through. The render captured
  for item 1 (the summation-beat still) exercises this same component and shows well-typeset,
  contained KaTeX, not the bare/uncontained rendering Rev G's verdict complained about.
- `git log` shows `1c0d6314 Merge SEAM (the brand/engine seam) into feat/54-arxiv`, and
  `feat/54-arxiv` is confirmed an ancestor of current `main`
  (`git merge-base --is-ancestor 1b8ad26d main` → true; `1c0d6314` sits in the same merge
  sequence). No `feat/54-arxiv` branch survives today — it was fully absorbed into `main` and
  retired, consistent with `phase-sp-HANDOVER.md`'s own description of it as the integration tip.

**Verdict: item 2 is closed.** The `seam` stream's own archaeology stub carries four small,
unrelated remainders (F-3-remainder, FORK-COLORS, the R6 format-vocabulary atom, AIPE
coordination) — none of them are the notation-card visual presentation; they are that chain's own
carry-forward, not spokenform's, and are not re-litigated here.

## Why this session did not open a branch

Both items resolved to "already shipped, already verified" on read — no defect reproduced, no
code needed changing. This repo's own engineering discipline (read real current source, don't
trust historical SOW claims — including this stream's OWN prior claims) is exactly what this
session ran: the `phase-sp` chain's terminal document was three weeks stale relative to
`spoken-bubble`'s fix and the `seam` stream's extraction, both landed and merged since. Opening a
branch to re-verify already-shipped, already-gated, already-render-proven work would have been
motion without a defect behind it.

## Sibling-seat note

`ps aux` at session start showed four `zeo-master` processes running (rodbot's other sessions);
`git status --short` was clean in both `org` and `ducktyper` before and remains clean after (no
code written). No collision.

## Diary

Not filed — no doctrine-shaped finding surfaced this session beyond what the two sibling
archaeology chains (`spoken-bubble` SOW-14, `seam` SOW-2) already carry in their own carry_forward
and diary entries. This closeout adds no new candidate.
