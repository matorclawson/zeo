# Camera table: the widest shot that keeps each face legible (org#730 Amendment 27 K4.2)

For each character, this table gives the widest shot at which **its own head box** still meets the face floor, **22.1 px displayed at the narrowest column** (0.268×, 82.5 px delivered; `packages/comic-primitives/src/legibility.ts`). Heights are the proposed cast scale in Prof Rod head units (RHU; `content/rigging/cast-scale.json`, not yet wired into layout).

| | Prof Rod | Quackster | Mator |
|---|---|---|---|
| height (RHU) | 2.239 | 1.894 | 1.599 |
| own head box (RHU) | 1.0 | 0.656 | 0.47 |

## The smallest legible figure (independent of panel)

A face meets the floor when its head box is at least 82.5 px delivered, which is 22.1 px at the narrowest column. So each character has a minimum standing height, and under cast scale, so does Prof Rod whenever a shorter character shares his frame.

| character | own head box / height | smallest standing height, delivered px (alone) | Prof Rod's standing height needed for this face in a shared frame, delivered px |
|---|---|---|---|
| Prof Rod | 0.447 | 185 | 185 |
| Quackster | 0.346 | 238 | 281 |
| Mator | 0.294 | 281 | 393 |

In a shared frame at cast scale, Mator's face needs Prof Rod drawn at least 393 px tall, which is 2.1 times what Prof Rod needs for his own face (185 px). This is the "shorter character reaches the floor sooner" effect. Today, without cast scale, every rig figure is contain-fit into the same box at a given lane and size (its larger side fills the box). So in the same box Mator paints about 88% of Prof Rod's height (his crop is 1247 × 1112 units, wider than tall) and Quackster about 98% (1203 units tall), where cast scale would give 71% and 84%.

## Model (stated, so it can be checked)

- **The slide.** It is 1080×1080 (linkedin-carousel), with chrome of 48 + 40 px (`panelGeometry.ts`), so a single panel is 992 px tall. The table also shows the smaller panel heights of the multi-panel layouts.
- **The shot names** follow the camera's own `shotFor` (`camera.ts`). They name where the bottom edge cuts the framed figure, as a share of its head-top-to-feet height: `full` ≥ 1, `medium-long` ≥ 0.75, `medium` ≥ 0.5. Anything tighter is `medium-close`, down to the shoulder line (head box × 1.5; no crop at the neck).
- **Headroom.** The dialogue needs room above the tallest head. The table shows 30% of the panel height as a typical one-balloon region, and 0% as the upper bound (no balloon).
- **Group shot.** The panel is framed on Prof Rod, the tallest, with everyone standing on one floor at the cast scale, and the cut is a share of his height. This is where a shorter character reaches the floor sooner: its head is smaller in the same frame.
- **Alone.** The character is framed by itself, so the cut is a share of its own height. Here a character's head size relative to its own height is all that matters, so cast scale changes nothing.
- **The calculation.** Displayed head px = own head (RHU) × panel px × (1 − headroom) ÷ visible span (RHU) × 0.268. The widest cut is the largest span that still gives 22.1 px, divided by the framed height.
- **What this is not.** This is framing geometry. It is not the engine's camera search, which also weighs the lanes, the sides and the dialogue region. It shows where the floor binds.

## Headroom 30%

### Group shot framed on Prof Rod (cast scale in effect)

| panel (px tall) | character | head px @ full | @ medium-long | @ medium | widest cut | widest shot |
|---|---|---|---|---|---|---|
| single / feature main / split-v (992) | Prof Rod | 83.1 | 110.8 | 166.2 | 3.761 | full |
| single / feature main / split-v (992) | Quackster | 54.5 | 72.7 | 109.0 | 2.467 | full |
| single / feature main / split-v (992) | Mator | 39.1 | 52.1 | 78.1 | 1.768 | full |
| trio top (539.6) | Prof Rod | 45.2 | 60.3 | 90.4 | 2.046 | full |
| trio top (539.6) | Quackster | 29.7 | 39.5 | 59.3 | 1.342 | full |
| trio top (539.6) | Mator | **21.2** | 28.3 | 42.5 | 0.962 | medium-long |
| split-h / quad / feature side (493.0) | Prof Rod | 41.3 | 55.1 | 82.6 | 1.869 | full |
| split-h / quad / feature side (493.0) | Quackster | 27.1 | 36.1 | 54.2 | 1.226 | full |
| split-h / quad / feature side (493.0) | Mator | **19.4** | 25.9 | 38.8 | 0.878 | medium-long |
| trio bottom (440.4) | Prof Rod | 36.9 | 49.2 | 73.8 | 1.67 | full |
| trio bottom (440.4) | Quackster | 24.2 | 32.3 | 48.4 | 1.095 | full |
| trio bottom (440.4) | Mator | **17.3** | 23.1 | 34.7 | 0.785 | medium-long |

### Framed alone

