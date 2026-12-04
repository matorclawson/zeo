# ZEOconnect review packet, revision 11: runtime identities and row security (PR 15)

**Bound to:** `rodriveracom/zeoconnect` PR 15 head `28f1b3f17017605b3e75495d4fe28327ae510be4`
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

**Generated:** 2026-09-21T20:21:55Z from a clean worktree at `28f1b3f17017605b3e75495d4fe28327ae510be4`.

## Manifest

| Path | Lines | sha256 |
|---|---:|---|
| `supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql` | 195 | `6e0c3b995840cb6a3e299447536ffbd2fb9361d55f27b13f39073ba57401b53c` |
| `app/tenancy.py` | 85 | `8ec871963a7cbc4e1d840016aee393569b7c4aed3187752d53cd4cd04be13193` |
| `app/runtime_identity.py` | 152 | `487ef56cd91c371f8f18965c5e9d96f1afe01a67c7ba4b4d8ff4a5d4b1e53b48` |
| `app/main.py` | 154 | `fd5369b8889e619d3347b9f09e0ce10243d7325517a8493999602e073a0e81a4` |
| `app/identity/repository.py` | 205 | `d6620efbb7ef1bfde61e62dfd9674f944e5fa44ab2e00018d0afa4fa7b37973a` |
| `app/enrollment/repository.py` | 155 | `93cd362f8ec6ec237ac79a0d959927842feda90ba4c7485175794dcc335a82e6` |
| `app/connections/repository.py` | 172 | `9995b688965b8da85dce0c1918b71157f1ac1afa5289471bc5a253f799b55bfe` |
| `app/broker/approvals.py` | 190 | `d284930a58243aecea09c9c9686f01a1600ea5a8eef679ad6b4530131978b05f` |
| `app/broker/artifacts.py` | 162 | `76ace788746a590baad2c3dc01afb5291d70216835cc2dfdcc63244fe6a4fc80` |
| `app/broker/execution_store.py` | 897 | `f57c471649e70e2ce869e55b89a2bd14ffe04d475bc3325280d58e951a37b50d` |
| `app/connectors/newsletter.py` | 256 | `8501a8eef7434e710fa227bd66fa9b244d7113ddc2bc7b828a53ecc447f62740` |
| `app/connectors/kit_observation.py` | 167 | `3bb27038f71e0344b01a91d4da1cc5a2f5dd959e157c1b185110f3e149379e90` |
| `app/config.py` | 128 | `c16c7b86395137db49be55e4002b6aa611fa5edf12174e31e8b20f58f7a64ac9` |
| `app/database.py` | 37 | `08debbc63f16f3177afe46db8b7756d44ace4a451d4d0a6b6cf36ea300883557` |
| `app/identity/devices.py` | 354 | `1d13bd8f01dece9ff36b852e53973655d70b367051f9730707bd9366b33e27a8` |
| `app/identity/schema.py` | 32 | `e6da879dfa481a1cbb583e7bcd14ea41ba9cb4612caf16430171359156a38644` |
| `app/enrollment/oauth.py` | 451 | `8b464fd75062177fd33eb58b12640b589bb2383ef362e685a72f1bf0393c2c20` |
| `app/enrollment/schema.py` | 19 | `a2b24224effc22ad4786c4bceaaa1daa1eb6e54c26cc30c99d155333fe4515b3` |
| `app/broker/schema.py` | 29 | `fed457261d40711a7a2e4374b40f53a1464031d3fda2c701c91a5df64f3eebdc` |
| `app/broker/kernel_schema.py` | 168 | `fa3bf12907035d5c05e0329f3772d42a27e2dab9fc67339965832c335bfe8ea5` |
| `app/connections/schema.py` | 22 | `08217412dd0da4803dc4e8e3a687512c7028289104432247e54cb81e5e921173` |
| `app/custody/repository.py` | 110 | `44c1d7f93574ba8e2ea6885cd3d5209920219749736dc10fa4c049700d6f1f65` |
| `app/identity/browser_store.py` | 352 | `3bc4584bdc9b9c967a78828d7f82583fac442a803bfee7df45907d9d952ccba9` |
| `app/identity/memberships.py` | 108 | `0a206cfcfebf693bcf76f2ca14216f3d6353eabca194cf504042ac9dce47d602` |
| `supabase/migrations/20260905170000_zeoconnect_foundation.sql` | 102 | `0e7978f92981466e8fcc5bd67185bb61a5edb529bca136fe6c1dbd8cabd65edd` |
| `supabase/migrations/20260905190000_broker_execution_store.sql` | 121 | `79ebc6e67ff42bfb9d63eb14345a60b77d5c11e1f34218ac1c711793159bd3ff` |
| `supabase/migrations/20260906010000_envelope_custody_roles.sql` | 290 | `aa34611adf9eb00c5b3e5cf47ac65e7f85125709e891258a1856504bb0c35016` |
| `supabase/migrations/20260911021000_human_memberships.sql` | 25 | `842173c55ce8a3342d9196c0324dd81ac45a77b525956512bd9a320589a9c0be` |
| `supabase/migrations/20260911030000_browser_identity.sql` | 35 | `336cc0eef6c11191a13cd5fdf5c339e9645af0c6c07ddcef5e9bb5883e3c580a` |
| `supabase/migrations/20260911033000_browser_logout_fence.sql` | 16 | `c02a9d91564b5efae6abd3d6e7fb0c237dfc04941dd08a6f9109d7a1dfeef20d` |
| `supabase/migrations/20260911033100_require_active_browser_binding.sql` | 3 | `adeab579657918435e78b8eec73d2af015e5e975a0ce1503c83ec699e1287142` |
| `supabase/migrations/20260918193000_newsletter_effect_results.sql` | 18 | `5fa4e6242ad0d813ed8f1dad29fa183aeacefc74f41c856f4514d83acfa32cf6` |
| `supabase/migrations/20260918220000_draft_observations.sql` | 18 | `513e3cda8faef2d766659e5c3c4e697ba148a72cc66b8db7f62646c9eadee319` |
| `supabase/migrations/20260920190000_connection_credential_state.sql` | 38 | `b1f070ee2f0061473fd50fa932d4f060a9663d91a03d7d2988a5f4da81fa5d3b` |
| `supabase/migrations/20260920203000_credential_refresh_states.sql` | 24 | `f4ef67a4a25d3b7152a6a086f0449abd2931bde9c4dc33e293671f8e962192f1` |
| `supabase/migrations/20260921020000_credential_suspension.sql` | 15 | `e80b8a7f516c37935685d8c890752cbc4aced41d11f7a8e3ca4c308779429a05` |
| `supabase/migrations/20260921033000_credential_cleanup_obligations.sql` | 64 | `c84f8ecb441b8c36e9f2c2406310e068e66e8ba075241fe830179813040d27a8` |
| `supabase/migrations/20260921150000_idempotent_dek_revoke.sql` | 64 | `c0fea5d51222d70aae6523414f44d356425be73ebed02ea5731c0643fee683f4` |
| `supabase/migrations/20260921151000_credential_envelope_enumeration.sql` | 7 | `5d62e9cf4441444ef041609719338af5091e5c929fb290a7dd59b31faa467804` |
| `supabase/migrations/20260921180000_revolut_enrollments.sql` | 51 | `989a51d555c2da7c0b4ebcf3c1d11a760338c2d68f7e87c34ec0f1afb7a83767` |
| `tests/test_runtime_identity.py` | 383 | `8b9da51a508b47810ac2f284af6f1fe860a8d184392cbfd2361b99020767fee8` |
| `tests/test_devices.py` | 295 | `0be6d0f8b52d9861954bbb735eb489bffdb4d21d28acc8b4158e59b33a13d1b5` |
| `tests/test_enrollment.py` | 550 | `63133f61ad5505041aa2550f2d81c666650c9fdd891fb382c15e5c711c2e6273` |
| `tests/test_deployment.py` | 161 | `74cfb39afce74c671f3ee474b4837af3d6c02bf9a61da9213e7106d87d6137a6` |
| `scripts/verify_custody_roles.py` | 135 | `2b4f5af3e7711b106f71ae049a949e4b70ac15735e8b082c736ec5c4338d013e` |

## Commits in the cumulative range

```
28f1b3f17017605b3e75495d4fe28327ae510be4 2026-09-21T21:20:42+01:00 Mator Clawson
    Give the runtime its restricted identities, and row security to the tables that had none
```


# A. This change

## `supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql`

sha256 `6e0c3b995840cb6a3e299447536ffbd2fb9361d55f27b13f39073ba57401b53c` · 195 lines

```sql
-- Runtime identities, and row security for the tables that had none.
--
-- Before this migration sixteen tables had row-level security ENABLED with no
-- policy and no grant to either runtime role. With no applicable policy
-- PostgreSQL denies every row, so under the intended roles the Broker could
-- not read its own connections; under a privileged identity the policies did
-- not apply at all. Either way the only tenant isolation actually operating on
-- them was application predicates.
--
-- What row security is here, and is not: an additional enforcement layer
-- against bugs and injection in a well-behaved process. FORCE subjects table
-- owners to the policies; it never constrains a superuser or a BYPASSRLS role.
-- A process that may choose zeoconnect.organization_id can name any tenant
-- within its role's grants. Nothing below defends against a hostile Broker or
-- against the platform.
--
-- NOT EXECUTED. No statement in this file has run against PostgreSQL.

-- 1. Login identities ------------------------------------------------------
--
-- Production runs behind a transaction-mode pooler: a server connection is
-- handed to another client between transactions, so a connection-time
-- SET ROLE can neither be relied on nor be allowed to leak. The authenticated
-- identity therefore IS the restricted identity: each login role holds its
-- privileges by inherited membership in exactly one runtime role and needs no
-- SET ROLE at all.
--
-- They are created NOLOGIN and without a password. Enabling one
-- (ALTER ROLE ... LOGIN PASSWORD ...) is a deliberate operator act outside
-- this repository; no credential appears in a migration.
do $$
begin
  if not exists (select from pg_roles where rolname = 'zeoconnect_web_login') then
    create role zeoconnect_web_login
      nologin inherit nosuperuser nocreatedb nocreaterole nobypassrls noreplication;
  end if;
  if not exists (select from pg_roles where rolname = 'zeoconnect_broker_login') then
    create role zeoconnect_broker_login
      nologin inherit nosuperuser nocreatedb nocreaterole nobypassrls noreplication;
  end if;
end
$$;

grant zeoconnect_web to zeoconnect_web_login;
grant zeoconnect_broker to zeoconnect_broker_login;

-- 2. Tenant-scoped Broker tables --------------------------------------------
--
-- Every statement the Broker issues against these names its tenant, and binds
-- it transaction-locally (app/tenancy.py). Privileges are the least each
-- access pattern needs; SELECT ... FOR UPDATE needs UPDATE.
do $$
declare
  entry record;
begin
  for entry in
    select * from (values
      ('connections',                  'select, insert, update'),
      ('enrollment_sessions',          'select, insert, update'),
      ('device_grants',                'select, insert, delete'),
      ('browser_approvals',            'select, insert, update'),
      ('observation_artifacts',        'select, insert'),
      ('broker_connections',           'select, insert, update'),
      ('broker_connector_revisions',   'select, insert, update'),
      ('broker_executions',            'select, insert, update'),
      ('broker_execution_history',     'select, insert'),
      ('broker_execution_receipts',    'select, insert'),
      ('broker_evidence_references',   'select, insert'),
      ('broker_confirmation_evidence', 'select, insert'),
      ('broker_authorization_nonces',  'select, insert'),
      ('broker_observations',          'select, insert, update'),
      ('broker_observation_receipts',  'select, insert')
    ) as listed(table_name, privileges)
  loop
    execute format(
      'revoke all on public.%I from public, anon, authenticated, service_role, zeoconnect_web',
      entry.table_name);
    execute format(
      'grant %s on public.%I to zeoconnect_broker',
      entry.privileges, entry.table_name);
    execute format('grant all on public.%I to zeoconnect_migrator', entry.table_name);
    execute format(
      'create policy %I on public.%I for all to zeoconnect_broker '
      'using (organization_id = current_setting(''zeoconnect.organization_id'', true)) '
      'with check (organization_id = current_setting(''zeoconnect.organization_id'', true))',
      entry.table_name || '_broker_tenant', entry.table_name);
    execute format(
      'create policy %I on public.%I for all to zeoconnect_migrator '
      'using (true) with check (true)',
      entry.table_name || '_migrator', entry.table_name);
  end loop;
end
$$;

-- 3. Lookups that arrive with no tenant -------------------------------------
--
-- A device presenting a bearer token, and an OAuth callback presenting its
-- state, name no tenant: the row they identify is how the tenant is learned.
-- Each may READ exactly the row whose stored digest equals the digest bound
-- for this transaction, and nothing else. SELECT only: the write that follows
-- is made under the tenant that read returned, through the policies above.
-- "is not null" is explicit so an unset setting can never match.
create policy device_grants_access_lookup on public.device_grants
  for select to zeoconnect_broker
  using (
    current_setting('zeoconnect.device_access_digest', true) is not null
    and access_token_sha256 = current_setting('zeoconnect.device_access_digest', true)
  );

create policy device_grants_refresh_lookup on public.device_grants
  for select to zeoconnect_broker
  using (
    current_setting('zeoconnect.device_refresh_digest', true) is not null
    and refresh_token_sha256 = current_setting('zeoconnect.device_refresh_digest', true)
  );

create policy enrollment_sessions_state_lookup on public.enrollment_sessions
  for select to zeoconnect_broker
  using (
    current_setting('zeoconnect.enrollment_state_digest', true) is not null
    and state_digest = current_setting('zeoconnect.enrollment_state_digest', true)
  );

-- 4. Device pairings: no tenant exists until one is approved -----------------
--
-- A pairing is created by an unauthenticated device and has no
-- organization_id column; the tenant is written into it on approval. The row
-- is reachable only by the holder of one of its two one-time codes, by digest.
-- No DELETE.
revoke all on public.device_pairings
  from public, anon, authenticated, service_role, zeoconnect_web;
grant select, insert, update on public.device_pairings to zeoconnect_broker;
grant all on public.device_pairings to zeoconnect_migrator;

create policy device_pairings_code_holder on public.device_pairings
  for all to zeoconnect_broker
  using (
    (current_setting('zeoconnect.device_code_digest', true) is not null
      and device_code_sha256 = current_setting('zeoconnect.device_code_digest', true))
    or
    (current_setting('zeoconnect.user_code_digest', true) is not null
      and user_code_sha256 = current_setting('zeoconnect.user_code_digest', true))
  )
  with check (
    (current_setting('zeoconnect.device_code_digest', true) is not null
      and device_code_sha256 = current_setting('zeoconnect.device_code_digest', true))
    or
    (current_setting('zeoconnect.user_code_digest', true) is not null
      and user_code_sha256 = current_setting('zeoconnect.user_code_digest', true))
  );

create policy device_pairings_migrator on public.device_pairings
  for all to zeoconnect_migrator using (true) with check (true);

-- 5. The two newsletter tables were open to every tenant ---------------------
drop policy newsletter_broker on public.newsletter_effect_results;
create policy newsletter_effect_results_broker_tenant
  on public.newsletter_effect_results
  for all to zeoconnect_broker
  using (organization_id = current_setting('zeoconnect.organization_id', true))
  with check (organization_id = current_setting('zeoconnect.organization_id', true));

drop policy draft_observation_broker on public.newsletter_draft_observations;
create policy newsletter_draft_observations_broker_tenant
  on public.newsletter_draft_observations
  for all to zeoconnect_broker
  using (organization_id = current_setting('zeoconnect.organization_id', true))
  with check (organization_id = current_setting('zeoconnect.organization_id', true));

-- 6. Owners are subject to the policies too ----------------------------------
--
-- Not the private custody tables: their SECURITY DEFINER functions run as the
-- owner and have no policy to pass, by design.
do $$
declare
  table_name text;
begin
  foreach table_name in array array[
    'connections', 'enrollment_sessions', 'device_pairings', 'device_grants',
    'browser_approvals', 'observation_artifacts',
    'broker_connections', 'broker_connector_revisions', 'broker_executions',
    'broker_execution_history', 'broker_execution_receipts',
    'broker_evidence_references', 'broker_confirmation_evidence',
    'broker_authorization_nonces', 'broker_observations',
    'broker_observation_receipts',
    'newsletter_effect_results', 'newsletter_draft_observations',
    'credential_envelopes', 'connection_credential_state', 'credential_cleanup',
    'revolut_enrollments',
    'organization_memberships', 'human_login_flows', 'human_browser_sessions'
  ]
  loop
    execute format('alter table public.%I force row level security', table_name);
  end loop;
end
$$;
```

## `app/tenancy.py`

sha256 `8ec871963a7cbc4e1d840016aee393569b7c4aed3187752d53cd4cd04be13193` · 85 lines

```python
"""Transaction-scoped row-security context.

Row-level security policies read ``current_setting(name, true)``. Production
runs behind a transaction-mode pooler, where a server connection is handed to
another client between transactions, so nothing about a request may live in
session state: every setting here is bound with ``set_config(..., true)``,
which PostgreSQL discards at the end of the transaction, and it is bound in the
same transaction as the statements it scopes. Reads open a transaction too, for
the same reason.

A setting selects which rows a statement may see. It is not authentication:
the caller must already know, from something it verified, which tenant or
which one-time digest it is entitled to name.
"""

from __future__ import annotations

from collections.abc import Iterator, Mapping
from contextlib import AbstractContextManager, contextmanager

from sqlalchemy import Engine, text
from sqlalchemy.engine import Connection

TENANT = "zeoconnect.organization_id"
# Lookups that arrive with no tenant name exactly one row by a digest of a
# secret only its holder has. Each is granted SELECT (pairings: its own row)
# and nothing else; the write that follows is tenant-scoped.
DEVICE_ACCESS_DIGEST = "zeoconnect.device_access_digest"
DEVICE_REFRESH_DIGEST = "zeoconnect.device_refresh_digest"
DEVICE_CODE_DIGEST = "zeoconnect.device_code_digest"
USER_CODE_DIGEST = "zeoconnect.user_code_digest"
ENROLLMENT_STATE_DIGEST = "zeoconnect.enrollment_state_digest"

_SETTINGS = frozenset(
    {
        TENANT,
        DEVICE_ACCESS_DIGEST,
        DEVICE_REFRESH_DIGEST,
        DEVICE_CODE_DIGEST,
        USER_CODE_DIGEST,
        ENROLLMENT_STATE_DIGEST,
    }
)


def bind(transaction: Connection, settings: Mapping[str, str]) -> None:
    """Bind row-security settings for the rest of this transaction only."""

    for name, value in settings.items():
        if name not in _SETTINGS:
            raise ValueError("unknown row-security setting")
        if not value:
            # An empty setting would compare equal to nothing, silently. Refuse.
            raise ValueError("row-security setting is empty")
    if transaction.dialect.name != "postgresql":
        return
    for name, value in settings.items():
        transaction.execute(
            text("select set_config(:name, :value, true)"),
            {"name": name, "value": value},
        )


@contextmanager
def scoped(engine: Engine, settings: Mapping[str, str]) -> Iterator[Connection]:
    with engine.begin() as transaction:
        bind(transaction, settings)
        yield transaction


def tenant(engine: Engine, organization_id: str) -> AbstractContextManager[Connection]:
    return scoped(engine, {TENANT: organization_id})


__all__ = [
    "DEVICE_ACCESS_DIGEST",
    "DEVICE_CODE_DIGEST",
    "DEVICE_REFRESH_DIGEST",
    "ENROLLMENT_STATE_DIGEST",
    "TENANT",
    "USER_CODE_DIGEST",
    "bind",
    "scoped",
    "tenant",
]
```

## `app/runtime_identity.py`

sha256 `487ef56cd91c371f8f18965c5e9d96f1afe01a67c7ba4b4d8ff4a5d4b1e53b48` · 152 lines

```python
"""Fail closed unless the database identity is the restricted one intended.

Configuration can say "web" while the connection string belongs to a
privileged user; two URLs can differ as strings and still be the same role.
This asks the database who the process actually is, and what that identity can
actually reach, and refuses to serve otherwise.

Designed for a transaction-mode pooler: one statement in one transaction, no
session state, and it requires ``session_user = current_user`` so that a
``SET ROLE`` in effect, from anywhere, is itself a refusal.

It is evidence about the role's attributes and grants at the time it ran. It
is not proof of isolation, and it says nothing about a superuser elsewhere.
"""

from __future__ import annotations

from collections.abc import Callable
from dataclasses import dataclass
from datetime import UTC, datetime, timedelta
from threading import Lock

from sqlalchemy import Engine, text

from app.config import RuntimeProfile

WEB_LOGIN = "zeoconnect_web_login"
BROKER_LOGIN = "zeoconnect_broker_login"
_RECHECK_AFTER = timedelta(minutes=5)

_PROBE = text(
    """
    select
      current_user::text as login,
      session_user::text as session_login,
      r.rolsuper as superuser,
      r.rolbypassrls as bypasses_row_security,
      r.rolcreaterole as creates_roles,
      r.rolcreatedb as creates_databases,
      r.rolreplication as replicates,
      pg_has_role(current_user, 'zeoconnect_web', 'member') as is_web,
      pg_has_role(current_user, 'zeoconnect_broker', 'member') as is_broker,
      pg_has_role(current_user, 'zeoconnect_custody_owner', 'member')
        as is_custody_owner,
      pg_has_role(current_user, 'zeoconnect_migrator', 'member') as is_migrator,
      has_table_privilege(current_user, 'public.credential_envelopes', 'select')
        as reads_envelopes,
      has_table_privilege(current_user, 'public.human_browser_sessions', 'select')
        as reads_browser_sessions,
      has_schema_privilege(current_user, 'vault', 'usage') as uses_vault
    from pg_roles r
    where r.rolname = current_user
    """
)

_NEVER = (
    "superuser",
    "bypasses_row_security",
    "creates_roles",
    "creates_databases",
    "replicates",
    "is_custody_owner",
    "is_migrator",
    "uses_vault",
)


class RuntimeIdentityRefused(RuntimeError):
    """The message names the failed expectation and never a connection string."""


@dataclass(frozen=True)
class _Expectation:
    login: str
    member_of: str
    not_member_of: str
    must_not_read: str


_EXPECTED = {
    RuntimeProfile.WEB: _Expectation(
        WEB_LOGIN, "is_web", "is_broker", "reads_envelopes"
    ),
    RuntimeProfile.BROKER: _Expectation(
        BROKER_LOGIN, "is_broker", "is_web", "reads_browser_sessions"
    ),
}


def assert_runtime_identity(engine: Engine, profile: RuntimeProfile) -> None:
    if engine.dialect.name != "postgresql":
        raise RuntimeIdentityRefused("runtime identity requires PostgreSQL")
    try:
        with engine.begin() as transaction:
            row = transaction.execute(_PROBE).mappings().one_or_none()
    except Exception:
        raise RuntimeIdentityRefused("runtime identity could not be read") from None
    if row is None:
        raise RuntimeIdentityRefused("runtime identity could not be read")
    expected = _EXPECTED[profile]
    if row["login"] != expected.login:
        raise RuntimeIdentityRefused("database login is not this profile's identity")
    if row["session_login"] != row["login"]:
        raise RuntimeIdentityRefused("a role change is in effect on this connection")
    for attribute in _NEVER:
        if row[attribute]:
            raise RuntimeIdentityRefused(
                f"database identity is privileged: {attribute}"
            )
    if not row[expected.member_of]:
        raise RuntimeIdentityRefused("database identity lacks this profile's role")
    if row[expected.not_member_of]:
        raise RuntimeIdentityRefused("database identity holds the other profile's role")
    if row[expected.must_not_read]:
        raise RuntimeIdentityRefused(
            f"database identity crosses the profile boundary: {expected.must_not_read}"
        )


class RuntimeIdentityGate:
    """Checked on use rather than at import, so an unreachable database yields
    a refusing service and not a process that cannot start. A pass is trusted
    briefly; a refusal is never cached."""

    def __init__(
        self,
        engine: Engine,
        profile: RuntimeProfile,
        *,
        clock: Callable[[], datetime] = lambda: datetime.now(UTC),
    ) -> None:
        self._engine, self._profile, self._clock = engine, profile, clock
        self._passed_at: datetime | None = None
        self._lock = Lock()

    def require(self) -> None:
        with self._lock:
            now = self._clock()
            if self._passed_at is not None and now - self._passed_at < _RECHECK_AFTER:
                return
            self._passed_at = None
            assert_runtime_identity(self._engine, self._profile)
            self._passed_at = now


__all__ = [
    "BROKER_LOGIN",
    "WEB_LOGIN",
    "RuntimeIdentityGate",
    "RuntimeIdentityRefused",
    "assert_runtime_identity",
]
```

## `app/main.py`

sha256 `fd5369b8889e619d3347b9f09e0ce10243d7325517a8493999602e073a0e81a4` · 154 lines

```python
"""Vercel-discoverable FastAPI entrypoint for the hosted-alpha foundation."""

from __future__ import annotations

from collections.abc import Awaitable, Callable
from pathlib import Path

from fastapi import FastAPI, HTTPException, Request, Response
from fastapi.responses import JSONResponse
from fastapi.staticfiles import StaticFiles
from sqlalchemy import Engine, text

from app.api import ApiServices, create_api
from app.config import Environment, RuntimeProfile, Settings
from app.database import create_broker_database_engine, create_database_engine
from app.identity.browser_auth import SupabaseBrowserAuth
from app.identity.browser_store import SqlBrowserStore
from app.identity.human import SupabaseHumanVerifier
from app.identity.memberships import SqlMembershipRepository
from app.runtime_identity import RuntimeIdentityGate, RuntimeIdentityRefused
from app.web.browser import browser_router
from app.web.identity import identity_router
from app.web.logging import install_callback_log_filter
from app.web.setup import router as setup_router


def create_app(
    *,
    settings: Settings | None = None,
    database_engine: Engine | None = None,
    member_services: ApiServices | None = None,
    identity_verifier: SupabaseHumanVerifier | None = None,
    browser_auth: SupabaseBrowserAuth | None = None,
) -> FastAPI:
    install_callback_log_filter()
    configured = settings or Settings()
    configured.assert_production_ready()
    if browser_auth is not None and (
        not configured.identity_google_enabled
        or browser_auth.issuer
        != f"https://{configured.identity_project_ref}.supabase.co/auth/v1"
    ):
        raise RuntimeError("browser Auth must match the configured enabled Web issuer")
    if identity_verifier is not None and (
        configured.runtime_profile is not RuntimeProfile.WEB
        or not configured.identity_project_ref
        or identity_verifier.issuer
        != f"https://{configured.identity_project_ref}.supabase.co/auth/v1"
    ):
        raise RuntimeError(
            "human verifier must match the configured Web identity issuer"
        )
    if configured.runtime_profile is RuntimeProfile.BROKER:
        if member_services is None:
            raise RuntimeError(
                "broker runtime requires explicitly composed member services"
            )
    elif member_services is not None:
        raise RuntimeError("member services are unavailable to the web runtime")
    engine = (
        database_engine
        if database_engine is not None
        else create_database_engine(configured)
    )
    application = FastAPI(title="ZEOconnect", version="0.1.0-alpha")

    if configured.environment is Environment.PRODUCTION:
        # The composed application serves nothing, health included, until the
        # database says this process holds its profile's restricted identity
        # and no other. Checked on use: an unreachable database gives a
        # refusing service, not a process that cannot start.
        identity = RuntimeIdentityGate(
            create_broker_database_engine(configured)
            if configured.runtime_profile is RuntimeProfile.BROKER
            else engine,
            configured.runtime_profile,
        )

        @application.middleware("http")
        async def require_runtime_identity(
            request: Request,
            call_next: Callable[[Request], Awaitable[Response]],
        ) -> Response:
            if request.url.path != "/":
                try:
                    identity.require()
                except RuntimeIdentityRefused:
                    return JSONResponse(
                        {"detail": "runtime identity refused"},
                        status_code=503,
                        headers={"cache-control": "no-store"},
                    )
            return await call_next(request)

    @application.get("/")
    def root() -> dict[str, str]:
        return {"service": "zeoconnect", "status": "alpha"}

    @application.get("/healthz")
    def health() -> dict[str, str]:
        try:
            with engine.connect() as connection:
                connection.execute(text("select 1"))
        except Exception:
            raise HTTPException(
                status_code=503, detail="database unavailable"
            ) from None
        return {"status": "ok", "database": "supabase"}

    if configured.runtime_profile is RuntimeProfile.WEB:
        application.include_router(setup_router)
        verifier = identity_verifier
        if (
            verifier is None
            and configured.identity_project_ref
            and configured.identity_publishable_key
        ):
            verifier = SupabaseHumanVerifier(
                project_ref=configured.identity_project_ref,
                publishable_key=configured.identity_publishable_key,
            )
        application.include_router(
            identity_router(verifier, SqlMembershipRepository(engine))
        )
        browser_client = browser_auth
        if configured.identity_google_enabled and browser_client is None:
            assert (
                configured.identity_project_ref and configured.identity_publishable_key
            )
            browser_client = SupabaseBrowserAuth(
                project_ref=configured.identity_project_ref,
                publishable_key=configured.identity_publishable_key,
            )
        application.include_router(
            browser_router(
                auth=browser_client,
                store=SqlBrowserStore(engine),
                memberships=SqlMembershipRepository(engine),
                origin=str(configured.base_url),
            )
        )
        application.mount(
            "/assets",
            StaticFiles(directory=Path(__file__).parent / "web" / "static"),
            name="assets",
        )
    if member_services is not None:
        application.mount("/", create_api(member_services))
    return application


app = create_app()

__all__ = ["app", "create_app"]
```

## `app/identity/repository.py`

sha256 `d6620efbb7ef1bfde61e62dfd9674f944e5fa44ab2e00018d0afa4fa7b37973a` · 205 lines

```python
"""Atomic SQL persistence for pairing state and hashed device credentials."""

from __future__ import annotations

from datetime import datetime

from sqlalchemy import Engine, and_, delete, insert, select, update
from sqlalchemy.exc import IntegrityError
from sqlalchemy.sql.base import Executable

from app.identity.devices import (
    DeviceAuthError,
    DeviceGrant,
    PairingRecord,
    PairingStatus,
)
from app.identity.schema import device_grants, device_pairings
from app.tenancy import (
    DEVICE_ACCESS_DIGEST,
    DEVICE_CODE_DIGEST,
    DEVICE_REFRESH_DIGEST,
    USER_CODE_DIGEST,
    scoped,
    tenant,
)


class SqlDeviceRepository:
    """Persist only token digests and compare-and-swap all one-time state."""

    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    def create_pairing(self, record: PairingRecord) -> None:
        try:
            with scoped(
                self._engine, {DEVICE_CODE_DIGEST: record.device_code_sha256}
            ) as transaction:
                transaction.execute(insert(device_pairings).values(_pairing(record)))
        except IntegrityError:
            raise DeviceAuthError("pairing already exists") from None

    def approve_pairing(
        self, *, user_code_sha256: str, organization_id: str, account_id: str
    ) -> PairingRecord:
        current = self._pairing_by_user(user_code_sha256)
        if current is None or current.status is not PairingStatus.PENDING:
            raise DeviceAuthError("pairing is unavailable")
        approved = current.model_copy(
            update={
                "status": PairingStatus.APPROVED,
                "organization_id": organization_id,
                "account_id": account_id,
            }
        )
        statement = (
            update(device_pairings)
            .where(
                and_(
                    device_pairings.c.user_code_sha256 == user_code_sha256,
                    device_pairings.c.status == PairingStatus.PENDING.value,
                )
            )
            .values(_pairing(approved))
        )
        with scoped(self._engine, {USER_CODE_DIGEST: user_code_sha256}) as transaction:
            result = transaction.execute(statement)
        if result.rowcount != 1:
            raise DeviceAuthError("pairing is unavailable")
        return approved

    def consume_pairing(
        self, *, device_code_sha256: str, now: datetime
    ) -> PairingRecord:
        current = self._pairing_by_device(device_code_sha256)
        if current is None:
            raise DeviceAuthError("pairing is unavailable")
        if now >= current.expires_at:
            replacement = current.model_copy(update={"status": PairingStatus.REFUSED})
        elif current.status is PairingStatus.CONSUMED:
            raise DeviceAuthError("pairing is expired, refused, or already consumed")
        elif current.status is not PairingStatus.APPROVED:
            return current
        else:
            replacement = current.model_copy(update={"status": PairingStatus.CONSUMED})
        statement = (
            update(device_pairings)
            .where(
                and_(
                    device_pairings.c.device_code_sha256 == device_code_sha256,
                    device_pairings.c.status == current.status.value,
                )
            )
            .values(_pairing(replacement))
        )
        with scoped(
            self._engine, {DEVICE_CODE_DIGEST: device_code_sha256}
        ) as transaction:
            result = transaction.execute(statement)
        if result.rowcount != 1:
            raise DeviceAuthError("pairing is unavailable")
        return replacement

    def save_grant(self, grant: DeviceGrant) -> None:
        try:
            with tenant(self._engine, grant.organization_id) as transaction:
                transaction.execute(insert(device_grants).values(_grant(grant)))
        except IntegrityError:
            raise DeviceAuthError("device grant already exists") from None

    def by_access(self, digest: str) -> DeviceGrant | None:
        return self._one_grant(
            {DEVICE_ACCESS_DIGEST: digest},
            select(device_grants.c.document).where(
                device_grants.c.access_token_sha256 == digest
            ),
        )

    def by_refresh(self, digest: str) -> DeviceGrant | None:
        return self._one_grant(
            {DEVICE_REFRESH_DIGEST: digest},
            select(device_grants.c.document).where(
                device_grants.c.refresh_token_sha256 == digest
            ),
        )

    def replace_grant(self, old: DeviceGrant, new: DeviceGrant) -> None:
        statement = delete(device_grants).where(
            and_(
                # The tenant the old grant was READ under: a replacement can
                # neither move a device to another tenant nor touch one there.
                device_grants.c.organization_id == old.organization_id,
                device_grants.c.device_id == old.device_id,
                device_grants.c.access_token_sha256 == old.access_token_sha256,
                device_grants.c.refresh_token_sha256 == old.refresh_token_sha256,
            )
        )
        try:
            if new.organization_id != old.organization_id:
                raise DeviceAuthError("device grant is unavailable")
            with tenant(self._engine, old.organization_id) as transaction:
                result = transaction.execute(statement)
                if result.rowcount != 1:
                    raise DeviceAuthError("device grant is unavailable")
                transaction.execute(insert(device_grants).values(_grant(new)))
        except IntegrityError:
            raise DeviceAuthError("device grant replacement failed") from None

    def _pairing_by_user(self, digest: str) -> PairingRecord | None:
        return self._one_pairing(
            {USER_CODE_DIGEST: digest},
            select(device_pairings.c.document).where(
                device_pairings.c.user_code_sha256 == digest
            ),
        )

    def _pairing_by_device(self, digest: str) -> PairingRecord | None:
        return self._one_pairing(
            {DEVICE_CODE_DIGEST: digest},
            select(device_pairings.c.document).where(
                device_pairings.c.device_code_sha256 == digest
            ),
        )

    def _one_pairing(
        self, holder: dict[str, str], statement: Executable
    ) -> PairingRecord | None:
        with scoped(self._engine, holder) as transaction:
            document = transaction.execute(statement).scalar_one_or_none()
        return PairingRecord.model_validate(document) if document else None

    def _one_grant(
        self, holder: dict[str, str], statement: Executable
    ) -> DeviceGrant | None:
        with scoped(self._engine, holder) as transaction:
            document = transaction.execute(statement).scalar_one_or_none()
        return DeviceGrant.model_validate(document) if document else None


def _pairing(record: PairingRecord) -> dict[str, object]:
    return {
        "device_code_sha256": record.device_code_sha256,
        "pairing_id": record.pairing_id,
        "user_code_sha256": record.user_code_sha256,
        "status": record.status.value,
        "expires_at": record.expires_at,
        "document": record.model_dump(mode="json"),
    }


def _grant(grant: DeviceGrant) -> dict[str, object]:
    return {
        "access_token_sha256": grant.access_token_sha256,
        "refresh_token_sha256": grant.refresh_token_sha256,
        "device_id": grant.device_id,
        "organization_id": grant.organization_id,
        "account_id": grant.account_id,
        "access_expires_at": grant.access_expires_at,
        "refresh_expires_at": grant.refresh_expires_at,
        "revoked_at": grant.revoked_at,
        "document": grant.model_dump(mode="json"),
    }


__all__ = ["SqlDeviceRepository"]
```

## `app/enrollment/repository.py`

sha256 `93cd362f8ec6ec237ac79a0d959927842feda90ba4c7485175794dcc335a82e6` · 155 lines

```python
"""Atomic SQL persistence for web OAuth enrollment sessions."""

from __future__ import annotations

from datetime import datetime

from sqlalchemy import Engine, and_, insert, select, update
from sqlalchemy.exc import IntegrityError
from sqlalchemy.sql.base import Executable

from app.enrollment.oauth import EnrollmentError, EnrollmentSession, EnrollmentStatus
from app.enrollment.schema import enrollment_sessions
from app.tenancy import ENROLLMENT_STATE_DIGEST, TENANT, scoped, tenant


class SqlEnrollmentSessionRepository:
    """Consume callback state once and preserve its terminal disposition."""

    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    def create(self, session: EnrollmentSession) -> None:
        try:
            with tenant(self._engine, session.organization_id) as transaction:
                transaction.execute(
                    insert(enrollment_sessions).values(_values(session))
                )
        except IntegrityError:
            raise EnrollmentError("enrollment state already exists") from None

    def consume(self, *, state_digest: str, now: datetime) -> EnrollmentSession:
        current = self._by_state(state_digest)
        if current is None:
            raise EnrollmentError("enrollment is unavailable")
        if current.status is EnrollmentStatus.CONSUMED:
            raise EnrollmentError("enrollment exchange already claimed")
        if current.status is not EnrollmentStatus.PENDING:
            return current
        status = (
            EnrollmentStatus.REFUSED
            if now >= current.expires_at
            else EnrollmentStatus.CONSUMED
        )
        replacement = current.model_copy(update={"status": status})
        statement = (
            update(enrollment_sessions)
            .where(
                and_(
                    # The callback arrives with no tenant. The digest lookup
                    # above may only READ; the write is scoped to the tenant
                    # that read named, like every other write.
                    enrollment_sessions.c.organization_id == current.organization_id,
                    enrollment_sessions.c.state_digest == state_digest,
                    enrollment_sessions.c.status == EnrollmentStatus.PENDING.value,
                )
            )
            .values(_values(replacement))
        )
        with tenant(self._engine, current.organization_id) as transaction:
            result = transaction.execute(statement)
        if result.rowcount == 1:
            return replacement
        raced = self._by_state(state_digest)
        if raced is not None and raced.status is EnrollmentStatus.CONSUMED:
            raise EnrollmentError("enrollment exchange already claimed")
        if raced is None:
            raise EnrollmentError("enrollment is unavailable")
        return raced

    def finish(
        self,
        *,
        organization_id: str,
        enrollment_id: str,
        status: EnrollmentStatus,
        result_connection_id: str | None,
    ) -> EnrollmentSession:
        current = self._by_id(organization_id, enrollment_id)
        if current is None:
            raise EnrollmentError("enrollment is unavailable")
        if current.status in {
            EnrollmentStatus.COMPLETED,
            EnrollmentStatus.REFUSED,
        }:
            return current
        if current.status is not EnrollmentStatus.CONSUMED or status not in {
            EnrollmentStatus.COMPLETED,
            EnrollmentStatus.REFUSED,
        }:
            raise EnrollmentError("enrollment transition is invalid")
        replacement = current.model_copy(
            update={"status": status, "result_connection_id": result_connection_id}
        )
        statement = (
            update(enrollment_sessions)
            .where(
                and_(
                    enrollment_sessions.c.organization_id == organization_id,
                    enrollment_sessions.c.enrollment_id == enrollment_id,
                    enrollment_sessions.c.status == EnrollmentStatus.CONSUMED.value,
                )
            )
            .values(_values(replacement))
        )
        with tenant(self._engine, organization_id) as transaction:
            result = transaction.execute(statement)
        if result.rowcount == 1:
            return replacement
        raced = self._by_id(organization_id, enrollment_id)
        if raced is None:
            raise EnrollmentError("enrollment is unavailable")
        return raced

    def _by_state(self, state_digest: str) -> EnrollmentSession | None:
        statement = select(enrollment_sessions.c.document).where(
            enrollment_sessions.c.state_digest == state_digest
        )
        return self._one({ENROLLMENT_STATE_DIGEST: state_digest}, statement)

    def _by_id(
        self, organization_id: str, enrollment_id: str
    ) -> EnrollmentSession | None:
        statement = select(enrollment_sessions.c.document).where(
            and_(
                enrollment_sessions.c.organization_id == organization_id,
                enrollment_sessions.c.enrollment_id == enrollment_id,
            )
        )
        return self._one({TENANT: organization_id}, statement)

    def _one(
        self, settings: dict[str, str], statement: Executable
    ) -> EnrollmentSession | None:
        with scoped(self._engine, settings) as transaction:
            document = transaction.execute(statement).scalar_one_or_none()
        return EnrollmentSession.model_validate(document) if document else None


def _values(session: EnrollmentSession) -> dict[str, object]:
    # Deliberate private persistence, as in ConnectionRepository. Public dumps
    # remain redacted; persisting a redacted reference breaks custody on restart.
    document = session.model_dump(mode="json")
    document["pkce_ref"] = {"handle": session.pkce_ref.handle}
    return {
        "enrollment_id": session.enrollment_id,
        "state_digest": session.state_digest,
        "organization_id": session.organization_id,
        "account_id": session.account_id,
        "status": session.status.value,
        "expires_at": session.expires_at,
        "document": document,
    }


__all__ = ["SqlEnrollmentSessionRepository"]
```

## `app/connections/repository.py`

sha256 `9995b688965b8da85dce0c1918b71157f1ac1afa5289471bc5a253f799b55bfe` · 172 lines

```python
"""Explicit tenant-predicated SQL persistence for hosted connections."""

from __future__ import annotations

from typing import Protocol, runtime_checkable

from sqlalchemy import Engine, and_, insert, select, update
from sqlalchemy.exc import IntegrityError

from app.connections.models import ConnectionRecord, ConnectionStatus
from app.connections.schema import connections
from app.tenancy import tenant


class ConnectionRepositoryError(RuntimeError):
    """Sanitized connection persistence failure."""


@runtime_checkable
class ConnectionRepository(Protocol):
    def create(self, connection: ConnectionRecord) -> None: ...

    def get(
        self, *, organization_id: str, connection_id: str
    ) -> ConnectionRecord | None: ...

    def list_for_account(
        self, *, organization_id: str, account_id: str
    ) -> tuple[ConnectionRecord, ...]: ...

    def replace(self, connection: ConnectionRecord) -> None: ...

    def replace_if_status(
        self, connection: ConnectionRecord, *, expected: ConnectionStatus
    ) -> bool:
        """Replace only while the stored status is still ``expected``.

        The check is part of the update itself, so a writer holding a stale
        read cannot overwrite a transition that already won, such as a
        revocation. ``False`` means another state won; re-read it.
        """
        ...


class SqlConnectionRepository:
    """SQL adapter whose every query includes the trusted organization."""

    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    def create(self, connection: ConnectionRecord) -> None:
        try:
            with tenant(self._engine, connection.organization_id) as transaction:
                transaction.execute(insert(connections).values(_values(connection)))
        except IntegrityError:
            raise ConnectionRepositoryError("connection already exists") from None

    def get(
        self, *, organization_id: str, connection_id: str
    ) -> ConnectionRecord | None:
        statement = select(connections.c.document).where(
            and_(
                connections.c.organization_id == organization_id,
                connections.c.connection_id == connection_id,
            )
        )
        with tenant(self._engine, organization_id) as transaction:
            document = transaction.execute(statement).scalar_one_or_none()
        return (
            ConnectionRecord.model_validate(document) if document is not None else None
        )

    def list_for_account(
        self, *, organization_id: str, account_id: str
    ) -> tuple[ConnectionRecord, ...]:
        statement = (
            select(connections.c.document)
            .where(
                and_(
                    connections.c.organization_id == organization_id,
                    connections.c.account_id == account_id,
                )
            )
            .order_by(connections.c.created_at, connections.c.connection_id)
        )
        with tenant(self._engine, organization_id) as transaction:
            documents = transaction.execute(statement).scalars().all()
        return tuple(ConnectionRecord.model_validate(item) for item in documents)

    def replace(self, connection: ConnectionRecord) -> None:
        statement = (
            update(connections)
            .where(
                and_(
                    connections.c.organization_id == connection.organization_id,
                    connections.c.connection_id == connection.connection_id,
                )
            )
            .values(_values(connection))
        )
        with tenant(self._engine, connection.organization_id) as transaction:
            result = transaction.execute(statement)
        if result.rowcount != 1:
            raise ConnectionRepositoryError("connection is unavailable")

    def replace_if_status(
        self, connection: ConnectionRecord, *, expected: ConnectionStatus
    ) -> bool:
        statement = (
            update(connections)
            .where(
                and_(
                    connections.c.organization_id == connection.organization_id,
                    connections.c.connection_id == connection.connection_id,
                    connections.c.status == expected.value,
                )
            )
            .values(_values(connection))
        )
        with tenant(self._engine, connection.organization_id) as transaction:
            return transaction.execute(statement).rowcount == 1


def _values(connection: ConnectionRecord) -> dict[str, object]:
    document = connection.model_dump(mode="json")
    document["secret_ref"] = {"handle": connection.secret_ref.handle}
    return {
        "organization_id": connection.organization_id,
        "connection_id": connection.connection_id,
        "account_id": connection.account_id,
        "provider": connection.provider.value,
        "status": connection.status.value,
        "external_subject": connection.external_subject,
        "external_display": connection.external_display,
        "secret_ref": connection.secret_ref.handle,
        "document": document,
        "created_at": connection.created_at,
        "updated_at": connection.updated_at,
        "revoked_at": connection.revoked_at,
    }


def revoke_connection(
    repository: ConnectionRepository,
    *,
    organization_id: str,
    connection_id: str,
    revoked_at: object,
) -> ConnectionRecord:
    """Mark a connection revoked; repeated revocation returns the same record."""

    current = repository.get(
        organization_id=organization_id, connection_id=connection_id
    )
    if current is None:
        raise ConnectionRepositoryError("connection is unavailable")
    if current.status is ConnectionStatus.REVOKED:
        return current
    replacement = current.model_copy(
        update={
            "status": ConnectionStatus.REVOKED,
            "revoked_at": revoked_at,
            "updated_at": revoked_at,
        }
    )
    # Revalidate state without routing the private custody reference through
    # public serialization, which deliberately replaces its handle with redaction.
    replacement = ConnectionRecord.model_validate(
        {name: getattr(replacement, name) for name in ConnectionRecord.model_fields}
    )
    repository.replace(replacement)
    return replacement
```

## `app/broker/approvals.py`

sha256 `d284930a58243aecea09c9c9686f01a1600ea5a8eef679ad6b4530131978b05f` · 190 lines

```python
"""Transactional SQL persistence for exact browser approvals."""

from __future__ import annotations

from datetime import datetime

from sqlalchemy import Engine, and_, insert, select, update
from sqlalchemy.exc import IntegrityError
from zeo_core.integrations.hosted import HostedOperationRequest

from app.broker.member import (
    ApprovalRecord,
    ApprovalStatus,
    MemberBrokerError,
)
from app.broker.schema import approvals
from app.tenancy import tenant


class SqlApprovalRepository:
    """Persist exact approvals and consume them with conditional updates."""

    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    def create_or_get(self, approval: ApprovalRecord) -> ApprovalRecord:
        try:
            with tenant(self._engine, approval.organization_id) as transaction:
                transaction.execute(insert(approvals).values(_values(approval)))
            return approval
        except IntegrityError:
            existing = self._by_request(
                organization_id=approval.organization_id,
                connection_id=approval.connection_id,
                operation_id=approval.operation_id,
                idempotency_key=approval.idempotency_key,
            )
            if existing is None or existing.request_digest != approval.request_digest:
                raise MemberBrokerError(
                    "idempotency key conflicts with prior request"
                ) from None
            return existing

    def decide(
        self,
        *,
        approval_id: str,
        organization_id: str,
        account_id: str,
        approve: bool,
        now: datetime,
    ) -> ApprovalRecord:
        current = self._by_id(
            approval_id=approval_id,
            organization_id=organization_id,
            account_id=account_id,
        )
        if (
            current is None
            or current.status is not ApprovalStatus.PENDING
            or now >= current.expires_at
        ):
            raise MemberBrokerError("approval is unavailable")
        decided = current.model_copy(
            update={
                "status": (
                    ApprovalStatus.APPROVED if approve else ApprovalStatus.REFUSED
                ),
                "decided_at": now,
            }
        )
        statement = (
            update(approvals)
            .where(
                and_(
                    approvals.c.approval_id == approval_id,
                    approvals.c.organization_id == organization_id,
                    approvals.c.account_id == account_id,
                    approvals.c.status == ApprovalStatus.PENDING.value,
                    approvals.c.expires_at > now,
                )
            )
            .values(_values(decided))
        )
        with tenant(self._engine, organization_id) as transaction:
            result = transaction.execute(statement)
        if result.rowcount != 1:
            raise MemberBrokerError("approval is unavailable")
        return decided

    def for_request(
        self,
        *,
        organization_id: str,
        account_id: str,
        request: HostedOperationRequest,
        now: datetime,
    ) -> ApprovalRecord | None:
        approval = self._by_request(
            organization_id=organization_id,
            connection_id=request.connection_id,
            operation_id=request.operation_id,
            idempotency_key=request.idempotency_key,
        )
        if approval is None or approval.account_id != account_id:
            return None
        if (
            approval.status
            not in {
                ApprovalStatus.APPROVED,
                ApprovalStatus.CONSUMED,
            }
            or now >= approval.expires_at
        ):
            return None
        return approval

    def consume(self, approval: ApprovalRecord, *, now: datetime) -> None:
        consumed = approval.model_copy(
            update={"status": ApprovalStatus.CONSUMED, "decided_at": now}
        )
        statement = (
            update(approvals)
            .where(
                and_(
                    approvals.c.approval_id == approval.approval_id,
                    approvals.c.organization_id == approval.organization_id,
                    approvals.c.account_id == approval.account_id,
                    approvals.c.request_digest == approval.request_digest,
                    approvals.c.status == ApprovalStatus.APPROVED.value,
                )
            )
            .values(_values(consumed))
        )
        with tenant(self._engine, approval.organization_id) as transaction:
            result = transaction.execute(statement)
        if result.rowcount != 1:
            raise MemberBrokerError("approval is unavailable")

    def _by_id(
        self, *, approval_id: str, organization_id: str, account_id: str
    ) -> ApprovalRecord | None:
        statement = select(approvals.c.document).where(
            and_(
                approvals.c.approval_id == approval_id,
                approvals.c.organization_id == organization_id,
                approvals.c.account_id == account_id,
            )
        )
        with tenant(self._engine, organization_id) as transaction:
            document = transaction.execute(statement).scalar_one_or_none()
        return ApprovalRecord.model_validate(document) if document is not None else None

    def _by_request(
        self,
        *,
        organization_id: str,
        connection_id: str,
        operation_id: str,
        idempotency_key: str,
    ) -> ApprovalRecord | None:
        statement = select(approvals.c.document).where(
            and_(
                approvals.c.organization_id == organization_id,
                approvals.c.connection_id == connection_id,
                approvals.c.operation_id == operation_id,
                approvals.c.idempotency_key == idempotency_key,
            )
        )
        with tenant(self._engine, organization_id) as transaction:
            document = transaction.execute(statement).scalar_one_or_none()
        return ApprovalRecord.model_validate(document) if document is not None else None


def _values(approval: ApprovalRecord) -> dict[str, object]:
    return {
        "approval_id": approval.approval_id,
        "organization_id": approval.organization_id,
        "account_id": approval.account_id,
        "connection_id": approval.connection_id,
        "operation_id": approval.operation_id,
        "idempotency_key": approval.idempotency_key,
        "request_digest": approval.request_digest,
        "status": approval.status.value,
        "expires_at": approval.expires_at,
        "document": approval.model_dump(mode="json"),
    }


__all__ = ["SqlApprovalRepository"]
```

## `app/broker/artifacts.py`

sha256 `76ace788746a590baad2c3dc01afb5291d70216835cc2dfdcc63244fe6a4fc80` · 162 lines

```python
"""Tenant-bound bounded artifacts produced by governed observations."""

from __future__ import annotations

import hashlib
import uuid
from collections.abc import Callable
from datetime import UTC, datetime, timedelta

from pydantic import BaseModel, ConfigDict, Field, model_validator
from sqlalchemy import (
    JSON,
    Column,
    DateTime,
    Engine,
    LargeBinary,
    String,
    Table,
    and_,
    insert,
    select,
)
from sqlalchemy.exc import IntegrityError
from zeo_core.contracts.connections import ObservationArtifact, ObservationArtifactRef

from app.connections.schema import metadata
from app.tenancy import tenant


class ArtifactError(RuntimeError):
    """Sanitized artifact refusal."""


class ArtifactRecord(BaseModel):
    """Bounded bytes and their tenant, connection, digest, and expiry binding."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    artifact_id: str = Field(..., pattern=r"^art_[0-9a-f-]{36}$")
    artifact_ref: ObservationArtifactRef
    organization_id: str
    connection_id: str
    content_sha256: str = Field(..., pattern=r"^sha256:[0-9a-f]{64}$")
    size_bytes: int = Field(..., ge=0)
    media_type: str = Field(..., min_length=1, max_length=200)
    filename: str = Field(..., min_length=1, max_length=255)
    created_at: datetime
    expires_at: datetime

    @model_validator(mode="after")
    def _filename_is_one_segment(self) -> ArtifactRecord:
        if (
            self.filename in {".", ".."}
            or "/" in self.filename
            or "\\" in self.filename
        ):
            raise ValueError("artifact filename must be one safe path segment")
        return self


artifacts = Table(
    "observation_artifacts",
    metadata,
    Column("artifact_id", String(220), primary_key=True),
    Column("organization_id", String(200), nullable=False),
    Column("connection_id", String(220), nullable=False),
    Column("expires_at", DateTime(timezone=True), nullable=False),
    Column("content", LargeBinary, nullable=False),
    Column("document", JSON, nullable=False),
)


class SqlArtifactStore:
    """Persist bounded observation bytes and enforce tenant-scoped retrieval."""

    def __init__(
        self,
        *,
        engine: Engine,
        max_bytes: int = 10 * 1024 * 1024,
        clock: Callable[[], datetime] | None = None,
        uuid_factory: Callable[[], uuid.UUID] = uuid.uuid4,
    ) -> None:
        self._engine = engine
        self._max_bytes = max_bytes
        self._clock = clock or (lambda: datetime.now(UTC))
        self._uuid_factory = uuid_factory

    def put(
        self,
        *,
        organization_id: str,
        connection_id: str,
        content: bytes,
        media_type: str,
        filename: str,
    ) -> ObservationArtifact:
        if len(content) > self._max_bytes:
            raise ArtifactError("artifact exceeds the admitted size limit")
        identifier = self._uuid_factory()
        artifact_id = f"art_{identifier}"
        digest = "sha256:" + hashlib.sha256(content).hexdigest()
        now = self._clock()
        record = ArtifactRecord(
            artifact_id=artifact_id,
            artifact_ref=ObservationArtifactRef(
                value=f"zeo-observation-artifact:v1:{identifier}"
            ),
            organization_id=organization_id,
            connection_id=connection_id,
            content_sha256=digest,
            size_bytes=len(content),
            media_type=media_type,
            filename=filename,
            created_at=now,
            expires_at=now + timedelta(minutes=15),
        )
        try:
            with tenant(self._engine, organization_id) as transaction:
                transaction.execute(
                    insert(artifacts).values(
                        artifact_id=record.artifact_id,
                        organization_id=record.organization_id,
                        connection_id=record.connection_id,
                        expires_at=record.expires_at,
                        content=bytes(content),
                        document=record.model_dump(mode="json"),
                    )
                )
        except IntegrityError:
            raise ArtifactError("artifact could not be stored") from None
        return ObservationArtifact(
            artifact_ref=record.artifact_ref,
            content_sha256=record.content_sha256,
            size_bytes=record.size_bytes,
            media_type=record.media_type,
        )

    def fetch(
        self, *, organization_id: str, artifact_id: str, max_bytes: int
    ) -> tuple[ArtifactRecord, bytes]:
        statement = select(artifacts.c.document, artifacts.c.content).where(
            and_(
                artifacts.c.organization_id == organization_id,
                artifacts.c.artifact_id == artifact_id,
            )
        )
        with tenant(self._engine, organization_id) as transaction:
            row = transaction.execute(statement).one_or_none()
        if row is None:
            raise ArtifactError("artifact is unavailable")
        record = ArtifactRecord.model_validate(row.document)
        content = bytes(row.content)
        if self._clock() >= record.expires_at or len(content) > max_bytes:
            raise ArtifactError("artifact is unavailable")
        digest = "sha256:" + hashlib.sha256(content).hexdigest()
        if len(content) != record.size_bytes or digest != record.content_sha256:
            raise ArtifactError("artifact integrity check failed")
        return record, content


__all__ = ["ArtifactError", "ArtifactRecord", "SqlArtifactStore", "artifacts"]
```

## `app/broker/execution_store.py`

sha256 `f57c471649e70e2ce869e55b89a2bd14ffe04d475bc3325280d58e951a37b50d` · 897 lines

```python
"""Supabase/PostgreSQL adapter for ZeoCore's complete broker journal."""

from __future__ import annotations

import uuid
from collections.abc import Callable
from datetime import UTC, datetime
from typing import cast

from pydantic import BaseModel
from sqlalchemy import Engine, and_, insert, select, update
from sqlalchemy.engine import Connection as DatabaseConnection
from sqlalchemy.exc import IntegrityError
from sqlalchemy.sql import Executable
from zeo_core.connections import ConnectionStoreError
from zeo_core.contracts.connections import (
    ConfirmationEvidence,
    ConfirmationEvidenceRef,
    Connection,
    ConnectionId,
    ConnectorRevision,
    ConnectorRevisionId,
    Execution,
    ExecutionId,
    ExecutionReceipt,
    ExecutionState,
    IdempotencyKey,
    ObservationId,
    ObservationReceipt,
    ObservationRecord,
    ObservationState,
    OrganizationId,
    is_allowed_transition,
)

from app.broker.kernel_schema import (
    authorization_nonces,
    confirmation_evidence,
    connector_revisions,
    evidence_references,
    execution_history,
    execution_receipts,
    executions,
    kernel_connections,
    observation_receipts,
    observations,
)
from app.tenancy import tenant


class SqlBrokerExecutionStore:
    """Tenant-scoped durable store implementing both ZeoCore broker protocols."""

    def __init__(
        self,
        engine: Engine,
        *,
        uuid_factory: Callable[[], uuid.UUID] = uuid.uuid4,
    ) -> None:
        self._engine = engine
        self._uuid_factory = uuid_factory

    @staticmethod
    def _require_scope(
        expected: OrganizationId, actual: OrganizationId, record_kind: str
    ) -> None:
        if expected != actual:
            raise ConnectionStoreError(f"{record_kind} organization mismatch")

    def save_connection(
        self, *, organization_id: OrganizationId, connection: Connection
    ) -> None:
        self._require_scope(organization_id, connection.organization_id, "connection")
        document = _document(connection)
        where = and_(
            kernel_connections.c.organization_id == str(organization_id),
            kernel_connections.c.connection_id == str(connection.connection_id),
        )
        try:
            with tenant(self._engine, str(organization_id)) as transaction:
                result = transaction.execute(
                    update(kernel_connections).where(where).values(document=document)
                )
                if result.rowcount == 0:
                    transaction.execute(
                        insert(kernel_connections).values(
                            organization_id=str(organization_id),
                            connection_id=str(connection.connection_id),
                            document=document,
                        )
                    )
        except IntegrityError:
            existing = self.get_connection(
                organization_id=organization_id,
                connection_id=connection.connection_id,
            )
            if existing != connection:
                raise ConnectionStoreError("connection write conflict") from None

    def get_connection(
        self, *, organization_id: OrganizationId, connection_id: ConnectionId
    ) -> Connection | None:
        document = self._scalar_document(
            str(organization_id),
            select(kernel_connections.c.document).where(
                and_(
                    kernel_connections.c.organization_id == str(organization_id),
                    kernel_connections.c.connection_id == str(connection_id),
                )
            ),
        )
        return Connection.model_validate(document) if document is not None else None

    def save_connector_revision(
        self, *, organization_id: OrganizationId, revision: ConnectorRevision
    ) -> None:
        document = _document(revision)
        where = and_(
            connector_revisions.c.organization_id == str(organization_id),
            connector_revisions.c.revision_id == str(revision.revision_id),
        )
        try:
            with tenant(self._engine, str(organization_id)) as transaction:
                existing = transaction.execute(
                    select(connector_revisions.c.document)
                    .where(where)
                    .with_for_update()
                ).scalar_one_or_none()
                if existing is not None:
                    if existing != document:
                        raise ConnectionStoreError("connector revision is immutable")
                    return
                transaction.execute(
                    insert(connector_revisions).values(
                        organization_id=str(organization_id),
                        revision_id=str(revision.revision_id),
                        document=document,
                    )
                )
        except IntegrityError:
            existing = self.get_connector_revision(
                organization_id=organization_id, revision_id=revision.revision_id
            )
            if existing != revision:
                raise ConnectionStoreError("connector revision is immutable") from None

    def get_connector_revision(
        self,
        *,
        organization_id: OrganizationId,
        revision_id: ConnectorRevisionId,
    ) -> ConnectorRevision | None:
        document = self._scalar_document(
            str(organization_id),
            select(connector_revisions.c.document).where(
                and_(
                    connector_revisions.c.organization_id == str(organization_id),
                    connector_revisions.c.revision_id == str(revision_id),
                )
            ),
        )
        return (
            ConnectorRevision.model_validate(document) if document is not None else None
        )

    def save_execution(
        self, *, organization_id: OrganizationId, execution: Execution
    ) -> None:
        self._require_scope(organization_id, execution.organization_id, "execution")
        try:
            with tenant(self._engine, str(organization_id)) as transaction:
                self._save_execution(transaction, organization_id, execution)
        except IntegrityError:
            raise ConnectionStoreError(
                "execution id or idempotency identity already exists"
            ) from None

    def _save_execution(
        self,
        transaction: DatabaseConnection,
        organization_id: OrganizationId,
        execution: Execution,
    ) -> None:
        where = and_(
            executions.c.organization_id == str(organization_id),
            executions.c.execution_id == str(execution.execution_id),
        )
        document = _document(execution)
        existing = transaction.execute(
            select(executions.c.document).where(where).with_for_update()
        ).scalar_one_or_none()
        if existing is None:
            if execution.state is not ExecutionState.CREATED:
                raise ConnectionStoreError("first persisted state must be CREATED")
            transaction.execute(insert(executions).values(_execution_values(execution)))
        else:
            previous = Execution.model_validate(existing)
            _validate_execution_transition(previous, execution)
            transaction.execute(
                update(executions)
                .where(where)
                .values(state=execution.state.value, document=document)
            )
        transaction.execute(
            insert(execution_history).values(
                organization_id=str(organization_id),
                execution_id=str(execution.execution_id),
                state=execution.state.value,
                recorded_at=execution.updated_at,
                document=document,
            )
        )

    def get_execution(
        self, *, organization_id: OrganizationId, execution_id: ExecutionId
    ) -> Execution | None:
        document = self._scalar_document(
            str(organization_id),
            select(executions.c.document).where(
                and_(
                    executions.c.organization_id == str(organization_id),
                    executions.c.execution_id == str(execution_id),
                )
            ),
        )
        return Execution.model_validate(document) if document is not None else None

    def get_execution_by_idempotency(
        self,
        *,
        organization_id: OrganizationId,
        connection_id: ConnectionId,
        connector_revision: ConnectorRevisionId,
        operation_id: str,
        idempotency_key: str,
    ) -> Execution | None:
        document = self._scalar_document(
            str(organization_id),
            select(executions.c.document).where(
                and_(
                    executions.c.organization_id == str(organization_id),
                    executions.c.connection_id == str(connection_id),
                    executions.c.connector_revision == str(connector_revision),
                    executions.c.operation_id == operation_id,
                    executions.c.idempotency_key == idempotency_key,
                )
            ),
        )
        return Execution.model_validate(document) if document is not None else None

    def claim_execution(
        self,
        *,
        organization_id: OrganizationId,
        nonce: str,
        nonce_recorded_at: datetime,
        execution: Execution,
    ) -> tuple[Execution, bool]:
        self._require_scope(organization_id, execution.organization_id, "execution")
        if execution.state is not ExecutionState.CREATED:
            raise ConnectionStoreError("claimed execution must start at CREATED")
        try:
            with tenant(self._engine, str(organization_id)) as transaction:
                transaction.execute(
                    insert(authorization_nonces).values(
                        organization_id=str(organization_id),
                        nonce=nonce,
                        recorded_at=nonce_recorded_at,
                    )
                )
                transaction.execute(
                    insert(executions).values(_execution_values(execution))
                )
                transaction.execute(
                    insert(execution_history).values(
                        organization_id=str(organization_id),
                        execution_id=str(execution.execution_id),
                        state=execution.state.value,
                        recorded_at=execution.updated_at,
                        document=_document(execution),
                    )
                )
        except IntegrityError:
            existing = self.get_execution_by_idempotency(
                organization_id=organization_id,
                connection_id=execution.connection_id,
                connector_revision=execution.connector_revision,
                operation_id=str(execution.operation_id),
                idempotency_key=str(execution.idempotency_key),
            )
            if existing is not None:
                return existing, False
            raise ConnectionStoreError(
                "authorization nonce or execution identity was already used"
            ) from None
        return execution, True

    def get_execution_history(
        self, *, organization_id: OrganizationId, execution_id: ExecutionId
    ) -> tuple[Execution, ...]:
        statement = (
            select(execution_history.c.document)
            .where(
                and_(
                    execution_history.c.organization_id == str(organization_id),
                    execution_history.c.execution_id == str(execution_id),
                )
            )
            .order_by(execution_history.c.sequence)
        )
        with tenant(self._engine, str(organization_id)) as transaction:
            documents = transaction.execute(statement).scalars().all()
        return tuple(Execution.model_validate(item) for item in documents)

    def save_receipt(
        self, *, organization_id: OrganizationId, receipt: ExecutionReceipt
    ) -> None:
        self._require_scope(organization_id, receipt.organization_id, "receipt")
        try:
            with tenant(self._engine, str(organization_id)) as transaction:
                self._validate_receipt(transaction, receipt)
                transaction.execute(
                    insert(execution_receipts).values(_receipt_values(receipt))
                )
        except IntegrityError:
            raise ConnectionStoreError("receipt timestamp already exists") from None

    def get_receipts_for_execution(
        self, *, organization_id: OrganizationId, execution_id: ExecutionId
    ) -> tuple[ExecutionReceipt, ...]:
        statement = (
            select(execution_receipts.c.document)
            .where(
                and_(
                    execution_receipts.c.organization_id == str(organization_id),
                    execution_receipts.c.execution_id == str(execution_id),
                )
            )
            .order_by(execution_receipts.c.sequence)
        )
        with tenant(self._engine, str(organization_id)) as transaction:
            documents = transaction.execute(statement).scalars().all()
        return tuple(ExecutionReceipt.model_validate(item) for item in documents)

    def save_evidence_reference(
        self,
        *,
        organization_id: OrganizationId,
        execution_id: ExecutionId,
        evidence_ref: ConfirmationEvidenceRef,
    ) -> None:
        try:
            with tenant(self._engine, str(organization_id)) as transaction:
                self._require_execution(transaction, organization_id, execution_id)
                transaction.execute(
                    insert(evidence_references).values(
                        organization_id=str(organization_id),
                        execution_id=str(execution_id),
                        evidence_ref=str(evidence_ref),
                    )
                )
        except IntegrityError:
            raise ConnectionStoreError("evidence reference already exists") from None

    def get_evidence_references_for_execution(
        self, *, organization_id: OrganizationId, execution_id: ExecutionId
    ) -> tuple[ConfirmationEvidenceRef, ...]:
        statement = select(evidence_references.c.evidence_ref).where(
            and_(
                evidence_references.c.organization_id == str(organization_id),
                evidence_references.c.execution_id == str(execution_id),
            )
        )
        with tenant(self._engine, str(organization_id)) as transaction:
            values = transaction.execute(statement).scalars().all()
        return tuple(ConfirmationEvidenceRef(value=item) for item in values)

    def new_confirmation_evidence(
        self,
        *,
        organization_id: OrganizationId,
        execution_id: ExecutionId,
        observed_at: datetime,
        confirmation_digest: str,
    ) -> ConfirmationEvidence:
        return ConfirmationEvidence(
            evidence_ref=ConfirmationEvidenceRef(
                value=f"zeo-evidence:v1:{self._uuid_factory()}"
            ),
            organization_id=organization_id,
            execution_id=execution_id,
            observed_at=observed_at,
            confirmation_digest=confirmation_digest,
        )

    def save_confirmation_evidence(
        self,
        *,
        organization_id: OrganizationId,
        execution_id: ExecutionId,
        observed_at: datetime,
        confirmation_digest: str,
    ) -> ConfirmationEvidence:
        evidence = self.new_confirmation_evidence(
            organization_id=organization_id,
            execution_id=execution_id,
            observed_at=observed_at,
            confirmation_digest=confirmation_digest,
        )
        try:
            with tenant(self._engine, str(organization_id)) as transaction:
                self._require_execution(transaction, organization_id, execution_id)
                self._insert_confirmation_evidence(transaction, evidence)
        except IntegrityError:
            raise ConnectionStoreError("evidence reference already exists") from None
        return evidence

    def get_confirmation_evidence(
        self,
        *,
        organization_id: OrganizationId,
        evidence_ref: ConfirmationEvidenceRef,
    ) -> ConfirmationEvidence | None:
        statement = select(
            confirmation_evidence.c.execution_id,
            confirmation_evidence.c.observed_at,
            confirmation_evidence.c.confirmation_digest,
        ).where(
            and_(
                confirmation_evidence.c.organization_id == str(organization_id),
                confirmation_evidence.c.evidence_ref == str(evidence_ref),
            )
        )
        with tenant(self._engine, str(organization_id)) as transaction:
            row = transaction.execute(statement).one_or_none()
        if row is None:
            return None
        return ConfirmationEvidence(
            evidence_ref=evidence_ref,
            organization_id=organization_id,
            execution_id=ExecutionId(value=row.execution_id),
            observed_at=_aware(row.observed_at),
            confirmation_digest=row.confirmation_digest,
        )

    def commit_outcome(
        self,
        *,
        organization_id: OrganizationId,
        execution: Execution,
        receipt: ExecutionReceipt,
        evidence: ConfirmationEvidence | None = None,
    ) -> None:
        self._validate_outcome_context(organization_id, execution, receipt, evidence)
        try:
            with tenant(self._engine, str(organization_id)) as transaction:
                where = and_(
                    executions.c.organization_id == str(organization_id),
                    executions.c.execution_id == str(execution.execution_id),
                )
                document = transaction.execute(
                    select(executions.c.document).where(where).with_for_update()
                ).scalar_one_or_none()
                if document is None:
                    raise ConnectionStoreError(
                        "execution does not exist in organization"
                    )
                previous = Execution.model_validate(document)
                _validate_execution_transition(previous, execution)
                if evidence is not None:
                    self._insert_confirmation_evidence(transaction, evidence)
                self._validate_receipt_provenance(transaction, receipt)
                transaction.execute(
                    update(executions)
                    .where(where)
                    .values(
                        state=execution.state.value,
                        document=_document(execution),
                    )
                )
                transaction.execute(
                    insert(execution_history).values(
                        organization_id=str(organization_id),
                        execution_id=str(execution.execution_id),
                        state=execution.state.value,
                        recorded_at=execution.updated_at,
                        document=_document(execution),
                    )
                )
                transaction.execute(
                    insert(execution_receipts).values(_receipt_values(receipt))
                )
        except IntegrityError:
            raise ConnectionStoreError(
                "outcome record conflicts with history"
            ) from None

    def has_authorization_nonce(
        self, *, organization_id: OrganizationId, nonce: str
    ) -> bool:
        statement = select(authorization_nonces.c.nonce).where(
            and_(
                authorization_nonces.c.organization_id == str(organization_id),
                authorization_nonces.c.nonce == nonce,
            )
        )
        with tenant(self._engine, str(organization_id)) as transaction:
            return transaction.execute(statement).first() is not None

    def record_authorization_nonce(
        self,
        *,
        organization_id: OrganizationId,
        nonce: str,
        recorded_at: datetime,
    ) -> None:
        try:
            with tenant(self._engine, str(organization_id)) as transaction:
                transaction.execute(
                    insert(authorization_nonces).values(
                        organization_id=str(organization_id),
                        nonce=nonce,
                        recorded_at=recorded_at,
                    )
                )
        except IntegrityError:
            raise ConnectionStoreError("authorization nonce was already used") from None

    def get_observation(
        self, *, organization_id: OrganizationId, observation_id: ObservationId
    ) -> ObservationRecord | None:
        document = self._scalar_document(
            str(organization_id),
            select(observations.c.document).where(
                and_(
                    observations.c.organization_id == str(organization_id),
                    observations.c.observation_id == str(observation_id),
                )
            ),
        )
        return (
            ObservationRecord.model_validate(document) if document is not None else None
        )

    def get_observation_by_idempotency(
        self,
        *,
        organization_id: OrganizationId,
        connection_id: ConnectionId,
        connector_revision: ConnectorRevisionId,
        operation_id: str,
        idempotency_key: IdempotencyKey,
    ) -> ObservationRecord | None:
        document = self._scalar_document(
            str(organization_id),
            select(observations.c.document).where(
                and_(
                    observations.c.organization_id == str(organization_id),
                    observations.c.connection_id == str(connection_id),
                    observations.c.connector_revision == str(connector_revision),
                    observations.c.operation_id == operation_id,
                    observations.c.idempotency_key == str(idempotency_key),
                )
            ),
        )
        return (
            ObservationRecord.model_validate(document) if document is not None else None
        )

    def claim_observation(
        self,
        *,
        organization_id: OrganizationId,
        nonce: str,
        nonce_recorded_at: datetime,
        observation: ObservationRecord,
    ) -> tuple[ObservationRecord, bool]:
        self._require_scope(organization_id, observation.organization_id, "observation")
        if observation.state is not ObservationState.CLAIMED:
            raise ConnectionStoreError("new observation must start CLAIMED")
        try:
            with tenant(self._engine, str(organization_id)) as transaction:
                transaction.execute(
                    insert(authorization_nonces).values(
                        organization_id=str(organization_id),
                        nonce=nonce,
                        recorded_at=nonce_recorded_at,
                    )
                )
                transaction.execute(
                    insert(observations).values(_observation_values(observation))
                )
        except IntegrityError:
            existing = self.get_observation_by_idempotency(
                organization_id=organization_id,
                connection_id=observation.connection_id,
                connector_revision=observation.connector_revision,
                operation_id=str(observation.operation_id),
                idempotency_key=observation.idempotency_key,
            )
            if existing is not None:
                return existing, False
            raise ConnectionStoreError(
                "authorization nonce or observation identity was already used"
            ) from None
        return observation, True

    def commit_observation(
        self,
        *,
        organization_id: OrganizationId,
        observation: ObservationRecord,
        receipt: ObservationReceipt,
    ) -> None:
        self._validate_observation_context(organization_id, observation, receipt)
        try:
            with tenant(self._engine, str(organization_id)) as transaction:
                where = and_(
                    observations.c.organization_id == str(organization_id),
                    observations.c.observation_id == str(observation.observation_id),
                )
                document = transaction.execute(
                    select(observations.c.document).where(where).with_for_update()
                ).scalar_one_or_none()
                if document is None:
                    raise ConnectionStoreError("observation claim does not exist")
                previous = ObservationRecord.model_validate(document)
                if previous.state is not ObservationState.CLAIMED:
                    raise ConnectionStoreError("observation is already terminal")
                if not _same_observation_identity(previous, observation):
                    raise ConnectionStoreError("observation identity is immutable")
                transaction.execute(
                    update(observations)
                    .where(where)
                    .values(
                        state=observation.state.value,
                        document=_document(observation),
                    )
                )
                transaction.execute(
                    insert(observation_receipts).values(
                        organization_id=str(organization_id),
                        observation_id=str(observation.observation_id),
                        document=_document(receipt),
                    )
                )
        except IntegrityError:
            raise ConnectionStoreError("observation outcome already exists") from None

    def get_observation_receipt(
        self, *, organization_id: OrganizationId, observation_id: ObservationId
    ) -> ObservationReceipt | None:
        document = self._scalar_document(
            str(organization_id),
            select(observation_receipts.c.document).where(
                and_(
                    observation_receipts.c.organization_id == str(organization_id),
                    observation_receipts.c.observation_id == str(observation_id),
                )
            ),
        )
        return (
            ObservationReceipt.model_validate(document)
            if document is not None
            else None
        )

    def _validate_receipt(
        self, transaction: DatabaseConnection, receipt: ExecutionReceipt
    ) -> None:
        document = transaction.execute(
            select(executions.c.document).where(
                and_(
                    executions.c.organization_id == str(receipt.organization_id),
                    executions.c.execution_id == str(receipt.execution_id),
                )
            )
        ).scalar_one_or_none()
        if document is None:
            raise ConnectionStoreError("receipt execution does not exist")
        execution = Execution.model_validate(document)
        if execution.connection_id != receipt.connection_id:
            raise ConnectionStoreError("receipt connection mismatch")
        if execution.state is not receipt.final_state:
            raise ConnectionStoreError("receipt state does not match execution")
        self._validate_receipt_provenance(transaction, receipt)

    @staticmethod
    def _validate_receipt_provenance(
        transaction: DatabaseConnection, receipt: ExecutionReceipt
    ) -> None:
        if receipt.confirmation_evidence_ref is not None:
            found = transaction.execute(
                select(evidence_references.c.evidence_ref).where(
                    and_(
                        evidence_references.c.organization_id
                        == str(receipt.organization_id),
                        evidence_references.c.execution_id == str(receipt.execution_id),
                        evidence_references.c.evidence_ref
                        == str(receipt.confirmation_evidence_ref),
                    )
                )
            ).first()
            if found is None:
                raise ConnectionStoreError(
                    "confirmation evidence provenance is not persisted"
                )
        if receipt.resolves_ambiguous_recorded_at is None:
            return
        prior = transaction.execute(
            select(execution_receipts.c.execution_id).where(
                and_(
                    execution_receipts.c.organization_id
                    == str(receipt.organization_id),
                    execution_receipts.c.execution_id == str(receipt.execution_id),
                    execution_receipts.c.recorded_at
                    == receipt.resolves_ambiguous_recorded_at,
                    execution_receipts.c.final_state == ExecutionState.AMBIGUOUS.value,
                )
            )
        ).first()
        if prior is None:
            raise ConnectionStoreError(
                "resolving receipt does not reference persisted ambiguity"
            )

    @staticmethod
    def _insert_confirmation_evidence(
        transaction: DatabaseConnection, evidence: ConfirmationEvidence
    ) -> None:
        transaction.execute(
            insert(evidence_references).values(
                organization_id=str(evidence.organization_id),
                execution_id=str(evidence.execution_id),
                evidence_ref=str(evidence.evidence_ref),
            )
        )
        transaction.execute(
            insert(confirmation_evidence).values(
                organization_id=str(evidence.organization_id),
                execution_id=str(evidence.execution_id),
                evidence_ref=str(evidence.evidence_ref),
                observed_at=evidence.observed_at,
                confirmation_digest=evidence.confirmation_digest,
            )
        )

    @staticmethod
    def _require_execution(
        transaction: DatabaseConnection,
        organization_id: OrganizationId,
        execution_id: ExecutionId,
    ) -> None:
        found = transaction.execute(
            select(executions.c.execution_id).where(
                and_(
                    executions.c.organization_id == str(organization_id),
                    executions.c.execution_id == str(execution_id),
                )
            )
        ).first()
        if found is None:
            raise ConnectionStoreError("execution does not exist in organization")

    @staticmethod
    def _validate_outcome_context(
        organization_id: OrganizationId,
        execution: Execution,
        receipt: ExecutionReceipt,
        evidence: ConfirmationEvidence | None,
    ) -> None:
        SqlBrokerExecutionStore._require_scope(
            organization_id, execution.organization_id, "execution"
        )
        SqlBrokerExecutionStore._require_scope(
            organization_id, receipt.organization_id, "receipt"
        )
        if receipt.execution_id != execution.execution_id:
            raise ConnectionStoreError("receipt execution mismatch")
        if receipt.connection_id != execution.connection_id:
            raise ConnectionStoreError("receipt connection mismatch")
        if receipt.final_state is not execution.state:
            raise ConnectionStoreError("receipt state does not match execution")
        if evidence is None:
            return
        SqlBrokerExecutionStore._require_scope(
            organization_id, evidence.organization_id, "confirmation evidence"
        )
        if evidence.execution_id != execution.execution_id:
            raise ConnectionStoreError("confirmation evidence execution mismatch")
        if receipt.confirmation_evidence_ref != evidence.evidence_ref:
            raise ConnectionStoreError("receipt evidence reference mismatch")

    @staticmethod
    def _validate_observation_context(
        organization_id: OrganizationId,
        observation: ObservationRecord,
        receipt: ObservationReceipt,
    ) -> None:
        SqlBrokerExecutionStore._require_scope(
            organization_id, observation.organization_id, "observation"
        )
        SqlBrokerExecutionStore._require_scope(
            organization_id, receipt.organization_id, "observation receipt"
        )
        if observation.state is ObservationState.CLAIMED:
            raise ConnectionStoreError("committed observation must be terminal")
        if receipt.observation_id != observation.observation_id:
            raise ConnectionStoreError("observation receipt identity mismatch")
        if receipt.connection_id != observation.connection_id:
            raise ConnectionStoreError("observation receipt connection mismatch")
        if receipt.request_digest != observation.request_digest:
            raise ConnectionStoreError("observation receipt request mismatch")
        if receipt.final_state is not observation.state:
            raise ConnectionStoreError("observation receipt state mismatch")

    def _scalar_document(
        self, organization_id: str, statement: Executable
    ) -> object | None:
        with tenant(self._engine, str(organization_id)) as transaction:
            return cast(
                object | None, transaction.execute(statement).scalar_one_or_none()
            )


def _document(model: BaseModel) -> dict[str, object]:
    document = model.model_dump(mode="json")
    if isinstance(model, Connection):
        document["secret_handle"] = {"handle": model.secret_handle.handle}
    return document


def _execution_values(execution: Execution) -> dict[str, object]:
    return {
        "organization_id": str(execution.organization_id),
        "execution_id": str(execution.execution_id),
        "connection_id": str(execution.connection_id),
        "connector_revision": str(execution.connector_revision),
        "operation_id": str(execution.operation_id),
        "idempotency_key": str(execution.idempotency_key),
        "state": execution.state.value,
        "document": _document(execution),
    }


def _receipt_values(receipt: ExecutionReceipt) -> dict[str, object]:
    return {
        "organization_id": str(receipt.organization_id),
        "execution_id": str(receipt.execution_id),
        "recorded_at": receipt.recorded_at,
        "final_state": receipt.final_state.value,
        "document": _document(receipt),
    }


def _observation_values(observation: ObservationRecord) -> dict[str, object]:
    return {
        "organization_id": str(observation.organization_id),
        "observation_id": str(observation.observation_id),
        "connection_id": str(observation.connection_id),
        "connector_revision": str(observation.connector_revision),
        "operation_id": str(observation.operation_id),
        "idempotency_key": str(observation.idempotency_key),
        "request_digest": observation.request_digest,
        "state": observation.state.value,
        "document": _document(observation),
    }


def _same_execution_identity(left: Execution, right: Execution) -> bool:
    excluded = {"state", "updated_at", "completed_at"}
    return left.model_dump(exclude=excluded) == right.model_dump(exclude=excluded)


def _validate_execution_transition(previous: Execution, current: Execution) -> None:
    if not _same_execution_identity(previous, current):
        raise ConnectionStoreError("execution identity is immutable")
    if not is_allowed_transition(previous.state, current.state):
        raise ConnectionStoreError("execution state transition is not allowed")
    if current.updated_at < previous.updated_at:
        raise ConnectionStoreError("execution updated_at must be monotonic")


def _same_observation_identity(
    left: ObservationRecord, right: ObservationRecord
) -> bool:
    excluded = {"state", "completed_at"}
    return left.model_dump(exclude=excluded) == right.model_dump(exclude=excluded)


def _aware(value: datetime) -> datetime:
    """Normalize SQLite's timezone-erasing test dialect to the UTC contract."""

    return value.replace(tzinfo=UTC) if value.tzinfo is None else value


__all__ = ["SqlBrokerExecutionStore"]
```

## `app/connectors/newsletter.py`

sha256 `8501a8eef7434e710fa227bd66fa9b244d7113ddc2bc7b828a53ecc447f62740` · 256 lines

```python
"""Hosted HubSpot and Kit draft adapters using Core's public provider models.

Sending remains a separate reviewed operation; creating these drafts never sends.
"""

from __future__ import annotations

import hashlib
import json
from typing import Any, Literal, Protocol

from pydantic import BaseModel, ConfigDict, SecretStr
from sqlalchemy import JSON, Column, Engine, String, Table, insert, select, update
from sqlalchemy.exc import IntegrityError
from zeo_core.connections import (
    DispatchDisposition,
    EffectDispatchRequest,
    EffectDispatchResult,
    ReconciliationDisposition,
    ReconciliationResult,
)
from zeo_core.integrations.hubspot.client import HubSpotClient
from zeo_core.integrations.hubspot.models import EmailDraft
from zeo_core.integrations.kit.client import KitClient
from zeo_core.integrations.kit.models import BroadcastDraft

from app.connections.schema import metadata
from app.custody import CredentialCustody
from app.tenancy import tenant

HUBSPOT_DRAFT = "hubspot.newsletter.create_draft"
KIT_DRAFT = "kit.newsletter.create_draft"


class HubSpotDraftRequest(BaseModel):
    model_config = ConfigDict(extra="forbid", frozen=True)
    draft: EmailDraft


class KitDraftRequest(BaseModel):
    model_config = ConfigDict(extra="forbid", frozen=True)
    draft: BroadcastDraft


class NewsletterGateway(Protocol):
    def create_draft(
        self, *, provider: str, credential: bytes, draft: EmailDraft | BroadcastDraft
    ) -> dict[str, Any]: ...


class CoreNewsletterGateway:
    """Credentials are injected only while custody calls this gateway."""

    def create_draft(
        self, *, provider: str, credential: bytes, draft: EmailDraft | BroadcastDraft
    ) -> dict[str, Any]:
        client: HubSpotClient | KitClient | None = None
        try:
            document = json.loads(credential)
            if provider == "hubspot" and isinstance(draft, EmailDraft):
                client = HubSpotClient(access_token=SecretStr(document["access_token"]))
                result = client.create_email(draft).data
            elif provider == "kit" and isinstance(draft, BroadcastDraft):
                client = KitClient(access_token=SecretStr(document["access_token"]))
                result = client.create_broadcast(draft).data
            else:
                raise ValueError
            identity = result.get("id")
            if (
                not isinstance(identity, (str, int))
                or isinstance(identity, bool)
                or not str(identity)
            ):
                raise ValueError
            return {
                "provider": provider,
                "remote_id": str(identity),
                "delivery_state": "draft",
                "submitted_content_digest": hashlib.sha256(
                    json.dumps(draft.to_api(), sort_keys=True, default=str).encode()
                ).hexdigest(),
                "provider_content_digest": hashlib.sha256(
                    json.dumps(
                        {
                            k: result.get(k)
                            for k in ("subject", "content", "preview_text")
                        },
                        sort_keys=True,
                    ).encode()
                ).hexdigest()
                if "content" in result
                else None,
                "provider_version": result.get("updated_at"),
                "publication_authorization": "not_authorized",
                "verified_link": None,
                "provider_result_digest": hashlib.sha256(
                    json.dumps(result, sort_keys=True).encode()
                ).hexdigest(),
            }
        except Exception:
            # The kernel keeps interrupted mutations ambiguous; no blind retries.
            raise RuntimeError(
                "Newsletter draft outcome requires reconciliation"
            ) from None
        finally:
            if client is not None:
                client.close()


newsletter_results = Table(
    "newsletter_effect_results",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("execution_id", String(220), primary_key=True),
    Column("connection_id", String(220), nullable=False),
    Column("request_digest", String(71), nullable=False),
    Column("document", JSON, nullable=False),
)


class NewsletterDraftDispatcher:
    def __init__(
        self,
        *,
        provider: Literal["hubspot", "kit"],
        vault: CredentialCustody,
        gateway: NewsletterGateway,
        engine: Engine,
    ) -> None:
        self.provider, self.vault, self.gateway, self.engine = (
            provider,
            vault,
            gateway,
            engine,
        )

    def dispatch(self, request: EffectDispatchRequest) -> EffectDispatchResult:
        expected = HUBSPOT_DRAFT if self.provider == "hubspot" else KIT_DRAFT
        if str(request.operation_id) != expected:
            raise ValueError("Newsletter operation does not match dispatcher")
        draft: EmailDraft | BroadcastDraft
        if self.provider == "hubspot":
            draft = HubSpotDraftRequest.model_validate_json(request.request_body).draft
            if draft.kind != "newsletter":
                raise ValueError("Only newsletter drafts are admitted")
        else:
            draft = KitDraftRequest.model_validate_json(request.request_body).draft
        # A durable dispatch marker precedes all provider effects. A crash anywhere
        # after this point cannot grant a second create, even outside kernel replay.
        try:
            with tenant(self.engine, str(request.organization_id)) as connection:
                connection.execute(
                    insert(newsletter_results).values(
                        organization_id=str(request.organization_id),
                        execution_id=str(request.execution_id),
                        connection_id=str(request.connection.connection_id),
                        request_digest=request.request_digest,
                        document={"outcome": "unknown"},
                    )
                )
        except IntegrityError:
            saved = self.confirmed_result(
                organization_id=str(request.organization_id),
                connection_id=str(request.connection.connection_id),
                execution_id=str(request.execution_id),
                request_digest=request.request_digest,
            )
            return EffectDispatchResult(
                disposition=DispatchDisposition.CONFIRMED,
                confirmation_digest=_digest(saved),
            )
        result = self.vault.dispatch(
            organization_id=str(request.organization_id),
            secret_ref=request.connection.secret_handle,
            provider_call=lambda credential: self.gateway.create_draft(
                provider=self.provider, credential=credential, draft=draft
            ),
        )
        # Persist a sanitized remote identity before allowing kernel confirmation.
        with tenant(self.engine, str(request.organization_id)) as connection:
            connection.execute(
                update(newsletter_results)
                .where(
                    newsletter_results.c.organization_id
                    == str(request.organization_id),
                    newsletter_results.c.execution_id == str(request.execution_id),
                    newsletter_results.c.connection_id
                    == str(request.connection.connection_id),
                    newsletter_results.c.request_digest == request.request_digest,
                )
                .values(document=result)
            )
        return EffectDispatchResult(
            disposition=DispatchDisposition.CONFIRMED,
            confirmation_digest=hashlib.sha256(
                json.dumps(result, sort_keys=True).encode()
            ).hexdigest(),
        )

    def confirmed_result(
        self,
        *,
        organization_id: str,
        connection_id: str,
        execution_id: str,
        request_digest: str,
    ) -> dict[str, Any]:
        with tenant(self.engine, organization_id) as connection:
            row = connection.execute(
                select(newsletter_results.c.document).where(
                    newsletter_results.c.organization_id == organization_id,
                    newsletter_results.c.connection_id == connection_id,
                    newsletter_results.c.execution_id == execution_id,
                    newsletter_results.c.request_digest == request_digest,
                )
            ).scalar_one()
            if row.get("outcome") == "unknown" or not row.get("remote_id"):
                raise RuntimeError("Newsletter draft outcome requires reconciliation")
            return dict(row)


def _digest(document: dict[str, Any]) -> str:
    return hashlib.sha256(json.dumps(document, sort_keys=True).encode()).hexdigest()


class NewsletterReconciler:
    def __init__(self, engine: Engine | None = None) -> None:
        self.engine = engine

    def reconcile(self, request: EffectDispatchRequest) -> ReconciliationResult:
        if self.engine is not None:
            with tenant(self.engine, str(request.organization_id)) as connection:
                saved = connection.execute(
                    select(newsletter_results.c.document).where(
                        newsletter_results.c.organization_id
                        == str(request.organization_id),
                        newsletter_results.c.execution_id == str(request.execution_id),
                        newsletter_results.c.connection_id
                        == str(request.connection.connection_id),
                        newsletter_results.c.request_digest == request.request_digest,
                    )
                ).scalar_one_or_none()
            if saved is not None and saved.get("remote_id"):
                digest = _digest(dict(saved))
                return ReconciliationResult(
                    disposition=ReconciliationDisposition.CONFIRMED,
                    evidence_digest=digest,
                    confirmation_digest=digest,
                )
        # No remote ID was durably received. Never infer non-creation from absence.
        return ReconciliationResult(
            disposition=ReconciliationDisposition.UNRESOLVED,
            evidence_digest=hashlib.sha256(
                str(request.execution_id).encode()
            ).hexdigest(),
        )
```

## `app/connectors/kit_observation.py`

sha256 `3bb27038f71e0344b01a91d4da1cc5a2f5dd959e157c1b185110f3e149379e90` · 167 lines

```python
"""Authorized observations of previously created Kit drafts; never grants approval."""

from __future__ import annotations

import hashlib
import json
from datetime import UTC, datetime
from typing import Any, Protocol
from uuid import uuid4

from pydantic import BaseModel, ConfigDict, Field, SecretStr
from sqlalchemy import JSON, Column, Engine, String, Table, insert, select
from zeo_core.connections import (
    ObservationDispatchRequest,
    ObservationDispatchResult,
    ObservationDisposition,
)
from zeo_core.integrations.kit.client import KitClient

from app.connections.schema import metadata
from app.connectors.newsletter import newsletter_results
from app.custody import CredentialCustody
from app.tenancy import tenant

KIT_INSPECT = "kit.newsletter.inspect_draft"


class KitInspectionRequest(BaseModel):
    model_config = ConfigDict(extra="forbid", frozen=True)
    creation_execution_id: str = Field(min_length=1, max_length=220)
    creation_request_digest: str = Field(min_length=1, max_length=71)


class KitReader(Protocol):
    def read(self, *, credential: bytes, remote_id: str) -> dict[str, Any]: ...


class CoreKitReader:
    def read(self, *, credential: bytes, remote_id: str) -> dict[str, Any]:
        client: KitClient | None = None
        try:
            if not remote_id.isdigit():
                raise ValueError
            secret = json.loads(credential)
            client = KitClient(access_token=SecretStr(secret["access_token"]))
            document = client.get_broadcast(int(remote_id)).data
            if str(document.get("id")) != remote_id:
                raise ValueError
            # Keep only provider fields needed to inspect content and delivery state.
            return {
                key: document.get(key)
                for key in (
                    "id",
                    "subject",
                    "content",
                    "preview_text",
                    "public",
                    "published_at",
                    "send_at",
                    "updated_at",
                    "email_template",
                    "subscriber_filter",
                )
            }
        except Exception:
            raise RuntimeError("Kit draft observation unavailable") from None
        finally:
            if client is not None:
                client.close()


kit_observations = Table(
    "newsletter_draft_observations",
    metadata,
    Column("observation_id", String(220), primary_key=True),
    Column("organization_id", String(200), nullable=False),
    Column("connection_id", String(220), nullable=False),
    Column("execution_id", String(220), nullable=False),
    Column("document", JSON, nullable=False),
)


class KitDraftObserver:
    def __init__(
        self, *, vault: CredentialCustody, engine: Engine, gateway: KitReader
    ) -> None:
        self.vault, self.engine, self.gateway = vault, engine, gateway

    def observe(self, request: ObservationDispatchRequest) -> ObservationDispatchResult:
        if str(request.operation_id) != KIT_INSPECT:
            raise ValueError("Unexpected Kit observation operation")
        query = KitInspectionRequest.model_validate_json(request.request_body)
        with tenant(self.engine, str(request.organization_id)) as connection:
            saved = connection.execute(
                select(newsletter_results.c.document).where(
                    newsletter_results.c.organization_id
                    == str(request.organization_id),
                    newsletter_results.c.connection_id
                    == str(request.connection.connection_id),
                    newsletter_results.c.execution_id == query.creation_execution_id,
                    newsletter_results.c.request_digest
                    == query.creation_request_digest,
                )
            ).scalar_one_or_none()
        if (
            saved is None
            or saved.get("provider") != "kit"
            or not saved.get("remote_id")
        ):
            raise ValueError("No confirmed Kit object for this scoped creation")
        remote_id = str(saved["remote_id"])
        document = self.vault.dispatch(
            organization_id=str(request.organization_id),
            secret_ref=request.connection.secret_handle,
            provider_call=lambda credential: self.gateway.read(
                credential=credential, remote_id=remote_id
            ),
        )
        if str(document.get("id")) != remote_id:
            raise ValueError("Kit object identity mismatch")
        content_digest = (
            hashlib.sha256(
                json.dumps(
                    {
                        key: document.get(key)
                        for key in ("subject", "content", "preview_text")
                    },
                    sort_keys=True,
                ).encode()
            ).hexdigest()
            if isinstance(document.get("content"), str)
            else None
        )
        result = {
            "observation_ref": "kit-observation-" + uuid4().hex,
            "remote_id": remote_id,
            "observed_at": datetime.now(UTC).isoformat(),
            "provider_content_digest": content_digest,
            "provider_version": document.get("updated_at"),
            "provider_result_digest": hashlib.sha256(
                json.dumps(document, sort_keys=True).encode()
            ).hexdigest(),
            "resource_url": f"https://api.kit.com/v4/broadcasts/{remote_id}",
            "resource_link_kind": "authenticated_provider_api",
            "verified_link": None,
            "matches_creation_content": content_digest
            == saved.get("provider_content_digest")
            if content_digest and saved.get("provider_content_digest")
            else None,
            "publication_authorization": "not_authorized",
            "delivery_state": "draft"
            if document.get("public") is False and document.get("send_at") is None
            else "requires_review",
        }
        with tenant(self.engine, str(request.organization_id)) as connection:
            connection.execute(
                insert(kit_observations).values(
                    observation_id=result["observation_ref"],
                    organization_id=str(request.organization_id),
                    connection_id=str(request.connection.connection_id),
                    execution_id=query.creation_execution_id,
                    document={"result": result, "provider_evidence": document},
                )
            )
        return ObservationDispatchResult(
            disposition=ObservationDisposition.CONFIRMED, inline_result=result
        )
```


# B. What it builds on: configuration, engines, and the services above these repositories

## `app/config.py`

sha256 `c16c7b86395137db49be55e4002b6aa611fa5edf12174e31e8b20f58f7a64ac9` · 128 lines

```python
"""Fail-closed runtime configuration."""

from __future__ import annotations

from enum import StrEnum

from pydantic import AnyHttpUrl, Field, SecretStr, field_validator, model_validator
from pydantic_settings import BaseSettings, SettingsConfigDict


class Environment(StrEnum):
    DEVELOPMENT = "development"
    TEST = "test"
    PRODUCTION = "production"
    PREVIEW = "preview"


class RuntimeProfile(StrEnum):
    WEB = "web"
    BROKER = "broker"


class Settings(BaseSettings):
    """Configuration names references; production secret values come from custody."""

    model_config = SettingsConfigDict(
        env_prefix="ZEOCONNECT_", env_file=".env", extra="forbid"
    )

    environment: Environment = Environment.DEVELOPMENT
    runtime_profile: RuntimeProfile = RuntimeProfile.WEB
    base_url: AnyHttpUrl = AnyHttpUrl("http://127.0.0.1:8000")
    database_url: str = "postgresql+psycopg://zeoconnect@127.0.0.1:5432/zeoconnect"
    broker_database_url: str | None = None
    supabase_project_ref: str | None = None
    identity_project_ref: str | None = Field(default=None, pattern=r"^[a-z]{20}$")
    identity_publishable_key: SecretStr | None = None
    identity_google_enabled: bool = False
    session_secret_ref: str | None = None
    authorization_signing_ref: str | None = None
    google_login_client_ref: str | None = None
    google_workspace_client_ref: str | None = None
    credential_admission_enabled: bool = False
    alpha_emails: frozenset[str] = Field(default_factory=frozenset)

    @model_validator(mode="after")
    def _identity_pair_is_explicit(self) -> Settings:
        if (self.identity_project_ref is None) != (
            self.identity_publishable_key is None
        ):
            raise ValueError("identity requires its explicit project and public key")
        if (
            self.runtime_profile is RuntimeProfile.BROKER
            and self.identity_publishable_key is not None
        ):
            raise ValueError("human identity configuration belongs to Web")
        if self.identity_google_enabled and (
            self.identity_project_ref is None
            or self.runtime_profile is not RuntimeProfile.WEB
            or self.base_url.scheme != "https"
            or self.base_url.path not in {"", "/"}
            or self.base_url.query is not None
            or self.base_url.fragment is not None
            or self.base_url.username is not None
        ):
            raise ValueError(
                "browser identity requires configured Web Auth and a fixed HTTPS origin"
            )
        return self

    @field_validator("alpha_emails", mode="before")
    @classmethod
    def _split_emails(cls, value: object) -> object:
        if isinstance(value, str):
            return frozenset(
                item.strip().lower() for item in value.split(",") if item.strip()
            )
        return value

    def assert_production_ready(self) -> None:
        """Refuse production startup when a managed dependency is unnamed."""

        if self.environment is Environment.PREVIEW:
            if (
                self.credential_admission_enabled
                or self.broker_database_url is not None
            ):
                raise RuntimeError("preview must not receive production custody access")
            return
        if self.environment is not Environment.PRODUCTION:
            return
        required: dict[str, str | None] = {
            "supabase_project_ref": self.supabase_project_ref,
            "session_secret_ref": self.session_secret_ref,
            "authorization_signing_ref": self.authorization_signing_ref,
        }
        if self.credential_admission_enabled:
            required.update(
                {
                    "google_login_client_ref": self.google_login_client_ref,
                    "google_workspace_client_ref": self.google_workspace_client_ref,
                }
            )
        absent = [name for name, value in required.items() if not value]
        if absent:
            raise RuntimeError(
                "production configuration is incomplete: " + ", ".join(absent)
            )
        if not self.database_url.startswith("postgresql"):
            raise RuntimeError("production requires Supabase PostgreSQL")
        if ":6543/" not in self.database_url:
            raise RuntimeError("production requires the Supavisor transaction pooler")
        if self.runtime_profile is RuntimeProfile.WEB:
            if self.broker_database_url is not None:
                raise RuntimeError(
                    "web runtime must not receive broker database access"
                )
            return
        if not self.broker_database_url:
            raise RuntimeError("broker runtime requires its separate database identity")
        if self.broker_database_url == self.database_url:
            raise RuntimeError("web and broker database identities must differ")
        if not self.broker_database_url.startswith("postgresql"):
            raise RuntimeError("broker runtime requires Supabase PostgreSQL")
        if ":6543/" not in self.broker_database_url:
            raise RuntimeError(
                "broker runtime requires the Supavisor transaction pooler"
            )
```

## `app/database.py`

sha256 `08debbc63f16f3177afe46db8b7756d44ace4a451d4d0a6b6cf36ea300883557` · 37 lines

```python
"""Supabase PostgreSQL engine construction for ephemeral Vercel functions."""

from __future__ import annotations

from sqlalchemy import Engine, create_engine
from sqlalchemy.pool import NullPool

from app.config import Environment, RuntimeProfile, Settings


def create_database_engine(settings: Settings) -> Engine:
    """Use no process-local pool in Vercel; Supavisor owns runtime pooling."""

    options: dict[str, object] = {"pool_pre_ping": True}
    if settings.environment is Environment.PRODUCTION:
        settings.assert_production_ready()
        options["poolclass"] = NullPool
        options["connect_args"] = {"prepare_threshold": None}
    return create_engine(settings.database_url, **options)


def create_broker_database_engine(settings: Settings) -> Engine:
    """Construct the broker engine only inside the custody deployment."""

    if settings.runtime_profile is not RuntimeProfile.BROKER:
        raise RuntimeError("broker database is unavailable to the web runtime")
    settings.assert_production_ready()
    assert settings.broker_database_url is not None
    return create_engine(
        settings.broker_database_url,
        pool_pre_ping=True,
        poolclass=NullPool,
        connect_args={"prepare_threshold": None},
    )


__all__ = ["create_broker_database_engine", "create_database_engine"]
```

## `app/identity/devices.py`

sha256 `1d13bd8f01dece9ff36b852e53973655d70b367051f9730707bd9366b33e27a8` · 354 lines

```python
"""OAuth-style device pairing with hashed, rotating bearer credentials."""

from __future__ import annotations

import hashlib
import secrets
import uuid
from collections.abc import Callable
from datetime import UTC, datetime, timedelta
from enum import StrEnum
from threading import RLock
from typing import Protocol, runtime_checkable

from pydantic import AnyHttpUrl, BaseModel, ConfigDict, Field, SecretStr


class DeviceAuthError(RuntimeError):
    """Sanitized device authorization refusal."""


class DeviceAuthorizationPending(DeviceAuthError):
    """A valid pairing still awaits its explicit browser decision."""


class PairingStatus(StrEnum):
    PENDING = "pending"
    APPROVED = "approved"
    CONSUMED = "consumed"
    REFUSED = "refused"


class DevicePairing(BaseModel):
    """Browser-safe pairing instructions; device_code remains secret-shaped."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    pairing_id: str = Field(..., pattern=r"^pair_[0-9a-f-]{36}$")
    device_code: SecretStr
    user_code: str = Field(..., pattern=r"^[A-Z2-9]{4}-[A-Z2-9]{4}$")
    verification_url: AnyHttpUrl
    expires_at: datetime
    interval_seconds: int = Field(default=5, ge=1, le=30)


class PairingRecord(BaseModel):
    model_config = ConfigDict(frozen=True, extra="forbid")

    pairing_id: str
    device_code_sha256: str
    user_code_sha256: str
    device_name: str
    issued_at: datetime
    expires_at: datetime
    status: PairingStatus
    organization_id: str | None = None
    account_id: str | None = None


class DeviceGrant(BaseModel):
    """Stored grant contains token hashes only."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    device_id: str = Field(..., pattern=r"^dev_[0-9a-f-]{36}$")
    organization_id: str
    account_id: str
    device_name: str
    access_token_sha256: str
    refresh_token_sha256: str
    access_expires_at: datetime
    refresh_expires_at: datetime
    revoked_at: datetime | None = None


class DeviceTokenIssue(BaseModel):
    """One-time token response; serializers redact bearer values by default."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    device_id: str
    access_token: SecretStr
    refresh_token: SecretStr
    access_expires_at: datetime
    refresh_expires_at: datetime


@runtime_checkable
class DeviceRepository(Protocol):
    """Atomic persistence boundary for pairings and hashed device grants."""

    def create_pairing(self, record: PairingRecord) -> None: ...

    def approve_pairing(
        self, *, user_code_sha256: str, organization_id: str, account_id: str
    ) -> PairingRecord: ...

    def consume_pairing(
        self, *, device_code_sha256: str, now: datetime
    ) -> PairingRecord: ...

    def save_grant(self, grant: DeviceGrant) -> None: ...

    def by_access(self, digest: str) -> DeviceGrant | None: ...

    def by_refresh(self, digest: str) -> DeviceGrant | None: ...

    def replace_grant(self, old: DeviceGrant, new: DeviceGrant) -> None: ...


class InMemoryDeviceRepository:
    """Atomic reference store for pairing and token contract tests."""

    def __init__(self) -> None:
        self._pairings_by_device: dict[str, PairingRecord] = {}
        self._device_hash_by_user: dict[str, str] = {}
        self._grants_by_access: dict[str, DeviceGrant] = {}
        self._access_by_refresh: dict[str, str] = {}
        self._lock = RLock()

    def create_pairing(self, record: PairingRecord) -> None:
        with self._lock:
            if record.device_code_sha256 in self._pairings_by_device:
                raise DeviceAuthError("pairing already exists")
            self._pairings_by_device[record.device_code_sha256] = record
            self._device_hash_by_user[record.user_code_sha256] = (
                record.device_code_sha256
            )

    def approve_pairing(
        self, *, user_code_sha256: str, organization_id: str, account_id: str
    ) -> PairingRecord:
        with self._lock:
            device_hash = self._device_hash_by_user.get(user_code_sha256)
            current = self._pairings_by_device.get(device_hash or "")
            if current is None or current.status is not PairingStatus.PENDING:
                raise DeviceAuthError("pairing is unavailable")
            approved = current.model_copy(
                update={
                    "status": PairingStatus.APPROVED,
                    "organization_id": organization_id,
                    "account_id": account_id,
                }
            )
            self._pairings_by_device[current.device_code_sha256] = approved
            return approved

    def consume_pairing(
        self, *, device_code_sha256: str, now: datetime
    ) -> PairingRecord:
        with self._lock:
            current = self._pairings_by_device.get(device_code_sha256)
            if current is None:
                raise DeviceAuthError("pairing is unavailable")
            if now >= current.expires_at:
                refused = current.model_copy(update={"status": PairingStatus.REFUSED})
                self._pairings_by_device[device_code_sha256] = refused
                return refused
            if current.status is PairingStatus.CONSUMED:
                raise DeviceAuthError(
                    "pairing is expired, refused, or already consumed"
                )
            if current.status is not PairingStatus.APPROVED:
                return current
            consumed = current.model_copy(update={"status": PairingStatus.CONSUMED})
            self._pairings_by_device[device_code_sha256] = consumed
            return consumed

    def save_grant(self, grant: DeviceGrant) -> None:
        with self._lock:
            self._grants_by_access[grant.access_token_sha256] = grant
            self._access_by_refresh[grant.refresh_token_sha256] = (
                grant.access_token_sha256
            )

    def by_access(self, digest: str) -> DeviceGrant | None:
        with self._lock:
            return self._grants_by_access.get(digest)

    def by_refresh(self, digest: str) -> DeviceGrant | None:
        with self._lock:
            access_digest = self._access_by_refresh.get(digest)
            return self._grants_by_access.get(access_digest or "")

    def replace_grant(self, old: DeviceGrant, new: DeviceGrant) -> None:
        with self._lock:
            if self._grants_by_access.get(old.access_token_sha256) != old:
                raise DeviceAuthError("device grant is unavailable")
            self._grants_by_access.pop(old.access_token_sha256, None)
            self._access_by_refresh.pop(old.refresh_token_sha256, None)
            self.save_grant(new)


class DeviceService:
    """Issue, rotate, verify, and revoke device-scoped credentials."""

    def __init__(
        self,
        *,
        repository: DeviceRepository,
        verification_url: str,
        clock: Callable[[], datetime] | None = None,
        token_factory: Callable[[], str] | None = None,
        uuid_factory: Callable[[], uuid.UUID] = uuid.uuid4,
    ) -> None:
        self._repository = repository
        self._verification_url = AnyHttpUrl(verification_url)
        self._clock = clock or (lambda: datetime.now(UTC))
        self._token_factory = token_factory or (lambda: secrets.token_urlsafe(48))
        self._uuid_factory = uuid_factory

    def begin(self, *, device_name: str) -> DevicePairing:
        now = self._clock()
        device_code = self._token_factory()
        user_code = _user_code(self._token_factory())
        pairing_id = f"pair_{self._uuid_factory()}"
        record = PairingRecord(
            pairing_id=pairing_id,
            device_code_sha256=_digest(device_code),
            user_code_sha256=_digest(user_code),
            device_name=device_name,
            issued_at=now,
            expires_at=now + timedelta(minutes=10),
            status=PairingStatus.PENDING,
        )
        self._repository.create_pairing(record)
        return DevicePairing(
            pairing_id=pairing_id,
            device_code=SecretStr(device_code),
            user_code=user_code,
            verification_url=self._verification_url,
            expires_at=record.expires_at,
        )

    def approve(self, *, user_code: str, organization_id: str, account_id: str) -> None:
        self._repository.approve_pairing(
            user_code_sha256=_digest(user_code),
            organization_id=organization_id,
            account_id=account_id,
        )

    def token(self, *, device_code: str) -> DeviceTokenIssue:
        pairing = self._repository.consume_pairing(
            device_code_sha256=_digest(device_code), now=self._clock()
        )
        if pairing.status is PairingStatus.PENDING:
            raise DeviceAuthorizationPending("authorization is pending")
        if pairing.status is not PairingStatus.CONSUMED:
            raise DeviceAuthError("pairing is expired, refused, or already consumed")
        if pairing.organization_id is None or pairing.account_id is None:
            raise DeviceAuthError("pairing identity is unavailable")
        return self._issue(
            organization_id=pairing.organization_id,
            account_id=pairing.account_id,
            device_name=pairing.device_name,
        )

    def authenticate(self, *, access_token: str) -> DeviceGrant:
        grant = self._repository.by_access(_digest(access_token))
        now = self._clock()
        if (
            grant is None
            or grant.revoked_at is not None
            or now >= grant.access_expires_at
        ):
            raise DeviceAuthError("device authorization is unavailable")
        return grant

    def refresh(self, *, refresh_token: str) -> DeviceTokenIssue:
        current = self._repository.by_refresh(_digest(refresh_token))
        now = self._clock()
        if (
            current is None
            or current.revoked_at is not None
            or now >= current.refresh_expires_at
        ):
            raise DeviceAuthError("device refresh is unavailable")
        issue, replacement = self._new_issue(
            device_id=current.device_id,
            organization_id=current.organization_id,
            account_id=current.account_id,
            device_name=current.device_name,
        )
        self._repository.replace_grant(current, replacement)
        return issue

    def revoke(self, *, access_token: str) -> None:
        current = self._repository.by_access(_digest(access_token))
        if current is None:
            return
        self.revoke_by_grant(current)

    def revoke_by_grant(self, grant: DeviceGrant) -> None:
        """Revoke the exact grant already authenticated by an API boundary."""

        current = self._repository.by_access(grant.access_token_sha256)
        if current != grant:
            raise DeviceAuthError("device authorization is unavailable")
        revoked = current.model_copy(update={"revoked_at": self._clock()})
        self._repository.replace_grant(current, revoked)

    def _issue(
        self, *, organization_id: str, account_id: str, device_name: str
    ) -> DeviceTokenIssue:
        issue, grant = self._new_issue(
            device_id=f"dev_{self._uuid_factory()}",
            organization_id=organization_id,
            account_id=account_id,
            device_name=device_name,
        )
        self._repository.save_grant(grant)
        return issue

    def _new_issue(
        self,
        *,
        device_id: str,
        organization_id: str,
        account_id: str,
        device_name: str,
    ) -> tuple[DeviceTokenIssue, DeviceGrant]:
        now = self._clock()
        access = self._token_factory()
        refresh = self._token_factory()
        access_expires = now + timedelta(minutes=15)
        refresh_expires = now + timedelta(days=30)
        issue = DeviceTokenIssue(
            device_id=device_id,
            access_token=SecretStr(access),
            refresh_token=SecretStr(refresh),
            access_expires_at=access_expires,
            refresh_expires_at=refresh_expires,
        )
        grant = DeviceGrant(
            device_id=device_id,
            organization_id=organization_id,
            account_id=account_id,
            device_name=device_name,
            access_token_sha256=_digest(access),
            refresh_token_sha256=_digest(refresh),
            access_expires_at=access_expires,
            refresh_expires_at=refresh_expires,
        )
        return issue, grant


def _digest(value: str) -> str:
    return "sha256:" + hashlib.sha256(value.encode("utf-8")).hexdigest()


def _user_code(entropy: str) -> str:
    alphabet = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
    digest = hashlib.sha256(entropy.encode("utf-8")).digest()
    characters = "".join(alphabet[value % len(alphabet)] for value in digest[:8])
    return characters[:4] + "-" + characters[4:]
```

## `app/identity/schema.py`

sha256 `e6da879dfa481a1cbb583e7bcd14ea41ba9cb4612caf16430171359156a38644` · 32 lines

```python
"""Persistent pairing and hash-only device-grant schemas."""

from sqlalchemy import JSON, Column, DateTime, String, Table

from app.connections.schema import metadata

device_pairings = Table(
    "device_pairings",
    metadata,
    Column("device_code_sha256", String(80), primary_key=True),
    Column("pairing_id", String(220), nullable=False, unique=True),
    Column("user_code_sha256", String(80), nullable=False, unique=True),
    Column("status", String(50), nullable=False),
    Column("expires_at", DateTime(timezone=True), nullable=False),
    Column("document", JSON, nullable=False),
)

device_grants = Table(
    "device_grants",
    metadata,
    Column("access_token_sha256", String(80), primary_key=True),
    Column("refresh_token_sha256", String(80), nullable=False, unique=True),
    Column("device_id", String(220), nullable=False, unique=True),
    Column("organization_id", String(200), nullable=False),
    Column("account_id", String(200), nullable=False),
    Column("access_expires_at", DateTime(timezone=True), nullable=False),
    Column("refresh_expires_at", DateTime(timezone=True), nullable=False),
    Column("revoked_at", DateTime(timezone=True)),
    Column("document", JSON, nullable=False),
)

__all__ = ["device_grants", "device_pairings"]
```

## `app/enrollment/oauth.py`

sha256 `8b464fd75062177fd33eb58b12640b589bb2383ef362e685a72f1bf0393c2c20` · 451 lines

```python
"""Web-server OAuth with atomic state consumption and direct custody deposit."""

from __future__ import annotations

import base64
import hashlib
import json
import secrets
import uuid
from collections.abc import Callable
from datetime import UTC, datetime, timedelta
from enum import StrEnum
from threading import RLock
from typing import Protocol, runtime_checkable

from google_auth_oauthlib.flow import Flow  # type: ignore[import-untyped]
from pydantic import AnyHttpUrl, BaseModel, ConfigDict, Field
from zeo_core.contracts.connections import SecretRef

from app.connections import (
    ConnectionRecord,
    ConnectionRepository,
    ConnectionStatus,
    Provider,
)
from app.custody import CredentialCustody


class EnrollmentError(RuntimeError):
    """Sanitized enrollment refusal."""


class EnrollmentStatus(StrEnum):
    PENDING = "pending"
    CONSUMED = "consumed"
    COMPLETED = "completed"
    REFUSED = "refused"


class EnrollmentSession(BaseModel):
    """One-time OAuth state bound to the initiating member and connector."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    enrollment_id: str = Field(..., pattern=r"^enr_[A-Za-z0-9_-]{8,200}$")
    state_digest: str = Field(..., pattern=r"^sha256:[0-9a-f]{64}$")
    organization_id: str = Field(..., min_length=1, max_length=200)
    account_id: str = Field(..., min_length=1, max_length=200)
    expected_email: str = Field(..., min_length=3, max_length=320)
    connector_revision: str = Field(..., min_length=1, max_length=200)
    scopes: tuple[str, ...] = Field(..., min_length=1, max_length=20)
    pkce_ref: SecretRef
    issued_at: datetime
    expires_at: datetime
    status: EnrollmentStatus = EnrollmentStatus.PENDING
    result_connection_id: str | None = None


class OAuthStart(BaseModel):
    """Browser-safe enrollment start result."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    enrollment_id: str
    authorization_url: AnyHttpUrl
    expires_at: datetime


class OAuthGrant(BaseModel):
    """Provider grant held briefly between exchange and encrypted custody."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    external_subject: str = Field(..., min_length=1, max_length=500)
    email: str = Field(..., min_length=3, max_length=320)
    display_name: str = Field(..., min_length=1, max_length=500)
    granted_scopes: tuple[str, ...]
    credential_material: bytes = Field(..., min_length=1)


@runtime_checkable
class EnrollmentSessionRepository(Protocol):
    def create(self, session: EnrollmentSession) -> None: ...

    def consume(self, *, state_digest: str, now: datetime) -> EnrollmentSession:
        """Only the atomic claimant receives CONSUMED; in-flight replays refuse."""
        ...

    def finish(
        self,
        *,
        organization_id: str,
        enrollment_id: str,
        status: EnrollmentStatus,
        result_connection_id: str | None,
    ) -> EnrollmentSession: ...


class InMemoryEnrollmentSessionRepository:
    """Atomic reference adapter used by contract and journey tests."""

    def __init__(self) -> None:
        self._by_state: dict[str, EnrollmentSession] = {}
        self._state_by_id: dict[str, str] = {}
        self._lock = RLock()

    def create(self, session: EnrollmentSession) -> None:
        with self._lock:
            if session.state_digest in self._by_state:
                raise EnrollmentError("enrollment state already exists")
            self._by_state[session.state_digest] = session
            self._state_by_id[session.enrollment_id] = session.state_digest

    def consume(self, *, state_digest: str, now: datetime) -> EnrollmentSession:
        with self._lock:
            session = self._by_state.get(state_digest)
            if session is None:
                raise EnrollmentError("enrollment is unavailable")
            if session.status is EnrollmentStatus.CONSUMED:
                raise EnrollmentError("enrollment exchange already claimed")
            if session.status is not EnrollmentStatus.PENDING:
                return session
            if now >= session.expires_at:
                refused = session.model_copy(
                    update={"status": EnrollmentStatus.REFUSED}
                )
                self._by_state[state_digest] = refused
                return refused
            consumed = session.model_copy(update={"status": EnrollmentStatus.CONSUMED})
            self._by_state[state_digest] = consumed
            return consumed

    def finish(
        self,
        *,
        organization_id: str,
        enrollment_id: str,
        status: EnrollmentStatus,
        result_connection_id: str | None,
    ) -> EnrollmentSession:
        with self._lock:
            state_digest = self._state_by_id.get(enrollment_id)
            if state_digest is None:
                raise EnrollmentError("enrollment is unavailable")
            current = self._by_state[state_digest]
            if current.organization_id != organization_id:
                raise EnrollmentError("enrollment is unavailable")
            if current.status not in {
                EnrollmentStatus.CONSUMED,
                EnrollmentStatus.COMPLETED,
                EnrollmentStatus.REFUSED,
            }:
                raise EnrollmentError("enrollment transition is invalid")
            if current.status in {
                EnrollmentStatus.COMPLETED,
                EnrollmentStatus.REFUSED,
            }:
                return current
            updated = current.model_copy(
                update={
                    "status": status,
                    "result_connection_id": result_connection_id,
                }
            )
            self._by_state[state_digest] = updated
            return updated


@runtime_checkable
class OAuthProviderClient(Protocol):
    """Provider adapter; caller receives identity plus opaque credential bytes."""

    def authorization_url(
        self,
        *,
        state: str,
        code_challenge: str,
        scopes: tuple[str, ...],
    ) -> str: ...

    def exchange(
        self,
        *,
        code: str,
        state: str,
        code_verifier: str,
        scopes: tuple[str, ...],
    ) -> OAuthGrant: ...


class OAuthEnrollmentService:
    """Coordinate one web OAuth exchange and deposit credentials into custody."""

    def __init__(
        self,
        *,
        sessions: EnrollmentSessionRepository,
        connections: ConnectionRepository,
        vault: CredentialCustody,
        provider: OAuthProviderClient,
        clock: Callable[[], datetime] | None = None,
        random_token: Callable[[], str] | None = None,
        uuid_factory: Callable[[], uuid.UUID] = uuid.uuid4,
    ) -> None:
        self._sessions = sessions
        self._connections = connections
        self._vault = vault
        self._provider = provider
        self._clock = clock or (lambda: datetime.now(UTC))
        self._random_token = random_token or (lambda: secrets.token_urlsafe(48))
        self._uuid_factory = uuid_factory

    def start(
        self,
        *,
        organization_id: str,
        account_id: str,
        expected_email: str,
        connector_revision: str,
        scopes: tuple[str, ...],
    ) -> OAuthStart:
        if not scopes:
            raise EnrollmentError("OAuth scopes must be explicit")
        now = self._clock()
        state = self._random_token()
        verifier = self._random_token()
        enrollment_id = f"enr_{self._uuid_factory()}"
        pkce_ref = self._vault.put(
            organization_id=organization_id,
            connection_id=enrollment_id,
            provider="google",
            credential_kind="oauth-pkce-verifier",
            version=1,
            material=verifier.encode("ascii"),
        )
        session = EnrollmentSession(
            enrollment_id=enrollment_id,
            state_digest=_digest(state.encode("ascii")),
            organization_id=organization_id,
            account_id=account_id,
            expected_email=expected_email.lower(),
            connector_revision=connector_revision,
            scopes=scopes,
            pkce_ref=pkce_ref,
            issued_at=now,
            expires_at=now + timedelta(minutes=10),
        )
        self._sessions.create(session)
        url = self._provider.authorization_url(
            state=state,
            code_challenge=_pkce_challenge(verifier),
            scopes=scopes,
        )
        return OAuthStart(
            enrollment_id=enrollment_id,
            authorization_url=AnyHttpUrl(url),
            expires_at=session.expires_at,
        )

    def complete(self, *, state: str, code: str) -> ConnectionRecord:
        session = self._sessions.consume(
            state_digest=_digest(state.encode("ascii")), now=self._clock()
        )
        if session.status is EnrollmentStatus.COMPLETED:
            if session.result_connection_id is None:
                raise EnrollmentError("enrollment result is unavailable")
            existing = self._connections.get(
                organization_id=session.organization_id,
                connection_id=session.result_connection_id,
            )
            if existing is None:
                raise EnrollmentError("enrollment result is unavailable")
            return existing
        if session.status is not EnrollmentStatus.CONSUMED:
            raise EnrollmentError("enrollment is expired or refused")

        try:
            grant = self._vault.dispatch(
                organization_id=session.organization_id,
                secret_ref=session.pkce_ref,
                provider_call=lambda verifier: self._provider.exchange(
                    code=code,
                    state=state,
                    code_verifier=verifier.decode("ascii"),
                    scopes=session.scopes,
                ),
            )
        except Exception:
            self._vault.delete(
                organization_id=session.organization_id, secret_ref=session.pkce_ref
            )
            raise
        if grant.email.lower() != session.expected_email:
            self._sessions.finish(
                organization_id=session.organization_id,
                enrollment_id=session.enrollment_id,
                status=EnrollmentStatus.REFUSED,
                result_connection_id=None,
            )
            self._vault.delete(
                organization_id=session.organization_id, secret_ref=session.pkce_ref
            )
            raise EnrollmentError("connected identity does not match signed-in member")
        if not set(session.scopes).issubset(grant.granted_scopes):
            self._sessions.finish(
                organization_id=session.organization_id,
                enrollment_id=session.enrollment_id,
                status=EnrollmentStatus.REFUSED,
                result_connection_id=None,
            )
            self._vault.delete(
                organization_id=session.organization_id, secret_ref=session.pkce_ref
            )
            raise EnrollmentError("provider grant is missing required access")

        connection_id = f"con_{self._uuid_factory()}"
        credential_ref = self._vault.put(
            organization_id=session.organization_id,
            connection_id=connection_id,
            provider="google",
            credential_kind="oauth-credential",
            version=1,
            material=grant.credential_material,
        )
        now = self._clock()
        connection = ConnectionRecord(
            connection_id=connection_id,
            organization_id=session.organization_id,
            account_id=session.account_id,
            provider=Provider.GOOGLE_WORKSPACE,
            connector_revision=session.connector_revision,
            external_subject=grant.external_subject,
            external_display=grant.email,
            granted_scopes=grant.granted_scopes,
            exposed_operations=("google.identity.inspect",),
            secret_ref=credential_ref,
            status=ConnectionStatus.ACTIVE,
            created_at=now,
            updated_at=now,
        )
        try:
            self._connections.create(connection)
            self._sessions.finish(
                organization_id=session.organization_id,
                enrollment_id=session.enrollment_id,
                status=EnrollmentStatus.COMPLETED,
                result_connection_id=connection_id,
            )
        except Exception:
            self._vault.delete(
                organization_id=session.organization_id, secret_ref=credential_ref
            )
            raise EnrollmentError("connection activation failed safely") from None
        finally:
            self._vault.delete(
                organization_id=session.organization_id, secret_ref=session.pkce_ref
            )
        return connection


class GoogleWorkspaceOAuthClient:
    """Google maintained-library adapter for the hosted web-server flow."""

    def __init__(
        self,
        *,
        client_config: dict[str, object],
        redirect_uri: str,
        identity_probe: Callable[[object], tuple[str, str, str]],
    ) -> None:
        self._client_config = client_config
        self._redirect_uri = redirect_uri
        self._identity_probe = identity_probe

    def authorization_url(
        self,
        *,
        state: str,
        code_challenge: str,
        scopes: tuple[str, ...],
    ) -> str:
        flow = self._flow(state=state, code_verifier=None, scopes=scopes)
        url, _returned_state = flow.authorization_url(
            access_type="offline",
            include_granted_scopes="true",
            prompt="consent",
            code_challenge=code_challenge,
            code_challenge_method="S256",
        )
        return str(url)

    def exchange(
        self,
        *,
        code: str,
        state: str,
        code_verifier: str,
        scopes: tuple[str, ...],
    ) -> OAuthGrant:
        try:
            flow = self._flow(state=state, code_verifier=code_verifier, scopes=scopes)
            flow.fetch_token(code=code)
            credentials = flow.credentials
            subject, email, display_name = self._identity_probe(credentials)
            material = json.dumps(
                {
                    "client_id": credentials.client_id,
                    "client_secret": credentials.client_secret,
                    "refresh_token": credentials.refresh_token,
                    "scopes": list(credentials.scopes or scopes),
                    "token": credentials.token,
                    "token_uri": credentials.token_uri,
                },
                sort_keys=True,
                separators=(",", ":"),
            ).encode("utf-8")
            return OAuthGrant(
                external_subject=subject,
                email=email,
                display_name=display_name,
                granted_scopes=tuple(credentials.scopes or scopes),
                credential_material=material,
            )
        except Exception:
            raise EnrollmentError("Google authorization failed safely") from None

    def _flow(
        self,
        *,
        state: str,
        code_verifier: str | None,
        scopes: tuple[str, ...],
    ) -> Flow:
        flow = Flow.from_client_config(
            self._client_config,
            scopes=scopes,
            state=state,
            code_verifier=code_verifier,
            autogenerate_code_verifier=False,
        )
        flow.redirect_uri = self._redirect_uri
        return flow


def _digest(value: bytes) -> str:
    return "sha256:" + hashlib.sha256(value).hexdigest()


def _pkce_challenge(verifier: str) -> str:
    digest = hashlib.sha256(verifier.encode("ascii")).digest()
    return base64.urlsafe_b64encode(digest).rstrip(b"=").decode("ascii")
```

## `app/enrollment/schema.py`

sha256 `a2b24224effc22ad4786c4bceaaa1daa1eb6e54c26cc30c99d155333fe4515b3` · 19 lines

```python
"""Durable one-time OAuth enrollment-session schema."""

from sqlalchemy import JSON, Column, DateTime, String, Table

from app.connections.schema import metadata

enrollment_sessions = Table(
    "enrollment_sessions",
    metadata,
    Column("enrollment_id", String(220), primary_key=True),
    Column("state_digest", String(80), nullable=False, unique=True),
    Column("organization_id", String(200), nullable=False),
    Column("account_id", String(200), nullable=False),
    Column("status", String(50), nullable=False),
    Column("expires_at", DateTime(timezone=True), nullable=False),
    Column("document", JSON, nullable=False),
)

__all__ = ["enrollment_sessions"]
```

## `app/broker/schema.py`

sha256 `fed457261d40711a7a2e4374b40f53a1464031d3fda2c701c91a5df64f3eebdc` · 29 lines

```python
"""Browser-approval schema on the shared application metadata."""

from sqlalchemy import JSON, Column, DateTime, String, Table, UniqueConstraint

from app.connections.schema import metadata

approvals = Table(
    "browser_approvals",
    metadata,
    Column("approval_id", String(200), primary_key=True),
    Column("organization_id", String(200), nullable=False),
    Column("account_id", String(200), nullable=False),
    Column("connection_id", String(220), nullable=False),
    Column("operation_id", String(220), nullable=False),
    Column("idempotency_key", String(220), nullable=False),
    Column("request_digest", String(80), nullable=False),
    Column("status", String(50), nullable=False),
    Column("expires_at", DateTime(timezone=True), nullable=False),
    Column("document", JSON, nullable=False),
    UniqueConstraint(
        "organization_id",
        "connection_id",
        "operation_id",
        "idempotency_key",
        name="uq_browser_approval_idempotency",
    ),
)

__all__ = ["approvals"]
```

## `app/broker/kernel_schema.py`

sha256 `fa3bf12907035d5c05e0329f3772d42a27e2dab9fc67339965832c335bfe8ea5` · 168 lines

```python
"""Durable ZeoCore kernel journal tables for the hosted broker."""

from sqlalchemy import (
    JSON,
    Column,
    DateTime,
    Index,
    Integer,
    String,
    Table,
    UniqueConstraint,
)

from app.connections.schema import metadata

kernel_connections = Table(
    "broker_connections",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("connection_id", String(220), primary_key=True),
    Column("document", JSON, nullable=False),
)

connector_revisions = Table(
    "broker_connector_revisions",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("revision_id", String(220), primary_key=True),
    Column("document", JSON, nullable=False),
)

executions = Table(
    "broker_executions",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("execution_id", String(220), primary_key=True),
    Column("connection_id", String(220), nullable=False),
    Column("connector_revision", String(220), nullable=False),
    Column("operation_id", String(220), nullable=False),
    Column("idempotency_key", String(220), nullable=False),
    Column("state", String(50), nullable=False),
    Column("document", JSON, nullable=False),
    UniqueConstraint(
        "organization_id",
        "connection_id",
        "connector_revision",
        "operation_id",
        "idempotency_key",
        name="uq_broker_execution_idempotency",
    ),
)

execution_history = Table(
    "broker_execution_history",
    metadata,
    Column("sequence", Integer, primary_key=True, autoincrement=True),
    Column("organization_id", String(200), nullable=False),
    Column("execution_id", String(220), nullable=False),
    Column("state", String(50), nullable=False),
    Column("recorded_at", DateTime(timezone=True), nullable=False),
    Column("document", JSON, nullable=False),
)

execution_receipts = Table(
    "broker_execution_receipts",
    metadata,
    Column("sequence", Integer, primary_key=True, autoincrement=True),
    Column("organization_id", String(200), nullable=False),
    Column("execution_id", String(220), nullable=False),
    Column("recorded_at", DateTime(timezone=True), nullable=False),
    Column("final_state", String(50), nullable=False),
    Column("document", JSON, nullable=False),
    UniqueConstraint(
        "organization_id",
        "execution_id",
        "recorded_at",
        name="uq_broker_receipt_timestamp",
    ),
)

evidence_references = Table(
    "broker_evidence_references",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("evidence_ref", String(220), primary_key=True),
    Column("execution_id", String(220), nullable=False),
)

confirmation_evidence = Table(
    "broker_confirmation_evidence",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("evidence_ref", String(220), primary_key=True),
    Column("execution_id", String(220), nullable=False),
    Column("observed_at", DateTime(timezone=True), nullable=False),
    Column("confirmation_digest", String(64), nullable=False),
)

authorization_nonces = Table(
    "broker_authorization_nonces",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("nonce", String(500), primary_key=True),
    Column("recorded_at", DateTime(timezone=True), nullable=False),
)

observations = Table(
    "broker_observations",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("observation_id", String(220), primary_key=True),
    Column("connection_id", String(220), nullable=False),
    Column("connector_revision", String(220), nullable=False),
    Column("operation_id", String(220), nullable=False),
    Column("idempotency_key", String(220), nullable=False),
    Column("request_digest", String(80), nullable=False),
    Column("state", String(50), nullable=False),
    Column("document", JSON, nullable=False),
    UniqueConstraint(
        "organization_id",
        "connection_id",
        "connector_revision",
        "operation_id",
        "idempotency_key",
        name="uq_broker_observation_idempotency",
    ),
)

observation_receipts = Table(
    "broker_observation_receipts",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("observation_id", String(220), primary_key=True),
    Column("document", JSON, nullable=False),
)

Index(
    "ix_broker_execution_history_lookup",
    execution_history.c.organization_id,
    execution_history.c.execution_id,
    execution_history.c.sequence,
)
Index(
    "ix_broker_execution_receipts_lookup",
    execution_receipts.c.organization_id,
    execution_receipts.c.execution_id,
    execution_receipts.c.sequence,
)
Index(
    "ix_broker_evidence_execution_lookup",
    evidence_references.c.organization_id,
    evidence_references.c.execution_id,
)

BROKER_TABLES = (
    kernel_connections,
    connector_revisions,
    executions,
    execution_history,
    execution_receipts,
    evidence_references,
    confirmation_evidence,
    authorization_nonces,
    observations,
    observation_receipts,
)

__all__ = ["BROKER_TABLES"]
```

## `app/connections/schema.py`

sha256 `08217412dd0da4803dc4e8e3a687512c7028289104432247e54cb81e5e921173` · 22 lines

```python
"""SQL schema shared by PostgreSQL production and transactional tests."""

from sqlalchemy import JSON, Column, DateTime, MetaData, String, Table, Text

metadata = MetaData()

connections = Table(
    "connections",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("connection_id", String(220), primary_key=True),
    Column("account_id", String(200), nullable=False),
    Column("provider", String(100), nullable=False),
    Column("status", String(50), nullable=False),
    Column("external_subject", String(500), nullable=False),
    Column("external_display", String(500), nullable=False),
    Column("secret_ref", Text, nullable=False),
    Column("document", JSON, nullable=False),
    Column("created_at", DateTime(timezone=True), nullable=False),
    Column("updated_at", DateTime(timezone=True), nullable=False),
    Column("revoked_at", DateTime(timezone=True)),
)
```

## `app/custody/repository.py`

sha256 `44c1d7f93574ba8e2ea6885cd3d5209920219749736dc10fa4c049700d6f1f65` · 110 lines

```python
"""Tenant-scoped SQL storage for encrypted credential envelopes."""

from __future__ import annotations

from datetime import datetime

from sqlalchemy import Connection, Engine, and_, delete, insert, or_, select, text
from sqlalchemy.exc import IntegrityError

from app.custody.envelope import (
    CredentialEnvelope,
    CustodyError,
    EnvelopeReference,
)
from app.custody.schema import credential_envelopes


class SqlCredentialEnvelopeRepository:
    """Store envelope metadata and ciphertext; plaintext has no column."""

    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    def put_envelope(self, envelope: CredentialEnvelope) -> None:
        values: dict[str, object] = {
            **envelope.model_dump(mode="json", exclude={"created_at"}),
            "created_at": envelope.created_at,
            "document": envelope.model_dump(mode="json"),
        }
        try:
            with self._engine.begin() as transaction:
                _bind_tenant(transaction, envelope.organization_id)
                transaction.execute(insert(credential_envelopes).values(values))
        except IntegrityError:
            raise CustodyError("credential reference already exists") from None

    def get_envelope(
        self, *, organization_id: str, secret_ref: str
    ) -> CredentialEnvelope | None:
        statement = select(credential_envelopes.c.document).where(
            and_(
                credential_envelopes.c.organization_id == organization_id,
                credential_envelopes.c.secret_ref == secret_ref,
            )
        )
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, organization_id)
            document = transaction.execute(statement).scalar_one_or_none()
        return (
            CredentialEnvelope.model_validate(document)
            if document is not None
            else None
        )

    def delete_envelope(self, *, organization_id: str, secret_ref: str) -> None:
        statement = delete(credential_envelopes).where(
            and_(
                credential_envelopes.c.organization_id == organization_id,
                credential_envelopes.c.secret_ref == secret_ref,
            )
        )
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, organization_id)
            transaction.execute(statement)

    def list_references(
        self,
        *,
        organization_id: str,
        connection_id: str,
        after: tuple[datetime, str] | None,
        limit: int,
    ) -> tuple[EnvelopeReference, ...]:
        table = credential_envelopes.c
        statement = (
            select(
                table.secret_ref, table.credential_kind, table.version, table.created_at
            )
            .where(
                table.organization_id == organization_id,
                table.connection_id == connection_id,
            )
            .order_by(table.created_at, table.secret_ref)
            .limit(limit)
        )
        if after is not None:
            created_at, secret_ref = after
            # Keyset position, spelled out so every dialect orders it alike.
            statement = statement.where(
                or_(
                    table.created_at > created_at,
                    and_(table.created_at == created_at, table.secret_ref > secret_ref),
                )
            )
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, organization_id)
            rows = transaction.execute(statement).mappings().all()
        return tuple(EnvelopeReference.model_validate(dict(row)) for row in rows)


def _bind_tenant(transaction: Connection, organization_id: str) -> None:
    if transaction.dialect.name != "postgresql":
        return
    transaction.execute(
        text("select set_config('zeoconnect.organization_id', :value, true)"),
        {"value": organization_id},
    )


__all__ = ["SqlCredentialEnvelopeRepository"]
```

## `app/identity/browser_store.py`

sha256 `3bc4584bdc9b9c967a78828d7f82583fac442a803bfee7df45907d9d952ccba9` · 352 lines

```python
"""Digest-only browser flow/session persistence with atomic exchange claims."""

from __future__ import annotations

import hashlib
from collections.abc import Iterator
from contextlib import contextmanager
from datetime import datetime, timedelta
from uuid import UUID

from pydantic import BaseModel, ConfigDict, SecretStr
from sqlalchemy import (
    Column,
    Connection,
    DateTime,
    Engine,
    String,
    Table,
    Uuid,
    func,
    insert,
    select,
    text,
    update,
)
from sqlalchemy.exc import IntegrityError

from app.connections.schema import metadata
from app.identity.browser_auth import HumanTokens, pkce_challenge
from app.identity.human import VerifiedHuman

flows = Table(
    "human_login_flows",
    metadata,
    Column("flow_id", Uuid(as_uuid=False), primary_key=True),
    Column("browser_digest", String(64), nullable=False),
    Column("verifier_digest", String(64), nullable=False),
    Column("issuer", String(300), nullable=False),
    Column("status", String(20), nullable=False),
    Column("expires_at", DateTime(timezone=True), nullable=False),
)
sessions = Table(
    "human_browser_sessions",
    metadata,
    Column("session_digest", String(64), primary_key=True),
    Column("browser_digest", String(64)),
    Column("issuer", String(300), nullable=False),
    Column("subject", Uuid(as_uuid=False), nullable=False),
    Column("access_digest", String(64), nullable=False),
    Column("refresh_digest", String(64), nullable=False),
    Column("status", String(20), nullable=False),
    Column("expires_at", DateTime(timezone=True), nullable=False),
)


class BrowserStateError(RuntimeError):
    """A bounded browser flow cannot continue; never contains credential values."""


def digest(secret: SecretStr) -> str:
    return hashlib.sha256(secret.get_secret_value().encode("utf-8")).hexdigest()


class SessionIdentity(BaseModel):
    model_config = ConfigDict(frozen=True, extra="forbid")
    issuer: str
    subject: UUID

    def verify(self, human: VerifiedHuman) -> None:
        if self.issuer != human.issuer or self.subject != human.subject:
            raise BrowserStateError("verified user differs from browser session")

    def as_human(self) -> VerifiedHuman:
        return VerifiedHuman(
            issuer=self.issuer, subject=self.subject, display_label="Zeo member"
        )


class SqlBrowserStore:
    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    @contextmanager
    def _transaction(
        self, *, browser: str = "", session: str = "", serialize_browser: bool = False
    ) -> Iterator[Connection]:
        with self._engine.begin() as transaction:
            if self._engine.dialect.name == "postgresql":
                transaction.execute(
                    text(
                        "select set_config('zeoconnect.browser_digest', "
                        ":browser, true), "
                        "set_config('zeoconnect.session_digest', :session, true)"
                    ),
                    {"browser": browser, "session": session},
                )
                if serialize_browser:
                    transaction.execute(
                        text(
                            "select pg_advisory_xact_lock("
                            "hashtextextended(:browser, 0))"
                        ),
                        {"browser": browser},
                    )
            elif self._engine.dialect.name == "sqlite" and serialize_browser:
                transaction.exec_driver_sql("BEGIN IMMEDIATE")
            yield transaction

    def start(
        self,
        *,
        flow_id: UUID,
        browser: SecretStr,
        verifier: SecretStr,
        issuer: str,
        now: datetime,
    ) -> None:
        _clock(now)
        pkce_challenge(verifier)
        browser_hash = digest(browser)
        try:
            with self._transaction(
                browser=browser_hash, serialize_browser=True
            ) as transaction:
                count = transaction.scalar(
                    select(func.count())
                    .select_from(flows)
                    .where(
                        flows.c.browser_digest == browser_hash,
                        flows.c.status.in_(("pending", "consumed")),
                        flows.c.expires_at > now,
                    )
                )
                if count is None or count >= 4:
                    raise BrowserStateError(
                        "finish or cancel an existing sign-in first"
                    )
                transaction.execute(
                    insert(flows).values(
                        flow_id=str(flow_id),
                        browser_digest=browser_hash,
                        verifier_digest=digest(verifier),
                        issuer=issuer,
                        status="pending",
                        expires_at=now + timedelta(minutes=10),
                    )
                )
        except IntegrityError:
            raise BrowserStateError("this sign-in has already started") from None

    def claim(
        self,
        *,
        flow_id: UUID,
        browser: SecretStr,
        verifier: SecretStr,
        issuer: str,
        now: datetime,
    ) -> None:
        _clock(now)
        with self._transaction(browser=digest(browser)) as transaction:
            result = transaction.execute(
                update(flows)
                .where(
                    flows.c.flow_id == str(flow_id),
                    flows.c.browser_digest == digest(browser),
                    flows.c.verifier_digest == digest(verifier),
                    flows.c.issuer == issuer,
                    flows.c.status == "pending",
                    flows.c.expires_at > now,
                )
                .values(status="consumed")
            )
            if result.rowcount != 1:
                raise BrowserStateError("sign-in is expired or already claimed")

    def finish(
        self,
        *,
        flow_id: UUID,
        browser: SecretStr,
        session: SecretStr,
        tokens: HumanTokens,
        now: datetime,
    ) -> None:
        _clock(now)
        with self._transaction(
            browser=digest(browser), session=digest(session), serialize_browser=True
        ) as transaction:
            claimed = transaction.execute(
                update(flows)
                .where(
                    flows.c.flow_id == str(flow_id),
                    flows.c.browser_digest == digest(browser),
                    flows.c.issuer == tokens.human.issuer,
                    flows.c.status == "consumed",
                    flows.c.expires_at > now,
                )
                .values(status="completed")
            )
            if claimed.rowcount != 1:
                raise BrowserStateError("sign-in completion is unavailable")
            transaction.execute(
                insert(sessions).values(
                    session_digest=digest(session),
                    browser_digest=digest(browser),
                    issuer=tokens.human.issuer,
                    subject=str(tokens.human.subject),
                    access_digest=digest(tokens.access_token),
                    refresh_digest=digest(tokens.refresh_token),
                    status="active",
                    expires_at=now + timedelta(hours=24),
                )
            )

    def abandon(self, *, flow_id: UUID, browser: SecretStr, uncertain: bool) -> None:
        with self._transaction(browser=digest(browser)) as transaction:
            transaction.execute(
                update(flows)
                .where(
                    flows.c.flow_id == str(flow_id),
                    flows.c.browser_digest == digest(browser),
                    flows.c.status == ("consumed" if uncertain else "pending"),
                )
                .values(status="uncertain" if uncertain else "refused")
            )

    def cancel_pending(self, *, browser: SecretStr) -> None:
        with self._transaction(
            browser=digest(browser), serialize_browser=True
        ) as transaction:
            transaction.execute(
                update(flows)
                .where(
                    flows.c.browser_digest == digest(browser),
                    flows.c.status.in_(("pending", "consumed")),
                )
                .values(status="refused")
            )

    def identity(
        self, *, session: SecretStr, access: SecretStr, now: datetime
    ) -> SessionIdentity:
        _clock(now)
        with self._transaction(session=digest(session)) as transaction:
            row = (
                transaction.execute(
                    select(sessions.c.issuer, sessions.c.subject).where(
                        sessions.c.session_digest == digest(session),
                        sessions.c.access_digest == digest(access),
                        sessions.c.status == "active",
                        sessions.c.expires_at > now,
                    )
                )
                .mappings()
                .one_or_none()
            )
        if row is None:
            raise BrowserStateError("browser sign-in is unavailable")
        return SessionIdentity.model_validate(dict(row))

    def claim_refresh(
        self, *, session: SecretStr, refresh: SecretStr, now: datetime
    ) -> SessionIdentity:
        _clock(now)
        with self._transaction(session=digest(session)) as transaction:
            row = (
                transaction.execute(
                    update(sessions)
                    .where(
                        sessions.c.session_digest == digest(session),
                        sessions.c.refresh_digest == digest(refresh),
                        sessions.c.status == "active",
                        sessions.c.expires_at > now,
                    )
                    .values(status="refreshing")
                    .returning(sessions.c.issuer, sessions.c.subject)
                )
                .mappings()
                .one_or_none()
            )
        if row is None:
            raise BrowserStateError("session refresh is unavailable or already claimed")
        return SessionIdentity.model_validate(dict(row))

    def finish_refresh(
        self,
        *,
        session: SecretStr,
        previous_refresh: SecretStr,
        tokens: HumanTokens,
        now: datetime,
    ) -> None:
        _clock(now)
        with self._transaction(session=digest(session)) as transaction:
            result = transaction.execute(
                update(sessions)
                .where(
                    sessions.c.session_digest == digest(session),
                    sessions.c.refresh_digest == digest(previous_refresh),
                    sessions.c.issuer == tokens.human.issuer,
                    sessions.c.subject == str(tokens.human.subject),
                    sessions.c.status == "refreshing",
                    sessions.c.expires_at > now,
                )
                .values(
                    access_digest=digest(tokens.access_token),
                    refresh_digest=digest(tokens.refresh_token),
                    status="active",
                )
            )
            if result.rowcount != 1:
                raise BrowserStateError("session changed while refresh was in progress")

    def uncertain_refresh(self, *, session: SecretStr, refresh: SecretStr) -> None:
        with self._transaction(session=digest(session)) as transaction:
            transaction.execute(
                update(sessions)
                .where(
                    sessions.c.session_digest == digest(session),
                    sessions.c.refresh_digest == digest(refresh),
                    sessions.c.status == "refreshing",
                )
                .values(status="uncertain")
            )

    def revoke(self, *, session: SecretStr, browser: SecretStr | None = None) -> None:
        browser_hash = digest(browser) if browser is not None else ""
        with self._transaction(
            session=digest(session),
            browser=browser_hash,
            serialize_browser=browser is not None,
        ) as transaction:
            predicate = sessions.c.session_digest == digest(session)
            if browser is not None:
                predicate = predicate | (sessions.c.browser_digest == browser_hash)
                transaction.execute(
                    update(flows)
                    .where(
                        flows.c.browser_digest == browser_hash,
                        flows.c.status.in_(("pending", "consumed")),
                    )
                    .values(status="refused")
                )
            transaction.execute(
                update(sessions).where(predicate).values(status="revoked")
            )


def _clock(now: datetime) -> None:
    if now.tzinfo is None or now.utcoffset() is None:
        raise ValueError("browser persistence requires an aware clock")
```

## `app/identity/memberships.py`

sha256 `0a206cfcfebf693bcf76f2ca14216f3d6353eabca194cf504042ac9dce47d602` · 108 lines

```python
"""Read product membership by verified issuer/subject, never by email.

Membership supplies access to ZEOconnect only. It is not Runtime policy or an
individual operation authorization. Provisioning belongs to the accepted
administrative/entitlement source, not this read-only Web repository.
"""

from datetime import datetime
from typing import Literal
from uuid import UUID

from pydantic import AwareDatetime, BaseModel, ConfigDict, Field
from sqlalchemy import (
    JSON,
    Column,
    DateTime,
    Engine,
    String,
    Table,
    Uuid,
    and_,
    or_,
    select,
    text,
)

from app.connections.schema import metadata
from app.identity.human import VerifiedHuman

memberships = Table(
    "organization_memberships",
    metadata,
    Column("issuer", String(300), primary_key=True),
    Column("subject", Uuid(as_uuid=False), primary_key=True),
    Column("organization_id", String(200), primary_key=True),
    Column("status", String(20), nullable=False),
    Column("expires_at", DateTime(timezone=True)),
    Column("document", JSON, nullable=False),
)


class OrganizationMembership(BaseModel):
    model_config = ConfigDict(frozen=True, extra="forbid")
    issuer: str = Field(min_length=1, max_length=300)
    subject: UUID
    organization_id: str = Field(min_length=1, max_length=200)
    organization_name: str = Field(min_length=1, max_length=200)
    account_id: str = Field(min_length=1, max_length=200)
    role: Literal["owner", "member"]
    status: Literal["active", "revoked"]
    revision: int = Field(ge=1)
    expires_at: AwareDatetime | None = None


class SqlMembershipRepository:
    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    def list_for_human(
        self,
        human: VerifiedHuman,
        *,
        now: datetime,
        after: str | None = None,
        limit: int = 25,
    ) -> tuple[OrganizationMembership, ...]:
        if not 1 <= limit <= 100 or (after is not None and not 1 <= len(after) <= 200):
            raise ValueError("invalid membership pagination")
        if now.tzinfo is None or now.utcoffset() is None:
            raise ValueError("membership inspection requires an aware clock")
        conditions = [
            memberships.c.issuer == human.issuer,
            memberships.c.subject == str(human.subject),
            memberships.c.status == "active",
            or_(memberships.c.expires_at.is_(None), memberships.c.expires_at > now),
        ]
        if after is not None:
            conditions.append(memberships.c.organization_id > after)
        statement = (
            select(memberships)
            .where(and_(*conditions))
            .order_by(memberships.c.organization_id)
            .limit(limit)
        )
        with self._engine.begin() as transaction:
            if self._engine.dialect.name == "postgresql":
                transaction.execute(
                    text(
                        "select set_config('zeoconnect.identity_issuer', "
                        ":issuer, true), "
                        "set_config('zeoconnect.identity_subject', :subject, true)"
                    ),
                    {"issuer": human.issuer, "subject": str(human.subject)},
                )
            rows = transaction.execute(statement).mappings().all()
        result = []
        for row in rows:
            member = OrganizationMembership.model_validate(row["document"])
            if (
                member.issuer != human.issuer
                or member.subject != human.subject
                or member.organization_id != row["organization_id"]
                or member.status != "active"
                or (member.expires_at is not None and now >= member.expires_at)
            ):
                raise ValueError("membership record binding mismatch")
            result.append(member)
        return tuple(result)
```


# C. Every earlier migration (the table, role and policy history this one completes)

## `supabase/migrations/20260905170000_zeoconnect_foundation.sql`

sha256 `0e7978f92981466e8fcc5bd67185bb61a5edb529bca136fe6c1dbd8cabd65edd` · 102 lines

```sql
create extension if not exists supabase_vault with schema vault;

create table public.connections (
  organization_id text not null,
  connection_id text not null,
  account_id text not null,
  provider text not null,
  status text not null,
  external_subject text not null,
  external_display text not null,
  secret_ref text not null,
  document jsonb not null,
  created_at timestamptz not null,
  updated_at timestamptz not null,
  revoked_at timestamptz,
  primary key (organization_id, connection_id)
);

create table public.credential_refs (
  organization_id text not null,
  secret_ref text not null,
  connection_id text not null,
  provider text not null,
  credential_kind text not null,
  version integer not null check (version > 0),
  vault_secret_id uuid not null unique,
  created_at timestamptz not null,
  primary key (organization_id, secret_ref)
);

create table public.enrollment_sessions (
  enrollment_id text primary key,
  state_digest text not null unique,
  organization_id text not null,
  account_id text not null,
  status text not null,
  expires_at timestamptz not null,
  document jsonb not null
);

create table public.device_pairings (
  device_code_sha256 text primary key,
  pairing_id text not null unique,
  user_code_sha256 text not null unique,
  status text not null,
  expires_at timestamptz not null,
  document jsonb not null
);

create table public.device_grants (
  access_token_sha256 text primary key,
  refresh_token_sha256 text not null unique,
  device_id text not null unique,
  organization_id text not null,
  account_id text not null,
  access_expires_at timestamptz not null,
  refresh_expires_at timestamptz not null,
  revoked_at timestamptz,
  document jsonb not null
);

create table public.browser_approvals (
  approval_id text primary key,
  organization_id text not null,
  account_id text not null,
  connection_id text not null,
  operation_id text not null,
  idempotency_key text not null,
  request_digest text not null,
  status text not null,
  expires_at timestamptz not null,
  document jsonb not null,
  constraint uq_browser_approval_idempotency unique
    (organization_id, connection_id, operation_id, idempotency_key)
);

create table public.observation_artifacts (
  artifact_id text primary key,
  organization_id text not null,
  connection_id text not null,
  expires_at timestamptz not null,
  content bytea not null,
  document jsonb not null
);

alter table public.connections enable row level security;
alter table public.credential_refs enable row level security;
alter table public.enrollment_sessions enable row level security;
alter table public.device_pairings enable row level security;
alter table public.device_grants enable row level security;
alter table public.browser_approvals enable row level security;
alter table public.observation_artifacts enable row level security;

revoke all on table public.connections from anon, authenticated;
revoke all on table public.credential_refs from anon, authenticated;
revoke all on table public.enrollment_sessions from anon, authenticated;
revoke all on table public.device_pairings from anon, authenticated;
revoke all on table public.device_grants from anon, authenticated;
revoke all on table public.browser_approvals from anon, authenticated;
revoke all on table public.observation_artifacts from anon, authenticated;
revoke all on table vault.secrets from anon, authenticated;
revoke all on table vault.decrypted_secrets from anon, authenticated;
```

## `supabase/migrations/20260905190000_broker_execution_store.sql`

sha256 `79ebc6e67ff42bfb9d63eb14345a60b77d5c11e1f34218ac1c711793159bd3ff` · 121 lines

```sql
create table public.broker_connections (
  organization_id text not null,
  connection_id text not null,
  document jsonb not null,
  primary key (organization_id, connection_id)
);

create table public.broker_connector_revisions (
  organization_id text not null,
  revision_id text not null,
  document jsonb not null,
  primary key (organization_id, revision_id)
);

create table public.broker_executions (
  organization_id text not null,
  execution_id text not null,
  connection_id text not null,
  connector_revision text not null,
  operation_id text not null,
  idempotency_key text not null,
  state text not null,
  document jsonb not null,
  primary key (organization_id, execution_id),
  constraint uq_broker_execution_idempotency unique
    (organization_id, connection_id, connector_revision, operation_id, idempotency_key)
);

create table public.broker_execution_history (
  sequence bigint generated always as identity primary key,
  organization_id text not null,
  execution_id text not null,
  state text not null,
  recorded_at timestamptz not null,
  document jsonb not null
);

create table public.broker_execution_receipts (
  sequence bigint generated always as identity primary key,
  organization_id text not null,
  execution_id text not null,
  recorded_at timestamptz not null,
  final_state text not null,
  document jsonb not null,
  constraint uq_broker_receipt_timestamp unique
    (organization_id, execution_id, recorded_at)
);

create table public.broker_evidence_references (
  organization_id text not null,
  evidence_ref text not null,
  execution_id text not null,
  primary key (organization_id, evidence_ref)
);

create table public.broker_confirmation_evidence (
  organization_id text not null,
  evidence_ref text not null,
  execution_id text not null,
  observed_at timestamptz not null,
  confirmation_digest text not null check (confirmation_digest ~ '^[0-9a-f]{64}$'),
  primary key (organization_id, evidence_ref)
);

create table public.broker_authorization_nonces (
  organization_id text not null,
  nonce text not null,
  recorded_at timestamptz not null,
  primary key (organization_id, nonce)
);

create table public.broker_observations (
  organization_id text not null,
  observation_id text not null,
  connection_id text not null,
  connector_revision text not null,
  operation_id text not null,
  idempotency_key text not null,
  request_digest text not null check (request_digest ~ '^sha256:[0-9a-f]{64}$'),
  state text not null,
  document jsonb not null,
  primary key (organization_id, observation_id),
  constraint uq_broker_observation_idempotency unique
    (organization_id, connection_id, connector_revision, operation_id, idempotency_key)
);

create table public.broker_observation_receipts (
  organization_id text not null,
  observation_id text not null,
  document jsonb not null,
  primary key (organization_id, observation_id)
);

create index ix_broker_execution_history_lookup
  on public.broker_execution_history (organization_id, execution_id, sequence);
create index ix_broker_execution_receipts_lookup
  on public.broker_execution_receipts (organization_id, execution_id, sequence);
create index ix_broker_evidence_execution_lookup
  on public.broker_evidence_references (organization_id, execution_id);

alter table public.broker_connections enable row level security;
alter table public.broker_connector_revisions enable row level security;
alter table public.broker_executions enable row level security;
alter table public.broker_execution_history enable row level security;
alter table public.broker_execution_receipts enable row level security;
alter table public.broker_evidence_references enable row level security;
alter table public.broker_confirmation_evidence enable row level security;
alter table public.broker_authorization_nonces enable row level security;
alter table public.broker_observations enable row level security;
alter table public.broker_observation_receipts enable row level security;

revoke all on table public.broker_connections from anon, authenticated;
revoke all on table public.broker_connector_revisions from anon, authenticated;
revoke all on table public.broker_executions from anon, authenticated;
revoke all on table public.broker_execution_history from anon, authenticated;
revoke all on table public.broker_execution_receipts from anon, authenticated;
revoke all on table public.broker_evidence_references from anon, authenticated;
revoke all on table public.broker_confirmation_evidence from anon, authenticated;
revoke all on table public.broker_authorization_nonces from anon, authenticated;
revoke all on table public.broker_observations from anon, authenticated;
revoke all on table public.broker_observation_receipts from anon, authenticated;
```

## `supabase/migrations/20260906010000_envelope_custody_roles.sql`

sha256 `aa34611adf9eb00c5b3e5cf47ac65e7f85125709e891258a1856504bb0c35016` · 290 lines

```sql
create extension if not exists pgcrypto with schema extensions;

do $$
begin
  if not exists (select 1 from pg_catalog.pg_roles where rolname = 'zeoconnect_web') then
    create role zeoconnect_web nologin noinherit nosuperuser nocreatedb nocreaterole;
  end if;
  if not exists (select 1 from pg_catalog.pg_roles where rolname = 'zeoconnect_broker') then
    create role zeoconnect_broker nologin noinherit nosuperuser nocreatedb nocreaterole;
  end if;
  if not exists (select 1 from pg_catalog.pg_roles where rolname = 'zeoconnect_migrator') then
    create role zeoconnect_migrator nologin noinherit nosuperuser nocreatedb nocreaterole;
  end if;
  if not exists (select 1 from pg_catalog.pg_roles where rolname = 'zeoconnect_custody_owner') then
    create role zeoconnect_custody_owner nologin noinherit nosuperuser nocreatedb nocreaterole;
  end if;
end
$$;

-- Supabase's migration identity is intentionally the only standing member of
-- the non-login owner role; runtime roles never receive this membership.
grant zeoconnect_custody_owner to postgres;
grant zeoconnect_migrator to postgres;

create schema if not exists private;
alter schema private owner to zeoconnect_custody_owner;
revoke all on schema private from public, anon, authenticated, service_role;

create table public.credential_envelopes (
  organization_id text not null,
  secret_ref text not null,
  connection_id text not null,
  provider text not null,
  credential_kind text not null,
  version integer not null check (version > 0),
  ciphertext_b64 text not null,
  nonce_b64 text not null,
  wrapped_dek_b64 text not null,
  kms_key_version text not null check (kms_key_version = 'supabase-vault-dek-v1'),
  associated_data_sha256 text not null check (
    associated_data_sha256 ~ '^sha256:[0-9a-f]{64}$'
  ),
  created_at timestamptz not null,
  document jsonb not null,
  primary key (organization_id, secret_ref)
);

alter table public.credential_envelopes enable row level security;
revoke all on table public.credential_envelopes
  from public, anon, authenticated, service_role, zeoconnect_web;
grant select, insert, update, delete on table public.credential_envelopes
  to zeoconnect_broker;

create policy credential_envelopes_broker_tenant
  on public.credential_envelopes
  for all
  to zeoconnect_broker
  using (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  )
  with check (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  );

create table private.custody_dek_refs (
  dek_ref uuid primary key,
  vault_secret_id uuid not null unique,
  organization_id text not null,
  connection_id text not null,
  provider text not null,
  credential_kind text not null,
  credential_version integer not null check (credential_version > 0),
  custody_schema integer not null check (custody_schema = 1),
  associated_data_sha256 text not null check (
    associated_data_sha256 ~ '^[0-9a-f]{64}$'
  ),
  created_at timestamptz not null default pg_catalog.now(),
  revoked_at timestamptz
);

create table private.custody_access_events (
  sequence bigint generated always as identity primary key,
  dek_ref uuid not null,
  organization_id text not null,
  action text not null check (action in ('store', 'unwrap', 'revoke')),
  associated_data_sha256 text not null check (
    associated_data_sha256 ~ '^[0-9a-f]{64}$'
  ),
  occurred_at timestamptz not null default pg_catalog.now()
);

alter table private.custody_dek_refs enable row level security;
alter table private.custody_access_events enable row level security;
alter table private.custody_dek_refs owner to zeoconnect_custody_owner;
alter table private.custody_access_events owner to zeoconnect_custody_owner;
revoke all on table private.custody_dek_refs
  from public, anon, authenticated, service_role, zeoconnect_web, zeoconnect_broker;
revoke all on table private.custody_access_events
  from public, anon, authenticated, service_role, zeoconnect_web, zeoconnect_broker;

grant usage on schema vault to zeoconnect_custody_owner;
grant usage on schema extensions to zeoconnect_custody_owner;
grant execute on function extensions.digest(bytea, text)
  to zeoconnect_custody_owner;
grant execute on function extensions.gen_random_uuid()
  to zeoconnect_custody_owner;
grant select on table vault.decrypted_secrets to zeoconnect_custody_owner;
grant select, delete on table vault.secrets to zeoconnect_custody_owner;
grant execute on function vault.create_secret(text, text, text, uuid)
  to zeoconnect_custody_owner;
grant execute on function vault._crypto_aead_det_decrypt(
  bytea, bytea, bigint, bytea, bytea
) to zeoconnect_custody_owner;

create or replace function private.zeoconnect_store_dek(
  p_dek bytea,
  p_binding bytea
) returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_binding jsonb;
  v_digest text;
  v_ref uuid;
  v_vault_id uuid;
begin
  if pg_catalog.octet_length(p_dek) <> 32 then
    raise exception using message = 'invalid custody key';
  end if;
  v_binding := pg_catalog.convert_from(p_binding, 'UTF8')::pg_catalog.jsonb;
  if coalesce(v_binding->>'organization_id', '') = ''
     or coalesce(v_binding->>'connection_id', '') = ''
     or coalesce(v_binding->>'provider', '') = ''
     or coalesce(v_binding->>'credential_kind', '') = ''
     or coalesce(v_binding->>'version', '') !~ '^[1-9][0-9]*$'
     or v_binding->>'custody_schema' <> '1' then
    raise exception using message = 'invalid custody binding';
  end if;
  v_digest := pg_catalog.encode(extensions.digest(p_binding, 'sha256'), 'hex');
  v_ref := extensions.gen_random_uuid();
  select vault.create_secret(
    pg_catalog.encode(p_dek, 'base64'),
    'zeoconnect-dek-' || v_ref::text,
    'ZEOconnect per-envelope DEK'
  ) into v_vault_id;
  insert into private.custody_dek_refs (
    dek_ref, vault_secret_id, organization_id, connection_id, provider,
    credential_kind, credential_version, custody_schema, associated_data_sha256
  ) values (
    v_ref,
    v_vault_id,
    v_binding->>'organization_id',
    v_binding->>'connection_id',
    v_binding->>'provider',
    v_binding->>'credential_kind',
    (v_binding->>'version')::integer,
    1,
    v_digest
  );
  insert into private.custody_access_events (
    dek_ref, organization_id, action, associated_data_sha256
  ) values (v_ref, v_binding->>'organization_id', 'store', v_digest);
  return v_ref;
end;
$$;

create or replace function private.zeoconnect_unwrap_dek(
  p_dek_ref uuid,
  p_binding bytea
) returns bytea
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_binding jsonb;
  v_digest text;
  v_dek bytea;
begin
  v_binding := pg_catalog.convert_from(p_binding, 'UTF8')::pg_catalog.jsonb;
  v_digest := pg_catalog.encode(extensions.digest(p_binding, 'sha256'), 'hex');
  select pg_catalog.decode(secret.decrypted_secret, 'base64')
    into v_dek
    from private.custody_dek_refs as reference
    join vault.decrypted_secrets as secret
      on secret.id = reference.vault_secret_id
   where reference.dek_ref = p_dek_ref
     and reference.revoked_at is null
     and reference.associated_data_sha256 = v_digest
     and reference.organization_id = v_binding->>'organization_id'
     and reference.connection_id = v_binding->>'connection_id'
     and reference.provider = v_binding->>'provider'
     and reference.credential_kind = v_binding->>'credential_kind'
     and reference.credential_version = (v_binding->>'version')::integer
     and reference.custody_schema = (v_binding->>'custody_schema')::integer;
  if v_dek is null or pg_catalog.octet_length(v_dek) <> 32 then
    return null;
  end if;
  insert into private.custody_access_events (
    dek_ref, organization_id, action, associated_data_sha256
  ) values (p_dek_ref, v_binding->>'organization_id', 'unwrap', v_digest);
  return v_dek;
exception
  when invalid_text_representation or numeric_value_out_of_range then
    return null;
end;
$$;

create or replace function private.zeoconnect_revoke_dek(
  p_dek_ref uuid,
  p_binding bytea
) returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_binding jsonb;
  v_digest text;
  v_vault_id uuid;
begin
  v_binding := pg_catalog.convert_from(p_binding, 'UTF8')::pg_catalog.jsonb;
  v_digest := pg_catalog.encode(extensions.digest(p_binding, 'sha256'), 'hex');
  update private.custody_dek_refs
     set revoked_at = pg_catalog.now()
   where dek_ref = p_dek_ref
     and revoked_at is null
     and associated_data_sha256 = v_digest
     and organization_id = v_binding->>'organization_id'
     and connection_id = v_binding->>'connection_id'
     and provider = v_binding->>'provider'
     and credential_kind = v_binding->>'credential_kind'
     and credential_version = (v_binding->>'version')::integer
     and custody_schema = (v_binding->>'custody_schema')::integer
  returning vault_secret_id into v_vault_id;
  if v_vault_id is null then
    return false;
  end if;
  delete from vault.secrets where id = v_vault_id;
  insert into private.custody_access_events (
    dek_ref, organization_id, action, associated_data_sha256
  ) values (p_dek_ref, v_binding->>'organization_id', 'revoke', v_digest);
  return true;
exception
  when invalid_text_representation or numeric_value_out_of_range then
    return false;
end;
$$;

alter function private.zeoconnect_store_dek(bytea, bytea)
  owner to zeoconnect_custody_owner;
alter function private.zeoconnect_unwrap_dek(uuid, bytea)
  owner to zeoconnect_custody_owner;
alter function private.zeoconnect_revoke_dek(uuid, bytea)
  owner to zeoconnect_custody_owner;

revoke all on function private.zeoconnect_store_dek(bytea, bytea)
  from public, anon, authenticated, service_role, zeoconnect_web;
revoke all on function private.zeoconnect_unwrap_dek(uuid, bytea)
  from public, anon, authenticated, service_role, zeoconnect_web;
revoke all on function private.zeoconnect_revoke_dek(uuid, bytea)
  from public, anon, authenticated, service_role, zeoconnect_web;
grant usage on schema private to zeoconnect_broker;
grant execute on function private.zeoconnect_store_dek(bytea, bytea)
  to zeoconnect_broker;
grant execute on function private.zeoconnect_unwrap_dek(uuid, bytea)
  to zeoconnect_broker;
grant execute on function private.zeoconnect_revoke_dek(uuid, bytea)
  to zeoconnect_broker;

revoke all on table vault.decrypted_secrets
  from public, anon, authenticated, service_role, zeoconnect_web, zeoconnect_broker;
revoke all on table vault.secrets
  from public, anon, authenticated, service_role, zeoconnect_web, zeoconnect_broker;

-- Refuse migration if the superseded direct-secret path was ever used. No
-- credential has been admitted in the alpha, so an empty table is the only
-- acceptable state; silently orphaning a Vault secret would destroy custody
-- evidence.
do $$
begin
  if exists (select 1 from public.credential_refs) then
    raise exception using message =
      'direct Vault credential references require explicit incident disposition';
  end if;
end
$$;
drop table public.credential_refs;
```

## `supabase/migrations/20260911021000_human_memberships.sql`

sha256 `842173c55ce8a3342d9196c0324dd81ac45a77b525956512bd9a320589a9c0be` · 25 lines

```sql
-- Product access is separate from Auth identity, device pairing and Runtime policy.
create table public.organization_memberships (
  issuer text not null,
  subject uuid not null,
  organization_id text not null,
  status text not null check (status in ('active', 'revoked')),
  expires_at timestamptz,
  document jsonb not null,
  primary key (issuer, subject, organization_id)
);
alter table public.organization_memberships enable row level security;
revoke all on table public.organization_memberships
  from public, anon, authenticated, service_role, zeoconnect_web, zeoconnect_broker;
grant select on table public.organization_memberships to zeoconnect_web;
grant select, insert, update, delete on table public.organization_memberships
  to zeoconnect_migrator;
create policy membership_web_identity
  on public.organization_memberships for select to zeoconnect_web
  using (
    issuer = pg_catalog.current_setting('zeoconnect.identity_issuer', true)
    and subject::text = pg_catalog.current_setting('zeoconnect.identity_subject', true)
  );
create policy membership_administration
  on public.organization_memberships for all to zeoconnect_migrator
  using (true) with check (true);
```

## `supabase/migrations/20260911030000_browser_identity.sql`

sha256 `336cc0eef6c11191a13cd5fdf5c339e9645af0c6c07ddcef5e9bb5883e3c580a` · 35 lines

```sql
-- Digest-only human Web state. No provider credentials or reusable Auth tokens.
create table public.human_login_flows (
  flow_id uuid primary key,
  browser_digest text not null check (browser_digest ~ '^[0-9a-f]{64}$'),
  verifier_digest text not null check (verifier_digest ~ '^[0-9a-f]{64}$'),
  issuer text not null,
  status text not null check (status in ('pending', 'consumed', 'completed', 'refused', 'uncertain')),
  expires_at timestamptz not null
);
create index human_login_flows_browser on public.human_login_flows (browser_digest, expires_at);
create table public.human_browser_sessions (
  session_digest text primary key check (session_digest ~ '^[0-9a-f]{64}$'),
  issuer text not null,
  subject uuid not null,
  access_digest text not null check (access_digest ~ '^[0-9a-f]{64}$'),
  refresh_digest text not null check (refresh_digest ~ '^[0-9a-f]{64}$'),
  status text not null check (status in ('active', 'refreshing', 'uncertain', 'revoked')),
  expires_at timestamptz not null
);
alter table public.human_login_flows enable row level security;
alter table public.human_browser_sessions enable row level security;
revoke all on public.human_login_flows, public.human_browser_sessions
  from public, anon, authenticated, service_role, zeoconnect_broker, zeoconnect_web;
grant select, insert, update on public.human_login_flows, public.human_browser_sessions to zeoconnect_web;
grant select, insert, update, delete on public.human_login_flows, public.human_browser_sessions to zeoconnect_migrator;
create policy human_flow_browser on public.human_login_flows for all to zeoconnect_web
  using (browser_digest = pg_catalog.current_setting('zeoconnect.browser_digest', true))
  with check (browser_digest = pg_catalog.current_setting('zeoconnect.browser_digest', true));
create policy human_session_browser on public.human_browser_sessions for all to zeoconnect_web
  using (session_digest = pg_catalog.current_setting('zeoconnect.session_digest', true))
  with check (session_digest = pg_catalog.current_setting('zeoconnect.session_digest', true));
create policy human_flow_administration on public.human_login_flows for all to zeoconnect_migrator
  using (true) with check (true);
create policy human_session_administration on public.human_browser_sessions for all to zeoconnect_migrator
  using (true) with check (true);
```

## `supabase/migrations/20260911033000_browser_logout_fence.sql`

sha256 `c02a9d91564b5efae6abd3d6e7fb0c237dfc04941dd08a6f9109d7a1dfeef20d` · 16 lines

```sql
-- Serialize callback completion and logout by browser, including pending flows.
-- Older unbound sessions are revoked instead of guessing an originating browser.
alter table public.human_browser_sessions add column browser_digest text;
update public.human_browser_sessions set status = 'revoked' where browser_digest is null;
alter table public.human_browser_sessions add constraint human_session_browser_binding
  check ((browser_digest is null and status = 'revoked') or browser_digest ~ '^[0-9a-f]{64}$');
create index human_browser_sessions_browser on public.human_browser_sessions (browser_digest);
alter policy human_session_browser on public.human_browser_sessions
  using (
    session_digest = pg_catalog.current_setting('zeoconnect.session_digest', true)
    or browser_digest = pg_catalog.current_setting('zeoconnect.browser_digest', true)
  )
  with check (
    session_digest = pg_catalog.current_setting('zeoconnect.session_digest', true)
    or browser_digest = pg_catalog.current_setting('zeoconnect.browser_digest', true)
  );
```

## `supabase/migrations/20260911033100_require_active_browser_binding.sql`

sha256 `adeab579657918435e78b8eec73d2af015e5e975a0ce1503c83ec699e1287142` · 3 lines

```sql
-- SQL CHECK accepts UNKNOWN; explicitly forbid NULL for every live state.
alter table public.human_browser_sessions add constraint human_session_active_browser_required
  check (status = 'revoked' or browser_digest is not null);
```

## `supabase/migrations/20260918193000_newsletter_effect_results.sql`

sha256 `5fa4e6242ad0d813ed8f1dad29fa183aeacefc74f41c856f4514d83acfa32cf6` · 18 lines

```sql
-- Exact draft identities retained before confirming a hosted newsletter effect.
create table public.newsletter_effect_results (
  organization_id varchar(200) not null,
  execution_id varchar(220) not null,
  connection_id varchar(220) not null,
  request_digest varchar(71) not null,
  document jsonb not null,
  primary key (organization_id, execution_id)
);
alter table public.newsletter_effect_results enable row level security;
revoke all on table public.newsletter_effect_results
  from public, anon, authenticated, service_role, zeoconnect_web;
grant select, insert on table public.newsletter_effect_results to zeoconnect_broker;
grant all on table public.newsletter_effect_results to zeoconnect_migrator;
create policy newsletter_broker on public.newsletter_effect_results
  for all to zeoconnect_broker using (true) with check (true);
create policy newsletter_migrator on public.newsletter_effect_results
  for all to zeoconnect_migrator using (true) with check (true);
```

## `supabase/migrations/20260918220000_draft_observations.sql`

sha256 `513e3cda8faef2d766659e5c3c4e697ba148a72cc66b8db7f62646c9eadee319` · 18 lines

```sql
-- Retain the first dispatch marker and allow only its scoped broker completion.
grant update (document) on public.newsletter_effect_results to zeoconnect_broker;
create table public.newsletter_draft_observations (
  observation_id varchar(220) primary key,
  organization_id varchar(200) not null,
  connection_id varchar(220) not null,
  execution_id varchar(220) not null,
  document jsonb not null
);
alter table public.newsletter_draft_observations enable row level security;
revoke all on public.newsletter_draft_observations
  from public, anon, authenticated, service_role, zeoconnect_web;
grant select, insert on public.newsletter_draft_observations to zeoconnect_broker;
grant all on public.newsletter_draft_observations to zeoconnect_migrator;
create policy draft_observation_broker on public.newsletter_draft_observations
  for all to zeoconnect_broker using (true) with check (true);
create policy draft_observation_migrator on public.newsletter_draft_observations
  for all to zeoconnect_migrator using (true) with check (true);
```

## `supabase/migrations/20260920190000_connection_credential_state.sql`

sha256 `b1f070ee2f0061473fd50fa932d4f060a9663d91a03d7d2988a5f4da81fa5d3b` · 38 lines

```sql
-- Pointer to a connection's active rotating-credential envelope. It holds
-- custody references and clocks only, never credential material. A refresh
-- takes the lease, writes the next envelope version, then advances
-- active_version by compare-and-set, so no lock spans the provider call.
create table public.connection_credential_state (
  organization_id varchar(200) not null,
  connection_id varchar(220) not null,
  provider varchar(100) not null,
  key_secret_ref varchar(300) not null,
  active_version integer not null check (active_version > 0),
  active_secret_ref varchar(300) not null,
  access_expires_at timestamptz not null,
  refresh_claim_id varchar(100),
  refresh_claimed_at timestamptz,
  auth_failed_at timestamptz,
  updated_at timestamptz not null,
  primary key (organization_id, connection_id),
  check ((refresh_claim_id is null) = (refresh_claimed_at is null))
);
alter table public.connection_credential_state enable row level security;
revoke all on public.connection_credential_state
  from public, anon, authenticated, service_role, zeoconnect_web;
grant select, insert, update, delete on public.connection_credential_state
  to zeoconnect_broker;
grant all on public.connection_credential_state to zeoconnect_migrator;
create policy connection_credential_state_broker_tenant
  on public.connection_credential_state
  for all
  to zeoconnect_broker
  using (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  )
  with check (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  );
create policy connection_credential_state_migrator
  on public.connection_credential_state
  for all to zeoconnect_migrator using (true) with check (true);
```

## `supabase/migrations/20260920203000_credential_refresh_states.sql`

sha256 `f4ef67a4a25d3b7152a6a086f0449abd2931bde9c4dc33e293671f8e962192f1` · 24 lines

```sql
-- A refresh that may have reached the provider is not recoverable by lease
-- expiry: database fencing cannot fence the provider's token endpoint. The
-- lifecycle therefore records whether a request could have escaped.
--   idle     no refresh in progress
--   claimed  lease taken, request NOT yet sent; safe to take over when stale
--   sent     request may be at the provider; never taken over by lease expiry
--   unknown  the outcome was lost; one quarantined recovery, otherwise repair
alter table public.connection_credential_state
  add column refresh_state varchar(20) not null default 'idle'
    check (refresh_state in ('idle', 'claimed', 'sent', 'unknown')),
  add column refresh_sent_at timestamptz,
  add column recovery_used boolean not null default false,
  add column rejected_versions integer not null default 0
    check (rejected_versions >= 0),
  -- Set in the same statement that promotes the pointer, so a crash after
  -- promotion leaves the superseded envelope findable for later cleanup.
  add column superseded_secret_ref varchar(300),
  -- Tombstone. The row is kept so a refresh completing after revocation
  -- cannot promote or re-create credentials.
  add column revoked_at timestamptz,
  -- Exactly the two in-progress states are owned by a claim.
  add constraint connection_credential_state_refresh_owner check (
    (refresh_state in ('claimed', 'sent')) = (refresh_claim_id is not null)
  );
```

## `supabase/migrations/20260921020000_credential_suspension.sql`

sha256 `e80b8a7f516c37935685d8c890752cbc4aced41d11f7a8e3ca4c308779429a05` · 15 lines

```sql
-- ``unknown`` is blocked. Elapsed time is not evidence that the provider
-- stopped processing a lost request, so the one-recovery allowance is removed.
alter table public.connection_credential_state
  drop column recovery_used;
-- A suspension records what this service observed, never a diagnosis: none of
-- these reasons establishes that the member revoked consent.
alter table public.connection_credential_state
  rename column auth_failed_at to suspended_at;
alter table public.connection_credential_state
  add column suspended_reason varchar(40)
    check (suspended_reason in
      ('grant_refused', 'tokens_rejected', 'outcome_unknown')),
  add constraint connection_credential_state_suspension_shape check (
    (suspended_at is null) = (suspended_reason is null)
  );
```

## `supabase/migrations/20260921033000_credential_cleanup_obligations.sql`

sha256 `c84f8ecb441b8c36e9f2c2406310e068e66e8ba075241fe830179813040d27a8` · 64 lines

```sql
-- Independent review R1: a single superseded reference was overwritten when
-- its cleanup had failed, orphaning a credential envelope that revocation
-- then could not find. Every envelope awaiting deletion is now its own row,
-- acknowledged individually and never overwritten.
create table public.credential_cleanup (
  organization_id varchar(200) not null,
  connection_id varchar(220) not null,
  secret_ref varchar(300) not null,
  -- 'candidate' is a LIVE envelope that may still be promoted: never garbage.
  -- 'unrecorded' was found by enumeration with no pointer and no record; it
  -- may be a candidate whose writer has not registered it yet: not garbage.
  -- Promotion deletes that row; cleanup must first turn it into 'abandoned'.
  -- Both act on this one row, so exactly one of them can win.
  reason varchar(20) not null
    check (reason in
      ('candidate', 'unrecorded', 'abandoned', 'superseded', 'revoked')),
  claim_id varchar(100),
  created_at timestamptz not null,
  primary key (organization_id, secret_ref),
  -- A candidate is always bound to the refresh attempt that may promote it.
  check ((reason = 'candidate') <= (claim_id is not null))
);
create index credential_cleanup_connection
  on public.credential_cleanup (organization_id, connection_id);
alter table public.credential_cleanup enable row level security;
revoke all on public.credential_cleanup
  from public, anon, authenticated, service_role, zeoconnect_web;
grant select, insert, delete on public.credential_cleanup to zeoconnect_broker;
-- Updates are limited to a reference's lifecycle: a writer claiming an
-- unrecorded reference as its candidate, and a reference being abandoned. The
-- envelope a row names is never rewritten, so an obligation cannot be
-- redirected or overwritten.
grant update (reason, claim_id) on public.credential_cleanup
  to zeoconnect_broker;
grant all on public.credential_cleanup to zeoconnect_migrator;
create policy credential_cleanup_broker_tenant
  on public.credential_cleanup
  for all
  to zeoconnect_broker
  using (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  )
  with check (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  );
create policy credential_cleanup_migrator
  on public.credential_cleanup
  for all to zeoconnect_migrator using (true) with check (true);

-- Carry every outstanding single-slot obligation into the new table BEFORE the
-- column disappears, so an upgrade over populated state loses nothing.
insert into public.credential_cleanup
  (organization_id, connection_id, secret_ref, reason, created_at)
select organization_id, connection_id, superseded_secret_ref, 'superseded', now()
from public.connection_credential_state
where superseded_secret_ref is not null
on conflict (organization_id, secret_ref) do nothing;
alter table public.connection_credential_state
  drop column superseded_secret_ref;
-- Independent review R2: evidence is bound to the token version observed, so
-- several callers rejecting one version count once.
alter table public.connection_credential_state
  add column last_rejected_version integer
    check (last_rejected_version is null or last_rejected_version > 0);
```

## `supabase/migrations/20260921150000_idempotent_dek_revoke.sql`

sha256 `c0fea5d51222d70aae6523414f44d356425be73ebed02ea5731c0643fee683f4` · 64 lines

```sql
-- zeoconnect_revoke_dek returns false for three different situations: the
-- reference is absent, its binding does not match, or it was ALREADY revoked.
-- The wrapper treats false as failure, so a process that died between revoking
-- a DEK and deleting its envelope left that envelope undeletable for ever.
--
-- This function names the outcome instead. Only a correctly bound reference
-- can be reported as revoked or already revoked; nothing else is evidence that
-- the key is gone.
create or replace function private.zeoconnect_revoke_dek_outcome(
  p_dek_ref uuid,
  p_binding bytea
) returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_binding jsonb;
  v_digest text;
  v_reference private.custody_dek_refs%rowtype;
begin
  v_binding := pg_catalog.convert_from(p_binding, 'UTF8')::pg_catalog.jsonb;
  v_digest := pg_catalog.encode(extensions.digest(p_binding, 'sha256'), 'hex');
  select * into v_reference
    from private.custody_dek_refs
   where dek_ref = p_dek_ref
     for update;
  if not found then
    return 'not_found';
  end if;
  if v_reference.associated_data_sha256 is distinct from v_digest
     or v_reference.organization_id is distinct from v_binding->>'organization_id'
     or v_reference.connection_id is distinct from v_binding->>'connection_id'
     or v_reference.provider is distinct from v_binding->>'provider'
     or v_reference.credential_kind is distinct from v_binding->>'credential_kind'
     or v_reference.credential_version
        is distinct from (v_binding->>'version')::integer
     or v_reference.custody_schema
        is distinct from (v_binding->>'custody_schema')::integer then
    return 'binding_mismatch';
  end if;
  if v_reference.revoked_at is not null then
    return 'already_revoked';
  end if;
  update private.custody_dek_refs
     set revoked_at = pg_catalog.now()
   where dek_ref = p_dek_ref;
  delete from vault.secrets where id = v_reference.vault_secret_id;
  insert into private.custody_access_events (
    dek_ref, organization_id, action, associated_data_sha256
  ) values (p_dek_ref, v_binding->>'organization_id', 'revoke', v_digest);
  return 'revoked';
exception
  when invalid_text_representation or numeric_value_out_of_range then
    return 'binding_mismatch';
end;
$$;

alter function private.zeoconnect_revoke_dek_outcome(uuid, bytea)
  owner to zeoconnect_custody_owner;
revoke all on function private.zeoconnect_revoke_dek_outcome(uuid, bytea)
  from public, anon, authenticated, service_role, zeoconnect_web;
grant execute on function private.zeoconnect_revoke_dek_outcome(uuid, bytea)
  to zeoconnect_broker;
```

## `supabase/migrations/20260921151000_credential_envelope_enumeration.sql`

sha256 `5d62e9cf4441444ef041609719338af5091e5c929fb290a7dd59b31faa467804` · 7 lines

```sql
-- Tenant-and-connection-scoped enumeration of envelope references pages in
-- (created_at, secret_ref) order. The existing broker tenant policy on
-- credential_envelopes already confines every row this can return; no grant
-- changes, and enumeration selects metadata columns only.
create index credential_envelopes_connection_order
  on public.credential_envelopes
  (organization_id, connection_id, created_at, secret_ref);
```

## `supabase/migrations/20260921180000_revolut_enrollments.sql`

sha256 `989a51d555c2da7c0b4ebcf3c1d11a760338c2d68f7e87c34ec0f1afb7a83767` · 51 lines

```sql
-- One row per assisted Revolut Business enrollment. It holds the PUBLIC
-- certificate and a DIGEST of the consent state. The private key lives in
-- custody and the state value itself only ever leaves with the consent URL.
create table public.revolut_enrollments (
  organization_id varchar(200) not null,
  connection_id varchar(220) not null,
  account_id varchar(200) not null,
  environment varchar(20) not null check (environment in ('sandbox', 'production')),
  status varchar(30) not null check (status in (
    'awaiting_client_id', 'awaiting_consent', 'exchanging',
    'awaiting_accounts', 'active', 'abandoned')),
  client_id varchar(200),
  certificate_pem varchar(8000) not null,
  state_digest varchar(80) unique,
  state_expires_at timestamptz,
  probed_accounts jsonb not null,
  created_at timestamptz not null,
  updated_at timestamptz not null,
  primary key (organization_id, connection_id),
  check ((state_digest is null) = (state_expires_at is null))
);
alter table public.revolut_enrollments enable row level security;
revoke all on public.revolut_enrollments
  from public, anon, authenticated, service_role, zeoconnect_web;
grant select, insert, update on public.revolut_enrollments to zeoconnect_broker;
grant all on public.revolut_enrollments to zeoconnect_migrator;
create policy revolut_enrollments_broker_tenant
  on public.revolut_enrollments
  for all
  to zeoconnect_broker
  using (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  )
  with check (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  );
-- The OAuth callback arrives with no tenant. It may READ, and only read, the
-- single row carrying the exact digest of the state it was handed, to learn
-- which tenant to continue as. The consume itself runs under the tenant policy.
create policy revolut_enrollments_consent_lookup
  on public.revolut_enrollments
  for select
  to zeoconnect_broker
  using (
    state_digest is not null
    and state_digest
      = pg_catalog.current_setting('zeoconnect.consent_state_digest', true)
  );
create policy revolut_enrollments_migrator
  on public.revolut_enrollments
  for all to zeoconnect_migrator using (true) with check (true);
```


# D. Tests

## `tests/test_runtime_identity.py`

sha256 `8b9da51a508b47810ac2f284af6f1fe860a8d184392cbfd2361b99020767fee8` · 383 lines

```python
"""Row-security context, the fail-closed identity probe, and the migration text.

Nothing here runs against PostgreSQL. The probe is exercised against a stand-in
that answers as PostgreSQL would; the policies are asserted as text.
"""

from __future__ import annotations

import re
from collections.abc import Iterator
from contextlib import contextmanager
from datetime import UTC, datetime, timedelta
from pathlib import Path
from types import SimpleNamespace
from typing import Any, cast

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import Engine, create_engine

from app.config import Environment, RuntimeProfile, Settings
from app.main import create_app
from app.runtime_identity import (
    BROKER_LOGIN,
    WEB_LOGIN,
    RuntimeIdentityGate,
    RuntimeIdentityRefused,
    assert_runtime_identity,
)
from app.tenancy import DEVICE_ACCESS_DIGEST, TENANT, bind, scoped, tenant

ROOT = Path(__file__).resolve().parents[1]
MIGRATIONS = ROOT / "supabase" / "migrations"
THIS = MIGRATIONS / "20260921210000_runtime_identities_and_tenant_policies.sql"

WEB_ROW: dict[str, object] = {
    "login": WEB_LOGIN,
    "session_login": WEB_LOGIN,
    "superuser": False,
    "bypasses_row_security": False,
    "creates_roles": False,
    "creates_databases": False,
    "replicates": False,
    "is_web": True,
    "is_broker": False,
    "is_custody_owner": False,
    "is_migrator": False,
    "reads_envelopes": False,
    "reads_browser_sessions": True,
    "uses_vault": False,
}
BROKER_ROW = WEB_ROW | {
    "login": BROKER_LOGIN,
    "session_login": BROKER_LOGIN,
    "is_web": False,
    "is_broker": True,
    "reads_envelopes": True,
    "reads_browser_sessions": False,
}


class FakePostgres:
    """Answers the probe; records every statement and its parameters."""

    def __init__(self, row: dict[str, object] | None, *, fail: bool = False) -> None:
        self.row, self.fail = row, fail
        self.dialect = SimpleNamespace(name="postgresql")
        self.statements: list[tuple[str, dict[str, str]]] = []
        self.probes = 0

    @contextmanager
    def begin(self) -> Iterator[FakePostgres]:
        if self.fail:
            raise RuntimeError("postgresql://user:credential-canary@host/db")
        yield self

    def execute(
        self, statement: object, parameters: dict[str, str] | None = None
    ) -> Any:
        self.statements.append((str(statement), parameters or {}))
        if "pg_roles" in str(statement):
            self.probes += 1
        return SimpleNamespace(
            mappings=lambda: SimpleNamespace(one_or_none=lambda: self.row)
        )


def _engine(fake: FakePostgres) -> Engine:
    return cast(Engine, fake)


# -- row-security context ---------------------------------------------------


def test_settings_are_bound_transaction_locally_and_by_parameter() -> None:
    fake = FakePostgres(None)
    with tenant(_engine(fake), "org-a'; drop table x; --") as transaction:
        assert transaction is fake  # type: ignore[comparison-overlap]
    [(statement, parameters)] = fake.statements
    # The third argument is what makes it die with the transaction.
    assert statement == "select set_config(:name, :value, true)"
    assert parameters == {"name": TENANT, "value": "org-a'; drop table x; --"}


def test_an_empty_or_unknown_setting_is_refused_before_any_statement() -> None:
    fake = FakePostgres(None)
    with pytest.raises(ValueError, match="empty"), scoped(_engine(fake), {TENANT: ""}):
        pass
    with (
        pytest.raises(ValueError, match="unknown"),
        scoped(_engine(fake), {"zeoconnect.anything": "x"}),
    ):
        pass
    assert fake.statements == []


def test_binding_is_a_no_op_on_sqlite_and_still_validates() -> None:
    engine = create_engine("sqlite+pysqlite:///:memory:")
    with scoped(engine, {DEVICE_ACCESS_DIGEST: "sha256:abc"}) as transaction:
        bind(transaction, {TENANT: "org-a"})
        with pytest.raises(ValueError):
            bind(transaction, {TENANT: ""})


def test_tenant_tables_are_never_reached_outside_a_scoped_transaction() -> None:
    for module in (
        "app/connections/repository.py",
        "app/identity/repository.py",
        "app/enrollment/repository.py",
        "app/broker/approvals.py",
        "app/broker/artifacts.py",
        "app/broker/execution_store.py",
        "app/connectors/newsletter.py",
        "app/connectors/kit_observation.py",
    ):
        source = (ROOT / module).read_text()
        assert not re.search(r"engine\.(begin|connect)\(\)", source), module
        assert "app.tenancy" in source, module


# -- the identity probe -----------------------------------------------------


@pytest.mark.parametrize(
    ("profile", "row"),
    [(RuntimeProfile.WEB, WEB_ROW), (RuntimeProfile.BROKER, BROKER_ROW)],
)
def test_the_intended_identity_passes(
    profile: RuntimeProfile, row: dict[str, object]
) -> None:
    assert_runtime_identity(_engine(FakePostgres(row)), profile)


@pytest.mark.parametrize(
    ("profile", "change", "message"),
    [
        (
            RuntimeProfile.WEB,
            {"login": "postgres", "session_login": "postgres"},
            "login",
        ),
        (
            RuntimeProfile.WEB,
            {"login": BROKER_LOGIN, "session_login": BROKER_LOGIN},
            "login",
        ),
        (
            RuntimeProfile.BROKER,
            {"login": WEB_LOGIN, "session_login": WEB_LOGIN},
            "login",
        ),
        (RuntimeProfile.WEB, {"session_login": "postgres"}, "role change"),
        (RuntimeProfile.WEB, {"superuser": True}, "superuser"),
        (RuntimeProfile.WEB, {"bypasses_row_security": True}, "bypasses_row_security"),
        (RuntimeProfile.BROKER, {"creates_roles": True}, "creates_roles"),
        (RuntimeProfile.BROKER, {"creates_databases": True}, "creates_databases"),
        (RuntimeProfile.BROKER, {"replicates": True}, "replicates"),
        (RuntimeProfile.BROKER, {"is_custody_owner": True}, "is_custody_owner"),
        (RuntimeProfile.WEB, {"is_migrator": True}, "is_migrator"),
        (RuntimeProfile.BROKER, {"uses_vault": True}, "uses_vault"),
        (RuntimeProfile.WEB, {"is_web": False}, "lacks"),
        (RuntimeProfile.WEB, {"is_broker": True}, "other profile"),
        (RuntimeProfile.BROKER, {"is_web": True}, "other profile"),
        (RuntimeProfile.WEB, {"reads_envelopes": True}, "reads_envelopes"),
        (RuntimeProfile.BROKER, {"reads_browser_sessions": True}, "reads_browser"),
    ],
)
def test_every_other_identity_is_refused(
    profile: RuntimeProfile, change: dict[str, object], message: str
) -> None:
    base = WEB_ROW if profile is RuntimeProfile.WEB else BROKER_ROW
    with pytest.raises(RuntimeIdentityRefused, match=message):
        assert_runtime_identity(_engine(FakePostgres(base | change)), profile)


def test_no_answer_no_database_and_no_postgres_all_refuse_without_leaking() -> None:
    with pytest.raises(RuntimeIdentityRefused, match="could not be read"):
        assert_runtime_identity(_engine(FakePostgres(None)), RuntimeProfile.WEB)
    with pytest.raises(RuntimeIdentityRefused) as refused:
        assert_runtime_identity(
            _engine(FakePostgres(WEB_ROW, fail=True)), RuntimeProfile.WEB
        )
    assert "canary" not in str(refused.value)
    assert refused.value.__cause__ is None and refused.value.__suppress_context__
    with pytest.raises(RuntimeIdentityRefused, match="PostgreSQL"):
        assert_runtime_identity(
            create_engine("sqlite+pysqlite:///:memory:"), RuntimeProfile.WEB
        )


def test_a_pass_is_trusted_briefly_and_a_refusal_never() -> None:
    now = datetime(2026, 9, 21, tzinfo=UTC)
    fake = FakePostgres(dict(WEB_ROW))
    gate = RuntimeIdentityGate(_engine(fake), RuntimeProfile.WEB, clock=lambda: now)
    gate.require()
    gate.require()
    assert fake.probes == 1
    now += timedelta(minutes=6)
    fake.row = WEB_ROW | {"superuser": True}
    for _ in range(2):
        with pytest.raises(RuntimeIdentityRefused):
            gate.require()
    assert fake.probes == 3
    fake.row = dict(WEB_ROW)
    gate.require()
    assert fake.probes == 4


def _production() -> Settings:
    return Settings.model_validate(
        {
            "environment": Environment.PRODUCTION,
            "base_url": "https://connect.example",
            "database_url": "postgresql+psycopg://u:p@pooler.example:6543/postgres",
            "supabase_project_ref": "project",
            "session_secret_ref": "session-vault-id",
            "authorization_signing_ref": "signing-vault-id",
        }
    )


@pytest.mark.parametrize("row", [WEB_ROW | {"login": "postgres"}, None])
def test_production_serves_nothing_under_the_wrong_identity(
    row: dict[str, object] | None,
) -> None:
    fake = FakePostgres(row)
    application = create_app(settings=_production(), database_engine=_engine(fake))
    with TestClient(application) as client:
        for path in ("/healthz", "/signin", "/connections/setup/google.drive"):
            response = client.get(path)
            assert response.status_code == 503, path
            assert response.json() == {"detail": "runtime identity refused"}
            assert response.headers["cache-control"] == "no-store"
        assert client.get("/").status_code == 200


def test_production_serves_under_the_intended_identity() -> None:
    fake = FakePostgres(dict(WEB_ROW))
    fake.connect = fake.begin  # type: ignore[attr-defined]
    application = create_app(settings=_production(), database_engine=_engine(fake))
    with TestClient(application) as client:
        assert client.get("/healthz").status_code == 200


# -- the migration, as text -------------------------------------------------


def _sql() -> str:
    return re.sub(r"--[^\n]*", "", THIS.read_text())


def _all_sql() -> str:
    return "\n".join(
        re.sub(r"--[^\n]*", "", path.read_text())
        for path in sorted(MIGRATIONS.glob("*.sql"))
    )


def test_login_roles_carry_no_credential_and_no_privilege_of_their_own() -> None:
    sql = _sql()
    for login, runtime in (
        ("zeoconnect_web_login", "zeoconnect_web"),
        ("zeoconnect_broker_login", "zeoconnect_broker"),
    ):
        created = re.search(rf"create role {login}\s+([^;]+);", sql)
        assert created is not None
        attributes = created.group(1).split()
        assert attributes == [
            "nologin",
            "inherit",
            "nosuperuser",
            "nocreatedb",
            "nocreaterole",
            "nobypassrls",
            "noreplication",
        ]
        assert f"grant {runtime} to {login};" in sql
        # Privileges arrive only through the one runtime role.
        assert not re.search(rf"grant [^;]* on [^;]* to {login}", sql)
    assert "password" not in sql.lower()
    assert "set role" not in sql.lower()


def test_every_public_table_ends_with_forced_row_security_and_a_runtime_policy() -> (
    None
):
    everything = _all_sql()
    created = set(re.findall(r"create table public\.(\w+)", everything))
    dropped = set(re.findall(r"drop table public\.(\w+)", everything))
    tables = created - dropped
    assert {"connections", "device_pairings", "broker_executions"} <= tables
    forced = set(
        re.findall(
            r"'(\w+)'",
            _sql()
            .split("force row level security")[0]
            .split("foreach table_name in array array[")[1],
        )
    )
    assert forced == tables
    listed = dict(re.findall(r"\('(\w+)',\s+'([a-z, ]+)'\)", _sql()))
    explicit = set(re.findall(r"create policy \w+\s+on public\.(\w+)", everything))
    for table in tables:
        assert table in listed or table in explicit, table
        assert re.search(
            rf"alter table public\.{table}\s+enable row level security", everything
        ), table


def test_no_runtime_policy_is_open_to_every_tenant_any_more() -> None:
    everything = _all_sql()
    policies = re.findall(
        r"create policy (\w+)\s+on public\.(\w+)\s+for \w+ to (\w+)\s+using \(true\)",
        everything,
    )
    open_runtime = {
        name for name, _table, role in policies if role != "zeoconnect_migrator"
    }
    assert open_runtime == {"newsletter_broker", "draft_observation_broker"}
    for name in open_runtime:
        assert re.search(rf"drop policy {name} on public\.\w+;", _sql()), name


def test_least_privilege_and_the_web_role_gains_nothing() -> None:
    sql = _sql()
    listed = dict(re.findall(r"\('(\w+)',\s+'([a-z, ]+)'\)", sql))
    assert len(listed) == 15
    assert listed["device_grants"] == "select, insert, delete"
    assert listed["observation_artifacts"] == "select, insert"
    # SELECT ... FOR UPDATE needs UPDATE; append-only journals do not get it.
    assert listed["broker_connector_revisions"] == "select, insert, update"
    for journal in (
        "broker_execution_history",
        "broker_execution_receipts",
        "broker_evidence_references",
        "broker_confirmation_evidence",
        "broker_authorization_nonces",
        "broker_observation_receipts",
    ):
        assert listed[journal] == "select, insert"
    assert not any("delete" in p for t, p in listed.items() if t != "device_grants")
    assert "grant select, insert, update on public.device_pairings" in sql
    assert not re.search(r"grant [^;]* to zeoconnect_web\b(?!_login)", sql)
    assert not re.search(r"to (anon|authenticated|service_role|public)\b", sql)


def test_tenantless_lookups_are_select_only_and_never_match_an_unset_setting() -> None:
    sql = _sql()
    for policy, setting in (
        ("device_grants_access_lookup", "zeoconnect.device_access_digest"),
        ("device_grants_refresh_lookup", "zeoconnect.device_refresh_digest"),
        ("enrollment_sessions_state_lookup", "zeoconnect.enrollment_state_digest"),
    ):
        body = re.search(rf"create policy {policy}[^;]+;", sql)
        assert body is not None
        text = body.group(0)
        assert "for select to zeoconnect_broker" in text
        assert "with check" not in text
        assert f"current_setting('{setting}', true) is not null" in text
    pairing = re.search(r"create policy device_pairings_code_holder[^;]+;", sql)
    assert pairing is not None
    assert pairing.group(0).count("is not null") == 4
    assert "organization_id" not in pairing.group(0)
```

## `tests/test_devices.py`

sha256 `0be6d0f8b52d9861954bbb735eb489bffdb4d21d28acc8b4158e59b33a13d1b5` · 295 lines

```python
"""Device pairing, rotation and revocation proofs."""

from __future__ import annotations

import uuid
from collections.abc import Iterator
from datetime import UTC, datetime, timedelta

import pytest
from sqlalchemy import Engine, create_engine, select
from sqlalchemy.pool import StaticPool

from app.connections import metadata
from app.identity import (
    DeviceAuthError,
    DeviceRepository,
    DeviceService,
    InMemoryDeviceRepository,
    SqlDeviceRepository,
)
from app.identity.schema import device_grants

NOW = datetime(2026, 9, 5, 17, 0, tzinfo=UTC)
_ENGINES: list[Engine] = []


@pytest.fixture(autouse=True)
def close_engines() -> Iterator[None]:
    yield
    while _ENGINES:
        _ENGINES.pop().dispose()


class TokenFactory:
    def __init__(self) -> None:
        self._index = 0

    def __call__(self) -> str:
        self._index += 1
        return f"opaque-value-{self._index:04d}"


def _service() -> tuple[DeviceService, InMemoryDeviceRepository]:
    repository = InMemoryDeviceRepository()
    uuids = iter(
        (
            uuid.UUID("11111111-1111-4111-8111-111111111111"),
            uuid.UUID("22222222-2222-4222-8222-222222222222"),
        )
    )
    return (
        DeviceService(
            repository=repository,
            verification_url="https://connect.zeroemployee.org/device",
            clock=lambda: NOW,
            token_factory=TokenFactory(),
            uuid_factory=lambda: next(uuids),
        ),
        repository,
    )


def _paired(service: DeviceService) -> tuple[str, str]:
    pairing = service.begin(device_name="Sovereign Agent on test Mac")
    device_code = pairing.device_code.get_secret_value()
    service.approve(
        user_code=pairing.user_code,
        organization_id="org-member",
        account_id="account-member",
    )
    return device_code, pairing.model_dump_json()


def test_pairing_issues_hashed_tokens_and_serializers_redact() -> None:
    service, repository = _service()
    device_code, pairing_json = _paired(service)

    issue = service.token(device_code=device_code)
    access = issue.access_token.get_secret_value()
    refresh = issue.refresh_token.get_secret_value()

    assert device_code not in pairing_json
    assert access not in issue.model_dump_json()
    assert refresh not in issue.model_dump_json()
    assert access not in repr(repository._grants_by_access)
    assert refresh not in repr(repository._access_by_refresh)
    assert service.authenticate(access_token=access).organization_id == "org-member"


def test_pending_and_replayed_pairing_refuse() -> None:
    service, _repository = _service()
    pairing = service.begin(device_name="device")
    device_code = pairing.device_code.get_secret_value()
    with pytest.raises(DeviceAuthError, match="pending"):
        service.token(device_code=device_code)
    service.approve(
        user_code=pairing.user_code,
        organization_id="org-member",
        account_id="account-member",
    )
    service.token(device_code=device_code)
    with pytest.raises(DeviceAuthError, match="already consumed"):
        service.token(device_code=device_code)


def test_refresh_rotates_both_tokens_and_old_values_refuse() -> None:
    service, _repository = _service()
    device_code, _json = _paired(service)
    first = service.token(device_code=device_code)
    old_access = first.access_token.get_secret_value()
    old_refresh = first.refresh_token.get_secret_value()

    second = service.refresh(refresh_token=old_refresh)

    with pytest.raises(DeviceAuthError, match="unavailable"):
        service.authenticate(access_token=old_access)
    with pytest.raises(DeviceAuthError, match="unavailable"):
        service.refresh(refresh_token=old_refresh)
    assert (
        service.authenticate(
            access_token=second.access_token.get_secret_value()
        ).device_id
        == first.device_id
    )


def test_revoke_blocks_access_and_refresh_immediately() -> None:
    service, _repository = _service()
    device_code, _json = _paired(service)
    issue = service.token(device_code=device_code)
    access = issue.access_token.get_secret_value()
    refresh = issue.refresh_token.get_secret_value()

    service.revoke(access_token=access)

    with pytest.raises(DeviceAuthError, match="unavailable"):
        service.authenticate(access_token=access)
    with pytest.raises(DeviceAuthError, match="unavailable"):
        service.refresh(refresh_token=refresh)


def test_expired_pairing_and_unknown_codes_refuse_identically() -> None:
    service, repository = _service()
    pairing = service.begin(device_name="device")
    device_code = pairing.device_code.get_secret_value()
    digest = next(iter(repository._pairings_by_device))
    record = repository._pairings_by_device[digest]
    repository._pairings_by_device[digest] = record.model_copy(
        update={"expires_at": NOW - timedelta(seconds=1)}
    )
    with pytest.raises(DeviceAuthError):
        service.token(device_code=device_code)
    with pytest.raises(DeviceAuthError):
        service.token(device_code="unknown")


def test_sql_device_grant_survives_restart_rotates_and_revokes() -> None:
    engine = create_engine(
        "sqlite+pysqlite:///:memory:",
        connect_args={"check_same_thread": False},
        poolclass=StaticPool,
    )
    _ENGINES.append(engine)
    metadata.create_all(engine)
    repository = SqlDeviceRepository(engine)
    uuids = iter(
        (
            uuid.UUID("31111111-1111-4111-8111-111111111111"),
            uuid.UUID("32222222-2222-4222-8222-222222222222"),
        )
    )
    service = DeviceService(
        repository=repository,
        verification_url="https://connect.zeroemployee.org/device",
        clock=lambda: NOW,
        token_factory=TokenFactory(),
        uuid_factory=lambda: next(uuids),
    )
    pairing = service.begin(device_name="Sovereign Agent on member Mac")
    device_code = pairing.device_code.get_secret_value()
    with pytest.raises(DeviceAuthError, match="pending"):
        service.token(device_code=device_code)
    duplicate_service = DeviceService(
        repository=repository,
        verification_url="https://connect.zeroemployee.org/device",
        clock=lambda: NOW,
        token_factory=TokenFactory(),
        uuid_factory=lambda: uuid.UUID("33333333-3333-4333-8333-333333333333"),
    )
    with pytest.raises(DeviceAuthError, match="already"):
        duplicate_service.begin(device_name="duplicate codes")
    service.approve(
        user_code=pairing.user_code,
        organization_id="org-member",
        account_id="account-member",
    )
    with pytest.raises(DeviceAuthError, match="unavailable"):
        service.approve(
            user_code=pairing.user_code,
            organization_id="org-member",
            account_id="account-member",
        )
    issue = service.token(device_code=device_code)
    with pytest.raises(DeviceAuthError, match="already consumed"):
        service.token(device_code=device_code)
    with pytest.raises(DeviceAuthError, match="unavailable"):
        service.token(device_code="unknown-device-code")
    access = issue.access_token.get_secret_value()
    refresh = issue.refresh_token.get_secret_value()

    restarted = DeviceService(
        repository=SqlDeviceRepository(engine),
        verification_url="https://connect.zeroemployee.org/device",
        clock=lambda: NOW,
        token_factory=TokenFactory(),
    )
    assert restarted.authenticate(access_token=access).device_id == issue.device_id
    rotated = restarted.refresh(refresh_token=refresh)
    rotated_access = rotated.access_token.get_secret_value()
    rotated_refresh = rotated.refresh_token.get_secret_value()
    with pytest.raises(DeviceAuthError, match="unavailable"):
        restarted.authenticate(access_token=access)

    second_restart = DeviceService(
        repository=SqlDeviceRepository(engine),
        verification_url="https://connect.zeroemployee.org/device",
        clock=lambda: NOW,
    )
    assert (
        second_restart.authenticate(access_token=rotated_access).device_id
        == issue.device_id
    )
    second_restart.revoke(access_token=rotated_access)
    with pytest.raises(DeviceAuthError, match="unavailable"):
        DeviceService(
            repository=SqlDeviceRepository(engine),
            verification_url="https://connect.zeroemployee.org/device",
            clock=lambda: NOW,
        ).refresh(refresh_token=rotated_refresh)

    with engine.connect() as connection:
        documents = connection.execute(select(device_grants.c.document)).scalars().all()
    rendered = repr(documents)
    assert access not in rendered
    assert refresh not in rendered
    assert rotated_access not in rendered
    assert rotated_refresh not in rendered
    assert isinstance(repository, DeviceRepository)


def test_sql_grant_replacement_cannot_cross_tenants() -> None:
    engine = create_engine(
        "sqlite+pysqlite:///:memory:",
        connect_args={"check_same_thread": False},
        poolclass=StaticPool,
    )
    _ENGINES.append(engine)
    metadata.create_all(engine)
    repository = SqlDeviceRepository(engine)
    service = DeviceService(
        repository=repository,
        verification_url="https://connect.zeroemployee.org/device",
        clock=lambda: NOW,
    )
    pairing = service.begin(device_name="Member Mac")
    service.approve(
        user_code=pairing.user_code,
        organization_id="org-member",
        account_id="acct-member",
    )
    issued = service.token(device_code=pairing.device_code.get_secret_value())
    held = service.authenticate(access_token=issued.access_token.get_secret_value())
    # A replacement is written under the tenant the old grant was read under.
    with pytest.raises(DeviceAuthError, match="unavailable"):
        repository.replace_grant(
            held, held.model_copy(update={"organization_id": "org-other"})
        )
    with pytest.raises(DeviceAuthError, match="unavailable"):
        repository.replace_grant(
            held.model_copy(update={"organization_id": "org-other"}), held
        )
    assert service.authenticate(access_token=issued.access_token.get_secret_value())


def test_stale_refresh_cannot_restore_a_rotated_grant() -> None:
    service, repository = _service()
    device_code, _json = _paired(service)
    first = service.token(device_code=device_code)
    prior = service.authenticate(access_token=first.access_token.get_secret_value())
    rotated = service.refresh(refresh_token=first.refresh_token.get_secret_value())
    with pytest.raises(DeviceAuthError, match="unavailable"):
        repository.replace_grant(prior, prior)
    assert service.authenticate(access_token=rotated.access_token.get_secret_value())
    with pytest.raises(DeviceAuthError):
        service.authenticate(access_token=first.access_token.get_secret_value())
```

## `tests/test_enrollment.py`

sha256 `63133f61ad5505041aa2550f2d81c666650c9fdd891fb382c15e5c711c2e6273` · 550 lines

```python
"""OAuth callback replay, identity, scope and custody proofs."""

from __future__ import annotations

import hashlib
import uuid
from collections.abc import Iterator
from concurrent.futures import ThreadPoolExecutor
from datetime import UTC, datetime, timedelta
from pathlib import Path
from threading import Barrier, local
from types import SimpleNamespace

import pytest
from sqlalchemy import Engine, create_engine
from sqlalchemy.pool import StaticPool
from zeo_core.contracts.connections import SecretRef

from app.connections import SqlConnectionRepository, metadata
from app.custody import CredentialVault, InMemoryCredentialEnvelopeRepository
from app.enrollment import (
    EnrollmentError,
    EnrollmentSession,
    EnrollmentSessionRepository,
    EnrollmentStatus,
    GoogleWorkspaceOAuthClient,
    InMemoryEnrollmentSessionRepository,
    OAuthEnrollmentService,
    OAuthGrant,
    SqlEnrollmentSessionRepository,
)

NOW = datetime(2026, 9, 5, 16, 30, tzinfo=UTC)
CANARY = b"CANARY-GOOGLE-OAUTH-CREDENTIAL"
_ENGINES: list[Engine] = []


@pytest.fixture(autouse=True)
def close_engines() -> Iterator[None]:
    yield
    while _ENGINES:
        _ENGINES.pop().dispose()


class XorWrapper:
    key_version = "kms-test-version"

    def wrap(self, data_key: bytes, *, associated_data: bytes) -> bytes:
        mask = hashlib.sha256(associated_data).digest()
        return bytes(a ^ b for a, b in zip(data_key, mask, strict=True))

    def unwrap(self, wrapped_data_key: bytes, *, associated_data: bytes) -> bytes:
        return self.wrap(wrapped_data_key, associated_data=associated_data)

    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
        del wrapped_data_key, associated_data


class Provider:
    def __init__(self, grant: OAuthGrant) -> None:
        self.grant = grant
        self.starts: list[tuple[str, str, tuple[str, ...]]] = []
        self.exchanges: list[tuple[str, str, str, tuple[str, ...]]] = []

    def authorization_url(
        self,
        *,
        state: str,
        code_challenge: str,
        scopes: tuple[str, ...],
    ) -> str:
        self.starts.append((state, code_challenge, scopes))
        return f"https://accounts.google.test/oauth?state={state}"

    def exchange(
        self,
        *,
        code: str,
        state: str,
        code_verifier: str,
        scopes: tuple[str, ...],
    ) -> OAuthGrant:
        self.exchanges.append((code, state, code_verifier, scopes))
        return self.grant


class Tokens:
    def __init__(self) -> None:
        self.values = iter(("state-secret", "pkce-verifier"))

    def __call__(self) -> str:
        return next(self.values)


def _service(
    *, email: str = "member@example.com", scopes: tuple[str, ...] | None = None
) -> tuple[
    OAuthEnrollmentService,
    Provider,
    InMemoryCredentialEnvelopeRepository,
    SqlConnectionRepository,
]:
    engine = create_engine(
        "sqlite+pysqlite:///:memory:",
        connect_args={"check_same_thread": False},
        poolclass=StaticPool,
    )
    _ENGINES.append(engine)
    metadata.create_all(engine)
    connections = SqlConnectionRepository(engine)
    envelopes = InMemoryCredentialEnvelopeRepository()
    vault = CredentialVault(repository=envelopes, key_wrapper=XorWrapper())
    provider = Provider(
        OAuthGrant(
            external_subject="google-subject",
            email=email,
            display_name="Member",
            granted_scopes=scopes or ("https://www.googleapis.com/auth/drive.file",),
            credential_material=CANARY,
        )
    )
    uuids = iter(
        (
            uuid.UUID("11111111-1111-4111-8111-111111111111"),
            uuid.UUID("22222222-2222-4222-8222-222222222222"),
        )
    )
    service = OAuthEnrollmentService(
        sessions=InMemoryEnrollmentSessionRepository(),
        connections=connections,
        vault=vault,
        provider=provider,
        clock=lambda: NOW,
        random_token=Tokens(),
        uuid_factory=lambda: next(uuids),
    )
    return service, provider, envelopes, connections


def _start(service: OAuthEnrollmentService) -> None:
    result = service.start(
        organization_id="org-member",
        account_id="account-member",
        expected_email="member@example.com",
        connector_revision="sha256:" + "a" * 64,
        scopes=("https://www.googleapis.com/auth/drive.file",),
    )
    assert "state-secret" in str(result.authorization_url)


def test_callback_exchanges_once_deposits_ciphertext_and_replays_result() -> None:
    service, provider, envelopes, _connections = _service()
    _start(service)

    first = service.complete(state="state-secret", code="one-time-code")
    replay = service.complete(state="state-secret", code="ignored-replay-code")

    assert replay == first
    assert len(provider.exchanges) == 1
    assert provider.exchanges[0][2] == "pkce-verifier"
    credential = envelopes.get_envelope(
        organization_id="org-member", secret_ref=first.secret_ref.handle
    )
    assert credential is not None
    assert CANARY not in credential.model_dump_json().encode()


@pytest.mark.parametrize("durable", [False, True])
def test_inflight_callback_replay_never_reenters_exchange(durable: bool) -> None:
    service, provider, _envelopes, connections = _service()
    if durable:
        service._sessions = SqlEnrollmentSessionRepository(connections._engine)
    _start(service)
    exchange = provider.exchange
    replay_attempted = False

    def exchange_with_replay(
        *, code: str, state: str, code_verifier: str, scopes: tuple[str, ...]
    ) -> OAuthGrant:
        nonlocal replay_attempted
        if not replay_attempted:
            replay_attempted = True
            with pytest.raises(EnrollmentError, match="already claimed"):
                service.complete(state=state, code="concurrent-callback")
        return exchange(
            code=code, state=state, code_verifier=code_verifier, scopes=scopes
        )

    provider.exchange = exchange_with_replay  # type: ignore[method-assign]
    first = service.complete(state="state-secret", code="original-code")
    assert len(provider.exchanges) == 1
    assert service.complete(state="state-secret", code="completed-replay") == first
    assert len(provider.exchanges) == 1


def test_state_mismatch_refuses_before_exchange() -> None:
    service, provider, _envelopes, _connections = _service()
    _start(service)
    with pytest.raises(EnrollmentError, match="unavailable"):
        service.complete(state="attacker-state", code="code")
    assert not provider.exchanges


def test_wrong_identity_refuses_and_never_stores_provider_credential() -> None:
    service, provider, envelopes, _connections = _service(email="other@example.com")
    _start(service)
    with pytest.raises(EnrollmentError, match="identity"):
        service.complete(state="state-secret", code="code")
    assert len(provider.exchanges) == 1
    assert not envelopes._records


def test_missing_scope_refuses_activation() -> None:
    service, _provider, _envelopes, _connections = _service(scopes=("openid",))
    _start(service)
    with pytest.raises(EnrollmentError, match="missing required"):
        service.complete(state="state-secret", code="code")


def test_expired_session_refuses_without_exchange() -> None:
    sessions = InMemoryEnrollmentSessionRepository()
    service, provider, _envelopes, _connections = _service()
    service._sessions = sessions
    _start(service)
    original = sessions._by_state[next(iter(sessions._by_state))]
    sessions._by_state[original.state_digest] = original.model_copy(
        update={"expires_at": NOW - timedelta(seconds=1)}
    )
    with pytest.raises(EnrollmentError, match="expired"):
        service.complete(state="state-secret", code="code")
    assert not provider.exchanges


def test_pkce_challenge_is_not_the_verifier() -> None:
    service, provider, _envelopes, _connections = _service()
    _start(service)
    _state, challenge, _scopes = provider.starts[0]
    assert challenge != "pkce-verifier"
    assert "pkce-verifier" not in challenge


def test_empty_scope_set_refuses_before_custody_or_provider() -> None:
    service, provider, envelopes, _connections = _service()
    with pytest.raises(EnrollmentError, match="explicit"):
        service.start(
            organization_id="org-member",
            account_id="account-member",
            expected_email="member@example.com",
            connector_revision="revision",
            scopes=(),
        )
    assert not provider.starts
    assert not envelopes._records


def test_provider_exchange_failure_is_sanitized_and_pkce_is_deleted() -> None:
    service, provider, envelopes, _connections = _service()
    _start(service)

    def fail(**_kwargs: object) -> OAuthGrant:
        raise RuntimeError(CANARY.decode())

    provider.exchange = fail  # type: ignore[method-assign]
    with pytest.raises(RuntimeError) as error:
        service.complete(state="state-secret", code="code")
    assert CANARY.decode() not in str(error.value)
    assert not envelopes._records


def test_google_adapter_uses_web_flow_and_serializes_grant(
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    calls: list[tuple[dict[str, object], tuple[str, ...], str, str | None]] = []

    class FakeFlow:
        credentials = SimpleNamespace(
            client_id="client-id",
            client_secret="client-secret",
            refresh_token="refresh-token",
            scopes=("scope-a",),
            token="access-token",
            token_uri="https://oauth2.googleapis.com/token",
        )
        redirect_uri = ""

        def authorization_url(self, **kwargs: object) -> tuple[str, str]:
            assert kwargs["code_challenge"] == "challenge"
            return "https://accounts.google.test/auth", "state"

        def fetch_token(self, *, code: str) -> None:
            assert code == "code"

    def from_client_config(
        config: dict[str, object],
        *,
        scopes: tuple[str, ...],
        state: str,
        code_verifier: str | None,
        autogenerate_code_verifier: bool,
    ) -> FakeFlow:
        assert not autogenerate_code_verifier
        calls.append((config, scopes, state, code_verifier))
        return FakeFlow()

    monkeypatch.setattr(
        "app.enrollment.oauth.Flow.from_client_config", from_client_config
    )
    adapter = GoogleWorkspaceOAuthClient(
        client_config={"web": {"client_id": "id"}},
        redirect_uri="https://connect.example/oauth/google/callback",
        identity_probe=lambda _credentials: (
            "google-subject",
            "member@example.com",
            "Member",
        ),
    )

    url = adapter.authorization_url(
        state="state", code_challenge="challenge", scopes=("scope-a",)
    )
    grant = adapter.exchange(
        code="code",
        state="state",
        code_verifier="verifier",
        scopes=("scope-a",),
    )

    assert url == "https://accounts.google.test/auth"
    assert calls[1][3] == "verifier"
    assert grant.email == "member@example.com"
    assert b"refresh-token" in grant.credential_material


def test_google_adapter_sanitizes_library_failure(
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    def fail(*_args: object, **_kwargs: object) -> None:
        raise RuntimeError(CANARY.decode())

    monkeypatch.setattr("app.enrollment.oauth.Flow.from_client_config", fail)
    adapter = GoogleWorkspaceOAuthClient(
        client_config={"web": {}},
        redirect_uri="https://connect.example/oauth/google/callback",
        identity_probe=lambda _credentials: ("subject", "email", "name"),
    )
    with pytest.raises(EnrollmentError, match="failed safely") as error:
        adapter.exchange(
            code="code",
            state="state",
            code_verifier="verifier",
            scopes=("scope-a",),
        )
    assert CANARY.decode() not in str(error.value)


def test_sql_enrollment_consumes_once_and_preserves_terminal_replay() -> None:
    engine = create_engine(
        "sqlite+pysqlite:///:memory:",
        connect_args={"check_same_thread": False},
        poolclass=StaticPool,
    )
    _ENGINES.append(engine)
    metadata.create_all(engine)
    repository = SqlEnrollmentSessionRepository(engine)
    session = EnrollmentSession(
        enrollment_id="enr_12345678",
        state_digest="sha256:" + "a" * 64,
        organization_id="org-member",
        account_id="account-member",
        expected_email="member@example.com",
        connector_revision="google.workspace@1",
        scopes=("drive.file",),
        pkce_ref=SecretRef(handle="zeoconnect:v1:12345678-1234-4234-9234-123456789012"),
        issued_at=NOW,
        expires_at=NOW + timedelta(minutes=10),
    )
    repository.create(session)

    consumed = repository.consume(state_digest=session.state_digest, now=NOW)
    with pytest.raises(EnrollmentError, match="already claimed"):
        SqlEnrollmentSessionRepository(engine).consume(
            state_digest=session.state_digest, now=NOW
        )
    assert consumed.status is EnrollmentStatus.CONSUMED
    assert consumed.pkce_ref.handle == session.pkce_ref.handle
    assert session.pkce_ref.handle not in consumed.model_dump_json()
    completed = repository.finish(
        organization_id=session.organization_id,
        enrollment_id=session.enrollment_id,
        status=EnrollmentStatus.COMPLETED,
        result_connection_id="con_google_12345678",
    )
    callback_replay = SqlEnrollmentSessionRepository(engine).consume(
        state_digest=session.state_digest, now=NOW
    )

    assert callback_replay == completed
    assert callback_replay.result_connection_id == "con_google_12345678"
    assert isinstance(repository, EnrollmentSessionRepository)


def test_sql_enrollment_expiry_refuses_without_exchange_state() -> None:
    engine = create_engine(
        "sqlite+pysqlite:///:memory:",
        connect_args={"check_same_thread": False},
        poolclass=StaticPool,
    )
    _ENGINES.append(engine)
    metadata.create_all(engine)
    repository = SqlEnrollmentSessionRepository(engine)
    session = EnrollmentSession(
        enrollment_id="enr_22345678",
        state_digest="sha256:" + "b" * 64,
        organization_id="org-member",
        account_id="account-member",
        expected_email="member@example.com",
        connector_revision="google.workspace@1",
        scopes=("drive.file",),
        pkce_ref=SecretRef(handle="zeoconnect:v1:22345678-1234-4234-9234-123456789012"),
        issued_at=NOW - timedelta(minutes=20),
        expires_at=NOW - timedelta(minutes=10),
    )
    repository.create(session)

    refused = repository.consume(state_digest=session.state_digest, now=NOW)

    assert refused.status is EnrollmentStatus.REFUSED
    assert (
        SqlEnrollmentSessionRepository(engine).consume(
            state_digest=session.state_digest, now=NOW
        )
        == refused
    )
    assert (
        repository.finish(
            organization_id=session.organization_id,
            enrollment_id=session.enrollment_id,
            status=EnrollmentStatus.COMPLETED,
            result_connection_id="must-not-replace-refusal",
        )
        == refused
    )


def test_sql_enrollment_refuses_duplicates_unknowns_and_invalid_finish() -> None:
    engine = create_engine(
        "sqlite+pysqlite:///:memory:",
        connect_args={"check_same_thread": False},
        poolclass=StaticPool,
    )
    _ENGINES.append(engine)
    metadata.create_all(engine)
    repository = SqlEnrollmentSessionRepository(engine)
    session = EnrollmentSession(
        enrollment_id="enr_32345678",
        state_digest="sha256:" + "c" * 64,
        organization_id="org-member",
        account_id="account-member",
        expected_email="member@example.com",
        connector_revision="google.workspace@1",
        scopes=("drive.file",),
        pkce_ref=SecretRef(handle="zeoconnect:v1:32345678-1234-4234-9234-123456789012"),
        issued_at=NOW,
        expires_at=NOW + timedelta(minutes=10),
    )
    repository.create(session)

    with pytest.raises(EnrollmentError, match="already"):
        repository.create(session)
    with pytest.raises(EnrollmentError, match="unavailable"):
        repository.consume(state_digest="sha256:" + "f" * 64, now=NOW)
    with pytest.raises(EnrollmentError, match="unavailable"):
        repository.finish(
            organization_id=session.organization_id,
            enrollment_id="enr_missing",
            status=EnrollmentStatus.COMPLETED,
            result_connection_id="con_missing",
        )
    with pytest.raises(EnrollmentError, match="transition"):
        repository.finish(
            organization_id=session.organization_id,
            enrollment_id=session.enrollment_id,
            status=EnrollmentStatus.COMPLETED,
            result_connection_id="con_too_early",
        )
    # Knowing an enrollment id is not knowing its tenant.
    with pytest.raises(EnrollmentError, match="unavailable"):
        repository.finish(
            organization_id="org-other",
            enrollment_id=session.enrollment_id,
            status=EnrollmentStatus.REFUSED,
            result_connection_id=None,
        )


def test_simultaneous_sql_claims_have_one_winner(tmp_path: Path) -> None:
    engine = create_engine(f"sqlite+pysqlite:///{tmp_path / 'enrollment.db'}")
    _ENGINES.append(engine)
    metadata.create_all(engine)
    service, _provider, _envelopes, _connections = _service()
    service._sessions = SqlEnrollmentSessionRepository(engine)
    _start(service)
    rendezvous = Barrier(2)
    thread_state = local()

    class RacingRepository(SqlEnrollmentSessionRepository):
        def _by_state(self, state_digest: str) -> EnrollmentSession | None:
            current = super()._by_state(state_digest)
            if not getattr(thread_state, "read_initial", False):
                thread_state.read_initial = True
                rendezvous.wait(timeout=5)
            return current

    def consume() -> EnrollmentSession | str:
        try:
            return RacingRepository(engine).consume(
                state_digest="sha256:" + hashlib.sha256(b"state-secret").hexdigest(),
                now=NOW,
            )
        except EnrollmentError as error:
            return str(error)

    with ThreadPoolExecutor(max_workers=2) as pool:
        futures = [pool.submit(consume) for _ in range(2)]
        results = [future.result(timeout=10) for future in futures]
    winners = [result for result in results if isinstance(result, EnrollmentSession)]
    assert len(winners) == 1
    assert winners[0].status is EnrollmentStatus.CONSUMED
    assert results.count("enrollment exchange already claimed") == 1


@pytest.mark.parametrize("durable", [False, True])
def test_exchange_failure_cannot_be_retried_by_callback(durable: bool) -> None:
    service, provider, _envelopes, connections = _service()
    if durable:
        service._sessions = SqlEnrollmentSessionRepository(connections._engine)
    _start(service)
    exchanges = 0

    def lose_response(**_kwargs: object) -> OAuthGrant:
        nonlocal exchanges
        exchanges += 1
        raise TimeoutError("response lost after provider accepted code")

    provider.exchange = lose_response  # type: ignore[method-assign]
    with pytest.raises(RuntimeError):
        service.complete(state="state-secret", code="one-use-code")
    with pytest.raises(EnrollmentError, match="already claimed"):
        service.complete(state="state-secret", code="one-use-code")
    assert exchanges == 1
```

## `tests/test_deployment.py`

sha256 `74cfb39afce74c671f3ee474b4837af3d6c02bf9a61da9213e7106d87d6137a6` · 161 lines

```python
"""Deployment configuration and release-instrument proofs."""

from __future__ import annotations

import importlib.util
from pathlib import Path
from types import ModuleType
from typing import cast
from unittest.mock import MagicMock

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import Engine, create_engine
from sqlalchemy.pool import NullPool

from app.config import Environment, RuntimeProfile, Settings
from app.database import create_broker_database_engine, create_database_engine
from app.main import create_app


def _release_module() -> ModuleType:
    path = Path(__file__).parents[1] / "scripts" / "deploy_release_v2.py"
    spec = importlib.util.spec_from_file_location("deploy_release_v2", path)
    assert spec is not None and spec.loader is not None
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def _production(**updates: object) -> Settings:
    values: dict[str, object] = {
        "environment": Environment.PRODUCTION,
        "base_url": "https://connect.zeroemployee.org",
        "database_url": (
            "postgresql+psycopg://postgres.project:password@pool:6543/postgres"
        ),
        "supabase_project_ref": "project",
        "session_secret_ref": "session-vault-id",
        "authorization_signing_ref": "signing-vault-id",
        "google_login_client_ref": "login-vault-id",
        "google_workspace_client_ref": "workspace-vault-id",
    }
    values.update(updates)
    return Settings.model_validate(values)


def test_production_uses_supavisor_without_a_process_pool() -> None:
    settings = _production()
    engine = create_database_engine(settings)
    try:
        assert isinstance(engine.pool, NullPool)
        assert engine.url.port == 6543
    finally:
        engine.dispose()


def test_broker_engine_is_unavailable_to_web_and_uses_a_distinct_identity() -> None:
    with pytest.raises(RuntimeError, match="unavailable to the web"):
        create_broker_database_engine(_production())
    settings = _production(
        runtime_profile=RuntimeProfile.BROKER,
        broker_database_url=(
            "postgresql+psycopg://broker.project:password@pool:6543/postgres"
        ),
    )
    engine = create_broker_database_engine(settings)
    try:
        assert isinstance(engine.pool, NullPool)
        assert engine.url.username == "broker.project"
    finally:
        engine.dispose()


def test_production_refuses_direct_postgres_and_missing_supabase_identity() -> None:
    with pytest.raises(RuntimeError, match="Supavisor"):
        _production(
            database_url="postgresql+psycopg://postgres:password@db:5432/postgres"
        ).assert_production_ready()
    with pytest.raises(RuntimeError, match="supabase_project_ref"):
        _production(supabase_project_ref=None).assert_production_ready()


def test_release_environment_gate_is_fail_closed() -> None:
    release = _release_module()
    source = "\n".join(
        [
            "ZEOCONNECT_ENVIRONMENT=production",
            "ZEOCONNECT_BASE_URL=https://connect.zeroemployee.org",
            "ZEOCONNECT_DATABASE_URL=postgresql+psycopg://u:p@pool:6543/postgres",
            "ZEOCONNECT_SUPABASE_PROJECT_REF=expected",
            "ZEOCONNECT_SESSION_SECRET_REF=session",
            "ZEOCONNECT_AUTHORIZATION_SIGNING_REF=signing",
            "ZEOCONNECT_GOOGLE_LOGIN_CLIENT_REF=login",
            "ZEOCONNECT_GOOGLE_WORKSPACE_CLIENT_REF=workspace",
            "ZEOCONNECT_CREDENTIAL_ADMISSION_ENABLED=true",
            "ZEOCONNECT_ALPHA_EMAILS=member@example.com",
        ]
    )
    values = release.parse_dotenv(source)
    release.assert_environment(values, "expected")
    values.pop("ZEOCONNECT_SESSION_SECRET_REF")
    with pytest.raises(release.ReleaseRefusal, match="SESSION_SECRET_REF"):
        release.assert_environment(values, "expected")


def test_project_selection_is_deterministic() -> None:
    release = _release_module()
    organizations = [{"slug": "first"}, {"slug": "second"}]
    with pytest.raises(release.ReleaseRefusal, match="DEPLOY_SUPABASE_ORG_SLUG"):
        release.select_organization(organizations, "")
    assert release.select_organization(organizations, "second") == "second"


def test_pooler_url_injects_password_without_logging_it() -> None:
    release = _release_module()
    url = release.runtime_database_url(
        [
            {
                "database_type": "PRIMARY",
                "pool_mode": "transaction",
                "connection_string": (
                    "postgresql://postgres.project:[YOUR-PASSWORD]"
                    "@aws-0-eu-west-2.pooler.supabase.com:6543/postgres"
                ),
            }
        ],
        "a password/with symbols",
    )
    assert url.startswith("postgresql+psycopg://")
    assert "a%20password%2Fwith%20symbols" in url
    assert "[YOUR-PASSWORD]" not in url


def test_vercel_entrypoint_checks_the_database() -> None:
    engine = create_engine("sqlite+pysqlite:///:memory:")
    try:
        with TestClient(create_app(database_engine=engine)) as client:
            assert client.get("/").json() == {
                "service": "zeoconnect",
                "status": "alpha",
            }
            assert client.get("/healthz").json() == {
                "status": "ok",
                "database": "supabase",
            }
    finally:
        engine.dispose()


def test_vercel_entrypoint_fails_closed_when_database_is_unavailable() -> None:
    engine = MagicMock(spec=Engine)
    engine.connect.side_effect = RuntimeError("credential-canary must not escape")
    with TestClient(create_app(database_engine=cast(Engine, engine))) as client:
        response = client.get("/healthz")
        assert response.status_code == 503
        assert response.json() == {"detail": "database unavailable"}


def test_broker_entrypoint_requires_explicit_service_composition() -> None:
    with pytest.raises(RuntimeError, match="explicitly composed"):
        create_app(settings=Settings(runtime_profile=RuntimeProfile.BROKER))
```


# E. The role verifier that cannot be run here

## `scripts/verify_custody_roles.py`

sha256 `2b4f5af3e7711b106f71ae049a949e4b70ac15735e8b082c736ec5c4338d013e` · 135 lines

```python
"""Behaviorally verify custody roles against a disposable local Supabase DB."""

from __future__ import annotations

import json
import os
from urllib.parse import urlparse

import psycopg

ROLES = (
    "zeoconnect_web",
    "zeoconnect_broker",
    "zeoconnect_migrator",
    "anon",
    "authenticated",
    "service_role",
)
FUNCTIONS = (
    "private.zeoconnect_store_dek(bytea,bytea)",
    "private.zeoconnect_unwrap_dek(uuid,bytea)",
    "private.zeoconnect_revoke_dek(uuid,bytea)",
)


def _dsn() -> str:
    value = os.environ.get("ZEOCONNECT_CUSTODY_TEST_DATABASE_URL", "")
    host = urlparse(value).hostname
    if host not in {"127.0.0.1", "localhost"}:
        raise RuntimeError(
            "custody role verification requires disposable local Supabase"
        )
    return value


def _assert_privileges(cursor: psycopg.Cursor[tuple[object, ...]]) -> None:
    cursor.execute("select pg_catalog.to_regclass('public.credential_refs')")
    if (cursor.fetchone() or ("unexpected",))[0] is not None:
        raise AssertionError("superseded direct-secret table still exists")
    for role in ROLES:
        if role.startswith("zeoconnect_"):
            cursor.execute(
                "select rolcanlogin, rolsuper, rolbypassrls "
                "from pg_catalog.pg_roles where rolname = %s",
                (role,),
            )
            if cursor.fetchone() != (False, False, False):
                raise AssertionError(f"custody role is overprivileged: {role}")
        cursor.execute(
            "select has_table_privilege(%s, "
            "'vault.decrypted_secrets', 'select'), "
            "has_table_privilege(%s, 'public.credential_envelopes', 'select')",
            (role, role),
        )
        vault_view, envelopes = cursor.fetchone() or (None, None)
        cursor.execute(
            "select "
            + ", ".join("has_function_privilege(%s, %s, 'execute')" for _ in FUNCTIONS),
            tuple(value for function in FUNCTIONS for value in (role, function)),
        )
        function_access = cursor.fetchone()
        expected_functions = (
            (True, True, True)
            if role == "zeoconnect_broker"
            else (
                False,
                False,
                False,
            )
        )
        if function_access != expected_functions:
            raise AssertionError(f"unexpected custody function privilege for {role}")
        if envelopes != (role == "zeoconnect_broker"):
            raise AssertionError(f"unexpected envelope privilege for {role}")
        if (
            role in {"zeoconnect_web", "zeoconnect_broker", "anon", "authenticated"}
            and vault_view is not False
        ):
            raise AssertionError(f"{role} can read decrypted Vault material")


def _exercise_broker(cursor: psycopg.Cursor[tuple[object, ...]]) -> None:
    binding = json.dumps(
        {
            "connection_id": "con-custody-proof",
            "credential_kind": "oauth",
            "custody_schema": 1,
            "organization_id": "org-custody-proof",
            "provider": "google",
            "version": 1,
        },
        sort_keys=True,
        separators=(",", ":"),
    ).encode()
    wrong_binding = binding.replace(b"org-custody-proof", b"org-other-proof")
    data_key = b"k" * 32

    cursor.execute("grant zeoconnect_broker to postgres")
    cursor.execute("set role zeoconnect_broker")
    cursor.execute("select private.zeoconnect_store_dek(%s, %s)", (data_key, binding))
    dek_ref = (cursor.fetchone() or (None,))[0]
    cursor.execute("select private.zeoconnect_unwrap_dek(%s, %s)", (dek_ref, binding))
    if (cursor.fetchone() or (None,))[0] != data_key:
        raise AssertionError("broker could not redeem the exact bound DEK")
    cursor.execute(
        "select private.zeoconnect_unwrap_dek(%s, %s)", (dek_ref, wrong_binding)
    )
    if (cursor.fetchone() or (None,))[0] is not None:
        raise AssertionError("associated-data substitution redeemed a DEK")
    cursor.execute("select private.zeoconnect_revoke_dek(%s, %s)", (dek_ref, binding))
    if (cursor.fetchone() or (False,))[0] is not True:
        raise AssertionError("broker could not revoke the bound DEK")
    cursor.execute("select private.zeoconnect_unwrap_dek(%s, %s)", (dek_ref, binding))
    if (cursor.fetchone() or (None,))[0] is not None:
        raise AssertionError("revoked DEK remained redeemable")
    cursor.execute("reset role")
    cursor.execute(
        "select action from private.custody_access_events "
        "where organization_id = 'org-custody-proof' order by sequence"
    )
    if [row[0] for row in cursor.fetchall()] != ["store", "unwrap", "revoke"]:
        raise AssertionError("custody access evidence is incomplete")


def main() -> None:
    with psycopg.connect(_dsn()) as connection:
        with connection.cursor() as cursor:
            _assert_privileges(cursor)
            _exercise_broker(cursor)
        connection.rollback()
    print("custody role verification passed against disposable local Supabase")


if __name__ == "__main__":
    main()
```


# F. Delta since the reviewed head `e26034e41d71..28f1b3f17017`

````diff
 CHANGELOG.md                                       |  42 +++
 README.md                                          |   6 +-
 app/broker/approvals.py                            |  11 +-
 app/broker/artifacts.py                            |   5 +-
 app/broker/execution_store.py                      |  60 ++--
 app/connections/repository.py                      |  11 +-
 app/connectors/kit_observation.py                  |   5 +-
 app/connectors/newsletter.py                       |   9 +-
 app/enrollment/oauth.py                            |   7 +
 app/enrollment/repository.py                       |  36 +-
 app/identity/repository.py                         |  51 ++-
 app/main.py                                        |  37 +-
 app/runtime_identity.py                            | 152 ++++++++
 app/tenancy.py                                     |  85 +++++
 ...0000_runtime_identities_and_tenant_policies.sql | 195 +++++++++++
 tests/test_devices.py                              |  34 ++
 tests/test_enrollment.py                           |  12 +
 tests/test_runtime_identity.py                     | 383 +++++++++++++++++++++
 18 files changed, 1070 insertions(+), 71 deletions(-)

diff --git a/CHANGELOG.md b/CHANGELOG.md
index ba50b87..cfacdee 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -12,6 +12,48 @@ or authorize the admission of customer credentials.
 
 ## [Unreleased]
 
+### Runtime identities and row security for the tables that had none
+
+Found by a security inventory, not by a failure: sixteen tables (connections,
+device grants and pairings, approvals, artifacts, OAuth enrollment sessions and
+the ten Broker journals) had row-level security enabled with **no policy and no
+grant to either runtime role**, their repositories bound no tenant, and nothing
+in the repository caused a process to assume the restricted roles at all. Two
+newsletter policies were `using (true)`.
+
+- **Login identities designed for the transaction pooler.** `zeoconnect_web_login`
+  and `zeoconnect_broker_login` hold their privileges by inherited membership in
+  exactly one runtime role, so no `SET ROLE` exists to be lost or leaked between
+  pooled transactions. They are created `NOLOGIN` with no password; enabling
+  one is an operator act outside this repository.
+- **Tenant policies and least-privilege grants** for all sixteen tables, the two
+  newsletter tables tenant-scoped, and `FORCE ROW LEVEL SECURITY` on every
+  public table. Lookups that arrive with no tenant (a device bearer token, an
+  OAuth state, a pairing code) may read exactly the row whose stored digest
+  equals a transaction-local digest, `SELECT` only; the write that follows is
+  made under the tenant that read returned.
+- **Every statement on those tables now runs in a transaction that binds its
+  scope first** (`app/tenancy.py`), reads included. A device grant can no
+  longer be replaced across tenants, and finishing an OAuth enrollment needs
+  its tenant, not only its id.
+- **The production application fails closed.** Before serving anything but `/`,
+  health included, it asks the database who it is: the expected login, no
+  superuser, `BYPASSRLS`, role- or database-creation, replication, custody-owner
+  or migrator membership, no Vault usage, no `SET ROLE` in effect, membership
+  in its own runtime role and not the other, and no read access across the
+  profile boundary. A pass is trusted for five minutes; a refusal never. This
+  replaces nothing in `assert_production_ready`, whose URL comparison remains a
+  string inequality.
+- **Consequence for deployment, deliberately:** a production deployment made by
+  the current deploy script connects as the project's primary database user
+  and **will now answer 503 `runtime identity refused`** until the login roles
+  are enabled and the runtime URLs use them. The deploy script is unchanged.
+- **Limits.** Row security is a layer against bugs and injection in a
+  well-behaved process. `FORCE` binds table owners, never superusers or
+  `BYPASSRLS` roles, and a process that chooses the tenant setting can name any
+  tenant within its role's grants. **No statement in the migration, and no
+  policy, grant or probe here, has run against PostgreSQL.**
+
 ### Revolut Business read path: assisted enrollment service
 
 - `RevolutEnrollmentService`, service layer only, with **no routes**: it is the
diff --git a/README.md b/README.md
index 21fde0f..a53ba1f 100644
--- a/README.md
+++ b/README.md
@@ -107,7 +107,11 @@ never be written to `.env` or `.env.deploy`.
 The default Web deployment remains the foundation health surface. The entrypoint
 now mounts the real member API when `create_app` receives explicit `ApiServices`
 under the Broker profile. A Broker startup without those services refuses; a Web
-startup supplied with them also refuses. Deployment must provision the distinct
+startup supplied with them also refuses. In production the application also
+refuses every route but `/` until the database confirms that the process holds
+its profile's restricted login (`zeoconnect_web_login` or
+`zeoconnect_broker_login`) and nothing more; the deploy script does not yet
+provision those logins, so a deployment it produces refuses. Deployment must provision the distinct
 identities and compose the SQL repositories, broker, custody and trusted member
 browser flow before an end-to-end member alpha can be accepted. Health checks do
 not certify that flow.
diff --git a/app/broker/approvals.py b/app/broker/approvals.py
index 6eeaa87..1302014 100644
--- a/app/broker/approvals.py
+++ b/app/broker/approvals.py
@@ -14,6 +14,7 @@ from app.broker.member import (
     MemberBrokerError,
 )
 from app.broker.schema import approvals
+from app.tenancy import tenant
 
 
 class SqlApprovalRepository:
@@ -24,7 +25,7 @@ class SqlApprovalRepository:
 
     def create_or_get(self, approval: ApprovalRecord) -> ApprovalRecord:
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, approval.organization_id) as transaction:
                 transaction.execute(insert(approvals).values(_values(approval)))
             return approval
         except IntegrityError:
@@ -81,7 +82,7 @@ class SqlApprovalRepository:
             )
             .values(_values(decided))
         )
-        with self._engine.begin() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             result = transaction.execute(statement)
         if result.rowcount != 1:
             raise MemberBrokerError("approval is unavailable")
@@ -131,7 +132,7 @@ class SqlApprovalRepository:
             )
             .values(_values(consumed))
         )
-        with self._engine.begin() as transaction:
+        with tenant(self._engine, approval.organization_id) as transaction:
             result = transaction.execute(statement)
         if result.rowcount != 1:
             raise MemberBrokerError("approval is unavailable")
@@ -146,7 +147,7 @@ class SqlApprovalRepository:
                 approvals.c.account_id == account_id,
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             document = transaction.execute(statement).scalar_one_or_none()
         return ApprovalRecord.model_validate(document) if document is not None else None
 
@@ -166,7 +167,7 @@ class SqlApprovalRepository:
                 approvals.c.idempotency_key == idempotency_key,
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             document = transaction.execute(statement).scalar_one_or_none()
         return ApprovalRecord.model_validate(document) if document is not None else None
 
diff --git a/app/broker/artifacts.py b/app/broker/artifacts.py
index 63c2029..d66aa30 100644
--- a/app/broker/artifacts.py
+++ b/app/broker/artifacts.py
@@ -24,6 +24,7 @@ from sqlalchemy.exc import IntegrityError
 from zeo_core.contracts.connections import ObservationArtifact, ObservationArtifactRef
 
 from app.connections.schema import metadata
+from app.tenancy import tenant
 
 
 class ArtifactError(RuntimeError):
@@ -115,7 +116,7 @@ class SqlArtifactStore:
             expires_at=now + timedelta(minutes=15),
         )
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, organization_id) as transaction:
                 transaction.execute(
                     insert(artifacts).values(
                         artifact_id=record.artifact_id,
@@ -144,7 +145,7 @@ class SqlArtifactStore:
                 artifacts.c.artifact_id == artifact_id,
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             row = transaction.execute(statement).one_or_none()
         if row is None:
             raise ArtifactError("artifact is unavailable")
diff --git a/app/broker/execution_store.py b/app/broker/execution_store.py
index 0022246..1a33187 100644
--- a/app/broker/execution_store.py
+++ b/app/broker/execution_store.py
@@ -45,6 +45,7 @@ from app.broker.kernel_schema import (
     observation_receipts,
     observations,
 )
+from app.tenancy import tenant
 
 
 class SqlBrokerExecutionStore:
@@ -76,7 +77,7 @@ class SqlBrokerExecutionStore:
             kernel_connections.c.connection_id == str(connection.connection_id),
         )
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 result = transaction.execute(
                     update(kernel_connections).where(where).values(document=document)
                 )
@@ -100,12 +101,13 @@ class SqlBrokerExecutionStore:
         self, *, organization_id: OrganizationId, connection_id: ConnectionId
     ) -> Connection | None:
         document = self._scalar_document(
+            str(organization_id),
             select(kernel_connections.c.document).where(
                 and_(
                     kernel_connections.c.organization_id == str(organization_id),
                     kernel_connections.c.connection_id == str(connection_id),
                 )
-            )
+            ),
         )
         return Connection.model_validate(document) if document is not None else None
 
@@ -118,7 +120,7 @@ class SqlBrokerExecutionStore:
             connector_revisions.c.revision_id == str(revision.revision_id),
         )
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 existing = transaction.execute(
                     select(connector_revisions.c.document)
                     .where(where)
@@ -149,12 +151,13 @@ class SqlBrokerExecutionStore:
         revision_id: ConnectorRevisionId,
     ) -> ConnectorRevision | None:
         document = self._scalar_document(
+            str(organization_id),
             select(connector_revisions.c.document).where(
                 and_(
                     connector_revisions.c.organization_id == str(organization_id),
                     connector_revisions.c.revision_id == str(revision_id),
                 )
-            )
+            ),
         )
         return (
             ConnectorRevision.model_validate(document) if document is not None else None
@@ -165,7 +168,7 @@ class SqlBrokerExecutionStore:
     ) -> None:
         self._require_scope(organization_id, execution.organization_id, "execution")
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 self._save_execution(transaction, organization_id, execution)
         except IntegrityError:
             raise ConnectionStoreError(
@@ -212,12 +215,13 @@ class SqlBrokerExecutionStore:
         self, *, organization_id: OrganizationId, execution_id: ExecutionId
     ) -> Execution | None:
         document = self._scalar_document(
+            str(organization_id),
             select(executions.c.document).where(
                 and_(
                     executions.c.organization_id == str(organization_id),
                     executions.c.execution_id == str(execution_id),
                 )
-            )
+            ),
         )
         return Execution.model_validate(document) if document is not None else None
 
@@ -231,6 +235,7 @@ class SqlBrokerExecutionStore:
         idempotency_key: str,
     ) -> Execution | None:
         document = self._scalar_document(
+            str(organization_id),
             select(executions.c.document).where(
                 and_(
                     executions.c.organization_id == str(organization_id),
@@ -239,7 +244,7 @@ class SqlBrokerExecutionStore:
                     executions.c.operation_id == operation_id,
                     executions.c.idempotency_key == idempotency_key,
                 )
-            )
+            ),
         )
         return Execution.model_validate(document) if document is not None else None
 
@@ -255,7 +260,7 @@ class SqlBrokerExecutionStore:
         if execution.state is not ExecutionState.CREATED:
             raise ConnectionStoreError("claimed execution must start at CREATED")
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 transaction.execute(
                     insert(authorization_nonces).values(
                         organization_id=str(organization_id),
@@ -303,7 +308,7 @@ class SqlBrokerExecutionStore:
             )
             .order_by(execution_history.c.sequence)
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, str(organization_id)) as transaction:
             documents = transaction.execute(statement).scalars().all()
         return tuple(Execution.model_validate(item) for item in documents)
 
@@ -312,7 +317,7 @@ class SqlBrokerExecutionStore:
     ) -> None:
         self._require_scope(organization_id, receipt.organization_id, "receipt")
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 self._validate_receipt(transaction, receipt)
                 transaction.execute(
                     insert(execution_receipts).values(_receipt_values(receipt))
@@ -333,7 +338,7 @@ class SqlBrokerExecutionStore:
             )
             .order_by(execution_receipts.c.sequence)
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, str(organization_id)) as transaction:
             documents = transaction.execute(statement).scalars().all()
         return tuple(ExecutionReceipt.model_validate(item) for item in documents)
 
@@ -345,7 +350,7 @@ class SqlBrokerExecutionStore:
         evidence_ref: ConfirmationEvidenceRef,
     ) -> None:
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 self._require_execution(transaction, organization_id, execution_id)
                 transaction.execute(
                     insert(evidence_references).values(
@@ -366,7 +371,7 @@ class SqlBrokerExecutionStore:
                 evidence_references.c.execution_id == str(execution_id),
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, str(organization_id)) as transaction:
             values = transaction.execute(statement).scalars().all()
         return tuple(ConfirmationEvidenceRef(value=item) for item in values)
 
@@ -403,7 +408,7 @@ class SqlBrokerExecutionStore:
             confirmation_digest=confirmation_digest,
         )
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 self._require_execution(transaction, organization_id, execution_id)
                 self._insert_confirmation_evidence(transaction, evidence)
         except IntegrityError:
@@ -426,7 +431,7 @@ class SqlBrokerExecutionStore:
                 confirmation_evidence.c.evidence_ref == str(evidence_ref),
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, str(organization_id)) as transaction:
             row = transaction.execute(statement).one_or_none()
         if row is None:
             return None
@@ -448,7 +453,7 @@ class SqlBrokerExecutionStore:
     ) -> None:
         self._validate_outcome_context(organization_id, execution, receipt, evidence)
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 where = and_(
                     executions.c.organization_id == str(organization_id),
                     executions.c.execution_id == str(execution.execution_id),
@@ -499,7 +504,7 @@ class SqlBrokerExecutionStore:
                 authorization_nonces.c.nonce == nonce,
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, str(organization_id)) as transaction:
             return transaction.execute(statement).first() is not None
 
     def record_authorization_nonce(
@@ -510,7 +515,7 @@ class SqlBrokerExecutionStore:
         recorded_at: datetime,
     ) -> None:
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 transaction.execute(
                     insert(authorization_nonces).values(
                         organization_id=str(organization_id),
@@ -525,12 +530,13 @@ class SqlBrokerExecutionStore:
         self, *, organization_id: OrganizationId, observation_id: ObservationId
     ) -> ObservationRecord | None:
         document = self._scalar_document(
+            str(organization_id),
             select(observations.c.document).where(
                 and_(
                     observations.c.organization_id == str(organization_id),
                     observations.c.observation_id == str(observation_id),
                 )
-            )
+            ),
         )
         return (
             ObservationRecord.model_validate(document) if document is not None else None
@@ -546,6 +552,7 @@ class SqlBrokerExecutionStore:
         idempotency_key: IdempotencyKey,
     ) -> ObservationRecord | None:
         document = self._scalar_document(
+            str(organization_id),
             select(observations.c.document).where(
                 and_(
                     observations.c.organization_id == str(organization_id),
@@ -554,7 +561,7 @@ class SqlBrokerExecutionStore:
                     observations.c.operation_id == operation_id,
                     observations.c.idempotency_key == str(idempotency_key),
                 )
-            )
+            ),
         )
         return (
             ObservationRecord.model_validate(document) if document is not None else None
@@ -572,7 +579,7 @@ class SqlBrokerExecutionStore:
         if observation.state is not ObservationState.CLAIMED:
             raise ConnectionStoreError("new observation must start CLAIMED")
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 transaction.execute(
                     insert(authorization_nonces).values(
                         organization_id=str(organization_id),
@@ -607,7 +614,7 @@ class SqlBrokerExecutionStore:
     ) -> None:
         self._validate_observation_context(organization_id, observation, receipt)
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 where = and_(
                     observations.c.organization_id == str(organization_id),
                     observations.c.observation_id == str(observation.observation_id),
@@ -644,12 +651,13 @@ class SqlBrokerExecutionStore:
         self, *, organization_id: OrganizationId, observation_id: ObservationId
     ) -> ObservationReceipt | None:
         document = self._scalar_document(
+            str(organization_id),
             select(observation_receipts.c.document).where(
                 and_(
                     observation_receipts.c.organization_id == str(organization_id),
                     observation_receipts.c.observation_id == str(observation_id),
                 )
-            )
+            ),
         )
         return (
             ObservationReceipt.model_validate(document)
@@ -806,8 +814,10 @@ class SqlBrokerExecutionStore:
         if receipt.final_state is not observation.state:
             raise ConnectionStoreError("observation receipt state mismatch")
 
-    def _scalar_document(self, statement: Executable) -> object | None:
-        with self._engine.connect() as transaction:
+    def _scalar_document(
+        self, organization_id: str, statement: Executable
+    ) -> object | None:
+        with tenant(self._engine, str(organization_id)) as transaction:
             return cast(
                 object | None, transaction.execute(statement).scalar_one_or_none()
             )
diff --git a/app/connections/repository.py b/app/connections/repository.py
index d44ada5..72bd0fe 100644
--- a/app/connections/repository.py
+++ b/app/connections/repository.py
@@ -9,6 +9,7 @@ from sqlalchemy.exc import IntegrityError
 
 from app.connections.models import ConnectionRecord, ConnectionStatus
 from app.connections.schema import connections
+from app.tenancy import tenant
 
 
 class ConnectionRepositoryError(RuntimeError):
@@ -49,7 +50,7 @@ class SqlConnectionRepository:
 
     def create(self, connection: ConnectionRecord) -> None:
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, connection.organization_id) as transaction:
                 transaction.execute(insert(connections).values(_values(connection)))
         except IntegrityError:
             raise ConnectionRepositoryError("connection already exists") from None
@@ -63,7 +64,7 @@ class SqlConnectionRepository:
                 connections.c.connection_id == connection_id,
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             document = transaction.execute(statement).scalar_one_or_none()
         return (
             ConnectionRecord.model_validate(document) if document is not None else None
@@ -82,7 +83,7 @@ class SqlConnectionRepository:
             )
             .order_by(connections.c.created_at, connections.c.connection_id)
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             documents = transaction.execute(statement).scalars().all()
         return tuple(ConnectionRecord.model_validate(item) for item in documents)
 
@@ -97,7 +98,7 @@ class SqlConnectionRepository:
             )
             .values(_values(connection))
         )
-        with self._engine.begin() as transaction:
+        with tenant(self._engine, connection.organization_id) as transaction:
             result = transaction.execute(statement)
         if result.rowcount != 1:
             raise ConnectionRepositoryError("connection is unavailable")
@@ -116,7 +117,7 @@ class SqlConnectionRepository:
             )
             .values(_values(connection))
         )
-        with self._engine.begin() as transaction:
+        with tenant(self._engine, connection.organization_id) as transaction:
             return transaction.execute(statement).rowcount == 1
 
 
diff --git a/app/connectors/kit_observation.py b/app/connectors/kit_observation.py
index 950d8a6..14be0db 100644
--- a/app/connectors/kit_observation.py
+++ b/app/connectors/kit_observation.py
@@ -20,6 +20,7 @@ from zeo_core.integrations.kit.client import KitClient
 from app.connections.schema import metadata
 from app.connectors.newsletter import newsletter_results
 from app.custody import CredentialCustody
+from app.tenancy import tenant
 
 KIT_INSPECT = "kit.newsletter.inspect_draft"
 
@@ -89,7 +90,7 @@ class KitDraftObserver:
         if str(request.operation_id) != KIT_INSPECT:
             raise ValueError("Unexpected Kit observation operation")
         query = KitInspectionRequest.model_validate_json(request.request_body)
-        with self.engine.connect() as connection:
+        with tenant(self.engine, str(request.organization_id)) as connection:
             saved = connection.execute(
                 select(newsletter_results.c.document).where(
                     newsletter_results.c.organization_id
@@ -151,7 +152,7 @@ class KitDraftObserver:
             if document.get("public") is False and document.get("send_at") is None
             else "requires_review",
         }
-        with self.engine.begin() as connection:
+        with tenant(self.engine, str(request.organization_id)) as connection:
             connection.execute(
                 insert(kit_observations).values(
                     observation_id=result["observation_ref"],
diff --git a/app/connectors/newsletter.py b/app/connectors/newsletter.py
index 844c9de..b27584c 100644
--- a/app/connectors/newsletter.py
+++ b/app/connectors/newsletter.py
@@ -26,6 +26,7 @@ from zeo_core.integrations.kit.models import BroadcastDraft
 
 from app.connections.schema import metadata
 from app.custody import CredentialCustody
+from app.tenancy import tenant
 
 HUBSPOT_DRAFT = "hubspot.newsletter.create_draft"
 KIT_DRAFT = "kit.newsletter.create_draft"
@@ -147,7 +148,7 @@ class NewsletterDraftDispatcher:
         # A durable dispatch marker precedes all provider effects. A crash anywhere
         # after this point cannot grant a second create, even outside kernel replay.
         try:
-            with self.engine.begin() as connection:
+            with tenant(self.engine, str(request.organization_id)) as connection:
                 connection.execute(
                     insert(newsletter_results).values(
                         organization_id=str(request.organization_id),
@@ -176,7 +177,7 @@ class NewsletterDraftDispatcher:
             ),
         )
         # Persist a sanitized remote identity before allowing kernel confirmation.
-        with self.engine.begin() as connection:
+        with tenant(self.engine, str(request.organization_id)) as connection:
             connection.execute(
                 update(newsletter_results)
                 .where(
@@ -204,7 +205,7 @@ class NewsletterDraftDispatcher:
         execution_id: str,
         request_digest: str,
     ) -> dict[str, Any]:
-        with self.engine.connect() as connection:
+        with tenant(self.engine, organization_id) as connection:
             row = connection.execute(
                 select(newsletter_results.c.document).where(
                     newsletter_results.c.organization_id == organization_id,
@@ -228,7 +229,7 @@ class NewsletterReconciler:
 
     def reconcile(self, request: EffectDispatchRequest) -> ReconciliationResult:
         if self.engine is not None:
-            with self.engine.connect() as connection:
+            with tenant(self.engine, str(request.organization_id)) as connection:
                 saved = connection.execute(
                     select(newsletter_results.c.document).where(
                         newsletter_results.c.organization_id
diff --git a/app/enrollment/oauth.py b/app/enrollment/oauth.py
index cdb4042..823a668 100644
--- a/app/enrollment/oauth.py
+++ b/app/enrollment/oauth.py
@@ -89,6 +89,7 @@ class EnrollmentSessionRepository(Protocol):
     def finish(
         self,
         *,
+        organization_id: str,
         enrollment_id: str,
         status: EnrollmentStatus,
         result_connection_id: str | None,
@@ -132,6 +133,7 @@ class InMemoryEnrollmentSessionRepository:
     def finish(
         self,
         *,
+        organization_id: str,
         enrollment_id: str,
         status: EnrollmentStatus,
         result_connection_id: str | None,
@@ -141,6 +143,8 @@ class InMemoryEnrollmentSessionRepository:
             if state_digest is None:
                 raise EnrollmentError("enrollment is unavailable")
             current = self._by_state[state_digest]
+            if current.organization_id != organization_id:
+                raise EnrollmentError("enrollment is unavailable")
             if current.status not in {
                 EnrollmentStatus.CONSUMED,
                 EnrollmentStatus.COMPLETED,
@@ -288,6 +292,7 @@ class OAuthEnrollmentService:
             raise
         if grant.email.lower() != session.expected_email:
             self._sessions.finish(
+                organization_id=session.organization_id,
                 enrollment_id=session.enrollment_id,
                 status=EnrollmentStatus.REFUSED,
                 result_connection_id=None,
@@ -298,6 +303,7 @@ class OAuthEnrollmentService:
             raise EnrollmentError("connected identity does not match signed-in member")
         if not set(session.scopes).issubset(grant.granted_scopes):
             self._sessions.finish(
+                organization_id=session.organization_id,
                 enrollment_id=session.enrollment_id,
                 status=EnrollmentStatus.REFUSED,
                 result_connection_id=None,
@@ -335,6 +341,7 @@ class OAuthEnrollmentService:
         try:
             self._connections.create(connection)
             self._sessions.finish(
+                organization_id=session.organization_id,
                 enrollment_id=session.enrollment_id,
                 status=EnrollmentStatus.COMPLETED,
                 result_connection_id=connection_id,
diff --git a/app/enrollment/repository.py b/app/enrollment/repository.py
index 2d9d686..9a4f12f 100644
--- a/app/enrollment/repository.py
+++ b/app/enrollment/repository.py
@@ -10,6 +10,7 @@ from sqlalchemy.sql.base import Executable
 
 from app.enrollment.oauth import EnrollmentError, EnrollmentSession, EnrollmentStatus
 from app.enrollment.schema import enrollment_sessions
+from app.tenancy import ENROLLMENT_STATE_DIGEST, TENANT, scoped, tenant
 
 
 class SqlEnrollmentSessionRepository:
@@ -20,7 +21,7 @@ class SqlEnrollmentSessionRepository:
 
     def create(self, session: EnrollmentSession) -> None:
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, session.organization_id) as transaction:
                 transaction.execute(
                     insert(enrollment_sessions).values(_values(session))
                 )
@@ -45,13 +46,17 @@ class SqlEnrollmentSessionRepository:
             update(enrollment_sessions)
             .where(
                 and_(
+                    # The callback arrives with no tenant. The digest lookup
+                    # above may only READ; the write is scoped to the tenant
+                    # that read named, like every other write.
+                    enrollment_sessions.c.organization_id == current.organization_id,
                     enrollment_sessions.c.state_digest == state_digest,
                     enrollment_sessions.c.status == EnrollmentStatus.PENDING.value,
                 )
             )
             .values(_values(replacement))
         )
-        with self._engine.begin() as transaction:
+        with tenant(self._engine, current.organization_id) as transaction:
             result = transaction.execute(statement)
         if result.rowcount == 1:
             return replacement
@@ -65,11 +70,12 @@ class SqlEnrollmentSessionRepository:
     def finish(
         self,
         *,
+        organization_id: str,
         enrollment_id: str,
         status: EnrollmentStatus,
         result_connection_id: str | None,
     ) -> EnrollmentSession:
-        current = self._by_id(enrollment_id)
+        current = self._by_id(organization_id, enrollment_id)
         if current is None:
             raise EnrollmentError("enrollment is unavailable")
         if current.status in {
@@ -89,17 +95,18 @@ class SqlEnrollmentSessionRepository:
             update(enrollment_sessions)
             .where(
                 and_(
+                    enrollment_sessions.c.organization_id == organization_id,
                     enrollment_sessions.c.enrollment_id == enrollment_id,
                     enrollment_sessions.c.status == EnrollmentStatus.CONSUMED.value,
                 )
             )
             .values(_values(replacement))
         )
-        with self._engine.begin() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             result = transaction.execute(statement)
         if result.rowcount == 1:
             return replacement
-        raced = self._by_id(enrollment_id)
+        raced = self._by_id(organization_id, enrollment_id)
         if raced is None:
             raise EnrollmentError("enrollment is unavailable")
         return raced
@@ -108,16 +115,23 @@ class SqlEnrollmentSessionRepository:
         statement = select(enrollment_sessions.c.document).where(
             enrollment_sessions.c.state_digest == state_digest
         )
-        return self._one(statement)
+        return self._one({ENROLLMENT_STATE_DIGEST: state_digest}, statement)
 
-    def _by_id(self, enrollment_id: str) -> EnrollmentSession | None:
+    def _by_id(
+        self, organization_id: str, enrollment_id: str
+    ) -> EnrollmentSession | None:
         statement = select(enrollment_sessions.c.document).where(
-            enrollment_sessions.c.enrollment_id == enrollment_id
+            and_(
+                enrollment_sessions.c.organization_id == organization_id,
+                enrollment_sessions.c.enrollment_id == enrollment_id,
+            )
         )
-        return self._one(statement)
+        return self._one({TENANT: organization_id}, statement)
 
-    def _one(self, statement: Executable) -> EnrollmentSession | None:
-        with self._engine.connect() as transaction:
+    def _one(
+        self, settings: dict[str, str], statement: Executable
+    ) -> EnrollmentSession | None:
+        with scoped(self._engine, settings) as transaction:
             document = transaction.execute(statement).scalar_one_or_none()
         return EnrollmentSession.model_validate(document) if document else None
 
diff --git a/app/identity/repository.py b/app/identity/repository.py
index 8c34f5b..83cbfb7 100644
--- a/app/identity/repository.py
+++ b/app/identity/repository.py
@@ -15,6 +15,14 @@ from app.identity.devices import (
     PairingStatus,
 )
 from app.identity.schema import device_grants, device_pairings
+from app.tenancy import (
+    DEVICE_ACCESS_DIGEST,
+    DEVICE_CODE_DIGEST,
+    DEVICE_REFRESH_DIGEST,
+    USER_CODE_DIGEST,
+    scoped,
+    tenant,
+)
 
 
 class SqlDeviceRepository:
@@ -25,7 +33,9 @@ class SqlDeviceRepository:
 
     def create_pairing(self, record: PairingRecord) -> None:
         try:
-            with self._engine.begin() as transaction:
+            with scoped(
+                self._engine, {DEVICE_CODE_DIGEST: record.device_code_sha256}
+            ) as transaction:
                 transaction.execute(insert(device_pairings).values(_pairing(record)))
         except IntegrityError:
             raise DeviceAuthError("pairing already exists") from None
@@ -53,7 +63,7 @@ class SqlDeviceRepository:
             )
             .values(_pairing(approved))
         )
-        with self._engine.begin() as transaction:
+        with scoped(self._engine, {USER_CODE_DIGEST: user_code_sha256}) as transaction:
             result = transaction.execute(statement)
         if result.rowcount != 1:
             raise DeviceAuthError("pairing is unavailable")
@@ -83,7 +93,9 @@ class SqlDeviceRepository:
             )
             .values(_pairing(replacement))
         )
-        with self._engine.begin() as transaction:
+        with scoped(
+            self._engine, {DEVICE_CODE_DIGEST: device_code_sha256}
+        ) as transaction:
             result = transaction.execute(statement)
         if result.rowcount != 1:
             raise DeviceAuthError("pairing is unavailable")
@@ -91,35 +103,42 @@ class SqlDeviceRepository:
 
     def save_grant(self, grant: DeviceGrant) -> None:
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, grant.organization_id) as transaction:
                 transaction.execute(insert(device_grants).values(_grant(grant)))
         except IntegrityError:
             raise DeviceAuthError("device grant already exists") from None
 
     def by_access(self, digest: str) -> DeviceGrant | None:
         return self._one_grant(
+            {DEVICE_ACCESS_DIGEST: digest},
             select(device_grants.c.document).where(
                 device_grants.c.access_token_sha256 == digest
-            )
+            ),
         )
 
     def by_refresh(self, digest: str) -> DeviceGrant | None:
         return self._one_grant(
+            {DEVICE_REFRESH_DIGEST: digest},
             select(device_grants.c.document).where(
                 device_grants.c.refresh_token_sha256 == digest
-            )
+            ),
         )
 
     def replace_grant(self, old: DeviceGrant, new: DeviceGrant) -> None:
         statement = delete(device_grants).where(
             and_(
+                # The tenant the old grant was READ under: a replacement can
+                # neither move a device to another tenant nor touch one there.
+                device_grants.c.organization_id == old.organization_id,
                 device_grants.c.device_id == old.device_id,
                 device_grants.c.access_token_sha256 == old.access_token_sha256,
                 device_grants.c.refresh_token_sha256 == old.refresh_token_sha256,
             )
         )
         try:
-            with self._engine.begin() as transaction:
+            if new.organization_id != old.organization_id:
+                raise DeviceAuthError("device grant is unavailable")
+            with tenant(self._engine, old.organization_id) as transaction:
                 result = transaction.execute(statement)
                 if result.rowcount != 1:
                     raise DeviceAuthError("device grant is unavailable")
@@ -129,25 +148,31 @@ class SqlDeviceRepository:
 
     def _pairing_by_user(self, digest: str) -> PairingRecord | None:
         return self._one_pairing(
+            {USER_CODE_DIGEST: digest},
             select(device_pairings.c.document).where(
                 device_pairings.c.user_code_sha256 == digest
-            )
+            ),
         )
 
     def _pairing_by_device(self, digest: str) -> PairingRecord | None:
         return self._one_pairing(
+            {DEVICE_CODE_DIGEST: digest},
             select(device_pairings.c.document).where(
                 device_pairings.c.device_code_sha256 == digest
-            )
+            ),
         )
 
-    def _one_pairing(self, statement: Executable) -> PairingRecord | None:
-        with self._engine.connect() as transaction:
+    def _one_pairing(
+        self, holder: dict[str, str], statement: Executable
+    ) -> PairingRecord | None:
+        with scoped(self._engine, holder) as transaction:
             document = transaction.execute(statement).scalar_one_or_none()
         return PairingRecord.model_validate(document) if document else None
 
-    def _one_grant(self, statement: Executable) -> DeviceGrant | None:
-        with self._engine.connect() as transaction:
+    def _one_grant(
+        self, holder: dict[str, str], statement: Executable
+    ) -> DeviceGrant | None:
+        with scoped(self._engine, holder) as transaction:
             document = transaction.execute(statement).scalar_one_or_none()
         return DeviceGrant.model_validate(document) if document else None
 
diff --git a/app/main.py b/app/main.py
index 7965b0e..67bcdb6 100644
--- a/app/main.py
+++ b/app/main.py
@@ -2,19 +2,22 @@
 
 from __future__ import annotations
 
+from collections.abc import Awaitable, Callable
 from pathlib import Path
 
-from fastapi import FastAPI, HTTPException
+from fastapi import FastAPI, HTTPException, Request, Response
+from fastapi.responses import JSONResponse
 from fastapi.staticfiles import StaticFiles
 from sqlalchemy import Engine, text
 
 from app.api import ApiServices, create_api
-from app.config import RuntimeProfile, Settings
-from app.database import create_database_engine
+from app.config import Environment, RuntimeProfile, Settings
+from app.database import create_broker_database_engine, create_database_engine
 from app.identity.browser_auth import SupabaseBrowserAuth
 from app.identity.browser_store import SqlBrowserStore
 from app.identity.human import SupabaseHumanVerifier
 from app.identity.memberships import SqlMembershipRepository
+from app.runtime_identity import RuntimeIdentityGate, RuntimeIdentityRefused
 from app.web.browser import browser_router
 from app.web.identity import identity_router
 from app.web.logging import install_callback_log_filter
@@ -61,6 +64,34 @@ def create_app(
     )
     application = FastAPI(title="ZEOconnect", version="0.1.0-alpha")
 
+    if configured.environment is Environment.PRODUCTION:
+        # The composed application serves nothing, health included, until the
+        # database says this process holds its profile's restricted identity
+        # and no other. Checked on use: an unreachable database gives a
+        # refusing service, not a process that cannot start.
+        identity = RuntimeIdentityGate(
+            create_broker_database_engine(configured)
+            if configured.runtime_profile is RuntimeProfile.BROKER
+            else engine,
+            configured.runtime_profile,
+        )
+
+        @application.middleware("http")
+        async def require_runtime_identity(
+            request: Request,
+            call_next: Callable[[Request], Awaitable[Response]],
+        ) -> Response:
+            if request.url.path != "/":
+                try:
+                    identity.require()
+                except RuntimeIdentityRefused:
+                    return JSONResponse(
+                        {"detail": "runtime identity refused"},
+                        status_code=503,
+                        headers={"cache-control": "no-store"},
+                    )
+            return await call_next(request)
+
     @application.get("/")
     def root() -> dict[str, str]:
         return {"service": "zeoconnect", "status": "alpha"}
diff --git a/app/runtime_identity.py b/app/runtime_identity.py
new file mode 100644
index 0000000..4eaf428
--- /dev/null
+++ b/app/runtime_identity.py
@@ -0,0 +1,152 @@
+"""Fail closed unless the database identity is the restricted one intended.
+
+Configuration can say "web" while the connection string belongs to a
+privileged user; two URLs can differ as strings and still be the same role.
+This asks the database who the process actually is, and what that identity can
+actually reach, and refuses to serve otherwise.
+
+Designed for a transaction-mode pooler: one statement in one transaction, no
+session state, and it requires ``session_user = current_user`` so that a
+``SET ROLE`` in effect, from anywhere, is itself a refusal.
+
+It is evidence about the role's attributes and grants at the time it ran. It
+is not proof of isolation, and it says nothing about a superuser elsewhere.
+"""
+
+from __future__ import annotations
+
+from collections.abc import Callable
+from dataclasses import dataclass
+from datetime import UTC, datetime, timedelta
+from threading import Lock
+
+from sqlalchemy import Engine, text
+
+from app.config import RuntimeProfile
+
+WEB_LOGIN = "zeoconnect_web_login"
+BROKER_LOGIN = "zeoconnect_broker_login"
+_RECHECK_AFTER = timedelta(minutes=5)
+
+_PROBE = text(
+    """
+    select
+      current_user::text as login,
+      session_user::text as session_login,
+      r.rolsuper as superuser,
+      r.rolbypassrls as bypasses_row_security,
+      r.rolcreaterole as creates_roles,
+      r.rolcreatedb as creates_databases,
+      r.rolreplication as replicates,
+      pg_has_role(current_user, 'zeoconnect_web', 'member') as is_web,
+      pg_has_role(current_user, 'zeoconnect_broker', 'member') as is_broker,
+      pg_has_role(current_user, 'zeoconnect_custody_owner', 'member')
+        as is_custody_owner,
+      pg_has_role(current_user, 'zeoconnect_migrator', 'member') as is_migrator,
+      has_table_privilege(current_user, 'public.credential_envelopes', 'select')
+        as reads_envelopes,
+      has_table_privilege(current_user, 'public.human_browser_sessions', 'select')
+        as reads_browser_sessions,
+      has_schema_privilege(current_user, 'vault', 'usage') as uses_vault
+    from pg_roles r
+    where r.rolname = current_user
+    """
+)
+
+_NEVER = (
+    "superuser",
+    "bypasses_row_security",
+    "creates_roles",
+    "creates_databases",
+    "replicates",
+    "is_custody_owner",
+    "is_migrator",
+    "uses_vault",
+)
+
+
+class RuntimeIdentityRefused(RuntimeError):
+    """The message names the failed expectation and never a connection string."""
+
+
+@dataclass(frozen=True)
+class _Expectation:
+    login: str
+    member_of: str
+    not_member_of: str
+    must_not_read: str
+
+
+_EXPECTED = {
+    RuntimeProfile.WEB: _Expectation(
+        WEB_LOGIN, "is_web", "is_broker", "reads_envelopes"
+    ),
+    RuntimeProfile.BROKER: _Expectation(
+        BROKER_LOGIN, "is_broker", "is_web", "reads_browser_sessions"
+    ),
+}
+
+
+def assert_runtime_identity(engine: Engine, profile: RuntimeProfile) -> None:
+    if engine.dialect.name != "postgresql":
+        raise RuntimeIdentityRefused("runtime identity requires PostgreSQL")
+    try:
+        with engine.begin() as transaction:
+            row = transaction.execute(_PROBE).mappings().one_or_none()
+    except Exception:
+        raise RuntimeIdentityRefused("runtime identity could not be read") from None
+    if row is None:
+        raise RuntimeIdentityRefused("runtime identity could not be read")
+    expected = _EXPECTED[profile]
+    if row["login"] != expected.login:
+        raise RuntimeIdentityRefused("database login is not this profile's identity")
+    if row["session_login"] != row["login"]:
+        raise RuntimeIdentityRefused("a role change is in effect on this connection")
+    for attribute in _NEVER:
+        if row[attribute]:
+            raise RuntimeIdentityRefused(
+                f"database identity is privileged: {attribute}"
+            )
+    if not row[expected.member_of]:
+        raise RuntimeIdentityRefused("database identity lacks this profile's role")
+    if row[expected.not_member_of]:
+        raise RuntimeIdentityRefused("database identity holds the other profile's role")
+    if row[expected.must_not_read]:
+        raise RuntimeIdentityRefused(
+            f"database identity crosses the profile boundary: {expected.must_not_read}"
+        )
+
+
+class RuntimeIdentityGate:
+    """Checked on use rather than at import, so an unreachable database yields
+    a refusing service and not a process that cannot start. A pass is trusted
+    briefly; a refusal is never cached."""
+
+    def __init__(
+        self,
+        engine: Engine,
+        profile: RuntimeProfile,
+        *,
+        clock: Callable[[], datetime] = lambda: datetime.now(UTC),
+    ) -> None:
+        self._engine, self._profile, self._clock = engine, profile, clock
+        self._passed_at: datetime | None = None
+        self._lock = Lock()
+
+    def require(self) -> None:
+        with self._lock:
+            now = self._clock()
+            if self._passed_at is not None and now - self._passed_at < _RECHECK_AFTER:
+                return
+            self._passed_at = None
+            assert_runtime_identity(self._engine, self._profile)
+            self._passed_at = now
+
+
+__all__ = [
+    "BROKER_LOGIN",
+    "WEB_LOGIN",
+    "RuntimeIdentityGate",
+    "RuntimeIdentityRefused",
+    "assert_runtime_identity",
+]
diff --git a/app/tenancy.py b/app/tenancy.py
new file mode 100644
index 0000000..50a23d2
--- /dev/null
+++ b/app/tenancy.py
@@ -0,0 +1,85 @@
+"""Transaction-scoped row-security context.
+
+Row-level security policies read ``current_setting(name, true)``. Production
+runs behind a transaction-mode pooler, where a server connection is handed to
+another client between transactions, so nothing about a request may live in
+session state: every setting here is bound with ``set_config(..., true)``,
+which PostgreSQL discards at the end of the transaction, and it is bound in the
+same transaction as the statements it scopes. Reads open a transaction too, for
+the same reason.
+
+A setting selects which rows a statement may see. It is not authentication:
+the caller must already know, from something it verified, which tenant or
+which one-time digest it is entitled to name.
+"""
+
+from __future__ import annotations
+
+from collections.abc import Iterator, Mapping
+from contextlib import AbstractContextManager, contextmanager
+
+from sqlalchemy import Engine, text
+from sqlalchemy.engine import Connection
+
+TENANT = "zeoconnect.organization_id"
+# Lookups that arrive with no tenant name exactly one row by a digest of a
+# secret only its holder has. Each is granted SELECT (pairings: its own row)
+# and nothing else; the write that follows is tenant-scoped.
+DEVICE_ACCESS_DIGEST = "zeoconnect.device_access_digest"
+DEVICE_REFRESH_DIGEST = "zeoconnect.device_refresh_digest"
+DEVICE_CODE_DIGEST = "zeoconnect.device_code_digest"
+USER_CODE_DIGEST = "zeoconnect.user_code_digest"
+ENROLLMENT_STATE_DIGEST = "zeoconnect.enrollment_state_digest"
+
+_SETTINGS = frozenset(
+    {
+        TENANT,
+        DEVICE_ACCESS_DIGEST,
+        DEVICE_REFRESH_DIGEST,
+        DEVICE_CODE_DIGEST,
+        USER_CODE_DIGEST,
+        ENROLLMENT_STATE_DIGEST,
+    }
+)
+
+
+def bind(transaction: Connection, settings: Mapping[str, str]) -> None:
+    """Bind row-security settings for the rest of this transaction only."""
+
+    for name, value in settings.items():
+        if name not in _SETTINGS:
+            raise ValueError("unknown row-security setting")
+        if not value:
+            # An empty setting would compare equal to nothing, silently. Refuse.
+            raise ValueError("row-security setting is empty")
+    if transaction.dialect.name != "postgresql":
+        return
+    for name, value in settings.items():
+        transaction.execute(
+            text("select set_config(:name, :value, true)"),
+            {"name": name, "value": value},
+        )
+
+
+@contextmanager
+def scoped(engine: Engine, settings: Mapping[str, str]) -> Iterator[Connection]:
+    with engine.begin() as transaction:
+        bind(transaction, settings)
+        yield transaction
+
+
+def tenant(engine: Engine, organization_id: str) -> AbstractContextManager[Connection]:
+    return scoped(engine, {TENANT: organization_id})
+
+
+__all__ = [
+    "DEVICE_ACCESS_DIGEST",
+    "DEVICE_CODE_DIGEST",
+    "DEVICE_REFRESH_DIGEST",
+    "ENROLLMENT_STATE_DIGEST",
+    "TENANT",
+    "USER_CODE_DIGEST",
+    "bind",
+    "scoped",
+    "tenant",
+]
diff --git a/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql b/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql
new file mode 100644
index 0000000..9b20d60
--- /dev/null
+++ b/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql
@@ -0,0 +1,195 @@
+-- Runtime identities, and row security for the tables that had none.
+--
+-- Before this migration sixteen tables had row-level security ENABLED with no
+-- policy and no grant to either runtime role. With no applicable policy
+-- PostgreSQL denies every row, so under the intended roles the Broker could
+-- not read its own connections; under a privileged identity the policies did
+-- not apply at all. Either way the only tenant isolation actually operating on
+-- them was application predicates.
+--
+-- What row security is here, and is not: an additional enforcement layer
+-- against bugs and injection in a well-behaved process. FORCE subjects table
+-- owners to the policies; it never constrains a superuser or a BYPASSRLS role.
+-- A process that may choose zeoconnect.organization_id can name any tenant
+-- within its role's grants. Nothing below defends against a hostile Broker or
+-- against the platform.
+--
+-- NOT EXECUTED. No statement in this file has run against PostgreSQL.
+
+-- 1. Login identities ------------------------------------------------------
+--
+-- Production runs behind a transaction-mode pooler: a server connection is
+-- handed to another client between transactions, so a connection-time
+-- SET ROLE can neither be relied on nor be allowed to leak. The authenticated
+-- identity therefore IS the restricted identity: each login role holds its
+-- privileges by inherited membership in exactly one runtime role and needs no
+-- SET ROLE at all.
+--
+-- They are created NOLOGIN and without a password. Enabling one
+-- (ALTER ROLE ... LOGIN PASSWORD ...) is a deliberate operator act outside
+-- this repository; no credential appears in a migration.
+do $$
+begin
+  if not exists (select from pg_roles where rolname = 'zeoconnect_web_login') then
+    create role zeoconnect_web_login
+      nologin inherit nosuperuser nocreatedb nocreaterole nobypassrls noreplication;
+  end if;
+  if not exists (select from pg_roles where rolname = 'zeoconnect_broker_login') then
+    create role zeoconnect_broker_login
+      nologin inherit nosuperuser nocreatedb nocreaterole nobypassrls noreplication;
+  end if;
+end
+$$;
+
+grant zeoconnect_web to zeoconnect_web_login;
+grant zeoconnect_broker to zeoconnect_broker_login;
+
+-- 2. Tenant-scoped Broker tables --------------------------------------------
+--
+-- Every statement the Broker issues against these names its tenant, and binds
+-- it transaction-locally (app/tenancy.py). Privileges are the least each
+-- access pattern needs; SELECT ... FOR UPDATE needs UPDATE.
+do $$
+declare
+  entry record;
+begin
+  for entry in
+    select * from (values
+      ('connections',                  'select, insert, update'),
+      ('enrollment_sessions',          'select, insert, update'),
+      ('device_grants',                'select, insert, delete'),
+      ('browser_approvals',            'select, insert, update'),
+      ('observation_artifacts',        'select, insert'),
+      ('broker_connections',           'select, insert, update'),
+      ('broker_connector_revisions',   'select, insert, update'),
+      ('broker_executions',            'select, insert, update'),
+      ('broker_execution_history',     'select, insert'),
+      ('broker_execution_receipts',    'select, insert'),
+      ('broker_evidence_references',   'select, insert'),
+      ('broker_confirmation_evidence', 'select, insert'),
+      ('broker_authorization_nonces',  'select, insert'),
+      ('broker_observations',          'select, insert, update'),
+      ('broker_observation_receipts',  'select, insert')
+    ) as listed(table_name, privileges)
+  loop
+    execute format(
+      'revoke all on public.%I from public, anon, authenticated, service_role, zeoconnect_web',
+      entry.table_name);
+    execute format(
+      'grant %s on public.%I to zeoconnect_broker',
+      entry.privileges, entry.table_name);
+    execute format('grant all on public.%I to zeoconnect_migrator', entry.table_name);
+    execute format(
+      'create policy %I on public.%I for all to zeoconnect_broker '
+      'using (organization_id = current_setting(''zeoconnect.organization_id'', true)) '
+      'with check (organization_id = current_setting(''zeoconnect.organization_id'', true))',
+      entry.table_name || '_broker_tenant', entry.table_name);
+    execute format(
+      'create policy %I on public.%I for all to zeoconnect_migrator '
+      'using (true) with check (true)',
+      entry.table_name || '_migrator', entry.table_name);
+  end loop;
+end
+$$;
+
+-- 3. Lookups that arrive with no tenant -------------------------------------
+--
+-- A device presenting a bearer token, and an OAuth callback presenting its
+-- state, name no tenant: the row they identify is how the tenant is learned.
+-- Each may READ exactly the row whose stored digest equals the digest bound
+-- for this transaction, and nothing else. SELECT only: the write that follows
+-- is made under the tenant that read returned, through the policies above.
+-- "is not null" is explicit so an unset setting can never match.
+create policy device_grants_access_lookup on public.device_grants
+  for select to zeoconnect_broker
+  using (
+    current_setting('zeoconnect.device_access_digest', true) is not null
+    and access_token_sha256 = current_setting('zeoconnect.device_access_digest', true)
+  );
+
+create policy device_grants_refresh_lookup on public.device_grants
+  for select to zeoconnect_broker
+  using (
+    current_setting('zeoconnect.device_refresh_digest', true) is not null
+    and refresh_token_sha256 = current_setting('zeoconnect.device_refresh_digest', true)
+  );
+
+create policy enrollment_sessions_state_lookup on public.enrollment_sessions
+  for select to zeoconnect_broker
+  using (
+    current_setting('zeoconnect.enrollment_state_digest', true) is not null
+    and state_digest = current_setting('zeoconnect.enrollment_state_digest', true)
+  );
+
+-- 4. Device pairings: no tenant exists until one is approved -----------------
+--
+-- A pairing is created by an unauthenticated device and has no
+-- organization_id column; the tenant is written into it on approval. The row
+-- is reachable only by the holder of one of its two one-time codes, by digest.
+-- No DELETE.
+revoke all on public.device_pairings
+  from public, anon, authenticated, service_role, zeoconnect_web;
+grant select, insert, update on public.device_pairings to zeoconnect_broker;
+grant all on public.device_pairings to zeoconnect_migrator;
+
+create policy device_pairings_code_holder on public.device_pairings
+  for all to zeoconnect_broker
+  using (
+    (current_setting('zeoconnect.device_code_digest', true) is not null
+      and device_code_sha256 = current_setting('zeoconnect.device_code_digest', true))
+    or
+    (current_setting('zeoconnect.user_code_digest', true) is not null
+      and user_code_sha256 = current_setting('zeoconnect.user_code_digest', true))
+  )
+  with check (
+    (current_setting('zeoconnect.device_code_digest', true) is not null
+      and device_code_sha256 = current_setting('zeoconnect.device_code_digest', true))
+    or
+    (current_setting('zeoconnect.user_code_digest', true) is not null
+      and user_code_sha256 = current_setting('zeoconnect.user_code_digest', true))
+  );
+
+create policy device_pairings_migrator on public.device_pairings
+  for all to zeoconnect_migrator using (true) with check (true);
+
+-- 5. The two newsletter tables were open to every tenant ---------------------
+drop policy newsletter_broker on public.newsletter_effect_results;
+create policy newsletter_effect_results_broker_tenant
+  on public.newsletter_effect_results
+  for all to zeoconnect_broker
+  using (organization_id = current_setting('zeoconnect.organization_id', true))
+  with check (organization_id = current_setting('zeoconnect.organization_id', true));
+
+drop policy draft_observation_broker on public.newsletter_draft_observations;
+create policy newsletter_draft_observations_broker_tenant
+  on public.newsletter_draft_observations
+  for all to zeoconnect_broker
+  using (organization_id = current_setting('zeoconnect.organization_id', true))
+  with check (organization_id = current_setting('zeoconnect.organization_id', true));
+
+-- 6. Owners are subject to the policies too ----------------------------------
+--
+-- Not the private custody tables: their SECURITY DEFINER functions run as the
+-- owner and have no policy to pass, by design.
+do $$
+declare
+  table_name text;
+begin
+  foreach table_name in array array[
+    'connections', 'enrollment_sessions', 'device_pairings', 'device_grants',
+    'browser_approvals', 'observation_artifacts',
+    'broker_connections', 'broker_connector_revisions', 'broker_executions',
+    'broker_execution_history', 'broker_execution_receipts',
+    'broker_evidence_references', 'broker_confirmation_evidence',
+    'broker_authorization_nonces', 'broker_observations',
+    'broker_observation_receipts',
+    'newsletter_effect_results', 'newsletter_draft_observations',
+    'credential_envelopes', 'connection_credential_state', 'credential_cleanup',
+    'revolut_enrollments',
+    'organization_memberships', 'human_login_flows', 'human_browser_sessions'
+  ]
+  loop
+    execute format('alter table public.%I force row level security', table_name);
+  end loop;
+end
+$$;
diff --git a/tests/test_devices.py b/tests/test_devices.py
index 7c81611..757937b 100644
--- a/tests/test_devices.py
+++ b/tests/test_devices.py
@@ -248,6 +248,40 @@ def test_sql_device_grant_survives_restart_rotates_and_revokes() -> None:
     assert isinstance(repository, DeviceRepository)
 
 
+def test_sql_grant_replacement_cannot_cross_tenants() -> None:
+    engine = create_engine(
+        "sqlite+pysqlite:///:memory:",
+        connect_args={"check_same_thread": False},
+        poolclass=StaticPool,
+    )
+    _ENGINES.append(engine)
+    metadata.create_all(engine)
+    repository = SqlDeviceRepository(engine)
+    service = DeviceService(
+        repository=repository,
+        verification_url="https://connect.zeroemployee.org/device",
+        clock=lambda: NOW,
+    )
+    pairing = service.begin(device_name="Member Mac")
+    service.approve(
+        user_code=pairing.user_code,
+        organization_id="org-member",
+        account_id="acct-member",
+    )
+    issued = service.token(device_code=pairing.device_code.get_secret_value())
+    held = service.authenticate(access_token=issued.access_token.get_secret_value())
+    # A replacement is written under the tenant the old grant was read under.
+    with pytest.raises(DeviceAuthError, match="unavailable"):
+        repository.replace_grant(
+            held, held.model_copy(update={"organization_id": "org-other"})
+        )
+    with pytest.raises(DeviceAuthError, match="unavailable"):
+        repository.replace_grant(
+            held.model_copy(update={"organization_id": "org-other"}), held
+        )
+    assert service.authenticate(access_token=issued.access_token.get_secret_value())
+
+
 def test_stale_refresh_cannot_restore_a_rotated_grant() -> None:
     service, repository = _service()
     device_code, _json = _paired(service)
diff --git a/tests/test_enrollment.py b/tests/test_enrollment.py
index 58dc323..0ccceab 100644
--- a/tests/test_enrollment.py
+++ b/tests/test_enrollment.py
@@ -385,6 +385,7 @@ def test_sql_enrollment_consumes_once_and_preserves_terminal_replay() -> None:
     assert consumed.pkce_ref.handle == session.pkce_ref.handle
     assert session.pkce_ref.handle not in consumed.model_dump_json()
     completed = repository.finish(
+        organization_id=session.organization_id,
         enrollment_id=session.enrollment_id,
         status=EnrollmentStatus.COMPLETED,
         result_connection_id="con_google_12345678",
@@ -432,6 +433,7 @@ def test_sql_enrollment_expiry_refuses_without_exchange_state() -> None:
     )
     assert (
         repository.finish(
+            organization_id=session.organization_id,
             enrollment_id=session.enrollment_id,
             status=EnrollmentStatus.COMPLETED,
             result_connection_id="must-not-replace-refusal",
@@ -469,16 +471,26 @@ def test_sql_enrollment_refuses_duplicates_unknowns_and_invalid_finish() -> None
         repository.consume(state_digest="sha256:" + "f" * 64, now=NOW)
     with pytest.raises(EnrollmentError, match="unavailable"):
         repository.finish(
+            organization_id=session.organization_id,
             enrollment_id="enr_missing",
             status=EnrollmentStatus.COMPLETED,
             result_connection_id="con_missing",
         )
     with pytest.raises(EnrollmentError, match="transition"):
         repository.finish(
+            organization_id=session.organization_id,
             enrollment_id=session.enrollment_id,
             status=EnrollmentStatus.COMPLETED,
             result_connection_id="con_too_early",
         )
+    # Knowing an enrollment id is not knowing its tenant.
+    with pytest.raises(EnrollmentError, match="unavailable"):
+        repository.finish(
+            organization_id="org-other",
+            enrollment_id=session.enrollment_id,
+            status=EnrollmentStatus.REFUSED,
+            result_connection_id=None,
+        )
 
 
 def test_simultaneous_sql_claims_have_one_winner(tmp_path: Path) -> None:
diff --git a/tests/test_runtime_identity.py b/tests/test_runtime_identity.py
new file mode 100644
index 0000000..53343d9
--- /dev/null
+++ b/tests/test_runtime_identity.py
@@ -0,0 +1,383 @@
+"""Row-security context, the fail-closed identity probe, and the migration text.
+
+Nothing here runs against PostgreSQL. The probe is exercised against a stand-in
+that answers as PostgreSQL would; the policies are asserted as text.
+"""
+
+from __future__ import annotations
+
+import re
+from collections.abc import Iterator
+from contextlib import contextmanager
+from datetime import UTC, datetime, timedelta
+from pathlib import Path
+from types import SimpleNamespace
+from typing import Any, cast
+
+import pytest
+from fastapi.testclient import TestClient
+from sqlalchemy import Engine, create_engine
+
+from app.config import Environment, RuntimeProfile, Settings
+from app.main import create_app
+from app.runtime_identity import (
+    BROKER_LOGIN,
+    WEB_LOGIN,
+    RuntimeIdentityGate,
+    RuntimeIdentityRefused,
+    assert_runtime_identity,
+)
+from app.tenancy import DEVICE_ACCESS_DIGEST, TENANT, bind, scoped, tenant
+
+ROOT = Path(__file__).resolve().parents[1]
+MIGRATIONS = ROOT / "supabase" / "migrations"
+THIS = MIGRATIONS / "20260921210000_runtime_identities_and_tenant_policies.sql"
+
+WEB_ROW: dict[str, object] = {
+    "login": WEB_LOGIN,
+    "session_login": WEB_LOGIN,
+    "superuser": False,
+    "bypasses_row_security": False,
+    "creates_roles": False,
+    "creates_databases": False,
+    "replicates": False,
+    "is_web": True,
+    "is_broker": False,
+    "is_custody_owner": False,
+    "is_migrator": False,
+    "reads_envelopes": False,
+    "reads_browser_sessions": True,
+    "uses_vault": False,
+}
+BROKER_ROW = WEB_ROW | {
+    "login": BROKER_LOGIN,
+    "session_login": BROKER_LOGIN,
+    "is_web": False,
+    "is_broker": True,
+    "reads_envelopes": True,
+    "reads_browser_sessions": False,
+}
+
+
+class FakePostgres:
+    """Answers the probe; records every statement and its parameters."""
+
+    def __init__(self, row: dict[str, object] | None, *, fail: bool = False) -> None:
+        self.row, self.fail = row, fail
+        self.dialect = SimpleNamespace(name="postgresql")
+        self.statements: list[tuple[str, dict[str, str]]] = []
+        self.probes = 0
+
+    @contextmanager
+    def begin(self) -> Iterator[FakePostgres]:
+        if self.fail:
+            raise RuntimeError("postgresql://user:credential-canary@host/db")
+        yield self
+
+    def execute(
+        self, statement: object, parameters: dict[str, str] | None = None
+    ) -> Any:
+        self.statements.append((str(statement), parameters or {}))
+        if "pg_roles" in str(statement):
+            self.probes += 1
+        return SimpleNamespace(
+            mappings=lambda: SimpleNamespace(one_or_none=lambda: self.row)
+        )
+
+
+def _engine(fake: FakePostgres) -> Engine:
+    return cast(Engine, fake)
+
+
+# -- row-security context ---------------------------------------------------
+
+
+def test_settings_are_bound_transaction_locally_and_by_parameter() -> None:
+    fake = FakePostgres(None)
+    with tenant(_engine(fake), "org-a'; drop table x; --") as transaction:
+        assert transaction is fake  # type: ignore[comparison-overlap]
+    [(statement, parameters)] = fake.statements
+    # The third argument is what makes it die with the transaction.
+    assert statement == "select set_config(:name, :value, true)"
+    assert parameters == {"name": TENANT, "value": "org-a'; drop table x; --"}
+
+
+def test_an_empty_or_unknown_setting_is_refused_before_any_statement() -> None:
+    fake = FakePostgres(None)
+    with pytest.raises(ValueError, match="empty"), scoped(_engine(fake), {TENANT: ""}):
+        pass
+    with (
+        pytest.raises(ValueError, match="unknown"),
+        scoped(_engine(fake), {"zeoconnect.anything": "x"}),
+    ):
+        pass
+    assert fake.statements == []
+
+
+def test_binding_is_a_no_op_on_sqlite_and_still_validates() -> None:
+    engine = create_engine("sqlite+pysqlite:///:memory:")
+    with scoped(engine, {DEVICE_ACCESS_DIGEST: "sha256:abc"}) as transaction:
+        bind(transaction, {TENANT: "org-a"})
+        with pytest.raises(ValueError):
+            bind(transaction, {TENANT: ""})
+
+
+def test_tenant_tables_are_never_reached_outside_a_scoped_transaction() -> None:
+    for module in (
+        "app/connections/repository.py",
+        "app/identity/repository.py",
+        "app/enrollment/repository.py",
+        "app/broker/approvals.py",
+        "app/broker/artifacts.py",
+        "app/broker/execution_store.py",
+        "app/connectors/newsletter.py",
+        "app/connectors/kit_observation.py",
+    ):
+        source = (ROOT / module).read_text()
+        assert not re.search(r"engine\.(begin|connect)\(\)", source), module
+        assert "app.tenancy" in source, module
+
+
+# -- the identity probe -----------------------------------------------------
+
+
+@pytest.mark.parametrize(
+    ("profile", "row"),
+    [(RuntimeProfile.WEB, WEB_ROW), (RuntimeProfile.BROKER, BROKER_ROW)],
+)
+def test_the_intended_identity_passes(
+    profile: RuntimeProfile, row: dict[str, object]
+) -> None:
+    assert_runtime_identity(_engine(FakePostgres(row)), profile)
+
+
+@pytest.mark.parametrize(
+    ("profile", "change", "message"),
+    [
+        (
+            RuntimeProfile.WEB,
+            {"login": "postgres", "session_login": "postgres"},
+            "login",
+        ),
+        (
+            RuntimeProfile.WEB,
+            {"login": BROKER_LOGIN, "session_login": BROKER_LOGIN},
+            "login",
+        ),
+        (
+            RuntimeProfile.BROKER,
+            {"login": WEB_LOGIN, "session_login": WEB_LOGIN},
+            "login",
+        ),
+        (RuntimeProfile.WEB, {"session_login": "postgres"}, "role change"),
+        (RuntimeProfile.WEB, {"superuser": True}, "superuser"),
+        (RuntimeProfile.WEB, {"bypasses_row_security": True}, "bypasses_row_security"),
+        (RuntimeProfile.BROKER, {"creates_roles": True}, "creates_roles"),
+        (RuntimeProfile.BROKER, {"creates_databases": True}, "creates_databases"),
+        (RuntimeProfile.BROKER, {"replicates": True}, "replicates"),
+        (RuntimeProfile.BROKER, {"is_custody_owner": True}, "is_custody_owner"),
+        (RuntimeProfile.WEB, {"is_migrator": True}, "is_migrator"),
+        (RuntimeProfile.BROKER, {"uses_vault": True}, "uses_vault"),
+        (RuntimeProfile.WEB, {"is_web": False}, "lacks"),
+        (RuntimeProfile.WEB, {"is_broker": True}, "other profile"),
+        (RuntimeProfile.BROKER, {"is_web": True}, "other profile"),
+        (RuntimeProfile.WEB, {"reads_envelopes": True}, "reads_envelopes"),
+        (RuntimeProfile.BROKER, {"reads_browser_sessions": True}, "reads_browser"),
+    ],
+)
+def test_every_other_identity_is_refused(
+    profile: RuntimeProfile, change: dict[str, object], message: str
+) -> None:
+    base = WEB_ROW if profile is RuntimeProfile.WEB else BROKER_ROW
+    with pytest.raises(RuntimeIdentityRefused, match=message):
+        assert_runtime_identity(_engine(FakePostgres(base | change)), profile)
+
+
+def test_no_answer_no_database_and_no_postgres_all_refuse_without_leaking() -> None:
+    with pytest.raises(RuntimeIdentityRefused, match="could not be read"):
+        assert_runtime_identity(_engine(FakePostgres(None)), RuntimeProfile.WEB)
+    with pytest.raises(RuntimeIdentityRefused) as refused:
+        assert_runtime_identity(
+            _engine(FakePostgres(WEB_ROW, fail=True)), RuntimeProfile.WEB
+        )
+    assert "canary" not in str(refused.value)
+    assert refused.value.__cause__ is None and refused.value.__suppress_context__
+    with pytest.raises(RuntimeIdentityRefused, match="PostgreSQL"):
+        assert_runtime_identity(
+            create_engine("sqlite+pysqlite:///:memory:"), RuntimeProfile.WEB
+        )
+
+
+def test_a_pass_is_trusted_briefly_and_a_refusal_never() -> None:
+    now = datetime(2026, 9, 21, tzinfo=UTC)
+    fake = FakePostgres(dict(WEB_ROW))
+    gate = RuntimeIdentityGate(_engine(fake), RuntimeProfile.WEB, clock=lambda: now)
+    gate.require()
+    gate.require()
+    assert fake.probes == 1
+    now += timedelta(minutes=6)
+    fake.row = WEB_ROW | {"superuser": True}
+    for _ in range(2):
+        with pytest.raises(RuntimeIdentityRefused):
+            gate.require()
+    assert fake.probes == 3
+    fake.row = dict(WEB_ROW)
+    gate.require()
+    assert fake.probes == 4
+
+
+def _production() -> Settings:
+    return Settings.model_validate(
+        {
+            "environment": Environment.PRODUCTION,
+            "base_url": "https://connect.example",
+            "database_url": "postgresql+psycopg://u:p@pooler.example:6543/postgres",
+            "supabase_project_ref": "project",
+            "session_secret_ref": "session-vault-id",
+            "authorization_signing_ref": "signing-vault-id",
+        }
+    )
+
+
+@pytest.mark.parametrize("row", [WEB_ROW | {"login": "postgres"}, None])
+def test_production_serves_nothing_under_the_wrong_identity(
+    row: dict[str, object] | None,
+) -> None:
+    fake = FakePostgres(row)
+    application = create_app(settings=_production(), database_engine=_engine(fake))
+    with TestClient(application) as client:
+        for path in ("/healthz", "/signin", "/connections/setup/google.drive"):
+            response = client.get(path)
+            assert response.status_code == 503, path
+            assert response.json() == {"detail": "runtime identity refused"}
+            assert response.headers["cache-control"] == "no-store"
+        assert client.get("/").status_code == 200
+
+
+def test_production_serves_under_the_intended_identity() -> None:
+    fake = FakePostgres(dict(WEB_ROW))
+    fake.connect = fake.begin  # type: ignore[attr-defined]
+    application = create_app(settings=_production(), database_engine=_engine(fake))
+    with TestClient(application) as client:
+        assert client.get("/healthz").status_code == 200
+
+
+# -- the migration, as text -------------------------------------------------
+
+
+def _sql() -> str:
+    return re.sub(r"--[^\n]*", "", THIS.read_text())
+
+
+def _all_sql() -> str:
+    return "\n".join(
+        re.sub(r"--[^\n]*", "", path.read_text())
+        for path in sorted(MIGRATIONS.glob("*.sql"))
+    )
+
+
+def test_login_roles_carry_no_credential_and_no_privilege_of_their_own() -> None:
+    sql = _sql()
+    for login, runtime in (
+        ("zeoconnect_web_login", "zeoconnect_web"),
+        ("zeoconnect_broker_login", "zeoconnect_broker"),
+    ):
+        created = re.search(rf"create role {login}\s+([^;]+);", sql)
+        assert created is not None
+        attributes = created.group(1).split()
+        assert attributes == [
+            "nologin",
+            "inherit",
+            "nosuperuser",
+            "nocreatedb",
+            "nocreaterole",
+            "nobypassrls",
+            "noreplication",
+        ]
+        assert f"grant {runtime} to {login};" in sql
+        # Privileges arrive only through the one runtime role.
+        assert not re.search(rf"grant [^;]* on [^;]* to {login}", sql)
+    assert "password" not in sql.lower()
+    assert "set role" not in sql.lower()
+
+
+def test_every_public_table_ends_with_forced_row_security_and_a_runtime_policy() -> (
+    None
+):
+    everything = _all_sql()
+    created = set(re.findall(r"create table public\.(\w+)", everything))
+    dropped = set(re.findall(r"drop table public\.(\w+)", everything))
+    tables = created - dropped
+    assert {"connections", "device_pairings", "broker_executions"} <= tables
+    forced = set(
+        re.findall(
+            r"'(\w+)'",
+            _sql()
+            .split("force row level security")[0]
+            .split("foreach table_name in array array[")[1],
+        )
+    )
+    assert forced == tables
+    listed = dict(re.findall(r"\('(\w+)',\s+'([a-z, ]+)'\)", _sql()))
+    explicit = set(re.findall(r"create policy \w+\s+on public\.(\w+)", everything))
+    for table in tables:
+        assert table in listed or table in explicit, table
+        assert re.search(
+            rf"alter table public\.{table}\s+enable row level security", everything
+        ), table
+
+
+def test_no_runtime_policy_is_open_to_every_tenant_any_more() -> None:
+    everything = _all_sql()
+    policies = re.findall(
+        r"create policy (\w+)\s+on public\.(\w+)\s+for \w+ to (\w+)\s+using \(true\)",
+        everything,
+    )
+    open_runtime = {
+        name for name, _table, role in policies if role != "zeoconnect_migrator"
+    }
+    assert open_runtime == {"newsletter_broker", "draft_observation_broker"}
+    for name in open_runtime:
+        assert re.search(rf"drop policy {name} on public\.\w+;", _sql()), name
+
+
+def test_least_privilege_and_the_web_role_gains_nothing() -> None:
+    sql = _sql()
+    listed = dict(re.findall(r"\('(\w+)',\s+'([a-z, ]+)'\)", sql))
+    assert len(listed) == 15
+    assert listed["device_grants"] == "select, insert, delete"
+    assert listed["observation_artifacts"] == "select, insert"
+    # SELECT ... FOR UPDATE needs UPDATE; append-only journals do not get it.
+    assert listed["broker_connector_revisions"] == "select, insert, update"
+    for journal in (
+        "broker_execution_history",
+        "broker_execution_receipts",
+        "broker_evidence_references",
+        "broker_confirmation_evidence",
+        "broker_authorization_nonces",
+        "broker_observation_receipts",
+    ):
+        assert listed[journal] == "select, insert"
+    assert not any("delete" in p for t, p in listed.items() if t != "device_grants")
+    assert "grant select, insert, update on public.device_pairings" in sql
+    assert not re.search(r"grant [^;]* to zeoconnect_web\b(?!_login)", sql)
+    assert not re.search(r"to (anon|authenticated|service_role|public)\b", sql)
+
+
+def test_tenantless_lookups_are_select_only_and_never_match_an_unset_setting() -> None:
+    sql = _sql()
+    for policy, setting in (
+        ("device_grants_access_lookup", "zeoconnect.device_access_digest"),
+        ("device_grants_refresh_lookup", "zeoconnect.device_refresh_digest"),
+        ("enrollment_sessions_state_lookup", "zeoconnect.enrollment_state_digest"),
+    ):
+        body = re.search(rf"create policy {policy}[^;]+;", sql)
+        assert body is not None
+        text = body.group(0)
+        assert "for select to zeoconnect_broker" in text
+        assert "with check" not in text
+        assert f"current_setting('{setting}', true) is not null" in text
+    pairing = re.search(r"create policy device_pairings_code_holder[^;]+;", sql)
+    assert pairing is not None
+    assert pairing.group(0).count("is not null") == 4
+    assert "organization_id" not in pairing.group(0)
````


# G. Cumulative diff `e26034e41d71..28f1b3f17017`

````diff
 CHANGELOG.md                                       |  42 +++
 README.md                                          |   6 +-
 app/broker/approvals.py                            |  11 +-
 app/broker/artifacts.py                            |   5 +-
 app/broker/execution_store.py                      |  60 ++--
 app/connections/repository.py                      |  11 +-
 app/connectors/kit_observation.py                  |   5 +-
 app/connectors/newsletter.py                       |   9 +-
 app/enrollment/oauth.py                            |   7 +
 app/enrollment/repository.py                       |  36 +-
 app/identity/repository.py                         |  51 ++-
 app/main.py                                        |  37 +-
 app/runtime_identity.py                            | 152 ++++++++
 app/tenancy.py                                     |  85 +++++
 ...0000_runtime_identities_and_tenant_policies.sql | 195 +++++++++++
 tests/test_devices.py                              |  34 ++
 tests/test_enrollment.py                           |  12 +
 tests/test_runtime_identity.py                     | 383 +++++++++++++++++++++
 18 files changed, 1070 insertions(+), 71 deletions(-)

diff --git a/CHANGELOG.md b/CHANGELOG.md
index ba50b87..cfacdee 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -12,6 +12,48 @@ or authorize the admission of customer credentials.
 
 ## [Unreleased]
 
+### Runtime identities and row security for the tables that had none
+
+Found by a security inventory, not by a failure: sixteen tables (connections,
+device grants and pairings, approvals, artifacts, OAuth enrollment sessions and
+the ten Broker journals) had row-level security enabled with **no policy and no
+grant to either runtime role**, their repositories bound no tenant, and nothing
+in the repository caused a process to assume the restricted roles at all. Two
+newsletter policies were `using (true)`.
+
+- **Login identities designed for the transaction pooler.** `zeoconnect_web_login`
+  and `zeoconnect_broker_login` hold their privileges by inherited membership in
+  exactly one runtime role, so no `SET ROLE` exists to be lost or leaked between
+  pooled transactions. They are created `NOLOGIN` with no password; enabling
+  one is an operator act outside this repository.
+- **Tenant policies and least-privilege grants** for all sixteen tables, the two
+  newsletter tables tenant-scoped, and `FORCE ROW LEVEL SECURITY` on every
+  public table. Lookups that arrive with no tenant (a device bearer token, an
+  OAuth state, a pairing code) may read exactly the row whose stored digest
+  equals a transaction-local digest, `SELECT` only; the write that follows is
+  made under the tenant that read returned.
+- **Every statement on those tables now runs in a transaction that binds its
+  scope first** (`app/tenancy.py`), reads included. A device grant can no
+  longer be replaced across tenants, and finishing an OAuth enrollment needs
+  its tenant, not only its id.
+- **The production application fails closed.** Before serving anything but `/`,
+  health included, it asks the database who it is: the expected login, no
+  superuser, `BYPASSRLS`, role- or database-creation, replication, custody-owner
+  or migrator membership, no Vault usage, no `SET ROLE` in effect, membership
+  in its own runtime role and not the other, and no read access across the
+  profile boundary. A pass is trusted for five minutes; a refusal never. This
+  replaces nothing in `assert_production_ready`, whose URL comparison remains a
+  string inequality.
+- **Consequence for deployment, deliberately:** a production deployment made by
+  the current deploy script connects as the project's primary database user
+  and **will now answer 503 `runtime identity refused`** until the login roles
+  are enabled and the runtime URLs use them. The deploy script is unchanged.
+- **Limits.** Row security is a layer against bugs and injection in a
+  well-behaved process. `FORCE` binds table owners, never superusers or
+  `BYPASSRLS` roles, and a process that chooses the tenant setting can name any
+  tenant within its role's grants. **No statement in the migration, and no
+  policy, grant or probe here, has run against PostgreSQL.**
+
 ### Revolut Business read path: assisted enrollment service
 
 - `RevolutEnrollmentService`, service layer only, with **no routes**: it is the
diff --git a/README.md b/README.md
index 21fde0f..a53ba1f 100644
--- a/README.md
+++ b/README.md
@@ -107,7 +107,11 @@ never be written to `.env` or `.env.deploy`.
 The default Web deployment remains the foundation health surface. The entrypoint
 now mounts the real member API when `create_app` receives explicit `ApiServices`
 under the Broker profile. A Broker startup without those services refuses; a Web
-startup supplied with them also refuses. Deployment must provision the distinct
+startup supplied with them also refuses. In production the application also
+refuses every route but `/` until the database confirms that the process holds
+its profile's restricted login (`zeoconnect_web_login` or
+`zeoconnect_broker_login`) and nothing more; the deploy script does not yet
+provision those logins, so a deployment it produces refuses. Deployment must provision the distinct
 identities and compose the SQL repositories, broker, custody and trusted member
 browser flow before an end-to-end member alpha can be accepted. Health checks do
 not certify that flow.
diff --git a/app/broker/approvals.py b/app/broker/approvals.py
index 6eeaa87..1302014 100644
--- a/app/broker/approvals.py
+++ b/app/broker/approvals.py
@@ -14,6 +14,7 @@ from app.broker.member import (
     MemberBrokerError,
 )
 from app.broker.schema import approvals
+from app.tenancy import tenant
 
 
 class SqlApprovalRepository:
@@ -24,7 +25,7 @@ class SqlApprovalRepository:
 
     def create_or_get(self, approval: ApprovalRecord) -> ApprovalRecord:
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, approval.organization_id) as transaction:
                 transaction.execute(insert(approvals).values(_values(approval)))
             return approval
         except IntegrityError:
@@ -81,7 +82,7 @@ class SqlApprovalRepository:
             )
             .values(_values(decided))
         )
-        with self._engine.begin() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             result = transaction.execute(statement)
         if result.rowcount != 1:
             raise MemberBrokerError("approval is unavailable")
@@ -131,7 +132,7 @@ class SqlApprovalRepository:
             )
             .values(_values(consumed))
         )
-        with self._engine.begin() as transaction:
+        with tenant(self._engine, approval.organization_id) as transaction:
             result = transaction.execute(statement)
         if result.rowcount != 1:
             raise MemberBrokerError("approval is unavailable")
@@ -146,7 +147,7 @@ class SqlApprovalRepository:
                 approvals.c.account_id == account_id,
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             document = transaction.execute(statement).scalar_one_or_none()
         return ApprovalRecord.model_validate(document) if document is not None else None
 
@@ -166,7 +167,7 @@ class SqlApprovalRepository:
                 approvals.c.idempotency_key == idempotency_key,
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             document = transaction.execute(statement).scalar_one_or_none()
         return ApprovalRecord.model_validate(document) if document is not None else None
 
diff --git a/app/broker/artifacts.py b/app/broker/artifacts.py
index 63c2029..d66aa30 100644
--- a/app/broker/artifacts.py
+++ b/app/broker/artifacts.py
@@ -24,6 +24,7 @@ from sqlalchemy.exc import IntegrityError
 from zeo_core.contracts.connections import ObservationArtifact, ObservationArtifactRef
 
 from app.connections.schema import metadata
+from app.tenancy import tenant
 
 
 class ArtifactError(RuntimeError):
@@ -115,7 +116,7 @@ class SqlArtifactStore:
             expires_at=now + timedelta(minutes=15),
         )
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, organization_id) as transaction:
                 transaction.execute(
                     insert(artifacts).values(
                         artifact_id=record.artifact_id,
@@ -144,7 +145,7 @@ class SqlArtifactStore:
                 artifacts.c.artifact_id == artifact_id,
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             row = transaction.execute(statement).one_or_none()
         if row is None:
             raise ArtifactError("artifact is unavailable")
diff --git a/app/broker/execution_store.py b/app/broker/execution_store.py
index 0022246..1a33187 100644
--- a/app/broker/execution_store.py
+++ b/app/broker/execution_store.py
@@ -45,6 +45,7 @@ from app.broker.kernel_schema import (
     observation_receipts,
     observations,
 )
+from app.tenancy import tenant
 
 
 class SqlBrokerExecutionStore:
@@ -76,7 +77,7 @@ class SqlBrokerExecutionStore:
             kernel_connections.c.connection_id == str(connection.connection_id),
         )
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 result = transaction.execute(
                     update(kernel_connections).where(where).values(document=document)
                 )
@@ -100,12 +101,13 @@ class SqlBrokerExecutionStore:
         self, *, organization_id: OrganizationId, connection_id: ConnectionId
     ) -> Connection | None:
         document = self._scalar_document(
+            str(organization_id),
             select(kernel_connections.c.document).where(
                 and_(
                     kernel_connections.c.organization_id == str(organization_id),
                     kernel_connections.c.connection_id == str(connection_id),
                 )
-            )
+            ),
         )
         return Connection.model_validate(document) if document is not None else None
 
@@ -118,7 +120,7 @@ class SqlBrokerExecutionStore:
             connector_revisions.c.revision_id == str(revision.revision_id),
         )
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 existing = transaction.execute(
                     select(connector_revisions.c.document)
                     .where(where)
@@ -149,12 +151,13 @@ class SqlBrokerExecutionStore:
         revision_id: ConnectorRevisionId,
     ) -> ConnectorRevision | None:
         document = self._scalar_document(
+            str(organization_id),
             select(connector_revisions.c.document).where(
                 and_(
                     connector_revisions.c.organization_id == str(organization_id),
                     connector_revisions.c.revision_id == str(revision_id),
                 )
-            )
+            ),
         )
         return (
             ConnectorRevision.model_validate(document) if document is not None else None
@@ -165,7 +168,7 @@ class SqlBrokerExecutionStore:
     ) -> None:
         self._require_scope(organization_id, execution.organization_id, "execution")
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 self._save_execution(transaction, organization_id, execution)
         except IntegrityError:
             raise ConnectionStoreError(
@@ -212,12 +215,13 @@ class SqlBrokerExecutionStore:
         self, *, organization_id: OrganizationId, execution_id: ExecutionId
     ) -> Execution | None:
         document = self._scalar_document(
+            str(organization_id),
             select(executions.c.document).where(
                 and_(
                     executions.c.organization_id == str(organization_id),
                     executions.c.execution_id == str(execution_id),
                 )
-            )
+            ),
         )
         return Execution.model_validate(document) if document is not None else None
 
@@ -231,6 +235,7 @@ class SqlBrokerExecutionStore:
         idempotency_key: str,
     ) -> Execution | None:
         document = self._scalar_document(
+            str(organization_id),
             select(executions.c.document).where(
                 and_(
                     executions.c.organization_id == str(organization_id),
@@ -239,7 +244,7 @@ class SqlBrokerExecutionStore:
                     executions.c.operation_id == operation_id,
                     executions.c.idempotency_key == idempotency_key,
                 )
-            )
+            ),
         )
         return Execution.model_validate(document) if document is not None else None
 
@@ -255,7 +260,7 @@ class SqlBrokerExecutionStore:
         if execution.state is not ExecutionState.CREATED:
             raise ConnectionStoreError("claimed execution must start at CREATED")
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 transaction.execute(
                     insert(authorization_nonces).values(
                         organization_id=str(organization_id),
@@ -303,7 +308,7 @@ class SqlBrokerExecutionStore:
             )
             .order_by(execution_history.c.sequence)
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, str(organization_id)) as transaction:
             documents = transaction.execute(statement).scalars().all()
         return tuple(Execution.model_validate(item) for item in documents)
 
@@ -312,7 +317,7 @@ class SqlBrokerExecutionStore:
     ) -> None:
         self._require_scope(organization_id, receipt.organization_id, "receipt")
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 self._validate_receipt(transaction, receipt)
                 transaction.execute(
                     insert(execution_receipts).values(_receipt_values(receipt))
@@ -333,7 +338,7 @@ class SqlBrokerExecutionStore:
             )
             .order_by(execution_receipts.c.sequence)
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, str(organization_id)) as transaction:
             documents = transaction.execute(statement).scalars().all()
         return tuple(ExecutionReceipt.model_validate(item) for item in documents)
 
@@ -345,7 +350,7 @@ class SqlBrokerExecutionStore:
         evidence_ref: ConfirmationEvidenceRef,
     ) -> None:
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 self._require_execution(transaction, organization_id, execution_id)
                 transaction.execute(
                     insert(evidence_references).values(
@@ -366,7 +371,7 @@ class SqlBrokerExecutionStore:
                 evidence_references.c.execution_id == str(execution_id),
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, str(organization_id)) as transaction:
             values = transaction.execute(statement).scalars().all()
         return tuple(ConfirmationEvidenceRef(value=item) for item in values)
 
@@ -403,7 +408,7 @@ class SqlBrokerExecutionStore:
             confirmation_digest=confirmation_digest,
         )
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 self._require_execution(transaction, organization_id, execution_id)
                 self._insert_confirmation_evidence(transaction, evidence)
         except IntegrityError:
@@ -426,7 +431,7 @@ class SqlBrokerExecutionStore:
                 confirmation_evidence.c.evidence_ref == str(evidence_ref),
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, str(organization_id)) as transaction:
             row = transaction.execute(statement).one_or_none()
         if row is None:
             return None
@@ -448,7 +453,7 @@ class SqlBrokerExecutionStore:
     ) -> None:
         self._validate_outcome_context(organization_id, execution, receipt, evidence)
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 where = and_(
                     executions.c.organization_id == str(organization_id),
                     executions.c.execution_id == str(execution.execution_id),
@@ -499,7 +504,7 @@ class SqlBrokerExecutionStore:
                 authorization_nonces.c.nonce == nonce,
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, str(organization_id)) as transaction:
             return transaction.execute(statement).first() is not None
 
     def record_authorization_nonce(
@@ -510,7 +515,7 @@ class SqlBrokerExecutionStore:
         recorded_at: datetime,
     ) -> None:
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 transaction.execute(
                     insert(authorization_nonces).values(
                         organization_id=str(organization_id),
@@ -525,12 +530,13 @@ class SqlBrokerExecutionStore:
         self, *, organization_id: OrganizationId, observation_id: ObservationId
     ) -> ObservationRecord | None:
         document = self._scalar_document(
+            str(organization_id),
             select(observations.c.document).where(
                 and_(
                     observations.c.organization_id == str(organization_id),
                     observations.c.observation_id == str(observation_id),
                 )
-            )
+            ),
         )
         return (
             ObservationRecord.model_validate(document) if document is not None else None
@@ -546,6 +552,7 @@ class SqlBrokerExecutionStore:
         idempotency_key: IdempotencyKey,
     ) -> ObservationRecord | None:
         document = self._scalar_document(
+            str(organization_id),
             select(observations.c.document).where(
                 and_(
                     observations.c.organization_id == str(organization_id),
@@ -554,7 +561,7 @@ class SqlBrokerExecutionStore:
                     observations.c.operation_id == operation_id,
                     observations.c.idempotency_key == str(idempotency_key),
                 )
-            )
+            ),
         )
         return (
             ObservationRecord.model_validate(document) if document is not None else None
@@ -572,7 +579,7 @@ class SqlBrokerExecutionStore:
         if observation.state is not ObservationState.CLAIMED:
             raise ConnectionStoreError("new observation must start CLAIMED")
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 transaction.execute(
                     insert(authorization_nonces).values(
                         organization_id=str(organization_id),
@@ -607,7 +614,7 @@ class SqlBrokerExecutionStore:
     ) -> None:
         self._validate_observation_context(organization_id, observation, receipt)
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, str(organization_id)) as transaction:
                 where = and_(
                     observations.c.organization_id == str(organization_id),
                     observations.c.observation_id == str(observation.observation_id),
@@ -644,12 +651,13 @@ class SqlBrokerExecutionStore:
         self, *, organization_id: OrganizationId, observation_id: ObservationId
     ) -> ObservationReceipt | None:
         document = self._scalar_document(
+            str(organization_id),
             select(observation_receipts.c.document).where(
                 and_(
                     observation_receipts.c.organization_id == str(organization_id),
                     observation_receipts.c.observation_id == str(observation_id),
                 )
-            )
+            ),
         )
         return (
             ObservationReceipt.model_validate(document)
@@ -806,8 +814,10 @@ class SqlBrokerExecutionStore:
         if receipt.final_state is not observation.state:
             raise ConnectionStoreError("observation receipt state mismatch")
 
-    def _scalar_document(self, statement: Executable) -> object | None:
-        with self._engine.connect() as transaction:
+    def _scalar_document(
+        self, organization_id: str, statement: Executable
+    ) -> object | None:
+        with tenant(self._engine, str(organization_id)) as transaction:
             return cast(
                 object | None, transaction.execute(statement).scalar_one_or_none()
             )
diff --git a/app/connections/repository.py b/app/connections/repository.py
index d44ada5..72bd0fe 100644
--- a/app/connections/repository.py
+++ b/app/connections/repository.py
@@ -9,6 +9,7 @@ from sqlalchemy.exc import IntegrityError
 
 from app.connections.models import ConnectionRecord, ConnectionStatus
 from app.connections.schema import connections
+from app.tenancy import tenant
 
 
 class ConnectionRepositoryError(RuntimeError):
@@ -49,7 +50,7 @@ class SqlConnectionRepository:
 
     def create(self, connection: ConnectionRecord) -> None:
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, connection.organization_id) as transaction:
                 transaction.execute(insert(connections).values(_values(connection)))
         except IntegrityError:
             raise ConnectionRepositoryError("connection already exists") from None
@@ -63,7 +64,7 @@ class SqlConnectionRepository:
                 connections.c.connection_id == connection_id,
             )
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             document = transaction.execute(statement).scalar_one_or_none()
         return (
             ConnectionRecord.model_validate(document) if document is not None else None
@@ -82,7 +83,7 @@ class SqlConnectionRepository:
             )
             .order_by(connections.c.created_at, connections.c.connection_id)
         )
-        with self._engine.connect() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             documents = transaction.execute(statement).scalars().all()
         return tuple(ConnectionRecord.model_validate(item) for item in documents)
 
@@ -97,7 +98,7 @@ class SqlConnectionRepository:
             )
             .values(_values(connection))
         )
-        with self._engine.begin() as transaction:
+        with tenant(self._engine, connection.organization_id) as transaction:
             result = transaction.execute(statement)
         if result.rowcount != 1:
             raise ConnectionRepositoryError("connection is unavailable")
@@ -116,7 +117,7 @@ class SqlConnectionRepository:
             )
             .values(_values(connection))
         )
-        with self._engine.begin() as transaction:
+        with tenant(self._engine, connection.organization_id) as transaction:
             return transaction.execute(statement).rowcount == 1
 
 
diff --git a/app/connectors/kit_observation.py b/app/connectors/kit_observation.py
index 950d8a6..14be0db 100644
--- a/app/connectors/kit_observation.py
+++ b/app/connectors/kit_observation.py
@@ -20,6 +20,7 @@ from zeo_core.integrations.kit.client import KitClient
 from app.connections.schema import metadata
 from app.connectors.newsletter import newsletter_results
 from app.custody import CredentialCustody
+from app.tenancy import tenant
 
 KIT_INSPECT = "kit.newsletter.inspect_draft"
 
@@ -89,7 +90,7 @@ class KitDraftObserver:
         if str(request.operation_id) != KIT_INSPECT:
             raise ValueError("Unexpected Kit observation operation")
         query = KitInspectionRequest.model_validate_json(request.request_body)
-        with self.engine.connect() as connection:
+        with tenant(self.engine, str(request.organization_id)) as connection:
             saved = connection.execute(
                 select(newsletter_results.c.document).where(
                     newsletter_results.c.organization_id
@@ -151,7 +152,7 @@ class KitDraftObserver:
             if document.get("public") is False and document.get("send_at") is None
             else "requires_review",
         }
-        with self.engine.begin() as connection:
+        with tenant(self.engine, str(request.organization_id)) as connection:
             connection.execute(
                 insert(kit_observations).values(
                     observation_id=result["observation_ref"],
diff --git a/app/connectors/newsletter.py b/app/connectors/newsletter.py
index 844c9de..b27584c 100644
--- a/app/connectors/newsletter.py
+++ b/app/connectors/newsletter.py
@@ -26,6 +26,7 @@ from zeo_core.integrations.kit.models import BroadcastDraft
 
 from app.connections.schema import metadata
 from app.custody import CredentialCustody
+from app.tenancy import tenant
 
 HUBSPOT_DRAFT = "hubspot.newsletter.create_draft"
 KIT_DRAFT = "kit.newsletter.create_draft"
@@ -147,7 +148,7 @@ class NewsletterDraftDispatcher:
         # A durable dispatch marker precedes all provider effects. A crash anywhere
         # after this point cannot grant a second create, even outside kernel replay.
         try:
-            with self.engine.begin() as connection:
+            with tenant(self.engine, str(request.organization_id)) as connection:
                 connection.execute(
                     insert(newsletter_results).values(
                         organization_id=str(request.organization_id),
@@ -176,7 +177,7 @@ class NewsletterDraftDispatcher:
             ),
         )
         # Persist a sanitized remote identity before allowing kernel confirmation.
-        with self.engine.begin() as connection:
+        with tenant(self.engine, str(request.organization_id)) as connection:
             connection.execute(
                 update(newsletter_results)
                 .where(
@@ -204,7 +205,7 @@ class NewsletterDraftDispatcher:
         execution_id: str,
         request_digest: str,
     ) -> dict[str, Any]:
-        with self.engine.connect() as connection:
+        with tenant(self.engine, organization_id) as connection:
             row = connection.execute(
                 select(newsletter_results.c.document).where(
                     newsletter_results.c.organization_id == organization_id,
@@ -228,7 +229,7 @@ class NewsletterReconciler:
 
     def reconcile(self, request: EffectDispatchRequest) -> ReconciliationResult:
         if self.engine is not None:
-            with self.engine.connect() as connection:
+            with tenant(self.engine, str(request.organization_id)) as connection:
                 saved = connection.execute(
                     select(newsletter_results.c.document).where(
                         newsletter_results.c.organization_id
diff --git a/app/enrollment/oauth.py b/app/enrollment/oauth.py
index cdb4042..823a668 100644
--- a/app/enrollment/oauth.py
+++ b/app/enrollment/oauth.py
@@ -89,6 +89,7 @@ class EnrollmentSessionRepository(Protocol):
     def finish(
         self,
         *,
+        organization_id: str,
         enrollment_id: str,
         status: EnrollmentStatus,
         result_connection_id: str | None,
@@ -132,6 +133,7 @@ class InMemoryEnrollmentSessionRepository:
     def finish(
         self,
         *,
+        organization_id: str,
         enrollment_id: str,
         status: EnrollmentStatus,
         result_connection_id: str | None,
@@ -141,6 +143,8 @@ class InMemoryEnrollmentSessionRepository:
             if state_digest is None:
                 raise EnrollmentError("enrollment is unavailable")
             current = self._by_state[state_digest]
+            if current.organization_id != organization_id:
+                raise EnrollmentError("enrollment is unavailable")
             if current.status not in {
                 EnrollmentStatus.CONSUMED,
                 EnrollmentStatus.COMPLETED,
@@ -288,6 +292,7 @@ class OAuthEnrollmentService:
             raise
         if grant.email.lower() != session.expected_email:
             self._sessions.finish(
+                organization_id=session.organization_id,
                 enrollment_id=session.enrollment_id,
                 status=EnrollmentStatus.REFUSED,
                 result_connection_id=None,
@@ -298,6 +303,7 @@ class OAuthEnrollmentService:
             raise EnrollmentError("connected identity does not match signed-in member")
         if not set(session.scopes).issubset(grant.granted_scopes):
             self._sessions.finish(
+                organization_id=session.organization_id,
                 enrollment_id=session.enrollment_id,
                 status=EnrollmentStatus.REFUSED,
                 result_connection_id=None,
@@ -335,6 +341,7 @@ class OAuthEnrollmentService:
         try:
             self._connections.create(connection)
             self._sessions.finish(
+                organization_id=session.organization_id,
                 enrollment_id=session.enrollment_id,
                 status=EnrollmentStatus.COMPLETED,
                 result_connection_id=connection_id,
diff --git a/app/enrollment/repository.py b/app/enrollment/repository.py
index 2d9d686..9a4f12f 100644
--- a/app/enrollment/repository.py
+++ b/app/enrollment/repository.py
@@ -10,6 +10,7 @@ from sqlalchemy.sql.base import Executable
 
 from app.enrollment.oauth import EnrollmentError, EnrollmentSession, EnrollmentStatus
 from app.enrollment.schema import enrollment_sessions
+from app.tenancy import ENROLLMENT_STATE_DIGEST, TENANT, scoped, tenant
 
 
 class SqlEnrollmentSessionRepository:
@@ -20,7 +21,7 @@ class SqlEnrollmentSessionRepository:
 
     def create(self, session: EnrollmentSession) -> None:
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, session.organization_id) as transaction:
                 transaction.execute(
                     insert(enrollment_sessions).values(_values(session))
                 )
@@ -45,13 +46,17 @@ class SqlEnrollmentSessionRepository:
             update(enrollment_sessions)
             .where(
                 and_(
+                    # The callback arrives with no tenant. The digest lookup
+                    # above may only READ; the write is scoped to the tenant
+                    # that read named, like every other write.
+                    enrollment_sessions.c.organization_id == current.organization_id,
                     enrollment_sessions.c.state_digest == state_digest,
                     enrollment_sessions.c.status == EnrollmentStatus.PENDING.value,
                 )
             )
             .values(_values(replacement))
         )
-        with self._engine.begin() as transaction:
+        with tenant(self._engine, current.organization_id) as transaction:
             result = transaction.execute(statement)
         if result.rowcount == 1:
             return replacement
@@ -65,11 +70,12 @@ class SqlEnrollmentSessionRepository:
     def finish(
         self,
         *,
+        organization_id: str,
         enrollment_id: str,
         status: EnrollmentStatus,
         result_connection_id: str | None,
     ) -> EnrollmentSession:
-        current = self._by_id(enrollment_id)
+        current = self._by_id(organization_id, enrollment_id)
         if current is None:
             raise EnrollmentError("enrollment is unavailable")
         if current.status in {
@@ -89,17 +95,18 @@ class SqlEnrollmentSessionRepository:
             update(enrollment_sessions)
             .where(
                 and_(
+                    enrollment_sessions.c.organization_id == organization_id,
                     enrollment_sessions.c.enrollment_id == enrollment_id,
                     enrollment_sessions.c.status == EnrollmentStatus.CONSUMED.value,
                 )
             )
             .values(_values(replacement))
         )
-        with self._engine.begin() as transaction:
+        with tenant(self._engine, organization_id) as transaction:
             result = transaction.execute(statement)
         if result.rowcount == 1:
             return replacement
-        raced = self._by_id(enrollment_id)
+        raced = self._by_id(organization_id, enrollment_id)
         if raced is None:
             raise EnrollmentError("enrollment is unavailable")
         return raced
@@ -108,16 +115,23 @@ class SqlEnrollmentSessionRepository:
         statement = select(enrollment_sessions.c.document).where(
             enrollment_sessions.c.state_digest == state_digest
         )
-        return self._one(statement)
+        return self._one({ENROLLMENT_STATE_DIGEST: state_digest}, statement)
 
-    def _by_id(self, enrollment_id: str) -> EnrollmentSession | None:
+    def _by_id(
+        self, organization_id: str, enrollment_id: str
+    ) -> EnrollmentSession | None:
         statement = select(enrollment_sessions.c.document).where(
-            enrollment_sessions.c.enrollment_id == enrollment_id
+            and_(
+                enrollment_sessions.c.organization_id == organization_id,
+                enrollment_sessions.c.enrollment_id == enrollment_id,
+            )
         )
-        return self._one(statement)
+        return self._one({TENANT: organization_id}, statement)
 
-    def _one(self, statement: Executable) -> EnrollmentSession | None:
-        with self._engine.connect() as transaction:
+    def _one(
+        self, settings: dict[str, str], statement: Executable
+    ) -> EnrollmentSession | None:
+        with scoped(self._engine, settings) as transaction:
             document = transaction.execute(statement).scalar_one_or_none()
         return EnrollmentSession.model_validate(document) if document else None
 
diff --git a/app/identity/repository.py b/app/identity/repository.py
index 8c34f5b..83cbfb7 100644
--- a/app/identity/repository.py
+++ b/app/identity/repository.py
@@ -15,6 +15,14 @@ from app.identity.devices import (
     PairingStatus,
 )
 from app.identity.schema import device_grants, device_pairings
+from app.tenancy import (
+    DEVICE_ACCESS_DIGEST,
+    DEVICE_CODE_DIGEST,
+    DEVICE_REFRESH_DIGEST,
+    USER_CODE_DIGEST,
+    scoped,
+    tenant,
+)
 
 
 class SqlDeviceRepository:
@@ -25,7 +33,9 @@ class SqlDeviceRepository:
 
     def create_pairing(self, record: PairingRecord) -> None:
         try:
-            with self._engine.begin() as transaction:
+            with scoped(
+                self._engine, {DEVICE_CODE_DIGEST: record.device_code_sha256}
+            ) as transaction:
                 transaction.execute(insert(device_pairings).values(_pairing(record)))
         except IntegrityError:
             raise DeviceAuthError("pairing already exists") from None
@@ -53,7 +63,7 @@ class SqlDeviceRepository:
             )
             .values(_pairing(approved))
         )
-        with self._engine.begin() as transaction:
+        with scoped(self._engine, {USER_CODE_DIGEST: user_code_sha256}) as transaction:
             result = transaction.execute(statement)
         if result.rowcount != 1:
             raise DeviceAuthError("pairing is unavailable")
@@ -83,7 +93,9 @@ class SqlDeviceRepository:
             )
             .values(_pairing(replacement))
         )
-        with self._engine.begin() as transaction:
+        with scoped(
+            self._engine, {DEVICE_CODE_DIGEST: device_code_sha256}
+        ) as transaction:
             result = transaction.execute(statement)
         if result.rowcount != 1:
             raise DeviceAuthError("pairing is unavailable")
@@ -91,35 +103,42 @@ class SqlDeviceRepository:
 
     def save_grant(self, grant: DeviceGrant) -> None:
         try:
-            with self._engine.begin() as transaction:
+            with tenant(self._engine, grant.organization_id) as transaction:
                 transaction.execute(insert(device_grants).values(_grant(grant)))
         except IntegrityError:
             raise DeviceAuthError("device grant already exists") from None
 
     def by_access(self, digest: str) -> DeviceGrant | None:
         return self._one_grant(
+            {DEVICE_ACCESS_DIGEST: digest},
             select(device_grants.c.document).where(
                 device_grants.c.access_token_sha256 == digest
-            )
+            ),
         )
 
     def by_refresh(self, digest: str) -> DeviceGrant | None:
         return self._one_grant(
+            {DEVICE_REFRESH_DIGEST: digest},
             select(device_grants.c.document).where(
                 device_grants.c.refresh_token_sha256 == digest
-            )
+            ),
         )
 
     def replace_grant(self, old: DeviceGrant, new: DeviceGrant) -> None:
         statement = delete(device_grants).where(
             and_(
+                # The tenant the old grant was READ under: a replacement can
+                # neither move a device to another tenant nor touch one there.
+                device_grants.c.organization_id == old.organization_id,
                 device_grants.c.device_id == old.device_id,
                 device_grants.c.access_token_sha256 == old.access_token_sha256,
                 device_grants.c.refresh_token_sha256 == old.refresh_token_sha256,
             )
         )
         try:
-            with self._engine.begin() as transaction:
+            if new.organization_id != old.organization_id:
+                raise DeviceAuthError("device grant is unavailable")
+            with tenant(self._engine, old.organization_id) as transaction:
                 result = transaction.execute(statement)
                 if result.rowcount != 1:
                     raise DeviceAuthError("device grant is unavailable")
@@ -129,25 +148,31 @@ class SqlDeviceRepository:
 
     def _pairing_by_user(self, digest: str) -> PairingRecord | None:
         return self._one_pairing(
+            {USER_CODE_DIGEST: digest},
             select(device_pairings.c.document).where(
                 device_pairings.c.user_code_sha256 == digest
-            )
+            ),
         )
 
     def _pairing_by_device(self, digest: str) -> PairingRecord | None:
         return self._one_pairing(
+            {DEVICE_CODE_DIGEST: digest},
             select(device_pairings.c.document).where(
                 device_pairings.c.device_code_sha256 == digest
-            )
+            ),
         )
 
-    def _one_pairing(self, statement: Executable) -> PairingRecord | None:
-        with self._engine.connect() as transaction:
+    def _one_pairing(
+        self, holder: dict[str, str], statement: Executable
+    ) -> PairingRecord | None:
+        with scoped(self._engine, holder) as transaction:
             document = transaction.execute(statement).scalar_one_or_none()
         return PairingRecord.model_validate(document) if document else None
 
-    def _one_grant(self, statement: Executable) -> DeviceGrant | None:
-        with self._engine.connect() as transaction:
+    def _one_grant(
+        self, holder: dict[str, str], statement: Executable
+    ) -> DeviceGrant | None:
+        with scoped(self._engine, holder) as transaction:
             document = transaction.execute(statement).scalar_one_or_none()
         return DeviceGrant.model_validate(document) if document else None
 
diff --git a/app/main.py b/app/main.py
index 7965b0e..67bcdb6 100644
--- a/app/main.py
+++ b/app/main.py
@@ -2,19 +2,22 @@
 
 from __future__ import annotations
 
+from collections.abc import Awaitable, Callable
 from pathlib import Path
 
-from fastapi import FastAPI, HTTPException
+from fastapi import FastAPI, HTTPException, Request, Response
+from fastapi.responses import JSONResponse
 from fastapi.staticfiles import StaticFiles
 from sqlalchemy import Engine, text
 
 from app.api import ApiServices, create_api
-from app.config import RuntimeProfile, Settings
-from app.database import create_database_engine
+from app.config import Environment, RuntimeProfile, Settings
+from app.database import create_broker_database_engine, create_database_engine
 from app.identity.browser_auth import SupabaseBrowserAuth
 from app.identity.browser_store import SqlBrowserStore
 from app.identity.human import SupabaseHumanVerifier
 from app.identity.memberships import SqlMembershipRepository
+from app.runtime_identity import RuntimeIdentityGate, RuntimeIdentityRefused
 from app.web.browser import browser_router
 from app.web.identity import identity_router
 from app.web.logging import install_callback_log_filter
@@ -61,6 +64,34 @@ def create_app(
     )
     application = FastAPI(title="ZEOconnect", version="0.1.0-alpha")
 
+    if configured.environment is Environment.PRODUCTION:
+        # The composed application serves nothing, health included, until the
+        # database says this process holds its profile's restricted identity
+        # and no other. Checked on use: an unreachable database gives a
+        # refusing service, not a process that cannot start.
+        identity = RuntimeIdentityGate(
+            create_broker_database_engine(configured)
+            if configured.runtime_profile is RuntimeProfile.BROKER
+            else engine,
+            configured.runtime_profile,
+        )
+
+        @application.middleware("http")
+        async def require_runtime_identity(
+            request: Request,
+            call_next: Callable[[Request], Awaitable[Response]],
+        ) -> Response:
+            if request.url.path != "/":
+                try:
+                    identity.require()
+                except RuntimeIdentityRefused:
+                    return JSONResponse(
+                        {"detail": "runtime identity refused"},
+                        status_code=503,
+                        headers={"cache-control": "no-store"},
+                    )
+            return await call_next(request)
+
     @application.get("/")
     def root() -> dict[str, str]:
         return {"service": "zeoconnect", "status": "alpha"}
diff --git a/app/runtime_identity.py b/app/runtime_identity.py
new file mode 100644
index 0000000..4eaf428
--- /dev/null
+++ b/app/runtime_identity.py
@@ -0,0 +1,152 @@
+"""Fail closed unless the database identity is the restricted one intended.
+
+Configuration can say "web" while the connection string belongs to a
+privileged user; two URLs can differ as strings and still be the same role.
+This asks the database who the process actually is, and what that identity can
+actually reach, and refuses to serve otherwise.
+
+Designed for a transaction-mode pooler: one statement in one transaction, no
+session state, and it requires ``session_user = current_user`` so that a
+``SET ROLE`` in effect, from anywhere, is itself a refusal.
+
+It is evidence about the role's attributes and grants at the time it ran. It
+is not proof of isolation, and it says nothing about a superuser elsewhere.
+"""
+
+from __future__ import annotations
+
+from collections.abc import Callable
+from dataclasses import dataclass
+from datetime import UTC, datetime, timedelta
+from threading import Lock
+
+from sqlalchemy import Engine, text
+
+from app.config import RuntimeProfile
+
+WEB_LOGIN = "zeoconnect_web_login"
+BROKER_LOGIN = "zeoconnect_broker_login"
+_RECHECK_AFTER = timedelta(minutes=5)
+
+_PROBE = text(
+    """
+    select
+      current_user::text as login,
+      session_user::text as session_login,
+      r.rolsuper as superuser,
+      r.rolbypassrls as bypasses_row_security,
+      r.rolcreaterole as creates_roles,
+      r.rolcreatedb as creates_databases,
+      r.rolreplication as replicates,
+      pg_has_role(current_user, 'zeoconnect_web', 'member') as is_web,
+      pg_has_role(current_user, 'zeoconnect_broker', 'member') as is_broker,
+      pg_has_role(current_user, 'zeoconnect_custody_owner', 'member')
+        as is_custody_owner,
+      pg_has_role(current_user, 'zeoconnect_migrator', 'member') as is_migrator,
+      has_table_privilege(current_user, 'public.credential_envelopes', 'select')
+        as reads_envelopes,
+      has_table_privilege(current_user, 'public.human_browser_sessions', 'select')
+        as reads_browser_sessions,
+      has_schema_privilege(current_user, 'vault', 'usage') as uses_vault
+    from pg_roles r
+    where r.rolname = current_user
+    """
+)
+
+_NEVER = (
+    "superuser",
+    "bypasses_row_security",
+    "creates_roles",
+    "creates_databases",
+    "replicates",
+    "is_custody_owner",
+    "is_migrator",
+    "uses_vault",
+)
+
+
+class RuntimeIdentityRefused(RuntimeError):
+    """The message names the failed expectation and never a connection string."""
+
+
+@dataclass(frozen=True)
+class _Expectation:
+    login: str
+    member_of: str
+    not_member_of: str
+    must_not_read: str
+
+
+_EXPECTED = {
+    RuntimeProfile.WEB: _Expectation(
+        WEB_LOGIN, "is_web", "is_broker", "reads_envelopes"
+    ),
+    RuntimeProfile.BROKER: _Expectation(
+        BROKER_LOGIN, "is_broker", "is_web", "reads_browser_sessions"
+    ),
+}
+
+
+def assert_runtime_identity(engine: Engine, profile: RuntimeProfile) -> None:
+    if engine.dialect.name != "postgresql":
+        raise RuntimeIdentityRefused("runtime identity requires PostgreSQL")
+    try:
+        with engine.begin() as transaction:
+            row = transaction.execute(_PROBE).mappings().one_or_none()
+    except Exception:
+        raise RuntimeIdentityRefused("runtime identity could not be read") from None
+    if row is None:
+        raise RuntimeIdentityRefused("runtime identity could not be read")
+    expected = _EXPECTED[profile]
+    if row["login"] != expected.login:
+        raise RuntimeIdentityRefused("database login is not this profile's identity")
+    if row["session_login"] != row["login"]:
+        raise RuntimeIdentityRefused("a role change is in effect on this connection")
+    for attribute in _NEVER:
+        if row[attribute]:
+            raise RuntimeIdentityRefused(
+                f"database identity is privileged: {attribute}"
+            )
+    if not row[expected.member_of]:
+        raise RuntimeIdentityRefused("database identity lacks this profile's role")
+    if row[expected.not_member_of]:
+        raise RuntimeIdentityRefused("database identity holds the other profile's role")
+    if row[expected.must_not_read]:
+        raise RuntimeIdentityRefused(
+            f"database identity crosses the profile boundary: {expected.must_not_read}"
+        )
+
+
+class RuntimeIdentityGate:
+    """Checked on use rather than at import, so an unreachable database yields
+    a refusing service and not a process that cannot start. A pass is trusted
+    briefly; a refusal is never cached."""
+
+    def __init__(
+        self,
+        engine: Engine,
+        profile: RuntimeProfile,
+        *,
+        clock: Callable[[], datetime] = lambda: datetime.now(UTC),
+    ) -> None:
+        self._engine, self._profile, self._clock = engine, profile, clock
+        self._passed_at: datetime | None = None
+        self._lock = Lock()
+
+    def require(self) -> None:
+        with self._lock:
+            now = self._clock()
+            if self._passed_at is not None and now - self._passed_at < _RECHECK_AFTER:
+                return
+            self._passed_at = None
+            assert_runtime_identity(self._engine, self._profile)
+            self._passed_at = now
+
+
+__all__ = [
+    "BROKER_LOGIN",
+    "WEB_LOGIN",
+    "RuntimeIdentityGate",
+    "RuntimeIdentityRefused",
+    "assert_runtime_identity",
+]
diff --git a/app/tenancy.py b/app/tenancy.py
new file mode 100644
index 0000000..50a23d2
--- /dev/null
+++ b/app/tenancy.py
@@ -0,0 +1,85 @@
+"""Transaction-scoped row-security context.
+
+Row-level security policies read ``current_setting(name, true)``. Production
+runs behind a transaction-mode pooler, where a server connection is handed to
+another client between transactions, so nothing about a request may live in
+session state: every setting here is bound with ``set_config(..., true)``,
+which PostgreSQL discards at the end of the transaction, and it is bound in the
+same transaction as the statements it scopes. Reads open a transaction too, for
+the same reason.
+
+A setting selects which rows a statement may see. It is not authentication:
+the caller must already know, from something it verified, which tenant or
+which one-time digest it is entitled to name.
+"""
+
+from __future__ import annotations
+
+from collections.abc import Iterator, Mapping
+from contextlib import AbstractContextManager, contextmanager
+
+from sqlalchemy import Engine, text
+from sqlalchemy.engine import Connection
+
+TENANT = "zeoconnect.organization_id"
+# Lookups that arrive with no tenant name exactly one row by a digest of a
+# secret only its holder has. Each is granted SELECT (pairings: its own row)
+# and nothing else; the write that follows is tenant-scoped.
+DEVICE_ACCESS_DIGEST = "zeoconnect.device_access_digest"
+DEVICE_REFRESH_DIGEST = "zeoconnect.device_refresh_digest"
+DEVICE_CODE_DIGEST = "zeoconnect.device_code_digest"
+USER_CODE_DIGEST = "zeoconnect.user_code_digest"
+ENROLLMENT_STATE_DIGEST = "zeoconnect.enrollment_state_digest"
+
+_SETTINGS = frozenset(
+    {
+        TENANT,
+        DEVICE_ACCESS_DIGEST,
+        DEVICE_REFRESH_DIGEST,
+        DEVICE_CODE_DIGEST,
+        USER_CODE_DIGEST,
+        ENROLLMENT_STATE_DIGEST,
+    }
+)
+
+
+def bind(transaction: Connection, settings: Mapping[str, str]) -> None:
+    """Bind row-security settings for the rest of this transaction only."""
+
+    for name, value in settings.items():
+        if name not in _SETTINGS:
+            raise ValueError("unknown row-security setting")
+        if not value:
+            # An empty setting would compare equal to nothing, silently. Refuse.
+            raise ValueError("row-security setting is empty")
+    if transaction.dialect.name != "postgresql":
+        return
+    for name, value in settings.items():
+        transaction.execute(
+            text("select set_config(:name, :value, true)"),
+            {"name": name, "value": value},
+        )
+
+
+@contextmanager
+def scoped(engine: Engine, settings: Mapping[str, str]) -> Iterator[Connection]:
+    with engine.begin() as transaction:
+        bind(transaction, settings)
+        yield transaction
+
+
+def tenant(engine: Engine, organization_id: str) -> AbstractContextManager[Connection]:
+    return scoped(engine, {TENANT: organization_id})
+
+
+__all__ = [
+    "DEVICE_ACCESS_DIGEST",
+    "DEVICE_CODE_DIGEST",
+    "DEVICE_REFRESH_DIGEST",
+    "ENROLLMENT_STATE_DIGEST",
+    "TENANT",
+    "USER_CODE_DIGEST",
+    "bind",
+    "scoped",
+    "tenant",
+]
diff --git a/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql b/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql
new file mode 100644
index 0000000..9b20d60
--- /dev/null
+++ b/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql
@@ -0,0 +1,195 @@
+-- Runtime identities, and row security for the tables that had none.
+--
+-- Before this migration sixteen tables had row-level security ENABLED with no
+-- policy and no grant to either runtime role. With no applicable policy
+-- PostgreSQL denies every row, so under the intended roles the Broker could
+-- not read its own connections; under a privileged identity the policies did
+-- not apply at all. Either way the only tenant isolation actually operating on
+-- them was application predicates.
+--
+-- What row security is here, and is not: an additional enforcement layer
+-- against bugs and injection in a well-behaved process. FORCE subjects table
+-- owners to the policies; it never constrains a superuser or a BYPASSRLS role.
+-- A process that may choose zeoconnect.organization_id can name any tenant
+-- within its role's grants. Nothing below defends against a hostile Broker or
+-- against the platform.
+--
+-- NOT EXECUTED. No statement in this file has run against PostgreSQL.
+
+-- 1. Login identities ------------------------------------------------------
+--
+-- Production runs behind a transaction-mode pooler: a server connection is
+-- handed to another client between transactions, so a connection-time
+-- SET ROLE can neither be relied on nor be allowed to leak. The authenticated
+-- identity therefore IS the restricted identity: each login role holds its
+-- privileges by inherited membership in exactly one runtime role and needs no
+-- SET ROLE at all.
+--
+-- They are created NOLOGIN and without a password. Enabling one
+-- (ALTER ROLE ... LOGIN PASSWORD ...) is a deliberate operator act outside
+-- this repository; no credential appears in a migration.
+do $$
+begin
+  if not exists (select from pg_roles where rolname = 'zeoconnect_web_login') then
+    create role zeoconnect_web_login
+      nologin inherit nosuperuser nocreatedb nocreaterole nobypassrls noreplication;
+  end if;
+  if not exists (select from pg_roles where rolname = 'zeoconnect_broker_login') then
+    create role zeoconnect_broker_login
+      nologin inherit nosuperuser nocreatedb nocreaterole nobypassrls noreplication;
+  end if;
+end
+$$;
+
+grant zeoconnect_web to zeoconnect_web_login;
+grant zeoconnect_broker to zeoconnect_broker_login;
+
+-- 2. Tenant-scoped Broker tables --------------------------------------------
+--
+-- Every statement the Broker issues against these names its tenant, and binds
+-- it transaction-locally (app/tenancy.py). Privileges are the least each
+-- access pattern needs; SELECT ... FOR UPDATE needs UPDATE.
+do $$
+declare
+  entry record;
+begin
+  for entry in
+    select * from (values
+      ('connections',                  'select, insert, update'),
+      ('enrollment_sessions',          'select, insert, update'),
+      ('device_grants',                'select, insert, delete'),
+      ('browser_approvals',            'select, insert, update'),
+      ('observation_artifacts',        'select, insert'),
+      ('broker_connections',           'select, insert, update'),
+      ('broker_connector_revisions',   'select, insert, update'),
+      ('broker_executions',            'select, insert, update'),
+      ('broker_execution_history',     'select, insert'),
+      ('broker_execution_receipts',    'select, insert'),
+      ('broker_evidence_references',   'select, insert'),
+      ('broker_confirmation_evidence', 'select, insert'),
+      ('broker_authorization_nonces',  'select, insert'),
+      ('broker_observations',          'select, insert, update'),
+      ('broker_observation_receipts',  'select, insert')
+    ) as listed(table_name, privileges)
+  loop
+    execute format(
+      'revoke all on public.%I from public, anon, authenticated, service_role, zeoconnect_web',
+      entry.table_name);
+    execute format(
+      'grant %s on public.%I to zeoconnect_broker',
+      entry.privileges, entry.table_name);
+    execute format('grant all on public.%I to zeoconnect_migrator', entry.table_name);
+    execute format(
+      'create policy %I on public.%I for all to zeoconnect_broker '
+      'using (organization_id = current_setting(''zeoconnect.organization_id'', true)) '
+      'with check (organization_id = current_setting(''zeoconnect.organization_id'', true))',
+      entry.table_name || '_broker_tenant', entry.table_name);
+    execute format(
+      'create policy %I on public.%I for all to zeoconnect_migrator '
+      'using (true) with check (true)',
+      entry.table_name || '_migrator', entry.table_name);
+  end loop;
+end
+$$;
+
+-- 3. Lookups that arrive with no tenant -------------------------------------
+--
+-- A device presenting a bearer token, and an OAuth callback presenting its
+-- state, name no tenant: the row they identify is how the tenant is learned.
+-- Each may READ exactly the row whose stored digest equals the digest bound
+-- for this transaction, and nothing else. SELECT only: the write that follows
+-- is made under the tenant that read returned, through the policies above.
+-- "is not null" is explicit so an unset setting can never match.
+create policy device_grants_access_lookup on public.device_grants
+  for select to zeoconnect_broker
+  using (
+    current_setting('zeoconnect.device_access_digest', true) is not null
+    and access_token_sha256 = current_setting('zeoconnect.device_access_digest', true)
+  );
+
+create policy device_grants_refresh_lookup on public.device_grants
+  for select to zeoconnect_broker
+  using (
+    current_setting('zeoconnect.device_refresh_digest', true) is not null
+    and refresh_token_sha256 = current_setting('zeoconnect.device_refresh_digest', true)
+  );
+
+create policy enrollment_sessions_state_lookup on public.enrollment_sessions
+  for select to zeoconnect_broker
+  using (
+    current_setting('zeoconnect.enrollment_state_digest', true) is not null
+    and state_digest = current_setting('zeoconnect.enrollment_state_digest', true)
+  );
+
+-- 4. Device pairings: no tenant exists until one is approved -----------------
+--
+-- A pairing is created by an unauthenticated device and has no
+-- organization_id column; the tenant is written into it on approval. The row
+-- is reachable only by the holder of one of its two one-time codes, by digest.
+-- No DELETE.
+revoke all on public.device_pairings
+  from public, anon, authenticated, service_role, zeoconnect_web;
+grant select, insert, update on public.device_pairings to zeoconnect_broker;
+grant all on public.device_pairings to zeoconnect_migrator;
+
+create policy device_pairings_code_holder on public.device_pairings
+  for all to zeoconnect_broker
+  using (
+    (current_setting('zeoconnect.device_code_digest', true) is not null
+      and device_code_sha256 = current_setting('zeoconnect.device_code_digest', true))
+    or
+    (current_setting('zeoconnect.user_code_digest', true) is not null
+      and user_code_sha256 = current_setting('zeoconnect.user_code_digest', true))
+  )
+  with check (
+    (current_setting('zeoconnect.device_code_digest', true) is not null
+      and device_code_sha256 = current_setting('zeoconnect.device_code_digest', true))
+    or
+    (current_setting('zeoconnect.user_code_digest', true) is not null
+      and user_code_sha256 = current_setting('zeoconnect.user_code_digest', true))
+  );
+
+create policy device_pairings_migrator on public.device_pairings
+  for all to zeoconnect_migrator using (true) with check (true);
+
+-- 5. The two newsletter tables were open to every tenant ---------------------
+drop policy newsletter_broker on public.newsletter_effect_results;
+create policy newsletter_effect_results_broker_tenant
+  on public.newsletter_effect_results
+  for all to zeoconnect_broker
+  using (organization_id = current_setting('zeoconnect.organization_id', true))
+  with check (organization_id = current_setting('zeoconnect.organization_id', true));
+
+drop policy draft_observation_broker on public.newsletter_draft_observations;
+create policy newsletter_draft_observations_broker_tenant
+  on public.newsletter_draft_observations
+  for all to zeoconnect_broker
+  using (organization_id = current_setting('zeoconnect.organization_id', true))
+  with check (organization_id = current_setting('zeoconnect.organization_id', true));
+
+-- 6. Owners are subject to the policies too ----------------------------------
+--
+-- Not the private custody tables: their SECURITY DEFINER functions run as the
+-- owner and have no policy to pass, by design.
+do $$
+declare
+  table_name text;
+begin
+  foreach table_name in array array[
+    'connections', 'enrollment_sessions', 'device_pairings', 'device_grants',
+    'browser_approvals', 'observation_artifacts',
+    'broker_connections', 'broker_connector_revisions', 'broker_executions',
+    'broker_execution_history', 'broker_execution_receipts',
+    'broker_evidence_references', 'broker_confirmation_evidence',
+    'broker_authorization_nonces', 'broker_observations',
+    'broker_observation_receipts',
+    'newsletter_effect_results', 'newsletter_draft_observations',
+    'credential_envelopes', 'connection_credential_state', 'credential_cleanup',
+    'revolut_enrollments',
+    'organization_memberships', 'human_login_flows', 'human_browser_sessions'
+  ]
+  loop
+    execute format('alter table public.%I force row level security', table_name);
+  end loop;
+end
+$$;
diff --git a/tests/test_devices.py b/tests/test_devices.py
index 7c81611..757937b 100644
--- a/tests/test_devices.py
+++ b/tests/test_devices.py
@@ -248,6 +248,40 @@ def test_sql_device_grant_survives_restart_rotates_and_revokes() -> None:
     assert isinstance(repository, DeviceRepository)
 
 
+def test_sql_grant_replacement_cannot_cross_tenants() -> None:
+    engine = create_engine(
+        "sqlite+pysqlite:///:memory:",
+        connect_args={"check_same_thread": False},
+        poolclass=StaticPool,
+    )
+    _ENGINES.append(engine)
+    metadata.create_all(engine)
+    repository = SqlDeviceRepository(engine)
+    service = DeviceService(
+        repository=repository,
+        verification_url="https://connect.zeroemployee.org/device",
+        clock=lambda: NOW,
+    )
+    pairing = service.begin(device_name="Member Mac")
+    service.approve(
+        user_code=pairing.user_code,
+        organization_id="org-member",
+        account_id="acct-member",
+    )
+    issued = service.token(device_code=pairing.device_code.get_secret_value())
+    held = service.authenticate(access_token=issued.access_token.get_secret_value())
+    # A replacement is written under the tenant the old grant was read under.
+    with pytest.raises(DeviceAuthError, match="unavailable"):
+        repository.replace_grant(
+            held, held.model_copy(update={"organization_id": "org-other"})
+        )
+    with pytest.raises(DeviceAuthError, match="unavailable"):
+        repository.replace_grant(
+            held.model_copy(update={"organization_id": "org-other"}), held
+        )
+    assert service.authenticate(access_token=issued.access_token.get_secret_value())
+
+
 def test_stale_refresh_cannot_restore_a_rotated_grant() -> None:
     service, repository = _service()
     device_code, _json = _paired(service)
diff --git a/tests/test_enrollment.py b/tests/test_enrollment.py
index 58dc323..0ccceab 100644
--- a/tests/test_enrollment.py
+++ b/tests/test_enrollment.py
@@ -385,6 +385,7 @@ def test_sql_enrollment_consumes_once_and_preserves_terminal_replay() -> None:
     assert consumed.pkce_ref.handle == session.pkce_ref.handle
     assert session.pkce_ref.handle not in consumed.model_dump_json()
     completed = repository.finish(
+        organization_id=session.organization_id,
         enrollment_id=session.enrollment_id,
         status=EnrollmentStatus.COMPLETED,
         result_connection_id="con_google_12345678",
@@ -432,6 +433,7 @@ def test_sql_enrollment_expiry_refuses_without_exchange_state() -> None:
     )
     assert (
         repository.finish(
+            organization_id=session.organization_id,
             enrollment_id=session.enrollment_id,
             status=EnrollmentStatus.COMPLETED,
             result_connection_id="must-not-replace-refusal",
@@ -469,16 +471,26 @@ def test_sql_enrollment_refuses_duplicates_unknowns_and_invalid_finish() -> None
         repository.consume(state_digest="sha256:" + "f" * 64, now=NOW)
     with pytest.raises(EnrollmentError, match="unavailable"):
         repository.finish(
+            organization_id=session.organization_id,
             enrollment_id="enr_missing",
             status=EnrollmentStatus.COMPLETED,
             result_connection_id="con_missing",
         )
     with pytest.raises(EnrollmentError, match="transition"):
         repository.finish(
+            organization_id=session.organization_id,
             enrollment_id=session.enrollment_id,
             status=EnrollmentStatus.COMPLETED,
             result_connection_id="con_too_early",
         )
+    # Knowing an enrollment id is not knowing its tenant.
+    with pytest.raises(EnrollmentError, match="unavailable"):
+        repository.finish(
+            organization_id="org-other",
+            enrollment_id=session.enrollment_id,
+            status=EnrollmentStatus.REFUSED,
+            result_connection_id=None,
+        )
 
 
 def test_simultaneous_sql_claims_have_one_winner(tmp_path: Path) -> None:
diff --git a/tests/test_runtime_identity.py b/tests/test_runtime_identity.py
new file mode 100644
index 0000000..53343d9
--- /dev/null
+++ b/tests/test_runtime_identity.py
@@ -0,0 +1,383 @@
+"""Row-security context, the fail-closed identity probe, and the migration text.
+
+Nothing here runs against PostgreSQL. The probe is exercised against a stand-in
+that answers as PostgreSQL would; the policies are asserted as text.
+"""
+
+from __future__ import annotations
+
+import re
+from collections.abc import Iterator
+from contextlib import contextmanager
+from datetime import UTC, datetime, timedelta
+from pathlib import Path
+from types import SimpleNamespace
+from typing import Any, cast
+
+import pytest
+from fastapi.testclient import TestClient
+from sqlalchemy import Engine, create_engine
+
+from app.config import Environment, RuntimeProfile, Settings
+from app.main import create_app
+from app.runtime_identity import (
+    BROKER_LOGIN,
+    WEB_LOGIN,
+    RuntimeIdentityGate,
+    RuntimeIdentityRefused,
+    assert_runtime_identity,
+)
+from app.tenancy import DEVICE_ACCESS_DIGEST, TENANT, bind, scoped, tenant
+
+ROOT = Path(__file__).resolve().parents[1]
+MIGRATIONS = ROOT / "supabase" / "migrations"
+THIS = MIGRATIONS / "20260921210000_runtime_identities_and_tenant_policies.sql"
+
+WEB_ROW: dict[str, object] = {
+    "login": WEB_LOGIN,
+    "session_login": WEB_LOGIN,
+    "superuser": False,
+    "bypasses_row_security": False,
+    "creates_roles": False,
+    "creates_databases": False,
+    "replicates": False,
+    "is_web": True,
+    "is_broker": False,
+    "is_custody_owner": False,
+    "is_migrator": False,
+    "reads_envelopes": False,
+    "reads_browser_sessions": True,
+    "uses_vault": False,
+}
+BROKER_ROW = WEB_ROW | {
+    "login": BROKER_LOGIN,
+    "session_login": BROKER_LOGIN,
+    "is_web": False,
+    "is_broker": True,
+    "reads_envelopes": True,
+    "reads_browser_sessions": False,
+}
+
+
+class FakePostgres:
+    """Answers the probe; records every statement and its parameters."""
+
+    def __init__(self, row: dict[str, object] | None, *, fail: bool = False) -> None:
+        self.row, self.fail = row, fail
+        self.dialect = SimpleNamespace(name="postgresql")
+        self.statements: list[tuple[str, dict[str, str]]] = []
+        self.probes = 0
+
+    @contextmanager
+    def begin(self) -> Iterator[FakePostgres]:
+        if self.fail:
+            raise RuntimeError("postgresql://user:credential-canary@host/db")
+        yield self
+
+    def execute(
+        self, statement: object, parameters: dict[str, str] | None = None
+    ) -> Any:
+        self.statements.append((str(statement), parameters or {}))
+        if "pg_roles" in str(statement):
+            self.probes += 1
+        return SimpleNamespace(
+            mappings=lambda: SimpleNamespace(one_or_none=lambda: self.row)
+        )
+
+
+def _engine(fake: FakePostgres) -> Engine:
+    return cast(Engine, fake)
+
+
+# -- row-security context ---------------------------------------------------
+
+
+def test_settings_are_bound_transaction_locally_and_by_parameter() -> None:
+    fake = FakePostgres(None)
+    with tenant(_engine(fake), "org-a'; drop table x; --") as transaction:
+        assert transaction is fake  # type: ignore[comparison-overlap]
+    [(statement, parameters)] = fake.statements
+    # The third argument is what makes it die with the transaction.
+    assert statement == "select set_config(:name, :value, true)"
+    assert parameters == {"name": TENANT, "value": "org-a'; drop table x; --"}
+
+
+def test_an_empty_or_unknown_setting_is_refused_before_any_statement() -> None:
+    fake = FakePostgres(None)
+    with pytest.raises(ValueError, match="empty"), scoped(_engine(fake), {TENANT: ""}):
+        pass
+    with (
+        pytest.raises(ValueError, match="unknown"),
+        scoped(_engine(fake), {"zeoconnect.anything": "x"}),
+    ):
+        pass
+    assert fake.statements == []
+
+
+def test_binding_is_a_no_op_on_sqlite_and_still_validates() -> None:
+    engine = create_engine("sqlite+pysqlite:///:memory:")
+    with scoped(engine, {DEVICE_ACCESS_DIGEST: "sha256:abc"}) as transaction:
+        bind(transaction, {TENANT: "org-a"})
+        with pytest.raises(ValueError):
+            bind(transaction, {TENANT: ""})
+
+
+def test_tenant_tables_are_never_reached_outside_a_scoped_transaction() -> None:
+    for module in (
+        "app/connections/repository.py",
+        "app/identity/repository.py",
+        "app/enrollment/repository.py",
+        "app/broker/approvals.py",
+        "app/broker/artifacts.py",
+        "app/broker/execution_store.py",
+        "app/connectors/newsletter.py",
+        "app/connectors/kit_observation.py",
+    ):
+        source = (ROOT / module).read_text()
+        assert not re.search(r"engine\.(begin|connect)\(\)", source), module
+        assert "app.tenancy" in source, module
+
+
+# -- the identity probe -----------------------------------------------------
+
+
+@pytest.mark.parametrize(
+    ("profile", "row"),
+    [(RuntimeProfile.WEB, WEB_ROW), (RuntimeProfile.BROKER, BROKER_ROW)],
+)
+def test_the_intended_identity_passes(
+    profile: RuntimeProfile, row: dict[str, object]
+) -> None:
+    assert_runtime_identity(_engine(FakePostgres(row)), profile)
+
+
+@pytest.mark.parametrize(
+    ("profile", "change", "message"),
+    [
+        (
+            RuntimeProfile.WEB,
+            {"login": "postgres", "session_login": "postgres"},
+            "login",
+        ),
+        (
+            RuntimeProfile.WEB,
+            {"login": BROKER_LOGIN, "session_login": BROKER_LOGIN},
+            "login",
+        ),
+        (
+            RuntimeProfile.BROKER,
+            {"login": WEB_LOGIN, "session_login": WEB_LOGIN},
+            "login",
+        ),
+        (RuntimeProfile.WEB, {"session_login": "postgres"}, "role change"),
+        (RuntimeProfile.WEB, {"superuser": True}, "superuser"),
+        (RuntimeProfile.WEB, {"bypasses_row_security": True}, "bypasses_row_security"),
+        (RuntimeProfile.BROKER, {"creates_roles": True}, "creates_roles"),
+        (RuntimeProfile.BROKER, {"creates_databases": True}, "creates_databases"),
+        (RuntimeProfile.BROKER, {"replicates": True}, "replicates"),
+        (RuntimeProfile.BROKER, {"is_custody_owner": True}, "is_custody_owner"),
+        (RuntimeProfile.WEB, {"is_migrator": True}, "is_migrator"),
+        (RuntimeProfile.BROKER, {"uses_vault": True}, "uses_vault"),
+        (RuntimeProfile.WEB, {"is_web": False}, "lacks"),
+        (RuntimeProfile.WEB, {"is_broker": True}, "other profile"),
+        (RuntimeProfile.BROKER, {"is_web": True}, "other profile"),
+        (RuntimeProfile.WEB, {"reads_envelopes": True}, "reads_envelopes"),
+        (RuntimeProfile.BROKER, {"reads_browser_sessions": True}, "reads_browser"),
+    ],
+)
+def test_every_other_identity_is_refused(
+    profile: RuntimeProfile, change: dict[str, object], message: str
+) -> None:
+    base = WEB_ROW if profile is RuntimeProfile.WEB else BROKER_ROW
+    with pytest.raises(RuntimeIdentityRefused, match=message):
+        assert_runtime_identity(_engine(FakePostgres(base | change)), profile)
+
+
+def test_no_answer_no_database_and_no_postgres_all_refuse_without_leaking() -> None:
+    with pytest.raises(RuntimeIdentityRefused, match="could not be read"):
+        assert_runtime_identity(_engine(FakePostgres(None)), RuntimeProfile.WEB)
+    with pytest.raises(RuntimeIdentityRefused) as refused:
+        assert_runtime_identity(
+            _engine(FakePostgres(WEB_ROW, fail=True)), RuntimeProfile.WEB
+        )
+    assert "canary" not in str(refused.value)
+    assert refused.value.__cause__ is None and refused.value.__suppress_context__
+    with pytest.raises(RuntimeIdentityRefused, match="PostgreSQL"):
+        assert_runtime_identity(
+            create_engine("sqlite+pysqlite:///:memory:"), RuntimeProfile.WEB
+        )
+
+
+def test_a_pass_is_trusted_briefly_and_a_refusal_never() -> None:
+    now = datetime(2026, 9, 21, tzinfo=UTC)
+    fake = FakePostgres(dict(WEB_ROW))
+    gate = RuntimeIdentityGate(_engine(fake), RuntimeProfile.WEB, clock=lambda: now)
+    gate.require()
+    gate.require()
+    assert fake.probes == 1
+    now += timedelta(minutes=6)
+    fake.row = WEB_ROW | {"superuser": True}
+    for _ in range(2):
+        with pytest.raises(RuntimeIdentityRefused):
+            gate.require()
+    assert fake.probes == 3
+    fake.row = dict(WEB_ROW)
+    gate.require()
+    assert fake.probes == 4
+
+
+def _production() -> Settings:
+    return Settings.model_validate(
+        {
+            "environment": Environment.PRODUCTION,
+            "base_url": "https://connect.example",
+            "database_url": "postgresql+psycopg://u:p@pooler.example:6543/postgres",
+            "supabase_project_ref": "project",
+            "session_secret_ref": "session-vault-id",
+            "authorization_signing_ref": "signing-vault-id",
+        }
+    )
+
+
+@pytest.mark.parametrize("row", [WEB_ROW | {"login": "postgres"}, None])
+def test_production_serves_nothing_under_the_wrong_identity(
+    row: dict[str, object] | None,
+) -> None:
+    fake = FakePostgres(row)
+    application = create_app(settings=_production(), database_engine=_engine(fake))
+    with TestClient(application) as client:
+        for path in ("/healthz", "/signin", "/connections/setup/google.drive"):
+            response = client.get(path)
+            assert response.status_code == 503, path
+            assert response.json() == {"detail": "runtime identity refused"}
+            assert response.headers["cache-control"] == "no-store"
+        assert client.get("/").status_code == 200
+
+
+def test_production_serves_under_the_intended_identity() -> None:
+    fake = FakePostgres(dict(WEB_ROW))
+    fake.connect = fake.begin  # type: ignore[attr-defined]
+    application = create_app(settings=_production(), database_engine=_engine(fake))
+    with TestClient(application) as client:
+        assert client.get("/healthz").status_code == 200
+
+
+# -- the migration, as text -------------------------------------------------
+
+
+def _sql() -> str:
+    return re.sub(r"--[^\n]*", "", THIS.read_text())
+
+
+def _all_sql() -> str:
+    return "\n".join(
+        re.sub(r"--[^\n]*", "", path.read_text())
+        for path in sorted(MIGRATIONS.glob("*.sql"))
+    )
+
+
+def test_login_roles_carry_no_credential_and_no_privilege_of_their_own() -> None:
+    sql = _sql()
+    for login, runtime in (
+        ("zeoconnect_web_login", "zeoconnect_web"),
+        ("zeoconnect_broker_login", "zeoconnect_broker"),
+    ):
+        created = re.search(rf"create role {login}\s+([^;]+);", sql)
+        assert created is not None
+        attributes = created.group(1).split()
+        assert attributes == [
+            "nologin",
+            "inherit",
+            "nosuperuser",
+            "nocreatedb",
+            "nocreaterole",
+            "nobypassrls",
+            "noreplication",
+        ]
+        assert f"grant {runtime} to {login};" in sql
+        # Privileges arrive only through the one runtime role.
+        assert not re.search(rf"grant [^;]* on [^;]* to {login}", sql)
+    assert "password" not in sql.lower()
+    assert "set role" not in sql.lower()
+
+
+def test_every_public_table_ends_with_forced_row_security_and_a_runtime_policy() -> (
+    None
+):
+    everything = _all_sql()
+    created = set(re.findall(r"create table public\.(\w+)", everything))
+    dropped = set(re.findall(r"drop table public\.(\w+)", everything))
+    tables = created - dropped
+    assert {"connections", "device_pairings", "broker_executions"} <= tables
+    forced = set(
+        re.findall(
+            r"'(\w+)'",
+            _sql()
+            .split("force row level security")[0]
+            .split("foreach table_name in array array[")[1],
+        )
+    )
+    assert forced == tables
+    listed = dict(re.findall(r"\('(\w+)',\s+'([a-z, ]+)'\)", _sql()))
+    explicit = set(re.findall(r"create policy \w+\s+on public\.(\w+)", everything))
+    for table in tables:
+        assert table in listed or table in explicit, table
+        assert re.search(
+            rf"alter table public\.{table}\s+enable row level security", everything
+        ), table
+
+
+def test_no_runtime_policy_is_open_to_every_tenant_any_more() -> None:
+    everything = _all_sql()
+    policies = re.findall(
+        r"create policy (\w+)\s+on public\.(\w+)\s+for \w+ to (\w+)\s+using \(true\)",
+        everything,
+    )
+    open_runtime = {
+        name for name, _table, role in policies if role != "zeoconnect_migrator"
+    }
+    assert open_runtime == {"newsletter_broker", "draft_observation_broker"}
+    for name in open_runtime:
+        assert re.search(rf"drop policy {name} on public\.\w+;", _sql()), name
+
+
+def test_least_privilege_and_the_web_role_gains_nothing() -> None:
+    sql = _sql()
+    listed = dict(re.findall(r"\('(\w+)',\s+'([a-z, ]+)'\)", sql))
+    assert len(listed) == 15
+    assert listed["device_grants"] == "select, insert, delete"
+    assert listed["observation_artifacts"] == "select, insert"
+    # SELECT ... FOR UPDATE needs UPDATE; append-only journals do not get it.
+    assert listed["broker_connector_revisions"] == "select, insert, update"
+    for journal in (
+        "broker_execution_history",
+        "broker_execution_receipts",
+        "broker_evidence_references",
+        "broker_confirmation_evidence",
+        "broker_authorization_nonces",
+        "broker_observation_receipts",
+    ):
+        assert listed[journal] == "select, insert"
+    assert not any("delete" in p for t, p in listed.items() if t != "device_grants")
+    assert "grant select, insert, update on public.device_pairings" in sql
+    assert not re.search(r"grant [^;]* to zeoconnect_web\b(?!_login)", sql)
+    assert not re.search(r"to (anon|authenticated|service_role|public)\b", sql)
+
+
+def test_tenantless_lookups_are_select_only_and_never_match_an_unset_setting() -> None:
+    sql = _sql()
+    for policy, setting in (
+        ("device_grants_access_lookup", "zeoconnect.device_access_digest"),
+        ("device_grants_refresh_lookup", "zeoconnect.device_refresh_digest"),
+        ("enrollment_sessions_state_lookup", "zeoconnect.enrollment_state_digest"),
+    ):
+        body = re.search(rf"create policy {policy}[^;]+;", sql)
+        assert body is not None
+        text = body.group(0)
+        assert "for select to zeoconnect_broker" in text
+        assert "with check" not in text
+        assert f"current_setting('{setting}', true) is not null" in text
+    pairing = re.search(r"create policy device_pairings_code_holder[^;]+;", sql)
+    assert pairing is not None
+    assert pairing.group(0).count("is not null") == 4
+    assert "organization_id" not in pairing.group(0)
````

## `uv.lock` change

````diff

````


# H. Verification log at `28f1b3f17017`

Unedited except that ANSI colour codes are stripped.

````text
uv run ruff format --check app tests scripts
80 files already formatted
uv run ruff check app tests scripts
All checks passed!
uv run mypy
Success: no issues found in 80 source files
uv run pytest --cov=app --cov-report=term-missing --cov-fail-under=90
============================= test session starts ==============================
platform darwin -- Python 3.14.3, pytest-9.1.1, pluggy-1.6.0
rootdir: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-worktrees/principal-revolut-hosted-read-20260920
configfile: pyproject.toml
testpaths: tests
plugins: anyio-4.15.1, cov-7.1.0
collected 340 items

tests/test_api.py .....                                                  [  1%]
tests/test_artifacts.py ...                                              [  2%]
tests/test_availability.py ....                                          [  3%]
tests/test_broker_execution_store.py ......                              [  5%]
tests/test_browser_auth.py ....................................          [ 15%]
tests/test_config.py ........                                            [ 18%]
tests/test_connections.py ......                                         [ 20%]
tests/test_connectors.py ..............                                  [ 24%]
tests/test_custody.py .............                                      [ 27%]
tests/test_deployment.py .........                                       [ 30%]
tests/test_devices.py ........                                           [ 32%]
tests/test_draft_recovery.py .....                                       [ 34%]
tests/test_enrollment.py ..................                              [ 39%]
tests/test_human_identity.py .............................               [ 48%]
tests/test_member_broker.py .........                                    [ 50%]
tests/test_native_api.py ..                                              [ 51%]
tests/test_newsroom_connectors.py ....                                   [ 52%]
tests/test_revolut_credentials.py ...................................... [ 63%]
................                                                         [ 68%]
tests/test_revolut_credentials_postgres.py ssssssssssss                  [ 72%]
tests/test_revolut_enrollment.py ........................                [ 79%]
tests/test_runtime_identity.py .................................         [ 88%]
tests/test_setup_pages.py .......................                        [ 95%]
tests/test_supabase_custody.py .............../Users/rodbot/.local/share/uv/python/cpython-3.14.3-macos-aarch64-none/lib/python3.14/collections/__init__.py:453: ResourceWarning: unclosed database in <sqlite3.Connection object at 0x10f887790>
  @classmethod
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/Users/rodbot/.local/share/uv/python/cpython-3.14.3-macos-aarch64-none/lib/python3.14/collections/__init__.py:453: ResourceWarning: unclosed database in <sqlite3.Connection object at 0x10f84cb80>
  @classmethod
ResourceWarning: Enable tracemalloc to get the object allocation traceback
                           [100%]

=============================== warnings summary ===============================
.venv/lib/python3.14/site-packages/fastapi/testclient.py:1
  /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-worktrees/principal-revolut-hosted-read-20260920/.venv/lib/python3.14/site-packages/fastapi/testclient.py:1: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient as TestClient  # noqa

.venv/lib/python3.14/site-packages/starlette/testclient.py:53
  /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-worktrees/principal-revolut-hosted-read-20260920/.venv/lib/python3.14/site-packages/starlette/testclient.py:53: DeprecationWarning: The anyio.abc.BlockingPortal alias is deprecated, use anyio.from_thread.BlockingPortal instead.
    _PortalFactoryType = Callable[[], AbstractContextManager[anyio.abc.BlockingPortal]]

tests/test_draft_recovery.py::test_saved_response_recovers_confirmation_and_exact_replay
  /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-worktrees/principal-revolut-hosted-read-20260920/.venv/lib/python3.14/site-packages/sqlalchemy/sql/dml.py:219: ResourceWarning: unclosed database in <sqlite3.Connection object at 0x10f7eea70>
    consider += tuple(self._dict_parameters.values())
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/test_draft_recovery.py::test_gateway_routes_only_newsroom_data_and_preserves_receiving_auth
  /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-worktrees/principal-revolut-hosted-read-20260920/.venv/lib/python3.14/site-packages/httpx/_transports/asgi.py:99: ResourceWarning: unclosed database in <sqlite3.Connection object at 0x10f84cf40>
    async def handle_async_request(
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/test_setup_pages.py::test_setup_uses_the_shared_catalogue_without_offering_unadmitted_enrollment[social.bluesky]
  <string>:0: ResourceWarning: unclosed database in <sqlite3.Connection object at 0x10fdc0400>
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform darwin, python 3.14.3-final-0 _______________

Name                                    Stmts   Miss Branch BrPart   Cover   Missing
------------------------------------------------------------------------------------
app/__init__.py                             1      0      0      0 100.00%
app/api/__init__.py                         2      0      0      0 100.00%
app/api/application.py                    134      2     10      1  97.92%   130, 145
app/api/protocol.py                        43      2     14      3  91.23%   54, 63->51, 70
app/broker/__init__.py                      5      0      0      0 100.00%
app/broker/approvals.py                    59      9     12      4  78.87%   31-42, 63, 88, 106, 115
app/broker/artifacts.py                    65      2     10      0  97.33%   130-131
app/broker/execution_store.py             303     28     82     20  86.49%   84->exit, 92-98, 141-145, 580, 603, 626, 629, 631, 647-648, 680, 683, 685, 723, 779, 781, 783, 790, 792, 807, 809, 811, 813, 815
app/broker/kernel_schema.py                17      0      0      0 100.00%
app/broker/member.py                      219     16     62     18  87.90%   146, 167, 172, 218, 232, 315, 428, 438, 445, 485, 497, 543, 583, 600, 604, 680
app/broker/schema.py                        4      0      0      0 100.00%
app/config.py                              73      0     34      0 100.00%
app/connections/__init__.py                 4      0      0      0 100.00%
app/connections/availability.py            30      0     14      0 100.00%
app/connections/models.py                  57      1     12      1  97.10%   68
app/connections/repository.py              54      1      6      1  96.67%   156
app/connections/schema.py                   3      0      0      0 100.00%
app/connectors/__init__.py                  3      0      0      0 100.00%
app/connectors/bluesky.py                 116      7     10      2  92.86%   62, 171-173, 204-205, 207
app/connectors/gmail.py                    98     13     32     13  80.00%   42, 44, 61, 69, 94, 99, 103, 111, 118, 130, 172, 184, 187
app/connectors/google_workspace.py        101     13     16      7  82.91%   76, 79, 106, 110-113, 116, 184, 189, 201-202, 204
app/connectors/kit_observation.py          57      3     10      3  91.04%   48, 91, 120
app/connectors/newsletter.py               86      8     18      5  85.58%   67, 74, 100-102, 140, 143-145, 231->251
app/connectors/newsroom_registry.py        25      3      4      0  89.66%   60-64
app/connectors/revolut_auth.py             87      1     14      1  98.02%   102
app/connectors/revolut_credentials.py     457      9    120      9  96.53%   634-636, 947, 1082, 1131->1133, 1249->1231, 1271->1292, 1301, 1414-1417, 1432->1436, 1495-1496, 1529->1541
app/connectors/revolut_enrollment.py      228      6     38      3  96.62%   232-233, 339, 441->451, 530-531, 670
app/custody/__init__.py                     4      0      0      0 100.00%
app/custody/envelope.py                   191      8     18      3  94.74%   248, 313, 346-347, 391, 395->397, 458, 483-484
app/custody/repository.py                  43      7      4      1  82.98%   34-35, 56-64, 104
app/custody/schema.py                       4      0      0      0 100.00%
app/custody/supabase.py                    50      0      8      0 100.00%
app/database.py                            18      0      4      0 100.00%
app/editorial_gateway.py                   29      4     12      2  85.37%   23, 49-50, 54
app/enrollment/__init__.py                  3      0      0      0 100.00%
app/enrollment/oauth.py                   180     10     32      7  91.98%   110, 144, 147, 153, 158, 266, 272, 349-353
app/enrollment/repository.py               71      7     22      2  86.02%   66-68, 109-112
app/enrollment/schema.py                    4      0      0      0 100.00%
app/identity/__init__.py                    3      0      0      0 100.00%
app/identity/browser_auth.py               69      1     14      0  98.80%   167
app/identity/browser_store.py             104      3     24      1  95.31%   89-98
app/identity/devices.py                   183      5     28      5  95.26%   123, 136, 250, 289, 297
app/identity/human.py                      85      0     32      0 100.00%
app/identity/memberships.py                39      2     12      2  92.16%   70, 87
app/identity/repository.py                 84      7     18      4  89.22%   69, 79, 101, 108-109, 144, 147
app/identity/schema.py                      5      0      0      0 100.00%
app/main.py                                72      3     22      2  94.68%   59, 127-130
app/runtime_identity.py                    58      0     20      0 100.00%
app/tenancy.py                             30      0     10      0 100.00%
app/web/__init__.py                         0      0      0      0 100.00%
app/web/browser.py                        217     14     38      2  93.73%   44, 136, 178-179, 195-196, 279-280, 299-300, 359-360, 368-369
app/web/identity.py                        32      0      4      0 100.00%
app/web/logging.py                         16      2      6      2  81.82%   11->17, 13->17, 15-16
app/web/setup.py                           18      0      2      0 100.00%
------------------------------------------------------------------------------------
TOTAL                                    3943    197    848    124  92.97%
Required test coverage of 90% reached. Total coverage: 92.97%
=========================== short test summary info ============================
SKIPPED [1] tests/test_revolut_credentials_postgres.py:110: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:118: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:141: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:157: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:176: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:212: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:245: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:301: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:351: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:375: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:398: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:428: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
================= 328 passed, 12 skipped, 5 warnings in 7.50s ==================
uv run python scripts/deploy_release_v2.py --self-test
deploy release v2 instrument self-test passed
````
