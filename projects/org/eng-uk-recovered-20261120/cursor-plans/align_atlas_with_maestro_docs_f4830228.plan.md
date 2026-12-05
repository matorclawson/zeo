---
name: Align Atlas with Maestro docs
overview: "Bring the published Atlas companion (`rasa-maestro-voice-agent-tutorial`) and the hosted voice tutorial in line with current Maestro docs: `rasa init --engine maestro`, rasa-pro 3.19.0.dev3, GPT-5.2, skill-local tools by default, and a reliable demo-traveler bootstrap so the first conversation can load Maya Chen from SQLite."
todos:
  - id: bump-runtime
    content: Bump companion to rasa-pro 3.19.0.dev3 and GPT-5.2 in pyproject/integrations/endpoints; refresh lockfile
    status: completed
  - id: relocate-tools
    content: Move skill-owned tools into skills/*/tools.py; keep only load_customer_profile + list_bookings shared; switch imports to rasa.calm_v2; fix import_tools
    status: completed
  - id: fix-bootstrap
    content: Make load_customer_profile accept optional customer_id; wire intro to load profile; ensure booking tools ground on Maya/SQLite
    status: completed
  - id: sync-snippets-docs
    content: Regenerate tutorial/snippets and update AGENTS.md, cursor rules, README for init/tools/model guidance
    status: completed
  - id: update-hosted-tutorial
    content: "Fix rasa-community chapters: --engine maestro, local-first tools, calm_v2 imports, GPT-5.2 / 3.19.0.dev3"
    status: completed
  - id: verify-both
    content: make validate/train/verify on companion; make verify on community; grep for stale flags/models/imports
    status: completed
isProject: false
---

# Align Atlas tutorial with current Maestro docs

## Scope

Edit the published companion at [rasa-maestro-voice-agent-tutorial](rasa-maestro-voice-agent-tutorial/) (GitHub: `RasaHQ/rasa-maestro-voice-agent-tutorial`) and the hosted chapters under [rasa-community/src/content/tutorials/voice-ai-agent/](rasa-community/src/content/tutorials/voice-ai-agent/). Leave the older local worktree `rasa-voice-agent-tutorial/` alone unless you later ask to sync it.

## Root causes of the reported failures

| Feedback | Cause in current project |
| --- | --- |
| `rasa init --template voice` invalid | Chapter 1 teaches a non-existent flag; current docs use `rasa init --engine maestro` (also already on the community homepage). |
| Pin / package drift | Companion pins `rasa-pro==3.19.0.dev2`; docs + team want `3.19.0.dev3`. |
| GPT model | `integrations.yml` / `endpoints.yml` use `gpt-4.1-mini`; team wants `gpt-5.2`. |
| All tools global | Every tool lives in `tools/travel.py` and is pulled via `import_tools`. Docs: skill-owned tools belong in `skills/<id>/tools.py` (auto-discovered); only true cross-skill helpers stay at project root. |
| `load_customer_profile` “doesn’t accept any argument” | Tool schema has zero LLM-visible params (only injected `context`). Models often invent `customer_id` / `name` and the call fails schema validation. |
| Passenger / SQLite never understood | `intro` never loads the profile (insurance `intro` does). If profile load fails, booking tools never surface Maya’s itinerary even though SQLite + `memory.yml` initial values exist. |
| Tool import path | Tutorial teaches `from rasa_sdk import …`; current docs and insurance demos use `from rasa.calm_v2.tools…`. |

## Companion repo changes

### 1. Bump runtime + models

- [pyproject.toml](rasa-maestro-voice-agent-tutorial/pyproject.toml): `rasa-pro==3.19.0.dev3`; widen `requires-python` to `>=3.11,<3.14` to match docs (3.10–3.13).
- [integrations.yml](rasa-maestro-voice-agent-tutorial/integrations.yml) and [endpoints.yml](rasa-maestro-voice-agent-tutorial/endpoints.yml): `model: gpt-5.2`.
- `uv lock` / `make install` so the lockfile and venv match.

### 2. Relocate tools (local vs shared)

Keep only true cross-skill helpers at project root `tools/`:

- `load_customer_profile` — used by `intro`, `authenticate`, `check_itinerary`, `human_handoff`
- `list_bookings` — used by `check_itinerary`, `find_booking`, `report_baggage`

Move skill-owned tools into auto-discovered local modules (docs form: `skills/<id>/tools.py`):

| Tool | New home |
| --- | --- |
| `verify_traveler_pin` | `skills/authenticate/tools.py` |
| `get_booking` | `skills/find_booking/tools.py` |
| `get_flight_status` | `skills/flight_status/tools.py` |
| `cancel_booking` | `skills/change_booking/tools.py` |
| `submit_baggage_report` | `skills/report_baggage/tools.py` |

Then:

- Strip those names from each skill’s `import_tools` (local tools need no declaration).
- Keep `import_tools` only for the shared two where needed.
- Replace the `rasa_sdk` try/except with the documented calm_v2 imports.
- Extract shared DB helpers that local tools need into [lib/database.py](rasa-maestro-voice-agent-tutorial/lib/database.py) (already the right place) so skill tools do not import from `tools/`.

```mermaid
flowchart LR
  subgraph shared [tools/ shared]
    loadProfile[load_customer_profile]
    listBookings[list_bookings]
  end
  subgraph local [skills/*/tools.py]
    pin[verify_traveler_pin]
    getBooking[get_booking]
    flight[get_flight_status]
    cancel[cancel_booking]
    baggage[submit_baggage_report]
  end
  intro --> loadProfile
  checkItinerary --> loadProfile
  checkItinerary --> listBookings
  findBooking --> listBookings
  findBooking --> getBooking
  flightStatus --> flight
  changeBooking --> cancel
  reportBaggage --> listBookings
  reportBaggage --> baggage
  authenticate --> pin
