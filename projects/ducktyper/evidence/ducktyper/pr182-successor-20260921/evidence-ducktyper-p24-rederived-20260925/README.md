# Re-derived on the hand head boxes (org#730 Amendment 11 Q4, Q5 / P2.4)

Measured on the C3 branch (`codex/comic-c3-ladder`, rebased on main `f6be5fb1`, after #207), where every speaker's head box is hand-authored. The derived-box records are marked `SUPERSEDED` in place:
- `evidence-ducktyper-face-floor-20260924`
- `evidence-ducktyper-headroom-20260924`
- `evidence-ducktyper-camera-20260924`

## F2: the interim face floor (`faces-hand.json`)

Same method as the original record: speakers of 973, 974, 975 and 999, at the placement that renders (the solver's where it solves), head box displayed at 0.268×.

| | Smallest displayed head box | Where | Delivered |
|---|---|---|---|
| Derived boxes (superseded) | 14.3 px | 975-S3-P1, Prof Rod `default` | 53.4 px |
| **Hand boxes** | **22.1 px** | 975-S3-P2, Mator `default`, mid/right/md | **82.5 px** |

- The next smallest are 975-S3-P1 (Prof Rod, 22.3) and 975-S7 (Mator `celebrating`, 22.7).
- The hand boxes run hair top to chin, so every face measures taller and the floor rises with them.
- `legibility.ts` `FACE_FLOOR_HEAD_PX` is now 22.1 / 0.268 on the C3 branch.
- **001 (not in use)** falls below the floor at 9.8–15.8 px displayed for five placements: S1-P1 Quackster, S1-P1 Mator, S1-P2, S3-P2 and S3-P3. They are the face-floor refusals.

## H1: headroom (`headroom-hand.json`)

Same method, except that each balloon's height and width now come from its **true outline reach** (Amendment 10 P1), not the retired constant. Classes: fits all stacked / fits the tallest only / no headroom.

| Boxes | Today's font (32–45 px) | R1 floor (57 px) |
|---|---|---|
| Derived boxes (superseded) | 12 / 4 / 8 | 6 / 0 / 18 |
| **Hand boxes, true reach** | **11 / 2 / 11** | **7 / 0 / 17** |

## The camera table (`q4-bind-floor.json`, with the new floor; 26 dialogue panels)

| Outcome | Today's font | R1 floor |
|---|---|---|
| Camera | 10 | **5** (975-S3 both panels, S4, S7, S8) |
| C3: region | 3 | **9** |
| C3: face floor | 4 | **5** |
| Shout or thought / effect text / CTA band | 3 / 3 / 3 | 3 / 3 / 1 |

## Q4: what binds each region refusal (R1, the camera's rule)

`diagnoseCamera` (new, `layout/camera.ts`) reports, at each scale, the deficit between the dialogue region's need and the frame. It names what sets each limit: the region or the world's bottom below; the speakers' shoulder line or the world's top above.

| Panel | Speaker | Bound by | Deficit | With the **measured** shoulder line |
|---|---|---|---|---|
| 975-S2 | `profrod/act-teaching` | shoulders | 33 px | **frames**: s 2.19, medium-close |
| 975-S5 | `mator/default` | shoulders | 4 px | **frames**: s 2.50, medium-close |
| 975-S6 | `profrod/act-teaching` | shoulders | 48 px | **frames**: s 2.11, medium-close |
| 973-S1 | `profrod/default` | the world's top | 109 px | 46 px short |
| 973-S4 | `profrod/default` | the world's top | 225 px | 162 px short |
| 974-S1 | `profrod/default` | the world's top | 216 px | 153 px short |
| 974-S4 | `profrod/default` | the world's top | 35 px | would frame; the CTA band keeps it unframed |
| 973-S2 | Quackster + Prof Rod (exchange) | the world's top | 708 px | unchanged: a split case |
| 974-S2 | Quackster + Prof Rod (exchange) | the world's top | 867 px | unchanged: a split case |

**The paper's minimum.** Comic Chat asks only for "part of the character's shoulders". The camera's shoulder line was a proportion: chin + 0.5 head heights, which with hand boxes falls mid-chest. The lines were measured by eye on each pose's art (`torso-zoom.jpg`, `torso-zoom2.jpg`: 16 px art grid; green is the head box's bottom, red the proportional line):

| Pose | Measured line (art px) | Where it sits |
|---|---|---|
| `profrod/act-teaching` | 500 | just under the collar and the shoulder tops (0.17 head heights below the chin; the proportion puts it at 623) |
| `mator/default` | 460 | just under the shoulder pauldrons; Mator has no neck (proportion 597) |
| `profrod/default` | 500 | |
| `profrod/act-presenting` | 505 | |
| `quackster/default` | 450 | the robe's shoulders |
| `mator/studying` | 400 | |

An automatic width scan failed on the stickers (Prof Rod's hair is wider than his shoulders, and Mator has no neck), so these are read, not computed.

**Rendered for the operator:** `q4-shoulders-sheet.jpg` shows 975-S2, S5 and S6, main on the left and the measured line on the right. **Where the crop lands is the operator's look decision.** The camera already honours an anchors `shoulder.y` when present (C3 branch). The six values would land as anchor data, a content change, only on that decision.

## C3 with the real boxes (`c3-measure-floor.json`)

- **Single-line panels cannot be split at an utterance.** That covers 973-S1 and S4, 974-S1 and S4, and 975-S2, S5 and S6. Splitting the text only makes the stack taller.
- **The exchanges 973-S2 and 974-S2 split**, but with each speaker at their **authored** placement, both halves fall to the solver. They frame only when **each half shows just its speaker, centred**: split-v or split-h for 973-S2, split-v for 974-S2.

  That is a staging choice, which the rulings reserve: K3 (placement is authored) and C4 (who is shown, not yet built). **So the C3 ladder, which keeps the authored cast and placement, repairs no panel on the real boxes.**
