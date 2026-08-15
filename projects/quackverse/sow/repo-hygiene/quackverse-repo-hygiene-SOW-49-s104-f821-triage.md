---
sow: quackverse-repo-hygiene
project: quackverse
rev: 48
n: 49
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 48
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-s104-f821
branch: repo-hygiene/s104-f821-triage
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: a6143435
done_when: |
  bash -c '
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-s104-f821
  S104_F821=$(.venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ \
    --select S104,F821 --output-format=concise 2>&1 \
    | grep -cE "^(quack-core|examples)/.*: (S104|F821) ")
  test "$S104_F821" = "0" || { echo "FAIL: S104/F821 real hits = $S104_F821"; exit 1; }
  IMPORT_PRESENT=$(grep -c "^import quack_core.core.fs.service.standalone$" \
    quack-core/tests/test_integrations/pandoc/test_pandoc_integration_full.py)
  test "$IMPORT_PRESENT" = "1" || { echo "FAIL: standalone import missing"; exit 1; }
  OUT=$(.venv/bin/python -m pytest \
    quack-core/tests/test_integrations/pandoc/test_pandoc_integration_full.py::test_util_get_file_info_not_found 2>&1)
  echo "$OUT" | grep -q NameError && { echo "FAIL: NameError still present"; exit 1; }
  echo "DONE_WHEN: PASS (S104+F821 real hits = 0, standalone import present, target NameError-class site gone)"
  '
  # Run this session, 2026-08-15: PASS on this worktree (exits 0, prints PASS).
  # Failure path re-verified live against a separately-cut, unmodified
  # origin/main worktree (same predicate, symlinked .venv borrowed to avoid a
  # second full venv build): prints "FAIL: S104/F821 real hits = 7" and exits
  # 1, no PASS line -- pass/fail distinguishable by output content, not exit
  # code alone, per RULING-109 A1, actually run both ways not assumed from
  # citation.
