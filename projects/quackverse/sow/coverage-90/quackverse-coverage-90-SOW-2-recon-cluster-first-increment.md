---
sow: quackverse-coverage-90
project: quackverse
rev: 1
n: 2
schema_rev: 17
incarnation: quackverse-coverage-90-session-1
created: 2026-08-16
updated: 2026-08-16
supersedes: 1
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "ruling: 234"
done_when: |
  cd <work_worktree> && make test 2>&1 | tail -5 | grep -q "passed" && ! (make test 2>&1 |
    grep -q "FAIL Required test coverage") && echo "DONE_WHEN: PASS (make test green,
    coverage >= 90 as read from Makefile at execution time, make lint and make test-fast
    unregressed)"
restaufwand: |
  ~2479 missed statements remain out of 10148 total (76% measured this session, up from
  75.45% at RULING-234's snapshot after round 1's 12-line gain). Reaching 90% requires
  covering roughly 1450-1500 more statements net of any further drift from sibling
  streams landing on main between rounds (restaufwand is REPORTED, not a promise: the
  denominator moves as main moves). Clustered by subsystem this session (see prose):
  integrations/ (~1236 miss, ~77% of the total gap) and core/ (~688 miss minus the 12
  now covered) are the two dominant clusters; prompt/, config/, modules/, tools/,
  adapters/ are smaller tails. TREND: this is rev 1 of the executing stream (charter
  was rev 0) so no prior-rev trend exists yet to compare against.
abweichung: DISCOVERED-WORK
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/coverage-90
branch: quackverse-coverage-90/main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 291c96da
ledger:
  - claim: fresh-worktree-provisioned-and-baselined
    state: SHIPPED
    commit: 291c96da
    check: "cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/coverage-90 && git rev-parse HEAD -> branched from origin/main@98f50ed5 (git merge-base HEAD origin/main); make lint -> All checks passed; make test-fast -> 1209 passed / 4 skipped / 0 failed BEFORE any new test authored, byte-matching the charter's stated baseline"
    gate: "make lint && make test-fast"
  - claim: full-coverage-table-read-and-clustered-by-subsystem
    state: FINDING
    commit: 291c96da
    check: "make test 2>&1 saved to scratchpad, full 225-line per-file table read start to end (not just tail); awk aggregation by src/quack_core/<pkg> gives: integrations miss=1236/5386, core miss=688/2657 (pre-round-1), prompt miss=191/361, config miss=103/330, modules miss=91/547, tools miss=56/209, adapters miss=50/245 -- reproducible by re-running the same awk over a fresh make test capture"
    gate: "make test"
  - claim: core-mime-0pct-to-100pct-real-tests
    state: SHIPPED
    commit: 291c96da
    check: "cd quack-core && PYTHONPATH=... pytest tests/test_core/test_mime.py -v --cov=quack_core.core.mime --cov-report=term-missing -> 22 passed, src/quack_core/core/mime.py 12 stmts 0 miss 100% (was 12 stmts 12 miss 0%); make test-fast -> 1231 passed (1209+22) / 4 skipped / 0 failed, no regression; make lint -> All checks passed, no regression; make test TOTAL line -> 75.45% to 75.57%, coverage-fail-under=90 still FAILs as expected (round 1 of many)"
    gate: "make lint && make test-fast && make test"
genre: sow
---

# SOW-2 — quackverse-coverage-90: fresh recon, subsystem clustering, first real test-authorship round

**Created:** 2026-08-16 · **Status:** PROGRESS · **Lifecycle:** DESIGN-MEMO

## 0 — orientation echo

**Stream:** `quackverse-coverage-90` · **SOW:** this file, rev 1 (supersedes the charter,
rev 0) · **DoD:** `make test` passes with `--cov-fail-under=90` unmodified, `make lint`
and `make test-fast` unregressed throughout, every new test proving real production
behavior (not presence, not a mock standing in for the implementation).

## 1 — boot and provisioning (per CLAUDE.md s0/s1, s11, s15)

`zeo --locate quackverse-coverage-90` confirmed from disk: chain dir
`projects/quackverse/sow/coverage-90/`, 1 file (the charter), next `n: 2`. Boot Block 1
run from the shared `quackverse` checkout showed `main @ 98f50ed5`, clean, with SEVEN
sibling worktrees already under `.claude/worktrees/` (lint-ann-*, lint-e501-c901-n803,
lint-mypy-round9-mechanical, test-fix-integrations-http, test-fix-paths-plugins) — proof
other streams are active concurrently, confirming the "do not work in the shared
checkout" instruction was correct caution, not boilerplate.

