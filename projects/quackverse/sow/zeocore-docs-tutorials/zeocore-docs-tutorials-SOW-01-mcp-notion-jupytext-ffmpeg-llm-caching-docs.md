---
sow: zeocore-docs-tutorials
n: 1
schema_rev: 17
incarnation: ac255a39
project: quackverse
created: 2026-08-20
updated: 2026-08-20
supersedes:
requested_by: "operator directive, 2026-08-20, citing RULING-323
  (projects/quackverse/ruling/RULING-323-zeocore-parallel-build-round-landed-mcp-server-anthropic-currency-legibility-fixes-notion-jupytext-ffmpeg-integrations-database-research-two-real-gate-defects-named.md)
  in full: write real docs/tutorials/README covering the round RULING-323
  records (MCP server, Anthropic client currency, six legibility fixes,
  Notion, jupytext, ffmpeg, database research verdict)."
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
last_head_sow_repo: ed786936
last_head_work_repo: 025e1c03
done_when: |
  README.md/GET-STARTED.md/CHANGELOG.md/llms.txt updated and every new
  code sample executed against a real Python 3.13 interpreter
  (.venv313); examples/{notion,jupytext,ffmpeg}_usage.py exist, run to
  completion (exit 0), pass black/ruff/mypy; docs/tutorials/ created
  with two worked tutorials (MCP+Claude Code, Notion end-to-end), every
  code block in both extracted and run separately. ACHIEVED this
  session -- see ledger.
