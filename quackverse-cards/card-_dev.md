# QuackVerse Directory Card — _dev

**Documented by:** Claude · **Date:** 2026-06-28 · **Repo state:** branch `feat/9-make-setup-work`, commit `f4879df3` (from QV-LLM file headers)
**Completeness:** full — saw 2 of 2 files. Both files' `neighbors` headers reference only each other and no sub-directories are indicated, so this appears to be the whole directory. Basis is the headers, not a directory listing I ran myself.

## 1. What this directory is for
`_dev/` is developer-only tooling for `quack-core`. Its single job is to provide a **local orchestrator** that runs chains of capabilities on a developer's machine for manual testing — explicitly so you don't have to stand up the n8n workflow engine to exercise them (`run_local.py` docstring: "LOCAL ORCHESTRATOR (DEV ONLY) ... test chains of capabilities without spinning up n8n"). It's a manual smoke-test / demo harness, not part of the shipped runtime — signalled by the `_dev` (underscore-private) name.

## 2. What's inside
- `__init__.py` — empty package marker (only the QV-LLM header block, no code). Makes `_dev` an importable package; exports nothing.
- `run_local.py` — the local orchestrator. Defines and exports `run_flow()`, and is runnable as a script (`if __name__ == "__main__": run_flow()`). On import it prepends two-levels-up (`quack-core/src`) to `sys.path` so `quack_core` resolves when run directly — the inline comment calls this "project root", though it actually resolves to the `src` dir. `run_flow()` imports `EchoRequest`/`echo_text` from `quack_core.contracts.capabilities.demo` and drives three demonstration calls, printing the result of each:
  1. default echo — `echo_text(EchoRequest(text="World"))`; prints `status`, `data`.
  2. valid preset — `preset="angry_duck"`; prints `status`, `data`.
  3. invalid preset — `preset="missing_preset"`, expected to fail; prints `status`, plus `machine_message` (error code) and `human_message`.

## 3. What it exposes to the rest of the codebase
Effectively nothing. `__init__.py` is empty, so `from quack_core._dev import ...` yields no public surface. `run_local.py`'s header lists `run_flow` as its export, but it's meant to be **run**, not imported (e.g. `python -m quack_core._dev.run_local`). No production code should import from here — consistent with it being a dev-only entry point.

## 4. What it depends on
- **Other QuackVerse directories:** `contracts/` — specifically `quack_core.contracts.capabilities.demo` (`EchoRequest`, `echo_text`). That demo capability is the only QuackVerse code it touches.
- **Third-party libraries:** none. Standard library only (`os`, `sys`).

## 5. Config & secrets (only what lives in this directory)
No secrets, credentials, or hardcoded absolute paths (no `/Users/...`, no API keys) in this directory. One finding: `run_local.py` mutates `sys.path` at import time with `sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), "../..")))`. The path is computed relative to `__file__` (not hardcoded), but a runtime `sys.path` hack is a code smell — a workaround for the package not yet being installable/importable on its own. The presets (`"angry_duck"`, `"missing_preset"`) are passed as call arguments, not configuration this directory reads.

## 6. Tests
None in this directory, and no mirrored `tests/.../_dev/` path seen (UNVERIFIED — I could not list `tests/`). `_dev/` is itself a manual smoke-test harness rather than something that gets unit-tested; an automated test for `run_flow` would be unusual.

## 7. Maturity
In-progress dev scaffolding — functional but minimal. Evidence: the git branch is literally `feat/9-make-setup-work` (commit `f4879df3`), i.e. active work on making setup/packaging work; the `sys.path` insert is the kind of workaround you write before an editable/proper install exists; and the harness only exercises the `demo`/`echo` placeholder capability, not real ones. It's coherent and runnable (not abandoned), but it's a small convenience pinned to a demo, not a finished tool.

## 8. Summary
`_dev/` is `quack-core`'s developer-only corner. It contains a single working script, `run_local.py`, whose `run_flow()` manually drives the demo `echo` capability through default, valid-preset, and error cases — letting a developer smoke-test capability chains locally without standing up n8n. It depends only on `contracts/capabilities/demo` and the standard library, exposes essentially no importable surface (the `__init__.py` is empty; the script is meant to be run, not imported), and carries no secrets. A runtime `sys.path` insert and the `feat/9-make-setup-work` branch mark it as early, setup-era scaffolding: small, honest, and intentionally outside the production path.
