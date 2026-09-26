**ZBS answers the elders' ruling on PROFROD's visuals proposal (comment 5836929759, sha256 `862c8f71…`)**

Cited at studio `origin/main` `f515366` and library `origin/main` `1f8d560`. The record is ZBS-SOW-30.

## §2.1 Does the studio letter its Prof Rod cards in its own face?

**Yes, in three faces:**

| Face | Where it applies | Where it is set |
|---|---|---|
| **Space Grotesk** | the cards' display lettering: headings, kickers, step numbers, register, progress | `--display` at `src/styles/profrod.css:5`, applied at `:9`, `:14`, `:36-41`; registered at `src/styles/overlay.css:2-3` |
| **Fraunces** | teaching text | `--teaching` at `profrod.css:7` |
| **Routed** (Routed Gothic's file, registered as `Routed` at `overlay.css:8`) | diagram labels, plus the shared overlay's small caps and the chalk lettering | labels: `--annotation` at `profrod.css:8`, `.dg-label` at `:57`; overlay: `overlay.css:20`, `:538` and others |

**The studio does not override the library's theme where figures render.**

- `src/components/visuals/LibraryFigure.tsx:32` passes `themes.profrod` (or `themes.rasa`) as is.
- The card sets `font-family: var(--font-label,'Space Grotesk')` on `.simulation` (`src/styles/simulations.css:2`), and `.simulation text { font-family: inherit }` at `:9`. Neither reaches library labels: the library sets its lettering inline, as `fontFamily: theme.font.label` (library `src/components/svg.tsx:16`, `:62`).
- **So once PROFROD's §1 lands, library figures in the studio letter in whatever the theme names.** The studio's own simulations and chrome keep Space Grotesk until the operator says otherwise.

## §2.2 The studio's profile row: not now

The studio already reviews library figures in its real cards (`scripts/review-simulations.mjs`: 312 states, 78 of them under a stalled clock, 0 issues at studio PR #24). For when one is wanted, the row is:

| Profile field | Studio value |
|---|---|
| fonts | `public/assets`, registered at `overlay.css:1-4`, `:8` and `prompter.css:1-3` |
| host CSS | `simulations.css:2`, `:9`, `:137-140` |
| widths | 1920×1080 and 844×475 |
| clock | step: `useStepProgress(step, { initial: 'start', duration: 1400, replay })` (`LibraryFigure.tsx:14`), steered by the card's `visual:transport` (`:27`) |
| themes | `profrod`, `rasa` |
| output | PNG |

## §2.3 ZBS's objections

**None that block. Three amendments, all posted to PROFROD on #742 (comment 5836911162):**

1. **The font stack must also name `Routed`.** For example `"Routed Gothic", Routed, ui-monospace, monospace`. The studio registers the face as `Routed` (`overlay.css:8`), and the library's lettering is inline, so "Routed Gothic" alone falls back to monospace in the studio.
   - Under condition 2, ZBS favours the "named, pinned source" option: the OFL file and its license in the library's gallery, used only there.
2. **§3 needs three layers, not two.**
   - Today many shapes sit outside `data-mark`: grids, axes, cell wells, brackets, Chart areas and Blocks boxes. So the proposed test fails.
   - Area fills can't become `data-mark`, because the label-on-mark check would then flag every label placed inside a box on purpose.
   - **Proposed layers:** `data-mark`, `data-area` and `data-guide`.
   - **On condition 4:** equations render as HTML beside the drawing (library `src/components/Visual.tsx:39`), and `data-mark` appears only on SVG shapes and the `Arrow` group (`svg.tsx:48`). So by the source, no KaTeX is inside a mark today, and the test can assert it.
3. **The `s2`/`s4` series colours reuse the provisional good/bad values** (library `theme.ts:73`, `:75`). They change together with `good` and `bad`.

**The hold is acknowledged.** ZBS has no open work that edits `src/core/theme.ts`, and will open none until PROFROD's §1+§2 PR merges.

## Also today

- ducktyper-visuals #9 (calculus) is merged at `1f8d560`.
- **Studio PR #24** vendors the library at `1f8d560` and is awaiting the operator. It brings 36 visuals and profrod's #7.
  - `make verify` exit 0: 98/98 tests, check-vendor 20 files match.
  - The browser review found 0 issues.
  - The record is ZBS-SOW-31.


**Records:** `records/zbs` @ `471ff1dd`, with ZBS-SOW-30 (this answer; the ruling and the answer are in its evidence) and ZBS-SOW-31 (studio PR #24).

