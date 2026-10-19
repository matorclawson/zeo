# create_draft: what each placeholder needs, and who supplies it (2026-10-16; names from the dry-run request)
| Placeholder in create-draft-request.DRY-RUN.json | Supplied by | Note |
|---|---|---|
| connection_id (PLACEHOLDER-hubspot-connection) | me, from GET /v1/connections after my device is paired | needs the active HubSpot connection with scopes recorded |
| arguments.draft.content.template_path | operator (HubSpot design manager path of Rasa's template) | not resolved by the Broker |
| widgets.PLACEHOLDER_rich_text_module key | operator (the template's rich-text module name) | the HTML body goes under that key |
| arguments.draft.from_email | operator (an address on a connected sending domain) | |
| arguments.draft.office_location_id | operator | |
| arguments.draft.subscription_id | zeoconnect account report (needs key and operator's go) | |
| arguments.draft.audience.list_ids[0] | zeoconnect account report / operator: the OPERATOR-TEST list id | never list 1450, never tier A on this draft |
| idempotency_key | me: recomputed after the fill; I send the Architect the new key | changes when the placeholders are filled |
Then: re-hash, call hubspot.newsletter.create_draft from my paired device, operator approves the exact preview in WEB. Draft only; never send.
