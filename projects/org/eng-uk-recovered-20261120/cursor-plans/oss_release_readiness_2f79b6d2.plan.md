---
name: OSS release readiness
overview: "Keep package version 0.5.0 and make the capability-consolidation branch adoption-ready: a README that leads with the canonical `@capability` surface, user-facing docs for the new APIs, runnable examples (including migrating broken `quack_core` samples), changelog/release-notes polish, and standard OSS files (SECURITY.md, PyPI metadata)."
todos:
  - id: readme
    content: Rewrite README hero, status, module table, examples index, and links for 0.5.0
    status: completed
  - id: docs
    content: Expand GET-STARTED Capabilities section; update contracts README/EXAMPLES; add docs/README.md and capability-authoring tutorial; refresh llms.txt
    status: completed
  - id: examples
    content: Migrate or delete quack_core examples; add llm_tools, tool_to_capability, and guard examples
    status: completed
  - id: changelog-meta
    content: Expand CHANGELOG 0.5.0 + compare links; polish RELEASE_NOTES; align pyproject description/URLs
    status: completed
  - id: oss-files
    content: Add SECURITY.md; update CONTRIBUTING for existing releases and runnable examples policy
    status: completed
isProject: false
---

# ZeoCore 0.5.0 OSS adoption readiness

Package version stays **0.5.0** (`pyproject.toml` + `zeo_core.__version__`). Contracts stay **1.1.0**. Work is documentation, examples, metadata, and a SECURITY policy — not another feature drop.

## Positioning (what adopters should learn first)

ZeoCore is the canonical **capability-authoring and capability-contract** library: namespaced `CapabilityId`, `@capability` functions, `CapabilityRegistry`, `invoke_sync` / `invoke_async`, OpenAI projection, HTTP/MCP binding. `BaseZeoTool` remains supported.

```mermaid
flowchart LR
  author["@capability or BaseZeoTool"] --> bound[BoundCapability]
  bound --> registry[CapabilityRegistry]
  bound --> invoke["invoke_sync / invoke_async"]
  invoke --> result[CapabilityResult plus Outcome]
  bound --> http[HTTP or MCP]
  bound --> openai[adapters.llm_tools]
```

Do **not** promote [docs/reports/capability-symbol-audit.md](docs/reports/capability-symbol-audit.md) or the Sovereign Agent readiness report as end-user docs. Add a one-line “maintainer/ecosystem” banner on those files and index them only from [docs/README.md](docs/README.md).

## 1. README — first impression

File: [README.md](README.md)

- Lead the hero example with `@capability` + `invoke_sync` (same shape as [examples/capability_authoring.py](examples/capability_authoring.py)). Keep a short `BaseZeoTool` snippet as “class tools still work.”
- Fix stale copy: “just published its first release” → honest **0.5.0 / beta** status; test count **~2490**, coverage 90% floor; remove duplicate `zeo_core.adapters` table row.
- Link [GET-STARTED.md](GET-STARTED.md), [llms.txt](llms.txt), [src/zeo_core/contracts/README.md](src/zeo_core/contracts/README.md), [SECURITY.md](SECURITY.md), `make verify` via CONTRIBUTING.
- Examples list: drop broken files until rewritten; add the new capability examples below.
- Optional: `uv pip install zeocore` next to pip.

## 2. GET-STARTED and contract docs

File: [GET-STARTED.md](GET-STARTED.md)

Add a dedicated **Capabilities** section after Core Modules (not only at the bottom):

- Identity: `namespace.name@semver` (`CapabilityId`)
- Authoring: `@capability` vs `BaseZeoTool` + `tool_to_capability`
- Registry, `invoke_sync` / `invoke_async`
- `CapabilityOutcome` vs `CapabilityStatus` (`.ok` / `.fail` / `.skip` / `.unavailable`)
- `RequestGuard` vs Pydantic validation
- `CapabilityManifest` + `project_openai_tool` (schema refusal, not silent strip)
- `register_capability_operation` for HTTP/MCP
- Catalog (`zeo_core.tools.catalog`) as **reference implementations**, not public API
- `zeo_core.tools.compat.sovereign_style_capability` as **transitional**, not canonical
- `zeo_core.contract_pack` one-liner for ecosystem consumers
- Plugin discovery: entry-point group `zeo_core.capabilities`

