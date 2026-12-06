# House Style — Visual Grammar Extension, Phase A

The shared visual language for arXiv-grade animated-comic episodes. This is the
Phase A deliverable: a typed token layer (`src/houseStyle/`) plus this spec.
Every overlay primitive in Phase B consumes it; nothing in the overlay set
hardcodes a colour, font, easing, duration, or box value.

Canonical source: `src/houseStyle/houseStyle.ts` and `src/houseStyle/motion.ts`.
`src/houseStyle/houseStyle.tokens.json` is a resolved-value mirror for non-TS
consumers (the agent pipeline, design tooling).

## 1. Principle

The house style is an *alias layer over `@sa/brand`*, not a parallel palette.
Brand-derived tokens reference `@sa/brand` directly so they can never drift; the
work introduces new tokens only where the brand genuinely has no equivalent
(code-panel colours, box geometry, overlay motion). When the brand changes, the
brand-linked half of the house style changes with it.

## 2. Colour

### 2.1 Brand-linked tokens

Per the SOW's open question (§10.3 — "map prior proposal colours to existing
palette tokens"), the prior-proposal colours are aliases onto the existing
brand palette, not new hexes:

| House token    | Brand source            | Resolves to          | Meaning |
|----------------|-------------------------|----------------------|---------|
| `insight`      | `colors.primary`        | Atomic Orange        | the insight treatment — RESERVED |
| `theoryLine`   | `colors.secondary`      | Retro Teal           | structure, theory, the calm side |
| `surfaceWarm`  | `colors.backgroundCard` | Card Cream           | recessed overlay surfaces |
| `surfacePage`  | `colors.background`     | Warm Cream           | the page |
| `ink`          | `colors.panelBorder`    | warm near-black      | outlines, primary text |
| `inkMid`       | `colors.foregroundMid`  | warm gray            | secondary text |
| `paper`        | `colors.bubbleBg`       | warm white           | overlay box fill |
| `accentBrass`  | `colors.accent`         | Golden Brass         | counters, ticks, quote marks |

`insight` (Atomic Orange) is reserved. It marks the one idea a moment turns on
— a highlighted term, a pull-quote rule, the winning side of a comparison. It
is never used as a generic fill. Atomic Orange stays meaningful precisely
because it is one referenced token, never re-typed.

### 2.2 Grammar-local tokens

New tokens this work introduces. The code group is rendered by Phase B; the
notation/furniture group is *defined here* for Phase C/D forward-compat, per
the Phase A mandate to spec the full set.

Code panel (Phase B): `codeBg`, `codeFg`, `codeKeyword`, `codeString`,
`codeComment`, `codeNumber`, `codeLineHighlight`, `codeGutter`.

Notation & furniture (Phase C/D — defined, not yet rendered): `equationDim`,
`equationDefault`, `equationHighlight` (= `insight`), `theoremBorder`,
`definitionFill`, `algorithmLineCurrent`, `terminalCursor`, `dashboardAlert`.

## 3. Typography

Faces follow the prior proposal and resolve through `@sa/brand/fonts`:

- `display` — `fonts["animated-comic"]` (Space Grotesk) — dialogue, captions, body.
- `heading` — `fonts.display` (Space Grotesk) — headers, quote-pulls, badges.
- `mono` — `fonts.mono` — code and notation.

The five-step type scale, in px at the 1080-wide canvas. Overlays size their
internals off these and never hardcode a font-size:

| step | size | leading | tracking |
|------|------|---------|----------|
| `xs` | 18   | 1.35    | 0.01em   |
| `sm` | 24   | 1.32    | 0.005em  |
| `md` | 32   | 1.28    | 0em      |
| `lg` | 44   | 1.16    | -0.015em |
| `xl` | 60   | 1.06    | -0.025em |

## 4. Motion

Motion is frame-driven, never wall-clock — Remotion renders deterministically,
so framer-motion's time-based components are not used in render primitives.
Durations are authored in milliseconds (frame-rate independent) and converted
to frames at render time.

Named easings (`motion.ts`): `quinticOut`, `quarticIn`, `cubicOut`,
`cubicInOut`, `linear`, `backOut`.

Named timings:

| timing            | duration | easing       | use |
|-------------------|----------|--------------|-----|
| `entryConfident`  | 350 ms   | `quinticOut` | the default entrance |
| `exitSoft`        | 250 ms   | `quarticIn`  | the default exit |
| `stamp`           | 420 ms   | `backOut`    | payoff-card impact |
| `revealStep`      | 220 ms   | `cubicOut`   | one item in a staggered reveal |

`dwell` is the hold between entry and exit: 800–2000 ms advisory range. The
actual hold is whatever an overlay's render window leaves after entry and exit
are subtracted.

`overlayPhase()` is the single timing primitive every overlay consumes. Given
the absolute frame and the overlay's window it returns four normalised
channels: `entry`, `exit`, `reveal` (drives internal staggering), and a
pre-eased `opacity`.

## 5. Box styles

Matched to the existing `SpeechBubble` / `ComicFrame` / `OutroSlide`
treatment so overlays sit on the same shelf as everything already on screen.

- **Radius** — `sm` 8, `md` 14, `lg` 18, `pill` 999.
- **Border** — `hair` 1.5, `regular` 2.5, `heavy` 4 px, in `ink`.
- **Shadow** — hard, non-blurred paper-cutout offsets: `soft` `3px 4px 0`,
  `card` `4px 5px 0`, `stamp` `6px 7px 0`.
- **Sticker** — for figure/screenshot overlays: ±1.4° hand-placed tilt, 4 px
  border, `8px 10px 0` shadow.

## 6. Layering

Overlays render at full opacity, above the ambient/furniture/character stack.

| layer       | opacity   |
|-------------|-----------|
| ambient     | 0.30–0.50 |
| furniture   | 0.85–1.00 |
| characters  | 1.0       |
| overlays    | 1.0       |
| diagrams    | 1.0       |

Overlay z-index band starts at `OVERLAY_Z_BASE = 70` — above characters
(~10–40) and the IR bubble layer (~60), consistent with the stable-overlay
layer in `EpisodeComposition`. Overlays default to `cameraBehavior: "fixed"`,
so a camera move never drags the text off-screen.
