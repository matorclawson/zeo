---
ruling: "323"
title: "Seven parallel zeocore build/research streams landed against the three prior investigation SOWs: MCP server (dual-angle, one mechanism), Anthropic client currency, six DX-legibility fixes, real read+write Notion and script<->notebook jupytext integrations, an ffmpeg-zeo wrapper, and a decisive database-scope verdict (drop bigquery, hold supabase, sqlite not urgent) - two real, independently-reproduced gate defects named and NOT fixed in this pass: an order-dependent logging test failure, and mcp/ffmpeg-zeo's Python-floor/extras gaps"
authority: master
scope: project:quackverse
status: AMENDED
supersedes:
requested_by: "operator directive, 2026-08-20, following zeocore-dx-audit-SOW-1 / zeocore-integrations-gap-SOW-01 / zeocore-consumer-survey-SOW-01"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
binds: [zeocore-mcp-server, zeocore-legibility-fixes, zeocore-anthropic-client-fix, zeocore-notion-integration, zeocore-jupytext-integration, zeocore-database-research, zeocore-ffmpeg-integration]
genre: ruling
conformance: "zeocore's origin/main carries commits ffe82466 (ffmpeg), b8b691d1 (notion merge), 3a9c1223 (jupytext merge) plus the six legibility-fix and anthropic-client-fix commits landed underneath them (aaf6b227..18f7bf39, a57455bf), all pushed and gated by Master directly (not by the streams that authored them) with a documented pass/fail per gate; a follow-up SOW exists citing this ruling and naming the logging-test-order defect and the mcp/ffmpeg extras-floor gap as scoped, separate work"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter. Does not bind zeroemployeeorg or ducktyper directly, though zeocore is consumed there."
---

# RULING-323 - seven streams, one shared checkout, two real defects surfaced and named rather than absorbed

## 0 - THE ASK

The operator, having reviewed the synthesis of three investigation SOWs (`zeocore-dx-audit-SOW-1`,
`zeocore-integrations-gap-SOW-01`, `zeocore-consumer-survey-SOW-01`), directed all identified
work to run in parallel: an MCP server (both as zeocore-as-server and as automatic MCP-nativity
for any zeocore-authored tool), the six agent-legibility fixes the DX audit named, the Anthropic
client currency fixes, real Notion (read+write) and jupytext integrations, a database-integration
research pass (explicitly research-only, no code), and an ffmpeg integration built on the org's
own `ffmpeg-zeo` PyPI package rather than the raw binary — with the operator independently
naming, and Master independently confirming before spawn, that `ffmpeg-zeo` carries no
`zeo_core` dependency and therefore no circular-dependency risk. quackdistro/quackslides
migrations were explicitly reserved to the operator's own separate streams, out of this ruling's
scope entirely.

## 1 - WHAT LANDED, BY STREAM, AS VERIFIED BY MASTER DIRECTLY (NOT AS SELF-REPORTED)

Every commit named below was independently re-fetched and re-inspected against `origin/main`
by this seat before being treated as landed — per this seat's own standing discipline that a
stream's self-report is a claim, not a receipt.

- **`zeocore-database-research`** (RECON, no code): commit `05b7764`. Verdict: drop BigQuery
  (zero consumers anywhere in the org, zero design rationale ever written); hold on Supabase
  (its only real consumer, `profrod-site`, is TypeScript and architecturally unreachable from
  zeocore's Python package while `adapters/http`'s `OperationRegistry` ships empty); SQLite
  buildable to house style but not urgent (`quackresearch` already self-serves with hand-rolled
  `sqlite3`).
- **`zeocore-anthropic-client-fix`**: commit `a57455bf`. Retired default model replaced in
  BOTH `clients/anthropic.py` and a second instance in `config.py` the source SOW's own grep
  had missed; real Anthropic-shaped tool-use passthrough; `cache_control: ephemeral` wired via
  a new `LLMOptions.cache_system_prompt` flag. 6 new mocked tests. Ollama's identical
  tools-passthrough gap found and correctly left unfixed, flagged for a follow-up.
