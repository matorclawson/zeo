# PR 16 — the diff you asked for: `f985858d..de14dd58009d46653d86a7847825bfedb0a46693`

head `de14dd58009d46653d86a7847825bfedb0a46693` · base `f985858d` (**the PR 15 head you reviewed**) · `make verify`: deploy release v2 instrument self-test passed · **nothing has run on PostgreSQL.**

**R16-1 was my packaging error, not a missing fix.** I diffed from `af2ba756`, one of my own later commits, and called it your reviewed head. The fixes existed; you could not see them. This diff is from `f985858d`, so it contains R15-7, R15-8, R15-4, the trigger change, the writer inventory and everything since.

**Your urgent question: `af2ba756` is NOT on main.** `main` is still `e26034e4`; neither PR 15 head was ever merged. So no PR 15 migration is on main, and there is nothing to land there first. **But main does carry 16 earlier migrations with no receipt guard**, so a `make deploy` from main today would push them. The guard is in this PR only. If you want it on main independently of this review, say so and I will open a separate PR with nothing but the guard.

Look here (all new since `f985858d`):

1. **R15-8** — `app/identity/repository.py`: approval binds `TENANT` from the approving member's organization, consumption from the row just read. `app/tenancy.py` gains `observed()` so a test can record what each write binds, since SQLite cannot enforce the policy.
2. **The writer inventory you asked for** is in my issue comment; the only offenders were the pairing pair.
3. **R15-7** — `_UNUSED_TENANT` deleted, scan widened to `["']`. I restored the constant, confirmed the scan fails, removed it again.
4. **R15-4** — `app/database.py`: `prepare_threshold=None` for any psycopg URL.
5. **The trigger** is an ordinary function, not `SECURITY DEFINER`.
6. **R16-2** — receipts now carry the sha256 of the bytes that ran and are parsed as `label: value`, so a migration edited after its receipt is refused again. Rule tested in a tmp dir, including the empty-value and substring cases you named. "No receipts exist today" is a separate state test, so the rule test will not go red on the first legitimate receipt. `deploy_release_v1.py` is guarded too.
7. **R16-3, answered** — the full list is in my issue comment. `deploy-preflight` is **not** read-only: it runs the same `main()`, which pushes migrations before the `--production` branch. So the guard stays on both paths, placed after the offline `--self-test` short-circuit that `make verify` uses.
8. **R16-4** — you were right that the old test did not distinguish. The discard is now refused, so the grant is still held when the sweep runs. **That found a real gap:** the `_RegistrationSpent` teardown did not pass `reopen`, so a cleanup already filed as `abandoned` was not re-owed. Fixed, and the test fails without it.
9. **Nits** — the status-constraint drop is now `if exists` with a comment saying the name is assumed, not observed; `redirect_uri like 'https://%'` added. `expire()`'s `exists()` on connections needs Broker SELECT under the tenant policy: noted for the first venue run.

## Diff `f985858dec65..de14dd58009d`

```
 CHANGELOG.md                                       | 101 ++++
 Makefile                                           |   5 +-
 app/connectors/revolut_enrollment.py               | 355 +++++++++--
 app/database.py                                    |  11 +-
 app/identity/repository.py                         |  20 +-
 app/tenancy.py                                     |  21 +-
 scripts/check_migration_receipts.py                |  87 +++
 scripts/deploy_release_v1.py                       |  14 +
 scripts/deploy_release_v2.py                       |  19 +
 .../20260921200000_revolut_enrollment_binding.sql  |  31 +
 ...0000_runtime_identities_and_tenant_policies.sql |   7 +-
 supabase/receipts/README.md                        |  27 +
 tests/test_revolut_enrollment.py                   | 663 ++++++++++++++++++++-
 tests/test_runtime_identity.py                     | 165 ++++-
 14 files changed, 1473 insertions(+), 53 deletions(-)
```

````diff
diff --git a/CHANGELOG.md b/CHANGELOG.md
index 1cd9702..99a83a8 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -12,6 +12,18 @@ or authorize the admission of customer credentials.
 
 ## [Unreleased]
 
