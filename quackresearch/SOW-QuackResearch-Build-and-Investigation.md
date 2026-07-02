# SOW — QuackResearch: the first QuackTool (build spec + five investigation lanes)

**Status:** 🟡 PROPOSED. **Goal:** build QuackResearch — the QuackTool that composes QuackVerse's Gmail + pandoc + LLM integrations to turn a day's AI newsletters into the JSON the HUD consumes. **Shape:** a `BaseQuackTool` subclass, invocation-agnostic (no orchestrator baked in). **Method:** this SOW runs in two acts — **Act 1** is five parallel investigation lanes that answer what we don't yet know (the repo has never run end-to-end; the cards found structural warts but couldn't run the code); **Act 2** is the build, which becomes fully specified once Act 1's answers land.

> **Why Act 1 exists:** the directory cards documented *structure*, not *behavior*. Three QuackResearch-critical integrations carry known question marks — the `llms/service/` half-finished refactor, `pandoc`'s test-coupling, and the repo not installing clean. Writing a build spec over unverified integrations would be guessing. Each lane below is scoped to one submodule, owned by a Claude with that submodule's context, and returns **facts** that fill this SOW's `[ANSWER NEEDED]` slots. Lanes are independent — run all five in parallel.

---

## The invariant that makes this safe (read first)

**QuackResearch is invocation-agnostic.** It subclasses `BaseQuackTool` and implements `run(request, ctx) -> CapabilityResult`. It does **not** know or care what calls it — n8n, Temporal, an MCP wrapper, a cron line, a manual `python -m`, or the runner directly. The orchestrator is a **deferred, swappable outer layer**, chosen later; the tool is the asset. Do not build any orchestration into QuackResearch. (Ruling, banked: the orchestrator decision is deferred; when cadence is needed it starts boring — a scheduled headless run — and agentic orchestration is earned by a working daily loop, not built ahead of it. This job is a pipeline with an LLM inside one step, not an agentic task.)

**The critical path does not run daily.** The first published HUD needs **one** content instance, produced **once**. So QuackResearch's first proof is a single successful run producing one valid JSON — not a scheduler, not a daily loop. Cadence is the second comic, not the first.

---

# ACT 1 — Five investigation lanes (parallel; each returns facts to this SOW)

Each lane: a Claude with the submodule's context, using the relay (operator runs read-only recon and, where noted, a real invocation; pastes results). Each returns a short findings doc answering its questions. **No lane changes code in Act 1** — this is reconnaissance and, where safe, running-to-observe.

## Lane 1 — LLMs integration (the highest-risk dependency)
*Owner: the Claude with `integrations/llms/` context.*
The editorial step (select + summarize) runs on this, and the card flagged a half-finished refactor. Answer:
- **Which `LLMIntegration` actually resolves** when you call `create_integration()` / `get_llm_client()` — the monolithic one in `service/__init__.py`, or the split-out `service/integration.py`? Confirm from an actual import/call, not from reading.
- **Does the resolved path work end-to-end** for a single prompt → completion against Anthropic (the intended provider)? Run the smallest real call you safely can (with a test key from env, never hardcoded).
- **Is the split-out `service/` (integration.py/initialization.py/operations.py) dead code, or a migration in progress?** Should QuackResearch avoid it entirely, or is it the intended future path?
- **What is the exact call signature** QuackResearch should use to send a corpus + get a structured response? (messages, options, model selection, how the response comes back.)
- **`[ANSWER NEEDED → fills Act 2 §4]`**: the concrete `llms` API QuackResearch calls, and whether any fix/route-around is required first.

