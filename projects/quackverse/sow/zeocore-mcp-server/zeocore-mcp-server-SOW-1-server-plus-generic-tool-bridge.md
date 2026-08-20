---
sow: zeocore-mcp-server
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
last_head_sow_repo: 23264f6a4de4ad1179d9307377a535893cbcf78c
last_head_work_repo: 22a8d808d5f0cd1c2de7e7ed72bc7feb402914e8
done_when: |
  zeo_core.adapters.mcp exists, is importable without hard-requiring the
  mcp package (graceful ImportError stub matching adapters/http's own
  pattern), and a real BaseZeoTool round-trips a real MCP tool call
  through the real mcp SDK client -- both proven by a passing pytest run,
  not asserted from reading code. Both landed and pushed to origin/main:
  cd /Users/rodbot/code/zeroemployeeorg/zeocore && git log origin/main -1
  --format=%H -> 22a8d808d5f0cd1c2de7e7ed72bc7feb402914e8 (this SOW's own
  last_head_work_repo).
restaufwand: |
  0 in this stream's own charter (both angles shipped, tested, documented,
  pushed). Named explicitly OUT of scope, for a future stream/ruling: (1)
  SSE/streamable-HTTP MCP transports (only stdio's run() convenience
  wrapper shipped; create_server()'s own run_sse_async()/
  run_streamable_http_async() are reachable but not wired to a CLI entry
  point); (2) no consuming app (quackresearch, quackvideo, etc.) has
  actually called register_tool() on its own tools yet -- this SOW ships
  the mechanism, not its adoption; (3) zeocore-integrations-gap-SOW-01's
  own ranked list items 2-8 (Anthropic client currency -- landed by a
  concurrent stream mid-session, see below; database/notion/jupytext
  stubs; ffmpeg integration -- also landed concurrently mid-session) are
  untouched by this stream, as chartered.
