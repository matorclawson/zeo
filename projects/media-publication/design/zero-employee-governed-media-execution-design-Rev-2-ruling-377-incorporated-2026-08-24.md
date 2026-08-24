---
design: zero-employee-governed-media-execution
project: media-publication
genre: design
created: '2026-08-24'
updated: '2026-08-24'
status: DECIDED
supersedes: projects/media-publication/design/zero-employee-governed-media-execution-design-2026-08-24.md
decided_into: ruling/RULING-377-governed-external-execution-pilot-boundary.md
---

# Design memo Rev 2 — RULING-377 incorporated governed media execution boundary

This is the append-only successor to
`projects/media-publication/design/zero-employee-governed-media-execution-design-2026-08-24.md`.
The original design remains the consumed OPEN-question artifact. This Rev-2 records the
decided state after RULING-377 without rewriting the consumed file.

QUESTION: After RULING-377, what exact zero-employee governed-execution boundary is decided for the media-publication pilot?

APPROACHES:

- name: "A — RULING-377 bounded governed-execution family (decided)"
  evidence: "`ruling/RULING-377-governed-external-execution-pilot-boundary.md` binds the distinct `GovernedExecutionReceipt` family, explicit `network.access`, rejected-record semantics, and JSON fixture equivalence before any connector."
  tradeoff: "Adds a new schema/CLI surface, but keeps publication authority and acceptance separate from coding harness completion."
- name: "B — mutate the original design memo in place"
  evidence: "Commit `12264f8a` proved this can carry the substantive RULING-377 decisions, but Sparring rejected it because the consumed OPEN-question artifact stopped being walkable on disk."
  tradeoff: "Lower file count, but violates append-only doctrine and makes a successor rely on git history rather than the SOW/design chain."
- name: "C — leave RULING-377 only as a ruling file with no design successor"
  evidence: "RULING-377 is binding by itself, but the original design would remain OPEN and the successor would have to stitch the decided boundary across separate artifacts."
  tradeoff: "Avoids another design file, but leaves the design queue ambiguous and weakens handoff clarity."

## Decision source

RULING-377 is incorporated at:

`ruling/RULING-377-governed-external-execution-pilot-boundary.md`

Source PR:

<https://github.com/rodriveracom/org-zeroemployeeorg/pull/50>

Source commit:

`90d57a5aa17bc915c50531527dd7d788c8d394d1`

## Binding decisions

1. The new receipt is a distinct `GovernedExecutionReceipt` family, not
   `ExecutionReceipt` v2.
2. Ordinary failed-conformance import refuses by default and creates no accepted record.
   Rejected audit storage requires an explicit rejected-record operation; it must not be
   named `--accept-failed`.
3. `network.access` is an explicit member of the closed v1 external-effect vocabulary.
4. The first implementation stops at deterministic JSON export/import, dispatch
   acknowledgement recording, receipt evaluation/import, rejected-state recording, and
   two-sided fixture equivalence. No Sovereign Agent connector, dependency, process,
   service call, provider secret, OAuth, upload or scheduler is authorized in this
   increment.

## Implementation boundary

Zero Employee owns:

- deterministic schemas and canonical serialization;
- payload/request/receipt/conformance digest binding;
- explicit external-effect validation including `network.access`;
- pure data-only predicate evaluation;
- JSON request export/import;
- dispatch acknowledgement recording;
- accepted versus rejected record separation; and
- compatibility for legacy `ExecutionReceipt` v1.

Zero Employee does not own in this increment:

- Sovereign Agent connector code;
- provider calls;
- OAuth or credential storage;
- upload/scheduling/retry behavior;
- provider-specific raw payload storage;
- media prompt/video-editor semantics; or
- a general workflow language.

## Required proof shape

The implementation SOW must require fixtures proving:

1. legacy `ExecutionReceipt` v1 remains readable;
2. governed records reject legacy-shaped data without an explicit adapter;
3. a network-requiring request without `network.access` fails before dispatch;
4. ordinary import of failed conformance returns nonzero and creates no accepted record;
5. explicit rejected recording cannot satisfy acceptance/completion lookup;
6. canonical request, receipt and conformance fixtures round-trip and detect payload
   mutation; and
7. no Sovereign Agent package, process, service call, provider secret or connector is
   present.

NOT DECIDING HERE:

This design revision does not authorize implementation, choose Sovereign Agent internals,
authorize a connector, define provider/network destination policy, validate media payload
semantics, approve provider calls, accept a publication, or replace the successor
implementation SOW. It records the decided governance boundary that the next SOW must cite.
