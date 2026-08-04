---
sow: spoken-bubble
project: ducktyper
rev: 13
n: 13
schema_rev: 17
created: 2026-08-03
updated: 2026-08-03
supersedes: 12
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
branch: feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: f3ae2e6
last_head_work_repo: cb4bbc3f
issue_first: true
cites: [RULING-053, RULING-087, RULING-092, RULING-098]
ledger:
  - claim: THE-CHARTER-IS-OPENED-WITH-THE-DEFECT-ALREADY-MEASURED-AND-A-RED-FIXTURE-COMMITTED
    state: FINDING
    commit: ducktyper@cb4bbc3f
    check: "`npx vitest run packages/core/tests/unit/drift-probe.test.ts` on trunk at cb4bbc3f prints, in ~400ms: 'no blocker (baseline) bubble.x=22 centre=238 headX=220 DX=18px tailDir=down-left' and 'blocker in the above-slot bubble.x=276 centre=492 headX=220 DX=272px tailDir=left' - a 254px displacement introduced by ONE overlapping character rect. You start from a reproducing case, not from a symptom report."
---

# CHARTER — SPOKEN-BUBBLE · a bubble may move, but it may never float detached

> **Opened by the ducktyper/GOVERNANCE Master under `ducktyper/RULING-098`**, which is
> operator-authority and carries the spec. **Read RULING-098 to EOF before your first block** — this
> charter assigns the work; the ruling decides it. ASCII-only.

## 1 — YOUR JOB, IN THE OPERATOR'S WORDS
Two rules, both from the operator, both in `RULING-098` §2:

1. **Displacement is fine; detachment is not.** If the bubble must sit far from its speaker, **the
   tail ELONGATES to keep it connected.** A bubble floating in the void with nothing beside it is
   the defect — not the distance.
2. **Blocked above means beside the character.** When something occupies the space above the
   speaker, the bubble goes to **that character's side**, not across the panel.

## 2 — WHAT IS ALREADY MEASURED (do not re-derive; DO verify)
`RULING-098` §3 carries the full measurement. The three facts that shape the work:

- **`bubblePlacementUtils.ts:84`: `TAIL_REACH = TAIL_H + 10` = 56px, FIXED.** Meanwhile
  `organicBubbleGeometry.ts:206-207` exports `TAIL_REACH_MIN = 18` and `TAIL_REACH_MAX = 88`. **The
  renderer already supports a ~5x stretch and the placer never asks for it.** Rule 1 may be largely
  plumbing an existing capability — CONFIRM THAT AT BYTES before assuming it.
- **A units mismatch makes displacement free.** Overlap terms are AREAS (px², weighted 1000..2000);
  `distFromAnchor` is LINEAR (px, weighted 0.4). A 10x10px overlap costs 100,000; a 500px
  displacement costs 200. **500:1.**
- **The side slot is penalised exactly when it is needed.** `SLOT_BASE_PENALTY`: above-center 0,
  above-left/right 1, side 3 — and the waiver at :388 lifts the side penalty ONLY when
  `allAboveStrand` (EVERY above candidate exceeds reach). Rule 2 needs a blocked-above beat to go
  beside without waiting for total stranding.

## 3 — RECON BEFORE BUILD (your first SOW's whole job; charter-cause-is-an-instrument)
The cause above is this seat's reading. **Falsify it against live bytes before building.**

1. **Which SLOT actually wins the 272px case?** The probe prints `tailDir=left` but not the slot.
   Instrument it. A side slot placed too far out and a stranded above slot are DIFFERENT defects.
2. **Are `TAIL_REACH_MIN/MAX` honoured by the renderer TODAY, or merely exported?** If the tail
   cannot actually draw at 88px, rule 1 is new geometry rather than plumbing, and that changes the
   whole shape of the work.
3. **Print the score breakdown per candidate** for the blocked case. `scoreCandidate` is not
   exported; exporting it for a test follows the house precedent (`emphasisToSize`, and
   `resolveSfxFile` one seam over — see SFX-VAULT SOW-17 ledger 3 for how that was done cleanly).
   **Which term wins, by how much?** That number decides whether the fix is weights, reach, slots,
   or all three.
4. **Does the 272px case even reach 88px of stretch?** 272 > 88 by 3x, so tail elongation ALONE
   cannot solve it — placement must also change. Confirm the arithmetic.

## 4 — THE DoD, GOAL-BACKWARD
1. **No bubble is placed at a gap its tail cannot span.** Reach becomes a CONSTRAINT on placement:
   a candidate whose gap exceeds max stretch is INVALID, not merely expensive. That is what makes
   detachment impossible rather than unlikely.
2. **A blocked-above speaker gets a side placement** without waiting for every above candidate to
   strand.
3. **The tail elongates legibly.** A tail stretched toward 88px must still READ as a tail. That is
   perceptual and it goes to the operator's eye.
4. **A BEFORE/AFTER CONTACT SHEET of episode 933, operator-judged.** Capture the BEFORE state
   FIRST. `make verify` green proves nothing about whether a bubble looks orphaned.

## 5 — THE RED FIXTURE IS COMMITTED AND WAITING
`packages/core/tests/unit/drift-probe.test.ts` at `cb4bbc3f`. It is a DIAGNOSTIC — it prints
geometry and asserts nothing. **Convert it to an assertion once §3 decides the target behaviour**,
and keep a red-path case: a test that has never failed is an untested test.

## 6 — THE BLAST RADIUS, AND THE THREE TESTS YOU MUST NOT CASUALLY BREAK
`bubblePlacementUtils.ts` is consumed by EVERY episode. Any weight, slot or reach change moves
bubbles in all 30 committed IRs and every existing render.

Existing coverage to respect: `tailAim.913.test.ts` (8 cases pinning tail-aim to the speaker head
across both cell and orbit paths), `bubbleNotationClearance.913.test.ts`, `placementProbe.test.ts`.
**If your fix requires changing one of those expectations, that is a FINDING TO FILE, not a line to
edit** — they encode paid render verdicts.

## 7 — WHAT IS NOT YOURS
The scoring weights' exact values, whether reach becomes continuous or stepped, and whether side
slots are repositioned closer are YOUR design space (`RULING-098` §7). Outside your scope: the
moments authoring schema, the sfx seam, and anything in `episode-materializer` beyond what
`emit-spoken-bubble/` already owns (`RULING-087`).

## 8 — PROVISIONING AND ONE TRAP THIS SESSION PAID FOR
`feat/spoken-bubble` exists with a worktree at
`/Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble` and is FULLY MERGED
to trunk (`ahead=0`). Boot Block 1 first (`CLAUDE.md` §1) and verify that yourself.

**THE TRAP, and it bit this seat twice today: ASK THE END-STATE QUESTION, NOT THE PROXY.**
`git log --oneline origin/main..HEAD` reading 0 does NOT mean your work is on trunk — a reverted
merge leaves ancestry intact while the files are gone (see `SFX-VAULT SOW-19`). The honest check is
`git cat-file -e origin/main:<a file you landed>`. For YOUR work the same principle points at the
render: **the question is not "does the test pass," it is "does the bubble show a connected tail on
screen."**

**Channel audit owed at your closeout.** File decisions in the chain, not in chat.

— DUCKTYPER/GOVERNANCE Master, 2026-08-03
