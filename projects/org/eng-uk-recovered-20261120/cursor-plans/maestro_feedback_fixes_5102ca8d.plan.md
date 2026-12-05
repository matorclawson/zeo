---
name: Maestro Feedback Fixes
overview: Fix the seven team-reported issues in the Rasano voice banking agent (invalid @tool. references, empty-arg tools, global-only tools, broken SQLite/customer memory load, dev2, gpt-4.1-mini, wrong scaffolding command) and fold the same lessons into the reusable migration prompt.
todos:
  - id: checkout-baseline
    content: Check out cursor/rasano-voice-banking-skills and reproduce the baseline failure (train + inspect) to confirm the no-arg/@tool. errors before changes
    status: completed
  - id: version-model
    content: Bump rasa-pro to 3.19.0.dev3 and regenerate uv.lock; switch LLM to gpt-5.2 and remove temperature in integrations.yml, endpoints.yml, and step-00 snippet
    status: completed
  - id: tool-refs
    content: Replace all @tool.<name> with plain-prose tool names across 9 skills and 9 snippet skills; fix .cursor/rules/rasa-skills.mdc reference guidance
    status: completed
  - id: tool-locality
    content: Move skill-specific tools into skills/<name>/tools.py, keep shared tools in root tools/, and trim each skill's import_tools frontmatter
    status: completed
  - id: session-start-memory
    content: Add default_session_start override that execute_tool-loads customer profile + accounts/cards/payees into project memory; declare all keys; fix session.project.* namespacing; remove per-skill load_customer_profile calls
    status: completed
  - id: verify-docs
    content: Update verify_setup.py tool discovery/counts and add @tool./empty-arg guards; update README, AGENTS.md, .cursor rule, and tutorial for dev3, gpt-5.2, and rasa init --engine maestro
    status: completed
  - id: reusable-prompt
    content: Store and update tutorial/REUSABLE_PROMPT.md with the seven-item known-pitfalls checklist and the local-first tools + session-start memory patterns
    status: completed
  - id: smoke-publish
    content: Run make verify/train/inspect, exercise the five sample conversations under GPT-5.2, confirm SQLite identity is understood, then commit on the cursor branch
    status: completed
isProject: false
---

## Context and targets

