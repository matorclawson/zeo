# Amendment 14 E1 and E4 (org#730)

Branch `codex/comic-addressee-not-location` at `1fde8401` (ducktyper#212), on main `aace3646`.
- **Decks:** 973, 974, 975, 999, and 973 and 974 under `profrod`.
- **Base:** main `aace3646` (run `main-aace`).
- **Harness:** `c5-run3.sh` (fixture decks rendered `--legacy-layout`), run `e1e4`.

## E1: "new" is about the conversation

A panel's addressee is new only if the preceding panel did not show them. The preceding panel may be on an earlier slide, and **its background does not matter**. Amendment 13 T3's scene clause is withdrawn.

| Panel | Main (`aace3646`) | #212 |
|---|---|---|
| 973-S2 (and @profrod) | refused `camera:region` (T3: a new location, so no split) | **split-v:** Quackster alone s 2.73 medium-long, then Prof Rod alone s 3.00 medium-long, both framed |
| 974-S2 (and @profrod) | the deck refuses (no legal layout for the two-shot) | **split-v:** Quackster alone framed; Prof Rod alone ends at rung 4, drawn as `legacy-layout` in the fixture |

- **R5** (`e1e4-r5.json`): only 973-S2 changes on 973; 974 renders again; 975 and 999 are byte-identical.
- **Observer:** D1 non-character 0 everywhere. On 973, D2 overlap 0.5 → 0 and D5 visible 0.51 → 0.74. The D1 total of 30,036 is character crop.
- The inverted test is in `c3Ladder.test.ts`: the panel before shows the addressee at another location, and the exchange still splits into speaker-only halves.
- `contact-sheet.jpg`: main on the left, #212 on the right.

## E4: the publishing path refuses a folded tail

- **The check:** a publishing render measures every tailed speech or whisper balloon it will draw, using PanelCore's own `computePlacements` (now shared from `helpers/panelPlacements.ts`) and the renderer-exact bake, which now carries a Comic Chat balloon's planned `tailReachMax`. A fold (a loop over 6.25 px²) is a `TailFoldError`, thrown before anything renders.
- **999, pipeline render:** exit 0, 3 slides. Every balloon passed the guard, and `c3Repairs` is empty.
- **973 and 975, pipeline renders:** exit 1, with the C3 `LayoutError` for their rung-4 panels (973: 2 panels, down from 3 on main; 975: 3). See `973-publish-error.txt`. That is T2 working; the guard runs after it.
- **975 and 999 are byte-identical to main,** so moving `computePlacements` changed no output.

## The fold rule, corrected

`layout/tailFold.ts` is now shared by the census and the guard. It closes each loop through the crossing point; before, it under-measured short loops.
- **The steep side-tail snapshot:** 281 → **310** named inputs (29 added, none removed).
- **Down tails, in-base side tails, and the fixture decks' 10 side-tailed balloons:** still **no fold**.

`dt verify` passes at `1fde8401`.
