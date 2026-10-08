# DuckTyper: Mator's hardware sheet and rebuild (org#730, Advice 36 and 37, 2026-09-28)

**The operator's rule:** "mator does not have a mouth, mator has a mechanic compartment… this compartment opens and closes and inside it can have a grill."

**How these were made:**
- **Generation:** none; procedural only, in his master palette.
- **Status:** every part and face is a candidate. Qualification: UNKNOWN until the operator reviews.
- **Where:** macOS, headless Chromium, a local render. The renders waited for a quiet host, and the load is logged.
- **Originals:** `$SA_MEDIA_ROOT/rigging/mator-hardware-20260928/`: README, `recipes.json`, `report.json`, `heads/`, `tools/`, and the legibility sheets. Their sha256 are in `SHA256SUMS.txt`.

## The hardware sheet (approve each part once)

![hardware sheet](hardware-sheet.jpg)

- **A. Compartment:**
  - One opening, **cut to his approved plate's own outline** (scaled 0.66 inside the plate).
  - A cover that is closed, half or open.
  - The standard grille inside (😠's).
  - A display window set in the cover, lit only while the cover is closed.
  - One fixed tape slot.
- **B. Shutters:** 25 states. Slits replace the old chevron eyes.
- **C. Iris:**
  - pupil positions and sizes;
  - the six-blade diaphragm;
  - an ember "dim" lens that reads tired, not dead;
  - aperture masks (heart, star, $, spiral, X), pending the eye-display ruling;
  - the loupe.
- **D. Head hardware:**
  - the forehead lamp (amber, alarm, mint, dim, standby, flicker);
  - cheek lamps;
  - the gauge dial (cold, mid, hot, fever, pegged);
  - steam jets;
  - tape and a receipt from the slot.
- **E. Clip-ons:** cowboy hat, disguise kit, sunglass filters, party kit, a filter canister (😷), a riveted patch plate (🤕), taped goggle rims (🤓).
- **F. Dome-lamp signs:** warm, mint, dim, and frost (🥶).
- **G. Proposals (orange border):**
  - side vents as permanent hardware;
  - a hasp over the closed compartment (🤐);
  - a telescoping antenna from the ear disc (🤥).
- **Removed:**
  - fluids (drool, snot, vomit, tear streams);
  - damage (melting, cracks, dead lenses);
  - glyph substitutes (a zipper, a stick nose, eye-bags, chevrons);
  - every line on the metal and every odd opening.

## The rebuild: before → after, with each face's Advice 36 score

![rebuild 1](rebuild-sheet-1.jpg)
![rebuild 2](rebuild-sheet-2.jpg)
![rebuild 3](rebuild-sheet-3.jpg)
![rebuild 4](rebuild-sheet-4.jpg)

- **Line mouths:** their meaning moved into the display window (a lit trace) or the cover state.
- **Tears:** signs beside the lens.
- **🤮:** a spray of punch-card chads (rare: comic relief only).
- **13 face-ready emoji:** the gesture is rig work. They are 🤗 🤭 🫢 🫣 🤫 🫡 🙂‍↔️ 🙂‍↕️ 🤧 😱 🙃 🤣 🤔.
- **Distinctness, complete faces:** every rebuilt pair is at least 60 at 44 px, against a flag at ≤ 59. It took 13 passes; the first build had 118 pairs under the line.
  - At 33 px the minimum is 18, and at 22 px it is 4.
  - The only pairs under the line are his two existing batch-1 pairs: 😐/😞 and 🙂/😮.
- **Pixels:** 0 px outside the **edit mask of the head drawing**, for all 100 heads. Signs sit outside the head drawing and may reach past the mask; that is declared.

## Display: glow tube or phosphor trace

![tube vs trace](display-tube-vs-trace.jpg)

- **The trace wins narrowly.**
- At 22 px neither shows which glyph is lit, only that the window is lit.
- At 33 px the trace separates more glyph pairs (19 look identical, against 29 for the tube).
- On the complete faces, the trace keeps every pair at 60 or more; the tube leaves 4 pairs under the line.
- The exported heads use the trace.

## For the operator

1. **Approve or reject each hardware part, A1 to G6.**
2. **The window's placement.** It rides in the cover, so with the cover half open its top edge shows under the grille.
3. **The ember-red "dim" lens** is a new look.
4. **The proposals** (G): the side vents (499 px on the approved head, all inside the edit mask), the hasp, and the antenna.

**Not done yet:**
- his 10 existing heads (canonical and batch 1) are not rebuilt;
- the acting test;
- the registry PR.
