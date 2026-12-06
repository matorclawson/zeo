# Worker custody during failed observations (#717 C-1 / F14)

Status: implementation design, not a qualified behavior change. The current
Serve/Fence path still stops the guest agent. This document records the concrete
integration constraints found while preparing the #717/#719 source branch.

## Observed code path

`WorkerAdmission.Serve` returns immediately when a periodic `Check` fails. Its
deferred cleanup invokes `Fence`, then `Quiescent`, then releases ownership only
if both succeed. `hostWorker.Fence` closes the listener and existing connections,
exits both SSH masters, pauses the provider, and stops the guest agent service.
That service stop can interrupt an already assigned workflow. Keeping the owner
file afterward does not undo the interrupted execution.

The reverse worker tunnel and forward control tunnel are `exec.CommandContext`
children of Serve's context. The proxy uses a whole-connection `io.Copy` pair;
it cannot distinguish a request for another workflow from telemetry for a
running workflow on the same connection. Therefore these shortcuts are unsafe:

- Return from Serve after recording an observation error: cleanup still fences.
- Skip only `systemctl stop`: closing transport or canceling its parent context
  can still interrupt the worker's reporting and leave assignment uncertain.
- Retry `Check` while leaving scheduling enabled: failed custody/capacity proof
  would continue to admit work during the retry window.
- Close established gRPC streams to stop new scheduling: existing work shares
  those streams. A byte proxy is not a method-aware scheduling boundary.
- Treat empty `docker ps` as idle: an assigned workflow may not have created its
  first container. Existing `Quiescent` correctly requires the service stopped
  plus set-wide provider inventory; that proof cannot be reused unchanged for a
  running service's drain phase.

## Required separation

The supported runtime must distinguish **new scheduling**, **existing execution
custody**, **provider observation**, and **ownership release**. The installed
policy, pinned volumes, reserves, guest limits and repository admission remain
unchanged. A failed read is not evidence that storage identity changed, and a
successful later read is not permission to forget an unknown provider effect.

| State | New scheduling | Existing execution | Claim/reservation |
| --- | --- | --- | --- |
| ENABLED | Allowed after all checks | Observed normally | Held |
| DRAINING | Independently confirmed paused | Transport and service retained | Held |
| HELD_UNKNOWN | No new authorization; scheduling control may be uncertain | Retain evidence and custody, escalate | Held |
| HELD_IDLE | Paused and set-wide idle proved | May close transport and stop service | Held for explicit transition/recovery |
| RECONCILED | Remains paused | Stopped and independent quiescence proved | Release only through reconciliation |

F14 is the HELD_IDLE behavior: an intentional hold preserves the claim for a
bounded profile transition. A graceful hold is different from release, and must
not manufacture a new claim after the old one has been removed.

## Proposed runtime transaction

1. Before enabling a worker, persist the policy/execution custody identity and
   establish a separately managed custody lifetime. An observer's timeout must
   not cancel the transport owner. This requires a supported control channel or
   supervisor; simply detaching an unrecorded goroutine/process is insufficient.
2. On loss of observation, serialize a durable hold intent before the provider
   scheduling mutation. Stop admitting new proxy connections; preserve existing
   connections while independently setting and reading back `no_schedule=true`.
3. Distinguish a confirmed pause from an unknown pause. After a dropped PATCH
   response, observe the provider state by exact agent identity before any
   further mutation. A 401/403 creates an explicit authentication/scope hold;
   do not poll credentials or replay PATCH automatically. Failure to establish
   the scheduling boundary must remain visible as HELD_UNKNOWN, not DRAINING.
4. Once paused, retain the running service and tunnels while reading all admitted
   repositories' active/pending workflow assignments and guest containers. The
   scan must be bounded and refuse incomplete pages, missing workflow details,
   mismatched agent IDs and foreign/unresolved executions. The source set
   includes both sides of any interrupted profile transition.
5. Only typed, read-only observation failures may consume an admitted retry
   budget. Start conservatively with a wrapped storage identity deadline, using
   F21's call site/mount/cause. A volume UUID mismatch, missing ownership,
   admission denial, authentication refusal or uncertain mutation is not this
   retry class. Both attempt count and elapsed time must be explicit policy.
6. Recovered observations do not silently re-enable scheduling. Drain to an
   independently established idle boundary and retain HELD_IDLE with its exact
   evidence. Require the supported retry/transition authorization for enable.
