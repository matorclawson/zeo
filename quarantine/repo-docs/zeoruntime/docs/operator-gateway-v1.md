# Operator gateway and shift plan v1

Created 2026-09-08. Runtime counterpart for org issue641. This describes implemented runtime code; client pairing, Swift transport integration and a real two-Mac/provider acceptance run are separate deployment evidence.

ZEO is a native client connected to a standing runtime. The client captures/transcribes locally, renders native surfaces and keeps drafts and a private last-good cache. The server owns admitted work, the operator's plan, authority, actors, terminals, credentials and effects. Closing a client connection does not stop the runtime or an actor.

The initial transport is an app-managed SSH session with a restricted server command. It carries the versioned operator protocol on stdin/stdout. The existing privileged Unix socket remains host-local. The remote API has no generic native-method proxy, filesystem-path reader, command runner, child activation, credential switch or tmux passthrough.

## Host setup and device boundary

Build with `go build -o /absolute/install/path/zeo ./cmd/zeo`. The commands below are host administration, performed once during deployment; they are not the app's everyday workflow.

1. Start the existing daemon against its intended absolute runtime root. Configure the one operator calendar with `zeo operator configure --runtime-root /absolute/runtime --file /absolute/settings.json`.
2. Enroll a device using `zeo operator enroll --runtime-root /absolute/runtime --file /absolute/device.json`. `protocol/fixtures/operator-v1/settings.json` and `device.json` show shapes, not real production identities or current availability. Supply actual agreed windows, shift ID, expiry, scopes and existing operator binding references. The command neither creates a seat nor logs into GitHub.
3. Bind a dedicated SSH public key to a fixed command and fixed device. For a reviewed installation at the example paths, the key restriction is:

   ```text
   restrict,command="/absolute/install/path/zeo gateway serve --operator-socket /absolute/operator/operator.sock --device rod-client-mac" ssh-ed25519 PUBLIC_KEY
   ```

   The paths above are placeholders. Do not reuse a shell/agent credential. The installed command path and root must be server-controlled. Configure sshd to disable forwarding, PTY, agent/X11 forwarding and user rc execution for this credential; `restrict` covers these in supported OpenSSH. A forced command alone does not disable forwarding. A dedicated Match policy can additionally enforce these restrictions. Set bounded SSH idle/liveness timeouts and connection limits. This implementation does not edit sshd, authorized_keys, firewall or services.
4. The app pins the host key and uses the enrolled device key, requests no remote command and no PTY, disables forwarding and agent use, and opens a session channel. The forced command supplies identity. `gateway serve` rejects a nonempty `SSH_ORIGINAL_COMMAND`. It never uses it as a command. Arbitrary text before a frame is a protocol error, not a banner to skip.
5. On every request the server checks enrollment, current revision, expiry, revocation, scopes and method capability. Revoke with `zeo operator revoke --runtime-root /absolute/runtime --device rod-client-mac`; the next request on an already open connection refuses. Remove/rotate the SSH key through host administration as well. Enrollment changes require the next consecutive device revision. Old operation results cannot be read through a changed device revision; retain the old device/effect journal for host reconciliation before retiring an uncertain operation.

SSH authenticates the key; the fixed command maps it to an enrolled device. A client-supplied `device_id`, operator identity, capsule, GitHub subject or runtime root is not accepted in remote requests.

**The operator connection (ruling r3 on ZEO-RT-SOW-44).** Every seat runs as the runtime's own user, so the runtime cannot trust a same-UID caller as the operator.

A dedicated remote-seat message gateway must run its daemon with
`--gateway-message-only` in addition to `--operator-socket PATH --gateway-user USER`.
The socket then refuses `operator.request` and every other non-message method
before a handler runs, including requests from an otherwise admitted gateway
peer. It admits only `operator.message_gateway`; that handler retains the
existing recipient, session, canonical binding and generation checks. The flag
requires an explicitly configured gateway and `daemon run`. It does not install
an account, SSH policy or socket, and it is not runtime admission. Omitting the
flag retains the existing Operator-device gateway behavior; a message-only
socket cannot also serve Operator-device requests.

