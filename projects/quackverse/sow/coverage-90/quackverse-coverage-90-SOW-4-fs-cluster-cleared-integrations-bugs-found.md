---
sow: quackverse-coverage-90
project: quackverse
rev: 3
n: 4
schema_rev: 17
incarnation: quackverse-coverage-90-session-3
created: 2026-08-16
updated: 2026-08-16
supersedes: 3
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "ruling: 234"
resolved_by: "ruling: 235"
done_when: |
  cd <work_worktree> && make test 2>&1 | tail -5 | grep -q "passed" && ! (make test 2>&1 |
    grep -q "FAIL Required test coverage") && echo "DONE_WHEN: PASS (make test green,
    coverage >= 90 as read from Makefile at execution time, make lint and make test-fast
    unregressed)"
restaufwand: |
  ~2035 missed statements remain out of 10148 total (79.95% measured this session, up
  from 78.40% at round 2's close). core/fs cluster is now judged substantially cleared
  (91% overall, remaining misses are defensive OS-error branches unreachable without
  faking the OS layer, same standard round 2 established). integrations/ is the
  dominant remaining cluster at 78%: google/drive/service.py (134 missed stmts),
  llms/service/__init__.py (91 missed), github/operations/pull_requests.py (61 missed),
  google/mail/service.py (68 missed, but see the RULING-REQUESTED below -- this file
  shares BUG B), google/mail/operations/email.py (66 missed), pandoc/converter.py
  (65 missed), google/auth.py (38 missed), integrations/loader.py (58 missed, 15pct)
  are the next-largest single-file targets, roughly in that order of opportunity.
  ~1173 statements needed net to reach 90% from here (denominator moves as main moves --
  reported, not promised; origin/main confirmed unchanged at 98f50ed5 throughout this
  session).
abweichung: none
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/coverage-90
branch: quackverse-coverage-90/main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 980c1602
ledger:
  - claim: fresh-worktree-reverified-no-drift
    state: SHIPPED
    commit: 980c1602
    check: "cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/coverage-90 && git status --short -> clean; git fetch origin main then git rev-parse origin/main -> 98f50ed5, byte-identical to round 2's base, zero sibling-stream drift this session; make lint -> All checks passed BEFORE any new work; make test-fast -> 1389 passed / 4 skipped / 0 failed BEFORE any new work, byte-matching round 2's closing numbers exactly"
    gate: "make lint && make test-fast"
  - claim: core-fs-service-mixin-cluster-real-tests
    state: SHIPPED
    commit: 3e306c58
    check: "pytest quack-core/tests/test_fs/test_service_mixins_cluster.py -v --cov=quack_core.core.fs.service.directory_operations --cov=quack_core.core.fs.service.structured_data --cov=quack_core.core.fs.service.path_validation --cov=quack_core.core.fs.service.path_operations --cov=quack_core.core.fs.service.full_class --cov=quack_core.core.fs.plugin --cov=quack_core.core.fs.utils --cov-report=term-missing -> 76 passed, cluster 71-81pct before to 90-100pct after (plugin.py/full_class.py/utils/__init__.py all 100%, directory_operations.py 95%, path_operations.py 98%, path_validation.py 91%, structured_data.py 92%); every test drives a real FileSystemService(base_dir=temp_dir) against a real pytest temp_dir fixture and a real filesystem, zero mocks of the code under test; includes real sandbox-escape (../../../etc/passwd) and bad-type except-branch coverage -- security-relevant error paths, not gamed; 4 corrected-guess failures on first run (macOS /private/var symlink resolution matching round 2's own precedent, two 'not a dict' vs 'not a dictionary' real-message mismatches, and is_file() on a missing path actually returning ok=True value=False rather than my assumed ok=False) all corrected to match real behavior, not softened to force a pass; core/fs cluster overall now 91pct (1513 stmts, 130 missed), remaining misses are NotImplementedError mixin-contract stubs (never reached through the real composed FileSystemService) and OS-error except-branches (PermissionError/OSError rewraps in _internal/safe_ops.py etc) unreachable without faking the OS layer -- same standard round 2 established for utility_operations.py, left uncovered not pragma'd"
    gate: "make lint && make test-fast"
  - claim: github-auth-provider-real-tests-ruling-235
    state: SHIPPED
    commit: 980c1602
    check: "pytest quack-core/tests/test_integrations/github/test_auth_provider.py -v --cov=quack_core.integrations.github.auth --cov-report=term-missing -> 27 passed, github/auth.py 26pct to 84pct (96 stmts, 15 miss); PER RULING-235 s1.4, THE MOCKED BOUNDARY NAMED: GitHubAuthProvider's own designed-in http_client injection point (its docstring: 'injectable for testing') -- a FakeHTTPClient implementing the provider's _HTTPClient protocol (.get() returning a fake requests.Response-shaped FakeResponse), standing in for requests/requests.Session. CONFIRMED BY READING THE TEST, not assumed: every test constructs a REAL GitHubAuthProvider and calls its REAL authenticate()/refresh_credentials()/get_credentials()/save_credentials()/_load_credentials()/_save_token_data() methods; none of GitHubAuthProvider's own methods are mocked, patched, or stubbed anywhere in the file; the real code path from the test's call site down to (but not across) the FakeHTTPClient.get() boundary runs uninstrumented, confirmed by call-count and call-argument assertions on the fake (fake_client.calls) proving the real code actually invoked the boundary with the real Authorization header shape, not merely that a mock was configured"
    gate: "make lint && make test-fast"
  - claim: two-production-bugs-discovered-and-recorded
    state: FINDING
    commit: 980c1602
    check: "live python3 execution, this session, both reproduced independently of any test file: (1) BUG A -- GitHubAuthProvider(credentials_file=<any-path-outside-FileSystemService-singleton-base_dir>) crashes at __init__ with an unhandled ValueError from integrations/core/base.py::BaseAuthProvider._resolve_path() (lines 49-60): standalone.resolve_path() returns an ok=False PathResult on sandbox-escape rather than raising, and _resolve_path passes that failed Result straight into coerce_path_str, which fails fast by design (core/fs/normalize.py:36-37, correct behavior there) -- the except-Exception fallback at _resolve_path's own line 59-60 repeats the identical mistake with standalone.normalize_path, so the second attempt also raises, uncaught, out of __init__. Confirmed this also crashes GoogleAuthProvider (same BaseAuthProvider base). Confirmed via python3 -c reproduction pasted into the SOW body s3, not merely asserted. (2) BUG B -- github/auth.py:12 imports `from quack_core.core.fs import service as fs` then calls fs.get_file_info/fs.read_json/fs.write_json, but core/fs/service/__init__.py's public API is deliberately restricted to FileSystemService/create_service/get_service only (own __getattr__ raises AttributeError for anything else); those functions live in core/fs/service/standalone, not service/__init__ -- confirmed via hasattr() checks, all False. Same bug independently confirmed in google/mail/service.py:197 (fs.create_directory()). Contrast: integrations/pandoc/*.py correctly imports `from quack_core.core.fs.service import standalone as fs`. Both bugs pinned as real failing-red canaries in test_auth_provider.py (test names ending _hits_bug_a/_hits_bug_b) rather than routed around or hidden -- 8 of the 27 tests in that file assert the REAL current AttributeError/ValueError outcome, not a fictional working one, per CLAUDE.md's own discipline of asserting real behavior over a softened guess"
    gate: "none -- FINDING per sow-authoring-SKILL.md, a verified observation not a landed change; the observation IS the ledger's proof, reproduced live this session and cited by file:line above"
  - claim: gates-unregressed-end-to-end-this-session
    state: SHIPPED
    commit: 980c1602
    check: "make lint -> All checks passed (0 errors) after both increments, re-verified fresh at session close; make test-fast -> 1492 passed (1389+76+27) / 4 skipped / 0 failed, zero regressions across the whole session; make test (full coverage gate) -> 1492 passed / 4 skipped / 0 failed, TOTAL coverage 78.40% -> 79.95% (10148 stmts, 2192 -> 2035 missed, net 157 statements covered this session), still correctly FAILs at the unmodified 90% threshold as expected mid-stream -- COVERAGE_THRESHOLD (90, Makefile:47), --cov target scope, and pragma exclusions were never touched, confirmed via git diff origin/main -- Makefile pyproject.toml returning empty"
    gate: "make lint && make test-fast && make test"
genre: sow
---

# SOW-4 — quackverse-coverage-90: round 3, core/fs cluster cleared (91pct), first integrations/ increment ships citing RULING-235, two production bugs found and escalated

**Created:** 2026-08-16 · **Status:** RULING-REQUESTED · **Lifecycle:** ESCALATION

## 0 — orientation echo

**Stream:** `quackverse-coverage-90` · **SOW:** this file, rev 3 (supersedes rev 2 / SOW-3)
· **DoD:** `make test` passes with `--cov-fail-under=90` unmodified, `make lint` and
`make test-fast` unregressed throughout, every new test proving real production
behavior (not presence, not a mock standing in for the implementation), and per
RULING-235, `integrations/` tests name the mocked external boundary and confirm the
real `quack_core` code path ran.

## 1 — boot and RULING-235 read, fresh re-verification

Fresh session, no memory of round 2. Ran Boot Block 1 from the shared `quackverse`
checkout: `main @ 98f50ed5`, clean. `zeo --inbox quackverse-coverage-90` (via the org
boot doc's mandated first act) reported 0/0/0/0 open/answered/resolved, but the spawn
message named RULING-235 explicitly as answering round 2's own flagged question — read
in full from disk directly (`ruling/RULING-235-*.md`), confirmed genuinely landed
(`status: ACTIVE`, dated 2026-08-16, `requested_by: quackverse-coverage-90#3`). The
inbox tool's 0-count for a ruling that plainly exists on disk and names this stream in
its own `binds:`/`conformance:` fields is a tool-vs-ground mismatch worth naming
forward (not this stream's to fix — `zeo`/`sow-lint` is a shared instrument), and
doctrine is explicit that the tool navigates, the bytes are evidence — walked the chain
per that rule rather than trusting the inbox's silence.

Re-verified the worktree fresh: `cd .claude/worktrees/coverage-90 && git status --short`
clean; `git fetch origin main` then `git rev-parse origin/main` = `98f50ed5`, **zero
sibling-stream drift** since round 2's close. `make lint` -> `All checks passed!`;
`make test-fast` -> `1389 passed, 4 skipped, 0 failed`, byte-identical to SOW-3's
closing numbers.

## 2 — RULING-235, read in full, applied

The ruling's line: **mock the BOUNDARY (external SDK/network entry point), never the
CODE UNDER TEST.** Legitimate: replacing `requests`/an SDK client's network method with
a controlled fixture; the `quack_core` code receiving that response runs for real.
Illegitimate: mocking or stubbing the `quack_core` function/method the test's own claim
covers. Every `check:` in this SOW's ledger for an `integrations/` claim names the
mocked boundary per s1.4's binding requirement.

## 3 — core/fs cluster: judged substantially cleared, 91pct

Followed SOW-3 s6's own first resume act: fresh per-file recon of
`core/fs/_ops/*` and `core/fs/service/{path,directory,file,structured_data}_operations.py`
before picking a target, rather than trusting SOW-3's now-stale clustering guess.

Real number, read fresh: `pytest --cov=quack_core.core.fs --cov-report=term-missing`
showed the **whole `core/fs` cluster already at 85%** before this session's work (not
the 23-57% SOW-2/3's per-file guesses implied for individual files) — round 1/2's five
increments had already lifted the shared layers. The genuine remaining gap concentrated
in seven files: `path_validation.py` (47%), `_internal/safe_ops.py` (69%),
`_internal/path_ops.py` (71%), `_internal/checksums.py` (76%), `directory_operations.py`
(79%), `structured_data.py` (81%), `full_class.py` (84%), plus two 0%-covered leaf
modules (`plugin.py`, `utils/__init__.py`).

Wrote `quack-core/tests/test_fs/test_service_mixins_cluster.py`: 76 tests covering
`DirectoryOperationsMixin`, `StructuredDataMixin`, `PathValidationMixin`,
`PathOperationsMixin`, `FileSystemService`'s own alias methods (`exists`, `resolve`,
`ensure_dir`, `list_dir`, `is_file`, `is_dir`, `stat`, `hash_file`, `mime_type`),
`fs/plugin.py` (`QuackFSPlugin`/`create_plugin`), and the deprecated `fs/utils`
re-export shim. Every test drives a **real** `FileSystemService(base_dir=temp_dir)`
against a real pytest `temp_dir` fixture and a real filesystem — same discipline as
round 1/2. Deliberately included real sandbox-escape tests (`../../../etc/passwd`
against the service's own base-dir sandboxing) to exercise the `except Exception`
branches that guard against path traversal — these are genuinely reachable,
security-relevant error paths, not defensive dead code, and pushed several files from
~75-90% to 95-100%.

**Corrected-guess discipline, four incidents:** (1) macOS `/var`→`/private/var` symlink
resolution on `ensure_directory`'s returned path — identical root cause to round 2's
`test_service.py::test_initialize` finding, now hit a second time independently; (2)/(3)
`read_yaml`/`read_json`'s real non-dict-content error message is `"...is not a dict:
<class 'list'>"`, not my first-draft guess `"not a dictionary"` — traced to the real
raise site in `_ops/serialization_ops.py:28,44`, confirming this is a message that
originates in the `_ops` layer, not `service/structured_data.py`'s own (dead-code,
confirmed by reading both layers) defensive re-check; (4) `is_file()` on a missing path
returns `ok=True, value=False` (the operation itself succeeds; it just reports false),
not `ok=False` as I'd assumed — corrected against the real `BoolResult` the first
failing run printed.

**Genuine dead code found and left alone, not gamed:** `structured_data.py`'s own
`if not isinstance(data, dict):` branch (lines 30-38 in `read_yaml`, mirrored in
`read_json`) is unreachable — `_ops/serialization_ops.py._read_yaml`/`_read_json`
already raise `ValueError` before ever returning a non-dict, so the service layer's own
defensive re-check can never fire through the real call chain. Confirmed by reading
both layers, not assumed. Left uncovered, no pragma added, recorded here per the same
standard round 2 set.

**Cluster verdict:** `core/fs` now measures 91% overall (1513 stmts, 130 missed). The
remaining 130 statements are `NotImplementedError` mixin-contract stubs (type-checker
placeholders that `_BaseFileSystemService` always overrides in the real composed class
— confirmed unreachable by construction, not merely untested) and OS-error
except-branches (`PermissionError`/`OSError` rewraps in `_internal/safe_ops.py`,
`_internal/checksums.py`, etc.) that cannot fire without faking the OS layer — the exact
same category round 1/2 established for `utility_operations.py`. Judged this tier
**substantially exhausted for reachable coverage**, per SOW-3 s6's own instruction
("once core/fs is exhausted or judged not worth further isolated-tier effort, the
integrations/ clusters become unavoidable") — moved to `integrations/`.

## 4 — first `integrations/` increment: `GitHubAuthProvider`, citing RULING-235

Recon: `pytest --cov=quack_core.integrations --cov-report=term-missing` gave the real
per-file picture (5308 stmts, 1182 missed, 78%). Picked `github/auth.py` (26%, 96
stmts) as the first target — small, self-contained, and its constructor already
declares an explicit `http_client: _HTTPClient | None = None` injection point with the
docstring "injectable for testing," i.e. the module's own author already designed the
sanctioned boundary-mock seam RULING-235 describes.

Wrote `quack-core/tests/test_integrations/github/test_auth_provider.py`: 27 tests. The
mocked boundary is `GitHubAuthProvider`'s own `_HTTPClient` protocol — a
`FakeHTTPClient` implementing `.get()` and returning a `FakeResponse` (a
`requests.Response`-shaped fake carrying `status_code`/`json()`/`raise_for_status()`),
never `requests` itself directly, but the same act: the network-facing entry point is
faked, the `quack_core` code that receives its response (token extraction, error-code
branching on 401/403/other, `AuthResult` construction) runs for real. Confirmed by
asserting on `fake_client.calls` (URL, headers) that the real code actually invoked the
boundary with the real request shape — proving invocation, not just configuration.
`github/auth.py` moved from 26% to 84% coverage (96 stmts, 15 miss).

## 5 — two production bugs discovered while writing the tests, neither fixed, both escalated

Writing tests for `_load_credentials()`/`_save_token_data()`/credentials-file
round-tripping surfaced two real, independent, pre-existing bugs — not introduced by
this session, confirmed by direct `python3 -c` reproduction outside any test file
before I wrote a single assertion against them:

**BUG A** — `integrations/core/base.py::BaseAuthProvider._resolve_path()` (lines
49-60) crashes with an unhandled `ValueError` for ANY `credentials_file` path outside
the `FileSystemService` singleton's `base_dir` (== the process's CWD at import time).
`standalone.resolve_path()` returns an `ok=False` `PathResult` on sandbox-escape rather
than raising — correct, expected behavior for that function — but `_resolve_path`
passes that failed Result straight into `coerce_path_str`, which fails fast on a failed
Result **by design** (`core/fs/normalize.py:36-37` — that function is correct; its
caller here is not). The `except Exception` fallback at `_resolve_path`'s own lines
59-60 repeats the identical mistake with `standalone.normalize_path`, so the second
attempt raises too, uncaught, out of `__init__`. Reproduced live:

```
$ python3 -c "
from quack_core.integrations.github.auth import GitHubAuthProvider
GitHubAuthProvider(credentials_file='/var/folders/.../c.json', http_client=FakeClient())
"
ValueError: Cannot extract path from failed Result object: ok=False path=None
message='Failed to normalize path' error="Path '...' is outside base directory
'.../coverage-90' (allow_absolute=False)" ...
```

Confirmed this is not `GitHubAuthProvider`-specific — `GoogleAuthProvider` (same
`BaseAuthProvider` base class) crashes identically for the same reason. This affects
**every** `BaseAuthProvider` subclass, for the overwhelmingly common real-world case of
a credentials file living outside `quack_core`'s own source checkout. The existing test
suite never caught it because `github/test_integration.py`'s one test that would
exercise the real construction path is `SKIPPED`, and every other existing test either
mocks `_verify_client_secrets_file`/`_initialize_config` or passes a path that happens
to stay inside CWD.

**BUG B** — `github/auth.py:12` imports `from quack_core.core.fs import service as fs`
then calls `fs.get_file_info(...)`, `fs.read_json(...)`, `fs.write_json(...)`. But
`core/fs/service/__init__.py`'s public API is **deliberately** restricted to
`FileSystemService`/`create_service`/`get_service` only — its own `__getattr__` raises
`AttributeError` for anything else, by design (the module docstring: "PUBLIC EXPORTS:
... INTERNAL (not exported)"). The module-level convenience functions
(`get_file_info`, `read_json`, `write_json`, etc.) live in `core/fs/service/standalone`,
not `service/__init__`. Confirmed via direct `hasattr()` checks (all `False`). Contrast:
`integrations/pandoc/*.py` correctly imports
`from quack_core.core.fs.service import standalone as fs`. This means
`GitHubAuthProvider._load_credentials()` and `_save_token_data()` are **broken in
production today** — calling either with a real `credentials_file` raises
`AttributeError`, not the documented behavior. Same bug, independently confirmed a
second time: `google/mail/service.py:197` calls `fs.create_directory()` through the
identical broken import.

**What I did, and did not do:** per CLAUDE.md §7's repair taxonomy (a missing/broken
prerequisite crossing scope is textbook ESCALATE, never a self-authorized fix) and
RULING-236's own precedent (a stream that found a live bug stopped, reported, and let
Master decide the fix's disposition rather than silently patching), I did **not** touch
`integrations/core/base.py` or either broken `fs` import. Instead: 8 of the 27 tests in
`test_auth_provider.py` assert the **real current** `AttributeError`/crash behavior
(named `*_hits_bug_a`/`*_hits_bug_b`) rather than a fictional working outcome — pinning
both bugs with real failing-red canaries a future fix must turn green, rather than
hiding them behind a mock that would have made the tests pass while the bugs stayed
live. Every other `GitHubAuthProvider` method not touching the broken `fs.*` chain is
tested against real, correct behavior. A relative-path fixture
(`github_creds_relpath`, path inside the worktree CWD) routes around BUG A specifically
so the tests can still reach and pin BUG B, rather than being blocked entirely by the
first bug.

**Why this is a RULING-REQUESTED and not a HELD-pending-later-round:** BUG A's blast
radius is a base class (`BaseAuthProvider`) shared by at minimum `GitHubAuthProvider`
and `GoogleAuthProvider`, and BUG B recurs independently in a second file
(`google/mail/service.py`) — this is bigger and more cross-cutting than RULING-236's
single-call-site precedent, so I am naming the fork explicitly rather than assuming the
same "fix it in the finding stream's own chain" disposition automatically applies. My
lean: BUG A's fix belongs in `integrations/core/base.py::_resolve_path` (check `.ok`
before calling `coerce_path_str`, or catch `ValueError` specifically and fall through to
a genuinely different final fallback) and is small, mechanical, and behavior-improving
(no more accepting a sandbox-escaping path is silently the alternative — it currently
crashes either way, just uninformatively); BUG B's fix is a one-line import change per
file (`from quack_core.core.fs.service import standalone as fs`), matching the pattern
`pandoc/*.py` already uses correctly. Both feel small enough to land inside this
stream's own chain if Master authorizes it (same shape as RULING-236), but I am not
self-authorizing — this ruling-request asks explicitly: (1) confirm the diagnosis, (2)
decide whether the fix lands in `quackverse-coverage-90`'s chain, a dedicated bugfix
stream, or is deferred, and (3) if authorized here, whether a behavioral before/after
test is required per RULING-236 s2's own precedent (my lean: yes, same discipline).

## 6 — unfenced work continues; this is not a halt

Per BOOT-SUBAGENT.md §5, this open question fences ONE direction only (touching
`integrations/core/base.py` or the two broken `fs` imports) — it does not halt the
stream. This session's next act, un-fenced by the open request, is continuing
`integrations/` coverage on files that do NOT touch the broken `fs` import pattern:
`google/drive/service.py` (134 missed stmts, the single largest opportunity, uses the
already-established `MockDriveService`/`MockDriveFilesResource` protocol-mock pattern
in `tests/test_integrations/google/drive/mocks/`), `llms/service/__init__.py` (91
missed), or `github/operations/pull_requests.py` (61 missed) are the next-largest
targets and none of the three imports the broken `fs` pattern (confirmed via grep this
session, s`restaufwand`).

## 7 — gates, verified fresh after every increment and again at session close

`make lint`: `All checks passed!` after both increments, re-verified at close.
`make test-fast`: `1492 passed, 4 skipped, 0 failed` (1389 baseline + 76 + 27 = 1492,
exact arithmetic match, zero regressions). `make test` (the real gate): `1492 passed,
4 skipped, 0 failed`, **TOTAL coverage 78.40% -> 79.95%** (10148 stmts, 2192 -> 2035
missed, net 157 statements covered this session), still correctly `FAIL`s at the
unmodified 90% threshold as expected. `git diff origin/main -- Makefile pyproject.toml`
returned empty — `COVERAGE_THRESHOLD` (90, `Makefile:47`), `--cov` scope, and pragma
exclusions untouched.

Committed in 2 separate commits on `quackverse-coverage-90/main`: `3e306c58` (core/fs
mixin cluster), `980c1602` (GitHubAuthProvider + bug findings). Both pushed to `origin`
per RULING-007 standing clearance; same "This repository moved" redirect notice prior
rounds observed (harmless, push succeeded, `origin` still resolves to
`sovereignagents/quackverse` — flagged again, still outside this stream's charter).

## 8 — `abweichung: none`

This session followed SOW-3 s6's own `next_three_acts` exactly: (1) fresh per-file
recon of `core/fs` sub-clusters before picking a target — done, revealed the cluster
was already at 85% and the small remaining gap was cleared to 91%; (2) once `core/fs`
was judged exhausted, moved into `integrations/` per RULING-235 — done, first increment
shipped citing the ruling explicitly; (3) re-verified `origin/main` drift at session
start — done, confirmed `98f50ed5` unchanged. No divergence from the named plan. The
two production-bug findings were not anticipated by SOW-3's plan but are handled
exactly per standing doctrine (stop, record, escalate, keep working elsewhere) rather
than as a plan change — `abweichung: none` is accurate.

## 9 — ruling request, stated plainly

**The fork:** two real, confirmed, cross-cutting production bugs in `quack_core`
(`integrations/core/base.py::BaseAuthProvider._resolve_path` crashing on any
out-of-sandbox `credentials_file`, shared by every `BaseAuthProvider` subclass; and a
wrong `fs` import in `github/auth.py` + `google/mail/service.py` breaking
credentials-file I/O in production) were found while writing coverage tests, are
outside this stream's charter to fix unilaterally (RULING-234 binds this stream to
coverage, not general bugfixing; RULING-236's own precedent required a ruling even for
a single-call-site fix), and block further real coverage gain on the affected code
paths (`_load_credentials`, `_save_token_data`, and any `BaseAuthProvider` subclass
construction with a real-world credentials path) until resolved one way or another.

**My lean:** authorize a small fix in this stream's own chain, mirroring RULING-236 —
(1) `_resolve_path` checks `result.ok` before unwrapping, with a real fallback that
doesn't repeat the same mistake; (2) both broken `fs` imports become
`from quack_core.core.fs.service import standalone as fs`, matching `pandoc/*.py`'s
already-correct pattern; (3) behavioral before/after tests replace the `*_hits_bug_*`
canaries with real-success assertions once fixed, per RULING-236 s2's own precedent.

**What I need ruled:** confirm the diagnosis (or correct it), decide fix disposition
(this chain / a dedicated stream / deferred), and if authorized here, confirm the
before/after-test requirement.

## 10 — channel audit

All decisions, the corrected-guess incidents, the dead-code finding, both bug findings
with live reproduction, and the ruling-request are filed in this SOW; nothing decided
in chat prose that isn't recorded here.
