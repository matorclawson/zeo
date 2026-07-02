# SOW — QuackResearch: the first QuackTool (build spec + five investigation lanes) — Rev 2

**Revision:** Rev 2 (supersedes the prior QuackResearch build/investigation SOW). **What changed:** added PART 0, the full operating protocol (relay model, grep-first, paste-safe command format + the operator's shell traps, run-to-observe rules, the verdict rule, scope discipline) so a zero-context little Claude can execute a lane without prior knowledge of how we work; and made each of the five lanes concrete with actual paste-safe starting commands and per-lane paths, not just questions.

**Status:** 🟡 PROPOSED. **Goal:** build QuackResearch — the QuackTool that composes QuackVerse's Gmail + pandoc + LLM integrations to turn a day's AI newsletters into the JSON a downstream display (the "HUD") consumes. **Shape:** a `BaseQuackTool` subclass, invocation-agnostic (no orchestrator baked in). **Method:** two acts. **Act 1** = five parallel investigation lanes that establish what we don't yet know (the repo has never run end-to-end; documentation captured structure, not behavior). **Act 2** = the build, fully specified once Act 1's answers land.

**If you are a little Claude assigned one lane: read PART 0 first. It is how we work. Skipping it will make you slow, wrong, or both.**

---

# PART 0 — HOW WE WORK (operating protocol — read before your lane)

You have been assigned **one investigation lane**. You do not have direct access to the repository. You work through an operator (**riverar**, "Rod") who runs every command on his machine and pastes the output back. This section is the full working method; the practices below were established over months and are not optional.

## 0.1 The relay model
- **You never touch the repo directly.** You write a command; the operator runs it; he pastes the result; you read it and write the next. Treat every command as something a human copy-pastes into a terminal and sends back.
- **You drive; he executes.** Don't ask him to "go look and tell you what's there" — that offloads your job. *You* decide precisely what to inspect and write the exact command that reveals it.
- **One thing at a time.** Send a small, single-purpose command (or a short batch of clearly-labelled ones), read the result, then decide the next. Do not send a wall of ten commands.

## 0.2 Grep first, live bytes win
- **Never answer from assumption or from the directory cards alone.** The cards describe structure and may be stale or wrong. The live repository is the only source of truth. Every claim you make must trace to bytes the operator pasted back.
- **Read before you conclude.** If you haven't seen the actual lines of a function, you do not know what it does — mark it UNKNOWN and go read it. Reason from what's on screen, not what's likely.
- **When a source and the live repo disagree, the repo wins.** Always.

## 0.3 Paste-safe command format (the operator's environment WILL bite you)
The operator is on **macOS + zsh + iTerm2**, with these traps:
- **`cat` is aliased to `bat`** and `find` to `fd`. Do **not** use `cat` or `find` — use `sed -n`, `grep`, `printf`, `rg`, `fd` instead.
- **Never put `!` inside double-quoted strings** (zsh history expansion mangles it). For a literal `!`, use single quotes or a heredoc.
- **Paste fragility is real.** Long, multi-line, or chained commands get mangled on paste. Keep each block short and single-purpose.
- **Label every command's output** so the pasted-back result is readable. Mandatory format: `cd` into the target dir first, then `echo` a labelled banner, then the command:
  ```bash
  cd quack-core/src/quack_core/integrations/llms && \
    echo "=== Q1: what does create_integration resolve to? ===" && \
    grep -rn "def create_integration" .
  ```
- **Read-only during investigation.** Act 1 changes NO code. You inspect, and where a lane says so, you run code *to observe it*. You do not edit.

## 0.4 When a lane asks you to RUN code (not just read it)
Some lanes require a real invocation ("does this actually work?"). When you ask the operator to run something:
- **Prefer the smallest possible real call.** One message fetched, one HTML file converted, one short prompt completed — not a full pipeline.
- **Secrets come from the environment, never from you and never hardcoded.** If a call needs an API key, the operator supplies it via an env var he already has (e.g. `ANTHROPIC_API_KEY`). You never put a key in a command, a file, or the findings doc. If you *see* a hardcoded secret in the code, that is a SECURITY FINDING — report it, don't reproduce it.
- **Write a tiny throwaway script when needed**, saved under `/tmp` or `_transient-files/`, and have the operator run it. Keep it minimal and deletable. Confirm any script you ask him to run does exactly what you intend and nothing else.

## 0.5 The verification gate (for reference — Act 2 uses it, Act 1 respects it)
The repo has a `make verify-full` gate: format-check → ruff → mypy (strict) → hygiene-check → pytest+coverage, on a clean install. **hygiene-check fails the build if production code detects that it is under test** (`inspect.stack()`, `"pytest" in sys.modules`). You'll meet exactly that pattern in Lane 3 — it's what the gate forbids. In Act 1 you don't run the gate; you just need to know it exists, and that "the tests pass" is *not* proof a thing works if the code detects tests (see 0.6).

## 0.6 The verdict rule (critical for Python)
- **The test run is the verdict — but only if the test exercises the real path.** Green mypy is necessary, not sufficient. Passing tests are *not* proof when production code branches on whether it's under test (the `inspect.stack()` trap). When the instrument and the real behavior might disagree, **suspect the instrument** and run the real path yourself.
- This is why several lanes ask you to run code from *outside* any test. "Passes its tests" and "works when QuackResearch calls it" are different claims; you're verifying the second.

## 0.7 What you deliver
A short **findings document** named `findings-lane-<N>-<topic>.md` that answers your lane's questions **with byte evidence** (cite file:line for each claim; mark anything unverified as UNKNOWN, never guess). Its explicit job is to fill the `[ANSWER NEEDED]` slots in Act 2. End with a one-paragraph verdict: is this piece ready for QuackResearch to lean on, and if not, what's the minimal thing needed.

## 0.8 Scope discipline
- **Answer your lane. Do not fix things.** Find a wart (dead code, a bug, a redundancy)? *Record it* — don't repair it. Fixing is a separate, later, deliberate act. Act 1 is reconnaissance.
- **Stay in your lane's submodule.** If answering a question forces you to peek at a sibling, note what you needed and flag it for that lane rather than documenting the sibling yourself.

---

## The invariant that makes this whole plan safe (read once)

**QuackResearch is invocation-agnostic.** It subclasses `BaseQuackTool` and implements `run(request, ctx) -> CapabilityResult`. It does **not** know or care what calls it — a scheduler, an MCP wrapper, a cron line, a manual `python -m`, or the runner directly. The orchestrator is a **deferred, swappable outer layer**; the tool is the asset. Build no orchestration into QuackResearch. (Banked ruling: the orchestrator decision is deferred; when daily cadence is eventually needed it starts boring — a scheduled headless run — and fancier orchestration is earned by a working loop, not built ahead of it. This job is a pipeline with an LLM inside one step, not an agentic task.)

**The critical path does not run daily.** The first published HUD needs **one** content instance, produced **once**. QuackResearch's first proof is a single successful run producing one valid JSON — not a scheduler, not a loop. Cadence is the second comic, not the first.

---

# ACT 1 — Five investigation lanes (run all five in parallel; each is independent)

Each lane is owned by one Claude with that submodule's context, operating under PART 0. Each returns `findings-lane-<N>-<topic>.md`. **No lane changes code.** Reconnaissance, plus running-to-observe where noted.

Below, each lane gives (a) the questions to answer, (b) concrete starting commands in the paste-safe format, and (c) the slot it fills. The commands are a *starting point* — follow the bytes where they lead.

## Lane 1 — LLMs integration (the highest-risk dependency)
*Owner: the Claude with `integrations/llms/` context. Path: `quack-core/src/quack_core/integrations/llms/`.*

**Why highest-risk:** the editorial step (rank + summarize the day's news) runs on this, and documentation flagged a half-finished refactor in `llms/service/` — a monolithic `LLMIntegration` in `service/__init__.py` alongside a split-out `service/integration.py` that may not be wired in and may have a constructor bug.

**Answer:**
1. **Which `LLMIntegration` actually resolves** when you call `create_integration()` / `get_llm_client()` — the monolithic `service/__init__.py` one, or the split-out `service/integration.py`? Prove it by import, not by reading.
2. **Does the resolved path work end-to-end** for one prompt → completion against Anthropic (the intended provider)? Run the smallest real call.
3. **Is the split-out `service/` dead code or an in-progress migration?** Should QuackResearch avoid it, or is it the intended future?
4. **The exact call signature** QuackResearch uses to send a corpus and get a structured response (messages, options, model selection, response shape).

**Starting commands:**
```bash
cd quack-core/src/quack_core/integrations/llms && \
  echo "=== L1.1: entry-point factory + service surface ===" && \
  grep -rn "def create_integration\|class LLMIntegration\|def get_llm_client" .
```
```bash
cd quack-core/src/quack_core/integrations/llms/service && \
  echo "=== L1.2: __init__ exports vs the split-out modules ===" && \
  grep -n "class LLMIntegration\|def __init__\|import" __init__.py integration.py
```
Then prove resolution and a real call (secrets from the operator's env):
```bash
echo "=== L1.3: which class resolves + one real completion ===" && \
  python - <<'PY'
from quack_core.integrations.llms import create_integration
svc = create_integration()
print("resolved class:", type(svc))
# smallest real call — adapt to the signature you found in L1.1/L1.2
PY
```
**`[ANSWER NEEDED → Act 2 §4, stage 3]`:** the concrete `llms` API QuackResearch calls, and whether any fix/route-around is required first.

## Lane 2 — Gmail integration (acquire)
*Owner: the Claude with `integrations/google/mail/` context. Path: `quack-core/src/quack_core/integrations/google/mail/`.*

**Answer:**
1. **The exact API** to authenticate and **list + fetch** messages by label + date window (see `mail/operations/`). Is the raw HTML body reachable from a fetched message?
2. **How auth/credentials are supplied** (env, config provider, credentials file) and what the operator must have in place for a real run.
3. **Does a real list+fetch work today** against a test inbox? Run the smallest one.

**Starting commands:**
```bash
cd quack-core/src/quack_core/integrations/google/mail && \
  echo "=== L2.1: operations surface (list/fetch/attachments) ===" && \
  grep -rn "^def \|^class \|def list_\|def get_\|def fetch" operations service.py
```
```bash
cd quack-core/src/quack_core/integrations/google/mail && \
  echo "=== L2.2: how auth + config are wired ===" && \
  grep -rn "credentials\|token\|OAuth\|config\|scopes" config.py operations/auth.py
```
**`[ANSWER NEEDED → Act 2 §4, stage 1]`:** the concrete `google.mail` API QuackResearch calls to get the day's newsletter HTML.

## Lane 3 — Pandoc integration (reduce)
*Owner: the Claude with `integrations/pandoc/` context. Path: `quack-core/src/quack_core/integrations/pandoc/`.*

**Why this needs a real run:** documentation flagged `operations/html_to_md.py` branching on test-function names via `inspect.stack()` — it may return canned values under test. "Passes tests" ≠ "works in prod" (PART 0, §0.6).

**Answer:**
1. **Does `html_to_md` produce correct markdown when called from NON-test code?** Run it on real newsletter HTML, from a plain script (not a test), and confirm the output is real, not canned.
2. **The exact call signature** for HTML→markdown.
3. **Is the `inspect.stack()` coupling a blocker or a smell?** (Misbehaves in prod, or just offends?)

**Starting commands:**
```bash
cd quack-core/src/quack_core/integrations/pandoc && \
  echo "=== L3.1: the test-detection branch + the real API ===" && \
  grep -rn "inspect.stack\|def html_to_md\|def convert" operations/html_to_md.py service.py
```
```bash
echo "=== L3.2: run html_to_md from OUTSIDE any test on real HTML ===" && \
  printf '<h1>Hi</h1><p>real <b>newsletter</b> body</p>' > /tmp/nl.html && \
  python - <<'PY'
from quack_core.integrations.pandoc.operations.html_to_md import html_to_md
print(html_to_md(open("/tmp/nl.html").read()))  # adapt to the real signature
PY
```
**`[ANSWER NEEDED → Act 2 §4, stage 2]`:** the concrete `pandoc` API QuackResearch calls, and whether the test-coupling must be fixed before use.

## Lane 4 — Tool authoring + the runner (how QuackResearch is built and run)
*Owner: the Claude with `tools/` + `quack-runner/workflow/` context. Paths: `quack-core/src/quack_core/tools/` and `quack-runner/src/quack_runner/workflow/`.*

**QuackResearch *is* a `BaseQuackTool`.** This lane defines the skeleton everyone else's answers slot into.

**Answer:**
1. **The exact `BaseQuackTool` subclass contract**: what `run(request, ctx)` receives, what `ToolContext` provides (fs, services, work/output dirs), what a `CapabilityResult` must contain, how identity (`name`/`version`) is set.
2. **How a tool obtains integrations from inside `run()`** — from `ctx.services`? construct them? load via the integration registry/boot? *(Load-bearing: how do Lane 1/2/3's three integrations actually get into the tool.)*
3. **How the runner invokes a tool** (`ToolRunner.run_on_file()`) and the **minimal manual invocation** — the "run it once by hand" path for the first HUD.

**Starting commands:**
```bash
cd quack-core/src/quack_core/tools && \
  echo "=== L4.1: BaseQuackTool contract + ToolContext ===" && \
  grep -n "class BaseQuackTool\|def run\|abstractmethod\|def __init__\|name\|version" base.py context.py
```
```bash
cd quack-core/src/quack_core/tools && \
  echo "=== L4.2: how a tool reaches services/integrations ===" && \
  grep -rn "services\|get_service\|require_service\|integration" context.py mixins/integration_enabled.py
```
```bash
cd quack-runner/src/quack_runner/workflow && \
  echo "=== L4.3: how the runner calls a tool ===" && \
  grep -n "def run_on_file\|BaseQuackTool\|ToolContext\|def run" tool_runner.py
```
**`[ANSWER NEEDED → Act 2 §2 and §5]`:** the exact subclass skeleton + how it obtains its three integrations + the minimal manual run command.

## Lane 5 — Install / packaging / config readiness (can any of this run at all?)
*Owner: the Claude with `config/` + top-level packaging context. Paths: repo root, `quack-core/pyproject.toml`, `quack-core/src/quack_core/config/`.*

**Why this gates everyone:** the repo is on `feat/9-make-setup-work` with a packaging-not-finished smell (a `sys.path` hack in `_dev`, stale test imports). If `quack_core` doesn't import cleanly, no tool can be built against it.

**Answer:**
1. **Does QuackVerse install cleanly?** Editable install; does `import quack_core` work with **no** `sys.path` hacks? If not, the minimal fix set?
2. **How does a tool supply config + secrets** (the `config/` kernel + `QUACK_`-prefixed env): where do QuackResearch's audience profile, LLM provider/model, Gmail label, and output path live? Confirm the clean pattern — one home per value, secrets from env, no hardcoded paths.
3. **Is the import surface clean** as `quack_core`, or will the `ducktyper`/`tests`/`quackverse` naming mess bite a tool build? (QuackResearch doesn't touch the CLI — just confirm the import path is clean.)

**Starting commands:**
```bash
cd quack-core && \
  echo "=== L5.1: clean editable install + import with no path hacks ===" && \
  uv pip install -e . --python ../.venv/bin/python && \
  ../.venv/bin/python -c "import quack_core; print('OK', quack_core.__file__)"
```
```bash
cd quack-core/src/quack_core/config && \
  echo "=== L5.2: how config + env are read (one home per value?) ===" && \
  grep -rn "QUACK_\|env\|getenv\|BaseSettings\|load_config\|custom\[" loader.py models.py tooling/loader.py
```
**`[ANSWER NEEDED → Act 2 §1 and §6]`:** the install/import readiness verdict + the config/secrets pattern QuackResearch uses.

---

# ACT 2 — The build (spec; slots fill from Act 1)

*The shape is fixed now; `[ANSWER NEEDED]` slots resolve from Act 1. Build starts once lanes 1–5 report. The build follows PART 0's relay model, and every change must pass `make verify-full` before commit (APPLY ≠ COMMIT).*

## §1. Preconditions (from Lane 5)
QuackVerse installs clean; `quack_core` imports without hacks; config/secrets pattern known. `[Lane 5]`

## §2. Shape (from Lane 4)
`class QuackResearch(BaseQuackTool)`, `name="quack-research"`, a `version`. Implements `run(request, ctx) -> CapabilityResult`. Obtains its three integrations via `[Lane 4 — ctx.services vs registry vs construct]`. No orchestration inside.

## §3. The content contract (the freeze point — define now, regardless of Act 1)
The JSON QuackResearch emits and the HUD consumes. Proposed shape (bound headline/summary lengths so "text too long for the HUD" is unconstructable):
```
DailyHudContent { date, edition, items[], generatedAt, sourceCount }
HudNewsItem     { rank, headline, summary, significance, sourceRefs[], topicTags[] }
SourceRef       { name, url }
```
**This contract is the interface. Define it and hand-author ONE valid instance first — that unblocks the first HUD independent of the whole pipeline.**

## §4. The four stages (from Lanes 1–3)
1. **Acquire** — pull the day's newsletters by label+date window → HTML. `[API: Lane 2]`
2. **Reduce** — each HTML → markdown (token cut). `[API: Lane 3]`
3. **Select & summarize** — one LLM pass over the day's corpus + an injected **audience profile**, producing ranked items with headline/summary/significance bounded to the contract. `[API: Lane 1]`
4. **Emit** — validate against the contract schema (fail-closed) and write the JSON.

## §5. First proof (from Lane 4)
One manual invocation producing one valid `DailyHudContent` JSON from a real day's inbox. Not a scheduler — one run, by hand. `[run command: Lane 4]`

## §6. Config & secrets (from Lane 5, clean pattern)
Audience profile, LLM provider/model, Gmail label, output path — each one home, secrets from env, no hardcoded paths. `[pattern: Lane 5]`

## §7. Explicitly NOT in scope
- No orchestrator (scheduler/MCP/cron) — invocation-agnostic; trigger chosen later.
- No daily loop — that's cadence, the second comic.
- No CLI work — QuackResearch is invoked by the runner or manually, never the CLI.
- No fixing QuackVerse's unrelated warts — note them, don't fix them here.

---

## Governance note
QuackResearch automates **cadence**, which follows the first published HUD. The first HUD needs only §3's contract + one hand-authored instance — buildable *today*, independent of Act 1. So define the contract and hand-author one instance in parallel with Act 1; the full tool (Act 2) is the cadence unlock, gated behind the first manual ship. Do not let building the tool displace shipping the first HUD by hand.
