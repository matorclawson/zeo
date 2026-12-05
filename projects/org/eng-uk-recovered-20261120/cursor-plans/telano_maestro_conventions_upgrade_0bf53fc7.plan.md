---
name: Telano Maestro Conventions Upgrade
overview: "Upgrade the finished Telano Maestro agent in-place to rasa-pro 3.19.0.dev3 conventions: gpt-5.2 without temperature, local-first tools, default_session_start, plain-prose tool refs, and updated verify/docs/tutorial — preserving full telecom parity."
todos:
  - id: baseline
    content: Reproduce baseline make train; note current behavior
    status: completed
  - id: pin-model
    content: Pin rasa-pro==3.19.0.dev3, Python 3.10-3.13, gpt-5.2, remove temperature; uv sync
    status: completed
  - id: session-start
    content: Add default_session_start ordered block; demote intro
    status: completed
  - id: tool-split
    content: Local-first tools.py split; rename reset_router tool to factory_reset_router
    status: completed
  - id: prose
    content: Replace all @tool. with plain prose; trim import_tools
    status: completed
  - id: verify-docs
    content: Upgrade verify_setup.py + README/AGENTS/rules/tutorial/snippets
    status: completed
  - id: smoke
    content: make verify && make train; exercise parity conversations
    status: completed
isProject: false
---

# Upgrade Telano to Maestro 3.19.0.dev3 conventions

## Scope decision

**Upgrade in place** on [`cursor/maestro-voice-telco-skills`](.) (finished Telano agent). Do **not** wipe and re-scaffold — the agent already has full telecom parity; this pass only closes convention gaps vs your new brief. Do **not** commit unless asked.

**Filled placeholders:** repo = this starterpack; domain = telecom care (Telano / Telecom of Rasa); parity = intro/FAQ, check bill, diagnostics, reboot, factory reset showcase, internet composition, handoff, goodbye + Deepgram voice.

## Baseline (first, before edits)

1. Confirm current tree trains: `make train` (expect success on `dev2`).
2. Note known noise vs new rules: `@tool.` prose, shared-only tools, no `default_session_start`, `gpt-4.1-mini` + `temperature`, pin `dev2`.
3. After the upgrade, re-run `make verify && make train` and exercise parity utterances in Inspector (text is enough if mic unavailable).

## Concrete gaps → fixes

### 1. Version + model

- [`pyproject.toml`](pyproject.toml): `rasa-pro==3.19.0.dev3`, `requires-python = ">=3.10,<3.14"`
- Regenerate lock: `uv sync --prerelease=allow`
- [`integrations.yml`](integrations.yml) + [`endpoints.yml`](endpoints.yml): `model: gpt-5.2`, **delete** `temperature`
- Mirror into [`tutorial/snippets/step-00-scaffold/`](tutorial/snippets/step-00-scaffold/)
- [`scripts/verify_setup.py`](scripts/verify_setup.py): accept Python 3.10–3.13

### 2. Session start (deterministic identity)

Add [`skills/default_session_start/skill.md`](skills/default_session_start/skill.md) exactly per your pattern:

- `routing.engine_managed: true`
- `import_tools: [load_customer_profile]`
- `:::ordered_block` → `execute_tool: load_customer_profile` then `action: utter_greet`

Keep [`responses.yml`](responses.yml) `utter_greet` as the greeting source.

Demote [`skills/intro/skill.md`](skills/intro/skill.md) to orientation-only (capabilities / “what can you do”) — **remove** profile-load prose and `import_tools`; greeting is no longer intro’s job.

### 3. Local-first tool split + rename collision

| Tool | Destination | Notes |
|---|---|---|
| `load_customer_profile` | keep [`tools/telco.py`](tools/telco.py) | session start + shared |
| `run_speed_test` | keep shared | used by diagnostics + reset |
| `get_bill_summary`, `list_bill_charges` | [`skills/check_bill/tools.py`](skills/check_bill/tools.py) | drop from shared |
| `list_routers`, `factory_reset_router` (renamed from `reset_router`) | [`skills/reset_router/tools.py`](skills/reset_router/tools.py) | fixes skill/tool name collision |
| `create_support_ticket` | [`skills/human_handoff/tools.py`](skills/human_handoff/tools.py) | drop from shared |

Trim `import_tools` to only shared tools still needed. Skills with only local tools: **no** `import_tools`.

Ensure every `context.memory.set(...)` key remains declared (already true; re-check after moves). Keep `username_from_context` / `resolve_username` helpers in [`lib/database.py`](lib/database.py).

### 4. Skill prose: kill `@tool.`

Across all `skills/*/skill.md` and `tutorial/snippets/**`:

- Replace `@tool.foo` with plain `Call foo` / `call foo`
- Keep `@skill.<id>` and `@block.<id>` only
- Update `reset_router` skill body to call `factory_reset_router`
- Update `tool_constraints` keys to the renamed tool

### 5. Verify + docs + tutorial

Extend [`scripts/verify_setup.py`](scripts/verify_setup.py):

- Discover `@tool` in `tools/*.py` **and** `skills/*/tools.py`
- **Fail** if any `skills/*/skill.md` contains `@tool.`
- **Note** (warn/info) zero-arg tools
- Keep existing secrets / connectivity / model-size checks

Rewrite conventions in:

- [`.cursor/rules/rasa-skills.mdc`](.cursor/rules/rasa-skills.mdc)
- [`AGENTS.md`](AGENTS.md)
- [`README.md`](README.md) (pin `dev3`, local-first tools, session start, gpt-5.2)
- [`tutorial/TUTORIAL.md`](tutorial/TUTORIAL.md), [`PRESENTER.md`](tutorial/PRESENTER.md)
- Regenerate paste snippets from the finished tree last (step-00…06)

Teaching spine stays the same concept order; step 0 adds `default_session_start` + `endpoints.yml`; step 2/4 snippets reflect local `tools.py` and renamed factory-reset tool.

### 6. Smoke (acceptance)

```bash
make verify
make train
make inspect
```

Parity utterances (text or voice):

1. Session opens with Serena Williams already loaded (no LLM “call load profile”)
2. “Can you explain my February bill?”
3. “My internet is slow” → diagnostics → reboot path
4. “Please factory-reset my router” → confirmation + `factory_reset_router`
5. FAQ / handoff / goodbye

## Out of scope

- Creating a new public GitHub repo
- Committing / opening a PR unless you ask
- Reintroducing CALM v1 flows/actions

```mermaid
flowchart TD
  baseline[Baseline_train_inspect] --> pin[Pin_dev3_gpt52]
  pin --> session[Add_default_session_start]
  session --> tools[Split_local_vs_shared_tools]
  tools --> prose[Rewrite_skill_prose_no_at_tool]
  prose --> verify[Update_verify_docs_tutorial]
  verify --> smoke[verify_train_inspect_parity]
```
