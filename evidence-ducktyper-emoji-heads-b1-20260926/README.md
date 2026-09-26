# Prof Rod emoji heads, batch 1: face-only (org#730 Amendment 25 H2.1 and H4)

The emoji heads in this batch are 🙂 😊 😉 😆 😐 🙄 😬 😕 😞 😳.

## Construction

They are built exactly like the 10 approved heads:
- the approved head (`sha256:63366545…`) is used verbatim;
- the eyes, brows, glasses, nose and mouth come from the generated drawing, masked to the approved skin (inset 12 units);
- each drawing was registered by fit, and its colours were snapped to the approved palette.

**Measured** (engine native-vector player, approved paper scene, 1024 px, **macOS host**):
- each head changes 4.9k–6.8k pixels;
- every change falls inside the face box, x 455–607 and y 379–562;
- **0 pixels change outside the face.**

Per-head figures are in `report.json`.

## Generation

Nano Banana (`gemini-3.1-flash-image`) edited the approved `head.svg` (bf8f5980). Recraft then removed the background and vectorized the result. Runs are under `SA_Media/tmp/expression-set/`:

| Run | What |
|---|---|
| `20260926195327` | The 10 faces |
| `20260926195753` | 😐 😕 😳 redone. The first tries tinted the lenses or recoloured the frames, so the redo adds a glasses-lock sentence to the prompt |
| `20260926200147` | 😆 redone. The first try had forehead wrinkles and angry brows, which is off-model |

Billed calls: 14 Nano Banana and 14 Recraft vectorize.

## Order

"Most-used first" (H5.3) can't be measured yet, because the planner doesn't speak emoji until H3. This batch is therefore a provisional first set: the everyday teaching reactions from the smiling, neutral-skeptical and concerned subgroups.

## H4: legibility at the face floor

The face floor is the head box height at 22.1 px displayed (`legibility.ts` F2).

- **Sheet:** `legibility-22px.png` shows every head at the floor, at 44 px, and at the floor enlarged 6× for inspection.
- **Distinctness:** `legibility-pairs.json` gives it pairwise, as pixels differing by more than 40 grey levels in the ~25×22 head.
- **Nearest pairs:**

| Pair | Pixels over 40 |
|---|---|
| 😏 / 🤨 | 10 |
| 🤨 / 🙂 | 12 |
| 🙂 / 😐 | 13 |
| 😃 / 😆 | 13 |
| 🙂 / 😊 | 14 |
| 🙂 / 😉 | 14 |
| 🙂 / 😞 | 15 |
| 😄 / 😆 | 15 |
| 😕 / 😳 | 15 |

The metric ranks the pairs but doesn't decide them. **No alias is applied until the operator confirms at display size.**

## Registry

`content/definitions/characters/profrod/emoji-heads.yaml` (ducktyper PR) lists these heads as `candidate`. They plan and render, but don't publish until they're approved.

**Qualification: UNKNOWN until the operator reviews.**

## Amendment 26 J3: the pair sheet for display-size thresholds

`legibility-pairs-22-33-44.png` shows the 12 nearest pairs side by side at 22, 33 and 44 px displayed head-box height, at 1:1.

For each pair, the smallest size at which the two read as different sets that head's `aliasBelowPx`. The operator sets these; they stay `null` (no substitution) until then.
