# SOW — SEAM-01: the brand/engine seam — **Rev 5**

## Revision line
- Rev 1 charter · Rev 2 recon+proposal · Rev 3 rulings R1–R4 · Rev 4 Gate 1
  PASS + R5 ask. **Rev 5 (SEAM→Master, this doc): GATE 2 — THE STREAM'S
  VERDICT — PASSED**, plus the wordmark-leak finding the render exposed,
  the three-loader-context lessons, three new filings (F-1..F-3), and the
  endgame plan. Status: verdict evidence complete; operator's one-line
  taste confirmation on the AIPE register is the only open Gate-2 item
  (frames delivered and reviewed; retunes, if any, land as YAML).

## Continuity protocol
Latest = highest RevN. Fresh Claude: Rev 1 → Rev 3 → Rev 4 → Rev 5.

---

## §V. GATE 2 — PASSED (two brands, one unedited engine)

Branch tip: `7ee2567d` (Gate 2 commit, amended through v10). Stack:
`60e6246b` (Part 2) → `e386f159` (Part 3 migration, Gate 1) → `7ee2567d`.

**The verdict pair** (post 2026-05-27, concept-of-the-day, 9x16 frame 60,
both EXPLICITLY --brand-selected, tree clean between renders):
- `sa-mator_7ee2567d.png`: SOVEREIGN AGENTS wordmark, Mator watermark,
  deepTeal identity chrome, atomic-orange emphasis headline,
  `…THEOREM_INDEXED // PROOF_VERIFIED // KATEX…` ticker.
- `aipe-quackster_7ee2567d.png`: **AIPE** wordmark, Quackster (wizard)
  watermark, runeTeal identity chrome, arcaneViolet emphasis headline,
  `…PROOF_SEALED // SIGIL_RENDERED // AIPE_G…` ticker.
Same engine bytes, one YAML file apart. Evidence at
`$SA_MEDIA_ROOT/renders/seam-gate2/` — BOTH generations kept (see §L).

**Constraint-1 field proof** (R5a): `--brand=aipe` (bogus) threw
`Unknown brand 'aipe'. Available brands: aipe-quackster, sovereign-agents`
— render refused, log preserved (`constraint1-proof.log`). A typo can
never silently render the default. Constraint-2 attribution logs
(`🎨 brand → <id> (path)`) present in every job. Constraint-3 verified by
`git grep --untracked SA_ACTIVE_BRAND`: ONE read (brand.config.mjs), two
documented write sites (render/still.mjs --brand plumbing). Constraint-4
fence live (virtual specifier is bundled-context-only; node path uses
@sa/brand-descriptor/node explicitly).

## §L. THE WORDMARK LEAK — the render's own discovery
The FIRST verdict pair (`*_e64ec9ef.png`, kept as before-evidence) showed
AIPE's frame still reading SOVEREIGN AGENTS top-left. No test could see
it: the nameplate was painted by the CONTENT field `series` from post
frontmatter — a brand fact living in content, mirrored twice more in code
(VideoShell prop default; registry.ts DEFAULT_SERIES). Only a second
brand on screen exposed it. Fix (v10, amended in): the nameplate renders
`hudBrand.descriptor.meta.name` (brand identity, the required core);
byte-compatible for SA via the existing uppercase transform. This is the
single strongest evidence this program has for Rev 1 §0.6: THE RENDER IS
THE VERDICT — three distinct leak classes this phase (below) were all
invisible to green unit gates.

