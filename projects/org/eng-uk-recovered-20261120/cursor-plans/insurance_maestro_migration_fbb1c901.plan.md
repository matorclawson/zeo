---
name: Insurance Maestro Migration
overview: Migrate the CALM v1 insurance starter (Poly / Universal Insurance) into a finished Rasa Maestro Skills + Deepgram voice agent and live tutorial, cloning DX/layout from the banking reference with full capability parity.
todos:
  - id: scaffold
    content: Scaffold Maestro project (pyproject, agent/integrations/memory/responses, Makefile, .env.example) from banking reference; persona Poly / Universal Insurance
    status: completed
  - id: backend-tools
    content: Port CSV demo data to data/source JSON + lib/database.py; implement tools/insurance.py with full parity tools
    status: completed
  - id: skills-parity
    content: Implement all skills (intro, insurance_faq, view_policies, check_claim_status, schedule_inspection, file_claim showcase, handoff, goodbye, leave_feedback)
    status: completed
  - id: verify-dx
    content: Specialize verify_setup.py + show_demo_data.py; ensure Makefile targets and no .env export
    status: completed
  - id: train-smoke
    content: Run make verify + make train; fix calm_v2 validation until real model artifact
    status: completed
  - id: tutorial-pack
    content: Author TUTORIAL.md, PRESENTER.md, TAGS.md, and snippets/step-00..N from finished tree
    status: completed
  - id: docs-cleanup
    content: Rewrite README/AGENTS/.cursor/rules; remove CALM v1 trees and temp reference clone
    status: completed
isProject: false
---

# Migrate Insurance Starter → Maestro Voice Skills Tutorial

## 1. Source inventory (short)

This repo is a **CALM v1** insurance starter (Rasa Pro 3.17 via Docker), not Skills/`calm_v2`.

| Area | What exists |
|---|---|
| Persona / brand | **Poly** at **Universal Insurance**; demo customer **Serena** (ID `123`) |
| Capabilities | File auto/home claim, check claim status (5 paths), view policies, FAQ/RAG (`docs/`), handoff, goodbye + feedback, session greeting |
| Backend | CSV mock DB: [`db/customers.csv`](db/customers.csv), [`db/policies.csv`](db/policies.csv), [`db/claims.csv`](db/claims.csv) |
| Actions | 7 custom actions under [`actions/`](actions/) |
| Voice | None — Socket.IO chat widget only |
| Stack gap | No `pyproject.toml` / uv; Docker Makefile; classic `config.yml` / `domain/` / flow YAMLs |

