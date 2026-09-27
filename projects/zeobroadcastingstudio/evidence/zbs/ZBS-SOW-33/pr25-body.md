The operator, 2026-09-26: "we don't use space grotesk, but somehow it has remained". This PR takes Space Grotesk out of the Prof Rod show and letters the show the way DuckTyper's brand file does (`brands/profrod/profrod.brand.yaml` @ `743ea21`):
- display is Fraunces (`:50`);
- small print and annotation are Routed Gothic (`:52`, `:57`).

## Commit 1: the library at `0515999`

The vendored library now includes PROFROD's #11: Prof Rod figures letter in Routed Gothic (resolved here as `Routed`), and `profrod-board`'s chalks are sage and clay.

## Commit 2: Prof Rod type

**`profrod.css`**
- `--display` is now Fraunces.
- The small-caps chrome moves to `--annotation` (Routed): brandlock, kickers, step numbers, lesson register and progress, eyebrows, hero line, ticker labels, diagram nodes and data-slip labels.
- Headings, the clock, the cover and the ticker body stay in `--display`, which is now Fraunces. The clock gets tabular figures so it doesn't jitter.
- `font-synthesis-weight: none`: Routed Gothic has one weight, so the browser never fakes a bold.

**`simulations.css`**
- Two variables replace the hard-coded face: `--sim-label` (Routed) for card labels and values, and `--sim-copy` (Source Serif 4, like the transcripts' message bodies) for prompts, queries, excerpts, receipts and notes.
- Rasa sets both to Plex, as before.

**`overlay.css`**
- The shared defaults fall back to Plex.
- The `@font-face` for Space Grotesk is removed.
- The Rasa show's diagram data-slip labels change from Space Grotesk to Plex, Rasa's own face. That is the only change on the Rasa side.

**Assets, layout and review**
- The two Space Grotesk WOFF2s and their license leave `public/assets`, along with their lines in the manifest and the combined OFL.
- `Bare.astro` preloads Routed Gothic instead.
- `review-brand.mjs` no longer expects Space Grotesk.

**Guard.** `scripts/profrod-type.test.mjs` fails if:
- any rendered studio file names the face;
- a Space Grotesk file is served;
- `profrod.css` stops following the brand file.

It has a self-test. Two copies are exempt because they are fixed upstream: `src/vendor`, the library's, and `src/brand/tokens.ts`, profrod-site's copy that still names Space Grotesk. Nothing in the studio renders from `tokens.ts`.

**Docs.** The brand README and `docs/reference.md` are updated to match.

## The simulation review now measures ink

With Routed Gothic, `review-simulations.mjs` flagged 29 label overlaps in the studio's own simulations. **None is visible** (the before/after screenshots are in the evidence).

- **The cause:** Routed Gothic's ascent and descent metrics make each label's box much taller than its letters, so labels stacked about one em apart overlap by box.
- **The fix:** the check now takes each label's vertical extent from the glyphs actually drawn, via canvas `measureText`, and its horizontal extent from the rendered advance as before.
- **Its self-test runs first, in Routed:**
  - labels stacked one em apart overlap by box (`stackedBoxes: true`) but not in ink (`stackedInk: false`);
  - two labels on the same line do overlap in ink and are caught (`sameLineInk: true`).

## Gate at `a145043`

- `make verify` exit 0:
  - check-vendor: 20 files match `0515999`;
  - astro check: 0 errors;
  - 102/102 tests;
  - the market check passes;
  - 811 pages built.
- `review-simulations`: 312 states, 78 under a stalled clock, 0 issues, self-test as above.
- `review-brand`, profrod and rasa: 0 errors, 0 overflows, all faces loaded (Fraunces, Source Serif 4, Routed, JetBrains Mono; Plex).

## For the operator: one legibility question, not fixed here

Routed Gothic draws "1" as a bare stroke and "0" as a round O. In figures and cards this reads as:

| Written | Reads as |
|---|---|
| "n1 soup" | "nl soup" |
| "n11" | "nll" |
| "hop 1" | "hop l" |
| "dimension 1" | "dimension l" |
| the index "01" | "OI" |
| the library's axis ticks "1" and "−1" | "l" and "−l" |

The brand file sets Routed Gothic for `mono` too, so profrod-site already lives with this.

**Should numbers in teaching figures stay in Routed Gothic,** or take a face with a distinct 1 and 0? JetBrains Mono already carries the studio's readouts, and Fraunces has clear figures. It's a brand decision; this PR doesn't make it.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01TtP5jfMzS8quR7kJbkniCh
