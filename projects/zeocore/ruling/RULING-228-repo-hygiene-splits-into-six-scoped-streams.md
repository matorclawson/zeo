---
ruling: "228"
title: "repo-hygiene (55 SOWs, one stream id carrying the whole repo's debt) splits into six disjoint fix-stream charters by root-cause cluster plus one dedicated lint/mypy-backlog stream, so no single chain keeps absorbing every unrelated subsystem's rot under one name"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator (in-chat, 2026-08-15, no filed artifact - CLAUDE.md s14 / RULING-109 s3: an operator instruction is not a request an artifact answers, and the honest record of that is stated provenance, not a guessed path)"
created: 2026-08-15
updated: 2026-08-15
landing_commit: self
binds: [quackverse-repo-hygiene]
genre: ruling
conformance: "six new stream ids (quackverse-cli-legacy-retire, quackverse-fs-internals-fix, quackverse-paths-resolver-fix, quackverse-contracts-media-fix, quackverse-errors-http-registry-fix, quackverse-lint-mypy-backlog) exist in org/projects/quackverse/sow/ once their first SOW is filed under this ruling's charter, each first SOW cites this ruling and lists exactly the files in its assigned cluster below, and no single stream's SOW count is allowed to silently re-absorb another cluster's files without a superseding ruling. repo-hygiene is retained for doctrine/meta work only, per s3."
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-228 - one stream cannot keep being the whole repo; split by root cause, not by who happens to be free

## 0 - THE OPERATOR'S OBJECTION, TAKEN AT FACE VALUE

`[BYTES-READ this session: fresh `pytest quack-core/tests --collect-only -q` run (19
errors, same count independently measured in the prior turn's SOW-55 closeout);
`grep -E "^ERROR|ModuleNotFoundError|ImportError"` on that output to get the full file+
symbol list; `find quack-core/src/quack_core -maxdepth 1 -type d` (confirms no
`interfaces/` package exists at all); `grep -n PathResolver
quack-core/src/quack_core/core/paths/__init__.py` (zero hits); `git log --oneline -3` on
`paths/__init__.py` (last touched by the format-lint-cleanup stream's whitespace-only
pass, not a symbol change) - establishing these are old, pre-existing architecture drift,
not a regression from anything merged today.]`

The operator pasted a live `make test` / `make lint` run showing 19 collection errors and
2252 ruff findings, and objected: **everything has been filed under one stream id,
`quackverse-repo-hygiene`, now 55 SOWs deep, and the repo looks broken everywhere.** The
objection is correct on the evidence. `repo-hygiene`'s chain has, over its life, absorbed:
doctrine/`.claude` hygiene (SOW-52/53), test-file architecture drift in `test_tools/`
(SOW-37, SOW-54), mypy cluster work (SOW-07/08/09), security-lint triage (SOW-38),
format/isort passes (SOW-36), a dead-module retirement (SOW-48, `test_prompt/`), and more
- none of these share a root cause with each other. One stream id absorbing unrelated
subsystems is exactly the failure this ruling exists to stop.

## 1 - THE SIX CLUSTERS, MEASURED FRESH THIS SESSION, NOT INHERITED FROM ANY PRIOR SOW'S CLAIM

