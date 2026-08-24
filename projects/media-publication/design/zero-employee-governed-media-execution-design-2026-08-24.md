---
design: zero-employee-governed-media-execution
project: media-publication
genre: design
created: '2026-08-24'
updated: '2026-08-24'
status: DECIDED
decided_into: ruling/RULING-377-governed-external-execution-pilot-boundary.md
---

# Design memo — governed media execution in zero-employee

QUESTION: Should zero-employee add a governed external-action request/receipt/evaluation surface for media publication, or should the existing coding-shaped `ExecutionReceipt`/`dispatch` surfaces be extended directly?

Master proposes accepting SOW-01 as a zero-employee implementation charter, with one
architectural constraint: the feature is a governed external-action envelope, not a media
workflow engine. Sparring should review whether the boundary is strict enough before
implementation starts.

## Current ground

The `zero-employee` codebase already has:

- `ExecutionReceipt` v1 in `src/zero_employee/schemas/execution_receipt.py`, shaped for
  harness/code execution evidence: runtime, sandbox, branch/base commit, completion,
  commits, usage, artifact refs and warnings.
- `ExecutorCapabilities` in `src/zero_employee/schemas/executor.py`, describing what an
  external harness supports without invoking it.
- `zeo execution validate|import`, which validates canonical JSON execution receipts.
- `zeo dispatch acquire|check-remote|cleanup`, which guards unattended ownership for
  repository work.

Those are useful precedents, but not sufficient for publication governance. A media
publication receipt must prove authority, approval, provider evidence and permalink
verification. A `termination: completed` coding receipt is not an acceptance verdict for
an external publication.

APPROACHES:

- name: "A — distinct governed execution model for media/external actions (recommended)"
  evidence: "Current `ExecutionReceipt` v1 is runtime/code-harness shaped; media publication needs authority refs, explicit external effects, hash-bound approvals, provider evidence and conformance predicates that are not implied by `termination: completed`."
  tradeoff: "Adds schemas and CLI verbs, but keeps legacy coding receipts readable and avoids weakening publication acceptance."

- name: "B — extend `ExecutionReceipt` v1 into version 2 for all execution domains"
  evidence: "Avoids a second receipt family and can reuse existing `zeo execution validate|import` concepts."
  tradeoff: "Risks turning a coding-harness receipt into a broad workflow blob; old clients may misunderstand external action fields and media acceptance semantics."

- name: "C — leave zero-employee unchanged and let Sovereign Agent own request/receipt semantics"
  evidence: "Keeps zero-employee small and avoids adding media-adjacent vocabulary."
  tradeoff: "Zero Employee cannot express what was authorized or independently evaluate returned evidence; governance collapses to trusting the runtime's `completed` claim."

- name: "D — embed a media workflow/provider connector in zero-employee"
  evidence: "Could make the demo feel end-to-end from one tool."
  tradeoff: "Violates the stated invariant: zero-employee would hold provider semantics/OAuth/upload concerns and become a workflow engine rather than a governance boundary."

## Proposed model

Add a parallel governed-execution surface:

```text
GovernedWorkOrder
  immutable request envelope
  payload digest, not payload semantics
  explicit external effects
  authority refs
  required approvals
  required evidence predicates

DispatchAcknowledgement
  endpoint identity
  accepted execution id
  request digest
  timestamp
  not completion

GovernedExecutionReceipt
  request digest
  authority refs
  approvals
  artifacts
  external actions
  child execution states
  provider verification evidence refs

ConformanceRecord
  pure evaluation output
  passed/failed predicates
  rejection reasons
  no provider calls
```

Zero Employee owns deterministic schemas, canonical serialization, digest binding,
predicate evaluation, CLI JSON, and fixtures. Sovereign Agent owns actual production,
OAuth, upload, scheduling, retry and provider-specific raw payloads.

## Non-negotiable boundaries

1. `external.publish` is explicit and separate from `external.write`.
2. Unknown external effects, authority fields or predicate ids fail closed.
3. `account_login`/seat identity remains a review-account concept; Instagram/Meta accounts
   are not ZEO seats.
4. Provider verification is a receipt claim with provenance, not something `zeo` performs
   by calling Meta.
5. Raw provider payloads are artifact references, not embedded corpus blobs.
6. No command may infer acceptance from `completed`, `provider_processing`, container
   creation, or missing child state.
