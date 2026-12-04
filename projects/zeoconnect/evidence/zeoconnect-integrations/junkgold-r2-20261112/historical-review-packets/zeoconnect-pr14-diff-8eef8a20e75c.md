# PR 14 — diff only

`rodriveracom/zeoconnect` PR 14 · head `8eef8a20e75c1a0723e8d801c08ee80d7eae5c92` · base `main` `e26034e41d71611680210b2a512424a9e42016c2` · `make verify`: deploy release v2 instrument self-test passed · **not run on PostgreSQL; no request to Revolut.**

Answers R8-1 and R8-2. Look here:

1. `complete()` in `revolut_enrollment.py` — stored environment and callback address are checked before the state is consumed, and are in the consuming UPDATE's WHERE (R8-1).
2. `_destroy()` — expiry takes the connection `PENDING → REVOKED` by compare-and-set before changing anything; activation takes the same row `PENDING → ACTIVE`. One lands (R8-2). This rests on `replace_if_status` rowcount under real concurrency, which is unexecuted.
3. `_teardown()` — writes `cleanup_pending` first, `abandoned` last; `expire()` re-selects `cleanup_pending` at any age. Its first UPDATE is unconditional on status: is that guard in the right place?
4. `_settle()` — never reinterprets `cleanup_pending`/`abandoned`; an `activating` row whose connection died becomes `cleanup_pending`.
5. Nothing schedules `expire()`. Cleanup is not automatic.

## Diff `e26034e41d71..8eef8a20e75c`

```
 CHANGELOG.md                                       |  39 ++
 app/connectors/revolut_enrollment.py               | 255 ++++++++++++--
 .../20260921200000_revolut_enrollment_binding.sql  |  23 ++
 tests/test_revolut_enrollment.py                   | 392 ++++++++++++++++++++-
 4 files changed, 679 insertions(+), 30 deletions(-)
```

````diff
diff --git a/CHANGELOG.md b/CHANGELOG.md
index ba50b87..80ff127 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -12,6 +12,45 @@ or authorize the admission of customer credentials.
 
 ## [Unreleased]
 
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
+- **Cleanup is recorded before it starts.** Destruction is several
+  transactions and can stop anywhere. A new `cleanup_pending` step is written
+  first, by expiry, by the member's revoke and by a failed callback alike;
+  `abandoned` is written only by a cleanup that reached its end; every sweep
+  selects `cleanup_pending` whatever its age and finishes it; a decided
+  cleanup is never settled back to active. **Not claimed:** cleanup is
+  automatic. Nothing schedules `expire`; it runs only when something calls it,
+  per tenant, and no caller exists yet.
+- The member's own `revoke` stays unconditional and still wins over activation.
+
 ### Revolut Business read path: assisted enrollment service
 
 - `RevolutEnrollmentService`, service layer only, with **no routes**: it is the
diff --git a/app/connectors/revolut_enrollment.py b/app/connectors/revolut_enrollment.py
index 562d0bc..8d48d2e 100644
--- a/app/connectors/revolut_enrollment.py
+++ b/app/connectors/revolut_enrollment.py
@@ -46,7 +46,9 @@ from sqlalchemy import (
     Engine,
     String,
     Table,
+    and_,
     insert,
+    or_,
     select,
     text,
 )
@@ -102,6 +104,9 @@ revolut_enrollments = Table(
     Column("connection_id", String(220), primary_key=True),
     Column("account_id", String(200), nullable=False),
     Column("environment", String(20), nullable=False),
+    # The callback address this enrollment was begun under. Revolut checks the
+    # assertion's issuer against its host, so it is part of the binding.
+    Column("redirect_uri", String(500), nullable=False),
     Column("status", String(30), nullable=False),
     Column("client_id", String(200), nullable=True),
     Column("certificate_pem", String(8000), nullable=False),
@@ -120,10 +125,26 @@ class EnrollmentStep(StrEnum):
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
 
@@ -158,6 +179,7 @@ class _Enrollment(BaseModel):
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
@@ -363,15 +395,16 @@ class RevolutEnrollmentService:
             }
         )
         # Conditional on PENDING: a revocation that landed meanwhile wins.
