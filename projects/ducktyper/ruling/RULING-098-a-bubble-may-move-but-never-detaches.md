---
ruling: "098"
title: "A SPEECH BUBBLE MAY BE DISPLACED BUT MUST NEVER FLOAT DETACHED - the operator's two rules: (1) if a bubble moves far from its speaker the TAIL ELONGATES to stay connected, and (2) when the space ABOVE is blocked the bubble goes to the SIDE OF THE CHARACTER, not across the panel; measured cause is a fixed TAIL_REACH of 56px inside a renderer range of 18..88 plus a side-slot penalty that only lifts when EVERY above-slot strands; chartered to the spoken-bubble seat with a 272px red fixture already written"
authority: operator
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: projects/ducktyper/sow/sfx-vault/SFX-VAULT-SOW-17-merged-red-fixtures-and-sidecar.md
created: 2026-08-03
updated: 2026-08-03 (A1 appended)
landing_commit: self
binds: [spoken-bubble]
genre: ruling
conformance: "the spoken-bubble stream's next SOW carries a before/after contact sheet of episode 933 and the operator's eye verdict on it"
---
# RULING-098 — a bubble may move; it may not detach

## 1 — THE DEFECT, CONFIRMED TWICE BY THE OPERATOR'S EYE
Episode 933: *"we had issues with the speechbubble of the characters drifting to the side every
second bubble"*, and after the merge that carried the entire spoken-bubble stage, *"yes, it still
drifts."* The old-tree hypothesis is FALSIFIED (`SFX-VAULT SOW-17` ledger 2) — this is live on a
tree containing `671c5741`.

## 2 — THE OPERATOR'S TWO RULES (this is the spec; everything below is supporting measurement)
**RULE 1 — DISPLACEMENT IS FINE; DETACHMENT IS NOT.** If the bubble must sit far from its speaker,
**the tail ELONGATES to keep it connected.** A bubble floating in the void with nothing beside it is
the defect — not the distance.

**RULE 2 — BLOCKED ABOVE MEANS BESIDE THE CHARACTER.** When something occupies the space above the
speaker, the bubble goes to **that character's side**, not across the panel.

## 3 — THE MEASURED CAUSE (read at bytes, `packages/core/src/bubblePlacementUtils.ts`)

**(a) The tail cannot elongate, because the placer holds it at one length.**
`bubblePlacementUtils.ts:84` — `const TAIL_REACH = TAIL_H + 10` = **56px**, fixed.
`organicBubbleGeometry.ts:206-207` — the RENDERER exports `TAIL_REACH_MIN = 18` and
`TAIL_REACH_MAX = 88`. **The geometry already supports a ~5x stretch and the placement logic never
asks for it.** That seam is Rule 1's whole mechanism, already half-built.

**(b) Displacement is effectively free against overlap.** `scoreCandidate` mixes units: every
overlap term is an AREA in px² weighted 1000..2000 (`speakerOverlap` 1000, `faceOcclusion` 2000,
`otherCharOverlap` 1200), while `distFromAnchor` is a LINEAR px weighted **0.4**. A trivial 10x10px
overlap costs 100,000; a 500px displacement costs 200. **The scorer will pay 250,000px of
displacement to avoid 100px² of overlap** — a 500:1 ratio, and there is no panel wide enough for
distance to win.

**(c) The side slot is penalised exactly when it is needed.** `SLOT_BASE_PENALTY`: above-center 0,
above-left/right 1, **side-left/right 3**. The waiver at :388 lifts the side penalty ONLY when
`allAboveStrand` — every above candidate exceeds reach. **So a blocked-above beat where ONE above
candidate still has reach keeps the side penalty and flees sideways instead.** Rule 2 says beside;
the code says beside-only-as-last-resort.

**MEASURED, not argued** (`DT-DRIFT-PROBE-392`, harness reproduced below): speaker at x=120 w=200
(head x=220), 1080x1920 panel. **No blocker: bubble centre 238, DX=18px, tailDir=down-left** —
correct. **Blocker in the above-slot: bubble centre 492, DX=272px, tailDir=left** — a 254px
displacement caused by one overlapping character, against a maximum tail reach of 88px. **The
bubble ends up 3x further away than the longest tail the renderer can draw.** That is the void the
operator sees.

## 4 — WHAT THE FIX MUST SATISFY (goal-backward; the implementing seat designs it)
1. **No bubble is placed at a gap its tail cannot span.** Reach becomes a CONSTRAINT on placement,
   not merely a penalty term: stretch the tail toward `TAIL_REACH_MAX`, and if the gap still
   exceeds it, that candidate is INVALID rather than expensive.
