# Architect operator reliability commission

Independent engineering commission from Rod, begun 16 September 2026. This session
is not an organizational seat and obtains no authority through the relay.
`ba4e0f0` remains the traceable first increment. This candidate is not ready for
activation or merge.

## Baseline, instructions and ownership

The dedicated clean branch `codex/architect-operator-reliability-20260916` was
fast-forwarded from `27b3202bb422cf345f4d6710e40884919a649e28` to fetched main
`df65a6c714497e45f1b7b7ed8f25824173de0caa`. Scoped GitHub identity is
`matorclawson` / `261499607`, with ambient GH_TOKEN/GITHUB_TOKEN removed and
GH_CONFIG_DIR pointing to the verified profile. Commit identity was independently
checked against GitHub-associated commits; no shared Git configuration changed.
No root or ancestor AGENTS.md was found. Generated seat templates do not turn this
commission into a seat. CONTRIBUTING execution/publication safeguards still apply.

The read-only workspace inventory records 68 worktrees, 75 branches and ten dirty
worktrees at observation time. A checked-out branch marker is not a cleanup
candidate. Existing deployment references, unique commits and uncertain ownership
remain preserved. Principal PR #131 and its worker-admission commitments are
outside this commission. No cleanup, live runtime mutation or shared worker
transition has been performed.

Development execution now uses a dedicated, resource-limited, credential-free
Linux guest on internal storage. See [venue evidence](acceptance/architect-20260916/venue.md).
Publication is separately blocked; see [the exact admission proposal](architect-independent-admission-20260916.md).

## Implementation sequence and actual behavior

The implemented increments cover model-independent observation; explicit
organization/project topology; durable interaction with reconciliation; bounded
provider calls; restricted owned tools; and canonical work/decision/review/outcome
observations. They are working development slices, not a completed live migration.

`zeo architect connect --runtime-root ROOT --organization ORG` verifies the
organization through the runtime and saves a private client locator. Subsequent
`inspect`, `diagnose`, `watch --duration 1m` and `export` use that locator. Multiple
organizations require selection; project context never selects a Principal as the
conversational counterpart. The locator grants no authority. Help precedes
operational identity validation, including legacy `principal --help`.

Observation separates assignment, binding validity, provider call responsiveness,
command state, progress unknowns, freshness, accepted receipts, stop evidence and
external-effect uncertainty. It reads canonical records without model turns.
`diagnose` includes owned-execution command/endpoint associations and declared
resource dependencies when that journal exists. Reading a PID from disk never
reconstructs signalling authority. Missing native-tool ownership remains explicit.
Watch has a finite duration and reports changed projections only. A stale event
is not labelled hung. Client RPCs have a five-second deadline; this cannot terminate
a kernel filesystem stall inside the daemon.

Work packets/dependencies come from the organization journal, using strict
canonical readers rather than rebuilding or trusting the disposable SQLite view.
Operator decisions come from the last atomically committed snapshot, without the
backend transaction lock. Document review facts distinguish proposals from
content-bound submission-authorization records; they do not claim forge approval.
Outcome facts preserve CURRENT/RECONSTRUCTING/AMBIGUOUS semantics and canonical
acceptance references; stale heads are not repaired by inspection. Corrupt cyclic
outcome chains refuse instead of polling forever. Cross-store observations are
not a transactionally consistent global snapshot. Projects with no lifecycle
endpoint are not yet discovered through the scope index.

## Durable conversation

`zeo architect draft` reads bounded stdin; `draft --file PRIVATE_FILE` reads a
private file. `--text` remains compatible but sensitive text need not enter argv.
Draft ends at EOF and never sends. `queue --project PROJECT` captures viewing
context only. `conversation` reads the durable history. Only explicit
`send --authority REF` requests dispatch. Nothing auto-sends on reconnect.

The client fsyncs a message identity, exact authority reference and deterministic
command identity before transport. The runtime admits that exact identity once;
an identical retry only returns existing status, and changed bytes refuse.
A missing reply leaves DISPATCH_UNCONFIRMED. `reconcile` reads canonical command
and receipt evidence without sending. Missing evidence or a timeout preserves the
fence; it never means nondelivery. Accepted Architect text is durably associated
with its command and validated actor receipt. Rejected/mismatched receipts do not
become answers. Command completion still does not prove external task effects.
Legacy messages without enough identity evidence remain explicitly unresolved.

The private store uses nofollow directory-relative access, owner/mode/link checks,
a nonblocking exclusive client lock, bounded documents, atomic rename and file/
directory fsync. Export hashes identifiers, allowlists state values and excludes
conversation, provider text, paths, authority references and raw resource labels.

## Runtime reliability boundary

Production lifecycle injection, polling, late polling, Codex turn observation and
context observation run outside the controller transaction mutex. A timed-out,
noncooperative call keeps its bounded slot until it actually returns. Restarted
uncertain dispatch is held rather than reinjected. This removes that provider
call blocking path, not every storage or startup/shutdown blocking path.