+### Deployment refuses any migration that has never run on an authorized venue
+
+The standing label DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE was a
+discipline; it is now mechanical. Every migration needs a receipt under
+`supabase/receipts/` naming the venue, the date and the result of an execution
+on an authorized non-production PostgreSQL. `make deploy` and the deploy script
+both refuse without one, so a direct invocation cannot bypass it.
+
+**There are no receipts, and every one of the 18 migrations is refused. That is
+the intended state** until a venue is authorized. Nothing in this repository
+has ever run against PostgreSQL.
+
 ### Runtime identities and row security for the tables that had none
 
 Found by a security inventory, not by a failure: sixteen tables (connections,
@@ -62,6 +74,17 @@ newsletter policies were `using (true)`.
   instead of detecting it afterwards, and requires **PostgreSQL 16 or later**.
   The probe takes role attributes over every role the login inherits,
   recursively, so a role granted later is covered without editing it.
+- **Second review (R15-7, R15-8, R15-4).** Approval and consumption of a
+  device pairing wrote a tenant-carrying document without binding that tenant,
+  which the tightened policy would have refused on PostgreSQL while every
+  SQLite test passed; both now bind the tenant they write, taken from the
+  approving member or from the row just read. The settings-allowlist scan
+  matched single-quoted names only and so missed a dead double-quoted
+  constant, which is deleted; the corrected scan was confirmed to fail when it
+  is restored. `prepare_threshold=None` is now passed for any psycopg URL
+  rather than in production only, so the first authorized non-production
+  PostgreSQL runs what production runs. The pairing trigger is an ordinary
+  function, not `SECURITY DEFINER`.
 - **Not fixed here:** device pairings still have no DELETE and no retention, so
   expired pairings accumulate; the gate runs in production only, and a preview
   is covered instead by the existing refusal of a Broker URL and of credential
@@ -72,6 +95,84 @@ newsletter policies were `using (true)`.
   tenant within its role's grants. **No statement in the migration, and no
   policy, grant or probe here, has run against PostgreSQL.**
 
+### Revolut Business read path: enrollment review findings R8-1 and R8-2
+
+- **R8-1, the callback is bound to its environment and callback address.** The
+  callback resolved and consumed its one-time state by digest, status and
+  expiry only, then used the receiving service's environment: a
+  production-configured service sharing the repository and custody could
+  consume a sandbox enrollment's state and use its key. The stored environment
+  and the stored callback address are now checked **before** the state is
+  consumed and before the key is touched, and are part of the consuming
+  compare-and-set. A wrong-environment callback neither exchanges nor spends
+  the valid pending state. The callback address is stored at `begin`, because
+  Revolut checks the assertion's issuer against its host; member steps check
+  it too.
+- **R8-2, the connection's status decides between activation and expiry.**
+  Expiry selected unfinished enrollments and destroyed them in later
+  transactions, so an activation completing in between was revoked by a stale
+  sweep. Activation claims the enrollment (`awaiting_accounts` to
+  `activating`) before it touches the connection, then takes the connection
+  `PENDING` to `ACTIVE` by compare-and-set. Expiry takes the same connection
+  `PENDING` to `REVOKED` by compare-and-set **before it changes anything
+  else**; exactly one lands, and losing changes nothing. A first version of
+  this correction serialized on the enrollment row alone, which a settle could
+  hand back to expiry while a slow activation's connection write was still to
+  land; it was never released. Reaching 24 hours makes an enrollment eligible
+  for cleanup and does not by itself bar activation.
+- An activation interrupted between its writes is settled from the
+  connection's status: active means it happened, pending means it has not. An
+  activating enrollment whose connection can no longer become active is owed
+  cleanup; it is not filed as abandoned.
+- **R14-2, the decision is recorded where dispatch looks.** `_teardown` wrote
+  `cleanup_pending` to the enrollment first and revoked the connection in a
+  later transaction, so a member's revoke that stopped in between was decided
+  and recorded while the connection stayed dispatchable. **The connection is
+  revoked first**, in its own transaction; `_settle` turns a revoked
+  connection under any other enrollment step into `cleanup_pending`, and the
+  sweep selects an `active` enrollment whose connection is revoked.
+- **R14-3, an enrollment taken during the exchange admits no token.** Consent
+  lives ten minutes from when it was issued and is not bounded by the
+  enrollment's age, so expiry could run while the token exchange was in
+  flight. Revolut refresh tokens do not expire. The exchange now re-reads the
+  connection and drops the grant unless it is still pending, and the callback
+  checks its own final write: if the enrollment was taken, the cleanup is owed
+  again, **even over `abandoned`**, because it may already have finished
+  before the tokens were stored. Both windows are tested.
+- **R16-2, a receipt certifies bytes.** A receipt now records the sha256 of the
+  migration it certifies and is parsed as `label: value` lines rather than by
+  substring, so a migration edited after its receipt is refused again. The
+  older `deploy_release_v1.py` is guarded too, and in both scripts the check
+  sits inside `main()` before any call that could reach a database, after the
+  offline self-test that `make verify` runs.
+- **R16-4, the reopen window is now actually exercised.** The earlier test swept
+  after the tokens had been discarded, so custody was empty either way; it now
+  refuses the discard, so the grant is still held when the sweep runs to its
+  end. That found a real gap: the `_RegistrationSpent` teardown did not pass
+  `reopen`, so a cleanup already filed as `abandoned` was not re-owed. Fixed.
+- **R14-4, the empty-accounts path.** That path does install tokens before it
+  probes, and discards them when the probe reaches nothing; its own state
+  write was unchecked, so if the enrollment was taken meanwhile the cleanup
+  was not re-owed. It now checks that write and tears down with `reopen`, like
+  the accounts path. A test asserts that **every** teardown destroys the
+  client key, which is what makes any token left by an interrupted teardown
+  unusable: a Revolut refresh needs an assertion signed with that key.
+- **Cleanup is recorded before it starts.** Destruction is several
+  transactions and can stop anywhere. A new `cleanup_pending` step is written
+  first, by expiry, by the member's revoke and by a failed callback alike;
+  `abandoned` is written only by a cleanup that reached its end; every sweep
+  selects `cleanup_pending` whatever its age and finishes it; a decided
+  cleanup is never settled back to active. **Not claimed:** cleanup is
+  automatic. Nothing schedules `expire`; it runs only when something calls it,
+  per tenant, and no caller exists yet.
+- **R14-1, a lost activation is a refusal.** `activate` ignored whether its own
+  connection compare-and-set landed and reported success whenever the
+  connection was active, so a slow activation whose claim had been settled
+  back could acknowledge a selection of accounts that another activation had
+  replaced. A lost compare-and-set now refuses; no replay of an identical
+  request is supported, and the caller re-reads the state.
+- The member's own `revoke` stays unconditional and still wins over activation.
+
 ### Revolut Business read path: assisted enrollment service
 
 - `RevolutEnrollmentService`, service layer only, with **no routes**: it is the
diff --git a/Makefile b/Makefile
index 092e52c..e629b66 100644
--- a/Makefile
+++ b/Makefile
@@ -55,5 +55,8 @@ deploy-login:
 deploy-preflight: check-deploy-release
 	@SUPABASE_ACCESS_TOKEN="$${SUPABASE_ACCESS_TOKEN:-}" uv run python scripts/deploy_release_v2.py
 
-deploy: install verify-full
+receipts:
+	@uv run python scripts/check_migration_receipts.py
+
+deploy: install verify-full receipts
 	@SUPABASE_ACCESS_TOKEN="$${SUPABASE_ACCESS_TOKEN:-}" uv run python scripts/deploy_release_v2.py --production
diff --git a/app/connectors/revolut_enrollment.py b/app/connectors/revolut_enrollment.py
index 96968b1..18e4fb2 100644
--- a/app/connectors/revolut_enrollment.py
+++ b/app/connectors/revolut_enrollment.py
@@ -46,7 +46,10 @@ from sqlalchemy import (
     Engine,
     String,
     Table,
+    and_,
+    exists,
     insert,
+    or_,
     select,
 )
 from sqlalchemy import update as sql_update
@@ -63,7 +66,7 @@ from app.connections.models import (
     ResourceGrant,
 )
 from app.connections.repository import ConnectionRepository, revoke_connection
-from app.connections.schema import metadata
+from app.connections.schema import connections, metadata
 from app.connectors.revolut_auth import (
     RevolutTokenGateway,
     TokenFailure,
@@ -92,7 +95,6 @@ _CONSENT_HOSTS = {
     RevolutEnvironment.SANDBOX: "https://sandbox-business.revolut.com/app-confirm",
 }
 _UNAVAILABLE = "enrollment is unavailable"
-_UNUSED_TENANT = "zeoconnect.organization_id"
 
 revolut_enrollments = Table(
     "revolut_enrollments",
@@ -101,6 +103,9 @@ revolut_enrollments = Table(
     Column("connection_id", String(220), primary_key=True),
     Column("account_id", String(200), nullable=False),
     Column("environment", String(20), nullable=False),
+    # The callback address this enrollment was begun under. Revolut checks the
+    # assertion's issuer against its host, so it is part of the binding.
+    Column("redirect_uri", String(500), nullable=False),
     Column("status", String(30), nullable=False),
     Column("client_id", String(200), nullable=True),
     Column("certificate_pem", String(8000), nullable=False),
@@ -119,10 +124,26 @@ class EnrollmentStep(StrEnum):
     AWAITING_CONSENT = "awaiting_consent"
     EXCHANGING = "exchanging"
     AWAITING_ACCOUNTS = "awaiting_accounts"
+    # Activation has claimed this enrollment. Expiry can no longer take it.
+    ACTIVATING = "activating"
     ACTIVE = "active"
+    # Destruction has been decided and is not yet known to be finished. Written
+    # BEFORE anything is destroyed, so that an interrupted cleanup stays
+    # visible to every later sweep until it completes.
+    CLEANUP_PENDING = "cleanup_pending"
+    # Only ever written as the last step of a cleanup that ran to its end.
     ABANDONED = "abandoned"
 
 
+# What expiry may claim. Deliberately not ACTIVATING: activation got there first.
+_UNFINISHED = (
+    EnrollmentStep.AWAITING_CLIENT_ID,
+    EnrollmentStep.AWAITING_CONSENT,
+    EnrollmentStep.EXCHANGING,
+    EnrollmentStep.AWAITING_ACCOUNTS,
+)
+
+
 class _RegistrationSpent(Exception):
     """This registration cannot be given a clean slate; it must be abandoned."""
 
@@ -157,6 +178,7 @@ class _Enrollment(BaseModel):
     connection_id: str
     account_id: str
     environment: RevolutEnvironment
+    redirect_uri: str
     status: EnrollmentStep
     client_id: str | None
     certificate_pem: str
@@ -260,6 +282,7 @@ class RevolutEnrollmentService:
                         connection_id=connection_id,
                         account_id=principal.account_id,
                         environment=self._environment.value,
+                        redirect_uri=self._redirect_uri,
                         status=EnrollmentStep.AWAITING_CLIENT_ID,
                         certificate_pem=certificate,
                         probed_accounts=[],
@@ -268,7 +291,7 @@ class RevolutEnrollmentService:
                     )
                 )
         except Exception:
-            self._destroy(principal.organization_id, connection_id)
+            self._teardown(principal.organization_id, connection_id)
             # If the connection row was never created there is no scope to
             # enumerate under, so the key is removed by the reference held here.
             with contextlib.suppress(CustodyError):
@@ -281,7 +304,7 @@ class RevolutEnrollmentService:
     def resume(
         self, principal: EnrollmentPrincipal, connection_id: str
     ) -> EnrollmentView:
-        return _view(self._owned(principal, connection_id))
+        return _view(self._settle(self._owned(principal, connection_id)))
 
     def submit_client_id(
         self, principal: EnrollmentPrincipal, connection_id: str, client_id: str
@@ -325,11 +348,9 @@ class RevolutEnrollmentService:
         row = self._owned(principal, connection_id)
         probed = {item.account_id: item for item in row.probed_accounts}
         chosen = tuple(dict.fromkeys(account_ids))
-        if (
-            row.status is not EnrollmentStep.AWAITING_ACCOUNTS
-            or not chosen
-            or not set(chosen) <= set(probed)
-        ):
+        if row.status is not EnrollmentStep.AWAITING_ACCOUNTS:
+            raise EnrollmentError(_UNAVAILABLE)
+        if not chosen or not set(chosen) <= set(probed):
             # Only accounts this grant was actually seen to reach.
             raise EnrollmentError("choose from the accounts this connection can read")
         connection = self._connections.get(
@@ -337,6 +358,17 @@ class RevolutEnrollmentService:
         )
         if connection is None or connection.status is not ConnectionStatus.PENDING:
             raise EnrollmentError(_UNAVAILABLE)
+        # Claiming the enrollment first means an expiry that already took it
+        # is refused BEFORE any active connection can be exposed. It is not
+        # what decides a race, though: a settle may hand a slow activation's
+        # claim back. The connection's ``PENDING ->`` compare-and-set below
+        # decides, and expiry takes the same one before it changes anything.
+        if not self._advance(
+            row,
+            allowed=(EnrollmentStep.AWAITING_ACCOUNTS,),
+            status=EnrollmentStep.ACTIVATING,
+        ):
+            raise EnrollmentError(_UNAVAILABLE)
         now = self._clock()
         activated = connection.model_copy(
             update={
@@ -362,16 +394,25 @@ class RevolutEnrollmentService:
                 "updated_at": now,
             }
         )
-        # Conditional on PENDING: a revocation that landed meanwhile wins.
-        if not self._connections.replace_if_status(
+        # Conditional on PENDING: a revocation, an expiry, or ANOTHER activation
+        # that landed meanwhile wins.
+        won = self._connections.replace_if_status(
             activated, expected=ConnectionStatus.PENDING
-        ) or not self._advance(
-            row,
-            allowed=(EnrollmentStep.AWAITING_ACCOUNTS,),
-            status=EnrollmentStep.ACTIVE,
-        ):
+        )
+        # Whatever happened, the connection's status is the truth; the
+        # enrollment is brought in line with it. A crash between the two
+        # writes is repaired the same way on the next resume or expiry.
+        settled = self._settle(self._owned(principal, connection_id))
+        if not won:
+            # This call activated nothing. The connection may well be ACTIVE,
+            # by another invocation with another account selection (a settle
+            # can hand a slow activation's claim back): that is its success,
+            # not this one's. No replay of an identical request is supported,
+            # so there is nothing to compare; the caller re-reads the state.
             raise EnrollmentError(_UNAVAILABLE)
-        return self.resume(principal, connection_id)
+        if settled.status is not EnrollmentStep.ACTIVE:
+            raise EnrollmentError(_UNAVAILABLE)
+        return _view(settled)
 
     def revoke(self, principal: EnrollmentPrincipal, connection_id: str) -> None:
         """Give up an enrollment or a connection. Local only.
@@ -381,7 +422,8 @@ class RevolutEnrollmentService:
         """
 
         self._owned(principal, connection_id)
-        self._destroy(principal.organization_id, connection_id)
+        # The member's own decision: unconditional, and it wins over activation.
+        self._teardown(principal.organization_id, connection_id)
 
     # -- the callback ----------------------------------------------------
 
@@ -399,9 +441,26 @@ class RevolutEnrollmentService:
         # nothing but the row carrying that digest. Step two consumes it under
         # the ordinary tenant policy.
         with scoped(self._engine, {CONSENT_STATE_DIGEST: digest}) as transaction:
-            organization = transaction.execute(
-                select(_e.organization_id).where(_e.state_digest == digest)
-            ).scalar_one_or_none()
+            found = (
+                transaction.execute(
+                    select(_e.organization_id, _e.environment, _e.redirect_uri).where(
+                        _e.state_digest == digest
+                    )
+                )
+                .mappings()
+                .one_or_none()
+            )
+        # A callback that reached a service configured for another environment,
+        # or another callback address, is refused HERE: before the state is
+        # consumed and before the key is touched. The valid pending state is
+        # left intact for the service it belongs to.
+        organization = (
+            found["organization_id"]
+            if found is not None
+            and found["environment"] == self._environment.value
+            and found["redirect_uri"] == self._redirect_uri
+            else None
+        )
         claimed = None
         if organization is not None:
             with scoped(self._engine, {TENANT: organization}) as transaction:
@@ -411,6 +470,8 @@ class RevolutEnrollmentService:
                         .where(
                             _e.organization_id == organization,
                             _e.state_digest == digest,
+                            _e.environment == self._environment.value,
+                            _e.redirect_uri == self._redirect_uri,
                             _e.status == EnrollmentStep.AWAITING_CONSENT,
                             _e.state_expires_at > now,
                         )
@@ -442,34 +503,64 @@ class RevolutEnrollmentService:
                     connection, claimed["client_id"], code
                 )
             except _RegistrationSpent:
-                self._destroy(organization_id, connection_id)
+                # The grant exists and no clean slate could be given. The
+                # enrollment may already have been taken and its cleanup
+                # finished while the exchange was in flight, so this cleanup
+                # is owed again over `abandoned` for the same reason as below.
+                self._teardown(organization_id, connection_id, reopen=True)
                 raise EnrollmentError(
                     "this connection cannot be completed; start a new one"
                 ) from None
         row = self._row(organization_id, connection_id)
         if accounts:
-            self._advance(
+            if self._advance(
                 row,
                 allowed=(EnrollmentStep.EXCHANGING,),
                 status=EnrollmentStep.AWAITING_ACCOUNTS,
                 probed_accounts=[item.model_dump() for item in accounts],
+            ):
+                return str(connection_id)
+            # The enrollment was taken while the exchange was in flight (an
+            # expiry, or the member's revoke), and its cleanup may already
+            # have run to its end BEFORE these tokens were stored. Revolut
+            # refresh tokens do not expire, so they must not be left under a
+            # revoked connection with the enrollment filed as finished: the
+            # cleanup is owed again, even over ``abandoned``, and redone.
+            self._teardown(organization_id, connection_id, reopen=True)
+            raise EnrollmentError(
+                "this connection cannot be completed; start a new one"
             )
-            return str(connection_id)
-        # Nothing usable was obtained. No token was kept, so a new consent is
-        # safe; the member asks for a fresh link.
-        self._advance(
+        # Nothing usable was obtained, and ``_exchange_and_probe`` already gave
+        # a clean slate (or raised ``_RegistrationSpent``), so no token is held
+        # here and a new consent is safe. The enrollment may still have been
+        # taken meanwhile: if this write loses, the cleanup is owed again for
+        # the same reason as above, because that cleanup may have finished
+        # before the discard.
+        if not self._advance(
             row,
             allowed=(EnrollmentStep.EXCHANGING,),
             status=EnrollmentStep.AWAITING_CONSENT,
-        )
+        ):
+            self._teardown(organization_id, connection_id, reopen=True)
+            raise EnrollmentError(
+                "this connection cannot be completed; start a new one"
+            )
         raise EnrollmentError("Revolut did not complete the connection; try again")
 
     def expire(self, organization_id: str) -> int:
         """Destroy the private material of one tenant's unfinished enrollments.
 
+        Reaching the age limit makes an unfinished enrollment ELIGIBLE for
+        cleanup; it does not by itself bar a late activation. Whichever of
+        activation and expiry takes the connection out of PENDING first
+        proceeds, and the other refuses. A cleanup that was decided and then
+        interrupted is finished here whatever its age. The selection below
+        decides nothing: it is only a list
+        of rows worth trying, and may be stale by the time each is tried.
+
         Per tenant, because row-level security scopes this table by tenant and
         a sweep that crossed tenants would need a privilege this service does
-        not hold.
+        not hold. Returns how many enrollments this call actually destroyed.
         """
 
         cutoff = self._clock() - ENROLLMENT_LIFETIME
@@ -478,18 +569,44 @@ class RevolutEnrollmentService:
                 transaction.execute(
                     select(_e.connection_id).where(
                         _e.organization_id == organization_id,
-                        _e.created_at < cutoff,
-                        _e.status.notin_(
-                            (EnrollmentStep.ACTIVE, EnrollmentStep.ABANDONED)
+                        or_(
+                            # An interrupted cleanup is owed whatever its age,
+                            _e.status == EnrollmentStep.CLEANUP_PENDING,
+                            # including one that revoked the connection and
+                            # stopped before this table said so.
+                            and_(
+                                _e.status == EnrollmentStep.ACTIVE,
+                                exists().where(
+                                    connections.c.organization_id == _e.organization_id,
+                                    connections.c.connection_id == _e.connection_id,
+                                    connections.c.status
+                                    == ConnectionStatus.REVOKED.value,
+                                ),
+                            ),
+                            and_(
+                                _e.created_at < cutoff,
+                                _e.status.notin_(
+                                    (EnrollmentStep.ACTIVE, EnrollmentStep.ABANDONED)
+                                ),
+                            ),
                         ),
                     )
                 )
                 .scalars()
                 .all()
             )
+        destroyed = 0
         for connection_id in stale:
-            self._destroy(organization_id, connection_id)
-        return len(stale)
+            # An activation interrupted between its two writes is brought in
+            # line with its connection first, so it cannot mislead the claim.
+            settled = self._settle(self._row(organization_id, connection_id))
+            if settled.status is EnrollmentStep.CLEANUP_PENDING:
+                # Decided earlier and interrupted: finish it.
+                self._teardown(organization_id, connection_id)
+                destroyed += 1
+            elif self._destroy(organization_id, connection_id):
+                destroyed += 1
+        return destroyed
 
     # -- internals -------------------------------------------------------
 
@@ -515,6 +632,16 @@ class RevolutEnrollmentService:
             )
             if isinstance(grant, TokenFailure) or grant.refresh_token is None:
                 return None
+            current = self._connections.get(
+                organization_id=connection.organization_id,
+                connection_id=connection.connection_id,
+            )
+            if current is None or current.status is not ConnectionStatus.PENDING:
+                # Taken while the exchange was in flight. The grant is dropped
+                # here, never stored. This narrows the window and does not
+                # close it: ``complete`` still re-owes cleanup if the
+                # enrollment was taken between this read and the install.
+                raise _RegistrationSpent
             self._credentials.install(
                 organization_id=connection.organization_id,
                 connection_id=connection.connection_id,
@@ -524,6 +651,9 @@ class RevolutEnrollmentService:
                 issuer=self._issuer,
                 environment=self._environment,
             )
+        except _RegistrationSpent:
+            # Not a failure to obtain: the grant exists and must be cleaned up.
+            raise
         except Exception:
             return None
 
@@ -568,7 +698,137 @@ class RevolutEnrollmentService:
             return None
         return probed
 
-    def _destroy(self, organization_id: str, connection_id: str) -> None:
+    def _destroy(self, organization_id: str, connection_id: str) -> bool:
+        """Expire one unfinished enrollment, if its connection can still be taken.
+
+        One compare-and-set decides against a concurrent activation: the
+        connection goes ``PENDING -> REVOKED`` only if it is still pending,
+        exactly as activation takes it ``PENDING -> ACTIVE`` only if it is
+        still pending. Whichever lands first wins and the other matches
+        nothing, so a stale caller cannot destroy a connection that became
+        active, however slow the activation was. Losing changes nothing at all.
+
+        Stopping after winning leaves an unfinished enrollment over a revoked
+        connection; the next sweep selects it again and carries on from here.
+        ``True`` if this call ran the cleanup to its end.
+        """
+
+        try:
+            row = self._row(organization_id, connection_id)
+        except EnrollmentError:
+            return False
+        if row.status not in _UNFINISHED:
+            # Not authority, only a filter: ACTIVATING is settled by the caller
+            # first, and the compare-and-set below is what actually decides.
+            return False
+        connection = self._connections.get(
+            organization_id=organization_id, connection_id=connection_id
+        )
+        if connection is not None and connection.status is not ConnectionStatus.REVOKED:
+            now = self._clock()
+            revoked = connection.model_copy(
+                update={
+                    "status": ConnectionStatus.REVOKED,
+                    "revoked_at": now,
+                    "updated_at": now,
+                }
+            )
+            if (
+                connection.status is not ConnectionStatus.PENDING
+                or not self._connections.replace_if_status(
+                    revoked, expected=ConnectionStatus.PENDING
+                )
+            ):
+                self._settle(row)
+                return False
+        self._teardown(organization_id, connection_id)
+        return True
+
+    def _settle(self, row: _Enrollment) -> _Enrollment:
+        """Bring an enrollment in line with its connection, which is the truth.
+
+        Activation writes the enrollment claim, then the connection, then the
+        enrollment's final step, holding no lock across them. So:
+
+        * a decided cleanup (``cleanup_pending``, ``abandoned``) is never
+          reinterpreted, whatever the connection says;
+        * a REVOKED connection means destruction was decided, even under an
+          enrollment that still reads active: it becomes ``cleanup_pending``;
+        * otherwise an ACTIVE connection means activation happened, even if the
+          enrollment reads "awaiting accounts" because an earlier settle saw
+          the connection before a slow activation's write landed;
+        * an ``activating`` enrollment whose connection is still pending is an
+          activation that has not landed (yet); it becomes unfinished again. If
+          that activation is merely slow, its connection write still decides,
+          and the rule above puts the enrollment right afterwards;
+        * an ``activating`` enrollment whose connection can no longer become
+          active is over, but its key has NOT been cleaned up by that fact: it
+          becomes ``cleanup_pending``, never ``abandoned``.
+        """
+
+        if row.status in (EnrollmentStep.CLEANUP_PENDING, EnrollmentStep.ABANDONED):
+            return row
+        connection = self._connections.get(
+            organization_id=row.organization_id, connection_id=row.connection_id
+        )
+        status = None if connection is None else connection.status
+        if status is ConnectionStatus.REVOKED:
+            # Destruction was decided on the connection, where dispatch looks,
+            # and stopped before the enrollment said so. It is owed, whatever
+            # step the enrollment shows, ACTIVE included.
+            self._advance(
+                row,
+                allowed=(
+                    *_UNFINISHED,
+                    EnrollmentStep.ACTIVATING,
+                    EnrollmentStep.ACTIVE,
+                ),
+                status=EnrollmentStep.CLEANUP_PENDING,
+            )
+        elif status is ConnectionStatus.ACTIVE:
+            if row.status is EnrollmentStep.ACTIVE:
+                return row
+            self._advance(
+                row,
+                allowed=(*_UNFINISHED, EnrollmentStep.ACTIVATING),
+                status=EnrollmentStep.ACTIVE,
+            )
+        elif row.status is EnrollmentStep.ACTIVATING:
+            self._advance(
+                row,
+                allowed=(EnrollmentStep.ACTIVATING,),
+                status=EnrollmentStep.AWAITING_ACCOUNTS
+                if status is ConnectionStatus.PENDING
+                else EnrollmentStep.CLEANUP_PENDING,
+            )
+        else:
+            return row
+        return self._row(row.organization_id, row.connection_id)
+
+    def _teardown(
+        self, organization_id: str, connection_id: str, *, reopen: bool = False
+    ) -> None:
+        """Unconditional destruction. The connection is revoked FIRST.
+
+        For the member's own revoke, for failures of an enrollment this same
+        call was driving, and for an expiry that won the connection. Every
+        caller must already hold the authority to destroy; this records and
+        carries out that decision, it does not establish it.
+
+        The connection's status is what dispatch reads, so that is where the
+        decision lands first: from the instant it commits nothing can be
+        dispatched, whatever happens next. It is several transactions and can
+        stop anywhere. ``cleanup_pending`` is written next and ``abandoned``
+        only after everything succeeded; a stop between the first two leaves a
+        revoked connection under an enrollment that does not say so yet, which
+        ``_settle`` turns into ``cleanup_pending`` and every sweep selects.
+        Every step is safe to repeat.
+
+        ``reopen`` owes the cleanup again even over ``abandoned``: only for a
+        caller that stored credentials after an earlier cleanup may have
+        finished.
+        """
+
         now = self._clock()
         connection = self._connections.get(
             organization_id=organization_id, connection_id=connection_id
@@ -580,6 +840,22 @@ class RevolutEnrollmentService:
                 connection_id=connection_id,
                 revoked_at=now,
             )
+        with scoped(self._engine, {TENANT: organization_id}) as transaction:
+            transaction.execute(
+                sql_update(revolut_enrollments)
+                .where(
+                    _e.organization_id == organization_id,
+                    _e.connection_id == connection_id,
+                    *(() if reopen else (_e.status != EnrollmentStep.ABANDONED,)),
+                )
+                .values(
+                    status=EnrollmentStep.CLEANUP_PENDING,
+                    state_digest=None,
+                    state_expires_at=None,
+                    updated_at=now,
+                )
+            )
+        if connection is not None:
             # Tombstones, owes and drains whatever credential state exists, and
             # where none exists yet removes the client key it finds in custody.
             self._credentials.revoke(
@@ -630,8 +906,13 @@ class RevolutEnrollmentService:
         row = self._row(principal.organization_id, connection_id)
         if row.account_id != principal.account_id:
             raise EnrollmentError(_UNAVAILABLE)
-        if row.environment is not self._environment:
-            # Written for another environment; never reinterpreted.
+        if (
+            row.environment is not self._environment
+            or row.redirect_uri != self._redirect_uri
+        ):
+            # Begun under another environment or callback address. Never
+            # reinterpreted: the key's certificate and the assertion's issuer
+            # belong to the configuration it was begun under.
             raise EnrollmentError(_UNAVAILABLE)
         return row
 
diff --git a/app/database.py b/app/database.py
index 601dd44..a72fd09 100644
--- a/app/database.py
+++ b/app/database.py
@@ -8,14 +8,23 @@ from sqlalchemy.pool import NullPool
 from app.config import Environment, RuntimeProfile, Settings
 
 
+def _is_psycopg(url: object) -> bool:
+    return "psycopg" in str(url)
+
+
 def create_database_engine(settings: Settings) -> Engine:
     """Use no process-local pool in Vercel; Supavisor owns runtime pooling."""
 
     options: dict[str, object] = {"pool_pre_ping": True}
+    if _is_psycopg(settings.database_url):
+        # Server-side prepared statements do not survive a transaction-mode
+        # pooler, which hands the connection to another client between
+        # transactions. Unconditional, so that the first authorized
+        # non-production PostgreSQL runs what production runs.
+        options["connect_args"] = {"prepare_threshold": None}
     if settings.environment is Environment.PRODUCTION:
         settings.assert_production_ready()
         options["poolclass"] = NullPool
-        options["connect_args"] = {"prepare_threshold": None}
     return create_engine(settings.database_url, **options)
 
 
diff --git a/app/identity/repository.py b/app/identity/repository.py
index 83cbfb7..1ceac4f 100644
--- a/app/identity/repository.py
+++ b/app/identity/repository.py
@@ -19,6 +19,7 @@ from app.tenancy import (
     DEVICE_ACCESS_DIGEST,
     DEVICE_CODE_DIGEST,
     DEVICE_REFRESH_DIGEST,
+    TENANT,
     USER_CODE_DIGEST,
     scoped,
     tenant,
@@ -63,7 +64,13 @@ class SqlDeviceRepository:
             )
             .values(_pairing(approved))
         )
-        with scoped(self._engine, {USER_CODE_DIGEST: user_code_sha256}) as transaction:
+        # The digest identifies the row; the tenant being written authorizes
+        # the write, and row security compares the two. It comes from the
+        # approving member's verified organization, never from a request body.
+        with scoped(
+            self._engine,
+            {USER_CODE_DIGEST: user_code_sha256, TENANT: organization_id},
+        ) as transaction:
             result = transaction.execute(statement)
         if result.rowcount != 1:
             raise DeviceAuthError("pairing is unavailable")
@@ -93,9 +100,14 @@ class SqlDeviceRepository:
             )
             .values(_pairing(replacement))
         )
