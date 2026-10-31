# App R2 wire design receiving — three findings addressed

sow: zeoapp-SOW-34 rev15 / Runtime100 same chart case.
Disposition: SCOPED STATIC DESIGN CLOSURE of APP-CAP-V2-PROMPT-SESSION-01,
APP-CAP-V2-RECOVERY-ISOLATION-02 and APP-CAP-V2-PREDICATE-03 on exact R2 design
pin d8c4b3dc8450f12409d13a68777b9e968ada83bd. This does not validate the schema,
execute normalized cases, implement a resolver, qualify a renderer or adopt
production capacity facts. Frozen17ea workflow/native R2 job remains separate.

Read schema17339B/4e4236e545a63939502eb6f673658ecb7fbbdc98b5f4953546b57c0591600fff,
semantics7106B/73ba7e09ad7ed27ac1bdc32dc06eb2a10514eb9f9714ff0ae480893573eab4e3,
all29 normalized case definitions and their five named payload bases/two explicit
fake contexts64116B/4379c97824769fbf4fcdbfc126a327047ab9432a8161121afaaf94a031440095.
Full byte/SHA checks matched the owner pin; source/data inspection only. No schema
validator, patch-loader, candidate model, browser or producer code ran on Mac.

- Session01 addressed: bounded opaque session_ref/session_binding_ref added in
  closed prompt_scope; protected current-generation resolution required at every
  consumption, absent/unadopted resolution yields UNKNOWN. WAITING and READY for
  the previous same-seat/account/model session are independently rejected by the
  replacement fake context. Positive READY uses CLEAR/name=null. Prompt1199/1200
  cases refresh capacity proof independently so expiry cannot pass because both
  dimensions expired. Transport/capacity isolation is explicit.
- Recovery02 addressed: prior bound blocked snapshot has two seats with exact
  synthetic bindings and scoped retained history. New positive BOUND-GENERATION /
  successful-generation / GENERATED updates only A with strictly newer evidence;
  B is unchanged. Four negative patches mutate only account/model/seat/binding
  against that valid positive, removing the old contradictory reason shortcut.
  Equal/older evidence remains within its own validity interval while comparing
  to the newer prior block, isolating NOT-NEWER rather than expired rejection.
- Predicate03 addressed in the finite design: ALL listed constituents required,
  exact arity/kind/outcome mapping, no extras/missing/conflicting/INCOMPLETE positive.
  Direct refusal exactly one REFUSED; generation exactly one GENERATED. Synthetic
  weekly+credits conjunction and old-weekly/new-credit sibling now exercise the
  oldest-required timestamp, with separate missing/incomplete/conflicting credit
  cases. A distinct predicate_ref is required for actual owner-adopted account
  exhaustion/availability rules; fake conjunction is explicitly not vendor policy.

Custodian naming is now satisfied per Seats' cited Architect1433 naming Controlling.
Actual account/model/seat bindings, prompt current-session resolver and combined
production predicates remain unadopted. Keep CodexUNKNOWN and confirmed Claude
NOT_APPLICABLE initially; never infer a fresh per-seat block/availability from the
shared-UID meter, period reset, scope hash, named custodian or another session.
The actual meter receiver record correction (saved8percent versus stale5percent
conclusion and misleading older/newer label) remains a separate data-provenance
repair, not a v2 schema finding or evidence that the bindings exist.

AGREE the explicit distinguishable strict-v2 / retained-v1 coordinated cutover.
Unknown-only source work may advance through exact owner scope after this fit and
the existing frozen gate boundary; do not restore a blanket unnamed-custodian wait.
Actual positive claims remain guarded by original scoped proof and adopted resolver/
predicate. The semantics' older generic before-source wording should be read with
its newer custodian_update and Architect's explicit source-allocation direction,
not as an extra demand that every positive production input exist before writing
UNKNOWN-only code.

Remaining acceptance, not falsely closed: implement the validator/semantic layer
and independent render-time expiry/scope checks, run schema plus actual rendered
cases in admitted venue (including disabled/untrusted fixture-context production
path), obtain normal review, pin qualified producer/projection and consumer, then
perform coordinated live readback/inverse. Hashes and fake context are not authority.
No current v1 payload, installed source, gate profile or live service changed by
this static review. No source implementation or new job claimed.
