# Integrated recovery: canonical checkpoint boundary

This increment extends `standingrecovery`, the existing organization work store,
the lifecycle supervisor and Coordinator. It adds no organizational seat,
competing authority journal, signer, publisher or approval schema. Installation
and live scope admission remain disabled; tests use explicitly pinned fixtures.

## Support map

| Record/mechanism | Canonical role and actual boundary |
| --- | --- |
| Organization `BindingEvent` journal | Subject, role, scope, capsule and legacy binding validity. Existing expiry remains enforced; no automatic binding renewal or migration. |
| `WorkPacket`, `DeliverySession`, `Attempt`, ownership claims | Admitted commission, session and delivery ownership. Recovery revalidates these records; it does not manufacture a predecessor handover or close an obligation. |
| Organization checkpoints/occupancy/outcomes | A checkpoint records progress evidence. It is not accepted completion; outcomes/reviews retain their existing acceptance contracts. |
| Lifecycle endpoint/run/command/receipt journals | Provider incarnation custody and managed command history. Expiry does not terminate execution. Existing native startup/shutdown arbitration remains separate. |
| Standing recovery snapshot | Renewable broker execution/supervisor sequencers, attempts, intensity, backoff, operation identity/uncertainty and receipt cache. This execution state cannot assign a subject or admit a commission. |
| Existing lifecycle `Supervisor` | Model-assisted project supervision/rotation policy. Its census now schedules one independent task per policy. It does not grant the new standing recovery authority. |
| Coordinator recovery scopes | Protected startup configuration injects an already admitted policy and canonical adapter. No API can add a scope or choose a root/authority adapter. |

Native Claude/Codex Bash, detached tools and arbitrary direct filesystem/network
writes bypass this receiver. Same-UID/root integrity is trusted. Generation tokens
are sequencers, not secret credentials or OS process containment. The supported
RPC authenticates kernel peer ownership under the existing private socket rules;
it does not invent a new GitHub identity from request fields.

## Exact effect path

1. Existing canonical `Attempt.RecoveryRoot` opts an admitted attempt into broker
   checkpoint fencing. Legacy `organization checkpoint` resolves canonical attempt
   bytes and refuses opted-in writes. Stripping the flag from a caller's copy
   does not bypass it. There is no migration of existing live attempts.
2. An installed `CanonicalAuthority` composes the existing `Authority.WithPolicy`
   admission contract with exact current BindingEvent, admitted packet, session,
   attempt and delivery ownership checks. Missing/mismatched/expired/revoked
   authority refuses. It validates job resources against canonical ownership keys
   and requires every canonical packet dependency in the admitted operation graph.
3. Lock order is standing policy/revocation, existing binding lock, existing work
   ownership lock, broker scope lock. The protected admission implementation must
   serialize revocation at its first lock. No provider callback runs in this chain.
4. `architect.checkpoint` resolves only an installed scope, then invokes the
   existing organization checkpoint receiver with the current execution token.
   Receiver validation checks both supervisor and execution leases/generations.
   Ownership transfer is the successful scope snapshot commit. The receiver uses
   the same lock, not a stale generation cache.
5. The broker records operation identity and SHA256 of attempt/id/recorded time as
   `CHECKPOINT_PENDING_RECONCILIATION` before the canonical mutation. The receiver
   atomically creates the immutable checkpoint or returns exact-byte readback.
   A changed payload refuses. The broker then caches the canonical receipt.
6. Crash/lost acknowledgement after receiver commit leaves the durable intent.
   The same authorized payload reconciles against canonical bytes; it cannot
   duplicate the checkpoint. A new generation can reconcile the exact operation.
   Revocation can prevent further mutation while read-only canonical evidence
   remains inspectable. An I/O error is not proof of nondelivery.

Only this idempotent immutable receiver is supported. This is not a generic
check-then-external-call adapter. Broker `Commit` refuses canonical job kinds,
so a local result cannot masquerade as a canonical checkpoint. No claim of
exactly-once native or arbitrary external execution is made.

## Supervision scopes and bounded ownership

| Scope | Strategy and failure handling |
| --- | --- |
| Runtime services | Existing independent command/capacity/ownership/outcome/census tasks. Shutdown closes admission and drains actual callbacks; timeout retains exclusive custody. |
| Project supervision | Separate existing lifecycle policy lanes; an ordinary policy/provider delay no longer blocks the next project's policy tick. |
| Project/seat broker execution | One-for-one scoped Coordinator lanes. Durable controller claim and execution generation reconstructed from the same journal after restart. |
| Native seat/provider | Existing startup deadlines, late-return arbitration, run ownership and per-endpoint call slots. No automatic native replacement is enabled by the broker generation. |
| Owned tool attempt | Existing boundedtool deadline/cancellation and restricted Linux ownership boundary. Failure remains local; legacy native tools are unsupported. |

