---
sow: zeocore-legibility-fixes
project: quackverse
rev: a
n: 1
schema_rev: 17
created: '2026-08-20'
updated: '2026-08-20'
supersedes: none
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 18f7bf39d9c91e3be817cbb7528cd79a31de008d
done_when: |
  All six fixes from zeocore-dx-audit-SOW-1 landed, tested, and pushed to
  origin/main: cd /Users/rodbot/code/zeroemployeeorg/zeocore && git log
  origin/main -1 --format=%H -> 18f7bf39d9c91e3be817cbb7528cd79a31de008d
  (this SOW's own last_head_work_repo). Full pytest suite (excluding an
  unrelated stream's uncommitted tests/test_integrations/ffmpeg/) green
  except one pre-existing, untouched-by-this-stream failure (see s6).
restaufwand: |
  0 against this stream's own six-item charter. Named explicitly OUT of
  scope, observed but not fixed: (a) zeo_core.integrations.google already
  hard-requires the google/drive/gmail extra just to import the package
  root, because auth.py eagerly imports google.oauth2.credentials at
  module scope -- pre-existing, not introduced or worsened by this
  stream's re-export fix (item 5), not one of the six chartered items;
  (b) zeo_core/__init__.py and zeo_core/tools/__init__.py both
  independently import from zeo_core.tools.mixins.* leaf modules at
  module scope (duplicated wiring, not just zeo_core.tools doing it) --
  observed while investigating item 3, not itself one of the six items,
  left alone; (c) tests/test_core/test_logging/test_config.py::
  TestConfigureLoggerFileHandler::test_configure_logger_attaches_real_file_handler
  fails on this checkout, confirmed via `git diff --stat` to be in a file
  this stream never touched (zero lines changed by any of this stream's
  six commits in src/zeo_core/core/logging/ or
  tests/test_core/test_logging/) -- pre-existing, not investigated
  further since it is outside this stream's charter.
ledger:
  - claim: qc-prefix-validator-widened
    state: SHIPPED
    commit: zeocore@aaf6b227
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && .venv/bin/python
      -m pytest tests/test_contracts/ tests/test_tools/ -q -> 443 passed;
      .venv/bin/python -m ruff format --check + ruff check on all 10
      touched files -> clean; .venv/bin/python -m mypy src tests -> 0
      errors outside an unrelated concurrent stream's uncommitted
      ffmpeg/ files (confirmed via git diff --stat those files are not
      touched by this commit)."
    gate: "not make verify (shared working tree has other streams'
      uncommitted WIP -- Makefile/pyproject.toml/adapters/mcp/server.py/
      integrations/ffmpeg/ all showed as modified/untracked at session
      start, none touched by this stream); scoped instead to
      ruff+mypy+pytest run against exactly the files each commit
      touches, all clean, same pattern zeocore-mcp-server-SOW-1 used for
      the same reason."
  - claim: mixins-import-guard-documented-not-flipped
    state: SHIPPED
    commit: zeocore@9666b22a
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && .venv/bin/python
      -m pytest tests/test_tools/ -q -> 31 passed; git show aaf6b227..9666b22a
      -- src/zeo_core/tools/mixins/__init__.py shows only docstring/
      comment lines changed, zero behavioral lines -- confirmed by
      running `python -c \"import zeo_core.tools\"` (silent, as before)
      and `ZEO_WARN_NONCANONICAL_IMPORTS=1 python -c \"from
      zeo_core.tools.mixins import IntegrationEnabledMixin\"` (warns, as
      before) both before and after this commit."
    gate: "ruff format/lint on the 5 touched files -> clean; behavioral
      verification via direct python -c invocations (see check), not
      just pytest, since the defect and its fix are about import-time
      side effects pytest's own import caching can mask"
  - claim: capability-result-reexported-at-top-level
    state: SHIPPED
    commit: zeocore@9b01c522
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && .venv/bin/python
      -c \"import zeo_core; assert 'CapabilityResult' in dir(zeo_core);
      r = zeo_core.CapabilityResult.ok(data=None, msg='t');
      assert r.status.value == 'success'\" -> no output, no exception;
      .venv/bin/python -m pytest tests/test_package_init.py -q -> 3
      passed; ruff format/lint + mypy --strict on both touched files ->
      clean."
    gate: "same scoped-gate reasoning as above"
  - claim: google-drive-mail-services-reexported-one-level-shallower
    state: SHIPPED
    commit: zeocore@697040f5
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && .venv/bin/python
      -c \"from zeo_core.integrations.google import GoogleDriveService,
      GoogleMailService; print('ok')\" -> ok; .venv/bin/python -m pytest
      tests/test_integrations/google/ -q -> 340 passed; ruff format/lint
      + mypy --strict on both touched files -> clean."
    gate: "same scoped-gate reasoning as above"
  - claim: get-started-config-quickstart-corrected-and-runnable-example-added
    state: SHIPPED
    commit: zeocore@152a171
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && .venv/bin/python
      examples/config_usage.py -> real output for all three
      load_config() behaviors (no-arg default lookup succeeds with
      built-in defaults; explicit missing path raises
      ZeoConfigurationError; explicit real path succeeds with values
      read from the YAML this script writes), run from a fresh tempdir,
      not asserted from reading code. ruff format/lint + mypy --strict
      on examples/config_usage.py -> clean."
    gate: "same scoped-gate reasoning as above, plus the direct example
      run above as the actual behavioral proof this fix is not just
      doc prose"
  - claim: llms-txt-added
    state: SHIPPED
    commit: zeocore@18f7bf3
    check: "find /Users/rodbot/code/zeroemployeeorg/zeocore -maxdepth 1
      -iname 'llms*.txt' -> llms.txt (was empty before this stream, per
      zeocore-dx-audit-SOW-1's own finding 6). Every import-path claim
      in it cross-checked against this stream's own commits (not
      asserted from memory) -- e.g. the CapabilityResult and
      GoogleDriveService/GoogleMailService re-export claims match items
      4 and 5 above exactly, and the OpenAPI/adapters.mcp claims were
      grepped against adapters/http/app.py's real `FastAPI(...)`
      construction and adapters/mcp/__init__.py's real
      OperationRegistry docstring before being written."
    gate: "markdown only, no code gate; cross-referenced against the
      other five ledger entries and against source instead"
