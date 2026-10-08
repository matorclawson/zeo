# DuckTyper: Mator's final face set under option C (org#730, 2026-09-29)

This is built to the operator's decisions of 2026-09-29: **option C** (no display; closed = the approved canonical head, 0 px changed) and **tape option 2** (fed from behind the grille). **All 110 faces are candidates**; 🙂 is the approved canonical head.

**How:**
- **Generation:** none; procedural.
- **Where:** macOS, a local render. Every render ran under `dt host-lock`.
- **Unscored:** these sheets print no scores, so they serve as the unscored copies.
- **Originals:** `$SA_MEDIA_ROOT/rigging/mator-final-c-20260929/`: README (with the sign glossary and the backlight map), `recipes.json`, `numbers.json`, `pairs.json`, `silent-pairs-classified.json`, `heads/`, `cover/`, `signs/`, `tools/`. Their sha256 are in `SHA256SUMS.txt`.

## Results

**Faces that collapse** (the complete face at 44 px, ≤ 59), before (option C) and now:

| Run | Before | Now |
|---|---:|---:|
| Silent | 57 | **7** |
| Speaking, with the Advice 40 planner rule | 32 | **7** |

**The 57 silent pairs, classified:**
- **(a) 27** separated by his existing parts: shutters, iris, or a sound emoji's cover opening;
- **(b) 29** separated by a sign;
- **1** open.

**No lamp or dome was added to clear the metric.** Five dome states were removed because they weren't the face's meaning.

**The signs are comic symbols that carry each emoji's meaning:** question marks, !, anger marks, grawlix, squeans, gloom lines, ellipsis, notes, sparkles, blush hatching, tears, an eye-roll arrow, laugh lines, strain ticks, one small z, a frustration scribble, queasy lines.

**The 7 remaining pairs, for the elders:**
- **😊/☺️:** proposed as an alias.
- **🤗/😌:** separated once the gesture is rigged.
- **Five mouth-only pairs** (😒/☹️, 😄/😏, 😐/😔, 😐/😒, 🙁/🥺): accept, or alias one by one.
- **No automatic aliases.**

**The cover is a speech-state sign layer:** `cover-<half|open>-<off|amber|red|mint>`, and closed means no layer at all. It is drawn over the face group and under the other signs. It gives the same pixels as a state head, so it doesn't need 330 extra heads.

**Pixels:**
- 0 px outside the edit mask, for all 109 heads;
- 0 px inside the closed canonical plate;
- the cover layers stay inside the face mask.
