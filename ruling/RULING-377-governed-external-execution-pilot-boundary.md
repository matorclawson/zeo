---
ruling: 377
title: "Governed external execution pilot boundary"
authority: sparring
scope: "program:media-publication"
status: ACTIVE
landing_commit: self
binds: [media-publication/zero-employee]
genre: ruling
created: 2026-08-24
updated: 2026-08-24
requested_by: "operator directive 2026-08-24 to rule the four open questions in org PR 49"
conformance: "The successor implementation SOW cites this ruling, uses a distinct governed-execution schema family, declares network.access explicitly, refuses failed conformance by default, records rejected evidence only through an explicit rejected-state path, and proves JSON fixture equivalence before any connector work."
---

# RULING-377 — Governed external execution pilot boundary

## 0 — Attestation scope and disposition

This Sparring verdict attests consistency with doctrine and the sampled ground below. It
does not certify an unbuilt schema, provider behavior, media evidence, fixture equivalence,
or a future publication. Those remain implementation gates and, where perceptual, operator
verdicts.

**DISPOSITION: MODIFY AND AUTHORIZE THE BOUNDED PILOT.** The design direction is approved
with four binding answers:

1. use a distinct `GovernedExecutionReceipt` family, not `ExecutionReceipt` v2;
2. refuse failed conformance on ordinary import, with rejected audit storage available only
   through an explicit rejected-record operation;
3. add explicit `network.access` to the v1 external-effect vocabulary; and
4. stop the first implementation at deterministic JSON export/import and fixture
   equivalence, with no Sovereign Agent connector.

Implementation may begin only after the successor implementation SOW cites this ruling and
incorporates these four answers. PR #49 head
`608cb2b6f50a4586ef35c7105cdc8addad1fe78f` is the reviewed design ground.

## 1 — Sampled ground

