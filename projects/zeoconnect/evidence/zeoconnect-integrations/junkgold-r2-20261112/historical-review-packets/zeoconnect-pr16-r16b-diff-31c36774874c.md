# PR 16 — R16-5..R16-8, diff since the head you reviewed

head `31c36774874c242821a7e86beef1580a565ad8e5` · base `de14dd58` (**your reviewed head**) · `make verify`: deploy release v2 instrument self-test passed · nothing has run on PostgreSQL.

1. **R16-6 (your blocker)** — `drop constraint revolut_enrollments_status_check;` by name. Your reasoning is in the migration comment, and a test asserts the statements contain no `if exists`. I took the simpler option, as you suggested: receipts exist to catch its failure.
2. **R16-5 — your test is in, and your prediction was right.** It passes with or without the `reopen` teardown, and the reason is worth stating: **custody itself closes that window.** A finished sweep leaves a revocation tombstone, so `install`'s state write fails and it discards the envelope it just put; nothing survives for the callback to clean up. `reopen` remains the guard for the narrower ordering where the sweep runs *after* the tokens are recorded — that test does fail without it, which I verified. The misleading comment you flagged is deleted.
3. **R16-7** — `scoped()` snapshots once with `MappingProxyType`, checks the snapshot, hands observers that read-only view, iterates a copy of the observer list. The recording test now records per call, so `create_pairing`'s assertion is isolated as you asked.
4. **R16-8** — `make_url(...).get_driver_name() == "psycopg"`. `create_engine` keeps `connect_args` where nothing public reports it, so the option choice moved into `engine_options()`, and a test asserts it for production **and** for a non-production pooled URL, plus that a `sqlite:///psycopg.db` URL gets nothing.
5. **Nit** — the stale comment in `deploy_release_v2.py` is deleted.
6. Your trigger and `consume_pairing` observations are noted for the first venue run, with `expire()`'s `exists()`.

## Diff `de14dd58009d..31c36774874c`

```
 CHANGELOG.md                                       | 12 +++++
 app/database.py                                    | 24 +++++++---
 app/tenancy.py                                     | 12 +++--
 scripts/deploy_release_v2.py                       |  4 --
 .../20260921200000_revolut_enrollment_binding.sql  |  8 ++--
 tests/test_revolut_enrollment.py                   | 52 +++++++++++++++++++++-
 tests/test_runtime_identity.py                     | 47 +++++++++++++++++--
 7 files changed, 138 insertions(+), 21 deletions(-)
```

````diff
diff --git a/CHANGELOG.md b/CHANGELOG.md
index 99a83a8..721f6c9 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -139,6 +139,18 @@ newsletter policies were `using (true)`.
   checks its own final write: if the enrollment was taken, the cleanup is owed
   again, **even over `abandoned`**, because it may already have finished
   before the tokens were stored. Both windows are tested.
+- **R16-6, the binding migration fails loudly.** `drop constraint if exists`
+  would silently do nothing if the constraint name were guessed wrong, leaving
+  the old CHECK in force beside the new one — still rejecting `activating` and
+  `cleanup_pending` — while the migration reported success and earned a
+  receipt. It drops by name, so a wrong name is an error at the venue run.
+- **R16-7, observers cannot change what is bound.** `scoped()` snapshots the
+  settings once, checks the snapshot, hands observers a read-only view of it
+  and binds it, iterating over a copy of the observer list.
+- **R16-8, the psycopg option is chosen by the parsed driver**, not by a
+  substring of the URL, and `engine_options()` now reports what the engine is
+  built with so a test can assert that production and a non-production pooled
+  URL both disable server-side prepared statements.
 - **R16-2, a receipt certifies bytes.** A receipt now records the sha256 of the
   migration it certifies and is parsed as `label: value` lines rather than by
   substring, so a migration edited after its receipt is refused again. The
diff --git a/app/database.py b/app/database.py
index a72fd09..304e546 100644
--- a/app/database.py
+++ b/app/database.py
@@ -3,17 +3,25 @@
 from __future__ import annotations
 
 from sqlalchemy import Engine, create_engine
