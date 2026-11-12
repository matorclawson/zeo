# PR 14 — R14-2 and R14-3, diff since the head you reviewed

head `c0a5e075af4b919746cd7f199fb7c81a6cdc6292` · base: reviewed head `d85cb0afe076c54120a509a7cd25ab8e05e9f6e7` · `make verify`: deploy release v2 instrument self-test passed · not run on PostgreSQL.

Both accepted. Your R14-2 reproducer was transplanted unchanged and failed; R14-3 I turned into two tests, both of which failed.

1. **R14-2 — `_teardown` revokes the connection FIRST**, in its own transaction, then writes `cleanup_pending`. I took your first option in spirit and your second in mechanism: the repositories cannot share a transaction, so the order is reversed, and `_settle` maps "connection REVOKED, enrollment anything else" to `cleanup_pending` while `expire()` selects an `active` enrollment whose connection is revoked. Your test's injection point is now *before* anything is written, so I kept it as its own test (nothing decided, nothing acknowledged) and assert your property at the new commit point.
2. **R14-3 — yes, it was reachable.** `state_expires_at` is `now + 10 minutes` and is **not** bounded by `created_at + 24h`, so consent near the age limit is ordinary use. Two windows, both now tested: the exchange re-reads the connection and drops the grant unless it is still PENDING; and if the enrollment was taken between that read and the install, the callback's final write fails and **re-owes the cleanup even over `abandoned`**, because an earlier cleanup may have finished before the tokens were stored. `_RegistrationSpent` is re-raised past the broad handler so it cannot be swallowed.
3. Still true and unchanged: nothing schedules `expire()`.

## Diff `d85cb0afe076..c0a5e075af4b`

```
 CHANGELOG.md                         |  15 ++++
 app/connectors/revolut_enrollment.py | 106 +++++++++++++++++++++------
 tests/test_revolut_enrollment.py     | 135 ++++++++++++++++++++++++++++++++---
 3 files changed, 225 insertions(+), 31 deletions(-)
```

````diff
diff --git a/CHANGELOG.md b/CHANGELOG.md
index 149c3d2..b75289e 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -41,6 +41,21 @@ or authorize the admission of customer credentials.
   connection's status: active means it happened, pending means it has not. An
   activating enrollment whose connection can no longer become active is owed
   cleanup; it is not filed as abandoned.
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
 - **Cleanup is recorded before it starts.** Destruction is several
   transactions and can stop anywhere. A new `cleanup_pending` step is written
   first, by expiry, by the member's revoke and by a failed callback alike;