restaufwand: |
  - Two of the six failing tests in test_pandoc_integration_full.py that were
    among the original F821-flagged lines (test_pandoc_config_validate_output_dir
    at the former line 298, test_config_provider_validate_config at the former
    line 311) are NOT fixed here -- they no longer NameError, but now fail on
    an assertion/behavior mismatch (monkeypatching
    quack_core.core.fs.service.standalone.<fn> does not appear to intercept
    the call path PandocConfig/PandocConfigProvider actually use internally --
    likely a direct-import-binding elsewhere in the pandoc integration source
    that doesn't route through the standalone module attribute at call time).
    This is a different, real bug -- but out of this stream's charter per the
    spawn brief's explicit instruction to only confirm the NameError-class
    failures are gone, not chase the rest. Confirmed pre-existing on
    unmodified origin/main (git-stash-isolated before/after), not introduced
    here.
  - The other 4 pre-existing failures in this same file
    (test_verify_pandoc_import_error, test_convert_file_html_to_md_success,
    test_convert_file_unsupported -- test_util_get_file_info_success was
    actually the one that flipped to pass) are unchanged carryover, matching
    SOW-45/46's own characterization (some pandoc-binary-dependent, some
    genuinely broken) -- not re-diagnosed here, no new information beyond
    confirming the raw count.
  - Three unrelated pre-existing failures in test_http_adapter.py
    (TestJobExecution::test_job_status_transitions,
    TestErrorHandling::test_operation_error_captured,
    TestErrorHandling::test_async_operation_in_job -- all rooted in a
    "No module named 'quack_core.lib'" error) reconfirmed present both
    before and after this stream's comment-only S104 edits via
    git-stash-isolated diff -- untouched, out of scope, named for completeness
    only.
  - Full-tree ruff/typecheck/test-collection state is otherwise exactly what
    SOW-47 already measured and is not re-measured wholesale here (out of this
    stream's narrow charter) -- the test_prompt/ collection-abort blocking the
    whole suite, the ANN-family backlog, and E501's split are all unchanged,
    someone else's rev to report on.
  - Merge collision with sibling streams not measured here -- this stream's
    diff touches 5 files (examples/http_adapter_usage.py,
    quack-core/src/quack_core/adapters/http/config.py,
    quack-core/tests/test_adapters/test_http_adapter.py,
    quack-core/tests/test_http/test_config.py,
    quack-core/tests/test_integrations/pandoc/test_pandoc_integration_full.py)
    -- at least test_pandoc_integration_full.py and http_adapter_usage.py were
    also touched by the already-shipped SOW-38/45 branches per those revs' own
    ledgers (comment-only noqa additions and an N999 rename respectively);
    Master should check for overlap at merge time, not assumed clean here.
ledger:
  - claim: worktree-cut-fresh-off-confirmed-live-origin-main-tip
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "git fetch origin main && git rev-parse origin/main"
    check: "origin/main confirmed live at c7afde26, matching the spawn
      message's stated measurement point exactly (not assumed from the spawn
      text). Cut git worktree add .claude/worktrees/repo-hygiene-s104-f821
      -b repo-hygiene/s104-f821-triage origin/main; confirmed HEAD at c7afde26
      immediately after cut. Full venv built (make install-dev install-lint,
      later make install-all to unblock the specific pytest run needing
      fastapi/uvicorn extras)."
  - claim: both-codes-re-measured-fresh-matched-spawn-exactly-9-total-hits
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check --select S104,F821 quack-core/src quack-core/tests examples/ --output-format=concise"
    check: "4 S104 + 3 F821 = 7 real hits, plus the 2 pre-existing phantom
      invalid-syntax lines at prompt/strategies/core.py:503 (unrelated,
      present under any --select touching that region, named by every prior
      rev this chain has filed) = 9 total lines in raw output, matching the
      spawn message's exact site list byte-for-byte: examples/
      http_adapter_usage.py:329, adapters/http/config.py:23,
      test_adapters/test_http_adapter.py:69, test_http/test_config.py:23
      (S104); test_pandoc_integration_full.py:118/298/311 (F821). No other
      stream had landed conflicting work on this measurement between spawn
      time and this re-check."
  - claim: s104-four-sites-individually-read-in-full-source-context-not-blind
    state: SHIPPED
    commit: a6143435
    gate: "ruff check --select S104 (count); manual read, all 4 sites"
    check: "adapters/http/config.py:23 -- read HttpAdapterConfig (a plain
      pydantic.BaseModel subclass via QuackToolConfigModel, itself an empty
      BaseModel subclass with no special loading logic) and its sole
      consumer, service.py's run() function: cfg.host flows directly into
      uvicorn.run(host=cfg.host, ...). host is a standard overridable Pydantic
      field (HttpAdapterConfig(host=...) constructs cleanly), not an
      unconditional hardcoded bind -- a real configurable default with an
      escape hatch, legitimate scoped noqa, not a vulnerability finding.
      examples/http_adapter_usage.py:329 -- read the surrounding function
      (webhook_server.py fragment, one of the four concatenated example
      artifacts SOW-45 already named as a structural oddity in this same
      file): a hardcoded literal host=\"0.0.0.0\" inside
      if __name__ == \"__main__\": demo-only code, never imported/executed
      as library code -- scoped noqa, same class as SOW-38's cluster 6.
      test_adapters/test_http_adapter.py:69 -- a pytest fixture constructing
      HttpAdapterConfig(host=\"0.0.0.0\", ...) for dependency injection into
      a FastAPI TestClient; no real uvicorn.run() is ever invoked in this
      test file (grepped, confirmed) -- scoped noqa. test_http/test_config.py:23
      -- an assertion (assert config.host == \"0.0.0.0\") checking the
      class's own documented default value, same no-real-bind reasoning --
      scoped noqa. All four given a distinct # noqa: S104 -- <reason>
      comment at the exact flagged line, matching SOW-38's per-site wording
      convention (found the file test_http/test_config.py already carries
      SOW-38's own S105/S106 noqa comments at lines 40-41/51-52/67/71/76,
      confirmed the wording style directly from precedent rather than
      inventing a new one)."
  - claim: f821-three-sites-confirmed-single-root-cause-not-assumed
    state: SHIPPED
    commit: a6143435
    gate: "ruff check --select F821 (before/after); manual read of full import block + all 3 sites"
    check: "Read the file's full module-level import block (lines 10-39):
      exclusively from quack_core.X import Y style, zero bare `import
      quack_core` or `import quack_core.<submodule>` at module scope. The one
      local import inside the fs_stub fixture (line 48, `import
      quack_core.core.fs.service as fs_service`) is function-scoped and binds
      the name fs_service, not quack_core -- does not resolve the bare-name
      references elsewhere in the module. Read all three flagged lines
      individually: line 118
      (quack_core.core.fs.service.standalone.get_file_info = lambda ...),
      line 298 (...standalone.get_path_info = lambda ...), line 311
      (...standalone.is_valid_path = lambda ...) -- all three monkeypatch
      attributes on the exact same submodule path,
      quack_core.core.fs.service.standalone, confirmed to exist as a single
      real file (quack-core/src/quack_core/core/fs/service/standalone.py)
      defining get_file_info/get_path_info/is_valid_path as real top-level
      functions (grepped def sites to confirm, not assumed from the attribute
      names alone). Hypothesis confirmed identical at all three sites, not
      assumed. Fix: added `import quack_core.core.fs.service.standalone`
      as a new line among the existing module-level imports (most precise
      submodule import, not the bare `import quack_core` the spawn brief
      offered as an alternative -- this submodule is the only one actually
      referenced by bare name anywhere in the file, confirmed by grep).
      Post-fix: ruff check --select F821 on this file returns 'All checks
      passed!'; full-tree check confirms only the 2 pre-existing phantom
      syntax lines remain anywhere in scope."
  - claim: zero-e501-collateral-from-noqa-comments-checked-not-assumed
    state: FINDING
    commit: a6143435
    gate: "ruff check --select E501, before/after, on all 5 edited files"
    check: "Per SOW-38's own self-caught collateral lesson (a scripted noqa
      pass once pushed a line over 88 chars), checked every edited line's raw
      length directly: 4 of the 5 S104 noqa lines measure 115-162 chars by
      awk, well over the 88-char limit. Ran ruff check --select E501 on all
      four files anyway rather than trusting the awk measurement alone: ruff
      flags ONLY the pre-existing QV-LLM header-banner lines (the files'
      own lines 4-5, unrelated, present before this edit), never the four
      lines this stream touched -- confirmed empirically that a line whose
      only over-88 content is a trailing `# noqa: CODE -- reason` comment is
      not flagged by ruff's E501 check (verified live, not assumed from
      ruff's docs). Full-tree ruff check --statistics before/after: 2448 (per
      SOW-47's own measurement) -> 2444, exactly the 4 S104 sites removed,
      zero other code's count moved. ruff format --check: 439 files clean,
      unchanged."
  - claim: behavioral-verification-per-file-before-after-not-raw-count-alone
    state: SHIPPED
    commit: a6143435
    gate: "pytest [each touched test file], git-stash-isolated before/after"
    check: "test_pandoc_integration_full.py: before this rev's edit (git
      stash) 7 failed/14 passed; after, 6 failed/15 passed. Diffed by test
      id, not just the count: exactly one transition
      (test_util_get_file_info_not_found: FAIL[NameError] -> PASS), the
      other 6 before-failures minus the one that flipped remain identically
      failing after (test_verify_pandoc_import_error,
      test_convert_file_html_to_md_success, test_convert_file_unsupported,
      test_pandoc_config_validate_output_dir,
      test_config_provider_validate_config -- 5 of these; the before-run's
      7th failure, test_util_get_file_info_success, is a SEPARATE,
      unaffected pre-existing failure unrelated to any of the three
      originally-F821 lines). test_http_adapter.py + test_config.py (the two
      test-file S104 sites): before 3 failed/27 passed, after 3 failed/27
      passed, identical set by name
      (TestJobExecution::test_job_status_transitions,
      TestErrorHandling::test_operation_error_captured,
      TestErrorHandling::test_async_operation_in_job -- all rooted in an
      unrelated 'No module named quack_core.lib' error) -- comment-only S104
      edits confirmed behaviorally inert on this file. py_compile clean on
      all 5 touched files. hygiene-check and arch-check both re-run
      post-fix: both still print their PASS lines (4 contracts kept, 0
      broken; hygiene OK with the documented s2a-2 blind-spot disclosure),
      unaffected by this rev's comment-only + one-import edits."
  - claim: pushed-to-own-branch-containment-verified-by-refetch-not-just-push-exit-code
    state: SHIPPED
    commit: a6143435
    gate: "git push origin HEAD:repo-hygiene/s104-f821-triage; git fetch origin repo-hygiene/s104-f821-triage; git rev-parse origin/repo-hygiene/s104-f821-triage"
    check: "git push exited 0 (with the same repo-move redirect notice
      already flagged by SOW-37/40/45, not new, not re-actioned). Per this
      session's own named failure mode (a push believed-landed but not
      actually visible on origin), did NOT stop at the exit code: ran
      git fetch origin repo-hygiene/s104-f821-triage fresh, then
      git rev-parse origin/repo-hygiene/s104-f821-triage, confirmed it
      returns a6143435 -- byte-identical to local HEAD, not just
      'push succeeded.' origin/main..HEAD containment check
      (RULING-113 s4 style, temp files not an inline pipeline, avoiding
      SOW-40's own documented word-splitting trap): exactly {a6143435},
      EXTRA (anything beyond my own commit) empty. Never merged, never
      rebased, never touched main, per RULING-007."
genre: sow
---

# SOW — Repo Hygiene — Rev 48 (n:49) — SHIPPED: S104/F821 hand-triage, both codes fully zeroed, per-site judgment discipline matching SOW-38/45

**Created:** 2026-08-15 — **Last-updated:** 2026-08-15 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 46 (n:47, `quackverse-repo-hygiene-SOW-47-status-corrected-real-scope-measured.md`)

> Spawned against SOW-47's two newly-measured, never-triaged findings: **S104**
> (bind-all-interfaces, 4 sites) and **F821** (undefined name, 3 sites, all in the
> N999-renamed pandoc test file). Same per-site judgment discipline as SOW-38
> (security-lint) and SOW-45 (tier1-lint): read a finding, determine true-positive vs
> false-positive vs needs-escalation, never blind-fix or blanket-suppress. Both codes
> fully resolved this rev — zero real hits remain in either.

## A. Worktree cut, tip reconfirmed live

`origin/main` confirmed live at `c7afde26` via `git fetch origin main`, matching the
spawn message's stated measurement point exactly. Cut
`.claude/worktrees/repo-hygiene-s104-f821` on `repo-hygiene/s104-f821-triage`, fresh
venv built (`make install-dev install-lint`, later `make install-all` to unblock the
pandoc-file pytest run's `fastapi`/`uvicorn` extras).

## B. Both codes re-measured fresh, matched spawn exactly

`ruff check --select S104,F821 quack-core/src quack-core/tests examples/
--output-format=concise`: **4 S104 + 3 F821 = 7 real hits**, plus the 2 pre-existing
phantom invalid-syntax lines at `prompt/strategies/core.py:503` (unrelated, present
under any `--select` touching that region). Site list matched the spawn message
byte-for-byte. No other stream had landed conflicting work on this measurement between
spawn time and this re-check.

## C. S104 — per-site verdict/disposition table

| # | Site | Pattern | Verdict | Disposition |
|---|---|---|---|---|
| 1 | `quack-core/src/quack_core/adapters/http/config.py:23` | Production `HttpAdapterConfig(BaseModel)` field, `host: str = "0.0.0.0"`, consumed via `uvicorn.run(host=cfg.host, ...)` in `service.py`'s `run()` — a standard overridable Pydantic field, not an unconditional hardcoded bind | FALSE POSITIVE — configurable default with a real escape hatch | Scoped `# noqa: S104` + reason |
| 2 | `examples/http_adapter_usage.py:329` | Hardcoded literal `host="0.0.0.0"` inside a `webhook_server.py` demo fragment (one of the four concatenated example artifacts SOW-45 already flagged in this same file), never executed as library code | FALSE POSITIVE — demo/example code, self-contained | Scoped `# noqa: S104` + reason |
| 3 | `quack-core/tests/test_adapters/test_http_adapter.py:69` | Pytest fixture constructing `HttpAdapterConfig(host="0.0.0.0", ...)` for FastAPI `TestClient` injection; no real `uvicorn.run()` anywhere in this file | FALSE POSITIVE — test fixture, no real bind | Scoped `# noqa: S104` + reason |
| 4 | `quack-core/tests/test_http/test_config.py:23` | Assertion checking the class's own documented default (`assert config.host == "0.0.0.0"`), no real bind | FALSE POSITIVE — same reasoning as #3 | Scoped `# noqa: S104` + reason |

**Zero true positives.** No unconditional hardcoded bind found anywhere — the one
production site is a genuinely configurable default, matching the spawn brief's own
predicted "most likely" case. Wording convention taken directly from `test_config.py`'s
own existing SOW-38 `# noqa: S105/S106` comments (already present at lines 40-41/51-52/
67/71/76 in that same file), not invented fresh.

## D. F821 — root cause confirmed identical at all three sites

Read the file's full module-level import block: exclusively `from quack_core.X import Y`
style, zero bare `import quack_core` at module scope. The one local import inside the
`fs_stub` fixture (`import quack_core.core.fs.service as fs_service`) is function-scoped
and binds `fs_service`, not `quack_core` — irrelevant to the other functions' module-scope
references.

All three flagged lines (former lines 118, 298, 311) monkeypatch an attribute on the exact
same submodule path — `quack_core.core.fs.service.standalone.get_file_info`,
`...standalone.get_path_info`, `...standalone.is_valid_path` — confirmed to exist as a
single real file (`quack-core/src/quack_core/core/fs/service/standalone.py`) defining all
three as real top-level functions (grepped `def` sites, not assumed from the attribute
names). **Same root cause at all three, confirmed not assumed.**

Fix: added `import quack_core.core.fs.service.standalone` alongside the existing imports
— the single most precise submodule import (the only one actually referenced by bare name
anywhere in the file), not the bare `import quack_core` the spawn brief offered as an
alternative.

## E. Zero E501 collateral, checked not assumed

Per SOW-38's own self-caught lesson (a scripted noqa pass once pushed a line over 88
chars), checked every edited line directly: 4 of the 5 noqa lines measure 115–162 raw
chars, well over the 88 limit. Ran `ruff check --select E501` anyway rather than trust the
raw measurement: ruff flags only the pre-existing header-banner lines in each file, never
the lines this stream touched — a line whose only over-88 content is a trailing
`# noqa: CODE -- reason` comment is not E501-flagged, confirmed empirically. Full-tree
`ruff check --statistics`: 2448 (SOW-47's own count) → 2444, exactly the 4 S104 sites
removed, zero other code's count moved.

## F. Behavioral verification, per-test-id before/after

`test_pandoc_integration_full.py`, git-stash-isolated: **7 failed/14 passed → 6
failed/15 passed.** Diffed by test id: exactly one transition —
`test_util_get_file_info_not_found` (the line-118 site): `FAIL[NameError] → PASS`. The
other two originally-F821-flagged sites' tests
(`test_pandoc_config_validate_output_dir`, `test_config_provider_validate_config`) no
longer `NameError` but still fail — now on an assertion/behavior mismatch (the
monkeypatch doesn't appear to intercept the actual call path `PandocConfig`/
`PandocConfigProvider` use internally). **Confirmed pre-existing** via the same
stash-isolated diff (present in the before-run too) — a real, different bug, correctly
not chased per the spawn's explicit instruction to only confirm the NameError-class
failures are gone. Named in `restaufwand`, not fixed.

`test_http_adapter.py` + `test_config.py` (the two test-file S104 sites): **3 failed/27
passed before and after, identical failing set by name** — comment-only S104 edits
confirmed behaviorally inert. `py_compile` clean on all 5 touched files. `hygiene-check`
and `arch-check` both re-run post-fix: still green, unaffected.

## G. Push, containment verified by re-fetch not just exit code

Per this session's own named failure mode (a push that exits 0 but doesn't actually land),
did not stop at `git push`'s exit code: ran `git fetch origin
repo-hygiene/s104-f821-triage` fresh, then `git rev-parse
origin/repo-hygiene/s104-f821-triage` — returns `a6143435`, byte-identical to local HEAD.
`origin/main..HEAD` containment (RULING-113 s4 style, temp files not an inline pipeline):
exactly `{a6143435}`, `EXTRA` empty. Never merged, never rebased, never touched `main`, per
RULING-007.

## Self-lint

`sow-lint` is not on `PATH` (matching every prior rev's own finding), but IS directly
runnable at `/Users/rodbot/code/zeroemployeeorg/sow-lint` — checked rather than repeating
prior revs' "absent" note verbatim. Ran:
`PYTHONPATH=/Users/rodbot/code/zeroemployeeorg/sow-lint/src
/Users/rodbot/code/zeroemployeeorg/sow-lint/.venv/bin/python -m sow_lint.cli
<this file>` → **1 passed · 0 failed · 0 cannot-grade**, with a single governance-tier
`⚠ [skill-rev-missing]` warning on an unrelated skill file's metadata header, not this
SOW's own content.

Ran `zeo --locate`/`zeo --inbox quackverse-repo-hygiene` at spawn per protocol; re-ran
`zeo --locate` fresh immediately before filing — read `n:48, supersedes:47`, chain had
not moved during this block despite sibling `work_repo` worktrees appearing/updating in
`git worktree list` (worktree existence is not the same signal as a filed chain rev).
**Renumbered by Master to n:49/rev:48/supersedes:48** after a same-window collision with
the sibling `prompt-registry-retire` stream, which filed n:48 37 seconds earlier — same
class of race this chain has hit repeatedly (SOW-37/38, SOW-40/41). Content otherwise
unchanged from this stream's own filing.

`done_when` predicate run live both ways per RULING-109 A1: success path (this worktree)
prints `DONE_WHEN: PASS` and exits 0; failure path (a separately-cut, unmodified
`origin/main` worktree, identical predicate, `.venv` borrowed via symlink to avoid a
second full build) prints `FAIL: S104/F821 real hits = 7` and exits 1, no `PASS` line —
actually run both ways, not assumed from citation.

## Channel audit

Every site's individual verdict (S104's four, F821's three), the exact fix applied, the
E501-collateral check, the per-test-id before/after diff for both touched test files, and
the containment-by-refetch push verification are filed here — nothing stranded in chat.
`test_prompt/` was not touched anywhere in this stream's diff (confirmed via `git diff
--name-only | grep test_prompt` returning empty), avoiding the sibling RULING-118
retirement stream's territory as instructed.

— repo-hygiene Claude, 2026-08-15
