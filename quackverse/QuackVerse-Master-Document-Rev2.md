# QuackVerse — Master Architecture Document (Rev 2)

**Revision:** Rev 2. Supersedes Rev 1. **What changed:** (a) the taxonomy is resolved and expanded from three roles to **four**, reorganized around the **producer/consumer + pip-publishability** boundary (the load-bearing insight of this revision); (b) **Capability** is added as a first-class role — the reusable opinionated-logic layer that kills logic-repetition across tools; (c) the Rev-1 `[REV 2 — CHAD]` slots are resolved from a seven-way reconstruction consensus; (d) a new **enforcement doctrine** section establishes custom linters as the determinism layer that makes the taxonomy's boundaries unconstructable rather than merely documented. Where this says "Chad consensus," it means multiple independent reconstructions of the December intent agreed.

**What this is.** The canonical, self-contained architectural spine for QuackVerse — the Python monorepo that is the back office of an AI-first, headless media company, and the substrate on which agent *tools* are built. To QuackVerse what the DuckTyper master SOW is to the TypeScript engine. Written July 2026 (the doctrine did not exist when QuackVerse was built in Dec 2025) so the vision, invariants, and contracts survive context loss and faded memory. It grows by revision.

**Codebase state (verified July 2026, live bytes).** Branch `feat/9-make-setup-work` @ `c445ee0f` (the cards' `f4879df3` never existed — cards stale, repo wins). Five recon lanes established current state; findings referenced throughout.

---

## PART I — VISION & STAKES

### 1. What QuackVerse is
The **operations substrate for a headless, one-operator, AI-first media company.** DuckTyper (separate TS engine) *makes the media*; QuackVerse *runs the operation*. Its unit of consumer value is the **Tool** (e.g. QuackResearch), built by composing lower layers.

### 2. Why it exists (the origin motive — the north star)
**Before QuackVerse, tools were written individually and the logic was repeated** — every tool re-implemented Google Drive upload, LLM calls, CLI scaffolding, and the opinionated middle (extract-audio, run-ASR, pick-moments...). QuackVerse exists to **kill two kinds of repetition:** *wrapper* repetition (via Integrations — everyone shares one Gmail adapter) and *logic* repetition (via Capabilities — multiple video tools share one "prepare video" chain). Killing logic-repetition is what makes building the next of 20+ tools **fast**, which is the entire promise and the reason the substrate is worth building at all.

### 3. The three forcing functions (ascending hardness)
1. **QuackResearch** must run — first tool, content pipeline for the daily HUD.
2. **20+ future QuackTools + the Sovereign Agent** must share the foundation. Design for the *fleet*, not one tool.
3. **September course on sovereign architectures** — teaches agent-building with the Sovereign Agent as the agent artifact and **QuackVerse as the tool-building artifact.** Hard external deadline; makes *conceptual clarity* (this document) urgent regardless of code-refactor timing.

`quack_core.fs` additionally aims to be **the default AI-agent filesystem layer in Python** — bar: ultra-polished, robust, coherent.

### 4. The #1 risk (read every time)
The operator's decade-long failure mode: **over-building substrate while zero output ships.** Therefore: **conceptual clarity and stable contracts are built now; internal rewrites are buffer-gated (PART VI). The substrate must not eat the oxygen that ships the media.** The capability layer especially (PART II) is *the most aspirational, least-achieved part* — its formalization is earned by reuse, never built on speculation.

---

## PART II — THE TAXONOMY (resolved: four roles on a producer/consumer axis)

### 5. The organizing insight: the boundary is WHO SHIPS IT, and that IS the public/private line
The taxonomy's dividing line is not conceptual (which drifts) — it is a **packaging fact** (which can't). Everything sorts along one axis:

| | **PRODUCER side — generic, PUBLIC (pip)** | **CONSUMER side — opinionated, PROPRIETARY (never pip)** |
|---|---|---|
| roles | **Integration**, **Plugin** | **Capability**, **Tool** |
| ships as | `quackcore`, `quackintegrations`, `quackplugins` — three separately-installable pip libraries, own release cycles | private repo; never published |
| business role | open-source doctrine; proof of expertise; **taught in September** | **the edge / the moat** — kept proprietary |
| analogy | (public substrate) | like DuckTyper-in-TS and QuackResearch — never public |

