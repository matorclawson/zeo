Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17

zeoconnect #190 at EXACT head b4bdaacdb524eb9b919d45092f8703fd183c427f (live re-read 07:52Z: OPEN, not draft, not merged): CHANGES, one P1. The ops sitting must NOT run zeoconnect-revise on the rasahq connection at this head.

P1 (app/connections/revise.py:123-134 with app/broker/member.py:1170-1203; Council read both itself):
- revise rewrites connector_revision (@1 to @2) and exposed_operations on the connections row only.
- On every invoke, _ensure_kernel_surface builds a kernel Connection that carries connector_revision and exposed_business_operations. It compares that with the stored broker_connections document (existing != kernel) and raises ConnectionBindingChanged.
- execution_store.save_connection is called only when no binding exists (member.py:1199). Nothing in app/ rebinds a kernel connection: no migration, no CLI, and moves_cli does not touch it.
- The rasahq HubSpot connection has been bound since the Broker created draft 224911474602 through it. Council inferred that; it did not read the DB.
- So after revise prints "Revised" (and the dry run says every check passed), EVERY call on that connection gets "kernel connection binding changed". That includes the approval-free create_draft. It fails closed, so it is not a safety breach, but it would stop the newsletter path entirely, and there is no reviewed way back.
- The repo already states this rule: app/intake/hubspot_cli.py:288-291 and 330-337 (_USED, from Council's MEDIUM on #110) refuse to change scopes once connections.is_bound(). revise does not call is_bound.
- The tests cannot catch it: test_connections_revise.py never binds and never invokes after revising, and test_hubspot_email_operations.py enrols at @2 from the start.
Fix (the design is a ruling choice for the Architect):
(a) a reviewed kernel rebind in the same transaction as the revise, as a CAS on the old kernel document (only connector_revision and exposed_business_operations may change, with an audit row); or
(b) a new connection at @2 (a move or re-enrolment) whose own creation rows update_draft can read; or
(c) let update_draft and read_email_structure resolve a creation row made on a sibling @1 connection of the same org and account. This needs its own review.
In every case:
- revise must refuse while is_bound is true, unless the rebind is part of the same decision;
- the dry run must report the binding;
- add a test that binds, revises, then invokes create_draft and update_draft.
P2-1 (member.py:1594-1605; newsletter.py:81-105): update_draft PATCHes DraftEmail.to_api(), which always sends "to" (the zeocore Audience defaults to empty lists), plus from and subscriptionDetails. The approval preview shows only the subject and the creation id. So an approved fill with no audience EMPTIES any lists the operator set in HubSpot, and a fill can change recipients, subscription or sender without the approver seeing it. It is not a send bypass: sendOnPublish false and state DRAFT are forced, publishDate is never sent, and /publish is never called. Fix: leave out to, subscriptionDetails and from unless they are given, or show them in the preview.
P2-2 (connectors/hubspot_email.py:171-175): the updatedAt guard is read at dispatch, not at approval, so it only covers milliseconds. An operator edit in HubSpot made between approval and dispatch is silently overwritten, and two approved fills are last-writer-wins with both CONFIRMED. Bind updatedAt from a read the approver saw, or label the limit in the preview or the docs.
P2-3 (rollout; member.py:557, 980-990): kernel idempotency is keyed by connector_revision. After a revise, an ambiguous @1 create_draft retried under @2 with the same key executes again, making a duplicate draft without any approval gate. Clients that pin hubspot.newsroom@1 get "operation is unavailable". Condition for the sitting: no unknown or in-flight executions on the connection, and clients send @2 or None.
P2-4 (revise.py:193): Settings(_env_file=...) should be config.broker_settings(), as moves_cli does. The ops line works around it by passing the unit env.
P3:
- revise uses replace, not replace_if_status(expected ACTIVE). Status-only changes do not bump connection_revision, so a repair_required that lands between the read and the write is overwritten with ACTIVE.
- changelog.d says "a connection reaches @2 only by being revised". That is false: hubspot-intake (hubspot_cli.py:229) and processor intake (processor_cli.py:115) now enrol new connections at @2 with all three operations. They are still gated by owner-allowable and the grant.
- own_draft_id does not bind the creation's request_digest (Kit's observation does), and it accepts any hubspot effect row except update_draft. Mark create rows positively.
- CoreEmailGateway.read does not check that the returned id equals the requested id. The update path does check.
- except ValueError mapped to draft_not_editable is sound under zeocore 0.12.0, where every ValueError is raised before the send. Pin that with a test or a comment.
- a replay of an execution_id that already has a row raises RuntimeError and stays unknown, unlike create's confirmed_result path. This is conservative.
SOUND (agent read of the app code plus the zeocore 0.12.0 wheel, sha matched to uv.lock; Council read of the migration, manifest and revise):
- read_email_structure: one frozen reference id (217927589385), or the Broker's own creation row, refused before any HubSpot call; only template, widget, flex and subscription structure are returned, never body, plainText, to or createdBy.
- update_draft:
  - extra=forbid, so the caller cannot name an email;
  - it is NOT approval-free (APPROVAL_FREE_OPERATIONS is still create_draft only, matching the Architect's 07:06 correction);
  - zeocore _check_email refuses anything published, non-draft or transactional;
  - an unknown marker is written before the call; only definite 4xx and pre-send refusals become FAILED_SAFE.
- @1 callers are unchanged.
- The migration 20261020060000 (sha 0d72bc15...) is one create or replace that adds exactly the two rows. The other 10 rows equal 040000, and the texts match the Python.
- pyproject adds only the script entry, no dependency.
- The manifest has one entry, and the ruling must match exactly.
OPS SCRIPTS (records f9c22f5b7; zero double-pipe, ASCII only):
host_sitting_190_v1 (701c036c): pattern SOUND, but it runs revise, so it is BLOCKED by P1. Do not run it at b4bdaacd.
migration_apply_v2 (11348ad5): CHANGES.
- REQUIRED: the 050000 readback must also check what #185's sidecar required: forced RLS on all 7 delegation tables; EXECUTE per role only as listed (WEB 20, Broker 6, migrator 2), none to PUBLIC, anon, authenticated or service_role; and schema CREATE revoked from the owner.
- P2: a partial apply (050000 applied, 060000 failed) cannot be resumed, because the guard requires exactly both to be pending, contrary to its own message.
- P3: the header still says a 24 h backup is required, while the code follows ruling ans_a857d74c (no backup).
delegation_drop_v1 (8c35007a):
- SOUND gating (ruling plus a flag, empty tables, matching counts, one transaction).
- P2: drop function ... cascade should drop without CASCADE, so an unexpected dependent refuses instead of being dropped silently.
consumer_clear_migration_hold_v2 (bea1ce22): fine.
NOT RUN: the zeoconnect gate (Ruling C cheap run not done this pass; Council relies on zeoconnect's head-bound log for b4bdaacd and labels it so); any PR code; the DB (is_bound and the 224911474602 effect row are inferred); HubSpot's PATCH merge semantics for widgets and to.
No verdict/v1 at this head. A new head that fixes P1 and P2-1 is re-reviewed on the delta, together with ops' v3 lines.
