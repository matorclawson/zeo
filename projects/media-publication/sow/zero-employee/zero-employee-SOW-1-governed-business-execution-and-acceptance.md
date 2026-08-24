---
sow: zero-employee
n: 1
schema_rev: 17
project: media-publication
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-08-24'
updated: '2026-08-24'
genre: sow
done_when: '`make verify` passes and an end-to-end fixture proves that zeo exports an authorized media-production work order, records its dispatch acknowledgement, rejects an unapproved or duplicate publication receipt, and accepts a receipt containing the required approved render and verified Instagram permalink evidence.'
restaufwand: 6
sow_repo: zeroemployeeorg/media-publication-corpus
work_repo: zeroemployeeorg/zero-employee
requested_by: operator:Rod
---

# SOW-01: Governed business execution and acceptance

## Problem

Zero Employee 0.10 can govern SOWs, describe executor capabilities, validate/import
execution receipts, launch verified Codex review seats, and coordinate relay/session
state. Its current receipt and dispatch surfaces remain strongly shaped by repository
coding work. The media proof needs generic external-action authority, hash-bound
approvals, and domain evidence without placing video editing, OAuth, scheduling, provider
execution, or media prompts inside Zero Employee.

## Desired invariant

Zero Employee expresses what is authorized and what evidence counts. It can hand an
immutable work order to Sovereign Agent and later evaluate the returned receipt. It never
holds OAuth tokens, uploads media, schedules processes, edits video, or declares
conformance merely because the runtime says `completed`.

## Scope

### ZE-1 — Generic governed work-order envelope

Add a versioned `GovernedWorkOrder` schema with:

- work-order, correlation and production IDs;
- seat type and seat-instance identity;
- SOW/ruling authority references;
- `work_kind` and payload schema identifier;
- canonical payload digest and optional artifact reference;
- declared external effects;
- required approvals;
- required evidence predicates;
- requested execution constraints;
- expiry and cancellation semantics.

The payload remains domain-owned. Zero Employee validates its identifier, digest and
authority envelope, not media semantics. Unknown authority/effect fields fail closed.

Required external-effect vocabulary for v1:

```text
external.read
external.write
external.publish
credential.use
filesystem.read
filesystem.write
process.execute
```

`external.publish` must be explicit. It cannot be inferred from `external.write`.

### ZE-2 — Evidence predicate vocabulary

Define data-only acceptance predicates sufficient for the proof:

- artifact role exists;
- artifact count meets exact/minimum value;
- checksum present and algorithm is SHA-256;
- approval exists for a named gate and reviewed digest;
- external action has provider ID;
- external action has verified permalink;
- schedule has exact requested slots;
- execution termination is allowed;
- no unresolved `unknown` child state exists.

Predicates inspect receipts; they do not execute shell commands or call providers.
Provider verification is evidence produced by the runtime/capability and separately
identified as such.

### ZE-3 — Domain-neutral receipt extension

Extend or version the execution receipt to carry:

```yaml
work:
  kind: media-production
  request_digest: ...
authority_refs: [...]
approvals:
  - gate: publication
    reviewed_digest: ...
    decision: granted
artifacts:
  - role: media.instagram.reel
    ref: artifact://...
external_actions:
  - action_id: pub_001
    kind: social.publish
    provider: instagram
    status: verified
    provider_id: ...
    permalink: ...
acceptance_results:
  - predicate_id: instagram-permalink
    passed: true
```

Preserve the existing coding/repository fields and compatibility fixtures. A receipt is
append-only/finalized once. Provider-specific raw payloads remain artifact references, not
arbitrary blobs in the governance corpus.

### ZE-4 — Request export and dispatch acknowledgement

Add commands analogous to:

```bash
zeo execution request build \
  --sow PATH \
  --payload production-request.yaml \
  --out execution-request.json

zeo execution request validate execution-request.json
zeo execution dispatch record execution-request.json dispatch-ack.json
```

The first release may submit through the existing Sovereign Agent connector only if the
adapter remains thin and optional. The stable requirement is JSON export/import; Zero
Employee must remain usable without a running service.

Dispatch acknowledgement records endpoint identity, accepted execution ID, request digest
and timestamp. It does not mark the SOW complete.

### ZE-5 — Receipt evaluation and operator status

Add:

```bash
zeo execution receipt evaluate RECEIPT --request REQUEST --json
zeo execution receipt import RECEIPT --request REQUEST
```

Evaluation produces a separate conformance record. It must reject:

- missing or mismatched request digest;
- publication without an applicable approval;
- approval for an obsolete render/caption/schedule digest;
- provider container creation presented as publication;
- duplicate `publication_id` with conflicting provider IDs;
- missing permalink verification;
- unknown child state;
- secrets matching redaction probes.

The orientation/triage view shows productions awaiting dispatch, approval, external
completion or acceptance without becoming a workflow database.

### ZE-6 — Codex/Claude operator surface

Update scaffolded agent guidance so a coding agent can:

1. turn the natural-language media request into the canonical payload;
2. present materially ambiguous fields before dispatch;
3. never manufacture connection IDs or claim an account is connected;
4. show the durable execution ID and how to inspect it;
5. disconnect safely after accepted dispatch;
6. resume by reading relay/status records;
7. present approvals with artifact previews and the exact reviewed digest.

Do not embed media prompts or a video editor in the core package.

## Schema and compatibility

- New schemas live under `zero_employee.schemas` and emit JSON Schema fixtures.
- Existing `ExecutionReceipt` inputs remain readable through an explicit legacy version.
- New external actions require the new receipt version; they cannot be downgraded.
- Canonical serialization is deterministic and hash-tested.
- Sovereign Agent owns its equivalent request/receipt models but must prove fixture
  equivalence rather than importing Zero Employee internals.

## Tests

1. Valid governed media request fixture round-trips canonically.
2. Missing `external.publish` authority is refused before dispatch.
3. Payload mutation after signing/digesting is detected.
4. Approval digest mismatch fails acceptance.
5. `provider_processing` and `unknown` do not satisfy `published`.
6. Verified Instagram ID plus permalink satisfies the predicate.
7. Duplicate/conflicting publication evidence fails.
8. Legacy coding receipt remains valid.
9. Secret canaries never appear in serialized request, receipt or conformance output.
10. CLI JSON is stable and contains no ANSI/log noise.

## Non-goals

- Running Sovereign Agent as a subprocess.
- Storing schedules or retry counters.
- Calling Google, Meta or Zeo Connect.
- Defining video project/timeline schemas.
- Treating a social account as a ZEO seat.
- Adding a general workflow language.

## Done when

`make verify` passes and an end-to-end fixture proves that `zeo` exports an authorized
media-production work order, records its dispatch acknowledgement, rejects an unapproved
or duplicate publication receipt, and accepts a receipt containing the required approved
render and verified Instagram permalink evidence.
