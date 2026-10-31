# App receiving: separate capacity, prompt and wake transport

sow: zeoapp-SOW-34 rev15 / Runtime100 same chart receiving.
Decision: AGREE with the separate dimensions and supplied field names; AMEND the
wire rollout to a coordinated owner-published schema/pin before producer adoption.
This is design receiving, not source execution, installation or current capacity.

Read primary msg-zeo-rt-seats-seats-codex-capacity-prompt-fields-council-conditions-app-fit-20261031,
full COUNCIL-CONDITIONS-ACCEPTED.json at ac956d81ff0b57b3a57be3e7ff32cc9489932a4a,
and Council full read 2026-10-31-codex-limit-nudge-and-state-READ.md.
Current App head17ea2ce0d5a2154bdb46e20152f73147de3ca555 was inspected as source;
its frozen gate packet remains unchanged and no new candidate runs here.

## Accepted display contract

- state remains process/wake transport, null for unknown; IDLE-WAKEABLE is labelled
  wake transport, not generation readiness, health or an admitted actor binding.
- capacity enum AVAILABLE/LIMIT-BLOCKED/UNKNOWN/NOT_APPLICABLE; separate
  capacity_basis, capacity_evidence_at and capacity_valid_until. A bound capacity
  value is scoped to the actual account/model/seat predicate, never a global
  recovery inferred from another session. Do not expose private transcript/config.
- prompt object with state enum MODAL-BLOCKED/CLEAR/UNKNOWN, name, basis,
  evidence_at and state_valid_until. A named waiting prompt is independent of the
  quota reminder. CLEAR requires positive exact-session evidence, never silence.
- Persistent last_known_exhaustion is historical, with original constituent times
  and labelled account scope/age. It remains after current proof expires and never
  alone creates fresh LIMIT-BLOCKED or claims a seat-specific refusal.
- Before actual protected input/binding adoption: desired Codex capacity UNKNOWN;
  confirmed Claude NOT_APPLICABLE for this Codex entitlement dimension; unknown
  provider UNKNOWN. No schema-only acceptance is current production evidence.

At render time, positive/current evidence needs finite original evidence and
absolute expiry, evidence <= now < expiry, and expiry at most evidence+1200s.
Missing, future, expired, inconsistent or unknown-enum proof renders UNKNOWN,
with a visible reason. The chart's fresh generated_at and its1200s cutoff cannot
extend either dimension. Capacity evidence is the oldest required constituent;
a newer incomplete premium reading cannot refresh older weekly evidence. Every
rerender/read rechecks expiry; no timestamp is renewed on fetch. Recovery must
be newer, bound and scope-matched. History remains separate from current state.

## Required wire amendment and observed gap

Current owner pin source5c526d88/schema87a35110 is additionalProperties:false at
both envelope and row. Adding fields to the existing installed payload without a
coordinated pin would reject the whole feed. Its state is only a regex string or
null; state_basis accepts one fixed literal or null. Current Organisation renders
fresh row.state text, so the regex is NOT an unsupported-value/enum control.
Capacity/prompt are not implemented in current App. Do not treat e71 or17ea as
having passed their rendering/expiry acceptance.

Seats owns the published bounded JSON schema/typed example and provenance pin,
including finite transport values, nullable UNKNOWN evidence, bounded structured
capacity/prompt basis, constituent timestamps, scope references and historical
exhaustion shape. Publish a distinguishable contract revision with an explicitly
coordinated producer/consumer cutover (or retain the old projection until both
pins are ready). Do not loosen additionalProperties or string patterns ad hoc.
App owns the consumer validator, independently checked rendering and UI controls.
No source begins before Root names the protected capacity input/binding custodian
and that finite contract is adopted, per the supplied Council condition. No new
host install, setting change, modal dismissal, model switch or authority inferred.

Acceptance must include actual rendered cases: healthy/current chart containing
1199s proof consumed at1200s becomes UNKNOWN; future/missing/reversed expiry and
unsupported enums show unknown reason; old combined constituent limits expiry;
known wake transport with UNKNOWN generation capacity stays separate; multiple
named prompts; unbound Codex UNKNOWN/Claude NOT_APPLICABLE; historical exhaustion
persists after expiry; scope-mismatched recovery does not clear; exact-scope newer
recovery updates only that dimension. Candidate controls run only in admitted ENG
execution. Schema fixtures alone do not meet these conditions.

Next owner handoff: Root names actual custodian/binding adoption; Seats publishes
finite schema/examples/pin and proposes rollout; App coalesces one implementation
in the existing chart case after the current frozen gate, then supplies actual
rendering/expiry evidence. No competing writer or duplicate source job claimed.