7. A drain timeout is not a kill deadline and not resource release. Persist the
   unresolved execution inventory and retain claim/reservation obligations.
   The custody owner must survive observer restart and expose a supported
   reconciliation operation. Unknown execution cannot be aged into free space.
8. Only after idle proof may shutdown close transport, stop the service and run
   the existing stopped-service plus provider `Quiescent` checks. A requested
   hold retains ownership; explicit reconciliation may release it.

The prepared startup path now reads prior ownership before reservation, then
rechecks absence under the reservation lock before destructive Fence. Existing,
foreign or unreadable ownership refuses startup without fencing or releasing that
claim. This change is unqualified. Recovery still needs to identify certain
self-owned custody under the host reservation lock. A previous HELD_UNKNOWN state
must resume observation of the same custody, never create a second executor.

## Required qualification cases

- A storage deadline occurs while an actual workflow executes: provider pause
  is read back, the workflow completes, logs/receipt remain observable, no
  `systemctl stop` or transport close occurs before the independent idle proof.
- A pending workflow is already assigned but has no container: retain custody
  and wait for its resolved provider outcome; never infer idle from Docker.
- PATCH accepted / response lost; PATCH rejected; readback lost; 401; scope
  refusal; provider unavailable: each has an explicit state and no blind replay.
- Observer cancellation/restart during drain preserves the same transport and
  durable claim. A custody-process crash becomes an unresolved obligation,
  never an automatic second Serve/admission.
- Storage returns to the same identity within the read budget, returns a
  different UUID, remains unavailable, or reports insufficient capacity: none
  automatically re-enable scheduling, delete evidence or release reservations.
- A second runtime root contends for the same venue during every hold state:
  admission remains refused. Foreign ownership is not mutated during recovery.
- Explicit hold on an idle worker preserves the owner and permits only the
  reviewed transition. A normal reconciliation releases only after full proof.
- Disconnects and SIGTERM are tested separately from forced process death; no
  claim of graceful survival is inferred from in-process fixture tests alone.

This needs a new qualified binary and a separately reviewed operational cutover.
The active worker, controller and operator-owned files have not been changed by
writing this design. F21 diagnostics and F22 scheduling settings are useful
independent slices; neither is a substitute for custody-safe recovery.

## Prepared drain observation primitive

ObserveDrained now provides a separate read-only host boundary: require an owned
reservation and exact durable claim, confirm provider pause, inspect all admitted
repositories across interrupted transition sides, inspect running containers while
leaving the service alive, then recheck pause and custody. Existing stopped-service
Quiescent reuses the same provider inventory. Success is only a point-in-time
observation and cannot release ownership or enable scheduling.

Serve does not call ObserveDrained yet. Durable pause intent, custody lifetime
separation, authentication holds and the supervised drain state machine are still
required before replacing destructive shutdown. Prepared fake-provider/SSH and
pipe fixtures check idle/active work, pause loss, missing reservation/foreign owner,
retained service/transport/claim and no provider mutation. They have not run and
do not prove real workflow survival or cross-process custody.

## Pause identity prerequisite found during storage tracing

The current v1 owner tuple is only schema/runtime-root/policy-digest. Releasing and
later claiming the same policy reproduces the same tuple. It cannot safely key a
one-shot pause intent: a permanent key would conflate later execution cycles, while
an arbitrary per-call key would allow an unknown PATCH to be retried under a new ID.
File timestamps or a caller-created operation ID are not a substitute for admitted
custody generation. The merge/review delivery effect journal is scoped to different
authority identities; it cannot be reused by inventing a repository/head for a worker.

The next custody format needs a durable generation admitted once with the claim and
owned supervisor identity. Scheduling operations must derive their identity from
that generation and a monotonic, explicitly admitted transition. A new supervisor
must reconcile the retained generation, not mint a replacement because observation
failed. Legacy owner records remain reconciliation-only evidence for this protocol;
they must not silently acquire generation or pause-retry authority. Updating this
format requires coordinated reservation, transition, release and restart handling.

Prepared owner readers now use strict authority decoding at reservation, startup,
release, certainty and interrupted-transition checks. Duplicate/aliased keys and
unknown fields cannot establish ownership, and refused bytes remain untouched.
These checks alone do not activate a custody supervisor.

## Prepared claim generation format

