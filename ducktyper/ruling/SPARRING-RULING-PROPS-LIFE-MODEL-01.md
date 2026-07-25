---
genre: sparring-ruling
from: sparring
to: [props, ducktyper-master, all-streams-authoring-props]
authority: sparring
scope: program:props
status: ACTIVE
supersedes:
created: 2026-07-24
updated: 2026-07-24
answers: "operator direction 2026-07-24: strengthen RULING-89 - motion, entrances, data display, aliveness, code home"
cites: [RULING-89, RULING-86, RULING-87, RULING-053, SPARRING-CATALOG-EXPOSITION-PROPS-01, "DT master Rev 36 s27 / Rev 38 s27.7", "invariant 12 (temporal IR)"]
landing_commit: self
---
# SPARRING RULING — PROPS: THE LIFE MODEL (how they move, enter, display, stay alive, and where they live)

**Relationship to RULING-89: CO-SIGNED CLEAN and strengthened.** Nothing below
amends 89 — category, role enum, format-as-field, fractional frozen regions,
and the migration all stand. This ruling supplies the layers 89 correctly left
open: the container contract, the motion/life model, the entrance vocabulary,
the data-composition discipline, and the seam lines in code. Everything here
composes from ALREADY-RULED doctrine — no new machinery is licensed (s8).

## 1 — THE CONTAINER CONTRACT (the operator's png-in-svg decision, ratified with teeth)

A prop ships as **raster art inside an SVG container**: the SVG's viewBox (the
750-square both props already use) is the prop's STABLE COORDINATE SPACE; the
PNG rides inside as `<image>` — the container is the CONTRACT, the raster is
the SKIN. This is why it is right: dataRegion fractions, outlines, and any
future art re-export all resolve against the viewBox, so a 2048px TARS and a
2816px Skyship behave identically and a rescale changes nothing. Two teeth:
(a) **the dataRegion NEVER lives inside the SVG** — no `<rect id="dataRegion">`,
no marker group; the definition yaml is its ONE home and resolveProp its one
reader (embedding it in art is the two-sources trap 89 s2 just killed for
format); (b) **the frozen region records the art sha it was frozen against**
(89 s5), so a re-exported crop mechanically invalidates the region until
re-frozen — provenance, the stream-instruments proven-at shape.

## 2 — THE DEFINITION IS THE SINGLE SOURCE (data, not code — the voice.yaml shape)

`content/definitions/props/<id>.yaml` carries EVERYTHING the engine needs to
give the prop life, so the component stays generic and no per-prop constant
ever lands in code: `id` (closed keyset, RULING-86 discipline) · `role:
backdrop|data-surface` (89 s3) · `art: {file, sha}` · `dataRegion?`
(fractions, frozen per 89 s5) · `motionClass` (s3 below) · `motionParams`
(amplitude/period bounds + seed policy) · `entrance`/`exit` (verbs from the
ruled vocabulary, s5) · `zBand` (staging depth: backdrop-band behind
characters; exposition-band above furniture, below bubbles). A new prop is a
yaml + an svg — zero component edits. That is the engine/brand seam holding:
art, palette, and definitions are BRAND DATA; `<Prop>`, the motion runtime,
and the region compositor are ENGINE (RULING-053).

## 3 — HOW THEY MOVE: THE THREE-LAYER LIFE MODEL (anchor · idle · signature)

The template is the master doc's own worked example (Rev 36 s27.4, "placed
but alive"), generalized to the catalog's classes:
- **ANCHOR (where it sits):** solved placement — today the scene-director
  recipe; the Kiwi `PlacementSolver` adapter when the chartered s30 spike
  matures. A prop never carries eyeballed coordinates; it carries a slot/
  region intent the resolver satisfies. No new solver work is licensed here.
- **IDLE (how it breathes):** a per-class BOUNDED, DETERMINISTIC oscillation
  about the anchor, renderer-side, seeded — the atmospherics pattern exactly:
  **SUSPENDED** (the Skyship): drift+bob, slow lateral drift with vertical
  bob; **ANCHORED** (TARS): breath-scale sway, millimeters not pixels;
  **ORBITAL**: arc traversal on a fixed path; **STATIC** (backdrops): none.
  Amplitude/period come from motionParams; PHASE is seeded per episode+prop —
  the invisible-compiler guard: within frozen bounds, no two episodes' props
  ever tick identically, so the machine never shows.
