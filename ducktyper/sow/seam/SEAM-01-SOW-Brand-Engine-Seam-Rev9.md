# SOW — SEAM-01 — **Rev 9: CLOSING SOW** (stream complete)

## Revision line
Rev 1 charter · Rev 2 recon · Rev 3 R1–R4 · Rev 4 Gate 1 · Rev 5 Gate 2 ·
Rev 6 Parts 4/5 · Rev 7 Gate 2b design · Rev 8 Gate 2b PASS + social
watermark. **Rev 9 (SEAM→Master, final): MERGED, certified, retiring.**
Merge `1c0d6314` (--no-ff), double verify-full green at full depth, zero
variance, pushed to arxiv and fast-forwarded to main in the same breath.
feat/54-arxiv retired; all future branches cut from main. One chartered
cut remains (R6 atom), then retirement ritual.

## §MAP. REBASE SHA MAPPING (old → new), so the byte-identity proof stays traceable
The full stack was replayed onto e6648442 (PH1 Part C) during the endgame;
every commit took a new SHA. Mapping (pre-rebase → post-rebase):
- 60e6246b → f341b2a7 (Part 2 loader)
- e386f159 → 6982d044 (Part 3 migration/Gate 1)
- 7ee2567d → a96a0318 (Gate 2)
- 664d34e0 → 01c39b77 (Part 4A series)
- 2a2b1687 → dd2b1077 (Part 4B W2/W1b)
- 570580c4 → f3df1663 (Part 5 BRAND-SEAM.md)
- 137a6006 → a2a94008 (Gate 2b: chrome/ground/links)
- 2bf1008b → a5c4fa08 (social/web watermark)
(All 8 verified present on origin/main AND origin/feat/54-arxiv; the merge
landed and fast-forwarded. Rebased base: e6648442 = PH1 Part C.)