+from sqlalchemy.engine import URL, make_url
 from sqlalchemy.pool import NullPool
 
 from app.config import Environment, RuntimeProfile, Settings
 
 
-def _is_psycopg(url: object) -> bool:
-    return "psycopg" in str(url)
+def _is_psycopg(url: str | URL) -> bool:
+    """The parsed driver, not a substring: a host or database may be named
+    anything, and only the driver decides whether the option exists."""
 
+    return make_url(url).get_driver_name() == "psycopg"
 
-def create_database_engine(settings: Settings) -> Engine:
-    """Use no process-local pool in Vercel; Supavisor owns runtime pooling."""
+
+def engine_options(settings: Settings) -> dict[str, object]:
+    """The options the engine is built with, so a test can assert on them.
+
+    ``create_engine`` keeps ``connect_args`` where nothing public reports it,
+    and the pooler options are the point of this module.
+    """
 
     options: dict[str, object] = {"pool_pre_ping": True}
     if _is_psycopg(settings.database_url):
@@ -25,7 +33,13 @@ def create_database_engine(settings: Settings) -> Engine:
     if settings.environment is Environment.PRODUCTION:
         settings.assert_production_ready()
         options["poolclass"] = NullPool
-    return create_engine(settings.database_url, **options)
+    return options
+
+
+def create_database_engine(settings: Settings) -> Engine:
+    """Use no process-local pool in Vercel; Supavisor owns runtime pooling."""
+
+    return create_engine(settings.database_url, **engine_options(settings))
 
 
 def create_broker_database_engine(settings: Settings) -> Engine:
diff --git a/app/tenancy.py b/app/tenancy.py
index d1d0298..f92d731 100644
--- a/app/tenancy.py
+++ b/app/tenancy.py
@@ -17,6 +17,7 @@ from __future__ import annotations
 
 from collections.abc import Callable, Iterator, Mapping
 from contextlib import AbstractContextManager, contextmanager
+from types import MappingProxyType
 
 from sqlalchemy import Engine, text
 from sqlalchemy.engine import Connection
@@ -102,12 +103,15 @@ def observed(record: Callable[[Mapping[str, str]], None]) -> Iterator[None]:
 def scoped(engine: Engine, settings: Mapping[str, str]) -> Iterator[Connection]:
     """Every value must be non-empty; use ``bind`` with ``UNSET`` otherwise."""
 
-    if not all(settings.values()):
+    # Snapshot once: what is checked, what observers see, and what is bound
+    # are then the same values, and no observer can change them afterwards.
+    frozen = MappingProxyType(dict(settings))
+    if not all(frozen.values()):
         raise ValueError("row-security setting is empty")
-    for observer in _observers:
-        observer(settings)
+    for observer in tuple(_observers):
+        observer(frozen)
     with engine.begin() as transaction:
-        bind(transaction, settings)
+        bind(transaction, frozen)
         yield transaction
 
 
diff --git a/scripts/deploy_release_v2.py b/scripts/deploy_release_v2.py
index 923976d..1823a30 100644
--- a/scripts/deploy_release_v2.py
+++ b/scripts/deploy_release_v2.py
@@ -458,10 +458,6 @@ def main() -> None:
     if not token:
         raise ReleaseRefusal("Supabase personal access token is required")
 
-    # The freeze is mechanical, not remembered: no migration reaches a
-    # database until it has run on an authorized non-production PostgreSQL and
-    # the result was recorded. Checked here too, so invoking this script
-    # directly cannot bypass the Makefile target.
     project, database_password = ensure_project(token)
     project_ref = str(project["ref"])
     wait_for_project(token, project_ref)
diff --git a/supabase/migrations/20260921200000_revolut_enrollment_binding.sql b/supabase/migrations/20260921200000_revolut_enrollment_binding.sql
index c3e62ac..5f22867 100644
--- a/supabase/migrations/20260921200000_revolut_enrollment_binding.sql
+++ b/supabase/migrations/20260921200000_revolut_enrollment_binding.sql
@@ -14,10 +14,12 @@ alter table public.revolut_enrollments
 
 -- Independent review R8-2: activation claims the enrollment before it touches
 -- the connection, so expiry and activation contend for one row.
