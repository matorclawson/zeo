# ZEOconnect review packet, revision 11: runtime identities and row security (PR 15)

**Bound to:** `rodriveracom/zeoconnect` PR 15 head `{HEAD}`
**Baseline for section F (the delta):** `main` at `e26034e41d71611680210b2a512424a9e42016c2`. **Independent of PR 14** (packet r10, still awaiting review); neither contains the other.
**Pinned zeocore:** `355810c8a8b32c056ab6976115bb8869a316940b` · **Governing record:** rodriveracom/org-zeroemployeeorg issue 722, disposition of 2026-09-21 19:58Z, work-order step 2.

Every file is reproduced in full from `git show <rev>:<path>`, each with its own sha256. This file begins at the title line above and ends with one trailing newline.

## What this is

The elders' step 2: "Repair runtime identities, table grants/policies, transaction-scoped tenant binding and fail-closed composition checks. Design these for Supavisor transaction pooling; do not assume connection-time SET ROLE persists."

Start with `supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql`, then `app/tenancy.py`, `app/runtime_identity.py`, the gate in `app/main.py`, and `tests/test_runtime_identity.py`.

- **Login roles** hold privileges only by inherited membership in one runtime role: no `SET ROLE` exists to be lost or leaked between pooled transactions. `NOLOGIN`, no password.
- **Sixteen tables** get tenant policies and least-privilege grants. Tenant-less arrivals (device bearer token, OAuth state) get **SELECT-only** policies keyed on a transaction-local digest, with an explicit `is not null` so an unset setting never matches. `device_pairings` has no tenant column until approval, so it is reachable by the holder of one of its two code digests.
- **`FORCE ROW LEVEL SECURITY`** on every public table. A test derives the table set from all migrations and requires it to equal the forced set.
- **Every repository** touching those tables now opens a transaction that binds its scope first, reads included; a source test forbids a bare `engine.begin()/connect()` in those modules.
- **Production gate:** every route but `/` answers 503 until the database confirms the intended identity (the full list is in `_PROBE` and `_NEVER`).

## Questions I would attack

1. **`device_pairings_code_holder` is `FOR ALL`.** Anyone who can run a statement as the Broker and knows a *digest* (not the code) of a pairing can update that row, including writing an arbitrary tenant into its `document` on approval. The digest is stored in the same table, but the table is unreadable without already knowing a digest. Is a digest-holder policy acceptable for UPDATE, or should approval go through a definer function that takes the tenant from a verified source? Under Option B approval will be driven by the Broker after it verifies the user itself; that code does not exist.
2. **The probe trusts `pg_roles`, `has_table_privilege` and `pg_has_role` as answered to the very identity being checked.** That is sound for attributes and grants; it cannot see a privilege granted to `PUBLIC` on some other object, nor column-level grants. It checks two sentinel tables, not every table.
3. **Five-minute trust after a pass.** A role altered after a pass is not noticed for up to five minutes. Per-transaction checking was rejected as a round-trip on every statement; is five minutes the right number?
4. **The gate also blocks `/healthz`.** A refusing deployment is unhealthy by design. It means the platform's health check cannot distinguish "database down" from "wrong identity" except by the response body.
5. **`FORCE` and the migration identity.** Tables are owned by the migration identity. On Supabase that role has `BYPASSRLS`, so `FORCE` does not impede migrations there; I have not executed this, and on a venue where the owner lacks `BYPASSRLS`, tables without a migrator policy (`credential_envelopes`) become unreachable to their owner.
6. **Inherited membership on PostgreSQL 16+** is governed per grant (`WITH INHERIT`), defaulting to the member's `INHERIT` attribute. I rely on that default. Unexecuted.

## Deliberate consequence

A production deployment produced by the current deploy script connects as the project's primary database user and **will answer 503 `runtime identity refused`**. The deploy script is unchanged. Enabling the login roles and pointing the runtime URLs at them is an operator act that nothing here performs.

## What is NOT established

| Item | Status |
|---|---|
| PostgreSQL | **Not run.** Every role, grant, policy, `FORCE`, and the probe itself are unexecuted. Policies are asserted as text; the probe is tested against a stand-in that answers as PostgreSQL would. DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE |
| Pooler behaviour | Designed for transaction mode from documentation; not observed |
| Any running deployment | Not inspected |
| Broker composition | Still absent. These repositories are still constructed only in tests |
| `scripts/verify_custody_roles.py` | Not extended to the new tables; it cannot be run here |

`make verify` at this head: 328 passed, 12 skipped, coverage 92.97% (section H, unedited). **No credentials and no customer data.**
