---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 20
n: 24
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 23
status: SHIPPED
resolved_by: "ruling: 234"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "ruling: 234"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round10-strict
branch: quackverse-lint-mypy-backlog/round10-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 132cbced
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round10-strict && \
  make typecheck 2>&1 | tail -3 | grep -qx "Success: no issues found in 413 source files" && \
  make lint 2>&1 | grep -q "All checks passed!" && \
  make test-fast 2>&1 | grep -q "1209 passed, 4 skipped" && \
  echo "DONE_WHEN: PASS (mypy strict clean repo-wide, lint and test-fast unregressed)"
  # NOT YET MET: this round shipped 107/842 (735 remain). The done_when target
  # (0 errors) is unchanged from the seed SOW's charter; re-derive the file
  # count fresh at next pickup, do not trust this SOW's 413.
restaufwand: |
  735 mypy strict errors remain (down from 842 at round start, verified
  zero-drift against the seed SOW's snapshot at this round's fresh recon --
  see s1), across ~135 files. UNCLUSTERED beyond this round's own two shipped
  clusters (see body) and the by-error-code / by-directory breakdown below,
  live-measured at HEAD 132cbced:
    arg-type 109, operator 88, union-attr 87, assignment 87, index 70,
    attr-defined 64, no-any-return 42, var-annotated 39, method-assign 26,
    call-arg 22, dict-item 21, return-value 19, import-untyped 14, misc 12,
    override 8 (plus a long tail below 8 not enumerated here -- re-run
    --statistics fresh at pickup).
  By directory (top hitters, live-measured): quack-core/src/quack_core/integrations
  (was 235 at round start, now smaller post this round's fixes but not
  re-measured directory-by-directory this session -- re-run at pickup),
  quack-core/tests/test_integrations/google, quack-core/tests/test_integrations/llms
  (service/ subdir now fully clean, other llms/ subdirs untouched),
  quack-core/tests/test_integrations/core, quack-core/tests/test_integrations/pandoc,
  quack-core/tests/test_integrations/github, quack-core/tests/test_fs/.
  NAMED, NOT SHIPPED: quack_core/integrations/llms/service/__init__.py (3 errors)
  and quack_core/integrations/llms/service/integration.py (3 errors) are
  PRODUCTION-code mypy errors discovered while finishing the llms-service test
  cluster -- a str | None vs dict[str, Any] | None argument-type mismatch at
  integration.py:53 among them, which reads like it could be a genuine latent
  bug, not just strictness noise. Deliberately left unfixed this round (wanted
  a fresh, focused look rather than folding a possible real bug into a
  test-cluster commit) -- good first pickup for the next round.
genre: sow
---

# SOW — lint-mypy-backlog — Rev 20 (n:24) — round 10: two mypy-strict clusters SHIPPED (842 to 735, plugin-protocol + llms-service-test)

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 19 (n:23, seed, `quackverse-lint-mypy-backlog-SOW-23-round10-mypy-strict-seed.md`)

## Summary for a fresh Claude with zero memory of this session

RULING-234 seeded this round: `make typecheck` no longer aborts (RULING-111's Option D
config fix, already on `main`), leaving 842 ordinary mypy strict errors across 141 files
as backlog work, same shape as every prior round in this chain (ruff clusters, now mypy
clusters). This round provisioned a fresh worktree off `origin/main`, re-measured the
live count (exact match, zero drift), clustered by root cause per the seed's instruction,
and shipped two clusters as separate commits, each with its own before/after mypy
set-diff and `make test-fast` byte-identical confirmation.

**Shipped, 2 commits on `quackverse-lint-mypy-backlog/round10-strict` @ `132cbced`,
pushed to origin:**

