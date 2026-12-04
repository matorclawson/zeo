# Static Broker/Core compatibility inputs

sow: zeoconnect-tools-SOW-02

This is data for the existing zeoconnect-owned compatibility slice, not another implementation or independent source approval. Source inspection only; no installs/imports/tests/provider calls. Broker pin `bb0675ac980470787f1e86007e316e31a2beab5a`; aggregate pin `3de3e0b255c541afa3f5cebe7054d007fe750666`. Eight named call sites and pyproject were inspected, not every dynamic import in the repository. Raw pinned paths/symbols/hashes: [import-map.json](import-map.json).

Google is now present in aggregate main (the old design's unmerged-Google state is historical). At this pin the concrete root/google/docs/youtube exports are source-present. Bluesky has **no aggregate module** at the examined main tree; it must not be blindly redirected to a guessed aggregate path. Choose the exact compatible Core version that retains its implementation, or receive a separately ready owner migration. Core contract/connection/hosted surfaces remain Core-owned and need full-suite compatibility proof; importing a provider does not prove these.

| Broker site | Current Core module | Imported symbols | Candidate / retained responsibility |
|---|---|---|---|
| `app/broker/member.py:18` | `zeo_core.connections` | `EffectDispatcher`, `EffectOrchestrator`, `EffectReconciler`, `ExactAuthorizationVerifier`, `ObservationDispatcher`, `ObservationOrchestrator`, `validate_operation_request` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/broker/member.py:27` | `zeo_core.contracts.common.enums` | `EffectKind` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/broker/member.py:28` | `zeo_core.contracts.connections` | `AuthorizationId`, `AuthorizationRefusalReason`, `BrokerExecutionStore`, `Connection`, `ConnectionId`, `ConnectorRevision`, `ConnectorRevisionId`, `EffectAuthorization`, `Execution`, `ExecutionId`, `ExecutionReceipt`, `ExecutionState`, `IdempotencyKey`, `NormalizedError`, `ObservationId`, `ObservationReceipt`, `ObservationRecord`, `ObservationState`, `ObservationStore`, `OperationId`, `OrganizationId` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/broker/member.py:51` | `zeo_core.contracts.connections` | `ConnectionStatus` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/broker/member.py:54` | `zeo_core.contracts.connections.enums` | `NormalizedErrorCode` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/broker/member.py:55` | `zeo_core.integrations.hosted` | `HostedArtifactDescriptor`, `HostedOperationRequest`, `HostedOperationResponse`, `HostedOperationStatus` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/api/application.py:27` | `zeo_core.integrations.hosted` | `ExecutionProfile`, `HostedOperationRequest`, `HostedOperationResponse`, `HostedOperationStatus`, `ServiceRequirement` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/api/application.py:34` | `zeo_core.integrations.hosted.setup` | `AvailabilitySnapshot` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/connections/availability.py:5` | `zeo_core.integrations.hosted` | `ExecutionProfile`, `OpaqueConnectionHandle`, `ServiceRequirement` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/connections/availability.py:10` | `zeo_core.integrations.hosted.setup` | `AvailabilityDimension`, `AvailabilityFact`, `AvailabilitySnapshot`, `BlockerCode` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/broker/execution_store.py:15` | `zeo_core.connections` | `ConnectionStoreError` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/broker/execution_store.py:16` | `zeo_core.contracts.connections` | `ConfirmationEvidence`, `ConfirmationEvidenceRef`, `Connection`, `ConnectionId`, `ConnectorRevision`, `ConnectorRevisionId`, `Execution`, `ExecutionId`, `ExecutionReceipt`, `ExecutionState`, `IdempotencyKey`, `ObservationId`, `ObservationReceipt`, `ObservationRecord`, `ObservationState`, `OperationId`, `OrganizationId`, `is_allowed_transition` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/connectors/gmail.py:15` | `zeo_core.connections` | `ObservationDispatchRequest`, `ObservationDispatchResult`, `ObservationDisposition` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/connectors/gmail.py:20` | `zeo_core.integrations.google` | `GoogleApiClientFactory` | `zeo_integrations.google` — source exists |
| `app/connectors/google_workspace.py:11` | `zeo_core.connections` | `ObservationDispatchRequest`, `ObservationDispatchResult`, `ObservationDisposition` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/connectors/google_workspace.py:16` | `zeo_core.integrations.google` | `DiscoveryGoogleApiClientFactory`, `GoogleApiClientFactory` | `zeo_integrations.google` — source exists |
| `app/connectors/google_workspace.py:20` | `zeo_core.integrations.google.docs` | `GoogleDocsService` | `zeo_integrations.google.docs` — source exists |
| `app/connectors/bluesky.py:14` | `zeo_core.connections` | `DispatchDisposition`, `EffectDispatchRequest`, `EffectDispatchResult`, `ReconciliationDisposition`, `ReconciliationResult` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/connectors/bluesky.py:21` | `zeo_core.integrations.social.bluesky.client` | `BlueskyClient` | `zeo_integrations.bluesky.client` — **absent at aggregate pin** |
| `app/connectors/youtube.py:45` | `zeo_core.connections` | `DispatchDisposition`, `EffectDispatcher`, `EffectDispatchRequest`, `EffectDispatchResult`, `EffectReconciler`, `ObservationDispatcher`, `ObservationDispatchRequest`, `ObservationDispatchResult`, `ObservationDisposition`, `ReconciliationDisposition`, `ReconciliationResult` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/connectors/youtube.py:58` | `zeo_core.contracts` | `EffectKind` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/connectors/youtube.py:59` | `zeo_core.contracts.connections` | `BusinessOperation`, `ConnectorId`, `ConnectorRevision`, `ConnectorRevisionId`, `IdempotencyMode`, `NormalizedError`, `NormalizedErrorCode`, `OperationId`, `RiskClass` | Core-owned contract/hosted surface; no aggregate replacement proposed |
| `app/connectors/youtube.py:78` | `zeo_core.integrations.google.youtube` | `GoogleYouTubeService` | `zeo_integrations.google.youtube` — source exists |
| `app/connectors/youtube.py:400` | `zeo_core.integrations.google.youtube` | `GoogleYouTubeService` | `zeo_integrations.google.youtube` — source exists |
| `app/connectors/youtube.py:420` | `zeo_core.integrations.google.youtube` | `VideoMetadata`, `VideoStatus` | `zeo_integrations.google.youtube` — source exists |
| `app/connectors/youtube.py:458` | `zeo_core.integrations.google.youtube` | `VideoSessionRequest` | `zeo_integrations.google.youtube` — source exists |
| `app/connectors/youtube.py:477` | `zeo_core.integrations.google.youtube` | `ThumbnailSessionRequest` | `zeo_integrations.google.youtube` — source exists |
| `app/connectors/youtube.py:491` | `zeo_core.integrations.google.youtube` | `CaptionSessionRequest` | `zeo_integrations.google.youtube` — source exists |

## Acceptance input for the bound work order

Record exact resolved distribution/wheel/version/hash and concrete module origins for the Google factory/Docs/YouTube models and services, BlueskyClient, and Core hosted/connection contracts above. Prove type identity across these boundaries and existing injected credential behavior without ambient discovery. An AST entry/path presence is not an installed wheel receipt or an API/nominal-type compatibility result. Google export files were statically read; no package code ran.

Continue the accepted D1-D5 map: per-use direct clients/finally ownership; terminal provider401 and no internal401/429/5xx retries; finite route ValueError zero-effect refusal; Kit exactly-one and blank HubSpot credential refusal; RECORD namespace ownership. Full receiving qualification remains zeoconnect-owned on ENG-UK. Core compatibility PR merges before re-cut242 opens; do not stack or duplicate the maintainer writer.

## Actual remaining publication path

At this cycle public `https://pypi.org/pypi/zeo-integrations/json` returned404. Publisher [PR16](https://github.com/zeroemployeeorg/zeointegrations/pull/16) is OPEN at `df1790a7526e7938bed6c2efb9b2d1a2649b362d`; smoke and council/approve succeed in the read metadata. Its body reports actual main-only environment policy verified23:13Z; no publisher enrollment/upload/publication is claimed. Formal GitHub reviews/comments arrays are empty, which does not invalidate external council signing or identify the actual merge blocker. Do not infer a failing source implementation or retry publication.

The Architect's sole start prerequisite remains **actual aggregate publication to PyPI**. Package source and publisher qualification are intermediate evidence. Owner must supply the exact remaining normal-lane integration/enrollment action if publication cannot advance; Tools can contribute finite source/acceptance evidence, not repo administration, signing or alternate publication. No new dependency, production change, credentials or administrative policy change was performed.
