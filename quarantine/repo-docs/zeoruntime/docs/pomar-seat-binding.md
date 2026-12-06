# Pomar session binding foundation

The lifecycle store can retain a Pomar environment, workspace, session,
incarnation and scoped-access identity for one organisational endpoint generation.
Reopening returns the original mapping. A different target cannot replace that
record, and a successor mapping requires an explicit generation transition.
Writes share the existing endpoint run fence with generation transitions.

The development transport is a controller colocated with Pomar's existing
service owner, using its public owner-only Unix HTTP interface. The
`internal/pomaragent` client checks the socket's local owner and private parent,
refuses redirected paths, and bounds replies. It has no remote listener, login,
environment replacement or permanent service configuration operation. Native
macOS drivers and production admission retain their existing paths.

The client implements the `pomar.agent/v1` wire contract recorded with Pomar
source `e473757a8ff946cbf95cbc9e637d261f6fa071e9`, retained at private records head
`5125bcea58112da2c108bf2483c01104a1c013e1` (org PR771). `SubmitOnce` makes one
submission; its caller must retain the task and enter lifecycle dispatch before
calling it. The client disables redirects and replay and does not retry a lost
reply. `Inspect` reads that original operation and checks its ID, incarnation,
input digest and state. Only an explicit current-journal refusal naming the
original session and incarnation establishes absence in that journal snapshot.
An earlier in-flight submission may still commit afterward; absence does not
establish that it was never injected. Other missing or failed replies remain
unknown. Neither inspection result releases a held lifecycle command or
initiates another submission.

`InspectSession` verifies the exact environment, workspace, session, incarnation,
scope, contract, authentication and adapter version in the retained map.
Provider/model/version and capability fields record observations; they are not
organisational delegation. The current public session reply does not independently
report the model, so this client does not claim to verify the model selection.

Reconnection preserves a surviving incarnation;
replacement separately requires effective workspace/action revocation and ZEO
message-authority fencing. Retained predecessor mappings remain readable as
history and never authorize an action by themselves.

Execution acceptance, authenticated recipient acknowledgement, completion and
responsible-seat acceptance remain separate facts. Existing durable messages and
external supervision will serve the integration. Guest acceptance follows the
standalone Pomar workflow; storage tests do not prove guest execution.

The controlled Unix-socket regression persists acceptance, drops the submission
reply, and inspects the original operation with a new client. It proves one POST
and repeated read-only inspection, not normal supervisor recovery or a real
guest run. The development route described below connects lifecycle dispatch,
durable task intent, event/result handling and existing authenticated delivery.
Pomar's original failed-launch incarnation remains held until execution fencing
is established; it is not replaced based on process absence. The standalone
guest acceptance and an explicitly bound development route precede the live seat
exercise. No new inbox or heartbeat is introduced.

## Bounded development recipient decision, 2026-10-05