New claims now write a v2 owner with a random 256-bit custody ID. A backend pins
the first exact observed owner and refuses a later generation replacement or
disappearance; reservation checks use that pinned tuple. Profile replacement
preserves the custody ID, including restart reconciliation under the incoming
policy. Successful explicit release clears the in-memory pin so a subsequent
new claim receives a fresh ID. Observation never upgrades a legacy v1 owner,
and Claim refuses to mint another generation over known custody.

This is unqualified source integration, not a live owner migration. It provides
the generation component only. An owned independent supervisor, explicit
scheduling transition identity and durable pause intent/readback protocol remain
unimplemented. The current process/context still owns the transport lifetime.

## Prepared one-way scheduling hold

HoldScheduling now binds a private durable pause intent to an already owned v2
custody generation. It requires the reservation, exact owner and safe runtime
storage; synchronizes the intent and directory chain, then independently reads it
back before provider access. It observes pause first. Only a newly created intent
may issue one no_schedule=true PATCH. Any prior intent permits readback only;
missing or unpaused provider evidence remains spent-or-unknown, never permission
for another PATCH. Successful reconciliation still checks current custody.

401/403 attempts to write a durable hold marker; when retained, another invocation
refuses before provider access. The running backend also latches the refusal
before attempting persistence, so repairing storage cannot silently retry refused
credentials. Observing an existing marker sets the same latch. Automatic
reconciliation never clears it. A failed marker write does not establish durable
authorization hold across restart. The supervisor must treat storage failure as
unresolved and must not automatically retry it. HTTP failures use typed status
internally while preserving fixed public error strings. Storage failures refuse
progress and require investigation; no failure removes an intent. A recorded
PAUSED fact alone is not reused as current
provider state. This primitive cannot enable scheduling or release custody.

The operation is intentionally one-way per generation. An already-held generation
cannot acquire a fresh pause identity after profile changes. Explicit transition
and resume handling still need supervisor integration. Serve/Fence continue using
the old pause path until that integration exists; this preparation does not fix
active-work shutdown. Prepared TLS fixtures recreate the backend under the retained
claim and reservation, exercising lost/rejected PATCH replies and auth holds.
They remain unexecuted and do not establish live provider or workflow behavior.

Additional prepared refusal fixtures cover legacy ownership, released reservation,
cancelled context, missing retained owner, partial intent, changed agent/provider/
generation, unsafe generation directory, symlink intent and partial auth marker.
They invoke the hold twice and require no provider access, no ownership rewrite
and no replacement of retained intent. These fixtures also remain unexecuted.
Prepared 401/403 storage-failure fixtures make the scratch generation directory
unsafe during the provider response, verify that marker persistence fails, then
restore permissions and require that the same backend makes no further provider
call while preserving owner and pause intent. This proves neither restart safety
after marker loss nor a running supervisor; the fixtures are unexecuted.

HoldScheduling and ObserveDrained now share a lifetime mutex with the reservation
release closure. Release waits for either operation to finish before dropping the
actual host lock. Sampling the reserved flag before and after a provider call was
insufficient: a concurrent release could otherwise allow another holder during
that call. Prepared concurrent fixtures block the provider, request release, probe
the real host lock with the exact owner, and require release only after the call
returns. They remain unexecuted. This serialization is not a supervisor and does
not change Serve shutdown or establish workflow survival.

## Retained creating-process identity

New claims now retain `custodian.json` under the random custody generation before
publishing the owner file. The record binds runtime root and custody ID to the
kernel-observed PID, UID, parent PID, birth identity and executable path, using
the existing processidentity package. Private directories and immutable blob
storage are checked, the directory chain is synchronized, and strict readback
plus a fresh kernel identity check precede owner publication. A failed operation
may leave an inert record without an owner; that record cannot admit execution.

Restart observation does not overwrite this identity. Legacy owners are not
upgraded. The record identifies the creating process only: it is neither an
executable qualification receipt nor authorization for another process to adopt
the generation. Absence of that process does not prove workflow completion or
release resources. The creating process is still the existing Serve process;
the independent supervisor/control channel and recovery rules remain required.
Prepared identity/readback and unsafe-storage refusal fixtures are unexecuted.

Worker inventory now projects retained custody and creating-process evidence for
each installed policy. It distinguishes no owner observed, legacy retained owner,
other/invalid owner and retained v2 custody. The process state comes from kernel
incarnation inspection, with full identity verification for PRESENT and repeated
strict owner/custodian readback. Missing, malformed or changed evidence remains
UNKNOWN. GONE, REPLACED and PREVIOUS_BOOT remain RETAINED custody: inventory never
infers workflow completion, releases ownership or permits a replacement process.
The existing two-pass bounded inventory detects changed snapshots; it remains
informational and makes no provider request. Prepared live-self/missing/partial/
changed-identity/legacy fixtures assert that owner and custodian bytes remain
unchanged. They are unexecuted and do not prove process-crash recovery.