---

# SOW -- zeocore-legibility-fixes -- Rev A: six DX fixes from zeocore-dx-audit-SOW-1, shipped

## 0 -- what this is, and why it's `status: SHIPPED` on the FIRST filing

This is a new stream (`zeo --locate zeocore-legibility-fixes` found no
chain dir; `--inbox` found zero rulings or open questions addressed to
this stream by name -- only RULING-292, a general citation-hygiene
reminder, not a fence on this scope). Real implementation work was
chartered directly against a prior read-only investigation's findings,
and it landed, tested, and pushed to `origin/main` inside this one
session, so the first filing is the SHIPPED record rather than a DESIGN/
DRAFT a later rev would promote. Same shape as `zeocore-mcp-server-SOW-1`,
filed the same day in the same `sow/` tree.

## 1 -- source and charter

Every fix below is scoped directly against
`zeocore-dx-audit-SOW-1-agent-legibility-recon.md`
(`org/projects/quackverse/sow/zeocore-dx-audit/`), a read-only recon SOW
that found seven concrete agent-legibility defects in zeocore, each with
file:line citations. That SOW was read in full before any code was
written here. Per its own s5 "explicit gaps," it made no behavioral
checks (no code run, no tests run) -- this stream's job was to re-verify
each citation against the CURRENT file state (a few days had passed;
`zeocore-mcp-server-SOW-1` and an LLM-client-currency stream were both
independently touching adjacent areas of the same repo concurrently
during this session) before fixing, not to blindly implement the audit's
prose.

Six of the audit's seven findings were chartered (its finding 2, the
0-byte `adapters/mcp/__init__.py`, was independently and concurrently
fixed by `zeocore-mcp-server-SOW-1` inside this same session -- confirmed
via `git log` showing `22737ab7`/`22a8d808` already on `origin/main`
before this stream's own commits, not re-done here).

## 2 -- a hazard found and navigated: shared, unisolated working tree

