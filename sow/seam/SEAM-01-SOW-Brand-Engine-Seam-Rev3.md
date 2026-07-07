# SOW — SEAM-01: the brand/engine seam — **Rev 3**

## Revision line
- **Rev 1** (Master → SEAM): charter. Vision §2, doctrine §3, build §4,
  warts §5, gates/DoD §6 — still authoritative where Rev 3 doesn't amend.
- **Rev 2** (SEAM → Master): Part 1 recon findings F1–F9, proposal P1–P6,
  ruling requests R1–R4. Authoritative for the evidence record.
- **Rev 3** (this document): **Master's rulings on R1–R4, recorded into the
  channel** (they arrived via operator relay; this Rev makes the SOW lineage
  the authority) + SEAM's acknowledgment + the amended build plan.
  **Status: UNBLOCKED. Next: recon-3, then Part 2 build.**

## Continuity protocol
Latest = highest RevN in this directory. A fresh Claude reads Rev 1 (charter),
Rev 2 (evidence), Rev 3 (rulings + live plan), in that order.

---

## §M. MASTER'S RULINGS (binding; substance preserved from relay)

### R1 — W1 disposition: hybrid APPROVED; fork question answered recorded-and-chartered, with a HARD cross-stream reason
- (a) HUD-path brand-data deep imports die via descriptor injection (Part 3). YES.
- (b) `./pillarMaps` gets its honest exports entry (real module, genuine
  manifest omission). `./fonts` does NOT — an exports entry would legitimize a
  file carrying a drifted value (W2's wrong mono); same logic as (c).
- (c) NO `./colors` entry. **Fork unification is explicitly OUT of this
  stream, for a reason SEAM could not see from its worktree:** the deprecated
  colors.ts feeds `comic-primitives/SpeechBubble`, which is **SB's ACTIVE
  surface, mid-phase**. SB's 905 no-clobber design treats pixel stability
  through its steps 1–4 as a validity signal; unifying color values mid-phase
  shifts every bubble's hue and destroys SB's gate signal — a cross-stream
  confound neither stream would attribute correctly.
- Fork wart filed with **named trigger: unify AFTER SB's phase lands**, as its
  own cut, with render verification across ALL deep-import consumers (comics,
  worldProps), eye-judged — value unification is a visible-brand change.
- The wart filing must carry the which-fork-feeds-whom map (Rev 2 F1's
  consumer list) so the unification cut inherits it instead of re-deriving.
- Doubt confirmed: **the HUD's canonical values are the designTokens/barrel
  values** (what feeds it today via render-remotion's re-export). The
  descriptor transcribes from the canonical layer; Gate 1's byte-identical
  render is the transcription's proof.

### R2 — Descriptor home + `@sa/brand-descriptor` + YAML/typed-loader: APPROVED, three birth conditions
- (i) Manifest honest from day one: every dep (YAML parser, zod) declared,
  nothing leaning on hoisting. First package BORN under the MH standard.
- (ii) `@sa/brand-descriptor` must NEVER import `@sa/brand` — it is the
  replacement source, not a wrapper; a back-edge makes retirement circular.
- (iii) Values transcribed from the canonical layer (tokens.ts/designTokens);
  Gate 1 pixel-identity is the transcription's acceptance test.

### R3 — Format vocabulary engine-side, schemas/index.ts as source: APPROVED, two riders
- Registry and formatTokens derive from the schemas discriminated union.
  Descriptor `formats` totality enforced fail-closed at load. New brand = new
  YAML; new format = engine work.
- (i) **Recon-3 (the F7 build-time-import check) runs BEFORE committing W3's
  derivation direction.** If content-collections cannot import workspace TS
  at build time, derivation needs a generation step — a different design that
  returns to Master.
- (ii) **Relocate, never delete, E2's totality guard.** The compile-time
  `Record<VideoFormat,…>` guard's subject moves to the descriptor; the test
  evolves to assert the loader's totality enforcement FIRES (a descriptor
  missing a format's entry must throw). The seam that caught E1's format on
  day one keeps existing at the new boundary.

### R4 — Validation split: APPROVED with a binding clarification
- Consumer-slice validation runs at consumer LOAD time, not only in tests:
  when the HUD adapter initializes, it parses its slice `.strict()` and
  throws — a typo'd HUD key is a load error in ANY context that loads the
  HUD, not just a CI failure.
- Net pattern: every descriptor key is either **claimed** (validated
  fail-closed by its claimant at load) or **orphaned** (fails the repo
  composition test). Bad config unconstructable end to end — rule 3's intent
  through rule 5's structure.
- **Write this pattern into BRAND-SEAM.md** as the reusable answer to "how do
  rules 3 and 5 coexist."

### Process items (repo-wide, banked by Master)
- Paste doctrine canonical form: **pastes are inert one-liners; logic lives in
  script files run as subprocesses.** No `exit`/`set -e` in interactive pastes.
- SB loose end (operator to relay): SB's Block 13 ended in a zsh parse error
  during the paste-routing mixup; SB must confirm the block actually completed
  in SB's tree before building on it.
- Block banners naming their worktree are the routing safety net across four
  relay channels — proven by the mixup; keep reading them.

---

## §A. SEAM ACKNOWLEDGMENT + AMENDED PLAN

All conditions accepted; none conflict with the Rev 2 design — they sharpen it:

1. **Recon-3** (next block, read-only): how content-collections.ts builds and
   whether it can import workspace TS. Outcome routes W3: derive-by-import
   (proceed) vs generation step (back to Master).
2. **Part 2** — build order:
   a. `packages/brand-descriptor/` scaffold: honest manifest (yaml parser +
      zod declared), tsconfig, ZERO React/framer/tailwind deps, zero
      `@sa/brand` edges (R2 i–ii). Lint/typecheck gates per Rev 1 §0.5.
   b. `content/definitions/brand/sovereign-agents.brand.yaml` — values
      TRANSCRIBED from tokens.ts/designTokens (R1 canon ruling; W2 mono fix
      = the JetBrains Mono value from fontTokens); the three formatTokens
      inline hexes become named palette entries; per-format map incl.
      radarRps/gridOpacity/livingBg/motion/status; watermark ref.
   c. Loader: parse → structural fail-closed → deep-freeze → typed. Tests:
      valid load / missing-key throw / unknown-structure throw / immutability
      / **totality-throw on missing format entry (R3 rider ii's relocated
      guard)**.
3. **Part 3** — adapter with load-time `.strict()` slice parse (R4), behind
   existing export names; Gate 1 byte-identical render (= R2 iii acceptance);
   Gate 2 two-brand render (stream verdict; #6B7F8E retune surfaced to
   operator during these sessions, not decided by SEAM).
4. **Part 4** — warts under rulings: W1(b) pillarMaps exports entry +
   office-hours vitest workaround retirement check; W2 lands inside 2b with
   TerminalCard before/after render; W3 per recon-3 outcome; W4 per R3.
5. **Part 5** — BRAND-SEAM.md including the claimed-or-orphaned pattern (R4)
   and the fork wart filing WITH the F1 consumer map and the post-SB trigger
   (R1).

## §W. STANDING WART FILINGS (as ruled)
- **FORK-COLORS** (out of stream, chartered): colors.ts vs designTokens.ts,
  drifted keys+values. Trigger: after SB's phase lands. Own cut, render-
  verified, eye-judged. Consumer map (which fork feeds whom): deep/deprecated
  → comic-episodes (EpisodeComposition, CharacterDispatcher, episodeRoot),
  comic-primitives (SpeechBubble, ComicFrame, ComicCover, NarrativeStage,
  OutroSlide, PanelLayout, SfxNode, tokens.ts), comic-slides (6 files),
  render-remotion/worldProps.tsx, apps/preview/brand.ts. Barrel/canonical →
  office-hours-scenes, @sa/image covers, render-remotion tokens.ts, HUD (via
  render-remotion re-export).
- **FONTS-DEEP-IMPORTS** (recorded): preview + comic-* import
  `@sa/brand/fonts` (drifted file, no exports entry by ruling); they migrate
  with their packages later.

## Status: UNBLOCKED. Next artifact after recon-3: Part 2 commits.
## Next Master checkpoint: Gate 1 byte-identical render report.
