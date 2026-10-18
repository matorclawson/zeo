PR #131 conflicted with worker-admission and transition fixes already incorporated into main. This branch merges main at 6f26535b63460b25665f5b4ea17f1dcd72e05b35, preserving its ownership, preflight, registration, cleanup and bounded migration safeguards. All runtime code and tests match main; the remaining change updates the SOW43 document and removes obsolete activation guidance.

All nine GitHub Actions workflows match main and are manual-only. No pull_request or push Actions triggers remain. CI for this head runs on Woodpecker with the receipt-gated runtime App check.

Validation on exact head 5e0ba6fb0dd65d0a3ee5db9356477bff32f29e45:

- All five conflicts resolved; clean index/worktree and static pre-commit checks passed.
- Full isolated make verify passed before receipt-verified source publication.
- ci/woodpecker/pr/runtime-go-v1 passed: pipeline51, workflow130, agent4.
- ci/woodpecker/manual/runtime-go-v1 passed: fresh pipeline53, workflow133, agent4, rerun_count0.
- ci/zeo/runtime passed: check106192464500, App4796237. Signed runtime request ee7cb06a6a52df4afbecedf37adb1c3fca3d08f1863bd66c97c4d206b2db23e8 PASSED/exit0. GitHub output and runtime publication both bind receipt sha256:05c873f1133ada0427daa41c30544233b7790955909c8cd122856c168933cb62.

The check recovery and host-worker scheduling mitigation are recorded separately in issue717. No live binary or worker-policy replacement is included in this source change. GitHub reports MERGEABLE; required independent review remains.
