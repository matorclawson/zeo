# Information Display Props — Catalog and In-Universe Use Plan

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** DRAFT

## Purpose

The operator supplied ten world-prop candidates in
`SA_Media/information_displayers_props` (the requested name was
`information_display_props`; the extra `ers` is the live directory spelling).
They can make episodes and HUDs feel inhabited, but they are not interchangeable
overlays. A data surface needs a readable, bounded screen; an ambient prop needs
to support the beat without asking the viewer to read it.

This catalog separates those roles, declares the proposed safe data regions, and
sets the conversion/regeneration decision before any live registry mapping.

## Evidence and source state

The visual inventory was rendered from every source wrapper and is retained only
under `SA_Media/tmp`:

* contact sheet: `SA_Media/tmp/information-display-props-20260824/information-display-props-contact-sheet-labelled.png`
* machine inventory, original SHA-256, dimensions, wrapper structure, and alpha
  bounds: `SA_Media/tmp/information-display-props-20260824/inventory.json`

Every one of the ten `.svg` files contains two `<image>` elements with data-URI
raster payloads. They are **not genuine SVG assets**. Their C2PA metadata and
source hashes are useful provenance, but none may enter the live prop registry or
be rendered as a purported pure-SVG source. The catalog below is therefore a
design/selection plan, not an approval to use those wrappers.

## Roles and display decisions

Coordinates are normalized to the rendered 600×600 diagnostic image. A production
conversion freezes its final `dataRegion` only after the final genuine SVG is
approved; the values below are candidate regions, not a registry contract.

| Source | Visual reading | Proposed role | Candidate safe surface / density | Best story beats | Decision |
|---|---|---|---|---|---|
| `roboarm-1x1_small_screen.svg` | Front-facing brass articulated arm with a small black monitor | micro-status display | `x .35–.66, y .08–.22`; one 2–4 word status or icon, never paragraph text | a tool is fetched, blocked, or approved; a character points/reaches | Convert; no regeneration needed. The screen is front-facing but deliberately too small for exposition. |
| `roboarm-1x1_tilted_screen.svg` | Articulated arm holding a large, mildly rotated cream screen | feature display | quadrilateral approximately `(.29,.15) (.68,.11) (.71,.39) (.34,.43)`; one title + one short line, max 24 total characters | reveal one cause/effect rule, scoreboard announcement, character interaction | Convert; CSS affine rotation plus a clipped polygon is sufficient. It is rotated, not materially perspective-distorted. |
| `standing-data-display-double-column-1x1.svg` | Upright terminal with five paired dark slots | two-lane event board | ten discrete slots; each slot gets one 3–8 character token, not free-flow text | before/after, local/shared, pass/fail, two agents responding | Convert; already frontal. Use only at large on-screen size; no regenerative call. |
| `standing-data-display-single-column-1x1.svg` | Upright terminal with six dark rows | queue/event board | six row slots; each gets one short token or status glyph | a request queue, skill discovery, checklist progression | Convert; already frontal. Use only at large on-screen size; no regenerative call. |
| `tars-data-display-1x1.svg` | Front-facing cream CRT with antenna | teaching monitor | `x .37–.63, y .17–.61`; headline plus at most two short stacked lines | explain a new concept, show a tiny before/after, visual callback | Convert; frontal screen supports an SVG clip/mask without regeneration. |
| `tars2-data-display-1x1.svg` | Three-quarter-view CRT/cabinet; tapered screen and exposed right side | ambient monitor now; possible feature display later | current screen is a non-rectangular trapezoid; only a 1–2 word glow/icon is safe | laboratory ambience, a character walks past a humming machine | **Regenerate before any readable display use.** CSS perspective would make text visibly warped and brittle across scale. Retain this form as decorative only after genuine-SVG conversion. |
| `zeppelin-1x1.svg` | Broad side-on zeppelin with a large framed billboard | hero information prop | `x .31–.70, y .38–.60`; one line, max 42 characters, large type | episode beat takeaway, recap, a world announcement, a transition bridge | Convert; screen is broad and nearly frontal. It is the Phase 2 replacement target for the existing Episode 004 zeppelin-placeholder plan. |
| `zeppelin-noscreen-1x1.svg` | Broad side-on zeppelin without billboard | ambient companion | no data surface | establish scale/depth, transition, punctuation behind a scene | Convert as decorative only; never add a fabricated screen. |
| `sputnik-variant-1-1x1.svg` | Orbital schematic sphere, teal band | ambient/semantic marker | no data surface | memory/fact travels, orbit, background rhythm | Convert as decorative only. It can pulse/orbit but must not carry text. |
| `sputnik-variant-2-1x1.svg` | Orbital schematic sphere, dot field | ambient/semantic marker | no data surface | verification, multiple signals, background rhythm | Convert as decorative only. It can pulse/orbit but must not carry text. |

