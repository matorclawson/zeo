> **Created:** 2026-09-22 · **Last-updated:** 2026-09-22 · **Status:** `SHIPPED`

# Addendum: committed hook green on #102's tree

Closes open item 0 of [`HANDOFF-20260922.md`](HANDOFF-20260922.md), which stays as written. This
file supersedes that handoff's section 2 verdict ("NOT GREEN, BLOCKED on disk space") and its
open item 1 wording.

## Result

The committed v1 pre-push hook ran on `579992a`, tree `e1c1789d` (the tree of `origin/main` after
the #102 merge). It was invoked the way git invokes it: ref lines on stdin, `origin` and the SSH
URL as arguments, no push. The run went from 2026-09-22T20:32:37Z to 20:42:13Z.

**`hook exit=0`.** Log: [`hook-20260922/11-v1-on-e1c1789d-zeowork-PASSED.log`](hook-20260922/11-v1-on-e1c1789d-zeowork-PASSED.log).

- ruff format: 592 files already formatted. ruff check passed. mypy: no issues in 48 source files.
- pytest: **672 passed, 17 deselected** in 317.52 s.
- The rest of `make verify` passed: runtime dependencies, source budget, book archive gates,
  textbook and all 64 notebook verifications, the pack `--verify`, `sovereign-agent --help`,
  `doctor`, and the simulated store demo.
- README onboarding from a fresh clone with a hostile PATH: its own pytest gave 667 passed,
  5 skipped, 17 deselected in 170.70 s. It ended with "every one exited 0".
- The full log contains 0 `Error N`, `exit N` or `FAILED` markers.

This confirms the earlier read: the 17:57Z failure (log 09) was environmental, with the data volume
at 100%. The code on `main` passes its committed gate.

## Temp placement (the operator's rule: nothing heavy on the internal disk)

- The hook ran with `TMPDIR=/Volumes/ZeoWork/tmp/sovereign-agent` (mode 700, device `disk14s1`)
  and `PYTEST_ADDOPTS` unset. `--basetemp` was deliberately not passed through `PYTEST_ADDOPTS`,
  because `tests/test_archived_book_regressions.py` starts a nested pytest with the inherited
  environment and a shared basetemp would be wiped mid-run. This was approved by the operator.
  pytest therefore used `$TMPDIR/pytest-of-rodbot/pytest-N`: `pytest-1..3` appeared there, and the
  folder holds 1.6 GiB after the run.
- **Internal temp check.** Baseline at 20:32:12Z:
  [`hook-20260922/12-internal-temp-baseline.txt`](hook-20260922/12-internal-temp-baseline.txt).
  - Internal `$TMPDIR` (`/var/folders/…/T`): **0 files newer than the marker**, size unchanged
    at 10,206,936 KB, and no new `pytest-of-rodbot/pytest-N` folder (still 1427–1432).
  - `/private/tmp`, outside the Claude session folders: **35 new files, about 2.1 MB in total.**
    These come from gate commands with hard-coded `/tmp` paths that do not honour `TMPDIR`:
    `Makefile:53` (`sovereign-agent demo store … --root /tmp/sovereign-agent-demo`, 11 files), and
    `/tmp/lucy-ch07-crash` and `/tmp/lucy-ch07-ambiguous` (24 files), which appear in the archived
    chapter-7 material under `docs/archive/book-20260909/` that the book gates execute.
    They are small, but they are internal-disk writes. See open item 2 below.

## Corrections to HANDOFF-20260922.md

- Open item 1: org CI for #726 and #727 (Woodpecker `owned-corpus-governance-v7`) **belongs to
  the runtime stream**, not to the operator. Route it there.
- The open item about the hook having no versioned source now has a proposal:
  [`PROPOSAL-public-prepush-hook-20260922.md`](PROPOSAL-public-prepush-hook-20260922.md) (HELD on
  the ownership decision against `zeo hooks install`).

## Still open

1. #727 needs the operator's re-approval after these pushes. Its CI remains with the runtime stream.
2. New and small: the public gate writes about 2 MB to fixed `/tmp` paths regardless of `TMPDIR`.
   A later public fix could use `$${TMPDIR:-/tmp}` in `Makefile:53` and find which gate step
   creates `lucy-ch07-*`. Not started.
3. The committed-hook PR in the public repo, after the ownership decision.
4. Unchanged from the handoff: solutions units still declare the 3.14 interpreter gate, and the
   Chapter 17 SKU hint.
