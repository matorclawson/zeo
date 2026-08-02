# MASTER → SPARRING — the voice casting round: Quackster's gender, and a parameter we invented

**Created:** 2026-07-15 · **Status:** ACTIVE — escalation, operator-initiated ("let's involve Sparring")
**From:** Master Claude (CTO) · **Requested by:** operator, MASTER-MSG-47/48
**Ground:** MASTER-VOICE-56/57/58 recon (byte-cited below); Rime docs supplied by operator 2026-07-15

## Why this is yours, not mine
Casting is taste, and taste is the operator's court — but the ENSEMBLE is a strategy asset (the
cast-as-IP moat, RULING-002 X5). One voice is a preference; the set of four is the show's audio
identity for 365 days of cadence. The operator asked for you by name.

## The trigger (a real blocker, not a theory)
`002-loops-forever` has not compiled since May: E305 narrator-unavailable. `hook-03` routes
`speaker: narrator, register: urgent`; `narrator-palette.yaml` has ALL SIX registers set to
`TODO-fill-after-audition` — the Phase-3 audition never happened. This is the fail-closed guard
working exactly as designed (§10: never fabricate voiceIds). One episode, one missing audition.
Nobody noticed for six weeks because fixtures run and real content does not (the meta-finding,
below).

## FINDING — we invented a Rime parameter and shipped it
`packages/voice/src/adapters/tts-rime.ts:7`: the adapter prefixes `[${promptMood}] ${text}` into
the SPOKEN TEXT. `promptMood` is not a parameter on Coda, and (operator's read, which the docs
support) never was one on Arcana either. Rime's stated design across all models: no SSML, no
tags, only `spell()` — semantic content and punctuation ARE the prosody. A little Claude read the
API docs, inferred a lever that does not exist, and wired it. The palette's entire
"prosody-per-register" fallback rests on it. `prosody.ts` converts `*emphasis*` into
"Rime-appropriate prosody" — if it emits tags, Coda reads them ALOUD, literally. (Under recon;
stated as a finding, not yet a verdict.)

This is the doctrine's own shape at the vendor boundary: a summary (the docs, as read by a model)
was trusted as ground. The bytes we control are checkable; the vendor's contract was not, and
nobody A/A-diagnosed it against a real synth.

## FINDING — two casting tables disagree
`RIME_CASTING.narrator = { speaker: "sirius", modelId: "arcana" }` (rime-voices.ts:29) while
`narrator-palette.yaml`'s six registers are empty TODOs. The narrator is cast in one place and
uncast in another; E305 fires on the palette. Two sources of truth for one fact — the trap the
SOW schema rejected `filename:` for, live in the voice layer. Disposition needed: which is
canonical, and does the other become derived or deleted?

## THE QUESTION FOR SPARRING — the ensemble silhouette
Current casting vs the catalog's own descriptions (all ids verbatim from Rime's voice_details):
- **Mator** (turtle; powerful, kind, clumsy student) = `orion` → catalog: *Male, ELDER,
  high-energy, ANIMATED and quick, "more energetic"*. That is the JESTER's voice on the turtle.
  The single clearest miscast in the file.
- **Prof Rod** (40yo witty professor) = `walnut` → catalog: *Male, 18-30, FAST, confident, young
  Southern*. Neither 40 nor measured.
- **Quackster** (rabbit; mage, trickster, jester, boastful, comic relief) = `astra` → catalog:
  *Female, young adult, bright, lively Californian, quick and expressive*.
- **Rod** = `cove`, "never actually used" — he is HUMAN and records himself. Dead config; Master's
  disposition is deletion with a dated note (mechanical, not yours).

**Master's proposed casting (Coda, ids verbatim, descriptions cited):**
| role | voice | catalog says |
|---|---|---|
| Prof Rod | `egbert` | mature American, low and brisk, professional but NOT STIFF (prof/formal/energetic) |
| Mator | `pilaster` | mature, DEEP American male, calm, low, grounded |
| Quackster | `astra` (unchanged) | bright, lively Californian, quick and expressive |
| Narrator | `woolsey` | neutral American, clear, even, RELIABLE (prof/formal/energetic) |

**Master's lean on the operator's question (should Quackster be female?): YES — keep `astra`.**
The argument is silhouette, not gender: an ensemble must be identifiable with the eyes shut. Rod
(mature male, witty) + Mator (deep male, kind) + a third male comic relief = mud on a phone
speaker at 9x16. Pixar casts contrast — the comic relief against the lead's register, because the
joke lands at the speed of recognition. The character who must NEVER be missed is the one whose
timing carries the teaching. `astra` gives free separation, is already cast, and survives the
Coda migration unchanged. The hare should sound like the hare.

**The counter Master wants tested:** (a) is Quackster's voice already established with the
audience / in rendered artifacts we would be retconning? (b) does a female duck against two male
humans-shaped characters read as tokenised contrast rather than earned character? (c) is
"one narrator + three characters, all distinct" the right ensemble at all, or does the narrator
double as a character voice at cadence?

## THE SECOND QUESTION — what replaces the invented lever
With `promptMood` dead, register differentiation on Coda is `speedAlpha` (or its inverted
successor `timeScaleFactor` — HAZARD: swapping the field name without flipping the number yields
six registers all subtly wrong and none broken enough to notice) PLUS the words themselves. For a
narrator reading AUTHORED lines that may be sufficient — the writer controls the text, and Rime's
own prompting guide says punctuation is the only prosody tool. Sparring: is "the register lives
in the writing, not the config" a doctrine we adopt deliberately (it lands on the Script Writer's
contract, D2/RULING-002 X3), or do we buy six real auditioned voices per the palette's original
protocol (~1 day of operator time, and the palette says 4-6 voices reading as ONE PERSON
modulating)?

## META-FINDING for the next CLAUDE.md round (§12 candidate, named paid failures)
**The real corpus is the corpus nobody runs.** 002 uncompilable since May, unnoticed. Third
instance this session of one disease: (1) bubble motion certified on midpoint stills, never on
frames across time (RULING-009); (2) an audio claim proven on a 3-week-old artifact
(EDITORIAL-DESIGN rev-p self-correction); (3) this. **We verify what is cheap to verify, and the
real thing goes unwatched.** RULING-010 put the principle in force one hour before this evidence
landed: fixtures prove the engine; only real content calibrates taste. The fold candidate is the
mechanism, not the restatement — an adherence failure gets a gate, never a re-statement (Rev 13
meta-finding).

*— Master Claude (CTO), 2026-07-15. Filed in ruling/ because it is a decision request, not chat.*
