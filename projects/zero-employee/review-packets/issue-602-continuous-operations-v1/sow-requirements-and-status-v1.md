

# continuous-capacity-operations-SOW-01-operating-loop-charter.md

---
sow: continuous-capacity-operations
n: 1
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: Capacity risk drives durable handover and human credential coordination
  through the standing runtime with restart-safe continuity and operating evidence.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator continue lifecycle capacity long-task and GitHub App implementation
  under Judge Dredd authority
---

# Continuous capacity and outcome operations

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** DESIGN

Operator commissions continued implementation under Principal Judge Dredd authority. PR96 merged at 13b33c1; owned runtime fast-forwarded from reviewed 0a26c7d. Issue602 findings remain accepted. No other seat or credential changes by this charter.

Outcome: durable operation across quota and context pressure. Observe capacity, forecast exhaustion with uncertainty, prepare actor-authored remote handovers early, coordinate all seats sharing an account, expose a human credential ceremony when necessary, and resume through verified lifecycle succession. Long commissions retain outcome identity across actor changes. Evidence distinguishes planned work, activity, interruption, recovery and accepted results. GitHub App delivery consumes existing review and integration authority.

Ground at runtime 13b33c1: internal/lifecycle/rotation.go owns rotation and currently triggers on context utilization. internal/service/coordinator.go constructs and ticks it. internal/autonomy/engine.go owns durable occurrences and attention; recurrence is not accepted-outcome proof. internal/ciusage/types.go measures CI, not subscription quotas. docs/github-app-delivery.md describes delivery authority; verify its operational wiring. Org brief53 requires one lifecycle owner; brief109 predates accepted terminal work.

Decision: capacity is a first-class shared account resource, distinct from seat, actor, session, context and credential epoch. Add normalized observation admission, bounded history, forecasting and transition evidence to the standing runtime. Never sum repeated account observations across actors or extrapolate across reset, epoch or stale evidence. Missing fields are UNKNOWN. A trend forecast is not a provider guarantee. Lead-time policy requests preparation; it grants no authority and declares no actor dead. Never overwrite global provider settings or persist raw login tokens.

Provider sources checked 2026-09-08: https://code.claude.com/docs/en/statusline and https://learn.chatgpt.com/docs/app-server. Normalize documented Claude rate_limits and Codex account/rateLimits payloads, respecting installed capabilities. Bind explicit account aliases, sessions and credential epochs. Human login is a durable attention state; elapsed time never proves success. Verify successor identity and capacity before resumption. Never replay ambiguous external effects on exhaustion.

Sequence: capacity ingestion and forecast wired to daemon and CLI; coordinated handover and credential readiness; commission continuity and operational variance; GitHub App reconciliation of authorized delivery. Test empty/malformed/multiple windows, shared accounts, reset/stale data, duplicates, restart, actor replacement and pending login. Fixtures do not prove live provider admission. Do not stop at an unconnected library or claim the entire organization autonomous on fixtures.

Inherited external limits from SOW41: Claude login remains unconfirmed after failure; no blind retry. Production restoration remains unaccepted. No global logout or live actor retirement merely from a forecast. Complete reviewable implementation before requesting any necessary credential ceremony. Earlier asks to work alone remain in force.


# continuous-capacity-operations-SOW-02-runtime-implementation-and-operating-boundaries.md

---
sow: continuous-capacity-operations
n: 2
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator continuous operations commission under Principal Judge Dredd
  authority
---

# Capacity, continuity and delivery implementation checkpoint

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** HANDOVER

Principal Judge Dredd implementation at runtime 24dc046489f93c73a528ae8ac5b1fca3ae33e46f, remote-preserved on principal/zeo-runtime/recovery-20260907. PR97: https://github.com/rodriveracom/zero-employee/pull/97. Base13b33c14d9254ce989f464f2a65412b65be32248 is merged PR96. Earlier issue602 findings remain accepted.

Implemented one connected operating increment: shared-account quota policies and provider adapters, conservative reserve/trend forecasts, durable account-wide handover batches, account-change invalidation, existing attention-feed projection; reuse of prepared handovers through independent review and successor orientation; persisted post-cutover commission continuation; standing GitHub App delivery queue consuming compiled v2 candidates through the shared current-authority/exact-effect executor; an operations report with planned and observed capacity lead time, variance, handover duration, occurrences, delivery states and recorded operator minutes.

Mechanical corrections discovered while tracing the real path: a recorded lifecycle request could be stranded before PENDING; rotation HANDOVER_READY, REVIEW_ACCEPTED and PREDECESSOR_STOPPED had no resumed work path; review/orientation commands lacked durable pre-issue intents; generic lifecycle wording prohibited the edits a commission continuation needed. Corrected those paths within existing authority. No production actor was retired and no provider credential was changed.

Validation: make verify passed with1156 Python tests and one existing sibling-hook skip plus Go formatting/vet/race suites and the portable crash gate. Subsequent prompt/batch-corruption corrections were followed by go vet ./... and all four affected Go packages under race tests, exit0. Final binary SHA25687055f03dfa7d29552369e1a6982fc69fa827edf1dd51c8826de86d242e0922e was built from clean committed24dc046. The actual CLI reached an isolated real daemon, reported empty known/unknown operating state, refused malformed delivery before credentials, shut down cleanly and repeated under a different process. Private instrument tools/stream-instruments/continuous-operations-daemon-probe-v1.py and its JSON receipt preserve that evidence. Fixtures exercise real lifecycle logic and local socket wiring but do not prove provider cognition, login or a remote merge.

Principal sequencing decision under the Operator's standing authority: make this increment reviewable on the protected-trunk PR while retaining the larger continuous-operation commission. Do not turn the feature names into a claim that the whole organization now runs without supervision. The capacity controller prepares one batch per epoch; aliases are configured mappings rather than authenticated-human proof. The existing rotation plan still supplies successor and review authority. Provider authorization remains a human ceremony. Existing app work has not been transplanted or modified by this runtime increment.

Remaining engineering is explicit: automatic authorized account selection and credential-profile readiness, automatic policy/rotation-plan generation, same-account natural-reset resumption, continuous outcome identity/acceptance across arbitrary multi-rotation commissions, candidate discovery/compiler wiring for newly authorized GitHub work, and an app surface for the operating/credential loop. These are not falsely classified as merely missing credentials. The operations report keeps accepted business outcomes null. API billing is separate from the subscription quota implementation. Actual account/endpoint mappings and provider telemetry have not been installed into live production; inherited Claude authentication failure has not been blindly retried.

PR97 contains26 files and2675 insertions/102 deletions. The full self-contained packet is being built at projects/zero-employee/review-packets/issue-602-continuous-operations-v1, using the existing offline Git-object verifier. The next SOW records its exact published digest and CI disposition. A resuming Principal continues from these bytes and the unimplemented list above, not a claim of full24/7 completion. No duplicate org/runtime branches or worktrees were created.
