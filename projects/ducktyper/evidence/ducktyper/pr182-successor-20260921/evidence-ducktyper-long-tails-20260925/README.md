# Long Comic Chat tails (org#730, operator review 2026-09-25)

Branch `codex/comic-long-tails` at `ebac3977`, on main `f6be5fb1`.
- **Decks:** 973, 975, 999, and **973 under `profrod`** (Amendment 10 P3).
- **Base:** main (`handbox` run, the #207 merge).
- **Harness:** `c5-run2.sh`, run clean (an earlier run, `longtails-aborted-contaminated`, was stopped after the worktree was edited mid-run and is not evidence).

## Why

The operator: the engine's tails are too short, so balloons read as thought balloons, disconnected from their speakers; the paper's tails are long, as in comics.

The paper (§5.4) puts the tail tips "at roughly the same height … below the lowest balloon … and always at least in the lowest third of the region", ending above the centre of the speaker's face. `routeTails` took the **highest** height that allows, the top of the lowest third, so tips hung up to a third of the balloon region above the heads.

## What changed

The tips take the **lowest** height the rule allows: the region's bottom, which is a tail gap above the tallest speaker's head.

```ts
const tipY = Math.max(lowest + input.tailGap / 2, region.y + region.h);
```

No divergence from the paper is added; this picks the other end of its own band. A test pins the tip to the region's bottom.

## Changed slides (R5)

`longtails-r5.json`; `contact-sheet.jpg` (main on the left, branch on the right).

| Slide | Camera claim (base = branch) | What moved |
|---|---|---|
| 975-S3 | P1 s 3.00 medium-long / max-scale; P2 s 2.48 full / sides | both tails now end just above the heads |
| 975-S4 | s 2.77 medium / shoulders | the tail reaches down to the hair |
| 975-S7 | s 2.01 medium-close / shoulders | the tail runs down between the raised hands to the head |

- 973, 973@profrod and 999 are byte-identical: none of their panels take the camera, so none of their tails come from the engine.
- Every observer check is identical to the base on all four decks (D1 non-character 0, D3 0, K2 side/neck/ankle 0/0/0).
- 001, 901 and 974 refuse as on the base (the unrepaired C1 panels C3 is for).

## Not fixed here

The **solver fallback's** side tails, which is where the balloon the operator called "super ugly" came from (975-S6 on main; also 973-S4/S5), are a separate defect with their own branch and evidence.