1. `809f627c` — **plugin-protocol cluster** (63 errors, `842 -> 779`):
   `quack_core/modules/protocols.py` + its two test files
   (`test_plugins/test_registry.py`, `test_plugins/test_protocols.py`). Root cause was
   two structural defects in the PRODUCTION protocol module, not test sloppiness alone:
   `execute_command`/`execute_workflow`/`get_service` declared return type `T`, an
   unbound `TypeVar` used nowhere else — production code (`registry.py`) already treats
   these as plain `object` everywhere it calls them, so `T` was retyped to `object`,
   matching real usage with zero behavior change. Separately, all 17 test fixture
   classes across both files subclassed a `QuackPluginProtocol` variant but never
   implemented the required `plugin_id` property or `get_metadata()` method — a real
   defect (mypy correctly flagged each as an uninstantiable abstract class), fixed by
   adding the missing implementations rather than suppressing. One deliberate exception:
   `InvalidPlugin` in `test_registry.py` exists specifically to exercise runtime
   rejection of an incomplete plugin (per the file's own pre-existing comment), so it
   keeps a scoped `type: ignore[abstract]` with a reasoned comment — triggering the
   error IS that one test's point. Adding `get_metadata` to several test-local nested
   fixture classes pushed 3 test functions over ruff's C901 complexity budget; confirmed
   via disposable git-worktree A/B against `origin/main` this was a real regression I
   introduced (not pre-existing debt), fixed by hoisting 5 fixture classes from
   nested-in-test-function to module scope.

2. `132cbced` — **llms-service-test cluster** (44 errors, `779 -> 735`):
   `test_integrations/llms/service/{test_integration,test_initialization,
   test_operations}.py`. Single root cause repeated ~30 times: `IntegrationResult.error`
   and `.message` are both correctly typed `str | None` in production
   (`core/results.py`), and ~30 test assertions did `"substring" in result.error` /
   `.message` with no None-check — a real strict-mode catch (an unguarded `in` against
   `None` would raise at runtime were the invariant ever violated), fixed with
   `assert result.error is not None` / `assert result.message is not None` immediately
   before each check. A second pattern: `LLMIntegration.config_provider` is
   `ConfigProviderProtocol | None` in production (correctly optional), but tests access
   `.load_config.assert_called_once()` etc. directly on it; added a `_mock_provider()`
   helper (assert-then-`cast(MagicMock, ...)`, honest because the fixture always
   installs a real `MagicMock`) used at 12 call sites. Plus 3 `var-annotated` sites
   (generic `IntegrationResult[Any]` / `dict[str, Any]` annotations) and one genuine
   missing-return-statement bug in a test's own locally-defined helper function (added
   `return None` on the untested success path, matching its declared
   `-> IntegrationResult | None` contract).

