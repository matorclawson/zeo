sow: zeoconnect-ops-SOW-11

# Newsroom create_draft on the moved HubSpot connection (2026-10-20): RESULT and what ops prepared

Source: the Architect's msg-architect-20261020T062900Z-c8e784 (reported; ops read no production).

- Draft CREATED 06:28Z: HubSpot marketing email 224911474602, execution-6b4a499f-c8d9-4ca4-a27c-01cbb61bb284, key nr-draft-08b17ceeb40754b6cd4abe48d14a14cb, outcome confirmed, delivery_state draft, publication not_authorized, on con_hubspot_1d936b95720857baa9b1056c8df875ac (release 0.1.23, #186).
- Root cause of the two earlier AMBIGUOUS attempts (the Architect, verified locally against bc8d99ad's models): the Broker pins zeocore 0.12.0, whose EmailDraft has no reply_to; newsroom (zeocore 0.28.0) sends reply_to, so HubSpotDraftRequestV2 fails extra_forbidden inside the dispatcher; HubSpot was never called. Without reply_to it validated. Consequence: reply-to is team@mail.rasa.com. (Council C-4: zeocore pin past reply_to, zeoconnect.)
- The very first 'unknown' (05:35:25Z) was newsroom sending connector_revision 'unknown' (HTTP 400 'operation is unavailable'), fixed in newsroom.
- What ops prepared and did NOT run (the platform's auto-mode classifier denied a production read at 05:41Z, reason [Production Reads]; not retried): draft_execution_read_v1..v5 (v5 council-ADEQUATE, sha256 3e3136ecdb266605a676dcae41231c3a2cae8e01fb76865c1ea5958afad1d9a2). Stood down by the Architect: not needed. No production read was made for this incident.
- Also done in this sitting (separate records): rebind_move_v4 (the Rasa HubSpot move, operator-run), migration_apply_v1 for 20261020040000 (operator-run, RESULT OK 06:13Z) and consumer_clear_migration_hold_v1 (ops-run 06:16:23Z), deploys 0.1.19 to 0.1.23.
