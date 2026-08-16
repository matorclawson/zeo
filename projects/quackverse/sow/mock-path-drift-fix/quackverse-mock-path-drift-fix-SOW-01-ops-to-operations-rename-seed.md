---
sow: quackverse-mock-path-drift-fix
project: quackverse
rev: 0
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes:
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "Operator, direct instruction: quackverse's `make test`/`make lint` both fail
  (298 test failures, 1773+ lint errors) and Master must file dedicated streams rather than
  leave this as background noise. Master's own investigation (2026-08-16, against main
  @af9ac17c) found a single root cause behind 119 of the 298 failures (40%) and split it into
  its own charter rather than folding it into per-subsystem fixes, since it is genuinely one
  bug pattern, not several."
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: af9ac17c
standdown_cause: RELIEVED
standdown_ground: "Brand-new chain, first filing -- not a resumption. zeo --locate
  quackverse-mock-path-drift-fix returns NO CHAIN DIR (expected, correct first-run answer per
  RULING-228 s6's own precedent, matched verbatim by the sibling quackverse-fs-internals-fix
  chain's own SOW-01)."
next_three_acts:
  - "zeo --locate quackverse-mock-path-drift-fix . && zeo --inbox quackverse-mock-path-drift-fix .
    -- confirm no ruling landed since this seed was filed, and this really is a fresh chain
    (no other stream has claimed this scope)"
  - "cut a fresh worktree off current origin/main, build a fresh venv (make setup), re-run
    `.venv/bin/python -m pytest quack-core/tests -q 2>&1 | grep -c \"has no attribute\"` to
    confirm the 119-failure count is still accurate before trusting it -- this repo's test
    baseline has moved multiple times this session, re-measure, don't assume"
  - "read quackverse-fs-internals-fix-SOW-01 (n:1) in full FIRST, specifically its section C
    recon table -- it already diagnosed the IDENTICAL bug class (a stale `_ops`-named mock
    patch target) for the `core/fs` subsystem and left a documented fix recipe; this charter
    is the SAME bug pattern in `google/drive`, `google/mail`, and `pandoc` (verify the exact
    correct replacement path per subsystem, do not assume it is always `.operations`)"
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse && \
  .venv/bin/python -m pytest quack-core/tests -q 2>&1 | grep -c "has no attribute '_ops'" | \
  grep -qx "0" && echo "DONE_WHEN: PASS (zero remaining _ops-mock-path AttributeErrors)"
restaufwand: |
  WHY THIS SEED EXISTS: `make test` currently reports 298 failed / 900 passed / 4 skipped / 14
  errors (confirmed fresh 2026-08-16 against main @af9ac17c). Investigating a sample from three
  different subsystems (google/drive, pandoc, and initially test_fs) found the SAME distinctive
  traceback shape: `AttributeError: module 'quack_core.integrations.<X>' has no attribute
  '_ops'`, raised from `pkgutil.py:528` inside a `mock.patch(...)`/`monkeypatch.setattr(...)`
  string-path resolution. **119 of the 298 failures (40%)** share this exact traceback frame
  (confirmed via `pytest --tb=line`, counting `has no attribute '_ops'` occurrences).

  ROOT CAUSE, ALREADY DIAGNOSED FOR THE SIBLING `core/fs` SUBSYSTEM (read
  `quackverse-fs-internals-fix-SOW-01` in full, its section C is the map): at some point in this
  repo's history, an internal submodule that used to be named/importable as `<package>._ops`
  was reorganized. For `core/fs` specifically, `_ops` DOES still exist as a real submodule
  (`quack_core.core.fs._ops.base.FileSystemOperations`) — that subsystem's bug was a
  DIFFERENT-shaped drift (wrong internal path, not a missing `_ops` entirely). For
  `google/drive`, `google/mail`, and `pandoc`, **`_ops` does not exist as a submodule AT ALL** —
  confirmed by direct directory listing: `google/drive/` has `operations/`, `pandoc/` has
  `operations/`, not `_ops/`. These tests are patching a package-relative string path
  (`"quack_core.integrations.pandoc._ops.utils.fs"`,
  `"quack_core.integrations.google.mail._ops.auth.initialize_gmail_service"`, etc.) that has
  never resolved for these subsystems under their current structure — `pkgutil.resolve_name`
  fails at the `_ops` segment because the real submodule is called `operations`.

  SCOPE, subsystem by subsystem (measured 2026-08-16, RE-MEASURE FRESH before trusting):
  - `quack-core/tests/test_integrations/google/drive/` and its `mocks/`, `operations/`
    subdirs — multiple files reference `.drive._ops.*` in `@patch`/`monkeypatch.setattr`
    calls and in mock docstrings/comments (some of the docstring/comment hits are just stale
    PROSE, not actual patch targets — read each hit, do not blindly search-replace).
  - `quack-core/tests/test_integrations/google/mail/` — `test_mail_service.py`,
    `operations/test_email.py` reference `.mail._ops.auth`/`.mail._ops.email`.
  - `quack-core/tests/test_integrations/pandoc/` and its `operations/` subdir —
    `test_pandoc_integration.py`, `test_pandoc_integration_edge_cases.py`,
    `operations/test_utils.py`, `operations/test_html_to_md.py`, `operations/test_md_to_docx.py`,
    `test_pandoc_utils.py` all reference `.pandoc._ops.*`.
  - `quack-core/tests/test_integrations/llms/test_service.py` and
    `test_integrations/llms/service/test_operations.py` — comment mentions "mock the file _ops"
    — VERIFY whether this is the same bug or just a comment using the word generically; do not
    assume every `_ops` grep hit is this bug.

  METHOD: for each subsystem, first find the REAL current submodule path (mirror
  `fs-internals-fix-SOW-01`'s own recon table — read the actual directory structure and the
  target function/class's real current home, do not guess `_ops` -> `operations` as a blind
  global search-replace, since some subsystems may have reorganized differently or the target
  symbol itself may have moved, been renamed, or been deleted entirely during whatever refactor
  caused this drift). For each broken patch target: (1) confirm the target symbol still exists
  somewhere reachable, (2) confirm the test's INTENT (what behavior is it trying to isolate) is
  still achievable by patching the new real location, (3) update the patch string, (4) run that
  specific test and confirm it now exercises real logic rather than silently no-op'ing (a
  patch that resolves to the WRONG object can make a test pass for a false reason — check the
  test actually asserts something meaningful post-fix, not just that it no longer raises
  AttributeError). Where a target symbol's true current owner is ambiguous or the test's
  original intent is unclear from reading it, that is a legitimate ESCALATION
  (status: RULING-REQUESTED) rather than a guess.

  RISK: this MECHANICALLY resembles a search-and-replace, but is NOT one — `fs-internals-fix`'s
  own experience (three files, ~90 minutes of careful work, several genuine behavior-drift
  discoveries along the way, e.g. `_is_path_writeable` renamed AND became side-effecting) shows
  each site needs individual verification against the real current code, not a blind rename.
  Budget accordingly — 119 sites across 3 subsystems is NOT a "small charter" by this stream's
  own established sizing discipline; consider splitting by subsystem (google/drive first,
  google/mail and pandoc as follow-on revs in the same chain) if it proves too large for one
  pass, same discipline the lint-mypy-backlog chain uses for its own file-cluster slicing.

  VERIFY BEHAVIORALLY, not just "AttributeError gone": full `quack-core/tests` suite run
  before/after, FAILED/ERROR line-set diffed directly (not just the summary count) — a test
  that goes from ERROR (collection/attribute failure) to PASS for the WRONG reason (patching a
  no-op target) is a worse outcome than leaving it failing honestly. Where a test starts
  actually exercising real logic for the first time, it may surface a genuine behavioral bug
  the stale mock was masking — that is a valid FINDING to name, not necessarily this charter's
  to fix (same standing precedent this session's ANN-family rounds established for
  newly-surfaced mypy gaps).

  NOT IN SCOPE: `test_fs/`'s own failures (test_api_surface.py, test_architecture.py,
  test_atomic_wrapping.py, test_results.py, test_service.py, 54 failures) — DIFFERENT bug
  shape (already-diagnosed by `fs-internals-fix-SOW-01`, its own `_ops` submodule DOES exist,
  the drift is elsewhere), seeded separately as `quackverse-fs-test-suite-fix`. The remaining
  ~125 non-`_ops` failures across other subsystems (github, core, http, llms, plugins, paths,
  contracts, config) are NOT this charter's scope either — each needs its own diagnosis before
  a charter can be written responsibly; naming them here only so a future Master doesn't
  assume this one charter covers everything.