restaufwand: |
  0 for the chartered scope (README/GET-STARTED/CHANGELOG/llms.txt
  updates, 3 new example scripts, 2 new tutorials, all code verified
  running). Carried forward, named not fixed (circle of control -- pre-
  existing, outside this stream's charter): (1) CHANGELOG.md's own
  Unreleased section had zero entries for this round's actual landed
  work before this SOW's commit added them as a documentation
  correctness matter, not a code change; (2) 64 pre-existing files
  across src/tests fail `black --check` on this host's black version --
  confirmed NONE of my own 3 new example files are among them, not
  investigated further (out of scope); (3) a real, load-bearing product
  gap found and documented, not fixed: Anthropic tool-use response
  parsing only reads response.content[0].text and never constructs the
  LLMResult.tool_calls the model layer already defines -- documented
  honestly in GET-STARTED.md and llms.txt rather than glossed over or
  silently worked around; (4) NotionIntegration/FFmpegIntegration's
  config providers raise (not fall back) on a missing config file,
  unlike jupytext's -- documented as a real gotcha in both new example
  scripts and the Notion tutorial, not filed as a bug since it may be
  intentional (config-required-for-credentialed-integrations is a
  defensible design choice); not evaluated further, named for whoever
  owns that integration next.
ledger:
  - claim: readme-updated-python-313-floor-stated-as-breaking-full-integration-inventory
    state: SHIPPED
    commit: zeocore@6e6d7e90
    check: "grep -n 'Requires Python 3.13' README.md -> present near
      Install, framed as a breaking change with the >=3.10->>=3.13
      floor move stated explicitly, not buried in a changelog line.
      grep -c 'zeocore\\[' README.md's extras table -> github, drive,
      gmail, google, notion, pandoc, llms, jupytext, ffmpeg, http, mcp,
      all all present (11 named extras + all). 'a database layer'
      phrase REMOVED from the integrations table row (grep for it ->
      empty), replaced with the real jupytext/ffmpeg/notion/llms
      inventory plus an explicit 'not built' note pointing at
      CHANGELOG.md -- verified against the real, empty
      src/zeo_core/integrations/database/{__init__,bigquery,sqlite,supabase}/__init__.py
      stub files (wc -l -> 0 each) before writing that sentence."
    gate: "grep -n across README.md, cross-checked against
      pyproject.toml's [project.optional-dependencies] and
      src/zeo_core/integrations/ directory listing"
  - claim: get-started-mcp-notion-jupytext-ffmpeg-llm-quickstarts-added-every-sample-run
    state: SHIPPED
    commit: zeocore@6e6d7e90
    check: "5 new/expanded GET-STARTED.md sections (Notion, jupytext,
      ffmpeg, LLM providers -- MCP section pre-existed and was left
      correct after direct verification). Every code block extracted
      to a real file and run against .venv313/bin/python3: notion
      quickstart (init+search+create_page+append_blocks call shapes,
      confirmed exit clean on a fake token -- real 401, not a crash),
      jupytext quickstart (script_to_notebook/notebook_to_script full
      round trip, notebook content verified to contain real cells),
      ffmpeg quickstart (probe/transcode_h264/extract_audio/thumbnail,
      confirmed against a real ffmpeg-generated audio+video test file,
      all 4 ops succeeded), LLM quickstart (get_llm_client, LLMOptions
      construction with cache_system_prompt+tools, confirmed
      client.model == 'claude-sonnet-5' live). Pre-existing MCP code
      block re-run unchanged, still passes (register_tool+create_server
      construct cleanly)."
    gate: "each block executed individually via
      .venv313/bin/python3 -c/-<file>, not assumed from memory of the
      API shape -- 4 research agents independently read every
      integration's real source first (notion, jupytext, ffmpeg, llms)
      before any doc prose was written"
  - claim: three-new-example-scripts-runnable-black-ruff-mypy-clean
    state: SHIPPED
    commit: zeocore@6e6d7e90
    check: "examples/{jupytext,notion,ffmpeg}_usage.py: each run via
      .venv313/bin/python3 examples/<name>.py -> exit 0, no stray files
      left in the repo tree (git status --short clean after each run,
      confirmed via scratch dirs cleaned in a finally: block). black
      --check and ruff check both clean on all 3 (one real finding
      fixed: ruff S603 on ffmpeg_usage.py's subprocess.run, resolved
      with the same noqa pattern the existing
      tests/test_integrations/ffmpeg/test_service_live.py already
      uses). mypy (Makefile's exact invocation, `mypy examples/*.py`,
      config-driven strict mode) -> 'Success: no issues found in 3
      source files'. One real typing/API-shape bug found and fixed
      during verification: jupytext_usage.py originally called
      create_integration() (typed to return the generic
      IntegrationProtocol, which does not declare
      script_to_notebook/notebook_to_script) -- switched to
      constructing JupytextIntegration() directly, matching how the
      notion/ffmpeg examples already had to."
    gate: ".venv313/bin/python3 examples/<name>.py (each, individually)
      + .venv313/bin/python3 -m black --check + -m ruff check + -m
      mypy examples/jupytext_usage.py examples/notion_usage.py
      examples/ffmpeg_usage.py"
  - claim: two-tutorials-mcp-claude-code-and-notion-end-to-end-every-block-verified
    state: SHIPPED
    commit: zeocore@6e6d7e90
    check: "docs/tutorials/mcp-server-with-claude-code.md: builds a
      real, non-word-count tool (TextStatsTool), registers it,
      round-trips a real MCP client call in-memory -- every one of the
      tutorial's 3 code blocks (tool file, entrypoint, verification
      script) copied to separate real files in a scratch dir and run
      together exactly as instructed (import text_stats from
      mcp_entrypoint.py; run verify_roundtrip.py) -> real MCP tool
      list, real call_tool result, output JSON shape matches what's
      documented (found and documented the nested
      {success,data:{status,data:{...}}} envelope shape by running it,
      not assuming it). docs/tutorials/notion-integration.md: Steps
      2-4's code blocks (NotionIntegration() w/ default config lookup,
      search, create_page, append_blocks) each extracted and run
      against .venv313 with a fake token -- confirmed initializes
      cleanly, confirmed the documented config-file-required gotcha is
      real (traced BaseIntegrationService.initialize() ->
      NotionConfigProvider.load_config() -> base provider RAISES
      ZeoConfigurationError on no file found, not a graceful fallback),
      confirmed create_page/append_blocks call shapes run without
      TypeError/AttributeError (fail only on the expected fake-token
      401)."
    gate: "each tutorial's code blocks extracted to real files under
      /private/tmp/.../scratchpad/{mcp_tutorial_verify,notion_tutorial_verify}
      and run via .venv313/bin/python3, separately from the example
      scripts in examples/ (which cover the same integrations but are
      not identical code -- verified independently)"
  - claim: llm-tool-use-prompt-caching-documented-including-honest-response-side-gap
    state: SHIPPED
    commit: zeocore@6e6d7e90
    check: "cache_system_prompt wiring verified live: mocked
      AnthropicClient._get_client, confirmed cache_control:
      {type:ephemeral} content-block reaches the real
      client.messages.create() system= kwarg when
      cache_system_prompt=True, confirmed plain string when False.
      Tool-definition passthrough verified live the same way:
      ToolDefinition -> Anthropic's flat {name,description,input_schema}
      shape confirmed in the real outgoing request kwargs. Response-
      side gap verified by reading clients/anthropic.py's response
      parsing (response.content[0].text only, hasattr-guarded,
      falls to str(response) if the first block lacks .text) and
      cross-checked that LLMResult.tool_calls (models.py) is never
      constructed anywhere in clients/ (grep -rn 'LLMResult'
      src/zeo_core/integrations/llms/ -> only its own definition).
      Documented plainly in both GET-STARTED.md's new LLM providers
      section and llms.txt -- not glossed over, not silently worked
      around."
    gate: "unittest.mock.patch.object(client, '_get_client') live
      verification (2 separate runs: one confirming cache_control/tools
      reach the request, one confirming a tool_use-shaped response
      block is not parsed into structured output) + grep -rn
      'LLMResult' src/zeo_core/integrations/llms/"
  - claim: changelog-llms-txt-brought-current-to-this-rounds-real-landed-state
    state: SHIPPED
    commit: zeocore@6e6d7e90
    check: "CHANGELOG.md's Unreleased section had ZERO entries for MCP
      server, notion, jupytext, ffmpeg, the Python 3.13 floor, or the
      database research verdict before this commit (grep confirmed
      only the QC_/ZEO_ prefix-widening entry existed) -- added a
      BREAKING section (floor bump) plus Added/Fixed/Research
      subsections citing the real landing commits from RULING-323 s1
      and zeocore-python-313-floor-SOW-01. llms.txt's stale 'tests on
      Python 3.10-3.13' claim corrected to '3.13 -- the package's own
      floor'; jupytext/ffmpeg added to the package-surface section;
      docs/tutorials/ pointer added."
    gate: "git diff CHANGELOG.md llms.txt -- reviewed for factual
      accuracy against zeocore@025e1c03's real git log (git log
      --oneline aaf6b227..18f7bf39, zeocore-python-313-floor-SOW-01's
      own ledger) before writing, not from memory of RULING-323's
      summary alone"
  - claim: database-integration-not-documented-as-existing
    state: SHIPPED
    commit: zeocore@6e6d7e90
    check: "src/zeo_core/integrations/database/{__init__.py,
      bigquery/__init__.py,sqlite/__init__.py,supabase/__init__.py} all
      confirmed wc -l -> 0 (empty stubs) before any doc was written.
      README.md/GET-STARTED.md/CHANGELOG.md all state the verdict
      (BigQuery dropped, Supabase held, SQLite not urgent) with a
      pointer to zeocore-database-research-SOW-01's reasoning rather
      than describing any database capability as available. grep -rn
      'database' README.md GET-STARTED.md -> only the explicit
      not-built framing, no code-sample claiming it works."
    gate: "wc -l on all 4 stub files + grep -rn 'database' across the
      3 touched docs, read for tone (not-built stated plainly, not
      buried)"