## In-universe grammar

The display prop is a world object, never a floating dashboard card. It observes
the ProfRod classroom or ZeroEmployee workshop palette selected by the episode/HUD
brand; its content does not import unrelated app chrome.

* **Screen language:** terminal rows use JetBrains Mono and Better Solarized;
  cream/CRT/billboard surfaces use the applicable in-universe hand-drawn schematic
  treatment and Routed Gothic. A single prop never mixes the two without a story
  reason.
* **Hierarchy:** screen text is explanatory support, not captions. One active
  display line per prop; no prose blocks, URLs, or CTA inside a world prop.
* **Life:** arrive blank, settle, reveal a single beat-owned message, clear, then
  leave. Ambient props have no screen state and may be present as slow background
  life only.
* **Motion:** bounded seed-deterministic hover/tilt, with the fully swept envelope
  collision-checked against characters, bubbles, labels, the safe area, and other
  props. At most one focal prop moves actively at a frame.
* **Composition:** feature displays take the lower label band or a panel-local
  container; queue terminals stand in a world corner; Sputnik and no-screen
  zeppelin add depth rather than compete with dialogue.

## Conversion and regeneration sequence

### Stage A — preservation and genuine-SVG conversion (all ten)

1. Keep the wrapped SVG originals unchanged, keyed by the inventory SHA-256.
2. Render source evidence, make genuine-SVG candidates, and retain source/candidate/
   difference/contact-sheet artifacts under `SA_Media/tmp`.
3. Fail a candidate on any `<image>`, `data:image`, opaque-background regression,
   or unacceptable source-vs-candidate fidelity evidence. Operator eyes approve
   each batch before registry mapping.
4. Freeze a `dataRegion` only for an approved final SVG SHA. Decorative props have
   no `dataRegion` at all.

### Stage B — constrained regeneration (one asset only)

`tars2-data-display-1x1` is the sole regeneration candidate. Its side cabinet and
trapezoidal screen are intentional art, but they make normal text feel pasted on.
The existing image remains an ambient reference; a separate, front-facing sibling
is needed for readable data.

**One-SVG-seed Recraft prompt:**

> Use the attached approved genuine SVG of the TARS2 data display as the only
> visual seed. Create a single front-facing sibling of exactly the same hand-drawn
> retro-futurist machine: cream cabinet, teal/orange outline, antenna atom badge,
> rounded rectangular cream screen, transparent background. Preserve silhouette,
> palette, line weight, and friendly in-universe identity. Remove the visible right
> side/perspective: the display screen must face the viewer square-on and remain
> empty. Do not add text, logos, people, a floor, shadows outside the object, or a
> frame/background. Output must be suitable for later genuine-SVG conversion.

**Economics:** one provider call, with no automatic retry. A retry needs a named
evidence failure and operator approval; the expected provider spend is bounded to
one current image-conversion/generation unit. No registry mapping follows merely
from a provider success.

**Acceptance evidence:** original final-SVG seed SHA; provider request/response
provenance; generated raster; genuine-SVG candidate; `<image>`/data-URI negative
scan; alpha-on-dark check; source/sibling visual comparison; final screen-region
debug render; operator contact-sheet verdict. The sibling receives a distinct id;
it never overwrites the existing angled asset.

## Connection to Episode 004 zeppelin work

The separately filed `episode-zeppelin-infoprop` plan already reserves Phase 1 for
a code-native placeholder and Phase 2 for an operator-supplied true-SVG zeppelin.
This catalog does not silently substitute the wrapped `zeppelin-1x1.svg` into that
plan. It offers the same visual role as a candidate only after the genuine-SVG
conversion and data-region freeze gates. The Phase 1 collision, timing, blank
screen, and beat-owned-line contract remains authoritative.

## Sparring decisions requested

1. Approve the three-role taxonomy: data surfaces, ambient world props, and
   non-display semantic markers; prohibit text on the latter two.
2. Approve conversion of all ten before live use and the explicit no-raster gate.
3. Approve CSS clipped affine treatment for the tilted robot arm, but require a
   distinct front-facing TARS2 sibling before readable content use.
4. Approve one bounded TARS2 call and its evidence gates, or amend its economics/
   prompt before any provider use.
5. Confirm the zeppelin catalog candidate remains downstream of—not a replacement
   for—the existing Episode 004 two-phase, operator-PNG-gated plan.
