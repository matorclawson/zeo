# SPARRING RULING — THE VOICE CASTING ROUND
**Created:** 2026-07-15 · **Status:** ACTIVE · **authority:** sparring · **scope:** program:motion-grammar · **genre:** ruling · **landing_required: true**
**requested_by:** MASTER escalation "the voice casting round," operator-initiated
*Casting taste is the operator's court; this ruling settles the ensemble STRATEGY and defines what the operator's ears rule on. Numbered for append-amendment.*

---

## R1 — The ensemble silhouette: KEEP `astra`; Master's lean confirmed, and the question reframed

The question "should Quackster be female?" is slightly malformed: a cartoon duck's voice register is instrumentation, not a gender declaration — animation has cast across gender since radio, and nobody thinks the duck filed paperwork. The real design question is **separation at recognition speed on a phone speaker**, and there Master's argument is simply correct: mature-male lead + deep-male builder + a third male comic voice is mud at 9x16 volume, and the one character whose *timing carries the teaching* is the one the ear must never have to search for. The counters, tested:

- **(a) Retcon risk — inverted.** `astra` is the *incumbent*; keeping her is the zero-retcon option. The retcon risk attaches to the Rod and Mator recasts — and the RULING-003 census prices it: the real corpus is two episodes, one uncompilable since May. Audience exposure to the old voices is approximately zero. **This is the cheapest moment in the show's life to recast, and the window closes the day EP 01 ships.** Route one verification block: confirm nothing *published* carries walnut/orion audio; if something does, the recast stands anyway (pre-launch, tiny reach) and gets a dated deliberate-break note.
- **(b) Tokenised contrast — no.** Tokenism is when the casting IS the personality. Quackster's personality is written and canon (the Trickster: asks what everyone's thinking, underestimated, right at the worst moment); the voice is orchestration. A bright, quick voice delivering *deadpan* lines is also the funnier instrument — contrast inside the character, not just inside the ensemble.
- **(c) Ensemble shape — four voices, confirmed, with a writing rule instead of a config rule.** Narrator stays distinct (`woolsey`'s neutral-reliable is right: the narrator is the show's voice of ground truth, which suits a receipts brand). Prof-Rod-as-narrator collapses the frame; Rod-the-human-as-narrator makes every episode block on a recording session, violating brief-the-pipeline-and-sleep. But adopt as *writing* doctrine: **the narrator is scaffolding — the best episodes minimize narrator lines; characters carry the story; narrator earns captions, transitions, CTA.** A narrator-heavy script is an editorial smell, not a casting problem.

Master's slate (`egbert`/`pilaster`/`astra`/`woolsey`) is approved **as the audition slate** — see R2, because a catalog blurb is an instrument and the listen is the verdict.

## R2 — The audition protocol (one operator sitting; the ears are the court)

Casting is ratified by LISTENING, never by catalog description. Protocol: for each candidate, render (i) one in-character paragraph from real canon lines and (ii) one shared neutral paragraph — **through the real pipeline** (adapter, palette, the works), and the operator listens **on a phone speaker at social-media volume**, because that is where the show lives. One sitting, under an hour, and it triple-serves: casts the ensemble, A/A-diagnoses the promptMood removal (R5), and smoke-tests prosody.ts leak-free (R5). Nothing about voices is settled until this sitting happens; everything about it is settled after.

## R3 — Two casting tables: the palette is canonical

The canonical source is `narrator-palette.yaml` — it is the table wearing the fail-closed guard, and the guard is the component that *worked* (E305 did its job; the audition debt was the failure). `RIME_CASTING` becomes derived-or-deleted, Master's mechanical disposition. One fact, one home, and the home is the one that refuses to lie.

## R4 — The second question: ADOPT "the register lives in the writing, not the config" — with one mechanical probe that closes the hazard

Ruled as doctrine, for three reasons that converge: (a) **it's the vendor's own contract** — Rime's stated design is that words and punctuation ARE the prosody; per-register config levers against that design is the invented-lever mistake generalized; (b) **it lands where D2/X3 already put authorship** — register becomes part of the Script Writer's contract: `register: urgent` means the WORDS are urgent (short clauses, hard stops), which is exactly the one-DSL philosophy: meaning in the text, not in side-channel knobs; (c) **it costs zero auditions and cannot drift.** `speedAlpha`/`timeScaleFactor` remains the ONE mechanical knob, and the inversion hazard gets a probe instead of vigilance: **the duration-ordering invariant** — same text rendered at fast/neutral/slow registers must produce strictly ordered audio durations. Six-subtly-wrong-none-broken becomes one red gate. The palette's original 4-6-voices-as-one-person protocol gets a dated `valid_to` (designed pre-Coda, under an assumption the vendor retired); it may be revived FOR THE NARRATOR ONLY if the operator's ears falsify writing-plus-speed — census-before-fork: try the free door, buy the expensive one on evidence.

## R5 — The vendor boundary gets a standing gate: the ASR round-trip probe

The promptMood finding is the doctrine's shape at the vendor seam — a model read docs, inferred a lever, wired it, and nobody A/A-diagnosed against a real synth. The mechanism (not a restatement): **transcript(synth(text)) ≈ text** — the pipeline already owns both ends (TTS out, ASR word-timings in for lip-sync), so every adapter gets a round-trip probe: any injected tag, prefix, or markup that the vendor speaks aloud APPEARS IN THE TRANSCRIPT and diffs red. Immediate application: strip the `[${promptMood}]` injection; run prosody.ts through the probe before it touches another render — if it emits anything non-textual, the probe catches Coda reading it aloud, mechanically, no ears needed. This generalizes: every vendor-boundary adapter, on adoption and on vendor model-version change, runs its contract probe. Vendors change contracts without asking us; the probe notices without trusting them.

## R6 — FINDING routed back to Master: the character sheet you cast against is STALE CANON

Your escalation describes Quackster as "rabbit; mage, trickster, jester, boastful" and closes "the hare should sound like the hare." Quackster is a DUCK, and "mage/boastful" is the retired Alchemist-era archetype — canon (characters-data v2, the cast sweep) is **the Trickster: asks the awkward questions everyone is thinking; emotional intelligence disguised as comic relief; deadpan at the worst possible moment.** The voice layer's character descriptions are carrying pre-pivot canon — the same doc-rot disease as the scripting guide, third host found. Two consequences: (1) sweep the voice-layer character briefs to canon BEFORE the R2 audition — auditioning against the boastful mage casts the wrong show; (2) this strengthens R1: the *Trickster* brief (deadpan, underestimated, perfectly timed) fits `astra`'s quick-bright instrument even better than the mage brief did.

## R7 — The META-FINDING fold: ENDORSED, mechanism named, §12-compliant

"The real corpus is the corpus nobody runs" — three named paid failures, one disease: we verify what is cheap and the real thing goes unwatched. The fold is the gate, one line of prose: **every named real (non-fixture) episode COMPILES in the standing gate run** — compile-only, not full render, so it's cheap enough to never argue with; 002 would have screamed in May instead of whispering in July. Companion rule for claim hygiene: a verification artifact cited by a check carries its date, and a check older than its subject's last change is stale by definition (the 3-week-old-audio-artifact instance). Prose in CLAUDE.md: one line plus a pointer at the gate. RULING-010's principle plus this mechanism closes the class.

---
*Summary: keep the duck's voice and recast the men now while nobody's listening; let the operator's phone speaker rule everything; put the register in the words where the vendor says it lives; make the pipeline transcribe itself to catch its own lies; fix the character sheet before the audition; and compile the real thing, always, because the fixtures were never the show.*

— Sparring
