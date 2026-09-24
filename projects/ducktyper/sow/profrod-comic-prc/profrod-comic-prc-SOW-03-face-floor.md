# profrod-comic-prc SOW-03: the face floor (org#730 Amendment 7 F2, as corrected)

**Created:** 2026-09-24 · **Status:** RECORDED (the ruling and measurement are in; enforcement is built in R4) · **Authority:** org#730 Amendment 7 F2, and the elders' correction of 2026-09-24T03:40Z: https://github.com/rodriveracom/org-zeroemployeeorg/issues/730#issuecomment-5807127315

## The rule

A speaker's face must display at or above the **face floor** at the narrowest column (**0.268×**: the 1080 slide at the 289 px lesson column).

- **The face is the anatomical head box** (`resolve().head`, from the character's anchors), **not head_hard**.
- head_hard adds H1's gutter (3% of the panel's short side). A floor on head_hard would get easier to pass as panels grow, so **head_hard stays a solver collision region only.**

## The interim floor

**Head box ≥ 14.3 px displayed at 0.268× (53 px delivered).** It is set by the smallest speaker face in the decks in use: **975 slide 3, panel 1**, Profrod `default` at mid/right/md in a split-v panel (537×992). The pilot's taste checkpoint calibrates the final value.

Measurement: `evidence-ducktyper-face-floor-20260924/` (`cb473bd6`, corrected in this commit).
- 20 speakers in 973, 974, 975 and 999, at the placements the solver resolves, on main `3facc125`.
- **Next smallest, head box:** 975 slides 6 and 7, far/centre/md in a single panel: Profrod `act-teaching` at 15.4 px and Mator `celebrating` at 15.8 px.
- **Typical, head box:** about 26 px, for mid/md in a single panel.

## Where it binds (R4)

- **H2's repair ladder** (Amendment 6) may move a speaker to a farther lane only while its head box stays ≥ the floor. Below it, the next step is C3 (split the panel or the text), never a smaller face.
- **The observer reports face size (head box) next to D5 visibility.**

## Acceptance seeds (face floor)

These are 001's placements below the head-box floor. Each must reach the floor, or go through C3 with the split named in the evidence, once R4 and C3 land.

| Seed | Panel | Character | Placement | Head box displayed |
|---|---|---|---|---|
| `001-S1P1-face-floor-quackster` | 001 slide 1, panel 1 (split-h) | quackster/default | mid/right/sm (refused) | 9.8 px (37 px delivered) |
| `001-S1P2-face-floor-mator` | 001 slide 1, panel 2 (split-h) | mator/confused | mid/right/md (solver) | 14.2 px (53 px delivered) |
| `001-S3P2-face-floor-mator` | 001 slide 3, panel 2 (feature) | mator/studying | mid/centre/sm (refused) | 11.6 px (43 px delivered) |
| `001-S3P3-face-floor-quackster` | 001 slide 3, panel 3 (feature) | quackster/default | mid/centre/sm (refused) | 9.1 px (34 px delivered) |

"(refused)" means the panel does not solve on main, so the authored placement is measured. **`001-S1P2-face-floor-mator` is marginal:** about 53.0 px delivered against the floor's 53.4 px, 0.1 px displayed. It stays a seed, because the floor is a floor.

These join R4's layout seeds (`974-S2`, `001-S1-P2-narrator-after-shout`, `001-S2-aba-exchange-h5`; ducktyper#196) and Amendment 6's no-headroom panels (`evidence-ducktyper-headroom-20260924/`).