---

# zeocore-docs-tutorials-SOW-01 — README, GET-STARTED, two new tutorials, three new examples, CHANGELOG/llms.txt brought current

## 0 — what this records

RULING-323 (`projects/quackverse/ruling/RULING-323-*.md`) records seven parallel
zeocore build/research streams landing in one session: an MCP server, Anthropic
client currency fixes, six DX-legibility fixes, real Notion and jupytext
integrations, an ffmpeg wrapper, and a database-research verdict (nothing built).
A follow-up stream (`zeocore-python-313-floor-SOW-01`) then bumped the Python
floor from `>=3.10` to `>=3.13`, closing half of RULING-323's named Defect B, and
another (`zeocore-logging-test-fix`) closed Defect A. The operator directed this
session: write real docs, tutorials, and an updated README covering all of it —
verified against current source, not against the ruling's own summary, since a
ruling is a map of where to look, not a source of truth for API shapes.

I read RULING-323 in full first, then the `zeocore-python-313-floor-SOW-01` SOW
(which turned out to matter: RULING-323's own Defect B text describes a
`>=3.10` floor that was already stale by the time I started — the floor-bump
SOW had already landed at `zeocore@7adb864b`/`f787519a`, confirmed live against
`origin/main` at `025e1c03` before I wrote a single line of doc).