-        with scoped(
-            self._engine, {DEVICE_CODE_DIGEST: device_code_sha256}
-        ) as transaction:
+        # An approved pairing already carries its tenant, so the write must be
+        # made under it: it comes from the row just read, not from the caller,
+        # who has presented only a device code. A pairing still unapproved
+        # carries none, and the row-security check tolerates that.
+        settings = {DEVICE_CODE_DIGEST: device_code_sha256}
+        if current.organization_id:
+            settings[TENANT] = current.organization_id
+        with scoped(self._engine, settings) as transaction:
             result = transaction.execute(statement)
         if result.rowcount != 1:
             raise DeviceAuthError("pairing is unavailable")
diff --git a/app/tenancy.py b/app/tenancy.py
index 181bee4..d1d0298 100644
--- a/app/tenancy.py
+++ b/app/tenancy.py
@@ -15,7 +15,7 @@ which one-time digest it is entitled to name.
 
 from __future__ import annotations
 
-from collections.abc import Iterator, Mapping
+from collections.abc import Callable, Iterator, Mapping
 from contextlib import AbstractContextManager, contextmanager
 
 from sqlalchemy import Engine, text
@@ -82,12 +82,30 @@ def bind(transaction: Connection, settings: Mapping[str, str]) -> None:
         )
 
 