- **[BYTES-READ]** The current `ExecutionReceipt` is explicitly one harness execution and
  forbids unknown fields. Its required semantics are runtime, sandbox, branch/base commit,
  termination, completion signal, structured-result validity, commits, usage and artifact
  references. It contains no work-order digest, authority, approval, external action or
  conformance model (`zero-employee/src/zero_employee/schemas/execution_receipt.py`, reviewed
  at merged PR #22 ancestry).
- **[BYTES-READ]** Its strongest completion validator only binds `completed` to a completion
  signal and rejects an internally inconsistent structured-output state. That is valid
  harness evidence but cannot prove publication authority or business acceptance
  (`ExecutionReceipt._completion_independent_of_payload`).
- **[BYTES-READ]** The proposed SOW preserves provider execution outside zero-employee,
  requires explicit `external.publish`, makes predicates pure receipt inspection, retains
  legacy coding receipts, and names JSON export/import as the stable boundary
  (`projects/media-publication/sow/zero-employee/zero-employee-SOW-1-governed-business-execution-and-acceptance.md`).
- **[BYTES-READ]** The design separates immutable work order, dispatch acknowledgement,
  governed receipt and conformance record, and explicitly denies that dispatch
  acknowledgement is completion
  (`projects/media-publication/design/zero-employee-governed-media-execution-design-2026-08-24.md`).
- **[BYTES-READ]** Exact PR head validation passed for both new artifacts, corpus commit-check
  reported zero ruling-number and SOW-number collisions, and GitHub `zeo` plus
  `zeo-sow-ruling-gate` are green. These gates establish schema/doctrine consistency, not
  future behavior.
- **[INFERRED]** Network access is an independently authorizable capability. Provider
  evidence implies that some network activity happened but does not state which executor was
  authorized to perform it. Inferring authority from returned evidence would reverse the
  request/receipt trust boundary.

## 2 — q1: distinct governed-execution family

Create a parallel, versioned family containing `GovernedWorkOrder`,
`DispatchAcknowledgement`, `GovernedExecutionReceipt` and `ConformanceRecord`.
`ExecutionReceipt` v1 remains readable and unchanged for harness/coding execution.

Do not call the new receipt `ExecutionReceipt` v2. A numeric version implies evolution of one
semantic contract; these records answer different questions. The legacy receipt proves what a
harness reports about a run. The governed receipt proves what request it answers and carries
evidence for a separate acceptance evaluation. Sharing canonical serialization helpers and
common scalar types is allowed; sharing a permissive catch-all base schema is not.

No legacy adapter is required in the first increment. A later adapter needs its own mapping
table and must fail when required governed fields cannot be proven; it may not manufacture
authority, approval, external-effect or conformance facts from harness completion.

## 3 — q2: failed conformance is refused by default

Ordinary `zeo execution receipt import` must be acceptance-shaped: it returns nonzero and does
not place the receipt in the accepted store when evaluation fails. Evaluation still emits a
deterministic `ConformanceRecord` so the rejection is inspectable.

Audit preservation is authorized only through an explicit rejected-state operation such as
`--record-rejected` or a separate `receipt reject-record` verb. Do not name the switch
`--accept-failed`: acceptance and archival are different states, and that spelling creates a
false-green affordance. Rejected artifacts must live under a visibly rejected namespace,
retain request and receipt digests, record every failed predicate/reason, and remain
ineligible for SOW completion, production acceptance, or duplicate-success lookup.

## 4 — q3: `network.access` is explicit

Add `network.access` to the closed v1 external-effect vocabulary. It is separate from
`external.read`, `external.write`, `external.publish` and `credential.use`:

- a local file write is not network egress;
- credential use does not authorize a network destination or action;
- an executor may require network reads without publication; and
- provider evidence returned after execution cannot retroactively authorize the access that
  produced it.

Unknown effects continue to fail closed. The pilot need not introduce host-level policy or a
destination grammar, but request fixtures must prove that a network-requiring execution is
refused when `network.access` is absent. Any later destination allowlist is a separate design
fork, not implied by this ruling.

## 5 — q4: fixture boundary first, no connector

The first implementation ends at schemas, canonical hashes, JSON request export/validation,
dispatch-acknowledgement recording, receipt evaluation/import, rejected-state recording and
end-to-end fixtures. Sovereign Agent must independently model the same wire contract and prove
fixture equivalence in both directions before connector work is proposed.

Do not import Sovereign Agent internals, run it as a subprocess, add its dependency, hold its
credentials, call its service, or add provider-specific execution logic in this increment. A
connector before fixture equivalence would couple two changing models and make transport green
look like governance correctness. After equivalence exists, a separate design may authorize a
thin optional adapter with failure, retry, idempotency and credential boundaries named.

## 6 — Required charter incorporation and proof

Before implementation, the successor SOW must resolve the current ambiguous phrase “extend or
version the execution receipt” in ZE-3 to the distinct family ruled here, add
`network.access`, and replace `--accept-failed` language with rejected-record semantics.

The first implementation proof must include at least:

1. legacy `ExecutionReceipt` v1 remains byte/read compatible;
2. governed records reject legacy-shaped data without an explicit adapter;
3. a network-requiring request without `network.access` fails before dispatch;
4. ordinary import of failed conformance returns nonzero and creates no accepted record;
5. explicit rejected recording cannot satisfy acceptance or completion queries;
6. canonical request/receipt/conformance fixtures round-trip and detect payload mutation; and
7. no Sovereign Agent package, process, service call, provider secret or connector is present.

## 7 — What this does not rule

This ruling does not choose Sovereign Agent's internal schema, authorize a connector, define a
general workflow language, approve provider calls, decide network destination policy, validate
media payload semantics, or accept a publication. It authorizes zero-employee's bounded
governance envelope and the evidence-only pilot needed to test that boundary.

— SPARRING (`sparring-zeroemployee-1`, AGENT), 2026-08-24. Half-doors honestly labeled.
