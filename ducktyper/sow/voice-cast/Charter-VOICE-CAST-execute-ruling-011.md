# CHARTER — VOICE-CAST: execute RULING-011, deliver the audition kit

**Created:** 2026-07-15 · **Last-updated:** 2026-07-15 · **Status:** ACTIVE — charter issued, awaiting stream boot
**Issued by:** Master Claude (CTO) · **For:** VOICE-CAST (fresh stream) · **SOWs in:** `sow/voice-cast/`
**Authority:** RULING-011 + Amendments 1 & 2 (Sparring authored R1-R7; the operator ruled the canon).
Cite it; do NOT re-litigate it. Canon: `content/definitions/characters/quackster/bible.md` @ platform `f23cf754`.
**Ground to verify (section 3 — the recon below is Master's hypothesis, the bytes are yours):** MASTER-VOICE-56..59, MASTER-CANON-62.

## Why this stream exists
`002-loops-forever` has not compiled since May: E305 narrator-unavailable — `narrator-palette.yaml`
has all six registers at `TODO-fill-after-audition`. The fail-closed guard is working correctly;
the audition debt is the failure. RULING-011 ruled the ensemble, the operator ruled the canon, and
what remains is mechanical. The operator's ears are the verdict (R2) and this stream's job is to
put a real render in front of them.

## DoD (goal-backward: the operator sits down once, listens, and the cast is decided)
1. **Coda reachable.** `RimeModel` (rime-voices.ts:9) admits `coda`; registry + loader + adapter
   accept it. Coda's real params only: speaker, text, modelId, language, samplingRate,
   timeScaleFactor. NO Arcana-only fields on a Coda request.
2. **Palette filled** against the ruled slate — narrator `woolsey`, all six registers, per-register
   speedAlpha as already specified (explainer 1.0, urgent 1.12, reveal 0.95, warm-cta 1.0,
   deadpan 0.92, whisper 0.85). The palette's TODO guard must go green because the TODOs are GONE.
3. **Recast** (R1): profrod `walnut` -> `egbert`; mator `orion` -> `pilaster`; quackster `astra`
   UNCHANGED (A2.3 — the stance re-framed, the delivery did not). Rod is HUMAN: DELETE his Rime
   config (`characters/rod/voice.yaml`, and he appears in no casting table) with a dated note
   saying why, so the next Claude does not read it as configuration.
4. **R3 disposition:** `narrator-palette.yaml` is canonical; `RIME_CASTING` becomes derived from it
   or is deleted. ONE fact, ONE home. State which you chose and why in the SOW.
5. **Dead-config sweep (A1 F5):** `promptMood` out of studio/character/schemas.ts:74,
   studio/voice/router.ts:33, studio/voice/palette.ts:20, narrator-palette.yaml (6 registers),
   and per-character register blocks (quackster/voice.yaml has 3). Fix the stale comment at
   studio/preview/synth-or-cache.ts:14 ("register maps to promptMood") — it describes a mechanism
   that was deleted. KEEP tts-rime.ts's history header and its BRACKETED_PREFIX_REGEX guard: that
   guard is the thing that worked; do not "tidy" it away.
6. **`002-loops-forever` COMPILES.** `make episode-compile episode=002-loops-forever` -> rc=0.
   Behavioral, not presence: the E305 must be gone because the register resolves, not because a
   check was loosened.
7. **The audition kit (R2), the deliverable that matters.** Per character: the FILED
   `referenceLines` (quackster's exist — do NOT invent lines; if a character lacks them, escalate,
   do not author canon) + one SHARED neutral paragraph, rendered THROUGH THE REAL PIPELINE, old
   voice vs new voice side by side. Output a folder + an index the operator opens once and plays
   on a phone speaker. `make voice-audition character=<id>` already exists — recon it before
   building anything new.
8. **Duration-ordering invariant (R4's probe).** Same text at fast/neutral/slow registers produces
   strictly ordered audio durations; a red gate, not vigilance. This is what makes the
   speedAlpha -> timeScaleFactor inversion hazard (above 1.0 SLOWS on Coda; higher SPEEDS on
   speedAlpha) mechanically impossible to get subtly wrong.
9. **Real-episode compile gate (R7).** Every named real (non-fixture) episode compiles in the
   standing gate run. Compile-only, not render — cheap enough to never argue with. 002 would have
   screamed in May.

## Method + fences
- Worktree per section 10 ritual; work_repo: sovereignagents-platform; NEW branch `feat/voice-cast`.
  RULING-007 binds: push at every committed pause.
- **Collision-free by design:** you own `packages/voice` + `packages/studio/src/voice` +
  `narrator-palette.yaml` + the three character `voice.yaml`s. ARCH-SEP has comic-primitives,
  SFX-VAULT has @sa/sfx + music, EDITORIAL-DESIGN has episode-visuals. Stay in your lane; if the
  work reaches outside it, escalate.
- **NEVER fabricate a voiceId** (section 10, standing). Every id in this charter is verbatim from
  Rime's live catalog; verify each against the adapter's own registry before writing it. An id
  that is not in the catalog is an operator checkpoint, never a value you invent.
- **The register lives in the WRITING, not the config (R4).** `prosody.ts` ALREADY implements this
  correctly (plain text + punctuation per register, no tags — verified at MASTER-VOICE-59, C2).
  RATIFY it; do not redesign it. Remaining work there is the writer-facing documentation of its
  three patterns, not a new mechanism.
- Do NOT judge a voice yourself. Casting is perceptual and the operator's court — you deliver the
  kit, you never grade it (section 8 checkpoint 1).
- Escalate: any character missing referenceLines; any catalog id that fails against the live API;
  anything that wants a new dependency (section 8); the per-brand aipe fork (A2.5 — Sparring's,
  not yours, and it does not gate you).

## Boot pointer
Boot per sections 0/1. Read RULING-011 + both amendments, then the quackster bible amendment
(`f23cf754`), then the live bytes. First block: the section 10 provisioning ritual, one step per
block. Increment order: (1) Coda reachability + palette fill + recast [the smallest cut that makes
002 compile]; (2) the audition kit; (3) the two gates; (4) the dead-config sweep + R3 disposition.
File SOW-01 with the identity block before the first code block.

*— Master Claude (CTO), 2026-07-15. The party has its classes and its canon. Give the operator one
sitting and a phone speaker, and the show has its voice.*
