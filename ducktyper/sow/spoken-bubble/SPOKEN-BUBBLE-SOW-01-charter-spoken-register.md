---
sow: spoken-bubble
project: ducktyper
rev: a
n: 1
schema_rev: 16
created: 2026-07-23
updated: 2026-07-23
supersedes:
status: HELD
lifecycle: DESIGN-MEMO
held_on: "the operator's spawn word. Chartered and ready; the recon in the ledger is done and verified. Corrected from status DESIGN, a WORKING status that Rev 16 s5 forbids as a chain's last word at a committed pause - caught by the board once its n field parsed."
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: TBD-provision-fresh-off-origin-main
branch: TBD-feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: b9bdd42
last_head_work_repo: 902a4380
issue_first: true
ledger:
  - claim: the-spoken-form-is-NOT-in-the-persisted-IR-so-the-pipeline-half-is-real
    state: FINDING
    commit: 902a4380
    check: "Blocks DT-NOTATION-RECON-02/03 against the MATERIALIZED IR at .episode-cache/925-fixture-spoken-form-notation.ir.json (now tracked per RULING-082). A notation-bearing speech node's COMPLETE key set is: kind, speaker, register, text, audioFile, durationMs, wordTimings - byte-identical to the same node in the COMPILE-only IR, so the materialize pass ADDS no spoken field. Its text still reads the authored 'You hand it a question $Q$, and the team writes itself.' Falsifiable: re-read either IR and diff the key sets."
  - claim: wordTimings-is-EMPTY-so-the-cheap-path-does-not-exist
    state: FINDING
    commit: 902a4380
    check: "DT-NOTATION-RECON-03: every notation-bearing node reports wordTimings length 0 (three nodes) or undefined (three duplicate projections). The hypothesis that the bubble could simply JOIN wordTimings to recover the spoken sentence is FALSIFIED - there are no words there to join. Stated because it was this seat's leading guess and the block was built to kill it."
  - claim: the-verbalizer-already-produces-exactly-what-is-needed-upstream
    state: FINDING
    commit: 902a4380
    check: "packages/episode-materializer/src/verbalize/to-spoken-form.ts header, read at bytes: 'the PURE math verbalizer, LaTeX inline-math span -> spoken'; stage 2 'every resolution path now returns an ANCHOR alongside the spoken form'; each table entry is { spoken, anchor } with assertAnchorInSpoken enforced fail-closed at every ok-return. So the spoken STRING exists at 05.45-verbalize and is discarded after Rime consumes it. The build is to PERSIST it, not to compute it."
---
# CHARTER - SPOKEN-BUBBLE - make the bubble say what the voice says

> **Created:** 2026-07-23 · **Status:** DESIGN (charter; the stream opens on the operator's spawn word)
> **Authority:** ducktyper/RULING-081 (operator-ruled: the bubble carries the SPOKEN register, the
> frame carries the SYMBOLIC one) · **Recon:** ALREADY DONE, in this charter's ledger — do not
> re-run it, verify it and proceed.

## A. THE GOAL, in one sentence
When a speech line contains notation, the speech bubble displays the SPOKEN form — "n times m",
never "n*m", never raw `$...$` — sourced from the **same verbalized string the voice speaks**,
never a second implementation of that transform.

## B. WHAT THE RECON ALREADY SETTLED (ledger above; three facts, all falsifiable)
1. The persisted IR carries NO spoken form. A notation-bearing speech node's whole key set is
   `kind, speaker, register, text, audioFile, durationMs, wordTimings`, and `text` is the authored
   string with its LaTeX intact. Compile-stage and materialize-stage key sets are identical.
2. `wordTimings` is EMPTY on those nodes — the cheap "just join the timings" path does not exist.
3. The verbalizer at `05.45-verbalize` already returns `{ spoken, anchor }` per span, fail-closed,
   with the anchor guaranteed to be a whitespace-token of `spoken`. **The string exists and is
   thrown away after Rime consumes it.** This work persists it.

## C. THE BUILD (four parts, in order, each independently gated)
1. **SCHEMA (episode-ir).** Add an ADDITIVE-OPTIONAL field to the speech node carrying the spoken
   form — the schema already uses this pattern (`narrate` at schema.ts:736 is documented
   "Additive-optional"). Optional so every existing IR stays valid and no episode must recompile
   to remain readable. Name it for what it is, not for its consumer.
2. **MATERIALIZER.** The verbalize stage writes its `spoken` result into that field instead of
   discarding it. This is a persistence change, not a computation change — do not touch the
   verbalizer's grammar, its anchors, or the `05.55-no-raw-notation-in-rime` guard.
3. **COMPONENT (comic-primitives/SpeechBubble).** Render the spoken field when present; fall back
   to `text` when absent. The fallback is not a nicety — every IR compiled before part 1 lacks the
   field, and the tracked cache (RULING-082) now holds several.
4. **GUARD.** A sibling assertion to 05.55: the field the BUBBLE renders is notation-free. 05.55
   protects the ear; this protects the eye, and it is the same fail-closed shape.

## D. THE DoD
`make episode-render episode=925-fixture-spoken-form-notation` produces a render whose bubbles
read the spoken sentences ("the sum from n equals two to five...") while the full-frame notation
surface still renders its glyphs — both registers correct in one frame. Plus: `make verify-full`
green twice at full depth; the 925 IR's diff shows the new field populated; every pre-existing
IR still loads via the fallback. **The verdict on whether it READS naturally is the operator's
eyes, never this stream's** — attach stills.

## E. BOUNDARIES (read these twice)
- **SB owns bubble GEOMETRY and is working Fix A right now (RULING-079).** This stream does NOT
  touch sizing, wrapping, contour, or tails. If your change makes a geometry defect visible, you
  FILE it to SB; you do not fix it. Coordinate through Master, not by editing the same lines.
- **THE ONE RULE (RULING-053 §2):** comic-primitives is an ENGINE package. Brand arrives via
  descriptor tokens through the adapter-fed shim that seam-2 just landed — read the shim, never
  reach for `@sa/brand`.
- **Directive 4 (RULING-062 §3):** the register rule and the persistence mechanism are ENGINE; how
  a tenant verbalizes is descriptor-fed. Build it parameterized, not hardcoded to our voice.
- **Do NOT wire ls-notation's broader `speakMath`/`narrateNotation` table** in this unit. Whether
  it replaces or augments the wired verbalizer is a separate measured comparison (RULING-081 §3),
  and bundling it would make this build unfalsifiable.
- `.episode-cache/` is now TRACKED (RULING-082): commit your IR changes, and read an IR diff as
  signal rather than noise.

## F. THE OPEN QUESTION THIS STREAM MAY HIT (escalate, do not decide)
A bubble showing a long verbalized sentence may overflow where the LaTeX did not — the spoken form
is wordier than the glyphs. If that proves to be a real editorial problem rather than a geometry
one, it is a TASTE fork for the operator (shorten the verbalization? split the beat? shrink the
type?), not a scope decision for this stream. File it; Master routes it.

## G. Resume pointer
Nothing built yet; this is the charter. First acts on spawn: Boot Block 1, provision a worktree
off current `origin/main` (902a4380 or later), verify the three ledger findings against the
tracked IR in `.episode-cache/`, then part C.1. Cites RULING-081 (the ruling this serves),
RULING-079 (SB's parallel work), RULING-082 (the tracked cache), RULING-053/062 (the boundaries).
- Chartered by the DUCKTYPER Master, 2026-07-23
