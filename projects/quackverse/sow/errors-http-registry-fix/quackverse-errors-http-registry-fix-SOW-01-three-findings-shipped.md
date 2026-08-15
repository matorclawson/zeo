---
sow: quackverse-errors-http-registry-fix
project: quackverse
rev: 1
n: 1
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes:
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/errors-http-registry-fix
branch: quackverse-errors-http-registry-fix/fix
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: fc2eb118
issue_first: true
requested_by: "RULING-228 (/Users/rodbot/code/zeroemployeeorg/org/projects/quackverse/ruling/RULING-228-repo-hygiene-splits-into-six-scoped-streams.md), Cluster E - a ruling-originated charter, no asking SOW exists to cite. Per RULING-117 s5's own precedent (a repo-hygiene stream spawned directly off a ruling's ordered steps, no SOW# to cite because none asked for it), this first SOW cites the ruling directly rather than guessing or fabricating an asking-SOW path."
done_when: |
  bash -c '
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/errors-http-registry-fix
  ERR=$(.venv/bin/python -m pytest quack-core/tests/test_errors quack-core/tests/test_http quack-core/tests/test_integrations/core --collect-only -q 2>&1 \
    | grep -c "^ERROR ")
  test "$ERR" = "0" || { echo "FAIL: collection errors = $ERR"; exit 1; }
  echo "DONE_WHEN: PASS (test_errors + test_http + test_integrations/core collect-only, 0 errors, was 3 at spawn)"
  '
  # Run this session, 2026-08-15: PASS on this worktree (166 tests collected,
  # exits 0, prints PASS). Failure path (pre-fix state) independently
  # re-confirmed by running the identical collect-only command against
  # origin/main before this stream's commits landed (via git stash): 3
  # ERROR lines (test_handlers.py, test_util.py, test_registry_discovery.py),
  # each on a distinct missing symbol - actually run both ways, not assumed
  # from RULING-228's own citation.
