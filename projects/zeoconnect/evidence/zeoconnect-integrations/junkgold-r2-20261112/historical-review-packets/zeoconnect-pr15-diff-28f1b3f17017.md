# PR 15 — diff only

`rodriveracom/zeoconnect` PR 15 · head `28f1b3f17017605b3e75495d4fe28327ae510be4` · base `main` `e26034e41d71611680210b2a512424a9e42016c2` · `make verify`: deploy release v2 instrument self-test passed · **no SQL here has run on PostgreSQL.** Independent of PR 14.

Work-order step 2. Look here:

1. The migration, section 4 — `device_pairings` has no tenant column, so its policy is "holder of a code digest", `FOR ALL`. Is that acceptable for the approval UPDATE?
2. The migration, section 3 — tenant-less lookups are `SELECT`-only, keyed on a transaction-local digest, with `is not null`.
3. The migration, section 1 — login roles by inherited membership, no `SET ROLE` (transaction pooling). Relies on the PostgreSQL 16+ per-grant inherit default.
4. `app/runtime_identity.py` — the probe and what it cannot see (two sentinel tables; no `PUBLIC`/column grants); five-minute trust; it also blocks `/healthz`.
5. Consequence: a deployment made by the current deploy script will answer 503 until the login roles are enabled.
6. The repository edits are mechanical (`tenant(...)` instead of `engine.begin()/connect()`); the two that change behaviour are `replace_grant` and OAuth `finish`.

## Diff `e26034e41d71..28f1b3f17017`

```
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
```

````diff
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
