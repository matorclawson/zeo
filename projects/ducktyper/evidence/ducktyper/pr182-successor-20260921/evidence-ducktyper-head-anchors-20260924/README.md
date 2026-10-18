# Derived head anchors against the art (org#730, K2 / face floor)

`head-anchors-sheet.jpg` shows every character variant with an anchors file (33) at 1024 px art space:
- **green:** the tight box;
- **red:** the head box.

All 33 files are `"source": "derived"`, and each head box is the top slice of the tight box. The sheet is made by `anchor-sheet.mjs`: the SVG from each registry, the boxes from `content/definitions/characters/*/variants/*.anchors.json`.

**Read by eye (the operator's judgment governs):**

| Head box | Variants |
|---|---|
| **Misses the face** (the top of the art is something else) | `mator/celebrating` (raised fists), `mator/lightning` (the scene behind him), `profrod/act-celebrating` (trophy and flag), `profrod/act-wielding-lightning-power` (the lightning) |
| **Clips the face** (hair and eyes; the mouth or beak falls below) | nearly every `profrod/*` standing pose; all nine `quackster/*` (hat and eyes, beak below) |
| **Roughly right** | `mator/confused`, `mator/default`, `mator/greeting`, `mator/studying`, `mator/trophy`; `mator/strategy` partly |

**What reads these boxes:**
- the K2 camera (region above the head, shoulder line, face floor);
- the observer's neck crop, face floor and head visibility;
- the C1 solver's head_hard.

A clipped box puts the shoulder line too high. A missed box makes every face check judge the wrong region. That is what happened on 975-S7, on main since #203: Mator's face sits on the bottom edge while every check passes.

## Drafted head boxes for the operator's approval (org#730 Amendment 10 P2 (i))

`drafted-grid-01.jpg` … `drafted-grid-06.jpg` show every variant on a 64 px art-space grid:
- **red dashed:** the derived head box;
- **green:** the drafted head box;
- **green dot:** the drafted mouth point.

The values are in `drafted-head-boxes.json` as `[x, y, w, h]` and `[x, y]`, in the art's 1024 px space. The sheets are made by `grid-sheets.mjs`.

**The convention drafted to** (the operator's call, and easy to change):

| Character | Head box |
|---|---|
| Prof Rod | from the top of the hair to the chin, edge to edge of the hair |
| Mator | the dome with the face ring: from the dome top to the bottom of the orange ring around the eyes and mouth |
| Quackster | the face inside the hood plus the beak: from the hood opening to the bottom of the beak, the beak tip included; the hood's tip is excluded |

- Nothing held above or beside the head is included (trophies, fists, lightning, props).
- The mouth point sits on the mouth, because the loader requires the mouth to lie inside the head box.

The boxes were read by eye against the grid and checked once on these sheets; three mouth points were corrected. On approval they land as a content PR with `"source": "hand"`, which is the anchors schema's existing value for hand-authored boxes, together with the P2.2 lint rule.