**This single line unifies three distinctions that were fighting each other:** generic-vs-opinionated, producer-vs-consumer, and public-vs-private are *the same line*. It is enforceable because **pip packaging enforces it** — a Capability cannot leak into `quackcore` because `quackcore` is a separately-published package that does not depend on private consumer code. The boundary is a build artifact, not a naming convention. (This is "make bad state unconstructable" achieved through package boundaries.)

**Producer/consumer is a role, not a person.** Normally the producer adds Integrations/Plugins and the consumer builds Tools/Capabilities. A consumer contributing a new Integration upstream is a legitimate but **exceptional** flow, not the default.

### 6. The four roles

| Role | Answers | Has logic? | Opinion about the end deliverable? | Side |
|---|---|---|---|---|
| **Integration** | *What external system does this wrap?* | No — pure adapter | No | Producer / public |
| **Plugin** | *What capability does this add to the CORE FRAMEWORK itself?* | No — infrastructure | No | Producer / public |
| **Capability** | *What reusable unit of opinionated work is this?* | **Yes** | **No — outcome-agnostic** | Consumer / private |
| **Tool** | *Whose business logic / which deliverable is this?* | **Yes** | **Yes — outcome-committed** | Consumer / private |

- **Integration** wraps the world in. (Gmail, Drive, LLM provider, ASR API.) No opinion.
- **Plugin** extends the core framework outward so the core stays lean. Orthogonal to the work being done — it changes *how QuackCore behaves*, not *what work happens*. (A new execution strategy, a tracing hook, a provider swap.) `[Chad consensus: plugin kinds — Command/Workflow/Extension/Provider/Configurable — were mostly aspirational scaffolding; only Provider (and partly Workflow/Configurable) had real traction. Formalize the kinds that earn it, not all five.]`
- **Capability** is reusable opinionated logic, **composed from Integrations and other Capabilities**. Has judgment inside (e.g. "choose the best moments" is real opinion). **Outcome-agnostic:** "prepare video" (extract-audio → ASR → pick-moments) doesn't know or care whether the result becomes a short, a comic, or a training set.
- **Tool** is top-level, consumer-specific orchestration composing Capabilities into a complete job. **Outcome-committed:** QuackShorts exists to produce *this* deliverable ending in *this* social upload. CNN's and Fox's QuackShorts are **different Tools** — same shape, different business logic.

### 7. The Capability↔Tool line (the one that blurred in December — now defined)
Both have logic; that's why they blurred. The line is **not structure (both compose) — it is opinion about the outcome + reusability:**
- **Capability** = outcome-agnostic + reusable across tools. If ten tools would reuse it identically, it's a capability.
- **Tool** = outcome-committed + consumer-owned. If only this one deliverable wants this exact chain ending in this exact output, it's a tool.
- **The tell of leakage:** the moment a "capability" hardcodes a specific deliverable, format, or consumer identity ("prepare video *for QuackShorts' 9:16 TikTok*"), it has stopped being a capability and become tool-logic that leaked down. `[Chad consensus: capabilities were intended as the atomic execution unit above integrations/plugins, but never crystallized and got bypassed — this is the least-achieved layer. Treat formalization as earned (§9), not assumed.]`

### 8. The dependency arrows (one-way — enforced, not trusted; see PART V-bis)
```
Tool          (outcome-committed; consumer; private)
  ↓ composes
Capability    (outcome-agnostic reusable logic; consumer; private)   ⇄ may compose other Capabilities
  ↓ composes
Integration   (external wrapper; producer; public)     Plugin (extends core framework; producer; public)
  ↓ depends on                                            ↓ extends
Core          (quackcore: contracts, fs, config, registry, runner)
```
**Hard directional rules (these become linters, §V-bis):**
- A **Tool** may import Capabilities, Integrations, Plugins, Core. Nothing imports a Tool. Ever.
- A **Capability** may import Integrations and **other Capabilities** (composable), and Core. It may **NEVER import a Tool.** (Composable-with-direction: confirmed decision.)
- An **Integration** may import its external SDK and Core. It may **never** import a Capability, a Tool, or a Plugin. It is a leaf.
- A **Plugin** extends Core; does not import Tools/Capabilities.
- **Nothing lower ever depends on anything higher.** This is why CNN's and Fox's tools differ without touching anything public.

