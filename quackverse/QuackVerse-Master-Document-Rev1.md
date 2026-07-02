# QuackVerse — Master Architecture Document (Rev 1)

**What this is.** The canonical, self-contained architectural spine for QuackVerse — the Python monorepo that is the "back office" of an AI-first, headless media company, and the foundation on which agent *tools* are built. This is to QuackVerse what the DuckTyper master SOW is to the TypeScript animation engine: the durable source of truth that a fresh reader (human or model) can pick up cold. It exists because QuackVerse was built in December 2025 *before* this doctrine existed; it is being written now, in July 2026, to hold the vision, the invariants, and the public contract in one place so they survive context loss, faded memory, and staff turnover.

**How to read it.** Rev 1 captures what is load-bearing *now*. It grows by revision as consumers reveal what it's missing — exactly as the DuckTyper master grew across many revisions. Slots marked `[REV 2 — CHAD]` await reality-extraction from the original implementer and describe *current state*, not target; the target is authoritative in Rev 1.

**Status of the codebase (verified July 2026, live bytes).** Branch `feat/9-make-setup-work` @ `c445ee0f` (the directory cards' `f4879df3` does not exist — cards were stale; live repo wins). Recon by five parallel investigation lanes established the current state; findings are referenced throughout.

---

## PART I — VISION & STAKES

### 1. What QuackVerse is
QuackVerse is the **operations substrate for a headless, one-operator, AI-first media company.** DuckTyper (a separate TypeScript engine) *makes the media*; QuackVerse *runs the operation* — acquiring content, wrapping external services, and giving agents a clean, safe way to act on the local world. Its unit of consumer value is the **QuackTool**: a self-contained capability (e.g. QuackResearch) that a consumer builds on top of QuackVerse.

### 2. Why it must be excellent, not merely working
Three forcing functions, in ascending order of hardness:
1. **QuackResearch** must run — the first tool, the content pipeline feeding the daily HUD.
2. **20+ future QuackTools** and the **Sovereign Agent** that consumes them must be built on the same foundation. Design decisions must serve the *fleet*, not one tool.
3. **A September course on sovereign architectures** teaches agent-building with the **Sovereign Agent** as the agent artifact and **QuackVerse as the tool-building artifact.** You cannot teach a muddied taxonomy. The course is the first hard external deadline and it makes *conceptual clarity* (this document) urgent — independent of when any code is refactored.

`quack_core.fs` specifically aims to become **the default way AI agents interact with the local filesystem in Python** — an AI-native standard-library layer. That ambition sets the quality bar for the core: ultra-polished, robust, coherent.

### 3. The #1 risk (read every time)
The operator's documented decade-long failure mode: **over-building the substrate while zero output ships.** QuackVerse is a magnificent substrate; the media company has shipped nothing yet. Therefore this document holds a hard governance line (PART VI): **conceptual clarity and stable contracts are built now; internal rewrites are buffer-gated.** The substrate must not eat the oxygen that should ship the media.

---

## PART II — THE TAXONOMY (the load-bearing distinction)

QuackVerse has **three kinds of thing**, and they are muddied in the December code. They are not three points on one spectrum — they answer **three different questions**, and each changes for exactly one reason. This is the conceptual keystone.

### 4. The three roles

| Role | Answers the question | Owns | Changes when | Has business logic? |
|---|---|---|---|---|
| **Integration** | *What external system does this wrap?* | A faithful adapter to an outside API | the external API changes | **No** — pure wrapper |
| **Plugin** | *What capability does this add to the core itself?* | Infrastructure that extends QuackCore so it stays lean | the core's capabilities need extending | **No** — infrastructure |
| **Tool** | *Whose business logic is this?* | The consumer's opinion, built on QuackVerse | the consumer's business needs change | **Yes** — this is where opinion lives |

**The Tool distinction is the sharpest and the one most muddied in December.** A Tool carries business logic and is owned by whoever builds on QuackVerse. **CNN's QuackResearch and Fox's QuackResearch are different Tools** — same shape, different business logic and behavior. QuackResearch (ours) is a Tool. A Tool *composes* Integrations and *may use* Plugins; it does not *become* either.

- **Integrations wrap the outside world *in*.** (Gmail, Notion, LLM providers, Google Drive, pandoc.)
- **Plugins extend the core *outward*** so the core doesn't bloat. (Capabilities a Tool can lean on.)
- **Tools sit on top and carry the opinion.** (QuackResearch, and the 20+ to come.)

> **A muddied cut in the December code:** the implementer ("Chad") appears to have blurred **Plugin** and **Tool** (recon: `tools/` is documented as "authoring framework Ring B" but nothing cleanly says where a Plugin ends and a Tool begins). Rev 1 rules the distinction above as authoritative. `[REV 2 — CHAD: confirm whether Plugin and Tool were ever distinguished in the December design, or collapsed.]`

### 5. The dependency arrows (one-way — the discipline that makes the taxonomy real)
The same directionality discipline that governs `core/fs` (see PART IV) governs the whole system. Dependencies point **one way**:

```
Tool        (consumer business logic)
  ↓ depends on
Plugin      (core-extending capability)     Integration  (external wrapper)
  ↓ depends on                                   ↓ discovered by
Core        (quack_core: contracts, fs, config, runner, registry)
```

- A **Tool** may depend on Plugins, Integrations, and Core.
- A **Plugin** depends on Core; it does **not** depend on Tools.
- An **Integration** depends on Core (for contracts/fs/config); it does **not** depend on Tools or Plugins, and it is a **leaf** — Core discovers it, nothing above reaches down into a sibling integration's internals.
- **Nothing lower ever depends on anything higher.** Tools are never imported by the core; the core never imports a tool. (This is why CNN's and Fox's tools can differ without touching the core.)

### 6. Discovery — the single spine that replaces the two-registry muddle
**Current state (recon):** QuackCore has **two parallel discovery mechanisms** — `modules/` (plugins) registers via `create_plugin` entry-points; `integrations/` registers via `create_integration` entry-points, with its **own separate registry**. Two lookalike systems, no shared spine. This is the mechanical face of the muddied taxonomy: the plugin/integration distinction *is* expressed, but as duplication rather than a clean cut.

**Target (Rev 1 ruling):** the distinction between Plugin and Integration is *conceptual* (what-it-extends vs what-it-wraps), and it deserves to be *expressed* — but through **one coherent discovery spine with two registered kinds**, not two parallel machines that beg the question of why they're two. The exact unification is a design task (PART V), but the principle is fixed: **one mechanism, typed by role, not two mechanisms that happen to look alike.** `[REV 2 — CHAD: were the two registries a deliberate two-system design or a convergent accident?]`

---

## PART III — THE PUBLIC CONTRACT (the freeze line)

### 7. The principle: the API is a published contract, frozen now
QuackVerse will be consumed like an **open-source pip release.** Therefore the surface a Tool consumes is a **public contract**, and — except at a major version — **it does not break.** This is the single most important engineering discipline in this document, because it is what reconciles two things that otherwise conflict: *build QuackResearch now* and *don't hyper-optimize for QuackResearch*.

**You do not build "what QuackResearch needs." You build the stable public contract that QuackResearch is merely the first consumer of** — designed so CNN's tool, Fox's tool, and the other 20 slot into the *same* contract unchanged, and so the internal reorganization (unifying registries, moving integrations out of core, formalizing plugins) happens **behind the contract, invisibly.**

### 8. The freeze-line rule (the QuackVerse analogue of DuckTyper's IR)
Just as DuckTyper freezes at the IR and lets everything behind it be agentic, QuackVerse freezes at the **consumer contract** and lets everything behind it be refactored:
- **Frozen (must not break without a major version):** the Tool authoring contract (`BaseQuackTool` subclass shape, `run(request, ctx) -> CapabilityResult`, how a Tool obtains its Integrations); the `quack_core.contracts` types (`CapabilityResult`, `RunManifest`, etc.); the `FileSystemService` public surface; the config/secrets pattern; the import paths a consumer writes.
- **Free to move behind the freeze line (non-breaking):** which registry backs discovery; whether integrations physically live in `quack_core` or in `quackintegrations`; how plugins register; internal layering; performance.

### 9. The non-breaking-refactor guarantee (explicit, because it's the crux)
**QuackResearch must be built such that it never needs to change when the plugins/integrations reorganization happens.** Concretely: QuackResearch imports and composes against the *frozen contract* (§8), and **must not know** whether `quackintegrations` exists yet, whether plugins are formalized, or which registry resolves its integrations. If a later internal refactor would force a QuackResearch edit, the refactor was done wrong (it broke the contract) — not QuackResearch. The reorganization is a **non-breaking, behind-the-contract change by construction.**

---

## PART IV — THE CORE (quack_core), as the recon mapped it

### 10. The ring model (verified)
QuackCore is a clean, dependency-ordered ring model the code enforces:
- **Ring A — `contracts/`**: pure Pydantic kernel (imports only Pydantic). `CapabilityResult` (the envelope every unit returns), `RunManifest`, `StorageRef`/`ArtifactRef`, enums/ids/time. The Python-side freeze-line kernel.
- **Ring A — `core/`**: infrastructure — `fs/` (see §11), logging, errors, paths, serialization, operation registry, job store/runner.
- **Ring B — `tools/`**: the Tool authoring framework — `BaseQuackTool`, `ToolContext`, mixins. Does not run tools or persist output.
- **`integrations/`**: external-service adapters (github, google/{mail,drive}, llms, pandoc) + framework + boot/loader.
- **`modules/`**: the plugin system (protocols, registry, loader).
- **`config/`**: config kernel (defaults → YAML → `QUACK_` env; per-tool config under `custom[tool_name]`).
- **`adapters/http/`**: optional REST front end over the operation registry. (`adapters/mcp/` is an empty stub.)
- **Ring C — `quack-runner/workflow/`**: executes a Tool against input, emits a `RunManifest`.

### 11. `quack_core.fs` is a STANDARD, mid-refactor — governed by its own brief
`core/fs` is being finished as a candidate **default AI-agent filesystem layer.** Its architecture (hexagonal / ports-and-adapters), invariants, and completion directives are authoritatively captured in **`quack_core-fs-Vision-Invariants-Brief-Rev2.md`** (architect-confirmed). Summary of the binding invariants (full text in that brief):
- **Directionality (the top invariant):** `_internal` (raises, bare values, knows nothing above) → `_ops` (raises, no Result objects) → `service` (the only adapter: normalizes, sandboxes, catches, returns Results). Arrows one-way; never share code upward.
- **Result contract:** `ok` + inline payload, **universal**; `success` and `.data`-wrappers deleted; the `_normalize_fs_result` shim deleted.
- **Facade is final and narrow:** `service` exposes only `FileSystemService/create_service/get_service`; fix callers, never re-widen; never re-export `coerce_path`.
- **Sandbox:** evolve single-`base_dir` → **allowed-roots** (resolve-then-check against any allowed root; per-instance; safe-by-default; never `allow_absolute=True` as an escape).
- **Finish forward, never revert backward.**

### 12. Known current-state defects (recon; all *unfinished migration*, not design flaws)
- `integrations/core/base.py` calls removed `standalone.coerce_path`/`coerce_path_str` → every integration `initialize()` dies. (fs migration incomplete.)
- `tool_runner.py` + `_build_error_manifest` read old `.success`/`.data` → runner can't complete a call.
- `integrations/google/config.py:23` imports `_normalize_path` from `config.models` (moved to `config.loader`) → Gmail un-importable. One-line forward fix.
- `quack-runner/` has **no `pyproject.toml`** → not installable; `ToolRunner` importable only via path hack.
- `llms/service/` half-finished refactor: monolith in `service/__init__.py` resolves; split-out `service/integration.py` is **inert dead code** (ignore it).
- Pandoc: sound; feared `inspect.stack()` risk was misattributed (it's on the `md_to_docx` path). Needs the `pandoc` **binary** installed separately from the extra.

### 13. Two design constraints (recon) that bind every Tool, not just QuackResearch
- **LLM has no native structured output:** the Anthropic client drops `response_format`. Structured JSON (e.g. a Tool's output contract) must be **prompt-and-parse + fail-closed schema validation**, never a native parameter.
- **Gmail returns a file path, and pandoc is path-in/path-out:** the acquire→reduce handoff is file-based and lands inside the fs sandbox question (§11). Tools that move artifacts must anchor their `FileSystemService` at an allowed external root.

---

## PART V — THE TOOL PATTERN & THE REORG (target state)

### 14. The invocation-agnostic Tool (frozen pattern)
A Tool is a `BaseQuackTool` subclass implementing `run(request, ctx) -> CapabilityResult`. It **does not know what invokes it** — a scheduler, an MCP wrapper, a cron line, a manual run, or the runner. The orchestrator is a **deferred, swappable outer layer**; the Tool is the asset. It obtains its Integrations from `ctx.services` (runner-injected, immutable); it does not construct or look them up itself. It returns its result as `CapabilityResult.ok(data=...)`; the runner persists output — the Tool does not write files as its interface.

This pattern is **frozen** (§8): the 20+ tools and the Sovereign Agent build against it; it must not break under the reorg.

### 15. The `quackintegrations` future (the reorg, banked as buffer-gated)
The December instinct was right: **integrations should be able to grow on their own** — Notion, more Google services, others — *outside* the core, so `quack_core` stays about core operations and doesn't become a mega-thing. The empty `quackintegrations` package is the physical trace of that unfinished intent; it couldn't be completed because the discovery mechanism lived in core and everything registered back into core, tethering integrations in.

**Target:** integrations live in **`quackintegrations`** (their own growing package), discovered by the core's single discovery spine (§6) through the frozen contract, so adding a Notion integration never touches `quack_core` and never touches any Tool. **This is a behind-the-contract, non-breaking move (§9).**

**Governance:** this reorg is **buffer-gated long-road** (PART VI). It is *designed* now (so the contract is right and QuackResearch is built against the stable surface) and *executed* later (so it doesn't eat shipping oxygen). QuackResearch must be built as if `quackintegrations` already exists behind the contract — i.e. never depending on integrations' physical location.

### 16. The reorg worklist (scoped now, executed buffer-gated) `[REV 2 — CHAD reconciles current state]`
1. Unify the two discovery registries into one role-typed spine (§6).
2. Move integrations `quack_core/integrations/` → `quackintegrations/`, behind the frozen contract.
3. Formalize the Plugin role distinctly from Tool (§4), with its own registration through the unified spine.
4. Establish the pip-package boundaries and versioning so the contract (§8) is enforceable as a release.
`[REV 2 — CHAD: dependency direction he imagined among the three; why registration tethered integrations to core; whether integrations were ever meant to leave.]`

---

## PART VI — GOVERNANCE (the line that keeps the substrate from eating the company)

### 17. Build now vs. gate for later — the explicit cut
**Build NOW (unblocks QuackResearch, the course, and the fleet — all cheap, all contract-level):**
- This master document (the conceptual clarity that unblocks the operator and is teachable in September).
- The `core/fs` completion (load-bearing: nothing runs until it's done — see the fs brief).
- The small forward fixes (§12): Gmail one-line import; `quack-runner` `pyproject.toml`; runner result-shape.
- The **frozen public contract** (PART III) — designed correctly once, so nothing built against it breaks later.
- QuackResearch itself, built against the frozen contract (not against QuackResearch-specific point solutions).

**GATE for later (buffer-gated long road — designed now, executed when there's buffer):**
- The registry unification (§6, §16.1).
- The `quackintegrations` physical move (§15, §16.2).
- The Plugin-role formalization (§16.3).
- Any orchestration beyond "run it once by hand / boring scheduled run."

### 18. The first HUD does not wait on any of this
The first published media artifact needs a content contract + one hand-authored instance — no integrations, no runner, no fs migration, no reorg. **Ship the first HUD by hand in parallel with all of the above.** The recon proved the automation path needs real repair; that is precisely why the first output must not wait on the machine.

### 19. Authorship note (who defines what)
The **taxonomy and target state (this document) are the operator's** current architectural judgment (grown since December; driven by real fleet/course needs, not curiosity). **Chad supplies reality-reconciliation** (what the December code does and why) — not vision-definition. Do not let the person who muddied the plugin/tool cut re-define it; extract current-state from Chad, keep the target here.

---

## PART VII — OPEN SLOTS FOR REV 2 (Chad reality-extraction, per submodule)

Each becomes a resolved section once Chad answers; until then, the Rev 1 target rules.
- `[REV 2 — integrations vs modules]` Were two registries deliberate or convergent? Intended dependency direction among Tool/Plugin/Integration?
- `[REV 2 — plugins]` Did the December design ever distinguish Plugin from Tool, or collapse them? What was a Plugin *for*, concretely?
- `[REV 2 — quackintegrations]` Why did registration tether integrations to core? Was leaving-core ever designed, or only wished?
- `[REV 2 — contracts/capabilities]` How do `contracts/capabilities` relate to the entry-point integrations — one mechanism or two? (Recon flagged this as unresolved.)
- `[REV 2 — runner]` Was `quack-runner` meant to be its own package? Intended relationship to `quack_core`?
- `[REV 2 — config]` Intended boundary between `config/` kernel and per-tool config as the fleet grows.
- `[REV 2 — versioning]` Was a pip-release/versioning discipline ever intended, or is §7 net-new (fine either way — it's authoritative now)?

---

## One-line north star
QuackVerse is the tool-building substrate of a headless AI-first media company: **Integrations wrap the world in, Plugins extend the core outward, Tools carry the opinion on top — one-way dependencies, a frozen public contract, and a core so solid that building the next of 20+ tools is fast.** Build the contract now; refactor behind it later; ship the media meanwhile.
