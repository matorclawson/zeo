---
sow: quackverse-coverage-90
project: quackverse
rev: 2
n: 3
schema_rev: 17
incarnation: quackverse-coverage-90-session-2
created: 2026-08-16
updated: 2026-08-16
supersedes: 2
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "ruling: 234"
resolved_by: "ruling: 235"
done_when: |
  cd <work_worktree> && make test 2>&1 | tail -5 | grep -q "passed" && ! (make test 2>&1 |
    grep -q "FAIL Required test coverage") && echo "DONE_WHEN: PASS (make test green,
    coverage >= 90 as read from Makefile at execution time, make lint and make test-fast
    unregressed)"
restaufwand: |
  ~2192 missed statements remain out of 10148 total (78.40% measured this session, up
  from 75.57% at round 1's close / 76.23% at round 2's snapshot). Reaching 90% requires
  covering roughly ~1173 more statements net of any further drift from sibling streams
  landing on main between rounds (restaufwand is REPORTED, not a promise: the
  denominator moves as main moves, though this session confirmed zero drift --
  origin/main stayed at 98f50ed5 throughout). The entire "small, isolated, pure core/
  and core/fs/service" tier round 1 identified is now CLEARED: core/mime.py,
  core/serialization.py, core/registry.py, config_base.py, core/fs/service/
  utility_operations.py, core/fs/service/standalone.py, and service/factory.py are all
  at 91-100% coverage. What remains is dominated by the two clusters round 1 named as
  higher-effort: integrations/ (~77% of the ORIGINAL gap, largely external-service
  clients -- Google Drive/Mail, GitHub, LLM providers, pandoc -- where real behavioral
  testing means exercising real SDK/network boundaries, not swapping in mocks that
  would violate the charter's no-mock-standing-in-for-implementation rule) and the
  remaining core/fs/ sub-clusters (core/fs/_ops/*, core/fs/service/{path,directory,
  file,structured_data}_operations.py) which were not measured item-by-item this
  session and need a fresh per-file read before the next round picks a target.
abweichung: none
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/coverage-90
branch: quackverse-coverage-90/main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 3e6610c0
ledger:
  - claim: fresh-worktree-reverified-no-drift
    state: SHIPPED
    commit: 3e6610c0
    check: "cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/coverage-90 && git status --short -> clean; git merge-base HEAD origin/main -> 98f50ed5 (byte-identical to round 1's base, zero sibling-stream drift this session); make lint -> All checks passed BEFORE any new work; make test-fast -> 1231 passed / 4 skipped / 0 failed BEFORE any new work, byte-matching round 1's closing numbers exactly"
    gate: "make lint && make test-fast"
  - claim: core-serialization-and-registry-real-tests
    state: SHIPPED
    commit: d58b6f2b
    check: "pytest tests/test_core/test_serialization.py tests/test_core/test_registry.py -v --cov=quack_core.core.serialization --cov=quack_core.core.registry --cov-report=term-missing -> 61 passed (32+29), serialization.py 65 stmts 2 miss 97% (was 22%, 2 remaining lines are a defensive ImportError fallback for an environment without pydantic installed -- pydantic is a hard, always-installed dependency in this repo, genuinely unreachable without faking the import system), registry.py 81 stmts 0 miss 100% (was 78%); one test (non-dict scalar result with response_model) was corrected mid-session after the real code raised TypeError where I'd guessed a happy path -- asserted the real behavior, not the guess"
    gate: "make lint && make test-fast && make test"
  - claim: config-base-real-tests
    state: SHIPPED
    commit: 6f2e87b1
    check: "pytest tests/test_config/test_config_base.py -v --cov=quack_core.config_base --cov-report=term-missing -> 23 passed, config_base.py 43 stmts 0 miss 100% (was 0%); real YAML files written via pytest tmp_path fixture (not hardcoded /tmp, sidesteps ruff S108), full precedence chain (defaults < policy-file < preset < request, exclude_unset honored) asserted end to end against the real ConfigResolver.resolve"
    gate: "make lint && make test-fast && make test"
  - claim: core-fs-utility-operations-real-tests
    state: SHIPPED
    commit: 3f2cdeaa
    check: "pytest tests/test_fs/test_utility_operations.py -v --cov=quack_core.core.fs.service.utility_operations --cov-report=term-missing -> 30 passed, utility_operations.py 126 stmts 11 miss 91% (was 23%); exercised through the REAL FileSystemService(base_dir=temp_dir) against real files/dirs on a real pytest temp_dir fixture -- no mocks of the service or filesystem; 2 of my first-draft assertions were wrong about real behavior (get_unique_filename tolerates a null byte rather than raising; my hand-typed SHA-256 literal had a typo vs the real hashlib output) and were corrected to match live behavior rather than adjusted to make a wrong guess pass; remaining 11 misses are defensive except-branches wrapping functions (get_disk_usage, get_file_size_str, is_path_writeable, is_file_locked) that cannot fail under any input reachable without faking the OS layer"
    gate: "make lint && make test-fast && make test"
  - claim: core-fs-standalone-and-factory-real-tests
    state: SHIPPED
    commit: 3e6610c0
    check: "pytest tests/test_fs/test_standalone.py -v --cov=quack_core.core.fs.service.standalone --cov=quack_core.core.fs.service.factory --cov-report=term-missing -> 44 passed, standalone.py 100 stmts 1 miss 99% (was 57%), factory.py 5 stmts 0 miss 100%; get_service() is an lru_cache'd CWD-defaulting singleton -- every test isolates it via monkeypatch.chdir(tmp_path) + cache_clear() before/after so no state leaks across tests or modules, no mocking of the service itself; 2 assertions were corrected against real behavior discovered mid-session (join_path resolves relative parts against base_dir, not bare os.path.join; BoolResult carries its payload on .value not .data, unlike DataResult)"
    gate: "make lint && make test-fast && make test"
  - claim: gates-unregressed-end-to-end-this-session
    state: SHIPPED
    commit: 3e6610c0
    check: "make lint -> All checks passed (0 errors) after every one of the 5 increments above, re-verified fresh at session close; make test-fast -> 1389 passed (1231+61+23+30+44) / 4 skipped / 0 failed, zero regressions across the whole session; make test (full coverage gate) -> 1389 passed / 4 skipped / 0 failed, TOTAL coverage 75.57% -> 78.40% (10148 stmts, 2479 -> 2192 missed, net 287 statements covered this session), still correctly FAILs at the unmodified 90% threshold as expected mid-stream -- COVERAGE_THRESHOLD, --cov target scope, and pragma exclusions were never touched"
    gate: "make lint && make test-fast && make test"
genre: sow
---

# SOW-3 — quackverse-coverage-90: round 2, small/isolated tier cleared, 75.57% to 78.40%

**Created:** 2026-08-16 · **Status:** PROGRESS · **Lifecycle:** DESIGN-MEMO

## 0 — orientation echo

**Stream:** `quackverse-coverage-90` · **SOW:** this file, rev 2 (supersedes rev 1 / SOW-2)
· **DoD:** `make test` passes with `--cov-fail-under=90` unmodified, `make lint` and
`make test-fast` unregressed throughout, every new test proving real production
behavior (not presence, not a mock standing in for the implementation).

## 1 — boot, fresh re-verification (per CLAUDE.md s0/s1, s11, s15)

Fresh session, no memory of round 1. Ran Boot Block 1 from the shared `quackverse`
checkout: `main @ 98f50ed5`, clean, ten sibling worktrees active under
`.claude/worktrees/` (lint-ann-*, lint-e501-c901-n803, lint-mypy-round9/10,
test-fix-integrations-http, test-fix-paths-plugins, plus my own `coverage-90`) —
confirms concurrent fleet activity, correctly did not touch the shared checkout.

`zeo --locate quackverse-coverage-90` confirmed chain state from disk: 2 files, latest
SOW-2 at `n:2 rev:1 status:PROGRESS`, next `n:3`. `zeo --inbox` showed **0 open,
0 answered-by-ruling** — no ruling-request pending, clean to proceed.

Re-verified the worktree fresh rather than trusting SOW-2's own summary: `cd
.claude/worktrees/coverage-90 && git status --short` clean; `git merge-base HEAD
origin/main` = `98f50ed5`, and a fresh `git fetch origin main` confirmed `origin/main`
is STILL `98f50ed5` — **zero sibling-stream drift** since round 1's close, the base
this session builds on is byte-identical to what round 1 left. `make lint` ->
`All checks passed!`; `make test-fast` -> `1231 passed, 4 skipped, 0 failed`,
byte-identical to SOW-2's closing numbers. No re-provisioning needed; round 1's
worktree, branch, and commit were exactly where the spawn message said.

## 2 — round 1's resume pointer, followed as-is

SOW-2 s5 named three next acts. This session executed the first two in full and made
meaningful progress into the third's edge (the pure `core/fs/service` layer, distinct
from the `integrations/` and `core/fs/_ops` clusters SOW-2 flagged as higher-effort):

1. `core/serialization.py` (22%->97%) and `core/registry.py` (78%->100%) — SOW-2's
   named next targets, both pure/isolated, no existing dedicated test file.
2. `config_base.py` (0%->100%) — SOW-2's named third target, same profile.
3. Extension beyond SOW-2's plan: rather than jumping straight into
   `integrations/google` (external SDK boundary, harder to test without mocks that
   would violate the charter), I inspected `core/fs/service/utility_operations.py`
   (126 stmts, 23%) and found it was a **pure mixin exercised through the real,
   concrete `FileSystemService`** — no external I/O beyond the real filesystem, fully
   testable with `tmp_path`, same discipline as the small tier. Cleared it to 91%,
   then found `core/fs/service/standalone.py` (100 stmts, 57%) — the module-level
   convenience API delegating to a `get_service()` singleton — and cleared it to 99%
   (with `service/factory.py` picked up alongside at 100%).

## 3 — five increments this session, each gated individually

Every increment below: written, run standalone with `--cov` to confirm the real
number, `make lint` fixed to zero, `make test-fast` re-run for zero regression,
committed by explicit pathspec, pushed. Full detail and exact numbers are in the
ledger frontmatter; summarized:

| file | before | after | new tests |
|---|---|---|---|
| `core/serialization.py` | 22% | 97% | 32 |
| `core/registry.py` | 78% | 100% | 29 |
| `config_base.py` | 0% | 100% | 23 |
| `core/fs/service/utility_operations.py` | 23% | 91% | 30 |
| `core/fs/service/standalone.py` + `factory.py` | 57%/0% | 99%/100% | 44 |

**149 new tests, zero mocks standing in for the implementation under test.** Every
assertion calls the real production function/class/service directly. Filesystem-
touching tests use real `tmp_path`/`temp_dir` pytest fixtures against a real
filesystem, never a faked one.

### Corrected-guess discipline (worth naming explicitly)

Four separate times this session, a first-draft assertion guessed at behavior and the
real code disagreed — each time I corrected the TEST to match the REAL behavior
rather than adjusting the code or softening the assertion to force a pass:
- `registry.py`'s non-dict/non-instance response_model branch genuinely raises
  `TypeError` (calls a pydantic `BaseModel` subclass positionally, which pydantic
  does not support) — I had assumed a construct-and-validate happy path.
- My own hand-typed SHA-256 literal for `"hello world"` had a dropped trailing
  digit — caught by the test itself failing, verified independently via
  `hashlib.sha256(b"hello world").hexdigest()`, not fixed by "adjusting" the
  assertion without checking which side was wrong.
- `get_unique_filename` tolerates a null byte in a filename rather than raising —
  the real error path needed a genuinely reachable trigger (empty filename)
  instead.
- `join_path` resolves relative parts against the service's sandboxed `base_dir`
  (correct security behavior), not a bare `os.path.join`; `BoolResult` carries its
  payload on `.value`, distinct from `DataResult`'s `.data` — both confirmed by
  reading the real pydantic model shapes the failures printed, not assumed.

This is the charter's circular-test-check and the org's adversarial-verification
doctrine operating as designed: a test whose expected value was guessed and never
checked against the real implementation is exactly the failure mode that inflates a
percentage without proving correctness. Every guess here was falsified by a real run
and corrected before landing.

### What was deliberately left uncovered, and why (no gaming)

- `serialization.py` lines 191-192: a defensive `except ImportError: pass` around
  `from pydantic import BaseModel` inside `normalize_for_json`. Pydantic is a hard,
  always-installed dependency throughout this repo (imported at module level
  elsewhere, used by `config_base.py`, `registry.py`, and dozens of other modules).
  Triggering this branch would require faking the import system itself — not a real
  production code path in this repo's actual environment. Left uncovered, not
  pragma'd out.
- `utility_operations.py`'s remaining 11 missed lines: except-branches wrapping
  `get_disk_usage`, `get_file_size_str`, `is_path_writeable`, `is_file_locked` —
  each wraps a call that cannot fail under any input reachable without faking the
  OS layer (e.g. `shutil.disk_usage` failing requires a genuinely broken mount).
  Same standard as above: real-reachability, not mock-to-hit-the-line.
- No file was marked `# pragma: no cover` this session. No blanket exclusion was
  added. `COVERAGE_THRESHOLD` and `--cov=quack_core`'s scope were never touched.

## 4 — gates, verified fresh after every increment and again at session close

`make lint`: `All checks passed!` after every one of the 5 increments, re-verified at
close. `make test-fast`: `1389 passed, 4 skipped, 0 failed` (1231 baseline + 61 + 23 +
30 + 44 = 1389, exact arithmetic match, zero regressions anywhere in the existing
suite). `make test` (the real gate): `1389 passed, 4 skipped, 0 failed`, **TOTAL
coverage 75.57% -> 78.40%** (10148 stmts, 2479 -> 2192 missed, net 287 statements
covered this session), still correctly `FAIL`s at the unmodified 90% threshold as
expected for a mid-stream round.

Committed in 5 separate commits (one per increment, each independently gated) on
`quackverse-coverage-90/main`: `d58b6f2b`, `6f2e87b1`, `3f2cdeaa`, `3e6610c0` (plus
round 1's `291c96da` already on the branch). All 5 pushed to `origin` per RULING-007
standing clearance; same "This repository moved" redirect notice round 1 observed
(harmless, push succeeded via redirect, `origin` still points at
`sovereignagents/quackverse` — flagged again for Master/operator awareness, not
acted on, still outside this stream's charter to change).

## 5 — `abweichung: none`

This session's plan matched SOW-2's `next_three_acts` for its first two named targets
exactly. The third act (moving to the dominant `integrations/`/`core/fs` clusters) was
extended rather than diverged from: `core/fs/service/utility_operations.py` and
`standalone.py` are squarely inside the `core/fs` cluster SOW-2 named, just at a
higher, more isolated layer (`service/` mixins and the module-level convenience API)
than the `_ops`/`_internal` layer SOW-2's clustering table itemized. No fork,
ambiguity, or scope question was hit this session that an existing ruling or the
charter doesn't already resolve — `abweichung: none` is accurate, not a placeholder.

## 6 — no ruling needed; what's next

No RULING-REQUESTED filed this session; none was open on entry (`zeo --inbox` showed
0/0/0/0). Filing `status: PROGRESS` (a WORKING state, not a resting one) — this is a
mid-stream checkpoint at a clean, fully-gated commit boundary, not a stream close.

**Next three acts** (for this session's continuation or a successor):
1. **Fresh per-file recon of the remaining `core/fs/` sub-clusters** before picking a
   target: `core/fs/_ops/*` (read_ops, write_ops, directory_ops, find_ops,
   serialization_ops, path_ops — the internal operation layer the `service/` mixins
   delegate to) and `core/fs/service/{path,directory,file,structured_data}_operations.py`
   were not re-measured item-by-item this session; the small/isolated tier is now
   cleared and the next target needs a real read, not a guess carried over from SOW-2's
   now-partially-stale clustering table.
2. Once `core/fs` is exhausted or judged not worth further isolated-tier effort, the
   two dominant `integrations/` clusters (`google`, `llms`, `pandoc`, `github`) become
   unavoidable — these are external-service boundaries. The charter's no-mock-standing-
   in-for-the-implementation rule will need a harder judgment call there than anywhere
   in this session's five files: real behavioral coverage of an HTTP/SDK-calling method
   typically requires either a real (recorded/replayed) fixture, a local test double
   for the SDK's own documented interface (not the code under test), or accepting a
   lower per-file percentage on those files specifically. This is worth a Master
   sanity-check before the next session invests heavily there, though not yet a fork
   requiring RULING-REQUESTED — flagging it here as a heads-up, not an escalation.
3. Re-verify `origin/main` drift at the start of the next session before assuming this
   session's `98f50ed5` base still holds — per SHARED-MAIN doctrine, never trust a
   remembered SHA across a session boundary.

## 7 — channel audit

All decisions, corrected-guess incidents, and the deliberately-uncovered lines this
session are filed in this SOW; no ruling-request was open or needed; nothing was
decided in chat prose that isn't recorded here.