- The gateway runs as its own macOS user (`zeo-gateway`), and the key above is authorized only for that user.
- The daemon serves operator methods only on a separate socket, started with `--operator-socket PATH --gateway-user zeo-gateway`. It admits only a peer whose kernel UID is that user's. As a second check, the peer's command name must be `zeo` and it must have an `sshd` ancestor. (Another user's executable path cannot be read without root.)
- `zeo.sock` refuses every `operator.*` method, whoever sends it.
- The socket's directory is created by the operator: owned by the runtime user, group `zeo-gateway`, and not group- or world-writable. The daemon refuses any other directory.
- The gateway binary, its forced command and the gateway user's `.ssh` are root-owned.
- There is no local way to act as the operator: `zeo operator request` is removed. Host recovery reads a stored proposal with `zeo operator track-change`, which is served as `host.track-change` and acts for no one.

The app must verify SSH host identity before sending any private data, store its device key in the client credential facility, and preserve readable cached state as stale when disconnected. No provider key, GitHub App private key, installation token or actor credential belongs on the client. First pairing and host-key changes are explicit setup decisions. No two-host pairing or consumer sandbox qualification is claimed by the source tests.

## Wire format and limits

Each frame is a four-byte unsigned big-endian byte length followed by exactly that many UTF-8 JSON bytes. Maximum frame size is 1 MiB; request params are bounded at 768 KiB. There is one request/reply at a time per channel. Invalid lengths, truncated JSON, unknown envelope fields or framing noise refuse. Do not wrap frames in newline-delimited JSON. stdout is protocol only; stderr must not be presented as trusted work content.

```json
{"version":1,"request_id":"request-1","method":"hello","params":{}}
```

```json
{"version":1,"request_id":"request-2","operation_id":"operator-action-1","method":"plan.propose","params":{"expected_revision":0}}
```

A successful reply has `version`, the same `request_id`, and `result`. A refused reply has `error`, a stable code. `request_id` correlates transport; it is not idempotency. Every mutation requires an `operation_id`, stable across retries. IDs in this gateway are bounded ASCII letters, digits, underscore or hyphen; meeting/action/proposal IDs must also satisfy the existing typed kernel ID format. Domain time values are RFC3339 with explicit offset, never an ambiguous local wall-clock string.

Schema: `protocol/operator-v1.schema.json`. It includes the remote request allow-list, host settings/device shapes, decision, correction, plan, slot and reply definitions and references the existing meeting/document-change schemas. Concrete Go wire types are `internal/operator/protocol.go`, `plan.go`, `operations.go` and `store.go`. JSON fixtures are under `protocol/fixtures/operator-v1/`; their schema validation and a runtime-generated plan are tested in `internal/operator/protocol_test.go`.

The protocol is v1 only. An incompatible request refuses; it is never retried as an older privileged method. Responses expose machine codes such as `operator.denied`, `operator.revision_conflict`, `operator.snapshot_required`, `operator.runtime_unavailable` and `delivery.pull_request_submission_uncertain`. Unclassified backend errors become `operator.backend_unavailable`; paths, raw provider diagnostics and private content are not copied into remote errors.

## Methods and app responsibilities

| Method | Capability | Params and result |
| --- | --- | --- |
| `hello` | read | `{}` → protocol version, stable server/event epoch, operator/device ID, device revision, scopes/capabilities, server time and serving build identity |
| `work.list` | read | `{}` → scoped prepared decision records, observation time and explicit source meaning; these are not live actor/activity counts |
| `events.list` | read, all configured scopes | `{epoch,after,limit}` → ordered events, cursor and head. Limit 1–128. Wrong epoch, future cursor or expired history returns `snapshot_required`. After hello, keep its `event_cursor`, fetch snapshots, then resume events after that cursor |
| `operation.get` | read | `{id}` → this device revision's durable operation, state, result/error and reservation time |
| `plan.get` | plan, all configured scopes | `{}` → current plan, status, eligible/missed decision IDs, next scheduled need, observation and eligibility expiry, availability revision and recorded shift count |
| `availability.update` | plan, all configured scopes | `{expected_revision,shift_id,timezone,valid_until,windows,rest,policy}` → persisted declared availability and freshly proposed plan. It cannot add project scopes or claim calendar-provider authorization |
| `plan.propose` | plan, all configured scopes | `{expected_revision}` → runtime-compiled plan at the next revision |
| `plan.ratify` | plan, all configured scopes | `{plan_id,revision,input_digest}` → ratified exact plan; not effect authority |
| `plan.correct` | plan, all configured scopes | Plan ref plus `correction` → persisted correction and freshly proposed plan requiring ratification |
| `plan.shutdown` | plan, all configured scopes | Plan ref → closed shift, unfinished decisions held, named rest exceptions and explicit absence of new effect authority |
| `presentation.record` | plan, all configured scopes | Plan ref plus decision ID/revision → deduplicated presentation receipt only if eligible at server time |
| `meeting.import` | intake | `{artifact,sha256}` → admitted artifact receipt after exact byte digest, scope, consent/retention and existing admission checks |
| `meeting.get` | read | `{scope,meeting_id}` → actual scoped meeting snapshot, including transcript and grounded understanding |
| `meeting.decide` | decide | Meeting ref plus interpretation/action ID, viewed artifact SHA and CONFIRMED/REFUSED → kernel action decision using the server-enrolled operator binding |
| `change.get` | read | `{scope,proposal_id}` → immutable baseline/proposed bytes and content-bound proposal |
| `change.authorize` | decide | Change ref, existing observation and explicit submission confirmation → existing kernel content authorization plus reviewed base revision |
| `change.submit` | submit | Change ref and `authorization_operation_id` → observed PR receipt or reconciling operation, using the saved authorization result and server-fixed PR metadata |

`read` does not imply `plan`, `decide` or `submit`. The consolidated plan and events require coverage of every configured organization/project to avoid leaking another organization's human schedule. A restricted device can still inspect its scoped work. Resource metadata is scope-checked before loading transcript/content bytes; absent and mismatched resources return the same unavailable result. New action authorization/submission rejects a superseded proposal, although its old bytes remain inspectable.

The server records consent assertions and retention references using the existing meeting kernel. This adapter does not implement a new retention deletion scheduler, interpret a transcript with a new model or assert that imported text is an authorized instruction. A host worker admits grounded understanding and prepares the actual change; the client explicitly confirms understanding and later the external-effect consequence.

The first runtime proof is `TestOperatorGatewayMeetingPlanAndReconciledPullRequest`: actual socket → transcript admission → grounded interpretation → explicit action decision → stored `app/README.md` proposal → automatic plan → ratification → exact change review → explicit authorization → provider reconciliation. The provider in that test is controlled, not a real GitHub account.

For an already stored proposal, host recovery can run `zeo operator track-change --runtime-root /absolute/runtime --proposal proposal_ID`. Newly admitted proposals enter the configured plan through the native proposal handler automatically. Existing local-only installs opt into this projection by configuring operator settings. If a proposal was durably stored but planning failed, the local method reports `proposal_stored_plan_pending`; retry the track operation. The worker need not mint an artificial task row for Today.

## Planning, corrections and quiet time

There is one operator calendar over all configured organizations. Settings name a shift, availability revision, timezone, explicit windows/rest, validity horizon and policy. Empty windows mean no availability. `AUTHORIZED_FREE_BUSY` is an input classification available to trusted host administration; no Google/Apple calendar connector or inferred calendar consent is implemented. The client can provide explicit declared availability through `availability.update`.

The deterministic planner sorts briefing first, then priority, deadline and stable ID. It allocates whole estimated engagement intervals without overlapping another decision or protected rest. Briefings must begin at a declared window boundary. Work that is not ready, cannot fit coherently, exceeds the prepared-decision buffer, was declined or has a matching durable answer gets a named hold. The buffer bounds proposed human engagements; it is not yet a universal actor-production admission controller.

The plan's input digest binds settings, decision revisions/evidence and corrections. Changed inputs invalidate a ratified plan. Simultaneous clients cannot win the same expected revision. Ratification refuses stale evidence, expired availability, backwards time relative to compilation or an already missed slot. Missing a window never approves work or silently moves it into the next one. `plan.get` reports missed decision IDs; the client can request replanning with the current plan revision.

Corrections are DEFER, DECLINE, SUPPRESS or PRIORITY, each against the displayed decision revision and a nonempty reason. DEFER includes a future `until`; PRIORITY includes a 0–100 priority. SUPPRESS is only for MISSING_INFORMATION. The server derives scope, question key and evidence digest. A repeated question with changed evidence or scope is not suppressed. No correction grants effect authority or suppresses a required artifact approval. Recompilation returns a proposed plan, never automatic re-ratification.

Ordinary unsolicited presentation waits for its ratified slot. Only EXCEPTION, BLOCKED_REPAIR or UNCERTAINTY can appear in configured window/rest exception lists. Rest exceptions default empty. Deferral, holds, missing readiness, resolution, stale plans and expired availability still forbid presentation. A quota forecast is not automatically an exception.

Before surfacing unsolicited work, use `plan.get` and obtain `presentation.record`. The eligibility lease ends no later than five seconds, device/availability expiry or the next known scheduling/rest boundary. Apply the server-time offset and a monotonic local deadline; never enqueue a notification to fire later with expired permission. Disconnect/stale cache gives no fresh presentation permission. On-demand user inspection is a separate activity and does not depend on an unsolicited-presentation window. Opening or keeping a surface focused is the app's decision; the server never sends a focus-replacement command.

Shutdown preserves the unfinished work and the old plan. It states that authorized work can continue and unfinished decisions remain held; it makes no unconditional “nothing will need you” promise. Changing to a new explicitly named shift creates a new proposed plan. Re-ratifying revisions of the same shift does not inflate the shift count.

The journal records proposal/ratification, corrections/reasons, presentations, holds in saved plans, decision resolution/supersession and shutdown. `aggregate_metrics_available` only marks the ten-ratified-shift threshold; it is not a computed productivity score or proof of accepted outcomes. Engagement measurement, terminal-departure recording and portfolio-wide controlling reports are not claimed by this protocol. A PR receipt explicitly reports `outcome_accepted:false`.

## Durability and recovery

Operator state is private under `<runtime>/operator`, with a 0700 directory, 0600 files, cross-process file locking, atomic replacement, file/directory fsync and a stable epoch. State includes devices, current/retained plans, corrections, presentation receipts, unique shift ratifications, events and operations. Symlink/nonprivate files refuse. The current implementation has a 32 MiB state limit and keeps the latest 4096 events; it refuses instead of discarding idempotency history to make room. Archival/migration for indefinite fleet history is a subsequent storage concern, not an implemented automatic purge.

Before backend work, an operation reservation binds device ID/revision, operation ID, method and canonical payload digest. A changed payload under an existing key refuses. Completed operations replay the original result. A timeout or broken transport can mean an operation was committed: reconnect and query its original ID. Never manufacture a new ID because a reply disappeared.

GitHub submission uses the existing durable effect journal. A submission with an uncertain result stays RECONCILING. Retry the same operation; the effect kernel observes provider state before any effect and, once submission was marked uncertain, will not blindly open another PR. Saved content, authorization and server-fixed metadata reconstruct the request. Every new submission/reconciliation also checks the current operator binding. The gateway returns the receipt, not the internal intent containing a second copy of private content. It marks the human review decision resolved only after the PR is observed; organizational acceptance remains separate.

Host readback after an app disconnect remains possible through the journal. The gateway itself does not own an actor process, a tmux session, a runtime service or an execution lease. SSH idle/disconnect closes only that interface. Server-side provider calls have a 30-second budget; local forwarding has a 40-second response budget. A slow channel receives backpressure rather than an accumulating server queue.

## Verification and remaining integration

Run `go test -race ./internal/operator ./internal/service ./internal/meetings ./cmd/zeo` and the repository's `make verify` gate. Relevant tests include cross-org scheduling with the same project name, explicit DST offsets, zero/coherent availability, rest/deferral/suppression, changed evidence, scope/expiry/revocation, stale/two-client revisions, interrupted operation recovery, superseded content, provider uncertainty, schema parity and a killed/reconnected gateway subprocess while the runtime socket survives.

The subprocess test runs the real gateway CLI against a private local API and durable store; the service integration test runs the real coordinator meeting/effect handlers. Neither is an SSH connection between Rod's two Macs. Complete deployment acceptance with the client app and pinned/restricted SSH credential, then a real meeting/dictation, actual reviewed README proposal and exactly one observed GitHub PR after reconnect. App-close actor continuity and the visual/focus/notification behavior require that integrated run.

This delivery implements the immediate R1/bounded-R2/R3 runtime seam from the committed issue641 counterpart. It preserves the existing capacity work. General project provisioning, interactive remote console control, federated corpus-board discovery, calendar adapters, complete long-term task/account rotation and business controlling remain explicit R4/R5 work. None is advertised as a remote method or inferred from a connected device.