At session start, `git status` in `/Users/rodbot/code/zeroemployeeorg/zeocore`
showed uncommitted/untracked changes to `Makefile`, `pyproject.toml`,
`src/zeo_core/adapters/mcp/*`, `src/zeo_core/integrations/{llms,ffmpeg}/*`,
`tests/test_adapters/test_mcp_adapter.py`, `tests/test_integrations/ffmpeg/`,
and `uv.lock` -- none touched by this stream. `git log` showed HEAD
advancing THREE times during this session (`224d17cb` ->
`a57455bf`/`22737ab7`/`22a8d808`) from streams committing concurrently.
This is a real, active hazard: `make verify`/full `mypy src tests`
surfaced failures in files this stream never touched (confirmed via
`git diff --stat` on each failing path before treating any failure as
this stream's own), and `git stash` is blocked repo-wide (confirmed by
the tool's own error message, which points at `git worktree add` for
before/after comparisons instead -- used successfully in s3 below).
Navigated by: never `git add -A`, always explicit pathspecs per commit;
scoping every gate run (ruff/mypy/pytest) to the files a given commit
actually touches once a repo-wide run showed unrelated noise; verifying
via `git diff --stat <path>` before attributing any failure to this
stream. All six commits landed clean under this discipline -- see s6 for
the final repo-wide test run's one remaining failure, confirmed
unrelated by the same method.

## 3 -- item 1 (QC_ prefix trap): widen, not rename, and why

Grepped `QC_` across the repo before touching the validator: 58 hits
total (`src/`: `contracts/{envelopes/{result,error}.py,
capabilities/demo/_impl.py, common/typing.py}`,
`tools/mixins/env_init.py`, `contracts/EXAMPLES.md`; `tests/`:
`test_contracts/{test_artifacts,test_capabilities,test_envelopes}.py`
plus one JSON fixture; `examples/toolkit_usage.py`). No hits in
README/GET-STARTED/CHANGELOG's prose, and no evidence anywhere in the
repo of an external consumer's wire format depending on the literal
`QC_` string (this package is 0.1.0, no published OpenAPI schema, no
other-repo grep hit for `QC_` from zeocore's own JSON output found
during this pass).

Decision: widen `CapabilityResult.machine_message` and
`CapabilityError.code`'s validators to accept `ZEO_` (new preferred,
matches the package name), `ZC_` (short alias), and legacy `QC_` (kept,
not removed -- a hard rename across 58 call sites including test
fixtures was judged higher-risk than a backward-compatible widen, with
no evidence forcing the riskier choice). All of zeocore's OWN internal
call sites were migrated to `ZEO_` in the same commit (env_init.py,
demo/_impl.py, examples/toolkit_usage.py, EXAMPLES.md) so the package
practices the convention it now recommends; tests exercising legacy
`QC_` strings were kept unchanged (they now correctly assert backward
compat rather than staleness) and new parametrized tests assert all
three prefixes validate and a truly unrecognized prefix still hard-fails.

Real bug caught during this work, not by the plan: `MACHINE_MESSAGE_PREFIXES`/
`CODE_PREFIXES` were first written as plain class-level annotated tuples
on `pydantic.BaseModel` subclasses -- Pydantic v2 treats annotated class
attributes as model FIELDS, not class constants, so this broke every
test touching either model with `AttributeError`. Fixed with
`typing.ClassVar`. Caught by actually running the test suite before
committing, not by code review.

CHANGELOG.md's "full mechanical rename... Quack* -> Zeo*" claim
(`CHANGELOG.md:38-41` at audit time) is not retroactively edited (that
0.1.0 entry is a historical, already-shipped record) -- instead amended
in place with a note pointing at a new Unreleased entry explaining the
widening, so the historical claim's inaccuracy is now documented rather
than silently true or silently false.

## 4 -- item 3 (silent mixin-import guard): investigated, NOT flipped