The supported owned-tool path is deliberately narrower: Linux arm64/amd64, pinned
native executable, one process with threads. A kernel seccomp filter prevents
process creation and specified escape/signalling operations. A pidfd fences
cancellation against PID reuse; successful containment plus actual wait/reap is
required for STOP_VERIFIED. Deadlines stop endless helpers. Recovery checks exact
command/endpoint/binding/epoch/incarnation and stop evidence; it grants no replay
or continuation. External effects remain UNKNOWN even after verified exit.

The synthetic provider explicitly delegates to this runner. Native Claude Bash
and Codex tool processes do not, and are **not supervised by it**. Process
containment is not a filesystem/network sandbox; the independently admitted outer
container supplies those boundaries in acceptance. See [execution architecture](architect-execution-boundary.md).

The September 17 increment moves native startup/close outside driver-wide I/O
locks, reserves endpoint and conversation transitions, rejects changed fences and
duplicate conversation owners, and retains failed initialization/stop custody.
Architect inspection exposes native custody separately from responsiveness and
tool-stop proof. Coordinator run fences survive unknown startup/shutdown outcomes;
fresh provider startup refuses an unresolved predecessor controller claim.
Recovery now requires actual provider exit reconciliation before replacement.

Native stdio-driver acceptance uses synthetic app-server processes: one blocks
initialization while another project obtains an accepted response; after recovery
both answer fresh commands. This is stronger than a launch/state-only check but
does not qualify the actual Claude/Codex binaries or macOS kernel behavior.

The next September 17 increment opens the API before independent provider
restoration. Each startup has a cancellation budget; an uncooperative startup
retains its slot and custody without blocking other starts or inspection.
Per-seat readiness gates lifecycle dispatch, while expiry preserves unresolved
execution evidence. Acceptance also retains an admitted work packet, active
attempt, checkpoint and historical heartbeat when its seat fails restoration;
an unfinished handover never becomes accepted merely through restart.

Remaining work includes blocking storage reads during boot, shared supervisor
operations and bounded whole-daemon shutdown. Persistent predecessor-stop
reconciliation still needs a reviewed Operator adapter; do not manually clear a
run claim. Native tools need an admitted broker/cgroup boundary and macOS
qualification. Provider stop now targets the owned process handle rather than
unproven process-group members; native descendants remain unknown. See the
execution-boundary document for separate claims and acceptance limits.

## Staffing and compatibility

`organization.Project` v1 strictly declares Operator/Principal/Master/Sparring.
V2 reserves `@organization` for Operator/Architect and declares one Principal,
Steward and Sparring per project plus zero or more `master:NAME` slots. It adds
scope/cardinality, not invented role duties. Both use the existing binding journal
and lease/supersession fences. Endpoints opt into `binding_schema_version: 2`;
omitted versions remain v1. No second authority store was introduced.

| Existing adapter | Compatibility / staged requirement |
| --- | --- |
| v1 bindings and Principal CLI | Retained; no implicit conversion |
| Production triad admission | Still v1; needs reviewed v2 admission preserving subject/capsule/lease fences |
| Rotation and succession | Still legacy; must preserve exact organization/project/seat and unresolved execution custody before v2 cutover |
| Native team settings | Existing project-plan/provider-choice rules remain; no arbitrary role substitution |
| Work dispatch / Operator device bindings | Existing v1 scope/admission rules remain; v2 needs explicit adapters, not weakened validation |
| Architect interaction | Separate organization endpoint; absent/ambiguous binding refuses send while inspection remains available |

Read-only immutable live endpoint inspection found Principal/Sparring v1 records,
not an Architect binding. It did not fold renewals/transitions and is not a live
health report. No new binding has been installed.

## Incident evidence boundary

Command `lifecycle_2b651717eaeb954864d4` expired with execution outstanding.
All 256 retirement-script samples showed mkdir; the bundle contained no v8
retention log. The poller waited indefinitely for that absent log. Claude's 257
main-thread samples showed openat with an unidentified pathname: no common disk
cause is established. Mounted/writable storage and free capacity prove neither
storage health, retirement nor independent archive storage. Recovery command
`lifecycle_0edadb5f9f641c08641e` established restored communication only. Removed
capacity-lock/worker-owner checks have not been replicated.

## Live cutover and rollback proposal — execution requires approval

Do not activate this candidate. Complete native custody and v2 admission adapters,
qualify exact source and artifacts, and obtain independent review first. Install
only a qualified artifact in a stable versioned release location.

Before approval, record the actual launchd definition, executable digest, provider
custody, canonical bindings, unresolved commands/tools and client state. Confirm
no conflict with the active Principal's worker/admission work. Rehearse on
synthetic state with identical schema transitions. Admit a new organization
Architect through the reviewed route; never rename or transfer the project
Principal implicitly.

Preferred scope is one new Architect endpoint and client. If a daemon upgrade is
required, approval must explicitly cover shared-service interruption: current
launchd Start uses kickstart -k on loaded services. Verify old provider custody
before restoration, then verify a communication-only round trip separately from
any authorization to continue work. A recovered conversation ID is not stop proof.

Rollback selects the prior qualified client/binary only after compatibility and
exclusive custody checks. Never restore old binding files, rewind epochs, clear
uncertain sends or replay commands. If the old binary cannot read v2 safely, roll
back only the client and retain the compatible daemon. Runtime snapshots are
evidence, not permission to overwrite authority. No cutover or rollback ran.
