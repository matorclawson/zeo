---
sow: native-zeoconnect-profile
n: 2
schema_rev: 17
project: zeocore
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: uv run pytest tests/test_integrations/hosted -q && make verify -> both
  exit 0 with zero-network resolution, secure-session refusal, fake/local/hosted parity,
  and governed no-fallback proved
restaufwand: 4
sow_repo: zeroemployeeorg/org
work_repo: profrodai/zeocore
requested_by: native-zeoconnect-profile#1
abweichung: SCOPE-CHANGED
supersedes: 1
---

# SOW-02: Corrected state machines and Slice A implementation

## Provenance correction

Decision `msg_7f791d2d-f447-4ee6-a3cd-e4f69987fa3e` names SOW-01 at org commit `73e0c34c`, but that commit predates the SOW. SOW-01 was filed at `6b4cd923` and merged by org PR #531 at `3f213d66`. The decision nevertheless quotes and corrects SOW-01's unique contents, so it is accepted as the causation for this amendment but not represented as an exact-byte review of the impossible older binding.

## Corrections to SOW-01

### Separate state machines

Service resolution is closed over:

`READY | CONNECTION_REQUIRED | CONNECTION_SELECTION_REQUIRED | RESOURCE_SELECTION_REQUIRED | REPAIR_REQUIRED | REVOKED | UNAVAILABLE`

Operation disposition remains:

`CONFIRMED | APPROVAL_REQUIRED | REFUSED | FAILED_SAFE | AMBIGUOUS`

`AMBIGUOUS` and `APPROVAL_REQUIRED` never appear as resolver states.

### One operation identity

`ServiceRequirement` uses the existing public operation identity `google.drive.file.download`. There is no `@1` alias or second translation vocabulary. Protocol version and immutable connector revision version the execution. ZEOconnect resolves connector revision privately and returns it only in a sanitized receipt where the server contract permits it.

### Resolution is inert; pairing is explicit

Local resolution may return `ConnectionRequired(service="google.drive", operations=("google.drive.file.download",))`. It creates no code, expiry, or URL and performs zero network calls. Only `runtime.connections.begin_pairing(requirement)` contacts ZEOconnect and returns a `PairingChallenge` with verification URL, user code, expiry, and polling interval.

### Connection selection

Zero eligible connections yields `CONNECTION_REQUIRED`. Multiple eligible connections without a selected/default opaque handle yields `CONNECTION_SELECTION_REQUIRED`. A selected connection is represented by a sanitized opaque handle. Zeocore never sends organization ID, connector revision, credential reference, Supabase identity, or provider token.

### Supabase boundary

The hosted client calls only the ZEOconnect Member API. It cannot accept a Supabase project URL, anon key, service key, database URL, Vault reference, or database-role configuration. Zeocore's independent public Supabase integration is unrelated.

### Secure sessions

macOS uses Keychain-backed device-session storage; tests use a deterministic in-memory fake. Headless production requires an explicitly installed secure-store adapter. Unsupported environments return `SECURE_STORE_REQUIRED` and never fall back to plaintext files, `.env`, application configuration, browser storage, notebooks, or credential JSON.

### Resumption and governed authority

Only the unchanged first Drive observation may resume once after pairing. No effect automatically resumes. Pairing is not effect approval, edited arguments invalidate approval, transport retry preserves the original idempotency key, conflicts are never escaped with a new key, and `AMBIGUOUS` terminates automatic dispatch.

This slice adds only the `GovernedExecutionPort`, explicit composition, fail-closed resolution, and adversarial no-fallback proofs. It does not implement ZEO Go policy or receipts.

## Joint wire contract frozen against ZEOconnect `fc82b60c`

Existing routes are preserved rather than renamed speculatively:

1. `POST /v1/device/authorizations` begins pairing.
2. `POST /v1/device/token` polls/consumes an approved pairing.
3. `POST /v1/device/token/refresh` rotates the session.
4. `GET /v1/connections` lists sanitized eligible connections.
5. `POST /v1/operations/{operation_id}:invoke` invokes the exact named operation.
6. `GET /v1/artifacts/{artifact_id}` fetches bounded bytes.
7. `POST /v1/device/revoke` revokes the current device.

Slice A freezes typed request/response models, a protocol-version header, authentication state, body bounds, timeouts, redirect refusal, replay/idempotency rules, safe error codes, tenant derivation, and redaction. It preserves ZEOconnect's route names while requiring the later server slice to remove caller-supplied `connector_revision` from invocation and derive it from the authenticated connection.

## Slice A work order

1. Add service requirement, profile, resolution, connection summary/selection, pairing, device session, and governed-port contracts.
2. Add local-only resolver semantics and deterministic fake Drive conformance.
3. Add the concrete fixed-origin HTTP transport and protocol-version enforcement using base-installed `httpx`.
4. Add explicit pairing/poll/refresh/revoke lifecycle and secure-session storage, including macOS Keychain.
5. Preserve `build_services(local|hosted)` as a compatibility surface while adding the new resolver/composition API.
6. Add adversarial tests for zero-network resolution, secure-store refusal, origin/redirect/body/version rejection, secret disclosure, idempotency preservation, read-only single resume, and governed no-fallback.
7. Publish the developer and wire-contract documentation.

## Cross-repository boundary

This SOW changes only `profrodai/zeocore`. It may pass against a fake ZEOconnect server and merge without claiming the private service is live. The corresponding ZEOconnect endpoint correction, Sovereign Agent resource composition, and live pair/select/read/verify/revoke/refuse receipt remain later, independently reviewed slices.

## Done when

- `uv run pytest tests/test_integrations/hosted -q` passes the corrected state-machine, transport, pairing, secure-store, fake/local/hosted, and governed-isolation proofs.
- `make verify` exits 0.
- Existing `build_services` callers remain source-compatible.
- The Zeocore PR states explicitly that live ZEOconnect acceptance is not claimed.

## Resume pointer

Start with the contract types and the fake/local zero-network resolver. Freeze each HTTP model against the seven routes above before adding the concrete transport. Do not touch private ZEOconnect code in this slice.