## Transport ownership across explicit transitions

Source tracing found that RegisterTransition calls OpenTransport in the standalone
transition process. Transition first takes the reservation, fences, proves
quiescence, records TRANSITIONING and replaces the policy. It retains the same
custody generation, opens transport only for paused registration, then closes it
before recording TRANSITIONED. Therefore custodian.json is the generation's
creating-process record, not a continuously updated transport-owner record.
Inventory names its field `creating_process_state` explicitly. A dead creator
does not prove that a later transition process or its SSH children are absent.

The supervisor implementation must preserve this distinction:

1. Keep immutable generation creation evidence. Do not overwrite it when an
   observer restarts or a reviewed transition opens registration transport.
2. Retain a separate transport session identity before spawning SSH, bound to
   the generation, exact policy digest, operation purpose and kernel process
   identity. Record child identities before claiming transport establishment.
   An interrupted session is unresolved, not permission to start another one.
3. The supervisor holds the reservation throughout enabled and draining states.
   An external transition must use its authenticated control channel or wait for
   an explicitly established idle handoff. Reading the owner file is insufficient.
4. Transfer must record independently confirmed pause and idle evidence, close
   the exact old transports, prove their absence, and retain a terminal session
   record before a new session may be admitted. Preserve the global claim.
   Storage failure at any boundary leaves the transfer unresolved.
5. The control channel must authenticate the kernel peer and bind each fixed
   operation to the expected generation/session. Client disconnect or observation
   cancellation cannot cancel the supervisor's transport context. Status reads
   cannot enable, retry credentials, clear a hold or transfer custody.

The prepared transport journal is described below; the control channel is still
unimplemented.
Checking the creator PID alone before OpenTransport would break supported explicit
transitions without providing a valid transfer protocol; it is not the intended
implementation. The existing destructive Serve shutdown remains outstanding.

## Prepared transport-session retention

OpenTransport now retains a bounded sequential session intent before starting
SSH. Each intent binds root, custody generation, policy digest, admission versus
paused-registration purpose and creating process identity. Strict private reads
must establish closure of every prior session; a partial intent/terminal record
or unfinished session refuses another startup. The session directory and intent
are synchronized before effects. Legacy v1 custody cannot start this transport
path; explicit legacy reconciliation remains available, but legacy transition
registration needs a reviewed migration path before activation of this change.

Quiescent can close only the session retained by the same backend, after existing
stopped-service, container and provider checks, no listener/connections, and all
owned SSH child Wait channels completing. Closure retains the intent digest.
ReleaseOwnership refuses unfinished retained sessions. Recreating a backend does
not adopt an intent or manufacture a closure. The bounded ledger allows at most
128 sessions per generation; exhaustion refuses startup without deleting history.

Prepared ledger fixtures cover intent-only restart refusal, retained ownership,
clean sequential closure and malformed terminal refusal. They are unexecuted,
do not start SSH, and do not prove workflow survival or crash recovery.
Only fully identified crashed sessions can use the explicit recovery described
below; an unbound launch remains an unresolved obligation. No control channel or
independent supervisor lifetime is wired
yet, and Serve's destructive cleanup remains unchanged. These gaps preclude a
completion or activation claim.

Control and worker SSH startup now each retain a launch intent before Start and
then retain the observed child's kernel identity before continuing. The record
must match the owned exec.Cmd PID, supervisor parent PID and UID, and is strictly
read back and verified. A repeated child launch intent refuses startup. Failure
after Start leaves the actual command handle and Wait goroutine available to
normal cleanup; the session intent is never removed or reused. A crash between
Start and child identity retention remains UNKNOWN, not proof that no child ran.

Terminal session records commit the exact launch/child evidence digest. Missing
bindings can be closed only by the original backend after its owned child waits;
they cannot establish independent crash recovery. Missing, extra, malformed or
changed evidence invalidates the retained closure. Child directories are bounded
to the four expected files. A prepared process witness fixture retains an actual
owned child identity, closes its inherited lifetime pipe, waits for that child,
and checks terminal evidence tampering refusal. It remains unexecuted and is not
an SSH/provider/workflow qualification. Full crash qualification remains
outstanding; the prepared gate is described below.

