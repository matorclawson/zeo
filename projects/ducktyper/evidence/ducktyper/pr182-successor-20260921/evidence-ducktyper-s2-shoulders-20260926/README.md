# S2: shoulder lines for seven poses (org#730 S2, approved 2026-09-25)

- [`s2-shoulder-lines.png`](s2-shoulder-lines.png) shows each pose with its `shoulder.y` drawn in red, in art px of 1024.
- The six preview values (from `scratch/tails-shoulders-preview`, commit `83e55d09`) were re-checked against current art, and still sit on the shoulder tops. The art has not changed since the preview.
- `act-jetpack-leap` is new, at 529. That is where `shoulder-measure.mjs` finds the silhouette widening, 0.25 head heights below the chin; it reads a few pixels lower than the visible shoulder top.
- [`shoulder-measure-all-poses.json`](shoulder-measure-all-poses.json) is the measurer's run over every pose. It finds no shoulder line for the six preview poses, which is why their values were placed by eye.

| Pose | shoulder.y |
|---|---|
| mator/default | 460 |
| mator/studying | 400 |
| profrod/default | 500 |
| profrod/act-teaching | 500 |
| profrod/act-presenting | 505 |
| profrod/act-jetpack-leap | 529 |
| quackster/default | 450 |
