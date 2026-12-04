---
name: Fix skills dialect
overview: "Port the Atlas travel agent's skill definitions from the unpublished-doc dialect to the dialect the installed rasa-pro 3.19.0.dev2 engine actually parses (string condition expressions, requires_confirmation, schema: memory root), then regenerate the tutorial snippets and correct the affected hosted chapters so the tutorial teaches only syntax that passes `make train`."
todos:
  - id: fix-tool-constraints
    content: Port tool_constraints in authenticate, change_booking, find_booking, flight_status, human_handoff, report_baggage to string requires expressions and requires_confirmation blocks; add the confirmation/denial responses.yml entries
    status: completed
  - id: fix-memory-schemas
    content: "Convert all skills/*/memory.yml to root schema:, type: text, and enum_values:"
    status: completed
  - id: fix-prose-and-blocks
    content: "Convert prose if: markers and complete_when to namespaced expressions, and move the report_baggage ordered-block id into the ::: fence"
    status: completed
  - id: validate-agent
    content: Run make validate and make train until zero findings and all ten skills load
    status: completed
  - id: fix-chapters
    content: Correct the affected hosted tutorial chapters (03-08) to the verified dialect and regenerate tutorial/snippets from the fixed files
    status: completed
  - id: guard-and-verify
    content: Update AGENTS.md and .cursor rules with the verified dialect, then re-run rasa-community make verify and npm run build
    status: completed
isProject: false
---

## Root cause

All 15 findings trace back to one thing: the skills were authored in the dialect from the pasted docs, but the installed engine (`rasa.calm_v2`, rasa-pro 3.19.0.dev2) parses a different one. I verified the accepted syntax directly in the installed source.

Six skills fail to compile, which then cascades: `validate_tool_memory_writes` builds the allowed set for a shared tool module as "union of every *loaded* skill's fields + project fields" ([tools/validation.py](rasa-voice-agent-tutorial/.venv/lib/python3.12/site-packages/rasa/calm_v2/tools/validation.py) lines 212-226), so the 8 "undeclared memory write" errors and the `trip_faq` -> `human_handoff` unresolved-target error are symptoms, not separate bugs. Fixing the parse errors clears all three groups.

```mermaid
flowchart TD
  dialect[Wrong skill.md dialect] --> parse[6 skills fail to compile]
  parse --> memErr["8 undeclared memory.set findings"]
  parse --> refErr["trip_faq -> human_handoff unresolved"]
  parse --> direct["6 failed_to_load findings"]
```

## Verified syntax (installed engine)

- `tool_constraints[].requires` must be a **condition string**, fully namespaced as `session.{skill_id|project|system}.{entry}`; mappings are rejected ([conditions.py](rasa-voice-agent-tutorial/.venv/lib/python3.12/site-packages/rasa/calm_v2/skills/conditions.py) module docstring). `and` / `not` / `==` are supported.
- Allowed `tool_constraints` keys are only `requires`, `requires_confirmation`, `on_success`, `on_failure`. There is no `ask_confirmation`; confirmation is a nested mapping:

```yaml
tool_constraints:
  - cancel_booking:
      requires: session.change_booking.selected_booking_ref and session.change_booking.change_confirmed
      requires_confirmation:
        enabled: true
        utter_for_confirmation: utter_confirm_cancel_booking
        utter_on_user_denial: utter_cancel_aborted
      on_success: utter_booking_cancelled
```

- Skill `memory.yml` root key is `schema:` (a pydantic alias for `definition`, [memory/schema.py](rasa-voice-agent-tutorial/.venv/lib/python3.12/site-packages/rasa/calm_v2/memory/schema.py) line 105). A root `memory:` key is silently ignored, which is why fields read as undeclared.
- Valid field types are `text`, `int`, `float`, `bool`, `list`, `json`, `categorical`, `any` ([memory/field.py](rasa-voice-agent-tutorial/.venv/lib/python3.12/site-packages/rasa/calm_v2/memory/field.py)). `string` is invalid; enum values use `enum_values:`, not `enum:`.
- Ordered blocks take the id **in the fence**: `:::ordered_block id=collect_baggage`. An `id:` line inside the body is not read and the fence raises "must declare an id attribute".
- `complete_when` and prose `if:` use the same expression syntax, e.g. `if: session.flight_status.flight_status == "delayed"`. Forms like `"booking_ref" is not null` or `flight_status is delayed` are invalid.
- `utter: - name: {on: activate}` is fine unquoted (the parser explicitly handles the YAML 1.1 `True` key), but `when:` must be an expression string.
- Response interpolation is fully namespaced: `{session.change_booking.selected_trip_name}`.

