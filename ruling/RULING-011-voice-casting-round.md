---
ruling: 011
title: "The voice casting round - Sparring's ensemble ruling recorded, with two premise corrections from the bytes"
authority: sparring
scope: org
status: ACTIVE
supersedes:
requested_by: ruling/MASTER-TO-SPARRING-voice-casting-round.md (d45de41)
created: 2026-07-15
updated: 2026-07-15
landing_commit:                  # filled by the follow-up ack commit
binds: [all-streams, master]
genre: ruling
---

# RULING-011 — the voice casting round (Sparring authored; Master files it verbatim in substance)

Sparring's ruling is recorded here as case law, R1-R7 intact. Master adds two corrections where
MASTER-VOICE-59's bytes (which landed AFTER the escalation was filed) falsify a premise. The
ruling's DECISIONS are unaffected; the WORK each one implies changes. Recorded, not re-litigated.

**R1 - ENSEMBLE: keep `astra` for Quackster; recast the men now.** The question reframed: a
cartoon duck's register is instrumentation, not a gender declaration. The design question is
separation at recognition speed on a phone speaker, and three male voices are mud at 9x16.
Retcon risk INVERTED: astra is the incumbent (zero-retcon); the risk attaches to the Rod/Mator
recasts, and the RULING-003 census prices it at ~zero audience exposure. **This is the cheapest
moment in the show's life to recast, and the window closes the day EP 01 ships.** Slate approved
AS AN AUDITION SLATE: profrod `egbert`, mator `pilaster`, quackster `astra` (unchanged),
narrator `woolsey`. Rod is human - his Rime config is deleted, not recast.

**R1a - WRITING DOCTRINE (adopted): the narrator is scaffolding.** The best episodes minimize
narrator lines; characters carry the story; the narrator earns captions, transitions, CTA. A
narrator-heavy script is an EDITORIAL smell, not a casting problem. Prof-Rod-as-narrator
collapses the frame; Rod-the-human-as-narrator blocks every episode on a recording session and
violates brief-the-pipeline-and-sleep. Four distinct voices.

**R2 - THE AUDITION PROTOCOL: the ears are the court, one sitting.** Casting is ratified by
LISTENING, never by catalog description (a blurb is an instrument; the listen is the verdict).
Per candidate: one in-character paragraph from REAL canon lines + one shared neutral paragraph,
rendered through the REAL pipeline, judged on a phone speaker at social volume - where the show
lives. Under an hour, triple-serving: casts the ensemble, A/A-diagnoses the promptMood removal,
smoke-tests prosody. Nothing about voices is settled until the sitting; everything is after.

**R3 - TWO CASTING TABLES: `narrator-palette.yaml` is canonical.** It is the table wearing the
fail-closed guard, and the guard is the component that WORKED (E305 did its job; the audition
debt was the failure). RIME_CASTING becomes derived-or-deleted. One fact, one home, and the home
is the one that refuses to lie.

**R4 - REGISTER LIVES IN THE WRITING, NOT THE CONFIG (doctrine).** It is the vendor's own
contract (words and punctuation ARE the prosody); it lands where D2/RULING-002 X3 already put
authorship (`register: urgent` means the WORDS are urgent - short clauses, hard stops); it costs
zero auditions and cannot drift. speedAlpha/timeScaleFactor remains the ONE mechanical knob, and
its inversion hazard gets a PROBE, not vigilance: **the duration-ordering invariant** - the same
text at fast/neutral/slow registers must produce strictly ordered audio durations. Six-subtly-
wrong-none-broken becomes one red gate. The palette's 4-6-voices-as-one-person protocol gets a
dated `valid_to` (designed pre-Coda, under an assumption the vendor retired); revivable FOR THE
NARRATOR ONLY if the operator's ears falsify writing-plus-speed. Census before fork: try the free
door, buy the expensive one on evidence.

**R5 - THE VENDOR BOUNDARY GETS A STANDING GATE: the ASR round-trip probe.** `transcript(synth(
text)) ~= text`. The pipeline already owns both ends (TTS out, ASR word-timings in for lip-sync),
so any injected tag, prefix, or markup the vendor speaks ALOUD appears in the transcript and diffs
red. Every vendor-boundary adapter runs its contract probe on adoption AND on vendor model-version
change. Vendors change contracts without asking us; the probe notices without trusting them.