The charter's default framing was "flip the default to warn." Before
doing that, checked git blame per the charter's own instruction
(`git log -p` across the `quack_core` -> `zeo_core` history): the
current opt-in-silent design is a DELIBERATE walk-back from an even
stricter earlier scheme (`QUACK_ENFORCE_CANONICAL_IMPORTS=1`, a strict
import-time `ImportError` mode that existed and was explicitly removed,
labeled "Must-fix #4 - REMOVED," reasoning: "Import-time ImportError
breaks too much tooling"). That history argues against raising, not
against warning-by-default specifically -- so a naive reading says
flipping the default to warn should be safe and was worth trying.

Trying it surfaced a real, previously-latent design flaw: `zeo_core.tools/
__init__.py` (the canonical re-export site) itself imports from
`zeo_core.tools.mixins.env_init` at module scope. Because Python always
fully imports a parent package before any of its submodules, EVERY
import of anything under `zeo_core.tools.*` -- the fully correct,
documented `from zeo_core.tools import X` included -- causes the guard
module to execute as a side effect of the parent's own bootstrap. A
default-on warning fires unconditionally on the canonical path too.
Verified this is not a new-code bug: checked out the pre-existing commit
in an isolated `git worktree` (`git stash` is blocked repo-wide, per the
tool's own error pointing at this alternative) and confirmed the
ORIGINAL, unmodified code has the identical property when
`ZEO_WARN_NONCANONICAL_IMPORTS=1` is forced on -- it was silent by
default not by oversight, but because default-on is structurally
noisy given this package's own internal import shape. Two further fixes
(caller-frame inspection walking past `importlib.*` frames; a
parent-bootstrap sentinel checking `hasattr(parent, "__all__")`) were
each tried and each proven wrong by direct `python -c` reproduction
before being reverted -- both rely on distinguishing "the canonical
package's own bootstrap" from "an external non-canonical import," which
turned out to be the same event at the Python import-machinery level,
not two events a runtime check can tell apart.

Landed instead: reverted the runtime behavior to exactly its original
shape (confirmed via `git diff` showing only comment/docstring lines
changed), documented the full investigation in the module's own
docstring so a future stream doesn't repeat the same two dead ends, and
fixed the actual agent-discovery problem where it's solvable -- static
reading. Added a "DO NOT import from this module" banner to the top of
all three leaf modules (`env_init.py`, `integration_enabled.py`,
`lifecycle.py`), visible to grep/IDE navigation with zero import
required to trigger it, which is the actual failure mode the audit
named ("an agent that greps the repo tree ... gets no signal"). Added a
`CONTRIBUTING.md` note pointing at `ZEO_WARN_NONCANONICAL_IMPORTS=1` for
dev/CI use, since the audit correctly noted nothing told a user/agent to
set it.

## 5 -- items 4, 5, 2, 6 (re-exports, config quick-start, llms.txt)

**Item 4** (`zeo_core/__init__.py` re-exports): confirmed the audit's
citation exactly -- the top-level `__init__.py` was a near-duplicate of
`tools/__init__.py`'s own six-name `__all__`, docstring literally headed
"zeo_core.tools - ..." even at the package root. Re-exported
`CapabilityResult` (the one contracts symbol every example's `run()`
signature needs, named explicitly in the charter) and rewrote the
docstring to state plainly what is and isn't re-exported here, with a
pointer to README's module table for the rest -- the "say so once,
loudly, at the only place an agent's introspection actually lands"
option the audit itself offered, not a full flattening of `core`/
`integrations`/`modules` (those have no single flat symbol worth
hoisting -- confirmed by reading their own `__init__.py` files, which
are themselves empty or bare namespace docstrings with no exports at
all, same shape as `contracts`/`config` one level down).

**Item 5** (`integrations/google/__init__.py` depth): confirmed both
`GoogleDriveService`/`GoogleMailService` already exist at their
documented deeper paths (`drive/__init__.py:12-17`,
`mail/__init__.py:11-14`), matching the audit's own "NOT a drift"
framing exactly. Re-exported both (plus `DriveFile`/`DriveFolder`) one
level shallower, deliberately WITHOUT re-exporting `create_integration`
-- `drive/` and `mail/` each define their own same-named entry-point
function; re-exporting both under one name at the parent level would
silently shadow one with the other. Checked for a new hard-dependency
regression before landing: `auth.py` (already unconditionally imported
at this package level before this fix) already eagerly imports
`google.oauth2.credentials`/`google_auth_oauthlib` at module scope, so
the package already required the `google`/`drive`/`gmail` extra just to
import; `drive/service.py` and `mail/service.py` both lazily import
`googleapiclient` inside methods (not at module scope), so this fix adds
no NEW eager dependency beyond what already existed.

**Item 2** (GET-STARTED.md config quick-start): the audit's own finding
3 flagged this as "UNVERIFIED / likely false" in its own gap table,
having done no behavioral check. Ran the documented snippet in a fresh
scratch directory before touching anything: `load_config()` with no
argument does NOT raise in an empty directory (falls back to built-in
defaults) -- the audit's headline claim does not hold. The real,
confirmed-by-running defect was narrower: the quick-start's SECOND line
in the same code block (`load_config("path/to/custom_config.yaml")`) IS
a real, illustrative-only placeholder that throws if the whole block is
copy-pasted verbatim -- a different bug than described, found only by
actually running the full block, not just the first statement. Fixed by
annotating both lines honestly, rewriting the Troubleshooting section to
name which call actually raises, and adding
`examples/config_usage.py` -- verified runnable via direct execution
(not just written and assumed), the fourth example (none of the
existing three exercised `load_config()` at all, also confirmed true by
grep before writing this one).

**Item 6** (`llms.txt`): added at repo root per the audit's own
prioritization (static file over building OpenAPI generation, which was
explicitly named out of scope for this stream). Every claim in it was
cross-checked against either this stream's own just-landed commits
(items 4/5's re-export claims) or direct source reads
(`adapters/http/app.py`'s real `FastAPI(...)` construction,
`adapters/mcp/__init__.py`'s real `OperationRegistry` docstring) rather
than transcribed from memory or from the audit's prose.

## 6 -- final verification (repo-wide, after all six commits + push)

`cd /Users/rodbot/code/zeroemployeeorg/zeocore && .venv/bin/python -m
pytest tests/ -q --ignore=tests/test_integrations/ffmpeg` (ffmpeg
excluded: another stream's uncommitted-at-read-time WIP, confirmed via
`git status` and untouched by any commit in this chain) -> **2057
passed, 4 skipped, 1 failed**. The one failure
(`test_core/test_logging/test_config.py::TestConfigureLoggerFileHandler::
test_configure_logger_attaches_real_file_handler`) is confirmed
pre-existing and unrelated: `git diff --stat` against
`src/zeo_core/core/logging/` and `tests/test_core/test_logging/` across
every commit in this chain shows zero lines touched by this stream in
either path.

Full `ruff format --check src tests` -> clean (456 files). Full
`ruff check src tests` -> one finding, in
`tests/test_integrations/ffmpeg/test_service_live.py`, not touched by
this stream. Full `mypy src tests` -> 4 errors, all in
`src/zeo_core/integrations/ffmpeg/service.py` /
`tests/test_integrations/ffmpeg/*`, not touched by this stream (`git
diff --stat` confirms zero lines).

All six commits pushed: `git push origin main` succeeded (a normal
fast-forward, not force-push -- the deny list did not block it, unlike
`reset --hard`/`filter-branch`/`clean -fdx` which are unconditionally
refused per doctrine). `origin/main` HEAD ==
`18f7bf39d9c91e3be817cbb7528cd79a31de008d`, matching this SOW's own
`last_head_work_repo`.

## 7 -- resume pointer

This stream's six-item charter is complete and shipped. No
`next_three_acts` filed -- this is a natural-end SHIPPED record, not a
HANDOVER under an unfinished plan. If Master wants the s2/s5-noted
observations (integrations.google's pre-existing hard extra dependency;
the duplicated leaf-module wiring in both `zeo_core/__init__.py` and
`zeo_core/tools/__init__.py`; the unrelated logging test failure)
investigated further, that is new scope for a Rev B or a fresh stream.

**Channel audit:** all decisions/findings this session are filed in this
SOW; none live only in chat. No ruling-request opened -- no fence was
hit; the shared-working-tree hazard (s2) was navigated within this
stream's own judgment (explicit pathspecs, scoped gates), not escalated,
since RULING-206's ladder reserves escalation for judgment calls a
little, Master, and Sparring couldn't settle between them, not for "a
concurrent stream also has uncommitted files in this checkout."
