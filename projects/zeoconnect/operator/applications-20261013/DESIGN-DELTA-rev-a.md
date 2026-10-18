# Design delta rev a: the principal is an application or service, not a device

From the ZEOCONNECT seat, 2026-10-13, SOW 02 (M2). Replaces the model of #128 (merged at 67e3931, applied nowhere) on the operator's correction: "we don't have devices, we have applications or services... they can run on multiple devices, they can have long-term connections, but for security they should expire periodically."

## The model

- **Application** (new): `application_id`, `organization_id`, `account_id`, a name an owner gave it ("zeonewsroom fetcher", "studio"), `created_by`, `revoked_at`, and `grants_expire_at`.
- **Grants** belong to the application: `application_connections (application_id, connection_id, granted_by, granted_at)`, replacing `device_connections`. An owner chooses them on the application's page.
- **Instances** are today's paired devices (`device_grants`), each now carrying an `application_id`. Each instance keeps its own credential and rotates tokens exactly as today (a refresh replaces the instance's row with the same `device_id`; `replace_grant` copies `application_id`). Because the choices hang on the application and not on the row a refresh replaces, the council's refresh cascade (the Architect's HIGH on #128) cannot occur by construction.
- **Expiry**: grants are long-lived and expire periodically. Proposal: the default is **90 days**, an owner may choose 30, 60 or 90, and an owner **renews** with one action on the application's page (it extends `grants_expire_at` by the chosen period from now; it never extends past one year from the first grant without an owner re-choosing the connections). A **warning**: WEB shows a banner on the owner's home and Connections pages from 14 days before, and the Applications page lists days left; nothing is sent by mail in this slice. At expiry the application's grants are inert: every route answers as for a connection the application was never given ("connection is unavailable"), the instances can still refresh their tokens (they are not revoked), and renewal restores access at once. No one is deleted by expiry.
- **Revoking an application** revokes all its instances in one transaction (sets `revoked_at` on every `device_grants` row with that `application_id`) and ends its grants. Revoking one instance revokes only that instance.

## Pairing and migration

- At `/device` the owner approving a new instance chooses **which application it belongs to**: an existing one or "create a new application" with a name. An instance approved by a non-owner (a member) belongs to no application and uses no connection (as today for #128: fail closed).
- Existing paired instances (there is one active device in production, and nothing from #128 is applied): they belong to no application until an owner assigns them on the Devices page ("Move to an application"). Until then they see no connection (fail closed; the changelog says so).
- The page that #128 added at `/devices/{id}/connections` becomes `/applications/{id}` (name, instances with last use, connections chosen, expiry and renewal, a danger section for revoke).
- The listing filter `?provider=&account=` stays; the Broker resolves instance, then application, then connections.

## Enforcement (every route the council enumerated for #128)

`allows(device, connection)`: the device's application exists, is not revoked, `grants_expire_at` is in the future, and a row for (application, connection) exists. `granted(device)` is the same set. A grant is read when a request starts; a call in flight is not interrupted (stated, as in #128).

## What changes in code

New migration (the next number after the others) creating `applications` and `application_connections` with the change log (renamed from `device_connection_changes`), the owner-only WEB definers, the `application_id` column on `device_grants`, and dropping `device_connections` (never applied anywhere). Because nothing from #128 was applied, I propose to do this as a new migration that drops the unapplied table, not an edit of `290000`; if the council prefers an in-place edit with the receipt rewritten (as for `200000`), say so. `replace_grant` and the pairing approval carry `application_id`. Tests: refresh survives, revoke cascades to instances, expiry makes grants inert and renewal restores them, the warning window, a non-owner sees nothing, and the PG ones under real roles.

## Questions

1. 90 days default, 30/60/90 choices, one-year cap before re-choosing: agreed?
2. Warning by banner only in the first slice, mail later: agreed?
3. New migration dropping the unapplied table, rather than editing `290000`: agreed?
