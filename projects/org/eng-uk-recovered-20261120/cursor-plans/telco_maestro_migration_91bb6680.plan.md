---
name: Telco Maestro Migration
overview: Migrate starterpack-telco-en from CALM v1 flows into a finished Rasa Maestro (calm_v2) Deepgram voice agent plus paste-first tutorial, cloning the banking reference DX while preserving full telecom capability parity.
todos:
  - id: scaffold
    content: Scaffold pyproject/uv, agent.yml, integrations.yml, memory.yml, responses.yml, .env.example
    status: completed
  - id: backend
    content: Port CSV seeds to data/source JSON + lib/database.py + tools/telco.py
    status: completed
  - id: skills
    content: Implement all skills to parity; reset_router as progressive-control showcase; internet_troubleshooting composition
    status: completed
  - id: dx
    content: Makefile (no export .env), verify_setup.py, show_demo_data.py
    status: completed
  - id: train
    content: make verify + make train green; fix calm_v2 validation
    status: completed
  - id: tutorial
    content: Author TUTORIAL/PRESENTER/TAGS + snippets from finished tree
    status: completed
  - id: docs-cleanup
    content: README/AGENTS/cursor rules; delete CALM v1 trees after parity
    status: completed
isProject: false
---

# Migrate Telco Starter → Maestro Voice Skills Tutorial

## Locked defaults (source-adapted)

| Placeholder | Value |
|---|---|
| Use case | Telecom care (slow internet + billing) |
| Persona | **Telano** |
| Brand | **Telecom of Rasa** |
| Language | `en` |
| Session length | 75–90 min |
| Package | `rasa-pro==3.19.0.dev2` via `uv` + `prerelease = "allow"` |
| Demo customer | Serena Williams (`customer_id=123`) from existing CSVs |
| Suggested public name | `rasa-maestro-voice-telco-skills` (propose only; do not create) |

**Showcase skill:** [`reset_router`](data/network/flow_reset_router.yml) — remote factory reset is the irreversible analogue of banking’s `block_card`. The source flow is thin; the finished skill will be **enriched** with the full progressive-control ladder (confirmation, `if:`, verbatim `utter:`, ordered block) while remaining true to the product meaning (bot resets the router; user reboot stays a separate skill).