diff --git a/app/connectors/revolut_enrollment.py b/app/connectors/revolut_enrollment.py
index c21d2e4..9348873 100644
--- a/app/connectors/revolut_enrollment.py
+++ b/app/connectors/revolut_enrollment.py
@@ -47,6 +47,7 @@ from sqlalchemy import (
     String,
     Table,
     and_,
+    exists,
     insert,
     or_,
     select,
@@ -67,7 +68,7 @@ from app.connections.models import (
     ResourceGrant,
 )
 from app.connections.repository import ConnectionRepository, revoke_connection
-from app.connections.schema import metadata
+from app.connections.schema import connections, metadata
 from app.connectors.revolut_auth import (
     RevolutTokenGateway,
     TokenFailure,
@@ -511,13 +512,23 @@ class RevolutEnrollmentService:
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
         # Nothing usable was obtained. No token was kept, so a new consent is
         # safe; the member asks for a fresh link.
         self._advance(
@@ -551,8 +562,19 @@ class RevolutEnrollmentService:
                     select(_e.connection_id).where(
                         _e.organization_id == organization_id,
                         or_(
-                            # An interrupted cleanup is owed whatever its age.
+                            # An interrupted cleanup is owed whatever its age,
                             _e.status == EnrollmentStep.CLEANUP_PENDING,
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
                             and_(
                                 _e.created_at < cutoff,
                                 _e.status.notin_(
@@ -602,6 +624,16 @@ class RevolutEnrollmentService:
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
@@ -611,6 +643,9 @@ class RevolutEnrollmentService:
                 issuer=self._issuer,
                 environment=self._environment,
             )
+        except _RegistrationSpent:
+            # Not a failure to obtain: the grant exists and must be cleaned up.
+            raise
         except Exception:
             return None
 
@@ -709,6 +744,8 @@ class RevolutEnrollmentService:
 
         * a decided cleanup (``cleanup_pending``, ``abandoned``) is never
           reinterpreted, whatever the connection says;
+        * a REVOKED connection means destruction was decided, even under an
+          enrollment that still reads active: it becomes ``cleanup_pending``;
         * otherwise an ACTIVE connection means activation happened, even if the
           enrollment reads "awaiting accounts" because an earlier settle saw
           the connection before a slow activation's write landed;
@@ -727,7 +764,20 @@ class RevolutEnrollmentService:
             organization_id=row.organization_id, connection_id=row.connection_id
         )
         status = None if connection is None else connection.status
-        if status is ConnectionStatus.ACTIVE:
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
             if row.status is EnrollmentStep.ACTIVE:
                 return row
             self._advance(
@@ -747,18 +797,41 @@ class RevolutEnrollmentService:
             return row
         return self._row(row.organization_id, row.connection_id)
 
-    def _teardown(self, organization_id: str, connection_id: str) -> None:
-        """Unconditional destruction, recorded before it starts.
+    def _teardown(
+        self, organization_id: str, connection_id: str, *, reopen: bool = False
+    ) -> None:
+        """Unconditional destruction. The connection is revoked FIRST.
 
         For the member's own revoke, for failures of an enrollment this same
-        call was driving, and for an expiry that won the connection. It is
-        several transactions and can stop anywhere. So the decision is written
-        first as ``cleanup_pending``, which every sweep selects regardless of
-        age, and ``abandoned`` is written only after everything else succeeded.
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
         Every step is safe to repeat.
+
+        ``reopen`` owes the cleanup again even over ``abandoned``: only for a
+        caller that stored credentials after an earlier cleanup may have
+        finished.
         """
 
         now = self._clock()
+        connection = self._connections.get(
+            organization_id=organization_id, connection_id=connection_id
+        )
+        if connection is not None:
+            revoke_connection(
+                self._connections,
+                organization_id=organization_id,
+                connection_id=connection_id,
+                revoked_at=now,
+            )
         with self._engine.begin() as transaction:
             _bind(transaction, _TENANT, organization_id)
             transaction.execute(
@@ -766,7 +839,7 @@ class RevolutEnrollmentService:
                 .where(
                     _e.organization_id == organization_id,
                     _e.connection_id == connection_id,
-                    _e.status != EnrollmentStep.ABANDONED,
+                    *(() if reopen else (_e.status != EnrollmentStep.ABANDONED,)),
                 )
                 .values(
                     status=EnrollmentStep.CLEANUP_PENDING,
@@ -775,16 +848,7 @@ class RevolutEnrollmentService:
                     updated_at=now,
                 )
             )
-        connection = self._connections.get(
-            organization_id=organization_id, connection_id=connection_id
-        )
         if connection is not None:
-            revoke_connection(
-                self._connections,
-                organization_id=organization_id,
-                connection_id=connection_id,
-                revoked_at=now,
-            )
             # Tombstones, owes and drains whatever credential state exists, and
             # where none exists yet removes the client key it finds in custody.
             self._credentials.revoke(
diff --git a/tests/test_revolut_enrollment.py b/tests/test_revolut_enrollment.py
index b1ef64c..7c9fedc 100644
--- a/tests/test_revolut_enrollment.py
+++ b/tests/test_revolut_enrollment.py
@@ -20,7 +20,7 @@ from sqlalchemy import Engine, create_engine, select
 from sqlalchemy.pool import StaticPool
 from zeo_core.integrations.revolut import RevolutAPIError, RevolutEnvironment
 
-from app.connections.models import ConnectionStatus
+from app.connections.models import ConnectionRecord, ConnectionStatus
 from app.connections.repository import SqlConnectionRepository, revoke_connection
 from app.connections.schema import metadata
 from app.connectors.revolut_auth import TokenFailure, TokenGrant
@@ -839,8 +839,8 @@ def test_a_cleanup_that_stops_midway_stays_owed_until_it_finishes(by: str) -> No
     assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
 
 
-def test_a_decided_cleanup_is_never_settled_back_to_active() -> None:
-    """A member's revoke that stopped before it revoked the connection."""
+def test_a_member_revoke_that_stops_before_it_commits_decided_nothing() -> None:
+    """Nothing is recorded, nothing is acknowledged, and a retry works."""
 
     harness = Harness()
     connection_id = harness.enrolled()
@@ -850,7 +850,7 @@ def test_a_decided_cleanup_is_never_settled_back_to_active() -> None:
 
     def stopped(**kwargs: str) -> object:
         if next(calls) == 2:  # _owned reads it first; _teardown second
-            raise RuntimeError("process stopped right after recording the decision")
+            raise RuntimeError("process stopped before the revoke was written")
         return get(**kwargs)
 
     harness.connections.get = stopped  # type: ignore[method-assign,assignment]
@@ -858,13 +858,11 @@ def test_a_decided_cleanup_is_never_settled_back_to_active() -> None:
         harness.service.revoke(MEMBER, connection_id)
     harness.connections.get = get  # type: ignore[method-assign]
 
-    still = get(organization_id="org-member", connection_id=connection_id)
-    assert still is not None and still.status is ConnectionStatus.ACTIVE
-    assert _step(harness, connection_id) is EnrollmentStep.CLEANUP_PENDING
-    assert harness.service.expire("org-member") == 1
-    gone = get(organization_id="org-member", connection_id=connection_id)
-    assert gone is not None and gone.status is ConnectionStatus.REVOKED
+    assert _step(harness, connection_id) is EnrollmentStep.ACTIVE
+    assert harness.service.expire("org-member") == 0
+    harness.service.revoke(MEMBER, connection_id)
     assert harness.envelope_count() == 0
+    assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
 
 
 def test_an_activation_that_lost_its_connection_is_owed_cleanup_not_filed() -> None:
@@ -950,6 +948,123 @@ def test_an_identical_overlapping_activation_is_not_a_supported_replay() -> None
     assert tuple(r.external_id for r in current.resources) == (ACCOUNT_A,)
 
 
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
 def test_a_stale_destroy_never_touches_an_active_or_activating_enrollment() -> None:
     harness = Harness()
     connection_id = harness.enrolled()
````
