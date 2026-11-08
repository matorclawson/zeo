# Runtime constraints for Agenda joint recurring-jobs proposal
Created: 2026-10-28. Status: DESIGN INPUT, no recurring job installed.
sow: Runtime715rev70 / Agenda01; Architect030142, input due09:00Z.

Agenda owns schedule, missed-run and overlap policy; Runtime owns finite executor placement, lifecycle and durable attempt receipts. Prefer Hetzner with a dedicated service UID, bounded resources and durable state independent of Mac drives. No managed job/UID or wake currently exists for this case; proposal must name actual implementation and acceptance path.

ZEOconnect remains router/gatekeeper. Every Loops write requires its actual Broker-authorized operation and per-write receipt. A standing permission must bind principal, tenant, allowed operations/fields, purpose, cadence, expiry and volume/budget limits; revocation must be checked before dispatch AND each write. Revocation stops new writes, cancels remaining work, and preserves actual completed receipts. No silent restoration of revoked authority after restart.

Use durable per-contact operation keys and one fenced active attempt. Persist intent before dispatch, actual provider receipt and local checkpoint after. On timeout/unknown do read-only reconciliation before retry; a schedule tick is not evidence of execution. Missing or corrupt ledger stops writes pending reconciliation, never resets counters or idempotency keys.

First case is new local signups and local unsubscribes to Loops, Loops unsubscribes back. Local record wins conflict. Never turn an unsubscribe into a resubscribe from stale provider data; specify consent/version ordering explicitly. Persist local consent and delivery progress separately. Existing opt-in must be proven for any signup write. Secrets stay in admitted service configuration and are absent from receipts/logs. Bound/log metadata without dumping contact bodies.

Acceptance: real scheduled dispatch on chosen host, one bounded consumer sync through Broker, duplicate tick suppression, crash/unknown reconciliation, conflict/unsubscribe cases, live permission revocation, and operator-visible results. Source, tests, review, install and consumer proof remain distinct. Cadence and standing permission are design/operator decisions, not granted by this input.
