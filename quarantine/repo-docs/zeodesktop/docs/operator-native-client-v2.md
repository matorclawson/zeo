# Native Operator client — revision 2

Created 2026-09-09. Supersedes revision 1 with current-work filtering and separately
granted console geometry. Implementation record for the unified Operator commission,
issues 614 and 641. Native visual acceptance and real provider deployment are
separate from the automated checks described here.

`app/Operator` contains the native client, shared work state, Today/day/week,
meeting intake and understanding, artifact decision, history, summon, Calendar
access and contextual console. `app/ZEOPlayground` retains the local meeting alpha
and a separate console diagnostic. Build with `make verify-operator-shell`.

## Connection

Settings imports a JSON file issued during runtime enrollment. A local connection
uses an absolute executable and root and an already enrolled device:

```json
{
  "mode": "local",
  "executable": "/absolute/path/to/zeo",
  "runtimeRoot": "/absolute/runtime",
  "deviceID": "enrolled-device",
  "serverID": "the-runtime-epoch-from-enrollment",
  "operatorID": "the-enrolled-operator"
}
```

A remote connection uses `mode: ssh`, `host`, optional `port`, `identityFile`,
`knownHostsFile`, `serverID` and `operatorID`. Key and known-hosts paths are absolute.
Enrollment and the restricted SSH server command follow
[the gateway contract](operator-gateway-v1.md). Importing a connection does not
create a seat, authenticate GitHub or change SSH server configuration.

For the operator's multi-device arrangement (App on the iMac, operational Runtime on
ENG-UK, terminals on multiple hosts), see
[App, Runtime and local content](distributed-app-runtime-and-content.md).
The existing ENG-UK loopback development route does not establish that deployment.
The SQLite reading trial provides a local projection; authenticated remote org
synchronization and distributed terminal attachment remain separate owner interfaces.

The client disables SSH configuration files, agent use, forwarding and terminal
allocation, requires strict pinned host checking and requests no remote command.
Each non-hello request first verifies the enrolled runtime through hello. Frames
are bounded and request-correlated. Stderr is never interpreted as trusted content.
Local mode retains the existing same-user host trust boundary.

The private cache is under `~/Library/Application Support/Zeo/Operator`, with a
0700 directory and 0600 files. Connection identity binds cached records. Canonical
operation payloads keep stable IDs, confirmation times and import intents across
restart. Completed PR receipts can be recovered from the runtime journal after a
client crash. A revoked enrollment or changed runtime identity stops automatic
retries. Installing the corrected enrolled connection explicitly resumes them.

## Interaction and truth

Today reads `work.list` and `plan.get`; it does not derive actor progress from
terminal activity. Plan ratification, correction and shutdown use exact revision
and input-digest references. A missed or stale plan can be proposed afresh. An
explicit artifact decision separately authorizes the viewed content and submits
through the runtime's existing effect journal. Success requires its
`PULL_REQUEST_OBSERVED` receipt, not a transport acknowledgement or agent turn end.

The five-second server eligibility lease applies to unsolicited presentation.
User-initiated inspection and decisions are independently revalidated by the
gateway. This client does not schedule background notifications from cached leases.
Shutdown states only that the shift is closed and unfinished decisions are held;
it does not invent an unconditional next-contact promise.

Calendar uses Apple's EventKit permission flow. Only busy appointments appear;
canceled and explicitly free events are excluded. “Keep these appointments clear”
subtracts observed busy time from existing declared windows and submits a proposed
availability revision. Missing calendar coverage refuses; empty availability stays
empty. This is an explicit availability snapshot, not continuous runtime-provider sync.
Already-authorized local Calendar reads refresh automatically after reopening.

Option-Space registers an OS hot key to summon the native window. Command-K,
Command-F, Command-Shift-D and Escape provide local navigation. Summon is a bounded
text command resolver over available records; it is labelled as text with the
microphone off and cannot authorize effects. Meetings separately opens the existing
local microphone/system-audio capture and recording-file transcription engine.
Saved source and record bytes are verified against their integrity manifest before
the person selects the receiving organization and explicitly imports them. Captured
meeting identity and start time survive this handoff. Starting Today never opens the
Documents-backed library or requests recording permission.

Development Details shows admitted local consoles. Switching seats clears the
previous screen before another capture arrives. Revocation, replacement, expiry
and transport failure remove the displayed screen. Closing a view never kills a
session. Shared panes retain their source grid and local scrolling. A separate explicit
[geometry grant](console-geometry-v1.md) enables Fit window for exclusive windows,
with a kernel-authenticated owner and confirmed source redraw. No input capability
is granted by observation or size ownership.

Rod and David examples use the same native views and are explicitly labelled in
the window. They never persist into live work. The examples qualify navigation and
composition, not provider behavior or consumer comprehension.

## Verification

`make verify-operator-shell` runs compiled Swift client tests, builds the existing
native resources and produces a signed `Zeo.app`. Tests exercise mismatched runtime
and request identity, malformed framing, offline cache, revoked enrollment, stable
authorization/submission retries across restart, observed receipts, example/live
separation, calendar subtraction and SSH option refusal. The existing renderer
tests cover all source-grid corners, cursor-only updates and blocked terminal
effects. `make verify` remains the repository gate.

The private org proof instrument also runs the compiled Swift client against a
configured real Go daemon and gateway, then confirms the runtime survives client
disconnect. This local check is distinct from a real two-Mac SSH pairing, Calendar
permission granted by the operator, a real meeting-to-README-to-GitHub receipt, and
the native keyboard/pointer/screenshot walkthrough. Those deployment and perceptual
receipts must be filed before claiming end-to-end acceptance.


## Recorded provider qualification

On 2026-09-09 the production Swift state model admitted the actual written Operator
commission, confirmed its grounded understanding, ratified the runtime plan and
submitted the reviewed README through the runtime. GitHub observed
[PR 103](https://github.com/rodriveracom/zero-employee/pull/103), authored by
`app/zeo-delivery`. Its provider bytes matched the reviewed content digest. Replaying
the same submission after client restart yielded one PR, one operation and one
history entry. Principal acted under the Operator's explicit outage delegation in
an isolated enrolled runtime; no standing organization runtime was changed.

This qualification is a real provider effect. It is not recorded meeting audio,
a personal Rod click, a native screenshot walkthrough or outcome acceptance.
The original receipts live with SOW 36 in the private org review evidence.