## Prepared explicit crashed-session closure

ReconcileCompletionPreflight now examines a strictly validated unfinished tail
after the existing fence and quiescence sequence. Earlier sessions must already
have valid closure, and the tail must match the current policy and custody. The
kernel must report the session process and every requested, bound child as GONE,
REPLACED or PREVIOUS_BOOT. PRESENT and observation errors refuse closure. A launch
without a retained child identity always refuses; a missing socket is never used
as absence evidence. No session is adopted and no launch is retried.

While retaining the reservation, recovery rechecks provider pause, stopped guest,
empty containers and all admitted provider repositories, then repeats pause,
custody, immutable evidence and kernel-absence checks. Only then may it retain a
terminal record with basis `kernel-absence-and-quiescence`; normal owned-child
closure uses `owned-wait-and-quiescence`. Release still follows the existing
explicit reconciliation path. These fixed basis labels describe performed checks,
not an external qualification receipt or permission to enable scheduling.

Prepared fixtures refuse live-session recovery before provider access and use an
owned process witness to distinguish live/absent kernel state while refusing an
unbound child launch after parent exit. They remain unexecuted. Real orphaned SSH
children, interruption at every write boundary, guest/provider races and the full
success path still require qualification. Ordinary ReconcileFence remains
destructive; this closure protocol does not solve active-work preservation or the
owner-removal-to-terminal-reconciliation-record crash gap.

## Prepared pre-exec SSH gate

Both SSH children now start as a bounded internal worker-transport-child helper
through the running runtime executable. The parent retains launch intent with
the exact argument digest, starts the helper with an inherited pipe, retains and
verifies its kernel identity, rechecks custody, then writes one authorization byte
and closes the pipe. Failure closes the gate without authorization while retaining
the owned process handle and Wait goroutine for cleanup.

The helper requires a same-user pipe, exactly one valid byte followed by EOF, and
a maximum 30-second gate wait. It then reads the installed policy, exact retained
owner/session/launch/child binding, verifies its own and its parent's kernel
identity, refuses an already-closed session, matches SSH argument bytes and checks
the installed SSH executable pin before exec. The child record identifies the
pre-exec helper incarnation; exec retains that incarnation, and absence checks do
not confuse an executable change with process death. Parent and SSH environments
remain explicitly constructed without forge credentials.

Prepared gate fixtures cover EOF without authorization, wrong/repeated tokens,
accepted token plus EOF and refusal of a regular-file gate. They remain unexecuted.
They do not qualify the complete helper-to-SSH path, timeout behavior, parent
crashes, exec failures or hostile replacement races. Independent recovery still
refuses missing child bindings; no new absence inference is introduced by the
gate. Supervisor/control-channel lifetime separation remains outstanding.

A further prepared helper-to-exec fixture uses a parent-owned test process and a
pinned harmless script that writes only a scratch marker. It calls the production
ExecWorkerTransport entry point in that process, retaining the actual kernel
child identity before releasing the gate. Cases include authorized execution,
EOF without a token, absent child binding, changed arguments, changed child birth
identity, a closed session, modified executable bytes and changed owner policy.
It asserts no marker before authorization or after any refusal; a process timeout
is explicitly a failure, not refusal evidence. This fixture is unexecuted. It
does not cover production CLI dispatch, the parent's complete OpenTransport path,
actual SSH, provider behavior or independent supervisor lifetime.

## Prepared connection-admission hold

After exact reservation/owner/generation checks, HoldScheduling now closes the
proxy listener before attempting provider pause or processing a retained auth
hold. It clears the listener under the same mutex that proxy uses before adding
accepted connections to the established-stream set. Already registered streams,
SSH command handles and the guest service are untouched. Provider or storage
failure cannot silently reopen admission. A failed close remains HELD_UNKNOWN;
it does not authorize destructive Fence or claim that provider scheduling paused.

Prepared loopback-listener and pipe fixtures cover already-paused success, 401
and 503 responses, refusal of new connections and continued data transfer on an
existing stream with unchanged owner/SSH handles. No SSH process is started by
these fixtures, and they remain unexecuted. Actual gRPC reconnect behavior and
workflow survival require qualification. Serve still does not invoke the hold;
its observer/transport lifetime and shutdown integration remain outstanding.

## Prepared idle parking boundary

