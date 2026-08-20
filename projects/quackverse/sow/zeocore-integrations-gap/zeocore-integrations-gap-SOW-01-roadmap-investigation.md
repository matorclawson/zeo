---
sow: zeocore-integrations-gap
n: 1
schema_rev: 17
project: quackverse
status: FINDING
lifecycle: RECON
created: '2026-08-20'
updated: '2026-08-20'
genre: sow
resolved_by: null
issue_first: true
requested_by: "Master spawn directive, this session: read-only investigation into
  which integrations/plugins zeocore should add next, and whether zeocore is
  easy for Claude Code/Cursor agents to build apps against (agent-driven
  development is the org's primary build mode for every app). Scoped
  explicitly read-only, no edits."
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
last_head_work_repo: 224d17cb
done_when: |
  A Master ruling on zeocore's integration/plugin roadmap can be written
  citing this SOW's evidence directly (file paths + line-level findings, not
  directory-name guesses) for: (1) what each of zeocore's 8 integrations
  actually does or doesn't do, (2) which are empty stubs, (3) whether an
  MCP server exists, (4) whether a plugin mechanism exists and how mature it
  is, (5) a ranked gap list grounded in actual consuming-app dependencies.
  This SOW is the terminal artifact of that investigation -- no code was
  changed, so "done" is "the evidence is filed and citable," not a build
  outcome.
restaufwand: |
  Everything named in the ranked list below is unbuilt -- this SOW is
  investigation only, zero implementation. The largest single item (MCP
  server capability) has literally zero existing code to build on
  (adapters/mcp/__init__.py is a 0-byte file) and would need its own design
  fork (which MCP SDK/transport, stdio vs HTTP, which existing
  IntegrationProtocol operations to expose as tools) before implementation
  starts. The Anthropic-client currency gap (retired default model, no
  tool-use, no prompt caching) is comparatively small and could be picked up
  directly by an implementation stream without a further design round.
ledger:
  - claim: zeocore-integrations-audited-against-actual-code-not-directory-names
    state: FINDING
    commit: zeocore@224d17cb (HEAD at time of read, no changes made)
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && wc -l
      src/zeo_core/adapters/mcp/__init__.py
      src/zeo_core/integrations/database/__init__.py
      src/zeo_core/integrations/database/bigquery/__init__.py
      src/zeo_core/integrations/database/sqlite/__init__.py
      src/zeo_core/integrations/database/supabase/__init__.py
      src/zeo_core/integrations/notion/__init__.py
      src/zeo_core/integrations/jupytext/__init__.py → all 0 lines (s1, s2);
      grep -n 'tools\\|cache_control\\|beta'
      src/zeo_core/integrations/llms/clients/anthropic.py → no matches (s3)"
    gate: "none -- RECON finding, not a code gate; verified by direct
      re-grep/wc against zeocore@224d17cb, not make verify"
---

## 0 — what this is

