---
sow: native-zeoconnect-profile
n: 1
schema_rev: 17
project: zeocore
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: '`uv run pytest tests/test_integrations/hosted -q` → Fake, local, hosted,
  pairing, lifecycle, artifact, and governed no-fallback behavioral tests pass without
  live credentials.; `make verify` → The complete Zeocore repository gate exits 0.;
  One Drive-read business function executes unchanged under fake, local, and hosted
  composition, with only the composition root changing.; Importing Zeocore and resolving
  the default or local profile triggers a network canary zero times.; Missing hosted
  pairing returns an expiring ConnectionRequired object containing only the logical
  service, operations, connect URL, user code, and expiry; it does not raise an environment-variable
  instruction.; The hosted test completes pairing, rotates a device session through
  the secure-store boundary, resumes the original read once, verifies the artifact
  digest, and returns REVOKED after simulated server revocation.; A mutation test
  proves governed mode cannot instantiate or call HostedConnectionClient, load a device
  session, or fall back to hosted after refusal or unavailability.; Existing hosted-profile
  tests and public build_services callers remain green without source changes.; Credential
  canaries are absent from repr, str, model dumps, JSON, logs, normalized errors,
  receipts, and artifacts for every new public contract.; The concrete transport rejects
  origin changes, redirects, credential-bearing response fields, conflicting idempotency,
  oversized bodies, invalid digests, unsupported protocol versions, and unsafe retry
  attempts.; A separately versioned Sovereign Agent resource change passes its repository
  validation.; A later live acceptance receipt, explicitly dependent on ZEOconnect
  availability, proves pair, selected-file read, digest verification, revoke, and
  next-read refusal without exposing provider or device credentials.'
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: profrodai/zeocore
requested_by: intake:2026-09-06-zeocore-native-zeoconnect-managed-execution-profile
---

# SOW-01: Native consent-bound ZEOconnect execution profile

_Promoted from intake `intake/2026-09-06-zeocore-native-zeoconnect-managed-execution-profile.md` (grounded proposal)._

## Problem

Applications cannot declare a logical capability once and receive the same typed service under fake, local, hosted, or governed placement. Hosted use exposes server binding internals, lacks a production transport and device-session lifecycle, and turns missing connection state into configuration exceptions.

## Desired invariant

Every Zeocore application is ZEOconnect-ready by construction, while no import, default resolution, or operation contacts ZEOconnect without an explicit profile choice or a previously approved pairing; governed mode never degrades to direct hosted authority.

## Approach

- Add frozen ServiceRequirement and closed ExecutionProfile values fake, local, hosted, and governed. Keep auto, if provided, as a separate resolution policy rather than an authority profile.
- Add a ServiceResolver that returns either resolved typed services or a closed structured lifecycle disposition: READY, CONNECTION_REQUIRED, RESOURCE_SELECTION_REQUIRED, APPROVAL_REQUIRED, REPAIR_REQUIRED, REVOKED, UNAVAILABLE, or AMBIGUOUS.
- Preserve build_services and its existing local/hosted behavior as a compatibility wrapper. Preserve current hosted wire operation IDs and map the first logical requirement google.drive/files.read@1 internally.
- Implement the first vertical capability only: selected Google Drive file read through one unchanged business function under deterministic fake, local, and hosted placements.
- Add a native ZEOconnect transport with fixed production origin, explicit development override, protocol negotiation, redirect refusal, bounded timeouts, canonical requests, sanitized errors, and retries only where the operation contract proves transport retry safe. Promote the already-established httpx dependency into the base install only as part of the authorized implementation.
- Add device pairing and rotating session contracts. Persist the ZEOconnect refresh credential through an injected secure session store, with the macOS adapter backed by the existing Keychain boundary; never accept it from .env, application payloads, prompts, or provider SecretRef APIs.
- Require a distinct GovernedExecutionPort for governed placement. Add adversarial tests proving it cannot resolve through HostedConnectionClient or access a device session.
- Freeze the pairing, refresh, operation, artifact, revocation, and protocol-version HTTP shapes jointly with ZEOconnect before implementing the concrete transport. Server OAuth, custody, tenancy, provider dispatch, and browser UI remain private ZEOconnect responsibilities.
- Publish a developer guide showing explicit fake, local, and hosted selection, structured connection handling, headless pairing, consent boundaries, and zero import-time networking.
- Update the connection-bearing Sovereign Agent Drive example in a separate repository change so its business function is byte-identical across fake, local, and hosted composition.

## Files expected to change

- `src/zeo_core/integrations/hosted/client.py`
- `src/zeo_core/integrations/hosted/services.py`
- `src/zeo_core/integrations/hosted/__init__.py`
- `src/zeo_core/integrations/hosted/resolution.py`
- `src/zeo_core/integrations/hosted/pairing.py`
- `tests/test_integrations/hosted/test_hosted_profile.py`
- `tests/test_integrations/hosted/test_service_resolution.py`
- `tests/test_integrations/hosted/test_pairing.py`
- `docs/guides/zeoconnect-hosted-profile.md`
- `pyproject.toml`