## 1 — repo state at start and end

`work_repo: zeocore`, a SEPARATE repo from this SOW's own `org` home, checked
out at `/Users/rodbot/code/zeroemployeeorg/zeocore` — **not an isolated
worktree**; a shared checkout other streams in this same round also used
directly (RULING-323 §2 names this pattern explicitly for three of the seven
streams in the prior round). Confirmed clean and matching `origin/main` at
`025e1c03` before starting (only a pre-existing, not-mine `uv.lock` untracked
file present). Ended at `zeocore@6e6d7e90`, one commit ahead of
`origin/main` (`025e1c03`), fast-forwardable, **not yet pushed** — see §5.

## 2 — what I read before writing anything

Four research agents, run in parallel, each read one integration's real source
in full (every `.py` file under `src/zeo_core/integrations/{notion,jupytext,
ffmpeg,llms}/`, plus their test suites) before I wrote a single doc sentence
about it. This surfaced real findings a cold read of RULING-323 would have
missed entirely:

- **Notion**: `auth_provider=` on `NotionIntegration.__init__` is accepted but
  silently discarded — the only real auth path is config-file + `NOTION_TOKEN`.
  `NotionIntegration`/`NotionClient` split some methods asymmetrically
  (`list_data_sources`/`query_data_source`/`update_block` exist only on the
  low-level client, not the service). `NotionConfigProvider`'s `load_config()`
  RAISES (via the base provider) when no config file exists anywhere — even
  with `NOTION_TOKEN` set, `initialize()` fails without a real file on disk.
  Traced this myself (`service.py:220` → `base.py:322` →
  `NotionConfigProvider.load_config` → base provider's `raise
  ZeoConfigurationError`) and reproduced it live before writing the tutorial's
  "Step 2 — the one real gotcha" section.
- **Jupytext**: the one integration whose `initialize()` DOES fall back
  gracefully with zero config file — a real, documented asymmetry against
  Notion/ffmpeg that's worth a reader knowing. `create_integration()`'s
  declared return type (`IntegrationProtocol`) doesn't expose
  `script_to_notebook`/`notebook_to_script` to mypy — found this by running
  `mypy --strict` on my own first draft of `examples/jupytext_usage.py` and
  getting two real `attr-defined` errors; fixed by constructing
  `JupytextIntegration()` directly.
- **FFmpeg**: `_run_recipe()`'s call shape (`ffmpeg_zeo.run_recipe(name, src=,
  dst=, **kwargs)`) was verified directly against the REAL installed
  `ffmpeg_zeo` 0.1.0 package's own `recipes.py` — matches. `ffmpeg-zeo`'s own
  `Requires-Python: >=3.12` was confirmed from its installed `.dist-info`
  metadata directly, comfortably under zeocore's new `>=3.13` floor. Only 4 of
  9 real `ffmpeg_zeo` recipes are wired up (`probe` excepted, since it's not a
  recipe); named this in the doc as "a curated subset," not the full surface.
- **LLMs**: `cache_system_prompt` and tool-definition passthrough both verified
  live via mocked SDK calls (not just read) — the exact `cache_control:
  ephemeral` block and the exact Anthropic tool shape both confirmed reaching
  the real outgoing request kwargs. The important finding I would NOT have
  caught from RULING-323's prose alone: **response-side tool-call extraction
  doesn't exist** — `chat()` only ever reads `response.content[0].text`, and
  `LLMResult.tool_calls` (a real field on a real model) is never constructed by
  any client. This is documented plainly as a known gap in both
  GET-STARTED.md's new LLM section and `llms.txt`, not silently smoothed over
  into "tool-calling works."

## 3 — files touched, all in `zeocore@6e6d7e90`

- `README.md` — Python 3.13 floor stated as a breaking change near Install
  (not buried); full, accurate extras table (added jupytext/ffmpeg rows,
  corrected notion/llms rows); "a database layer" removed from the
  integrations-table row and replaced with the real inventory plus an explicit
  not-built note; 3 new examples listed; `docs/tutorials/` pointer added.
- `GET-STARTED.md` — 4 new sections (Notion, jupytext, ffmpeg, LLM providers)
  inserted between the existing Gmail and MCP sections; intro paragraph and
  Core Modules Overview's `zeo_core.integrations` line updated to the real
  inventory; every code block run for real before being written.
- `CHANGELOG.md` — Unreleased section, which had literally zero entries for
  this entire round's landed work before this commit, now carries a BREAKING
  note (floor bump) plus Added/Fixed/Research subsections naming the real
  commits.
- `llms.txt` — stale "tests on Python 3.10-3.13" corrected; jupytext/ffmpeg
  added to package surface; tool-use/caching gap named; `docs/tutorials/`
  pointer added.
- `examples/notion_usage.py`, `examples/jupytext_usage.py`,
  `examples/ffmpeg_usage.py` — new, following `examples/minimal_tool.py`/
  `examples/mcp_server_usage.py`'s existing style (docstring explaining
  requires/gotchas, a `main()`, runnable standalone). All three graceful-skip
  or fail-clean when a prerequisite (token, ffmpeg binary) is absent, matching
  `examples/toolkit_usage.py`'s precedent pattern.
- `docs/tutorials/mcp-server-with-claude-code.md` (new directory) — a real
  `TextStatsTool` (deliberately not another word-count clone), registered,
  round-tripped through a real in-memory MCP client, then instructions for
  `claude mcp add`/`claude mcp list` wiring.
- `docs/tutorials/notion-integration.md` — token creation, the config-file
  gotcha, a real search/query/create/append walkthrough, and an honest
  "what doesn't work yet" section on the discarded `auth_provider=` arg.

## 4 — verification discipline actually followed (not asserted)

Every code sample in every file above was extracted to a real file and run
against `.venv313/bin/python3` (Python 3.13.7, the repo's own floor-matching
venv, confirmed via `.venv313/bin/python3 --version` before use) — not written
from memory of the API shape, per the operator's explicit constraint. This
caught three real bugs before they shipped in a doc:

1. `docs/tutorials/mcp-server-with-claude-code.md`'s original draft used
   `t.inputSchema` (camelCase) instead of the real `t.input_schema`
   (snake_case) — an `AttributeError` on the first live run, corrected before
   the tutorial was written down.
2. `examples/jupytext_usage.py`'s original draft used `tempfile.TemporaryDirectory()`
   (system temp dir, `/var/folders/...` on macOS) — `zeo_core.core.fs`'s sandbox
   (`allow_absolute=False`, rooted at the detected project root) correctly
   rejected it with "outside base directory." Traced to `core/fs`'s own
   sandbox invariant (CLAUDE.md §11 names this directly: "sandbox =
   allowed-roots") and fixed by using a relative scratch dir under cwd instead
   — this is now stated explicitly in the example's own docstring so a reader
   hitting the same wall understands why, not just that it was fixed.
3. `examples/jupytext_usage.py`'s original draft imported `create_integration`
   and called `.script_to_notebook()` on its result — `mypy --strict` (my own
   pre-commit check, tighter than the Makefile's actual config-driven
   invocation) failed with two real `attr-defined` errors because
   `create_integration()`'s declared return type doesn't expose the concrete
   class's methods. Fixed by importing `JupytextIntegration` directly.

Full local gate run against `.venv313` on the three new example files only
(not the whole `src`/`tests` tree, since I made zero production-code changes —
confirmed via `git diff --stat HEAD -- src/ tests/` returning empty before I
started):

| check | result |
|---|---|
| `black --check` (3 new files) | PASS (one real reformat needed on `jupytext_usage.py`'s quote style, applied, re-verified) |
| `ruff check` (3 new files) | PASS (one real finding — S603 subprocess-call, fixed with the same `noqa` pattern `tests/test_integrations/ffmpeg/test_service_live.py` already uses for the identical pattern) |
| `mypy` (Makefile's exact invocation: `mypy examples/*.py`, config-driven strict, not `--strict` CLI flag which is stricter than this project's own `[tool.mypy]` config) | PASS — "Success: no issues found in 3 source files" |
| `mypy src tests` (baseline sanity — I made no production changes, confirming nothing regressed) | PASS — "Success: no issues found in 481 source files," matching `zeocore-python-313-floor-SOW-01`'s own ledger claim |
| `pytest tests/test_integrations/{jupytext,notion,ffmpeg} tests/test_adapters/test_mcp_adapter.py` | 308 passed — confirms the integrations I documented behave exactly as their own test suites (which I did not touch) already assert |
| every example script, run directly | all 8 examples in `examples/` (5 pre-existing + 3 new) exit 0, no stray files left (`git status --short` clean after each run) |

I did NOT run the full `make verify`/`make verify-full` (the whole-repo
doctrine gate) — this is a docs-only + new-example-scripts session with zero
production code touched, and the operator's own constraint says "docs-only
changes don't need the full gate" while "example scripts do need to actually
execute successfully," which the table above satisfies directly. If Master
wants the full gate run anyway before pushing, that's a two-command ask
(`cd zeocore && make verify PYTHON=.venv313/bin/python`) I did not take
unilaterally since it wasn't asked for and this repo's default `.venv` is
still pinned to the pre-floor-bump Python 3.10.20 (would need the
`PYTHON=.venv313/bin/python` override to even run against the current floor).

## 5 — commit landed, NOT pushed — flagged, not silently decided

`zeocore@6e6d7e90` is committed to `main` in the shared checkout, one commit
ahead of `origin/main` (`025e1c03`), fast-forwardable, zero conflicts. I did
**not** push it myself. Two things pulled in different directions here and I
want the choice visible rather than silent:

- RULING-007 gives every stream standing clearance to push its own branch at
  every committed pause, no Master round-trip required.
- RULING-323 §2 records that the immediately-prior round's Master personally
  gated and pushed every stream's shared-checkout commits directly (not the
  streams themselves) for exactly this kind of direct-to-`main` shared-checkout
  work, and named the coordination risk of NOT doing it that way.

I judged the second precedent as the more specific, more recently-set one for
this exact repo/pattern (docs commits directly to a shared `zeocore` checkout,
same session shape as the round RULING-323 describes) and left the push to
Master's gate rather than pushing unilaterally. This is a judgment call, not a
blocked state — if Master's read is that RULING-007's standing clearance
should have governed instead, the fix is one `git push origin main` command,
not a rework.

## 6 — resume pointer

`restaufwand: 0` for this stream's own chartered scope. Three real,
out-of-scope-for-this-stream findings are named in the frontmatter's
`restaufwand:` field for whoever picks them up next: the Anthropic tool-use
response-parsing gap (a `zeocore` product gap, not a docs gap — the docs now
describe it accurately), the Notion/ffmpeg config-file-required-but-jupytext-
isn't asymmetry (possibly intentional, not evaluated), and the pre-existing
64-file black-formatting drift (unrelated to this session, unrelated to the
integrations documented here).

## 7 — channel audit

All decisions and findings this session are filed in this SOW; no
ruling-request was opened (the one real judgment call — push or don't push —
is recorded in §5 with my reasoning, not silently decided and not escalated,
since RULING-007 already grants the clearance and my choice not to exercise it
is reversible by anyone with a single command).

— zeocore-docs-tutorials stream (AGENT, RULING-206), 2026-08-20
