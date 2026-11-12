# PR 15 — R15-1/2/3/5/6 corrections, diff since the head you reviewed

head `f985858dec65f34abd17bb0c19d79e391f22fdd2` · base: reviewed head `28f1b3f17017605b3e75495d4fe28327ae510be4` · `make verify`: deploy release v2 instrument self-test passed · not run on PostgreSQL.

1. **R15-1** — the pairing `WITH CHECK` now requires `document->>'organization_id'` to be null or equal to `zeoconnect.organization_id`, and a `SECURITY DEFINER` trigger pins tenant and account once set, so a second code holder cannot move an approved pairing. The text test asserting the opposite was replaced.
2. **R15-2** — you are right; every comparison goes through `nullif(..., '')`, and section 7 adds `CHECK (<col> <> '')` on every compared column, so the guard means what it says instead of relying on no row being empty.
3. **R15-3** — the fixed list is gone: the test scans the whole package, with a written reason per exception. It found real offenders, as you predicted. All five now go through `tenancy`, including the Revolut `_bind`, and a second test forbids any module from naming a `zeoconnect.*` setting or calling `set_config`. `UNSET` is now an explicit spelling for "bind deliberately so it matches nothing" (the browser store needs it); an accidental empty value is still refused.
4. **R15-4** — checked: `create_database_engine` does pass `prepare_threshold=None`, but **only when `environment is PRODUCTION`**. A preview or any non-production deployment behind 6543 would hit exactly the failure you describe. I have not changed it; say whether you want it unconditional for any pooler URL.
5. **R15-5** — grants are now `WITH INHERIT TRUE, SET FALSE`, README states **PostgreSQL 16+**. The `session_user = current_user` check stays as a belt-and-braces refusal, with a comment saying why.
6. **R15-6** — the probe recurses `pg_auth_members` and takes `bool_or` of the four attributes over every reachable role.
7. Your two smaller notes are recorded in the changelog as **not fixed here**: pairings still have no DELETE or retention; the gate is production-only, and a preview is covered instead by `assert_production_ready` refusing a Broker URL and credential admission.

## Diff `28f1b3f17017..f985858dec65`

```
 CHANGELOG.md                                       |  18 +++
 README.md                                          |   8 +-
 app/connectors/revolut_credentials.py              |  48 ++-----
 app/connectors/revolut_enrollment.py               |  38 ++----
 app/custody/repository.py                          |  26 ++--
 app/identity/browser_store.py                      |  18 +--
 app/identity/memberships.py                        |  16 +--
 app/runtime_identity.py                            |  25 +++-
 app/tenancy.py                                     |  41 +++++-
 ...0000_runtime_identities_and_tenant_policies.sql | 148 +++++++++++++++++----
 tests/test_runtime_identity.py                     | 125 +++++++++++++----
 11 files changed, 350 insertions(+), 161 deletions(-)
```

````diff
diff --git a/CHANGELOG.md b/CHANGELOG.md
index cfacdee..1cd9702 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -48,6 +48,24 @@ newsletter policies were `using (true)`.
   the current deploy script connects as the project's primary database user
   and **will now answer 503 `runtime identity refused`** until the login roles
   are enabled and the runtime URLs use them. The deploy script is unchanged.
+- **Review corrections (R15-1, R15-2, R15-3, R15-5, R15-6).** A pairing's code
+  digest identifies its row but no longer authorizes a tenant: a write carrying
+  one must be made under that tenant, and a trigger pins the tenant and account
+  once set. A transaction-local setting reads back as the empty string on a
+  reused pooled connection rather than NULL, so every policy compares through
+  `nullif(..., '')` and every compared column is CHECKed non-empty. The "no
+  unscoped access" test now scans the whole package with a written reason for
+  each exception, and the five modules that bound settings their own way
+  (including the Revolut ones) go through the single allowlist; no module may
+  name a setting or call `set_config` itself. The login grants are explicit
+  `WITH INHERIT TRUE, SET FALSE`, which removes the ability to assume a role
+  instead of detecting it afterwards, and requires **PostgreSQL 16 or later**.
+  The probe takes role attributes over every role the login inherits,
+  recursively, so a role granted later is covered without editing it.
+- **Not fixed here:** device pairings still have no DELETE and no retention, so
+  expired pairings accumulate; the gate runs in production only, and a preview
+  is covered instead by the existing refusal of a Broker URL and of credential
+  admission.
 - **Limits.** Row security is a layer against bugs and injection in a
   well-behaved process. `FORCE` binds table owners, never superusers or
   `BYPASSRLS` roles, and a process that chooses the tenant setting can name any
diff --git a/README.md b/README.md
index a53ba1f..29eaccb 100644
--- a/README.md
+++ b/README.md
@@ -110,7 +110,13 @@ under the Broker profile. A Broker startup without those services refuses; a Web
 startup supplied with them also refuses. In production the application also
 refuses every route but `/` until the database confirms that the process holds
 its profile's restricted login (`zeoconnect_web_login` or
-`zeoconnect_broker_login`) and nothing more; the deploy script does not yet
+`zeoconnect_broker_login`) and nothing more. **The schema requires PostgreSQL 16
+or later**, because those logins are granted `WITH INHERIT TRUE, SET FALSE` so
+that they carry the runtime role's privileges without being able to assume any
+role; on an earlier major version that grant is a syntax error. Preview
+deployments are not covered by the gate, which runs in production only: a
+preview refuses a Broker database URL and credential admission instead
+(`assert_production_ready`); the deploy script does not yet
 provision those logins, so a deployment it produces refuses. Deployment must provision the distinct
 identities and compose the SQL repositories, broker, custody and trusted member
 browser flow before an end-to-end member alpha can be accepted. Health checks do
diff --git a/app/connectors/revolut_credentials.py b/app/connectors/revolut_credentials.py
index 46c0f15..892d62c 100644
--- a/app/connectors/revolut_credentials.py
+++ b/app/connectors/revolut_credentials.py
@@ -88,7 +88,7 @@ from sqlalchemy import (
 )
 from sqlalchemy.engine import Connection, RowMapping
 from sqlalchemy.exc import IntegrityError