+# Every scope opened through this module is offered to these observers, so a
+# test can record what a write actually bound. Row security is unenforceable on
+# SQLite, where the whole suite runs, and a write that binds the wrong scope is
+# otherwise invisible until PostgreSQL refuses it.
+_observers: list[Callable[[Mapping[str, str]], None]] = []
+
+
+@contextmanager
+def observed(record: Callable[[Mapping[str, str]], None]) -> Iterator[None]:
+    _observers.append(record)
+    try:
+        yield
+    finally:
+        _observers.remove(record)
+
+
 @contextmanager
 def scoped(engine: Engine, settings: Mapping[str, str]) -> Iterator[Connection]:
     """Every value must be non-empty; use ``bind`` with ``UNSET`` otherwise."""
 
     if not all(settings.values()):
         raise ValueError("row-security setting is empty")
+    for observer in _observers:
+        observer(settings)
     with engine.begin() as transaction:
         bind(transaction, settings)
         yield transaction
@@ -111,6 +129,7 @@ __all__ = [
     "UNSET",
     "USER_CODE_DIGEST",
     "bind",
+    "observed",
     "scoped",
     "tenant",
 ]
diff --git a/scripts/check_migration_receipts.py b/scripts/check_migration_receipts.py
new file mode 100644
index 0000000..210b160
--- /dev/null
+++ b/scripts/check_migration_receipts.py
@@ -0,0 +1,87 @@
+"""Refuse to apply a migration that has never run on an authorized venue.
+
+The standing label on this work is DEFERRED UNTIL RUNTIME-READY AUTHORIZED
+VENUE. This makes it mechanical rather than remembered: every migration needs a
+receipt under ``supabase/receipts/`` recording where it ran, when, what
+happened, and **the sha256 of the exact bytes that ran**. A migration edited
+after its receipt no longer matches and is refused again, so a receipt cannot
+certify one file and let another be deployed.
+
+It proves nothing about what a receipt claims. It ensures only that a claim was
+made deliberately, about a specific file, by someone who wrote it down.
+"""
+
+from __future__ import annotations
+
+import hashlib
+import re
+import sys
+from pathlib import Path
+
+ROOT = Path(__file__).resolve().parent.parent
+MIGRATIONS = ROOT / "supabase" / "migrations"
+RECEIPTS = ROOT / "supabase" / "receipts"
+REQUIRED = ("migration", "venue", "date", "sha256", "result")
+_FIELD = re.compile(r"^\**(?P<label>[a-z0-9]+)\**\s*:\s*(?P<value>.*?)\s*$", re.I)
+
+
+def fields(text: str) -> dict[str, str]:
+    """Parse ``label: value`` lines. A label found anywhere else does not count."""
+
+    found: dict[str, str] = {}
+    for line in text.splitlines():
+        matched = _FIELD.match(line.strip().lstrip("-*").strip())
+        if matched:
+            label = matched.group("label").lower()
+            value = matched.group("value").strip().strip("`")
+            if label not in found and value:
+                found[label] = value
+    return found
+
+
+def unreceipted(migrations: Path = MIGRATIONS, receipts: Path = RECEIPTS) -> list[str]:
+    """Why each migration may not be applied. Empty means every one may."""
+
+    refused = []
+    for migration in sorted(migrations.glob("*.sql")):
+        receipt = receipts / f"{migration.name}.md"
+        if not receipt.exists():
+            refused.append(f"{migration.name}: no receipt")
+            continue
+        stated = fields(receipt.read_text())
+        absent = [name for name in REQUIRED if name not in stated]
+        if absent:
+            refused.append(f"{migration.name}: receipt omits {', '.join(absent)}")
+            continue
+        if stated["migration"] != migration.name:
+            refused.append(f"{migration.name}: receipt names {stated['migration']!r}")
+            continue
+        digest = hashlib.sha256(migration.read_bytes()).hexdigest()
+        if stated["sha256"].lower() != digest:
+            refused.append(
+                f"{migration.name}: edited since its receipt "
+                f"(is {digest[:12]}, receipt says {stated['sha256'][:12]})"
+            )
+    return refused
+
+
+def main() -> int:
+    refused = unreceipted()
+    if not refused:
+        print(f"every migration in {MIGRATIONS.name} has a matching receipt")
+        return 0
+    print("refusing to apply: migrations without a matching receipt", file=sys.stderr)
+    for line in refused:
+        print(f"  {line}", file=sys.stderr)
+    print(
+        "\nEach needs supabase/receipts/<migration>.md with migration, venue, date, "
+        "sha256 and result of an execution on an AUTHORIZED non-production "
+        "PostgreSQL.\nWhile no venue is authorized this refusal is the intended "
+        "state.",
+        file=sys.stderr,
+    )
+    return 1
+
+
+if __name__ == "__main__":
+    raise SystemExit(main())
diff --git a/scripts/deploy_release_v1.py b/scripts/deploy_release_v1.py
index af33999..ff61b55 100644
--- a/scripts/deploy_release_v1.py
+++ b/scripts/deploy_release_v1.py
@@ -221,6 +221,20 @@ def main() -> None:
     if "--self-test" in sys.argv:
         self_test()
         return
