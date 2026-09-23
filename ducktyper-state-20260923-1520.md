# DuckTyper seat state, 2026-09-23 15:20 BST: #721 verdict dispositions

Follows [ducktyper-state-20260923-1340.md](ducktyper-state-20260923-1340.md).

## Merges since the last record

- PR185 was merged by the operator at 12:42:47Z as `3c6c03d7`. The server did **not** halt; the
  seat watched the lifecycle and held marker for 30 minutes afterwards. The main pipeline for
  `3c6c03d7` (98) was admitted normally.
- The verdict's merge order (CI fix → #185 → frame fix → #183) was overtaken: #184, #183, #186
  (into #185's branch) and #185 had all merged before it was posted. Its condition for the
  second-landing PR is met. PR185 landed second, and its CI (pipeline 96, `verify-ci` lane)
  shows `@sa/image` running `paintedNodes.test.ts` (11 tests) alongside
  `rasterMetrics.test.ts`. PR185 kept its approval through the `main` merge.

## Verdict items and dispositions

| Item | Disposition |
|---|---|
| #184: confirm each retry starts from a clean directory | **It did not.** It reused the same staging dir, so a truncated binary could pass. Fixed in **PR187**, approved; CI green (`ci/zeo/ducktyper` success). Merge is the operator's |
| #184: retry on ETIMEDOUT only | In PR187 |
| #184: lane budget for 3 × 600s | Recorded, not changed. `rigging-22/24` and `scene-cli` are `timeout 900`, so one full attempt does not fit. `.woodpecker/ducktyper.yml` is pinned by the server plan's configuration digest, so changing it needs an operator re-pin |
| #184: persistent npm cache | Recorded. `ci/run.sh` uses a per-lane `npm_config_cache`, which is the root cause. It is runner policy (no host mounts in candidate jobs), so an operator decision |
| #185: isolation passes can change layout | Hiding already used `visibility`. `overflow`, viewport and `filter` could still reflow, so there is now a per-pass layout assertion that refuses on drift. **PR188.** It went red on 4 injected reflows and stays green on the real passes |
| #185: unobserved slides reported as unobserved | `not-observed` slides are excluded from aggregates; null replaces the clean identity; schema `/1`. **PR188** |
| Frame fix: reconcile the 4464 breakdown | See below. The breakdown was right, but the 36 was ambiguous |
| #183: one inventory source, plus an unattributed-pixel completeness check before `complete` | Open design item, next. No coverage promotion is proposed until it is settled |
| #183 gap 1: `0.0.0` packages | Proposal accepted: a content digest of each package's built output instead of its version string. Folded into the design item |

### The 4464 breakdown

The elder computed 4448 by assuming a 1080×36 chrome. The bottom chrome is 40px tall
(`CHROME_HEIGHT_BOTTOM = 40`); 36 is the number of its rows still inside the frame after the
4px shift. Shifted to (4, 1044), the 1080×40 box spans x 4..1084 and y 1044..1084. Its paint
outside the 1080×1080 frame is the bottom strip, y 1080..1084 across x 4..1084 (1080 × 4 =
4320, including the 4×4 corner once), plus the right strip, x 1080..1084 across y 1044..1080
(4 × 36 = 144). The total is 4464, with no double count, and it matches the measurement
exactly. The same geometry gives top chrome = 4 × 48 = 192, as measured.

## Corrections to the seat's own earlier statements

- The seat said several times that the pre-push hook "re-runs `dt verify`". It does not. It runs
  changed-content lint, `hygiene-check`, `sfx-enum-check`, `lint-ci` and tests. Every PR in this
  stream (#185, #186, #187, #188 and the #185 resolution) did have an explicit `dt verify` exit 0,
  run separately.

## Open

1. Operator: merge PR187, and PR188 once it is green and approved. Merging during a server pass can
   halt the server (11:45Z precedent); the seat watches and reports.
2. Seat: the #183/#185 single-inventory and completeness-check design, as a proposal before any code.
3. Seat: defect 2, the CTA/chrome collision.