Rewrite the Core Modules blurb for `zeo_core.tools` so `@capability` / registry appear there, not only under Extending.

Files: [src/zeo_core/contracts/README.md](src/zeo_core/contracts/README.md), [src/zeo_core/contracts/EXAMPLES.md](src/zeo_core/contracts/EXAMPLES.md)

- Point to `capability_authoring.py`.
- Add short EXAMPLES.md snippets for `CapabilityId`, `CapabilityDefinition` / `CapabilityManifest`, `CapabilityOutcome`, `RequestGuard`, `CapabilityInvocationRecord`.

File: [llms.txt](llms.txt)

- Update example index, quality-bar numbers, package-surface notes for `adapters.llm_tools` and `contract_pack`.
- Point agents at the new tutorial.

New: [docs/README.md](docs/README.md) — tutorials vs maintainer reports.

New tutorial: [docs/tutorials/capability-authoring.md](docs/tutorials/capability-authoring.md) — define → register → invoke → project OpenAI → bind HTTP/MCP. Short; code lives in examples.

## 3. Examples — runnable, `zeo_core` only

Policy stays: `python examples/<name>.py` actually runs.

**Rewrite (currently import `quack_core` and fail for adopters):**

- [examples/toolkit_usage.py](examples/toolkit_usage.py) — `zeo_core`, `BaseZeoTool`, existing lifecycle/Drive pattern
- [examples/http_adapter_usage.py](examples/http_adapter_usage.py) — current `zeo_core.adapters.http` API; optionally register via `register_capability_operation`
- [examples/explicit_plugin_loading_example.py](examples/explicit_plugin_loading_example.py) — `zeo_core.modules`

**Delete or stop listing as user examples** (not adoption-critical): `examples/config_tooling_test.py` (dev script) and `examples/tools/*` (`echo_tool.py`, `minimal_runner.py`, `run_echo_on_file.py`) unless a cheap migrate keeps them useful. Prefer **delete** stale `quack_core` orphans so README’s “every example is runnable” is true.

**New (0.5.0 surface):**

- `examples/llm_tools_usage.py` — `project_openai_tool` from a registered capability; print compatibility / refusal
- `examples/tool_to_capability.py` — class tool → `tool_to_capability` → invoke
- Extend [examples/capability_authoring.py](examples/capability_authoring.py) or add `examples/capability_guards.py` — a `RequestGuard` that rejects invalid input *before* the handler

Do **not** add Drive/Gmail/LLM integration scripts unless they are needed to make GET-STARTED snippets honest; Calendar/Notion already cover that pattern.

## 4. Changelog, release notes, version (no bump)

- Keep **0.5.0** dated **2026-08-23**. Expand the [CHANGELOG.md](CHANGELOG.md) `0.5.0` entry to match repo style (evidence, example links, Compatibility, Named-not-fixed if any). Add footer compare links for `[0.4.0]` and `[0.5.0]` (currently only 0.1–0.3).
- [RELEASE_NOTES.md](RELEASE_NOTES.md): one sentence at the top — announcement vs Keep-a-Changelog history. Add a short **adopter path** (install → `@capability` example → GET-STARTED Capabilities → HTTP/MCP).
- [pyproject.toml](pyproject.toml): `description` currently says “media production tools”; align with README (“typed capability-authoring framework”). Keywords: add `capabilities`, `tools`. `[project.urls]`: Documentation, Changelog.

## 5. OSS hygiene

- New [SECURITY.md](SECURITY.md): supported versions (0.5.x), how to report (GitHub Security Advisories / email already in pyproject authors), no public issue for vulns.
- [CONTRIBUTING.md](CONTRIBUTING.md): drop “before the very first release” framing; require examples to import `zeo_core` and be runnable; keep the existing bump-both-version-fields release checklist (no bump this round).
- Link SECURITY from README Project links.

## 6. Out of scope

- No package version bump, no `CONTRACTS_VERSION` bump, no Sphinx site, no PyPI publish/tag (maintainer release flow after merge).
- No moving Sovereign Agent code into this repo.

## Verification

- Run rewritten/new examples (`python examples/<file>.py`) for files that need no credentials.
- Grep `examples/` for `quack_core` / `BaseQuackTool` — zero hits in shipped examples.
- Spot-check README/GET-STARTED/llms.txt links and test-count claims against current suite size.
