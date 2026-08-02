# findings-lane-5-install-packaging-config.md

**Lane 5 — Install / packaging / config readiness**
**Worktree:** `/Users/riverar/repos/profrodai/ducktyper-ai/quackverse-lane5`
**Branch:** `feat/9-make-setup-work` (forked from `feat/7-quacktools-descriptions` @ `c445ee0f`)
**Interpreter:** fresh `.venv` @ CPython 3.13.11, created by `make env` via `uv`.
**Method:** every claim traces to bytes run on the operator's machine (macOS/zsh). Nothing from the cards taken on faith.

> NOTE ON CARD DRIFT: the directory cards claim branch `feat/9-make-setup-work` @ `f4879df3`. That branch did **not** exist on the live repo — the real checkout was `feat/7-quacktools-descriptions` @ `c445ee0f`. `feat/9` was created fresh as a worktree for this recon. Live repo won; cards were stale.

---

## Q1 — Does QuackVerse install cleanly? Does `import quack_core` work with NO sys.path hacks?

**VERDICT: YES. Clean editable install, clean import, zero hacks.**

- Canonical path is `make install-quackcore` (Makefile), which does
  `cd quack-core && uv pip install -e . --python .venv/bin/python`, then asserts
  `import quack_core` and treats failure as "a doctrine failure, not a warning."
- Base install: **resolved 17 packages, built `quack-core` from source, no failures, no network blocks.**
- Doctrine import-check passed:
  `OK: quack_core at .../quack-core/src/quack_core/__init__.py`
  — run with no `PYTHONPATH` and no `sys.path` manipulation.
- Confirmed location-clean: from `/tmp` (CWD = `/tmp`, `sys.path[0]=''`),
  `quack_core` still resolves via the installed path. Import does not depend on CWD.

**The one sys.path hack is isolated and benign.**
- `rg "sys\.path" quack-core/src` -> exactly ONE match:
  `quack-core/src/quack_core/_dev/run_local.py:19`
  `sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), "../..")))`
- `run_local.py` is a **DEV-ONLY local orchestrator** (its docstring: "test chains of
  capabilities without spinning up n8n"). The hack lets that loose script run without an
  install. It is NOT in the `quack_core/__init__` import chain — proven twice: (a) the clean
  import above, (b) the file is a leaf (`neighbors: __init__.py` only, `exports: run_flow`).
- **QuackResearch must never import from `quack_core._dev`.** Nothing else carries a path hack.

**Two things NOT verified (flagged, not chased — scope discipline):**
1. Only base `install-quackcore` was run. The integration extras
   (`gmail, notion, google, drive, pandoc, llms, github, http`) install via `install-all`
   and were **not** resolved here. Lanes 1/2/3 depend on those extras — base importing clean
   does NOT prove the extras resolve. -> FLAG for Lanes 1/2/3.
2. `make structure` printed `Python 3.9.6` — that is the `PYTHON_BIN` fallback
   (`/usr/bin/python3`, below the `>=3.10` floor), NOT the install interpreter. The real
   install uses the `uv`-built 3.13 `.venv`. Cosmetic Makefile wart; recorded, not fixed.

---

## Q2 — How does a tool supply config + secrets? (the clean pattern)

**VERDICT: pattern is clear and proven live. One home per value, secrets from env, no hardcoded paths.**

Mechanism (byte-backed from `config/loader.py`, `config/models.py`, `config/tooling/`):
- Precedence: **defaults -> YAML -> `QUACK_`-prefixed env**, deep-merged (`load_config`).
- Env format: `QUACK_SECTION__KEY=value` -> nested dict (`_get_env_config`, double-underscore split).
- Paths normalized to absolute against project root at load (`_normalize_config_paths`).
  A tool declares a RELATIVE `output_dir`; the kernel absolutizes it. -> "no hardcoded paths".
- Per-tool config lives under `custom[tool_name]`, loaded/validated by
  `config.tooling.load_tool_config(config, "quack-research", QuackResearchConfig)`, where
  `QuackResearchConfig(QuackToolConfigModel)` declares the tool's fields with defaults.

Proven live (env round-trip test):
- `QUACK_GENERAL__ENVIRONMENT=production` -> `c.general.environment == "production"` OK
- `QUACK_LOGGING__LEVEL=warning` -> `c.logging.level == "WARNING"` (validated+normalized on load) OK
- `c.paths.output_dir` -> absolute normalized path from a relative default OK
- `c.custom` -> `[]` on bare config (the per-tool slot `load_tool_config` fills) OK

**Pattern for QuackResearch (§6):**
- Audience profile, LLM provider/model, Gmail label -> non-secret -> `custom["quack-research"]`
  via a `QuackToolConfigModel` subclass + `load_tool_config`.
- Output path -> rides the kernel's normalized `paths` (relative declared, absolutized).
- **Anthropic API key -> NEVER in `QuackConfig`.** Read from env (`ANTHROPIC_API_KEY`) at call
  time by the LLM integration. It is not a config field and must not be persisted into the model.

---

## Q3 — Is the import surface clean, or will the ducktyper/tests/quackverse naming mess bite?

**VERDICT: clean for a tool build. One benign CWD footnote.**

- `rg "ducktyper" quack-core/src/quack_core` -> **0 matches across 228 files / ~1MB.**
  The rename left no corpses in the shipped import graph.
- `find_spec` from repo root: `quackverse` and `quackster` -> **not importable** (no leak).
  `tests` -> resolved to repo-root `tests/__init__.py`.
- Re-run from `/tmp` (CWD not repo root): `tests` -> **not importable**; `quack_core` -> still fine.
- CONCLUSION: the `tests` hit was a pure CWD artifact (empty-string `sys.path[0]`), NOT an
  installed-path leak. A runner-invoked or `python -m` tool never relies on repo-root CWD, so
  `import tests` shadowing cannot bite QuackResearch. Dev-ergonomics footnote, recorded not fixed.

---

## Cross-lane flags (things I needed to peek at — handed off, not documented here)
- **Lanes 1/2/3:** integration extras unverified (Q1 note 1). Confirm your extra resolves via
  `make install-all` before trusting your integration installs.
- **Lane 4:** `_dev/run_local.py` imports `quack_core.contracts.capabilities.demo`
  (`EchoRequest`, `echo_text`) and uses the `ConfigResolver` preset machinery
  (`config_base.py` + `quack_policy.yaml`, "angry_duck"/"polite_duck" presets). That
  contracts/capabilities surface is your territory.

---

## One-paragraph verdict
Install and import are **ready for QuackResearch to lean on**: `quack_core` installs editable in
one canonical `make` target and imports cleanly from any CWD with zero `sys.path` hacks (the single
hack is quarantined in a dev-only script outside the import chain — just never import `quack_core._dev`).
The config/secrets pattern is proven end to end: per-tool values under `custom["quack-research"]` via
a `QuackToolConfigModel` + `load_tool_config`, output path via the kernel's auto-absolutized `paths`,
and the Anthropic key read from env at call time, never stored in config. The import surface is clean
(no `ducktyper` residue, no `quackverse`/`quackster` leak; the `tests` name only shadows when CWD is the
repo root, which no tool invocation depends on). **The only thing left before Lanes 1/2/3 can trust their
own installs is `make install-all` to confirm the integration extras resolve — base install does not
prove that.** For Lane 5's own scope: green.