-        if not self._connections.replace_if_status(
+        self._connections.replace_if_status(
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
+        if settled.status is not EnrollmentStep.ACTIVE:
             raise EnrollmentError(_UNAVAILABLE)
-        return self.resume(principal, connection_id)
+        return _view(settled)
 
     def revoke(self, principal: EnrollmentPrincipal, connection_id: str) -> None:
         """Give up an enrollment or a connection. Local only.
@@ -381,7 +414,8 @@ class RevolutEnrollmentService:
         """
 
         self._owned(principal, connection_id)
-        self._destroy(principal.organization_id, connection_id)
+        # The member's own decision: unconditional, and it wins over activation.
+        self._teardown(principal.organization_id, connection_id)
 
     # -- the callback ----------------------------------------------------
 
@@ -400,9 +434,26 @@ class RevolutEnrollmentService:
         # the ordinary tenant policy.
         with self._engine.begin() as transaction:
             _bind(transaction, "zeoconnect.consent_state_digest", digest)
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
             with self._engine.begin() as transaction:
@@ -413,6 +464,8 @@ class RevolutEnrollmentService:
                         .where(
                             _e.organization_id == organization,
                             _e.state_digest == digest,
+                            _e.environment == self._environment.value,
+                            _e.redirect_uri == self._redirect_uri,
                             _e.status == EnrollmentStep.AWAITING_CONSENT,
                             _e.state_expires_at > now,
                         )
@@ -444,7 +497,7 @@ class RevolutEnrollmentService:
                     connection, claimed["client_id"], code
                 )
             except _RegistrationSpent:
-                self._destroy(organization_id, connection_id)
+                self._teardown(organization_id, connection_id)
                 raise EnrollmentError(
                     "this connection cannot be completed; start a new one"
                 ) from None
@@ -469,9 +522,17 @@ class RevolutEnrollmentService:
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
@@ -481,18 +542,33 @@ class RevolutEnrollmentService:
                 transaction.execute(
                     select(_e.connection_id).where(
                         _e.organization_id == organization_id,
-                        _e.created_at < cutoff,
-                        _e.status.notin_(
-                            (EnrollmentStep.ACTIVE, EnrollmentStep.ABANDONED)
+                        or_(
+                            # An interrupted cleanup is owed whatever its age.
+                            _e.status == EnrollmentStep.CLEANUP_PENDING,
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
 
@@ -571,8 +647,126 @@ class RevolutEnrollmentService:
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
+        if status is ConnectionStatus.ACTIVE:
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
+    def _teardown(self, organization_id: str, connection_id: str) -> None:
+        """Unconditional destruction, recorded before it starts.
+
+        For the member's own revoke, for failures of an enrollment this same
+        call was driving, and for an expiry that won the connection. It is
+        several transactions and can stop anywhere. So the decision is written
+        first as ``cleanup_pending``, which every sweep selects regardless of
+        age, and ``abandoned`` is written only after everything else succeeded.
+        Every step is safe to repeat.
+        """
+
         now = self._clock()
+        with self._engine.begin() as transaction:
+            _bind(transaction, _TENANT, organization_id)
+            transaction.execute(
+                sql_update(revolut_enrollments)
+                .where(
+                    _e.organization_id == organization_id,
+                    _e.connection_id == connection_id,
+                    _e.status != EnrollmentStep.ABANDONED,
+                )
+                .values(
+                    status=EnrollmentStep.CLEANUP_PENDING,
+                    state_digest=None,
+                    state_expires_at=None,
+                    updated_at=now,
+                )
+            )
         connection = self._connections.get(
             organization_id=organization_id, connection_id=connection_id
         )
@@ -635,8 +829,13 @@ class RevolutEnrollmentService:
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
 
diff --git a/supabase/migrations/20260921200000_revolut_enrollment_binding.sql b/supabase/migrations/20260921200000_revolut_enrollment_binding.sql
new file mode 100644
index 0000000..0f3e1be
--- /dev/null
+++ b/supabase/migrations/20260921200000_revolut_enrollment_binding.sql
@@ -0,0 +1,23 @@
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
+alter table public.revolut_enrollments
+  drop constraint revolut_enrollments_status_check;
+alter table public.revolut_enrollments
+  add constraint revolut_enrollments_status_check check (status in (
+    'awaiting_client_id', 'awaiting_consent', 'exchanging',
+    'awaiting_accounts', 'activating', 'active', 'cleanup_pending',
+    'abandoned'));
diff --git a/tests/test_revolut_enrollment.py b/tests/test_revolut_enrollment.py
index 973b432..0be25d1 100644
--- a/tests/test_revolut_enrollment.py
+++ b/tests/test_revolut_enrollment.py
@@ -2,6 +2,7 @@
 
 from __future__ import annotations
 
+import contextlib
 import hashlib
 import json
 import uuid
@@ -20,7 +21,7 @@ from sqlalchemy.pool import StaticPool
 from zeo_core.integrations.revolut import RevolutAPIError, RevolutEnvironment
 
 from app.connections.models import ConnectionStatus
-from app.connections.repository import SqlConnectionRepository
+from app.connections.repository import SqlConnectionRepository, revoke_connection
 from app.connections.schema import metadata
 from app.connectors.revolut_auth import TokenFailure, TokenGrant
 from app.connectors.revolut_credentials import (
@@ -528,6 +529,386 @@ def test_unfinished_enrollments_lose_their_private_key_when_they_expire() -> Non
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
+def test_a_decided_cleanup_is_never_settled_back_to_active() -> None:
+    """A member's revoke that stopped before it revoked the connection."""
+
+    harness = Harness()
+    connection_id = harness.enrolled()
+    harness.service.activate(MEMBER, connection_id, (ACCOUNT_A,))
+    get = harness.connections.get
+    calls = count(1)
+
+    def stopped(**kwargs: str) -> object:
+        if next(calls) == 2:  # _owned reads it first; _teardown second
+            raise RuntimeError("process stopped right after recording the decision")
+        return get(**kwargs)
+
+    harness.connections.get = stopped  # type: ignore[method-assign,assignment]
+    with pytest.raises(RuntimeError):
+        harness.service.revoke(MEMBER, connection_id)
+    harness.connections.get = get  # type: ignore[method-assign]
+
+    still = get(organization_id="org-member", connection_id=connection_id)
+    assert still is not None and still.status is ConnectionStatus.ACTIVE
+    assert _step(harness, connection_id) is EnrollmentStep.CLEANUP_PENDING
+    assert harness.service.expire("org-member") == 1
+    gone = get(organization_id="org-member", connection_id=connection_id)
+    assert gone is not None and gone.status is ConnectionStatus.REVOKED
+    assert harness.envelope_count() == 0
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
@@ -598,7 +979,14 @@ def test_migration_is_broker_only_and_the_callback_lookup_is_select_only() -> No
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
````