ParkDrained composes the one-way scheduling hold with a fresh drain observation.
It retains the host reservation through observation and parking, writes and reads
back a generation-bound park intent, then closes transport and stops the guest
only after the idle proof. It does not repeat the provider pause mutation. It
rechecks stopped-service/container/provider quiescence, pause and custody, closes
the owned transport session, then retains a private HELD_IDLE readback. Neither
the owner claim nor reservation is released. Any failure leaves the result held
or unknown and cannot justify release or re-enable.

Legacy Fence now calls factored transport/service-stop helpers with its existing
ordering and behavior. The new parking boundary does not call Fence. Prepared
Linux fake-SSH/provider fixtures exercise idle parking and provider-active,
container-active and pause-lost refusals, with original owner bytes retained and
existing pipe/service untouched on pre-parking refusal. Idle closure requires EOF,
not a read timeout. These fixtures are unexecuted and do not prove real workflow
survival. Serve still does not call this boundary: the independent supervisor and
control-channel integration remain required before C1/F14 can be considered done.

## Known active work versus unresolved observations

Provider inventory now has a distinct owned-execution-active result. Running and
pending summaries require matching positive pipeline identity, commit, state and
rerun count in detail. The active classifier requires unique workflow IDs, exact
pipeline linkage, consistent timestamps and assignment of every nonterminal
assigned workflow to this worker. Unknown states, foreign assignments, missing
workflows and inconsistent evidence remain unresolved. Assigned pending work can
be known active before any container exists.

A known active repository does not end the inventory: remaining repositories and
pages are inspected, and any uncertainty overrides the active classification.
Only a complete bounded scan may return the distinct active result. ParkDrained
reports DRAINING for that result without stopping transport/service. Other errors
remain held/unknown. Prepared attribution and multi-repository TLS fixtures are
unexecuted. This supplies a classifier for a future bounded observation loop;
it does not introduce automatic retries or relax authentication/storage holds.

## Prepared bounded drain episode

An explicitly configured v2 worker policy may now pin drain_observation limits:
1–120 attempts, a 1–60 second interval and at most 3600 elapsed seconds. Omission
preserves existing policy bytes and does not enable this behavior. DrainOwned
retains a single-use generation/owner/policy/time-bound episode before any drain
attempt. Any existing episode, including one interrupted before result retention,
refuses another invocation; restart cannot silently reset the budget.

The bounded loop invokes ParkDrained again only for its exact DRAINING plus
owned-execution-active result. Authentication refusal, unknown evidence, changed
custody, cancellation and budget exhaustion stop observations while retaining
custody. The result is privately retained and strictly read back. A lifetime mutex
prevents reservation or owner release during the episode, including timer waits.
Returning HELD/HELD_UNKNOWN does not authorize Fence, transport cancellation or
release. The caller must preserve its independently owned transport lifetime.

Prepared fixtures cover active-to-idle, budget exhaustion, immediate auth/unknown
refusal, cancellation, changed custody and a durable episode that cannot restart
after 401. They are unexecuted. This loop is not yet connected to Serve or a
supervisor control channel, and it does not add retries for storage deadlines or
other uncertain observations. Those integration and qualification requirements
remain outstanding.

## Prepared supervisor control listener

The local supervisor-control component exposes only status and hold, bound to the
exact custody generation. Startup requires the installed v2 drain policy, held
reservation, matching owner and the generation's creating kernel process. This
starts the initial supervisor listener; it does not authorize a later process to
adopt transport or a retained claim. A private descriptor binds owner, process and
socket. Existing socket paths are refused, not replaced or deleted on startup.

Requests use strict bounded JSON and kernel peer identity with matching host UID
and runtime executable path. These are host control fences, not organization
principal authorization or independent executable qualification. There are eight
concurrent connection slots and two-second network deadlines. Status does not
contact providers. Hold retention precedes notification and acknowledgement;
duplicates preserve the original requester and do not notify twice. A same-process
listener restart observes a retained hold. Client disconnect cannot cancel worker
transport. Shutdown closes only this listener and unlinks only the same socket
inode, retaining descriptor and request evidence.

Prepared private Unix-socket fixtures cover status, invalid/ambiguous/wrong-generation
requests, durable hold acknowledgement, duplicate notification refusal, retained
request after listener restart and preservation of a replacement pathname. They
remain unexecuted. The component is not yet started by Serve, and its notification
is not yet connected to the bounded drain episode. No live listener was started by
preparing this source; supervisor lifetime integration and qualification remain.

