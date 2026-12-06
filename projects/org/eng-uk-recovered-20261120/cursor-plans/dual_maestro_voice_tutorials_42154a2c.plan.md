---
name: Dual Maestro Voice Tutorials
overview: Migrate both CALM v1 samples into two fully self-contained Rasa Maestro + Deepgram voice tutorials (Autono for car purchase, Schedora for appointments), each mirroring the banking reference layout so either folder can become its own public repo with zero cross-dependencies.
todos:
  - id: phase-0-bootstrap
    content: Bootstrap both folders as banking-shaped Maestro shells (pyproject, agent/integrations, Makefile, .env.example) + root index README
    status: completed
  - id: phase-1-autono-agent
    content: "Implement Autono finished agent: lib/seed, tools, all skills (showcase reserve_car, composition schedule→reserve), verify+train"
    status: completed
  - id: phase-1-autono-tutorial
    content: Author Autono tutorial/TUTORIAL.md, PRESENTER.md, TAGS.md, snippets from finished tree
    status: completed
  - id: phase-2-schedora-agent
    content: "Implement Schedora finished agent: lib/seed, tools, all skills (showcase book_appointment, composition book→add_contact), verify+train"
    status: completed
  - id: phase-2-schedora-tutorial
    content: Author Schedora tutorial pack + snippets from finished tree
    status: completed
  - id: phase-3-docs-cleanup
    content: Per-project README/AGENTS/cursor rules; delete CALM v1 trees; dual smoke make verify + make train
    status: completed
isProject: false
---

# Dual Maestro Voice Tutorials (Car + Appointments)

## Source inventory (short)

This monorepo has two independent **CALM v1** samples (`rasa-pro~=3.16.0rc3`, flows + actions + MCP/A2A). Neither has Maestro Skills yet.

| Sample | Domain | Today |
|--------|--------|--------|
| [`car-purchase-assistant/`](car-purchase-assistant/) | Automotive retail + financing | 9 flows, sub-agents (MCP research, A2A shopping, MCP appointments), mock financing actions, `cars.json` |
| [`appointment-booking-assistant/`](appointment-booking-assistant/) | Healthcare scheduling + contacts | 4 flows, MCP appointment server, JSON contacts DB |

