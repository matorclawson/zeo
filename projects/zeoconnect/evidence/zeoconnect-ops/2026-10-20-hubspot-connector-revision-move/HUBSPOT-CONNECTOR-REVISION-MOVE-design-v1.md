sow: zeoconnect-ops-SOW-11

# HubSpot connection: connector_revision hubspot.newsroom@1 to @2 (v1, DESIGN-MEMO; nothing built, nothing run)

Created 2026-10-20. Status: DRAFT for the council. Decision source: Architect msg-architect-20261020T022159Z-e35714 (D1: reviewed attended data update, no key, no re-paste, after zeoconnect #181 and its @2 follow-up are merged and deployed). Written from the merged source in the consumer mirror at main 59779ac (before #181). No key, secret, address or portal number appears here.

## 1. What the source says a change of connector revision is (read, not assumed)
- The revision lives in `public.connections.document->>'connector_revision'` (ConnectionRecord.connector_revision). The counter `connections.connection_revision` is a COLUMN, "the revision's single source; the document never holds it" (app/connections/repository.py `_record`).
- `changes_admission()` (app/connections/models.py) names a change of connector revision as a change to what the enrolment admits. The repository then adds 1 to `connection_revision` IN THE SAME TRANSACTION, as a compare-and-swap on the value the caller read. A hand edit that changes only the document would leave `connection_revision` stale and break the fenced-occurrence binding (contract 1.2.0 6a.3). So the statement must move BOTH, together.
- The trigger `private.zeoconnect_connection_changed` REFUSES a change that names no actor: the statement must `set_config('zeoconnect.change_actor', '<text>', true)` first. The connection log then names who.
- Revocation is one-way: the statement must refuse a revoked row (WHERE status = 'active').
- The Broker creates the kernel surface lazily: `_ensure_kernel_surface` saves the connector revision row (broker_connector_revisions) and the kernel connection on first use. So after the move, the @2 revision row appears at the first invocation; it is not written by this statement.
- `expected_binding` and approvals carry `connector_revision` and `connection_revision`. A PENDING approval or a fenced occurrence made at @1 no longer matches after the move. The precheck therefore counts them; the move waits (or the Architect rules) when any are pending.

## 2. The four parts the Architect asked for (all to be written as ONE reviewed script, route as gmail_grants_inventory_v4: `supabase db query --linked` from the pinned clone, token route, BYPASSRLS proven inside the statement, fail-closed output)
1. PRECHECK (read-only, prints yes/no and counts only): exactly one active row with provider hubspot and the portal-6711345 boolean (computed inside the statement, number never printed); its connector_revision is exactly hubspot.newsroom@1; its connection_revision value N (printed); the release serving @2 is DEPLOYED (the Broker's readback header equals the release that contains #181 and the follow-up; read from the consumer's journal, not the database); pending approvals for the connection = 0; non-terminal executions at @1 for the connection = 0. Any other answer stops with nothing changed.
2. STATEMENT (one DO block = one transaction, atomic): `set_config('zeoconnect.change_actor', 'seat zeoconnect-ops (connector move, <page ref>)', true)`; UPDATE public.connections SET document = jsonb_set(document, '{connector_revision}', '"hubspot.newsroom@2"'), connection_revision = connection_revision + 1, updated_at = now() WHERE organization_id and connection_id (filled from the precheck's opaque ids) AND provider = 'hubspot' AND status = 'active' AND connection_revision = N AND document->>'connector_revision' = 'hubspot.newsroom@1'; raise exception unless exactly one row changed. No other column, no secret_ref, no scopes, no exposed_operations change.
3. ROLLBACK to @1: the same shape with @2 and @1 swapped and `connection_revision = M` (the value read after the move). `connection_revision` never goes DOWN: the rollback also adds 1, which is the code's own rule. Allowed only while no execution exists at @2.
4. READBACK: connector_revision now @2, connection_revision N+1, status active, the connection log has ONE new event naming the actor; the Broker serving both revisions: the release's registry lists hubspot.newsroom@1 and @2 (newsroom_revisions()) and both are served (an HTTP readback of the Broker's healthz header plus the revision list that #181 exposes, if it exposes one; otherwise the first approved draft at @2 is the proof and the readback says "@2 not yet exercised").

## 3. Open points that only #181 and its follow-up can settle (asked of zeoconnect; nothing assumed)
a. The exact revision id string for @2 and whether @1 stays registered after the move.
b. Whether the follow-up changes `exposed_operations`, granted scopes or resources for the connection (the statement above changes none; if they change, the move is a different, larger statement).
c. Whether `connection_events` records a 'rebound'-type event for a connector-revision change or only the actor-named log line.
d. How the Broker proves which revisions it serves (an endpoint or a CLI report), for the readback.
e. Whether the kernel row in broker_connections must also be updated by hand or is rewritten by `_ensure_kernel_surface` on first use.

## 4. Run and review
Council static review first (ADEQUATE), then the Architect pages ONE attended run from the Mac mini under D1; hold discipline as for any Broker-affecting act (a fresh "no run active" and the hold when zeofetch is running). Harness against a stub CLI like the Gmail inventory (fixtures for: not @1, revoked, pending approval, wrong N, two rows, rowcount 0). Ends with one RESULT line. Not run.