ledger:
  - claim: single-root-cause-119-of-298-failures-identified-and-scoped
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "pytest quack-core/tests --tb=line -q 2>&1 | grep -c \"has no attribute '_ops'\";
      sample verbose failure from google/drive and pandoc; find <subsystem> -maxdepth 1 to
      confirm real submodule names; grep -rln '_ops' quack-core/tests --include='*.py'"
    check: "119 failures share the identical traceback frame (pkgutil.py:528,
      AttributeError: module '...' has no attribute '_ops'). Confirmed for google/drive and
      pandoc that no `_ops` submodule exists in the current source tree -- both use
      `operations/` instead. 53 test files across google/drive, google/mail, and pandoc
      reference a `._ops.` string path in a patch/monkeypatch call or docstring/comment.
      test_fs's own _ops-adjacent failures are a DIFFERENT bug (that subsystem's _ops
      submodule genuinely exists; fs-internals-fix-SOW-01 already diagnosed its real drift),
      explicitly excluded from this charter's scope."
genre: sow
---

# SOW — `quackverse-mock-path-drift-fix` — Rev 0 (n:1) — seed: 119 test failures share one root cause (stale `_ops` mock-patch paths, google/pandoc)

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** none (brand-new chain)

## Resume note for a fresh Claude with zero memory of this session

`make test` on quackverse currently fails: 298 failed / 900 passed / 4 skipped / 14 errors.
This is a BRAND NEW stream, chartered directly by Master's own investigation rather than an
asking SOW (same provenance class as `RULING-228`'s cluster charters — see
`fs-internals-fix-SOW-01`'s own identical framing for precedent).

**The finding:** 119 of the 298 failures (40%) share one exact bug: test files across
`google/drive/`, `google/mail/`, and `pandoc/` patch a `<package>._ops.<x>` string path that no
longer resolves — those subsystems' real internal submodule is called `operations/`, not
`_ops/` (confirmed by direct directory listing). This is the SAME class of bug the sibling
`fs-internals-fix` stream already solved for `core/fs` (read its SOW-01 in full before
starting — the method, not the exact fix, transfers).

Full scope, method, and explicit risk warnings are in `restaufwand` above — read it in full.
This is NOT a mechanical global search-replace; each site needs individual verification that
the new patch target is both real and preserves the test's actual intent. Consider splitting
by subsystem (google/drive, google/mail, pandoc) across multiple revs in this chain if 119
sites proves too large for one pass.

**Explicitly out of scope:** `test_fs/`'s remaining 54 failures (a different, already-diagnosed
bug, seeded separately as `quackverse-fs-test-suite-fix`) and the ~125 other non-`_ops`
failures across github/core/http/llms/plugins/paths/contracts/config (not yet diagnosed, not
this charter's).

— MASTER (quackverse), 2026-08-16
