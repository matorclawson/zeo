---
name: Dummyproof Makefile Verify
overview: Fix the broken .env loading in the Makefile, rewrite it as a colorized self-documenting command center, and add a scripts/verify_setup.py pre-flight diagnostic that catches every common setup failure before the live session.
todos:
  - id: makefile
    content: "Rewrite Makefile: guarded -include .env (no blanket export), tput colors, grouped help, uv-based RASA runner, and setup/diagnostics/run/demo-data/tutorial/cleanup targets"
    status: completed
  - id: verify-script
    content: "Add scripts/verify_setup.py with sectioned checks: python version, config files, masked secrets incl. JWT expiry and commented-out OPENAI_API_KEY detection, dependencies, agent structure, validate_project, demo data seeding, OpenAI/Deepgram connectivity, model artifacts"
    status: completed
  - id: env-example
    content: Expand .env.example with required/optional sections, per-variable comments, and a do-not-commit warning
    status: completed
  - id: docs
    content: Update README.md, tutorial/TUTORIAL.md, and tutorial/PRESENTER.md to use make verify and make show-demo-data
    status: completed
  - id: smoke-test
    content: Run make verify and make train end to end to confirm the diagnostics pass and the agent builds
    status: completed
isProject: false
---

# Dummy-proof setup: Makefile rewrite + pre-flight verify

## Root cause

[`Makefile`](Makefile) line 18 checks shell variables:

```make
env-check:
	@test -n "$$RASA_LICENSE" || (echo "Missing RASA_LICENSE" && exit 1)
```

Make never reads `.env`, so this always fails. Rasa itself is fine — `rasa/__main__.py:160` calls `load_project_dotenv()`, which runs `load_dotenv(find_dotenv(usecwd=True), override=False)`.

```mermaid
flowchart LR
  EnvFile[".env file"]
  MakeInc["Make: -include .env"]
  Rasa["uv run rasa (python-dotenv)"]
  Verify["scripts/verify_setup.py (python-dotenv)"]
  EnvFile --> MakeInc
  EnvFile --> Rasa
  EnvFile --> Verify
  MakeInc -->|"presence checks only"| Help["help / guards"]
  Verify -->|"authoritative validation"| Report["pass / fail report"]
```

**Design decision:** use `-include .env` for presence detection only, and deliberately **not** a blanket `export`. Make preserves literal quotes on values like `KEY="abc"`; exporting them shadows the environment, and rasa's `override=False` then cannot correct them. Python (`python-dotenv`, already installed via `rasa-pro`) is the single source of truth for parsing and validation.

## 1. Rewrite [`Makefile`](Makefile)

Structure modeled on the provided inspiration: `tput` color variables, banner-commented sections, `.DEFAULT_GOAL := help`, and a grouped help screen.

- `-include .env` guarded by `$(wildcard .env)`; no blanket `export`
- `RASA := uv run rasa` (uv auto-syncs the venv, so a missing `.venv` self-heals — more dummy-proof than `./.venv/bin/python`)
- Avoid `.ONESHELL` (unsupported on macOS GNU Make 3.81, confirmed installed)
- Replace the broken `env-check` with `verify`, which shells out to the Python script

Targets:

- Setup: `install` (`uv sync --prerelease=allow`), `check-uv`, `env` (copies `.env.example` to `.env` if absent, never overwrites)
- Diagnostics: `verify` (pre-flight), `validate` (project validation only, fast)
- Build and run: `train`, `inspect`, `run`
- Demo data: `reset-db` (deletes `data/banking.db` so it reseeds from `data/source/`), `show-demo-data` (prints John Smith's accounts, cards, payees — presenter cheat sheet)
- Tutorial: `tutorial` (prints chapter list and snippet paths)
- Cleanup: `clean`, `clean-all`

`train`, `inspect`, and `run` depend on a lightweight `guard-env` target that fails with a readable message if `.env` is missing, then defer real validation to `verify`.

## 2. New [`scripts/verify_setup.py`](scripts/verify_setup.py)

Colorized sectioned output with `ok` / `warn` / `fail` / `hint` helpers, mirroring the inspiration script. Uses `load_dotenv()` so it validates exactly what rasa will see. Exits non-zero on errors.

Checks:

- **Python environment** — version is 3.11 or 3.12 (per `requires-python` in [`pyproject.toml`](pyproject.toml)); `uv` on PATH
- **Config files** — `.env` exists and is not an untouched copy of `.env.example`; [`agent.yml`](agent.yml), [`integrations.yml`](integrations.yml), [`memory.yml`](memory.yml), [`responses.yml`](responses.yml) exist and parse as YAML
- **Secrets** — masked display of each:
  - `RASA_LICENSE`: present, decodes as a JWT, and reports days until `exp` (expired licenses are a top failure mode)
  - `OPENAI_API_KEY`: present and non-placeholder. Special case: if the key is absent from the environment but a `#OPENAI_API_KEY=` line exists in `.env`, emit the exact hint "uncomment the OPENAI_API_KEY line in .env" — this is the current state of your file
  - `DEEPGRAM_API_KEY`: present (used for both ASR and TTS)
  - Informational only: `RIME_API_KEY`, `LOG_LEVEL`, `RASA_TELEMETRY_ENABLED`
- **Dependencies** — `rasa`, `rasa.calm_v2`, `dotenv`, `aiohttp`, `websockets` importable
- **Agent structure** — counts `skills/*/skill.md` (expects 10), verifies each has `name` and `description` frontmatter; confirms [`tools/banking.py`](tools/banking.py) loads and exposes its 14 `@tool` functions; confirms [`lib/database.py`](lib/database.py) and the 8 JSON seeds under `data/source/`
- **Project validation** — runs `validate_project(Path("."))` from `rasa.calm_v2.validation`, surfacing skill, memory, and tool-constraint errors before `rasa train` is ever attempted
- **Demo data** — seeds the SQLite bank and asserts John Smith resolves with 2 accounts, 3 cards, 3 payees
- **Connectivity** — `GET https://api.openai.com/v1/models` and `GET https://api.deepgram.com/v1/projects` with the configured keys, short timeouts, reporting HTTP status so an invalid key is distinguishable from no network
- **Model artifacts** — warns (not fails) when `models/*.tar.gz` is absent, hinting `make train`

Summary block prints the exact next command: `make train`, `make inspect`, or the specific fix required.

## 3. Expand [`.env.example`](.env.example)

Add banner sections matching the real `.env` layout, mark required versus optional explicitly, note that Deepgram covers both ASR and TTS, and add a comment warning never to commit `.env`.

## 4. Update docs to lead with `make verify`

- [`README.md`](README.md) quick start: replace `make env-check` with `make verify`
- [`tutorial/TUTORIAL.md`](tutorial/TUTORIAL.md) "Before you start": `make verify` as the gate before Step 0
- [`tutorial/PRESENTER.md`](tutorial/PRESENTER.md) pre-flight checklist: `make verify` as the single day-of command, plus `make show-demo-data` for the sticky-note facts

## Out of scope

Keeping OpenAI as the LLM provider in [`integrations.yml`](integrations.yml). Your `.env` carries a `NEBIUS_API_KEY` from another project; the verify script will simply report it as an unused optional variable rather than rewiring the provider.
