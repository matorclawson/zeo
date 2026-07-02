# QuackResearch — Act 1 Findings Synthesis & Unblock Path

*Consolidates the five lane findings (llms, gmail, pandoc, tools+runner, install/config), all run against the live branch `feat/9-make-setup-work` @ `c445ee0f` (the cards' `f4879df3` does not exist — confirmed by every lane). This is the artifact that turns five recons into an ordered build plan.*

---

## The headline: recon succeeded by finding what reading could not

Five Claudes ran the code. They found **four blockers invisible to the directory cards** — and three of the four are the **same root cause**. Nothing found is a design flaw; every blocker is an *unfinished-migration seam*. The architecture holds; the branch is mid-refactor and the refactor's downstream edits were never made. That is the cheapest category of problem: mechanical repair of a sound design.

**Meta-finding (bank it):** the cards were actively misleading — all stamped a commit (`f4879df3`) that does not exist. Lane 4's first draft, written *from the cards*, asserted the runner was "ready to lean on." Live execution proved that false; Lane 4 discarded the draft and re-derived from bytes. "The render is the only verdict" holds in Python: reading structure told a confident, wrong story; running the code told the truth.

---

## The shared root cause: an unfinished `core/fs` migration

Three of the four blockers are one thing wearing three masks. `core/fs` was refactored — the result-object shape changed, the `standalone` facade was narrowed, and the path sandbox was tightened — and the callers downstream were never updated.

| Lane | Symptom | Same root cause |
|---|---|---|
| **1 — LLMs** | `initialize()` → `AttributeError: standalone has no attribute 'coerce_path'` | `core/fs/service` facade narrowed its `__all__` to `FileSystemService/create_service/get_service` and `__getattr__`-raises everything else; `integrations/core/base.py` still calls the removed free functions (`coerce_path`, `coerce_path_str`). |
| **2 — Gmail** | (blocked earlier by its own import, see below — but would hit the same wall on `initialize()`) | Same `BaseIntegrationService.initialize()` path as Lane 1. |
| **3 — Pandoc** | conversion genuine, but FS **sandbox** rejects any read/write outside repo base_dir; resolves symlinks and denies external targets | `core/fs/normalize.py coerce_path(..., allow_absolute=False)` jails to a single base_dir; the "no artifacts in the monorepo" policy needs an external root the sandbox can't currently allow. |
| **4 — Runner** | `run_on_file` → `AttributeError: 'FileInfoResult' object has no attribute 'data'` | `tool_runner.py` reads the **old** FS result contract (`.success` + `.data`); live `FileInfoResult` is the **new** shape (`.ok` + inline fields, no `.data`). Error-manifest builder shares the bug. |

**Consequence:** roughly **one repair effort** (finish the `core/fs` migration) unblocks LLM init, Gmail init, pandoc, *and* the runner simultaneously. This is not four fixes; it is one migration completed, plus the small separate items below.

---

## The four blockers, precisely

### BLOCKER 1 (shared) — `core/fs` migration incomplete
Two sub-parts, both in `core/fs` and its callers:
- **1a — narrowed facade:** re-expose `coerce_path`/`coerce_path_str` on the `core/fs/service` facade, **or** migrate `integrations/core/base.py` to the sanctioned `FileSystemService` API. Unblocks *every* `BaseIntegrationService.initialize()` (LLM, Gmail, Pandoc).
- **1b — stale result contract in the runner:** update `tool_runner.py` (and `_build_error_manifest`) to the new `FileInfoResult` shape (read `.exists`/`.ok` + inline fields, drop `.data`), or route FS reads through the `_normalize_fs_result` shim that `tools/mixins/env_init.py` already uses.

### BLOCKER 2 — Gmail one-line stale import
`integrations/google/config.py:23` imports `_normalize_path` from `config.models`; it lives in `config.loader`. One-line fix: `from quack_core.config.loader import _normalize_path`. Call site (`:337`, single positional arg) already matches. Isolated; one consumer repo-wide.

### BLOCKER 3 — `quack-runner` is not a package
`quack-runner/` has no `pyproject.toml`/`setup.py`, so `ToolRunner` can't be imported by a normal install (only via `PYTHONPATH` hack). Add a `pyproject.toml` declaring a `quack-core` dependency. (The code itself is fine once Blocker 1b lands.)

### BLOCKER 4 — FS sandbox vs. "no artifacts in the repo" policy (a decision, not just a fix)
The sandbox jails all IO to one base_dir and sees through symlinks. The project policy is "generated artifacts live outside the monorepo." These are structurally incompatible as written. Lane 3's proposed shape (a **spec, owned by whoever owns `core/fs`**): replace the single-`base_dir` check with an **allowed-roots** model — accept a path if, after `.resolve()`, it is under *any* allowed root (repo base_dir **plus** one designated external artifact root); deny everything else. Thread the external root through the fs-service constructor/config (defaults → YAML → `QUACK_` env, per Lane 5). **Open question to resolve first:** does the fs *service* already accept a constructor `base_dir`? Lane 3 could not confirm (it's a `service/` package, out of Lane 3's scope). If yes, QuackResearch may just anchor its base_dir at the external root and no core change is needed; if base_dir is hard-wired, the allowed-roots change is required.

---

## Two design constraints that reshape Act 2 (independent of the blockers)

### C1 — the LLM has NO native structured output (Lane 1, F2)
The Anthropic client silently drops `LLMOptions.response_format`. **`DailyHudContent` JSON must be obtained by prompt-and-parse + fail-closed schema validation, never a native structured-output parameter.** This makes §4-stage-4 (validate, fail-closed) load-bearing, not decorative: the model can return malformed JSON and nothing upstream prevents it.

### C2 — Gmail returns a FILE PATH, and it collides with the sandbox (Lanes 2 + 3 together)
`download_email` writes the HTML to disk and returns the *path* (not the HTML string). Pandoc's `convert_html_to_markdown` also takes *paths* in and writes a *path* out. So the entire acquire→reduce handoff is **file-based**, and it lands squarely inside Blocker 4's sandbox problem: Gmail wants to write a file, pandoc wants to read it, and the sandbox jails both. **The acquire→reduce seam is the sandbox decision.** Two acquire shapes exist (Lane 2): Path A reads the written file back (sanctioned, costs a disk round-trip); Path B calls `process_message_parts` in-memory (leaner, reaches past the service — a coupling wart). §4 chooses once Blocker 4 is decided.

---

## What is CONFIRMED READY (so the repair is scoped, not sprawling)

- **Install + import + config** (Lane 5): `quack_core` installs editable, imports clean from any CWD, zero `sys.path` hacks (the one hack is quarantined in `_dev`, outside the import chain — never import `_dev`). Config/secrets pattern proven: per-tool values under `custom["quack-research"]` via `QuackToolConfigModel` + `load_tool_config`; secrets from env at call time; `ANTHROPIC_API_KEY` never in config.
- **Tool-authoring contract** (Lane 4, Q1+Q2): `class QuackResearch(IntegrationEnabledMixin, LifecycleMixin, BaseQuackTool)` with a class-attr `name="quack-research"`; integrations arrive via `ctx.services` (runner-injected, immutable), read with `require_service`; returns `DailyHudContent` as `CapabilityResult.ok(data=...)` — the tool does **not** write JSON, the runner does.
- **LLM call surface** (Lane 1): `create_integration()` resolves unambiguously to the monolith (`service/__init__.py:84`, proven by import); the split-out `service/integration.py` is inert dead code to ignore; `initialize()` then `chat(messages, options) -> IntegrationResult[str]`.
- **Gmail acquire surface** (Lane 2): `list_emails(query=None)` (builds from `gmail_labels`/`gmail_days_back`) → stubs; `download_email(msg_id)` per message. Label *name*, not ID.
- **Pandoc reduce surface** (Lane 3): `convert_html_to_markdown(html_path, output_path, config, metrics?)` — genuine pypandoc shell-out; the feared `inspect.stack()` canned-output risk was **misattributed** (it's on the `md_to_docx` path QuackResearch never calls). Needs the `pandoc` **binary** installed separately from the extra.

---

## The ordered unblock path (Act 2 preconditions, in dependency order)

1. **Finish the `core/fs` migration (Blocker 1a + 1b).** Re-expose/migrate `coerce_path` on the service facade; update the runner + error-manifest to the new `FileInfoResult` shape. *Unblocks LLM/Gmail/Pandoc init and the runner in one stroke.* Owner: `core/fs`.
2. **Fix the Gmail one-line import (Blocker 2).** `config.models` → `config.loader`. Owner: config/integrations.
3. **Package `quack-runner` (Blocker 3).** Add `pyproject.toml` with a `quack-core` dep. Owner: packaging.
4. **Decide the sandbox model (Blocker 4).** First answer: does the fs service already accept a constructor `base_dir`? If yes → anchor QuackResearch at the external root, no core change. If no → implement the allowed-roots model. Owner: `core/fs`. *This one is a decision + possible change, and it gates the acquire→reduce file handoff (C2).*
5. **Provision `ANTHROPIC_API_KEY`** via the `.env` mechanism (out of every lane's scope so far; needed for the first real completion).
6. **Then build QuackResearch** per the Lane-4 skeleton, designing §3/§4 around C1 (prompt-and-parse, validate fail-closed) and C2 (file-based acquire→reduce, shape chosen by the Blocker-4 decision).

**Fixes 1–3 are mechanical and small.** Fix 4 is the one real decision. Note that 1–4 are repairs to `core/fs`, `config`, `packaging`, and the runner — **not** to any integration's own logic, which the lanes confirmed sound.

---

## The governance line (unchanged, and now sharper)

Every blocker above is on the path to running QuackResearch *through the runner* — i.e. the **cadence** path. **None of them block the hand-authored first HUD.** The first published comic needs only the §3 content contract + one hand-authored `DailyHudContent` instance, which requires no integration, no runner, no fs migration, no key. So: **the fs migration and QuackResearch build proceed in parallel with — not ahead of — hand-authoring the first HUD instance.** The recon found that the automation path needs real repair; that is precisely why the first comic must not wait on it. Fix `core/fs` because it unblocks the whole back office; ship the first HUD by hand because it doesn't need any of this.