-from sqlalchemy.sql import ColumnElement, Update, text
+from sqlalchemy.sql import ColumnElement, Update
 from zeo_core.contracts.connections import SecretRef
 from zeo_core.integrations.revolut import RevolutEnvironment
 
@@ -98,6 +98,7 @@ from app.connections.schema import metadata
 from app.connectors.revolut_auth import RevolutTokenGateway, TokenFailure, TokenGrant
 from app.custody import CustodyScope, EnumerableCustody
 from app.custody.envelope import CustodyError
+from app.tenancy import TENANT, scoped
 
 TOKEN_KIND = "oauth-token"
 REFRESH_BEFORE_EXPIRY = timedelta(minutes=5)
@@ -433,8 +434,7 @@ class SqlCredentialStateRepository:
         self._engine = engine
 
     def create(self, state: CredentialState) -> None:
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, state.organization_id)
+        with scoped(self._engine, {TENANT: state.organization_id}) as transaction:
             transaction.execute(
                 insert(credential_state).values(**state.model_dump(mode="python"))
             )
@@ -442,8 +442,7 @@ class SqlCredentialStateRepository:
     def get(
         self, *, organization_id: str, connection_id: str
     ) -> CredentialState | None:
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, organization_id)
+        with scoped(self._engine, {TENANT: organization_id}) as transaction:
             row = (
                 transaction.execute(
                     select(credential_state).where(_row(organization_id, connection_id))
@@ -519,8 +518,7 @@ class SqlCredentialStateRepository:
                 updated_at=now,
             )
         )
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, state.organization_id)
+        with scoped(self._engine, {TENANT: state.organization_id}) as transaction:
             # Lock order is always credential row, then candidate row, here and
             # in abandon_candidate, so the two can never deadlock or interleave.
             _lock_credential_row(
@@ -589,8 +587,7 @@ class SqlCredentialStateRepository:
         now: datetime,
         claim_id: str | None = None,
     ) -> None:
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, state.organization_id)
+        with scoped(self._engine, {TENANT: state.organization_id}) as transaction:
             if reason != CANDIDATE:
                 if reason == UNRECORDED and _is_in_use(
                     _lock_credential_row(
@@ -644,8 +641,7 @@ class SqlCredentialStateRepository:
     def _decide(
         self, organization_id: str, secret_ref: str, *, pending_only: bool
     ) -> bool:
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, organization_id)
+        with scoped(self._engine, {TENANT: organization_id}) as transaction:
             owed = (
                 transaction.execute(
                     select(_k.connection_id, _k.claim_id, _k.reason).where(
@@ -705,8 +701,7 @@ class SqlCredentialStateRepository:
         claim_id: str,
         now: datetime,
     ) -> None:
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, state.organization_id)
+        with scoped(self._engine, {TENANT: state.organization_id}) as transaction:
             _lock_credential_row(
                 transaction, state.organization_id, state.connection_id
             )
@@ -727,8 +722,7 @@ class SqlCredentialStateRepository:
     def cleanup_owed(
         self, *, organization_id: str, connection_id: str
     ) -> tuple[CleanupObligation, ...]:
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, organization_id)
+        with scoped(self._engine, {TENANT: organization_id}) as transaction:
             rows = transaction.execute(
                 select(_k.secret_ref, _k.reason, _k.claim_id)
                 .where(
@@ -740,8 +734,7 @@ class SqlCredentialStateRepository:
             return tuple(CleanupObligation.model_validate(dict(row)) for row in rows)
 
     def cleanup_done(self, *, organization_id: str, secret_ref: str) -> None:
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, organization_id)
+        with scoped(self._engine, {TENANT: organization_id}) as transaction:
             transaction.execute(
                 delete(credential_cleanup).where(
                     _k.organization_id == organization_id,
@@ -750,8 +743,7 @@ class SqlCredentialStateRepository:
             )
 
     def note_rejected(self, state: CredentialState) -> int:
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, state.organization_id)
+        with scoped(self._engine, {TENANT: state.organization_id}) as transaction:
             transaction.execute(
                 update(credential_state)
                 .where(
@@ -810,8 +802,7 @@ class SqlCredentialStateRepository:
     def mark_revoked(
         self, *, organization_id: str, connection_id: str, now: datetime
     ) -> None:
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, organization_id)
+        with scoped(self._engine, {TENANT: organization_id}) as transaction:
             transaction.execute(
                 update(credential_state)
                 .where(_row(organization_id, connection_id), _c.revoked_at.is_(None))
@@ -819,8 +810,7 @@ class SqlCredentialStateRepository:
             )
 
     def forget_unused(self, state: CredentialState) -> bool:
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, state.organization_id)
+        with scoped(self._engine, {TENANT: state.organization_id}) as transaction:
             return (
                 transaction.execute(
                     delete(credential_state).where(
@@ -833,8 +823,7 @@ class SqlCredentialStateRepository:
             )
 
     def _changed(self, state: CredentialState, statement: Update) -> bool:
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, state.organization_id)
+        with scoped(self._engine, {TENANT: state.organization_id}) as transaction:
             return transaction.execute(statement).rowcount == 1
 
 
@@ -941,15 +930,6 @@ def _row(organization_id: str, connection_id: str) -> ColumnElement[bool]:
     )
 
 
-def _bind_tenant(transaction: Connection, organization_id: str) -> None:
-    if transaction.dialect.name != "postgresql":
-        return
-    transaction.execute(
-        text("select set_config('zeoconnect.organization_id', :value, true)"),
-        {"value": organization_id},
-    )
-
-
 class CredentialProblem(StrEnum):
     """Why no provider call result exists. None of these is a diagnosis."""
 
diff --git a/app/connectors/revolut_enrollment.py b/app/connectors/revolut_enrollment.py
index 562d0bc..96968b1 100644
--- a/app/connectors/revolut_enrollment.py
+++ b/app/connectors/revolut_enrollment.py
@@ -48,10 +48,8 @@ from sqlalchemy import (
     Table,
     insert,
     select,
-    text,
 )
 from sqlalchemy import update as sql_update
-from sqlalchemy.engine import Connection
 from zeo_core.integrations.revolut import (
     RevolutAPIError,
     RevolutBusinessClient,
@@ -80,6 +78,7 @@ from app.connectors.revolut_credentials import (
 from app.custody import EnumerableCustody
 from app.custody.envelope import CustodyError
 from app.enrollment.oauth import EnrollmentError
+from app.tenancy import CONSENT_STATE_DIGEST, TENANT, scoped
 
 ACCOUNTS_LIST = "revolut.business.accounts.list"
 TRANSACTIONS_READ_PAGE = "revolut.business.transactions.read_page"
@@ -93,7 +92,7 @@ _CONSENT_HOSTS = {
     RevolutEnvironment.SANDBOX: "https://sandbox-business.revolut.com/app-confirm",
 }
 _UNAVAILABLE = "enrollment is unavailable"
-_TENANT = "zeoconnect.organization_id"
+_UNUSED_TENANT = "zeoconnect.organization_id"
 
 revolut_enrollments = Table(
     "revolut_enrollments",
@@ -252,8 +251,9 @@ class RevolutEnrollmentService:
                     updated_at=now,
                 )
             )
-            with self._engine.begin() as transaction:
-                _bind(transaction, _TENANT, principal.organization_id)
+            with scoped(
+                self._engine, {TENANT: principal.organization_id}
+            ) as transaction:
                 transaction.execute(
                     insert(revolut_enrollments).values(
                         organization_id=principal.organization_id,
@@ -398,15 +398,13 @@ class RevolutEnrollmentService:
         # exact digest belongs to, through a SELECT-only policy that exposes
         # nothing but the row carrying that digest. Step two consumes it under
         # the ordinary tenant policy.
-        with self._engine.begin() as transaction:
-            _bind(transaction, "zeoconnect.consent_state_digest", digest)
+        with scoped(self._engine, {CONSENT_STATE_DIGEST: digest}) as transaction:
             organization = transaction.execute(
                 select(_e.organization_id).where(_e.state_digest == digest)
             ).scalar_one_or_none()
         claimed = None
         if organization is not None:
-            with self._engine.begin() as transaction:
-                _bind(transaction, _TENANT, organization)
+            with scoped(self._engine, {TENANT: organization}) as transaction:
                 claimed = (
                     transaction.execute(
                         sql_update(revolut_enrollments)
@@ -475,8 +473,7 @@ class RevolutEnrollmentService:
         """
 
         cutoff = self._clock() - ENROLLMENT_LIFETIME
-        with self._engine.begin() as transaction:
-            _bind(transaction, _TENANT, organization_id)
+        with scoped(self._engine, {TENANT: organization_id}) as transaction:
             stale = (
                 transaction.execute(
                     select(_e.connection_id).where(
@@ -591,8 +588,7 @@ class RevolutEnrollmentService:
             self._credentials.reconcile(
                 organization_id=organization_id, connection_id=connection_id
             )
-        with self._engine.begin() as transaction:
-            _bind(transaction, _TENANT, organization_id)
+        with scoped(self._engine, {TENANT: organization_id}) as transaction:
             transaction.execute(
                 sql_update(revolut_enrollments)
                 .where(
@@ -608,8 +604,7 @@ class RevolutEnrollmentService:
             )
 
     def _row(self, organization_id: str, connection_id: str) -> _Enrollment:
-        with self._engine.begin() as transaction:
-            _bind(transaction, _TENANT, organization_id)
+        with scoped(self._engine, {TENANT: organization_id}) as transaction:
             row = (
                 transaction.execute(
                     select(revolut_enrollments).where(
@@ -647,8 +642,7 @@ class RevolutEnrollmentService:
         allowed: tuple[EnrollmentStep, ...],
         **values: object,
     ) -> bool:
-        with self._engine.begin() as transaction:
-            _bind(transaction, _TENANT, row.organization_id)
+        with scoped(self._engine, {TENANT: row.organization_id}) as transaction:
             return (
                 transaction.execute(
                     sql_update(revolut_enrollments)
@@ -663,16 +657,6 @@ class RevolutEnrollmentService:
             )
 
 
-def _bind(transaction: Connection, setting: str, value: str) -> None:
-    """Bind a row-level-security setting for this transaction (PostgreSQL)."""
-
-    if transaction.dialect.name == "postgresql":
-        transaction.execute(
-            text("select set_config(:setting, :value, true)"),
-            {"setting": setting, "value": value},
-        )
-
-
 def _digest(value: str) -> str:
     return "sha256:" + hashlib.sha256(value.encode()).hexdigest()
 
diff --git a/app/custody/repository.py b/app/custody/repository.py
index 2ec3e00..e346962 100644
--- a/app/custody/repository.py
+++ b/app/custody/repository.py
@@ -4,7 +4,7 @@ from __future__ import annotations
 
 from datetime import datetime
 
-from sqlalchemy import Connection, Engine, and_, delete, insert, or_, select, text
+from sqlalchemy import Engine, and_, delete, insert, or_, select
 from sqlalchemy.exc import IntegrityError
 
 from app.custody.envelope import (
@@ -13,6 +13,7 @@ from app.custody.envelope import (
     EnvelopeReference,
 )
 from app.custody.schema import credential_envelopes
+from app.tenancy import TENANT, scoped
 
 
 class SqlCredentialEnvelopeRepository:
@@ -28,8 +29,9 @@ class SqlCredentialEnvelopeRepository:
             "document": envelope.model_dump(mode="json"),
         }
         try:
-            with self._engine.begin() as transaction:
-                _bind_tenant(transaction, envelope.organization_id)
+            with scoped(
+                self._engine, {TENANT: envelope.organization_id}
+            ) as transaction:
                 transaction.execute(insert(credential_envelopes).values(values))
         except IntegrityError:
             raise CustodyError("credential reference already exists") from None
@@ -43,8 +45,7 @@ class SqlCredentialEnvelopeRepository:
                 credential_envelopes.c.secret_ref == secret_ref,
             )
         )
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, organization_id)
+        with scoped(self._engine, {TENANT: organization_id}) as transaction:
             document = transaction.execute(statement).scalar_one_or_none()
         return (
             CredentialEnvelope.model_validate(document)
@@ -59,8 +60,7 @@ class SqlCredentialEnvelopeRepository:
                 credential_envelopes.c.secret_ref == secret_ref,
             )
         )
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, organization_id)
+        with scoped(self._engine, {TENANT: organization_id}) as transaction:
             transaction.execute(statement)
 
     def list_references(
@@ -92,19 +92,9 @@ class SqlCredentialEnvelopeRepository:
                     and_(table.created_at == created_at, table.secret_ref > secret_ref),
                 )
             )
-        with self._engine.begin() as transaction:
-            _bind_tenant(transaction, organization_id)
+        with scoped(self._engine, {TENANT: organization_id}) as transaction:
             rows = transaction.execute(statement).mappings().all()
         return tuple(EnvelopeReference.model_validate(dict(row)) for row in rows)
 
 
-def _bind_tenant(transaction: Connection, organization_id: str) -> None:
-    if transaction.dialect.name != "postgresql":
-        return
-    transaction.execute(
-        text("select set_config('zeoconnect.organization_id', :value, true)"),
-        {"value": organization_id},
-    )
-
-
 __all__ = ["SqlCredentialEnvelopeRepository"]
diff --git a/app/identity/browser_store.py b/app/identity/browser_store.py
index 7d6c493..1a034b3 100644
--- a/app/identity/browser_store.py
+++ b/app/identity/browser_store.py
@@ -28,6 +28,7 @@ from sqlalchemy.exc import IntegrityError
 from app.connections.schema import metadata
 from app.identity.browser_auth import HumanTokens, pkce_challenge
 from app.identity.human import VerifiedHuman
+from app.tenancy import BROWSER_DIGEST, SESSION_DIGEST, UNSET, bind
 
 flows = Table(
     "human_login_flows",
@@ -84,16 +85,17 @@ class SqlBrowserStore:
     def _transaction(
         self, *, browser: str = "", session: str = "", serialize_browser: bool = False
     ) -> Iterator[Connection]:
+        # UNSET where a digest is not known yet: the policy compares it
+        # through nullif(), so it matches no row.
         with self._engine.begin() as transaction:
+            bind(
+                transaction,
+                {
+                    BROWSER_DIGEST: browser or UNSET,
+                    SESSION_DIGEST: session or UNSET,
+                },
+            )
             if self._engine.dialect.name == "postgresql":
-                transaction.execute(
-                    text(
-                        "select set_config('zeoconnect.browser_digest', "
-                        ":browser, true), "
-                        "set_config('zeoconnect.session_digest', :session, true)"
-                    ),
-                    {"browser": browser, "session": session},
-                )
                 if serialize_browser:
                     transaction.execute(
                         text(
diff --git a/app/identity/memberships.py b/app/identity/memberships.py
index 4909a24..4d06b59 100644
--- a/app/identity/memberships.py
+++ b/app/identity/memberships.py
@@ -21,11 +21,11 @@ from sqlalchemy import (
     and_,
     or_,
     select,
-    text,
 )
 
 from app.connections.schema import metadata
 from app.identity.human import VerifiedHuman
+from app.tenancy import IDENTITY_ISSUER, IDENTITY_SUBJECT, scoped
 
 memberships = Table(
     "organization_memberships",
@@ -82,16 +82,10 @@ class SqlMembershipRepository:
             .order_by(memberships.c.organization_id)
             .limit(limit)
         )
-        with self._engine.begin() as transaction:
-            if self._engine.dialect.name == "postgresql":
-                transaction.execute(
-                    text(
-                        "select set_config('zeoconnect.identity_issuer', "
-                        ":issuer, true), "
-                        "set_config('zeoconnect.identity_subject', :subject, true)"
-                    ),
-                    {"issuer": human.issuer, "subject": str(human.subject)},
-                )
+        with scoped(
+            self._engine,
+            {IDENTITY_ISSUER: human.issuer, IDENTITY_SUBJECT: str(human.subject)},
+        ) as transaction:
             rows = transaction.execute(statement).mappings().all()
         result = []
         for row in rows:
diff --git a/app/runtime_identity.py b/app/runtime_identity.py
index 4eaf428..cf3e875 100644
--- a/app/runtime_identity.py
+++ b/app/runtime_identity.py
@@ -28,16 +28,26 @@ WEB_LOGIN = "zeoconnect_web_login"
 BROKER_LOGIN = "zeoconnect_broker_login"
 _RECHECK_AFTER = timedelta(minutes=5)
 
+# Attributes are taken over EVERY role the login inherits, found recursively,
+# so a role granted later is covered without editing this query. Attributes do
+# not inherit in PostgreSQL, but a login that may assume such a role can obtain
+# them, and `pg_has_role(..., 'USAGE')` already told us it may.
 _PROBE = text(
     """
+    with recursive held as (
+      select oid from pg_roles where rolname = current_user
+      union
+      select m.roleid from pg_auth_members m join held on m.member = held.oid
+    ),
+    reachable as (select r.* from pg_roles r join held on r.oid = held.oid)
     select
       current_user::text as login,
       session_user::text as session_login,
-      r.rolsuper as superuser,
-      r.rolbypassrls as bypasses_row_security,
-      r.rolcreaterole as creates_roles,
-      r.rolcreatedb as creates_databases,
-      r.rolreplication as replicates,
+      bool_or(reachable.rolsuper) as superuser,
+      bool_or(reachable.rolbypassrls) as bypasses_row_security,
+      bool_or(reachable.rolcreaterole) as creates_roles,
+      bool_or(reachable.rolcreatedb) as creates_databases,
+      bool_or(reachable.rolreplication) as replicates,
       pg_has_role(current_user, 'zeoconnect_web', 'member') as is_web,
       pg_has_role(current_user, 'zeoconnect_broker', 'member') as is_broker,
       pg_has_role(current_user, 'zeoconnect_custody_owner', 'member')
@@ -48,8 +58,7 @@ _PROBE = text(
       has_table_privilege(current_user, 'public.human_browser_sessions', 'select')
         as reads_browser_sessions,
       has_schema_privilege(current_user, 'vault', 'usage') as uses_vault
-    from pg_roles r
-    where r.rolname = current_user
+    from reachable
     """
 )
 
@@ -101,6 +110,8 @@ def assert_runtime_identity(engine: Engine, profile: RuntimeProfile) -> None:
     if row["login"] != expected.login:
         raise RuntimeIdentityRefused("database login is not this profile's identity")
     if row["session_login"] != row["login"]:
+        # The grant is SET FALSE, so this should be unreachable; it is checked
+        # because a deployment may predate that option or a venue may not have it.
         raise RuntimeIdentityRefused("a role change is in effect on this connection")
     for attribute in _NEVER:
         if row[attribute]:
diff --git a/app/tenancy.py b/app/tenancy.py
index 50a23d2..181bee4 100644
--- a/app/tenancy.py
+++ b/app/tenancy.py
@@ -30,6 +30,12 @@ DEVICE_REFRESH_DIGEST = "zeoconnect.device_refresh_digest"
 DEVICE_CODE_DIGEST = "zeoconnect.device_code_digest"
 USER_CODE_DIGEST = "zeoconnect.user_code_digest"
 ENROLLMENT_STATE_DIGEST = "zeoconnect.enrollment_state_digest"
+CONSENT_STATE_DIGEST = "zeoconnect.consent_state_digest"
+# The browser's own row security, bound by the Web profile.
+BROWSER_DIGEST = "zeoconnect.browser_digest"
+SESSION_DIGEST = "zeoconnect.session_digest"
+IDENTITY_ISSUER = "zeoconnect.identity_issuer"
+IDENTITY_SUBJECT = "zeoconnect.identity_subject"
 
 _SETTINGS = frozenset(
     {
@@ -39,19 +45,34 @@ _SETTINGS = frozenset(
         DEVICE_CODE_DIGEST,
         USER_CODE_DIGEST,
         ENROLLMENT_STATE_DIGEST,
+        CONSENT_STATE_DIGEST,
+        BROWSER_DIGEST,
+        SESSION_DIGEST,
+        IDENTITY_ISSUER,
+        IDENTITY_SUBJECT,
     }
 )
 
 
+# Deliberately absent, written where a policy must match nothing. A policy
+# compares with ``nullif(current_setting(name, true), '')``, so this reads back
+# as NULL and equals no row; a column that a policy compares is CHECKed
+# non-empty so it can never be this value either.
+UNSET = ""
+
+
 def bind(transaction: Connection, settings: Mapping[str, str]) -> None:
-    """Bind row-security settings for the rest of this transaction only."""
+    """Bind row-security settings for the rest of this transaction only.
 
-    for name, value in settings.items():
+    A value must be a real one, or ``UNSET`` written deliberately. An
+    accidental empty string is refused here rather than silently matching
+    nothing, because "matches nothing" and "was never bound" must not be the
+    same mistake.
+    """
+
+    for name in settings:
         if name not in _SETTINGS:
             raise ValueError("unknown row-security setting")
-        if not value:
-            # An empty setting would compare equal to nothing, silently. Refuse.
-            raise ValueError("row-security setting is empty")
     if transaction.dialect.name != "postgresql":
         return
     for name, value in settings.items():
@@ -63,6 +84,10 @@ def bind(transaction: Connection, settings: Mapping[str, str]) -> None:
 
 @contextmanager
 def scoped(engine: Engine, settings: Mapping[str, str]) -> Iterator[Connection]:
+    """Every value must be non-empty; use ``bind`` with ``UNSET`` otherwise."""
+
+    if not all(settings.values()):
+        raise ValueError("row-security setting is empty")
     with engine.begin() as transaction:
         bind(transaction, settings)
         yield transaction
@@ -73,11 +98,17 @@ def tenant(engine: Engine, organization_id: str) -> AbstractContextManager[Conne
 
 
 __all__ = [
+    "BROWSER_DIGEST",
+    "CONSENT_STATE_DIGEST",
     "DEVICE_ACCESS_DIGEST",
     "DEVICE_CODE_DIGEST",
     "DEVICE_REFRESH_DIGEST",
     "ENROLLMENT_STATE_DIGEST",
+    "IDENTITY_ISSUER",
+    "IDENTITY_SUBJECT",
+    "SESSION_DIGEST",
     "TENANT",
+    "UNSET",
     "USER_CODE_DIGEST",
     "bind",
     "scoped",
diff --git a/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql b/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql
index 9b20d60..3741bd6 100644
--- a/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql
+++ b/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql
@@ -41,8 +41,11 @@ begin
 end
 $$;
 
-grant zeoconnect_web to zeoconnect_web_login;
-grant zeoconnect_broker to zeoconnect_broker_login;
+-- INHERIT so the login carries the runtime role's privileges with no SET ROLE,
+-- and SET FALSE so it cannot assume any other role at all. Both options need
+-- PostgreSQL 16 or later; this schema requires 16+ (see README).
+grant zeoconnect_web to zeoconnect_web_login with inherit true, set false;
+grant zeoconnect_broker to zeoconnect_broker_login with inherit true, set false;
 
 -- 2. Tenant-scoped Broker tables --------------------------------------------
 --
@@ -81,8 +84,8 @@ begin
     execute format('grant all on public.%I to zeoconnect_migrator', entry.table_name);
     execute format(
       'create policy %I on public.%I for all to zeoconnect_broker '
-      'using (organization_id = current_setting(''zeoconnect.organization_id'', true)) '
-      'with check (organization_id = current_setting(''zeoconnect.organization_id'', true))',
+      'using (organization_id = nullif(current_setting(''zeoconnect.organization_id'', true), '''')) '
+      'with check (organization_id = nullif(current_setting(''zeoconnect.organization_id'', true), ''''))',
       entry.table_name || '_broker_tenant', entry.table_name);
     execute format(
       'create policy %I on public.%I for all to zeoconnect_migrator '
@@ -99,26 +102,29 @@ $$;
 -- Each may READ exactly the row whose stored digest equals the digest bound
 -- for this transaction, and nothing else. SELECT only: the write that follows
 -- is made under the tenant that read returned, through the policies above.
--- "is not null" is explicit so an unset setting can never match.
+-- A transaction-local setting does not become NULL again when the transaction
+-- ends: on a reused pooled connection it reads back as the empty string. Every
+-- comparison goes through nullif(..., ''), and section 7 makes every compared
+-- column non-empty, so "unset" can never equal a stored value.
 create policy device_grants_access_lookup on public.device_grants
   for select to zeoconnect_broker
   using (
-    current_setting('zeoconnect.device_access_digest', true) is not null
-    and access_token_sha256 = current_setting('zeoconnect.device_access_digest', true)
+    nullif(current_setting('zeoconnect.device_access_digest', true), '') is not null
+    and access_token_sha256 = nullif(current_setting('zeoconnect.device_access_digest', true), '')
   );
 
 create policy device_grants_refresh_lookup on public.device_grants
   for select to zeoconnect_broker
   using (
-    current_setting('zeoconnect.device_refresh_digest', true) is not null
-    and refresh_token_sha256 = current_setting('zeoconnect.device_refresh_digest', true)
+    nullif(current_setting('zeoconnect.device_refresh_digest', true), '') is not null
+    and refresh_token_sha256 = nullif(current_setting('zeoconnect.device_refresh_digest', true), '')
   );
 
 create policy enrollment_sessions_state_lookup on public.enrollment_sessions
   for select to zeoconnect_broker
   using (
-    current_setting('zeoconnect.enrollment_state_digest', true) is not null
-    and state_digest = current_setting('zeoconnect.enrollment_state_digest', true)
+    nullif(current_setting('zeoconnect.enrollment_state_digest', true), '') is not null
+    and state_digest = nullif(current_setting('zeoconnect.enrollment_state_digest', true), '')
   );
 
 -- 4. Device pairings: no tenant exists until one is approved -----------------
@@ -135,20 +141,52 @@ grant all on public.device_pairings to zeoconnect_migrator;
 create policy device_pairings_code_holder on public.device_pairings
   for all to zeoconnect_broker
   using (
-    (current_setting('zeoconnect.device_code_digest', true) is not null
-      and device_code_sha256 = current_setting('zeoconnect.device_code_digest', true))
-    or
-    (current_setting('zeoconnect.user_code_digest', true) is not null
-      and user_code_sha256 = current_setting('zeoconnect.user_code_digest', true))
+    device_code_sha256
+      = nullif(current_setting('zeoconnect.device_code_digest', true), '')
+    or user_code_sha256
+      = nullif(current_setting('zeoconnect.user_code_digest', true), '')
   )
+  -- A code digest identifies the row; it does not authorize a tenant. A write
+  -- carrying a tenant must be made UNDER that tenant, exactly as every other
+  -- tenantless lookup here writes under the tenant its read returned. Once
+  -- set, the tenant and account are pinned by the trigger below.
   with check (
-    (current_setting('zeoconnect.device_code_digest', true) is not null
-      and device_code_sha256 = current_setting('zeoconnect.device_code_digest', true))
-    or
-    (current_setting('zeoconnect.user_code_digest', true) is not null
-      and user_code_sha256 = current_setting('zeoconnect.user_code_digest', true))
+    (
+      device_code_sha256
+        = nullif(current_setting('zeoconnect.device_code_digest', true), '')
+      or user_code_sha256
+        = nullif(current_setting('zeoconnect.user_code_digest', true), '')
+    )
+    and (
+      document->>'organization_id' is null
+      or document->>'organization_id'
+        = nullif(current_setting('zeoconnect.organization_id', true), '')
+    )
   );
 
+create or replace function private.zeoconnect_pin_pairing_tenant()
+  returns trigger language plpgsql security definer set search_path = '' as $$
+begin
+  if old.document->>'organization_id' is not null
+     and new.document->>'organization_id'
+         is distinct from old.document->>'organization_id' then
+    raise exception 'pairing tenant is immutable';
+  end if;
+  if old.document->>'account_id' is not null
+     and new.document->>'account_id' is distinct from old.document->>'account_id' then
+    raise exception 'pairing account is immutable';
+  end if;
+  return new;
+end
+$$;
+
+alter function private.zeoconnect_pin_pairing_tenant()
+  owner to zeoconnect_custody_owner;
+
+create trigger zeoconnect_pin_pairing_tenant
+  before update on public.device_pairings
+  for each row execute function private.zeoconnect_pin_pairing_tenant();
+
 create policy device_pairings_migrator on public.device_pairings
   for all to zeoconnect_migrator using (true) with check (true);
 
@@ -157,15 +195,15 @@ drop policy newsletter_broker on public.newsletter_effect_results;
 create policy newsletter_effect_results_broker_tenant
   on public.newsletter_effect_results
   for all to zeoconnect_broker
-  using (organization_id = current_setting('zeoconnect.organization_id', true))
-  with check (organization_id = current_setting('zeoconnect.organization_id', true));
+  using (organization_id = nullif(current_setting('zeoconnect.organization_id', true), ''))
+  with check (organization_id = nullif(current_setting('zeoconnect.organization_id', true), ''));
 
 drop policy draft_observation_broker on public.newsletter_draft_observations;
 create policy newsletter_draft_observations_broker_tenant
   on public.newsletter_draft_observations
   for all to zeoconnect_broker
-  using (organization_id = current_setting('zeoconnect.organization_id', true))
-  with check (organization_id = current_setting('zeoconnect.organization_id', true));
+  using (organization_id = nullif(current_setting('zeoconnect.organization_id', true), ''))
+  with check (organization_id = nullif(current_setting('zeoconnect.organization_id', true), ''));
 
 -- 6. Owners are subject to the policies too ----------------------------------
 --
@@ -193,3 +231,63 @@ begin
   end loop;
 end
 $$;
+
+-- 7. A compared column can never hold the value an unset setting reads as -----
+--
+-- A transaction-local setting does not become NULL again when the transaction
+-- ends: on a reused pooled connection current_setting(name, true) returns the
+-- empty string. Policies compare through nullif(..., ''), and these constraints
+-- make the other side of every comparison non-empty too.
+do $$
+declare
+  entry record;
+begin
+  for entry in
+    select * from (values
+      ('connections', 'organization_id'),
+      ('enrollment_sessions', 'organization_id'),
+      ('enrollment_sessions', 'state_digest'),
+      ('device_grants', 'organization_id'),
+      ('device_grants', 'access_token_sha256'),
+      ('device_grants', 'refresh_token_sha256'),
+      ('device_pairings', 'device_code_sha256'),
+      ('device_pairings', 'user_code_sha256'),
+      ('browser_approvals', 'organization_id'),
+      ('observation_artifacts', 'organization_id'),
+      ('broker_connections', 'organization_id'),
+      ('broker_connector_revisions', 'organization_id'),
+      ('broker_executions', 'organization_id'),
+      ('broker_execution_history', 'organization_id'),
+      ('broker_execution_receipts', 'organization_id'),
+      ('broker_evidence_references', 'organization_id'),
+      ('broker_confirmation_evidence', 'organization_id'),
+      ('broker_authorization_nonces', 'organization_id'),
+      ('broker_observations', 'organization_id'),
+      ('broker_observation_receipts', 'organization_id'),
+      ('newsletter_effect_results', 'organization_id'),
+      ('newsletter_draft_observations', 'organization_id'),
+      ('credential_envelopes', 'organization_id'),
+      ('connection_credential_state', 'organization_id'),
+      ('credential_cleanup', 'organization_id'),
+      ('revolut_enrollments', 'organization_id'),
+      ('organization_memberships', 'issuer'),
+      ('human_login_flows', 'browser_digest'),
+      ('human_browser_sessions', 'session_digest'),
+      ('human_browser_sessions', 'browser_digest')
+    ) as listed(table_name, column_name)
+  loop
+    execute format(
+      'alter table public.%I add constraint %I check (%I <> %L)',
+      entry.table_name,
+      entry.table_name || '_' || entry.column_name || '_not_empty',
+      entry.column_name,
+      '');
+  end loop;
+end
+$$;
+
+-- revolut_enrollments.state_digest is nullable (cleared when consumed), so it
+-- takes the null-tolerant form rather than the loop's.
+alter table public.revolut_enrollments
+  add constraint revolut_enrollments_state_digest_not_empty
+  check (state_digest is null or state_digest <> '');
diff --git a/tests/test_runtime_identity.py b/tests/test_runtime_identity.py
index 53343d9..cb7690b 100644
--- a/tests/test_runtime_identity.py
+++ b/tests/test_runtime_identity.py
@@ -27,7 +27,7 @@ from app.runtime_identity import (
     RuntimeIdentityRefused,
     assert_runtime_identity,
 )
-from app.tenancy import DEVICE_ACCESS_DIGEST, TENANT, bind, scoped, tenant
+from app.tenancy import DEVICE_ACCESS_DIGEST, TENANT, UNSET, bind, scoped, tenant
 
 ROOT = Path(__file__).resolve().parents[1]
 MIGRATIONS = ROOT / "supabase" / "migrations"
@@ -118,24 +118,52 @@ def test_binding_is_a_no_op_on_sqlite_and_still_validates() -> None:
     engine = create_engine("sqlite+pysqlite:///:memory:")
     with scoped(engine, {DEVICE_ACCESS_DIGEST: "sha256:abc"}) as transaction:
         bind(transaction, {TENANT: "org-a"})
-        with pytest.raises(ValueError):
-            bind(transaction, {TENANT: ""})
-
-
-def test_tenant_tables_are_never_reached_outside_a_scoped_transaction() -> None:
-    for module in (
-        "app/connections/repository.py",
-        "app/identity/repository.py",
-        "app/enrollment/repository.py",
-        "app/broker/approvals.py",
-        "app/broker/artifacts.py",
-        "app/broker/execution_store.py",
-        "app/connectors/newsletter.py",
-        "app/connectors/kit_observation.py",
-    ):
-        source = (ROOT / module).read_text()
-        assert not re.search(r"engine\.(begin|connect)\(\)", source), module
-        assert "app.tenancy" in source, module
+        with pytest.raises(ValueError, match="unknown"):
+            bind(transaction, {"zeoconnect.invented": "x"})
+    # An accidental empty value is refused; UNSET is the deliberate spelling,
+    # and a policy compares it through nullif(), so it matches no row.
+    with pytest.raises(ValueError, match="empty"), scoped(engine, {TENANT: ""}):
+        pass
+    with scoped(engine, {TENANT: "org-a"}) as transaction:
+        bind(transaction, {TENANT: UNSET})
+
+
+ALLOWED = {  # every entry needs a one-line reason, reviewed like code
+    "app/tenancy.py": "the helper itself",
+    "app/runtime_identity.py": "the identity probe; reads no tenant table",
+    "app/main.py": "the health check; `select 1` only",
+    "app/custody/supabase.py": (
+        "calls the definer functions, which bind their own scope from the "
+        "binding argument and consult no setting"
+    ),
+    "app/identity/browser_store.py": (
+        "one contextmanager that binds through tenancy.bind and then takes an "
+        "advisory lock in the same transaction"
+    ),
+}
+
+
+def test_no_module_reaches_the_database_outside_the_tenancy_helpers() -> None:
+    """R15-3. A scan of the whole package, so a new module cannot escape it."""
+
+    offenders = sorted(
+        str(path.relative_to(ROOT))
+        for path in (ROOT / "app").rglob("*.py")
+        if str(path.relative_to(ROOT)) not in ALLOWED
+        and re.search(r"engine\.(begin|connect)\(\)", path.read_text())
+    )
+    assert offenders == [], offenders
+
+
+def test_every_row_security_setting_goes_through_one_allowlist() -> None:
+    """No module may bind a setting name of its own."""
+
+    for path in (ROOT / "app").rglob("*.py"):
+        if path.name == "tenancy.py":
+            continue
+        source = path.read_text()
+        assert "set_config" not in source, path
+        assert not re.search(r"'zeoconnect\.\w+'", source), path
 
 
 # -- the identity probe -----------------------------------------------------
@@ -294,7 +322,10 @@ def test_login_roles_carry_no_credential_and_no_privilege_of_their_own() -> None
             "nobypassrls",
             "noreplication",
         ]
-        assert f"grant {runtime} to {login};" in sql
+        # R15-5: SET FALSE removes the ability to assume any role, rather
+        # than relying on detecting a SET ROLE afterwards; INHERIT is explicit
+        # instead of the version-dependent default.
+        assert f"grant {runtime} to {login} with inherit true, set false;" in sql
         # Privileges arrive only through the one runtime role.
         assert not re.search(rf"grant [^;]* on [^;]* to {login}", sql)
     assert "password" not in sql.lower()
@@ -318,7 +349,7 @@ def test_every_public_table_ends_with_forced_row_security_and_a_runtime_policy()
         )
     )
     assert forced == tables
-    listed = dict(re.findall(r"\('(\w+)',\s+'([a-z, ]+)'\)", _sql()))
+    listed = _privileges(_sql())
     explicit = set(re.findall(r"create policy \w+\s+on public\.(\w+)", everything))
     for table in tables:
         assert table in listed or table in explicit, table
@@ -341,9 +372,16 @@ def test_no_runtime_policy_is_open_to_every_tenant_any_more() -> None:
         assert re.search(rf"drop policy {name} on public\.\w+;", _sql()), name
 
 
+def _privileges(sql: str) -> dict[str, str]:
+    """The grant loop's table list, not section 7's (table, column) pairs."""
+
+    block = sql.split("as listed(table_name, privileges)")[0]
+    return dict(re.findall(r"\('(\w+)',\s+'([a-z, ]+)'\)", block))
+
+
 def test_least_privilege_and_the_web_role_gains_nothing() -> None:
     sql = _sql()
-    listed = dict(re.findall(r"\('(\w+)',\s+'([a-z, ]+)'\)", sql))
+    listed = _privileges(sql)
     assert len(listed) == 15
     assert listed["device_grants"] == "select, insert, delete"
     assert listed["observation_artifacts"] == "select, insert"
@@ -376,8 +414,45 @@ def test_tenantless_lookups_are_select_only_and_never_match_an_unset_setting() -
         text = body.group(0)
         assert "for select to zeoconnect_broker" in text
         assert "with check" not in text
-        assert f"current_setting('{setting}', true) is not null" in text
+        # R15-2: a setting reads back as '' on a reused pooled connection,
+        # never NULL, so the guard goes through nullif().
+        assert f"nullif(current_setting('{setting}', true), '') is not null" in text
     pairing = re.search(r"create policy device_pairings_code_holder[^;]+;", sql)
     assert pairing is not None
-    assert pairing.group(0).count("is not null") == 4
-    assert "organization_id" not in pairing.group(0)
+    # R15-1: a code digest identifies the row; it does not authorize a tenant.
+    check = pairing.group(0).split("with check", 1)[1]
+    assert "zeoconnect.organization_id" in check, (
+        "a code holder can write any tenant into a pairing"
+    )
+    assert "document->>'organization_id' is null" in check
+    # And once set it is immutable, enforced where the application is not.
+    assert "create trigger zeoconnect_pin_pairing_tenant" in sql
+    assert "pairing tenant is immutable" in sql
+
+
+def test_every_compared_column_cannot_hold_an_unset_settings_value() -> None:
+    """R15-2. The other side of every nullif() comparison is non-empty."""
+
+    sql = _sql()
+    block = sql.split("as listed(table_name, column_name)")[0]
+    pairs = set(re.findall(r"\('(\w+)',\s+'(\w+)'\)", block))
+    compared = {(table, "organization_id") for table in _privileges(sql)} | {
+        ("device_pairings", "device_code_sha256"),
+        ("device_pairings", "user_code_sha256"),
+        ("device_grants", "access_token_sha256"),
+        ("device_grants", "refresh_token_sha256"),
+        ("enrollment_sessions", "state_digest"),
+        ("newsletter_effect_results", "organization_id"),
+        ("newsletter_draft_observations", "organization_id"),
+        ("credential_envelopes", "organization_id"),
+        ("connection_credential_state", "organization_id"),
+        ("credential_cleanup", "organization_id"),
+        ("revolut_enrollments", "organization_id"),
+        ("organization_memberships", "issuer"),
+        ("human_login_flows", "browser_digest"),
+        ("human_browser_sessions", "browser_digest"),
+        ("human_browser_sessions", "session_digest"),
+    }
+    assert compared <= pairs, sorted(compared - pairs)
+    # The one nullable digest takes the null-tolerant form instead.
+    assert "state_digest is null or state_digest <> ''" in sql
````
