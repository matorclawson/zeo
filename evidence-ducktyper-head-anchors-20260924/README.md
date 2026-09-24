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