+
+    sys.path.insert(0, str(Path(__file__).resolve().parent))
+    from check_migration_receipts import unreceipted
+
+    # The freeze is mechanical, not remembered: no migration reaches any
+    # database until it has run on an authorized non-production PostgreSQL and
+    # the exact bytes were recorded. Before any network call, in every entry
+    # point, so neither the Makefile nor a direct invocation can bypass it.
+    if unreceipted():
+        raise ReleaseRefusal(
+            "migrations without a matching receipt; run "
+            "scripts/check_migration_receipts.py"
+        )
+
     project_ref = os.environ.get("DEPLOY_SUPABASE_PROJECT_REF", "")
     if not project_ref:
         raise ReleaseRefusal(
diff --git a/scripts/deploy_release_v2.py b/scripts/deploy_release_v2.py
index c828b58..923976d 100644
--- a/scripts/deploy_release_v2.py
+++ b/scripts/deploy_release_v2.py
@@ -26,6 +26,7 @@ from urllib.request import Request, urlopen
 import psycopg
 
 ROOT = Path(__file__).resolve().parents[1]
+
 MANAGEMENT_API = "https://api.supabase.com/v1"
 FOUNDATION_ENV = frozenset(
     {
@@ -433,6 +434,20 @@ def main() -> None:
     if "--self-test" in sys.argv:
         self_test()
         return
+
+    sys.path.insert(0, str(Path(__file__).resolve().parent))
+    from check_migration_receipts import unreceipted
+
+    # The freeze is mechanical, not remembered: no migration reaches any
+    # database until it has run on an authorized non-production PostgreSQL and
+    # the exact bytes were recorded. Before any network call, in every entry
+    # point, so neither the Makefile nor a direct invocation can bypass it.
+    if unreceipted():
+        raise ReleaseRefusal(
+            "migrations without a matching receipt; run "
+            "scripts/check_migration_receipts.py"
+        )
+
     commit = assert_source()
     vercel = str(ROOT / "node_modules/.bin/vercel")
     supabase = str(ROOT / "node_modules/.bin/supabase")
@@ -443,6 +458,10 @@ def main() -> None:
     if not token:
         raise ReleaseRefusal("Supabase personal access token is required")
 
+    # The freeze is mechanical, not remembered: no migration reaches a
+    # database until it has run on an authorized non-production PostgreSQL and
+    # the result was recorded. Checked here too, so invoking this script
+    # directly cannot bypass the Makefile target.
     project, database_password = ensure_project(token)
     project_ref = str(project["ref"])
     wait_for_project(token, project_ref)
diff --git a/supabase/migrations/20260921200000_revolut_enrollment_binding.sql b/supabase/migrations/20260921200000_revolut_enrollment_binding.sql
new file mode 100644
index 0000000..c3e62ac
--- /dev/null
+++ b/supabase/migrations/20260921200000_revolut_enrollment_binding.sql
@@ -0,0 +1,31 @@
+-- Independent review R8-1: the OAuth callback was bound to a tenant and a
+-- one-time state, but not to the environment or callback address the
+-- enrollment was begun under. A service configured for production could
+-- therefore consume a sandbox enrollment's state and use its key. The callback
+-- address is now part of the binding: Revolut checks the assertion's issuer
+-- against its host.
+--
+-- No enrollment has ever been created anywhere, so the empty default never
+-- describes a real row. It matches no https address and such a row is refused.
+alter table public.revolut_enrollments
+  add column redirect_uri varchar(500) not null default '';
+alter table public.revolut_enrollments
+  alter column redirect_uri drop default;
+
+-- Independent review R8-2: activation claims the enrollment before it touches
+-- the connection, so expiry and activation contend for one row.
+-- The constraint name is PostgreSQL's default for an inline column CHECK on
+-- this table and column; it has not been observed, so the drop is tolerant.
+alter table public.revolut_enrollments
+  drop constraint if exists revolut_enrollments_status_check;
+alter table public.revolut_enrollments
+  add constraint revolut_enrollments_status_check check (status in (
+    'awaiting_client_id', 'awaiting_consent', 'exchanging',
+    'awaiting_accounts', 'activating', 'active', 'cleanup_pending',
+    'abandoned'));
+
+-- Revolut checks the client assertion's issuer against the registered redirect
+-- host, so a callback address that is not https is not a usable enrollment.
+alter table public.revolut_enrollments
+  add constraint revolut_enrollments_redirect_uri_https
+  check (redirect_uri like 'https://%');
diff --git a/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql b/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql
index 3741bd6..4ebf0b7 100644
--- a/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql
+++ b/supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql
@@ -164,8 +164,10 @@ create policy device_pairings_code_holder on public.device_pairings
     )
   );
 
+-- An ordinary function: it compares OLD with NEW and raises, reads nothing
+-- else, and needs no privilege of its own.
 create or replace function private.zeoconnect_pin_pairing_tenant()
-  returns trigger language plpgsql security definer set search_path = '' as $$
+  returns trigger language plpgsql set search_path = '' as $$
 begin
   if old.document->>'organization_id' is not null
      and new.document->>'organization_id'
@@ -180,9 +182,6 @@ begin
 end
 $$;
 
-alter function private.zeoconnect_pin_pairing_tenant()
-  owner to zeoconnect_custody_owner;
-
 create trigger zeoconnect_pin_pairing_tenant
   before update on public.device_pairings
   for each row execute function private.zeoconnect_pin_pairing_tenant();
diff --git a/supabase/receipts/README.md b/supabase/receipts/README.md
new file mode 100644
index 0000000..1777b14
--- /dev/null
+++ b/supabase/receipts/README.md
@@ -0,0 +1,27 @@
+# Migration execution receipts
+
+A migration may not be pushed to production until it has been executed on an
+authorized non-production PostgreSQL and the result recorded here. One file per
+migration, named exactly as the migration, with a `.md` suffix:
+
+    supabase/receipts/20260921210000_runtime_identities_and_tenant_policies.sql.md
+
+Each receipt states, as `label: value` lines:
+
+- **migration:** the file name it certifies
+- **venue:** what it ran against, and who authorized that venue
+- **date:** when it ran, as YYYY-MM-DD
+- **sha256:** the digest of the exact bytes that ran
+- **result:** what happened, including anything that failed and was fixed
+
+The digest is what binds a receipt to a file. Edit a migration after its
+receipt and it is refused again, because a receipt may certify only the bytes
+that actually ran.
+
+`make deploy` refuses to run while any migration lacks one. That refusal is the
+intended state until a venue is authorized: **this directory is deliberately
+empty of receipts.** Nothing here has run against PostgreSQL.
+
+A receipt is a record of an execution that happened. Writing one for an
+execution that did not happen defeats the only guard standing between an
+unexecuted migration and production.
diff --git a/tests/test_revolut_enrollment.py b/tests/test_revolut_enrollment.py
index 973b432..ad4dd21 100644
--- a/tests/test_revolut_enrollment.py
+++ b/tests/test_revolut_enrollment.py
@@ -2,6 +2,7 @@
 
 from __future__ import annotations
 
+import contextlib
 import hashlib
 import json
 import uuid
@@ -19,8 +20,8 @@ from sqlalchemy import Engine, create_engine, select
 from sqlalchemy.pool import StaticPool
 from zeo_core.integrations.revolut import RevolutAPIError, RevolutEnvironment
 
-from app.connections.models import ConnectionStatus
-from app.connections.repository import SqlConnectionRepository
+from app.connections.models import ConnectionRecord, ConnectionStatus
+from app.connections.repository import SqlConnectionRepository, revoke_connection
 from app.connections.schema import metadata
 from app.connectors.revolut_auth import TokenFailure, TokenGrant
 from app.connectors.revolut_credentials import (
@@ -34,6 +35,7 @@ from app.connectors.revolut_enrollment import (
     TRANSACTIONS_READ_PAGE,
     EnrollmentPrincipal,
     EnrollmentStep,
+    EnrollmentView,
     RevolutEnrollmentService,
     revolut_enrollments,
 )
@@ -528,6 +530,654 @@ def test_unfinished_enrollments_lose_their_private_key_when_they_expire() -> Non
     assert harness.service.expire("org-member") == 0
 
 
+# ---------------------------------------------------------------------------
+# Counterexamples from the independent review of PR 13 at fba70c0d (R8-1, R8-2).
+# Transplanted with type annotations; scheduling and assertions are the
+# reviewer's. Both FAILED at that head.
+# ---------------------------------------------------------------------------
+
+
+def test_callback_refuses_other_environment_before_exchange() -> None:
+    h = Harness()
+    cid = h.service.begin(MEMBER).connection_id
+    state = h.consent(cid)
+    production = RevolutEnrollmentService(
+        engine=h.engine,
+        connections=h.connections,
+        vault=h.vault,
+        credentials=h.credentials,
+        gateway=h.gateway,
+        environment=RevolutEnvironment.PRODUCTION,
+        redirect_uri=REDIRECT,
+        clock=lambda: h.now,
+        client_factory=lambda token, env: FakeClient(h, token),  # type: ignore[arg-type,return-value]
+    )
+    with contextlib.suppress(EnrollmentError):
+        production.complete(state=state, code=SecretStr("synthetic-code"))
+    assert len(h.gateway.exchanges) == 0, (
+        "sandbox enrollment exchanged through production-selected gateway"
+    )
+
+
+def test_expiry_selection_cannot_revoke_subsequently_activated_connection() -> None:
+    h = Harness()
+    cid = h.enrolled()
+    h.now = NOW + timedelta(hours=25)
+    destroy = h.service._destroy
+
+    def activate_before_destroy(org: str, connection_id: str) -> None:
+        h.service.activate(MEMBER, cid, (ACCOUNT_A,))
+        current = h.connections.get(
+            organization_id=MEMBER.organization_id, connection_id=cid
+        )
+        assert current is not None and current.status is ConnectionStatus.ACTIVE
+        destroy(org, connection_id)
+
+    # Returns None, as the reviewer wrote it; expiry must cope with that.
+    h.service._destroy = activate_before_destroy  # type: ignore[method-assign,assignment]
+    h.service.expire(MEMBER.organization_id)
+    current = h.connections.get(
+        organization_id=MEMBER.organization_id, connection_id=cid
+    )
+    assert current is not None and current.status is ConnectionStatus.ACTIVE, (
+        "stale expiry selection revoked active connection"
+    )
+
+
+def _sibling(
+    harness: Harness, *, environment: RevolutEnvironment, redirect_uri: str = REDIRECT
+) -> RevolutEnrollmentService:
+    """Another service sharing the same database, custody and gateway."""
+
+    return RevolutEnrollmentService(
+        engine=harness.engine,
+        connections=harness.connections,
+        vault=harness.vault,
+        credentials=harness.credentials,
+        gateway=harness.gateway,
+        environment=environment,
+        redirect_uri=redirect_uri,
+        clock=lambda: harness.now,
+        client_factory=lambda token, _env: FakeClient(harness, token),  # type: ignore[arg-type,return-value]
+    )
+
+
+@pytest.mark.parametrize(
+    ("begun_as", "received_by"),
+    [
+        (RevolutEnvironment.SANDBOX, RevolutEnvironment.PRODUCTION),
+        (RevolutEnvironment.PRODUCTION, RevolutEnvironment.SANDBOX),
+    ],
+)
+def test_wrong_environment_callback_neither_exchanges_nor_spends_the_state(
+    begun_as: RevolutEnvironment, received_by: RevolutEnvironment
+) -> None:
+    harness = Harness(begun_as)
+    connection_id = harness.service.begin(MEMBER).connection_id
+    state = harness.consent(connection_id)
+    with pytest.raises(EnrollmentError, match="no longer valid"):
+        _sibling(harness, environment=received_by).complete(
+            state=state, code=SecretStr("code")
+        )
+    assert harness.gateway.exchanges == [] and harness.tokens_seen == []
+    # The valid pending state survives for the service it belongs to.
+    assert harness.service.resume(MEMBER, connection_id).step is (
+        EnrollmentStep.AWAITING_CONSENT
+    )
+    assert harness.service.complete(state=state, code=SecretStr("code")) == (
+        connection_id
+    )
+    (exchange,) = harness.gateway.exchanges
+    assert exchange["environment"] is begun_as
+
+
+def test_callback_address_is_part_of_the_binding() -> None:
+    """Revolut checks the assertion's issuer against the redirect host."""
+
+    harness = Harness()
+    connection_id = harness.service.begin(MEMBER).connection_id
+    state = harness.consent(connection_id)
+    elsewhere = _sibling(
+        harness,
+        environment=RevolutEnvironment.SANDBOX,
+        redirect_uri="https://other.example.test/oauth/revolut/callback",
+    )
+    with pytest.raises(EnrollmentError, match="no longer valid"):
+        elsewhere.complete(state=state, code=SecretStr("code"))
+    for attempt in (
+        lambda: elsewhere.resume(MEMBER, connection_id),
+        lambda: elsewhere.submit_client_id(MEMBER, connection_id, "client-id"),
+        lambda: elsewhere.revoke(MEMBER, connection_id),
+    ):
+        with pytest.raises(EnrollmentError, match="unavailable"):
+            attempt()
+    assert harness.gateway.exchanges == []
+    assert harness.service.complete(state=state, code=SecretStr("code"))
+
+
+def test_when_expiry_claims_first_activation_refuses_before_exposing_anything() -> None:
+    harness = Harness()
+    connection_id = harness.enrolled()
+    harness.now = NOW + ENROLLMENT_LIFETIME + timedelta(minutes=1)
+    assert harness.service.expire("org-member") == 1
+    with pytest.raises(EnrollmentError, match="unavailable"):
+        harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+    gone = harness.connections.get(
+        organization_id="org-member", connection_id=connection_id
+    )
+    assert gone is not None and gone.status is ConnectionStatus.REVOKED
+    assert harness.envelope_count() == 0
+
+
+def test_age_alone_does_not_bar_an_activation_that_gets_there_first() -> None:
+    """Eligible for cleanup is not the same as barred."""
+
+    harness = Harness()
+    connection_id = harness.enrolled()
+    harness.now = NOW + ENROLLMENT_LIFETIME + timedelta(days=3)
+    view = harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+    assert view.step is EnrollmentStep.ACTIVE
+    assert harness.service.expire("org-member") == 0
+    assert harness.envelope_count() == 2
+
+
+@pytest.mark.parametrize("connection_written", [True, False])
+def test_an_interrupted_activation_never_misleads_expiry(
+    connection_written: bool,
+) -> None:
+    """The window between activation's writes, in both positions."""
+
+    harness = Harness()
+    connection_id = harness.enrolled()
+    replace = harness.connections.replace_if_status
+
+    def crash_around_the_connection_write(*args: object, **kwargs: object) -> bool:
+        if connection_written:
+            replace(*args, **kwargs)  # type: ignore[arg-type]
+        raise RuntimeError("process stopped mid-activation")
+
+    harness.connections.replace_if_status = crash_around_the_connection_write  # type: ignore[method-assign]
+    with pytest.raises(RuntimeError):
+        harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+    harness.connections.replace_if_status = replace  # type: ignore[method-assign]
+
+    harness.now = NOW + ENROLLMENT_LIFETIME + timedelta(minutes=1)
+    destroyed = harness.service.expire("org-member")
+    connection = harness.connections.get(
+        organization_id="org-member", connection_id=connection_id
+    )
+    assert connection is not None
+    view = harness.service.resume(MEMBER, connection_id)
+    if connection_written:
+        # The connection IS active: expiry must not revoke it.
+        assert destroyed == 0 and connection.status is ConnectionStatus.ACTIVE
+        assert view.step is EnrollmentStep.ACTIVE and harness.envelope_count() == 2
+    else:
+        # Activation never landed: it is an unfinished enrollment again.
+        assert destroyed == 1 and connection.status is ConnectionStatus.REVOKED
+        assert view.step is EnrollmentStep.ABANDONED and harness.envelope_count() == 0
+
+
+@pytest.mark.parametrize("expiry_lands_first", [True, False])
+def test_a_slow_activation_and_expiry_are_decided_by_the_connection(
+    expiry_lands_first: bool,
+) -> None:
+    """Slow, not dead: a settle hands the claim back, then expiry runs.
+
+    The activation is paused just before its connection write. Meanwhile a
+    resume settles the enrollment back to awaiting accounts, which makes it
+    claimable by expiry. Whichever takes the connection out of PENDING first
+    wins; the other must change nothing.
+    """
+
+    harness = Harness()
+    connection_id = harness.enrolled()
+    replace = harness.connections.replace_if_status
+    destroyed: list[int] = []
+
+    def paused(*args: object, **kwargs: object) -> bool:
+        harness.connections.replace_if_status = replace  # type: ignore[method-assign]
+        view = harness.service.resume(MEMBER, connection_id)
+        assert view.step is EnrollmentStep.AWAITING_ACCOUNTS
+        harness.now = NOW + ENROLLMENT_LIFETIME + timedelta(minutes=1)
+        if expiry_lands_first:
+            destroyed.append(harness.service.expire("org-member"))
+            return replace(*args, **kwargs)  # type: ignore[arg-type]
+        written = replace(*args, **kwargs)  # type: ignore[arg-type]
+        destroyed.append(harness.service.expire("org-member"))
+        return written
+
+    harness.connections.replace_if_status = paused  # type: ignore[method-assign]
+    if expiry_lands_first:
+        with pytest.raises(EnrollmentError, match="unavailable"):
+            harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+    else:
+        view = harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+        assert view.step is EnrollmentStep.ACTIVE
+
+    connection = harness.connections.get(
+        organization_id="org-member", connection_id=connection_id
+    )
+    assert connection is not None
+    step = harness.service.resume(MEMBER, connection_id).step
+    if expiry_lands_first:
+        assert destroyed == [1] and connection.status is ConnectionStatus.REVOKED
+        assert step is EnrollmentStep.ABANDONED and harness.envelope_count() == 0
+    else:
+        # Expiry had claimed the enrollment row, and still destroyed nothing.
+        assert destroyed == [0] and connection.status is ConnectionStatus.ACTIVE
+        assert step is EnrollmentStep.ACTIVE and harness.envelope_count() == 2
+    assert harness.service.expire("org-member") == 0
+
+
+def _step(harness: Harness, connection_id: str) -> EnrollmentStep:
+    return harness.service.resume(MEMBER, connection_id).step
+
+
+def test_an_expiry_that_stops_after_winning_the_connection_is_resumed() -> None:
+    """The window between the deciding compare-and-set and the cleanup."""
+
+    harness = Harness()
+    connection_id = harness.enrolled()
+    harness.now = NOW + ENROLLMENT_LIFETIME + timedelta(minutes=1)
+    teardown = harness.service._teardown
+
+    def stopped(*_args: object) -> None:
+        raise RuntimeError("process stopped after revoking the connection")
+
+    harness.service._teardown = stopped  # type: ignore[method-assign,assignment]
+    with pytest.raises(RuntimeError):
+        harness.service.expire("org-member")
+    harness.service._teardown = teardown  # type: ignore[method-assign]
+
+    # Decided, not cleaned up, and it says so: the key is still in custody and
+    # the enrollment has NOT been filed as abandoned.
+    assert harness.envelope_count() > 0
+    assert _step(harness, connection_id) is not EnrollmentStep.ABANDONED
+    with pytest.raises(EnrollmentError, match="unavailable"):
+        harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+
+    assert harness.service.expire("org-member") == 1
+    assert harness.envelope_count() == 0
+    assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
+    assert harness.service.expire("org-member") == 0
+
+
+@pytest.mark.parametrize(
+    "by", ["expiry", "member-revoke-unfinished", "member-revoke-active"]
+)
+def test_a_cleanup_that_stops_midway_stays_owed_until_it_finishes(by: str) -> None:
+    """``abandoned`` is only ever written by a cleanup that reached its end."""
+
+    harness = Harness()
+    connection_id = harness.enrolled()
+    if by == "member-revoke-active":
+        harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+    revoke = harness.credentials.revoke
+
+    def stopped(**_kwargs: object) -> None:
+        raise RuntimeError("process stopped before custody was cleaned")
+
+    harness.credentials.revoke = stopped  # type: ignore[method-assign]
+    with pytest.raises(RuntimeError):
+        if by == "expiry":
+            harness.now = NOW + ENROLLMENT_LIFETIME + timedelta(minutes=1)
+            harness.service.expire("org-member")
+        else:
+            harness.service.revoke(MEMBER, connection_id)
+    harness.credentials.revoke = revoke  # type: ignore[method-assign]
+
+    assert harness.envelope_count() > 0
+    assert _step(harness, connection_id) is EnrollmentStep.CLEANUP_PENDING
+    connection = harness.connections.get(
+        organization_id="org-member", connection_id=connection_id
+    )
+    assert connection is not None and connection.status is ConnectionStatus.REVOKED
+    # Owed whatever its age: a member's revoke is minutes old, not a day.
+    assert harness.service.expire("org-member") == 1
+    assert harness.envelope_count() == 0
+    assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
+
+
+def test_a_member_revoke_that_stops_before_it_commits_decided_nothing() -> None:
+    """Nothing is recorded, nothing is acknowledged, and a retry works."""
+
+    harness = Harness()
+    connection_id = harness.enrolled()
+    harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+    get = harness.connections.get
+    calls = count(1)
+
+    def stopped(**kwargs: str) -> object:
+        if next(calls) == 2:  # _owned reads it first; _teardown second
+            raise RuntimeError("process stopped before the revoke was written")
+        return get(**kwargs)
+
+    harness.connections.get = stopped  # type: ignore[method-assign,assignment]
+    with pytest.raises(RuntimeError):
+        harness.service.revoke(MEMBER, connection_id)
+    harness.connections.get = get  # type: ignore[method-assign]
+
+    assert _step(harness, connection_id) is EnrollmentStep.ACTIVE
+    assert harness.service.expire("org-member") == 0
+    harness.service.revoke(MEMBER, connection_id)
+    assert harness.envelope_count() == 0
+    assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
+
+
+def test_an_activation_that_lost_its_connection_is_owed_cleanup_not_filed() -> None:
+    harness = Harness()
+    connection_id = harness.enrolled()
+    replace = harness.connections.replace_if_status
+
+    def revoked_meanwhile_then_stopped(*_args: object, **_kwargs: object) -> bool:
+        revoke_connection(
+            harness.connections,
+            organization_id="org-member",
+            connection_id=connection_id,
+            revoked_at=harness.now,
+        )
+        raise RuntimeError("process stopped mid-activation")
+
+    harness.connections.replace_if_status = revoked_meanwhile_then_stopped  # type: ignore[method-assign]
+    with pytest.raises(RuntimeError):
+        harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+    harness.connections.replace_if_status = replace  # type: ignore[method-assign]
+
+    assert harness.envelope_count() > 0
+    assert harness.service.expire("org-member") == 0  # young, and not yet settled
+    harness.now = NOW + ENROLLMENT_LIFETIME + timedelta(minutes=1)
+    assert harness.service.expire("org-member") == 1
+    assert harness.envelope_count() == 0
+    assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
+
+
+def test_losing_activation_must_not_acknowledge_different_account_selection() -> None:
+    """Reviewer's R14-1 counterexample, transplanted with annotations only."""
+
+    h = Harness()
+    cid = h.enrolled()
+    replace = h.connections.replace_if_status
+    competing: list[EnrollmentView] = []
+
+    def paused(*args: object, **kwargs: object) -> bool:
+        h.connections.replace_if_status = replace  # type: ignore[method-assign]
+        assert h.service.resume(MEMBER, cid).step is EnrollmentStep.AWAITING_ACCOUNTS
+        competing.append(h.service.activate(MEMBER, cid, (ACCOUNT_B,)))
+        return replace(*args, **kwargs)  # type: ignore[arg-type]
+
+    h.connections.replace_if_status = paused  # type: ignore[method-assign]
+    rejected = False
+    try:
+        h.service.activate(MEMBER, cid, (ACCOUNT_A,))
+    except EnrollmentError:
+        rejected = True
+    current = h.connections.get(
+        organization_id=MEMBER.organization_id, connection_id=cid
+    )
+    assert current is not None
+    assert competing[0].step is EnrollmentStep.ACTIVE
+    assert tuple(r.external_id for r in current.resources) == (ACCOUNT_B,)
+    assert rejected, "activation for account A returned success although account B won"
+
+
+def test_an_identical_overlapping_activation_is_not_a_supported_replay() -> None:
+    """Same selection, same member: still exactly one acknowledgment."""
+
+    h = Harness()
+    cid = h.enrolled()
+    replace = h.connections.replace_if_status
+    competing: list[EnrollmentView] = []
+
+    def paused(*args: object, **kwargs: object) -> bool:
+        h.connections.replace_if_status = replace  # type: ignore[method-assign]
+        h.service.resume(MEMBER, cid)
+        competing.append(h.service.activate(MEMBER, cid, (ACCOUNT_A,)))
+        return replace(*args, **kwargs)  # type: ignore[arg-type]
+
+    h.connections.replace_if_status = paused  # type: ignore[method-assign]
+    with pytest.raises(EnrollmentError, match="unavailable"):
+        h.service.activate(MEMBER, cid, (ACCOUNT_A,))
+    assert competing[0].step is EnrollmentStep.ACTIVE
+    # The loser learns the outcome by reading, and the winner's grant is intact.
+    assert h.service.resume(MEMBER, cid).step is EnrollmentStep.ACTIVE
+    current = h.connections.get(
+        organization_id=MEMBER.organization_id, connection_id=cid
+    )
+    assert current is not None
+    assert tuple(r.external_id for r in current.resources) == (ACCOUNT_A,)
+
+
+def test_a_decided_member_revoke_is_visible_on_the_connection_at_once() -> None:
+    """R14-2. The reviewer's property, at the instant the decision now commits.
+
+    The reviewer's injection point (the second connection read) is now BEFORE
+    anything is written; that position is covered by the test above. The
+    decision commits with the connection's own revocation, so the process is
+    stopped immediately after that write and before anything else.
+    """
+
+    harness = Harness()
+    connection_id = harness.enrolled()
+    harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+    replace = harness.connections.replace
+
+    def stopped(record: ConnectionRecord) -> None:
+        replace(record)
+        raise RuntimeError("process stopped right after recording the decision")
+
+    harness.connections.replace = stopped  # type: ignore[method-assign,assignment]
+    with pytest.raises(RuntimeError):
+        harness.service.revoke(MEMBER, connection_id)
+    harness.connections.replace = replace  # type: ignore[method-assign]
+    still = harness.connections.get(
+        organization_id="org-member", connection_id=connection_id
+    )
+    assert still is not None and still.status is not ConnectionStatus.ACTIVE, (
+        "member revoke decided, connection still dispatchable"
+    )
+    # The enrollment did not say so yet. It is owed, found, and finished.
+    assert "cleanup_pending" not in harness.rows() and harness.envelope_count() > 0
+    assert harness.service.expire("org-member") == 1
+    assert harness.envelope_count() == 0
+    assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
+
+
+def test_reading_an_enrollment_over_a_revoked_connection_never_shows_it_active() -> (
+    None
+):
+    harness = Harness()
+    connection_id = harness.enrolled()
+    harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+    revoke_connection(
+        harness.connections,
+        organization_id="org-member",
+        connection_id=connection_id,
+        revoked_at=harness.now,
+    )
+    assert _step(harness, connection_id) is EnrollmentStep.CLEANUP_PENDING
+
+
+def test_an_expiry_during_the_exchange_admits_no_token_and_is_owed_cleanup() -> None:
+    """R14-3. Consent lands near the age limit; expiry runs mid-exchange.
+
+    A consent link lives ten minutes from when it was issued and is not bounded
+    by the enrollment's age, so this is reachable in ordinary use. Revolut
+    refresh tokens do not expire: one kept under a revoked connection, with
+    the enrollment filed as finished, would never be found again.
+    """
+
+    harness = Harness()
+    connection_id = harness.service.begin(MEMBER).connection_id
+    harness.now = NOW + ENROLLMENT_LIFETIME - timedelta(minutes=1)
+    state = harness.consent(connection_id)
+    exchange = harness.gateway.exchange
+    swept: list[int] = []
+
+    def paused(**kwargs: object) -> object:
+        harness.now = NOW + ENROLLMENT_LIFETIME + timedelta(minutes=1)
+        swept.append(harness.service.expire("org-member"))
+        return exchange(**kwargs)
+
+    harness.gateway.exchange = paused  # type: ignore[method-assign,assignment]
+    with pytest.raises(EnrollmentError):
+        harness.service.complete(state=state, code=SecretStr("code"))
+    harness.gateway.exchange = exchange  # type: ignore[method-assign]
+
+    assert swept == [1]
+    connection = harness.connections.get(
+        organization_id="org-member", connection_id=connection_id
+    )
+    assert connection is not None and connection.status is ConnectionStatus.REVOKED
+    # No token is admitted under the revoked connection, now or after a sweep,
+    # and the enrollment never reads as usable.
+    assert harness.envelope_count() == 0, harness.rows()
+    assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
+    assert harness.service.expire("org-member") == 0
+    assert harness.envelope_count() == 0
+    with pytest.raises(EnrollmentError, match="unavailable"):
+        harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+
+
+def test_tokens_stored_after_a_finished_cleanup_are_owed_again_and_removed() -> None:
+    """R14-3, the later window: expiry runs to its END, then the install lands."""
+
+    harness = Harness()
+    connection_id = harness.service.begin(MEMBER).connection_id
+    harness.now = NOW + ENROLLMENT_LIFETIME - timedelta(minutes=1)
+    state = harness.consent(connection_id)
+    install = harness.credentials.install
+    swept: list[int] = []
+
+    def raced(**kwargs: object) -> object:
+        harness.now = NOW + ENROLLMENT_LIFETIME + timedelta(minutes=1)
+        swept.append(harness.service.expire("org-member"))
+        assert "abandoned" in harness.rows()
+        return install(**kwargs)  # type: ignore[arg-type]
+
+    harness.credentials.install = raced  # type: ignore[method-assign,assignment]
+    with pytest.raises(EnrollmentError):
+        harness.service.complete(state=state, code=SecretStr("code"))
+    harness.credentials.install = install  # type: ignore[method-assign]
+
+    assert swept == [1]
+    assert harness.envelope_count() == 0, harness.rows()
+    assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
+
+
+@pytest.mark.parametrize("reopen", [False, True])
+def test_every_teardown_destroys_the_client_key(reopen: bool) -> None:
+    """R14-2/R14-3 security argument, from the reviewer.
+
+    A refresh token left behind by an interrupted teardown is unusable because
+    a Revolut refresh needs a client assertion signed with the connection's
+    private key, which teardown destroys. That holds only if the key goes on
+    every path, ``reopen`` included.
+    """
+
+    harness = Harness()
+    connection_id = harness.enrolled()
+    harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+    assert harness.envelope_count() == 2  # the client key and the tokens
+    harness.service._teardown("org-member", connection_id, reopen=reopen)
+    # Custody holds neither the key nor the tokens.
+    assert harness.envelope_count() == 0, harness.rows()
+
+
+def test_a_probe_with_no_accounts_that_loses_its_write_owes_cleanup() -> None:
+    """R14-4: that path installs tokens, discards them, then writes its step."""
+
+    harness = Harness()
+    connection_id = harness.service.begin(MEMBER).connection_id
+    state = harness.consent(connection_id)
+    harness.accounts = ()  # the grant reaches nothing
+    advance = harness.service._advance
+
+    def taken(*args: object, **kwargs: object) -> bool:
+        harness.service._advance = advance  # type: ignore[method-assign]
+        harness.now = NOW + ENROLLMENT_LIFETIME + timedelta(minutes=1)
+        assert harness.service.expire("org-member") == 1
+        return advance(*args, **kwargs)  # type: ignore[arg-type]
+
+    harness.service._advance = taken  # type: ignore[method-assign]
+    with pytest.raises(EnrollmentError, match="start a new one"):
+        harness.service.complete(state=state, code=SecretStr("code"))
+    harness.service._advance = advance  # type: ignore[method-assign]
+
+    assert harness.envelope_count() == 0, harness.rows()
+    assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
+
+
+def test_an_empty_probe_that_cannot_discard_still_destroys_what_it_stored() -> None:
+    """R16-4. The reopen window on the empty-accounts path.
+
+    The reviewer's point: the earlier test swept after the tokens were already
+    discarded, so custody was empty either way. Here the discard FAILS, so the
+    tokens are still stored when the sweep runs to its end, and only the
+    ``reopen`` teardown can remove them.
+    """
+
+    harness = Harness()
+    connection_id = harness.service.begin(MEMBER).connection_id
+    state = harness.consent(connection_id)
+    harness.accounts = ()  # the grant reaches nothing
+    discard = harness.credentials.discard_unactivated
+    swept: list[int] = []
+
+    def refused(**_kwargs: object) -> bool:
+        # Nothing is discarded, so the tokens are still in custody here; the
+        # sweep then runs to its end and files the enrollment as abandoned.
+        assert harness.envelope_count() == 2, harness.rows()
+        harness.now = NOW + ENROLLMENT_LIFETIME + timedelta(minutes=1)
+        swept.append(harness.service.expire("org-member"))
+        return False
+
+    harness.credentials.discard_unactivated = refused  # type: ignore[method-assign]
+    teardown = harness.service._teardown
+    reopened: list[bool] = []
+
+    def recording(*args: object, reopen: bool = False, **kwargs: object) -> None:
+        reopened.append(reopen)
+        teardown(*args, reopen=reopen, **kwargs)  # type: ignore[arg-type]
+
+    harness.service._teardown = recording  # type: ignore[method-assign]
+    with pytest.raises(EnrollmentError, match="start a new one"):
+        harness.service.complete(state=state, code=SecretStr("code"))
+    harness.service._teardown = teardown  # type: ignore[method-assign]
+    harness.credentials.discard_unactivated = discard  # type: ignore[method-assign]
+
+    # The distinguishing fact: the callback re-owed the cleanup after the
+    # sweep had already filed the enrollment as abandoned. Without it the
+    # sweep's own teardown is the only one, and nothing reopens.
+    assert True in reopened, reopened
+
+    assert swept == [1]
+    connection = harness.connections.get(
+        organization_id="org-member", connection_id=connection_id
+    )
+    assert connection is not None and connection.status is ConnectionStatus.REVOKED
+    # Without the reopen teardown, the client key the sweep could not reach
+    # while the exchange held it would still be in custody.
+    assert harness.envelope_count() == 0, harness.rows()
+    assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
+
+
+def test_a_stale_destroy_never_touches_an_active_or_activating_enrollment() -> None:
+    harness = Harness()
+    connection_id = harness.enrolled()
+    harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+    for _ in range(2):
+        assert not harness.service._destroy("org-member", connection_id)
+    assert not harness.service._destroy("org-other", connection_id)
+    active = harness.connections.get(
+        organization_id="org-member", connection_id=connection_id
+    )
+    assert active is not None and active.status is ConnectionStatus.ACTIVE
+    # The member's own revoke is a different thing, and still works.
+    harness.service.revoke(MEMBER, connection_id)
+    assert harness.envelope_count() == 0
+
+
 def test_an_enrollment_is_never_reinterpreted_for_another_environment() -> None:
     sandbox = Harness()
     connection_id = sandbox.service.begin(MEMBER).connection_id
@@ -598,7 +1248,14 @@ def test_migration_is_broker_only_and_the_callback_lookup_is_select_only() -> No
         for line in sql.split("(", 1)[1].split("primary key")[0].splitlines()
         if line.strip() and not line.strip().startswith(("--", "'"))
     }
+    binding = (
+        Path(__file__).resolve().parents[1]
+        / "supabase/migrations/20260921200000_revolut_enrollment_binding.sql"
+    ).read_text()
+    assert "add column redirect_uri varchar(500) not null" in binding
+    declared |= {"redirect_uri"}
     assert declared == {column.name for column in revolut_enrollments.columns}
     assert not {name for name in declared if "private" in name or "token" in name}
     for step in EnrollmentStep:
-        assert f"'{step.value}'" in sql
+        assert f"'{step.value}'" in binding
+    assert "grant" not in binding.lower() and "policy" not in binding.lower()
diff --git a/tests/test_runtime_identity.py b/tests/test_runtime_identity.py
index cb7690b..5cd74e5 100644
--- a/tests/test_runtime_identity.py
+++ b/tests/test_runtime_identity.py
@@ -6,10 +6,12 @@ that answers as PostgreSQL would; the policies are asserted as text.
 
 from __future__ import annotations
 
+import hashlib
 import re
 from collections.abc import Iterator
 from contextlib import contextmanager
 from datetime import UTC, datetime, timedelta
+from importlib.machinery import SourceFileLoader
 from pathlib import Path
 from types import SimpleNamespace
 from typing import Any, cast
@@ -17,8 +19,12 @@ from typing import Any, cast
 import pytest
 from fastapi.testclient import TestClient
 from sqlalchemy import Engine, create_engine
+from sqlalchemy.pool import StaticPool
 
 from app.config import Environment, RuntimeProfile, Settings
+from app.connections.schema import metadata as device_metadata
+from app.identity.devices import PairingRecord, PairingStatus
+from app.identity.repository import SqlDeviceRepository
 from app.main import create_app
 from app.runtime_identity import (
     BROKER_LOGIN,
@@ -27,7 +33,17 @@ from app.runtime_identity import (
     RuntimeIdentityRefused,
     assert_runtime_identity,
 )
-from app.tenancy import DEVICE_ACCESS_DIGEST, TENANT, UNSET, bind, scoped, tenant
+from app.tenancy import (
+    DEVICE_ACCESS_DIGEST,
+    DEVICE_CODE_DIGEST,
+    TENANT,
+    UNSET,
+    USER_CODE_DIGEST,
+    bind,
+    observed,
+    scoped,
+    tenant,
+)
 
 ROOT = Path(__file__).resolve().parents[1]
 MIGRATIONS = ROOT / "supabase" / "migrations"
@@ -163,7 +179,55 @@ def test_every_row_security_setting_goes_through_one_allowlist() -> None:
             continue
         source = path.read_text()
         assert "set_config" not in source, path
-        assert not re.search(r"'zeoconnect\.\w+'", source), path
+        assert not re.search(r"""["']zeoconnect\.\w+["']""", source), path
+
+
+def test_every_write_of_a_tenant_carrying_row_binds_that_tenant() -> None:
+    """R15-8. SQLite cannot enforce the policy, so record what each write binds.
+
+    A policy that compares a written tenant with the bound one refuses a write
+    that binds none. This covers every writer of a table PR 15 tightened whose
+    row carries a tenant while the caller arrives with only a digest.
+    """
+
+    engine = create_engine(
+        "sqlite+pysqlite:///:memory:",
+        connect_args={"check_same_thread": False},
+        poolclass=StaticPool,
+    )
+    device_metadata.create_all(engine)
+    repository = SqlDeviceRepository(engine)
+    record = PairingRecord(
+        pairing_id="pai_1",
+        device_name="Member Mac",
+        device_code_sha256="sha256:" + "a" * 64,
+        user_code_sha256="sha256:" + "b" * 64,
+        issued_at=datetime(2026, 9, 21, 12, 0, tzinfo=UTC),
+        status=PairingStatus.PENDING,
+        expires_at=datetime(2026, 9, 21, 12, 10, tzinfo=UTC),
+    )
+    seen: list[dict[str, str]] = []
+    with observed(lambda settings: seen.append(dict(settings))):
+        repository.create_pairing(record)
+        repository.approve_pairing(
+            user_code_sha256=record.user_code_sha256,
+            organization_id="org-member",
+            account_id="acct-member",
+        )
+        repository.consume_pairing(
+            device_code_sha256=record.device_code_sha256,
+            now=datetime(2026, 9, 21, 12, 0, tzinfo=UTC),
+        )
+
+    # Approval writes the tenant; consumption rewrites a row that carries it.
+    assert any(USER_CODE_DIGEST in s and s.get(TENANT) == "org-member" for s in seen), (
+        seen
+    )
+    assert any(
+        DEVICE_CODE_DIGEST in s and s.get(TENANT) == "org-member" for s in seen
+    ), seen
+    # Creating a pairing carries no tenant yet, and must not invent one.
+    assert {DEVICE_CODE_DIGEST: record.device_code_sha256} in seen
 
 
 # -- the identity probe -----------------------------------------------------
@@ -290,6 +354,103 @@ def test_production_serves_under_the_intended_identity() -> None:
         assert client.get("/healthz").status_code == 200
 
 
+def _receipts_module() -> Any:
+    return SourceFileLoader(
+        "check_migration_receipts",
+        str(ROOT / "scripts" / "check_migration_receipts.py"),
+    ).load_module()
+
+
+def test_no_migration_is_deployable_today_and_every_entry_point_refuses() -> None:
+    """The state of this repository: no receipts, so every migration refuses."""
+
+    refused = _receipts_module().unreceipted()
+    assert {line.split(":")[0] for line in refused} == {
+        path.name for path in MIGRATIONS.glob("*.sql")
+    }, refused
+    assert not list((ROOT / "supabase" / "receipts").glob("*.sql.md"))
+    # Every path that can apply a migration consults it, and `make deploy`
+    # depends on the standalone check as well.
+    assert "receipts" in (ROOT / "Makefile").read_text()
+    for script in ("deploy_release_v1.py", "deploy_release_v2.py"):
+        source = (ROOT / "scripts" / script).read_text()
+        assert "unreceipted()" in source, script
+        # Before anything that could reach a database, and after the
+        # self-test short-circuit, which `make verify` runs offline.
+        # Inside main(), before any call that could reach a database.
+        body = source.split("def main(", 1)[1]
+        assert "unreceipted()" in body, script
+        reaching = [
+            body.index(call)
+            for call in ("assert_supabase(", "ensure_project(")
+            if call in body
+        ]
+        assert reaching, script
+        assert body.index("unreceipted()") < min(reaching), script
+
+
+def test_a_receipt_certifies_the_exact_bytes_that_ran(tmp_path: Path) -> None:
+    """R16-2. A migration edited after its receipt is refused again."""
+
+    module = _receipts_module()
+    migrations, receipts = tmp_path / "migrations", tmp_path / "receipts"
+    migrations.mkdir()
+    receipts.mkdir()
+    migration = migrations / "20260101000000_example.sql"
+    migration.write_text("select 1;\n")
+    digest = hashlib.sha256(migration.read_bytes()).hexdigest()
+    receipt = receipts / "20260101000000_example.sql.md"
+
+    def refused() -> list[str]:
+        return list(module.unreceipted(migrations, receipts))
+
+    assert refused() == ["20260101000000_example.sql: no receipt"]
+
+    receipt.write_text(
+        "migration: 20260101000000_example.sql\n"
+        "venue: local PostgreSQL 16, authorized by the operator\n"
+        "date: 2026-01-01\n"
+        f"sha256: {digest}\n"
+        "result: applied, no error\n"
+    )
+    assert refused() == []
+
+    # The same text with one field emptied, and with a label that is only a
+    # substring of a sentence: neither is a claim.
+    receipt.write_text(receipt.read_text().replace("date: 2026-01-01", "date:"))
+    assert "omits date" in refused()[0]
+    receipt.write_text(
+        "migration: 20260101000000_example.sql\n"
+        "venue: local\n"
+        "It has no date at all, though the word date appears here.\n"
+        f"sha256: {digest}\n"
+        "result: applied\n"
+    )
+    assert "omits date" in refused()[0]
+
+    # A receipt that names another migration does not certify this one.
+    receipt.write_text(
+        "migration: 20260101000000_other.sql\n"
+        "venue: local\n"
+        "date: 2026-01-01\n"
+        f"sha256: {digest}\n"
+        "result: applied\n"
+    )
+    assert "names" in refused()[0]
+
+    # And the whole point: edit the migration after its receipt.
+    receipt.write_text(
+        "migration: 20260101000000_example.sql\n"
+        "venue: local\n"
+        "date: 2026-01-01\n"
+        f"sha256: {digest}\n"
+        "result: applied\n"
+    )
+    assert refused() == []
+    migration.write_text("select 1;\ndrop table connections;\n")
+    assert "edited since its receipt" in refused()[0]
+
+
 # -- the migration, as text -------------------------------------------------
````