### 9. Capability formalization is EARNED, not assumed (governance-critical)
Because capabilities are the least-achieved layer and enumerating them top-down is exactly the December mistake: **reusability is discovered, not designed.** Therefore:
- A capability **starts as a well-factored function inside a Tool.**
- It **graduates** to the shared Capability layer (with a contract, in the private capability package) **the moment a second Tool needs to reuse it** — not before. Rule of three, as governance.
- **Do NOT enumerate a capability catalog up front.** "Which capabilities do we need / what's reusable" is answered by *building tools and watching what repeats*, not by design. The catalog is an *output* of tool-building, never an *input*.

### 10. Discovery — one spine, role-typed (resolves the two-registry muddle)
`[Chad consensus: the two registries (create_plugin / create_integration) were a conceptually-deliberate split — plugins extend core, integrations wrap the world — that was NEVER reconciled; drifted into duplication; unification was implicitly desired, never designed. Registration is boot-time, explicit, allow-list for integrations (treated as untrusted/external), no import-time side effects.]`
**Target:** one coherent discovery spine, **typed by role** (kind = plugin | integration), not two lookalike machines. Boot-time, explicit, no import side effects — preserving the allow-list posture for integrations. `[Buffer-gated — PART VI.]`

---

## PART III — THE PUBLIC CONTRACT (the freeze line)

### 11. The API is a published pip contract — it does not break except at a major version
`quackcore`/`quackintegrations`/`quackplugins` are consumed like open-source pip releases. Their surface is a **public contract**; internal reorganization happens **behind** it, invisibly. `[Chad consensus: no formal versioning existed in December — this discipline is net-new and authoritative.]`

**You do not build "what QuackResearch needs." You build the stable public contract QuackResearch is merely the first consumer of** — so CNN's tool, Fox's tool, and the other 20 slot into the same contract unchanged.

### 12. The freeze-line rule (QuackVerse's analogue of DuckTyper's IR — and note where the freeze line sits)
- **Frozen (no break without a major version):** the Tool authoring contract (`BaseQuackTool`, `run(request, ctx) -> CapabilityResult`, integrations via `ctx.services`); the **Capability invocation contract** (typed request-in / `CapabilityResult`-out — this is the orchestrator-facing freeze line, the "IR of the back office"); `quackcore.contracts` types; the `FileSystemService` surface; the config/secrets pattern; consumer import paths.
- **Free to move behind the freeze line:** which registry backs discovery; whether integrations live in `quackcore` or `quackintegrations`; how plugins register; internal layering; performance.

### 13. The non-breaking-refactor guarantee
**QuackResearch (and every Tool) must be built so it never changes when the plugins/integrations/registry reorganization happens.** It composes against the frozen contract and **must not know** whether `quackintegrations` exists yet or which registry resolves its integrations. If a later internal refactor forces a Tool edit, the refactor broke the contract — the Tool was right. The reorg is **non-breaking by construction.**

---

## PART IV — THE CORE (quackcore), as recon mapped it

### 14. The ring model (verified)
Ring A `contracts/` (pure Pydantic kernel: `CapabilityResult`, `RunManifest`, `StorageRef`/`ArtifactRef`); Ring A `core/` (fs, logging, errors, paths, serialization, operation registry, jobs); Ring B `tools/` (authoring framework); `integrations/`, `modules/` (plugins), `config/`, `adapters/http/`; Ring C `quack-runner/workflow/` (executes a tool → `RunManifest`).