--- The constraint name is PostgreSQL's default for an inline column CHECK on
--- this table and column; it has not been observed, so the drop is tolerant.
+-- Dropped by name, NOT `if exists`: if the name is wrong the drop must fail
+-- loudly at the venue run. `if exists` would leave the old CHECK in force
+-- beside the new one, still rejecting 'activating' and 'cleanup_pending',
+-- while the migration reported success and earned a receipt.
 alter table public.revolut_enrollments
-  drop constraint if exists revolut_enrollments_status_check;
+  drop constraint revolut_enrollments_status_check;
 alter table public.revolut_enrollments
   add constraint revolut_enrollments_status_check check (status in (
     'awaiting_client_id', 'awaiting_consent', 'exchanging',
diff --git a/tests/test_revolut_enrollment.py b/tests/test_revolut_enrollment.py
index ad4dd21..775af37 100644
--- a/tests/test_revolut_enrollment.py
+++ b/tests/test_revolut_enrollment.py
@@ -5,6 +5,7 @@ from __future__ import annotations
 import contextlib
 import hashlib
 import json
+import re
 import uuid
 from collections.abc import Iterator
 from datetime import UTC, datetime, timedelta
@@ -1156,8 +1157,41 @@ def test_an_empty_probe_that_cannot_discard_still_destroys_what_it_stored() -> N
         organization_id="org-member", connection_id=connection_id
     )
     assert connection is not None and connection.status is ConnectionStatus.REVOKED
-    # Without the reopen teardown, the client key the sweep could not reach
-    # while the exchange held it would still be in custody.
+    assert harness.envelope_count() == 0, harness.rows()
+    assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
+
+
+def test_empty_probe_tokens_stored_after_a_finished_cleanup_are_removed() -> None:
+    """R16-5. Reviewer's counterexample: sweep ends inside install, then the
+    probe reaches nothing and the discard is refused.
+
+    It passes with or without the callback's ``reopen`` teardown, and the
+    reviewer asked that the reason be stated: **custody itself closes this
+    window.** The finished sweep leaves a revocation tombstone, so
+    ``install``'s own state write fails and it discards the envelope it had
+    just put. Nothing survives for the callback to clean up. ``reopen``
+    remains the guard for the narrower ordering exercised by
+    ``test_an_empty_probe_that_cannot_discard_still_destroys_what_it_stored``,
+    where the sweep runs after the tokens are already recorded.
+    """
+
+    harness = Harness()
+    connection_id = harness.service.begin(MEMBER).connection_id
+    harness.now = NOW + ENROLLMENT_LIFETIME - timedelta(minutes=1)
+    state = harness.consent(connection_id)
+    harness.accounts = ()
+    install = harness.credentials.install
+
+    def raced(**kwargs: object) -> object:
+        harness.now = NOW + ENROLLMENT_LIFETIME + timedelta(minutes=1)
+        assert harness.service.expire("org-member") == 1
+        assert "abandoned" in harness.rows()
+        return install(**kwargs)  # type: ignore[arg-type]
+
+    harness.credentials.install = raced  # type: ignore[method-assign,assignment]
+    harness.credentials.discard_unactivated = lambda **_: False  # type: ignore[method-assign]
+    with pytest.raises(EnrollmentError, match="start a new one"):
+        harness.service.complete(state=state, code=SecretStr("code"))
     assert harness.envelope_count() == 0, harness.rows()
     assert _step(harness, connection_id) is EnrollmentStep.ABANDONED
 
@@ -1228,6 +1262,20 @@ def test_a_begin_that_cannot_record_itself_leaves_no_key_behind() -> None:
     assert harness.service.begin(MEMBER).step is EnrollmentStep.AWAITING_CLIENT_ID
 
 
+def test_the_binding_migration_fails_loudly_on_a_wrong_constraint_name() -> None:
+    """R16-6. A tolerant drop would leave the old CHECK in force silently."""
+
+    binding = (
+        Path(__file__).resolve().parents[1]
+        / "supabase"
+        / "migrations"
+        / "20260921200000_revolut_enrollment_binding.sql"
+    ).read_text()
+    statements = re.sub(r"--[^\n]*", "", binding).lower()
+    assert "if exists" not in statements
+    assert "drop constraint revolut_enrollments_status_check;" in statements
+
+
 def test_migration_is_broker_only_and_the_callback_lookup_is_select_only() -> None:
     sql = (
         Path(__file__).resolve().parents[1]
diff --git a/tests/test_runtime_identity.py b/tests/test_runtime_identity.py
index 5cd74e5..b80a676 100644
--- a/tests/test_runtime_identity.py
+++ b/tests/test_runtime_identity.py
@@ -206,18 +206,24 @@ def test_every_write_of_a_tenant_carrying_row_binds_that_tenant() -> None:
         status=PairingStatus.PENDING,
         expires_at=datetime(2026, 9, 21, 12, 10, tzinfo=UTC),
     )
-    seen: list[dict[str, str]] = []
-    with observed(lambda settings: seen.append(dict(settings))):
+    # Recorded per call, so each assertion is about the call it names.
+    created: list[dict[str, str]] = []
+    approved: list[dict[str, str]] = []
+    consumed: list[dict[str, str]] = []
+    with observed(lambda settings: created.append(dict(settings))):
         repository.create_pairing(record)
+    with observed(lambda settings: approved.append(dict(settings))):
         repository.approve_pairing(
             user_code_sha256=record.user_code_sha256,
             organization_id="org-member",
             account_id="acct-member",
         )
+    with observed(lambda settings: consumed.append(dict(settings))):
         repository.consume_pairing(
             device_code_sha256=record.device_code_sha256,
             now=datetime(2026, 9, 21, 12, 0, tzinfo=UTC),
         )
+    seen = created + approved + consumed
 
     # Approval writes the tenant; consumption rewrites a row that carries it.
     assert any(USER_CODE_DIGEST in s and s.get(TENANT) == "org-member" for s in seen), (
@@ -227,7 +233,42 @@ def test_every_write_of_a_tenant_carrying_row_binds_that_tenant() -> None:
         DEVICE_CODE_DIGEST in s and s.get(TENANT) == "org-member" for s in seen
     ), seen
     # Creating a pairing carries no tenant yet, and must not invent one.
-    assert {DEVICE_CODE_DIGEST: record.device_code_sha256} in seen
+    assert created == [{DEVICE_CODE_DIGEST: record.device_code_sha256}]
+    # Consumption's write carries the tenant of the row it read.
+    assert any(s.get(TENANT) == "org-member" for s in consumed), consumed
+
+
+def test_prepared_statements_are_disabled_for_every_psycopg_url() -> None:
+    """R16-8. Production had this unconditionally before; it must keep it.
+
+    A transaction pooler hands a server connection to another client between
+    transactions, so a server-side prepared statement does not survive. The
+    option is chosen by the parsed driver, not by the environment.
+    """
+
+    from app.database import engine_options
+
+    pooled = "postgresql+psycopg://u:p@pooler.example:6543/postgres"
+    production = _production()
+    assert str(production.database_url).startswith("postgresql+psycopg")
+    development = Settings.model_validate(
+        {"environment": Environment.DEVELOPMENT, "database_url": pooled}
+    )
+    for settings in (production, development):
+        assert engine_options(settings)["connect_args"] == {
+            "prepare_threshold": None
+        }, settings.environment
+    # Production keeps its own pooling choice as well.
+    assert engine_options(production)["poolclass"] is not None
+
+    # A URL that merely mentions the driver name is not a psycopg URL.
+    named = Settings.model_validate(
+        {
+            "environment": Environment.DEVELOPMENT,
+            "database_url": "sqlite+pysqlite:///psycopg.db",
+        }
+    )
+    assert "connect_args" not in engine_options(named)
 
 
 # -- the identity probe -----------------------------------------------------
````