Every one of the 19 collection errors was re-derived this session (not cited from SOW-51
or SOW-55's counts) and sorts cleanly into six independent root causes - independent
because each names a different `src/` symbol or package, in a different subsystem
directory, with no import chain crossing between clusters:

**Cluster A - `quack_core.interfaces` does not exist (10 files, 1 root cause).**
`quack-core/tests/test_cli/{test_bootstrap,test_config,test_context,test_error,
test_formatting,test_interaction,test_logging,test_options,test_progress,
test_terminal}.py` all import from `quack_core.interfaces.cli.*` - a package that is
**entirely absent** from `src/quack_core/` (confirmed: `find -maxdepth 1 -type d` lists
`tools, core, config, contracts, _dev, integrations, adapters, prompt, modules` - no
`interfaces`). Ten files, one disposition question (does a CLI layer exist under a
different name, or is this the same "architecture retired, tests never updated" pattern
RULING-118/226 already found twice): **`quackverse-cli-legacy-retire`.**

**Cluster B - `quack_core.core.fs` internals reorganized (3 files, coherent subsystem).**
`test_fs/test_operations.py` (`_operations` module missing), `test_fs/test_path_utils.py`
(`_internal.path_utils` missing), `test_fs/test_utils.py` (`_compute_checksum` missing
from `_internal`). All three are inside the SAME subsystem (`core/fs/`), plausibly the
same reorg: **`quackverse-fs-internals-fix`.**

**Cluster C - `PathResolver` missing from `quack_core.core.paths` (2 files, 1 symbol).**
`test_paths/test_resolvers.py` AND `test_integration/test_full_pipeline.py` both fail on
the identical missing name. One fix likely closes both: **`quackverse-paths-resolver-fix`.**

**Cluster D - `quack_core.contracts` media/capability surface (1 file).**
`test_contracts/test_capabilities.py` - `SlicedClipData` missing from
`quack_core.contracts`. Isolated, single-file: **`quackverse-contracts-media-fix`.**

**Cluster E - three unrelated single-symbol breaks, small enough to share one stream.**
`test_errors/test_handlers.py` (`global_error_handler` missing), `test_http/test_util.py`
(`new_id` missing from `adapters.http.util`), `test_integrations/core/
test_registry_discovery.py` (`PluginLoaderProtocol` missing from
`integrations.core.registry`). Three different subsystems, but each is a single file with
a single missing symbol - not worth three separate stream ids. Bundled as
**`quackverse-errors-http-registry-fix`**, EXPLICITLY on the condition that the
executing stream treats them as three independent findings (read each in full, sort
DELETE-vs-REWORK per SOW-37's own discipline) and does not assume a shared root cause
just because they're filed together.

**Cluster F (not a collection error - the separate, much larger body of work) - the
lint/mypy backlog.** 2252 ruff errors, full-repo, unrelated to any of A-E (collection
errors are import-time; lint errors are style/type findings on code that DOES import).
This is old, already-tracked debt (SOW-07/08/09/45/46 have chipped at pieces of it under
`repo-hygiene`) but conflating it with A-E's collection fixes is itself part of the
overload the operator is objecting to. Gets its own stream: **`quackverse-lint-mypy-backlog`.**

## 2 - WHY SPLIT BY ROOT CAUSE, NOT BY FILE COUNT OR BY WHO'S FREE

The instinct to split evenly (e.g. three streams of ~6-7 files each) would recreate the
exact problem: a stream fixing unrelated symbols in unrelated subsystems, unable to reason
about whether a fix in file 1 affects file 4. Splitting by root-cause cluster means each
stream can plausibly fix its whole scope with ONE understanding of what changed
upstream - Cluster A's ten files are very likely one src-side decision (rename, or
confirm-and-retire), not ten. This mirrors the exact discipline RULING-226's own execution
stream used successfully (read fully, sort DELETE-vs-REWORK, don't assume uniform
treatment) - it works better when a stream's charter is one coherent question, not a grab
bag.

## 3 - WHAT HAPPENS TO `repo-hygiene` ITSELF

`quackverse-repo-hygiene` is NOT retired. It remains the home for doctrine/`.claude`
hygiene, cross-cutting format/lint-config work, and genuinely miscellaneous small fixes
that don't warrant their own stream id - the kind of work SOW-52/53 (this session) and
SOW-36 (format/isort) actually were. What it STOPS being is the default dumping ground for
every subsystem-specific architecture-drift fix. Going forward, a NEW SOW proposing to fix
source-level collection/import errors outside `.claude`/doctrine/cross-cutting config
should open (or continue) one of the six clusters above, not file under `repo-hygiene`.

## 4 - CHARTER PER STREAM (what "done" means, so none of the six repeats repo-hygiene's scope creep)

Each stream's `done_when` should be collection-clean for its own files ONLY, verified by
`pytest <its files> --collect-only`, same standard SOW-37/RULING-226 already used. None of
the six is chartered to touch `make lint`/`make verify`'s style findings - that's
Cluster F's job alone. None is chartered to touch another cluster's files even if a fix
looks tempting - name it in `restaufwand`, per every prior stream's own discipline in this
chain, and let a ruling reassign it if warranted.

`quackverse-lint-mypy-backlog` (Cluster F) is explicitly NOT chartered to fix all 2252 at
once - that is unbounded scope by design. It should charter itself in ruff-rule-code-sized
or file-cluster-sized increments (the same pattern SOW-45/46's "ten ruff clusters worked"
already proved works), report progress incrementally, and is expected to be a long-running
stream, not a single SOW's worth of work.

## 5 - WHAT THIS RULING DOES NOT DO

- Does not pre-diagnose any cluster's fix. Cluster A in particular might resolve to
  "retire the tests, the CLI layer is gone" (RULING-118/226's pattern) or "the CLI moved,
  fix the imports" - that read is each stream's own, on bytes, not assumed here.
- Does not touch any source or test file. This ruling is a charter split, nothing else.
- Does not close or retroactively renumber any of `repo-hygiene`'s existing 55 SOWs - they
  stand as the historical record of what that stream did while it WAS the whole repo's
  catch-all. Only new work is redirected.
- Does not mandate spawning all six streams simultaneously - Master sequences them
  (parallel is fine, these are file-disjoint; but "chartered" does not mean "urgent," and
  the operator should get a say in priority order if they have one).

## 6 - RECEPTION

Master: spawn stream seats against clusters A-F as capacity allows, each citing this
ruling as `requested_by` in its first SOW, each stream's first act being `zeo --locate
<its own declared id> .` (a fresh chain, "NO CHAIN DIR" is the CORRECT first-run answer,
not a defect - the stream creates its own chain on first filing). Report cluster-by-cluster
progress rather than one combined status, so the operator's original objection (55 SOWs,
one undifferentiated pile) does not recur under a different stream name.

- MASTER (quackverse), 2026-08-15