## Companion repo fixes

Per-file changes in `rasa-voice-agent-tutorial/skills/`:

- [authenticate/skill.md](rasa-voice-agent-tutorial/skills/authenticate/skill.md): `requires: session.authenticate.pin_attempt`.
- [change_booking/skill.md](rasa-voice-agent-tutorial/skills/change_booking/skill.md): root `requires: session.project.authenticated`; `cancel_booking` gains the `requires`/`requires_confirmation` block above; the three `if: change_type is ...` markers become `if: session.change_booking.change_type == "cancel"` and so on.
- [find_booking/skill.md](rasa-voice-agent-tutorial/skills/find_booking/skill.md): `requires: session.find_booking.booking_ref`.
- [flight_status/skill.md](rasa-voice-agent-tutorial/skills/flight_status/skill.md): `requires: session.flight_status.booking_ref`; `if:` markers become expressions, with the last one `if: session.flight_status.flight_status == "on_time" or session.flight_status.flight_status == "boarding"`.
- [human_handoff/skill.md](rasa-voice-agent-tutorial/skills/human_handoff/skill.md): replace `ask_confirmation` with `requires_confirmation` + `utter_confirm_handoff`.
- [report_baggage/skill.md](rasa-voice-agent-tutorial/skills/report_baggage/skill.md): `requires: session.report_baggage.details_verified`; `requires_confirmation` + `utter_confirm_baggage_report`; `when: session.report_baggage.bag_issue == "stolen"`; fence to `:::ordered_block id=collect_baggage` with the `id:` line dropped; every `complete_when` to `session.report_baggage.<entry>` (`details_verified == True` for the final step).
- All five `skills/*/memory.yml`: `memory:` -> `schema:`, `type: string` -> `type: text`, `enum:` -> `enum_values:`.
- New `skills/change_booking/responses.yml` and `skills/human_handoff/responses.yml` for the confirmation/denial responses; add `utter_confirm_baggage_report` to [report_baggage/responses.yml](rasa-voice-agent-tutorial/skills/report_baggage/responses.yml).

No changes needed to `tools/travel.py`, `memory.yml`, `agent.yml`, or `integrations.yml` — those errors were cascade effects.

## Tutorial content fixes

The chapters teach the broken syntax, so they must be corrected in lockstep or students hit the same wall. Audit every chapter under `rasa-community/src/content/tutorials/voice-ai-agent/` for `ask_confirmation`, mapping-style `requires`/`when`, `type: string`, `enum:`, root `memory:`, `is not null`, and bare `:::ordered_block`; chapters 03 through 08 are the known offenders. Chapter 04 (tool constraints) and 06 (verbatim responses) need the most rework since `requires_confirmation` replaces a single inline string with a response name plus a `responses.yml` entry — which is a better teaching moment anyway (confirmation copy is reviewable, not buried in frontmatter).

Then regenerate `rasa-voice-agent-tutorial/tutorial/snippets/step-*` from the corrected files so snippets and prose cannot drift.

## Regression guard

Record the verified dialect in [AGENTS.md](rasa-voice-agent-tutorial/AGENTS.md) and [.cursor/rules/rasa-skills.mdc](rasa-voice-agent-tutorial/.cursor/rules/rasa-skills.mdc), replacing the doc-dialect examples, so future agent edits do not reintroduce it.

## Verification

1. `make validate` then `make train` in the companion repo — must reach zero findings, not just fewer.
2. Confirm all ten skills appear as loaded (no `failed_to_load` lines) before declaring success.
3. In `rasa-community`: `nvm use 22.23.1`, then `make verify` and `npm run build`.
4. Grep the corrected chapters for the banned patterns as a final check that no stale syntax survives.