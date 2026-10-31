# App finite review: Seats v2 wire draft a8597d7f

sow: zeoapp-SOW-34 rev15 / Runtime100 same chart contract.
Disposition: AMEND, design only. No producer/App source implementation, schema
validation, rendering execution, gate, install or binding adoption performed.
Current frozen17ea workflow source/native packet is unchanged.

Read full schema13902B/SHA86ef7edca917efd5bc46dd0f976990ed6b45a525f0a26d4be5a224ee2664c9c4,
semantics3739B/SHAf87a15b2e8930d89654368cad9af59d0ece46c4654b073a66990769598a4eda2,
and all16 synthetic case payloads/expectations61900B/SHAc727b10141cddb365dcedba31a2b8927d93b425071d09895ea6197f8587f29bc.
Byte count/SHA match owner PROVENANCE-PIN.json at commit
a8597d7f3ac6e745b1c8e718bd8f457ca11d9f0e. Source/data inspection and provenance
checks only; these are not a validator or a claim cases pass.

AGREE on distinct v2 revision, closed envelope/rows/bases, finite transport,
capacity and prompt enums, per-dimension absolute expiry, historical exhaustion,
UNKNOWN refusal semantics and coordinated old-v1-preserving cutover. Keep Root's
actual protected custodian/binding adoption as the existing before-source condition.
The following concrete design/control gaps remain before freezing this contract.

## APP-CAP-V2-PROMPT-SESSION-01 — exact-session scope is not specified

Schema #/$defs/scope has provider/account_ref/model_ref/seat_ref/binding_ref but no
session generation/reference. Both WAITING and READY prompt evidence use that same
scope. Semantics requires exact-session provenance but does not define whether a
prompt binding_ref resolves to a session-specific binding, or how current session
matching is enforced. Same seat/account/model can host a replacement session while
the old1200s prompt proof is still fresh. Without an explicit rule, old WAITING can
block the replacement, or an old READY can incorrectly clear its modal.

AMEND: define prompt provenance as bound to an opaque exact session generation
(either a bounded session_ref in prompt scope, or explicitly typed session-specific
binding_ref resolving through the actual custodian to the current session). This
is a public-safe opaque reference, not a nativeUUID, transcript or credential.
Capacity remains its separate account/model/seat scope. Require session equality
at consumption and prevent either old-session evidence from updating new-session
prompt state. Specify where trusted resolution occurs; a hash alone is not proof.

Add same-seat/account/model, different-session controls for old WAITING and old
READY, including replacement during the validity interval, and ensure transport
and capacity remain unchanged. Include positive READY/CLEAR, null name semantics
for CLEAR, and prompt independent1199->1200 expiry. Existing three prompt-class
examples all exercise WAITING only, so cannot establish these controls.

## APP-CAP-V2-RECOVERY-ISOLATION-02 — recovery cases can pass the wrong check

Case scope-mismatched-recovery changes capacity to AVAILABLE and a successful-
generation constituent, but retains reason BOUND-REFUSAL and claim_kind
seat-refusal. Rejecting that contradiction can satisfy expected UNKNOWN without
checking account/model/seat binding mismatch at all.

Case newer-same-scope-recovery supplies one payload with a new GENERATED record
and historical exhaustion whose account/model refs are null. There is no prior
bound blocked record or second unaffected seat, so it cannot prove newer matching
scope clears only its own state or that other rows remain unchanged.

AMEND: define a finite synthetic custodian/binding expectation (explicitly fake,
not real authority), a prior bound blocked snapshot, then a newer valid positive
snapshot with matching scope and a second unchanged row. The negative case must
mutate ONLY account/model/seat/session-relevant binding from that valid positive,
leaving reason BOUND-GENERATION, claim_kind successful-generation, constituent
GENERATED and timestamps internally valid. Include same/equal/older timestamps
and another-account success; compare actual resulting per-scope state and retained
history. No invalid-reason shortcut should satisfy the scope test.

## APP-CAP-V2-PREDICATE-03 — required constituent selection needs a finite rule

Semantics says evidence_at is the minimum required constituent, but schema gives
a list without a required marker or a reason-to-required-input rule. Define all
listed constituents as required, or specify a bounded required subset and the
actual owner-adopted predicate for each positive capacity basis reason. Include
claim_kind/kind/outcome compatibility and missing, conflicting, incomplete input
behavior. Do not invent a vendor entitlement rule in App.

The newer-premium-cannot-refresh-old-weekly example is BOUND-REFUSAL with a weekly
window plus provider-refusal constituent; no premium/credits constituent appears.
If direct refusal alone is sufficient, the old weekly datum may not be required.
Repair to the owner-defined combined account predicate with genuinely required
old weekly and newer incomplete other-window/credit evidence. Assert both that
oldest required input limits expiry and that missing/conflicting input stays
UNKNOWN. Keep the separate direct-refusal case independent.

## Acceptance / continuation

Return a source-only revised finite schema/semantics/examples pin in this SAME
chart case; App can close each finding by reading its exact repair. Schema checks
and actual rendering/expiry/scope controls still require the admitted execution
venue and are NOT RUN here. Old strict v1 remains active until both qualified
producer/projection and consumer pins/cutover/readback/inverse are ready. No
current field or draft identifier is an actual binding, authenticated actor or
production capacity claim. No new queue/job/restart or competing writer claimed.