- **`zeocore-mcp-server`**: commits `22737ab7`, `22a8d808`. The two angles the operator asked
  for collapsed into one mechanism: `register_tool()` derives an MCP tool definition
  mechanically from any `BaseZeoTool`'s type hints and writes into the same `OperationRegistry`
  `adapters/http` already reads — register once, reachable from both adapters, zero extra code
  from the tool author. Proven behaviorally: one real tool, registered once, called
  independently through a REST `TestClient` and a real in-memory MCP client, matching results.
  A docstring-inheritance leak (MRO walk in the description fallback) was found and fixed
  mid-session with a regression test, not left for a later pass.
- **`zeocore-legibility-fixes`**: commits `aaf6b227`..`18f7bf39` (6 commits). All six DX-audit
  items addressed, with two of the six corrected against the audit's own premise after direct
  re-testing rather than executed blindly: item 2's claimed unrunnable quick-start did not
  reproduce (the real bug was an unmarked placeholder path in the same doc block, fixed
  instead); item 3's instructed fix (flip the silent import-guard default) was proven
  structurally impossible via isolated-worktree testing (the canonical import path unavoidably
  triggers the same code as the non-canonical one) and was correctly not executed, with the
  underlying discoverability problem solved a different way (static banners on the leaf
  modules) and the reasoning documented in place of blind compliance.
- **`zeocore-notion-integration`**: branch `feat/notion-integration`, one commit (`3f899308`,
  rebased to `d4ceb880`), merged by Master as `b8b691d1`. Full read (`get_page`,
  `list_page_blocks`, `search`, `get_database`, `query_database`, `list_data_sources`,
  `query_data_source`) and write (`create_page`, `create_database_entry`, `update_page`,
  `append_blocks`, `update_block`) surface, following `github`'s bearer-token shape rather than
  `google`'s OAuth pattern (correct call — Notion uses a simple integration token). 113 mocked
  tests. Read the real `notion-client` SDK source to find the 2025-09-03 API's
  database→data-source model change and handled it transparently rather than leaking the
  indirection to callers.
- **`zeocore-jupytext-integration`**: branch `feat/jupytext-integration`, one commit
  (`3e37f6f4`, rebased to `63defc72`), merged by Master as `3a9c1223`. Read `quackslides`'
  actual converter source first to ground the built surface in real need
  (`jupytext.reads(fmt="py:percent")` / `jupytext.writes(fmt="ipynb")`) rather than a
  speculative API; `script_to_notebook()` matches quackslides exactly, `notebook_to_script()`
  added as the natural, documented inverse. 121 tests. Found and fixed a real gap relative to
  its own `pandoc` template (jupytext has no external binary to fail first on a missing config,
  unlike pandoc, so `initialize()` needed different handling).
- **`zeocore-ffmpeg-integration`**: commit `ffe82466`. Wraps the org's own `ffmpeg-zeo` PyPI
  package per operator directive, not the raw binary. Independently re-verified (a third time,
  counting the operator's own pre-spawn check and this seat's) that `ffmpeg-zeo` carries no
  `zeo_core` dependency via its own PyPI JSON pull and a real `uv pip install -e ".[ffmpeg]"`
  resolution — no circular dependency, confirmed three times independently, not assumed once
  and repeated. Caught two real bugs (a wrong `ffmpeg_zeo.run_recipe()` call shape, a
  cwd-captured singleton test-fixture bug) by insisting on real subprocess execution rather
  than trusting mocks alone.

## 2 - THE COORDINATION GAP THIS SEAT OBSERVED MID-ROUND, NOT AS A FAILURE BUT AS A NAMED RISK

Three of the seven spawns (`mcp-server`, `legibility-fixes`, `ffmpeg-integration`) landed their
work as sequential commits directly in the shared main `zeocore` checkout rather than in the
isolated worktrees this seat requested for all seven at spawn time; `database-research` and
`anthropic-client-fix` used direct-commit-to-checkout with careful explicit-pathspec discipline;
only `notion-integration` and `jupytext-integration` received genuine `git worktree`-isolated
branches. No file collision or lost work resulted — each stream's own commit, independently
re-inspected by this seat via `git show --stat`, touched only the files its own report claimed —
but this was closer to a collision than the isolation this seat requested was meant to allow,
and is named here so a future multi-stream round on a single repo either enforces worktree
isolation more strictly or accepts shared-checkout risk explicitly rather than by default.