```

### 3. Fix demo traveler bootstrap

- Give `load_customer_profile` an optional LLM-visible arg so invented args do not crash the call:

```python
async def load_customer_profile(
    customer_id: str | None = None,
    context: ToolContext = None,
) -> ToolResult:
```

  Ignore/normalize `customer_id` against the demo SQLite row (still default Maya / `456`).

- Update [skills/intro/skill.md](rasa-maestro-voice-agent-tutorial/skills/intro/skill.md) to match insurance: `import_tools: [load_customer_profile]` and instruct “if customer first name is missing, call `load_customer_profile`” before orienting.
- Keep project [memory.yml](rasa-maestro-voice-agent-tutorial/memory.yml) `initial_value`s for Maya as a belt-and-suspenders seed.
- Ensure `list_bookings` / booking tools always resolve via `resolve_customer_id` falling back to `DEMO_CUSTOMER_ID`, and return the traveler display name in `llm_response` so the model can ground answers even before names are in memory.

### 4. Regenerate snippets + agent docs

Refresh [tutorial/snippets/](rasa-maestro-voice-agent-tutorial/tutorial/snippets/) from the corrected files (especially step-00 scaffold models, step-02 itinerary tools layout, later steps’ `import_tools`).

Update [AGENTS.md](rasa-maestro-voice-agent-tutorial/AGENTS.md), [.cursor/rules/rasa-skills.mdc](rasa-maestro-voice-agent-tutorial/.cursor/rules/rasa-skills.mdc), and [README.md](rasa-maestro-voice-agent-tutorial/README.md):

- Install / init: `rasa init --engine maestro`, pin `3.19.0.dev3`
- Tool placement rule (local by default; shared only when ≥2 skills need it)
- Import path: `rasa.calm_v2.tools…`
- Model: GPT-5.2

## Hosted tutorial (`rasa-community`) updates

- [01-scaffold.md](rasa-community/src/content/tutorials/voice-ai-agent/01-scaffold.md): replace `rasa init --template voice` with `rasa init --engine maestro`; mention the wizard writes `.env`, installs coding-agent skills, trains, and can open Inspector; note Deepgram is configured in this tutorial’s companion `integrations.yml` (wizard itself is LLM-focused).
- [03-first-tool.md](rasa-community/src/content/tutorials/voice-ai-agent/03-first-tool.md): teach local-first tools (`skills/check_itinerary/tools.py` for itinerary-owned logic if any; shared `load_customer_profile` / `list_bookings` via `import_tools`); switch import example to `rasa.calm_v2`; explain why those two stay shared.
- Chapters 4–8 / 10: scrub any remaining “everything lives in `tools/`” framing; keep progressive-control syntax as already corrected to the installed dialect (`requires:` strings, `requires_confirmation`, `schema:`, etc. — that already matches the new docs).
- Pin or mention `rasa-pro==3.19.0.dev3` and GPT-5.2 where install / config is shown (scaffold + any model callouts).

## Verification

In `rasa-maestro-voice-agent-tutorial`:

```bash
uv sync   # or make install
make validate
make train
make verify
make show-demo-data
```

Smoke the first turn path mentally/via inspect if keys are present: greet → intro loads profile → “What trips do I have?” → `list_bookings` returns Maya’s Lisbon/Tokyo rows.

In `rasa-community` (Node 22):

```bash
make verify
```

Final greps: no `--template voice`, no `gpt-4.1-mini`, no `3.19.0.dev2`, no `from rasa_sdk import tool` in tutorial prose or companion sources.