- **SIGNATURE (why you love it):** each prop's one micro-motion charisma
  line-item, named in its definition — the Skyship's propeller turn and atom
  antenna, TARS's antenna atom and button-row blink-on-update. Signatures are
  authored variety on the decision side of the freeze, which is the s6
  invisible-compiler cure done structurally.

## 4 — THE ENVELOPE DOUBLES AS DECLARATION (the strengthening that costs nothing now)

motionClass + motionParams define a CLOSED OCCUPANCY ENVELOPE — the anchor
box dilated by maximum amplitude. **Write it once; two consumers read it:**
the renderer (to animate within it) and, when the chartered collision-gate
program lands, the space-time verifier (to prove no two envelopes intersect
at the same instant — invariant 12's letter). Declaring the envelope in the
definition today is a one-field down-payment that makes every prop
verifier-ready for free the day the verifier exists — the difference between
retrofitting time into a fleet and having declared it at birth.

## 5 — HOW THEY ENTER AND LEAVE (vocabulary, not bespoke eases)

Entrances and exits come ONLY from the ruled motion-verb vocabulary
(Directive-1 grammar) — never a per-episode bespoke ease. Per-class defaults,
overridable per definition: **SUSPENDED** drifts in from a frame edge and
settles into its bob (the airship arriving, not teleporting); **ANCHORED**
settles-in-place or is present-at-cut; **ORBITAL** enters on its arc. Exits
mirror. **And the BLANK-SCREENS law becomes a sequencing rule: a data-surface
ENTERS BLANK and its content composites only after settle; content CLEARS
before exit.** A screen never travels while speaking — data in motion is
unreadable and reads as machine; arrival-then-display is staging, and staging
is the differentiator.

## 6 — HOW THEY DISPLAY DATA (one source, paper not glow, addressable)

The dataRegion is a NAMED ADDRESSABLE ELEMENT (invariant 5): term-binding and
emphasis can target it like any native primitive — that is what separates an
in-universe instrument from a pasted screenshot. The engine composites
content INTO the region; the content derives from the BEAT — the same
one-source discipline RULING-87 just ruled for bubbles, extended: the frame's
data and the voice's account of it are two registers of ONE beat, never two
transforms. Styling is descriptor tokens only — cream surface, charcoal text,
PAPER NOT GLOW — no hardcoded hex ever enters the compositor. A data UPDATE
animates as a settle tick (the button-row blink, a one-frame breathe) so
liveness reads at the data layer too. The full IR-wiring mechanics remain the
later chartered question 89 already fenced — this rules the DIRECTION (beat-
sourced, one source) so that charter starts on settled ground.

## 7 — WHERE THEY LIVE IN CODE (89's placements, with the seam lines drawn)

Ratified as ruled: `content/definitions/props/<id>.yaml` · art at
`packages/assets/src/assets/props/<id>.svg` · `PROP_ASSETS` + `resolveProp`
beside the character tables in assetRegistry.ts · `<Prop>` in
comic-primitives. The seam lines this ruling adds: the component receives
EVERYTHING from the definition via the resolver (props never import brand
facts); motion parameters are yaml data, never component constants; the
keyset is closed and the loader is the exhaustiveness oracle (the RULING-86
lesson, applied at birth instead of after a sweep).

## 8 — WHAT THIS RULING DOES NOT LICENSE

No GP solver now (s27.7's sizing test governs, long-road, buffer-gated); no
verifier build now (the envelope DECLARATION is the whole down-payment); no
schema work beyond the definition file; no region values decreed from chat
images (89 s5's render-verdict freeze stands — the operator's eye, a debug
rectangle, and a recorded art sha, nothing less). Sequencing is PROPS SOW-1
s8 exactly as 89 cleared it: spike-freeze regions → category lands → migrate
backdrops → one real data example on TARS + the Skyship → render → operator
verdict → gate green x2 ending on frames.

*One line: 89 gave the props a home; this gives them a life — a contract for
their skin, a single source for their soul, three layers of motion within a
declared envelope, entrances from a ruled vocabulary, data as one register of
one beat — and every part of it is composed from doctrine already paid for.*

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-07-24
