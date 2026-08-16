---
sow: quackverse-coverage-90
project: quackverse
rev: 5
n: 6
schema_rev: 17
incarnation: quackverse-coverage-90-session-5
created: 2026-08-16
updated: 2026-08-16
supersedes: 5
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "ruling: 238"
resolved_by: "ruling: 240"
done_when: |
  cd <work_worktree> && make test 2>&1 | tail -5 | grep -q "passed" && ! (make test 2>&1 |
    grep -q "FAIL Required test coverage") && echo "DONE_WHEN: PASS (make test green,
    coverage >= 90 as read from Makefile at execution time, make lint and make test-fast
    unregressed)"
restaufwand: |
  RULING-238's fix is shipped and verified (BUG C, google/mail/service.py:194); coverage
  work continued with a full clean increment on github/operations/pull_requests.py (54%
  to 100%, 61 stmts gained). Coverage now 80.92% (up from 80.17% at round 4's close),
  ~1937 missed of 10150 total, ~1078 net needed to reach 90% (denominator moves as main
  moves, reported not promised). NEW: BUG D found and escalated fresh this round --
  google/drive/service.py:197,256 (cited by RULING-238 itself as "proven precedent" for
  BUG C's fix) has the SAME AttributeError bug -- confirmed live. Not fixed (outside this
  round's authorization -- RULING-238 named drive/service.py as precedent, not as a site
  needing work; RULING-238 s2 explicitly does not authorize any other production-code fix
  found during coverage work without its own ruling). llms/service/__init__.py (91
  missed, 530-line file, already has a substantial existing test suite across
  service/test_operations.py, service/test_initialization.py, service/test_integration.py)
  remains the next-largest clean opportunity and the un-fenced next act -- re-verified
  current this session; deliberately not started this round given context budget already
  spent on the ruling fix plus one full investigation, matching this stream's own
  standing discipline against rushing a large increment in a degraded-context tail (SOW-5
  s8's own precedent for this exact judgment call).
abweichung: none
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/coverage-90
branch: quackverse-coverage-90/main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 1bf1fd4c
ledger:
  - claim: ruling-238-bug-c-fixed-pathservice-instance-plus-pathresult-unwrap
    state: SHIPPED
    commit: 43903fd2
    check: "live python3 reproduction before AND after the fix, this session: BEFORE --
      google/mail/service.py:194's paths.resolve_project_path(self.storage_path) raised
      AttributeError (paths is the raw core.paths.service module, confirmed via
      hasattr/dir()), caught by _initialize_config's broad except Exception, returning
      None. AFTER -- GoogleMailService(...)._initialize_config() returns the real
      populated config dict (not None) for both an in-sandbox relative storage path
      (full success: resolved path, directory created via fs.create_directory, verified
      os.path.isdir True) and an out-of-sandbox absolute path (correctly still refused by
      core/fs's allow_absolute=False sandbox invariant -- separate, already-correct
      behavior per core/fs/SERVICE-CONTRACT.md s4, not part of this bug). SECOND,
      DEPENDENT bug found and fixed in the same edit: the pre-fix code also did
      str(storage_path_obj) directly on resolve_project_path's return value, but that
      method returns a PathResult pydantic model (core/paths/api/public/results.py:15),
      not a path string -- confirmed live: str(PathResult(success=True, path='/tmp/foo'))
      produces \"success=True path='/tmp/foo' error=None\", not the path. Fixed by
      instantiating PathService() (matching google/config.py:330-342's own precedent) and
      explicitly checking .success / reading .path, raising QuackIntegrationError on
      failure consistent with _initialize_config's existing control flow. Proof per
      RULING-238 s1(2): pytest
      quack-core/tests/test_integrations/google/mail/test_mail_service.py::TestInitializeConfigRealPathHitsBugC::test_initialize_config_real_storage_path_hits_bug_c
      -- the pre-existing red canary, name kept per append-don't-revert, body rewritten
      to assert REAL SUCCESS (result is not None, resolved storage_path equals the real
      path string -- not a PathResult repr, not the unresolved input -- and the directory
      actually exists on disk), not merely absence of exception. Idempotent test,
      self-cleaning via try/finally, verified by running it twice back to back with no
      leaked directory."
    gate: "make lint && make test-fast"
  - claim: gates-unregressed-after-bug-c-fix
    state: SHIPPED
    commit: 43903fd2
    check: "make lint -> All checks passed! (0 errors). make test-fast -> 1494 passed, 4
      skipped, 0 failed, byte-identical to SOW-5's own pre-fix baseline (confirmed via git
      stash / re-run: the one pre-existing RuntimeWarning in test_http_adapter.py is
      present identically before and after this round's changes, unrelated). make test
      (coverage gate) -> 1494 passed, 4 skipped, TOTAL coverage 80.17% -> 80.32%
      (10146->10150 stmts as origin/main moved further under this session, 2012->1998
      missed), still correctly FAILs at the unmodified 90% threshold. git diff origin/main
      -- Makefile pyproject.toml empty both before and after."
    gate: "make lint && make test-fast && make test"
  - claim: pull-requests-py-54pct-to-100pct
    state: SHIPPED
    commit: 1bf1fd4c
    check: "uv run pytest quack-core/tests/test_integrations/github/ --cov=quack_core.integrations.github --cov-report=term-missing -> quack_core/integrations/github/operations/pull_requests.py 133 stmts, 0 missed, 100% (up from 54% / 61 missed at round 4's close). 13 new test methods added to the file's own pre-existing TestPullRequestOperations class (branch coverage: create_pull_request's no-body-skip and merged-status branches; list_pull_requests' author-filter-skip plus merged/closed/open branches in one three-item fixture; get_pull_request's merged/closed branches via two distinct responses) plus a new TestGetPullRequestsByUser class covering the three previously-zero-coverage functions not even exported from operations/__init__.py (merge_pull_request's True/False merged-flag paths and default-vs-explicit kwargs; add_pull_request_review end to end; get_pull_requests_by_user's open/closed/all state-qualifier branches, both try/except-to-QuackError wrap paths proven with pytest.raises + match, and the per-item try/except skip proven with a real malformed item -- created_at: None -- alongside a well-formed sibling, asserting only the well-formed survives). All new tests mock quack_core.integrations.github.utils.api.make_request, the file's own already-established boundary (matching every pre-existing test in the same class, RULING-235-consistent -- make_request itself is separately, fully covered in test_api.py via real session.request mocking, so this is the external-HTTP boundary at one remove, not the code under test). make lint -> All checks passed (0 errors). make test-fast -> 1507 passed, 4 skipped, 0 failed (1494 + 13, byte-accounted). make test (coverage gate) -> 1507 passed, 4 skipped, TOTAL coverage 80.32% -> 80.92% (1998->1937 missed of 10150 stmts), still correctly FAILs at 90%. Makefile/pyproject.toml diff against origin/main stays empty."
    gate: "make lint && make test-fast && make test"
  - claim: bug-d-new-finding-drive-service-same-resolve-project-path-module-bug
    state: FINDING
    commit: 1bf1fd4c
    check: "live python3 execution this session, discovered while verifying RULING-238's
      own cited precedent (google/drive/service.py:197,256) actually works before
      following its shape. google/drive/service.py:24 imports
      `from quack_core.core.paths import service as paths_service` -- the raw MODULE,
      identical import shape to BUG C's own broken pattern. Lines 197 and 256 (inside
      _resolve_file_details and _resolve_download_path) call
      `paths_service.resolve_project_path(...)` directly on that module. Confirmed live:
      `type(paths_service)` is `<class 'module'>`, `hasattr(paths_service,
      'resolve_project_path')` is False -- every real, non-mocked call raises the same
      AttributeError as BUG C. Confirmed by grep that NO local PathService() instantiation
      exists anywhere in drive/service.py (unlike google/config.py's correct pattern).
      Confirmed by reading every existing test that exercises these two call sites
      (test_drive_service_files.py, operations/test_operations_download.py,
      operations/test_operations_upload.py, test_drive_service_download.py) -- all of them
      patch `...service.paths_service.resolve_project_path` directly as a Mock, which
      masks the real module having no such attribute; none exercise the real unmocked
      call. This means RULING-238's own s0 cited precedent list is not fully proven --
      google/config.py:330-342 IS correct (verified independently this round, real
      PathService() instantiation), but google/drive/service.py:197,256 is NOT, despite
      being named alongside it as an already-correct precedent. Not fixed here: outside
      this round's authorization -- RULING-238 s2 explicitly states it 'does not authorize
      any OTHER production-code fix found during coverage work without its own ruling,'
      and separately names drive/service.py as precedent, not as a site needing work.
      Per CLAUDE.md s7 ESCALATE discipline, recorded and escalated fresh rather than
      fixed inline, matching this stream's own precedent for BUG C itself (SOW-5 s6).
      No new canary added yet -- this was surfaced by direct live reproduction during
      recon for the llms/service/__init__.py target switch, not by writing a coverage
      test against drive/service.py's real code path (that work has not started); a
      canary would be the first act of whichever round is authorized to touch this file,
      alongside coverage authoring for the same 134-missed-statement file (its two
      buggy methods are exactly the coverage gap: lines 194-220 and 235-281 of the 326-stmt
      file)."
    gate: "none -- FINDING per sow-authoring-SKILL.md, a verified observation not a landed
      change; the observation IS the ledger's proof, reproduced live this session and
      cited by file:line above"
genre: sow
---

# SOW-6 — quackverse-coverage-90: RULING-238's fix shipped, pull_requests.py to 100%, a fourth bug (D) found in RULING-238's own cited precedent

**Created:** 2026-08-16 · **Status:** RULING-REQUESTED (BUG D's fix disposition — s5/s7;
per BOOT-SUBAGENT.md §5, this fences ONE direction only and does not halt the stream) ·
**Lifecycle:** ESCALATION

## 0 — orientation echo

**Stream:** `quackverse-coverage-90` · **SOW:** this file, rev 5 (supersedes rev 4 / SOW-5)
· **DoD:** land RULING-238's authorized fix with the pre-existing red canary flipped
green (real success, not just no-exception), confirm full `make test-fast` unregressed,
then continue coverage work per SOW-5's own resume pointer.

## 1 — boot, inbox, ruling read in full

Fresh session, no memory of round 4. Per the spawn's mandated read order: `roles/BOOT-SUBAGENT.md`
and `claude-md/CLAUDE.md` in the org repo, Boot Block 1 verbatim (confirmed: shared
`quackverse` checkout at `main @ 848c3e32`, clean; dedicated worktree at
`.claude/worktrees/coverage-90` on `quackverse-coverage-90/main @ 78fc7837`, clean —
matching SOW-5's own `last_head_work_repo` exactly). `zeo --inbox quackverse-coverage-90`
showed SOW-5 answered by RULING-238. Read RULING-238 in full from disk and SOW-5 in full
from disk (the escalation this ruling answers) before touching any code.

## 2 — BUG C investigation: constructor shape, PathResult contract, verified before writing the fix

Per the ruling's own instruction ("verify the class's actual constructor shape first,
don't assume either pattern fits"), read `GoogleMailService.__init__` in full: no
constructor-injected service dependencies exist (unlike `pandoc/service.py`'s pattern) —
local instantiation matching `google/config.py`'s shape is the only fit.

Read `PathService.resolve_project_path`'s real signature and return type
(`core/paths/service.py:64-77`): it returns a `PathResult` **pydantic model**
(`success`/`path`/`error` fields), not a bare string or `Path`. This exposed a **second,
dependent bug** the ruling's own framing didn't separately name: the pre-fix code's
`self.storage_path = str(storage_path_obj)` was stringifying the *unwrapped-nothing*
return value directly — even after fixing the instance-vs-module call, a naive `str()` on
a `PathResult` produces the pydantic repr (`"success=True path='/tmp/foo' error=None"`),
not the path. Confirmed live before writing any fix code. Fixed both together: instantiate
`PathService()` (matching `google/config.py:330-342`'s own precedent exactly), call the
instance method, explicitly check `.success` and read `.path`, raising
`QuackIntegrationError` on failure (consistent with `_initialize_config`'s existing
control-flow style for other "expected" config failures).

## 3 — BUG C fix verified live, both sandbox cases

Before touching the test file: live-reproduced both the in-sandbox case (relative storage
path — full success: config populated, path resolved, `fs.create_directory` actually
creates the directory, confirmed `os.path.isdir` True) and the out-of-sandbox case
(absolute tmp path — correctly still refused by `core/fs`'s `allow_absolute=False`
sandbox invariant, exactly the same already-correct, separate behavior SOW-5 §4's own
corrected-guess incident documented for a sibling call site). This matters because my
first test draft used `tmp_path` (pytest's standard fixture) and failed on the directory-
creation assertion — not a fix bug, the sandbox correctly refusing an out-of-repo path.
Corrected the test to use an in-sandbox relative path instead of forcing a false pass or
weakening the sandbox check, matching this stream's own standing discipline from SOW-5 §4.

## 4 — canary flipped, real success asserted

`test_initialize_config_real_storage_path_hits_bug_c` (name kept per append-don't-revert,
CLAUDE.md §5) rewritten from asserting `result is None` to asserting real success: config
dict populated with the right values, `service.storage_path` equal to the real resolved
path string (explicitly asserting `"PathResult" not in` and `"success=" not in` the
result, guarding against the second dependent bug regressing silently), and the directory
existing on disk. Wrapped in `try`/`finally` for idempotent, self-cleaning re-runs —
verified by running the test twice back to back with no leaked scratch directory.

## 5 — new finding: BUG D, `google/drive/service.py:197,256`, in RULING-238's OWN cited precedent

Before writing the BUG C fix, I verified RULING-238's cited precedents were actually
correct rather than trusting the ruling's own summary (per CLAUDE.md §3's "a precedent
reached-for by name is an instrument; its bytes are the ground"). `google/config.py:330-342`
checked out: real `PathService()` instantiation, correctly unwraps `PathResult`. But
`google/drive/service.py:24` imports `from quack_core.core.paths import service as
paths_service` — the raw module, same broken shape as BUG C — and lines 197/256 call
`paths_service.resolve_project_path(...)` directly on it. Confirmed live:
`hasattr(paths_service, 'resolve_project_path')` is `False`, identical failure mode to BUG
C. Read every existing test touching these two call sites
(`test_drive_service_files.py`, `operations/test_operations_{download,upload}.py`,
`test_drive_service_download.py`): all of them patch
`...drive.service.paths_service.resolve_project_path` directly as a `Mock`, which masks
the real module never having that attribute — none exercise the real, unmocked call path.

**This means RULING-238's own precedent list was not fully proven** — one of its three
cited "already-correct" sites is not actually correct. Per CLAUDE.md §7 ESCALATE
discipline (a defect crossing scope is textbook escalate, never self-authorized, however
small) and matching this stream's own precedent for BUG C itself, **not fixed here** —
recorded as a `FINDING` in this SOW's ledger and escalated fresh. Coincidentally, this file
is also `google/drive/service.py` — SOW-5's own named largest-opportunity coverage target
(134 missed statements) — and the two buggy methods (`_resolve_file_details`,
`_resolve_download_path`) are exactly within the missed-line ranges (194-220, 235-281),
meaning a coverage push on this file would hit the same landmine BUG C's own real-path
testing surfaced. Recorded here rather than discovered mid-coverage-authoring next round.

## 6 — coverage increment: `github/operations/pull_requests.py`, 54% to 100%

With BUG C shipped, resumed coverage work per SOW-5's own resume pointer. Chose
`github/operations/pull_requests.py` over `google/drive/service.py` specifically *because*
of BUG D — writing real coverage tests for drive/service.py's two affected methods right
now would either hit the same unauthorized-to-fix landmine or require routing around it in
a way that risks masking the bug the way the existing tests already do (mocking
`resolve_project_path` directly rather than the true boundary), which would compound the
problem rather than surface it cleanly. `pull_requests.py` had no such landmine: a
self-contained module of pure functions wrapping GitHub REST calls through the file's own
already-established `make_request` boundary.

An existing `TestPullRequestOperations` class in `test_operations.py` covered the 4
happy-paths only (no branch coverage on status transitions, no coverage at all on 3 of the
module's 7 functions, two of which — `merge_pull_request`, `add_pull_request_review`,
`get_pull_requests_by_user` — are not even exported from `operations/__init__.py`). Added
13 new test methods: branch coverage for the 4 already-tested functions (merged/closed/
open status transitions, the `if body:` skip, the author-filter skip) plus full coverage
for the 3 previously-untested functions, including both `try`/`except`-to-`QuackError`
wrap paths in `get_pull_requests_by_user` and its per-item skip-on-malformed-data path
(proven with a real malformed item — `created_at: None` — verifying only the well-formed
sibling survives, not the whole call aborting).

All new tests mock `quack_core.integrations.github.utils.api.make_request`, the file's
own pre-existing boundary (every prior test in the same class already mocks at this exact
seam) — consistent with RULING-235 in spirit (`make_request` itself is separately and
fully covered in `test_api.py` via real `session.request` mocking, so this is the boundary
at one remove from the wire, matching the established pattern rather than inventing a new
one this round).

## 7 — gates, verified fresh after every increment and again at session close

**After BUG C's fix:** `make lint` → `All checks passed!` (0 errors). `make test-fast` →
`1494 passed, 4 skipped, 0 failed`, byte-identical to SOW-5's baseline (confirmed via
`git stash`/re-run that the one pre-existing `RuntimeWarning` in `test_http_adapter.py` is
present identically before and after, unrelated to this round). `make test` (coverage
gate) → `1494 passed, 4 skipped`, **80.17% → 80.32%** (10146→10150 stmts as `origin/main`
moved further under this session, 2012→1998 missed), still correctly `FAIL`s at the
unmodified 90% threshold.

**After the `pull_requests.py` increment:** `make lint` → `All checks passed!`. `make
test-fast` → `1507 passed, 4 skipped, 0 failed` (1494 + 13 new tests, byte-accounted, zero
regressions). `make test` → `1507 passed, 4 skipped`, **80.32% → 80.92%** (1998→1937
missed), still correctly `FAIL`s at 90%. `pull_requests.py` itself: **54% → 100%** (0
missed of 133 stmts). `git diff origin/main -- Makefile pyproject.toml` empty both times —
`COVERAGE_THRESHOLD`, `--cov` scope, and pragma exclusions untouched throughout.

Committed in 2 commits on `quackverse-coverage-90/main`: `43903fd2` (BUG C fix + canary),
`1bf1fd4c` (`pull_requests.py` coverage). Pushed to `origin` per RULING-007 standing
clearance after each commit; same "This repository moved" harmless redirect prior rounds
observed.

## 8 — sibling drift, checked before committing

`origin/main` is at `848c3e32` — this stream's own branch (based on `78fc7837`) is **not
yet merged**, confirmed via `git merge-base --is-ancestor 78fc7837 origin/main` (exit 1).
Checked the overlap directly rather than assuming: the sibling `lint-mypy-backlog`
stream's already-merged round-12 commit touched `google/mail/service.py`'s `fs` import
line and deleted the pre-existing `TestInitializeConfigRealPathHitsBugC` class entirely —
**not a revert of this stream's work**, simply because that sibling branched from
`98f50ed5` (before `78fc7837` landed) and has not yet seen this stream's not-yet-merged
commits. This stream's own branch (HEAD at `78fc7837` going into this round, now
`1bf1fd4c`) is unaffected and correct; reconciling the two branches at merge time is
Master's act (RULING-007), not mine — recorded here so Master's eventual merge has this
pre-check on record.

## 9 — `abweichung: none`

This session followed the spawn's own instruction exactly: (1) land RULING-238's fix
first — done, with an extra dependent bug (the `PathResult` stringification) caught and
fixed in the same edit since it was part of proving the resolve call's real contract, not
a separate escalation-worthy defect (the ruling's own fix authorization covers "instantiate
PathService and call the instance method" — using its return value correctly is part of
executing that instruction correctly, not a new production-code change beyond scope); (2)
full `make test-fast` confirmed unregressed — done; (3) continue coverage work per SOW-5's
own resume pointer — done, `pull_requests.py` chosen over `drive/service.py` specifically
because of BUG D's discovery (documented in s6), which is itself the honest continuation
of "real bugs surface during coverage work, get escalated, work continues on unfenced
ground" rather than a deviation from the plan.

## 10 — ruling request, stated plainly

**The fork:** a fourth, real, independent production bug (BUG D) was found inside
RULING-238's own cited "already-correct precedent" (`google/drive/service.py:197,256`) —
outside this stream's charter to fix unilaterally, same reasoning as BUG C itself
(RULING-234 binds coverage, not general bugfixing; RULING-238 s2 explicitly does not
authorize any other production-code fix found during coverage work). It blocks real
coverage gain on `_resolve_file_details`/`_resolve_download_path` (74 of `drive/service.py`'s
134 missed statements) until resolved, the same way BUG C blocked `google/mail/service.py`
coverage last round.

**My lean:** same disposition as RULING-236/237/238's own precedent — authorize a small
fix in this stream's own chain: instantiate `PathService()` in `google/drive/service.py`
(a single local instance, or module-level constant, matching whichever shape reads
cleanest against the file's existing structure — my expectation is a small
`_path_service = PathService()` near the top of the file or inline at each of the two call
sites, executing stream's judgment once ruled in) rather than calling
`paths_service.resolve_project_path(...)` on the raw module. Mechanical, same shape as the
three prior rulings in this exact bug family.

**What I need ruled:** confirm the diagnosis (or correct it), decide fix disposition (this
chain / a dedicated stream / deferred), and if authorized here, confirm the required proof
is a new or flipped canary asserting real success on both `_resolve_file_details` and
`_resolve_download_path` against the real (non-mocked) `resolve_project_path` call —
matching RULING-238 s1(2)'s own precedent — plus real coverage authored for the same file
in the same round, since the bug and the coverage gap are the same lines.

## 11 — unfenced work continues; this is not a halt

BUG D fences ONE direction (fixing `google/drive/service.py:197,256`'s broken
`paths_service` module-vs-instance call) — it does not halt this stream. The next
session's un-fenced first act is `llms/service/__init__.py` (91 missed, 530-line file,
already has a substantial existing test suite across `service/test_operations.py`,
`service/test_initialization.py`, `service/test_integration.py` to extend rather than
invent fresh) — re-verified current and the next-largest clean (landmine-free) opportunity
this session. Deliberately not started this round: recon into `llms/service/__init__.py`'s
`check_llm_dependencies` function alone showed it needs careful network-boundary mocking
(a real `requests.get` call to `localhost:11434` guarded by `requests.exceptions.RequestException`)
that deserves from-scratch care rather than a rushed tail after already landing a ruling
fix plus a full clean increment this round — matching SOW-5 §8's own precedent for this
exact judgment call (a clean stop after priority work is satisfied, over forcing a partial
increment).

## 12 — channel audit

All decisions (the fix-shape choice for BUG C, the second dependent PathResult-unwrap bug
caught mid-fix, the sandbox-vs-tmp_path test correction, BUG D's discovery inside RULING-238's
own precedent, the pull_requests.py target choice reasoning, the round-close scope pause)
are filed in this SOW; nothing decided in chat prose that isn't recorded here.