No organization-wide lock surrounds provider calls in the production asynchronous
path. A caller deadline does not release a task slot: callbacks that ignore
cancellation remain owned until actual return. Some canonical binding/ownership
file locks, lifecycle transaction locks and filesystem operations can still block
operations sharing those stores. Project-specific canonical roots isolate the
tested projects; shared storage stalls are not fixed by independent goroutines.
Existing synchronous driver mode is not covered by the asynchronous guarantee.
No hard I/O deadline or host/storage-loss survival is claimed.

## Detection, time and restart budgets

Heartbeats enter through `architect.execution.heartbeat` with exact incarnation
identity; reception time/provenance belong to the runtime. This endpoint cannot
self-assert progress. The canonical checkpoint receiver records observed checkpoint
progress separately. Configured quiet/progress thresholds only produce suspicion.
A quiet tool is not verified dead, and heartbeat does not prove task completion.

Go scheduling timers use in-process elapsed time; persisted timestamps are wall
clock values, never serialized monotonic values. After a backward wall step the
Coordinator's admitted rebase operation expires both leases under the effect
fence, translates outstanding backoff/intensity ages and retains cost/uncertainty.
It does not revive old incarnations or declare them stopped. A forward jump or
sleep/wake may cause early lease expiry and suspicion; generation fencing still
protects the receiver. Strict commission cost is cumulative and never replenished
by elapsed wall time. Window-based rate limiting assumes a reasonably stable
controller clock for rate accuracy; it is not a security clock against a hostile
host clock administrator. Actual filesystem loss/rollback remains outside scope.

`Window>0` selects restart intensity over that window. Lifetime attempt count is
retained for audit, not used as the normal exhaustion threshold. `MaxCost` is a
separate cumulative commission cap (zero only if admission delegates no extra
controller cost cap). Backoff and intensity survive restart. Exhaustion persists
an actionable escalation. `CooldownProbe` explicitly allows a later in-policy
probe after the quiet window; it does not waive unknown effects or consumed cost.
`Replenish` requires configured sustained health and recent responsiveness/progress;
it clears intensity, not lifetime evidence or commission cost. Legacy zero-window
policies retain their explicitly staged behavior and are not silently migrated.

## Continuity, maintenance and observation

Unknown jobs remain held. Resource conflicts and canonical dependency edges block
affected jobs, while disjoint admitted work and inspection remain available.
Missing continuity records refuse admission rather than being reconstructed as a
clean handover. Restoration of communication alone grants no work authority.

Heartbeat freshness is coalesced into the snapshot. At256 substantive events the
broker writes a synchronized content-addressed audit segment linked to the prior
segment, then commits the shortened tail and head together. Operation IDs/digests,
receipts, unknown effects, generations, budgets and escalation are never compacted
away. Crash before snapshot commit leaves a reusable orphan segment; retry cannot
lose the prior audit head. Concurrent operations serialize with compaction.

Enrollment uses the existing marker: PREPARED can resume before any execution was
activated; READY plus missing state fails closed. Legacy ambiguous empty markers
still require reconciliation. No authoritative budget resets on missing evidence.

Active snapshot growth is bounded for the admitted finite operation manifest.
Audit segments are retained for review; no existing evidence is deleted. Long-term
archive export/retention and admission of later commissions still need a reviewed
policy and capacity planning. There is no automatic deduplication eviction; old
attempts may arrive indefinitely. This removes the fixed4096-event outage but
does not promise infinite evidence on finite disks. It is not a general streaming
infinite-commission store or authorization to clean up evidence.

Architect inspection reports assignment, lease generations, attempts/window limit,
backoff, suspicion, received/progress times, holds/dependencies, supported boundary,
and explicit unknown termination/descendants/effects. It requires no model turn.
Watch coalesces timestamp-only heartbeat changes while preserving the actual
inspection timestamps and meaningful state changes. The single Architect durable
conversation remains unchanged; project supervisors are infrastructure, not seats.

## Qualification and deployment remaining

The integrated path is exercised with actual canonical records and the real
private Unix-socket handler in the admitted Linux venue. Native cancellation,
late startup, retained callback custody and unrelated restoration are separately
covered by existing synthetic tests, not inferred from checkpoint success.
See the executable model and exact-source acceptance evidence for each claim.

Smallest bootstrap remains admission of one exact protected controller/configuration
and standing policy through the existing Operator-controlled review/trust route.
The canonical adapter now exists; a production grant loader/install disposition
and native provider boundary still need independent qualification. No new signer
or publication schema is introduced. No expired seat approval is necessary to
prepare/review that integration, and this candidate cannot admit itself.

