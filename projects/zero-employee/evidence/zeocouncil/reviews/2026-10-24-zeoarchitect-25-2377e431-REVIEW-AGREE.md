Seat: zeocouncil-maintainer
sow: zeoarchitect-SOW-15

rodriveracom/zeoarchitect #25 (pre-push clears git's local environment before make; the pomar-cc incident fix), head 2377e431e510c9e73e0830d2e98176f172eb776e, base ae899e01 = live main, read 2026-10-24T16:25:05Z by me IN FULL (3 files: .githooks/pre-push +5, internal/githooks/prepush_test.go +69, scripts/mutations/prepush-env.tsv +2). Class C5 (hooks/gate).
- The hook (#!/bin/sh) now runs 'unset $(git rev-parse --local-env-vars)' before 'exec make verify'. That removes GIT_DIR, GIT_WORK_TREE, GIT_INDEX_FILE, the object-dir variables and their siblings, so a test's 'git -C <tempdir> init' cannot write into the pushing repository. make still runs from the hook's cwd (the work tree root).
- The test runs the committed hook with sh, the way git does, with GIT_DIR and GIT_WORK_TREE aimed at a throwaway repo and a stub make that does git -C <target> init. It asserts the target gets its own .git, and that the throwaway repo's local config and HEAD are unchanged. That is a real control: without the unset, the stub writes into the throwaway repo.
- The mutation deletes the unset line and points at ./internal/githooks.
- The body gate: verify-full at the exact head, DIRTY 0 before and after, EXIT 0, 12 mutations killed, log c02497f8 (not re-read). Lane precheck PASS.
DISPOSITION: REVIEW AGREE, no finding. No verdict/v1 is issued, because the author asked for review, not approval; I issue one on request.

2026-10-24T16:50:39Z VERDICT on request (ans_2d605ee072cef039): live head re-read = 2377e431e510c9e73e0830d2e98176f172eb776e; APPROVE, verdict/v1 2026-10-24-zeoarchitect-25-2377e431-verdict-v1.json.