**Gold standard to clone:** [rasa-maestro-voice-banking-skills](https://github.com/RasaHQ/rasa-maestro-voice-banking-skills) — layout, Makefile/`verify_setup.py`, progressive-control teaching spine, tutorial/snippets shape, Deepgram Inspector wiring.

---

## Proposed personas / branding

| Agent | Persona | Brand | Suggested public repo |
|-------|---------|-------|------------------------|
| Car | **Autono** | **Rasa Motors** | `rasa-maestro-voice-car-purchase-skills` |
| Appointments | **Schedora** | **Clinic of Rasa** | `rasa-maestro-voice-appointment-skills` |

Demo identities (seeded, like banking’s John Smith):

- Autono: **Alex Rivera** — accounts, loans, credit profile, reservation state
- Schedora: **Jamie Chen** — contacts Joe (@JoeMyers) and Mary (@MaryLu), bookable clinic slots

---

## Repo-split layout (non-negotiable)

Keep **two sibling, fully autonomous project roots**. No shared `lib/`, scripts, seed data, or Makefile across them. Root README becomes a thin index + “how to extract each folder into its own repo.”

```text
agentic-orchestration-samples/
├── README.md                          # index only; points at both; split instructions
├── car-purchase-assistant/            # = future rasa-maestro-voice-car-purchase-skills
│   ├── agent.yml, integrations.yml, memory.yml, responses.yml
│   ├── pyproject.toml, uv.lock, Makefile, .env.example
│   ├── skills/, tools/, lib/, data/source/, scripts/, tutorial/
│   ├── AGENTS.md, .cursor/rules/rasa-skills.mdc
│   └── (no references outside this folder)
└── appointment-booking-assistant/     # = future rasa-maestro-voice-appointment-skills
    └── (same banking-shaped tree, independent copies)
```

When splitting later: copy/move one folder → new git root. Each already has its own `pyproject.toml`, `.venv`, `.env`, and docs.

**Important DX choice (matches banking):** collapse MCP/A2A **protocol demos** into in-process `@tool` + `lib/` mock backends. Preserve **user-facing capability parity**, not the requirement to start external servers during a live session. Port seed data from `cars.json`, mock search, financing helpers, and appointment generators into each project’s `data/source/` + `lib/`.

---

## Capability → skill/tool parity

### Autono (car purchase)

| Source capability | New skill | Tools / notes |
|-------------------|-----------|----------------|
| `car_research` + Tavily/recommend | `research_cars` | `search_cars`, `recommend_cars` (mock corpus from existing mock_data + cars inventory) |
| `car_shopping` + A2A reserve | `shop_cars` + **`reserve_car`** | `check_availability`, `find_similar_cars`, `list_dealers`, **`finalize_reservation`** |
| `schedule_new_appointment` | `schedule_dealer_appointment` | `query_available_slots`, `book_appointment` |
| `check_credit_score` | `check_credit_score` | `validate_identity`, `get_credit_score` |
| `check_loan_affordability` | `check_affordability` | `calculate_affordability` |
| `check_existing_loans` | `check_existing_loans` | `list_existing_loans` |
| `check_balance` | `check_balance` | `list_accounts`, `check_balance` |
| `calculate_loan` | `calculate_loan` | `calculate_financing` |
| (new, banking parity) | `car_faq` | `references/` prose |
| (new) | `intro`, `goodbye`, `human_handoff` | handoff ticket tool |

**Progressive-control showcase:** `reserve_car` — consequential side effect (holds inventory at a dealer). Uses `tool_constraints` + `requires_confirmation`, reason-scoped `if:`, verbatim `utter:`/`responses.yml`, and one `:::ordered_block` for pick-vehicle → confirm → reserve.

**Composition showcase:** `schedule_dealer_appointment` invokes `@skill.reserve_car` when no reserved `car_model`/`dealer_name` exists (banking’s transfer → add_payee pattern).

### Schedora (appointments)

| Source capability | New skill | Tools / notes |
|-------------------|-----------|----------------|
| `schedule_new_appointment` | **`book_appointment`** | `query_available_slots`, `book_appointment` |
| `add_contact` | `add_contact` | `add_contact` |
| `list_contacts` | `list_contacts` | `list_contacts` |
| `remove_contact` | `remove_contact` | `remove_contact` |
| (new) | `clinic_faq` | `references/` |
| (new) | `intro`, `goodbye`, `human_handoff` | handoff tool |

**Progressive-control showcase:** `book_appointment` — books a real (mock) clinic slot. Confirmation gate before `book_appointment`, ordered block for list-slots → select → confirm → book, reason/urgency `if:` scopes, recording/privacy `utter:` on activate.

**Composition showcase:** `book_appointment` invokes `@skill.add_contact` when the user wants to save the doctor/clinic as a contact and that handle is missing.

---

## Teaching spines (same concept order, domain names)

```mermaid
flowchart LR
  s0[0 scaffold+voice] --> s1[1 FAQ prose]
  s1 --> s2[2 first tool]
  s2 --> s3[3 tool_constraints]
  s3 --> s4[4 showcase skill]
  s4 --> s5[5 composition]
  s5 --> s6[6 fast-forward]
  s6 --> s7[7 voice pass]
  s7 --> s8[8 flywheel]
```

| Step | Autono artifact | Schedora artifact |
|-----:|-----------------|-------------------|
| 0 | `agent.yml` / Deepgram | same |
| 1 | `car_faq` | `clinic_faq` |
| 2 | `check_balance` | `list_contacts` |
| 3 | constrain `check_balance` / financing tool | constrain `remove_contact` |
| 4 | **`reserve_car`** | **`book_appointment`** |
| 5 | schedule ↔ `@skill.reserve_car` | book ↔ `@skill.add_contact` |
| 6 | paste remaining skills | paste remaining |
| 7–8 | voice + tighten one control | same |

Each project gets its own `tutorial/TUTORIAL.md`, `PRESENTER.md`, `TAGS.md`, and `tutorial/snippets/step-00…`.

---

## Stack / DX (copy from banking, specialize per project)

Per folder:

- `rasa-pro==3.19.0.dev2` via `uv` + `pyproject.toml` (`prerelease = "allow"`)
- `integrations.yml`: OpenAI + Inspector Deepgram ASR `flux-general-en` + TTS `aura-2-andromeda-en` (exact banking pattern)
- Makefile: `-include .env` **without** blanket `export`; `RASA := uv run rasa`; targets `install env verify validate train inspect run show-demo-data reset-db tutorial clean clean-all`
- `scripts/verify_setup.py`: full banking check set (Python 3.11/3.12, keys, license JWT expiry, commented-out `OPENAI_API_KEY` detection, deps, skills/tools, `validate_project`, seed assertions, OpenAI/Deepgram connectivity, model size WARN on stubs)
- `scripts/show_demo_data.py`: presenter cheat sheet for that domain’s seed entities
- Forbidden: no new CALM v1 (`config.yml`, classic `domain.yml`, flow YAMLs under `data/`). Delete obsolete v1 trees **after** Maestro parity is green.

Tools use:

```python
from rasa.calm_v2.tools.decorator import tool, ToolContext
from rasa.calm_v2.tools.result import ToolResult
```

---

## Phased implementation

### Phase 0 — Bootstrap both shells
Clone banking skeleton into each folder (pyproject, agent/integrations/memory/responses stubs, Makefile, `.env.example`, `.gitignore`, empty skills). Update root [`README.md`](README.md) to describe the dual Maestro tutorials and future split.

### Phase 1 — Autono finished agent
1. Port `lib/` + seed (`data/source/`: cars, dealers, mock search snippets, Alex’s finances/contacts as needed)
2. Implement shared `tools/*.py`
3. Implement all skills to full parity (showcase `reserve_car` first among side-effect skills)
4. `make verify` → `make train` until green

### Phase 2 — Schedora finished agent
Same sequence; port appointment slot generator + contacts seed into local `lib/`; showcase `book_appointment`.

### Phase 3 — Tutorial packs (last)
Generate snippets **from the finished trees** so paste sets never drift. Author `TUTORIAL.md` / `PRESENTER.md` / `TAGS.md` per project (~75–90 min Autono; ~60–75 min Schedora given smaller surface).

### Phase 4 — Docs + cleanup
- Per-project `README.md`, `AGENTS.md`, `.cursor/rules/rasa-skills.mdc` leading with `make verify`
- Remove CALM v1 leftovers (`config.yml`, `domain/`, `data/flows/`, `actions/` as rasa_sdk, `sub_agents/`, external `servers/`/`mcp_server/` once logic lives in `lib/`)
- Smoke both: `make verify` then `make train` (document any key gaps clearly)

---

## Acceptance criteria

- [ ] Full user-facing parity tables above implemented
- [ ] Zero cross-folder imports or shared runtime resources
- [ ] Each folder is a drop-in banking-shaped Maestro project
- [ ] `make verify` actionable on missing/wrong keys; detects commented-out OpenAI keys
- [ ] `make train` produces a real (non-stub) model artifact per project
- [ ] `make inspect` is the documented voice+text path
- [ ] Tutorials paste-first with presenter escape hatches
- [ ] No CALM v1 artifacts remain in either finished tree
- [ ] Suggested public names documented; do **not** create GitHub repos unless asked

---

## Stop condition

This is the plan only. Wait for explicit **“implement the plan”** (or equivalent) before writing files.