Reference layout to clone: [RasaHQ/rasa-maestro-voice-banking-skills](https://github.com/RasaHQ/rasa-maestro-voice-banking-skills).

---

## 1. Source inventory (short)

Pure **CALM v1** starter (Rasa Pro 3.17.0 / Docker). No `agent.yml`, `skills/`, `tools/`, `lib/`, or voice.

| Area | Present today |
|---|---|
| Flows | 13 under [`data/`](data/) (internet, billing, general, patterns) |
| Actions | 6 classes in [`actions/`](actions/) |
| Slots | 15 production + 1 test override in [`domain/`](domain/) |
| Seed | [`csvs/customers.csv`](csvs/customers.csv), [`csvs/billing.csv`](csvs/billing.csv) |
| RAG | [`docs/`](docs/) + `EnterpriseSearchPolicy` |
| Channels | rest + socketio chat widget; **no** ASR/TTS |

---

## 2. Capability → skill / tool parity

| Source capability | New skill | Tools / notes |
|---|---|---|
| `pattern_session_start` + `action_get_customer_info` | `intro` | `@tool.load_customer_profile` |
| `pattern_search` + `docs/*` | `telco_faq` | Prose + `references/` (no EnterpriseSearchPolicy) |
| `understand_bill` + verify/recap actions | `check_bill` | `get_bill_summary`, `list_bill_charges` |
| `run_diagnostics` + `actions_run_speed_test` | `run_diagnostics` | `run_speed_test` (mock; keep override for demos) |
| `reboot_router` | `reboot_router` | Collect confirmation that user power-cycled |
| `reset_router` | **`reset_router` (showcase)** | `reset_router` side-effect tool + full control ladder |
| `fix_internet_slow` | `internet_troubleshooting` | Composes `@skill.run_diagnostics`, `@skill.reboot_router`, `@skill.reset_router`; speed branches via `if:` |
| `flow_speak_with_human` / cannot-handle handoffs | `human_handoff` | Optional `create_support_ticket` tool |
| `goodbye` + `leave_feedback` | `goodbye` | Feedback rating in skill memory / responses |
| `bot_challenge` / `flow_help` | Folded into `intro` + agent rules | No separate skills |

**Parity table (actions → tools):**

| Old action | New `@tool` |
|---|---|
| `action_get_customer_info` | `load_customer_profile` |
| `action_verify_bill_by_date` | `get_bill_summary` |
| `action_recap_bill` | `list_bill_charges` |
| `actions_run_speed_test` | `run_speed_test` |
| (new) remote reset | `reset_router` |
| `action_sleep_few_sec` | Drop (voice pacing ≠ sleep actions) |
| `action_session_start` stub | Drop |

---

## 3. Target tree (clone banking, specialize names)

```text
agent.yml, integrations.yml, memory.yml, responses.yml
pyproject.toml, uv.lock, Makefile, .env.example
skills/{intro,telco_faq,check_bill,run_diagnostics,reboot_router,
        reset_router,internet_troubleshooting,human_handoff,goodbye}/
tools/telco.py
lib/database.py
data/source/{customers,billing,routers}.json
scripts/{verify_setup.py,show_demo_data.py}
tutorial/{TUTORIAL.md,PRESENTER.md,TAGS.md,snippets/step-00…06/}
AGENTS.md, .cursor/rules/rasa-skills.mdc
```

**Remove after parity:** [`config.yml`](config.yml), [`credentials.yml`](credentials.yml), [`endpoints.yml`](endpoints.yml), [`data/`](data/) flows, [`domain/`](domain/), [`actions/`](actions/), Docker-era Makefile pieces, CALM e2e under [`tests/`](tests/), and relocate FAQ text from [`docs/`](docs/) into `skills/telco_faq/references/`.

---

## 4. Showcase design (`reset_router`)

Mirrors banking `block_card` levers on a telco side effect:

- **`import_tools`:** `load_customer_profile`, `reset_router`, `run_speed_test`
- **`tool_constraints`:** `reset_router` requires `session.reset_router.reset_confirmed` (or device id) + `requires_confirmation` with utter confirm/deny; `on_success` verbatim
- **`utter:`:** activate warning (settings wipe); conditional warning when reason is “still slow after reboot”
- **`if:`:** branch standalone reset vs post-troubleshooting; offer post-reset diagnostics
- **`:::ordered_block`:** confirm customer/device → call reset → optional re-test

Teaching spine (names adapted, order fixed):

| Step | Concept | Artifact |
|---:|---|---|
| 0 | Scaffold + voice | `agent.yml`, `integrations.yml` |
| 1 | Prose + references | `telco_faq` |
| 2 | First `@tool` | `check_bill` + `get_bill_summary` |
| 3 | `tool_constraints.requires` | bill month required before lookup |
| 4 | Progressive-control showcase | `reset_router` |
| 5 | Composition `@skill.*` | `internet_troubleshooting` |
| 6 | Fast-forward rest | intro, diagnostics, reboot, handoff, goodbye |
| 7 | Voice demo | Deepgram via `make inspect` |
| 8 | Flywheel | tighten one control after a failure |

---

## 5. Stack / DX specifics (non-negotiable)

- **`agent.yml`:** Telano persona; `voice.enabled` + `asr/tts: deepgram`; short TTS-friendly rules
- **`integrations.yml`:** OpenAI LLM; inspector Deepgram ASR `flux-general-en` + TTS `aura-2-andromeda-en` (banking pattern)
- **Makefile:** `-include .env` for presence only — **no blanket `export`**; `RASA := uv run rasa`; targets: `install`, `env`, `verify`, `validate`, `train`, `inspect`, `run`, `show-demo-data`, `reset-db`, `tutorial`, `clean`, `clean-all`
- **`verify_setup.py`:** port banking sections — Python 3.11/3.12, keys + license JWT expiry, commented-out `OPENAI_API_KEY` detection, deps, skill structure, `validate_project`, demo seed, OpenAI/Deepgram connectivity, model size WARN for stub archives
- **Secrets:** `.env` / `.env.example` only (`RASA_LICENSE`, `OPENAI_API_KEY`, `DEEPGRAM_API_KEY`)
- **Boolean `if:`:** Python `True`/`False`; `description:` only on llm_settable / collect-owned memory

---

## 6. Phased implementation

```mermaid
flowchart LR
  plan[Plan_parity] --> scaffold[Scaffold_uv_agent]
  scaffold --> backend[lib_tools_seed]
  backend --> skills[All_skills_parity]
  skills --> dx[Makefile_verify]
  dx --> train[Train_green]
  train --> tutorial[Tutorial_snippets]
  tutorial --> docs[README_AGENTS_rules]
  docs --> delete[Remove_CALM_v1]
```

1. Scaffold `pyproject.toml`, root Maestro YAMLs, `.env.example`, `.gitignore`
2. Port seed data → `data/source/*.json` + `lib/database.py`; implement `tools/telco.py`
3. Implement all skills to full parity (showcase + composition first-class)
4. Makefile + `verify_setup.py` + `show_demo_data.py`
5. `make verify` → `make train` until real model artifact; fix calm_v2 validation properly
6. Author `tutorial/` + paste snippets **from the finished tree**
7. Rewrite README / AGENTS.md / `.cursor/rules/rasa-skills.mdc` leading with `make verify`
8. Delete obsolete CALM v1 trees once parity is confirmed

---

## 7. Acceptance

- Full parity per tables above
- `make verify` actionable on bad keys/config; `make train` real model (not tiny stub)
- `make inspect` is the documented voice+text demo path
- Tutorial paste-first; presenter escape hatches (`PRESENTER.md`, `TAGS.md`)
- No CALM v1 artifacts left
- Layout/DX recognizable vs banking reference

**Stop here until you say to implement.**