2. **A blocked-above speaker gets a side placement**, without waiting for every above candidate to
   strand. The `allAboveStrand` waiver is too narrow for Rule 2; whether it widens or is replaced is
   the seat's call.
3. **The tail elongates visibly and legibly** between MIN and MAX. A tail stretched to 88px must
   still read as a tail — that is a perceptual judgement and it goes to the operator's eye.
4. **The units mismatch in §3(b) is addressed** — most plausibly by normalising overlap to a
   FRACTION of bubble area rather than raw px², so distance and overlap are commensurable. Stated
   as the likely shape, not mandated; the seat measures.

## 5 — THE RED FIXTURE EXISTS ALREADY
`DT-DRIFT-PROBE-392` is a working harness (2 cases, prints geometry, ~400ms) that reproduces the
272px displacement deterministically from a speaker rect plus one blocker. **Start there.** It is a
diagnostic, not a regression test — the seat converts it into an assertion once the target
behaviour is decided. A gate without a red fixture is presence, not behaviour.

## 6 — THE BLAST RADIUS, WHICH IS WHY THIS IS NOT AN INLINE EDIT
`bubblePlacementUtils.ts` is consumed by EVERY episode. Any weight or slot change moves bubbles in
all 30 committed IRs and every existing render. **`make verify` green proves nothing here.** The
DoD is a before/after contact sheet of 933 in front of the operator's eyes (§8 checkpoint 1), and
the before state is captured FIRST so the delta is demonstrable.

Existing tests to respect, not break: `tailAim.913.test.ts` (8 cases pinning tail-aim to the speaker
head, both cell and orbit paths), `bubbleNotationClearance.913.test.ts`, `placementProbe.test.ts`.
If a fix requires changing one of those expectations, that is a finding to file, not a line to edit.

## 7 — WHAT THIS RULING DOES NOT DECIDE
The scoring weights' exact values, whether reach becomes continuous or stepped, and whether side
slots should be repositioned closer to the character. All are the implementing seat's design space,
bounded by §4's four conditions and judged by §6's contact sheet.

— filed by the DUCKTYPER/GOVERNANCE Master on the operator's authority, 2026-08-03

---

## AMENDMENT A1 (2026-08-03) — `TAIL_H` IS A TWO-FILE CONSTANT WITH NO CHECK, AND YOU ARE ABOUT TO CHANGE WHAT DERIVES FROM IT

**MEASURED, exact-anchored (`DT-TAILH-EXACT-497`):**
- `packages/core/src/bubblePlacementUtils.ts:80` — `const TAIL_H = 46` (the PLACER)
- `packages/comic-primitives/src/organicBubbleGeometry.ts:199` — `export const TAIL_H = 46` (the RENDERER)

**They agree at 46 today. The risk is LATENT, not live** — and §4.1 of this ruling directs you to
make reach a constraint on placement, which means touching `TAIL_REACH = TAIL_H + 10`.

**THE FAILURE MODE, stated concretely:** change `TAIL_H` in the placer and not the renderer, and the
placer computes reach against one value while the renderer draws against another. A bubble placed
at exactly max reach then **renders detached** — the precise defect this ruling exists to prevent,
introduced by the fix for it.

**RULED: any change to `TAIL_H` or `TAIL_REACH` touches BOTH files in ONE commit, and the proof is a
render, not a number.** The two constants agreeing in a diff proves nothing about what the renderer
draws; §6's contact sheet is the verdict.

**AND THE SYNC COMMENT IS ALREADY STALE.** `bubblePlacementUtils.ts:78` reads *"must stay in sync
with animated-comic's SpeechBubble.tsx TAIL_H"* — **`animated-comic` is not a package in this repo**;
`grep` on `packages/*/src/SpeechBubble.tsx` returns nothing for a `TAIL_H` declaration. A sync
comment naming a moved package is worse than no comment: it sends a careful reader to a file that
does not exist and they conclude there is nothing to check. **Correct the comment to name
`comic-primitives/src/organicBubbleGeometry.ts` when you touch the constant** — a one-line fix in
the commit that changes it.

`:74` carries the same shape for the character size factors (*"must stay in sync with
animated-comic's ComicSlideCore.tsx"*) — same stale package name, same treatment, not this ruling's
scope to fix.

**PROVENANCE:** this pair is **cluster D** of Sparring's sync-contract census (`SP-SYNC-CENSUS-02`,
2026-08-04) — twelve clusters of unchecked cross-file syncs, one of which already cost a red trunk.
`RULING-208` §3 puts the enforcing lint at the commit path. Until that ships, **this amendment is
the only thing standing between you and a two-file constant with no gate.**

— DUCKTYPER/GOVERNANCE Master, 2026-08-03