## Lane 2 — Gmail integration (acquire)
*Owner: the Claude with `integrations/google/mail/` context.*
QuackResearch's first stage pulls the day's newsletters. Answer:
- **The exact API** to authenticate and **list + fetch** messages by label + date window (the operations under `google/mail/operations/`). What does a fetched message look like — raw HTML body accessible?
- **How auth/credentials are supplied** (env, config provider, credentials file) and what the operator must have in place for a real run.
- **Does a real fetch work today** against a test inbox — or are there warts (the card noted the integrations are "complete" but nobody's run them end-to-end)? Run the smallest real list+fetch you can.
- **`[ANSWER NEEDED → fills Act 2 §4]`**: the concrete `google.mail` API QuackResearch calls to get the day's newsletter HTML.

## Lane 3 — Pandoc integration (reduce)
*Owner: the Claude with `integrations/pandoc/` context.*
Stage 2 converts newsletter HTML → markdown to cut tokens. The card flagged test-coupling via `inspect.stack()` in `operations/html_to_md`. Answer:
- **Does `html_to_md` produce correct markdown when called from NON-test code?** The `inspect.stack()` branching means "passes tests" ≠ "works in prod" — run it on a real newsletter HTML file from outside any test and confirm the output is real, not a canned test value.
- **The exact call signature** QuackResearch uses for HTML→markdown.
- **Is the `inspect.stack()` coupling a blocker** (does it misbehave in prod) or just a smell (works, but ugly)?
- **`[ANSWER NEEDED → fills Act 2 §4]`**: the concrete `pandoc` API QuackResearch calls, and whether the test-coupling needs fixing before use.

## Lane 4 — Tool authoring + the runner (how QuackResearch is built and run)
*Owner: the Claude with `tools/` + `quack-runner/workflow/` context.*
QuackResearch *is* a `BaseQuackTool`. Answer the authoring contract precisely:
- **The exact `BaseQuackTool` subclass contract**: what `run(request, ctx)` receives, what `ToolContext` provides (fs, services, work/output dirs), what a `CapabilityResult` must contain, how identity (`name`/`version`) is set.
- **How a tool accesses integrations from inside `run()`** — does it pull them from `ctx.services`, construct them, or load them via the integration registry/boot? This is the load-bearing "how do the three integrations get into the tool" question.
- **How the runner invokes a tool** (`ToolRunner.run_on_file()` per the card) and what the minimal manual invocation looks like — the "run it once by hand" path for the first HUD.
- **`[ANSWER NEEDED → fills Act 2 §2 and §5]`**: the exact subclass skeleton + how it obtains its three integrations + the minimal manual run command.

## Lane 5 — Install / packaging / config readiness (can any of this run at all?)
*Owner: the Claude with `config/` + top-level packaging context.*
The whole repo is on `feat/9-make-setup-work` with a packaging-not-finished smell (`_dev` `sys.path` hack, stale `workflow/` test imports). Before anyone builds, answer:
- **Does QuackVerse install cleanly** (editable install, `quack_core` imports without `sys.path` hacks)? If not, what's the minimal set of fixes to make it importable for a tool to build against?
- **How does a tool supply config + secrets** (the `config/` kernel + `QUACK_`-prefixed env): where does QuackResearch's audience profile, LLM provider/model, Gmail label, and output path live? Confirm the §28.1-clean path (one home per value, env for secrets, no hardcoded paths).
- **The naming state**: is the repo importable as `quack_core` cleanly, or is the `ducktyper`/`tests`/`quackverse` naming mess (from the CLI card) going to bite a tool build? (QuackResearch does NOT touch the CLI — but confirm the import surface is clean.)
- **`[ANSWER NEEDED → fills Act 2 §1 and §6]`**: the install/import readiness verdict + the config/secrets pattern QuackResearch uses.

---

# ACT 2 — The build (spec; slots fill from Act 1)

*Written now so the shape is fixed; the `[ANSWER NEEDED]` slots resolve from Act 1. Build starts once lanes 1–5 report.*

## §1. Preconditions (from Lane 5)
QuackVerse installs clean and `quack_core` imports without hacks; config/secrets pattern known. `[ANSWER NEEDED: Lane 5]`

## §2. Shape (from Lane 4)
A `BaseQuackTool` subclass `QuackResearch`, `name="quack-research"`, `version`. Implements `run(request, ctx) -> CapabilityResult`. Obtains its three integrations via `[ANSWER NEEDED: Lane 4 — ctx.services vs registry vs construct]`. No orchestration inside.

## §3. The content contract (the freeze point — define regardless of Act 1)
The JSON QuackResearch emits and the HUD consumes. Proposed shape (rule with the HUD's real estate in mind — headline/summary length bounds make "text too long for the HUD" unconstructable):
```
DailyHudContent { date, edition, items[], generatedAt, sourceCount }
HudNewsItem { rank, headline, summary, significance, sourceRefs[], topicTags[] }
SourceRef { name, url }
```
**This contract is the interface. Define and hand-author ONE valid instance first — that unblocks the first HUD independent of the whole pipeline.**

## §4. The four stages (from Lanes 1–3)
1. **Acquire** — pull the day's newsletters by label+date window. `[API: Lane 2]`
2. **Reduce** — each HTML → markdown (token cut). `[API: Lane 3]`
3. **Select & summarize** — one LLM pass over the day's corpus + an injected **audience profile**, producing ranked items with headline/summary/significance bounded to the contract. `[API: Lane 1]`
4. **Emit** — validate against the contract schema (fail-closed) and write the JSON.

## §5. First proof (from Lane 4)
One manual invocation producing one valid `DailyHudContent` JSON from a real day's inbox. Not a scheduler — one run, by hand. `[run command: Lane 4]`

## §6. Config & secrets (from Lane 5, §28.1-compliant)
Audience profile, LLM provider/model, Gmail label, output path — each one home, secrets from env, no hardcoded paths. `[pattern: Lane 5]`

## §7. Explicitly NOT in scope
- No orchestrator (n8n/Temporal/MCP/cron) — invocation-agnostic; trigger chosen later.
- No daily loop — that's cadence, the second comic.
- No CLI work — QuackResearch is invoked by the runner/manually, never the `ducktyper` CLI.
- No fixing QuackVerse's unrelated warts (teaching mode, orphaned CLI commands, the `llms/service` split-out beyond what Lane 1 needs) — note them, don't fix them here.

---

## Governance note
QuackResearch automates **cadence**, which follows the first published HUD. The first HUD needs only §3's contract + one hand-authored instance — buildable *today*, independent of Act 1. So: define the contract and hand-author one instance in parallel with Act 1's investigation; the full QuackResearch tool (Act 2) is the cadence unlock, gated behind the first manual ship and the comic buffer. Do not let building the tool displace shipping the first HUD by hand.