## §R6-FINDING. W3 CLOSED — already-satisfied-by-nonexistence (Master-ruled)
Recon of content-collections.ts showed its `format` field is the PROTOCOL
format vocabulary (legacy vs moments — the slide→moment migration), NOT the
HUD video-format vocabulary. It does not import or hand-mirror HUD_FORMATS;
its enums are BgmTrackEnum/MusicMoodEnum. The R6 charter placed W3's target
("collections hand-mirror the HUD format literals") at this file on a STALE
PREMISE: the two format vocabularies were assumed to be one namespace; they
are not. The mirror the charter feared does not exist there.
MASTER RULING: W3 is CLOSED as already-satisfied-by-nonexistence. No
`./schemas/formats` exports entry (hud has no exports map; the atom does not
add the epoch's first one for a non-existent consumer). No content-collections
edit. The recon disproved a charter assumption before code moved — the same
discipline that has caught every leak this stream found.

The atom's honest scope (narrowed, engine-internal only):
- (a) extract pure `formats.ts` (HUD_FORMATS + VideoFormat, ZERO imports)
  out of descriptor.ts;
- (b) close W4 — registry.ts's FMT_* union derives from the atom.
DoD (Master rider): the totality guard is the acceptance test — E2's
Record<VideoFormat,…> typing must still compile-ERROR if HUD_FORMATS and any
consuming map fall out of sync after the extraction (verified by a transient
break-and-confirm, then reverted). formats.ts is the single source;
descriptor.ts and registry.ts both derive from it; embedded gates green;
one still-smoke render. Branch: fresh worktree feat/seam-format-atom cut
from origin/main (1c0d6314) — the first branch of the post-arxiv epoch.
**BYTE-IDENTITY PROOF ANCHOR:** banked at pre-rebase `137a6006`
(post-rebase `a2a94008`). sha256 `676e7644…` = Gate 1 after = Gate 1
before = SA frame at Gate 2b. SA's frame is byte-identical across the
ENTIRE migration; the same engine renders AIPE unrecognizably one YAML
away. The engine byte-provably does not know whose brand it wears.
(Exact 8-commit map is in the Rev-8-era reconciliation snapshot; this
records the load-bearing anchor and the two curated SHAs.)

## §DOC. BRAND-SEAM.md additions — status
Fold-at-merge items (confirm folded, or fold in the atom's doc touch):
1. TWO OPTIONALITY FLAVORS — required-by-consumer (throws loud) vs
   presence-optional (renders nothing); no defaults either way; flavor
   declared per-slice in the contract. The general answer to the
   Cosmovitral amendment's optionality question.
2. GRADIENT ESCAPE HATCH — ground carries palette-ref ROLES plus one
   raw-CSS `gradient` list (multi-stop gradients aren't single palette
   values). FENCE: gradient strings are consumable only by CSS-rendering
   adapters — the HUD shell is DOM/CSS under Remotion, clean today, but a
   non-CSS backend (Pixi/WebGPU/RT road) cannot lower raw CSS; recorded as
   a known lowering limitation so the RT stream inherits the fact.
3. SOCIAL-PLATFORM VOCABULARY — platform is an engine-owned fail-closed
   map (socialIcons.ts, platform→lucide icon), same shape as the format
   union and watermark-character set; handles/url are brand data.
4. DECLARED-CHROME CLAIM PATTERN — SA claims its existing primitives via
   the component arm (pixels preserved, ownership transferred); a new
   brand's chrome is an SVG drop + YAML (svg arm), zero engine code.

## §FONTS. Second-consumer proof (one line, as requested)
The post-rebase verdict pair was the fonts-manifest system's SECOND
independent consumer proof: AIPE's Source Serif display face resolved
through Part C's vault-resident manifest links at render time — an
unplanned cross-stream confirmation that the manifest system serves a
consumer it was not built against.

## §R6. THE ATOM — chartered final cut (deferred past merge for focus)
Shape (as designed, as approved):
- NEW pure `packages/hud-sm-shorts/src/schemas/formats.ts`: `HUD_FORMATS`
  (literal tuple) + `VideoFormat`. ZERO imports (node-path safe).
- `schemas/index.ts` derives its z.literal set from HUD_FORMATS.
- `registry.ts` replaces its local FMT_* union (W4 CLOSES).
- `descriptor.ts` imports HUD_FORMATS from the atom; totality guard
  unchanged (re-export for compat).
- `content-collections.ts` imports via a NEW narrow exports entry
  `"./schemas/formats"` on hud-sm-shorts — NEVER schemas/index.ts (whose
  graph reaches React via the atmospherics remotion adapter: the F7
  purity finding). W3's hand-mirroring DIES.
- BRANCH BASE: main at `1c0d6314` (NOT arxiv) — the FIRST branch of the
  post-arxiv epoch. Embedded gates incl. content:gen + one still-render
  smoke. Ledger to Master; merge by standard procedure.

## §RETIRE. Ritual (after the atom lands)
Nothing held (git status --short clean; prompt glyphs don't count);
worktree removed; branch refs deleted; SOW chain Rev 1–9 filed here as the
stream's permanent record alongside SB5's and PH1's chains.

## §RECORD. What the stream leaves
Three gates, each proving what the previous couldn't: Gate 1 the migration
changed nothing; Gate 2 the engine knew nothing (the series-nameplate leak);
Gate 2b absence is absent (declared chrome). Three leak classes no green
gate could see — series nameplate, three-loader contexts, ground-gradient
regression — all caught by putting a SECOND BRAND ON SCREEN. The
three-loader lesson (a bundled-context mechanism is proven per-loader, not
per-suite: vite double-wrap, esbuild empty import.meta, webpack colon-scheme).
A hold on a force-push that was doctrine working even after the snapshot
cleared it. And a repo where adding a brand is one YAML file + an SVG
folder — the commercial door the charter named, unlocked, waiting behind
the same gate everything waits behind: content.
