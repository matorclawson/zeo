---
sow: quackverse-coverage-90
project: quackverse
rev: 6
n: 7
schema_rev: 17
incarnation: quackverse-coverage-90-session-6
created: 2026-08-16
updated: 2026-08-16
supersedes: 6
status: HELD
lifecycle: HANDOVER
issue_first: true
resolved_by: "ruling: 240"
done_when: |
  cd <work_worktree> && make test 2>&1 | tail -5 | grep -q "passed" && ! (make test 2>&1 |
    grep -q "FAIL Required test coverage") && echo "DONE_WHEN: PASS (make test green,
    coverage >= 90 as read from Makefile at execution time, make lint and make test-fast
    unregressed)"
restaufwand: |
  RULING-240's fix is shipped and verified (both call sites in
  google/drive/service.py, plus a third dependent bug caught mid-fix). Coverage
  work continued with a full clean increment on
  integrations/llms/service/__init__.py (52% to 99%, 91 to 2 missed). Coverage
  now 82.25% (up from 80.92% at round 5's close), ~1802 missed of 10152 total
  per make test's own count, ~965 net needed to reach 90% (denominator moves as
  main moves, reported not promised). NEXT UNFENCED TARGET, re-verified current
  this session: google/drive/service.py itself is once again the single
  largest missed-statement file in the tree (88 missed, 73%, confirmed via a
  full quack_core-wide coverage run this session sorted by missed count) --
  unblocked now that RULING-240's fix landed, but NOT started this round: the
  gap spans ~10 distinct methods and their many branches (initialize's several
  except clauses, download_file's API/download/write-error branches,
  list_files, create_folder, set_file_permissions, get_sharing_link,
  delete_file, get_file_info, upload_file's error branches) -- a full pass is a
  large, multi-method increment that deserves its own from-scratch round rather
  than a rushed tail after two already-landed, fully-verified increments this
  session (the ruling fix plus the llms/service/__init__.py increment),
  matching this stream's own standing discipline against exactly that pattern
  (SOW-5 s8, SOW-6 s11's own precedent for the same judgment call). Runner-up
  targets if drive/service.py proves awkward: google/mail/operations/email.py
  (66 missed, 59%), pandoc/converter.py (65 missed, 63%), prompt/strategies/core.py
  (64 missed, 48%) -- all confirmed present in the same full-tree scan, none
  investigated further this round.
abweichung: none
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/coverage-90
branch: quackverse-coverage-90/main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 3317c900
ledger:
  - claim: ruling-240-both-call-sites-fixed-plus-dependent-bug
    state: SHIPPED
    commit: "30967451"
    check: "live python3 reproduction before AND after the fix, this session, for
      BOTH named call sites (service.py:197 inside _resolve_file_details, called
      from the public upload_file; service.py:256 inside _resolve_download_path,
      called from the public download_file). BEFORE: paths_service.resolve_project_path(...)
      raised AttributeError: module 'quack_core.core.paths.service' has no
      attribute 'resolve_project_path' (identical to RULING-238's BUG C,
      confirmed via hasattr/type()). AFTER: both call sites instantiate
      PathService(), call the instance method, unwrap .success/.path explicitly
      -- matching the now-twice-proven mail/service.py shape. SECOND, DEPENDENT
      bug caught mid-fix at service.py:204 (inside _resolve_file_details):
      standalone.extract_path_from_result does not exist as an attribute of the
      standalone module (confirmed live: AttributeError on the real module;
      the function lives only in quack_core.core.fs.normalize, never exported
      via standalone) -- fixed by using the already-unwrapped PathResult.path
      directly, matching the download site's own shape, avoiding a new
      cross-module import. Proof: 6 new tests in
      TestGoogleDriveServiceRealPathService
      (test_drive_service_files.py), none of which mock paths_service or
      resolve_project_path anywhere -- exercising _resolve_file_details,
      _resolve_download_path, upload_file, and download_file end to end
      against the REAL, unmocked PathService (only the Drive API .execute()
      calls and MediaIoBaseDownload are mocked at the external boundary, per
      RULING-235). FALSIFIED: all 6 fail with the exact AttributeError the
      ruling names when run against the pre-fix source (verified via git
      stash push/pop on the source file only, tests left in place), and pass
      against the fix. All 156 pre-existing tests in the drive/ tree remain
      green (self-mocking tests unregressed)."
    gate: "make lint && make test-fast && make test"
  - claim: two-new-out-of-scope-findings-recorded-not-fixed
    state: FINDING
    commit: "30967451"
    check: "Both confirmed live this session, both outside RULING-240's two
      named call sites, neither fixed (Chesterton's fence / circle of control
      / ESCALATE discipline -- recorded for a future ruling if anyone wants
      them fixed). (1) _resolve_file_details line 219 (untouched by this
      round's edit): mime_type = standalone.get_mime_type(path_obj) or
      default never unwraps the DataResult get_mime_type actually returns --
      confirmed live: a real call returns the DataResult repr, not the bare
      mime type string, silently corrupting upload_file's real metadata
      payload. (2) download_file's own line 393 (also untouched):
      standalone.join_path(download_path).parent calls .parent directly on
      join_path's real DataResult return value, which has no such attribute
      -- confirmed live: AttributeError on any real, non-mocked
      download_file call past the point _resolve_download_path succeeds. My
      new download_file end-to-end test (test_download_file_real_path_service_end_to_end)
      documents this in its own docstring and surgically intercepts only
      that one single-arg join_path call via a side_effect wrapper that
      delegates every other call (including the ones inside PathService's
      own resolver) to the real function, so the test proves what RULING-240
      requires without being blocked by this separate, unrelated bug."
    gate: "none -- FINDING per sow-authoring-SKILL.md, a verified observation
      not a landed change; the observation IS the ledger's proof, reproduced
      live this session"
  - claim: gates-unregressed-after-ruling-fix
    state: SHIPPED
    commit: "30967451"
    check: "make lint -> All checks passed! (0 errors, after fixing one
      self-introduced E501 in the new test file). make test-fast -> 1513
      passed, 4 skipped, 0 failed (1507 + 6 new, byte-accounted); the one
      pre-existing RuntimeWarning in test_http_adapter.py present identically,
      unrelated. make test (coverage gate) -> 1513 passed, 4 skipped, TOTAL
      coverage 80.92% -> 81.37% (10150->10152 stmts as origin/main did NOT
      move this session -- confirmed via git fetch + merge-base check at
      round close -- so this delta is real work, not denominator drift;
      1937->1891 missed), still correctly FAILs at the unmodified 90%
      threshold. git diff origin/main -- Makefile pyproject.toml
      quack-core/Makefile quack-core/pyproject.toml empty."
    gate: "make lint && make test-fast && make test"
  - claim: llms-service-init-52pct-to-99pct
    state: SHIPPED
    commit: 3317c900
    check: "uv run pytest quack-core/tests/test_integrations/llms/
      --cov=quack_core.integrations.llms.service --cov-report=term-missing ->
      quack_core/integrations/llms/service/__init__.py 190 stmts, 91->2 missed,
      52%->99% (the 2 remaining lines are the requests-package-ImportError
      branch, judged too low-value to fake-uninstall a real dependency for).
      35 new tests in a new file, test_init_module.py, targeting
      service/__init__.py's OWN standalone LLMIntegration class and
      check_llm_dependencies function specifically -- confirmed live this
      session these are genuine, separately-defined duplicates of the classes
      in service/integration.py and service/dependencies.py (no re-export
      exists; grepped and confirmed __init__.py defines both names locally),
      and __init__.py's copies are the ones actually reachable via the public
      import path (quack_core.integrations.llms.service.LLMIntegration, used
      by quack_core/integrations/llms/__init__.py and
      quack_core/prompt/_internal/enhancer.py) -- recorded as a structural
      finding below, not fixed (out of coverage-work scope). Tests cover
      check_llm_dependencies' all/some/none-missing and ollama
      connection-refused/available/non-200 branches; _extract_config's
      DataResult/failure/exception/invalid-config branches; initialize's
      super-failure short-circuit and both outer exception handlers, plus one
      real reachable defect-adjacent branch traced live (a fallback: None
      config key is valid per LLMConfig's own field type but crashes
      FallbackConfig(**None) in initialize's own separate re-validation,
      confirmed live via direct reproduction before writing the test);
      _initialize_single_provider's provider-fallback, anthropic/ollama arg,
      and get_llm_client-raises branches; _initialize_with_fallback
      essentially in full (previously near-zero coverage) including its own
      separate openai/anthropic provider_args branches, using the mock
      provider plus real-but-never-constructed openai/anthropic provider
      names (confirmed live: FallbackLLMClient.__init__ does not eagerly
      build SDK clients, only stores config/maps, so no real network/SDK call
      is made, staying inside RULING-235's boundary); chat/count_tokens'
      client-is-None and mock-note branches; get_provider_status,
      reset_provider_status, and is_using_mock in both their
      fallback-client-present and -absent forms. make lint -> All checks
      passed (0 errors, after fixing two unused imports and one E501 in the
      new file). make test-fast -> 1548 passed, 4 skipped, 0 failed (1513 +
      35 new, byte-accounted). make test -> 1548 passed, 4 skipped, TOTAL
      coverage 81.37% -> 82.25% (10152 stmts, 1891->1802 missed), still
      correctly FAILs at 90%. Makefile/pyproject.toml diff against origin/main
      stays empty."
    gate: "make lint && make test-fast && make test"
  - claim: structural-finding-duplicate-llmintegration-classes
    state: FINDING
    commit: 3317c900
    check: "Confirmed live this session via grep across quack-core/src:
      quack_core.integrations.llms.service (the __init__.py module) defines
      its own standalone LLMIntegration class (lines 80-530) and its own
      standalone check_llm_dependencies function (lines 25-77), with NO
      import or re-export from service/integration.py or
      service/dependencies.py anywhere in __init__.py's own import list
      (grepped the file's own from/import lines directly). Meanwhile
      service/integration.py defines a SEPARATE LLMIntegration class that
      DOES delegate to initialization.py/operations.py/dependencies.py
      (confirmed by reading its initialize/chat/count_tokens/
      get_provider_status/reset_provider_status methods, each doing a local
      import-and-call into a sibling module). Only 3 real call sites resolve
      the public path (quack_core.integrations.llms.__init__:75 and
      quack_core/prompt/_internal/enhancer.py:28) and both use
      `from quack_core.integrations.llms.service import LLMIntegration`,
      which binds to __init__.py's own class -- the LESS-tested one before
      this round, now well-tested but still architecturally duplicated
      against the composed version. Recorded here per circle of control; not
      touched -- resolving the duplication (delete one, or make __init__.py
      re-export from integration.py) is a design decision outside this
      stream's coverage-work charter (RULING-234 binds coverage, not
      refactoring) and would need its own ruling if anyone wants it acted on."
    gate: "none -- FINDING per sow-authoring-SKILL.md, a verified observation
      not a landed change; the observation IS the ledger's proof"
genre: sow
---

# SOW-7 — quackverse-coverage-90: RULING-240 shipped (both sites plus a third dependent bug), llms/service/__init__.py to 99%

**Created:** 2026-08-16 · **Status:** HELD (resting, no open ruling-request of my own —
RULING-240 fully answered and cited; parking here on a clean stop, not a blockage) ·
**Lifecycle:** HANDOVER

## 0 — orientation echo

**Stream:** `quackverse-coverage-90` · **SOW:** this file, rev 6 (supersedes rev 5 / SOW-6)
· **DoD:** land RULING-240's fix (both named call sites, real-service tests, full
`make test-fast` confirmation), then continue coverage work per SOW-6's own resume
pointer (`llms/service/__init__.py`) or wherever fresh recon leads.

## 1 — boot, inbox, ruling read in full

Fresh session, no memory of round 5. Per the spawn's mandated read order:
`roles/BOOT-SUBAGENT.md` and `claude-md/CLAUDE.md` in the org repo, Boot Block 1 verbatim
(confirmed: shared `quackverse` checkout at `main @ 848c3e32`, clean; dedicated worktree at
`.claude/worktrees/coverage-90` on `quackverse-coverage-90/main @ 1bf1fd4c`, clean —
matching SOW-6's own `last_head_work_repo` exactly). `zeo --inbox quackverse-coverage-90`
showed SOW-6 answered by RULING-240. Read RULING-240 in full from disk and SOW-6 in full
from disk (the escalation this ruling answers) before touching any code.

## 2 — RULING-240 fix: both call sites, verified against the real precedent shape

Read `google/config.py:330-342`'s and the just-shipped `google/mail/service.py:194-206`'s
proven shape directly from disk before writing anything (per CLAUDE.md §3, a precedent
reached-for by name is an instrument; its bytes are the ground). Applied the identical
shape to both named sites in `google/drive/service.py`: instantiate `PathService()`
locally, call the instance method, check `.success`/`.path is None` explicitly, raise
`QuackIntegrationError` with the real error on failure.

**Site 1** (`_resolve_file_details`, line 197, feeding the public `upload_file`): fixing
the module-vs-instance call surfaced a **third, dependent bug** in the same function —
line 204's `standalone.extract_path_from_result(path_obj_result)` calls a function that
does not exist on the `standalone` module at all (confirmed live: `AttributeError`;
`extract_path_from_result` lives only in `quack_core.core.fs.normalize`, never re-exported
via `standalone`). Since `path_service.resolve_project_path()`'s return already carries the
resolved path directly at `.path`, fixed by using it directly rather than importing a new
cross-module dependency — matching the download site's own established shape.

**Site 2** (`_resolve_download_path`, line 256, feeding the public `download_file`): the
existing code's unwrap shape (`.success`/`.path`) was already structurally correct; only
the module-vs-instance call itself needed fixing.

## 3 — six new tests, real PathService, falsified against pre-fix source

Read every pre-existing test touching these two call sites
(`test_drive_service_files.py`, `test_drive_service_upload.py`,
`test_drive_service_download.py`) — confirmed, matching SOW-6's own account, every single
one mocks `paths_service` or `resolve_project_path` directly (or mocks the whole method
under test via `patch.object`), masking the bug entirely; none exercise the real call.

Added `TestGoogleDriveServiceRealPathService` (6 tests) to `test_drive_service_files.py`,
with its own fixture (`real_drive_service`) that mocks only `_initialize_config` and
`_verify_client_secrets_file` — `paths_service` and `standalone` stay the real modules
throughout:
- `_resolve_file_details` against a real on-disk file (in-sandbox relative path, matching
  this stream's own established discipline against `core/fs`'s `allow_absolute=False`
  invariant) and against a real missing file (asserting the actual raised exception type
  and message, corrected from an initial wrong guess — see §4).
- `upload_file` end to end through the real `_resolve_file_details`, mocking only
  `_execute_upload`/`set_file_permissions` (the Drive API boundary).
- `_resolve_download_path` against a real existing directory and a real not-yet-existing
  target path.
- `download_file` end to end through the real `_resolve_download_path`, mocking
  `MediaIoBaseDownload` (the Drive API boundary) and — necessarily — `standalone.join_path`
  for the ONE single-argument call `download_file`'s own separate, unrelated bug makes at
  its line 393 (see §5), via a `side_effect` wrapper that delegates every other call
  (multi-arg, including the ones inside `PathService`'s own resolver machinery) to the real
  function, so the test proves the ruling's actual claim without corrupting the very
  machinery it depends on and without silently absorbing an unrelated defect.

**Falsification, per CLAUDE.md §7's debugging discipline**: `git stash push` on the source
file only (tests untouched), re-ran all 6 — all 6 failed with the exact
`AttributeError: module 'quack_core.core.paths.service' has no attribute
'resolve_project_path'` the ruling names. `git stash pop` restored the fix; all 6 passed
again. This is not a vacuous test suite.

## 4 — two self-corrections caught while writing the tests

Two of my own initial assumptions were wrong, caught before filing, both instructive:
1. `PathService.resolve_project_path(...).path` is a plain `str`, not a `Path` (confirmed
   live: `type(r.path)` is `str`). My first draft asserted `isinstance(path_obj, Path)` —
   wrong. Corrected to assert the real type and that it points at a real, existing file.
2. `_resolve_file_details`'s missing-file branch raises `QuackIntegrationError("File not
   found: ...")`, not `QuackFileNotFoundError` — my first draft imported and asserted the
   wrong exception class from a plausible-but-unverified guess. Corrected after reading the
   actual raise statement.

Per CLAUDE.md §6's adversarial-self-review stance, both are recorded rather than silently
fixed, matching this stream's own precedent (SOW-6 §4's own corrected-guess incident on the
sandbox-vs-`tmp_path` case).

## 5 — two new out-of-scope findings, recorded not fixed

Both confirmed live, both real, both outside RULING-240's two named call sites — recorded
in the ledger, not fixed, per Chesterton's fence and this stream's own established
ESCALATE discipline for exactly this situation (matching SOW-6's own treatment of BUG D
itself):
1. `_resolve_file_details` line 219 (`mime_type = standalone.get_mime_type(path_obj) or
   default`): `get_mime_type` returns a `DataResult`, truthy and never unwrapped — a real
   call silently corrupts `upload_file`'s metadata payload with a `DataResult` repr instead
   of a mime-type string.
2. `download_file` line 393 (`standalone.join_path(download_path).parent`): `join_path`
   returns a `DataResult`, which has no `.parent` attribute — a real, non-mocked
   `download_file` call crashes past the point `_resolve_download_path` succeeds.

Neither is one of RULING-240's two named sites; neither touched. If a future round wants
these fixed, they need their own ruling, matching the family's own established pattern.

## 6 — gates, verified after the ruling fix

`make lint` → `All checks passed!` (after fixing one self-introduced `E501`). `make
test-fast` → `1513 passed, 4 skipped, 0 failed` (1507 + 6 new, byte-accounted; the one
pre-existing `RuntimeWarning` unrelated, present identically). `make test` → `1513 passed,
4 skipped`, **80.92% → 81.37%** (10150→10152 stmts — confirmed via `git fetch origin main`
plus a `merge-base` check at round close that `origin/main` did **not** move this session,
so this delta is real work, not denominator drift; 1937→1891 missed), still correctly
`FAIL`s at 90%. `git diff origin/main -- Makefile pyproject.toml quack-core/Makefile
quack-core/pyproject.toml` empty. Committed as `30967451`, pushed per RULING-007 standing
clearance.

## 7 — coverage increment: `llms/service/__init__.py`, 52% to 99%

Fresh recon (per the spawn's instruction to re-verify, not trust the pointer blindly)
confirmed the file still at 52%/91-missed, matching SOW-6's own account exactly.

Reading the file in full before writing any test surfaced a real structural fact: **the
`LLMIntegration` class defined directly in `service/__init__.py` is a standalone,
byte-similar-but-independent duplicate** of a *different*, better-tested `LLMIntegration`
class in `service/integration.py` (which delegates to `initialization.py`/`operations.py`/
`dependencies.py`, already near-100% covered via `test_integration.py`,
`test_initialization.py`, `test_operations.py`, `test_dependencies.py`). No re-export
exists between them — `service/__init__.py`'s own `from`/`import` lines were grepped
directly and confirmed to define both `LLMIntegration` and `check_llm_dependencies`
locally, from scratch. Critically, **the public import path everyone else actually uses**
(`from quack_core.integrations.llms.service import LLMIntegration`, used by
`quack_core/integrations/llms/__init__.py:75` and
`quack_core/prompt/_internal/enhancer.py:28`) **resolves to the undertested duplicate**,
not the well-tested composed version — meaning the coverage gap was on genuinely live,
publicly-reachable code, not dead weight. Recorded as a structural finding (ledger, above)
rather than acted on — resolving the duplication is a design decision outside this stream's
coverage charter.

Added `test_init_module.py` (35 tests) targeting the local class and function directly.
One test required real investigation rather than a guess: a `"fallback": None` config key
is valid per `LLMConfig`'s own pydantic field type (`FallbackConfig | None`), so
`_extract_config`'s validation passes cleanly — but `initialize()`'s own separate `if
"fallback" in llm_config:` check only tests key *presence*, not truthiness, then tries
`FallbackConfig(**None)`, which raises `TypeError` (confirmed live before writing the
test), caught by the existing broad `except Exception`. This is the one real, reachable way
to exercise that except branch, since I first confirmed (also live) that any dict shape
which would fail `FallbackConfig(**...)` directly also fails `LLMConfig`'s own nested
`fallback` validation first — making the more obvious-looking "malformed fallback dict"
case actually unreachable via this path.

`_initialize_with_fallback` was essentially fully uncovered before this round (per the
missed-lines list, `323-421` — nearly the entire method). Covered it using the `mock`
provider (zero external deps) plus real `openai`/`anthropic` provider *names* for the
provider-specific-args branches, after confirming live that `FallbackLLMClient.__init__`
does not eagerly construct SDK clients — only stores config/maps, with real client
construction lazy via `_get_client_for_provider` — so no real network or SDK call is made,
staying inside RULING-235's boundary discipline.

Final: **190 stmts, 91→2 missed, 52%→99%**. The 2 remaining lines are the `requests`-
package-`ImportError` branch (`except ImportError: pass` at line 56-58), judged too
low-value to fake-uninstall a real dependency for.

## 8 — gates, verified after the coverage increment

`make lint` → `All checks passed!` (after removing two unused imports and fixing one
`E501` in the new file). `make test-fast` → `1548 passed, 4 skipped, 0 failed` (1513 + 35
new, byte-accounted). `make test` → `1548 passed, 4 skipped`, **81.37% → 82.25%** (10152
stmts, 1891→1802 missed, 89 statements gained), still correctly `FAIL`s at 90%. `git diff
origin/main -- Makefile pyproject.toml` empty. Committed as `3317c900`, pushed per
RULING-007.

## 9 — sibling drift, checked before filing

`git fetch origin main` at round close: `origin/main` still at `848c3e32`, byte-identical
to what Boot Block 1 observed at session start — no sibling merge landed during this
session, so both coverage deltas this round are attributable purely to this stream's own
work, not denominator movement. `git merge-base --is-ancestor HEAD origin/main` confirms
this stream's branch (now at `3317c900`) remains correctly unmerged.

## 10 — `abweichung: none`

Followed the spawn's own instruction exactly: (1) land RULING-240's fix first, both named
sites, real-service tests, full `make test-fast` confirmation — done, with one dependent
bug caught and fixed in the same edit (matching round 5's own precedent for exactly this
situation: fixing the bug's own real contract, not a new escalation-worthy defect), and two
further out-of-scope bugs found and recorded rather than fixed; (2) continue coverage work
per SOW-6's own resume pointer (`llms/service/__init__.py`) — done, 52%→99%, plus one real,
live-traced defect-adjacent branch and a structural duplication finding recorded along the
way.

## 11 — clean stop, not a blockage; next unfenced target named

Both priority items (the ruling fix, the coverage resume pointer) are landed and verified.
Fresh full-tree recon at round close (`pytest quack-core/tests/ --cov=quack_core
--cov-report=term-missing`, sorted by missed-statement count) confirms
`google/drive/service.py` is once again the single largest missed-statement file (88
missed, 73%) — unblocked now that RULING-240's fix landed, and the clear next-unfenced
target. **Deliberately not started this round**: the gap spans roughly ten distinct methods
and their branches (multiple `initialize()` except clauses, `download_file`'s
API/download/write-error branches, `list_files`, `create_folder`,
`set_file_permissions`, `get_sharing_link`, `delete_file`, `get_file_info`, `upload_file`'s
error branches) — a full pass is a large, multi-method increment that deserves a
from-scratch round rather than a rushed tail after two already-landed, fully-verified
increments this session, matching this stream's own established discipline for exactly
this judgment call (SOW-5 §8, SOW-6 §11). Runner-up targets if `drive/service.py` proves
awkward, all confirmed present in the same scan, none investigated further:
`google/mail/operations/email.py` (66 missed, 59%), `pandoc/converter.py` (65 missed, 63%),
`prompt/strategies/core.py` (64 missed, 48%).

## 12 — channel audit

All decisions this session (the fix shape for both RULING-240 sites, the third dependent
bug caught mid-fix, the two out-of-scope findings recorded rather than fixed, the two
self-corrected test assumptions, the structural duplicate-class finding in
`llms/service`, the round-close scope pause and next-target naming) are filed in this SOW;
nothing decided in chat prose that isn't recorded here.