**Verification, both commits:** `make lint` 0 (unchanged), `make typecheck` 735
errors/135 files (was 842/141 at round start), full-corpus `(file, message)` set-diff
against the round's initial 842-line baseline confirms **zero new errors introduced
anywhere** in either commit, `make test-fast` 1209 passed/4 skipped (byte-identical to
the seed SOW's stated baseline) after both commits.

## s1 — fresh recon: zero drift from the seed's snapshot

Provisioned `quackverse-lint-mypy-backlog/round10-strict` off `origin/main` (verified
base hash `98f50ed5`, matching both the seed SOW's `last_head_work_repo` and this
session's own `git fetch` of `origin/main` — no sibling-stream churn landed between seed
filing and this round's pickup). Fresh `make typecheck`: **842 errors in 141 files,
checked 413 source files** — an EXACT match to the seed's snapshot count, not just a
close one. Clustered by error code (`--statistics`-style grouping via `grep -oE` on the
bracketed code) and by directory before touching any file, per the seed's instruction
and RULING-228 s1's discipline.

## s2 — a disclosed near-miss: git stash (again)

Mid-cluster-1, while trying to A/B-check a pre-existing C901 lint finding against the
pre-edit baseline, I ran `git stash` — the exact hazard this chain's own WORK-REPO.md
warns against (`refs/stash` is shared across worktrees sharing one `.git` dir), the same
near-miss SOW-22 (n:22, round 9) disclosed and self-corrected. Caught it via the harness's
own file-change notification, confirmed `git stash list` showed exactly one entry
matching my own message (no sibling collision), popped it back immediately, verified all
three edited files' content was intact (`grep -c` on known-added lines), and switched to
the disposable-git-worktree method (`git worktree add /tmp/... <sha>`, confirm, `git
worktree remove --force`) for every further before/after check this round — used twice
(the C901 baseline check, and the pre-existing `test_runtime_checkable` failure check
below). No data was lost. Disclosed per the chain's self-correction norm: this is now the
SECOND round in a row to hit this exact hazard mid-session despite having just read the
warning, which is itself worth naming as a diary entry (a rule that bites twice
independently-ish within one chain is exactly RULING-206 s6's "two doors" pattern moving
toward a gate) — logged to the stream's diary this session (see `learnings/` note below).

## s3 — a pre-existing, out-of-scope finding: uncollected test class

While behaviorally verifying `test_protocols.py`'s fixtures (pytest doesn't collect that
file's assertions in `make test-fast`'s aggregate count in an obviously-attributable way
because its test class is named `SampleProtocols`, not `Test*` — pytest's default
collection convention), I ran every fixture and test method manually via a standalone
import. All 8 methods passed except `test_runtime_checkable`, which fails on an
`isinstance(partially_conforming, QuackPluginProtocol)` assertion. Confirmed via
disposable-worktree A/B against `origin/main @ 98f50ed5` (pre any of this round's edits)
that this failure is **byte-identical pre-existing** — not introduced by this round's
`T`-to-`object` retyping or any other edit. Recorded here per circle-of-control (CLAUDE.md
s7): not fixed, because (a) it's a pre-existing behavioral bug unrelated to mypy typing,
and (b) the uncollected-class gap masking it is itself a test-authorship/pytest-collection
concern, arguably closer to `quackverse-coverage-90`'s lane than this stream's mypy-backlog
charter. Flagged for whichever stream next touches `test_plugins/test_protocols.py`.

## s4 — named debt carried forward

- `repo-restructure` remains named, unspawned debt per RULING-111 s1 / RULING-232 /
  RULING-234 s1 — not touched, not reopened, exactly as bound.
- `quack_core/integrations/llms/service/__init__.py` (3 errors) and
  `service/integration.py` (3 errors): production-code mypy errors surfaced while
  finishing the llms-service cluster, deliberately left unfixed this round (see
  `restaufwand:` above) — a `str | None` vs `dict[str, Any] | None` argument-type
  mismatch at `integration.py:53` reads like it could be a genuine latent bug and
  deserves its own focused look, not a fold-in.
- The `test_protocols.py` collection gap (s3) — not this stream's fix, named for
  whoever next touches that file or owns test-collection hygiene.
- Remaining 735 errors, unclustered beyond the by-code/by-directory breakdown in
  `restaufwand:` — next pickup's first act is a fresh cluster pass, same discipline.

## What this round does not do

- Does not touch `quack-core`'s directory name, package declarations, or import paths —
  RULING-111/RULING-232's boundary, unchanged.
- Does not add any blanket `# type: ignore` sweep — the one `type: ignore[abstract]` used
  is scoped to a single construction, reasoned, and cites the pre-existing test comment
  that already explained why that one fixture is deliberately incomplete.
- Does not touch the coverage gate — `quackverse-coverage-90`'s charter, per RULING-234 s3.
- Does not merge to `main`, rebase, or push to `main` — Master's acts only. This round's
  branch is pushed to its own remote branch per RULING-007 standing clearance.

## Resume pointer

Next act on pickup: provision a fresh worktree off current `origin/main` (verify base
hash — sibling-stream churn is expected between now and next pickup), re-run
`make typecheck`, diff the live count against this SOW's 735 snapshot, and either
continue clustering the remaining errors (see `restaufwand:`'s by-code breakdown) or pick
up the named production-code cluster in `llms/service/__init__.py` +
`service/integration.py` (s4) as a focused first target — it is small (6 errors), already
located, and distinct enough from test-fixture typing to warrant its own careful look
rather than another test-cluster grind.

— quackverse-lint-mypy-backlog stream seat, 2026-08-16