## 3 - TWO REAL GATE DEFECTS, NAMED, NOT FIXED, NOT SILENTLY ABSORBED

**Defect A — `test_configure_logger_attaches_real_file_handler` is order-dependent, not
simply "sometimes fails."** Independently reproduced by this seat FOUR times across two
different worktrees and two Python versions (3.10.20 main checkout, 3.13.7 notion/jupytext
worktrees): the test passes in isolation every time, and fails deterministically as part of a
full-suite run with a `FileNotFoundError` on a nested log directory
(`nested/logdir/app.log`) that some earlier test's fixture/teardown appears to remove or fail
to create before this test's turn. This is a real, reproducible defect in the test's directory-
creation assumption under full-suite ordering — not flake, not caused by any of this round's
seven streams (confirmed present on plain, unmodified `origin/main` before any of this round's
work landed), and not fixed here because it is outside every spawned stream's charter and
outside this ruling's own scope.

**Defect B — the `ffmpeg` and `mcp` extras have real, un-reconciled floor/installation gaps.**
`ffmpeg-zeo` requires Python >=3.12; zeocore's own package-wide floor is `>=3.10`
(`requires-python` in `pyproject.toml`), so the `ffmpeg` extra cannot install at all on
zeocore's own declared minimum-supported interpreter — the ffmpeg-integration stream named this
in its own `restaufwand` rather than deciding it unilaterally, correctly. Separately, this seat
found while gating that `Makefile`'s `install-all` target's explicit extras list omits `mcp`
and `mcp-dev` entirely (both are named extras, not folded into the `all` extra either), so a
plain `make install-all` on a fresh checkout would silently skip installing the MCP server's
own dependencies. Neither gap blocks this ruling's landings — this seat gated all merges with
every relevant extra installed explicitly rather than relying on `install-all`, and confirmed
clean format/lint/mypy/tests (minus Defect A) at every merge point — but both are real,
un-charted work.

## 4 - RULED

All seven streams' work is ACCEPTED as landed on `zeocore`'s `origin/main` at `3a9c1223`. The
three prior investigation SOWs' findings are ANSWERED IN FULL by this round: every ranked item
from `zeocore-dx-audit-SOW-1` and `zeocore-integrations-gap-SOW-01` that was chartered this
round is now shipped code, not a recommendation. `zeocore-consumer-survey-SOW-01`'s per-app
verdicts stand un-actioned by this ruling (migrations are the operator's own separate streams,
per charter).

Defects A and B are NOT ruled on for a fix here — they are named, evidenced, and left for a
follow-up charter. A stream picking either up should cite this ruling's §3 rather than
re-discovering either defect from scratch a fifth time.

## 5 - WHAT THIS RULING DOES NOT DO

- Does not charter a fix for Defect A or Defect B — naming only.
- Does not touch `quackdistro` or `quackslides` — those migrations are the operator's own lane,
  explicitly excluded from every spawned stream's charter this round.
- Does not re-open the database verdict — `zeocore-database-research-SOW-01`'s recommendation
  (drop bigquery, hold supabase, sqlite non-urgent) stands as filed; no code was chartered
  against it this round by operator design.
- Does not claim the shared-checkout coordination gap (§2) caused any actual defect — it did
  not, by this seat's own direct verification of every commit's file scope. It is named as risk
  observed, not damage found.
- Does not merge or reinstate anything on any branch other than `zeocore`'s `main`.

## 6 - RECEPTION

Any stream picking up Defect A or B: cite this ruling's §3 in `requested_by`. Any stream
resuming `quackdistro`/`quackslides` migration work may cite `zeocore-consumer-survey-SOW-01`
directly (unchanged by this ruling) plus the now-real integrations this round shipped
(`notion`, `jupytext`, `ffmpeg`) as available migration targets where relevant.

- MASTER (quackverse), 2026-08-20

## AMENDMENT A (2026-08-20) - Defect A fixed, Defect B fixed, Python floor bumped to 3.13, docs landed, one new gap found