## Non-goals

- Implement provider OAuth, Supabase custody, ZEOconnect tenancy, browser UI, or connector dispatch in Zeocore.
- Implement ZEO Go policy, mandates, approvals, budgets, or organizational receipt disposition.
- Rename existing hosted wire operation IDs or remove build_services in this slice.
- Create a generic arbitrary-URL HTTP client, separate ZEOconnect SDK, connector marketplace, telemetry, automatic account creation, or local-credential upload.
- Add import-time, default-profile, or silent fallback networking.
- Claim live hosted acceptance before the private ZEOconnect endpoints and revocation behavior exist.

## Grounded observations

- The public hosted operation request currently requires application callers to provide connection_id and connector_revision as well as the operation ID. (`intake/2026-09-06-zeocore-native-zeoconnect-managed-execution-profile.md:30-31`)
- The hosted package publishes only a transport protocol; HostedConnectionClient delegates invocation and verifies bounded artifact size and SHA-256 digest. (`intake/2026-09-06-zeocore-native-zeoconnect-managed-execution-profile.md:30-31`)
- HostedServiceBinding exposes connection and connector-revision identifiers, while ConnectionServices is hard-coded to Drive, Docs, and Bluesky protocols. (`intake/2026-09-06-zeocore-native-zeoconnect-managed-execution-profile.md:32-32`)
- build_services defaults to local, recognizes only local and hosted, and raises configuration errors when hosted client or bindings are absent. (`intake/2026-09-06-zeocore-native-zeoconnect-managed-execution-profile.md:32-32`)
- Hosted service proxies collapse every non-confirmed operation disposition into a generic IntegrationResult error. (`intake/2026-09-06-zeocore-native-zeoconnect-managed-execution-profile.md:33-33`)
- Current conformance tests prove local-versus-hosted protocol shape and configuration refusal, but not fake, governed, pairing, resumption, or revocation behavior. (`intake/2026-09-06-zeocore-native-zeoconnect-managed-execution-profile.md:34-34`)
- httpx is already an accepted optional dependency but is not installed by the normal package, so a native hosted transport requires an explicit packaging decision. (`intake/2026-09-06-zeocore-native-zeoconnect-managed-execution-profile.md:35-35`)
- The existing hosted response contract already rejects credential-shaped fields and bounds inline and artifact results; this security boundary should be retained. (`intake/2026-09-06-zeocore-native-zeoconnect-managed-execution-profile.md:36-36`)

## Interpretations

- Zeocore 0.9.0 contains useful hosted primitives but not a native managed profile: every application must still compose ZEOconnect-specific transport and binding details.
- The smallest compatible design adds requirement resolution and lifecycle state above the existing client and proxies; it does not rename the established wire operations or remove build_services.
- The proposed logical identity google.drive/files.read@1 must initially map to the existing wire operation google.drive.file.download rather than silently redefining the server contract.
- Automatic resolution is policy, not a fifth authority profile. It must be deterministic from already-present configuration and must perform no import-time or discovery networking.
- Governed placement requires an explicitly supplied governed execution port and must fail closed; it can never reuse or fall back to a paired-device hosted credential.
- A live hosted proof depends on ZEOconnect freezing and implementing its pairing and selected-file operation endpoints; Zeocore can first prove its public contract against an independent fake without claiming the downstream service exists.

## Done when

- command: `uv run pytest tests/test_integrations/hosted -q` expect Fake, local, hosted, pairing, lifecycle, artifact, and governed no-fallback behavioral tests pass without live credentials.
- command: `make verify` expect The complete Zeocore repository gate exits 0.
- inspection: One Drive-read business function executes unchanged under fake, local, and hosted composition, with only the composition root changing.
- inspection: Importing Zeocore and resolving the default or local profile triggers a network canary zero times.
- inspection: Missing hosted pairing returns an expiring ConnectionRequired object containing only the logical service, operations, connect URL, user code, and expiry; it does not raise an environment-variable instruction.
- inspection: The hosted test completes pairing, rotates a device session through the secure-store boundary, resumes the original read once, verifies the artifact digest, and returns REVOKED after simulated server revocation.
- inspection: A mutation test proves governed mode cannot instantiate or call HostedConnectionClient, load a device session, or fall back to hosted after refusal or unavailability.
- inspection: Existing hosted-profile tests and public build_services callers remain green without source changes.
- inspection: Credential canaries are absent from repr, str, model dumps, JSON, logs, normalized errors, receipts, and artifacts for every new public contract.
- inspection: The concrete transport rejects origin changes, redirects, credential-bearing response fields, conflicting idempotency, oversized bodies, invalid digests, unsupported protocol versions, and unsafe retry attempts.
- inspection: A separately versioned Sovereign Agent resource change passes its repository validation.
- inspection: A later live acceptance receipt, explicitly dependent on ZEOconnect availability, proves pair, selected-file read, digest verification, revoke, and next-read refusal without exposing provider or device credentials.