ledger:
  - claim: mcp-server-and-generic-tool-bridge-shipped
    state: SHIPPED
    commit: zeocore@22737ab7
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && .venv/bin/python
      -m pytest tests/test_adapters/test_mcp_adapter.py -v -> 21 passed
      (20 at the 22737ab7 landing, +1 at 22a8d808 for the docstring-MRO
      regression); .venv/bin/python -m mypy src/zeo_core/adapters/mcp/
      tests/test_adapters/test_mcp_adapter.py examples/mcp_server_usage.py
      -> Success: no issues found; .venv/bin/python -m ruff check (same
      paths) -> All checks passed; .venv/bin/lint-imports -> Contracts: 4
      kept, 0 broken; .venv/bin/python examples/mcp_server_usage.py ->
      runs end to end, prints a real word_count/char_count result over a
      real mcp.Client call."
    gate: "not make verify (repo-wide gate has 10 pre-existing failures
      and 89% coverage from OTHER concurrent streams' in-flight
      uncommitted work at read time -- see s6 below); scoped instead to
      ruff+mypy+import-linter+pytest run against exactly the files this
      commit touches, all clean"
  - claim: docs-and-example-shipped
    state: SHIPPED
    commit: zeocore@22a8d808
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && python
      examples/mcp_server_usage.py -> real output (word_count: 6,
      char_count: 40 for the example's own fixture string); GET-STARTED.md
      and README.md both name adapters.mcp for the first time (grep -c
      'adapters.mcp\\|zeocore\\[mcp\\]' GET-STARTED.md README.md -> both
      nonzero, was 0/0 before this stream, confirmed by the DX audit
      finding this SOW cites in s1)"
    gate: "not make verify (same reason as the ledger entry above);
      scoped to ruff+ruff format+mypy on the touched doc-adjacent source
      file (tool_adapter.py) plus a direct run of the new example script,
      both clean/successful"
---

# SOW -- zeocore-mcp-server -- Rev A: MCP server + generic tool bridge, shipped

## 0 -- what this is, and why it's `status: SHIPPED` on the FIRST filing

This is a new stream (`sow-lint --locate zeocore-mcp-server` found no
chain dir; `--inbox` found zero rulings addressed to this stream by name).
Real implementation work was chartered directly -- not investigation --
and it landed, tested, and pushed to `origin/main` inside this one session,
so the first filing is the SHIPPED record rather than a DESIGN/DRAFT that
a later rev would promote. Per the sow-authoring skill's own status enum,
`SHIPPED` is correct here, not softened to "done."

## 1 -- charter and prior evidence (read in full before writing code)

Three prior read-only investigations, all in this same `sow/` tree, all
independently flagged the same gap:

- `zeocore-dx-audit-SOW-1` (agent-legibility recon): defect (2) --
  `zeo_core/src/zeo_core/adapters/mcp/__init__.py` was a 0-byte file, no
  stub, no `ImportError` guard, no `mcp` extra, presented as a peer of the
  real, working `adapters/http` in every doc listing the package tree.
- `zeocore-integrations-gap-SOW-01`: ranked gap #1, "MCP server capability
  ... highest leverage for the 'easier for Claude Code/Cursor to build
  apps against zeocore' half of the question."
- `zeocore-consumer-survey-SOW-01`: independently reconfirmed the same
  0-byte fact (s2 of its own ledger) and additionally established that
  `adapters/http`'s `OperationRegistry` ships **empty by design** --
  nothing in zeocore itself ever calls `.register()` -- which is the load-
  bearing fact this stream's own design decision rests on (s3 below).

All three were read in full before any code was written. Their citations
above are this stream's own re-verification of the same file:line facts,
not a re-derivation from scratch.

## 2 -- the two angles, and how they turned out to be ONE mechanism

The charter named two "complementary" angles. Reading `core/registry.py`
and `adapters/http/routes/operations.py` in full (not assumed from
directory names, per the charter's own instruction) showed they are not
actually two separate builds -- they converge on one registry:

**Angle 1 (zeocore-as-MCP-server)**: `adapters/mcp/server.py`'s
`create_server()`/`run()` walk `zeo_core.core.registry.OperationRegistry`
-- the exact same registry `adapters/http` already reads from -- and
expose each registered `Operation` as an MCP tool, building a
flattened-signature Python function per operation (via
`inspect.Signature` built from `op.request_model.model_fields`) so MCP
derives an `inputSchema` matching the operation's real parameters, not an
opaque single `request` object. Mirrors
`adapters/http/routes/operations.py`'s own list-and-invoke shape (`GET
/ops` -> `list_tools()`, `POST /ops/{name}` -> `call_tool()`).

**Angle 2 (zeotools-are-MCP-native-by-default)**: `adapters/mcp/
tool_adapter.py`'s `register_tool()` takes any `BaseZeoTool` instance and
mechanically derives an `Operation` from it: `typing.get_type_hints(
tool.run)` resolves the tool's own `request` parameter's concrete Pydantic
model (the same type hint every tool author already writes for their own
type checker -- verified directly: `typing.get_type_hints(
WordCountTool.run)` on `examples/minimal_tool.py`'s real tool resolves
`{'request': WordCountRequest, 'ctx': ToolContext, 'return':
CapabilityResult[WordCountResponse]}` with zero tool-side changes), wraps
`tool.run` (plus `initialize`/`pre_run`/`post_run` if present, so the
runner-lifecycle contract from `zeo_core.tools.mixins.LifecycleMixin`
still fires) into the `Callable[[TRequest], TResponse]` shape
`Operation` expects, and calls `registry.register(...)`.

**Because `register_tool()` writes into `OperationRegistry` and
`create_server()` reads from `OperationRegistry`, registering a tool ONCE
makes it reachable from BOTH adapters/http and adapters/mcp for free.**
This was the charter's own instruction ("follow the existing
OperationRegistry pattern... rather than inventing a parallel
registration mechanism") and it turned out to collapse the two angles
into one mechanism rather than two parallel builds -- not by assumption,
proven behaviorally in s4 below.

## 3 -- the `mcp` package version fork (a real design decision, not a default)

`pip install mcp` currently resolves **2.0.0**, not the widely-documented
1.x line (`mcp.server.fastmcp.FastMCP`). Read directly from the installed
package's own metadata (not from memory): `mcp`'s own README states 2.x is
a "major rework" for the 2026-07-28 MCP spec, that `mcp.server.fastmcp.
FastMCP` is gone (replaced by `mcp.server.MCPServer`), and recommends
callers not yet migrated pin `<2`.

Decision: target `mcp>=2.0.0,<3` deliberately (`pyproject.toml`'s new
`mcp`/`mcp-dev` extras), not whatever the day's `pip install mcp` happens
to resolve. zeocore is pre-1.0 with zero existing MCP callers to break, so
it takes the actively-developed line rather than the legacy-maintenance-
only 1.x branch. This is a real fork with a real cost (most 1.x-era
tutorials/training-data reference `FastMCP`, which will 404 against this
version) -- named explicitly here rather than silently picked, per the
charter's own emphasis on verifying rather than assuming SDK shape.

## 4 -- behavioral verification (not read-and-assume)

Four separate real round trips were run, not just unit-tested in
isolation:

1. **A real tool, registered, called through the real MCP client,
   in-memory.** `WordCountTool` (byte-identical to
   `examples/minimal_tool.py`'s own tool) registered via `register_tool()`,
   exposed by `create_server()`, called via `mcp.Client(server)` ->
   `call_tool("word_count", {"text": "the quick brown fox jumps"})` ->
   correctly returned `{word_count: 5, char_count: 25}`.
2. **The SAME registered operation, called through BOTH adapters, same
   registry instance.** `create_app(registry=registry)` (adapters/http,
   untouched by this stream, read only) and `create_server(registry)`
   (adapters/mcp, new) both invoked against the identical `WordCountTool`
   registration -- `POST /ops/word_count` and `call_tool("word_count",
   ...)` returned matching `{word_count: 3, char_count: 17}` for the same
   input. This is the "no parallel mechanism" claim proven behaviorally,
   not just read off the two files' shared import.
3. **Error paths.** A missing required field surfaces as `is_error: True`
   with a real pydantic validation message (not a crash); a tool whose
   `run()` has no type hint, or a non-`BaseModel` type hint, on `request`
   raises `ToolAdapterError` at REGISTRATION time (fail fast, not a
   confusing runtime 500).
4. **The docs' own snippet, lifted verbatim.** GET-STARTED.md's "Exposing
   Tools as an MCP Server" code block was independently executed byte-for-
   byte (see s5) before being committed, and `examples/mcp_server_usage.py`
   runs standalone with real printed output.

All four were run against the real `.venv` (mcp 2.0.0, fastapi 0.141.1,
pydantic 2.13.4 -- not assumed compatible, actually installed and
imported). Commands and raw output are in this stream's own session
transcript; the pytest suite (`tests/test_adapters/test_mcp_adapter.py`,
21 tests) re-proves the same four behaviors as a permanent, re-runnable
gate rather than a one-off transcript.

## 5 -- one real defect found and fixed while writing the docs (self-correction)

While verifying GET-STARTED.md's own snippet would work if a reader lifted
it verbatim, `register_tool()`'s description-fallback (`inspect.getdoc(
tool.__class__)`) was found to walk the MRO: a concrete tool with NO
docstring of its own was silently inheriting `BaseZeoTool`'s own class
docstring ("Base class for all doctrine-compliant tools...") as its MCP
tool description -- mislabeling the tool to whatever agent reads it over
MCP. Not a hypothetical: reproduced directly by running the GET-STARTED.md
snippet's own minimal `WordCountTool` (deliberately undocumented, matching
what a reader copy-pasting the doc's own example would produce) and
inspecting the resulting `Tool.description` field.

Fixed to read `tool.__class__.__dict__.get("__doc__")` (own docstring
only, no MRO walk) through `inspect.cleandoc()` for the same indentation
normalization `getdoc()` would have applied. New regression test:
`test_description_is_honestly_empty_when_tool_has_no_own_docstring`. Named
here explicitly per the sow-authoring skill's own guidance on
self-correction: catching your own defect mid-session and fixing it before
filing is the expected move, not something to bury.

## 6 -- the shared working tree: what is and is not this stream's work

`/Users/rodbot/code/zeroemployeeorg/zeocore` had substantial OTHER
streams' uncommitted work in the same working tree throughout this
session -- an in-flight `ffmpeg` integration (9 of `make test`'s 10
failures live there), a `config_usage.py` example, `contracts/envelopes`
changes, `tools/mixins` edits, and (confirmed by `git log`) a concurrent
commit `a57455bf` "fix: retired Anthropic default model, wire tools +
prompt-caching passthrough" that landed the Anthropic-currency gap
`zeocore-integrations-gap-SOW-01` §3 flagged, mid-session, from a
different actor entirely.

Because of this, `make verify`/`make test` were NOT used as this stream's
own gate -- running them would report OTHER streams' pre-existing
failures (10 failed, 89% coverage, both confirmed via `git status
--short` to trace to files this stream never touched) as if they were
this stream's own regression. Instead: `ruff check`/`ruff format --check`/
`mypy --strict`/`lint-imports`/`pytest` were run scoped to exactly the
files this commit touches, all clean, and BOTH commits were staged by
**explicit pathspec** -- including a hand-built partial patch
(`git apply --cached`) to stage only this stream's own hunk of
`pyproject.toml`, since that file had a second stream's `ffmpeg` extra
interleaved in the same uncommitted diff. `git log origin/main..HEAD`
was enumerated immediately before each of the two pushes (RULING-001's
own push-scope-guard discipline) and showed exactly one commit ahead
each time -- this stream's own, never a bystander commit swept in.

## 7 -- files changed (zeocore repo, both commits pushed to origin/main)

- `src/zeo_core/adapters/mcp/__init__.py` -- graceful-import stub
  (0 bytes -> real content), mirrors `adapters/http/__init__.py` exactly.
- `src/zeo_core/adapters/mcp/server.py` -- new. `create_server()`/`run()`.
- `src/zeo_core/adapters/mcp/tool_adapter.py` -- new. `register_tool()`,
  `build_tool_context()`, `ToolAdapterError`.
- `pyproject.toml` -- new `mcp`/`mcp-dev` extras (own hunk only, staged by
  hand-built patch per s6).
- `tests/test_adapters/test_mcp_adapter.py` -- new, 21 tests.
- `examples/mcp_server_usage.py` -- new, runnable end to end.
- `GET-STARTED.md` -- new "Exposing Tools as an MCP Server" section, `mcp`
  extra in Optional Dependencies, `zeo_core.adapters` row in Core Modules
  Overview (previously absent entirely).
- `README.md` -- `zeocore[mcp]` extras row, adapters description updated,
  examples list entry.

Two commits, both pushed and confirmed on `origin/main`:
`zeocore@22737ab7` (server + bridge + pyproject extras),
`zeocore@22a8d808` (docs + example + the description-MRO fix).

## 8 -- explicitly out of scope, not attempted

- No SSE/streamable-HTTP MCP transport wiring (only the `run()`
  stdio convenience path ships; `create_server()`'s own
  `run_sse_async()`/`run_streamable_http_async()` are reachable on the
  returned `MCPServer` object but nothing calls them from a CLI entry
  point).
- No consuming app (`quackresearch`, `quackvideo`, etc.) was touched --
  this SOW ships the mechanism, not its adoption by a real app's own
  tools.
- `adapters/http/` was read only, per the charter's explicit constraint,
  never edited.
- `zeocore-integrations-gap-SOW-01`'s ranked items #3-8 (database/notion/
  jupytext stubs, `quackdistro` migration) are untouched, as chartered.

## Channel audit

All decisions this session (the `mcp` 2.x version fork, the
one-registry/two-adapters collapse, the description-MRO fix) are filed in
this SOW; none live only in chat. No ruling-request was opened -- the
charter was direct implementation work, not an open design fork needing
Master/Sparring adjudication, and the one real design decision found
mid-session (the mcp package version) was resolved by this stream on its
own evidence (the package's own README) rather than escalated, since it
was mechanical/structural per this stream's own scope, not cross-project.

-- zeocore-mcp-server, 2026-08-20