Following operator directive, three further pieces of work landed the same day, all verified
directly by this seat against real, unmodified state before merge — not accepted on
self-report alone:

**Defect A (order-dependent logging test) is FIXED, root-caused not papered over.**
`zeocore-logging-test-fix` bisected the real cause: `zeo_core.core.fs.service.get_service()` is
an `lru_cache(maxsize=1)` singleton that snapshots `Path.cwd()` at first construction anywhere
in the process; whichever test runs first (in default order, an MCP-adapter test) locks in the
real repo cwd before `test_config.py`'s `monkeypatch.chdir` ever fires, so the logging test's
file-handler resolution and the OS's actual cwd diverge. Fixed by scoping `cache_clear()` around
the affected test, matching an isolation pattern `test_standalone.py` already carried for the
identical failure mode elsewhere in the suite. Verified by this seat directly: full suite
2345/2345 passed locally (format/lint/mypy/tests all clean) AND on real GitHub Actions CI
(run `32361872190`, `verify (py3.13)` green in 1m26s) — the first fully green CI run this
session. Merged `zeocore@fc41cc96` → `025e1c03`.

**Python floor bumped to `>=3.13` (operator directive), 3.10 EOL independently verified**
(security-only since Oct 2023, full EOL Oct 2026, per devguide.python.org). Landed as
`zeocore@7adb864b`. This immediately broke CI — not from the floor bump itself, but by exposing
Defect B's other half: `Makefile`'s `install-all` target never installed the `mcp`/`mcp-dev`
extras, so a fresh CI runner couldn't resolve the MCP adapter's imports under mypy --strict.
This seat found and fixed this directly (not delegated — a one-line, well-understood, urgent fix
to already-red CI) as `zeocore@f787519a`, verified against real CI before treating it as closed.
Six of nine surveyed consumer repos/apps (`zeocore-examples` x3, `quackresearch`, `quackvideo`,
`quackdistro`) declare a Python floor below 3.13 — reported by the floor-bump stream, NOT fixed,
a real compat-break decision left open for the operator.

**Docs and tutorials landed** (`zeocore@6e6d7e90`, `zeocore-docs-tutorials-SOW-01`): README,
GET-STARTED.md, CHANGELOG.md, and llms.txt updated to the current true feature inventory; two
new worked tutorials (`docs/tutorials/mcp-server-with-claude-code.md`,
`docs/tutorials/notion-integration.md`); three new runnable examples
(`notion_usage.py`, `jupytext_usage.py`, `ffmpeg_usage.py`). This seat independently executed all
three example scripts against the real `.venv313` environment rather than accept "verified to
run" on report alone: jupytext's ran fully end-to-end with no repo pollution; notion's correctly
graceful-skipped with no `NOTION_TOKEN` set, exit 0; ffmpeg's ran a real probe/transcode/thumbnail
round-trip against real ffmpeg/ffprobe binaries, exit 0, no stray files left in the repo. Database
integration correctly NOT documented as existing, per its own research-only verdict.

**New gap found and independently confirmed by this seat, not yet fixed:** the docs stream
found, while writing accurate LLM-integration docs, that the Anthropic client's tool-use support
is request-only. `LLMResult.tool_calls` is a real, first-class field
(`zeo_core/integrations/llms/models.py:211`), but `clients/anthropic.py`'s response parsing
(around line 484-486) only ever reads `response.content[0].text` and never constructs
`tool_calls` from Anthropic's actual `tool_use` content blocks in the response. Confirmed
directly by this seat via grep of the real current source, not accepted on the docs stream's
claim alone. This means `zeocore-anthropic-client-fix`'s earlier work (RULING-323 §1) wired the
REQUEST side of tool-use correctly but left the RESPONSE side incomplete — a caller can send
tool definitions to Claude through zeocore today, but cannot receive a tool call back through
the same path. Named here, in the docs themselves (GET-STARTED.md, llms.txt), and NOT fixed in
this pass — a genuine follow-up, not a blocker on anything landed so far.

**Everything above is independently verified by this seat directly against real state — local
gates, real GitHub Actions CI, and real script execution — not accepted from any stream's
self-report without a corresponding check.**

- MASTER (quackverse), 2026-08-20