| panel (px tall) | character | head px @ full | @ medium-long | @ medium | widest cut | widest shot |
|---|---|---|---|---|---|---|
| single / feature main / split-v (992) | Prof Rod | 83.1 | 110.8 | 166.2 | 3.761 | full |
| single / feature main / split-v (992) | Quackster | 64.5 | 85.9 | 128.9 | 2.917 | full |
| single / feature main / split-v (992) | Mator | 54.7 | 72.9 | 109.4 | 2.475 | full |
| trio top (539.6) | Prof Rod | 45.2 | 60.3 | 90.4 | 2.046 | full |
| trio top (539.6) | Quackster | 35.1 | 46.7 | 70.1 | 1.586 | full |
| trio top (539.6) | Mator | 29.8 | 39.7 | 59.5 | 1.346 | full |
| split-h / quad / feature side (493.0) | Prof Rod | 41.3 | 55.1 | 82.6 | 1.869 | full |
| split-h / quad / feature side (493.0) | Quackster | 32.0 | 42.7 | 64.1 | 1.449 | full |
| split-h / quad / feature side (493.0) | Mator | 27.2 | 36.2 | 54.4 | 1.23 | full |
| trio bottom (440.4) | Prof Rod | 36.9 | 49.2 | 73.8 | 1.67 | full |
| trio bottom (440.4) | Quackster | 28.6 | 38.2 | 57.2 | 1.295 | full |
| trio bottom (440.4) | Mator | 24.3 | 32.4 | 48.6 | 1.099 | full |

## Headroom 0%

### Group shot framed on Prof Rod (cast scale in effect)

| panel (px tall) | character | head px @ full | @ medium-long | @ medium | widest cut | widest shot |
|---|---|---|---|---|---|---|
| single / feature main / split-v (992) | Prof Rod | 118.7 | 158.3 | 237.5 | 5.373 | full |
| single / feature main / split-v (992) | Quackster | 77.9 | 103.9 | 155.8 | 3.525 | full |
| single / feature main / split-v (992) | Mator | 55.8 | 74.4 | 111.6 | 2.525 | full |
| trio top (539.6) | Prof Rod | 64.6 | 86.1 | 129.2 | 2.923 | full |
| trio top (539.6) | Quackster | 42.4 | 56.5 | 84.7 | 1.917 | full |
| trio top (539.6) | Mator | 30.4 | 40.5 | 60.7 | 1.374 | full |
| split-h / quad / feature side (493.0) | Prof Rod | 59.0 | 78.7 | 118.0 | 2.67 | full |
| split-h / quad / feature side (493.0) | Quackster | 38.7 | 51.6 | 77.4 | 1.752 | full |
| split-h / quad / feature side (493.0) | Mator | 27.7 | 37.0 | 55.5 | 1.255 | full |
| trio bottom (440.4) | Prof Rod | 52.7 | 70.3 | 105.4 | 2.385 | full |
| trio bottom (440.4) | Quackster | 34.6 | 46.1 | 69.2 | 1.565 | full |
| trio bottom (440.4) | Mator | 24.8 | 33.0 | 49.6 | 1.121 | full |

### Framed alone

| panel (px tall) | character | head px @ full | @ medium-long | @ medium | widest cut | widest shot |
|---|---|---|---|---|---|---|
| single / feature main / split-v (992) | Prof Rod | 118.7 | 158.3 | 237.5 | 5.373 | full |
| single / feature main / split-v (992) | Quackster | 92.1 | 122.8 | 184.2 | 4.167 | full |
| single / feature main / split-v (992) | Mator | 78.1 | 104.2 | 156.3 | 3.536 | full |
| trio top (539.6) | Prof Rod | 64.6 | 86.1 | 129.2 | 2.923 | full |
| trio top (539.6) | Quackster | 50.1 | 66.8 | 100.2 | 2.266 | full |
| trio top (539.6) | Mator | 42.5 | 56.7 | 85.0 | 1.923 | full |
| split-h / quad / feature side (493.0) | Prof Rod | 59.0 | 78.7 | 118.0 | 2.67 | full |
| split-h / quad / feature side (493.0) | Quackster | 45.8 | 61.0 | 91.5 | 2.071 | full |
| split-h / quad / feature side (493.0) | Mator | 38.8 | 51.8 | 77.7 | 1.757 | full |
| trio bottom (440.4) | Prof Rod | 52.7 | 70.3 | 105.4 | 2.385 | full |
| trio bottom (440.4) | Quackster | 40.9 | 54.5 | 81.8 | 1.85 | full |
| trio bottom (440.4) | Mator | 34.7 | 46.3 | 69.4 | 1.57 | full |

Values in **bold** are below the 22.1 px floor. "widest cut" is the share of the framed height (Prof Rod's in a group shot, the character's own when alone) that the frame can show while the face stays at or above the floor; ≥ 1 means a full figure fits with room to spare.

