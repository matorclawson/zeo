# SPARRING CATALOG — EXPOSITION PROPS & THE IN-WORLD BROADCAST FAMILY (design catalog + generation prompts)

**Created:** 2026-07-22 · **Last-updated:** 2026-07-22 · **Status:** ACTIVE — charter/asset-request feedstock
**Genre:** design-catalog (the Acting Catalog's sibling) · **Authority:** sparring · operator ratifies canon names and blesses every asset (R-A6 two-blessings)
**Ground:** the operator's design brief (zeppelin-widescreen for width; a TARS-like slab for height; atomic optimism/retrofuturism); SA Brand Guide v4.6 §18 (the authoritative palette, typography, and world rules — six colors, flat 2D vector, white sticker outlines, no pixel/photoreal/brutalist/glow); SPARRING-MEMO-EP01-POSTRENDER-01 §2 (the exposition surface: LS-12c content feed, R-A5 prop physics, focal discipline); Directive 3 R-A5/R-A6; RULING-002 X4 (assets enter via the AG registry); Directive 4 §1 (framework=engine, instances=brand).

## 0 — THE DESIGN THESIS: ONE BROADCAST FAMILY, THREE ASPECTS, PAPER NOT GLOW

Do not design isolated gadgets. Design **one in-world institution — the world's own
broadcaster** — expressed as a family of screen-bearing objects sharing construction
language: **Warm Cream body · Retro Teal structural bezel · Atomic Orange trim ·
one orbital antenna** (the brand's most recognizable mark) · Golden Brass ONLY on a
ceremonial unit (sparing, per canon). Three aspects cover every information shape:
**WIDE** (the zeppelin skyscreen — timelines, legends, side-by-sides, "bring down the
points" as a banner sequence), **TALL** (the slab/board — stacked lists, rankings, step
ladders, scoreboards), **MEDIUM** (the hovering TV, already in the record — the
persistent develop-the-idea surface). Family coherence makes the exposition layer feel
AUTHORED — a designed world, not an assembled stock kit (§18's own words).

**The paper-screen rule (the differentiator).** Canon bans cool blues, gradient meshes,
neon. So the screens are NOT glowing sci-fi panels: they are **warm-cream surfaces
rendering Soft Charcoal text in Space Grotesk (display) / JetBrains Mono (code)** — a
screen that reads as a substantive mid-century document. Where mechanical reveal fits,
use literal mid-century display hardware: split-flaps, rolodex drums, ticker bands.
This one choice makes every exposition frame unmistakably ours.

**The blank-screen production rule (binding on every generation).** Every prop asset is
generated with its screen surface EMPTY cream — content is composited by the ENGINE at
render time (the LS-12c visualIntent lowering, DG primitives, captions), never baked
into the asset. Prompts therefore always carry "blank screen, no text." An asset with
baked-in text is a rejected asset. Request EXPLODED SHEETS (rig addendum pattern): body
and screen-bezel as separable elements so the screen region is an addressable group
from birth.

## 1 — THE ROSTER (each: display job · R-A5 class · free animation · discipline notes)

1. **THE SKYSHIP (wide flagship).** A friendly retrofuturist zeppelin; cream envelope,
   teal fins, orange trim, orbital antenna; a wide rounded-corner screen along its
   flank (or slung gondola-style). Displays: wide diagrams, timelines, the
   banner-sequence of a character's points. Class: SUSPENDED → drift+bob free (R-A5),
   propeller idle, cabin running-light blink (the latent freebies). Discipline: parks
   high-frame and dims during character beats; its slow drift is background-grade
   (1–2°/few px caps); it is the upper-third's anchor tenant — exactly the screen real
   estate the operator flagged as dead space today.
2. **THE ARCHIVIST (tall flagship — the TARS translation).** Not a 2010s monolith: a
   **walking mid-century mainframe cabinet** — tall cream cabinet, teal front panel
   holding a blank vertical screen, orange indicator lights, tiny feet or a hover
   skid. Deliberately FACELESS (indicator lights only) so it never competes with Mator
   for character status — it is earnest furniture, Mator's distant cousin in the same
   product line. Displays: vertical stacks, numbered steps that light bottom-to-top,
   scores. Free animation: TARS-style side-shuffle is squash-and-stretch gold; servo
   tick inherited from Mator's physics family.
3. **THE DEPARTURES BOARD (tall, cheapest, highest information-per-effort).** A
   split-flap arrivals board on a brass-footed pole — pure mid-century, ANCHORED
   (rooted sway). Its killer feature: **the flip IS the reveal mechanic** — "bringing
   down the points" is literally what a split-flap does, row by row, with sound design
   for free (the clack). Zero character AI, zero screen compositing complexity in v1
   (rows are text slots). My lean for the FIRST spike, stated not ruled: this unit,
   because it proves the exposition layer with the least machinery.
4. **THE RELAY SATELLITE (circular/orbital).** Sputnik-era satellite whose orbit rings
   carry labels — the atomic-orbital brand mark made functional. Class: ORBITAL
   (rotate+pulse free). Displays: cycles, loops, orbit/relationship diagrams. Sparing
   use; it is iconography first.
5. **THE PERISCOPE PLACARD (the quick gag).** A periscope or jointed robotic arm rises
   from off-frame holding a framed placard, then retracts. Emanata-grade: for one-shot
   callouts and legends that don't warrant a broadcast unit. Cheap, comedic, native.
6. **THE CEREMONIAL MARQUEE (rare).** A Golden Brass theater-marquee variant of the
   wide unit for genuinely ceremonial beats (a season premiere, a milestone) — brass
   is meaningful because it is rare (§18); this unit appears a few times a year, not
   per episode.

**Focal discipline binds the whole roster (postrender memo §2, restated once):** every
unit obeys speaker dominance — parked/dimmed during character beats, active on ITS
beats, one primary mover per frame. An exposition layer that steals focus is the
regression the collision gates exist to catch; the L3 gates apply to these elements
from their first render.

## 2 — GENERATION PROMPTS (Recraft image-to-image per R-A6; the §8 vendor checkpoint applies)

**The house style suffix (append to every prompt):**
> flat 2D vector illustration, bold white sticker outline, mid-century retrofuturist
> cartoon, atomic age optimism, Hanna-Barbera meets Bauhaus, warm cream and retro teal
> palette with atomic orange accents, chunky friendly proportions, clean flat shapes,
> plain background, blank screen, no text, no lettering

**The house negatives (as negative prompt or appended constraints):**
> no gradients, no neon, no glow effects, no photorealism, no pixel art, no dark
> sci-fi, no chrome, no 3D rendering, no cool blue palette

**Per-prop subjects (compose: subject + suffix; generate 2–3 parameter sets each, A/B
sheet, operator blesses — the trace-spike pattern):**
- SKYSHIP: "a friendly retro-futuristic zeppelin airship, warm cream balloon body,
  retro teal tail fins and structural ribs, atomic orange trim stripe, a small atomic
  orbital antenna on top, a large blank wide rectangular screen with rounded corners
  mounted along its side, small gondola cabin underneath with round porthole windows"
- ARCHIVIST: "a tall rectangular robot shaped like a 1960s mainframe computer cabinet,
  warm cream body, retro teal front panel containing one large blank vertical screen,
  a row of small atomic orange indicator lights, two tiny feet, no face, chunky
  friendly proportions, small orbital antenna"
- DEPARTURES BOARD: "a vintage split-flap airport departures board, warm cream frame,
  retro teal board face with rows of blank flip panels, mounted on a slim golden brass
  pole with a round base, small atomic orange details"
- RELAY SATELLITE: "a cute Sputnik-style satellite, warm cream sphere body, retro teal
  panels, four thin antennae, surrounded by two thin elliptical orbital rings, atomic
  orange accents"
- PERISCOPE PLACARD: "a cartoon brass periscope arm rising from below holding a blank
  framed placard with a warm cream face and retro teal frame, atomic orange rivets"
**Exploded-sheet request line (append when generating for rigging):** "presented as a
flat sheet with the screen panel drawn as a separate element beside the body, same
style" — assets born split, per the rig addendum's forward pipeline.

## 3 — THE CHARACTER-VARIANT SHOPPING LIST (the operator's "more Rod, more Quackster" — Tier-2 discipline applied)

The catalog's standing rule governs: **buy STATES physics can't fake, not poses verbs
can** (pre-generation question: can a motion verb + emanata + filter carry this beat?).
The highest-value generation batch per character, in order: (1) HANDS — pointing,
holding-a-prop, presenting-toward-screen (the exposition family makes present-toward
the single most-used new pose); (2) PROFILE and BACK views (staging/gaze range); (3)
ONE extreme per character (Mator full despair; Quackster full triumph; Prof Rod
full-delight); (4) prop-holding via SEPARATE PROP OVERLAYS, never per-prop poses (one
coffee cup serves every pose). All requests ride the weekly art-director batch through
the ONE intake door (R-A6: request-blessing ≠ result-blessing, provenance per entry,
exploded sheets so new assets are born split). Same style suffix; character sheets cite
the existing cast renders as the image-to-image seed for consistency.

## 4 — ROUTING (who does what with this catalog)

Engine/brand boundary per Directive 4: the SCREEN-SURFACE LAYER (the overlay layer,
park/activate behavior, content compositing, prop classes) is ENGINE; every asset
above is BRAND (tenant) — generated, blessed, registered via AG. Sequencing per the
postrender memo §3 unchanged: collision gates precede or accompany the family's debut
(these props multiply on-screen elements — the gates exist for exactly this); the
FIRST SPIKE is one unit end-to-end (my lean: the Departures Board for cheapest proof,
or the Skyship if the operator wants the flagship first — operator's call); the family
name and each unit's canon name are OPERATOR CANON ACTS (candidates above are
placeholders, not mints). Master routes the spike (char-assets ladder vs worldprops),
prices the batch, and sequences behind content — the one law does not pause for a
zeppelin, however charming.

*One line: give the world its own broadcaster — one family, three aspects, paper
screens in a cream sky — and the dead upper third becomes the place the ideas live.*

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-07-22