### 15. `quackcore.fs` is a STANDARD, mid-refactor — governed by its own brief
Authoritative detail in **`quack_core-fs-Vision-Invariants-Brief-Rev2.md`** (architect-confirmed). Binding invariants: directionality (`_internal` raises/bare-values → `_ops` raises → `service` the only adapter that catches & returns Results); Result contract `ok`+inline universal (`success`/`.data` deleted); facade final & narrow (`FileSystemService`/`create_service`/`get_service`; fix callers, never re-widen); sandbox → allowed-roots (resolve-then-check, per-instance, safe-by-default, never `allow_absolute=True` as escape); **finish forward, never revert backward.**

### 16. Known current-state defects (recon; all unfinished migration, not design flaws)
`integrations/core/base.py` calls removed `standalone.coerce_path` → every integration `initialize()` dies. `tool_runner.py`+`_build_error_manifest` read old `.success`/`.data`. `integrations/google/config.py:23` imports `_normalize_path` from `config.models` (moved to `config.loader`) — one-line forward fix. `quack-runner/` has no `pyproject.toml`. `llms/service/` split-out `integration.py` is inert dead code (monolith in `service/__init__.py` resolves). Pandoc sound; feared `inspect.stack()` misattributed (it's on `md_to_docx`); needs the `pandoc` binary installed separately.

### 17. Two constraints binding every Tool (recon)
- **LLM has no native structured output** — the Anthropic client drops `response_format`. Structured JSON via **prompt-and-parse + fail-closed validation**, never a native param.
- **Gmail returns a file path; pandoc is path-in/path-out** — the acquire→reduce handoff is file-based and lands inside the fs sandbox question. Artifact-moving tools anchor their `FileSystemService` at an allowed external root.

---

## PART V — TOOL PATTERN, RUNNER, CONFIG (target state, Chad-reconciled)

### 18. The invocation-agnostic Tool (frozen pattern)
A `BaseQuackTool` implementing `run(request, ctx) -> CapabilityResult`. Does not know what invokes it (scheduler / MCP / cron / manual / runner). Orchestrator is a deferred, swappable outer layer. Obtains Integrations from `ctx.services` (runner-injected, immutable). Returns `CapabilityResult.ok(data=...)`; the runner persists output.

### 19. Runner / HTTP / n8n are parallel front-ends over one execution model
`[Chad consensus: runner = local execution engine; adapters/http = remote API surface; n8n = external orchestrator. NOT layered — three ingress paths into the same capability/tool execution. Runner was meant to be its own installable package, was partially extracted from an older quack_core.workflow location, packaging never finished.]` Target: `quack-runner` becomes its own package; execution is invoked the same way regardless of front-end.

### 20. Config (Chad-reconciled)
`[Chad consensus: kernel stays generic (loading/merging/validation/env) and must NOT accumulate per-tool settings; per-tool config lives namespaced under custom[tool_name]; the legacy global config proxy is a transitional shim to retire forward, not a permanent API.]`

---

## PART V-bis — ENFORCEMENT: CUSTOM LINTERS AS THE DETERMINISM LAYER

### 21. Why linters, not just doctrine
The December taxonomy failed because its boundaries were **conceptual, not enforced** — naming intent that drifted. A doctrine document is probabilistic: a little Claude reads it and *mostly* complies, and "mostly" is how drift happens. A **custom linter is deterministic**: the violation fails `make verify-full`, so it is *unconstructable*, not merely discouraged. This is the same move as `hygiene-check` (which already fails the build on test-detection in production), generalized into standing practice.

**The standing loop (adopt as doctrine):** *bad agent behavior observed → write a linter to detect it → (optionally) add the rationale to the doctrine doc.* Cheap to write (often a small prompt's worth of code), and it compounds: the codebase accrues guarantees enforced by code rather than by hoping the LLM remembers. "Anything parseable by code can be linted" — this is a determinism layer on top of the agents.

### 22. What is a linter vs what is a skill-doc judgment (the split that enforces the taxonomy)
- **Mechanically enforceable → LINTER (deterministic, in `verify-full`, ideally fast enough to run in-loop):**
  - Capability imports a Tool → FORBIDDEN. (§8 direction.)
  - Integration imports a Capability/Tool/Plugin → FORBIDDEN (leaf rule).
  - fs directionality: `_internal` imports `service`; `_ops` references Result types → FORBIDDEN.
  - Producer package (`quackcore`/`quackintegrations`/`quackplugins`) imports consumer code → FORBIDDEN (the public/private boundary).
  - Existing: test-detection in production (`inspect.stack()`, `"pytest" in sys.modules`); hardcoded secrets/absolute paths; `.success`/`.data` on results.
- **Judgment-based → SKILL DOC (probabilistic, teaches the call):**
  - "Is this outcome-agnostic (Capability) or outcome-committed (Tool)?" — semantic, a linter can't see meaning. The skill doc teaches the call with worked examples (QuackShorts); the linter locks the *directional* half so the most common drift (capability reaching up into a tool) is already impossible while the judgment half is being made.

### 23. Tooling & the in-loop opportunity
- **grep/AST checks** for the cheap rules (milliseconds) — the direction rules are near-trivial (scan `capabilities/*.py` for tool imports, fail if found). `hygiene-check` is the existing template.
- **`import-linter`** (Python) for layered import contracts — built exactly for "layer A must not import layer B," i.e. the ring model + producer/consumer boundary. Encode the §8 arrows as contracts.
- **`ast-grep`** for structural patterns across languages; fast (<500ms), so the lightest checks can run **inside the agentic turn** — the little Claude self-corrects before proposing, rather than a human paste-back round-trip later. For the relay model, tightening this loop matters more than usual (every round-trip is a human paste).
- Detail lives in a separate handout: **`QuackVerse-Custom-Linter-Strategy.md`** (the rules to implement + the bad-behavior→linter→doctrine loop + skill-doc outline for the judgment call).

---

## PART VI — GOVERNANCE

### 24. Build now vs. gate for later
**Build NOW (cheap, contract-level, unblocks QuackResearch + course + fleet):** this document; the `core/fs` completion (nothing runs until done); the small forward fixes (§16); the **frozen public contract** (PART III); the **directional linters** (§V-bis — cheap, and they protect every subsequent change); QuackResearch itself, against the frozen contract.
**GATE for later (buffer-gated long road — designed now, executed on buffer):** registry unification (§10); the `quackintegrations`/`quackplugins` physical pip split (§5); Plugin-role formalization; the Capability layer's formal extraction (earned by reuse, §9); orchestration beyond "run once by hand / boring scheduled run."

### 25. The first HUD waits on none of this
First published media artifact = a content contract + one hand-authored instance. No integrations, no runner, no fs migration, no reorg. **Ship the first HUD by hand in parallel with everything above.** Recon proved the automation path needs real repair — precisely why the first output must not wait on the machine.

### 26. Authorship (who defines what)
Taxonomy and target state = the **operator's** current judgment (grown since December; driven by real fleet/course needs). **Chad supplies reality-reconciliation** (what December did and why), now folded in as consensus. The person who blurred the plugin/tool cut does not redefine it; extract current-state, keep the target here.

---

## PART VII — REMAINING OPEN QUESTIONS (for future revisions)
- **Capability contract shape (concrete):** when the first capability graduates (§9), pin the exact typed request/result contract and where the private capability package sits relative to tools. (Deferred until a second tool forces the first graduation — do not pre-design.)
- **Plugin kinds to actually formalize:** Provider is proven; which others earn realization vs get dropped. (Resolve when a Plugin is actually needed.)
- **Registry unification mechanism:** the concrete one-spine, role-typed design. (Buffer-gated; design before executing.)
- **The pip split mechanics:** how `quackcore`/`quackintegrations`/`quackplugins` become cleanly separable with independent release cycles without breaking the frozen contract. (Buffer-gated.)

---

## One-line north star
QuackVerse is the tool-building substrate of a headless AI-first media company: **public generic substrate (Integrations wrap the world, Plugins extend the core — shipped as pip) and a private opinionated edge (Capabilities carry reusable logic, Tools carry the deliverable), divided by the pip-publishability line, held apart by one-way dependencies enforced as custom linters, behind a frozen contract — so building the next of 20+ tools is fast.** Build the contract and the linters now; refactor behind them later; ship the media meanwhile.