The Maestro agent lives on branch `cursor/rasano-voice-banking-skills` (mirrored to the public [RasaHQ/rasa-maestro-voice-banking-skills](https://github.com/RasaHQ/rasa-maestro-voice-banking-skills)); local `main` is still the original CALM v1 starter. All work happens on the cursor branch. Scope confirmed: fix the reference agent AND update the reusable prompt. Identity approach confirmed: deterministic session-start load.

## Root causes (confirmed in code)

- Invalid tool reference token `@tool.<name>` used in every skill and documented in [.cursor/rules/rasa-skills.mdc](.cursor/rules/rasa-skills.mdc) line 44. Docs define only `@skill.` / `@block.`; tools are named in plain prose.
- Empty-argument tools (`load_customer_profile`, `list_accounts`, `list_payees`, `list_cards` take only `context`) produce an empty function schema that GPT-5 function-calling rejects → "tool doesn't accept any argument".
- All 14 tools are global in [tools/banking.py](tools/banking.py); every skill `import_tools:` them.
- Customer never understood: identity load depends on the LLM calling the broken no-arg tool, and tool writes like `context.memory.set("username", ...)` use bare names that resolve to the active skill namespace, never `session.project.*` (and risk `undeclared_memory_write`).
- [pyproject.toml](pyproject.toml) pins `rasa-pro==3.19.0.dev2`; [integrations.yml](integrations.yml) uses `gpt-4.1-mini` with `temperature: 0.0`.
- Scaffolding guidance must be `rasa init --engine maestro` (never `--template voice`).

## Target session-start flow

```mermaid
flowchart TD
  start["Session start"] --> ob["default_session_start override: ordered_block"]
  ob --> lp["execute_tool load_customer_profile"]
  ob --> la["execute_tool list_accounts"]
  ob --> lc["execute_tool list_cards"]
  ob --> lpay["execute_tool list_payees"]
  lp --> pm["session.project.* populated"]
  la --> pm
  lc --> pm
  lpay --> pm
  pm --> skills["Skills read identity + lists from project memory; action tools take real args"]
```

`execute_tool` runs functions directly (no LLM schema), so no-arg tools are safe there. Preloading lists into project memory removes the LLM-invoked no-arg listing calls entirely.

## 1. Version and model

- [pyproject.toml](pyproject.toml): `rasa-pro==3.19.0.dev3`; regenerate `uv.lock` (`uv sync --prerelease=allow`); keep `requires-python` (docs allow 3.10-3.13).
- [integrations.yml](integrations.yml): `model: gpt-5.2`, remove `temperature: 0.0` (GPT-5 reasoning models reject non-default temperature). Verify exact provider model string during smoke test. Mirror in [endpoints.yml](endpoints.yml) line 28 and [tutorial/snippets/step-00-scaffold/integrations.yml](tutorial/snippets/step-00-scaffold/integrations.yml). Keep `text-embedding-3-large`.

## 2. Fix tool references (plain prose)

Replace every `@tool.<name>` with the plain tool name across the 9 skills and 9 snippet skills, and rewrite [.cursor/rules/rasa-skills.mdc](.cursor/rules/rasa-skills.mdc) line 44 to state tools are referenced by plain name (only `@skill.`/`@block.` use the `@` token).

## 3. Tool locality refactor

Keep only genuinely shared tools in root [tools/](tools/); move skill-specific tools into `skills/<name>/tools.py` (auto-discovered, no `import_tools` needed). Proposed split (adjustable):

- Root shared: `load_customer_profile`, `list_accounts`, `list_payees`, `check_payee_exists` (each used by 2+ skills / session start).
- `skills/check_balance/tools.py`: `check_balance`
- `skills/add_payee/tools.py`: `add_payee`
- `skills/remove_payee/tools.py`: `remove_payee`
- `skills/transfer_money/tools.py`: `check_sufficient_funds`, `process_transfer`, `schedule_transfer`
- `skills/block_card/tools.py`: `list_cards`, `block_card`, `order_replacement_card`
- `skills/human_handoff/tools.py`: `create_handoff_ticket`

Trim each skill's `import_tools:` to the shared tools it still needs; `lib/` stays shared.

## 4. Deterministic session-start memory + namespacing

- Add a `default_session_start` override skill with one `ordered_block` that `execute_tool`s `load_customer_profile`, then `list_accounts`, `list_cards`, `list_payees`, writing summaries into project memory. Verify the exact override id/mechanism via `rasa train` (bundled default skills merge by id).
- Declare all written keys in the root [memory.yml](memory.yml) (identity plus `account_list`, `card_list`, `payee_list` text/summary fields) so there is no `undeclared_memory_write`.
- Ensure tools write project identity to `session.project.*` (confirm whether a bare `set()` under the session-start skill lands in project, or a qualified write is required; adjust `lib`/tool memory access accordingly).
- Remove the per-skill "if username is missing, call load_customer_profile" lines; skills now read identity/lists from project memory and only call action tools that take real arguments.

## 5. Update verify + docs

- [scripts/verify_setup.py](scripts/verify_setup.py): discover tools across `tools/*.py` and `skills/*/tools.py` (not just `tools/banking.py`); update counts; add a guard that fails if any `@tool.` token reappears in skills, and warn on empty-arg LLM-callable tools.
- [README.md](README.md) (dev2 notes section), [AGENTS.md](AGENTS.md), [.cursor/rules/rasa-skills.mdc](.cursor/rules/rasa-skills.mdc), tutorial docs: dev3, `gpt-5.2`, `rasa init --engine maestro`, local-first tools, plain-prose tool references, session-start loading.

## 6. Update reusable prompt

Store the reusable plan + Cursor prompt as `tutorial/REUSABLE_PROMPT.md` and update it with a "known pitfalls" checklist capturing all seven feedback items: `rasa init --engine maestro`, `dev3`, `gpt-5.2` (+ temperature caveat), local-first tools, plain-prose tool references (no `@tool.`), avoid empty-arg LLM tools, deterministic session-start memory for fixed demo entities, Python 3.10-3.13.

## 7. Smoke test and publish

Run `make verify`, `make train`, `make inspect`; exercise the five sample conversations (balance, payees, transfer to Sarah, lost card, FAQ, human). Confirm the customer is understood from SQLite, balances/transfers/card block work under GPT-5.2, and no `@tool.`/empty-arg/undeclared-memory errors remain. Commit on the cursor branch; note that mirroring to the public RasaHQ repo needs that remote configured.

## Out of scope

Changing the Deepgram ASR/TTS models, the SQLite schema, or the skill set. No changes to local `main`.