**Reference to clone:** [RasaHQ/rasa-maestro-voice-banking-skills](https://github.com/RasaHQ/rasa-maestro-voice-banking-skills) (local skim under `.tmp-rasa-maestro-ref/` — do not ship). Patterns: `agent.yml` + `integrations.yml` Deepgram, Makefile/`verify_setup.py`, progressive-control spine, paste-first tutorial.

**Suggested public name (do not create unless asked):** `rasa-maestro-voice-insurance-skills`

---

## 2. Capability → skill / tool parity

| Source capability | New skill | Tools / notes |
|---|---|---|
| Session start + personalized greeting | `intro` | `load_customer_profile` → project memory (`customer_first_name`) |
| Enterprise Search / FAQ (`docs/auto.txt`, `docs/homeowners.txt`) | `insurance_faq` | Prose + `references/` only (no tools) |
| View policies (premium/limit) | `view_policies` | `list_policies` (read) |
| Check claim status (statuses 0–4 + not found) | `check_claim_status` | `check_claim_status`; status-scoped `if:` + utters |
| Inspection scheduling (status 2) | `schedule_inspection` | `schedule_inspection`; composed from status skill |
| File claim (auto vs home) + summary + verify + submit | **`file_claim`** (showcase) | `list_policies`, `submit_claim`; ordered collect; confirm submit |
| Incident date normalization | (helper in `lib/` + tool or skill guidance) | `normalize_incident_date` (optional tool) or lib used by submit |
| Human handoff | `human_handoff` | `create_handoff_ticket` |
| Goodbye | `goodbye` | Compose `@skill.leave_feedback` |
| Thumbs feedback | `leave_feedback` | Memory + responses only |
| Help / bot challenge / fallback | Fold into `intro` + project `responses.yml` + agent rules | Match source wording in short TTS-friendly sentences |
| Claim #12345 hardcode on submit | Keep demo behavior in `submit_claim` | Same UX; optional write to SQLite for realism |

**Shared Python surface (banking shape):**

- [`tools/insurance.py`](tools/insurance.py) — all `@tool` defs (`ToolContext` / `ToolResult`)
- [`lib/database.py`](lib/database.py) — SQLite seeded from [`data/source/*.json`](data/source/) (customers, policies, claims) converted from current CSVs
- Project [`memory.yml`](memory.yml) — `customer_id` / `customer_first_name` (Serena defaults)
- Project [`responses.yml`](responses.yml) — greeting override with `rephrase: true`

---

## 3. Progressive-control showcase

**Chosen showcase: `file_claim`**

Why (banking analogue of `block_card`): submitting a claim is the high-stakes / hard-to-undo side effect; it naturally needs the full control ladder in one skill:

1. `tool_constraints` on `submit_claim` with `requires` (policy + required incident fields) + `requires_confirmation`
2. Scoped `if:` for **Car vs Homeowner** field sets (time/location only for auto)
3. Verbatim `utter:` + skill `responses.yml` for summary / confirm / submitted
4. `:::ordered_block` so collection order matches the live demo (description → date → … → verify → submit)

**Composition step (spine step 5):** `check_claim_status` → `@skill.schedule_inspection` when status is inspection-ready — teaches cross-skill wiring without bloating the showcase.

---

## 4. Teaching spine (domain names, fixed concept order)

| Step | Teach | Artifact |
|---:|---|---|
| 0 | Scaffold + voice once | `agent.yml`, `integrations.yml`, `intro` |
| 1 | Prose skill + references | `insurance_faq` |
| 2 | First `@tool` | `view_policies` + `list_policies` |
| 3 | Progressive control | `check_claim_status` + `tool_constraints.requires` claim number |
| 4 | Showcase | `file_claim` (all levers) |
| 5 | Composition | `check_claim_status` `@skill.schedule_inspection` |
| 6 | Fast-forward rest | `human_handoff`, `goodbye`, `leave_feedback`, polish `intro` |
| 7 | Voice demo | Deepgram mic via `make inspect` |
| 8 | Flywheel | Tighten one control after a failure |

Target live session: **75–90 minutes**.

---

## 5. Target stack & DX (clone banking; specialize insurance)

- `rasa-pro==3.19.0.dev2` via [`pyproject.toml`](pyproject.toml) + `uv` (`prerelease = "allow"`)
- [`integrations.yml`](integrations.yml): OpenAI + Inspector Deepgram ASR `flux-general-en` / TTS `aura-2-andromeda-en`
- [`agent.yml`](agent.yml): `Poly`, voice enabled, short TTS persona, Universal Insurance rules
- Makefile: `-include .env` for presence only — **no blanket `export`**; `RASA := uv run rasa`; targets `install`, `env`, `verify`, `validate`, `train`, `inspect`, `run`, `show-demo-data`, `reset-db`, `tutorial`, `clean`, `clean-all`
- [`scripts/verify_setup.py`](scripts/verify_setup.py): same sectioned checks as banking (JWT expiry, commented-out `OPENAI_API_KEY`, connectivity, model size WARN)
- [`scripts/show_demo_data.py`](scripts/show_demo_data.py): Serena’s policies + claim IDs cheat sheet
- Docs: README + `AGENTS.md` + `.cursor/rules/rasa-skills.mdc` leading with `make verify`
- Tutorial pack authored **last** from finished tree: `tutorial/TUTORIAL.md`, `PRESENTER.md`, `TAGS.md`, `snippets/step-00…`

**Remove after parity (CALM v1):** `config.yml`, `credentials.yml`, `endpoints.yml`, `domain/`, flow YAMLs under `data/`, `actions/`, Docker-centric Makefile behavior, Socket.IO `chatwidget/` as primary path (Inspector replaces it). Keep FAQ corpus content by moving into `skills/insurance_faq/references/`.

```mermaid
flowchart LR
  subgraph src [CALM_v1_source]
    flows[flows_and_domain]
    actions[custom_actions]
    csv[db_CSVs]
  end
  subgraph dst [Maestro_Skills]
    skills[skills_folders]
    tools[tools_insurance_py]
    sqlite[lib_database_SQLite]
    voice[integrations_Deepgram]
  end
  flows --> skills
  actions --> tools
  csv --> sqlite
  skills --> voice
```

---

## 6. Phased implementation order

1. **Scaffold** — Copy banking skeleton (`pyproject.toml`, Makefile, `.env.example`, `agent.yml`, `integrations.yml`, empty memory/responses, scripts stubs); rebrand to Poly / Universal Insurance.
2. **Backend** — Convert CSV → `data/source/*.json` + `lib/database.py`; implement tools in `tools/insurance.py`.
3. **Skills to full parity** — Implement all skills above; validate with `validate_project` / fix calm_v2 errors properly (Python `True`/`False` in `if:`, descriptions only on llm_settable fields).
4. **DX** — Specialize `verify_setup.py` + `show_demo_data.py` for insurance seeds/skills/tools.
5. **Train smoke** — `make verify` then `make train` until a real (non-stub) model artifact exists.
6. **Tutorial last** — Generate paste sets from finished tree; write PRESENTER timing + TAGS recovery (fill banking gaps that were referenced but missing).
7. **Docs + cleanup** — README/AGENTS/rules; delete obsolete CALM v1 trees and any local `.tmp-rasa-maestro-ref/` clone from the working tree.

---

## 7. Acceptance criteria

- Full parity table above implemented
- `make verify` actionable on missing/bad keys (incl. commented `OPENAI_API_KEY`)
- `make train` produces a real model archive
- `make inspect` is the documented voice+text demo path
- Tutorial paste-first; finished tree is the unrehearsed escape hatch
- No CALM v1 artifacts left in the finished tree
- Layout/DX recognizable vs the banking reference