The prepared client is exposed as `zeo ci worker supervisor-status` and
`zeo ci worker hold`, with the existing runtime-root and plan flags. It reads no
provider credentials. It requires the exact retained owner/descriptor, private
socket directory and owner-only socket, checks the server's kernel incarnation
before connecting and its kernel peer identity on the connected socket, and
refuses pathname replacement. The bounded exchange accepts only the expected
generation/schema/state. A hold acknowledgement also requires the durable request
readback. A lost or malformed reply is UNKNOWN and is never resent automatically.
Missing servers are refused without starting a replacement.

Prepared Unix-socket client fixtures cover status, hold, unsupported operations,
missing server and a retained hold whose reply is deliberately dropped, with no
second connection. They are unexecuted. The CLI does not start the still-unwired
supervisor; production Serve integration remains required before these commands
can control a running worker from the new implementation.

### Prepared Serve integration: supervised drain lifetime

For a v2 policy that explicitly configures `drain_observation`, `ServeWorker`
now opens the retained supervisor control endpoint after claiming custody.
The transport context belongs to the Serve frame and survives cancellation of
its observation context. A hold request, observation cancellation, or an error
after control establishment enters the single persisted drain episode.
Validated continuing active work publishes DRAINING. HELD_IDLE is published
only after the episode result and admission record have been retained.

Verified idle closes the control endpoint and releases the host reservation,
but keeps the durable owner for explicit reconciliation. HELD or HELD_UNKNOWN
keeps the Serve frame, reservation, transport context and control endpoint
alive. Further hold requests do not reset or retry the spent episode. There is
no resume or explicit retry control operation in this slice; recovery from an
unresolved episode still needs the separately authorized recovery procedure.
Policies without drain observation keep the legacy shutdown path. This is
prepared source, not an installed-policy cutover or runtime qualification.

Prepared admission fixtures cover observation cancellation, explicit hold and
an enable error, checking transport lifetime through drain, one startup fence,
reservation release only after idle, and retained ownership. They have not been
compiled or run. Process-isolated unknown-state lifetime, reconnect behavior,
real process death, storage failures and provider/guest interruption still need
qualification in a named authorized venue. The synchronous unresolved wait is
intentional; it must not be replaced with a detached goroutine or a timeout
that falls into destructive cleanup.

Prepared subprocess lifetime witnesses now cover HELD and HELD_UNKNOWN after
observation cancellation. The parent owns a bounded child test process and
reaps it; the child retains the actual Serve frame and responds to three
successive hold challenges. Each challenge checks one drain only, an uncanceled
transport context, no second fence, no reservation or owner release, and an
open control abstraction. Deadline expiry is failure, not proof. These are
prepared, unrun fixtures using an injected backend, not evidence for live SSH,
provider state, durable host reservation, or the production Unix control path.
A separate prepared drain fixture checks that progress cannot publish idle
before final result retention and that progress-record failure stops attempts.

### Prepared hold cancellation during startup

The supervised Serve frame now owns a joined observation watcher. A retained
hold cancels admission before preparation; a hold received during checks or
Enable cancels their observation context, including authentication waits.
Proxy admission checks combine that context with the connection context.
Transport children retain their separate lifetime context. Cleanup cancels and
joins the watcher before taking the admission gate and entering drain, so later
holds belong exclusively to the unresolved-custody frame. A fresh context check
also precedes the provider enable call, and a canceled startup does not publish
ENABLED after Enable returns.

Cancellation is not a rollback of a provider request already transmitted, nor
is hold acknowledgement proof that the provider has paused. Such outcomes still
require the one-way pause/readback and bounded drain path. Prepared fixtures
add hold-during-authentication and retained-startup-hold/watcher-join coverage.
They remain unrun; provider-request races require named-venue qualification.

### Prepared owner release evidence before removal

V2 ReleaseOwnership now requires retained reservation/custody and writes a
strict immutable generation-bound owner-release-ready.json after closed-session
checks, before removing the owner. It binds the exact owner and any reconciliation
target. Record conflict, readback failure, cancellation or absent reservation
refuses removal. The record describes authorization to release, not successful
reconciliation; no inspector may treat its presence alone as completed release.
Legacy v1 release remains unchanged because it lacks a unique generation.

Prepared fixtures cover successful record retention, conflicting evidence,
cancellation and unreserved refusal. Existing generation replacement fixture now
holds a real scratch reservation for release. Tests remain unrun. This preserves
pre-removal evidence across the existing removal-to-RECONCILED crash interval;
read-only recovery of the final outcome and interruption qualification remain
necessary before claiming the full reconciliation crash gap is closed.

