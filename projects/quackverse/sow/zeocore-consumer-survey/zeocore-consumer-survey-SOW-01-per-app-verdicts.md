---
sow: zeocore-consumer-survey
rev: a
n: 1
schema_rev: 17
incarnation: 47fac335
created: '2026-08-20'
updated: '2026-08-20'
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
last_head_sow_repo: d9d966f6
last_head_work_repo: 224d17cb
project: quackverse
requested_by: "Master spawn directive, this session: for every app under
  ducktyper-ai/, profrodai/, and zeroemployeeorg/ siblings -- Python or
  TypeScript -- does it consume zeocore directly, and if not, would a
  zeocore HTTP microservice make sense for the TS ones. Read-only, no
  edits, feeds a Master ruling on zeocore's roadmap."
done_when: |
  A Master ruling on whether zeocore should expose a TS-consumable
  microservice can cite this SOW's per-app table + adapters/http,mcp
  surface summary directly, without re-deriving stack/dependency facts
  from scratch.
restaufwand: |
  Zero implementation was in scope or attempted. If a Master ruling
  later authorizes a microservice, the concrete build-out (registering
  operations in OperationRegistry, standing up adapters/http in a
  deployed location, or building adapters/mcp from its current 0-byte
  stub) is unstarted work this SOW does not estimate.
