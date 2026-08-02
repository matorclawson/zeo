# quack_core.fs — Vision, Invariants & Intended End-State (the guardrail brief)

**Read this before touching a single line of `core/fs`.** This is not a task list — it is the set of constraints you must honor. The completion SOW tells you *what to do*; this tells you *what must remain true no matter what you do*. If a change you're about to make would violate anything here, stop: you are about to destroy the thing this code is trying to become.

---

## Why this matters more than a normal fix

`quack_core.fs` is not just a filesystem helper for one tool. The intent is that it becomes **the default way AI agents interact with the local filesystem in Python** — the filesystem layer of an AI-native standard library. That ambition sets the bar: **ultra-polished, robust, and coherent**, not merely working. It is also the foundation the whole QuackVerse rests on: if `quack_core` is solid, QuackTools can be built *fast*, and building QuackTools fast is what makes the AI-first media company possible. So this code is load-bearing twice over — once for QuackResearch today, once for everything QuackVerse wants to become. Treat it accordingly.

**Corollary: your job is to FINISH a vision, not to invent one.** A previous engineer ("Chad") designed this refactor. The design is right. The danger is not that the design is wrong — it's that a capable hand, ignorant of the intent, "improves" it sideways and quietly dissolves the boundary. Do not do that. When in doubt, preserve the boundary and ask.

---

## The design (Chad's, endorsed — these are BINDING invariants)

The refactor applies **hexagonal / ports-and-adapters** architecture to the filesystem domain. Three layers, each with one responsibility. This separation is the whole point; keep it absolute.

### Invariant 1 — Three layers, one responsibility each
- **`_internal/` — the raw implementations.** Written for machines the way Python intends: accept **already-normalized `Path` objects**, do one thing well, and **raise normal Python exceptions** when they fail. They know nothing about result objects, sandboxing, or presentation.
- **`_ops/` — composition.** Builds higher-level behaviors ("copy an entire directory" = list + mkdir + copy-each) out of the primitives. **Still uses exceptions** as its control-flow mechanism. Still no presentation concern.
- **`service/` — the ONLY adapter.** The single layer that: normalizes paths, enforces the sandbox, catches **every** exception, maps failures into the structured result format, and returns typed `*Result` objects that **never raise** to the caller. This is the only layer that knows the external contract.

### Invariant 2 — Exception-handling is a PRESENTATION concern, owned only by the service layer
The code that actually copies a file must not know whether it's used in a CLI, a web server, an AI tool, or another library. It says "I couldn't copy this because of a `PermissionError`" by *raising*. Only the outermost (service) layer decides how that failure is presented (structured result). **Never** scatter try/except + result-mapping down into `_internal`/`_ops`. If you find yourself catching exceptions below the service layer to return a result, you are muddying the boundary — stop.

### Invariant 3 — Normalize once, at the boundary
Every public (service) API normalizes the incoming path **exactly once**. From that point inward, **every** internal function receives a clean, absolute `Path`. No internal function ever re-normalizes, re-parses, or second-guesses a path. This is why the internals can be simple: they trust the boundary did it.

### Invariant 4 — The domain logic has NO opinion about presentation
The filesystem operations must remain frontable by an AI tool, a REST API, a CLI, or another Python library **by swapping only the outer adapter**. If a change makes the operations assume they're behind the AI-tool result format, you've re-coupled what the refactor decoupled. The structured-result model is the *adapter's* choice, not the domain's.

### Invariant 5 — Safe by default (sandbox), but see the OPEN QUESTION below
Operations are confined to a base directory; anything resolving outside it is rejected **before** the operation runs. This is deliberate: an agent told "delete everything" must not reach the whole disk. Conservative by default is correct. (The *shape* of the allowed region is the one open design question — §Open Question.)

### The result contract (the current, correct shape — callers must move TO this)
The live `*Result` objects use **`ok`** as the canonical success field and expose payload **inline** (e.g. `FileInfoResult.exists/is_file/is_dir/size`), **not** a `.data` wrapper, and **not** `.success`. This is the new contract. Any caller still reading `.success`/`.data` is on the OLD contract and must be moved forward (see §Finish Forward).

---

## The intended end-state (Chad's words — TARGET, not current status)

Chad described the destination as if complete. **It is not complete on the branch (`c445ee0f`).** Hold his description as the *target you are finishing toward*, not a report of what's true:

- "The service layer becomes an adapter… the only place that knows the external contract."
- "The same operations can be exposed through an AI tool, a REST API, a CLI, or another Python library simply by changing the outer adapter."
- "If we decide tomorrow that every error should include telemetry, correlation IDs, localization, or richer diagnostics, that's a service-layer change — we don't modify fifty filesystem methods."
- "Improvements to copy performance or directory traversal remain entirely within the internal layer and don't risk changing the public contract."

