# PR 14 — R14-1 correction, diff since the head you reviewed

`rodriveracom/zeoconnect` PR 14 · head `d85cb0afe076c54120a509a7cd25ab8e05e9f6e7` · diff base: reviewed head `8eef8a20e75c1a0723e8d801c08ee80d7eae5c92` · `make verify`: deploy release v2 instrument self-test passed · not run on PostgreSQL.

R14-1 accepted. Your reproducer was transplanted (annotations only) into the actual checkout, failed there with your message, and now passes.

Look here:

1. `activate()` — the compare-and-set result is kept; if it did not land, the call refuses, whatever the connection's status. Settling still runs first, so crash recovery is unchanged.
2. **No same-request replay is supported**, so nothing is compared with the winner: an identical overlapping selection is also refused (tested separately), and the caller re-reads.
3. On revoke: `revoke()` returns only after `_teardown()` ran to its end; if it stops after storing `cleanup_pending` it raises. It never acknowledges a revocation on the marker alone. No code change.

## Diff `8eef8a20e75c..d85cb0afe076`

```
 CHANGELOG.md                         |  6 ++++
 app/connectors/revolut_enrollment.py | 12 ++++++--
 tests/test_revolut_enrollment.py     | 57 ++++++++++++++++++++++++++++++++++++
 3 files changed, 73 insertions(+), 2 deletions(-)
```

````diff
diff --git a/CHANGELOG.md b/CHANGELOG.md
index 80ff127..149c3d2 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -49,6 +49,12 @@ or authorize the admission of customer credentials.
   cleanup is never settled back to active. **Not claimed:** cleanup is
   automatic. Nothing schedules `expire`; it runs only when something calls it,
   per tenant, and no caller exists yet.
+- **R14-1, a lost activation is a refusal.** `activate` ignored whether its own
+  connection compare-and-set landed and reported success whenever the
+  connection was active, so a slow activation whose claim had been settled
+  back could acknowledge a selection of accounts that another activation had
+  replaced. A lost compare-and-set now refuses; no replay of an identical
+  request is supported, and the caller re-reads the state.
 - The member's own `revoke` stays unconditional and still wins over activation.
 
 ### Revolut Business read path: assisted enrollment service
diff --git a/app/connectors/revolut_enrollment.py b/app/connectors/revolut_enrollment.py
index 8d48d2e..c21d2e4 100644
--- a/app/connectors/revolut_enrollment.py
+++ b/app/connectors/revolut_enrollment.py
@@ -394,14 +394,22 @@ class RevolutEnrollmentService:
                 "updated_at": now,
             }
         )
-        # Conditional on PENDING: a revocation that landed meanwhile wins.
-        self._connections.replace_if_status(
+        # Conditional on PENDING: a revocation, an expiry, or ANOTHER activation
+        # that landed meanwhile wins.
+        won = self._connections.replace_if_status(
             activated, expected=ConnectionStatus.PENDING
         )
         # Whatever happened, the connection's status is the truth; the
         # enrollment is brought in line with it. A crash between the two
         # writes is repaired the same way on the next resume or expiry.
         settled = self._settle(self._owned(principal, connection_id))
+        if not won:
+            # This call activated nothing. The connection may well be ACTIVE,
+            # by another invocation with another account selection (a settle
+            # can hand a slow activation's claim back): that is its success,
+            # not this one's. No replay of an identical request is supported,
+            # so there is nothing to compare; the caller re-reads the state.
+            raise EnrollmentError(_UNAVAILABLE)
         if settled.status is not EnrollmentStep.ACTIVE:
             raise EnrollmentError(_UNAVAILABLE)
         return _view(settled)
diff --git a/tests/test_revolut_enrollment.py b/tests/test_revolut_enrollment.py
index 0be25d1..b1ef64c 100644
--- a/tests/test_revolut_enrollment.py
+++ b/tests/test_revolut_enrollment.py
@@ -35,6 +35,7 @@ from app.connectors.revolut_enrollment import (
     TRANSACTIONS_READ_PAGE,
     EnrollmentPrincipal,
     EnrollmentStep,
+    EnrollmentView,
     RevolutEnrollmentService,
     revolut_enrollments,
 )
@@ -893,6 +894,62 @@ def test_an_activation_that_lost_its_connection_is_owed_cleanup_not_filed() -> N
     assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
 
 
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
 def test_a_stale_destroy_never_touches_an_active_or_activating_enrollment() -> None:
     harness = Harness()
     connection_id = harness.enrolled()
````
