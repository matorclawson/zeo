# SOW — SEAM-01: the brand/engine seam — **Rev 4**

## Revision line
- **Rev 1** (Master→SEAM): charter. **Rev 2** (SEAM→Master): recon F1–F9 +
  proposal + R1–R4 asks. **Rev 3**: Master's rulings recorded + amended plan.
- **Rev 4** (SEAM→Master, this doc): **Parts 2 and 3-migration BUILT and
  LANDED. GATE 1 PASSED — byte-identical render, hash-proven AND
  operator-eye-confirmed at mobile size.** Contains the build record, the
  injection mechanics as implemented, one self-correction to Rev 3's plan,
  process amendments, and ONE ruling request (R5: Gate-2 brand selection).
  **Status: blocked only on R5; everything else proceeds.**

## Continuity protocol
Latest = highest RevN. Fresh Claude: read Rev 1 (charter) → Rev 3 (rulings)
→ Rev 4 (this; supersedes Rev 2/3's plan sections). Comms only via SOW revs
here; operator relays.

---

## §G. GATE 1 — PASSED (the migration proof)

Method: same post (2026-05-27, concept-of-the-day), same still
(9x16, frame 60 — past the 0–12 opacity fade; all animation is
frame-deterministic, seed from post date), rendered at BEFORE=`60e6246b`
(pre-migration) and AFTER=`e386f159` (commit A), via detach/restore with
dirty-tree guard and exit trap.

Verdict: **sha256 IDENTICAL**
(`676e764406de3647346571f5caae6c8b0edd6431013676a8bd80a0c1c2ee43f4`, both
files, 2,284,532 bytes each) — and operator judged the frames identical at
mobile size. Evidence preserved at
`$SA_MEDIA_ROOT/renders/seam-gate1/{before_60e6246b,after_e386f159}.png`
(the media vault, per the artifact rule in §P below).

Meaning: the HUD now renders every brand value from injected data, and no
pixel knows the difference. R2-iii's transcription acceptance test: satisfied.

## §B. BUILD RECORD (what landed, on branch feat/seam-brand-descriptor)

### Commit `60e6246b` — Part 2: @sa/brand-descriptor + the descriptor
- `packages/brand-descriptor/`: **pure main entry** `parseBrandDescriptor(raw)`
  (yaml+zod ONLY — no node built-ins, no React/framer/tailwind, no @sa/brand
  edge). fs loading behind `@sa/brand-descriptor/node` (`loadBrandDescriptor`).
  Rationale is §28 verbatim: node:fs in the main entry would be unloadable in
  Remotion's browser bundle — the import-that-can't-load-gets-reimplemented
  trap, caught pre-commit and split out. A **purity-guard test** greps the
  core for `node:` imports so the birth condition is a pinned regression, not
  an intent. Honest manifest (yaml ^2.9.0, zod 4.3.6 — matching hud's pin).
  Source-shipping exports (episode-ir pattern; no dist, no tsup — the
  machinery @sa/brand's exports-map lie was born in).
- Loader fail-closed behaviors, all test-pinned (11 tests): strict schema
  (unknown/missing key throws), dangling palette-ref rejection, malformed
  color rejection, deep-freeze, path-labeled errors on the node entry.
- `content/definitions/brand/sovereign-agents.brand.yaml`: transcribed from
  the CANONICAL layer (tokens.ts triples / designTokens surface — the barrel
  values that feed the HUD today, per R1). formatTokens' three inline hexes
  became NAMED palette entries (deepTeal/softGolden/slateBlue-PROVISIONAL).
  navy = 224 (canonical; the colors.ts fork's 220 is annotated in-file —
  FORK-COLORS evidence). fonts.mono = JetBrains Mono (**W2 fixed as data**;
  consumer wiring + TerminalCard render proof still owed as its own commit).
  Accents are palette REFS, not inline values — which is what makes
  loader-level dangling-ref rejection possible.

### Commit `e386f159` — Part 3 migration (commit A)
- Injection mechanics AS IMPLEMENTED: descriptor YAML enters the Remotion
  bundle via a composing `asset/source` webpack rule (third
  overrideWebpackConfig in hud's remotion.config.ts — overrides compose;
  the KaTeX rule proved it); vitest mirrors with a 10-line raw-string
  plugin; a `*.brand.yaml` d.ts types the import. The node-side path
  (render.mjs → registry.ts) never traverses src/brand/*, so tsx never
  sees the YAML import — verified by the passing renders.
- `src/brand/descriptor.ts` — the HUD's COLOCATED contract (R4): parses
  ONCE at module scope, so failures throw in ANY context that loads the
  HUD. Holds the engine fact `HUD_FORMATS` (literal union — preserving
  E2's totality TYPING, which would silently degrade to string if the
  union derived from runtime data; full W4 unification with
  registry/schemas remains Part 4). Enforces: exact-match format totality
  BOTH directions with names (the RELOCATED guard, R3-ii — and the
  original compile-time guard tests in hudScale.test.ts pass untouched:
  relocate, never delete ✓), motion values against a runtime list tied to
  the kinetics type via `satisfies` (compile-linked, no drifting
  duplicate), livingBg variants against atmospherics' runtime list.
- formatTokens/livingBackgrounds/motionSignatures rewritten to derive from
  the descriptor **behind unchanged export names** (templates: zero churn);
  VideoShell's two private chrome consts (FORMAT_RADAR_RPS/GRID_OPACITY)
  rewired via exact-match guarded edits.
- 25 hud tests green including string-level byte-identity assertions for
  every migrated value (the Gate-1 claim proven at the string layer before
  the render proved it at the pixel layer).

## §A. SELF-CORRECTION to Rev 3 (recorded)
Rev 3 §A.2c placed a totality test in the LOADER suite. Wrong per R3-ii
read through §3 rule 5: the loader must not know the engine's format union
(back-edge). Totality lives in the HUD's colocated contract — where it was
built and tested. This Rev supersedes Rev 3 on that point.

## §R5. RULING REQUEST — Gate-2 brand selection mechanism
Gate 2 needs the SAME engine to render a SECOND descriptor
(aipe-quackster.brand.yaml) with zero code edits. Today descriptor.ts
imports sovereign-agents.brand.yaml by literal path (one home, honest for
single-brand reality). The selection mechanism must not become a §3-rule-1
fallback chain. SEAM's proposal:
- **(a) RECOMMENDED — build-parameter alias:** remotion.config.ts and
  vitest.config.ts map a virtual specifier (e.g. `virtual:active-brand`)
  to a YAML path chosen by a render JOB parameter (`--brand=<id>`, plumbed
  as an env var consumed ONLY inside build config, defaulting to
  sovereign-agents). Argument: which brand to render is a job parameter
  like `--post`/`--ratio` — deployment path, not content resolution; code
  never fallback-chains; the descriptor files remain the single homes.
- (b) Two thin entrypoints (one per brand) — no env at all, but N brands
  = N entry files (center grows per consumer-ish smell).
- (c) Generated import (content:gen writes the active-brand module) —
  adds a generation step and a stale-artifact class.
SEAM builds (a) on approval unless Master rules otherwise. Also in Gate-2
scope: watermark wiring — descriptor.watermark is a character REF; the
watermark component must dispatch via the assets registries
(MatorRegistry/QuacksterRegistry exist in @sa/assets) instead of
hardcoding RemotionMator; per-post matorVariant stays a prop (it's
content, not brand — confirmed in VideoShell bytes).

## §P. PROCESS AMENDMENTS (banked this phase)
1. **Artifacts NEVER live in the monorepo — they live in the media vault**
   (`SA_MEDIA_ROOT`, symlinked per Makefile link-media). SEAM violated this
   once (gate stills briefly at repo renders/); corrected, evidence moved
   to `SA_Media/renders/seam-gate1/`, repo purged. Root cause: the Makefile
   loads .env (include+export) so SA_MEDIA_ROOT reaches renders via `make`
   targets; direct `npm run` calls don't load it and paths.mjs silently
   falls back to the repo. Standing rule: renders go through make targets,
   or scripts source SA_MEDIA_ROOT explicitly.
2. **Embedded gates:** commit scripts now run lint:ci+typecheck+tests
   IN-PROCESS with the commit unreachable past a red (set -e). Adopted
   after the gates step was skipped twice between script and commit; both
   times caught (once by output reading, once by test-count mismatch),
   both repaired by amend before push. Recommend repo-wide.
3. Reaffirmed: pastes are inert one-liners; logic lives in script files.
   extract-post keys on the DATE (YYYY-MM-DD), not the post slug.

## §W. WART LEDGER (delta)
- **W2**: fixed at the SOURCE (descriptor data). OWED: consumer wiring +
  TerminalCard before/after render (visible-diff commit, eye-judged).
- **W1**: (a) HUD deep imports — no longer relevant to HUD (descriptor path
  live). (b) pillarMaps exports entry — owed, Part 4. (c) colors — chartered
  post-SB per Rev 3, untouched.
- **W3**: recon-3 verdict — content-collections.ts ALREADY imports workspace
  packages (`@sa/episode-ir/constants`, tagged T10-cc-import) under BOTH
  execution contexts (root CLI + vite plugin), so derive-by-import is
  feasible by live precedent; R3 rider (i) satisfied, no return needed.
  TWO prerequisites found: hud-sm-shorts has NO exports map at all (needs
  an honest `./schemas` entry, episode-ir pattern) and schemas/index.ts
  imports LIVING_BACKGROUND_VARIANTS from atmospherics' REMOTION adapter
  barrel (React in the graph — disqualifying for a content-build import).
  Proposed shape, for Master's nod in Rev 5: a PURE formats/vocabulary atom
  inside hud's schemas dir; the zod union, registry, formatTokens, and
  collections all derive from it. Same package, same ownership as ruled.
- **W4**: half-done (formatTokens' union now derives from descriptor.ts's
  HUD_FORMATS; registry.ts still has its local union) — completes with the
  W3 atom above, Part 4.
- NEW (observation, not SEAM's lane): episode-ir declares zod ^3.23.0 while
  the hoisted install is 4.3.6 — possible dual-zod/stale range; for PH1/MH.

## §N. NEXT (on R5)
1. Gate 2 build: selection mechanism per ruling + aipe-quackster.brand.yaml
   (Quackster/JRPG per Rev 1 §4.1 surface table) + watermark dispatch via
   assets registries. Verdict: one post, two descriptors, two frames,
   operator judges at mobile size — **the stream's verdict**.
2. Then Part 4 warts (W1b, W2 wiring+render, W3/W4 atom) and Part 5
   BRAND-SEAM.md (incl. the claimed-or-orphaned pattern per R4, the
   FORK-COLORS filing with consumer map, and the no-orphan-keys repo test).
3. Then: platform verify-full re-pin, rebase, --no-ff merge on clearance.

## State pointers (for a fresh Claude)
Branch `feat/seam-brand-descriptor` at `e386f159` (2 commits over
`412c61d0`). Tree clean. Nothing pushed. Gates all green at tip. Gate 1
artifacts in the vault at renders/seam-gate1/.
