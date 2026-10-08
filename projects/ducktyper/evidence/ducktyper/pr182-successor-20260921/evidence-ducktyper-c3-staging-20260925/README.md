# C3 with Amendment 12 S1 staging (org#730)

Branch `codex/comic-c3-ladder`, on main `f6be5fb1`:

| Commit | What |
|---|---|
| `3f41e095` | the ladder |
| `339aa785` | side paint margin |
| `229db26a` | camera diagnosis, measured-shoulder support |
| `8123cbfb` | face floor 22.1 px |
| `bd96c30f` | **S1 staging** |
| `6057c91e` | test-only lint fix |

- **Decks:** 973, 974, 975, 999, and 973 and **974 under `profrod`**.
- **Base:** main (`handbox` run).
- **Harness:** `c5-run2.sh`, run `c3s1` at `bd96c30f`.
- **Preview:** `c3-on-209` is the same branch with ducktyper#209's three tail commits cherry-picked, rendered so the staging can be judged with correct tails. It is not what this PR ships.

## The S1 rule as built (`c3Ladder.ts`, `stageHalf`)

For a panel created by a C3 split:
1. **The speaker is always shown.**
2. **An addressee is shown when the panel turns to someone new,** meaning someone not shown in the preceding panel. If the result is the whole authored cast, the half keeps the **authored two-shot**. No addressee is ever dropped to make a panel fit; the camera or the next rung decides.
3. **Otherwise the speaker is shown alone, centred.** Art drawn facing a side is flipped, if needed, to face the side the addressee stood on in the authored panel. Front-facing art keeps its authored flip.
4. The camera then frames it by K2, unchanged.

Where the script says nothing, the rule is read this way (stated in the code):
- **Addressee:** the script names none, so an utterance addresses the rest of the authored panel's cast.
- **Preceding panel:** the previous panel in reading order, across slides. A split's first half precedes its second, and the deck's first panel has none, so all its addressees are new.
- **A cast of three or more:** the shown subset keeps its authored slots.

Authored panels are untouched (K3).

## Per split half

Both brands give the same result.

| Panel | Half | Speaker | Addressee | New addressee? | Shown | Rung that settled it |
|---|---|---|---|---|---|---|
| 973-S2 | 1 | Quackster | Prof Rod | no (in 973-S1) | Quackster, centred | **2, panel split** → framed s 2.73, medium-long / sides |
| 973-S2 | 2 | Prof Rod | Quackster | no (in half 1) | Prof Rod, centred | framed s 3.00, medium-long / max-scale |
| 974-S2 | 1 | Quackster | Prof Rod | no (in 974-S1) | Quackster, centred | **2, panel split** → framed s 2.29, medium-close / shoulders |
| 974-S2 | 2 | Prof Rod | Quackster | no (in half 1) | Prof Rod, centred | **4, unrepaired** (below) |

**974-S2's half that does not frame (Prof Rod, `act-teaching`):**
- **Rung 4, `camera:region`.** The best legal shot is s 1.66, **43 px short** of the region the balloon needs.
- **Binding constraint: the shoulder line.** On this branch that is the proportional fallback.
- **With the measured line (`act-teaching` 500, S2 pending):** s 1.74, still **6 px short**, still shoulder-bound (`zz-half-bind2.test.ts`).
- **The render keeps the C1 solver.** Its balloon sits 24 px above his head anchor, so its tail, capped at that gap, barely clears the balloon's outline. This is the fallback limit named in #209.

Contact sheet: `contact-sheet.jpg`, three columns: authored (main) | C3 split on main | C3 split with #209's tails.
- **974-S2's authored panel never rendered on main:** the deck refused with a `LayoutError` on it.
- **On main's tails,** 974-S2 half 1's down tail folds up into its text. That is the down-tail fault ducktyper#209 fixes (its third commit); the third column shows it fixed.

## S3: every rung is reported, none skipped

An `unrepaired` record now carries why each earlier rung failed (`tried`).

| Panel | Binding | Rung 2 (panel split) | Rung 3 (ellipsis text split) |
|---|---|---|---|
| 973-S1, S4 | world top | one speaking line: no utterance to start a new panel at | **tried:** the line splits, but the panel still refuses on `camera:region` |
| 974-S1 | world top | same | same |
| 974-S4 (CTA) | shoulders, 39 px | same | same |
| 975-S2, S5, S6 | shoulders | same | same |
| 001-S0 | face floor | no split's first panel frames (trio, feature: `camera:face-floor`) | tried: still `camera:face-floor` |
| 001-S2 P1 and P3 | face floor | panel budget: the slide already has 3 of 3 panels | tried: still `camera:face-floor` |
| 001-S2 P2 | face floor | panel budget | **nothing to split:** each line fits 2 lines at the R1 floor, so a split keeps its height |
| 901-S0 | face floor | no split's first panel frames | tried: still `camera:face-floor` |

- **Why rung 3 does not help a region refusal:** the pieces are shorter, but the panel still needs a balloon region above the head deeper than the shot allows.
- **001 and 901** are computed Node-side (`applyC3Ladder` on the protocols), because their renders stop at the C1 solver's `LayoutError`: the named step-4 outcome, back to the script.

**974-S4 (the CTA slide) is exempt, and the rule is named.**
- **The rule:** #203's interim, **CTA slides keep the solver.** The lockup band's geometry lives in the image entry (RULING-337 §3), not in the frame the comic engine lays out.
- **How it runs:** the bridge tries the camera first, so a panel C3 must repair is named as such. If the camera frames a slide that shows the lockup band, the bridge refuses with `cta-lockup-band`, and the C1 solver lays the slide out around the band (999-S1 shows this).
- **Today** 974-S4 refuses before that point, on `camera:region`: shoulder-bound, 39 px short, with its pose (`act-jetpack-leap`) not among the six measured lines.
- **With a measured line** it would still keep the solver under the interim. **Including it means giving the engine the lockup band as an obstacle.** That is a change of its own; I'll build it if the elders include the CTA slide.

## R5 against main (`c3s1-r5.json`)

- **973 (both brands):** S2 changes. It was refused on the camera; it is now split-v with both halves framed.
- **974 (both brands): the deck renders.** On main it refused.
- **975-S3 P2:** s 2.48 → 2.16. That comes from the branch's earlier commits (24 px side paint margin, 22.1 px face floor), not the staging.
- **999:** unchanged.
- **Observer:** D1 non-character 0, D3 0, K2 side / neck / ankle 0 / 0 / 0 on every deck. K2 speaker head box: 973 94.71 px, 974 87.59 px.
- **Line parity on 973 and 974** (`c3s1-974-parity.json`): 10 / 10 balloons.

## Tests

`c3Ladder.test.ts` covers:
- speaker-only halves when nobody new is addressed;
- the deck's first panel, whose new addressee is never dropped, so nothing splits;
- facing: side-facing art flipped toward the addressee, already-facing art left as it is, front-facing art keeping its authored flip.

The staging and the `tried` reasons are pinned. `dt verify` passes.
