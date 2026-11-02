**Created:** 2026-10-20 · **Last-updated:** 2026-10-20 · **Status:** ACTIVE

# Reconciliation, 2026-10-20 08:05Z: the two ambiguous newsroom executions on the rasahq HubSpot connection created nothing

Connection con_hubspot_1d936b95720857baa9b1056c8df875ac (rasahq, portal 6711345), operation hubspot.newsletter.create_draft, revision hubspot.newsroom@1.

| Execution | Idempotency key | Time | Recorded outcome |
|---|---|---|---|
| execution-15cd07e4-412f-46dc-bb31-e74a45e379fa | nr-draft-0c19b6ff311b40093f96d8285049d2f2 | 05:51:47Z | ambiguous |
| execution-0c819c23-72a2-4f87-913e-d2083e1def01 | nr-draft-8641b3f92ef895fb67ca76b27614732d | about 06:23Z | ambiguous |

## Finding (verified by the Architect, not assumed)

Both requests carried `draft.reply_to`. The Broker pins zeocore 0.12.0 (zeoconnect uv.lock at bc8d99ad). Its `DraftEmail` model is `extra="forbid"` and has no `reply_to`. The Architect validated the exact request bytes (`request-v13.json`) against `HubSpotDraftRequestV2` from `git archive bc8d99ad app`, using the zeoconnect venv: `INVALID draft.reply_to extra_forbidden`. That validation runs inside `NewsletterDraftDispatcher.dispatch`, before the HubSpot client is called (zeoconnect's path P1, msg-zeoconnect-20261020T062620Z-c25e66). So HubSpot was never called, and no draft was created by either execution.

The same request without `reply_to` validated, and HubSpot created draft 224911474602 at once: execution-6b4a499f-c8d9-4ca4-a27c-01cbb61bb284, confirmed.

## Disposition

1. Both executions are reconciled as **NOTHING CREATED**. They may be acknowledged with `--acknowledge-open 2` by zeoconnect-revise, but only when the open set is exactly these two IDs.
2. Both idempotency keys are **retired**. They are never resubmitted, under any connector revision.
3. Any other open or ambiguous execution found on the connection stops the sitting.

Owners: zeoconnect-ops (host step), zeonewsroom (keys), the Architect (this record).