Rod adopted the council's bounded RT assignment on October 5. This is an
Operator-authorized bootstrap decision, not runtime admission or a transfer of
LEDGER's seat, records or worktrees. The selected recipient is the existing
contract identity **`pomar`**, `instance_id: pomar`, `seat_type: stream`, in the
organisation's named Architect message context. It reuses the agreed gateway
contract rather than deriving a recipient from a provider session name. The
LEDGER agreement is [#734, 5957863951](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-5957863951);
the bounded delegation is [the council's October 5 ruling](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-5996036137),
adopted by Rod after [the concrete packet](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-5996976964).

The recipient's authenticated message route is the existing restricted SSH
forced command for seat `pomar`, through `zeo-gateway` to
`operator.message_gateway` on `operator.sock`. Inbox, acknowledgement and answer
retain their existing meanings and token-on-stdin format. The separate provider
route remains the controller colocated with Pomar's owner and its private Unix
HTTP interface. This selection does not provision a key, register a live
instance, start a provider session or assert that either deployment is ready.

The required immutable association binds the same organisation, recipient,
relay instance and lifecycle endpoint to **both** lifecycle generation/lease
and message-session generation, plus the retained Pomar environment, workspace,
session, incarnation and scope. The two generation counters are independently
issued and need not equal each other. Before first dispatch, the admitted
endpoint and lease, exact retained Pomar session and current message session
must each match that association. Gateway acknowledgements and answers must
still verify the current message-session token. A change to either generation
requires an explicit successor association and predecessor fencing; it cannot
silently overwrite the original mapping or authorize a retry of uncertain
provider work. No live generation pair is claimed by this document.

The ZEO-RT recovery seat is responsible for recording result disposition for
this one development exercise through ordinary RT records and review. Retain
the original post, command, Pomar operation/input digest/incarnation, stable
answer operation/body digest and bounded diff/test evidence references. Record
the explicit review decision and its authority, including an unresolved
disposition when evidence or authority is missing. Provider acceptance,
provider finish, recipient acknowledgement, answer and organisational
acceptance remain separate facts. Reserved Operator decisions remain Rod's.

The owner records its complete association with `zeo actor pomar bind
--runtime-root ROOT --file ASSOCIATION`. The JSON object contains `endpoint`
(the full canonical lifecycle endpoint, including schema-v2 declaration,
model and explicit relay instance) and `binding` (the retained Pomar mapping).
The command requires an explicit independent root. The daemon's trusted run-only
socket selection, current canonical binding, named relay, existing live message
generation and the exact owner-socket session must match. The command returns
the immutable mapping without any token. It does not allocate or resume a
provider, claim a process, submit a task or manufacture message authority.
Actual independently issued identities and generations must be supplied; do not
copy fixture values. Normal durable message admission and supervision perform
subsequent delivery. A partial endpoint write before the mapping remains
undispatchable until the same association is recorded; a different mapping
cannot overwrite it or authorize an uncertain operation retry.

`zeo actor pomar activate` with the same file first records/checks that exact
association, then calls existing endpoint registration with the complete
endpoint. For Pomar, registration claims this controller's incarnation and only
inspects the retained session. It does not start or resume a native provider or
submit a task. Another controller's unresolved claim refuses; a new controller
identity is not proof of predecessor departure. The delivery and reopening
fixtures exercise this actual controller fence as well as canonical binding.
Recording an identical association on a disconnected endpoint leaves it
disconnected. Explicit attachment may inspect that exact retained session before
normal registration restores active state. Injection and polling still require
active authority; attachment does not release or replay a held command.

The selected development route uses the existing `message-delivery:`
admission, queue and supervisor. `PomarBinding` optionally retains the distinct
message-session generation and explicit `pomar` relay instance; old provider-only
maps remain readable but cannot authorize this route. Every dispatch checks both
current authorities and the exact retained provider session. The existing owner
socket is selected through the explicit run-only `--pomar-development-socket`
startup option. An absent or unusable socket refuses; it never launches a native
Codex replacement for a Pomar endpoint. No request can supply that socket path.

Task input is durable before one POST. Interrupted dispatch remains HELD and the
normal supervisor only inspects its original operation. A journal-absence
snapshot does not permit replay. Accepted turns reconnect by the retained task,
native thread/turn and incarnation, checking the bounded event journal before
parsing the actor's existing lifecycle receipt. Provider result/diff evidence is
retained locally with disposition **UNRESOLVED**, assigned to RT for review;
provider finish is never organisational acceptance. Acknowledgement and stable
answer still come from the authenticated gateway, with no token in task text.

For an associated Pomar endpoint, local inbox/ack/answer commits hold the existing
lifecycle run fence and message-session fence through the message-log operation.
Either generation ending therefore refuses the predecessor. The two counters
need not equal each other. Repeated silence observations retain their first
timestamp and use the associated message generation. The supervisor never
restarts a provider because a deadline or lease elapsed. Provider shutdown and
replacement refuse until actual workspace/action fencing is supplied; native
process absence is not substituted for that proof.

These are source and controlled Unix-socket proofs, not a live Pomar guest or
installed-runtime claim. Gateway provisioning, confirmed Pomar workspace/action
fencing and runtime installation/admission remain independent prerequisites.
The current e7 artifact excludes these later client changes; they need their
own qualified release.