### Prepared read-only generation release status

`zeo ci worker release-status --runtime-root ROOT --plan ID --custody-id HEX`
reads one explicit generation's release-ready evidence and owner state. It never
loads provider credentials, reserves storage, removes owners, starts work or
reconstructs a success receipt. It re-reads the documents and installed policy
and reports changing/malformed evidence as UNKNOWN. This is a bounded repeated
read, not an atomic snapshot or proof of which process removed an owner.

States distinguish NO_RELEASE_RECORD, RELEASE_READY_OWNER_RETAINED,
RELEASE_READY_OWNER_ABSENT and RELEASE_READY_OTHER_OWNER_PRESENT. None means
RECONCILED or confers startup/retry authority. A changed installed policy makes
historical evidence unknown until separately reconciled, rather than silently
rebinding it. Prepared fixtures cover those states plus malformed records/owners
and repeated-read nonmutation. They are UNRUN. The final-outcome crash-recovery
protocol and its independent interruption qualification remain incomplete.

Prepared owner release completion evidence: after removing the exact reserved v2
owner and syncing its parent directory, ReleaseOwnership now writes and reads
back an immutable owner-release-completed.json bound to the full release-ready
record digest. Read-only release-status reports release_completed separately
from its current owner observation. A malformed or mismatched completion record,
or the same owner reappearing after a completed release, yields UNKNOWN.
Inspection never creates either record. Absence without a completion receipt
remains ambiguous, including a crash after unlink but before receipt retention.
This does not synthesize RECONCILED, authorize replacement admission, or finish
the larger reconciliation crash-recovery protocol. Prepared fixtures cover
successful retention, absent owner without receipt, mismatched receipt,
reappearing owner, and repeated inspection without mutation. Behavioral tests
have not run at this source checkpoint.

Prepared reconciliation finalization now retains a generation-bound
reconciliation-ready marker only after the normal reconciliation's fence,
quiescence and session-completion preflight. Normal v2 reconciliation uses this
marker, the completed owner-release receipt, and an immutable reconciliation
outcome before writing its RECONCILED observation. If observation retention is
interrupted, replay reuses the outcome timestamp and observation filename.

`zeo ci worker reconcile-finalize --runtime-root ROOT --plan ID --custody-id HEX`
is an explicit local outcome-recovery operation. It acquires the actual storage
reservation with no expected owner, verifies the exact installed old/incoming
policies and retained generation evidence, and requires owner absence plus a
completed release receipt. It never loads provider credentials, fences, stops,
starts or removes an owner. Missing/malformed evidence, a replacement owner,
policy changes and cancellation refuse finalization. This is not a read-only
inspection: it may persist the final outcome and RECONCILED observation.

The earlier crash interval between owner unlink and release-completion retention
still lacks proof and deliberately refuses this finalizer. Closing that interval
requires retaining the owner itself through an atomic retirement/tombstone
operation, not inferring completion from absence. Legacy v1 ownership retains its
existing reconciliation path. Prepared scratch tests cover interrupted outcome/
observation boundaries and replay, not actual provider or power-loss behavior.

Prepared atomic v2 retirement closes the remaining unlink-before-receipt gap.
Release now uses the platform's rename-without-replacement operation to move the
exact owner file to a generation-specific `.zeo-ci-worker-retired-HEX.json` in the
same storage directory. It syncs that directory, verifies the retired owner and
then retains completion. Existing destinations are never overwritten. Legacy v1
removal remains separate; this does not migrate its custody identity.

Explicit reconciliation finalization may recover a missing release-completion
receipt only from this exact retired owner, the matching reconciliation and
release-ready records, absent active ownership, unchanged installed policies and
the actual storage reservation. It syncs the retirement directory before recording
completion, covering interruption between rename and parent sync. No retired
record means absence is still insufficient. Existing valid historical completion
receipts remain readable. Read-only release-status separately exposes
`owner_retired` and `release_completed`; conflicting or changing retirement evidence
yields UNKNOWN, without repairing any record.

Scratch fixtures exercise inode/byte preservation, non-overwrite destination
collisions, rename-before-sync recovery, missing/foreign retirement proof, malformed
completion refusal, and stable outcome replay. These are deterministic filesystem
boundary tests, not actual power-loss or live provider qualification. Linux runtime
and Darwin cross-compilation still need qualification for this new source.
