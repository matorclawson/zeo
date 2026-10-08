# DuckTyper: Mator acting test and Advice 38 follow-ups (org#730, 2026-09-28)

**The speaking rule ("the cover is open while he speaks") is PENDING the operator.** This is a test built so the operator can decide; it is not a ruling.

**How these were made:**
- **Status:** everything is a candidate; nothing was generated.
- **Where:** macOS, 12 cores, a local render. Every render waited for a quiet host, and load and core count are logged.
- **Originals:** `$SA_MEDIA_ROOT/rigging/mator-acting-20260928/`: README, `pairs-forced.json`, `tools/`, including `blades.mjs` and `check-blades.mjs`. The sha256 of the original PNGs are in `SHA256SUMS.txt`.
- **Unscored copies:** only `fixes-before-after` prints scores, so its unscored copy is in `unscored/`. The other sheets carry no scores and serve both purposes.

## 1. The acting test

![acting test](acting-test.jpg)

- **The sequence:** closed and listening → half (a breath) → open, speaking happily → open, concerned → open, last words → closed.
- **Six real comic-slides panels** at 977's framing, through the unmodified comic-slides path as an in-memory what-if. The planner chose the cover **from the balloons alone**.
- **At delivery size** (a 107.7 px head), squinting shutters with amber valves reads happy, and tipped shutters with a lamp reads concerned, while the cover stays open.
- **At the narrowest column** (a 28.9 px head), the shutters and lamp still carry it.
- **Caution:** amber valves seen through the slats can read as a toothy grin.
- **No three-quarter view exists.** His rig is 11 parts from one front-view master, and all 7 poses are front views. Nothing was faked; a three-quarter view would need a new master drawing.

## 2. The redraw cost of the speaking rule

![forced cover](distinctness-forced-cover.jpg)

Pairs of faces at 44 px that collapse (≤ 59), with the jaw-drop emoji keeping their own cover:

| Run | Collapsed pairs |
|---|---:|
| As authored | 0 |
| Cover forced closed (silent) | 12 |
| Cover forced open (speaking), with backlight | 38 |
| Cover forced open, no backlight | 51 |

The worst pairs, both runs, are 😣/😫 and 😟/😨.

## 3. Display placement

![display placement](display-placement.jpg)

| Option | Collapsed open / closed | Legibility |
|---|---|---|
| (a) Display hidden while speaking | 38 / 12 | — |
| (b) A small display fixed between two grille panels | 19 / 21 | About half the lit pixels; 49 of 120 glyph pairs are identical at 33 px |

The old half state, with the window riding under the grille, is gone.

## 4. The shutter blade inventory

![blades](blade-sheet.jpg)

- **Six blades per lens:** upper and lower, each with a straight, convex-up or convex-down edge.
- **Mechanism:** a pivot rivet on each blade (now drawn on all of them) rides a guide slot, and a cam tilts the blade.
- **States:** all 25 states, plus 2 new ones, are reachable. The check refuses states the blades can't make.

## 5. The realism rule: a part exists on every face, or it is a sign

![realism](realism-g-proposals.jpg)

| Part | Recommendation | Cost if permanent (scene / comic px) |
|---|---|---|
| **The compartment itself** | Permanent. **It is not on the approved canonical head today, so this is the operator's canonical-head call.** | 3,023 / 5,137 |
| Tape slot | Permanent | adds 18 / 26 |
| Gauge dial | A sign | 493 / 851 if permanent |
| Cheek lamps | A sign (unlit rims read as permanent blush) | 458 / 810 if permanent |
| Side vents | — | 499 / 741 |

## 6. Fixes

![fixes](fixes-before-after.jpg)

- **Dim lens:** low amber, not ember red.
- **Iris masks:** one stop-plate rule.
- **The patch:** riveted to the metal crown.
- **🤐:** the cover's own latch, with no padlock.
- **Steam:** narrow jets.
- **Glyphs:** wave and sine merged, scribble dropped, motion glyphs marked shorts-only.
- **Rebuilt:** 🫠 and 😙.
- **Distinctness:** the authored baseline is back to 0 collapsed pairs.
