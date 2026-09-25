---
created: "2026-09-25"
done_when: 'Phase 1 items of org#730 Amendments 9-14 merged in order, each with its evidence record; the pilot gated on the operator'
genre: sow
lifecycle: BUILD
"n": 2
project: ducktyper
requested_by: org#730 operator directive and Amendments 9-14 (2026-09-24 to 2026-09-25)
restaufwand: Q1 finish (gate + evidence + PR), S2 shoulders (operator), Q2, T4, E3, pilot
schema_rev: 17
sow: profrod-comic-prc
sow_repo: rodriveracom/org-zeroemployeeorg
status: HELD
updated: "2026-09-25"
work_repo: rodriveracom/ducktyper
---

# SOW-02: profrod.ai comic layer Phase 1 build (HELD on the move)

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` (the operator's session move to tmux) · **Lifecycle:** BUILD

## Why HELD

The operator is moving this session into tmux. It resumes with `--resume 0e9b185f-b179-4fd4-b7a3-25ee0b1a8ffe`.
- The seat is at a committed pause: no render, publish or gate run is in progress, and nothing is uncommitted or unpushed.
- Six local-only branches are saved as patches in `projects/ducktyper/evidence/profrod-comic-prc/SOW-02/unpushed-branches/`.

## Done since SOW-01 (all merged by the operator unless marked)

| Item | PR | Evidence record (org evidence branch) |
|---|---|---|
| Parity: border-box + N1 face metrics (Am. 9) | ducktyper#204 | `evidence-ducktyper-balloon-parity-20260924` |
| True outline reach (Am. 10 P1) | #205 | `evidence-ducktyper-true-reach-20260925` |
| Head-box guard (Am. 10 P2 ii) | #206 | `evidence-ducktyper-head-box-guard-20260925` |
| Hand head boxes + Z036 (Am. 10 P2 i) | #207 | `evidence-ducktyper-hand-head-boxes-20260925` |
| P2.4 re-derivations (Am. 11 Q5) | (records only) | `evidence-ducktyper-p24-rederived-20260925` |
| Long Comic Chat tails (operator review) | #208 | `evidence-ducktyper-long-tails-20260925` |
| Tail folds: side and down, census gate (Am. 13 T1) | #209 | `evidence-ducktyper-side-tail-fold-20260925` |
| C3 ladder with S1 staging (Am. 12) | #210 | `evidence-ducktyper-c3-staging-20260925` |
| Rung 4 back to the planner; legacy-layout held (Am. 13 T2) | #211 | `evidence-ducktyper-rung4-planner-20260925` |
| E1 addressee rule + E4 publish-path fold guard (Am. 14) | **#212, open** | `evidence-ducktyper-e1e4-20260925` |

## In progress: Q1, the Fraunces (wght × opsz) grid

Branch `codex/comic-fraunces-grid`, WIP `7c7bedb7`, pushed; no PR yet.

**Built** (all suites pass):
- **The generator** evaluates the variable face through HarfBuzz (`harfbuzzjs` 1.6.2) on a grid refined to the design's breakpoints: 7 wght × 10 opsz stops, max error 0.491 per 1000 em on an independent sample.
- **`instanceMetrics()`** takes the rendered weight and size (opsz = CSS px), and measuring a variable face without an instance throws.
- **The cover legal plan** takes each run's weight from `designs/runWeights.ts`. The schematic ensemble's title band now keeps clear of the cast slots.
- **The N1 binding test** covers every registered face, and a scan fails the build if anything on the render path sets `font-optical-sizing` or `font-variation-settings`.
- **A Chromium test** matches the instanced estimate to painted widths within 0.27%. The old default-instance table overstated by up to 35.7% (weight 400 at 144 px).

**Left:**
- `verify-caption-cta-overflow.mjs` must measure the rendered instances: weight, unrounded size, tracking, uppercase CTA and frame height.
- **Before/after evidence.** On main the gate already fails 4 fixture captions, and it is wired into no script or CI.
- Cover before/after, `dt verify`, and the PR.

## Waiting

- **S2 measured shoulder lines:** waiting on the operator's approval of the sheet. The six values are in the `scratch_tails-shoulders-preview` patch; `act-jetpack-leap` joins the batch.
- **Then, in order (Am. 14 E6):** Q2 caption faces → T4 CTA obstacle → E3 establishing shot → the pilot (operator-gated).

## Security report: tldw public workflows (operator request, 2026-09-25)

- **ducktyper-ai/tldw#3** (merged) meets R-36a's five public-workflow conditions.
  - `claude.yml` runs only on `workflow_dispatch`; the Supabase cleanup runs on branch `delete` or dispatch.
  - `permissions: {}`, SHA-pinned actions, timeouts, and the branch name passed as data.
  - zizmor: main had 4 high and 2 medium findings; the branch has none.
- **tldw#4 (open):** refuses a branch name that starts with `-`.
- **Survey of ducktyper-ai's other public repos:** none has either pattern. Only the archived `ffmpeg-python3` has a workflow, and it holds no secrets.
- **The operator has since said tldw is not ours;** no further effort goes there.

## Resume

1. **Confirm the heads** of the checkout table (in the seat's handoff message) from live reads.
2. **Nothing needs restarting:** no background job of this session was running at the pause.
3. **Resume Q1** at the gate update.