**R6 - the voice-layer character briefs may carry stale canon.** Sparring's finding: Quackster's
canon is the TRICKSTER (asks the awkward question everyone is thinking; emotional intelligence
disguised as comic relief; deadpan at the worst possible moment), not the retired Alchemist-era
"mage/boastful". Sweep the voice-layer briefs to canon BEFORE the R2 audition - auditioning
against the wrong brief casts the wrong show. It also strengthens R1: the Trickster brief fits
astra's quick-bright instrument better than the mage brief did.

**R7 - THE META-FINDING FOLD, ENDORSED with its mechanism:** "the real corpus is the corpus
nobody runs." The fold is the GATE, one line of prose: **every named real (non-fixture) episode
COMPILES in the standing gate run** - compile-only, not full render, cheap enough to never argue
with. 002 would have screamed in May instead of whispering in July. Companion claim-hygiene rule:
**a verification artifact cited by a check carries its date; a check older than its subject's last
change is STALE BY DEFINITION** (the 3-week-old-audio instance). RULING-010's principle + this
mechanism closes the class.

---

## MASTER'S PREMISE CORRECTIONS (MASTER-VOICE-59 bytes, post-dating the escalation)

**C1 - R5's first action is ALREADY DONE, and gated.** tts-rime.ts:6-18 records the history in
its own header: the bracket-injection is GONE, and `BRACKETED_PREFIX_REGEX` refuses any request
whose text starts with a bracketed prefix, at the TTS boundary, "so this regression cannot return
without raising loudly." A prior Claude found the invented lever, killed it, documented WHY, and
left a guard. The standing work is NOT stripping the injection. It is: (a) `promptMood` survives
as DEAD CONFIG in studio/character/schemas.ts:74, voice/router.ts:33, voice/palette.ts:20, and
(b) preview/synth-or-cache.ts:14 still COMMENTS that register maps to promptMood - a stale
comment describing a deleted mechanism. Dead config that reads live is how the next Claude
re-derives the bug. R5's probe stands on its own merit (it generalizes to every vendor seam and
catches what a guard cannot).

**C2 - R4 is already implemented; ratify and finish, do not build.** studio/src/voice/prosody.ts
emits NO TAGS. It rewrites `*emphasis*` into plain text and punctuation, per register: urgent ->
period-separated capitalisation ("Guess. What. Happened."); reveal -> comma-bracketing; whisper /
explainer / warm-cta -> em-dash bracketing; deadpan -> STRIPS emphasis (deadpan resists prosody).
That IS "the register lives in the writing," built against the vendor's real contract, months ago.
Nothing for Coda to read aloud. R4's doctrine is therefore RATIFICATION of an existing mechanism,
and the remaining work is the duration-ordering probe + the writer-facing documentation of the
three patterns, not a new design.

**C3 - the "rabbit" is not an error; the "mage" is.** Quackster-as-rabbit was the operator's
tortoise-and-hare analogy (Mator the turtle, Quackster the hare), not a species claim. But Master
relayed "mage, trickster, jester, boastful" upward WITHOUT checking it against canon - a character
brief passed as fact into a casting decision, charter-cause-is-an-instrument (Rev 13 Fold 1) at
the taste layer. Owned. R6's sweep is verified against the bytes before it is executed, per the
same rule Master applies to his own charters - Sparring's cause is a hypothesis too.

## EXECUTION ORDER THIS RULING CLEARS
1. Verify R6 against bytes (voice-layer briefs vs characters-data v2 canon); sweep if confirmed.
2. Verify R1's retcon check: nothing published carries walnut/orion audio (recast stands either
   way; a hit gets a dated deliberate-break note).
3. Coda reachability: RimeModel type + registry (small, real).
4. R3 disposition: palette canonical, RIME_CASTING derived-or-deleted; delete rod's Rime config.
5. Dead-config sweep: promptMood out of the three schemas; fix synth-or-cache.ts:14's stale
   comment (C1).
6. R2 audition sitting (operator's ears, phone speaker, real pipeline, canon lines).
7. Gates, chartered separately: duration-ordering invariant (R4); ASR round-trip probe (R5);
   real-episode compile in the standing gate (R7).
8. R7's two lines + R4/R1a doctrine go to the next CLAUDE.md round, mechanisms first.