Read-only investigation, spawned by Master, into zeocore's (`/Users/rodbot/code/zeroemployeeorg/zeocore`,
package `zeo_core`) next integration/plugin roadmap, and specifically whether zeocore is
easy for Claude Code/Cursor agents (this org's primary build mode for every app) to build
against. No files were edited. This SOW is the citable evidence record for that ruling.

Prior related filing checked before writing this: `zeocore-extraction-SOW-01`'s own §6
priority list (2026-08-17, same repo, extraction-closeout session) covers packaging/infra
hygiene (docs site, examples depth, `py.typed` consumer-facing CI, a `0.2.0` scoped to
early-adopter friction) — it does not cover integration/plugin gaps or MCP-server capability
at all, so this investigation is additive, not a re-derivation. The `zeocore-dx-audit` chain
directory exists under this same project but has zero files filed in it — nothing to
reconcile against.

## 1 — what zeocore's 8 integrations actually do, read from the code

- **`integrations/github/`** (real, substantial — `service.py` 582 lines): full GitHub REST
  wrapper — auth (`auth.py`), issues/PRs/repos/users operations
  (`operations/{issues,pull_requests,repositories,users}.py`), a typed client
  (`client.py`). Registered as an entry point (`pyproject.toml`
  `[project.entry-points."zeo_core.integrations"]` → `github = "zeo_core.integrations.github:create_integration"`).
- **`integrations/google/`** (real, substantial): three sub-services — `mail/` (Gmail:
  send/read/attachments, `mail/operations/{attachments,auth,email}.py`), `drive/`
  (upload/download/list/folders/permissions, `drive/operations/*.py`), `calendar/`
  (directory exists but its `__init__.py` was not independently re-verified beyond
  presence — mail and drive are the two confirmed-substantial pieces). Both `mail` and
  `drive` are registered as separate entry points (`google.mail`, `google.drive`).
- **`integrations/pandoc/`** (real, substantial — `converter.py` 473 lines):
  `DocumentConverter` wrapping the `pypandoc` binary, HTML→MD and MD→DOCX operations
  (`operations/{html_to_md,md_to_docx}.py`), conversion metrics/task models. Registered
  as an entry point (`pandoc`).
  - **One correctness note surfaced by the prior extraction SOW, not this one**:
    `zeocore-extraction-SOW-01` §2 records that pandoc's validation logic used to
    string-match `"test"` in file paths as a leniency signal — a real bug, already
    fixed before v0.1.0 shipped. Not re-verified by this stream; cited for completeness
    since a reader of this SOW would otherwise not know it was already addressed.
- **`integrations/llms/`** (real, but stale — see §3 below for the Anthropic-specific
  finding): a provider-agnostic chat abstraction (`protocols.py`'s
  `LLMProviderProtocol`, `clients/{anthropic,openai,ollama,mock,base}.py`), Pydantic
  models for messages/tools/options (`models.py`), a fallback/registry layer
  (`fallback.py`, `registry.py`). Registered as an entry point (`llms`).
- **`integrations/database/`** — **empty stub**. `integrations/database/__init__.py` is
  0 bytes. Its three sub-packages (`bigquery/`, `sqlite/`, `supabase/`) each have a
  0-byte `__init__.py` and no other files. Not registered as an entry point. This is
  scaffolding, not a working integration.
- **`integrations/notion/`** — **near-empty stub**. `notion/__init__.py` is 0 bytes.
  `notion/config.py` exists and defines a 7-line Pydantic `NotionConfig` (api_key,
  database_ids) — a config shape with no service/client/operations behind it. Not
  registered as an entry point.
- **`integrations/jupytext/`** — **empty stub**. `jupytext/__init__.py` is 0 bytes, no
  other files in the directory. Not registered as an entry point.
- **`integrations/core/`** — not a service integration; this is the shared
  ABC/Protocol/registry/result-type foundation the other 7 build on (see §4).

## 2 — MCP: adapters/mcp is empty, adapters/http is the only live network-exposure story

**`src/zeo_core/adapters/mcp/__init__.py` is a 0-byte file.** The `mcp/` directory
contains nothing else. There is no MCP server, no tool-schema generation off the
`IntegrationProtocol`/`IntegrationRegistry` surface, no stdio or HTTP MCP transport —
the package name exists as a placeholder and nothing more.

By contrast, `adapters/http/` is real: `app.py`, `routes/{health,jobs,operations}.py`,
`auth.py`, `dependencies.py`, `service.py` — a FastAPI app exposing integration
operations over plain REST, gated behind the `http`/`http-dev` extras in
`pyproject.toml`. This is the only existing "call zeocore over the network" path, and it
speaks REST, not MCP. `zeocore-extraction-SOW-01` §6 item 2 already flagged this
module's test depth as thin relative to its surface, independently of this SOW.

**Verdict**: MCP-server capability does not exist in any form. Given every consuming
app in this org is built by Claude Code/Cursor, and MCP is the protocol both speak
natively for tool access, this is the single highest-leverage gap for the "agents
building apps against zeocore" half of the operator's question. The
`IntegrationProtocol`/`IntegrationRegistry` foundation (§4) is a genuinely good
substrate for this — a generic MCP server that walks the registry and exposes each
registered integration's operations as MCP tools is architecturally plausible without
redesigning the integration layer first — but zero of that wiring exists today, and
which MCP transport/SDK to build on is a real design fork, not a mechanical add.

## 3 — llms/Anthropic: provider-agnostic, but the Anthropic client is stale

`integrations/llms/` is **not** Anthropic-specific — `clients/` holds parallel
`anthropic.py`, `openai.py`, `ollama.py`, and `mock.py` implementations of the same
`LLMProviderProtocol` (`llms/protocols.py`), selected via `llms/registry.py` and
`llms/fallback.py`. This is the right shape for a shared SDK.

Reading `clients/anthropic.py` directly (not from memory) surfaces three concrete
currency gaps:

1. **Default model is retired.** `AnthropicClient.model` (line 151) falls back to
   `"claude-3-opus-20240229"` when no model is specified — a retired model, not a
   current Claude model.
2. **No tool-use wiring.** `LLMOptions.tools`/`LLMOptions.functions` exist in
   `llms/models.py` (lines 110–113) and are actively used by
   `LLMOptions.to_openai_params()` (line 179, `params["tools"] = ...`), but
   `AnthropicClient._chat_with_provider()` (`clients/anthropic.py` lines 286–388) never
   reads `options.tools` and never adds a `tools` key to its own `params` dict before
   calling `client.messages.create(...)` — tool/function calling is a first-class
   concept in the shared model layer and silently dropped for the Anthropic path
   specifically. Grepped directly for `tools`/`cache_control`/`beta` in
   `clients/anthropic.py`: no matches for any of the three.
3. **No prompt caching.** No `cache_control` blocks, no `anthropic-beta` header usage
   anywhere in the file — a real cost/latency lever for any agent-driven app making
   repeated calls with a large, stable system prompt (which is exactly this org's own
   usage pattern) is unavailable through zeocore today.

**Verdict**: a first-class Anthropic integration is not a new gap to create — the
provider-agnostic shape is already correct and shouldn't be replaced — but the existing
Anthropic client needs a currency pass (current model default, tool-use passthrough,
prompt caching) before it's trustworthy for the exact runtime pattern this org's own
apps use (agents calling Claude at runtime, not just being built by Claude).

## 4 — plugin mechanism: real, documented, and already the load-bearing path — verdict "easy"

Adding integration #9 today is **not** bespoke/copy-paste guesswork. There is a genuine,
working mechanism, already used by 5 of the 8 integrations:

- **Protocol contracts**: `integrations/core/protocols.py` defines
  `AuthProviderProtocol`, `ConfigProviderProtocol`, `IntegrationProtocol` (the minimum
  every integration must satisfy — `integration_id`, `name`, `version`, `initialize()`,
  `is_available()`), and a specialized `StorageIntegrationProtocol` for file-shaped
  services. All `@runtime_checkable`.
- **ABC base classes**: `integrations/core/base.py`'s `BaseAuthProvider`,
  `BaseConfigProvider`, `BaseIntegrationService` implement the boilerplate (config-file
  discovery across 4 fallback locations, credentials path resolution, lazy
  auto-initialization) so a new integration only implements the service-specific parts.
- **Registration is declarative, not code-wired**: `pyproject.toml`'s
  `[project.entry-points."zeo_core.integrations"]` table maps a string ID to a factory
  function (`github = "zeo_core.integrations.github:create_integration"`) — adding
  integration #9 means writing one factory function and one new line in this table.
- **Explicit, side-effect-free loader**: `integrations/loader.py`'s
  `load_enabled_entry_points()` discovers entry points, validates the factory is
  callable, validates the instance satisfies `IntegrationProtocol` (falling back to duck
  typing if `isinstance` fails on import quirks), optionally initializes, and registers
  into an `IntegrationRegistry` — with a `strict` mode that aborts cleanly on the first
  failure rather than partially loading. Nothing auto-runs on import.

**Verdict**: the mechanism is mature and low-risk to extend correctly — an agent adding
integration #9 has a clear, testable contract to implement (subclass `BaseIntegrationService`
+ satisfy `IntegrationProtocol`, register a factory under the entry-points table) rather
than reverse-engineering conventions from 7 differently-shaped existing integrations. The
gap is not the mechanism — it's that `database`, `notion`, and `jupytext` were scaffolded
into this structure and then never filled in, and none of the three are registered as
entry points despite the directories existing.