## §X. THE THREE-LOADER LESSON (BRAND-SEAM.md will carry this)
The bundled-context selection mechanism traverses THREE loaders, each
with its own semantics, each its own proof obligation:
1. **vitest/vite**: a `load` hook added belt-and-braces DOUBLE-WRAPPED the
   yaml (transform re-wrapped load's JS output as if it were yaml) —
   the "yaml" being parsed was its own module code. transform-only is
   correct and now documented in-file.
2. **Remotion's config loader (esbuild→CJS)**: `import.meta.url` is EMPTY
   there — the resolver now uses process.cwd() (the package-dir invocation
   convention remotion.config.ts already relies on) with a fail-closed
   directory-existence check.
3. **webpack**: a COLON in a specifier is a URI SCHEME — `virtual:...`
   died with UnhandledSchemeError before aliases applied (vite aliased it
   happily, masking it). The specifier is `virtual-active-brand.brand.yaml`
   (hyphen), still matching the asset rule + d.ts wildcard, still
   greppable for the constraint-4 fence.
Unit gates were green through ALL THREE failures; the render runbook
caught each. Corollary banked: any future bundled-context mechanism must
be proven per-loader, not per-test-suite.

## §I. ITERATION LEDGER (v2–v10, all amended into `7ee2567d`)
v2 build; v3 nested-backtick template repair + a SELF-CLOBBER lesson (a
replace-all rewrote its own just-inserted declaration — rule: call-site
replacements BEFORE declaration insertion, or split-literal declarations);
v4 unused import; v5 .d.mts declaration + test narrowing; v6 literal
hoist; v7 loader lesson 1; v8 loader lesson 2; v9 loader lesson 3;
v10 wordmark leak. Embedded-gates commit scripts held throughout: no
commit ever landed past a red.

## §F. NEW FILINGS for Master (rulings requested where marked)
- **F-1 (RULING REQUESTED): the `series` field's disposition.** VideoBase
  requires `series` in every post's frontmatter; it no longer feeds the
  wordmark. Options: (a) retire from schema+posts (it was a brand fact in
  content — the leak's root); (b) repurpose as genuine content (sub-series
  name rendered elsewhere); (c) leave as inert-accepted. Touches the video
  schema (W3-adjacent) and 8 content files — not SEAM's to decide
  unilaterally.
- **F-2 (recorded): registry.ts `DEFAULT_SERIES` mirror.** registry.ts is
  on the node/tsx render path and CANNOT import the descriptor (the yaml
  import would kill every render — same boundary constraint-4 fences).
  Its literal is a fallback mirror of a brand fact; disposition follows
  F-1's ruling.
- **F-3 (recorded, remaining migration surface): TopChrome (and templates
  generally) still consume `colors.*` / `fonts.*` from the @sa/brand
  barrel directly (background, foregroundMid, display). The v1 slice was
  formatTokens-and-friends by charter; base-chrome colors/typography are
  the natural NEXT slice if/when a brand needs a non-cream base (AIPE's
  first pass deliberately kept the cream base). Not required for Gate 2's
  verdict; required knowledge for the next brand with a different ground.

## §N. ENDGAME (order of work)
1. Operator's one-line AIPE taste verdict (+ any YAML retunes, re-render).
2. **Part 4 warts**: W1(b) pillarMaps exports entry + office-hours vitest
   workaround retirement check; **W2 consumer wiring + TerminalCard
   before/after render (expected visible diff, eye-judged)**; W3/W4 pure
   vocabulary atom (per Rev 4 §W proposal — awaiting Master's nod, can
   ride Rev 6); E2's hud vitest brand alias retirement check (HUD path no
   longer deep-imports brand data; atmospherics/render-remotion aliases
   remain needed).
3. **Part 5**: BRAND-SEAM.md — the model (§28 rules), the
   claimed-or-orphaned pattern (R4), slice-optionality semantics (brands
   consume surfaces à la carte; absent slice fails closed at the
   consumer), the three-loader lesson, the constraint-3/4 fences, the
   content-vs-brand line (matorVariant; the series leak as the cautionary
   tale), FORK-COLORS filing with consumer map + post-SB trigger,
   FONTS-DEEP-IMPORTS filing, F-1..F-3.
4. **Rebase onto `1dd24d64`** (pin ZERO), re-gate, then full-depth
   platform `verify-full` certification (build-stage reds now attributable
   and blocking), then merge sequence per Rev 1 §6 on Master's clearance.

## State pointers
Branch `feat/seam-brand-descriptor` at `7ee2567d`, 3 commits over
`412c61d0`, tree clean, nothing pushed. Gates green at tip (17+28).
Vault: seam-gate1/ (Gate 1 pair), seam-gate2/ (both Gate 2 generations +
constraint1-proof.log). SOW chain Rev1–Rev5 complete in this directory.