7. Duplicate publication IDs with conflicting provider IDs fail even if one permalink is
   present.
8. Secret canaries are checked across serialized request, receipt and conformance output.

## Implementation decomposition

### Phase 1 — Schemas and canonical hashes

Add `zero_employee.schemas.governed_execution` with:

- `GovernedWorkOrder`
- `DispatchAcknowledgement`
- `GovernedExecutionReceipt`
- `ConformanceRecord`
- enumerated external-effect vocabulary
- enumerated predicate vocabulary for v1

Emit JSON Schema fixtures and deterministic canonical JSON. Hash tests must prove payload
mutation after digesting is detected.

### Phase 2 — Request build and validation CLI

Add:

```bash
zeo execution request build --sow PATH --payload PATH --out PATH
zeo execution request validate PATH
```

The builder reads SOW authority and a domain-owned payload file, computes the canonical
payload SHA-256 digest, and emits a work order. It validates payload identifiers and
digests only; it does not validate media semantics.

### Phase 3 — Dispatch acknowledgement

Add:

```bash
zeo execution dispatch record REQUEST ACK
```

The acknowledgement binds endpoint identity, accepted execution id, request digest and
timestamp. It explicitly does not change SOW state to done.

### Phase 4 — Receipt evaluation and import

Add:

```bash
zeo execution receipt evaluate RECEIPT --request REQUEST --json
zeo execution receipt import RECEIPT --request REQUEST
```

Evaluation is pure data evaluation. Import stores the receipt and conformance record only
after evaluation passes or records a rejected conformance record when requested by an
explicit flag. Default import must not quietly accept failed publication evidence.

### Phase 5 — Operator/agent surface

Update scaffolded guidance and docs so agents know how to:

- ask for ambiguous media request fields before dispatch;
- present approval previews and reviewed digests;
- never invent connection IDs;
- show durable execution IDs and status paths;
- disconnect after accepted dispatch;
- resume from records rather than chat.

## Minimal end-to-end fixture

The acceptance fixture should include:

1. a SOW authority file;
2. a domain payload `production-request.yaml`;
3. a generated `execution-request.json`;
4. a dispatch acknowledgement;
5. a rejected receipt without publication approval;
6. a rejected receipt with duplicate/conflicting publication evidence;
7. an accepted receipt with:
   - approved render digest;
   - approved caption/schedule digest if present;
   - artifact role `media.instagram.reel`;
   - SHA-256 checksum;
   - external action `social.publish`;
   - provider `instagram`;
   - provider id;
   - verified permalink evidence.

## RULING-377 decisions

Sparring answered the open questions in
`ruling/RULING-377-governed-external-execution-pilot-boundary.md`.

Binding outcomes:

1. The new receipt is a distinct `GovernedExecutionReceipt` family, not
   `ExecutionReceipt` v2.
2. Ordinary failed-conformance import refuses by default and creates no accepted record.
   Rejected audit storage requires an explicit rejected-record operation; it must not be
   named `--accept-failed`.
3. `network.access` is an explicit member of the closed v1 external-effect vocabulary.
4. The first implementation stops at deterministic JSON export/import and fixture
   equivalence. No Sovereign Agent connector, dependency, process, service call or
   credentials are authorized in this increment.

## Master recommendation

Use a distinct `GovernedExecutionReceipt` family for the media pilot. Keep legacy
`ExecutionReceipt` v1 readable and unchanged. Only add an adapter once the new model is
stable enough to map common fields without weakening fail-closed publication semantics.

Default import should refuse failed conformance. If audit storage of failed receipts is
needed, make it explicit with a flag and name the output `rejected-*` so no operator or
agent can confuse evidence archival with acceptance.

Do not ship a Sovereign Agent connector in the first zero-employee increment. Prove JSON
export/import first; require Sovereign Agent to prove fixture equivalence from its own
models.

Add `network.access` to the external-effect vocabulary and require a fixture proving that
a network-requiring request without `network.access` fails before dispatch.

NOT DECIDING HERE:

This design does not authorize implementing media prompts, a video editor, OAuth handling,
provider uploads, schedulers, retry loops, Zeo Connect calls, or Sovereign Agent internals
inside zero-employee. It does not decide the Sovereign Agent schema; it only defines the
zero-employee governance boundary and the questions Sparring must rule on before build.