## 5 — what this org's own apps actually need (evidence for the ranked list below)

Surveyed via a read-only Explore agent across `/Users/rodbot/code/ducktyper-ai/`
(quackdistro, quackimage, quackresearch, quackslides, quacktutorial, quackvideo) and
`/Users/rodbot/code/profrodai/` (brand, claude-code-101, profrod-site,
profrodai-website, transformation-tracker-course, xolo-consulting, zeo) — manifest and
README-level only, not full codebases:

- **`profrod-site`** depends directly on `@supabase/supabase-js` + `@supabase/ssr` —
  real Postgres/auth/backend usage with no zeocore involvement at all, mapping directly
  onto zeocore's empty `database` stub (whose own `supabase/` subdirectory already
  exists as an empty placeholder — the intent was clearly there, the work wasn't done).
- **`quacktutorial`** carries its own separate optional `anthropic` dependency
  alongside `zeocore`, duplicating what `zeocore[llms]` already provides — a real
  instance of an app hand-rolling something zeocore already has, likely because the
  currency gaps in §3 pushed it to go direct.
- **`quackdistro`** depends directly on `PyDrive2` and `pypandoc` instead of
  `zeocore[google,pandoc]` — duplicates two integrations zeocore already has fully
  built; a migration candidate, not a new-integration signal.
