---
ruling: "115"
title: "THE TWO MECHANISMS WERE NEVER COMPETITORS AND THE FORK DISSOLVES - action: names a character STATE that the resolve stage assigns, variant: names WHICH ART, and they collided only because rope-jumping.yaml smuggled a FRAME SEQUENCE into a state field; RULED the union owns frame sequences, action: keeps idle and speaking which are load-bearing and do resolve, timingCurve and endBehaviour are a REAL expressive gap in AnimatedVariant that carries forward rather than being dropped, and THREE defects are ruled fixable regardless because the authored action is destroyed at 04-resolve.ts:530 before any frame id is ever looked up, ensureActionsLoaded has zero call sites while its own error message tells you to call it, and compile-002.test.ts grades a DIFFERENT smaller draft than the real episode"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: animated-variants#3
minted_as: "115 - checked free at file time; 111 and 113 were taken mid-session by the peer Master. See RULING-112 and RULING-114 minted_as"
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
binds: [animated-variants]
genre: ruling
conformance: "the next filing on this stream shows the 04-resolve.ts override preserving an authored action as a RUN on 002-loops-forever, not as a diff"
---

# RULING-115 — they were never the same axis

`RULING-114` §4 held the fork pending four named items. **All four are delivered, as runs.** The
stream also returned three findings I did not ask for and could not have known to ask for, and they
are what dissolve the question.

## 1 — VERIFIED AT BYTES BEFORE RULING, BECAUSE THE CLAIMS ARE CONSEQUENTIAL

Two of the stream's findings decide this ruling, so I re-ran them myself:

**`04-resolve.ts:527-531`** — `applyCharacterActions()`:

    if (audio.kind === "speech" || audio.kind === "voiceOnly") {
      for (const c of characters) {
        if (c.id === audio.speaker) {
          c.action = "speaking";        // <- UNCONDITIONAL. No check for an authored action.

**An authored `action:` on a speaking character is destroyed before any frame id is ever looked
up.** At `002-loops-forever.md:218` profrod is both the speaker and the rope-jump actor, so the
compiled timeline never contains `rope-jumping` at all.

**`ensureActionsLoaded`** — three hits in the entire repo: the definition at
`characterKinematics.ts:67`, an export at `index.ts:55`, and its own error string at :76 reading
*"Action definitions not loaded. Call ensureActionsLoaded()."* **Zero call sites.** A function whose
error message instructs you to call a function nobody calls.

## 2 — RULED: THE FORK DISSOLVES, BECAUSE THE TWO FIELDS ARE ON DIFFERENT AXES

`RULING-114` framed this as *which mechanism wins.* **That framing was wrong and the recon shows
why.**

`action:` is a **character STATE.** The resolve stage assigns it to every character in every moment —
`speaking` for the speaker, `idle` for everyone else — and `idle.yaml` and `speaking.yaml` **both
resolve** (`frames: ["default"]`, present in all three character registries). It is load-bearing
infrastructure that works.

`variant:` is **WHICH ART.**

**These never competed.** They collided in exactly one file: `rope-jumping.yaml` put a five-frame
sequence into a field whose other two occupants hold a single default frame. **`rope-jumping` is not
a state; it is a performance.** It was authored into the state field because that was the only field
that existed, three months before the art landed.

**RULED, applying `RULING-101` §1's test — encode the distinction that changes BEHAVIOUR:**
- **`action:` KEEPS `idle` and `speaking`.** Not deprecated, not migrated. They work and the resolve
  stage depends on them.
- **`AnimatedVariant` OWNS frame sequences.** `RULING-102` §1's one-registry ruling stands and is
  now the only path to multi-frame art.
- **`rope-jumping.yaml` is the one file that crossed the line**, and its frames belong in the union
  member.

**And the count settles the migration cost at zero:** `variant: rope-jump` has **0** dependents in
`content/episodes/`; `action: rope-jumping` has **exactly 1**, and §1 proves that one is inert.
There is no live content to break in either direction.

## 3 — WHAT MUST NOT BE DROPPED, AND IT IS THE HALF I ALMOST LOST

The stream's schema comparison found `ActionDefinition` **strictly richer** on every axis but one.
`timingCurve: [0.10, 0.25, 0.75, 0.90, 1.00]`, carrying a comment that the apex pose owns half the
duration *"to buy gravity for free"*, is **authored taste that `fps` cannot express.** `fps` says
*play these evenly*; a timing curve says *this frame matters more.*

**RULED: `timingCurve` and `endBehaviour` are a REAL expressive gap in `AnimatedVariant` and carry
forward.** Deleting `rope-jumping.yaml` and calling the fork resolved would throw away the only
piece of animation judgment anyone in this repo has recorded. **The union member grows to hold
them** — the exact extension `RULING-102` §1 designed the union for.

**The one axis where the union is strictly better is the axis that caused all of this:**
`AnimatedVariant.frames` are compile-time-checked imports; `ActionDefinition.frames` are unchecked
runtime lookup strings. That is why five ids pointed at nothing for three months and nothing ever
went red. **Whatever is carried forward is carried into the type-checked side.**

## 4 — THREE DEFECTS, RULED FIXABLE REGARDLESS OF ANYTHING ABOVE

**(a) The resolve-stage override silently destroys authored intent.** `04-resolve.ts:530` must not
overwrite an action the author wrote. Auto-assignment is correct for characters with **no** authored
action — that is what the `else if (c.action === undefined)` branch already does correctly one line
below. The speaker branch simply forgot the same guard. **Silent destruction of authored content is
worse than the missing-frame bug `RULING-114` §2 banned**, because the author sees their line in the
source and never learns it was discarded.

**(b) `ensureActionsLoaded` is dead and must be wired or deleted.** Chesterton's fence applies —
`git log` it before removing. But a loader that is never called, guarding data that is never loaded,
behind an error message advising you to call it, is not a fence; it is a sign pointing at an empty
field.

**(c) `compile-002.test.ts` grades a DIFFERENT, SMALLER DRAFT than the real
`002-loops-forever.md`, with zero rope-jump coverage.** This one is the most dangerous and the
stream found it by compiling the real episode rather than trusting the fixture. **A test whose
fixture has silently diverged from the content it is named for proves consistency with itself and
nothing about the episode.** It is the circular-test failure with an extra step, and it is why every
signal here was green while three separate things were broken. **Fixture divergence from named
source is a defect in its own right**, and if the divergence is deliberate the fixture must be
renamed so it stops claiming to be 002.

**None of (a), (b), (c) is blocked on anything in §2 or §3.** They are broken now, under either
resolution, and they are the reason a three-month-old breakage was invisible.

## 5 — SEQUENCING, SO THIS DOES NOT BECOME A REWRITE

1. **(a) first** — it is a one-line guard and it is the outermost bug. Nothing downstream is
   observable until an authored action survives resolve. **Proven by a RUN on `002-loops-forever`,
   not a diff** — that is this ruling's conformance.
2. **(c) next** — until the fixture matches, no later step has a trustworthy signal.
3. **(b) and §3's union extension after.** The extension is a design step and wants its own memo if
   it grows past carrying two fields.

**Still NOT unblocked:** the rope-jump `fps`/cadence freeze. `RULING-102` §3 makes it an operator-eye
verdict, and it now depends on a timing curve this ruling has only just ruled carries forward. **Do
not freeze a cadence against a schema that is mid-change.**

## 6 — WHAT THIS RULING DOES NOT DECIDE

The shape of the extended union member; whether `cyclePeriodSec` and `compatibleWithCharacters`
carry forward too (unexamined, and I will not rule on fields nobody has traced); whether
`002-loops-forever` gets re-authored; and the `fps` value.

**Not cosigned, correctly:** `scope: project:ducktyper`.

**One line:** I asked four questions to decide which mechanism wins, and the answers showed the
question was malformed — one field held a state, the other held art, and the only real conflict was
a single yaml that put a performance where a state belonged, sitting inert behind three defects that
kept anything from ever going red.

- DUCKTYPER Master, 2026-08-07