Provisioned my own worktree, one step per block:
1. `git fetch origin main` then confirmed local `main` === `origin/main` @ `98f50ed5`
   (no drift between the charter's stated base and the live remote at spawn time).
2. `git worktree add .claude/worktrees/coverage-90 -b quackverse-coverage-90/main
   origin/main` — clean, correct branch, base hash verified via
   `git merge-base HEAD origin/main` = `98f50ed5`.
3. `make setup` (env + install-all + install-dev) then `make install-lint` — all green,
   no dependency surprises, nothing outside the existing lockfile.
4. Baseline gates BEFORE touching anything: `make lint` -> `All checks passed!`;
   `make test-fast` -> `1209 passed, 4 skipped, 0 failed` (byte-identical to the
   charter's stated numbers — confirms the charter's snapshot was accurate, not stale on
   this axis).

## 2 — fresh recon: the coverage table, read in full

`make test` (the real gate, with `--cov-fail-under=90`) run to completion:
`1209 passed, 4 skipped, 0 failed`, coverage **75.45%** (10148 stmts, 2491 missed) —
matching RULING-234 s0's snapshot to the decimal, meaning no sibling stream's landings
between the ruling and this session's spawn moved the number. Full 225-line per-file
table saved and read start-to-end (not just the miss-sorted tail), per CLAUDE.md s3
(grep first, live bytes win — I did not trust the ruling's own snapshot, I re-measured).

### Clustering by subsystem (top-level package under `src/quack_core/`)

```
integrations   miss=1236  stmts=5386   (~77% of the total gap)
core           miss=688   stmts=2657
prompt         miss=191   stmts=361
config         miss=103   stmts=330
modules        miss=91    stmts=547
tools          miss=56    stmts=209
adapters       miss=50    stmts=245
config_base.py miss=43    stmts=43     (single file, 0% — a real, small, isolated unit)
_dev           miss=18    stmts=18
contracts      miss=15    stmts=343    (already close to fully covered)
```

Sub-clustering the two dominant packages:

```
integrations/google   miss=398  (drive/service.py alone: 134 miss / 326 stmts, the single
                                  largest-miss file in the whole repo)
integrations/llms     miss=266
integrations/pandoc   miss=262
integrations/github   miss=210
integrations/loader.py miss=58  (single file, 15% covered)

core/fs        miss=394  (largest sub-cluster inside core/)
core/paths     miss=121
core/logging   miss=65
core/serialization.py miss=51  (single file, 22% covered)
core/registry.py       miss=18
core/jobs.py           miss=16
core/mime.py           miss=12 -> NOW 0 (this round)
```

### 0%-covered files (highest value-per-line-of-test candidates)

`_dev/run_local.py`, `config/plugin.py`, `config_base.py`,
`contracts/capabilities/contract.py`, `core/fs/plugin.py`, `core/fs/utils/__init__.py`,
`core/mime.py` (now covered), `core/paths/api/public/path_utils.py`,
`core/paths/plugin.py`, `prompt/plugin.py`.

**I inspected the `*/plugin.py` files before assuming they were untestable
entry-point noise** (the charter explicitly warns against gaming `__init__.py`
re-export shims or genuinely unreachable code into false coverage via
`# pragma: no cover`, and warns just as hard against the inverse mistake of writing
shallow tests). `config/plugin.py` is a real `Protocol`-based lazy config plugin with
concrete load/merge/get methods; `core/mime.py` (see round 1 below) is three pure,
fully-reachable functions. A grep of `tests/test_plugins/test_explicit_loading.py`
confirms `*/plugin.py` files ARE exercised somewhere already via generic plugin-loading
tests, just not enough to reach each module's individual statement coverage — these are
real, reachable, testable code, not dead code. **No file in this repo has yet been
found to be genuinely unreachable; nothing has been marked `# pragma: no cover` this
session**, consistent with the charter's hard boundary.

No dedicated `tests/test_core/` directory existed before this round despite
`src/quack_core/core/` being a real package with `mime.py`, `serialization.py`,
`registry.py`, `jobs.py`, `logging/` — confirmed by directory listing and by grep
(existing references to `core.serialization`/`core.registry`/`core.jobs`/`core.logging`
in the test tree only touch `integrations/core/` and `adapters/http`, a different
`core` namespace entirely — not a false-negative in my clustering).

## 3 — round 1: `core/mime.py`, 0% to 100%, real tests

Chose `core/mime.py` as the first increment: small (12 statements), pure (no I/O, no
mocking needed), fully isolated (zero existing test file), and its own docstrings
already state input/output examples — a strong signal the functions were meant to be
tested and simply weren't yet.

Wrote `quack-core/tests/test_core/test_mime.py` (22 tests, `TestIsBinaryExtension` /
`TestIsTextExtension` / `TestGetContentType`) calling `is_binary_extension`,
`get_content_type`, `is_text_extension` directly against real inputs — no mocks, no
patched internals. Two of the tests walk the module's own live `BINARY_EXTENSIONS` /
`TEXT_EXTENSIONS` sets rather than a hand-copied list, so they self-update if those sets
are ever edited, and one test asserts a real invariant claimed in the module's own
docstring (binary and text extension sets are disjoint) rather than a made-up
assertion — Level-4 behavior, not presence.

Verified:
- `pytest tests/test_core/test_mime.py -v --cov=quack_core.core.mime` -> 22 passed,
  `core/mime.py` 12/12 statements, **100%** (was 0%).
- `make lint` -> `All checks passed!` (unregressed).
- `make test-fast` -> `1231 passed, 4 skipped, 0 failed` (1209 + 22 new, unregressed).
- `make test` (full coverage gate) -> `1231 passed, 4 skipped, 0 failed`, TOTAL coverage
  **75.45% -> 75.57%** (10148 stmts, 2491 -> 2479 missed), still `FAIL` at the 90%
  threshold as expected for round 1 of many — the gate itself was never touched,
  weakened, or worked around.

Committed `291c96da` on `quackverse-coverage-90/main`, pushed to `origin` per RULING-007
standing clearance. **Observation, not an action taken:** `git push` returned a GitHub
"This repository moved" notice pointing at
`git@github.com:zeroemployeeorg/quackverse.git` as the canonical remote, while `origin`
is still configured to `sovereignagents/quackverse`. The push succeeded via the
redirect. I did not change the remote — that is a repo-config decision outside this
stream's charter, flagged here for Master/operator awareness in case other streams hit
the same redirect and it is worth a canonical-remote update at some point.

## 4 — `abweichung: DISCOVERED-WORK`

The charter's `next_three_acts` did not exist yet (this is the charter's first spawn,
rev 0 to rev 1 — there was no prior rev's plan to diverge from). Flagged
`DISCOVERED-WORK` rather than leaving `abweichung` empty because the clustering itself
surfaced two things not named in the charter or ruling: (1) the `*/plugin.py` files
needed direct inspection before I could trust they were real, testable, in-scope code
rather than the kind of shim the charter says to leave alone — that inspection is new
work the charter didn't anticipate needing; (2) the `core/` package has NO dedicated
test directory at all despite being a first-class package, meaning round work in that
cluster will need to create test-tree structure, not just add test bodies to an existing
file — a slightly bigger lift per file than the `integrations/` cluster where test
directories already exist and mostly need deeper bodies.

## 5 — no ruling needed yet; what's next

No fork or ambiguity hit this session that existing rulings/charter don't already
resolve. Filing `status: PROGRESS` (a WORKING state) rather than a resting state because
this is a mid-stream checkpoint, not a stopping point — the session continues.

**Next three acts** (for this session's continuation or a successor):
1. Round 2: `core/mime.py`'s sibling small pure-logic files in `core/` —
   `core/serialization.py` (51 miss / 65 stmts, 22%) and `core/registry.py` (18 miss /
   81 stmts, 78%, already partially covered) — same pattern, direct behavioral tests,
   building out the new `tests/test_core/` directory.
2. Then the `config_base.py` single-file 0% cluster (43 stmts) — same "small, isolated,
   fully 0%" profile that made `mime.py` a good first target.
3. Once the small/isolated tier is exhausted, move to the two dominant clusters
   (`integrations/google`, `integrations/llms`, `integrations/pandoc`,
   `integrations/github`, `core/fs`) where existing test files already exist and need
   deepening rather than new directories — larger effort per file, higher yield per
   file given their size.

## 6 — channel audit

All decisions and findings this session are filed in this SOW; no ruling-request was
open or needed; nothing was decided in chat prose that isn't recorded here.