restaufwand: |
  - Zero for the chartered scope (collection-clean on the three named files).
  - NAMED, NOT FIXED - test_registry.py::test_load_integration_module (a
    SIBLING file, not one of this stream's three named files) hits the
    identical missing IntegrationRegistry.load_integration_module gap
    finding 3 diagnosed. Confirmed via git-stash A/B: this test was ALREADY
    failing (4 failed, 3 passed in the file) before this stream touched
    anything, and is byte-identical (4 failed, 3 passed) after. It collects
    fine (fails at runtime, not import time) so it is out of this stream's
    collection-only charter per RULING-228 s4. Named here for whoever next
    charters quack_core.integrations.core.registry's design - it is the
    same underlying gap (IntegrationRegistry never got a discovery/loader
    surface) surfacing in a file this stream was not asked to touch.
  - quack-core/tests/README.md's directory-tree listing still shows the
    now-deleted test_registry_discovery.py - cosmetic drift in a docs file,
    not fixed here, out of scope for a collection-only charter.
ledger:
  - claim: finding-1-global-error-handler-retired-not-renamed
    state: SHIPPED
    commit: quackverse@61722089
    gate: ".venv/bin/python -m pytest quack-core/tests/test_errors/test_handlers.py --collect-only -q"
    check: "quack_core/core/errors/handlers.py defines ErrorHandler + handle_errors, no module-level global_error_handler. git log -p on handlers.py: commit c28ab838 ('recovering core/errors and core/logging') shows the literal diff '-global_error_handler = ErrorHandler()' being removed; handle_errors' own docstring ('Instantiates a transient ErrorHandler to avoid global state') confirms the removal was a deliberate transient-over-singleton design choice, not accidental. grep -rn global_error_handler quack-core/src quack-core/tests -> zero hits outside the test file itself (pre-fix). VERDICT: DELETE/RETIRE, with salvage per RULING-118's test_strategy_base.py precedent — TestGlobalErrorHandler's isinstance/existence assertions on the singleton are dropped (nothing to assert on), but the still-real behavior (ErrorHandler().format_error() renders a QuackFileNotFoundError with message+path) is kept, renamed TestFileNotFoundFormatting, now exercised against a local ErrorHandler() instance. Collect-only: 0 errors on this file post-fix. ruff clean on the file post-fix (was already clean pre-fix; my edit introduced one E501 via a long header comment, self-caught and fixed by shortening the class name before commit — verified via git-stash A/B ruff diff)."
  - claim: finding-2-new-id-stable-hash-retired-not-renamed
    state: SHIPPED
    commit: quackverse@6e00ca10
    gate: ".venv/bin/python -m pytest quack-core/tests/test_http/test_util.py --collect-only -q"
    check: "quack_core/adapters/http/util.py defines only async post_callback; no new_id, no stable_hash. git log -p on util.py: commit 175956c8 ('updating the adapter http and also the prompt module') shows both functions (a uuid4 wrapper and a json.dumps(sort_keys=True)+sha256 canonical hash) deleted wholesale along with their hashlib/json/uuid imports and the file header's own '# exports: new_id, stable_hash' line. grep -rn 'def new_id|def stable_hash|new_id(|stable_hash(' quack-core/src -> zero hits anywhere in src, before or after the deletion (independently re-verified this session, not just cited from the recon agent) — dead utility code removed in a cleanup pass, never called by app.py/service.py/models.py/config.py/auth.py or anything else. VERDICT: DELETE/RETIRE (explicitly NOT 'add it back, it's trivial' — there is no live caller to restore correctness for; resurrecting dead code to satisfy a stale test import is the wrong fix). test_new_id/test_stable_hash removed; test_post_callback_mock (exercises the one symbol still present) kept unchanged. Collect-only: 0 errors post-fix. ruff: pre-existing E501 (header neighbors-line) + ANN201 (test_post_callback_mock's missing -> None) both predate this commit unchanged (verified via git-stash A/B: baseline was 4 ruff errors across 3 functions, now 2 errors on the 1 remaining function, count went DOWN because 2 functions were removed, not because either pre-existing rule was fixed) — none attributable to this commit."
  - claim: finding-3-registry-discovery-retired-not-renamed
    state: SHIPPED
    commit: quackverse@fc2eb118
    gate: ".venv/bin/python -m pytest quack-core/tests/test_integrations/core --collect-only -q"
    check: "IntegrationRegistry (quack_core/integrations/core/registry.py) has only register/unregister/get_integration/get_integration_by_type/list_ids/is_registered/clear — no PluginLoaderProtocol, no discover_integrations, no _get_entry_points, no _get_plugin_loader, no load_integration_module. registry.py's own docstring states the design intent directly: 'It acts as a simple container for active integrations and avoids any auto-discovery logic or side effects.' git log -p on registry.py shows only header/formatting churn, never a commit adding discovery methods. A PluginLoaderProtocol DOES exist, but in quack_core.modules.protocols (independently confirmed via grep, not just cited) — read in full: it specifies load_entry_points(group) as its interface, genuinely different from this test's MockPluginLoader.load_plugin(identifier); not a drop-in rename target, confirming a different subsystem, not a moved symbol. VERDICT: DELETE/RETIRE, whole file (test_registry_discovery.py, 338 lines) — every assertion in it (MockIntegration/MockPluginLoader/MockEntryPoint fixtures, all 4 test methods) exercises the discovery subsystem that was never built for IntegrationRegistry, contradicting the class's own stated design; nothing survives to salvage since the entire file's premise (auto-discovery exists) is false. Confirmed no other test file imports its contents by name (only cosmetic '# neighbors:' header-comment mentions and a stale quack-core/tests/README.md directory listing, neither a real dependency). Collect-only: 0 errors across the dir post-fix, 166 tests collected total (up from 153 pre-fix baseline plus fixing 3 error-files, net of 1 salvaged + 2 trimmed + this file's full removal). NOTED, not fixed (restaufwand): test_registry.py::test_load_integration_module hits the identical missing method and was ALREADY failing pre-existing (git-stash A/B: 4 failed/3 passed both before AND after this commit, byte-identical) — out of this finding's file scope."
---

# SOW — errors-http-registry-fix: three independent single-symbol collection breaks, all three DELETE/RETIRE (SOW-01)

**Created:** 2026-08-15 · **Status:** SHIPPED · **Lifecycle:** EXECUTION

> First SOW of a brand-new stream, chartered by RULING-228 §1 Cluster E. `zeo --locate
> quackverse-errors-http-registry-fix .` returned "NO CHAIN DIR" on first run — the correct,
> expected answer for a fresh chain, not a defect. This SOW creates the chain.

## 0. Charter and the ruling's explicit condition

RULING-228 bundled three collection errors into one stream **explicitly on the condition that
they be treated as three independent findings**, not assumed to share a root cause just because
they're filed together. That discipline was followed: each of the three below was read on its own
bytes (full source file + full test file + independent git-history dig + independent
cross-repo grep), verdicted separately, and none of the three's fix informed another's read. All
three landed at the SAME verdict (DELETE/RETIRE, not REWORK/rename) but for three unrelated
reasons in three unrelated subsystems — that convergence is coincidence, not evidence of a shared
cause, and is called out here so a future reader doesn't over-read it.

## 1. Method

For each file: read the src module in full, read the test file in full, then independently
verified (not just trusted from a first pass) via `git log -p` on the src file and repo-wide
`grep -rn` for the missing symbol — both to rule out "renamed elsewhere" and to establish whether
git history shows a deliberate removal (with a stated design reason) or silent drift. All three
came back DELETE/RETIRE with distinguishable evidence:

| # | File | Missing symbol | Git evidence | Verdict |
|---|---|---|---|---|
| 1 | `core/errors/handlers.py` | `global_error_handler` | `c28ab838` shows the singleton being deleted; replaced by a stated transient-instance design (`handle_errors`' own docstring) | DELETE, salvage the still-real formatting assertion |
| 2 | `adapters/http/util.py` | `new_id`, `stable_hash` | `175956c8` shows both deleted wholesale with their imports; zero callers ever, in src, before or after | DELETE, no salvage needed (only dead-code tests) |
| 3 | `integrations/core/registry.py` | `PluginLoaderProtocol` + a whole discovery subsystem | No commit ever added discovery to `IntegrationRegistry`; the module's own docstring states "avoids any auto-discovery logic" as a design choice; a same-named protocol exists but in a different subsystem (`modules.protocols`) with an incompatible interface | DELETE, whole file, nothing to salvage |

## 2. Verification (collection-only, per RULING-228 §4's charter: "collection-clean for its own
files ONLY")

Baseline (pre-fix, this session): 3 collection errors, 153 tests collected, exactly the three
named files erroring. Post-fix: **0 collection errors, 166 tests collected**, across
`quack-core/tests/test_errors quack-core/tests/test_http quack-core/tests/test_integrations/core`.
Sibling files the ruling named as must-not-regress (`test_errors/test_base.py`,
`test_http/test_auth.py`, `test_http/test_config.py`,
`test_integrations/core/test_get_service.py`, and all others in the three dirs) were not touched
and collect identically before and after — confirmed by the same combined collect-only run, not
inferred.

`test_registry.py::test_load_integration_module` (a sibling of finding 3, NOT one of the three
named files) was independently checked via `git stash`/`git stash pop` A/B: it fails identically
(4 failed, 3 passed) both before and after this stream's commits — pre-existing, unaffected,
correctly out of scope (collects fine; this charter is collection-only). Named in `restaufwand`
for whoever next charters `quack_core.integrations.core.registry`'s design.

## 3. Lint/type state on touched files

`ruff check` on the two modified files (the third finding is a pure file deletion, nothing to
lint): `test_handlers.py` was clean before and is clean after (one E501 I introduced via a long
header-comment class name was self-caught before commit and fixed by shortening the name).
`test_util.py`'s two remaining ruff findings (E501 on the neighbors-header line, ANN201 on
`test_post_callback_mock`'s missing return annotation) both predate this commit, confirmed via
`git stash` A/B diff — the total count went DOWN (4 → 2) because two whole functions were removed,
not because either pre-existing rule was addressed; neither is mine. `mypy` was not run standalone
on these test files — the repo's mypy invocation aborts on a pre-existing, unrelated package-name
issue (`quack-core contains __init__.py but is not a valid Python package name`, the same
`f1c0f9ea`-class abort RULING-111/117 already diagnosed elsewhere in this corpus) — not
attributable to or fixable by this stream's three-file scope.

## 4. Ledger

Three separate claim rows above, one per finding, each independently gated on its own git-history
evidence and its own collect-only + ruff proof — none merged into a combined claim, per the
charter's instruction.

## 5. Disposition

**SHIPPED.** All three findings resolved with no remaining judgment call: all three verdicted
DELETE/RETIRE on independently-gathered git evidence, none required a design decision Master
needed to weigh in on (unlike, say, a REWORK requiring picking a replacement API). Three commits,
one per finding, on branch `quackverse-errors-http-registry-fix/fix`
(`61722089` → `6e00ca10` → `fc2eb118`), pushed to `origin/quackverse-errors-http-registry-fix/fix`.
No merge to main performed by this seat.

## 6. Resume pointer

Nothing open. If a future session resumes this chain: the next natural act is Master merging
`quackverse-errors-http-registry-fix/fix` into `quackverse` main (this seat did not merge, per the
ritual's explicit "push YOUR branch only... do not merge"), and separately chartering the
`test_registry.py`/`IntegrationRegistry.load_integration_module` gap named in `restaufwand` if
Master judges it worth its own scope.