ledger:
  - claim: 13-apps-plus-3-examples-audited-against-real-manifests-not-directory-names
    state: FINDING
    commit: zeocore@224d17c (HEAD at time of read; ducktyper-ai/profrodai/
      zeroemployeeorg app repos each cited at their own HEAD below, no
      changes made anywhere)
    check: "cd /Users/rodbot/code/ducktyper-ai/quackdistro && grep -i zeo
      pyproject.toml -> EMPTY (no zeocore dep); cd
      /Users/rodbot/code/ducktyper-ai/quackvideo && grep -i zeocore
      pyproject.toml -> 'zeocore>=0.1.0' + llms extra (s1); cd
      /Users/rodbot/code/zeroemployeeorg/zeocore && wc -c
      src/zeo_core/adapters/mcp/__init__.py
      src/zeo_core/integrations/jupytext/__init__.py
      src/zeo_core/integrations/notion/__init__.py
      src/zeo_core/integrations/database/*/__init__.py -> all 0 (s2); cd
      /Users/rodbot/code/zeroemployeeorg/zeocore/src/zeo_core/core &&
      grep -n 'OperationRegistry' registry.py -> fresh empty instance,
      nothing pre-registered (s3)"
    gate: "none -- RECON finding, verified by direct grep/wc against each
      repo's own HEAD, not make verify"
---

## 0 -- what this is

Read-only investigation, spawned by Master, into whether zeocore
(`/Users/rodbot/code/zeroemployeeorg/zeocore`, package `zeo_core`) should offer an
HTTP/microservice surface for TypeScript apps that can't embed a Python runtime, surveyed
against every real app under three org roots: `ducktyper-ai/` (6 apps), `profrodai/` (7
apps), and the `zeroemployeeorg/` example siblings (3 dirs). No files were edited anywhere.

**Prior related filing, checked before writing this**: `zeocore-integrations-gap-SOW-01`
(same date, same project, filed moments before this stream started) already surveyed the
same 13 apps' manifests/READMEs for its own question -- zeocore's integration/plugin
roadmap and MCP-server absence. That SOW's §1/§2/§4 (integration stub inventory,
`adapters/mcp` emptiness, Anthropic client currency) and this SOW's adapter findings are
**the same underlying facts, independently reconfirmed** (see ledger check s2/s3 above) --
not copied from that SOW, but landing on the same numbers because the code hasn't changed
between the two sessions. This SOW does not re-litigate that ground; it is additive on the
two things that SOW did not cover: (a) a per-app stack+dependency+verdict table including
the profrodai TS apps at source-read depth (that SOW went manifest/README-level only), and
(b) whether `adapters/http`'s existing scaffold already answers the "TS caller needs
zeocore without a Python runtime" question, and if not, what a concrete endpoint contract
would look like. Where the two SOWs' findings overlap, this one cites the shared fact once
and moves on rather than re-deriving it.

## 1 -- per-app table

| App | Org root | Actual stack (evidence) | Depends on zeocore | Verdict |
|---|---|---|---|---|
| quackdistro | ducktyper-ai | Python, Typer CLI + Pydantic (`pyproject.toml`) | No -- direct `PyDrive2`, `pypandoc` deps | should-integrate-directly |
| quackimage | ducktyper-ai | Python, Typer CLI + Pydantic, Pillow/NumPy/SciPy | Yes -- `pyproject.toml`: `zeocore>=0.1.0,<0.2` | already-integrated |
| quackresearch | ducktyper-ai | Python, Typer CLI + Pydantic + httpx | Yes -- `pyproject.toml`: `zeocore[gmail,pandoc,llms,google]>=0.1.0` | already-integrated |
| quackslides | ducktyper-ai | Python, Typer CLI + Pydantic, jupytext/nbformat | No -- still pinned to a pre-extraction `quack-core` monorepo (`# depends_on: quack-core`) | should-integrate-directly |
| quacktutorial | ducktyper-ai | Python, Typer CLI + Pydantic, jupytext/nbclient | Yes -- `zeocore>=0.1.0,<0.2` | already-integrated |
| quackvideo | ducktyper-ai | Python, Typer CLI + Pydantic + httpx | Yes -- `zeocore>=0.1.0` + `zeocore[llms]` extra | already-integrated |
| brand | profrodai | Docs-only, no manifest at all | No | not-a-fit |
| claude-code-101 | profrodai | Python, single-file teaching script on raw `anthropic` SDK | No | not-a-fit |
| profrod-site | profrodai | TypeScript, Astro 5 + React 19 + Supabase | No (writes *about* zeocore in content, no code import) | not-a-fit |
| profrodai-website | profrodai | TypeScript, Vite 6 + React 19 SPA | No | not-a-fit |
| transformation-tracker-course | profrodai | Dependency-free scaffold (Claude Code Skill + JSONL) | No | not-a-fit |
| xolo-consulting | profrodai | Python, single stdlib-only script | No | not-a-fit |
| zeo | profrodai | Docs-only course content ("ZEO Theory" pedagogy) -- name collision only, unrelated to the `zeo_core` SDK | No | not-a-fit |

**No app in this survey produced a genuine candidate-for-microservice verdict.** Reasoning
in §3.

## 2 -- what `adapters/http` and `adapters/mcp` actually expose today

Read directly, not assumed from directory names:

- **`adapters/http/`** (`zeocore/src/zeo_core/adapters/http/`) is a real, generic FastAPI
  shell -- `app.py` (`create_app()` factory, CORS, background job-cleanup task),
  `routes/health.py` (`GET /health/live`, `/health/ready`, no auth), `routes/operations.py`
  (`GET /ops` list + `POST /ops/{op_name}` synchronous invoke, behind `require_auth`),
  `routes/jobs.py` (`POST /jobs` async enqueue with idempotency-key support + `GET
  /jobs/{job_id}` poll, behind `require_auth`), plus `auth.py`, `config.py`
  (`HttpAdapterConfig`), `models.py`. **The load-bearing fact**: the pivot is
  `zeo_core/src/zeo_core/core/registry.py`'s `OperationRegistry`, and `get_registry()`
  (line 191, instantiated line 200) returns a **freshly empty** registry -- nothing in
  zeocore itself ever calls `.register()` on any integration. Confirmed directly (ledger
  check s3). This means `adapters/http` in its current state is infrastructure for
  building a microservice, not a working one -- `/ops` would list zero operations and
  `POST /ops/{anything}` would 404 today, out of the box.
- **`adapters/mcp/`** -- `adapters/mcp/__init__.py` is a 0-byte file (ledger check s2,
  independently reconfirmed from `zeocore-integrations-gap-SOW-01`'s same finding). No MCP
  server exists in any form.

So: **`adapters/http` is architecturally the right answer to "how would a TS app call
zeocore over HTTP," but it is not yet a working answer** -- it needs at least one operation
registered before it does anything. This is the central fact for the operator's question.

## 3 -- why no app clears the candidate-for-microservice bar today

Every zeocore-consuming app (quackimage, quackresearch, quacktutorial, quackvideo)
consumes it **in-process as a Python library** via `BaseZeoTool`/`ToolContext` --
e.g. `quackresearch/tools/ingest_gmail.py` calling
`zeo_core.integrations.google.mail.service.GoogleMailService` directly. That's simpler
than an HTTP boundary, and since every consumer here already has a Python runtime, there's
no forcing function.

The only apps that *would* need an HTTP path -- because they have no Python runtime -- are
`profrod-site` and `profrodai-website` (both pure TS/React). Neither one's actual workload
maps onto a zeocore capability today:
- `profrod-site` is Astro + Supabase (editorial CMS-shaped, backed by its own Postgres via
  `@supabase/supabase-js`). Zeocore's own `integrations/database/supabase/` is a 0-byte
  stub (ledger check s2) -- there is nothing on the zeocore side yet to wrap for this app
  even if the app wanted it, and the app's Supabase usage is ordinary CRUD, not a
  zeocore-domain concern (artifact contracts, LLM plumbing, document conversion).
- `profrodai-website` is a static Vite SPA with no backend workload visible in its
  source at all.

**Conclusion: not-a-fit is the honest verdict for both, not a padded microservice
recommendation.** If a genuine cross-language consumer need emerges later, the shape is
already scaffolded correctly: register the relevant integration as an `Operation` in
`OperationRegistry`, and it becomes reachable at `POST /ops/{op_name}` (sync) or
`POST /jobs` (async) for free. Concretely, if it were ever needed: wrap
`zeo_core.integrations.pandoc.service.PandocIntegration`
(`zeocore/src/zeo_core/integrations/pandoc/service.py`) as operation `pandoc.convert`,
giving `POST /ops/pandoc.convert` with input `{"source_path": str, "to_format": str}` /
output `{"output_path": str, "metrics": {...}}` -- but no surveyed app justifies building
this today. This is a sketch of the *pattern*, not a recommendation to build it now.

## 4 -- should-integrate-directly evidence (Python apps not on zeocore)

- **quackdistro** -- zero `zeo_core`/`zeocore` hits anywhere in
  `/Users/rodbot/code/ducktyper-ai/quackdistro`.
  `src/quackdistro/core/uploader/drive.py` hand-rolls `GoogleDriveUploader` on
  `pydrive2.auth.GoogleAuth` directly, duplicating zeocore's real, substantial
  `integrations/google/drive/` (2,245 lines). `src/quackdistro/core/uploader/converter.py`
  calls `pypandoc.convert_file(...)` directly, duplicating zeocore's real, substantial
  `integrations/pandoc/service.py`. This is a migration candidate, not a new-integration
  signal -- the capability already exists in zeocore fully built.
- **quackslides** -- still declares `# depends_on: quack-core` (the pre-extraction
  monorepo, not the published `zeocore` package) in `pyproject.toml`.
  `src/quackslides/notebook/converter.py` wraps `jupytext`/`nbformat` directly -- the gap
  `zeo_core.integrations.jupytext` should fill, except that module is *itself* a 0-byte
  stub (ledger check s2) -- so this is a gap on both sides, not a one-sided migration.

Both apps appear to predate the zeocore extraction and were never migrated forward, unlike
their four ducktyper-ai siblings.

## 5 -- zeocore-examples: the template that exists, and who isn't following it

- `/Users/rodbot/code/zeroemployeeorg/zeocore-examples` (HEAD `11c2920`) is the real "app
  built on zeocore" reference: `apps/data_cleaning` and `apps/metrics_tracker`, each an
  independently installable package depending on the **published** `zeocore` from PyPI
  (`apps/data_cleaning/pyproject.toml`: `"zeocore[drive]>=0.1.0"`), not a local editable
  install -- explicitly to dogfood the real external-consumer experience. Its README
  states the purpose plainly: "genuinely battle-test zeocore against real capability
  shapes." `apps/data_cleaning/src/data_cleaning/drive_tools.py` shows the canonical
  pattern: `BaseZeoTool` + `IntegrationEnabledMixin` + `ToolContext`, resolving
  `GoogleDriveService` from `ctx.services` rather than constructing it directly, returning
  `CapabilityResult.skip` (not an error) when no credential is wired.
- `zeocore-examples-verify-clone` (HEAD `7a7bd97`) and `zeocore-examples-verify-r2` (HEAD
  `11c2920`, matching current `zeocore-examples` HEAD exactly) are **not independent
  templates** -- both `git remote -v` back to the local `zeocore-examples` path; they are
  reproduction checkpoints, not design alternatives.
- Of the 13 surveyed apps, **quackdistro** and **quackslides** are the two that visibly
  should be following this pattern (mirroring quacktutorial/quackimage/quackresearch/
  quackvideo, which already do) but aren't -- see §4 for the specific duplicated code that
  direct zeocore adoption would replace.

## 6 -- surprising findings

- **Three zeocore integration subpackages are empty placeholders, not capabilities**:
  `notion` (only a 10-line Pydantic config, no client), `jupytext` (fully empty), and all
  three `database/{bigquery,sqlite,supabase}` submodules (each a 0-byte `__init__.py`).
  Any microservice sketch touching these would be wrapping code that doesn't exist yet --
  flagged so a Master ruling doesn't accidentally scope a TS-endpoint proposal around a
  capability that isn't real.
- **quackdistro's README oversells**: it advertises "AI-powered" generation, but no LLM
  client exists anywhere in its source -- `NewsletterGenerator` is template/mustache-based
  (`chevron`), not LLM-backed. Unrelated to the zeocore question, noted because it surfaced
  during the same read.
- **profrodai's `zeo` directory is a name collision, not a relationship** -- "ZEO Theory"
  pedagogical course content, zero code linkage to the `zeo_core` SDK.
- **`adapters/http`'s registry ships empty by design, not by oversight** -- worth Master
  attention specifically because it means the org's one working "call zeocore over a
  network" path currently does nothing until a consuming app registers operations into it
  -- this is the actual blocker for the operator's TS-microservice question, more than any
  missing endpoint design.

## Channel audit

All findings are filed in this SOW; no design fork (which operation to register first, MCP
vs REST, when to build a microservice with zero current forcing app) was decided by this
stream -- those are Master/operator-scope calls this investigation surfaces evidence for,
not decisions a read-only stream is positioned to make.

-- zeocore-consumer-survey, 2026-08-20