- **`quackvideo`** correctly delegates LLM calls to `zeocore[llms]` (good precedent),
  but depends on `ffmpeg` as an external binary with no zeocore-side wrapper — a
  render/transcode capability with no current home, and video is this org's core
  product line (quackvideo, quackslides, quacktutorial, quackdistro all touch
  render/transcode/media-assembly in some form).
- **`quackresearch`** already uses `zeocore[gmail,pandoc,llms,google]` cleanly with no
  duplicated direct dependencies — the strongest existing proof the SDK works as
  intended when an integration is actually complete.

## 6 — ranked gap list (integration/plugin candidates), each grounded in §2/§3/§5 evidence

1. **MCP server capability** (`adapters/mcp/` is a 0-byte stub) — highest leverage for
   the "easier for Claude Code/Cursor to build apps against zeocore" half of the
   question; every consuming app is built by an MCP-speaking agent. See §2.
2. **Anthropic client currency pass** (retired default model, no tool-use passthrough,
   no prompt caching in `clients/anthropic.py`) — every app is built by Claude and,
   per `quacktutorial`'s own hand-rolled duplicate `anthropic` dependency, at least one
   app already needed more than the current client offers. See §3, §5.
3. **A real `database` integration, Supabase first** — `profrod-site` already depends
   on Supabase directly with zero zeocore involvement, and zeocore's own
   `database/supabase/` directory already exists as an empty placeholder for exactly
   this. See §1, §5.
4. **A media/render (ffmpeg) integration** — `quackvideo` depends on the `ffmpeg`
   binary directly with no zeocore wrapper, and video/render is this org's core
   product line across 4 of 6 ducktyper-ai apps. Net-new gap, not currently even
   stubbed. See §5.
5. **Finish or remove the `notion` stub** — currently a config model
   (`notion/config.py`) with no client/service/operations behind it and no entry-point
   registration; either complete it to the same bar as `github`/`pandoc` or delete the
   half-built scaffold so it stops looking load-bearing when it isn't.
6. **Finish or remove the `jupytext` stub** — same situation, 0-byte `__init__.py`,
   no entry-point registration, but `quackslides` (a real ducktyper-ai app) already
   depends on `jupytext`/`nbformat` directly — a live consumer exists, unlike notion.
7. **Migrate `quackdistro` off direct `PyDrive2`/`pypandoc` onto `zeocore[google,pandoc]`**
   — not a new integration, but the clearest concrete instance of an app duplicating
   fully-built zeocore capability rather than consuming it; worth flagging as
   app-side cleanup alongside the SDK roadmap, since it's evidence the SDK's existing
   surface isn't yet the obvious first reach for every app.
8. **`adapters/http`'s thin test depth** (carried forward, not discovered by this
   stream) — `zeocore-extraction-SOW-01` §6 item 2 already named this; repeating it
   here only because §2 of this SOW independently confirms `http` is still the *only*
   live network-exposure adapter today, which raises its stakes if MCP (item 1 above)
   doesn't ship soon.

## Channel audit

All findings are filed in this SOW; no MCP-vs-alternative design decision, model-currency
authorization, or `database`/`notion`/`jupytext` finish-or-remove call was made by this
stream — those are Master/operator-scope decisions this investigation surfaces evidence
for, not decisions this read-only stream is positioned to make itself.

— zeocore-integrations-gap, 2026-08-20