These are the properties the finished refactor must *actually exhibit* — use them as acceptance criteria, not as things already achieved.

---

## What is NOT yet true (the stranded callers — proven by execution, not cards)

The migration landed in `core/fs` but its downstream consumers were left on the old contract. Recon (five Claudes running the code) found:

1. **`integrations/core/base.py` calls a removed surface.** It calls `standalone.coerce_path(...)` / `coerce_path_str(...)` against `quack_core.core.fs.service`, but that facade was narrowed — its `__all__` is only `FileSystemService/create_service/get_service` and `__getattr__` raises `AttributeError` for everything else. The real functions live in `core/fs/normalize.py`. Result: **every** `BaseIntegrationService.initialize()` dies (LLM, Gmail, Pandoc).
2. **`tool_runner.py` (+ `_build_error_manifest`) reads the OLD result shape** (`.success` + `.data`) while live `FileInfoResult` is `.ok` + inline. Result: the runner can't complete one call, and the error path shares the bug.
3. **`tools/mixins/env_init.py` already has a `_normalize_fs_result` shim** (`.data`→`.value` fallback, marked "DEADLINE v3.0") — evidence the migration was known-incomplete and worked-around rather than finished.

These are not design flaws. They are an **unfinished cutover.** Your job is to complete it.

---

## FINISH FORWARD — the one rule that protects the vision

There are two ways to make the stranded callers work again, and they are **opposite**:

- ✅ **FORWARD (do this):** update every caller to the new contract — read `.ok` + inline fields; obtain normalization through the sanctioned `FileSystemService` API. This *completes* the boundary Chad drew.
- ❌ **BACKWARD (never do this):** re-expose the old free functions (`coerce_path`, etc.) on the `service` facade, or widen results back to `.success`/`.data`, so old callers keep working unchanged. This is the smaller diff and it is **forbidden** — it reintroduces exactly the coupling the refactor existed to remove, and it re-muddies the boundary. Faster today, fatal to the vision.

If a task feels like it wants the backward path because it's less work, that is the signal to take the forward path. Delete the `_normalize_fs_result` shim as part of finishing forward; do not add more like it.

---

## THE OPEN QUESTION — sandbox shape (do NOT guess; needs a ruling)

Chad's sandbox is **binary**: either jailed to a single `base_dir` (rejects everything outside, and resolves symlinks so a repo-side symlink to external storage is *also* rejected), or `allow_absolute=True` which disables sandboxing **entirely**. There is no middle setting.

But the project policy is **"no generated artifacts in the monorepo — write to one designated external root."** That needs a *third* option the code doesn't have: **allow exactly one external root (plus the repo base), and nothing else.**

**This is a genuine design decision, not a bug to patch blind. Before implementing, answer:**
1. Does the fs **service** already accept a constructor `base_dir`? If yes, the cleanest solution may be: QuackResearch (and any artifact-writing tool) anchors its fs `base_dir` at the external artifact root — **no core change**, the sandbox just relocates intact.
2. If `base_dir` is hard-wired to repo root, implement an **allowed-roots** model: after `.resolve()`, accept if the path is under **any** allowed root (repo base **plus** the one designated external root); deny otherwise. Thread the external root through the service constructor / config (defaults → YAML → `QUACK_` env). This preserves "deny everything else" while permitting exactly one external subtree.

**Do not** solve this by reaching for `allow_absolute=True` — that throws away the safety that is the sandbox's entire reason to exist. Whichever path, the invariant "safe by default, one narrow escape, never wide-open" must survive.

---

## Acceptance bar (because this is a standard, not a patch)

When you're done, all of these must hold:
- The three-layer boundary is intact and *cleaner* than you found it (no new cross-layer leaks; the `_normalize_fs_result` shim gone, not multiplied).
- Every stranded caller reads the new contract; **zero** callers on `.success`/`.data`.
- `integrations/core/base.py` reaches normalization through the sanctioned API; `standalone` facade is **not** re-widened.
- The runner completes a real `run_on_file` call end-to-end, and its error path builds a clean failure manifest.
- The sandbox decision is implemented per the ruling, "safe by default / one narrow external root / never wide-open" preserved.
- It passes `make verify-full` (format-check → ruff → mypy strict → hygiene-check → pytest+coverage) on a clean install. New/changed code fully typed. No production code detects tests.
- The public contract is documented at the service layer as *the* contract, so the next consumer (the next QuackTool) doesn't have to reverse-engineer it from bytes.

---

## If you're unsure
Preserve the boundary and ask. A question costs a message. A muddied boundary costs the vision — and this code is trying to become the default way agents touch the filesystem in Python. Finish what was started; don't reinvent it.