Deployment sequence: review immutable source and capabilities; qualify exact
native venue/template/controller/transport and actual provider/tool boundary;
independently admit scoped policy and configuration; only then request live
activation for selected opted-in attempts. Rollback disables admission of new
scope work, retains all journals and native custody, and drains/reconciles actual
execution before changing a controller. Do not point an older binary at a new
opted-in attempt, clear fences, replay old commands or remove the root. Exceptional
live repair and publication qualification remain separate and frozen.

### Subsequent read-only authority finding (review metadata)

The existing `internal/authorization` package was also checked: it already has
EffectAuthorization, standing-mandate resolution, ownership generations and
UNKNOWN_RECONCILIATION. Its generic started effects are deliberately not freely
transferable. This increment does not override them. Our checkpoint-specific
reconciliation relies on the existing immutable receiver, not a waiver for those
generic external effects.

`ResolveOperatorEvent` in `internal/authorization/resolve.go` explicitly returns
`ErrUnavailableAuthority` after device-liveness checks because the actual
operation-level production issuer is not wired. A caller-supplied ruling or a
reused document-change verb is explicitly disallowed there. Standing-mandate
resolution likewise needs a real configured mandate/receipt trust path. None was
created for this commission. Thus the deployment gap is a real protected issuer/
controller admission integration, not permission to manufacture a grant in the
candidate. The current `CanonicalAuthority` consumes admission; it does not
provide or silently replace that issuer. No extra approval schema was added.

### Subsequent production admission integration

`operator.request` now has bounded `recovery.approve`, `recovery.revoke` and
`recovery.get` methods in its real dispatch and existing protocol contract.
Approval requires an enrolled device with `decide`, project scope, an exact
protected controller proposal slot and policy digest, and explicit validity no
longer than the device's enrollment. There is no default seven-day duration.
The proposal pins the source/controller identity, assignment, root, jobs, limits
and holds through its complete policy digest. A request cannot install a scope.
The Coordinator's production backend validates current canonical commissions
before returning an approval receipt. The generic authorization package's other
unimplemented effect issuers remain unavailable; no unrelated grant is widened.

The existing Operator Operations journal is the only approval/revocation record.
A reserved request is not authority. Successful atomic receipt commit establishes
approval; identical operation replay returns that receipt, and changed bytes
conflict. `recovery.get` resolves present validity separately from the historical
approval reply. A revoke operation commits against the exact device/operation
reference and is irreversible for that approval. Receipt replay cannot undo it.
`OperatorAdmission` consumes the actual receipt under the same transaction lock
as revoke/device changes, then canonical binding/ownership and scope locks.
No provider or arbitrary external call runs inside that transaction.

A controller reconstructs its consumer from the same protected configuration and
existing receipt reference after restart. Approval neither creates a packet nor
changes a responsible subject. Revocation blocks future effects/lease renewal,
retains commissions, generations and checkpoint evidence, and leaves inspection
available. Device revision, removal, expiry or scope withdrawal also fails closed.
Device enrollment here is a bounded policy trust root, not the durable role
assignment or an execution lease. Long-lived deployment must review that validity
ceiling and continuation through existing device/policy administration; this
increment does not auto-renew it or elevate a model to issuer.

Protected startup injection is still explicit: this does not install a live scope
or admit an arbitrary candidate-authored config file. The isolated demonstration
uses real production methods and an isolated enrolled Operator. Live controller
configuration review/install and admission remain Operator-controlled. The native
provider/tool boundary and exceptional custodian repair are unchanged.

Limitation: the existing Operator transaction is shared. Supported checkpoint
filesystem operations hold it to serialize revocation. A storage stall can delay
other Operator mutations and other scopes sharing that Operator store. Separate
project runtime observation remains available, but this is not proof of complete
storage-failure isolation or a hard filesystem I/O deadline. The 32MiB Operator
journal ceiling also remains; this bounded policy lifecycle adds only admission/
revocation receipts, not per-heartbeat events or a new unbounded operation log.

The normal daemon entry point can load those proposals with `daemon run
--recovery-proposals ABSOLUTE_PRIVATE_FILE --recovery-proposals-sha256 DIGEST`.
The file is a bounded array of `service.RecoveryProposal` using the existing
Policy, Project, Binding and Operator approval types. Startup checks private-file
custody, exact externally supplied bytes digest, clean embedded source revision,
actual executable SHA256, unique slots and private runtime recovery roots. It
constructs the real OperatorAdmission consumer. No proposal grants authority by
being loaded; the separately authenticated approval receipt is still required.
Expired canonical bindings are checked at approval/effect, not used to prevent
runtime inspection from starting. Service install/start do not silently inherit
these options; any live launcher change remains separately reviewed. The isolated
service acceptance uses this loader and real backend. Its test binary supplies
explicit build metadata through the existing build-identity seam; deployment
must use the real clean executable metadata and admitted controller digest.
