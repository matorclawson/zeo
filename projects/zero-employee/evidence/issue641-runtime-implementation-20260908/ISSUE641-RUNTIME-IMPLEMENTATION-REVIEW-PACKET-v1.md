# Issue641 complete runtime implementation review packet

**Created:** 2026-09-08 · **Status:** IMPLEMENTED, integration acceptance pending

Runtime code commit c86fde3; published branch head 56781273028b375dda54dcd83111fd6478b8dc1e. Base origin/main f4c9a129d0ffa991a07f87fb35848f9bca633951 includes merged PR97. A merge-only commit preserves the prior b2c03d5 recovery checkpoint; it changes no files. This packet contains the full implementation documentation, changed-file bodies, directly used kernel context, exact diff and test evidence so a reviewer needs no repository access. Fixtures are examples, not production organizations or actual provider effects.

The implementation covers the immediate operator gateway and bounded shift-plan/meeting-review runtime seam for issue641. Client pairing/Swift transport and a real two-Mac/real-provider acceptance run remain explicit integration work. General project provisioning, remote interactive consoles, all fleet rotation and controlling reports remain the existing R4/R5 program, not falsely completed here.

Validation: make verify exit 0; 1156 Python tests passed and one existing skip; Go vet/race/crash gate passed. Separate compiled CLI plus real coordinator canary passed dropped-reply/restart/revocation checks on a disposable local runtime. No SSH configuration, live actor or actual GitHub PR effect was exercised by these tests.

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
   restrict,command="/absolute/install/path/zeo gateway serve --runtime-root /absolute/runtime --device rod-client-mac" ssh-ed25519 PUBLIC_KEY
   ```

   The paths above are placeholders. Do not reuse a shell/agent credential. The installed command path and root must be server-controlled. Configure sshd to disable forwarding, PTY, agent/X11 forwarding and user rc execution for this credential; `restrict` covers these in supported OpenSSH. A forced command alone does not disable forwarding. A dedicated Match policy can additionally enforce these restrictions. Set bounded SSH idle/liveness timeouts and connection limits. This implementation does not edit sshd, authorized_keys, firewall or services.
4. The app pins the host key and uses the enrolled device key, requests no remote command and no PTY, disables forwarding and agent use, and opens a session channel. The forced command supplies identity. `gateway serve` rejects a nonempty `SSH_ORIGINAL_COMMAND`. It never uses it as a command. Arbitrary text before a frame is a protocol error, not a banner to skip.
5. On every request the server checks enrollment, current revision, expiry, revocation, scopes and method capability. Revoke with `zeo operator revoke --runtime-root /absolute/runtime --device rod-client-mac`; the next request on an already open connection refuses. Remove/rotate the SSH key through host administration as well. Enrollment changes require the next consecutive device revision. Old operation results cannot be read through a changed device revision; retain the old device/effect journal for host reconciliation before retiring an uncertain operation.

SSH authenticates the key; the fixed command maps it to an enrolled device. A client-supplied `device_id`, operator identity, capsule, GitHub subject or runtime root is not accepted in remote requests. A local process running as the runtime owner retains host trust and could invoke host administration; this gateway does not turn same-UID local processes into isolated tenants.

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


## Complete source: .release/operator-gateway-shift-plan.md

SHA-256: 65cddc7bcf2e84c3e1fd3d53b5ff796f79372cf455380227c1397ca90b5d18f6

```text
---
kind: minor
---

Add a scoped operator gateway over framed stdio, with host-enrolled devices,
revocation, durable operation replay and resumable event cursors. Add runtime
shift planning, remote declared availability, revision-bound ratification and
corrections, protected rest and quiet shutdown. Connect actual meeting artifacts
and document reviews to the plan and existing GitHub effect reconciliation.
Publish the v1 schema, fixtures and restricted SSH deployment contract. Client
pairing and real two-Mac acceptance remain deployment work.

```


## Complete source: cmd/zeo/main.go

SHA-256: ec6a43105f7042da5bacbb3c886dd12c41040554863ea0dc1bd888da5ebb3b1f

```text
package main

import (
	"context"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"os"
	"os/signal"
	"path/filepath"
	"strings"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/migrate"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/service/launchd"
)

func main() {
	if err := run(os.Args[1:]); err != nil {
		fmt.Fprintln(os.Stderr, "zeo:", err)
		var commandExit commandExitError
		if errors.As(err, &commandExit) {
			os.Exit(commandExit.code)
		}
		os.Exit(1)
	}
}

func run(args []string) error {
	if tool := filepath.Base(os.Args[0]); tool == "git" || tool == "gh" {
		return terminalTool(tool, args)
	}
	if len(args) == 0 {
		return errors.New("usage: zeo daemon <run|install|start|stop|status>")
	}
	switch args[0] {
	case "operator":
		return operatorCommand(args[1:])
	case "gateway":
		return gatewayCommand(args[1:])
	case "daemon":
		return daemon(args[1:])
	case "debug":
		return debug(args[1:])
	case "migrate":
		return migrateCommand(args[1:])
	case "organization":
		return organizationCommand(args[1:])
	case "actor":
		return actorCommand(args[1:])
	case "console-view":
		return consoleViewCommand(args[1:])
	case "terminal":
		return terminalCommand(args[1:])
	case "operations":
		return operationsCommand(args[1:])
	case "capacity":
		return capacityCommand(args[1:])
	case "autonomy":
		return autonomyCommand(args[1:])
	case "capability":
		return capabilityCommand(args[1:])
	case "knowledge":
		return knowledgeCommand(args[1:])
	case "delivery":
		return deliveryCommand(args[1:])
	case "ci":
		return ciCommand(args[1:])
	case "evaluate", "persist-authorization", "prepare-merge", "certify-post-merge":
		return governanceCommand(args)
	case "--version", "version":
		fmt.Println("zeo-go unit2a")
		return nil
	default:
		return fmt.Errorf("unknown command %q", args[0])
	}
}

func actorCommand(args []string) error {
	if len(args) < 2 {
		return errors.New("usage: zeo actor <admission|session|endpoint|control> <prepare|allocate-codex|launch|status|list>")
	}
	switch args[0] + "." + args[1] {
	case "admission.reserve":
		flags := flag.NewFlagSet("actor admission reserve", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute secret-free production reservation request")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission reserve requires absolute --runtime-root and --file")
		}
		request, err := lifecycle.LoadProductionReservationRequest(*path)
		if err != nil {
			return err
		}
		if request.RuntimeRoot != *root {
			return errors.New("actor admission reserve runtime root mismatch")
		}
		return callActor(*root, "lifecycle.admission.reserve", request)
	case "admission.prepare":
		flags := flag.NewFlagSet("actor admission prepare", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute secret-free production triad admission plan")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission prepare requires absolute --runtime-root and --file")
		}
		plan, err := lifecycle.LoadProductionAdmissionPlan(*path)
		if err != nil {
			return err
		}
		if err := plan.VerifyCodexAllocation(); err != nil {
			return err
		}
		if plan.RuntimeRoot != *root {
			return errors.New("actor admission prepare runtime root mismatch")
		}
		if err := plan.VerifyReservation(); err != nil {
			return err
		}
		data, err := json.Marshal(plan)
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "admission.apply":
		flags := flag.NewFlagSet("actor admission apply", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute independently reviewed production triad admission plan")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission apply requires absolute --runtime-root and --file")
		}
		plan, err := lifecycle.LoadProductionAdmissionPlan(*path)
		if err != nil {
			return err
		}
		if plan.RuntimeRoot != *root {
			return errors.New("actor admission apply runtime root mismatch")
		}
		return callActor(*root, "lifecycle.admission.apply", plan)
	case "session.allocate-codex":
		flags := flag.NewFlagSet("actor session allocate-codex", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		allocationID := flags.String("allocation", "", "exact codexallocation idempotency identity")
		worktree := flags.String("worktree", "", "absolute worktree for the fresh Codex thread")
		approvalPolicy := flags.String("approval-policy", "", "explicit Codex app-server approval policy")
		sandbox := flags.String("sandbox", "", "explicit Codex app-server sandbox mode")
		requestedAtText := flags.String("requested-at", "", "exact RFC3339 allocation intent time")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *allocationID == "" || !filepath.IsAbs(*worktree) || *approvalPolicy == "" || *sandbox == "" || *requestedAtText == "" {
			return errors.New("actor session allocate-codex requires --allocation, --requested-at, --approval-policy, --sandbox, and absolute --worktree")
		}
		requestedAt, err := time.Parse(time.RFC3339Nano, *requestedAtText)
		if err != nil {
			return errors.New("actor session allocate-codex --requested-at must be RFC3339")
		}
		intent := lifecycle.CodexAllocationIntent{SchemaVersion: lifecycle.SchemaVersion, AllocationID: *allocationID, Worktree: *worktree, ApprovalPolicy: *approvalPolicy, Sandbox: *sandbox, RequestedAt: requestedAt.UTC()}
		return callActor(*root, "lifecycle.codex.allocate", intent)
	case "endpoint.launch":
		flags := flag.NewFlagSet("actor endpoint launch", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		provider := flags.String("provider", "", "exact provider: claude-code or codex")
		endpointID := flags.String("endpoint", "", "exact endpoint id")
		controllerID := flags.String("controller", "", "exact controller id")
		organizationID := flags.String("organization", "", "organization id")
		projectID := flags.String("project", "", "project id")
		seat := flags.String("seat", "", "stable seat")
		bindingID := flags.String("binding", "", "occupied binding id")
		runtimeID := flags.String("runtime", "", "runtime id recorded by the occupied binding")
		bindingRoot := flags.String("binding-root", "", "absolute Unit 2D-I binding journal root")
		capsuleID := flags.String("capsule", "", "launch-bound identity capsule")
		externalSubject := flags.Int64("external-subject", 0, "numeric external subject recorded by the binding")
		declaredSeats := flags.String("declared-seats", "", "comma-separated governed project seats")
		epoch := flags.Uint64("epoch", 0, "binding lease epoch")
		worktree := flags.String("worktree", "", "absolute actor worktree")
		agent := flags.String("agent", "", "installed Claude agent name")
		sessionID := flags.String("provider-session", "", "exact provider session UUID")
		ownership := flags.Duration("ownership-ttl", 0, "exact controller ownership lease")
		contextWindow := flags.Int64("context-window-tokens", 0, "governed context capacity; required when provider does not report it")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *provider == "" || *endpointID == "" || *controllerID == "" || *organizationID == "" || *projectID == "" || *seat == "" || *bindingID == "" || *runtimeID == "" || *bindingRoot == "" || *capsuleID == "" || *externalSubject <= 0 || *declaredSeats == "" || *epoch == 0 || *worktree == "" || *sessionID == "" || *ownership <= 0 {
			return errors.New("actor endpoint launch requires exact organization, project, seat, binding, runtime, binding-root, capsule, external-subject, epoch, and worktree facts")
		}
		if !filepath.IsAbs(*worktree) || !filepath.IsAbs(*bindingRoot) {
			return errors.New("actor endpoint worktree and binding-root must be absolute")
		}
		now := time.Now().UTC()
		endpoint := lifecycle.ActorEndpoint{
			SchemaVersion: lifecycle.SchemaVersion, EndpointID: *endpointID, OrganizationID: *organizationID,
			ProjectID: *projectID, Seat: *seat, BindingID: *bindingID, LeaseEpoch: *epoch, RuntimeID: *runtimeID,
			BindingRoot: *bindingRoot, DeclaredSeats: strings.Split(*declaredSeats, ","), CapsuleID: *capsuleID, ExternalSubjectID: *externalSubject,
			Provider: lifecycle.Provider(*provider), ProviderSessionID: *sessionID, Mode: lifecycle.ModeManagedStdio,
			ControllerID: *controllerID, Generation: 1, Worktree: *worktree, Agent: *agent,
			Capabilities: lifecycle.EndpointCapabilities{InjectIdleTurn: lifecycle.CapabilitySupported, ObserveAcceptance: lifecycle.CapabilitySupported, ObserveConsumption: lifecycle.CapabilitySupported, ObserveContext: lifecycle.CapabilitySupported, SteerActiveTurn: lifecycle.CapabilityUnknown, TerminateSession: lifecycle.CapabilitySupported},
			State:        lifecycle.EndpointActive, RegisteredAt: now, OwnershipExpiresAt: now.Add(*ownership), ContextWindowTokens: *contextWindow,
		}
		return callActor(*root, "lifecycle.endpoint.register", endpoint)
	case "endpoint.list":
		flags := flag.NewFlagSet("actor endpoint list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.endpoint.list", map[string]any{})
	case "roster.show":
		flags := flag.NewFlagSet("actor roster show", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.roster", map[string]any{})
	case "context.observe":
		flags := flag.NewFlagSet("actor context observe", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		endpoint := flags.String("endpoint", "", "managed endpoint id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *endpoint == "" {
			return errors.New("actor context observe requires --endpoint")
		}
		return callActor(*root, "lifecycle.context.observe", map[string]any{"endpoint_id": *endpoint})
	case "control.issue":
		flags := flag.NewFlagSet("actor control issue", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		endpoint := flags.String("endpoint", "", "managed endpoint id")
		kind := flags.String("kind", string(lifecycle.CommandStatusProbe), "lifecycle command kind")
		authority := flags.String("authority", "", "exact policy or decision reference")
		instruction := flags.String("instruction", "", "bounded instruction")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *endpoint == "" || *authority == "" || *instruction == "" {
			return errors.New("actor control issue requires --endpoint --authority and --instruction")
		}
		return callActor(*root, "lifecycle.control.issue", map[string]any{"endpoint_id": *endpoint, "kind": lifecycle.CommandKind(*kind), "authority_ref": *authority, "instruction": *instruction})
	case "control.status":
		flags := flag.NewFlagSet("actor control status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		commandID := flags.String("command", "", "lifecycle command id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *commandID == "" {
			return errors.New("actor control status requires --command")
		}
		return callActor(*root, "lifecycle.control.status", map[string]any{"command_id": *commandID})
	case "control.list":
		flags := flag.NewFlagSet("actor control list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.control.list", map[string]any{})
	case "rotation.create":
		flags := flag.NewFlagSet("actor rotation create", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		file := flags.String("file", "", "rotation plan JSON")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *file == "" {
			return errors.New("actor rotation create requires --file")
		}
		data, err := os.ReadFile(*file)
		if err != nil {
			return err
		}
		var plan lifecycle.RotationPlan
		if err := json.Unmarshal(data, &plan); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.rotation.create", plan)
	case "rotation.status":
		flags := flag.NewFlagSet("actor rotation status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		rotation := flags.String("rotation", "", "rotation id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *rotation == "" {
			return errors.New("actor rotation status requires --rotation")
		}
		return callActor(*root, "lifecycle.rotation.status", map[string]any{"rotation_id": *rotation})
	case "rotation.list":
		flags := flag.NewFlagSet("actor rotation list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.rotation.list", map[string]any{})
	case "supervision.create":
		flags := flag.NewFlagSet("actor supervision create", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		file := flags.String("file", "", "supervision policy JSON")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *file == "" {
			return errors.New("actor supervision create requires --file")
		}
		data, err := os.ReadFile(*file)
		if err != nil {
			return err
		}
		var policy lifecycle.SupervisionPolicy
		if err := json.Unmarshal(data, &policy); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.supervision.create", policy)
	case "supervision.status":
		flags := flag.NewFlagSet("actor supervision status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		policyID := flags.String("policy", "", "supervision policy id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *policyID == "" {
			return errors.New("actor supervision status requires --policy")
		}
		return callActor(*root, "lifecycle.supervision.status", map[string]any{"policy_id": *policyID})
	case "supervision.list":
		flags := flag.NewFlagSet("actor supervision list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.supervision.list", map[string]any{})
	default:
		return fmt.Errorf("unknown actor command %q", strings.Join(args[:2], " "))
	}
}

func callActor(root, method string, params any) error {
	data, err := json.Marshal(params)
	if err != nil {
		return err
	}
	response, err := service.Call(context.Background(), filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: domain.MustNewID("request"), Method: method, Params: data})
	if err != nil {
		return err
	}
	if response.Error != nil {
		return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
	}
	encoded, err := json.Marshal(response.Result)
	if err != nil {
		return err
	}
	fmt.Println(string(encoded))
	return nil
}

func migrateCommand(args []string) error {
	if len(args) == 0 {
		return errors.New("usage: zeo migrate <inspect|apply|recover|rollback|rebuild-projection|gc>")
	}
	switch args[0] {
	case "inspect":
		flags := flag.NewFlagSet("migrate inspect", flag.ContinueOnError)
		corpus := flags.String("corpus", ".", "Python ZEO corpus root or descendant")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON snapshot")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate inspect arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate inspect currently requires --json")
		}
		snapshot, err := migrate.Inspect(migrate.Options{CorpusRoot: *corpus})
		if err != nil {
			return err
		}
		data, err := migrate.WriteJSON(snapshot)
		if err != nil {
			return err
		}
		fmt.Print(string(data))
		if migrate.HasBlockingDiagnostics(snapshot) || !snapshot.Readiness.Applicable {
			return fmt.Errorf("migrate inspect readiness %s with %d blocking diagnostic(s)", snapshot.Readiness.Result, snapshot.Readiness.BlockingDiagnostics)
		}
		return nil
	case "apply":
		flags := flag.NewFlagSet("migrate apply", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		source := flags.String("source", "", "Python ZEO corpus root to re-inspect before applying")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON apply result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate apply arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate apply currently requires --json")
		}
		result, err := migrate.Apply(migrate.ApplyOptions{SnapshotPath: *snapshotPath, SourceRoot: *source, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "recover":
		flags := flag.NewFlagSet("migrate recover", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		source := flags.String("source", "", "Python ZEO corpus root to re-inspect before recovering")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON recovery result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate recover arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate recover currently requires --json")
		}
		result, err := migrate.Recover(migrate.ApplyOptions{SnapshotPath: *snapshotPath, SourceRoot: *source, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "rollback":
		flags := flag.NewFlagSet("migrate rollback", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON rollback result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate rollback arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate rollback currently requires --json")
		}
		result, err := migrate.Rollback(migrate.RollbackOptions{SnapshotPath: *snapshotPath, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "rebuild-projection":
		flags := flag.NewFlagSet("migrate rebuild-projection", flag.ContinueOnError)
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON rebuild result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate rebuild-projection arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate rebuild-projection currently requires --json")
		}
		result, err := migrate.RebuildProjection(migrate.RebuildProjectionOptions{TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "gc":
		flags := flag.NewFlagSet("migrate gc", flag.ContinueOnError)
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON GC result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate gc arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate gc currently requires --json")
		}
		result, err := migrate.CollectGenerations(migrate.GCOptions{TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown migrate command %q", args[0])
	}
}

func daemon(args []string) error {
	if len(args) == 0 {
		return errors.New("usage: zeo daemon <run|install|start|stop|status>")
	}
	action := args[0]
	flags := flag.NewFlagSet("daemon "+action, flag.ContinueOnError)
	root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
	label := flags.String("label", "org.zeroemployee.zeo", "launchd service label")
	plist := flags.String("plist", "", "launchd plist path")
	debugMode := flags.Bool("debug", false, "enable experimental debug RPCs")
	claudePermissionMode := flags.String("claude-permission-mode", "", "explicit Claude Code permission mode for managed endpoints")
	if err := flags.Parse(args[1:]); err != nil {
		return err
	}
	executable, err := os.Executable()
	if err != nil {
		return err
	}
	config := launchd.Config{Label: *label, Executable: executable, RuntimeRoot: *root, PlistPath: *plist, Debug: *debugMode, SearchPath: os.Getenv("PATH"), ClaudePermissionMode: *claudePermissionMode}
	manager := launchd.New(config)
	switch action {
	case "run":
		ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
		defer cancel()
		return (&service.Coordinator{RuntimeRoot: *root, Debug: *debugMode, Executable: executable, ClaudePermissionMode: *claudePermissionMode}).Run(ctx)
	case "install":
		return manager.Install()
	case "start":
		return manager.Start(context.Background())
	case "stop":
		return manager.Stop(context.Background())
	case "status":
		status, err := manager.Status(context.Background())
		if err != nil {
			return err
		}
		data, _ := json.Marshal(status)
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown daemon command %q", action)
	}
}

func debug(args []string) error {
	if len(args) == 0 {
		return errors.New("debug command required")
	}
	switch args[0] {
	case "child-hold":
		flags := flag.NewFlagSet("debug child-hold", flag.ContinueOnError)
		token := flags.String("token", "", "execution token")
		identity := flags.String("identity", "", "identity file")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if *token == "" || *identity == "" {
			return errors.New("child-hold requires --token and --identity")
		}
		return holdChild(*token, *identity)
	case "seed":
		flags := flag.NewFlagSet("debug seed", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		state := flags.String("state", string(domain.StateRunning), "organizational execution state")
		spawn := flags.Bool("spawn-child", false, "spawn a synthetic child (RUNNING only)")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		params, _ := json.Marshal(map[string]any{"state": *state, "spawn_child": *spawn})
		response, err := service.Call(context.Background(), filepath.Join(*root, "service", "zeo.sock"), service.RequestEnvelope{
			APIVersion: service.APIVersion,
			RequestID:  domain.MustNewID("request"),
			Method:     "debug.seed",
			Params:     params,
		})
		if err != nil {
			return err
		}
		if response.Error != nil {
			return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
		}
		data, _ := json.Marshal(response.Result)
		fmt.Println(string(data))
		return nil
	case "execute":
		flags := flag.NewFlagSet("debug execute", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		mode := flags.String("mode", "complete", "fake runtime mode: complete, fail, or block")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		params, _ := json.Marshal(map[string]any{"mode": *mode})
		response, err := service.Call(context.Background(), filepath.Join(*root, "service", "zeo.sock"), service.RequestEnvelope{
			APIVersion: service.APIVersion,
			RequestID:  domain.MustNewID("request"),
			Method:     "debug.execute",
			Params:     params,
		})
		if err != nil {
			return err
		}
		if response.Error != nil {
			return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
		}
		data, _ := json.Marshal(response.Result)
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown debug command %q", args[0])
	}
}

func holdChild(token, identityPath string) error {
	if err := os.MkdirAll(filepath.Dir(identityPath), 0o700); err != nil {
		return err
	}
	file, err := os.OpenFile(identityPath, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0o600)
	if err != nil {
		return err
	}
	data, _ := json.Marshal(map[string]any{
		"schema_version": 1,
		"token":          token,
		"pid":            os.Getpid(),
		"started_at":     time.Now().UTC(),
	})
	if _, err := file.Write(append(data, '\n')); err != nil {
		file.Close()
		return err
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return err
	}
	if err := file.Close(); err != nil {
		return err
	}
	ctx, cancel := signal.NotifyContext(context.Background(), syscall.SIGTERM, syscall.SIGINT)
	defer cancel()
	<-ctx.Done()
	return nil
}

func defaultRuntimeRoot() string {
	home, err := os.UserHomeDir()
	if err != nil {
		home = os.TempDir()
	}
	return filepath.Join(home, "Library", "Application Support", "Zero Employee", "orgs", "org_local000000000000")
}

```


## Complete source: cmd/zeo/operator.go

SHA-256: 5a0ce82990caa8c972e8989501d04a44d948ba16c711b7bccd49bf7da228cc72

```text
package main

import (
	"context"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
	"github.com/zeroemployeeorg/zero-employee/internal/operator"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
)

func gatewayCommand(args []string) error {
	if len(args) < 1 || args[0] != "serve" {
		return errors.New("usage: zeo gateway serve --runtime-root ABSOLUTE --device ENROLLED_ID")
	}
	f := flag.NewFlagSet("gateway serve", flag.ContinueOnError)
	root := f.String("runtime-root", "", "fixed server runtime root")
	device := f.String("device", "", "fixed enrolled device selected by forced command")
	if err := f.Parse(args[1:]); err != nil {
		return err
	}
	if f.NArg() != 0 || !filepath.IsAbs(*root) || !operator.ID(*device) {
		return operator.ErrInvalid
	}
	if os.Getenv("SSH_ORIGINAL_COMMAND") != "" {
		return errors.New("gateway accepts the configured SSH command only; request no remote command")
	}
	return operator.Serve(os.Stdin, os.Stdout, func(r operator.Request) operator.Reply { return gatewayCall(*root, *device, r) })
}

func gatewayCall(root, device string, r operator.Request) operator.Reply {
	params, _ := json.Marshal(operator.GatewayRequest{DeviceID: device, Request: r})
	v, err := service.Call(context.Background(), filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: r.RequestID, Method: "operator.request", Params: params})
	refuse := func(code string) operator.Reply {
		return operator.Reply{Version: 1, RequestID: r.RequestID, Error: code}
	}
	if err != nil || v.Error != nil {
		return refuse("operator.runtime_unavailable")
	}
	if v.APIVersion != service.APIVersion || v.RequestID != r.RequestID {
		return refuse("operator.invalid_response")
	}
	var reply operator.Reply
	b, err := json.Marshal(v.Result)
	if err != nil || operator.Decode(b, &reply) != nil || reply.Version != 1 || reply.RequestID != r.RequestID {
		return refuse("operator.invalid_response")
	}
	return reply
}

// Configuration and enrollment are host administration. These verbs are never
// exposed in the remote method allow-list and never change shell or provider auth.
func operatorCommand(args []string) error {
	if len(args) < 1 {
		return errors.New("usage: zeo operator <configure|enroll|revoke|decision|prepare|track-change|request> --runtime-root ABSOLUTE")
	}
	f := flag.NewFlagSet("operator "+args[0], flag.ContinueOnError)
	root := f.String("runtime-root", "", "absolute host runtime root")
	file := f.String("file", "", "absolute JSON input file")
	device := f.String("device", "", "enrolled device")
	proposal := f.String("proposal", "", "stored proposal id")
	if err := f.Parse(args[1:]); err != nil {
		return err
	}
	if f.NArg() != 0 || !filepath.IsAbs(*root) {
		return operator.ErrInvalid
	}
	s := operator.Store{Root: *root}
	load := func(target any) error {
		if !filepath.IsAbs(*file) {
			return operator.ErrInvalid
		}
		f, err := os.Open(*file)
		if err != nil {
			return err
		}
		defer f.Close()
		b, err := io.ReadAll(io.LimitReader(f, operator.MaxFrameBytes+1))
		if err != nil {
			return err
		}
		if len(b) > operator.MaxFrameBytes {
			return operator.ErrInvalid
		}
		return operator.Decode(b, target)
	}
	print := func(v any) error { return json.NewEncoder(os.Stdout).Encode(v) }
	now := time.Now().UTC()
	switch args[0] {
	case "configure":
		var p operator.Settings
		if err := load(&p); err != nil {
			return err
		}
		if err := s.Configure(p, now); err != nil {
			return err
		}
		v, err := s.Prepare(now)
		if err != nil {
			return err
		}
		return print(v)
	case "enroll":
		var p operator.Device
		if err := load(&p); err != nil {
			return err
		}
		if err := s.Enroll(p, now); err != nil {
			return err
		}
		return print(map[string]any{"device_id": p.ID, "revision": p.Revision, "revoked": p.Revoked})
	case "revoke":
		if !operator.ID(*device) {
			return operator.ErrInvalid
		}
		if err := s.Revoke(*device, now); err != nil {
			return err
		}
		return print(map[string]any{"device_id": *device, "revoked": true})
	case "decision":
		var p operator.Decision
		if err := load(&p); err != nil {
			return err
		}
		if err := s.PutDecision(p, now); err != nil {
			return err
		}
		v, err := s.Prepare(now)
		if err != nil {
			return err
		}
		return print(v)
	case "prepare":
		v, err := s.Prepare(now)
		if err != nil {
			return err
		}
		return print(v)
	case "track-change":
		if !operator.ID(*proposal) {
			return operator.ErrInvalid
		}
		return callActor(*root, "operator.track-change", meetings.GetDocumentChangeRequest{ProposalID: *proposal})
	case "request":
		if !operator.ID(*device) {
			return operator.ErrInvalid
		}
		var p operator.Request
		if err := load(&p); err != nil {
			return err
		}
		v := gatewayCall(*root, *device, p)
		if err := print(v); err != nil {
			return err
		}
		if v.Error != "" {
			return fmt.Errorf("%s", v.Error)
		}
		return nil
	}
	return operator.ErrInvalid
}

```


## Complete source: cmd/zeo/operator_test.go

SHA-256: 30bf050bbce14020a244615c736e7fb0476c6c31b741f4e01a18cfd521067783

```text
package main

import (
	"context"
	"encoding/json"
	"os"
	"os/exec"
	"path/filepath"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/operator"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
)

func TestGatewayProcessHelper(t *testing.T) {
	if os.Getenv("ZEO_GATEWAY_TEST_CHILD") != "1" {
		return
	}
	if err := gatewayCommand([]string{"serve", "--runtime-root", os.Getenv("ZEO_GATEWAY_TEST_ROOT"), "--device", "mac"}); err != nil {
		os.Exit(2)
	}
	os.Exit(0)
}
func TestGatewaySubprocessReconnectDoesNotOwnRuntime(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-gw-process-")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(root) })
	store := operator.Store{Root: root}
	now := time.Now().UTC()
	scope := operator.Scope{Organization: "org", Project: "project"}
	if err := store.Configure(operator.Settings{OperatorID: "rod", ShiftID: "shift", Revision: 1, Timezone: "UTC", AvailabilitySource: "DECLARED", ValidUntil: now.Add(time.Hour), Projects: []operator.Scope{scope}, Policy: operator.Policy{MaxPrepared: 1}}, now); err != nil {
		t.Fatal(err)
	}
	if err := store.Enroll(operator.Device{ID: "mac", OperatorID: "rod", Revision: 1, ExpiresAt: now.Add(time.Hour), Scopes: []operator.Scope{scope}, Capabilities: []string{"read", "plan"}}, now); err != nil {
		t.Fatal(err)
	}
	server := service.NewAPIServer(root, func(ctx context.Context, r service.RequestEnvelope) service.ResponseEnvelope {
		if r.Method != "operator.request" {
			t.Errorf("gateway forwarded native method %s", r.Method)
			return service.ResponseEnvelope{}
		}
		var p operator.GatewayRequest
		if operator.Decode(r.Params, &p) != nil {
			t.Error("bad host wrapper")
		}
		return service.ResponseEnvelope{Result: store.Handle(p.DeviceID, p.Request, time.Now(), nil)}
	})
	if err := server.Listen(); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	done := make(chan error, 1)
	go func() { done <- server.Serve(ctx) }()
	defer func() {
		cancel()
		if err := <-done; err != nil {
			t.Error(err)
		}
	}()
	client := func() (*exec.Cmd, func(operator.Request) operator.Reply) {
		t.Helper()
		exe, err := os.Executable()
		if err != nil {
			t.Fatal(err)
		}
		cmd := exec.Command(exe, "-test.run=^TestGatewayProcessHelper$")
		cmd.Env = append(os.Environ(), "ZEO_GATEWAY_TEST_CHILD=1", "ZEO_GATEWAY_TEST_ROOT="+root, "SSH_ORIGINAL_COMMAND=")
		in, err := cmd.StdinPipe()
		if err != nil {
			t.Fatal(err)
		}
		out, err := cmd.StdoutPipe()
		if err != nil {
			t.Fatal(err)
		}
		if err := cmd.Start(); err != nil {
			t.Fatal(err)
		}
		t.Cleanup(func() { _ = in.Close(); _ = cmd.Process.Kill() })
		return cmd, func(r operator.Request) operator.Reply {
			t.Helper()
			b, _ := json.Marshal(r)
			if err := operator.WriteFrame(in, b); err != nil {
				t.Fatal(err)
			}
			b, err = operator.ReadFrame(out)
			if err != nil {
				t.Fatal(err)
			}
			var reply operator.Reply
			if err := json.Unmarshal(b, &reply); err != nil {
				t.Fatalf("stdout protocol corrupted %q %v", b, err)
			}
			return reply
		}
	}
	cmd, call := client()
	r := operator.Request{Version: 1, RequestID: "first", Method: "plan.propose", OperationID: "plan", Params: json.RawMessage(`{"expected_revision":0}`)}
	first := call(r)
	if first.Error != "" {
		t.Fatal(first)
	}
	if err := cmd.Process.Kill(); err != nil {
		t.Fatal(err)
	}
	_ = cmd.Wait()
	if _, err := os.Stat(filepath.Join(root, "service", "zeo.sock")); err != nil {
		t.Fatal("client death removed runtime", err)
	}
	cmd2, again := client()
	second := again(r)
	if second.Error != "" || string(first.Result) != string(second.Result) {
		t.Fatal("reconnect changed operation", second)
	}
	if err := store.Revoke("mac", time.Now()); err != nil {
		t.Fatal(err)
	}
	r.Method = "hello"
	r.Params = json.RawMessage(`{}`)
	r.OperationID = ""
	if reply := again(r); reply.Error != operator.ErrDenied.Error() {
		t.Fatal("connected channel ignored revocation", reply)
	}
	_ = cmd2.Process.Kill()
	_ = cmd2.Wait()
}
func TestGatewayRefusesClientCommandAndUnsafeArguments(t *testing.T) {
	t.Setenv("SSH_ORIGINAL_COMMAND", "bash -c arbitrary-command")
	if err := gatewayCommand([]string{"serve", "--runtime-root", t.TempDir(), "--device", "mac"}); err == nil {
		t.Fatal("remote command selection accepted")
	}
	if err := gatewayCommand([]string{"serve", "--runtime-root", "relative", "--device", "mac"}); err == nil {
		t.Fatal("relative root accepted")
	}
	if err := gatewayCommand([]string{"serve", "--runtime-root", t.TempDir(), "--device", "../victim"}); err == nil {
		t.Fatal("invalid identity accepted")
	}
}

```


## Complete source: docs/operator-gateway-v1.md

SHA-256: b01956f949f32913d6dbb74b59cf0383e4864594d24619331f478a03f8a09818

```text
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
   restrict,command="/absolute/install/path/zeo gateway serve --runtime-root /absolute/runtime --device rod-client-mac" ssh-ed25519 PUBLIC_KEY
   ```

   The paths above are placeholders. Do not reuse a shell/agent credential. The installed command path and root must be server-controlled. Configure sshd to disable forwarding, PTY, agent/X11 forwarding and user rc execution for this credential; `restrict` covers these in supported OpenSSH. A forced command alone does not disable forwarding. A dedicated Match policy can additionally enforce these restrictions. Set bounded SSH idle/liveness timeouts and connection limits. This implementation does not edit sshd, authorized_keys, firewall or services.
4. The app pins the host key and uses the enrolled device key, requests no remote command and no PTY, disables forwarding and agent use, and opens a session channel. The forced command supplies identity. `gateway serve` rejects a nonempty `SSH_ORIGINAL_COMMAND`. It never uses it as a command. Arbitrary text before a frame is a protocol error, not a banner to skip.
5. On every request the server checks enrollment, current revision, expiry, revocation, scopes and method capability. Revoke with `zeo operator revoke --runtime-root /absolute/runtime --device rod-client-mac`; the next request on an already open connection refuses. Remove/rotate the SSH key through host administration as well. Enrollment changes require the next consecutive device revision. Old operation results cannot be read through a changed device revision; retain the old device/effect journal for host reconciliation before retiring an uncertain operation.

SSH authenticates the key; the fixed command maps it to an enrolled device. A client-supplied `device_id`, operator identity, capsule, GitHub subject or runtime root is not accepted in remote requests. A local process running as the runtime owner retains host trust and could invoke host administration; this gateway does not turn same-UID local processes into isolated tenants.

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

```


## Complete source: internal/meetings/document_change_store.go

SHA-256: f9a86aea73804fd91682a0fec9d5290795f063b5c59bb43c6df417bfea9f098d

```text
package meetings

import (
	"encoding/json"
	"errors"
	"os"
	"path/filepath"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/organization"
)

type ProposeDocumentChangeRequest struct {
	ProposalID           string    `json:"proposal_id"`
	SupersedesProposalID string    `json:"supersedes_proposal_id,omitempty"`
	MeetingID            string    `json:"meeting_id"`
	ActionID             string    `json:"action_id"`
	OrganizationID       string    `json:"organization_id"`
	ProjectID            string    `json:"project_id"`
	Repository           string    `json:"repository"`
	TargetPath           string    `json:"target_path"`
	DestinationBranch    string    `json:"destination_branch"`
	BaseRevision         string    `json:"base_revision"`
	TargetBaseline       []byte    `json:"target_baseline"`
	ProposedContent      []byte    `json:"proposed_content"`
	CreatedAt            time.Time `json:"created_at"`
}

type ReviewDocumentChangeRequest struct {
	ProposalID      string                    `json:"proposal_id"`
	Observation     DocumentChangeObservation `json:"observation"`
	Confirmation    SubmissionConfirmation    `json:"confirmation"`
	Project         organization.Project      `json:"project"`
	CapsuleID       string                    `json:"capsule_id"`
	GitHubSubjectID int64                     `json:"github_subject_id"`
}

type DocumentChangeAuthorizationResult struct {
	Proposal         DocumentChangeProposal  `json:"proposal"`
	Review           DocumentChangeReview    `json:"review"`
	Authorization    SubmissionAuthorization `json:"authorization"`
	AuthorityReceipt organization.Receipt    `json:"authority_receipt"`
}

// DocumentChangeMaterial is the private, immutable content required to
// reconstruct a proposal after the app disconnects. It never enters provider
// metadata and remains under the runtime root.
type DocumentChangeMaterial struct {
	SchemaVersion   int                    `json:"schema_version"`
	Proposal        DocumentChangeProposal `json:"proposal"`
	TargetBaseline  []byte                 `json:"target_baseline"`
	ProposedContent []byte                 `json:"proposed_content"`
}

type GetDocumentChangeRequest struct {
	ProposalID string `json:"proposal_id"`
}

func (s *Store) ProposeDocumentChange(req ProposeDocumentChangeRequest) (DocumentChangeProposal, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	req.CreatedAt = s.Now().UTC()
	artifact, err := s.loadArtifactUnlocked(req.MeetingID)
	if err != nil || artifact.OrganizationID != req.OrganizationID || artifact.ProjectID != req.ProjectID {
		return DocumentChangeProposal{}, ErrInvalid
	}
	action, err := s.findActionAcrossInterpretationsUnlocked(req.MeetingID, req.ActionID)
	if err != nil || action.State != ActionProposed {
		return DocumentChangeProposal{}, ErrInvalid
	}
	decision, err := loadJSON[ActionDecision](filepath.Join(s.Root, "action-decisions", "by-action", req.ActionID+".json"))
	if err != nil || decision.State != ActionConfirmed || decision.MeetingID != req.MeetingID {
		return DocumentChangeProposal{}, ErrAuthorityRequired
	}
	evidenceBytes, err := json.Marshal(struct {
		ArtifactSHA256 string          `json:"artifact_sha256"`
		Action         ActionCandidate `json:"action"`
	}{artifact.SHA256, action})
	if err != nil {
		return DocumentChangeProposal{}, err
	}
	proposal, err := NewDocumentChangeProposal(DocumentChangeProposalInput{
		ProposalID: req.ProposalID, SupersedesProposalID: req.SupersedesProposalID,
		MeetingID: req.MeetingID, ActionID: req.ActionID, OrganizationID: req.OrganizationID, ProjectID: req.ProjectID,
		Repository: req.Repository, TargetPath: req.TargetPath, DestinationBranch: req.DestinationBranch,
		BaseRevision: req.BaseRevision, TargetBaseline: req.TargetBaseline, ProposedContent: req.ProposedContent,
		SourceEvidenceDigest: digestDocumentBytes(evidenceBytes), CreatedAt: req.CreatedAt,
	})
	if err != nil {
		return DocumentChangeProposal{}, err
	}
	if proposal.SupersedesProposalID != "" {
		previous, loadErr := loadJSON[DocumentChangeProposal](filepath.Join(s.Root, "document-change-proposals", proposal.SupersedesProposalID+".json"))
		if loadErr != nil || previous.Validate() != nil || previous.MeetingID != proposal.MeetingID ||
			previous.ActionID != proposal.ActionID || previous.OrganizationID != proposal.OrganizationID ||
			previous.ProjectID != proposal.ProjectID ||
			previous.Repository != proposal.Repository || previous.TargetPath != proposal.TargetPath {
			return DocumentChangeProposal{}, ErrInvalid
		}
	}
	path := filepath.Join(s.Root, "document-change-proposals", proposal.ProposalID+".json")
	if err := writeJSONExclusive(path, proposal); err != nil {
		if !errors.Is(err, os.ErrExist) {
			return DocumentChangeProposal{}, err
		}
		existing, loadErr := loadJSON[DocumentChangeProposal](path)
		if loadErr != nil || existing != proposal {
			return DocumentChangeProposal{}, ErrConflict
		}
		proposal = existing
	}
	material := DocumentChangeMaterial{SchemaVersion: DocumentChangeSchemaVersion, Proposal: proposal, TargetBaseline: append([]byte(nil), req.TargetBaseline...), ProposedContent: append([]byte(nil), req.ProposedContent...)}
	materialPath := filepath.Join(s.Root, "document-change-material", proposal.ProposalID+".json")
	if err := writeJSONExclusive(materialPath, material); err != nil {
		if !errors.Is(err, os.ErrExist) {
			return DocumentChangeProposal{}, err
		}
		existing, loadErr := loadJSON[DocumentChangeMaterial](materialPath)
		if loadErr != nil || !existing.equal(material) {
			return DocumentChangeProposal{}, ErrConflict
		}
	}
	return proposal, nil
}

func (s *Store) GetDocumentChange(req GetDocumentChangeRequest) (DocumentChangeMaterial, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	if req.ProposalID == "" {
		return DocumentChangeMaterial{}, ErrInvalid
	}
	material, err := loadJSON[DocumentChangeMaterial](filepath.Join(s.Root, "document-change-material", req.ProposalID+".json"))
	if err != nil {
		return DocumentChangeMaterial{}, ErrNotFound
	}
	if material.SchemaVersion != DocumentChangeSchemaVersion || material.Proposal.Validate() != nil || material.Proposal.ProposalID != req.ProposalID ||
		digestDocumentBytes(material.TargetBaseline) != material.Proposal.TargetBaselineDigest ||
		digestDocumentBytes(material.ProposedContent) != material.Proposal.ProposedContentDigest {
		return DocumentChangeMaterial{}, ErrInvalid
	}
	return material, nil
}

func (m DocumentChangeMaterial) equal(other DocumentChangeMaterial) bool {
	return m.SchemaVersion == other.SchemaVersion && m.Proposal == other.Proposal &&
		string(m.TargetBaseline) == string(other.TargetBaseline) && string(m.ProposedContent) == string(other.ProposedContent)
}

func (s *Store) AuthorizeDocumentChangeReview(req ReviewDocumentChangeRequest) (DocumentChangeAuthorizationResult, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	req.Confirmation.ConfirmedAt = s.Now().UTC()
	proposal, err := loadJSON[DocumentChangeProposal](filepath.Join(s.Root, "document-change-proposals", req.ProposalID+".json"))
	if err != nil {
		return DocumentChangeAuthorizationResult{}, ErrNotFound
	}
	review, err := ReviewDocumentChange(proposal, req.Observation)
	if err != nil {
		return DocumentChangeAuthorizationResult{Proposal: proposal, Review: review}, err
	}
	if req.Project.OrganizationID != proposal.OrganizationID || req.Project.ProjectID != proposal.ProjectID {
		return DocumentChangeAuthorizationResult{Proposal: proposal, Review: review}, ErrAuthorityRequired
	}
	authorityReceipt, err := s.Organization.ValidateEffect(req.Project, "operator", req.CapsuleID, req.GitHubSubjectID, "")
	if err != nil || authorityReceipt.Decision != "AUTHORIZED" {
		return DocumentChangeAuthorizationResult{Proposal: proposal, Review: review}, ErrAuthorityRequired
	}
	authorization, err := AuthorizeDocumentChange(proposal, review, req.Confirmation, authorityReceipt.ReceiptID)
	if err != nil {
		return DocumentChangeAuthorizationResult{Proposal: proposal, Review: review}, err
	}
	path := filepath.Join(s.Root, "document-change-authorizations", authorization.AuthorizationID+".json")
	if err := writeJSONExclusive(path, authorization); err != nil {
		if !errors.Is(err, os.ErrExist) {
			return DocumentChangeAuthorizationResult{}, err
		}
		existing, loadErr := loadJSON[SubmissionAuthorization](path)
		// Reconnect may repeat the same content-bound confirmation. Preserve the
		// original server timestamp after current authority was checked above.
		authorization.AuthorizedAt = existing.AuthorizedAt
		if loadErr != nil || existing != authorization {
			return DocumentChangeAuthorizationResult{}, ErrConflict
		}
		authorization = existing
	}
	return DocumentChangeAuthorizationResult{Proposal: proposal, Review: review, Authorization: authorization, AuthorityReceipt: authorityReceipt}, nil
}

func (s *Store) findActionAcrossInterpretationsUnlocked(meetingID, actionID string) (ActionCandidate, error) {
	interpretations, err := loadMatching[MeetingInterpretation](filepath.Join(s.Root, "interpretations"), func(v MeetingInterpretation) bool { return v.MeetingID == meetingID })
	if err != nil {
		return ActionCandidate{}, err
	}
	var found *ActionCandidate
	for _, interpretation := range interpretations {
		for _, action := range interpretation.Actions {
			if action.ActionID != actionID {
				continue
			}
			if found != nil {
				return ActionCandidate{}, ErrConflict
			}
			copy := action
			found = &copy
		}
	}
	if found == nil {
		return ActionCandidate{}, ErrNotFound
	}
	return *found, nil
}

```


## Complete source: internal/meetings/scoped.go

SHA-256: 324b2657f8915a6b51073ab3e845e26c2ff37f24f261e8e3ec9b1d159715ccad

```text
package meetings

import (
	"path/filepath"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
)

// These metadata checks precede loading private transcript/content bytes at the
// remote boundary. A missing resource and a resource in another scope agree.
func (s *Store) CheckScope(req SnapshotRequest) error {
	s.mu.Lock()
	defer s.mu.Unlock()
	if domain.ValidateID(req.MeetingID, "meeting") != nil {
		return ErrInvalid
	}
	a, err := s.loadArtifactUnlocked(req.MeetingID)
	if err != nil || a.OrganizationID != req.OrganizationID || a.ProjectID != req.ProjectID {
		return ErrNotFound
	}
	return nil
}
func (s *Store) CheckDocumentScope(proposalID, orgID, projectID string) error {
	s.mu.Lock()
	defer s.mu.Unlock()
	if domain.ValidateID(proposalID, "proposal") != nil {
		return ErrInvalid
	}
	p, err := loadJSON[DocumentChangeProposal](filepath.Join(s.Root, "document-change-proposals", proposalID+".json"))
	if err != nil || p.OrganizationID != orgID || p.ProjectID != projectID {
		return ErrNotFound
	}
	return p.Validate()
}

// An immutable old preview remains inspectable but a superseding proposal
// withdraws it from new effect authorization and submission.
func (s *Store) CheckDocumentCurrent(proposalID string) error {
	s.mu.Lock()
	defer s.mu.Unlock()
	if domain.ValidateID(proposalID, "proposal") != nil {
		return ErrInvalid
	}
	rows, err := loadMatching[DocumentChangeProposal](filepath.Join(s.Root, "document-change-proposals"), func(p DocumentChangeProposal) bool { return p.SupersedesProposalID == proposalID })
	if err != nil {
		return err
	}
	if len(rows) > 0 {
		return ErrReviewChanged
	}
	return nil
}

```


## Complete source: internal/operator/lock_other.go

SHA-256: 4a50d83132500507bd382d8d15b42d9c951259be10007787b797686da3ca22ac

```text
//go:build !unix

package operator

import (
	"errors"
	"os"
)

func lockFile(*os.File) error { return errors.New("operator.platform_unsupported") }
func unlockFile(*os.File)     {}

```


## Complete source: internal/operator/lock_unix.go

SHA-256: 07a7db55d4d1affcad4074c33c2f467f20ad883f54758d528d76d8b294edff43

```text
//go:build unix

package operator

import (
	"golang.org/x/sys/unix"
	"os"
)

func lockFile(f *os.File) error { return unix.Flock(int(f.Fd()), unix.LOCK_EX) }
func unlockFile(f *os.File)     { _ = unix.Flock(int(f.Fd()), unix.LOCK_UN) }

```


## Complete source: internal/operator/operations.go

SHA-256: 6d9311ef57be4818d5842a7c13419a2c04f483b18b88e249027899c425cfbd1a

```text
package operator

import (
	"errors"
	"sort"
	"time"
)

type PlanRef struct {
	PlanID      string `json:"plan_id"`
	Revision    uint64 `json:"revision"`
	InputDigest string `json:"input_digest"`
}
type CorrectRequest struct {
	PlanRef
	Correction Correction `json:"correction"`
}
type PresentRequest struct {
	PlanRef
	DecisionID       string `json:"decision_id"`
	DecisionRevision uint64 `json:"decision_revision"`
}

func planMatches(st *State, ref PlanRef, now time.Time) bool {
	return st.Plan != nil && st.Settings != nil && !now.Before(st.Plan.CompiledAt) && st.Plan.State != "STALE" && st.Plan.State != "CLOSED" && st.Plan.ID == ref.PlanID && st.Plan.Revision == ref.Revision && st.Plan.InputDigest == ref.InputDigest && ref.InputDigest == inputDigest(*st.Settings, decisions(st), st.Corrections) && now.Before(st.Settings.ValidUntil)
}
func read(st *State, d Device, r Request, now time.Time) (any, error) {
	switch r.Method {
	case "hello":
		if Decode(r.Params, &struct{}{}) != nil {
			return nil, ErrInvalid
		}
		return map[string]any{"protocol_version": 1, "server_id": st.Epoch, "operator_id": d.OperatorID, "device_id": d.ID, "device_revision": d.Revision, "scopes": d.Scopes, "capabilities": d.Capabilities, "server_time": now.UTC(), "transport": "OPERATOR_GATEWAY", "authority": "SCOPED_DEVICE_NOT_ACTOR", "event_epoch": st.Epoch, "event_cursor": st.Sequence}, nil
	case "operation.get":
		var p struct {
			ID string `json:"id"`
		}
		if Decode(r.Params, &p) != nil || !ID(p.ID) {
			return nil, ErrInvalid
		}
		op, ok := st.Operations[d.ID+"/"+p.ID]
		if !ok || op.DeviceRevision != d.Revision {
			return nil, errors.New("operator.operation_unavailable")
		}
		return op, nil
	case "work.list":
		if Decode(r.Params, &struct{}{}) != nil {
			return nil, ErrInvalid
		}
		out := []Decision{}
		for _, v := range st.Decisions {
			if AllowedScope(d.Scopes, v.Scope) {
				out = append(out, v)
			}
		}
		sort.Slice(out, func(i, j int) bool { return out[i].ID < out[j].ID })
		return map[string]any{"decisions": out, "observed_at": now.UTC(), "meaning": "prepared decision records, not live actor activity"}, nil
	case "events.list":
		for _, scope := range st.Settings.Projects {
			if !AllowedScope(d.Scopes, scope) {
				return nil, ErrDenied
			}
		}
		var p struct {
			Epoch string `json:"epoch"`
			After uint64 `json:"after"`
			Limit int    `json:"limit"`
		}
		if Decode(r.Params, &p) != nil || p.Limit < 1 || p.Limit > 128 {
			return nil, ErrInvalid
		}
		if p.Epoch != st.Epoch || p.After > st.Sequence || (len(st.Events) > 0 && p.After < st.Events[0].Sequence-1) {
			return nil, errors.New("operator.snapshot_required")
		}
		out := []Event{}
		cursor := p.After
		for _, v := range st.Events {
			if v.Sequence > p.After {
				out = append(out, v)
				cursor = v.Sequence
				if len(out) == p.Limit {
					break
				}
			}
		}
		return map[string]any{"epoch": st.Epoch, "events": out, "cursor": cursor, "head": st.Sequence}, nil
	case "plan.get":
		if Decode(r.Params, &struct{}{}) != nil {
			return nil, ErrInvalid
		}
		eligible := []string{}
		missed := []string{}
		reason := "NO_PLAN"
		expires := now.Add(5 * time.Second)
		for _, boundary := range []time.Time{d.ExpiresAt, st.Settings.ValidUntil} {
			if boundary.Before(expires) {
				expires = boundary
			}
		}
		for _, windows := range [][]Window{st.Settings.Windows, st.Settings.Rest} {
			for _, w := range windows {
				for _, boundary := range []time.Time{w.Start, w.End} {
					if boundary.After(now) && boundary.Before(expires) {
						expires = boundary
					}
				}
			}
		}
		var next *time.Time
		if st.Plan != nil {
			reason = st.Plan.State
			if !now.Before(st.Settings.ValidUntil) {
				reason = "AVAILABILITY_EXPIRED"
			}
			for _, slot := range st.Plan.Slots {
				for _, boundary := range []time.Time{slot.Start, slot.End, slot.Decision.Earliest, slot.Decision.Deadline} {
					if boundary.After(now) && boundary.Before(expires) {
						expires = boundary
					}
				}
				decision, ok := st.Decisions[slot.Decision.ID]
				if !ok || decision.Resolved {
					continue
				}
				if slot.End.Compare(now) <= 0 && !decision.Resolved {
					missed = append(missed, decision.ID)
				}
				if slot.Start.After(now) && (next == nil || slot.Start.Before(*next)) {
					v := slot.Start
					next = &v
				}
				if Eligible(*st.Settings, *st.Plan, decision, now) {
					eligible = append(eligible, decision.ID)
				}
			}
		}
		return map[string]any{"plan": st.Plan, "status": reason, "observed_at": now.UTC(), "eligible_decision_ids": eligible, "missed_decision_ids": missed, "next_window": next, "availability": st.Settings, "availability_revision": st.Settings.Revision, "eligibility_expires_at": expires, "presentation_is_not_authority": true, "recorded_ratifications": st.RatifiedShifts, "aggregate_metrics_available": st.RatifiedShifts >= 10}, nil
	}
	return nil, ErrDenied
}
func mutate(st *State, d Device, r Request, now time.Time) (any, error) {
	switch r.Method {
	case "availability.update":
		var p AvailabilityChange
		if Decode(r.Params, &p) != nil {
			return nil, ErrInvalid
		}
		if p.ExpectedRevision != st.Settings.Revision {
			return nil, ErrConflict
		}
		settings := *st.Settings
		settings.Revision++
		settings.ShiftID = p.ShiftID
		settings.Timezone = p.Timezone
		settings.AvailabilitySource = "DECLARED"
		settings.ValidUntil = p.ValidUntil
		settings.Windows = p.Windows
		settings.Rest = p.Rest
		settings.Policy = p.Policy
		normalizeSettings(&settings)
		plan, err := Compile(settings, decisions(st), st.Corrections, now, st.PlanRevision+1)
		if err != nil {
			return nil, err
		}
		if st.Plan != nil {
			prior := *st.Plan
			prior.State = "STALE"
			st.Plans[prior.ID] = prior
		}
		st.Settings = &settings
		st.Plan = &plan
		st.PlanRevision = plan.Revision
		event(st, "availability.changed", settings.OperatorID, now)
		event(st, "plan.proposed", plan.ID, now)
		return map[string]any{"availability": settings, "plan": plan}, nil

	case "plan.propose":
		var p struct {
			ExpectedRevision uint64 `json:"expected_revision"`
		}
		if Decode(r.Params, &p) != nil {
			return nil, ErrInvalid
		}
		if p.ExpectedRevision != st.PlanRevision {
			return nil, ErrConflict
		}
		plan, err := Compile(*st.Settings, decisions(st), st.Corrections, now, st.PlanRevision+1)
		if err != nil {
			return nil, err
		}
		st.PlanRevision = plan.Revision
		st.Plan = &plan
		event(st, "plan.proposed", plan.ID, now)
		return plan, nil
	case "plan.ratify":
		var p PlanRef
		if Decode(r.Params, &p) != nil {
			return nil, ErrInvalid
		}
		if !planMatches(st, p, now) {
			return nil, ErrConflict
		}
		if st.Plan.State == "RATIFIED" {
			return st.Plan, nil
		}
		for _, slot := range st.Plan.Slots {
			if !slot.End.After(now) {
				return nil, errors.New("operator.window_missed")
			}
		}
		st.Plan.State = "RATIFIED"
		t := now.UTC()
		st.Plan.RatifiedAt = &t
		if _, ok := st.ShiftRatifications[st.Settings.ShiftID]; !ok {
			st.ShiftRatifications[st.Settings.ShiftID] = now.UTC()
			st.RatifiedShifts++
		}
		event(st, "plan.ratified", p.PlanID, now)
		return st.Plan, nil
	case "plan.correct":
		var p CorrectRequest
		if Decode(r.Params, &p) != nil {
			return nil, ErrInvalid
		}
		if !planMatches(st, p.PlanRef, now) {
			return nil, ErrConflict
		}
		v, ok := st.Decisions[p.Correction.DecisionID]
		c := p.Correction
		if !ok || c.Revision != v.Revision || !AllowedScope(d.Scopes, v.Scope) || c.Reason == "" || len(c.Reason) > 2048 {
			return nil, ErrInvalid
		}
		if c.Kind != "DEFER" && c.Kind != "DECLINE" && c.Kind != "SUPPRESS" && c.Kind != "PRIORITY" {
			return nil, ErrInvalid
		}
		if c.Kind == "PRIORITY" && (c.Priority == nil || *c.Priority < 0 || *c.Priority > 100) {
			return nil, ErrInvalid
		}
		if c.Kind == "DEFER" && !c.Until.After(now) {
			return nil, ErrInvalid
		}
		// A durable answer may suppress a repeated informational question, never a
		// pending effect authorization or artifact review.
		if c.Kind == "SUPPRESS" && v.Class != "MISSING_INFORMATION" {
			return nil, ErrDenied
		}
		c.Scope = v.Scope
		c.QuestionKey = v.QuestionKey
		c.EvidenceDigest = v.EvidenceDigest
		cs := append(append([]Correction(nil), st.Corrections...), c)
		plan, err := Compile(*st.Settings, decisions(st), cs, now, st.PlanRevision+1)
		if err != nil {
			return nil, err
		}
		st.Corrections = cs
		st.Plan = &plan
		st.PlanRevision = plan.Revision
		event(st, "plan.corrected", v.ID, now)
		return map[string]any{"correction": c, "plan": plan}, nil
	case "plan.shutdown":
		var p PlanRef
		if Decode(r.Params, &p) != nil {
			return nil, ErrInvalid
		}
		if !planMatches(st, p, now) || st.Plan.State != "RATIFIED" {
			return nil, ErrConflict
		}
		st.Plan.State = "CLOSED"
		event(st, "shift.closed", p.PlanID, now)
		return map[string]any{"state": "CLOSED", "message": "This shift is closed. Unfinished decisions remain held; authorized work may continue.", "rest_exceptions": st.Settings.Policy.RestExceptions, "no_new_effect_authority": true}, nil
	case "presentation.record":
		var p PresentRequest
		if Decode(r.Params, &p) != nil {
			return nil, ErrInvalid
		}
		if !planMatches(st, p.PlanRef, now) {
			return nil, ErrConflict
		}
		v, ok := st.Decisions[p.DecisionID]
		if !ok || v.Revision != p.DecisionRevision || !Eligible(*st.Settings, *st.Plan, v, now) {
			return nil, errors.New("operator.presentation_not_eligible")
		}
		key := st.Plan.ID + "/" + v.ID
		if at, ok := st.Presentations[key]; ok {
			return map[string]any{"presented_at": at, "replayed": true}, nil
		}
		st.Presentations[key] = now.UTC()
		event(st, "decision.presented", v.ID, now)
		return map[string]any{"presented_at": now.UTC(), "replayed": false}, nil
	}
	return nil, ErrDenied
}

```


## Complete source: internal/operator/operator_test.go

SHA-256: 577e4b2e588ebb79f78bd16ace7abd44486c65b8a1fcf1fc2e89715b5a3a4142

```text
package operator

import (
	"bytes"
	"encoding/binary"
	"encoding/json"
	"errors"
	"os"
	"path/filepath"
	"reflect"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"
)

var instant = time.Date(2026, 9, 8, 8, 0, 0, 0, time.UTC)
var alpha = Scope{Organization: "org-a", Project: "project"}
var beta = Scope{Organization: "org-b", Project: "project"}

func settings() Settings {
	return Settings{OperatorID: "rod", ShiftID: "shift-1", Revision: 1, Timezone: "Europe/London", AvailabilitySource: "DECLARED", ValidUntil: instant.Add(24 * time.Hour), Projects: []Scope{alpha, beta}, Windows: []Window{{ID: "morning", Start: instant.Add(time.Hour), End: instant.Add(4 * time.Hour)}}, Rest: []Window{{ID: "rest", Start: instant.Add(2 * time.Hour), End: instant.Add(3 * time.Hour)}}, Policy: Policy{MaxPrepared: 10}}
}
func decision(id string, scope Scope) Decision {
	return Decision{ID: id, Scope: scope, WorkID: id, Revision: 1, EvidenceDigest: strings.Repeat("a", 64), Title: "Review an actual artifact", Recommendation: "Review the prepared result", Consequence: "Approval is a separate content-bound action", Class: "ARTIFACT_REVIEW", QuestionKey: id, Ready: true, EstimatedSeconds: 1800, Priority: 50}
}
func device() Device {
	return Device{ID: "mac", OperatorID: "rod", Revision: 1, ExpiresAt: instant.Add(48 * time.Hour), Scopes: []Scope{alpha, beta}, Capabilities: []string{"read", "plan", "intake", "decide", "submit"}}
}
func setup(t *testing.T) Store {
	t.Helper()
	s := Store{Root: t.TempDir()}
	if err := s.Configure(settings(), instant); err != nil {
		t.Fatal(err)
	}
	if err := s.Enroll(device(), instant); err != nil {
		t.Fatal(err)
	}
	return s
}
func request(method, id string, p any) Request {
	b, _ := json.Marshal(p)
	return Request{Version: 1, RequestID: "request", Method: method, OperationID: id, Params: b}
}
func call(t *testing.T, s Store, r Request, at time.Time) Reply {
	t.Helper()
	v := s.Handle("mac", r, at, nil)
	if v.Error != "" {
		t.Fatalf("%s: %s", r.Method, v.Error)
	}
	return v
}
func planOf(t *testing.T, r Reply) Plan {
	t.Helper()
	var p Plan
	if err := json.Unmarshal(r.Result, &p); err != nil {
		t.Fatal(err)
	}
	return p
}
func ref(p Plan) PlanRef { return PlanRef{p.ID, p.Revision, p.InputDigest} }

func TestPlannerOneCalendarAcrossOrganizations(t *testing.T) {
	s := settings()
	a, b, c := decision("a", alpha), decision("b", beta), decision("c", alpha)
	c.EstimatedSeconds = 3600
	p, err := Compile(s, []Decision{c, b, a}, nil, instant, 1)
	if err != nil {
		t.Fatal(err)
	}
	q, err := Compile(s, []Decision{a, c, b}, nil, instant, 1)
	if err != nil || !reflect.DeepEqual(p, q) {
		t.Fatal("input ordering changed deterministic plan", err)
	}
	if len(p.Slots) != 3 || !p.Slots[0].Start.Equal(instant.Add(time.Hour)) || !p.Slots[2].Start.Equal(instant.Add(3*time.Hour)) {
		t.Fatalf("slots=%+v", p.Slots)
	}
	for i, v := range p.Slots {
		if i > 0 && v.Start.Before(p.Slots[i-1].End) {
			t.Fatal("cross-org overlap")
		}
		for _, r := range s.Rest {
			if v.Start.Before(r.End) && v.End.After(r.Start) {
				t.Fatal("rest consumed")
			}
		}
	}
	if _, err := Compile(s, []Decision{a, a}, nil, instant, 1); err == nil {
		t.Fatal("duplicate identity accepted")
	}
}
func TestPlannerHoldsAndBoundaries(t *testing.T) {
	for _, tc := range []struct {
		name string
		edit func(*Settings, *Decision)
		want string
	}{
		{"empty", func(s *Settings, d *Decision) { s.Windows = nil }, "NO_COHERENT_WINDOW"},
		{"notready", func(s *Settings, d *Decision) { d.Ready = false }, "NOT_READY"},
		{"coherence", func(s *Settings, d *Decision) { d.EstimatedSeconds = 7200 }, "NO_COHERENT_WINDOW"},
		{"deadline", func(s *Settings, d *Decision) { d.Deadline = instant.Add(time.Hour + time.Minute) }, "NO_COHERENT_WINDOW"},
		{"briefing", func(s *Settings, d *Decision) {
			d.Class = "BRIEFING"
			d.Earliest = instant.Add(time.Hour + time.Second)
		}, "NO_COHERENT_WINDOW"},
	} {
		t.Run(tc.name, func(t *testing.T) {
			s, d := settings(), decision("d", alpha)
			tc.edit(&s, &d)
			p, err := Compile(s, []Decision{d}, nil, instant, 1)
			if err != nil || len(p.Slots) != 0 || len(p.Held) != 1 || p.Held[0].Reason != tc.want {
				t.Fatalf("%+v %v", p, err)
			}
		})
	}
	s := settings()
	s.Policy.MaxPrepared = 1
	p, _ := Compile(s, []Decision{decision("a", alpha), decision("b", beta)}, nil, instant, 1)
	if p.Held[0].Reason != "PREPARATION_BUFFER_FULL" {
		t.Fatal(p)
	}
	s.Windows = append(s.Windows, s.Windows[0])
	if s.Validate() == nil {
		t.Fatal("overlap accepted")
	}
	s = settings()
	s.Policy.RestExceptions = []string{"ARTIFACT_REVIEW"}
	if s.Validate() == nil {
		t.Fatal("ordinary review admitted as rest exception")
	}
}
func TestDSTRequiresExplicitInstants(t *testing.T) {
	s := settings()
	s.Timezone = "Europe/London"
	a, _ := time.Parse(time.RFC3339, "2026-10-25T01:15:00+01:00")
	b, _ := time.Parse(time.RFC3339, "2026-10-25T01:15:00Z")
	s.ValidUntil = b.Add(24 * time.Hour)
	s.Rest = nil
	s.Windows = []Window{{"first", a, a.Add(30 * time.Minute)}, {"second", b, b.Add(30 * time.Minute)}}
	p, err := Compile(s, []Decision{decision("a", alpha), decision("b", beta)}, nil, a.Add(-time.Minute), 1)
	if err != nil || len(p.Slots) != 2 || p.Slots[1].Start.Sub(p.Slots[0].Start) != time.Hour {
		t.Fatalf("DST ambiguity %+v %v", p, err)
	}
	var w Window
	if Decode([]byte(`{"id":"x","start":"2026-10-25T01:15:00","end":"2026-10-25T02:00:00"}`), &w) == nil {
		t.Fatal("unqualified wall clock accepted")
	}
}
func TestRestSuppressionDeferralAndEligibility(t *testing.T) {
	s := settings()
	d := decision("d", alpha)
	d.Class = "EXCEPTION"
	s.Policy.WindowExceptions = []string{"EXCEPTION"}
	p, _ := Compile(s, []Decision{d}, nil, instant, 1)
	p.State = "RATIFIED"
	if Eligible(s, p, d, instant.Add(2*time.Hour)) {
		t.Fatal("default rest interrupted")
	}
	s.Policy.RestExceptions = []string{"EXCEPTION"}
	if !Eligible(s, p, d, instant.Add(2*time.Hour)) {
		t.Fatal("explicit rest exception ignored")
	}
	p.Held = []Held{{d.ID, "DECLINED"}}
	if Eligible(s, p, d, instant.Add(2*time.Hour)) {
		t.Fatal("decline resurfaced as emergency")
	}
	p, _ = Compile(s, []Decision{d}, []Correction{{DecisionID: d.ID, Revision: 1, Kind: "DEFER", Until: instant.Add(3 * time.Hour)}}, instant, 1)
	p.State = "RATIFIED"
	if Eligible(s, p, d, instant.Add(2*time.Hour)) {
		t.Fatal("defer ignored by exception")
	}
	d.Class = "MISSING_INFORMATION"
	p, _ = Compile(s, []Decision{d}, []Correction{{Kind: "SUPPRESS", Scope: alpha, QuestionKey: d.QuestionKey, EvidenceDigest: d.EvidenceDigest}}, instant, 1)
	if len(p.Held) != 1 || p.Held[0].Reason != "DURABLE_ANSWER" {
		t.Fatal(p)
	}
	d.Class = "ARTIFACT_REVIEW"
	p, _ = Compile(s, []Decision{d}, []Correction{{Kind: "SUPPRESS", Scope: alpha, QuestionKey: d.QuestionKey, EvidenceDigest: d.EvidenceDigest}}, instant, 1)
	if len(p.Slots) != 1 {
		t.Fatal("informational answer suppressed mandatory review")
	}
}
func TestDurableRevisionsCorrectionAndShiftAccounting(t *testing.T) {
	s := setup(t)
	d := decision("d", alpha)
	if err := s.PutDecision(d, instant); err != nil {
		t.Fatal(err)
	}
	p := planOf(t, call(t, s, request("plan.propose", "propose", map[string]any{"expected_revision": 0}), instant))
	call(t, s, request("plan.ratify", "ratify", ref(p)), instant)
	call(t, s, request("plan.correct", "defer", CorrectRequest{PlanRef: ref(p), Correction: Correction{DecisionID: d.ID, Revision: 1, Kind: "DEFER", Until: instant.Add(3 * time.Hour), Reason: "Meeting with a customer"}}), instant)
	st, _ := s.Snapshot()
	if st.Plan.State != "PROPOSED" || st.Plan.Revision != 2 {
		t.Fatal("correction not recompiled")
	}
	call(t, s, request("plan.ratify", "ratify2", ref(*st.Plan)), instant)
	st, _ = s.Snapshot()
	if st.RatifiedShifts != 1 {
		t.Fatal("revision inflated shifts")
	}
	d.Revision++
	d.EvidenceDigest = strings.Repeat("b", 64)
	if err := s.PutDecision(d, instant); err != nil {
		t.Fatal(err)
	}
	if v := s.Handle("mac", request("plan.ratify", "old-ref", ref(p)), instant, nil); v.Error != ErrConflict.Error() {
		t.Fatal("stale ratification", v)
	}
	restarted := Store{Root: s.Root}
	after, err := restarted.Snapshot()
	if err != nil || after.Epoch != st.Epoch || after.Plan.State != "STALE" || len(after.Corrections) != 1 {
		t.Fatal("restart lost state", err)
	}
}
func TestDeviceScopesRevocationAndUnknownMethods(t *testing.T) {
	s := setup(t)
	d := device()
	d.ID = "limited"
	d.Scopes = []Scope{alpha}
	d.Capabilities = []string{"read", "plan"}
	if err := s.Enroll(d, instant); err != nil {
		t.Fatal(err)
	}
	for _, v := range []Decision{decision("a", alpha), decision("b", beta)} {
		if err := s.PutDecision(v, instant); err != nil {
			t.Fatal(err)
		}
	}
	r := s.Handle("limited", request("work.list", "", struct{}{}), instant, nil)
	if r.Error != "" || bytes.Contains(r.Result, []byte("org-b")) {
		t.Fatal("cross-org projection", r)
	}
	for _, m := range []string{"plan.get", "terminal.activate", "debug.inject", "lifecycle.endpoint.register"} {
		if v := s.Handle("limited", request(m, "x", struct{}{}), instant, nil); v.Error != ErrDenied.Error() {
			t.Fatal("allowlist", m, v)
		}
	}
	if err := s.Revoke("mac", instant); err != nil {
		t.Fatal(err)
	}
	if err := s.Revoke("mac", instant); err != nil {
		t.Fatal("revoke not idempotent")
	}
	if r := s.Handle("mac", request("hello", "", struct{}{}), instant, nil); r.Error != ErrDenied.Error() {
		t.Fatal("revocation", r)
	}
	if r := s.Handle("limited", request("hello", "", struct{}{}), d.ExpiresAt, nil); r.Error != ErrDenied.Error() {
		t.Fatal("expiry", r)
	}
}
func TestOperationsReplayConflictAndCrashReconciliation(t *testing.T) {
	s := setup(t)
	var effects atomic.Int32
	backend := func(d Device, r Request, recovering bool, _ func(string) (Operation, bool)) (any, error) {
		if recovering {
			return map[string]any{"receipt": "already-observed"}, nil
		}
		effects.Add(1)
		return map[string]any{"receipt": "observed"}, nil
	}
	r := request("change.submit", "submit", map[string]any{"proposal_id": "p"})
	first := s.Handle("mac", r, instant, backend)
	if first.Error != "" {
		t.Fatal(first)
	}
	second := (Store{Root: s.Root}).Handle("mac", r, instant, backend)
	if !bytes.Equal(first.Result, second.Result) || effects.Load() != 1 {
		t.Fatal("duplicate effect")
	}
	r.Params = json.RawMessage(`{"proposal_id":"different"}`)
	if got := s.Handle("mac", r, instant, backend); got.Error != ErrConflict.Error() {
		t.Fatal("key collision", got)
	}
	crash := request("change.submit", "crash", struct{}{})
	func() {
		defer func() {
			if recover() == nil {
				t.Fatal("did not simulate crash")
			}
		}()
		s.Handle("mac", crash, instant, func(Device, Request, bool, func(string) (Operation, bool)) (any, error) {
			effects.Add(1)
			panic("lost after provider commit")
		})
	}()
	got := (Store{Root: s.Root}).Handle("mac", crash, instant, backend)
	if got.Error != "" || effects.Load() != 2 || !bytes.Contains(got.Result, []byte("already-observed")) {
		t.Fatal("crash repeated an effect", got)
	}
	private := s.Handle("mac", request("meeting.import", "failure", struct{}{}), instant, func(Device, Request, bool, func(string) (Operation, bool)) (any, error) {
		return nil, errors.New("open /private/secret: token ABC")
	})
	if private.Error != "operator.backend_unavailable" {
		t.Fatal("diagnostic leak", private)
	}
}
func TestTwoClientsSerializeRatificationAndSubmission(t *testing.T) {
	s := setup(t)
	d := device()
	d.ID = "second"
	if err := s.Enroll(d, instant); err != nil {
		t.Fatal(err)
	}
	var wg sync.WaitGroup
	var success atomic.Int32
	for _, id := range []string{"mac", "second"} {
		wg.Add(1)
		go func(id string) {
			defer wg.Done()
			r := s.Handle(id, request("plan.propose", "proposal", map[string]any{"expected_revision": 0}), instant, nil)
			if r.Error == "" {
				success.Add(1)
			} else if r.Error != ErrConflict.Error() {
				t.Error(r.Error)
			}
		}(id)
	}
	wg.Wait()
	if success.Load() != 1 {
		t.Fatal("two proposals won same revision")
	}
	var calls atomic.Int32
	backend := func(Device, Request, bool, func(string) (Operation, bool)) (any, error) {
		calls.Add(1)
		return true, nil
	}
	for range 8 {
		wg.Add(1)
		go func() {
			defer wg.Done()
			v := s.Handle("mac", request("change.submit", "one", struct{}{}), instant, backend)
			if v.Error != "" {
				t.Error(v.Error)
			}
		}()
	}
	wg.Wait()
	if calls.Load() != 1 {
		t.Fatal("concurrent duplicate submission")
	}
}
func TestCursorResetPermissionsAndFrames(t *testing.T) {
	s := setup(t)
	st, _ := s.Snapshot()
	r := call(t, s, request("events.list", "", map[string]any{"epoch": st.Epoch, "after": 0, "limit": 1}), instant)
	if !bytes.Contains(r.Result, []byte(`"cursor":1`)) {
		t.Fatal(r)
	}
	for _, epoch := range []string{"other", ""} {
		v := s.Handle("mac", request("events.list", "", map[string]any{"epoch": epoch, "after": 0, "limit": 1}), instant, nil)
		if v.Error != "operator.snapshot_required" {
			t.Fatal(v)
		}
	}
	if err := os.Chmod(filepath.Join(s.Root, "operator", "state.json"), 0644); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Snapshot(); err == nil {
		t.Fatal("world readable store accepted")
	}
	var in, out bytes.Buffer
	b, _ := json.Marshal(request("hello", "", struct{}{}))
	if err := WriteFrame(&in, b); err != nil {
		t.Fatal(err)
	}
	if err := Serve(&in, &out, func(r Request) Reply {
		return Reply{Version: 1, RequestID: r.RequestID, Result: json.RawMessage(`{"ok":true}`)}
	}); err != nil {
		t.Fatal(err)
	}
	got, err := ReadFrame(&out)
	if err != nil || !bytes.Contains(got, []byte(`"ok":true`)) {
		t.Fatal(string(got), err)
	}
	var header [4]byte
	binary.BigEndian.PutUint32(header[:], MaxFrameBytes+1)
	if _, err := ReadFrame(bytes.NewReader(header[:])); err == nil {
		t.Fatal("oversized frame")
	}
	if _, err := ReadFrame(bytes.NewReader([]byte{0, 0, 0, 4, 1})); err == nil {
		t.Fatal("partial frame")
	}
	if Decode([]byte(`{"version":1,"device_id":"victim"}`), &Request{}) == nil {
		t.Fatal("client-selected identity")
	}
}

```


## Complete source: internal/operator/plan.go

SHA-256: 863e95c57723dae880e9fc9d357816c71e6978cbaad118aabee87396008446d3

```text
// Package operator owns the human attention plan and enrolled remote clients.
// Scheduling never authorizes the work or the external effects being reviewed.
package operator

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"sort"
	"strings"
	"time"
)

var ErrInvalid = errors.New("operator.invalid")
var ErrConflict = errors.New("operator.revision_conflict")
var ErrDenied = errors.New("operator.denied")

type Scope struct {
	Organization string `json:"organization_id"`
	Project      string `json:"project_id"`
}

func (s Scope) Valid() bool { return ID(s.Organization) && ID(s.Project) }
func (s Scope) Key() string { return s.Organization + "/" + s.Project }
func ID(s string) bool {
	if len(s) == 0 || len(s) > 128 {
		return false
	}
	for _, c := range s {
		if !(c >= 'a' && c <= 'z' || c >= 'A' && c <= 'Z' || c >= '0' && c <= '9' || c == '_' || c == '-') {
			return false
		}
	}
	return true
}
func Digest(v any) string {
	b, _ := json.Marshal(v)
	h := sha256.Sum256(b)
	return hex.EncodeToString(h[:])
}
func validDigest(s string) bool { _, err := hex.DecodeString(s); return len(s) == 64 && err == nil }

type Window struct {
	ID    string    `json:"id"`
	Start time.Time `json:"start"`
	End   time.Time `json:"end"`
}
type Policy struct {
	WindowExceptions []string `json:"window_exceptions"`
	RestExceptions   []string `json:"rest_exceptions"`
	MaxPrepared      int      `json:"max_prepared"`
}
type Settings struct {
	OperatorID         string    `json:"operator_id"`
	ShiftID            string    `json:"shift_id"`
	Revision           uint64    `json:"revision"`
	Timezone           string    `json:"timezone"`
	AvailabilitySource string    `json:"availability_source"`
	ValidUntil         time.Time `json:"valid_until"`
	Projects           []Scope   `json:"projects"`
	Windows            []Window  `json:"windows"`
	Rest               []Window  `json:"rest"`
	Policy             Policy    `json:"policy"`
}

func (s Settings) Validate() error {
	if !ID(s.OperatorID) || !ID(s.ShiftID) || s.Revision == 0 || s.ValidUntil.IsZero() || len(s.Projects) == 0 || len(s.Projects) > 128 || len(s.Windows) > 512 || len(s.Rest) > 512 || s.Policy.MaxPrepared < 1 || s.Policy.MaxPrepared > 500 {
		return ErrInvalid
	}
	if _, err := time.LoadLocation(s.Timezone); err != nil {
		return ErrInvalid
	}
	if s.AvailabilitySource != "DECLARED" && s.AvailabilitySource != "AUTHORIZED_FREE_BUSY" {
		return ErrInvalid
	}
	seen := map[Scope]bool{}
	for _, p := range s.Projects {
		if !p.Valid() || seen[p] {
			return ErrInvalid
		}
		seen[p] = true
	}
	for _, windows := range [][]Window{s.Windows, s.Rest} {
		ids := map[string]bool{}
		for _, w := range windows {
			if !ID(w.ID) || ids[w.ID] || w.Start.IsZero() || !w.End.After(w.Start) || w.End.After(s.ValidUntil) {
				return ErrInvalid
			}
			ids[w.ID] = true
		}
	}
	ws := append([]Window(nil), s.Windows...)
	sort.Slice(ws, func(i, j int) bool { return ws[i].Start.Before(ws[j].Start) })
	for i := 1; i < len(ws); i++ {
		if ws[i].Start.Before(ws[i-1].End) {
			return ErrInvalid
		}
	}
	for _, classes := range [][]string{s.Policy.WindowExceptions, s.Policy.RestExceptions} {
		seen := map[string]bool{}
		for _, c := range classes {
			if !exception(c) || seen[c] {
				return ErrInvalid
			}
			seen[c] = true
		}
	}
	return nil
}
func exception(s string) bool { return s == "EXCEPTION" || s == "BLOCKED_REPAIR" || s == "UNCERTAINTY" }
func contains(values []string, v string) bool {
	for _, x := range values {
		if x == v {
			return true
		}
	}
	return false
}
func AllowedScope(scopes []Scope, s Scope) bool {
	for _, v := range scopes {
		if v == s {
			return true
		}
	}
	return false
}

type Decision struct {
	ID               string    `json:"id"`
	Scope            Scope     `json:"scope"`
	WorkID           string    `json:"work_id"`
	Revision         uint64    `json:"revision"`
	EvidenceDigest   string    `json:"evidence_digest"`
	Title            string    `json:"title"`
	Recommendation   string    `json:"recommendation"`
	Consequence      string    `json:"consequence"`
	Class            string    `json:"class"`
	QuestionKey      string    `json:"question_key"`
	Ready            bool      `json:"ready"`
	Earliest         time.Time `json:"earliest"`
	Deadline         time.Time `json:"deadline,omitempty"`
	EstimatedSeconds int       `json:"estimated_seconds"`
	Priority         int       `json:"priority"`
	Resolved         bool      `json:"resolved"`
}

func (d Decision) Validate() error {
	if !ID(d.ID) || !d.Scope.Valid() || !ID(d.WorkID) || d.Revision == 0 || !validDigest(d.EvidenceDigest) || strings.TrimSpace(d.Title) == "" || len(d.Title) > 512 || len(d.Recommendation) > 4096 || len(d.Consequence) > 4096 || d.Recommendation == "" || d.Consequence == "" || d.EstimatedSeconds < 1 || d.EstimatedSeconds > 86400 || d.Priority < 0 || d.Priority > 100 || !ID(d.QuestionKey) {
		return ErrInvalid
	}
	if !contains([]string{"BRIEFING", "MISSING_INFORMATION", "ARTIFACT_REVIEW", "COMPARISON", "CONFIRMATION", "EXCEPTION", "BLOCKED_REPAIR", "UNCERTAINTY"}, d.Class) {
		return ErrInvalid
	}
	return nil
}

type Correction struct {
	EvidenceDigest string    `json:"evidence_digest"`
	DecisionID     string    `json:"decision_id"`
	Revision       uint64    `json:"decision_revision"`
	Kind           string    `json:"kind"`
	Until          time.Time `json:"until,omitempty"`
	Reason         string    `json:"reason"`
	Scope          Scope     `json:"scope"`
	QuestionKey    string    `json:"question_key"`
	Priority       *int      `json:"priority,omitempty"`
}
type Slot struct {
	Decision Decision  `json:"decision"`
	WindowID string    `json:"window_id"`
	Start    time.Time `json:"start"`
	End      time.Time `json:"end"`
}
type Held struct {
	DecisionID string `json:"decision_id"`
	Reason     string `json:"reason"`
}
type Plan struct {
	ID               string     `json:"id"`
	Revision         uint64     `json:"revision"`
	InputDigest      string     `json:"input_digest"`
	State            string     `json:"state"`
	CompiledAt       time.Time  `json:"compiled_at"`
	RatifiedAt       *time.Time `json:"ratified_at,omitempty"`
	SettingsRevision uint64     `json:"settings_revision"`
	Slots            []Slot     `json:"slots"`
	Held             []Held     `json:"held"`
}

func inputDigest(s Settings, ds []Decision, cs []Correction) string {
	ds = append([]Decision(nil), ds...)
	sort.Slice(ds, func(i, j int) bool { return ds[i].ID < ds[j].ID })
	return Digest(struct {
		Settings    Settings
		Decisions   []Decision
		Corrections []Correction
	}{s, ds, cs})
}
func Compile(s Settings, decisions []Decision, corrections []Correction, at time.Time, revision uint64) (Plan, error) {
	if s.Validate() != nil || at.IsZero() || !s.ValidUntil.After(at) || revision == 0 {
		return Plan{}, ErrInvalid
	}
	ds := append([]Decision(nil), decisions...)
	seen := map[string]bool{}
	for _, d := range ds {
		if d.Validate() != nil || seen[d.ID] || !AllowedScope(s.Projects, d.Scope) {
			return Plan{}, ErrInvalid
		}
		seen[d.ID] = true
	}
	for i := range ds {
		for _, c := range corrections {
			if c.Kind == "PRIORITY" && c.DecisionID == ds[i].ID && c.Revision == ds[i].Revision && c.Priority != nil {
				ds[i].Priority = *c.Priority
			}
		}
	}
	sort.Slice(ds, func(i, j int) bool {
		a, b := ds[i], ds[j]
		if (a.Class == "BRIEFING") != (b.Class == "BRIEFING") {
			return a.Class == "BRIEFING"
		}
		if a.Priority != b.Priority {
			return a.Priority > b.Priority
		}
		if a.Deadline != b.Deadline {
			if a.Deadline.IsZero() {
				return false
			}
			if b.Deadline.IsZero() {
				return true
			}
			return a.Deadline.Before(b.Deadline)
		}
		return a.ID < b.ID
	})
	p := Plan{Revision: revision, InputDigest: inputDigest(s, decisions, corrections), State: "PROPOSED", CompiledAt: at.UTC(), SettingsRevision: s.Revision, Slots: []Slot{}, Held: []Held{}}
	ws := append([]Window(nil), s.Windows...)
	sort.Slice(ws, func(i, j int) bool { return ws[i].Start.Before(ws[j].Start) })
	rests := append([]Window(nil), s.Rest...)
	sort.Slice(rests, func(i, j int) bool { return rests[i].Start.Before(rests[j].Start) })
	for _, d := range ds {
		if d.Resolved {
			continue
		}
		reason := ""
		earliest := at
		if d.Earliest.After(earliest) {
			earliest = d.Earliest
		}
		for _, c := range corrections {
			if c.Kind == "SUPPRESS" && c.EvidenceDigest == d.EvidenceDigest && d.Class == "MISSING_INFORMATION" && c.Scope == d.Scope && c.QuestionKey == d.QuestionKey {
				reason = "DURABLE_ANSWER"
			}
			if c.DecisionID == d.ID && c.Revision == d.Revision {
				if c.Kind == "DECLINE" {
					reason = "DECLINED"
				}
				if c.Kind == "DEFER" && c.Until.After(earliest) {
					earliest = c.Until
					d.Earliest = c.Until
				}
			}
		}
		if reason == "" && !d.Ready {
			reason = "NOT_READY"
		}
		if reason == "" && len(p.Slots) >= s.Policy.MaxPrepared {
			reason = "PREPARATION_BUFFER_FULL"
		}
		if reason != "" {
			p.Held = append(p.Held, Held{d.ID, reason})
			continue
		}
		placed := false
		for _, w := range ws {
			start := w.Start
			if earliest.After(start) {
				start = earliest
			}
			occupied := append([]Window(nil), rests...)
			for _, slot := range p.Slots {
				occupied = append(occupied, Window{Start: slot.Start, End: slot.End})
			}
			sort.Slice(occupied, func(i, j int) bool { return occupied[i].Start.Before(occupied[j].Start) })
			duration := time.Duration(d.EstimatedSeconds) * time.Second
			for _, o := range occupied {
				if start.Before(o.End) && start.Add(duration).After(o.Start) {
					start = o.End
				}
			}
			// Briefings belong to a declared shift boundary, never a gap later in a window.
			if d.Class == "BRIEFING" && !start.Equal(w.Start) {
				continue
			}
			end := start.Add(duration)
			if start.Before(w.Start) || end.After(w.End) || (!d.Deadline.IsZero() && end.After(d.Deadline)) {
				continue
			}
			p.Slots = append(p.Slots, Slot{d, w.ID, start, end})
			placed = true
			break
		}
		if !placed {
			p.Held = append(p.Held, Held{d.ID, "NO_COHERENT_WINDOW"})
		}
	}
	sort.Slice(p.Slots, func(i, j int) bool { return p.Slots[i].Start.Before(p.Slots[j].Start) })
	p.ID = "plan_" + Digest(struct {
		Digest   string
		At       time.Time
		Revision uint64
	}{p.InputDigest, p.CompiledAt, revision})[:24]
	return p, nil
}

// Eligible is for unsolicited presentation; on-demand inspection is separate.
func Eligible(s Settings, p Plan, d Decision, now time.Time) bool {
	if now.Before(p.CompiledAt) || p.State != "RATIFIED" || p.SettingsRevision != s.Revision || !now.Before(s.ValidUntil) || d.Resolved || !d.Ready || now.Before(d.Earliest) {
		return false
	}
	if !d.Deadline.IsZero() && !now.Before(d.Deadline) {
		return false
	}
	for _, held := range p.Held {
		if held.DecisionID == d.ID {
			return false
		}
	}
	var planned *Slot
	for i := range p.Slots {
		if p.Slots[i].Decision.ID == d.ID && p.Slots[i].Decision.Revision == d.Revision {
			planned = &p.Slots[i]
			break
		}
	}
	if planned == nil || now.Before(planned.Decision.Earliest) {
		return false
	}
	inRest := false
	for _, r := range s.Rest {
		if !now.Before(r.Start) && now.Before(r.End) {
			inRest = true
		}
	}
	if inRest {
		return contains(s.Policy.RestExceptions, d.Class)
	}
	for _, slot := range p.Slots {
		if slot.Decision.ID == d.ID && slot.Decision.Revision == d.Revision && !now.Before(slot.Start) && now.Before(slot.End) {
			return true
		}
	}
	return contains(s.Policy.WindowExceptions, d.Class)
}

func normalizeSettings(s *Settings) {
	if s.Windows == nil {
		s.Windows = []Window{}
	}
	if s.Rest == nil {
		s.Rest = []Window{}
	}
	if s.Policy.WindowExceptions == nil {
		s.Policy.WindowExceptions = []string{}
	}
	if s.Policy.RestExceptions == nil {
		s.Policy.RestExceptions = []string{}
	}
}

```


## Complete source: internal/operator/protocol.go

SHA-256: 69127c7bfbcd9328a707db5849fff6fbf580df5dc6881806f43b0d8218073294

```text
package operator

import (
	"encoding/binary"
	"encoding/json"
	"errors"
	"io"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
)

const MaxFrameBytes = 1 << 20

// AvailabilityChange edits the one enrolled operator calendar. Clients cannot
// add organization scopes or claim a calendar integration through this method.
type AvailabilityChange struct {
	ExpectedRevision uint64    `json:"expected_revision"`
	ShiftID          string    `json:"shift_id"`
	Timezone         string    `json:"timezone"`
	ValidUntil       time.Time `json:"valid_until"`
	Windows          []Window  `json:"windows"`
	Rest             []Window  `json:"rest"`
	Policy           Policy    `json:"policy"`
}

// GatewayRequest is host-local only. The SSH forced command selects DeviceID;
// the remote Request deliberately has no device or runtime-root field.
type GatewayRequest struct {
	DeviceID string  `json:"device_id"`
	Request  Request `json:"request"`
}
type MeetingRef struct {
	Scope     Scope  `json:"scope"`
	MeetingID string `json:"meeting_id"`
}
type ImportRequest struct {
	Artifact meetings.AdmitTranscriptRequest `json:"artifact"`
	SHA256   string                          `json:"sha256"`
}
type DecideRequest struct {
	MeetingRef
	InterpretationID string               `json:"interpretation_id"`
	ActionID         string               `json:"action_id"`
	ArtifactSHA256   string               `json:"artifact_sha256"`
	State            meetings.ActionState `json:"state"`
}
type ChangeRef struct {
	Scope      Scope  `json:"scope"`
	ProposalID string `json:"proposal_id"`
}
type AuthorizeRequest struct {
	ChangeRef
	Observation  meetings.DocumentChangeObservation `json:"observation"`
	Confirmation meetings.SubmissionConfirmation    `json:"confirmation"`
}
type AuthorizationResult struct {
	Result               meetings.DocumentChangeAuthorizationResult `json:"result"`
	ReviewedBaseRevision string                                     `json:"reviewed_base_revision"`
}
type SubmitRequest struct {
	ChangeRef
	AuthorizationOperationID string `json:"authorization_operation_id"`
}

// Serve processes one bounded request at a time. Backpressure never accumulates
// an unbounded queue and a dropped channel never owns the lifetime of work.
// The deployment adapter supplies read/write deadlines (SSH idle timeout).
func Serve(in io.Reader, out io.Writer, dispatch func(Request) Reply) error {
	for {
		b, err := ReadFrame(in)
		if err == io.EOF {
			return nil
		}
		if err != nil {
			return err
		}
		var r Request
		if Decode(b, &r) != nil {
			return errors.New("operator.invalid_request")
		}
		reply := dispatch(r)
		encoded, err := json.Marshal(reply)
		if err != nil {
			return err
		}
		if len(encoded) > MaxFrameBytes {
			encoded, _ = json.Marshal(Reply{Version: 1, RequestID: r.RequestID, Error: "operator.response_limit"})
		}
		if err := WriteFrame(out, encoded); err != nil {
			return err
		}
	}
}
func ReadFrame(r io.Reader) ([]byte, error) {
	var size [4]byte
	if _, err := io.ReadFull(r, size[:]); err != nil {
		return nil, err
	}
	n := binary.BigEndian.Uint32(size[:])
	if n == 0 || n > MaxFrameBytes {
		return nil, errors.New("operator.invalid_frame")
	}
	b := make([]byte, n)
	_, err := io.ReadFull(r, b)
	return b, err
}
func WriteFrame(w io.Writer, b []byte) error {
	if len(b) == 0 || len(b) > MaxFrameBytes {
		return errors.New("operator.invalid_frame")
	}
	var size [4]byte
	binary.BigEndian.PutUint32(size[:], uint32(len(b)))
	for _, part := range [][]byte{size[:], b} {
		for len(part) > 0 {
			n, err := w.Write(part)
			if err != nil {
				return err
			}
			if n <= 0 {
				return io.ErrShortWrite
			}
			part = part[n:]
		}
	}
	return nil
}

```


## Complete source: internal/operator/protocol_test.go

SHA-256: e2066063c6b703da2a1cd26d4886fafc1a22789b358c4b999b2cb0b464d0abfa

```text
package operator

import (
	"encoding/json"
	"os"
	"path/filepath"
	"testing"
	"time"

	"github.com/santhosh-tekuri/jsonschema/v6"
)

func protocolCompiler(t *testing.T) *jsonschema.Compiler {
	t.Helper()
	c := jsonschema.NewCompiler()
	c.AssertFormat()
	for _, name := range []string{"operator-v1.schema.json", "meeting-v1.schema.json", "document-change-v1.schema.json"} {
		b, err := os.ReadFile(filepath.Join("..", "..", "protocol", name))
		if err != nil {
			t.Fatal(err)
		}
		var v any
		if err := json.Unmarshal(b, &v); err != nil {
			t.Fatal(err)
		}
		if err := c.AddResource("https://zero.employee/protocol/"+name, v); err != nil {
			t.Fatal(err)
		}
	}
	return c
}
func TestProtocolFixturesAndRuntimePlanConform(t *testing.T) {
	c := protocolCompiler(t)
	for _, tc := range []struct {
		file, def string
		target    any
	}{
		{"hello-request.json", "request", &Request{}}, {"propose-request.json", "request", &Request{}}, {"import-request.json", "request", &Request{}}, {"submit-request.json", "request", &Request{}},
		{"settings.json", "settings", &Settings{}}, {"device.json", "device", &Device{}}, {"decision.json", "decision", &Decision{}},
	} {
		t.Run(tc.file, func(t *testing.T) {
			b, err := os.ReadFile(filepath.Join("..", "..", "protocol", "fixtures", "operator-v1", tc.file))
			if err != nil {
				t.Fatal(err)
			}
			var v any
			if err := json.Unmarshal(b, &v); err != nil {
				t.Fatal(err)
			}
			schema, err := c.Compile("https://zero.employee/protocol/operator-v1.schema.json#/$defs/" + tc.def)
			if err != nil {
				t.Fatal(err)
			}
			if err := schema.Validate(v); err != nil {
				t.Fatal(err)
			}
			if Decode(b, tc.target) != nil {
				t.Fatal("Go/schema disagreement")
			}
		})
	}
	p, err := Compile(settings(), []Decision{decision("a", alpha)}, nil, instant, 1)
	if err != nil {
		t.Fatal(err)
	}
	b, _ := json.Marshal(p)
	var v any
	_ = json.Unmarshal(b, &v)
	schema, err := c.Compile("https://zero.employee/protocol/operator-v1.schema.json#/$defs/plan")
	if err != nil {
		t.Fatal(err)
	}
	if err := schema.Validate(v); err != nil {
		t.Fatal("runtime plan violates app schema", err)
	}
	schema, err = c.Compile("https://zero.employee/protocol/operator-v1.schema.json")
	if err != nil {
		t.Fatal(err)
	}
	for _, raw := range []string{`{"version":1,"request_id":"x","method":"terminal.activate","params":{}}`, `{"version":1,"request_id":"x","method":"hello","device_id":"victim","params":{}}`, `{"version":1,"request_id":"x","method":"change.submit","operation_id":"s","params":{"scope":{"organization_id":"a","project_id":"b"},"proposal_id":"proposal_gateway0123456789","authorization_operation_id":"a","github_subject_id":123}}`} {
		var v any
		_ = json.Unmarshal([]byte(raw), &v)
		if schema.Validate(v) == nil {
			t.Fatal("schema allowed privileged input", raw)
		}
	}
}
func TestEligibilityExpiresAtRestBoundaryAndNextShiftStartsFresh(t *testing.T) {
	s := setup(t)
	d := decision("d", alpha)
	if err := s.PutDecision(d, instant); err != nil {
		t.Fatal(err)
	}
	p, err := s.Prepare(instant)
	if err != nil {
		t.Fatal(err)
	}
	call(t, s, request("plan.ratify", "ratify", ref(p)), instant)
	r := call(t, s, request("plan.get", "", struct{}{}), instant.Add(2*time.Hour-time.Second))
	var v struct {
		Expires time.Time `json:"eligibility_expires_at"`
	}
	if err := json.Unmarshal(r.Result, &v); err != nil {
		t.Fatal(err)
	}
	if v.Expires.After(instant.Add(2 * time.Hour)) {
		t.Fatal("late cached presentation can cross rest")
	}
	call(t, s, request("plan.shutdown", "shutdown", ref(p)), instant)
	st, _ := s.Snapshot()
	if st.Plan.State != "CLOSED" || st.Decisions[d.ID].Resolved {
		t.Fatal("shutdown approved unfinished work")
	}
	next := settings()
	next.Revision++
	next.ShiftID = "shift-2"
	if err := s.Configure(next, instant); err != nil {
		t.Fatal(err)
	}
	q, err := s.Prepare(instant)
	if err != nil || q.ID == p.ID || q.State != "PROPOSED" {
		t.Fatal("new shift stuck in old shutdown", q, err)
	}
	st, _ = s.Snapshot()
	if st.Plans[p.ID].State != "CLOSED" {
		t.Fatal("old plan lost")
	}
}

func TestRemoteAvailabilityCorrectionCannotExpandScope(t *testing.T) {
	s := setup(t)
	settings := settings()
	change := AvailabilityChange{ExpectedRevision: 1, ShiftID: "tomorrow", Timezone: settings.Timezone, ValidUntil: settings.ValidUntil, Windows: settings.Windows, Rest: settings.Rest, Policy: settings.Policy}
	call(t, s, request("availability.update", "calendar", change), instant)
	st, err := s.Snapshot()
	if err != nil || st.Settings.Revision != 2 || st.Settings.ShiftID != "tomorrow" || len(st.Settings.Projects) != 2 || st.Plan.State != "PROPOSED" {
		t.Fatal("availability did not compile", st, err)
	}
	if v := s.Handle("mac", request("availability.update", "stale-calendar", change), instant, nil); v.Error != ErrConflict.Error() {
		t.Fatal("stale availability accepted", v)
	}
	b, _ := json.Marshal(change)
	var p map[string]any
	_ = json.Unmarshal(b, &p)
	p["projects"] = []Scope{{Organization: "victim", Project: "private"}}
	p["expected_revision"] = 2
	if v := s.Handle("mac", request("availability.update", "expand", p), instant, nil); v.Error != ErrInvalid.Error() {
		t.Fatal("calendar altered authorization scope", v)
	}
}

func TestDurableAnswerDoesNotHideChangedEvidence(t *testing.T) {
	s := settings()
	d := decision("d", alpha)
	d.Class = "MISSING_INFORMATION"
	c := Correction{Kind: "SUPPRESS", Scope: d.Scope, QuestionKey: d.QuestionKey, EvidenceDigest: d.EvidenceDigest}
	d.EvidenceDigest = Digest("different relevant facts")
	d.Revision++
	p, err := Compile(s, []Decision{d}, []Correction{c}, instant, 1)
	if err != nil || len(p.Slots) != 1 {
		t.Fatal("material change silently suppressed", p, err)
	}
}

func TestAmbiguousJSONIsRejected(t *testing.T) {
	for _, b := range [][]byte{[]byte(`{"scope":{"project_id":"safe","project_id":"other"}}`), []byte("{\"method\":\"\xff\"}"), []byte(`{} {}`)} {
		var v any
		if Decode(b, &v) == nil {
			t.Fatalf("ambiguous JSON accepted %q", b)
		}
	}
}

```


## Complete source: internal/operator/store.go

SHA-256: 4a6100f1810392f65d0d97373ca4988a02674435c546119eaa4a9d2ff3d736ba

```text
package operator

import (
	"bytes"
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"errors"
	"io"
	"os"
	"path/filepath"
	"strings"
	"time"
	"unicode/utf8"
)

type Binding struct {
	Scope           Scope  `json:"scope"`
	CapsuleID       string `json:"capsule_id"`
	GitHubSubjectID int64  `json:"github_subject_id"`
}
type Device struct {
	ID           string    `json:"id"`
	OperatorID   string    `json:"operator_id"`
	Revision     uint64    `json:"revision"`
	Revoked      bool      `json:"revoked"`
	ExpiresAt    time.Time `json:"expires_at"`
	Scopes       []Scope   `json:"scopes"`
	Capabilities []string  `json:"capabilities"`
	Bindings     []Binding `json:"bindings"`
}

func (d Device) Validate() error {
	if !ID(d.ID) || !ID(d.OperatorID) || d.Revision == 0 || d.ExpiresAt.IsZero() || len(d.Scopes) == 0 || len(d.Scopes) > 128 {
		return ErrInvalid
	}
	seen := map[Scope]bool{}
	for _, s := range d.Scopes {
		if !s.Valid() || seen[s] {
			return ErrInvalid
		}
		seen[s] = true
	}
	seenCapabilities := map[string]bool{}
	for _, c := range d.Capabilities {
		if seenCapabilities[c] {
			return ErrInvalid
		}
		seenCapabilities[c] = true
		if !contains([]string{"read", "plan", "intake", "decide", "submit"}, c) {
			return ErrInvalid
		}
	}
	seen = map[Scope]bool{}
	for _, b := range d.Bindings {
		if !AllowedScope(d.Scopes, b.Scope) || !ID(b.CapsuleID) || b.GitHubSubjectID <= 0 || seen[b.Scope] {
			return ErrInvalid
		}
		seen[b.Scope] = true
	}
	return nil
}

type Request struct {
	Version     int             `json:"version"`
	RequestID   string          `json:"request_id"`
	Method      string          `json:"method"`
	OperationID string          `json:"operation_id,omitempty"`
	Params      json.RawMessage `json:"params,omitempty"`
}
type Reply struct {
	Version   int             `json:"version"`
	RequestID string          `json:"request_id"`
	Result    json.RawMessage `json:"result,omitempty"`
	Error     string          `json:"error,omitempty"`
}
type Operation struct {
	ID             string          `json:"id"`
	DeviceID       string          `json:"device_id"`
	DeviceRevision uint64          `json:"device_revision"`
	Digest         string          `json:"digest"`
	Method         string          `json:"method"`
	State          string          `json:"state"`
	Result         json.RawMessage `json:"result,omitempty"`
	Error          string          `json:"error,omitempty"`
	RecordedAt     time.Time       `json:"recorded_at"`
}
type Event struct {
	Sequence  uint64    `json:"sequence"`
	Kind      string    `json:"kind"`
	Reference string    `json:"reference"`
	At        time.Time `json:"at"`
}
type State struct {
	Version            int                  `json:"version"`
	Epoch              string               `json:"epoch"`
	Settings           *Settings            `json:"settings,omitempty"`
	Devices            map[string]Device    `json:"devices"`
	Decisions          map[string]Decision  `json:"decisions"`
	Corrections        []Correction         `json:"corrections"`
	Plan               *Plan                `json:"plan,omitempty"`
	Plans              map[string]Plan      `json:"plans"`
	PlanRevision       uint64               `json:"plan_revision"`
	Operations         map[string]Operation `json:"operations"`
	Events             []Event              `json:"events"`
	Sequence           uint64               `json:"sequence"`
	Presentations      map[string]time.Time `json:"presentations"`
	RatifiedShifts     uint64               `json:"ratified_shifts"`
	ShiftRatifications map[string]time.Time `json:"shift_ratifications"`
}
type Store struct{ Root string }

const maxStateBytes = 32 << 20

func (s Store) directory() (string, error) {
	if !filepath.IsAbs(s.Root) {
		return "", ErrInvalid
	}
	root, err := filepath.EvalSymlinks(s.Root)
	if err != nil {
		return "", err
	}
	dir := filepath.Join(root, "operator")
	if err = os.Mkdir(dir, 0700); err != nil && !errors.Is(err, os.ErrExist) {
		return "", err
	}
	stat, err := os.Lstat(dir)
	if err != nil || !stat.IsDir() || stat.Mode()&os.ModeSymlink != 0 || stat.Mode().Perm()&0077 != 0 {
		return "", errors.New("operator.unsafe_store")
	}
	return dir, nil
}
func privateFile(path string) error {
	st, err := os.Lstat(path)
	if errors.Is(err, os.ErrNotExist) {
		return nil
	}
	if err != nil {
		return err
	}
	if !st.Mode().IsRegular() || st.Mode().Perm()&0077 != 0 {
		return errors.New("operator.unsafe_file")
	}
	return nil
}
func (s Store) transaction(fn func(*State, func() error) error) error {
	dir, err := s.directory()
	if err != nil {
		return err
	}
	lockPath := filepath.Join(dir, "lock")
	if err = privateFile(lockPath); err != nil {
		return err
	}
	lock, err := os.OpenFile(lockPath, os.O_CREATE|os.O_RDWR, 0600)
	if err != nil {
		return err
	}
	defer lock.Close()
	if err = lockFile(lock); err != nil {
		return err
	}
	defer unlockFile(lock)
	path := filepath.Join(dir, "state.json")
	if err = privateFile(path); err != nil {
		return err
	}
	state := State{Version: 1, Devices: map[string]Device{}, Decisions: map[string]Decision{}, Operations: map[string]Operation{}, Presentations: map[string]time.Time{}, ShiftRatifications: map[string]time.Time{}, Plans: map[string]Plan{}}
	f, err := os.Open(path)
	if err == nil {
		defer f.Close()
		b, e := io.ReadAll(io.LimitReader(f, maxStateBytes+1))
		if e != nil || len(b) > maxStateBytes {
			return errors.New("operator.store_limit")
		}
		if json.Unmarshal(b, &state) != nil || state.Version != 1 || state.Epoch == "" || state.Devices == nil || state.Decisions == nil || state.Operations == nil || state.Presentations == nil || state.ShiftRatifications == nil || state.Plans == nil {
			return errors.New("operator.corrupt_store")
		}
	}
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	if state.Epoch == "" {
		var b [16]byte
		if _, err = rand.Read(b[:]); err != nil {
			return err
		}
		state.Epoch = hex.EncodeToString(b[:])
	}
	save := func() error {
		if state.Plan != nil {
			state.Plans[state.Plan.ID] = *state.Plan
		}
		b, e := json.Marshal(state)
		if e != nil {
			return e
		}
		if len(b) > maxStateBytes {
			return errors.New("operator.store_limit")
		}
		tmp, e := os.CreateTemp(dir, ".state-")
		if e != nil {
			return e
		}
		defer os.Remove(tmp.Name())
		if _, e = tmp.Write(b); e == nil {
			e = tmp.Sync()
		}
		closeErr := tmp.Close()
		if e != nil {
			return e
		}
		if closeErr != nil {
			return closeErr
		}
		if e = os.Rename(tmp.Name(), path); e != nil {
			return e
		}
		folder, e := os.Open(dir)
		if e != nil {
			return e
		}
		defer folder.Close()
		return folder.Sync()
	}
	return fn(&state, save)
}
func event(s *State, kind, reference string, now time.Time) {
	s.Sequence++
	s.Events = append(s.Events, Event{s.Sequence, kind, reference, now.UTC()})
	if len(s.Events) > 4096 {
		s.Events = append([]Event(nil), s.Events[len(s.Events)-4096:]...)
	}
}
func stale(s *State) {
	if s.Plan != nil && s.Plan.State != "CLOSED" {
		s.Plan.State = "STALE"
	}
}
func decisions(s *State) []Decision {
	out := make([]Decision, 0, len(s.Decisions))
	for _, d := range s.Decisions {
		out = append(out, d)
	}
	return out
}
func (s Store) Configure(settings Settings, now time.Time) error {
	normalizeSettings(&settings)
	if settings.Validate() != nil || !settings.ValidUntil.After(now) {
		return ErrInvalid
	}
	return s.transaction(func(st *State, save func() error) error {
		if st.Settings != nil {
			if Digest(*st.Settings) == Digest(settings) {
				return nil
			}
			if st.Settings.OperatorID != settings.OperatorID || settings.Revision != st.Settings.Revision+1 {
				return ErrConflict
			}
		}
		if st.Settings == nil && settings.Revision != 1 {
			return ErrConflict
		}
		for _, d := range st.Decisions {
			if !AllowedScope(settings.Projects, d.Scope) && !d.Resolved {
				return ErrConflict
			}
		}
		if st.Settings != nil && st.Settings.ShiftID != settings.ShiftID {
			st.Plan = nil
		}
		st.Settings = &settings
		stale(st)
		event(st, "availability.changed", settings.OperatorID, now)
		return save()
	})
}
func (s Store) Enroll(d Device, now time.Time) error {
	if d.Validate() != nil || (!d.Revoked && !d.ExpiresAt.After(now)) {
		return ErrInvalid
	}
	return s.transaction(func(st *State, save func() error) error {
		if st.Settings == nil || d.OperatorID != st.Settings.OperatorID {
			return ErrDenied
		}
		for _, scope := range d.Scopes {
			if !AllowedScope(st.Settings.Projects, scope) {
				return ErrDenied
			}
		}
		if old, ok := st.Devices[d.ID]; ok {
			if Digest(old) == Digest(d) {
				return nil
			}
			if old.OperatorID != d.OperatorID || d.Revision != old.Revision+1 {
				return ErrConflict
			}
		} else if d.Revision != 1 {
			return ErrConflict
		}
		st.Devices[d.ID] = d
		event(st, "device.changed", d.ID, now)
		return save()
	})
}
func (s Store) PutDecision(d Decision, now time.Time) error {
	if d.Validate() != nil {
		return ErrInvalid
	}
	return s.transaction(func(st *State, save func() error) error {
		if st.Settings == nil || !AllowedScope(st.Settings.Projects, d.Scope) {
			return ErrDenied
		}
		if old, ok := st.Decisions[d.ID]; ok {
			if Digest(old) == Digest(d) {
				return nil
			}
			if old.Scope != d.Scope || old.WorkID != d.WorkID || d.Revision != old.Revision+1 {
				return ErrConflict
			}
		} else if d.Revision != 1 {
			return ErrConflict
		}
		st.Decisions[d.ID] = d
		stale(st)
		event(st, "decision.changed", d.ID, now)
		return save()
	})
}
func (s Store) Snapshot() (State, error) {
	var result State
	err := s.transaction(func(st *State, _ func() error) error { result = *st; return nil })
	return result, err
}

// Backend is called only after a durable operation reservation. On recovery it
// must read back/reconcile its own effect journal, never blindly repeat effects.
type Backend func(Device, Request, bool, func(string) (Operation, bool)) (any, error)

func (s Store) Handle(deviceID string, r Request, now time.Time, backend Backend) Reply {
	reply := Reply{Version: 1, RequestID: r.RequestID}
	if r.Version != 1 || !ID(r.RequestID) || len(r.Params) > 768<<10 {
		reply.Error = "operator.invalid_request"
		return reply
	}
	err := s.transaction(func(st *State, save func() error) error {
		d, ok := st.Devices[deviceID]
		if !ok || d.Revoked || !now.Before(d.ExpiresAt) || st.Settings == nil || d.OperatorID != st.Settings.OperatorID {
			return ErrDenied
		}
		for _, scope := range d.Scopes {
			if !AllowedScope(st.Settings.Projects, scope) {
				return ErrDenied
			}
		}
		if st.Settings.Validate() != nil {
			return ErrInvalid
		}
		capability, mutation := methodCapability(r.Method)
		if capability == "" || !contains(d.Capabilities, capability) {
			return ErrDenied
		}
		if capability == "plan" {
			for _, scope := range st.Settings.Projects {
				if !AllowedScope(d.Scopes, scope) {
					return ErrDenied
				}
			}
		}
		lookup := func(id string) (Operation, bool) {
			op, ok := st.Operations[d.ID+"/"+id]
			return op, ok && op.DeviceRevision == d.Revision
		}
		if !mutation {
			var value any
			var e error
			if r.Method == "meeting.get" || r.Method == "change.get" {
				if backend == nil {
					return ErrDenied
				}
				value, e = backend(d, r, false, lookup)
			} else {
				value, e = read(st, d, r, now)
			}
			if e != nil {
				return e
			}
			reply.Result, _ = json.Marshal(value)
			return nil
		}
		if !ID(r.OperationID) {
			return ErrInvalid
		}
		key := d.ID + "/" + r.OperationID
		canonical := any(nil)
		if len(r.Params) > 0 {
			dec := json.NewDecoder(bytes.NewReader(r.Params))
			dec.UseNumber()
			if dec.Decode(&canonical) != nil {
				return ErrInvalid
			}
		}
		digest := Digest(struct {
			Method string
			Params any
		}{r.Method, canonical})
		old, exists := st.Operations[key]
		if exists && old.DeviceRevision != d.Revision {
			return ErrDenied
		}
		if exists && old.Digest != digest {
			return ErrConflict
		}
		if exists && old.State == "COMPLETED" {
			reply.Result = old.Result
			reply.Error = old.Error
			return nil
		}
		if !exists {
			old = Operation{ID: r.OperationID, DeviceID: d.ID, DeviceRevision: d.Revision, Digest: digest, Method: r.Method, State: "RESERVED", RecordedAt: now.UTC()}
			st.Operations[key] = old
			event(st, "operation.reserved", r.OperationID, now)
			if err := save(); err != nil {
				return err
			}
		}
		var value any
		var e error
		if r.Method == "meeting.import" || r.Method == "meeting.decide" || r.Method == "change.authorize" || r.Method == "change.submit" {
			if backend == nil {
				return ErrDenied
			}
			value, e = backend(d, r, exists, lookup)
		} else {
			value, e = mutate(st, d, r, now)
		}
		if output, ok := value.(BackendOutput); ok && e == nil {
			value = output.Value
			if ref := output.ResolvedWork; ref != nil {
				if v, ok := st.Decisions[ref.ProposalID]; ok && v.Scope == ref.Scope && !v.Resolved {
					v.Resolved = true
					v.Revision++
					st.Decisions[v.ID] = v
					stale(st)
					event(st, "decision.resolved", v.ID, now)
				}
			}
		}
		if e != nil {
			old.Error = publicError(e)
			old.State = "COMPLETED"
			if r.Method == "change.submit" {
				old.State = "RECONCILING"
			}
		} else {
			old.Error = ""
			old.Result, e = json.Marshal(value)
			if e != nil {
				return e
			}
			old.State = "COMPLETED"
		}
		st.Operations[key] = old
		event(st, "operation."+strings.ToLower(old.State), r.OperationID, now)
		if err := save(); err != nil {
			return err
		}
		reply.Result = old.Result
		reply.Error = old.Error
		return nil
	})
	if err != nil {
		reply.Result = nil
		reply.Error = publicError(err)
	}
	return reply
}
func methodCapability(m string) (string, bool) {
	switch m {
	case "hello", "operation.get", "work.list", "events.list":
		return "read", false
	case "meeting.get", "change.get":
		return "read", false
	case "plan.get":
		return "plan", false
	case "availability.update", "plan.propose", "plan.ratify", "plan.correct", "plan.shutdown", "presentation.record":
		return "plan", true
	case "meeting.import":
		return "intake", true
	case "meeting.decide", "change.authorize":
		return "decide", true
	case "change.submit":
		return "submit", true
	}
	return "", false
}
func Decode(b []byte, v any) error {
	if len(b) == 0 {
		b = []byte("{}")
	}
	if !utf8.Valid(b) {
		return ErrInvalid
	}
	check := json.NewDecoder(bytes.NewReader(b))
	check.UseNumber()
	if uniqueJSON(check, 0) != nil {
		return ErrInvalid
	}
	if _, err := check.Token(); err != io.EOF {
		return ErrInvalid
	}
	dec := json.NewDecoder(bytes.NewReader(b))
	dec.DisallowUnknownFields()
	if err := dec.Decode(v); err != nil {
		return ErrInvalid
	}
	var extra any
	if dec.Decode(&extra) != io.EOF {
		return ErrInvalid
	}
	return nil
}

// Paths, transcripts and provider diagnostics stay on the host. Remote errors
// are stable codes; no backend error message is serialized blindly.
func publicError(err error) string {
	for _, prefix := range []string{"operator.", "meetings.", "delivery."} {
		v := err.Error()
		if strings.HasPrefix(v, prefix) && len(v) <= 100 && !strings.ContainsAny(v, " /:\n\r\t") {
			return v
		}
	}
	return "operator.backend_unavailable"
}

// Prepare is host-driven and never rewrites a current ratified/proposed plan.
func (s Store) Prepare(now time.Time) (Plan, error) {
	var p Plan
	err := s.transaction(func(st *State, save func() error) error {
		if st.Settings == nil {
			return ErrDenied
		}
		if st.Plan != nil && st.Plan.State != "STALE" {
			p = *st.Plan
			return nil
		}
		var err error
		p, err = Compile(*st.Settings, decisions(st), st.Corrections, now, st.PlanRevision+1)
		if err != nil {
			return err
		}
		st.Plan = &p
		st.PlanRevision = p.Revision
		event(st, "plan.proposed", p.ID, now)
		return save()
	})
	return p, err
}

type BackendOutput struct {
	Value        any
	ResolvedWork *ChangeRef
}

func (s Store) Revoke(id string, now time.Time) error {
	return s.transaction(func(st *State, save func() error) error {
		d, ok := st.Devices[id]
		if !ok {
			return ErrDenied
		}
		if d.Revoked {
			return nil
		}
		d.Revoked = true
		d.Revision++
		st.Devices[id] = d
		event(st, "device.revoked", id, now)
		return save()
	})
}

func (s Store) SupersedeDecision(previous, successor string, scope Scope, now time.Time) error {
	return s.transaction(func(st *State, save func() error) error {
		d, ok := st.Decisions[previous]
		if !ok {
			return nil
		}
		next, ok := st.Decisions[successor]
		if !ok || d.Scope != scope || next.Scope != scope {
			return ErrDenied
		}
		if d.Resolved {
			return nil
		}
		d.Resolved = true
		d.Revision++
		st.Decisions[d.ID] = d
		stale(st)
		event(st, "decision.superseded", d.ID, now)
		return save()
	})
}

// Duplicate keys and excessive nesting are refused before decoding into a
// typed request, so no parser can select a different scope/confirmation value.
func uniqueJSON(dec *json.Decoder, depth int) error {
	if depth > 64 {
		return ErrInvalid
	}
	token, err := dec.Token()
	if err != nil {
		return err
	}
	delimiter, ok := token.(json.Delim)
	if !ok {
		return nil
	}
	switch delimiter {
	case '{':
		keys := map[string]bool{}
		for dec.More() {
			key, err := dec.Token()
			if err != nil {
				return err
			}
			name, ok := key.(string)
			if !ok || keys[name] {
				return ErrInvalid
			}
			keys[name] = true
			if err := uniqueJSON(dec, depth+1); err != nil {
				return err
			}
		}
		end, err := dec.Token()
		if err != nil || end != json.Delim('}') {
			return ErrInvalid
		}
	case '[':
		for dec.More() {
			if err := uniqueJSON(dec, depth+1); err != nil {
				return err
			}
		}
		end, err := dec.Token()
		if err != nil || end != json.Delim(']') {
			return ErrInvalid
		}
	default:
		return ErrInvalid
	}
	return nil
}

```


## Complete source: internal/service/api.go

SHA-256: 73c907af29b8aef972ee0c95493c6cf3306f10fb8423da02e2269ec2ca131608

```text
package service

import (
	"context"
	"encoding/binary"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"os"
	"path/filepath"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
)

const (
	APIVersion   = 1
	MaxFrameSize = 1 << 20
)

type RequestEnvelope struct {
	APIVersion int             `json:"api_version"`
	RequestID  string          `json:"request_id"`
	Method     string          `json:"method"`
	Params     json.RawMessage `json:"params,omitempty"`
}

type ErrorEnvelope struct {
	Code    string `json:"code"`
	Message string `json:"message"`
}

type ResponseEnvelope struct {
	APIVersion int            `json:"api_version"`
	RequestID  string         `json:"request_id"`
	Result     any            `json:"result,omitempty"`
	Error      *ErrorEnvelope `json:"error,omitempty"`
}

type Handler func(context.Context, RequestEnvelope) ResponseEnvelope

type APIServer struct {
	socketPath string
	handler    Handler
	listener   *net.UnixListener
}

func NewAPIServer(runtimeRoot string, handler Handler) *APIServer {
	return &APIServer{socketPath: filepath.Join(runtimeRoot, "service", "zeo.sock"), handler: handler}
}

func (s *APIServer) SocketPath() string { return s.socketPath }

func (s *APIServer) Listen() error {
	if err := os.MkdirAll(filepath.Dir(s.socketPath), 0o700); err != nil {
		return err
	}
	if err := os.Chmod(filepath.Dir(s.socketPath), 0o700); err != nil {
		return err
	}
	// The coordinator fence must already be held, so an existing socket is a
	// stale crash artifact and can be removed safely.
	if err := os.Remove(s.socketPath); err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	address := &net.UnixAddr{Name: s.socketPath, Net: "unix"}
	listener, err := net.ListenUnix("unix", address)
	if err != nil {
		return err
	}
	if err := os.Chmod(s.socketPath, 0o600); err != nil {
		listener.Close()
		return err
	}
	s.listener = listener
	return nil
}

func (s *APIServer) Serve(ctx context.Context) error {
	if s.listener == nil {
		return errors.New("API server is not listening")
	}
	go func() {
		<-ctx.Done()
		s.listener.Close()
	}()
	for {
		conn, err := s.listener.AcceptUnix()
		if err != nil {
			if ctx.Err() != nil || errors.Is(err, net.ErrClosed) {
				return nil
			}
			return err
		}
		go s.serveConn(ctx, conn)
	}
}

func (s *APIServer) Close() error {
	if s.listener == nil {
		return nil
	}
	err := s.listener.Close()
	_ = os.Remove(s.socketPath)
	return err
}

func (s *APIServer) serveConn(ctx context.Context, conn *net.UnixConn) {
	defer conn.Close()
	if err := verifyPeerOwner(conn); err != nil {
		return
	}
	_ = conn.SetDeadline(time.Now().Add(10 * time.Second))
	payload, err := readFrame(conn)
	if err != nil {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, Error: &ErrorEnvelope{Code: "invalid_frame", Message: err.Error()}}))
		return
	}
	var request RequestEnvelope
	if err := json.Unmarshal(payload, &request); err != nil {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, Error: &ErrorEnvelope{Code: "invalid_json", Message: err.Error()}}))
		return
	}
	if request.APIVersion != APIVersion {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "unsupported_version", Message: "unsupported api_version"}}))
		return
	}
	if strings.HasPrefix(request.Method, "terminal.") || strings.HasPrefix(request.Method, "console.") {
		peer, err := processidentity.Peer(conn)
		if err != nil {
			prefix := strings.SplitN(request.Method, ".", 2)[0]
			_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: prefix + ".peer_unavailable", Message: "kernel peer identity unavailable"}}))
			return
		}
		if strings.HasPrefix(request.Method, "console.") {
			ctx = context.WithValue(ctx, consolePeerKey{}, peer)
			// One request per connection. Disconnect cancels observation work;
			// the existing connection deadline/Close also releases this reader.
			var cancel context.CancelFunc
			ctx, cancel = context.WithCancel(ctx)
			defer cancel()
			go func() { var extra [1]byte; _, _ = conn.Read(extra[:]); cancel() }()
		} else {
			ctx = context.WithValue(ctx, terminalPeerKey{}, peer)
		}
	}
	if strings.HasPrefix(request.Method, "terminal.") {
		budget := 30 * time.Second
		if request.Method == "terminal.activate" {
			budget = TerminalActivationHandlerBudget
		}
		var cancel context.CancelFunc
		ctx, cancel = context.WithTimeout(ctx, budget)
		defer cancel()
	}
	response := s.handler(ctx, request)
	// Request-read time and handler work must not consume the reply write budget.
	_ = conn.SetWriteDeadline(time.Now().Add(10 * time.Second))
	response.APIVersion = APIVersion
	response.RequestID = request.RequestID
	_ = writeFrame(conn, mustJSON(response))
}

func Call(ctx context.Context, socketPath string, request RequestEnvelope) (ResponseEnvelope, error) {
	dialer := net.Dialer{Timeout: 2 * time.Second}
	if request.Method == "terminal.activate" {
		dialer.Timeout = TerminalActivationDialBudget
	}
	raw, err := dialer.DialContext(ctx, "unix", socketPath)
	if err != nil {
		return ResponseEnvelope{}, err
	}
	defer raw.Close()
	conn := raw.(*net.UnixConn)
	if request.Method == "terminal.activate" || request.Method == "terminal.challenge" {
		server, err := processidentity.Peer(conn)
		executable, exeErr := os.Executable()
		if err != nil || exeErr != nil || server.UID != uint32(os.Getuid()) || server.Executable != executable {
			return ResponseEnvelope{}, errors.New("terminal.coordinator_identity_mismatch")
		}
	}
	budget := 10 * time.Second
	if request.Method == "operator.request" {
		budget = 40 * time.Second
	}
	if request.Method == "terminal.activate" {
		budget = TerminalActivationCallBudget
	}
	if request.Method == "terminal.launch" || request.Method == "terminal.stop" {
		budget = 40 * time.Second
	}
	deadline := time.Now().Add(budget)
	if parent, ok := ctx.Deadline(); ok && parent.Before(deadline) {
		deadline = parent
	}
	_ = conn.SetDeadline(deadline)
	if err := writeFrame(conn, mustJSON(request)); err != nil {
		return ResponseEnvelope{}, err
	}
	payload, err := readFrame(conn)
	if err != nil {
		return ResponseEnvelope{}, err
	}
	var response ResponseEnvelope
	err = json.Unmarshal(payload, &response)
	return response, err
}

func readFrame(reader io.Reader) ([]byte, error) {
	var length uint32
	if err := binary.Read(reader, binary.BigEndian, &length); err != nil {
		return nil, err
	}
	if length == 0 || length > MaxFrameSize {
		return nil, fmt.Errorf("frame size %d outside 1..%d", length, MaxFrameSize)
	}
	payload := make([]byte, length)
	_, err := io.ReadFull(reader, payload)
	return payload, err
}

func writeFrame(writer io.Writer, payload []byte) error {
	if len(payload) == 0 || len(payload) > MaxFrameSize {
		return fmt.Errorf("frame size %d outside 1..%d", len(payload), MaxFrameSize)
	}
	if err := binary.Write(writer, binary.BigEndian, uint32(len(payload))); err != nil {
		return err
	}
	_, err := writer.Write(payload)
	return err
}

func mustJSON(value any) []byte {
	data, err := json.Marshal(value)
	if err != nil {
		panic(err)
	}
	return data
}

```


## Complete source: internal/service/coordinator.go

SHA-256: c635b390d73d353e613911317c6036b2776d75b2839edef4ddf417640b4c50b3

```text
package service

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"log/slog"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/autonomy"
	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/capabilities"
	"github.com/zeroemployeeorg/zero-employee/internal/contextledger"
	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
	"github.com/zeroemployeeorg/zero-employee/internal/memory"
	"github.com/zeroemployeeorg/zero-employee/internal/providers"
	"github.com/zeroemployeeorg/zero-employee/internal/providers/fake"
	"github.com/zeroemployeeorg/zero-employee/internal/reconcile"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/store"
)

type Coordinator struct {
	RuntimeRoot            string
	Debug                  bool
	Executable             string
	Logger                 *slog.Logger
	RuntimeFactory         func(fake.Mode) providers.IntelligenceRuntime
	LifecycleTick          time.Duration
	ClaudePermissionMode   string
	BuildIdentitySource    buildidentity.Source
	DocumentChangeProvider delivery.DocumentChangeProvider

	store                   *store.Store
	fence                   *Fence
	api                     *APIServer
	lifecycle               *lifecycle.Controller
	deliveryQueue           *delivery.DeliveryQueue
	capacity                *lifecycle.CapacityController
	rotation                *lifecycle.RotationController
	supervision             *lifecycle.Supervisor
	autonomy                *autonomy.Engine
	autonomyQueue           *reconcile.Queue
	capabilities            *capabilities.Store
	contexts                *contextledger.Store
	memories                *memory.Store
	meetings                *meetings.Store
	claude                  *lifecycle.ClaudeDriver
	codex                   *lifecycle.CodexDriver
	controllerInstanceID    string
	projectionMu            sync.Mutex
	allocationMu            sync.Mutex
	admissionMu             sync.Mutex
	terminalNonceMu         sync.Mutex
	terminalNonces          map[string]string
	terminalProofs          map[string]seatprofile.Verification
	endpointStarter         func(context.Context, lifecycle.ActorEndpoint) error
	afterAdmissionStep      func(string) error
	beforeAdmissionTerminal func(string) error
	afterCodexAllocate      func(lifecycle.CodexAllocationIntent) error
	afterReservationCommit  func()
}

func (c *Coordinator) Run(ctx context.Context) error {
	if c.Logger == nil {
		c.Logger = slog.New(slog.NewJSONHandler(os.Stderr, nil))
	}
	if c.Executable == "" {
		executable, err := os.Executable()
		if err != nil {
			return err
		}
		c.Executable = executable
	}
	if c.RuntimeFactory == nil {
		c.RuntimeFactory = func(mode fake.Mode) providers.IntelligenceRuntime {
			runtime := fake.New(mode)
			runtime.Events = []providers.Event{{Kind: "fake.started", Payload: json.RawMessage(`{"source":"fake"}`)}}
			return runtime
		}
	}
	recordStore, err := store.New(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.store = recordStore
	fence, err := AcquireFence(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.fence = fence
	c.controllerInstanceID = fence.IncarnationID()
	defer fence.Close()
	lifecycleStore, err := lifecycle.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.claude = lifecycle.NewClaudeDriver("claude")
	c.claude.PermissionMode = c.ClaudePermissionMode
	c.codex = lifecycle.NewCodexDriver("codex")
	c.lifecycle = &lifecycle.Controller{Store: lifecycleStore, Drivers: map[lifecycle.Provider]lifecycle.Driver{lifecycle.ProviderClaude: c.claude, lifecycle.ProviderCodex: c.codex}, Bindings: lifecycle.OrganizationBindingVerifier{}, Handovers: lifecycle.GitHandoverVerifier{}, ControllerInstanceID: c.controllerInstanceID}
	c.deliveryQueue = &delivery.DeliveryQueue{Root: c.RuntimeRoot}
	c.capacity = &lifecycle.CapacityController{Store: lifecycleStore, Control: c.lifecycle}
	c.codex.CapacityObserver = c.observeCodexCapacity
	c.rotation = &lifecycle.RotationController{Store: lifecycleStore, Control: c.lifecycle, Provisioner: c, Cutover: lifecycle.OrganizationCutover{}, Stopper: c}
	c.supervision = &lifecycle.Supervisor{Store: lifecycleStore, Control: c.lifecycle, Rotation: c.rotation}
	autonomyStore, err := autonomy.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.capabilities = capabilities.NewStore(c.RuntimeRoot)
	c.meetings, err = meetings.NewStore(c.RuntimeRoot, c.capabilities)
	if err != nil {
		return err
	}
	c.contexts, err = contextledger.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.memories, err = memory.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.autonomy = &autonomy.Engine{Store: autonomyStore, Observers: map[string]autonomy.Observer{}, Dispatcher: autonomyDispatcher{lifecycle: c.lifecycle, capabilities: c.capabilities}, Now: func() time.Time { return time.Now().UTC() }}
	c.autonomyQueue, err = reconcile.New(4, time.Second, time.Minute, func(ctx context.Context, key string) error { return c.autonomy.Reconcile(ctx, key) })
	if err != nil {
		return err
	}
	defer c.autonomyQueue.Close()
	if err := c.restoreLifecycleEndpoints(ctx); err != nil {
		return err
	}
	if c.LifecycleTick <= 0 {
		c.LifecycleTick = time.Second
	}
	if err := c.store.CleanupReservations(); err != nil {
		return err
	}
	if err := c.Recover(); err != nil {
		return err
	}
	c.api = NewAPIServer(c.RuntimeRoot, c.handle)
	if err := c.api.Listen(); err != nil {
		return err
	}
	defer c.api.Close()
	defer func() { c.claude.CloseAll(); c.codex.CloseAll(); c.releaseOwnedEndpointRuns() }()
	go c.runLifecycleSupervisor(ctx)
	deliveryContext, cancelDelivery := context.WithCancel(ctx)
	deliveryDone := make(chan struct{})
	go func() { defer close(deliveryDone); c.runDeliveryQueue(deliveryContext) }()
	defer func() { cancelDelivery(); <-deliveryDone }()
	c.Logger.Info("coordinator ready", "socket", c.api.SocketPath())
	return c.api.Serve(ctx)
}

func (c *Coordinator) Recover() error {
	ids, err := c.store.ExecutionIDs()
	if err != nil {
		return err
	}
	processes := ProcessManager{Executable: c.Executable, Store: c.store}
	for _, id := range ids {
		quarantined, err := c.store.Quarantined(id)
		if err != nil {
			return fmt.Errorf("inspect quarantine for %s: %w", id, err)
		}
		if quarantined {
			continue
		}
		_, requestBytes, err := c.store.LoadRequest(id)
		if err != nil {
			if quarantineErr := c.store.Quarantine(id, "immutable request is corrupt", "request.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load request %s: %w", id, err), fmt.Errorf("quarantine request %s: %w", id, quarantineErr))
			}
			continue
		}
		receiptPath := filepath.Join(c.store.ExecutionDir(id), "receipt.json")
		if _, err := os.Stat(receiptPath); err == nil {
			if _, err := c.store.LoadAndValidateReceipt(id, requestBytes); err != nil {
				if quarantineErr := c.store.Quarantine(id, "existing receipt conflicts with immutable execution", "request.json", "receipt.json"); quarantineErr != nil {
					return errors.Join(fmt.Errorf("validate receipt %s: %w", id, err), fmt.Errorf("quarantine receipt %s: %w", id, quarantineErr))
				}
			}
			// A valid receipt is immutable terminal truth.
			continue
		} else if !errors.Is(err, os.ErrNotExist) {
			return fmt.Errorf("stat receipt for %s: %w", id, err)
		}
		state, err := c.store.CurrentState(id)
		if err != nil {
			if quarantineErr := c.store.Quarantine(id, "state event journal is corrupt", "request.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load events %s: %w", id, err), fmt.Errorf("quarantine events %s: %w", id, quarantineErr))
			}
			continue
		}
		if state == domain.StateQuarantined {
			if quarantineErr := c.store.Quarantine(id, "quarantined journal state was missing its reason record", "request.json"); quarantineErr != nil {
				return fmt.Errorf("restore quarantine reason for %s: %w", id, quarantineErr)
			}
			continue
		}
		if state.Terminal() {
			if quarantineErr := c.store.Quarantine(id, "terminal execution is missing its immutable receipt", "request.json"); quarantineErr != nil {
				return fmt.Errorf("quarantine receiptless terminal execution %s: %w", id, quarantineErr)
			}
			continue
		}
		processIdentity, processErr := c.store.LoadProcess(id)
		reason := "nonterminal execution cannot be resumed by Unit 1"
		if processErr == nil {
			owned, err := processes.ExactOwner(processIdentity)
			if err != nil {
				return err
			}
			if owned {
				if err := processes.TerminateOwned(processIdentity); err != nil {
					return err
				}
				reason += "; provably owned child terminated"
			} else {
				reason += "; child ownership unprovable and process was not signaled"
			}
		} else if !errors.Is(processErr, os.ErrNotExist) {
			if quarantineErr := c.store.Quarantine(id, "persisted process identity is corrupt", "request.json", "process.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load process identity %s: %w", id, processErr), fmt.Errorf("quarantine process identity %s: %w", id, quarantineErr))
			}
			continue
		}
		if err := c.store.Quarantine(id, reason, "request.json", "process.json"); err != nil {
			return err
		}
		if err := c.store.ReplaceState(id, domain.StateQuarantined); err != nil {
			return fmt.Errorf("project quarantined state for %s: %w", id, err)
		}
	}
	_, err = c.repairIndex()
	return err
}

func (c *Coordinator) handle(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
	if strings.HasPrefix(request.Method, "console.") {
		return c.handleConsoleView(ctx, request)
	}
	if strings.HasPrefix(request.Method, "terminal.") {
		return c.handleTerminal(ctx, request)
	}
	switch request.Method {
	case "operator.request":
		return c.handleOperator(request)
	case "operator.track-change":
		var p meetings.GetDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &p); err != nil {
			return responseError("invalid_params", err)
		}
		v, err := c.meetings.GetDocumentChange(p)
		if err != nil {
			return responseError("track_failed", err)
		}
		if err := c.trackOperatorChange(v.Proposal); err != nil {
			return responseError("track_failed", err)
		}
		return ResponseEnvelope{Result: v.Proposal}
	case "status":
		identity := c.servingBuildIdentity()
		return ResponseEnvelope{Result: map[string]any{"ready": true, "debug": c.Debug, "runtime_release_sha": identity.Revision, "build_identity_available": identity.Available, "build_identity_modified": identity.Modified}}
	case "repair.index":
		rows, err := c.repairIndex()
		if err != nil {
			return responseError("repair_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"executions": len(rows)}}
	case "lifecycle.endpoint.register":
		var endpoint lifecycle.ActorEndpoint
		if err := json.Unmarshal(request.Params, &endpoint); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.admitAndStartLifecycleEndpoint(ctx, endpoint); err != nil {
			return responseError("endpoint_launch_failed", err)
		}
		return ResponseEnvelope{Result: endpoint}
	case "lifecycle.admission.reserve":
		request, err := lifecycle.DecodeProductionReservationRequest(bytes.NewReader(request.Params))
		if err != nil {
			return responseError("invalid_params", err)
		}
		if request.RuntimeRoot != c.RuntimeRoot {
			return responseError("production_reservation_failed", errors.New("lifecycle.production_reservation_runtime_root_mismatch"))
		}
		receipt, err := c.lifecycle.Store.ReserveProductionAdmission(request, c.servingBuildIdentity())
		if err != nil {
			return responseError("production_reservation_failed", err)
		}
		if c.afterReservationCommit != nil {
			c.afterReservationCommit()
		}
		return ResponseEnvelope{Result: receipt}
	case "lifecycle.codex.allocate":
		intent, err := lifecycle.DecodeCodexAllocationIntent(request.Params)
		if err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.allocateCodexSession(ctx, intent)
		if err != nil {
			return responseError("codex_allocation_failed", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.admission.apply":
		plan, err := lifecycle.DecodeProductionAdmissionPlan(bytes.NewReader(request.Params))
		if err != nil {
			return responseError("invalid_params", err)
		}
		endpoints, err := c.applyProductionAdmission(ctx, plan)
		if err != nil {
			return responseError("production_admission_failed", err)
		}
		return ResponseEnvelope{Result: endpoints}
	case "lifecycle.endpoint.list":
		endpoints, err := c.lifecycle.Store.Endpoints()
		if err != nil {
			return responseError("endpoint_list_failed", err)
		}
		return ResponseEnvelope{Result: endpoints}
	case "lifecycle.roster":
		roster, err := c.lifecycle.Roster()
		if err != nil {
			return responseError("roster_failed", err)
		}
		return ResponseEnvelope{Result: roster}
	case "lifecycle.context.observe":
		var params struct {
			EndpointID string `json:"endpoint_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		observation, err := c.lifecycle.ObserveContext(ctx, params.EndpointID)
		if err != nil {
			return responseError("context_observation_failed", err)
		}
		return ResponseEnvelope{Result: observation}
	case "lifecycle.control.issue":
		var params struct {
			EndpointID   string                `json:"endpoint_id"`
			Kind         lifecycle.CommandKind `json:"kind"`
			AuthorityRef string                `json:"authority_ref"`
			Instruction  string                `json:"instruction"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		endpoint, err := c.lifecycle.Store.Endpoint(params.EndpointID)
		if err != nil {
			return responseError("endpoint_not_found", err)
		}
		command := lifecycle.NewCommand(endpoint, params.Kind, params.AuthorityRef, params.Instruction, time.Now().UTC())
		status, err := c.lifecycle.Issue(command)
		if err != nil {
			return responseError("control_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.status":
		var params struct {
			CommandID string `json:"command_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.lifecycle.Status(params.CommandID)
		if err != nil {
			return responseError("control_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.list":
		statuses, err := c.lifecycle.List()
		if err != nil {
			return responseError("lifecycle_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "lifecycle.rotation.create":
		var plan lifecycle.RotationPlan
		if err := json.Unmarshal(request.Params, &plan); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.rotation.Create(plan)
		if err != nil {
			return responseError("rotation_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.rotation.status":
		var params struct {
			RotationID string `json:"rotation_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.rotation.Status(params.RotationID)
		if err != nil {
			return responseError("rotation_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.rotation.list":
		statuses, err := c.rotation.List()
		if err != nil {
			return responseError("rotation_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "lifecycle.supervision.create":
		var policy lifecycle.SupervisionPolicy
		if err := json.Unmarshal(request.Params, &policy); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.supervision.Create(policy)
		if err != nil {
			return responseError("supervision_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.supervision.status":
		var params struct {
			PolicyID string `json:"policy_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.supervision.Status(params.PolicyID)
		if err != nil {
			return responseError("supervision_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.supervision.list":
		statuses, err := c.supervision.List()
		if err != nil {
			return responseError("supervision_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "operations.status":
		return c.operationsStatus()
	case "delivery.queue.create", "delivery.queue.list", "delivery.queue.retry":
		return c.handleDeliveryQueue(request)
	case "capacity.policy.create", "capacity.observe", "capacity.status", "capacity.tick":
		return c.handleCapacity(ctx, request)
	case "autonomy.loop.create":
		var loop autonomy.OutcomeLoop
		if err := json.Unmarshal(request.Params, &loop); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.autonomy.Store.PutLoop(loop); err != nil {
			return responseError("autonomy_loop_refused", err)
		}
		return ResponseEnvelope{Result: loop}
	case "autonomy.loop.list":
		loops, err := c.autonomy.Store.Loops()
		if err != nil {
			return responseError("autonomy_list_failed", err)
		}
		return ResponseEnvelope{Result: loops}
	case "autonomy.loop.status":
		var params struct {
			LoopID string `json:"loop_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		loop, err := c.autonomy.Store.Loop(params.LoopID)
		if err != nil {
			return responseError("autonomy_loop_not_found", err)
		}
		occurrences, err := c.autonomy.Store.Occurrences(params.LoopID)
		if err != nil {
			return responseError("autonomy_status_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"loop": loop, "occurrences": occurrences}}
	case "autonomy.tick":
		if err := c.autonomy.Tick(ctx); err != nil {
			return responseError("autonomy_tick_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"reconciled": true}}
	case "autonomy.attention.list":
		items, err := c.autonomy.Store.Attention()
		if err != nil {
			return responseError("attention_list_failed", err)
		}
		capacityItems, err := c.capacityAttention()
		if err != nil {
			return responseError("capacity_attention_failed", err)
		}
		items = append(items, capacityItems...)
		return ResponseEnvelope{Result: items}
	case "capability.lease.create":
		var lease capabilities.Lease
		if err := json.Unmarshal(request.Params, &lease); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.capabilities.Put(lease); err != nil {
			return responseError("capability_lease_refused", err)
		}
		return ResponseEnvelope{Result: lease}
	case "capability.lease.revoke":
		var params struct {
			LeaseID string `json:"lease_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.capabilities.Revoke(params.LeaseID); err != nil {
			return responseError("capability_revoke_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"revoked": true}}
	case "meeting.artifact.admit":
		var params meetings.AdmitTranscriptRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		artifact, err := c.meetings.AdmitTranscript(params)
		if err != nil {
			return responseError("meeting_artifact_refused", err)
		}
		return ResponseEnvelope{Result: artifact}
	case "meeting.snapshot":
		var params meetings.SnapshotRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		snapshot, err := c.meetings.Snapshot(params)
		if err != nil {
			return responseError("meeting_snapshot_failed", err)
		}
		return ResponseEnvelope{Result: snapshot}
	case "meeting.interpretation.admit":
		var params meetings.MeetingInterpretation
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		interpretation, err := c.meetings.AdmitInterpretation(params)
		if err != nil {
			return responseError("meeting_interpretation_refused", err)
		}
		return ResponseEnvelope{Result: interpretation}
	case "meeting.action.decide":
		var params meetings.DecideActionRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		decision, err := c.meetings.Decide(params)
		if err != nil {
			return responseError("meeting_action_decision_refused", err)
		}
		return ResponseEnvelope{Result: decision}
	case "meeting.capability.authorize":
		var params meetings.InvocationAuthorization
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		authorization, err := c.meetings.AuthorizeInvocation(params)
		if err != nil {
			return responseError("meeting_capability_refused", err)
		}
		return ResponseEnvelope{Result: authorization}
	case "meeting.capability.receipt.admit":
		var params meetings.InvocationReceipt
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.meetings.RecordInvocationReceipt(params); err != nil {
			return responseError("meeting_capability_receipt_refused", err)
		}
		return ResponseEnvelope{Result: params}
	case "meeting.capability.reconcile":
		var params meetings.InvocationReconciliation
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.meetings.ReconcileInvocation(params); err != nil {
			return responseError("meeting_capability_reconciliation_refused", err)
		}
		return ResponseEnvelope{Result: params}
	case "meeting.action.release":
		var params meetings.ReleaseActionRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		packet, receipt, err := c.meetings.ReleaseAction(params)
		if err != nil {
			return responseError("meeting_action_release_refused", err)
		}
		return ResponseEnvelope{Result: map[string]any{"packet": packet, "receipt": receipt}}
	case "meeting.document-change.propose":
		var params meetings.ProposeDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		proposal, err := c.meetings.ProposeDocumentChange(params)
		if err != nil {
			return responseError("meeting_document_change_refused", err)
		}
		if err := c.trackOperatorChange(proposal); err != nil {
			return responseError("proposal_stored_plan_pending", err)
		}
		return ResponseEnvelope{Result: proposal}
	case "meeting.document-change.get":
		var params meetings.GetDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		material, err := c.meetings.GetDocumentChange(params)
		if err != nil {
			return responseError("meeting_document_change_not_available", err)
		}
		return ResponseEnvelope{Result: material}
	case "meeting.document-change.authorize":
		var params meetings.ReviewDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		result, err := c.meetings.AuthorizeDocumentChangeReview(params)
		if err != nil {
			return responseError("meeting_document_change_authorization_refused", err)
		}
		return ResponseEnvelope{Result: result}
	case "meeting.document-change.submit":
		var params delivery.DocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.submitDocumentChange(ctx, params)
		if err != nil {
			return responseError("meeting_document_change_submission_failed", err)
		}
		return ResponseEnvelope{Result: status}
	case "knowledge.source.append":
		var source contextledger.SourceMessage
		if err := json.Unmarshal(request.Params, &source); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.contexts.AddSource(source); err != nil {
			return responseError("context_source_refused", err)
		}
		return ResponseEnvelope{Result: source}
	case "knowledge.summary.admit":
		var summary contextledger.Summary
		if err := json.Unmarshal(request.Params, &summary); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.contexts.AdmitSummary(summary); err != nil {
			return responseError("context_summary_refused", err)
		}
		return ResponseEnvelope{Result: summary}
	case "knowledge.context.manifest":
		var params struct {
			OrganizationID string `json:"organization_id"`
			ProjectID      string `json:"project_id"`
			SessionID      string `json:"session_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		manifest, err := c.contexts.Manifest(params.OrganizationID, params.ProjectID, params.SessionID)
		if err != nil {
			return responseError("context_manifest_failed", err)
		}
		return ResponseEnvelope{Result: manifest}
	case "knowledge.memory.put":
		var item memory.Item
		if err := json.Unmarshal(request.Params, &item); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.memories.Put(item); err != nil {
			return responseError("memory_put_refused", err)
		}
		return ResponseEnvelope{Result: item}
	case "knowledge.memory.search":
		var params struct {
			OrganizationID string `json:"organization_id"`
			ProjectID      string `json:"project_id"`
			AccessScope    string `json:"access_scope"`
			Query          string `json:"query"`
			Limit          int    `json:"limit"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		items, err := c.memories.Items(params.OrganizationID, params.ProjectID, params.AccessScope)
		if err != nil {
			return responseError("memory_load_failed", err)
		}
		index := memory.Index{Items: items}
		result, err := index.Search(ctx, params.OrganizationID, params.ProjectID, params.AccessScope, params.Query, params.Limit)
		if err != nil {
			return responseError("memory_search_failed", err)
		}
		return ResponseEnvelope{Result: result}
	case "debug.seed":
		if !c.Debug {
			return responseError("debug_disabled", errors.New("coordinator was not started with --debug"))
		}
		var params struct {
			State      domain.ExecutionState `json:"state"`
			SpawnChild bool                  `json:"spawn_child"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		id, err := c.seed(params.State, params.SpawnChild)
		if err != nil {
			return responseError("seed_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"execution_id": id}}
	case "debug.execute":
		if !c.Debug {
			return responseError("debug_disabled", errors.New("coordinator was not started with --debug"))
		}
		var params struct {
			Mode fake.Mode `json:"mode"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		id, err := c.execute(ctx, params.Mode)
		if err != nil {
			return responseError("execute_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"execution_id": id}}
	default:
		return responseError("method_not_found", fmt.Errorf("unknown method %q", request.Method))
	}
}

func (c *Coordinator) servingBuildIdentity() buildidentity.Identity {
	source := c.BuildIdentitySource
	if source == nil {
		source = buildidentity.ExecutableSource{}
	}
	return source.Current()
}

func (c *Coordinator) startLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	run, err := c.lifecycle.Store.ClaimEndpointRun(endpoint, c.controllerInstanceID)
	if err != nil {
		return err
	}
	endpoint.ControllerInstanceID = run.ControllerInstanceID
	endpoint.ProcessIncarnation = run.ProcessIncarnation
	var startErr error
	if c.endpointStarter != nil {
		startErr = c.endpointStarter(ctx, endpoint)
	} else {
		switch endpoint.Provider {
		case lifecycle.ProviderClaude:
			startErr = c.claude.Start(ctx, endpoint)
		case lifecycle.ProviderCodex:
			startErr = c.codex.Start(ctx, endpoint)
		default:
			startErr = errors.New("lifecycle provider unsupported")
		}
	}
	if startErr != nil {
		_ = c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
	}
	return startErr
}

func (c *Coordinator) applyProductionAdmission(ctx context.Context, plan lifecycle.ProductionAdmissionPlan) ([]lifecycle.ActorEndpoint, error) {
	c.admissionMu.Lock()
	defer c.admissionMu.Unlock()
	if c.lifecycle == nil || c.lifecycle.Store == nil || c.lifecycle.Bindings == nil {
		return nil, errors.New("lifecycle.production_admission_unavailable")
	}
	serving := c.servingBuildIdentity()
	if err := serving.Validate(); err != nil {
		return nil, fmt.Errorf("lifecycle.production_admission_serving_build_invalid: %w", err)
	}
	if plan.RuntimeReleaseSHA != serving.Revision {
		return nil, errors.New("lifecycle.production_admission_runtime_release_mismatch")
	}
	if plan.RuntimeRoot != c.RuntimeRoot {
		return nil, errors.New("lifecycle.production_admission_runtime_root_mismatch")
	}
	if plan.ClaudePermissionMode != c.ClaudePermissionMode {
		return nil, errors.New("lifecycle.production_admission_claude_permission_mismatch")
	}
	if err := plan.VerifyReservation(); err != nil {
		return nil, err
	}
	if err := plan.VerifyCodexAllocation(); err != nil {
		return nil, err
	}
	endpoints, err := plan.ActorEndpoints(time.Now().UTC())
	if err != nil {
		return nil, err
	}
	recorded, err := c.lifecycle.Store.ProductionAdmissionRecorded(plan)
	if err != nil {
		return nil, err
	}
	storedEndpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return nil, err
	}
	for _, expected := range endpoints {
		if err := c.lifecycle.Bindings.VerifyBinding(expected); err != nil {
			return nil, err
		}
		for _, stored := range storedEndpoints {
			if stored.OrganizationID == expected.OrganizationID && stored.ProjectID == expected.ProjectID && stored.Seat == expected.Seat && stored.State == lifecycle.EndpointActive && stored.EndpointID != expected.EndpointID {
				return nil, errors.New("lifecycle.production_admission_active_endpoint_conflict")
			}
			if stored.EndpointID != expected.EndpointID {
				continue
			}
			if !recorded {
				return nil, errors.New("lifecycle.production_admission_preexisting_endpoint")
			}
			if !sameProductionEndpointIdentity(stored, expected) {
				return nil, lifecycle.ErrIdentityConflict
			}
			if run, runErr := c.lifecycle.Store.LatestEndpointRun(expected.EndpointID); runErr == nil && (run.EndpointID != expected.EndpointID || run.ControllerID != expected.ControllerID || run.ProviderSessionID != expected.ProviderSessionID) {
				return nil, errors.New("lifecycle.production_admission_run_identity_mismatch")
			}
		}
	}
	if err := c.lifecycle.Store.RecordProductionAdmission(plan); err != nil {
		return nil, err
	}
	if err := c.lifecycle.Store.AppendProductionAdmissionEvent(lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: plan.AdmissionID, State: lifecycle.ProductionAdmissionIntentRecorded, OccurredAt: time.Now().UTC()}); err != nil {
		return nil, err
	}
	result := make([]lifecycle.ActorEndpoint, 0, len(endpoints))
	for _, expected := range endpoints {
		stored, storedErr := c.lifecycle.Store.Endpoint(expected.EndpointID)
		if errors.Is(storedErr, os.ErrNotExist) {
			if err := c.admitAndStartProductionLifecycleEndpoint(ctx, expected); err != nil {
				return nil, err
			}
			if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, expected)); err != nil {
				return nil, err
			}
			if c.afterAdmissionStep != nil {
				if err := c.afterAdmissionStep(expected.Seat); err != nil {
					return nil, err
				}
			}
			result = append(result, expected)
			continue
		}
		if storedErr != nil {
			return nil, storedErr
		}
		if run, runErr := c.lifecycle.Store.LatestEndpointRun(stored.EndpointID); runErr == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID && run.ControllerID == stored.ControllerID && run.ProviderSessionID == stored.ProviderSessionID {
			if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, stored)); err != nil {
				return nil, err
			}
			result = append(result, stored)
			continue
		}
		if stored.State != lifecycle.EndpointActive && stored.State != lifecycle.EndpointDisconnected && stored.State != lifecycle.EndpointProvisional {
			return nil, errors.New("lifecycle.production_admission_endpoint_not_restartable")
		}
		if err := c.startLifecycleEndpoint(ctx, stored); err != nil {
			return nil, err
		}
		if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, stored)); err != nil {
			return nil, err
		}
		if c.afterAdmissionStep != nil {
			if err := c.afterAdmissionStep(stored.Seat); err != nil {
				return nil, err
			}
		}
		result = append(result, stored)
	}
	for i := range result {
		from := result[i].State
		if from == lifecycle.EndpointProvisional || from == lifecycle.EndpointDisconnected {
			if err := c.lifecycle.Store.TransitionEndpoint(result[i].EndpointID, from, lifecycle.EndpointActive, "reviewed production triad fully started"); err != nil {
				return nil, err
			}
			result[i].State = lifecycle.EndpointActive
		}
	}
	if c.beforeAdmissionTerminal != nil {
		if err := c.beforeAdmissionTerminal(plan.AdmissionID); err != nil {
			return nil, err
		}
	}
	if err := c.lifecycle.Store.AppendProductionAdmissionEvent(lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: plan.AdmissionID, State: lifecycle.ProductionAdmissionTriadActivated, OccurredAt: time.Now().UTC()}); err != nil {
		return nil, err
	}
	return result, nil
}

func productionAdmissionStartedEvent(admissionID string, endpoint lifecycle.ActorEndpoint) lifecycle.ProductionAdmissionEvent {
	return lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: admissionID, State: lifecycle.ProductionAdmissionProviderStarted, Seat: endpoint.Seat, BindingID: endpoint.BindingID, EndpointID: endpoint.EndpointID, ControllerID: endpoint.ControllerID, ProviderSessionID: endpoint.ProviderSessionID, OccurredAt: time.Now().UTC()}
}

func sameProductionEndpointIdentity(stored, expected lifecycle.ActorEndpoint) bool {
	return stored.SchemaVersion == expected.SchemaVersion && stored.AdmissionID == expected.AdmissionID && stored.EndpointID == expected.EndpointID && stored.OrganizationID == expected.OrganizationID && stored.ProjectID == expected.ProjectID && stored.Seat == expected.Seat && stored.BindingID == expected.BindingID && stored.LeaseEpoch == expected.LeaseEpoch && stored.RuntimeID == expected.RuntimeID && stored.BindingRoot == expected.BindingRoot && strings.Join(stored.DeclaredSeats, ",") == strings.Join(expected.DeclaredSeats, ",") && stored.CapsuleID == expected.CapsuleID && stored.CapsuleRef == expected.CapsuleRef && stored.CapsuleSHA256 == expected.CapsuleSHA256 && stored.ExternalSubjectID == expected.ExternalSubjectID && stored.ExternalSubject == expected.ExternalSubject && stored.Provider == expected.Provider && stored.ProviderSessionID == expected.ProviderSessionID && stored.Mode == expected.Mode && stored.ControllerID == expected.ControllerID && stored.Generation == expected.Generation && stored.Worktree == expected.Worktree && stored.Agent == expected.Agent && stored.Capabilities == expected.Capabilities
}

func (c *Coordinator) allocateCodexSession(ctx context.Context, intent lifecycle.CodexAllocationIntent) (lifecycle.CodexAllocationStatus, error) {
	c.allocationMu.Lock()
	defer c.allocationMu.Unlock()
	if c.lifecycle == nil || c.lifecycle.Store == nil || c.codex == nil {
		return lifecycle.CodexAllocationStatus{}, errors.New("lifecycle.codex_allocator_unavailable")
	}
	status, err := c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
	if err == nil {
		if status.Intent != intent {
			return status, lifecycle.ErrIdentityConflict
		}
		if status.Terminal == nil {
			if holdErr := c.lifecycle.Store.HoldCodexAllocation(intent.AllocationID, "prior thread/start outcome is unresolved; blind retry refused", time.Now().UTC()); holdErr != nil {
				return status, holdErr
			}
			return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
		}
		return status, nil
	}
	if !errors.Is(err, os.ErrNotExist) {
		return lifecycle.CodexAllocationStatus{}, err
	}
	if _, err := c.lifecycle.Store.BeginCodexAllocation(intent); err != nil {
		return lifecycle.CodexAllocationStatus{}, err
	}
	providerSessionID, allocationErr := c.codex.Allocate(ctx, intent)
	if allocationErr != nil {
		reason := "provider refused fresh Codex thread allocation before a session id was observed"
		terminal := c.lifecycle.Store.RefuseCodexAllocation
		if lifecycle.IsCodexAllocationAmbiguous(allocationErr) {
			reason = "thread/start outcome is uncertain; blind retry refused and no binding or endpoint may be recorded"
			terminal = c.lifecycle.Store.HoldCodexAllocation
		}
		if err := terminal(intent.AllocationID, reason, time.Now().UTC()); err != nil {
			return lifecycle.CodexAllocationStatus{}, errors.Join(allocationErr, err)
		}
		return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
	}
	if c.afterCodexAllocate != nil {
		if err := c.afterCodexAllocate(intent); err != nil {
			return lifecycle.CodexAllocationStatus{}, err
		}
	}
	if err := c.lifecycle.Store.CompleteCodexAllocation(intent.AllocationID, providerSessionID, time.Now().UTC()); err != nil {
		return lifecycle.CodexAllocationStatus{}, err
	}
	return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
}

func (c *Coordinator) closeLifecycleEndpoint(endpoint lifecycle.ActorEndpoint) error {
	run, runErr := c.lifecycle.Store.LatestEndpointRun(endpoint.EndpointID)
	if runErr == nil {
		endpoint.ControllerInstanceID = run.ControllerInstanceID
		endpoint.ProcessIncarnation = run.ProcessIncarnation
	}
	var err error
	switch endpoint.Provider {
	case lifecycle.ProviderClaude:
		err = c.claude.Close(endpoint.EndpointID)
	case lifecycle.ProviderCodex:
		err = c.codex.Close(endpoint.EndpointID)
	}
	if err != nil {
		return err
	}
	if runErr == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID {
		return c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
	}
	return nil
}

func (c *Coordinator) Provision(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	if endpoint.State != lifecycle.EndpointProvisional {
		return errors.New("lifecycle successor must be provisional")
	}
	return c.admitAndStartLifecycleEndpoint(ctx, endpoint)
}

func (c *Coordinator) Stop(_ context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.closeLifecycleEndpoint(endpoint)
}

func (c *Coordinator) admitAndStartLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.admitAndStartLifecycleEndpointWithRegistration(ctx, endpoint, false)
}

func (c *Coordinator) admitAndStartProductionLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.admitAndStartLifecycleEndpointWithRegistration(ctx, endpoint, true)
}

func (c *Coordinator) admitAndStartLifecycleEndpointWithRegistration(ctx context.Context, endpoint lifecycle.ActorEndpoint, production bool) error {
	prior, priorErr := c.lifecycle.Store.Endpoint(endpoint.EndpointID)
	var registerErr error
	if production {
		registerErr = c.lifecycle.RegisterProductionEndpoint(endpoint)
	} else {
		registerErr = c.lifecycle.RegisterEndpoint(endpoint)
	}
	if registerErr != nil {
		return registerErr
	}
	if err := c.startLifecycleEndpoint(ctx, endpoint); err != nil {
		if endpoint.State == lifecycle.EndpointActive {
			_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "managed provider failed to start")
		} else {
			_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider failed to start")
		}
		return err
	}
	if priorErr == nil && prior.State == lifecycle.EndpointDisconnected {
		if err := c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointDisconnected, lifecycle.EndpointActive, "managed provider reconnected"); err != nil {
			_ = c.closeLifecycleEndpoint(endpoint)
			return err
		}
	}
	return nil
}

func (c *Coordinator) restoreLifecycleEndpoints(ctx context.Context) error {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return err
	}
	for _, endpoint := range endpoints {
		if (endpoint.State != lifecycle.EndpointActive && endpoint.State != lifecycle.EndpointProvisional) || endpoint.OwnershipExpiresAt.Before(time.Now().UTC()) {
			continue
		}
		if required, requirementErr := c.lifecycle.Store.ProductionAdmissionRequired(endpoint); requirementErr != nil {
			return requirementErr
		} else if required {
			if err := c.lifecycle.Store.VerifyProductionEndpointAdmission(endpoint, true); err != nil {
				if c.Logger != nil {
					c.Logger.Error("production admission endpoint restore refused", "endpoint_id", endpoint.EndpointID, "error", err)
				}
				continue
			}
		}
		if endpoint.State == lifecycle.EndpointActive {
			if err := c.lifecycle.Bindings.VerifyBinding(endpoint); err != nil {
				c.Logger.Error("lifecycle endpoint binding restore refused", "endpoint_id", endpoint.EndpointID, "error", err)
				_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "binding verification failed before provider restore")
				continue
			}
		}
		switch endpoint.Provider {
		case lifecycle.ProviderClaude:
			hasConversation, evidenceErr := c.lifecycleEndpointHasInjection(endpoint.EndpointID)
			if evidenceErr != nil {
				return evidenceErr
			}
			var restoreErr error
			if hasConversation {
				restoreErr = c.claude.Restore(ctx, endpoint)
			} else {
				// Claude does not persist a --session-id until the first turn.
				// Starting a zero-injection endpoint is safe; attempting --resume
				// would create a decorative process that fails on first control.
				restoreErr = c.claude.Start(ctx, endpoint)
			}
			if restoreErr != nil {
				c.Logger.Error("restore Claude lifecycle endpoint failed", "endpoint_id", endpoint.EndpointID, "error", restoreErr)
				if endpoint.State == lifecycle.EndpointActive {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "provider restore failed")
				} else {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider restore failed")
				}
				continue
			}
		case lifecycle.ProviderCodex:
			if err := c.codex.Start(ctx, endpoint); err != nil {
				c.Logger.Error("restore Codex lifecycle endpoint failed", "endpoint_id", endpoint.EndpointID, "error", err)
				if endpoint.State == lifecycle.EndpointActive {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "provider restore failed")
				} else {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider restore failed")
				}
				continue
			}
		}
	}
	return nil
}

func (c *Coordinator) lifecycleEndpointHasInjection(endpointID string) (bool, error) {
	commands, err := c.lifecycle.List()
	if err != nil {
		return false, err
	}
	for _, command := range commands {
		if command.Command.EndpointID == endpointID && len(command.Injections) > 0 {
			return true, nil
		}
	}
	return false, nil
}

func (c *Coordinator) runLifecycleSupervisor(ctx context.Context) {
	ticker := time.NewTicker(c.LifecycleTick)
	defer ticker.Stop()
	for {
		select {
		case <-ctx.Done():
			return
		case <-ticker.C:
			if err := c.renewOwnedLifecycleEndpoints(time.Now().UTC()); err != nil && c.Logger != nil {
				c.Logger.Error("endpoint ownership renewal failed", "error", err)
			}
			if err := c.lifecycle.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("lifecycle reconciliation failed", "error", err)
			}
			if err := c.capacity.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("capacity reconciliation failed", "error", err)
			}
			if err := c.rotation.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("rotation reconciliation failed", "error", err)
			}
			if err := c.supervision.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("standing supervision reconciliation failed", "error", err)
			}
			loops, loopErr := c.autonomy.Store.Loops()
			if loopErr != nil && c.Logger != nil {
				c.Logger.Error("outcome-loop census failed", "error", loopErr)
			}
			for _, loop := range loops {
				if loop.Enabled {
					_ = c.autonomyQueue.Add(loop.LoopID)
				}
			}
			c.reconcileOutcomeReceipts()
		}
	}
}

func (c *Coordinator) renewOwnedLifecycleEndpoints(now time.Time) error {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return err
	}
	var failures []error
	for _, endpoint := range endpoints {
		if endpoint.State != lifecycle.EndpointActive || endpoint.OwnershipExpiresAt.Sub(now) > lifecycle.EndpointRenewalLeadTime {
			continue
		}
		request := lifecycle.EndpointOwnershipRenewalRequest{SchemaVersion: lifecycle.SchemaVersion, RenewalID: domain.MustNewID("renewal"), EndpointID: endpoint.EndpointID, ControllerID: endpoint.ControllerID, BindingID: endpoint.BindingID, LeaseEpoch: endpoint.LeaseEpoch, Generation: endpoint.Generation, TTLSeconds: int64(lifecycle.DefaultEndpointOwnershipTTL / time.Second), RequestedAt: now}
		if _, err := c.lifecycle.RenewEndpointOwnership(request); err != nil {
			failures = append(failures, fmt.Errorf("%s: %w", endpoint.EndpointID, err))
		}
	}
	return errors.Join(failures...)
}

type autonomyDispatcher struct {
	lifecycle    *lifecycle.Controller
	capabilities *capabilities.Store
}

func (d autonomyDispatcher) Dispatch(_ context.Context, loop autonomy.OutcomeLoop, occurrence autonomy.Occurrence) (string, error) {
	if !loop.Isolation.ReadyAt(time.Now().UTC()) {
		return "", errors.New("autonomy.isolation_not_enforced")
	}
	if err := d.capabilities.Authorize(loop.CapabilityLeaseID, loop.OrganizationID, loop.ProjectID, loop.LoopID, loop.RequiredOperation, loop.RequiredResource); err != nil {
		return "", err
	}
	endpoint, err := d.lifecycle.Store.Endpoint(loop.ExecutorEndpointID)
	if err != nil {
		return "", err
	}
	command := lifecycle.NewCommand(endpoint, lifecycle.CommandOutcomeOccurrence, loop.AuthorityRef, loop.Instruction+"\nOccurrence: "+occurrence.OccurrenceID+"\nIdempotency key: "+occurrence.IdempotencyKey, time.Now().UTC())
	command.CausationRef = occurrence.OccurrenceID
	status, err := d.lifecycle.Issue(command)
	if err != nil {
		return "", err
	}
	return status.Command.CommandID, nil
}

func (c *Coordinator) reconcileOutcomeReceipts() {
	loops, err := c.autonomy.Store.Loops()
	if err != nil {
		return
	}
	for _, loop := range loops {
		occurrences, _ := c.autonomy.Store.Occurrences(loop.LoopID)
		for _, occurrence := range occurrences {
			if occurrence.State != autonomy.OccurrenceDispatched || occurrence.CommandID == "" {
				continue
			}
			status, err := c.lifecycle.Status(occurrence.CommandID)
			if err != nil {
				continue
			}
			if status.State == lifecycle.StateCompleted {
				_ = c.autonomy.Complete(occurrence.OccurrenceID, true, "binding-fenced receipt admitted")
			}
			if status.State == lifecycle.StateHeld || status.State == lifecycle.StateRefused || status.State == lifecycle.StateExpired {
				_ = c.autonomy.Complete(occurrence.OccurrenceID, false, string(status.State))
			}
		}
	}
}

func (c *Coordinator) releaseOwnedEndpointRuns() {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return
	}
	for _, endpoint := range endpoints {
		run, err := c.lifecycle.Store.LatestEndpointRun(endpoint.EndpointID)
		if err == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID {
			_ = c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
		}
	}
}

func responseError(code string, err error) ResponseEnvelope {
	return ResponseEnvelope{Error: &ErrorEnvelope{Code: code, Message: err.Error()}}
}

func (c *Coordinator) seed(target domain.ExecutionState, spawn bool) (domain.ExecutionID, error) {
	executionID := domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix))
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    executionID,
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	if _, err := c.store.CreateRequest(request); err != nil {
		return "", err
	}
	path, err := statePath(target)
	if err != nil {
		return "", err
	}
	var previous domain.ExecutionState
	for _, next := range path {
		if previous != "" {
			if err := domain.ValidateTransition(previous, next); err != nil {
				return "", err
			}
		}
		if err := c.store.AppendEvent(domain.ExecutionEvent{SchemaVersion: 1, ExecutionID: executionID, From: previous, To: next, Reason: "debug fault-injection seed"}); err != nil {
			return "", err
		}
		previous = next
	}
	if err := c.store.ReplaceState(executionID, target); err != nil {
		return "", err
	}
	if spawn {
		if target != domain.StateRunning {
			return "", errors.New("synthetic child may only be spawned for RUNNING")
		}
		manager := ProcessManager{Executable: c.Executable, Store: c.store}
		if _, err := manager.StartSynthetic(executionID); err != nil {
			return "", err
		}
	}
	_, err = c.repairIndex()
	return executionID, err
}

func (c *Coordinator) execute(ctx context.Context, mode fake.Mode) (domain.ExecutionID, error) {
	switch mode {
	case fake.Complete, fake.Fail, fake.Block:
	default:
		return "", fmt.Errorf("unsupported fake runtime mode %q", mode)
	}
	executionID := domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix))
	payload, _ := json.Marshal(map[string]any{"runtime": "fake", "mode": mode})
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    executionID,
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
		Payload:        payload,
	}
	requestBytes, err := c.store.CreateRequest(request)
	if err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, "", domain.StateQueued, "debug execution created"); err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, domain.StateQueued, domain.StateAdmitted, "debug execution admitted"); err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, domain.StateAdmitted, domain.StatePreparing, "fake runtime preparing"); err != nil {
		return "", err
	}
	runtime := c.RuntimeFactory(mode)
	if _, err := runtime.Probe(ctx); err != nil {
		if finishErr := c.finishExecution(executionID, requestBytes, domain.StatePreparing, domain.StateFailed, "runtime probe failed: "+err.Error()); finishErr != nil {
			return "", errors.Join(err, finishErr)
		}
		return executionID, nil
	}
	handle, err := runtime.Start(ctx, providers.TurnRequest{
		ExecutionID: executionID,
		TurnID:      request.TurnID,
		Input:       payload,
	}, func(event providers.Event) error {
		data, err := json.Marshal(event)
		if err != nil {
			return err
		}
		return c.store.AppendRuntimeEvent(executionID, data)
	})
	if err != nil {
		if finishErr := c.finishExecution(executionID, requestBytes, domain.StatePreparing, domain.StateFailed, "runtime start failed: "+err.Error()); finishErr != nil {
			return "", errors.Join(err, finishErr)
		}
		return executionID, nil
	}
	if err := c.appendTransition(executionID, domain.StatePreparing, domain.StateRunning, "fake runtime started"); err != nil {
		return "", err
	}
	go func() {
		result, waitErr := runtime.Wait(ctx, handle)
		if ctx.Err() != nil {
			return
		}
		if waitErr != nil {
			if err := c.finishExecution(executionID, requestBytes, domain.StateRunning, domain.StateFailed, "runtime failed: "+waitErr.Error()); err != nil {
				c.Logger.Error("finish failed debug execution", "execution_id", executionID, "error", err)
			}
			return
		}
		if !result.Completed {
			if err := c.finishExecution(executionID, requestBytes, domain.StateRunning, domain.StateFailed, "runtime ended without completion"); err != nil {
				c.Logger.Error("finish incomplete debug execution", "execution_id", executionID, "error", err)
			}
			return
		}
		if err := c.appendTransition(executionID, domain.StateRunning, domain.StateVerifying, "fake result entered verification"); err != nil {
			c.Logger.Error("verify debug execution", "execution_id", executionID, "error", err)
			return
		}
		if err := c.finishExecution(executionID, requestBytes, domain.StateVerifying, domain.StateSucceeded, "fake runtime completed"); err != nil {
			c.Logger.Error("finish completed debug execution", "execution_id", executionID, "error", err)
		}
	}()
	return executionID, nil
}

func (c *Coordinator) appendTransition(id domain.ExecutionID, from, to domain.ExecutionState, reason string) error {
	if err := c.store.AppendEvent(domain.ExecutionEvent{
		SchemaVersion: 1,
		ExecutionID:   id,
		From:          from,
		To:            to,
		Reason:        reason,
	}); err != nil {
		return err
	}
	return c.store.ReplaceState(id, to)
}

func (c *Coordinator) finishExecution(
	id domain.ExecutionID,
	requestBytes []byte,
	from domain.ExecutionState,
	to domain.ExecutionState,
	reason string,
) error {
	c.projectionMu.Lock()
	defer c.projectionMu.Unlock()
	if err := c.appendTransition(id, from, to, reason); err != nil {
		return err
	}
	receipt := domain.ExecutionReceipt{
		SchemaVersion: 1,
		ReceiptID:     domain.ReceiptID(domain.MustNewID(domain.ReceiptPrefix)),
		ExecutionID:   id,
		RequestDigest: domain.Digest(requestBytes),
		State:         to,
		CompletedAt:   time.Now().UTC(),
		Reason:        reason,
	}
	if _, err := c.store.CreateReceipt(receipt, requestBytes); err != nil {
		return err
	}
	_, err := c.store.RepairIndex()
	return err
}

func (c *Coordinator) repairIndex() ([]store.IndexRow, error) {
	c.projectionMu.Lock()
	defer c.projectionMu.Unlock()
	return c.store.RepairIndex()
}

func statePath(target domain.ExecutionState) ([]domain.ExecutionState, error) {
	base := []domain.ExecutionState{domain.StateQueued}
	switch target {
	case domain.StateQueued:
		return base, nil
	case domain.StateAdmitted:
		return append(base, domain.StateAdmitted), nil
	case domain.StatePreparing:
		return append(base, domain.StateAdmitted, domain.StatePreparing), nil
	case domain.StateRunning:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning), nil
	case domain.StateWaitingApproval:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateWaitingApproval), nil
	case domain.StateVerifying:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateVerifying), nil
	case domain.StateCancelling:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateCancelling), nil
	default:
		return nil, fmt.Errorf("debug seed does not support state %s", target)
	}
}

```


## Complete source: internal/service/operator.go

SHA-256: 0f0490167ad8f7dc12ad31e9efe5a7f813c68039fce9e3a84cdb2a2c24f430f5

```text
package service

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
	"github.com/zeroemployeeorg/zero-employee/internal/operator"
	"github.com/zeroemployeeorg/zero-employee/internal/organization"
)

func (c *Coordinator) handleOperator(request RequestEnvelope) ResponseEnvelope {
	var p operator.GatewayRequest
	if operator.Decode(request.Params, &p) != nil || !operator.ID(p.DeviceID) {
		return responseError("invalid_params", operator.ErrInvalid)
	}
	// Disconnecting stdio or the local forwarding socket does not cancel an
	// authorized submission. Its own bounded provider call and journal own it.
	reply := (operator.Store{Root: c.RuntimeRoot}).Handle(p.DeviceID, p.Request, time.Now().UTC(), c.operatorBackend)
	if p.Request.Method == "hello" && reply.Error == "" {
		var value map[string]any
		if err := json.Unmarshal(reply.Result, &value); err != nil {
			return responseError("invalid_response", err)
		}
		build := c.servingBuildIdentity()
		value["runtime_release_sha"] = build.Revision
		value["build_identity_available"] = build.Available
		value["build_identity_modified"] = build.Modified
		reply.Result, _ = json.Marshal(value)
	}
	return ResponseEnvelope{Result: reply}
}

func boundProject(d operator.Device, scope operator.Scope) (organization.Project, operator.Binding, error) {
	p := organization.Project{SchemaVersion: 1, OrganizationID: scope.Organization, ProjectID: scope.Project, Seats: []string{"operator", "principal", "master", "sparring"}}
	for _, b := range d.Bindings {
		if b.Scope == scope {
			return p, b, nil
		}
	}
	return p, operator.Binding{}, operator.ErrDenied
}
func (c *Coordinator) operatorBackend(d operator.Device, r operator.Request, recovering bool, lookup func(string) (operator.Operation, bool)) (any, error) {
	if c.meetings == nil {
		return nil, errors.New("operator.backend_unavailable")
	}
	scopeOK := func(s operator.Scope) bool { return s.Valid() && operator.AllowedScope(d.Scopes, s) }
	meeting := func(p operator.MeetingRef) error {
		if !scopeOK(p.Scope) {
			return operator.ErrDenied
		}
		return c.meetings.CheckScope(meetings.SnapshotRequest{MeetingID: p.MeetingID, OrganizationID: p.Scope.Organization, ProjectID: p.Scope.Project})
	}
	change := func(p operator.ChangeRef) error {
		if !scopeOK(p.Scope) {
			return operator.ErrDenied
		}
		if err := c.meetings.CheckDocumentScope(p.ProposalID, p.Scope.Organization, p.Scope.Project); err != nil {
			return err
		}
		if r.Method != "change.get" {
			return c.meetings.CheckDocumentCurrent(p.ProposalID)
		}
		return nil
	}
	switch r.Method {
	case "meeting.import":
		var p operator.ImportRequest
		if operator.Decode(r.Params, &p) != nil {
			return nil, operator.ErrInvalid
		}
		a := p.Artifact
		if !scopeOK(operator.Scope{Organization: a.OrganizationID, Project: a.ProjectID}) {
			return nil, operator.ErrDenied
		}
		digest := sha256.Sum256([]byte(a.Transcript))
		if hex.EncodeToString(digest[:]) != p.SHA256 {
			return nil, operator.ErrInvalid
		}
		// Idempotency belongs to the authenticated operation, not a supplied key.
		a.IdempotencyKey = "gateway/" + d.ID + "/" + r.OperationID
		return c.meetings.AdmitTranscript(a)
	case "meeting.get":
		var p operator.MeetingRef
		if operator.Decode(r.Params, &p) != nil {
			return nil, operator.ErrInvalid
		}
		if err := meeting(p); err != nil {
			return nil, err
		}
		return c.meetings.Snapshot(meetings.SnapshotRequest{MeetingID: p.MeetingID, OrganizationID: p.Scope.Organization, ProjectID: p.Scope.Project})
	case "meeting.decide":
		var p operator.DecideRequest
		if operator.Decode(r.Params, &p) != nil || domain.ValidateID(p.InterpretationID, "interpretation") != nil || domain.ValidateID(p.ActionID, "action") != nil {
			return nil, operator.ErrInvalid
		}
		if err := meeting(p.MeetingRef); err != nil {
			return nil, err
		}
		snapshot, err := c.meetings.Snapshot(meetings.SnapshotRequest{MeetingID: p.MeetingID, OrganizationID: p.Scope.Organization, ProjectID: p.Scope.Project})
		if err != nil {
			return nil, err
		}
		if snapshot.Artifact.SHA256 != p.ArtifactSHA256 {
			return nil, operator.ErrConflict
		}
		project, b, err := boundProject(d, p.Scope)
		if err != nil {
			return nil, err
		}
		decision := meetings.ActionDecision{SchemaVersion: 1, DecisionID: "decision_" + operator.Digest(d.ID + "/" + r.OperationID)[:24], MeetingID: p.MeetingID, InterpretationID: p.InterpretationID, ActionID: p.ActionID, State: p.State, AuthorityRef: "operator-gateway/" + d.ID + "/" + r.OperationID}
		return c.meetings.Decide(meetings.DecideActionRequest{Decision: decision, Project: project, CapsuleID: b.CapsuleID, GitHubSubjectID: b.GitHubSubjectID})
	case "change.get":
		var p operator.ChangeRef
		if operator.Decode(r.Params, &p) != nil {
			return nil, operator.ErrInvalid
		}
		if err := change(p); err != nil {
			return nil, err
		}
		return c.meetings.GetDocumentChange(meetings.GetDocumentChangeRequest{ProposalID: p.ProposalID})
	case "change.authorize":
		var p operator.AuthorizeRequest
		if operator.Decode(r.Params, &p) != nil {
			return nil, operator.ErrInvalid
		}
		if err := change(p.ChangeRef); err != nil {
			return nil, err
		}
		project, b, err := boundProject(d, p.Scope)
		if err != nil {
			return nil, err
		}
		v, err := c.meetings.AuthorizeDocumentChangeReview(meetings.ReviewDocumentChangeRequest{ProposalID: p.ProposalID, Observation: p.Observation, Confirmation: p.Confirmation, Project: project, CapsuleID: b.CapsuleID, GitHubSubjectID: b.GitHubSubjectID})
		return operator.AuthorizationResult{Result: v, ReviewedBaseRevision: p.Observation.BaseRevision}, err
	case "change.submit":
		var p operator.SubmitRequest
		if operator.Decode(r.Params, &p) != nil || !operator.ID(p.AuthorizationOperationID) {
			return nil, operator.ErrInvalid
		}
		if err := change(p.ChangeRef); err != nil {
			return nil, err
		}
		previous, ok := lookup(p.AuthorizationOperationID)
		if !ok || previous.Method != "change.authorize" || previous.State != "COMPLETED" || previous.Error != "" {
			return nil, operator.ErrDenied
		}
		var authorized operator.AuthorizationResult
		if json.Unmarshal(previous.Result, &authorized) != nil {
			return nil, operator.ErrDenied
		}
		proposal := authorized.Result.Proposal
		if proposal.ProposalID != p.ProposalID || proposal.OrganizationID != p.Scope.Organization || proposal.ProjectID != p.Scope.Project {
			return nil, operator.ErrDenied
		}
		project, b, err := boundProject(d, p.Scope)
		if err != nil {
			return nil, err
		}
		receipt, err := c.meetings.Organization.ValidateEffect(project, "operator", b.CapsuleID, b.GitHubSubjectID, "")
		if err != nil || receipt.Decision != "AUTHORIZED" || receipt.ReceiptID != authorized.Result.Authorization.AuthorityReceiptID {
			return nil, operator.ErrDenied
		}
		material, err := c.meetings.GetDocumentChange(meetings.GetDocumentChangeRequest{ProposalID: p.ProposalID})
		if err != nil {
			return nil, err
		}
		if material.Proposal != proposal {
			return nil, operator.ErrConflict
		}
		ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
		defer cancel()
		// Metadata is fixed server-side; a retry cannot smuggle a new PR body or
		// target behind a previously confirmed content digest.
		v, err := c.submitDocumentChange(ctx, delivery.DocumentChangeRequest{SchemaVersion: 1, Proposal: proposal, Authorization: authorized.Result.Authorization, ReviewedBaseRevision: authorized.ReviewedBaseRevision, ProposedContent: string(material.ProposedContent), CommitMessage: "Apply reviewed meeting document change", PullRequestTitle: "Apply reviewed meeting document change", PullRequestBody: "Prepared from explicitly confirmed meeting work. Proposal: " + proposal.ProposalID})
		if err != nil {
			return nil, err
		}
		// Do not return the internal effect intent, which repeats private content.
		result := map[string]any{"state": v.State, "receipt": v.Receipt, "outcome_accepted": false}
		if v.State == delivery.PullRequestObserved {
			return operator.BackendOutput{Value: result, ResolvedWork: &p.ChangeRef}, nil
		}
		return result, errors.New("delivery.pull_request_submission_uncertain")
	}
	return nil, operator.ErrDenied
}

// trackOperatorChange projects actual stored content into the human plan. It
// schedules a review, never confirms it or grants submission authority.
func (c *Coordinator) trackOperatorChange(proposal meetings.DocumentChangeProposal) error {
	s := operator.Store{Root: c.RuntimeRoot}
	state, err := s.Snapshot()
	if err != nil {
		return err
	}
	if state.Settings == nil {
		return nil
	} // Existing local-only installs opt in by configuration.
	scope := operator.Scope{Organization: proposal.OrganizationID, Project: proposal.ProjectID}
	if !operator.AllowedScope(state.Settings.Projects, scope) {
		return nil
	}
	d := operator.Decision{ID: proposal.ProposalID, Scope: scope, WorkID: proposal.ProposalID, Revision: 1, EvidenceDigest: strings.TrimPrefix(proposal.PreviewDigest, "sha256:"), Title: "Review " + proposal.TargetPath, Recommendation: "Review the prepared change and submit it for review if it matches your instruction.", Consequence: "Submit for review creates a GitHub pull request. It does not merge or accept the outcome.", Class: "ARTIFACT_REVIEW", QuestionKey: proposal.ProposalID, Ready: true, EstimatedSeconds: 600, Priority: 50}
	if old, ok := state.Decisions[d.ID]; ok {
		if old.EvidenceDigest != d.EvidenceDigest || old.Scope != d.Scope {
			return operator.ErrConflict
		}
	} else if err := s.PutDecision(d, time.Now().UTC()); err != nil {
		return err
	}
	if proposal.SupersedesProposalID != "" {
		if err := s.SupersedeDecision(proposal.SupersedesProposalID, proposal.ProposalID, scope, time.Now().UTC()); err != nil {
			return err
		}
	}
	_, err = s.Prepare(time.Now().UTC())
	return err
}

```


## Complete source: internal/service/operator_test.go

SHA-256: 22fb7985c2f26931d3dcdcbafd3585c0a1d154d71c79c6b650964af5ddd69fde

```text
package service

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"os"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/capabilities"
	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
	"github.com/zeroemployeeorg/zero-employee/internal/operator"
	"github.com/zeroemployeeorg/zero-employee/internal/organization"
)

func TestOperatorGatewayMeetingPlanAndReconciledPullRequest(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-gateway-")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(root) })
	ms, err := meetings.NewStore(root, capabilities.NewStore(root))
	if err != nil {
		t.Fatal(err)
	}
	c := &Coordinator{RuntimeRoot: root, meetings: ms}
	server := NewAPIServer(root, c.handle)
	if err := server.Listen(); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	done := make(chan error, 1)
	go func() { done <- server.Serve(ctx) }()
	defer func() {
		cancel()
		if err := <-done; err != nil {
			t.Error(err)
		}
	}()
	now := time.Now().UTC()
	scope := operator.Scope{Organization: "zeroemployeeorg", Project: "zero-employee"}
	op := operator.Store{Root: root}
	settings := operator.Settings{OperatorID: "rod", ShiftID: "morning", Revision: 1, Timezone: "Europe/London", AvailabilitySource: "DECLARED", ValidUntil: now.Add(24 * time.Hour), Projects: []operator.Scope{scope}, Windows: []operator.Window{{ID: "review", Start: now.Add(time.Minute), End: now.Add(time.Hour)}}, Policy: operator.Policy{MaxPrepared: 10}}
	if err := op.Configure(settings, now); err != nil {
		t.Fatal(err)
	}
	project := organization.Project{SchemaVersion: 1, OrganizationID: scope.Organization, ProjectID: scope.Project, Seats: []string{"operator", "principal", "master", "sparring"}}
	binding := organization.BindingEvent{SchemaVersion: 1, EventID: "evt_operator", OrganizationID: scope.Organization, ProjectID: scope.Project, Seat: "operator", LeaseEpoch: 1, RuntimeID: "runtime-operator", ProviderSessionID: "provider-operator", CapsuleID: "capsule-operator", GitHubSubjectID: 100, GitHubLogin: "operator", RecordedAt: now.Format(time.RFC3339)}
	if v, err := ms.Organization.Bind(project, binding); err != nil || v.Decision != "AUTHORIZED" {
		t.Fatal(v, err)
	}
	device := operator.Device{ID: "client", OperatorID: "rod", Revision: 1, ExpiresAt: now.Add(time.Hour), Scopes: []operator.Scope{scope}, Capabilities: []string{"read", "plan", "intake", "decide", "submit"}, Bindings: []operator.Binding{{Scope: scope, CapsuleID: binding.CapsuleID, GitHubSubjectID: binding.GitHubSubjectID}}}
	if err := op.Enroll(device, now); err != nil {
		t.Fatal(err)
	}
	req := func(method, id string, p any) operator.Request {
		b, _ := json.Marshal(p)
		return operator.Request{Version: 1, RequestID: "request", Method: method, OperationID: id, Params: b}
	}
	invoke := func(r operator.Request) operator.Reply {
		t.Helper()
		var v operator.Reply
		callMeetingAPI(t, ctx, server.SocketPath(), "operator.request", operator.GatewayRequest{DeviceID: device.ID, Request: r}, &v)
		return v
	}
	ok := func(method, id string, p, target any) operator.Reply {
		t.Helper()
		v := invoke(req(method, id, p))
		if v.Error != "" {
			t.Fatalf("%s %s", method, v.Error)
		}
		if target != nil {
			if err := json.Unmarshal(v.Result, target); err != nil {
				t.Fatal(err)
			}
		}
		return v
	}
	transcript := "Document that ZEO carries reviewed meeting work into a pull request."
	h := sha256.Sum256([]byte(transcript))
	admit := operator.ImportRequest{SHA256: hex.EncodeToString(h[:]), Artifact: meetings.AdmitTranscriptRequest{SchemaVersion: 1, MeetingID: "meeting_gateway0123456789", OrganizationID: scope.Organization, ProjectID: scope.Project, SourceKind: meetings.ImportedTranscript, SourceFilename: "dictation.txt", MediaType: "text/plain", MeetingStartedAt: now, MeetingTimezone: "Europe/London", Transcript: transcript, ConsentAttestedAt: now, RetentionPolicyRef: "operator-meetings-v1"}}
	bad := admit
	bad.SHA256 = strings.Repeat("0", 64)
	if v := invoke(req("meeting.import", "bad-digest", bad)); v.Error == "" {
		t.Fatal("unverified transfer")
	}
	var artifact meetings.MeetingArtifact
	ok("meeting.import", "import", admit, &artifact)
	if artifact.SHA256 != admit.SHA256 || artifact.ByteSize != len(transcript) {
		t.Fatal("transfer receipt differs")
	}
	// Host interpretation is grounded in the real admitted transcript; the
	// remote UI cannot manufacture an actor/capsule to bless its action.
	interpretation := meetings.MeetingInterpretation{SchemaVersion: 1, InterpretationID: "interpretation_gateway0123456789", MeetingID: artifact.MeetingID, ArtifactSHA256: artifact.SHA256, Summary: meetings.GroundedClaim{Text: "Update documentation", SourceSpans: []meetings.SourceSpan{{Start: 0, End: len(transcript)}}}, Actions: []meetings.ActionCandidate{{SchemaVersion: 1, ActionID: "action_gateway0123456789", MeetingID: artifact.MeetingID, SourceSpans: []meetings.SourceSpan{{Start: 0, End: len(transcript)}}, ProposedOutcome: "Update app README", ProposedProjectID: scope.Project, SuggestedOwnerSeat: "master", EffectClass: "DRAFT_ONLY", State: meetings.ActionProposed}}, ModelProvenance: "test:grounded-host-worker", RuntimeVersion: "test"}
	if _, err := ms.AdmitInterpretation(interpretation); err != nil {
		t.Fatal(err)
	}
	decision := operator.DecideRequest{MeetingRef: operator.MeetingRef{Scope: scope, MeetingID: artifact.MeetingID}, InterpretationID: interpretation.InterpretationID, ActionID: interpretation.Actions[0].ActionID, ArtifactSHA256: artifact.SHA256, State: meetings.ActionConfirmed}
	ok("meeting.decide", "confirm-understanding", decision, nil)
	baseline, content := []byte("# ZEO\n"), []byte("# ZEO\n\nZEO carries reviewed meeting work into a pull request.\n")
	proposalRequest := meetings.ProposeDocumentChangeRequest{ProposalID: "proposal_gateway0123456789", MeetingID: artifact.MeetingID, ActionID: decision.ActionID, OrganizationID: scope.Organization, ProjectID: scope.Project, Repository: "zeroemployeeorg/zero-employee", TargetPath: "app/README.md", DestinationBranch: "main", BaseRevision: strings.Repeat("a", 40), TargetBaseline: baseline, ProposedContent: content}
	var proposal meetings.DocumentChangeProposal
	callMeetingAPI(t, ctx, server.SocketPath(), "meeting.document-change.propose", proposalRequest, &proposal)
	st, err := op.Snapshot()
	if err != nil || st.Plan == nil || len(st.Plan.Slots) != 1 || st.Plan.Slots[0].Decision.WorkID != proposal.ProposalID {
		t.Fatal("stored proposal not wired to Today", err)
	}
	planRef := operator.PlanRef{PlanID: st.Plan.ID, Revision: st.Plan.Revision, InputDigest: st.Plan.InputDigest}
	ok("plan.ratify", "ratify", planRef, nil)
	changeRef := operator.ChangeRef{Scope: scope, ProposalID: proposal.ProposalID}
	submit := operator.SubmitRequest{ChangeRef: changeRef, AuthorizationOperationID: "approve"}
	if v := invoke(req("change.submit", "no-approval", submit)); v.Error == "" {
		t.Fatal("plan ratification authorized a PR")
	}
	var material meetings.DocumentChangeMaterial
	ok("change.get", "", changeRef, &material)
	if string(material.ProposedContent) != string(content) {
		t.Fatal("review bytes missing")
	}
	wrong := changeRef
	wrong.Scope.Project = "unrelated"
	if v := invoke(req("change.get", "", wrong)); v.Error == "" || strings.Contains(string(v.Result), "reviewed meeting") {
		t.Fatal("scope leak", v)
	}
	traversal := changeRef
	traversal.ProposalID = "../private"
	if v := invoke(req("change.get", "", traversal)); v.Error == "" {
		t.Fatal("path traversal")
	}
	authorize := operator.AuthorizeRequest{ChangeRef: changeRef, Observation: meetings.DocumentChangeObservation{BaseRevision: strings.Repeat("b", 40), TargetContent: baseline, ReconciledContent: content}, Confirmation: meetings.SubmissionConfirmation{ProposalID: proposal.ProposalID, PreviewDigest: proposal.PreviewDigest, Channel: meetings.ConfirmationVoice, RecognizedAction: "submit_for_review", ConsequencePresented: true, ConsequenceReadBack: true, ExplicitlyConfirmed: true}}
	changed := authorize
	changed.Observation.TargetContent = []byte("# changed by someone else\n")
	if v := invoke(req("change.authorize", "changed", changed)); v.Error == "" {
		t.Fatal("stale content authorized")
	}
	var authorized operator.AuthorizationResult
	ok("change.authorize", "approve", authorize, &authorized)
	// Simulate loss of the gateway completion after the kernel persisted its
	// content authorization: a new operation returns the original timestamp.
	var repeated operator.AuthorizationResult
	ok("change.authorize", "approve-recovered", authorize, &repeated)
	if repeated.Result.Authorization != authorized.Result.Authorization {
		t.Fatal("authorization recovery changed identity")
	}
	prepared := delivery.PreparedDocumentChange{Repository: proposal.Repository, Branch: "zeo/" + strings.ReplaceAll(proposal.ProposalID, "_", "-"), HeadSHA: strings.Repeat("c", 40), BaseRevision: authorize.Observation.BaseRevision, ContentDigest: proposal.ProposedContentDigest}
	receipt := delivery.PullRequestReceipt{SchemaVersion: 1, EffectID: authorized.Result.Authorization.EffectID, IdempotencyKey: authorized.Result.Authorization.IdempotencyKey, ProposalID: proposal.ProposalID, ProposalDigest: authorized.Result.Authorization.ProposalDigest, PreviewDigest: proposal.PreviewDigest, Repository: proposal.Repository, TargetPath: proposal.TargetPath, BaseRevision: prepared.BaseRevision, HeadSHA: prepared.HeadSHA, ContentDigest: proposal.ProposedContentDigest, PullRequestNumber: 701, PullRequestURL: "https://github.com/zeroemployeeorg/zero-employee/pull/701", ProviderAcknowledgedAt: now}
	provider := &gatewayLostReplyProvider{prepared: prepared, receipt: receipt}
	c.DocumentChangeProvider = provider
	first := invoke(req("change.submit", "submit", submit))
	if first.Error == "" {
		t.Fatal("uncertainty falsely completed")
	}
	var operation operator.Operation
	ok("operation.get", "", map[string]string{"id": "submit"}, &operation)
	if operation.State != "RECONCILING" {
		t.Fatal(operation)
	}
	provider.observable = true // GitHub now exposes the PR whose response was lost.
	var result struct {
		State    string                       `json:"state"`
		Receipt  *delivery.PullRequestReceipt `json:"receipt"`
		Accepted bool                         `json:"outcome_accepted"`
	}
	recovered := ok("change.submit", "submit", submit, &result)
	if result.State != "PULL_REQUEST_OBSERVED" || result.Receipt == nil || !result.Receipt.Reconciled || result.Accepted || provider.opens != 1 {
		t.Fatal("reconciliation failed", result, provider.opens)
	}
	if replay := ok("change.submit", "submit", submit, nil); string(replay.Result) != string(recovered.Result) || provider.opens != 1 {
		t.Fatal("reconnect duplicated effect")
	}
	st, _ = op.Snapshot()
	if !st.Decisions[proposal.ProposalID].Resolved {
		t.Fatal("observed review submission still pending human action")
	}
	newProposal := proposalRequest
	newProposal.ProposalID = "proposal_successor0123456789"
	newProposal.SupersedesProposalID = proposal.ProposalID
	newProposal.ProposedContent = []byte("# ZEO\n\nA corrected documentation proposal.\n")
	callMeetingAPI(t, ctx, server.SocketPath(), "meeting.document-change.propose", newProposal, &proposal)
	if v := invoke(req("change.authorize", "superseded-preview", authorize)); v.Error != meetings.ErrReviewChanged.Error() {
		t.Fatal("superseded preview check", v)
	}
	if err := op.Revoke(device.ID, time.Now()); err != nil {
		t.Fatal(err)
	}
	if v := invoke(req("change.get", "", changeRef)); v.Error != operator.ErrDenied.Error() {
		t.Fatal("live revoked device read", v)
	}
}

type gatewayLostReplyProvider struct {
	prepared   delivery.PreparedDocumentChange
	receipt    delivery.PullRequestReceipt
	opens      int
	observable bool
}

func (p *gatewayLostReplyProvider) ObserveDocumentChange(context.Context, delivery.DocumentChangeRequest) (delivery.DocumentChangeProviderObservation, string) {
	if p.observable {
		return delivery.DocumentChangeProviderObservation{Prepared: &p.prepared, PullRequest: &p.receipt}, ""
	}
	return delivery.DocumentChangeProviderObservation{}, ""
}
func (p *gatewayLostReplyProvider) PrepareDocumentChange(context.Context, delivery.DocumentChangeRequest) (delivery.PreparedDocumentChange, string) {
	return p.prepared, ""
}
func (p *gatewayLostReplyProvider) OpenDocumentChangePullRequest(context.Context, delivery.DocumentChangeRequest, delivery.PreparedDocumentChange) (delivery.PullRequestReceipt, string) {
	p.opens++
	return delivery.PullRequestReceipt{}, "delivery.response_lost"
}

```


## Complete source: protocol/fixtures/operator-v1/decision.json

SHA-256: c892ab2e41c00df5499ccc9bacfee409d5c0473eb37a82cfa1d297c93d9103d7

```json
{
  "id": "proposal_gateway0123456789",
  "scope": {
    "organization_id": "zeroemployeeorg",
    "project_id": "zero-employee"
  },
  "work_id": "proposal_gateway0123456789",
  "revision": 1,
  "evidence_digest": "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa",
  "title": "Review app/README.md",
  "recommendation": "Review the prepared documentation change",
  "consequence": "Submission creates a pull request; merging and acceptance remain separate.",
  "class": "ARTIFACT_REVIEW",
  "question_key": "proposal_gateway0123456789",
  "ready": true,
  "estimated_seconds": 600,
  "priority": 50,
  "resolved": false
}

```


## Complete source: protocol/fixtures/operator-v1/device.json

SHA-256: 063892744a48199a80812682e6d6d20d3aad441670e9c3089b2059cc985699b3

```json
{
  "id": "rod-client-mac",
  "operator_id": "rod",
  "revision": 1,
  "revoked": false,
  "expires_at": "2026-09-09T00:00:00Z",
  "scopes": [
    {
      "organization_id": "zeroemployeeorg",
      "project_id": "zero-employee"
    }
  ],
  "capabilities": [
    "read",
    "plan",
    "intake",
    "decide",
    "submit"
  ],
  "bindings": [
    {
      "scope": {
        "organization_id": "zeroemployeeorg",
        "project_id": "zero-employee"
      },
      "capsule_id": "capsule-operator",
      "github_subject_id": 100
    }
  ]
}

```


## Complete source: protocol/fixtures/operator-v1/hello-request.json

SHA-256: c491f4f4d4adcefec05696b639cc00f50ed10bfb714a70da414ada2db2332991

```json
{
  "version": 1,
  "request_id": "hello-1",
  "method": "hello",
  "params": {}
}

```


## Complete source: protocol/fixtures/operator-v1/import-request.json

SHA-256: f50dec511e7756688ff2123b0b419ec16e03b114117d5d8776626c5bd27fb299

```json
{
  "version": 1,
  "request_id": "meeting-1",
  "operation_id": "op-import-1",
  "method": "meeting.import",
  "params": {
    "artifact": {
      "schema_version": 1,
      "meeting_id": "meeting_0123456789abcdef",
      "organization_id": "rasa",
      "project_id": "rasa-community",
      "source_kind": "ZOOM_LOCAL_TRANSCRIPT",
      "source_filename": "office-hours.txt",
      "media_type": "text/plain",
      "meeting_started_at": "2026-09-05T09:00:00Z",
      "meeting_timezone": "Europe/London",
      "participants_as_asserted_by_operator": [
        "Rod",
        "Colleague"
      ],
      "transcript": "Please prepare individual outreach drafts.",
      "capture_consent_attested_at": "2026-09-05T10:00:00Z",
      "retention_policy_ref": "rasa-meetings-v1",
      "idempotency_key": "rasa-office-hours-20260905"
    },
    "sha256": "44c97fc003b2651a72ceef3cc7e9852c075390bc6f7193b53e892ef16b4b8bf2"
  }
}

```


## Complete source: protocol/fixtures/operator-v1/propose-request.json

SHA-256: b0bbc33266fcae42adb27a996c86b87500af8b205f1d3e7adb98fc28a025e00f

```json
{
  "version": 1,
  "request_id": "plan-1",
  "operation_id": "op-plan-1",
  "method": "plan.propose",
  "params": {
    "expected_revision": 0
  }
}

```


## Complete source: protocol/fixtures/operator-v1/settings.json

SHA-256: c8918ec070463ca738b1ec5cb24e069669c7b96f2a50885c8c1093ecb8471e13

```json
{
  "operator_id": "rod",
  "shift_id": "rod-20260908-evening",
  "revision": 1,
  "timezone": "Europe/London",
  "availability_source": "DECLARED",
  "valid_until": "2026-09-09T00:00:00Z",
  "projects": [
    {
      "organization_id": "zeroemployeeorg",
      "project_id": "zero-employee"
    }
  ],
  "windows": [
    {
      "id": "review",
      "start": "2026-09-08T22:00:00Z",
      "end": "2026-09-08T23:00:00Z"
    }
  ],
  "rest": [
    {
      "id": "rest",
      "start": "2026-09-08T23:00:00Z",
      "end": "2026-09-09T00:00:00Z"
    }
  ],
  "policy": {
    "max_prepared": 10,
    "window_exceptions": [],
    "rest_exceptions": []
  }
}

```


## Complete source: protocol/fixtures/operator-v1/submit-request.json

SHA-256: dcc4b209d5b85a6d160145e9c6d91c4cf0d506019e87d6a1443c2c888777c38e

```json
{
  "version": 1,
  "request_id": "submit-1",
  "operation_id": "op-submit-1",
  "method": "change.submit",
  "params": {
    "scope": {
      "organization_id": "zeroemployeeorg",
      "project_id": "zero-employee"
    },
    "proposal_id": "proposal_gateway0123456789",
    "authorization_operation_id": "op-authorize-1"
  }
}

```


## Complete source: protocol/operator-v1.schema.json

SHA-256: d9e392000a92e5684af06c4496285c41b5b530799603521f662f54dea535d2a4

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zero.employee/protocol/operator-v1.schema.json",
  "title": "ZEO scoped operator gateway v1 request",
  "$ref": "#/$defs/request",
  "$defs": {
    "scope": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "organization_id",
        "project_id"
      ],
      "properties": {
        "organization_id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "project_id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        }
      }
    },
    "window": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "id",
        "start",
        "end"
      ],
      "properties": {
        "id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "start": {
          "type": "string",
          "format": "date-time"
        },
        "end": {
          "type": "string",
          "format": "date-time"
        }
      }
    },
    "policy": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "max_prepared"
      ],
      "properties": {
        "window_exceptions": {
          "type": "array",
          "items": {
            "enum": [
              "EXCEPTION",
              "BLOCKED_REPAIR",
              "UNCERTAINTY"
            ]
          },
          "uniqueItems": true
        },
        "rest_exceptions": {
          "type": "array",
          "items": {
            "enum": [
              "EXCEPTION",
              "BLOCKED_REPAIR",
              "UNCERTAINTY"
            ]
          },
          "uniqueItems": true
        },
        "max_prepared": {
          "type": "integer",
          "minimum": 1,
          "maximum": 500
        }
      }
    },
    "settings": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "operator_id",
        "shift_id",
        "revision",
        "timezone",
        "availability_source",
        "valid_until",
        "projects",
        "windows",
        "rest",
        "policy"
      ],
      "properties": {
        "operator_id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "shift_id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "revision": {
          "type": "integer",
          "minimum": 1
        },
        "timezone": {
          "type": "string"
        },
        "availability_source": {
          "enum": [
            "DECLARED",
            "AUTHORIZED_FREE_BUSY"
          ]
        },
        "valid_until": {
          "type": "string",
          "format": "date-time"
        },
        "projects": {
          "type": "array",
          "items": {
            "$ref": "#/$defs/scope"
          },
          "minItems": 1,
          "maxItems": 128,
          "uniqueItems": true
        },
        "windows": {
          "type": "array",
          "items": {
            "$ref": "#/$defs/window"
          },
          "maxItems": 512
        },
        "rest": {
          "type": "array",
          "items": {
            "$ref": "#/$defs/window"
          },
          "maxItems": 512
        },
        "policy": {
          "$ref": "#/$defs/policy"
        }
      }
    },
    "binding": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "scope",
        "capsule_id",
        "github_subject_id"
      ],
      "properties": {
        "scope": {
          "$ref": "#/$defs/scope"
        },
        "capsule_id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "github_subject_id": {
          "type": "integer",
          "minimum": 1
        }
      }
    },
    "device": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "id",
        "operator_id",
        "revision",
        "expires_at",
        "scopes",
        "capabilities"
      ],
      "properties": {
        "id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "operator_id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "revision": {
          "type": "integer",
          "minimum": 1
        },
        "revoked": {
          "type": "boolean"
        },
        "expires_at": {
          "type": "string",
          "format": "date-time"
        },
        "scopes": {
          "type": "array",
          "items": {
            "$ref": "#/$defs/scope"
          },
          "minItems": 1,
          "maxItems": 128,
          "uniqueItems": true
        },
        "capabilities": {
          "type": "array",
          "items": {
            "enum": [
              "read",
              "plan",
              "intake",
              "decide",
              "submit"
            ]
          },
          "uniqueItems": true
        },
        "bindings": {
          "type": "array",
          "items": {
            "$ref": "#/$defs/binding"
          }
        }
      }
    },
    "decision": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "id",
        "scope",
        "work_id",
        "revision",
        "evidence_digest",
        "title",
        "recommendation",
        "consequence",
        "class",
        "question_key",
        "ready",
        "estimated_seconds",
        "priority"
      ],
      "properties": {
        "id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "scope": {
          "$ref": "#/$defs/scope"
        },
        "work_id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "revision": {
          "type": "integer",
          "minimum": 1
        },
        "evidence_digest": {
          "type": "string",
          "pattern": "^[0-9a-fA-F]{64}$"
        },
        "title": {
          "type": "string",
          "minLength": 1,
          "maxLength": 512
        },
        "recommendation": {
          "type": "string",
          "minLength": 1,
          "maxLength": 4096
        },
        "consequence": {
          "type": "string",
          "minLength": 1,
          "maxLength": 4096
        },
        "class": {
          "enum": [
            "BRIEFING",
            "MISSING_INFORMATION",
            "ARTIFACT_REVIEW",
            "COMPARISON",
            "CONFIRMATION",
            "EXCEPTION",
            "BLOCKED_REPAIR",
            "UNCERTAINTY"
          ]
        },
        "question_key": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "ready": {
          "type": "boolean"
        },
        "earliest": {
          "type": "string",
          "format": "date-time"
        },
        "deadline": {
          "type": "string",
          "format": "date-time"
        },
        "estimated_seconds": {
          "type": "integer",
          "minimum": 1,
          "maximum": 86400
        },
        "priority": {
          "type": "integer",
          "minimum": 0,
          "maximum": 100
        },
        "resolved": {
          "type": "boolean"
        }
      }
    },
    "planRef": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "plan_id",
        "revision",
        "input_digest"
      ],
      "properties": {
        "plan_id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "revision": {
          "type": "integer",
          "minimum": 1
        },
        "input_digest": {
          "type": "string",
          "pattern": "^[0-9a-fA-F]{64}$"
        }
      }
    },
    "correction": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "decision_id",
        "decision_revision",
        "kind",
        "reason"
      ],
      "properties": {
        "decision_id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "decision_revision": {
          "type": "integer",
          "minimum": 1
        },
        "kind": {
          "enum": [
            "DEFER",
            "DECLINE",
            "SUPPRESS",
            "PRIORITY"
          ]
        },
        "until": {
          "type": "string",
          "format": "date-time"
        },
        "reason": {
          "type": "string",
          "minLength": 1,
          "maxLength": 2048
        },
        "scope": {
          "$ref": "#/$defs/scope"
        },
        "question_key": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "priority": {
          "type": "integer",
          "minimum": 0,
          "maximum": 100
        },
        "evidence_digest": {
          "type": "string",
          "pattern": "^[0-9a-fA-F]{64}$"
        }
      }
    },
    "slot": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "decision",
        "window_id",
        "start",
        "end"
      ],
      "properties": {
        "decision": {
          "$ref": "#/$defs/decision"
        },
        "window_id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "start": {
          "type": "string",
          "format": "date-time"
        },
        "end": {
          "type": "string",
          "format": "date-time"
        }
      }
    },
    "plan": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "id",
        "revision",
        "input_digest",
        "state",
        "compiled_at",
        "settings_revision",
        "slots",
        "held"
      ],
      "properties": {
        "id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "revision": {
          "type": "integer",
          "minimum": 1
        },
        "input_digest": {
          "type": "string",
          "pattern": "^[0-9a-fA-F]{64}$"
        },
        "state": {
          "enum": [
            "PROPOSED",
            "RATIFIED",
            "STALE",
            "CLOSED"
          ]
        },
        "compiled_at": {
          "type": "string",
          "format": "date-time"
        },
        "ratified_at": {
          "type": "string",
          "format": "date-time"
        },
        "settings_revision": {
          "type": "integer",
          "minimum": 1
        },
        "slots": {
          "type": "array",
          "items": {
            "$ref": "#/$defs/slot"
          }
        },
        "held": {
          "type": "array",
          "items": {
            "type": "object",
            "additionalProperties": false,
            "required": [
              "decision_id",
              "reason"
            ],
            "properties": {
              "decision_id": {
                "type": "string",
                "pattern": "^[A-Za-z0-9_-]{1,128}$"
              },
              "reason": {
                "enum": [
                  "DURABLE_ANSWER",
                  "DECLINED",
                  "NOT_READY",
                  "PREPARATION_BUFFER_FULL",
                  "NO_COHERENT_WINDOW"
                ]
              }
            }
          }
        }
      }
    },
    "meetingRef": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "scope",
        "meeting_id"
      ],
      "properties": {
        "scope": {
          "$ref": "#/$defs/scope"
        },
        "meeting_id": {
          "type": "string",
          "pattern": "^meeting_[0-9a-z]{16,}$"
        }
      }
    },
    "changeRef": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "scope",
        "proposal_id"
      ],
      "properties": {
        "scope": {
          "$ref": "#/$defs/scope"
        },
        "proposal_id": {
          "type": "string",
          "pattern": "^proposal_[0-9a-z]{16,}$"
        }
      }
    },
    "authorize": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "scope",
        "proposal_id",
        "observation",
        "confirmation"
      ],
      "properties": {
        "scope": {
          "$ref": "#/$defs/scope"
        },
        "proposal_id": {
          "type": "string",
          "pattern": "^proposal_[0-9a-z]{16,}$"
        },
        "observation": {
          "$ref": "document-change-v1.schema.json#/$defs/observation"
        },
        "confirmation": {
          "$ref": "#/$defs/confirmation"
        }
      }
    },
    "confirmation": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "proposal_id",
        "preview_digest",
        "channel",
        "recognized_action",
        "consequence_presented",
        "consequence_read_back",
        "explicitly_confirmed"
      ],
      "properties": {
        "proposal_id": {
          "type": "string",
          "pattern": "^proposal_[0-9a-z]{16,}$"
        },
        "preview_digest": {
          "$ref": "document-change-v1.schema.json#/$defs/digest"
        },
        "channel": {
          "enum": [
            "VOICE",
            "TEXT"
          ]
        },
        "recognized_action": {
          "const": "submit_for_review"
        },
        "consequence_presented": {
          "const": true
        },
        "consequence_read_back": {
          "type": "boolean"
        },
        "explicitly_confirmed": {
          "const": true
        },
        "confirmed_at": {
          "$ref": "document-change-v1.schema.json#/$defs/dateTime"
        }
      },
      "allOf": [
        {
          "if": {
            "properties": {
              "channel": {
                "const": "VOICE"
              }
            },
            "required": [
              "channel"
            ]
          },
          "then": {
            "properties": {
              "consequence_read_back": {
                "const": true
              }
            }
          }
        }
      ]
    },
    "request": {
      "oneOf": [
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "hello"
            },
            "params": {
              "type": "object",
              "additionalProperties": false,
              "required": [],
              "properties": {}
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "work.list"
            },
            "params": {
              "type": "object",
              "additionalProperties": false,
              "required": [],
              "properties": {}
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "plan.get"
            },
            "params": {
              "type": "object",
              "additionalProperties": false,
              "required": [],
              "properties": {}
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "operation.get"
            },
            "params": {
              "type": "object",
              "additionalProperties": false,
              "required": [
                "id"
              ],
              "properties": {
                "id": {
                  "type": "string",
                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
                }
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "events.list"
            },
            "params": {
              "type": "object",
              "additionalProperties": false,
              "required": [
                "epoch",
                "after",
                "limit"
              ],
              "properties": {
                "epoch": {
                  "type": "string",
                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
                },
                "after": {
                  "type": "integer",
                  "minimum": 0
                },
                "limit": {
                  "type": "integer",
                  "minimum": 1,
                  "maximum": 128
                }
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "meeting.get"
            },
            "params": {
              "$ref": "#/$defs/meetingRef"
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "change.get"
            },
            "params": {
              "$ref": "#/$defs/changeRef"
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params",
            "operation_id"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "plan.propose"
            },
            "params": {
              "type": "object",
              "additionalProperties": false,
              "required": [
                "expected_revision"
              ],
              "properties": {
                "expected_revision": {
                  "type": "integer",
                  "minimum": 0
                }
              }
            },
            "operation_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params",
            "operation_id"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "plan.ratify"
            },
            "params": {
              "$ref": "#/$defs/planRef"
            },
            "operation_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params",
            "operation_id"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "plan.shutdown"
            },
            "params": {
              "$ref": "#/$defs/planRef"
            },
            "operation_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params",
            "operation_id"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "plan.correct"
            },
            "params": {
              "type": "object",
              "additionalProperties": false,
              "required": [
                "plan_id",
                "revision",
                "input_digest",
                "correction"
              ],
              "properties": {
                "plan_id": {
                  "type": "string",
                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
                },
                "revision": {
                  "type": "integer",
                  "minimum": 1
                },
                "input_digest": {
                  "type": "string",
                  "pattern": "^[0-9a-fA-F]{64}$"
                },
                "correction": {
                  "$ref": "#/$defs/correction"
                }
              }
            },
            "operation_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params",
            "operation_id"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "presentation.record"
            },
            "params": {
              "type": "object",
              "additionalProperties": false,
              "required": [
                "plan_id",
                "revision",
                "input_digest",
                "decision_id",
                "decision_revision"
              ],
              "properties": {
                "plan_id": {
                  "type": "string",
                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
                },
                "revision": {
                  "type": "integer",
                  "minimum": 1
                },
                "input_digest": {
                  "type": "string",
                  "pattern": "^[0-9a-fA-F]{64}$"
                },
                "decision_id": {
                  "type": "string",
                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
                },
                "decision_revision": {
                  "type": "integer",
                  "minimum": 1
                }
              }
            },
            "operation_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params",
            "operation_id"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "meeting.import"
            },
            "params": {
              "type": "object",
              "additionalProperties": false,
              "required": [
                "artifact",
                "sha256"
              ],
              "properties": {
                "artifact": {
                  "$ref": "meeting-v1.schema.json#/$defs/admitTranscriptRequest"
                },
                "sha256": {
                  "type": "string",
                  "pattern": "^[0-9a-fA-F]{64}$"
                }
              }
            },
            "operation_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params",
            "operation_id"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "meeting.decide"
            },
            "params": {
              "type": "object",
              "additionalProperties": false,
              "required": [
                "scope",
                "meeting_id",
                "interpretation_id",
                "action_id",
                "artifact_sha256",
                "state"
              ],
              "properties": {
                "scope": {
                  "$ref": "#/$defs/scope"
                },
                "meeting_id": {
                  "type": "string",
                  "pattern": "^meeting_[0-9a-z]{16,}$"
                },
                "interpretation_id": {
                  "type": "string",
                  "pattern": "^interpretation_[0-9a-z]{16,}$"
                },
                "action_id": {
                  "type": "string",
                  "pattern": "^action_[0-9a-z]{16,}$"
                },
                "artifact_sha256": {
                  "type": "string",
                  "pattern": "^[0-9a-fA-F]{64}$"
                },
                "state": {
                  "enum": [
                    "CONFIRMED",
                    "REFUSED"
                  ]
                }
              }
            },
            "operation_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params",
            "operation_id"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "change.authorize"
            },
            "params": {
              "$ref": "#/$defs/authorize"
            },
            "operation_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "method",
            "params",
            "operation_id"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            },
            "method": {
              "const": "change.submit"
            },
            "params": {
              "type": "object",
              "additionalProperties": false,
              "required": [
                "scope",
                "proposal_id",
                "authorization_operation_id"
              ],
              "properties": {
                "scope": {
                  "$ref": "#/$defs/scope"
                },
                "proposal_id": {
                  "type": "string",
                  "pattern": "^proposal_[0-9a-z]{16,}$"
                },
                "authorization_operation_id": {
                  "type": "string",
                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
                }
              }
            },
            "operation_id": {
              "type": "string",
              "pattern": "^[A-Za-z0-9_-]{1,128}$"
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "version",
            "request_id",
            "operation_id",
            "method",
            "params"
          ],
          "properties": {
            "version": {
              "const": 1
            },
            "request_id": {
              "$ref": "#/$defs/planRef/properties/plan_id"
            },
            "operation_id": {
              "$ref": "#/$defs/planRef/properties/plan_id"
            },
            "method": {
              "const": "availability.update"
            },
            "params": {
              "type": "object",
              "additionalProperties": false,
              "required": [
                "shift_id",
                "timezone",
                "valid_until",
                "windows",
                "rest",
                "policy",
                "expected_revision"
              ],
              "properties": {
                "shift_id": {
                  "type": "string",
                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
                },
                "timezone": {
                  "type": "string"
                },
                "valid_until": {
                  "type": "string",
                  "format": "date-time"
                },
                "windows": {
                  "type": "array",
                  "items": {
                    "$ref": "#/$defs/window"
                  },
                  "maxItems": 512
                },
                "rest": {
                  "type": "array",
                  "items": {
                    "$ref": "#/$defs/window"
                  },
                  "maxItems": 512
                },
                "policy": {
                  "$ref": "#/$defs/policy"
                },
                "expected_revision": {
                  "type": "integer",
                  "minimum": 1
                }
              }
            }
          }
        }
      ]
    },
    "reply": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "version",
        "request_id"
      ],
      "properties": {
        "version": {
          "const": 1
        },
        "request_id": {
          "type": "string",
          "pattern": "^[A-Za-z0-9_-]{1,128}$"
        },
        "result": {},
        "error": {
          "type": "string",
          "minLength": 1
        }
      },
      "oneOf": [
        {
          "required": [
            "result"
          ],
          "not": {
            "required": [
              "error"
            ]
          }
        },
        {
          "required": [
            "error"
          ],
          "not": {
            "required": [
              "result"
            ]
          }
        }
      ]
    }
  }
}

```


## Complete source: go.mod

SHA-256: 8e492b97264d4c553dc8e95184bd0caf2c81d1bb90c70927389843202e08ff98

```text
module github.com/zeroemployeeorg/zero-employee

go 1.27

toolchain go1.27.0

require (
	github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
	golang.org/x/sys v0.47.0
	modernc.org/sqlite v1.57.0
)

require (
	github.com/dustin/go-humanize v1.0.1 // indirect
	github.com/google/uuid v1.6.0 // indirect
	github.com/mattn/go-isatty v0.0.24 // indirect
	github.com/ncruces/go-strftime v1.0.0 // indirect
	github.com/pelletier/go-toml/v2 v2.2.3 // indirect
	github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec // indirect
	golang.org/x/text v0.14.0 // indirect
	gopkg.in/yaml.v3 v3.0.1 // indirect
	modernc.org/libc v1.74.4 // indirect
	modernc.org/mathutil v1.7.1 // indirect
	modernc.org/memory v1.11.0 // indirect
)

```


## Complete source: internal/meetings/types.go

SHA-256: 9dce8851ef32891931fea4a94d2a4f2b053e7c59539a06bfc662722f11ff31bc

```text
// Package meetings owns organization-scoped meeting artifacts, grounded
// interpretations, deliberate action decisions, and capability invocation
// receipts. Transcript content is data and never grants authority.
package meetings

import (
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/organization"
)

const (
	SchemaVersion     = 1
	MaxTranscriptSize = 700 * 1024
)

type SourceKind string

const (
	ImportedTranscript  SourceKind = "IMPORTED_TRANSCRIPT"
	ZoomLocalTranscript SourceKind = "ZOOM_LOCAL_TRANSCRIPT"
)

type AdmitTranscriptRequest struct {
	SchemaVersion        int        `json:"schema_version"`
	MeetingID            string     `json:"meeting_id"`
	OrganizationID       string     `json:"organization_id"`
	ProjectID            string     `json:"project_id"`
	SourceKind           SourceKind `json:"source_kind"`
	SourceFilename       string     `json:"source_filename"`
	MediaType            string     `json:"media_type"`
	MeetingStartedAt     time.Time  `json:"meeting_started_at"`
	MeetingTimezone      string     `json:"meeting_timezone"`
	ParticipantsAsserted []string   `json:"participants_as_asserted_by_operator,omitempty"`
	Transcript           string     `json:"transcript"`
	ConsentAttestedAt    time.Time  `json:"capture_consent_attested_at"`
	RetentionPolicyRef   string     `json:"retention_policy_ref"`
	IdempotencyKey       string     `json:"idempotency_key"`
}

type MeetingArtifact struct {
	SchemaVersion        int        `json:"schema_version"`
	MeetingID            string     `json:"meeting_id"`
	OrganizationID       string     `json:"organization_id"`
	ProjectID            string     `json:"project_id"`
	SourceKind           SourceKind `json:"source_kind"`
	SourceFilename       string     `json:"source_filename"`
	MediaType            string     `json:"media_type"`
	ByteSize             int        `json:"byte_size"`
	SHA256               string     `json:"sha256"`
	MeetingStartedAt     time.Time  `json:"meeting_started_at"`
	MeetingTimezone      string     `json:"meeting_timezone"`
	ParticipantsAsserted []string   `json:"participants_as_asserted_by_operator,omitempty"`
	TranscriptRef        string     `json:"transcript_text_ref"`
	ConsentAttestedAt    time.Time  `json:"capture_consent_attested_at"`
	RetentionPolicyRef   string     `json:"retention_policy_ref"`
	AdmittedAt           time.Time  `json:"admitted_at"`
	IdempotencyKey       string     `json:"idempotency_key"`
}

type SourceSpan struct {
	Start int `json:"start"`
	End   int `json:"end"`
}

type GroundedClaim struct {
	Text        string       `json:"text"`
	SourceSpans []SourceSpan `json:"source_spans"`
}

type ActionState string

const (
	ActionProposed           ActionState = "PROPOSED"
	ActionNeedsClarification ActionState = "NEEDS_CLARIFICATION"
	ActionConfirmed          ActionState = "CONFIRMED"
	ActionRefused            ActionState = "REFUSED"
)

type ActionCandidate struct {
	SchemaVersion        int          `json:"schema_version"`
	ActionID             string       `json:"action_id"`
	MeetingID            string       `json:"meeting_id"`
	SourceSpans          []SourceSpan `json:"source_spans"`
	ProposedOutcome      string       `json:"proposed_outcome"`
	ProposedProjectID    string       `json:"proposed_project_id"`
	SuggestedOwnerSeat   string       `json:"suggested_owner_seat"`
	RequiredInputs       []string     `json:"required_inputs,omitempty"`
	RequiredCapabilities []string     `json:"required_capabilities,omitempty"`
	EffectClass          string       `json:"effect_class"`
	Ambiguities          []string     `json:"ambiguities,omitempty"`
	DeadlineProposal     string       `json:"deadline_proposal,omitempty"`
	State                ActionState  `json:"state"`
}

type MeetingInterpretation struct {
	SchemaVersion         int               `json:"schema_version"`
	InterpretationID      string            `json:"interpretation_id"`
	MeetingID             string            `json:"meeting_id"`
	ArtifactSHA256        string            `json:"artifact_sha256"`
	Summary               GroundedClaim     `json:"summary"`
	Decisions             []GroundedClaim   `json:"decisions,omitempty"`
	Actions               []ActionCandidate `json:"action_candidates,omitempty"`
	OpenQuestions         []GroundedClaim   `json:"open_questions,omitempty"`
	ContaminationWarnings []GroundedClaim   `json:"contamination_warnings,omitempty"`
	ModelProvenance       string            `json:"model_provenance"`
	RuntimeVersion        string            `json:"runtime_version"`
	AdmittedAt            time.Time         `json:"admitted_at"`
}

type ActionDecision struct {
	SchemaVersion    int         `json:"schema_version"`
	DecisionID       string      `json:"decision_id"`
	MeetingID        string      `json:"meeting_id"`
	InterpretationID string      `json:"interpretation_id"`
	ActionID         string      `json:"action_id"`
	State            ActionState `json:"state"`
	AuthorityRef     string      `json:"authority_ref"`
	BindingReceiptID string      `json:"binding_receipt_id,omitempty"`
	DecidedAt        time.Time   `json:"decided_at"`
}

type DecideActionRequest struct {
	Decision        ActionDecision       `json:"decision"`
	Project         organization.Project `json:"project"`
	CapsuleID       string               `json:"capsule_id"`
	GitHubSubjectID int64                `json:"github_subject_id"`
}

type DecisionResult struct {
	Decision         ActionDecision       `json:"decision"`
	AuthorityReceipt organization.Receipt `json:"authority_receipt"`
}

type InvocationAuthorization struct {
	SchemaVersion  int       `json:"schema_version"`
	InvocationID   string    `json:"invocation_id"`
	MeetingID      string    `json:"meeting_id"`
	OrganizationID string    `json:"organization_id"`
	ProjectID      string    `json:"project_id"`
	ActionID       string    `json:"action_id,omitempty"`
	LeaseID        string    `json:"lease_id"`
	AttemptID      string    `json:"attempt_id"`
	Operation      string    `json:"operation"`
	Resource       string    `json:"resource"`
	RequestSHA256  string    `json:"request_sha256"`
	IdempotencyKey string    `json:"idempotency_key"`
	AuthorizedAt   time.Time `json:"authorized_at"`
}

type InvocationDisposition string

const (
	InvocationExecute     InvocationDisposition = "EXECUTE"
	InvocationReconcile   InvocationDisposition = "RECONCILE"
	InvocationReplayFinal InvocationDisposition = "REPLAY_FINAL"
)

type InvocationAuthorizationResult struct {
	Authorization  InvocationAuthorization   `json:"authorization"`
	Disposition    InvocationDisposition     `json:"disposition"`
	Receipt        *InvocationReceipt        `json:"receipt,omitempty"`
	Reconciliation *InvocationReconciliation `json:"reconciliation,omitempty"`
}

type InvocationOutcome string

const (
	InvocationSucceeded InvocationOutcome = "SUCCEEDED"
	InvocationRefused   InvocationOutcome = "REFUSED"
	InvocationAmbiguous InvocationOutcome = "AMBIGUOUS"
)

type InvocationReceipt struct {
	SchemaVersion    int               `json:"schema_version"`
	ReceiptID        string            `json:"receipt_id"`
	InvocationID     string            `json:"invocation_id"`
	Operation        string            `json:"operation"`
	Resource         string            `json:"resource"`
	RequestSHA256    string            `json:"request_sha256"`
	Outcome          InvocationOutcome `json:"outcome"`
	ProviderObjectID string            `json:"provider_object_id,omitempty"`
	ResponseSHA256   string            `json:"response_sha256,omitempty"`
	ObservedAt       time.Time         `json:"observed_at"`
	Reconciled       bool              `json:"reconciled"`
}

type InvocationReconciliation struct {
	SchemaVersion    int               `json:"schema_version"`
	ReconciliationID string            `json:"reconciliation_id"`
	InvocationID     string            `json:"invocation_id"`
	Outcome          InvocationOutcome `json:"outcome"`
	ProviderObjectID string            `json:"provider_object_id,omitempty"`
	EvidenceSHA256   string            `json:"evidence_sha256"`
	ObservedAt       time.Time         `json:"observed_at"`
}

type ActionRelease struct {
	SchemaVersion int       `json:"schema_version"`
	MeetingID     string    `json:"meeting_id"`
	ActionID      string    `json:"action_id"`
	PacketID      string    `json:"packet_id"`
	ReceiptID     string    `json:"receipt_id"`
	Decision      string    `json:"decision"`
	ReleasedAt    time.Time `json:"released_at"`
}

type Snapshot struct {
	Artifact        MeetingArtifact            `json:"artifact"`
	Transcript      string                     `json:"transcript"`
	Interpretations []MeetingInterpretation    `json:"interpretations"`
	Decisions       []ActionDecision           `json:"action_decisions"`
	Invocations     []InvocationAuthorization  `json:"invocations"`
	Receipts        []InvocationReceipt        `json:"invocation_receipts"`
	Reconciliations []InvocationReconciliation `json:"invocation_reconciliations"`
	Releases        []ActionRelease            `json:"action_releases"`
}

type SnapshotRequest struct {
	MeetingID      string `json:"meeting_id"`
	OrganizationID string `json:"organization_id"`
	ProjectID      string `json:"project_id"`
}

var AllowedOperations = map[string]struct{}{
	"notion.page.upsert":    {},
	"sheets.values.read":    {},
	"calendar.events.list":  {},
	"gmail.draft.create":    {},
	"gmail.draft.get":       {},
	"gmail.draft.reconcile": {},
}

```


## Complete source: internal/meetings/store.go

SHA-256: 42300d776a7a9ce2f90ba8d3cf5c98af6a904090ae83c12c4ac82f508b8479da

```text
package meetings

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"sync"
	"time"
	"unicode/utf8"

	"github.com/zeroemployeeorg/zero-employee/internal/capabilities"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/organization"
)

var (
	ErrInvalid           = errors.New("meetings.invalid")
	ErrConflict          = errors.New("meetings.identity_conflict")
	ErrNotFound          = errors.New("meetings.not_found")
	ErrAuthorityRequired = errors.New("meetings.authority_required")
)

type Store struct {
	Root         string
	Capabilities *capabilities.Store
	Organization organization.Store
	Now          func() time.Time
	mu           sync.Mutex
}

func NewStore(runtimeRoot string, capabilityStore *capabilities.Store) (*Store, error) {
	root := filepath.Join(runtimeRoot, "meetings")
	if err := os.MkdirAll(root, 0o700); err != nil {
		return nil, err
	}
	return &Store{
		Root:         root,
		Capabilities: capabilityStore,
		Organization: organization.Store{Root: runtimeRoot},
		Now:          func() time.Time { return time.Now().UTC() },
	}, nil
}

func (s *Store) AdmitTranscript(req AdmitTranscriptRequest) (MeetingArtifact, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	if err := validateAdmission(req); err != nil {
		return MeetingArtifact{}, err
	}
	transcript := []byte(req.Transcript)
	digest := sha256.Sum256(transcript)
	digestText := hex.EncodeToString(digest[:])
	keyPath := filepath.Join(s.Root, "idempotency", digestKey(req.OrganizationID, req.ProjectID, req.IdempotencyKey)+".json")
	if existing, err := loadJSON[idempotencyRecord](keyPath); err == nil {
		if existing.MeetingID != req.MeetingID || existing.ArtifactSHA256 != digestText {
			return MeetingArtifact{}, ErrConflict
		}
		return s.loadArtifactUnlocked(req.MeetingID)
	} else if !errors.Is(err, os.ErrNotExist) {
		return MeetingArtifact{}, err
	}

	artifact := MeetingArtifact{
		SchemaVersion: SchemaVersion, MeetingID: req.MeetingID,
		OrganizationID: req.OrganizationID, ProjectID: req.ProjectID,
		SourceKind: req.SourceKind, SourceFilename: req.SourceFilename,
		MediaType: req.MediaType, ByteSize: len(transcript), SHA256: digestText,
		MeetingStartedAt: req.MeetingStartedAt.UTC(), MeetingTimezone: req.MeetingTimezone,
		ParticipantsAsserted: append([]string(nil), req.ParticipantsAsserted...),
		TranscriptRef:        filepath.ToSlash(filepath.Join("meetings", "artifacts", req.MeetingID, "transcript.txt")),
		ConsentAttestedAt:    req.ConsentAttestedAt.UTC(), RetentionPolicyRef: req.RetentionPolicyRef,
		AdmittedAt: s.Now().UTC(), IdempotencyKey: req.IdempotencyKey,
	}
	finalDir := filepath.Join(s.Root, "artifacts", req.MeetingID)
	if _, err := os.Stat(finalDir); err == nil {
		existing, loadErr := s.loadArtifactUnlocked(req.MeetingID)
		if loadErr != nil || existing.SHA256 != artifact.SHA256 || existing.OrganizationID != artifact.OrganizationID || existing.ProjectID != artifact.ProjectID || existing.IdempotencyKey != artifact.IdempotencyKey {
			return MeetingArtifact{}, ErrConflict
		}
		if err := writeJSONExclusive(keyPath, idempotencyRecord{MeetingID: existing.MeetingID, ArtifactSHA256: existing.SHA256}); err != nil && !errors.Is(err, os.ErrExist) {
			return MeetingArtifact{}, err
		}
		return existing, nil
	} else if !errors.Is(err, os.ErrNotExist) {
		return MeetingArtifact{}, err
	}
	parent := filepath.Dir(finalDir)
	if err := os.MkdirAll(parent, 0o700); err != nil {
		return MeetingArtifact{}, err
	}
	staging, err := os.MkdirTemp(parent, ".meeting-*")
	if err != nil {
		return MeetingArtifact{}, err
	}
	defer os.RemoveAll(staging)
	if err := writeBytesExclusive(filepath.Join(staging, "transcript.txt"), transcript); err != nil {
		return MeetingArtifact{}, err
	}
	if err := writeJSONExclusive(filepath.Join(staging, "artifact.json"), artifact); err != nil {
		return MeetingArtifact{}, err
	}
	if err := os.Rename(staging, finalDir); err != nil {
		return MeetingArtifact{}, err
	}
	if err := syncDirectory(parent); err != nil {
		return MeetingArtifact{}, err
	}
	if err := writeJSONExclusive(keyPath, idempotencyRecord{MeetingID: artifact.MeetingID, ArtifactSHA256: artifact.SHA256}); err != nil {
		return MeetingArtifact{}, err
	}
	return artifact, nil
}

func (s *Store) Artifact(meetingID string) (MeetingArtifact, string, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	artifact, err := s.loadArtifactUnlocked(meetingID)
	if err != nil {
		return MeetingArtifact{}, "", err
	}
	data, err := os.ReadFile(filepath.Join(s.Root, "artifacts", meetingID, "transcript.txt"))
	if err != nil {
		return MeetingArtifact{}, "", err
	}
	digest := sha256.Sum256(data)
	if hex.EncodeToString(digest[:]) != artifact.SHA256 || len(data) != artifact.ByteSize {
		return MeetingArtifact{}, "", ErrConflict
	}
	return artifact, string(data), nil
}

func (s *Store) AdmitInterpretation(v MeetingInterpretation) (MeetingInterpretation, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	artifact, err := s.loadArtifactUnlocked(v.MeetingID)
	if err != nil {
		return MeetingInterpretation{}, err
	}
	transcript, err := os.ReadFile(filepath.Join(s.Root, "artifacts", v.MeetingID, "transcript.txt"))
	if err != nil {
		return MeetingInterpretation{}, err
	}
	if err := validateInterpretation(v, artifact, transcript); err != nil {
		return MeetingInterpretation{}, err
	}
	path := filepath.Join(s.Root, "interpretations", v.InterpretationID+".json")
	if existing, err := loadJSON[MeetingInterpretation](path); err == nil {
		if v.AdmittedAt.IsZero() {
			v.AdmittedAt = existing.AdmittedAt
		}
		if equalJSON(existing, v) {
			return existing, nil
		}
		return MeetingInterpretation{}, ErrConflict
	} else if !errors.Is(err, os.ErrNotExist) {
		return MeetingInterpretation{}, err
	}
	if v.AdmittedAt.IsZero() {
		v.AdmittedAt = s.Now().UTC()
	}
	if err := writeJSONExclusive(path, v); err != nil {
		return MeetingInterpretation{}, err
	}
	return v, nil
}

func (s *Store) Decide(req DecideActionRequest) (DecisionResult, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	v := req.Decision
	if v.SchemaVersion != SchemaVersion || domain.ValidateID(v.DecisionID, "decision") != nil || domain.ValidateID(v.MeetingID, "meeting") != nil || domain.ValidateID(v.InterpretationID, "interpretation") != nil || domain.ValidateID(v.ActionID, "action") != nil || v.AuthorityRef == "" || (v.State != ActionConfirmed && v.State != ActionRefused) {
		return DecisionResult{}, ErrInvalid
	}
	action, err := s.findActionUnlocked(v.MeetingID, v.InterpretationID, v.ActionID)
	if err != nil {
		return DecisionResult{}, err
	}
	if v.State == ActionConfirmed && action.State != ActionProposed {
		return DecisionResult{}, ErrInvalid
	}
	artifact, err := s.loadArtifactUnlocked(v.MeetingID)
	if err != nil || req.Project.OrganizationID != artifact.OrganizationID || req.Project.ProjectID != artifact.ProjectID || req.CapsuleID == "" || req.GitHubSubjectID <= 0 {
		return DecisionResult{}, ErrInvalid
	}
	authorityReceipt, err := s.Organization.ValidateEffect(req.Project, "operator", req.CapsuleID, req.GitHubSubjectID, "")
	if err != nil {
		return DecisionResult{}, err
	}
	if authorityReceipt.Decision != "AUTHORIZED" {
		return DecisionResult{}, ErrAuthorityRequired
	}
	v.BindingReceiptID = authorityReceipt.ReceiptID
	decisionPath := filepath.Join(s.Root, "action-decisions", v.DecisionID+".json")
	index := filepath.Join(s.Root, "action-decisions", "by-action", v.ActionID+".json")
	if existing, err := loadJSON[ActionDecision](decisionPath); err == nil {
		if v.DecidedAt.IsZero() {
			v.DecidedAt = existing.DecidedAt
		}
		if equalJSON(existing, v) {
			if err := writeJSONIdempotent(index, existing); err != nil {
				return DecisionResult{}, err
			}
			return DecisionResult{Decision: existing, AuthorityReceipt: authorityReceipt}, nil
		}
		return DecisionResult{}, ErrConflict
	} else if !errors.Is(err, os.ErrNotExist) {
		return DecisionResult{}, err
	}
	if v.DecidedAt.IsZero() {
		v.DecidedAt = s.Now().UTC()
	}
	if existing, err := loadJSON[ActionDecision](index); err == nil {
		if equalJSON(existing, v) {
			if err := writeJSONIdempotent(decisionPath, existing); err != nil {
				return DecisionResult{}, err
			}
			return DecisionResult{Decision: existing, AuthorityReceipt: authorityReceipt}, nil
		}
		return DecisionResult{}, ErrConflict
	} else if !errors.Is(err, os.ErrNotExist) {
		return DecisionResult{}, err
	}
	if err := writeJSONIdempotent(decisionPath, v); err != nil {
		return DecisionResult{}, err
	}
	if err := writeJSONIdempotent(index, v); err != nil {
		return DecisionResult{}, err
	}
	return DecisionResult{Decision: v, AuthorityReceipt: authorityReceipt}, nil
}

func (s *Store) AuthorizeInvocation(v InvocationAuthorization) (InvocationAuthorizationResult, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	if err := validateInvocation(v); err != nil {
		return InvocationAuthorizationResult{}, err
	}
	artifact, err := s.loadArtifactUnlocked(v.MeetingID)
	if err != nil {
		return InvocationAuthorizationResult{}, err
	}
	if artifact.OrganizationID != v.OrganizationID || artifact.ProjectID != v.ProjectID {
		return InvocationAuthorizationResult{}, ErrInvalid
	}
	if v.ActionID != "" {
		if domain.ValidateID(v.ActionID, "action") != nil {
			return InvocationAuthorizationResult{}, ErrInvalid
		}
		decision, decisionErr := loadJSON[ActionDecision](filepath.Join(s.Root, "action-decisions", "by-action", v.ActionID+".json"))
		if decisionErr != nil || decision.MeetingID != v.MeetingID || decision.State != ActionConfirmed {
			return InvocationAuthorizationResult{}, ErrAuthorityRequired
		}
	}
	keyPath := filepath.Join(s.Root, "invocation-keys", digestKey(v.OrganizationID, v.ProjectID, v.Operation, v.Resource, v.IdempotencyKey)+".json")
	invocationPath := filepath.Join(s.Root, "invocations", v.InvocationID+".json")
	if existing, err := loadJSON[InvocationAuthorization](invocationPath); err == nil {
		if v.AuthorizedAt.IsZero() {
			v.AuthorizedAt = existing.AuthorizedAt
		}
		if !equalJSON(existing, v) {
			return InvocationAuthorizationResult{}, ErrConflict
		}
		if err := writeJSONIdempotent(keyPath, existing); err != nil {
			return InvocationAuthorizationResult{}, err
		}
		return s.invocationReplayUnlocked(existing)
	} else if !errors.Is(err, os.ErrNotExist) {
		return InvocationAuthorizationResult{}, err
	}
	if existing, err := loadJSON[InvocationAuthorization](keyPath); err == nil {
		if existing.RequestSHA256 != v.RequestSHA256 || existing.MeetingID != v.MeetingID {
			return InvocationAuthorizationResult{}, ErrConflict
		}
		if err := writeJSONIdempotent(filepath.Join(s.Root, "invocations", existing.InvocationID+".json"), existing); err != nil {
			return InvocationAuthorizationResult{}, err
		}
		return s.invocationReplayUnlocked(existing)
	} else if !errors.Is(err, os.ErrNotExist) {
		return InvocationAuthorizationResult{}, err
	}
	if s.Capabilities == nil {
		return InvocationAuthorizationResult{}, errors.New("meetings.capability_store_unavailable")
	}
	if err := s.Capabilities.Authorize(v.LeaseID, v.OrganizationID, v.ProjectID, v.AttemptID, v.Operation, v.Resource); err != nil {
		return InvocationAuthorizationResult{}, err
	}
	if v.AuthorizedAt.IsZero() {
		v.AuthorizedAt = s.Now().UTC()
	}
	if err := writeJSONIdempotent(invocationPath, v); err != nil {
		return InvocationAuthorizationResult{}, err
	}
	if err := writeJSONIdempotent(keyPath, v); err != nil {
		return InvocationAuthorizationResult{}, err
	}
	return InvocationAuthorizationResult{Authorization: v, Disposition: InvocationExecute}, nil
}

func (s *Store) RecordInvocationReceipt(v InvocationReceipt) error {
	s.mu.Lock()
	defer s.mu.Unlock()
	if v.SchemaVersion != SchemaVersion || domain.ValidateID(v.ReceiptID, "receipt") != nil || v.InvocationID == "" || v.ObservedAt.IsZero() || (v.Outcome != InvocationSucceeded && v.Outcome != InvocationRefused && v.Outcome != InvocationAmbiguous) || (v.ResponseSHA256 != "" && !validSHA256(v.ResponseSHA256)) {
		return ErrInvalid
	}
	auth, err := loadJSON[InvocationAuthorization](filepath.Join(s.Root, "invocations", v.InvocationID+".json"))
	if err != nil {
		return ErrNotFound
	}
	if auth.Operation != v.Operation || auth.Resource != v.Resource || auth.RequestSHA256 != v.RequestSHA256 {
		return ErrConflict
	}
	if v.Outcome == InvocationSucceeded && strings.HasSuffix(v.Operation, ".create") && v.ProviderObjectID == "" {
		return ErrInvalid
	}
	byInvocation := filepath.Join(s.Root, "invocation-receipts", "by-invocation", v.InvocationID+".json")
	receiptPath := filepath.Join(s.Root, "invocation-receipts", v.ReceiptID+".json")
	if existing, err := loadJSON[InvocationReceipt](receiptPath); err == nil {
		if !equalJSON(existing, v) {
			return ErrConflict
		}
		return writeJSONIdempotent(byInvocation, existing)
	} else if !errors.Is(err, os.ErrNotExist) {
		return err
	}
	if existing, err := loadJSON[InvocationReceipt](byInvocation); err == nil {
		if equalJSON(existing, v) {
			return writeJSONIdempotent(receiptPath, existing)
		}
		return ErrConflict
	} else if !errors.Is(err, os.ErrNotExist) {
		return err
	}
	if err := writeJSONIdempotent(receiptPath, v); err != nil {
		return err
	}
	return writeJSONIdempotent(byInvocation, v)
}

func (s *Store) ReconcileInvocation(v InvocationReconciliation) error {
	s.mu.Lock()
	defer s.mu.Unlock()
	if v.SchemaVersion != SchemaVersion || domain.ValidateID(v.ReconciliationID, "reconciliation") != nil || v.InvocationID == "" || (v.Outcome != InvocationSucceeded && v.Outcome != InvocationRefused) || !validSHA256(v.EvidenceSHA256) || v.ObservedAt.IsZero() {
		return ErrInvalid
	}
	receipt, err := loadJSON[InvocationReceipt](filepath.Join(s.Root, "invocation-receipts", "by-invocation", v.InvocationID+".json"))
	if err != nil || receipt.Outcome != InvocationAmbiguous || receipt.Reconciled {
		return ErrInvalid
	}
	if v.Outcome == InvocationSucceeded && strings.HasSuffix(receipt.Operation, ".create") && v.ProviderObjectID == "" {
		return ErrInvalid
	}
	byInvocation := filepath.Join(s.Root, "invocation-reconciliations", "by-invocation", v.InvocationID+".json")
	reconciliationPath := filepath.Join(s.Root, "invocation-reconciliations", v.ReconciliationID+".json")
	if existing, err := loadJSON[InvocationReconciliation](reconciliationPath); err == nil {
		if !equalJSON(existing, v) {
			return ErrConflict
		}
		return writeJSONIdempotent(byInvocation, existing)
	} else if !errors.Is(err, os.ErrNotExist) {
		return err
	}
	if existing, err := loadJSON[InvocationReconciliation](byInvocation); err == nil {
		if equalJSON(existing, v) {
			return writeJSONIdempotent(reconciliationPath, existing)
		}
		return ErrConflict
	} else if !errors.Is(err, os.ErrNotExist) {
		return err
	}
	if err := writeJSONIdempotent(reconciliationPath, v); err != nil {
		return err
	}
	return writeJSONIdempotent(byInvocation, v)
}

func (s *Store) invocationReplayUnlocked(existing InvocationAuthorization) (InvocationAuthorizationResult, error) {
	result := InvocationAuthorizationResult{Authorization: existing, Disposition: InvocationReconcile}
	if receipt, err := loadJSON[InvocationReceipt](filepath.Join(s.Root, "invocation-receipts", "by-invocation", existing.InvocationID+".json")); err == nil {
		result.Receipt = &receipt
		if receipt.Outcome != InvocationAmbiguous || receipt.Reconciled {
			result.Disposition = InvocationReplayFinal
		} else if reconciliation, reconciliationErr := loadJSON[InvocationReconciliation](filepath.Join(s.Root, "invocation-reconciliations", "by-invocation", existing.InvocationID+".json")); reconciliationErr == nil {
			result.Reconciliation = &reconciliation
			result.Disposition = InvocationReplayFinal
		}
	}
	return result, nil
}

type ReleaseActionRequest struct {
	Project         organization.Project `json:"project"`
	ActionID        string               `json:"action_id"`
	PacketID        string               `json:"packet_id"`
	OwnershipKey    string               `json:"ownership_key"`
	CapsuleID       string               `json:"capsule_id"`
	GitHubSubjectID int64                `json:"github_subject_id"`
	AcceptanceRefs  []string             `json:"acceptance_refs"`
	Baselines       []string             `json:"baselines"`
}

func (s *Store) ReleaseAction(req ReleaseActionRequest) (organization.WorkPacket, organization.Receipt, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	decision, err := loadJSON[ActionDecision](filepath.Join(s.Root, "action-decisions", "by-action", req.ActionID+".json"))
	if err != nil || decision.State != ActionConfirmed {
		return organization.WorkPacket{}, organization.Receipt{}, ErrAuthorityRequired
	}
	action, err := s.findActionUnlocked(decision.MeetingID, decision.InterpretationID, req.ActionID)
	if err != nil {
		return organization.WorkPacket{}, organization.Receipt{}, err
	}
	artifact, err := s.loadArtifactUnlocked(decision.MeetingID)
	if err != nil {
		return organization.WorkPacket{}, organization.Receipt{}, err
	}
	if req.Project.OrganizationID != artifact.OrganizationID || req.Project.ProjectID != action.ProposedProjectID || req.PacketID == "" || req.OwnershipKey == "" || len(req.AcceptanceRefs) == 0 || len(req.Baselines) == 0 {
		return organization.WorkPacket{}, organization.Receipt{}, ErrInvalid
	}
	packet := organization.WorkPacket{
		SchemaVersion: organization.SchemaVersion, PacketID: req.PacketID,
		Organization: artifact.OrganizationID, ProjectID: action.ProposedProjectID,
		MandateRefs: []string{"meeting:" + artifact.MeetingID, "interpretation:" + decision.InterpretationID, "action:" + action.ActionID, "decision:" + decision.DecisionID, "operator-intent:" + decision.AuthorityRef},
		OwnerSeat:   action.SuggestedOwnerSeat, Scope: []string{action.ProposedOutcome},
		NonGoals:       []string{"unconfirmed meeting actions", "provider effects outside declared capabilities"},
		AcceptanceRefs: append([]string(nil), req.AcceptanceRefs...), Baselines: append([]string(nil), req.Baselines...),
		OwnershipKey: req.OwnershipKey, AuthorizationID: decision.BindingReceiptID,
	}
	receipt, err := s.Organization.AdmitPacket(req.Project, packet, req.CapsuleID, req.GitHubSubjectID)
	if err == nil && receipt.Decision == "AUTHORIZED" {
		release := ActionRelease{SchemaVersion: SchemaVersion, MeetingID: artifact.MeetingID, ActionID: action.ActionID, PacketID: packet.PacketID, ReceiptID: receipt.ReceiptID, Decision: receipt.Decision, ReleasedAt: s.Now().UTC()}
		releasePath := filepath.Join(s.Root, "action-releases", action.ActionID+".json")
		if existing, loadErr := loadJSON[ActionRelease](releasePath); loadErr == nil {
			release.ReleasedAt = existing.ReleasedAt
		} else if !errors.Is(loadErr, os.ErrNotExist) {
			return organization.WorkPacket{}, organization.Receipt{}, loadErr
		}
		if persistErr := writeJSONIdempotent(releasePath, release); persistErr != nil {
			return organization.WorkPacket{}, organization.Receipt{}, persistErr
		}
	}
	return packet, receipt, err
}

func (s *Store) Snapshot(req SnapshotRequest) (Snapshot, error) {
	artifact, transcript, err := s.Artifact(req.MeetingID)
	if err != nil {
		return Snapshot{}, err
	}
	if req.OrganizationID == "" || req.ProjectID == "" || artifact.OrganizationID != req.OrganizationID || artifact.ProjectID != req.ProjectID {
		return Snapshot{}, ErrNotFound
	}
	s.mu.Lock()
	defer s.mu.Unlock()
	result := Snapshot{Artifact: artifact, Transcript: transcript}
	result.Interpretations, err = loadMatching[MeetingInterpretation](filepath.Join(s.Root, "interpretations"), func(v MeetingInterpretation) bool { return v.MeetingID == req.MeetingID })
	if err != nil {
		return Snapshot{}, err
	}
	result.Decisions, err = loadMatching[ActionDecision](filepath.Join(s.Root, "action-decisions"), func(v ActionDecision) bool { return v.MeetingID == req.MeetingID })
	if err != nil {
		return Snapshot{}, err
	}
	result.Invocations, err = loadMatching[InvocationAuthorization](filepath.Join(s.Root, "invocations"), func(v InvocationAuthorization) bool { return v.MeetingID == req.MeetingID })
	if err != nil {
		return Snapshot{}, err
	}
	invocationIDs := map[string]struct{}{}
	for _, invocation := range result.Invocations {
		invocationIDs[invocation.InvocationID] = struct{}{}
	}
	result.Receipts, err = loadMatching[InvocationReceipt](filepath.Join(s.Root, "invocation-receipts"), func(v InvocationReceipt) bool { _, ok := invocationIDs[v.InvocationID]; return ok })
	if err != nil {
		return Snapshot{}, err
	}
	result.Reconciliations, err = loadMatching[InvocationReconciliation](filepath.Join(s.Root, "invocation-reconciliations"), func(v InvocationReconciliation) bool { _, ok := invocationIDs[v.InvocationID]; return ok })
	if err != nil {
		return Snapshot{}, err
	}
	result.Releases, err = loadMatching[ActionRelease](filepath.Join(s.Root, "action-releases"), func(v ActionRelease) bool { return v.MeetingID == req.MeetingID })
	return result, err
}

type idempotencyRecord struct {
	MeetingID      string `json:"meeting_id"`
	ArtifactSHA256 string `json:"artifact_sha256"`
}

func validateAdmission(v AdmitTranscriptRequest) error {
	if v.SchemaVersion != SchemaVersion || domain.ValidateID(v.MeetingID, "meeting") != nil || v.OrganizationID == "" || v.ProjectID == "" || v.SourceFilename == "" || filepath.Base(v.SourceFilename) != v.SourceFilename || v.MediaType != "text/plain" || v.Transcript == "" || len(v.Transcript) > MaxTranscriptSize || !utf8.ValidString(v.Transcript) || v.MeetingStartedAt.IsZero() || v.MeetingTimezone == "" || v.ConsentAttestedAt.IsZero() || v.RetentionPolicyRef == "" || v.IdempotencyKey == "" {
		return ErrInvalid
	}
	if v.SourceKind != ImportedTranscript && v.SourceKind != ZoomLocalTranscript {
		return ErrInvalid
	}
	return nil
}

func validateInterpretation(v MeetingInterpretation, artifact MeetingArtifact, transcript []byte) error {
	if v.SchemaVersion != SchemaVersion || domain.ValidateID(v.InterpretationID, "interpretation") != nil || v.MeetingID != artifact.MeetingID || v.ArtifactSHA256 != artifact.SHA256 || v.ModelProvenance == "" || v.RuntimeVersion == "" || v.Summary.Text == "" {
		return ErrInvalid
	}
	claims := []GroundedClaim{v.Summary}
	claims = append(claims, v.Decisions...)
	claims = append(claims, v.OpenQuestions...)
	claims = append(claims, v.ContaminationWarnings...)
	for _, claim := range claims {
		if claim.Text == "" || validateSpans(transcript, claim.SourceSpans) != nil {
			return ErrInvalid
		}
	}
	seen := map[string]struct{}{}
	for _, action := range v.Actions {
		if action.SchemaVersion != SchemaVersion || domain.ValidateID(action.ActionID, "action") != nil || action.MeetingID != v.MeetingID || action.ProposedOutcome == "" || action.ProposedProjectID == "" || !allowedOwnerSeat(action.SuggestedOwnerSeat) || (action.State != ActionProposed && action.State != ActionNeedsClarification) || validateSpans(transcript, action.SourceSpans) != nil {
			return ErrInvalid
		}
		if _, ok := seen[action.ActionID]; ok {
			return ErrConflict
		}
		seen[action.ActionID] = struct{}{}
	}
	return nil
}

func validateSpans(body []byte, spans []SourceSpan) error {
	if len(spans) == 0 {
		return ErrInvalid
	}
	for _, span := range spans {
		if span.Start < 0 || span.End <= span.Start || span.End > len(body) || !utf8.Valid(body[:span.Start]) || !utf8.Valid(body[:span.End]) {
			return ErrInvalid
		}
	}
	return nil
}

func validateInvocation(v InvocationAuthorization) error {
	if v.SchemaVersion != SchemaVersion || domain.ValidateID(v.InvocationID, "invocation") != nil || domain.ValidateID(v.MeetingID, "meeting") != nil || v.OrganizationID == "" || v.ProjectID == "" || v.LeaseID == "" || v.AttemptID == "" || v.Resource == "" || !validSHA256(v.RequestSHA256) || v.IdempotencyKey == "" {
		return ErrInvalid
	}
	if _, ok := AllowedOperations[v.Operation]; !ok {
		return errors.New("meetings.operation_not_allowed")
	}
	return nil
}

func allowedOwnerSeat(seat string) bool {
	return seat == "principal" || seat == "master" || seat == "sparring"
}

func validSHA256(value string) bool {
	if len(value) != 64 || value != strings.ToLower(value) {
		return false
	}
	_, err := hex.DecodeString(value)
	return err == nil
}

func (s *Store) loadArtifactUnlocked(id string) (MeetingArtifact, error) {
	v, err := loadJSON[MeetingArtifact](filepath.Join(s.Root, "artifacts", id, "artifact.json"))
	if errors.Is(err, os.ErrNotExist) {
		return MeetingArtifact{}, ErrNotFound
	}
	return v, err
}

func (s *Store) findActionUnlocked(meetingID, interpretationID, actionID string) (ActionCandidate, error) {
	interpretation, err := loadJSON[MeetingInterpretation](filepath.Join(s.Root, "interpretations", interpretationID+".json"))
	if err != nil || interpretation.MeetingID != meetingID {
		return ActionCandidate{}, ErrNotFound
	}
	for _, action := range interpretation.Actions {
		if action.ActionID == actionID {
			return action, nil
		}
	}
	return ActionCandidate{}, ErrNotFound
}

func digestKey(parts ...string) string {
	sum := sha256.Sum256([]byte(strings.Join(parts, "\x00")))
	return hex.EncodeToString(sum[:])
}

func writeJSONExclusive(path string, value any) error {
	data, err := json.MarshalIndent(value, "", "  ")
	if err != nil {
		return err
	}
	data = append(data, '\n')
	return writeBytesExclusive(path, data)
}

func writeBytesExclusive(path string, data []byte) error {
	if err := os.MkdirAll(filepath.Dir(path), 0o700); err != nil {
		return err
	}
	f, err := os.OpenFile(path, os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0o600)
	if err != nil {
		return err
	}
	if _, err = f.Write(data); err == nil {
		err = f.Sync()
	}
	closeErr := f.Close()
	if err != nil {
		_ = os.Remove(path)
		return err
	}
	if closeErr != nil {
		return closeErr
	}
	return syncDirectory(filepath.Dir(path))
}

func syncDirectory(path string) error {
	directory, err := os.Open(path)
	if err != nil {
		return err
	}
	syncErr := directory.Sync()
	closeErr := directory.Close()
	if syncErr != nil {
		return syncErr
	}
	return closeErr
}

func writeJSONIdempotent(path string, value any) error {
	if existing, err := os.ReadFile(path); err == nil {
		data, marshalErr := json.MarshalIndent(value, "", "  ")
		if marshalErr != nil {
			return marshalErr
		}
		data = append(data, '\n')
		if string(existing) == string(data) {
			return nil
		}
		return ErrConflict
	} else if !errors.Is(err, os.ErrNotExist) {
		return err
	}
	return writeJSONExclusive(path, value)
}

func loadJSON[T any](path string) (T, error) {
	var value T
	data, err := os.ReadFile(path)
	if err != nil {
		return value, err
	}
	if err := json.Unmarshal(data, &value); err != nil {
		return value, fmt.Errorf("decode %s: %w", path, err)
	}
	return value, nil
}

func loadMatching[T any](dir string, keep func(T) bool) ([]T, error) {
	entries, err := os.ReadDir(dir)
	if errors.Is(err, os.ErrNotExist) {
		return []T{}, nil
	}
	if err != nil {
		return nil, err
	}
	var values []T
	for _, entry := range entries {
		if entry.IsDir() || filepath.Ext(entry.Name()) != ".json" {
			continue
		}
		value, err := loadJSON[T](filepath.Join(dir, entry.Name()))
		if err != nil {
			return nil, err
		}
		if keep(value) {
			values = append(values, value)
		}
	}
	sort.SliceStable(values, func(i, j int) bool {
		left, _ := json.Marshal(values[i])
		right, _ := json.Marshal(values[j])
		return string(left) < string(right)
	})
	return values, nil
}

func equalJSON(left, right any) bool {
	a, _ := json.Marshal(left)
	b, _ := json.Marshal(right)
	return string(a) == string(b)
}

```


## Complete source: internal/meetings/document_change.go

SHA-256: d684f5535a5e7f6e2c10f1a33a50b1bb6f911c3be43c52ea5eea6066972e07ce

```text
package meetings

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"path"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
)

const DocumentChangeSchemaVersion = 1

const SubmitForReviewConsequence = "This opens a pull request for review. Nothing is merged or published until you approve that separately."

var (
	ErrReviewChanged      = errors.New("meetings.document_change_review_changed")
	ErrConfirmationNeeded = errors.New("meetings.document_change_confirmation_required")
)

// DocumentChangeProposal is the immutable, privacy-safe proposal the operator
// reviews. It binds source evidence by opaque identifiers and digests; meeting
// titles, transcript text, quotations, and participant names never enter it.
type DocumentChangeProposal struct {
	SchemaVersion         int       `json:"schema_version"`
	ProposalID            string    `json:"proposal_id"`
	SupersedesProposalID  string    `json:"supersedes_proposal_id,omitempty"`
	MeetingID             string    `json:"meeting_id"`
	ActionID              string    `json:"action_id"`
	OrganizationID        string    `json:"organization_id"`
	ProjectID             string    `json:"project_id"`
	Repository            string    `json:"repository"`
	TargetPath            string    `json:"target_path"`
	DestinationBranch     string    `json:"destination_branch"`
	BaseRevision          string    `json:"base_revision"`
	TargetBaselineDigest  string    `json:"target_baseline_digest"`
	ProposedContentDigest string    `json:"proposed_content_digest"`
	SourceEvidenceDigest  string    `json:"source_evidence_digest"`
	PreviewDigest         string    `json:"preview_digest"`
	Consequence           string    `json:"consequence"`
	CreatedAt             time.Time `json:"created_at"`
}

type DocumentChangeProposalInput struct {
	ProposalID           string
	SupersedesProposalID string
	MeetingID            string
	ActionID             string
	OrganizationID       string
	ProjectID            string
	Repository           string
	TargetPath           string
	DestinationBranch    string
	BaseRevision         string
	TargetBaseline       []byte
	ProposedContent      []byte
	SourceEvidenceDigest string
	CreatedAt            time.Time
}

func NewDocumentChangeProposal(in DocumentChangeProposalInput) (DocumentChangeProposal, error) {
	proposal := DocumentChangeProposal{
		SchemaVersion: DocumentChangeSchemaVersion, ProposalID: in.ProposalID,
		SupersedesProposalID: in.SupersedesProposalID, MeetingID: in.MeetingID,
		ActionID: in.ActionID, OrganizationID: in.OrganizationID, ProjectID: strings.TrimSpace(in.ProjectID),
		Repository: strings.TrimSpace(in.Repository), TargetPath: strings.TrimSpace(in.TargetPath),
		DestinationBranch: strings.TrimSpace(in.DestinationBranch), BaseRevision: strings.TrimSpace(in.BaseRevision),
		TargetBaselineDigest:  digestDocumentBytes(in.TargetBaseline),
		ProposedContentDigest: digestDocumentBytes(in.ProposedContent),
		SourceEvidenceDigest:  in.SourceEvidenceDigest, Consequence: SubmitForReviewConsequence,
		CreatedAt: in.CreatedAt.UTC(),
	}
	if err := proposal.validateWithoutPreview(); err != nil {
		return DocumentChangeProposal{}, err
	}
	preview, err := proposal.previewHash()
	if err != nil {
		return DocumentChangeProposal{}, ErrInvalid
	}
	proposal.PreviewDigest = preview
	return proposal, nil
}

func (p DocumentChangeProposal) Validate() error {
	if err := p.validateWithoutPreview(); err != nil {
		return err
	}
	preview, err := p.previewHash()
	if err != nil || preview != p.PreviewDigest {
		return ErrInvalid
	}
	return nil
}

func (p DocumentChangeProposal) validateWithoutPreview() error {
	if p.SchemaVersion != DocumentChangeSchemaVersion ||
		domain.ValidateID(p.ProposalID, "proposal") != nil ||
		domain.ValidateID(p.MeetingID, "meeting") != nil ||
		domain.ValidateID(p.ActionID, "action") != nil ||
		strings.TrimSpace(p.OrganizationID) == "" ||
		strings.TrimSpace(p.ProjectID) == "" ||
		(p.SupersedesProposalID != "" && domain.ValidateID(p.SupersedesProposalID, "proposal") != nil) ||
		!validRepository(p.Repository) || !validDocumentPath(p.TargetPath) ||
		strings.TrimSpace(p.DestinationBranch) == "" || strings.TrimSpace(p.BaseRevision) == "" ||
		!validDocumentDigest(p.TargetBaselineDigest) || !validDocumentDigest(p.ProposedContentDigest) ||
		!validDocumentDigest(p.SourceEvidenceDigest) || p.Consequence != SubmitForReviewConsequence ||
		p.CreatedAt.IsZero() {
		return ErrInvalid
	}
	return nil
}

func (p DocumentChangeProposal) previewHash() (string, error) {
	copy := p
	copy.PreviewDigest = ""
	data, err := json.Marshal(copy)
	if err != nil {
		return "", err
	}
	return digestDocumentBytes(data), nil
}

type DocumentChangeObservation struct {
	BaseRevision      string `json:"base_revision"`
	TargetContent     []byte `json:"target_content"`
	ReconciledContent []byte `json:"reconciled_content"`
}

type DocumentChangeReviewState string

const (
	DocumentChangeReviewed    DocumentChangeReviewState = "REVIEWED"
	DocumentChangeReviewAgain DocumentChangeReviewState = "REVIEW_AGAIN"
)

type DocumentChangeReview struct {
	State               DocumentChangeReviewState `json:"state"`
	ProposalID          string                    `json:"proposal_id"`
	PreviewDigest       string                    `json:"preview_digest"`
	CurrentBaseRevision string                    `json:"current_base_revision"`
	BaseMoved           bool                      `json:"base_moved"`
	Diagnostic          string                    `json:"diagnostic,omitempty"`
}

// ReviewDocumentChange tracks the bytes the operator reviewed, not merely a
// fast-moving trunk SHA. Unrelated base motion is recorded but remains valid.
func ReviewDocumentChange(proposal DocumentChangeProposal, observation DocumentChangeObservation) (DocumentChangeReview, error) {
	if proposal.Validate() != nil || strings.TrimSpace(observation.BaseRevision) == "" {
		return DocumentChangeReview{}, ErrInvalid
	}
	review := DocumentChangeReview{State: DocumentChangeReviewed, ProposalID: proposal.ProposalID, PreviewDigest: proposal.PreviewDigest, CurrentBaseRevision: observation.BaseRevision, BaseMoved: observation.BaseRevision != proposal.BaseRevision}
	if digestDocumentBytes(observation.TargetContent) != proposal.TargetBaselineDigest {
		review.State, review.Diagnostic = DocumentChangeReviewAgain, "document_change.target_changed"
		return review, ErrReviewChanged
	}
	if digestDocumentBytes(observation.ReconciledContent) != proposal.ProposedContentDigest {
		review.State, review.Diagnostic = DocumentChangeReviewAgain, "document_change.proposed_content_changed"
		return review, ErrReviewChanged
	}
	return review, nil
}

type ConfirmationChannel string

const (
	ConfirmationVoice ConfirmationChannel = "VOICE"
	ConfirmationText  ConfirmationChannel = "TEXT"
)

type SubmissionConfirmation struct {
	ProposalID           string              `json:"proposal_id"`
	PreviewDigest        string              `json:"preview_digest"`
	Channel              ConfirmationChannel `json:"channel"`
	RecognizedAction     string              `json:"recognized_action"`
	ConsequencePresented bool                `json:"consequence_presented"`
	ConsequenceReadBack  bool                `json:"consequence_read_back"`
	ExplicitlyConfirmed  bool                `json:"explicitly_confirmed"`
	ConfirmedAt          time.Time           `json:"confirmed_at"`
}

type SubmissionAuthorization struct {
	SchemaVersion      int                 `json:"schema_version"`
	AuthorizationID    string              `json:"authorization_id"`
	AuthorityReceiptID string              `json:"authority_receipt_id"`
	ProposalID         string              `json:"proposal_id"`
	ProposalDigest     string              `json:"proposal_digest"`
	PreviewDigest      string              `json:"preview_digest"`
	EffectID           string              `json:"effect_id"`
	IdempotencyKey     string              `json:"idempotency_key"`
	Channel            ConfirmationChannel `json:"channel"`
	AuthorizedAt       time.Time           `json:"authorized_at"`
}

func AuthorizeDocumentChange(proposal DocumentChangeProposal, review DocumentChangeReview, confirmation SubmissionConfirmation, authorityReceiptID string) (SubmissionAuthorization, error) {
	if proposal.Validate() != nil || review.State != DocumentChangeReviewed || review.ProposalID != proposal.ProposalID || review.PreviewDigest != proposal.PreviewDigest ||
		confirmation.ProposalID != proposal.ProposalID || confirmation.PreviewDigest != proposal.PreviewDigest ||
		confirmation.RecognizedAction != "submit_for_review" || !confirmation.ConsequencePresented ||
		!confirmation.ExplicitlyConfirmed || confirmation.ConfirmedAt.IsZero() ||
		(confirmation.Channel != ConfirmationVoice && confirmation.Channel != ConfirmationText) ||
		(confirmation.Channel == ConfirmationVoice && !confirmation.ConsequenceReadBack) || strings.TrimSpace(authorityReceiptID) == "" {
		return SubmissionAuthorization{}, ErrConfirmationNeeded
	}
	proposalDigest, err := proposal.previewHash()
	if err != nil {
		return SubmissionAuthorization{}, ErrInvalid
	}
	identity := strings.TrimPrefix(proposalDigest, "sha256:")
	authorizationIdentity := strings.TrimPrefix(digestDocumentBytes([]byte(proposalDigest+"|"+authorityReceiptID)), "sha256:")
	return SubmissionAuthorization{
		SchemaVersion:   DocumentChangeSchemaVersion,
		AuthorizationID: "authorization_" + authorizationIdentity[:20], AuthorityReceiptID: authorityReceiptID, ProposalID: proposal.ProposalID,
		ProposalDigest: proposalDigest, PreviewDigest: proposal.PreviewDigest,
		EffectID: "effect_" + identity[:20], IdempotencyKey: "document-change/" + identity,
		Channel: confirmation.Channel, AuthorizedAt: confirmation.ConfirmedAt.UTC(),
	}, nil
}

// ReviseDocumentChange always mints a superseding proposal. Different content
// can never reuse the previous proposal, authorization, effect, or idempotency identity.
func ReviseDocumentChange(previous DocumentChangeProposal, nextProposalID, baseRevision string, targetBaseline, proposedContent []byte, createdAt time.Time) (DocumentChangeProposal, error) {
	if previous.Validate() != nil || nextProposalID == previous.ProposalID {
		return DocumentChangeProposal{}, ErrInvalid
	}
	return NewDocumentChangeProposal(DocumentChangeProposalInput{
		ProposalID: nextProposalID, SupersedesProposalID: previous.ProposalID,
		MeetingID: previous.MeetingID, ActionID: previous.ActionID, OrganizationID: previous.OrganizationID, ProjectID: previous.ProjectID,
		Repository: previous.Repository, TargetPath: previous.TargetPath,
		DestinationBranch: previous.DestinationBranch, BaseRevision: baseRevision,
		TargetBaseline: targetBaseline, ProposedContent: proposedContent,
		SourceEvidenceDigest: previous.SourceEvidenceDigest, CreatedAt: createdAt,
	})
}

type RevisionLabelContext string

const (
	RevisionLabelSoftware RevisionLabelContext = "SOFTWARE"
	RevisionLabelOrdinary RevisionLabelContext = "ORDINARY"
)

func RevisionActionLabel(context RevisionLabelContext) string {
	if context == RevisionLabelSoftware {
		return "Request changes"
	}
	return "Change this"
}

func digestDocumentBytes(data []byte) string {
	sum := sha256.Sum256(data)
	return "sha256:" + hex.EncodeToString(sum[:])
}

func validDocumentDigest(value string) bool {
	if !strings.HasPrefix(value, "sha256:") || len(value) != len("sha256:")+64 {
		return false
	}
	_, err := hex.DecodeString(strings.TrimPrefix(value, "sha256:"))
	return err == nil
}

func validRepository(value string) bool {
	parts := strings.Split(value, "/")
	return len(parts) == 2 && parts[0] != "" && parts[1] != ""
}

func validDocumentPath(value string) bool {
	return value != "" && path.Clean(value) == value && !strings.HasPrefix(value, "/") && value != "." && value != ".." &&
		!strings.Contains(value, "\\") && !strings.Contains(value, "\x00") &&
		!strings.Contains("/"+value+"/", "/../")
}

```


## Complete source: internal/delivery/pull_request.go

SHA-256: 3c5f7bb71e7b8bda0c1784871d1171615e4ce5762e8f945635a57536d0c902d0

```text
package delivery

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"os"
	"path/filepath"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
)

type PullRequestSubmissionState string

const (
	PullRequestIntentRecorded      PullRequestSubmissionState = "INTENT_RECORDED"
	PullRequestSubmissionUncertain PullRequestSubmissionState = "SUBMISSION_UNCERTAIN"
	PullRequestObserved            PullRequestSubmissionState = "PULL_REQUEST_OBSERVED"
)

type DocumentChangeRequest struct {
	SchemaVersion        int                              `json:"schema_version"`
	Proposal             meetings.DocumentChangeProposal  `json:"proposal"`
	Authorization        meetings.SubmissionAuthorization `json:"authorization"`
	ReviewedBaseRevision string                           `json:"reviewed_base_revision"`
	ProposedContent      string                           `json:"proposed_content"`
	CommitMessage        string                           `json:"commit_message"`
	PullRequestTitle     string                           `json:"pull_request_title"`
	PullRequestBody      string                           `json:"pull_request_body"`
}

type PreparedDocumentChange struct {
	Repository    string `json:"repository"`
	Branch        string `json:"branch"`
	HeadSHA       string `json:"head_sha"`
	BaseRevision  string `json:"base_revision"`
	ContentDigest string `json:"content_digest"`
}

type PullRequestReceipt struct {
	SchemaVersion          int       `json:"schema_version"`
	EffectID               string    `json:"effect_id"`
	IdempotencyKey         string    `json:"idempotency_key"`
	ProposalID             string    `json:"proposal_id"`
	ProposalDigest         string    `json:"proposal_digest"`
	PreviewDigest          string    `json:"preview_digest"`
	Repository             string    `json:"repository"`
	TargetPath             string    `json:"target_path"`
	BaseRevision           string    `json:"base_revision"`
	HeadSHA                string    `json:"head_sha"`
	ContentDigest          string    `json:"content_digest"`
	PullRequestNumber      int       `json:"pull_request_number"`
	PullRequestURL         string    `json:"pull_request_url"`
	ProviderAcknowledgedAt time.Time `json:"provider_acknowledged_at"`
	Reconciled             bool      `json:"reconciled"`
}

type DocumentChangeProviderObservation struct {
	Prepared    *PreparedDocumentChange
	PullRequest *PullRequestReceipt
}

type DocumentChangeProvider interface {
	ObserveDocumentChange(context.Context, DocumentChangeRequest) (DocumentChangeProviderObservation, string)
	PrepareDocumentChange(context.Context, DocumentChangeRequest) (PreparedDocumentChange, string)
	OpenDocumentChangePullRequest(context.Context, DocumentChangeRequest, PreparedDocumentChange) (PullRequestReceipt, string)
}

type PullRequestEffectIntent struct {
	SchemaVersion int                   `json:"schema_version"`
	EffectID      string                `json:"effect_id"`
	RequestDigest string                `json:"request_digest"`
	Request       DocumentChangeRequest `json:"request"`
	RecordedAt    time.Time             `json:"recorded_at"`
}

type PullRequestEffectStatus struct {
	State   PullRequestSubmissionState `json:"state"`
	Intent  PullRequestEffectIntent    `json:"intent"`
	Receipt *PullRequestReceipt        `json:"receipt,omitempty"`
}

type PullRequestEffectStore struct{ Root string }

func (s PullRequestEffectStore) dir(effectID string) (string, error) {
	if effectID == "" || effectID == "." || effectID == ".." || strings.ContainsAny(effectID, "/\\\x00\n\r") {
		return "", errors.New("delivery.pull_request_effect_id_invalid")
	}
	return filepath.Join(s.Root, "document-change-effects", effectID), nil
}

func (s PullRequestEffectStore) RecordIntent(request DocumentChangeRequest, now time.Time) (PullRequestEffectIntent, error) {
	if err := validateDocumentChangeRequest(request); err != nil {
		return PullRequestEffectIntent{}, err
	}
	dir, err := s.dir(request.Authorization.EffectID)
	if err != nil {
		return PullRequestEffectIntent{}, err
	}
	digest, err := documentChangeRequestDigest(request)
	if err != nil {
		return PullRequestEffectIntent{}, err
	}
	intent := PullRequestEffectIntent{SchemaVersion: 1, EffectID: request.Authorization.EffectID, RequestDigest: digest, Request: request, RecordedAt: now.UTC()}
	data, _ := json.Marshal(intent)
	if err := writeEffectImmutable(filepath.Join(dir, "intent.json"), data); err != nil {
		if !errors.Is(err, os.ErrExist) {
			return PullRequestEffectIntent{}, err
		}
		var existing PullRequestEffectIntent
		if readEffectJSON(filepath.Join(dir, "intent.json"), &existing) != nil || existing.RequestDigest != digest || existing.EffectID != intent.EffectID {
			return PullRequestEffectIntent{}, errors.New("delivery.pull_request_effect_identity_conflict")
		}
		return existing, nil
	}
	return intent, nil
}

func (s PullRequestEffectStore) MarkSubmitted(effectID, requestDigest string, now time.Time) error {
	dir, err := s.dir(effectID)
	if err != nil {
		return err
	}
	data, _ := json.Marshal(struct {
		SchemaVersion int       `json:"schema_version"`
		EffectID      string    `json:"effect_id"`
		RequestDigest string    `json:"request_digest"`
		SubmittedAt   time.Time `json:"submitted_at"`
	}{1, effectID, requestDigest, now.UTC()})
	if err := writeEffectImmutable(filepath.Join(dir, "submitted.json"), data); err != nil && !errors.Is(err, os.ErrExist) {
		return err
	}
	return nil
}

func (s PullRequestEffectStore) PutReceipt(effectID string, receipt PullRequestReceipt) error {
	dir, err := s.dir(effectID)
	if err != nil {
		return err
	}
	data, _ := json.Marshal(receipt)
	if err := writeEffectImmutable(filepath.Join(dir, "receipt.json"), data); err != nil {
		if !errors.Is(err, os.ErrExist) {
			return err
		}
		var existing PullRequestReceipt
		if readEffectJSON(filepath.Join(dir, "receipt.json"), &existing) != nil || existing != receipt {
			return errors.New("delivery.pull_request_receipt_conflict")
		}
	}
	return nil
}

func (s PullRequestEffectStore) Status(effectID string) (PullRequestEffectStatus, error) {
	dir, err := s.dir(effectID)
	if err != nil {
		return PullRequestEffectStatus{}, err
	}
	var intent PullRequestEffectIntent
	if err := readEffectJSON(filepath.Join(dir, "intent.json"), &intent); err != nil {
		return PullRequestEffectStatus{}, err
	}
	status := PullRequestEffectStatus{State: PullRequestIntentRecorded, Intent: intent}
	if _, err := os.Stat(filepath.Join(dir, "submitted.json")); err == nil {
		status.State = PullRequestSubmissionUncertain
	} else if !errors.Is(err, os.ErrNotExist) {
		return PullRequestEffectStatus{}, err
	}
	var receipt PullRequestReceipt
	if err := readEffectJSON(filepath.Join(dir, "receipt.json"), &receipt); err == nil {
		status.State, status.Receipt = PullRequestObserved, &receipt
	} else if !errors.Is(err, os.ErrNotExist) {
		return PullRequestEffectStatus{}, err
	}
	return status, nil
}

// ExecuteOrReconcilePullRequest persists immutable intent, observes before
// every effect, and records the PR-submission boundary before the provider
// call. Once that marker exists, automatic replay is observation-only.
func ExecuteOrReconcilePullRequest(ctx context.Context, store PullRequestEffectStore, provider DocumentChangeProvider, request DocumentChangeRequest, now time.Time) (PullRequestEffectStatus, error) {
	if provider == nil {
		return PullRequestEffectStatus{}, errors.New("delivery.pull_request_provider_missing")
	}
	intent, err := store.RecordIntent(request, now)
	if err != nil {
		return PullRequestEffectStatus{}, err
	}
	status, err := store.Status(intent.EffectID)
	if err != nil {
		return PullRequestEffectStatus{}, err
	}
	if status.State == PullRequestObserved {
		return status, nil
	}

	observation, code := provider.ObserveDocumentChange(ctx, request)
	if code != "" {
		return status, errors.New(code)
	}
	if observation.PullRequest != nil {
		receipt, err := validatedPullRequestReceipt(request, *observation.PullRequest, true)
		if err != nil {
			return status, err
		}
		if err := store.PutReceipt(intent.EffectID, receipt); err != nil {
			return status, err
		}
		return store.Status(intent.EffectID)
	}
	if status.State == PullRequestSubmissionUncertain {
		return status, errors.New("delivery.pull_request_submission_uncertain")
	}

	prepared := observation.Prepared
	if prepared == nil {
		created, prepareCode := provider.PrepareDocumentChange(ctx, request)
		if prepareCode != "" {
			return status, errors.New(prepareCode)
		}
		prepared = &created
	}
	if err := validatePreparedDocumentChange(request, *prepared); err != nil {
		return status, err
	}
	if err := store.MarkSubmitted(intent.EffectID, intent.RequestDigest, now); err != nil {
		return status, err
	}
	receipt, submitCode := provider.OpenDocumentChangePullRequest(ctx, request, *prepared)
	if submitCode == "" {
		validated, validateErr := validatedPullRequestReceipt(request, receipt, false)
		if validateErr != nil {
			return store.Status(intent.EffectID)
		}
		if err := store.PutReceipt(intent.EffectID, validated); err != nil {
			return store.Status(intent.EffectID)
		}
		return store.Status(intent.EffectID)
	}

	// A lost response may hide a successfully opened PR. Re-observe once; a
	// later invocation does the same and never repeats the POST.
	observation, _ = provider.ObserveDocumentChange(ctx, request)
	if observation.PullRequest != nil {
		validated, validateErr := validatedPullRequestReceipt(request, *observation.PullRequest, true)
		if validateErr == nil {
			if err := store.PutReceipt(intent.EffectID, validated); err == nil {
				return store.Status(intent.EffectID)
			}
		}
	}
	status, _ = store.Status(intent.EffectID)
	return status, errors.New(submitCode)
}

func validateDocumentChangeRequest(request DocumentChangeRequest) error {
	if request.SchemaVersion != 1 || request.Proposal.Validate() != nil ||
		request.Authorization.SchemaVersion != meetings.DocumentChangeSchemaVersion ||
		request.Authorization.ProposalID != request.Proposal.ProposalID ||
		strings.TrimSpace(request.Authorization.AuthorityReceiptID) == "" ||
		request.Authorization.ProposalDigest != request.Proposal.PreviewDigest ||
		request.Authorization.PreviewDigest != request.Proposal.PreviewDigest ||
		request.Authorization.EffectID == "" || request.Authorization.IdempotencyKey == "" ||
		strings.TrimSpace(request.ReviewedBaseRevision) == "" ||
		digestPullRequestContent([]byte(request.ProposedContent)) != request.Proposal.ProposedContentDigest ||
		strings.TrimSpace(request.CommitMessage) == "" || strings.TrimSpace(request.PullRequestTitle) == "" {
		return errors.New("delivery.pull_request_request_invalid")
	}
	return nil
}

func validatePreparedDocumentChange(request DocumentChangeRequest, prepared PreparedDocumentChange) error {
	if prepared.Repository != request.Proposal.Repository || prepared.Branch == "" || len(prepared.HeadSHA) != 40 ||
		prepared.BaseRevision != request.ReviewedBaseRevision || prepared.ContentDigest != request.Proposal.ProposedContentDigest {
		return errors.New("delivery.pull_request_preparation_conflict")
	}
	return nil
}

func validatedPullRequestReceipt(request DocumentChangeRequest, receipt PullRequestReceipt, reconciled bool) (PullRequestReceipt, error) {
	if receipt.SchemaVersion != 1 || receipt.EffectID != request.Authorization.EffectID ||
		receipt.IdempotencyKey != request.Authorization.IdempotencyKey || receipt.ProposalID != request.Proposal.ProposalID ||
		receipt.ProposalDigest != request.Authorization.ProposalDigest || receipt.PreviewDigest != request.Proposal.PreviewDigest ||
		receipt.Repository != request.Proposal.Repository || receipt.TargetPath != request.Proposal.TargetPath ||
		receipt.BaseRevision != request.ReviewedBaseRevision || len(receipt.HeadSHA) != 40 ||
		receipt.ContentDigest != request.Proposal.ProposedContentDigest || receipt.PullRequestNumber <= 0 ||
		!strings.HasPrefix(receipt.PullRequestURL, "https://github.com/") || receipt.ProviderAcknowledgedAt.IsZero() {
		return PullRequestReceipt{}, errors.New("delivery.pull_request_receipt_invalid")
	}
	receipt.Reconciled = reconciled
	return receipt, nil
}

func documentChangeRequestDigest(request DocumentChangeRequest) (string, error) {
	data, err := json.Marshal(request)
	if err != nil {
		return "", err
	}
	return digestPullRequestContent(data), nil
}

func digestPullRequestContent(data []byte) string {
	sum := sha256.Sum256(data)
	return "sha256:" + hex.EncodeToString(sum[:])
}

```


## Complete source: internal/service/document_change.go

SHA-256: 1bb01238b7cee5f3dffc40decc62be97e1a5c85c06e54e8346e35460c6c1ccd0

```text
package service

import (
	"context"
	"path/filepath"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
)

func (c *Coordinator) submitDocumentChange(ctx context.Context, request delivery.DocumentChangeRequest) (delivery.PullRequestEffectStatus, error) {
	provider := c.DocumentChangeProvider
	if provider != nil {
		return delivery.ExecuteOrReconcilePullRequest(ctx, delivery.PullRequestEffectStore{Root: c.RuntimeRoot}, provider, request, time.Now().UTC())
	}

	// Production obtains only non-secret GitHub App identifiers from the
	// runtime profile. The private key remains in Keychain and the installation
	// token exists in memory only for this bounded transaction.
	profilePath := filepath.Join(c.RuntimeRoot, "profiles", "github-document-change.json")
	profile, err := delivery.LoadDocumentChangeProfile(profilePath, request.Proposal.Repository)
	if err != nil {
		return delivery.PullRequestEffectStatus{}, err
	}
	token, err := delivery.ExchangeInstallationToken(
		ctx,
		profile.Identity,
		delivery.KeychainSecretSource{ServiceName: profile.KeychainService, AccountName: profile.KeychainAccount},
		delivery.GitHubInstallationTokenExchanger{BaseURL: profile.Identity.APIBaseURL},
		profile.Scope,
		time.Now().UTC(),
	)
	if err != nil {
		return delivery.PullRequestEffectStatus{}, err
	}
	defer func() { token.Token = "" }()
	client := delivery.GitHubAppClient{
		BaseURL: profile.Identity.APIBaseURL, Token: token.Token,
		AppID: profile.Identity.ExpectedIntegrationID, Repository: request.Proposal.Repository,
	}
	return delivery.ExecuteOrReconcilePullRequest(ctx, delivery.PullRequestEffectStore{Root: c.RuntimeRoot}, client, request, time.Now().UTC())
}

```


## Complete source: internal/organization/organization.go

SHA-256: 3896a27dde726f25541b693bfc1aa3ff1cf7d0329d0594b2960f242bae9f1cb6

```text
// Package organization owns the Unit 2D-I declared-seat and runtime-binding
// substrate. It deliberately validates identity; credential provisioning belongs to Unit 7.
package organization

import (
	"crypto/sha256"
	"database/sql"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"time"

	_ "modernc.org/sqlite"
)

const SchemaVersion = 1

var canonicalSeats = map[string]bool{"operator": true, "principal": true, "master": true, "sparring": true}

type Project struct {
	SchemaVersion  int      `json:"schema_version"`
	OrganizationID string   `json:"organization_id"`
	ProjectID      string   `json:"project_id"`
	Seats          []string `json:"seats"`
}

type BindingEvent struct {
	SchemaVersion     int    `json:"schema_version"`
	EventID           string `json:"event_id"`
	OrganizationID    string `json:"organization_id"`
	ProjectID         string `json:"project_id"`
	Seat              string `json:"seat"`
	LeaseEpoch        uint64 `json:"lease_epoch"`
	RuntimeID         string `json:"runtime_id"`
	ProviderSessionID string `json:"provider_session_id"`
	CapsuleID         string `json:"capsule_id"`
	GitHubSubjectID   int64  `json:"github_subject_id"`
	GitHubLogin       string `json:"github_login"`
	SupersedesEventID string `json:"supersedes_event_id,omitempty"`
	ExpiresAt         string `json:"expires_at,omitempty"`
	Revoked           bool   `json:"revoked,omitempty"`
	RecordedAt        string `json:"recorded_at"`
}

type Receipt struct {
	SchemaVersion int      `json:"schema_version"`
	ReceiptID     string   `json:"receipt_id"`
	EventID       string   `json:"event_id"`
	Decision      string   `json:"decision"`
	Diagnostics   []string `json:"diagnostics"`
}

// CutoverReceipt proves the single authority transition admitted by Cutover.
// The journal append is the authority event; this receipt makes its exact
// predecessor, successor and monotonic fence independently inspectable.
type CutoverReceipt struct {
	SchemaVersion      int    `json:"schema_version"`
	ReceiptID          string `json:"receipt_id"`
	OrganizationID     string `json:"organization_id"`
	ProjectID          string `json:"project_id"`
	Seat               string `json:"seat"`
	PredecessorEventID string `json:"predecessor_event_id"`
	SuccessorEventID   string `json:"successor_event_id"`
	PredecessorEpoch   uint64 `json:"predecessor_epoch"`
	SuccessorEpoch     uint64 `json:"successor_epoch"`
	RecordedAt         string `json:"recorded_at"`
	NoDualAuthority    bool   `json:"no_dual_authority"`
	NoAuthorityVacuum  bool   `json:"no_authority_vacuum"`
}

type Status struct {
	ProjectID string         `json:"project_id"`
	Bindings  []BindingEvent `json:"bindings"`
}

type Store struct{ Root string }

func ValidateProject(p Project) error {
	if p.SchemaVersion != SchemaVersion || p.OrganizationID == "" || p.ProjectID == "" || len(p.Seats) != 4 {
		return errors.New("organization.project_invalid")
	}
	seen := map[string]bool{}
	for _, seat := range p.Seats {
		if !canonicalSeats[seat] || seen[seat] {
			return errors.New("organization.seat_not_declared")
		}
		seen[seat] = true
	}
	return nil
}

func (e BindingEvent) Validate(p Project) error {
	if e.SchemaVersion != SchemaVersion || e.EventID == "" || e.OrganizationID != p.OrganizationID || e.ProjectID != p.ProjectID || e.LeaseEpoch == 0 || e.RuntimeID == "" || e.ProviderSessionID == "" || e.CapsuleID == "" || e.GitHubSubjectID <= 0 || e.RecordedAt == "" {
		return errors.New("organization.binding_invalid")
	}
	if _, err := time.Parse(time.RFC3339, e.RecordedAt); err != nil {
		return errors.New("organization.recorded_at_invalid")
	}
	if e.ExpiresAt != "" {
		expiresAt, err := time.Parse(time.RFC3339, e.ExpiresAt)
		if err != nil {
			return errors.New("organization.expires_at_invalid")
		}
		recordedAt, _ := time.Parse(time.RFC3339, e.RecordedAt)
		if !expiresAt.After(recordedAt) {
			return errors.New("organization.expires_at_invalid")
		}
	}
	if !contains(p.Seats, e.Seat) {
		return errors.New("organization.seat_not_declared")
	}
	return nil
}

func (s Store) Bind(p Project, event BindingEvent) (Receipt, error) {
	var receipt Receipt
	err := s.withBindingLock(func() error {
		var inner error
		receipt, inner = s.bindLocked(p, event)
		return inner
	})
	return receipt, err
}

func (s Store) bindLocked(p Project, event BindingEvent) (Receipt, error) {
	if err := ValidateProject(p); err != nil {
		return Receipt{}, err
	}
	if event.RecordedAt == "" {
		event.RecordedAt = time.Now().UTC().Format(time.RFC3339)
	}
	if err := event.Validate(p); err != nil {
		return refused(event.EventID, err), nil
	}
	if err := os.MkdirAll(filepath.Join(s.Root, "binding-events"), 0o700); err != nil {
		return Receipt{}, err
	}
	data, err := canonical(event)
	if err != nil {
		return Receipt{}, err
	}
	path := filepath.Join(s.Root, "binding-events", event.EventID+".json")
	if existing, err := os.ReadFile(path); err == nil {
		if string(existing) != string(data) {
			if quarantineErr := s.quarantine("organization.event_identity_conflict", append(existing, data...)); quarantineErr != nil {
				return Receipt{}, quarantineErr
			}
			return Receipt{}, errors.New("organization.event_identity_conflict")
		}
		receipt := authorized(event.EventID, data)
		if err := s.persistReceipt(receipt); err != nil {
			return Receipt{}, err
		}
		return receipt, nil
	} else if !errors.Is(err, os.ErrNotExist) {
		return Receipt{}, err
	}
	bindings, err := s.bindings(p)
	if err != nil {
		return Receipt{}, err
	}
	for _, prior := range bindings {
		if prior.Seat == event.Seat {
			if event.SupersedesEventID != prior.EventID {
				return refused(event.EventID, errors.New("organization.binding_supersession_required")), nil
			}
			if event.LeaseEpoch != prior.LeaseEpoch+1 {
				return refused(event.EventID, errors.New("organization.lease_epoch_not_next")), nil
			}
			break
		}
	}
	if event.SupersedesEventID != "" {
		prior, ok := eventByID(bindings, event.SupersedesEventID)
		if !ok {
			return refused(event.EventID, errors.New("organization.binding_supersession_unknown")), nil
		}
		if prior.Seat != event.Seat {
			return refused(event.EventID, errors.New("organization.binding_supersession_seat_mismatch")), nil
		}
	}
	if err := writeExclusive(path, data); err != nil {
		return Receipt{}, err
	}
	if _, err := s.RebuildProjection(p); err != nil {
		return Receipt{}, err
	}
	receipt := authorized(event.EventID, data)
	if err := s.persistReceipt(receipt); err != nil {
		return Receipt{}, err
	}
	return receipt, nil
}

// Cutover serializes the exact binding replacement and emits a receipt only
// after the append-only journal projects the successor as the sole active
// binding. There is no release-first operation, so no authority-vacuum state
// exists; the superseding append makes old and new authority mutually exclusive.
func (s Store) Cutover(p Project, predecessorID string, successor BindingEvent) (CutoverReceipt, error) {
	var result CutoverReceipt
	err := s.withBindingLock(func() error {
		status, err := s.Status(p)
		if err != nil {
			return err
		}
		var predecessor *BindingEvent
		for i := range status.Bindings {
			if status.Bindings[i].Seat == successor.Seat {
				predecessor = &status.Bindings[i]
				break
			}
		}
		if predecessor == nil || predecessor.EventID != predecessorID {
			return errors.New("organization.cutover_predecessor_changed")
		}
		if successor.SupersedesEventID != predecessor.EventID || successor.LeaseEpoch != predecessor.LeaseEpoch+1 {
			return errors.New("organization.cutover_fence_invalid")
		}
		receipt, err := s.bindLocked(p, successor)
		if err != nil {
			return err
		}
		if receipt.Decision != "AUTHORIZED" {
			return errors.New("organization.cutover_binding_refused")
		}
		after, err := s.Status(p)
		if err != nil {
			return err
		}
		count := 0
		for _, binding := range after.Bindings {
			if binding.Seat == successor.Seat {
				count++
				if binding.EventID != successor.EventID || binding.LeaseEpoch != successor.LeaseEpoch {
					return errors.New("organization.cutover_projection_mismatch")
				}
			}
		}
		if count != 1 {
			return errors.New("organization.cutover_exclusivity_unproven")
		}
		body := []byte(strings.Join([]string{p.OrganizationID, p.ProjectID, successor.Seat, predecessor.EventID, successor.EventID, fmt.Sprint(predecessor.LeaseEpoch), fmt.Sprint(successor.LeaseEpoch)}, ":"))
		result = CutoverReceipt{SchemaVersion: SchemaVersion, ReceiptID: receiptID(body), OrganizationID: p.OrganizationID, ProjectID: p.ProjectID, Seat: successor.Seat, PredecessorEventID: predecessor.EventID, SuccessorEventID: successor.EventID, PredecessorEpoch: predecessor.LeaseEpoch, SuccessorEpoch: successor.LeaseEpoch, RecordedAt: successor.RecordedAt, NoDualAuthority: true, NoAuthorityVacuum: true}
		data, err := canonical(result)
		if err != nil {
			return err
		}
		dir := filepath.Join(s.Root, "cutover-receipts")
		if err := os.MkdirAll(dir, 0o700); err != nil {
			return err
		}
		if err := writeExclusive(filepath.Join(dir, result.ReceiptID+".json"), data); err != nil && !errors.Is(err, os.ErrExist) {
			return err
		}
		return nil
	})
	return result, err
}

func (s Store) Status(p Project) (Status, error) {
	if err := ValidateProject(p); err != nil {
		return Status{}, err
	}
	b, err := s.bindings(p)
	if err != nil {
		return Status{}, err
	}
	return Status{ProjectID: p.ProjectID, Bindings: b}, nil
}

// ValidateEffect is intentionally read-only: a failed identity check cannot create authority.
func (s Store) ValidateEffect(p Project, seat, capsuleID string, observedSubject int64, independentFrom string) (Receipt, error) {
	status, err := s.Status(p)
	if err != nil {
		return Receipt{}, err
	}
	var current *BindingEvent
	for i := range status.Bindings {
		if status.Bindings[i].Seat == seat {
			current = &status.Bindings[i]
			break
		}
	}
	if current == nil {
		if !contains(p.Seats, seat) {
			return refused("", errors.New("organization.seat_not_declared")), nil
		}
		return refused("", errors.New("organization.binding_missing")), nil
	}
	if current.CapsuleID != capsuleID {
		return refused(current.EventID, errors.New("organization.capsule_mismatch")), nil
	}
	if current.GitHubSubjectID != observedSubject {
		return refused(current.EventID, errors.New("organization.external_subject_mismatch")), nil
	}
	if current.Revoked {
		return refused(current.EventID, errors.New("organization.binding_revoked")), nil
	}
	if current.ExpiresAt != "" {
		expiresAt, _ := time.Parse(time.RFC3339, current.ExpiresAt)
		if !time.Now().UTC().Before(expiresAt) {
			return refused(current.EventID, errors.New("organization.binding_expired")), nil
		}
	}
	if independentFrom != "" {
		for _, other := range status.Bindings {
			if other.Seat == independentFrom && other.GitHubSubjectID == observedSubject {
				return refused(current.EventID, errors.New("organization.independent_subject_required")), nil
			}
		}
	}
	return authorized(current.EventID, []byte(current.EventID)), nil
}

func (s Store) bindings(p Project) ([]BindingEvent, error) {
	dir := filepath.Join(s.Root, "binding-events")
	entries, err := os.ReadDir(dir)
	if errors.Is(err, os.ErrNotExist) {
		return nil, nil
	}
	if err != nil {
		return nil, err
	}
	var events []BindingEvent
	for _, entry := range entries {
		if entry.IsDir() || !strings.HasSuffix(entry.Name(), ".json") {
			continue
		}
		data, err := os.ReadFile(filepath.Join(dir, entry.Name()))
		if err != nil {
			return nil, err
		}
		var event BindingEvent
		if err := json.Unmarshal(data, &event); err != nil {
			_ = s.quarantine("organization.binding_history_quarantined", data)
			return nil, errors.New("organization.binding_history_quarantined")
		}
		if err := event.Validate(p); err != nil {
			_ = s.quarantine("organization.binding_history_quarantined", data)
			return nil, errors.New("organization.binding_history_quarantined")
		}
		events = append(events, event)
	}
	sort.Slice(events, func(i, j int) bool {
		left, leftErr := time.Parse(time.RFC3339Nano, events[i].RecordedAt)
		right, rightErr := time.Parse(time.RFC3339Nano, events[j].RecordedAt)
		if leftErr == nil && rightErr == nil && left.Equal(right) {
			return events[i].EventID < events[j].EventID
		}
		if leftErr == nil && rightErr == nil {
			return left.Before(right)
		}
		return events[i].RecordedAt < events[j].RecordedAt
	})
	active := map[string]BindingEvent{}
	for _, event := range events {
		if event.SupersedesEventID != "" {
			for seat, prior := range active {
				if prior.EventID == event.SupersedesEventID {
					delete(active, seat)
				}
			}
		}
		if _, found := active[event.Seat]; found {
			_ = s.quarantine("organization.binding_history_quarantined", []byte(event.EventID))
			return nil, errors.New("organization.binding_history_quarantined")
		}
		active[event.Seat] = event
	}
	seats := make([]string, 0, len(active))
	for seat := range active {
		seats = append(seats, seat)
	}
	sort.Strings(seats)
	result := make([]BindingEvent, 0, len(seats))
	for _, seat := range seats {
		result = append(result, active[seat])
	}
	return result, nil
}

// RebuildProjection creates a disposable SQLite status projection from the
// authoritative append-only journal. Losing the projection never loses a binding.
func (s Store) RebuildProjection(p Project) (Status, error) {
	status, err := s.Status(p)
	if err != nil {
		return Status{}, err
	}
	if err := os.MkdirAll(s.Root, 0o700); err != nil {
		return Status{}, err
	}
	temp, err := os.CreateTemp(s.Root, ".organization-projection-*.sqlite")
	if err != nil {
		return Status{}, err
	}
	tempPath := temp.Name()
	if err := temp.Close(); err != nil {
		return Status{}, err
	}
	defer func() {
		for _, suffix := range []string{"", "-wal", "-shm"} {
			_ = os.Remove(tempPath + suffix)
		}
	}()
	db, err := sql.Open("sqlite", tempPath)
	if err != nil {
		return Status{}, err
	}
	if _, err := db.Exec(`CREATE TABLE bindings (seat TEXT PRIMARY KEY, lease_epoch INTEGER NOT NULL, runtime_id TEXT NOT NULL, provider_session_id TEXT NOT NULL, capsule_id TEXT NOT NULL, github_subject_id INTEGER NOT NULL, event_id TEXT NOT NULL, revoked INTEGER NOT NULL, expires_at TEXT NOT NULL);`); err != nil {
		db.Close()
		return Status{}, err
	}
	for _, binding := range status.Bindings {
		if _, err := db.Exec(`INSERT INTO bindings(seat, lease_epoch, runtime_id, provider_session_id, capsule_id, github_subject_id, event_id, revoked, expires_at) VALUES(?, ?, ?, ?, ?, ?, ?, ?, ?)`, binding.Seat, binding.LeaseEpoch, binding.RuntimeID, binding.ProviderSessionID, binding.CapsuleID, binding.GitHubSubjectID, binding.EventID, binding.Revoked, binding.ExpiresAt); err != nil {
			db.Close()
			return Status{}, err
		}
	}
	if err := db.Close(); err != nil {
		return Status{}, err
	}
	if err := os.Chmod(tempPath, 0o600); err != nil {
		return Status{}, err
	}
	if err := os.Rename(tempPath, filepath.Join(s.Root, "organization-projection.sqlite")); err != nil {
		return Status{}, err
	}
	return status, nil
}

func (s Store) withBindingLock(fn func() error) error {
	if err := os.MkdirAll(s.Root, 0o700); err != nil {
		return err
	}
	lockPath := filepath.Join(s.Root, ".binding.lock")
	lock, err := os.OpenFile(lockPath, os.O_CREATE|os.O_RDWR, 0o600)
	if err != nil {
		return err
	}
	defer lock.Close()
	if err := lockFile(lock); err != nil {
		return err
	}
	defer unlockFile(lock)
	return fn()
}

func (s Store) quarantine(code string, data []byte) error {
	digest := sha256.Sum256(append([]byte(code+":"), data...))
	dir := filepath.Join(s.Root, "quarantine")
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return err
	}
	path := filepath.Join(dir, hex.EncodeToString(digest[:])+".json")
	payload, err := canonical(map[string]string{"code": code, "digest": hex.EncodeToString(digest[:])})
	if err != nil {
		return err
	}
	if err := writeExclusive(path, payload); err != nil && !errors.Is(err, os.ErrExist) {
		return err
	}
	return nil
}

func (s Store) persistReceipt(receipt Receipt) error {
	dir := filepath.Join(s.Root, "binding-receipts")
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return err
	}
	data, err := canonical(receipt)
	if err != nil {
		return err
	}
	path := filepath.Join(dir, receipt.ReceiptID+".json")
	if err := writeExclusive(path, data); err != nil && !errors.Is(err, os.ErrExist) {
		return err
	}
	return nil
}

func canonical(v any) ([]byte, error) {
	data, err := json.MarshalIndent(v, "", "  ")
	return append(data, '\n'), err
}
func contains(values []string, want string) bool {
	for _, value := range values {
		if value == want {
			return true
		}
	}
	return false
}
func eventByID(events []BindingEvent, id string) (BindingEvent, bool) {
	for _, event := range events {
		if event.EventID == id {
			return event, true
		}
	}
	return BindingEvent{}, false
}
func writeExclusive(path string, data []byte) error {
	f, err := os.OpenFile(path, os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0o600)
	if err != nil {
		return err
	}
	defer f.Close()
	_, err = f.Write(data)
	return err
}
func receiptID(data []byte) string {
	sum := sha256.Sum256(data)
	return "orgrec_" + hex.EncodeToString(sum[:8])
}
func authorized(event string, data []byte) Receipt {
	return Receipt{SchemaVersion: SchemaVersion, ReceiptID: receiptID(data), EventID: event, Decision: "AUTHORIZED", Diagnostics: []string{}}
}
func refused(event string, err error) Receipt {
	return Receipt{SchemaVersion: SchemaVersion, ReceiptID: receiptID([]byte(event + err.Error())), EventID: event, Decision: "REFUSED", Diagnostics: []string{err.Error()}}
}
func LoadProject(data []byte) (Project, error) {
	var p Project
	if err := json.Unmarshal(data, &p); err != nil {
		return p, fmt.Errorf("decode project: %w", err)
	}
	return p, ValidateProject(p)
}

```


## Complete source: internal/domain/id.go

SHA-256: 7e7baca2f4edf93f4dab69a6ef6b9a40faabf1df07523d65c2d1a278fc61225d

```text
package domain

import (
	"crypto/rand"
	"encoding/hex"
	"fmt"
	"regexp"
	"strings"
)

var idPattern = regexp.MustCompile(`^[a-z][a-z0-9]*_[0-9a-z]{16,}$`)

const (
	OrganizationPrefix = "org"
	ExecutionPrefix    = "ex"
	ReceiptPrefix      = "rec"
	LeasePrefix        = "lease"
	TurnPrefix         = "turn"
	RuntimePrefix      = "rt"
)

// ReservedPrefixes is intentionally non-exhaustive. Later units introduce
// typed IDs together with the domain models that own them.
var ReservedPrefixes = []string{
	"out", "msn", "act", "inst", "seat", "cell", "prj", "role", "room",
	"cap", "commitment", "approval", "message", "artifact", "channel", "account",
}

type (
	OrganizationID string
	ExecutionID    string
	ReceiptID      string
	LeaseID        string
	TurnID         string
	RuntimeID      string
)

func ValidateID(value, prefix string) error {
	if !idPattern.MatchString(value) {
		return fmt.Errorf("invalid %s id %q", prefix, value)
	}
	if !strings.HasPrefix(value, prefix+"_") {
		return fmt.Errorf("id %q does not use %s_ prefix", value, prefix)
	}
	return nil
}

func NewID(prefix string) (string, error) {
	var raw [10]byte
	if _, err := rand.Read(raw[:]); err != nil {
		return "", fmt.Errorf("generate %s id: %w", prefix, err)
	}
	return prefix + "_" + hex.EncodeToString(raw[:]), nil
}

func MustNewID(prefix string) string {
	id, err := NewID(prefix)
	if err != nil {
		panic(err)
	}
	return id
}

```


## Complete source: protocol/meeting-v1.schema.json

SHA-256: 2894761c091bae63da503e04a1990fc5dd29b085761a986d2f4d5dfcba33ce6d

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zero.employee/protocol/meeting-v1.schema.json",
  "title": "ZEO meeting protocol v1 payload",
  "oneOf": [
    { "$ref": "#/$defs/admitTranscriptRequest" },
    { "$ref": "#/$defs/meetingInterpretation" },
    { "$ref": "#/$defs/decideActionRequest" },
    { "$ref": "#/$defs/snapshotRequest" },
    { "$ref": "#/$defs/invocationAuthorization" },
    { "$ref": "#/$defs/invocationReceipt" },
    { "$ref": "#/$defs/invocationReconciliation" },
    { "$ref": "#/$defs/releaseActionRequest" }
  ],
  "$defs": {
    "sha256": { "type": "string", "pattern": "^[0-9a-f]{64}$" },
    "dateTime": { "type": "string", "format": "date-time" },
    "sourceSpan": {
      "type": "object",
      "additionalProperties": false,
      "required": ["start", "end"],
      "properties": {
        "start": { "type": "integer", "minimum": 0 },
        "end": { "type": "integer", "minimum": 1 }
      }
    },
    "groundedClaim": {
      "type": "object",
      "additionalProperties": false,
      "required": ["text", "source_spans"],
      "properties": {
        "text": { "type": "string", "minLength": 1 },
        "source_spans": { "type": "array", "minItems": 1, "items": { "$ref": "#/$defs/sourceSpan" } }
      }
    },
    "actionCandidate": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schema_version", "action_id", "meeting_id", "source_spans", "proposed_outcome", "proposed_project_id", "suggested_owner_seat", "effect_class", "state"],
      "properties": {
        "schema_version": { "const": 1 },
        "action_id": { "type": "string", "pattern": "^action_[0-9a-z]{16,}$" },
        "meeting_id": { "type": "string", "pattern": "^meeting_[0-9a-z]{16,}$" },
        "source_spans": { "type": "array", "minItems": 1, "items": { "$ref": "#/$defs/sourceSpan" } },
        "proposed_outcome": { "type": "string", "minLength": 1 },
        "proposed_project_id": { "type": "string", "minLength": 1 },
        "suggested_owner_seat": { "enum": ["principal", "master", "sparring"] },
        "required_inputs": { "type": "array", "items": { "type": "string", "minLength": 1 } },
        "required_capabilities": { "type": "array", "items": { "type": "string", "minLength": 1 } },
        "effect_class": { "type": "string", "minLength": 1 },
        "ambiguities": { "type": "array", "items": { "type": "string", "minLength": 1 } },
        "deadline_proposal": { "type": "string" },
        "state": { "enum": ["PROPOSED", "NEEDS_CLARIFICATION"] }
      }
    },
    "admitTranscriptRequest": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schema_version", "meeting_id", "organization_id", "project_id", "source_kind", "source_filename", "media_type", "meeting_started_at", "meeting_timezone", "transcript", "capture_consent_attested_at", "retention_policy_ref", "idempotency_key"],
      "properties": {
        "schema_version": { "const": 1 },
        "meeting_id": { "type": "string", "pattern": "^meeting_[0-9a-z]{16,}$" },
        "organization_id": { "type": "string", "minLength": 1 },
        "project_id": { "type": "string", "minLength": 1 },
        "source_kind": { "enum": ["IMPORTED_TRANSCRIPT", "ZOOM_LOCAL_TRANSCRIPT"] },
        "source_filename": { "type": "string", "minLength": 1, "pattern": "^[^/\\\\]+$" },
        "media_type": { "const": "text/plain" },
        "meeting_started_at": { "$ref": "#/$defs/dateTime" },
        "meeting_timezone": { "type": "string", "minLength": 1 },
        "participants_as_asserted_by_operator": { "type": "array", "items": { "type": "string", "minLength": 1 } },
        "transcript": { "type": "string", "minLength": 1, "maxLength": 716800 },
        "capture_consent_attested_at": { "$ref": "#/$defs/dateTime" },
        "retention_policy_ref": { "type": "string", "minLength": 1 },
        "idempotency_key": { "type": "string", "minLength": 1 }
      }
    },
    "meetingInterpretation": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schema_version", "interpretation_id", "meeting_id", "artifact_sha256", "summary", "model_provenance", "runtime_version", "admitted_at"],
      "properties": {
        "schema_version": { "const": 1 },
        "interpretation_id": { "type": "string", "pattern": "^interpretation_[0-9a-z]{16,}$" },
        "meeting_id": { "type": "string", "pattern": "^meeting_[0-9a-z]{16,}$" },
        "artifact_sha256": { "$ref": "#/$defs/sha256" },
        "summary": { "$ref": "#/$defs/groundedClaim" },
        "decisions": { "type": "array", "items": { "$ref": "#/$defs/groundedClaim" } },
        "action_candidates": { "type": "array", "items": { "$ref": "#/$defs/actionCandidate" } },
        "open_questions": { "type": "array", "items": { "$ref": "#/$defs/groundedClaim" } },
        "contamination_warnings": { "type": "array", "items": { "$ref": "#/$defs/groundedClaim" } },
        "model_provenance": { "type": "string", "minLength": 1 },
        "runtime_version": { "type": "string", "minLength": 1 },
        "admitted_at": { "$ref": "#/$defs/dateTime" }
      }
    },
    "actionDecision": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schema_version", "decision_id", "meeting_id", "interpretation_id", "action_id", "state", "authority_ref"],
      "properties": {
        "schema_version": { "const": 1 },
        "decision_id": { "type": "string", "minLength": 1 },
        "meeting_id": { "type": "string", "pattern": "^meeting_[0-9a-z]{16,}$" },
        "interpretation_id": { "type": "string", "pattern": "^interpretation_[0-9a-z]{16,}$" },
        "action_id": { "type": "string", "pattern": "^action_[0-9a-z]{16,}$" },
        "state": { "enum": ["CONFIRMED", "REFUSED"] },
        "authority_ref": { "type": "string", "minLength": 1 },
        "decided_at": { "$ref": "#/$defs/dateTime" }
      }
    },
    "project": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schema_version", "organization_id", "project_id", "seats"],
      "properties": {
        "schema_version": { "const": 1 },
        "organization_id": { "type": "string", "minLength": 1 },
        "project_id": { "type": "string", "minLength": 1 },
        "seats": { "type": "array", "minItems": 4, "maxItems": 4, "uniqueItems": true, "items": { "enum": ["operator", "principal", "master", "sparring"] } }
      }
    },
    "decideActionRequest": {
      "type": "object",
      "additionalProperties": false,
      "required": ["decision", "project", "capsule_id", "github_subject_id"],
      "properties": {
        "decision": { "$ref": "#/$defs/actionDecision" },
        "project": { "$ref": "#/$defs/project" },
        "capsule_id": { "type": "string", "minLength": 1 },
        "github_subject_id": { "type": "integer", "minimum": 1 }
      }
    },
    "snapshotRequest": {
      "type": "object",
      "additionalProperties": false,
      "required": ["meeting_id", "organization_id", "project_id"],
      "properties": {
        "meeting_id": { "type": "string", "pattern": "^meeting_[0-9a-z]{16,}$" },
        "organization_id": { "type": "string", "minLength": 1 },
        "project_id": { "type": "string", "minLength": 1 }
      }
    },
    "invocationAuthorization": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schema_version", "invocation_id", "meeting_id", "organization_id", "project_id", "lease_id", "attempt_id", "operation", "resource", "request_sha256", "idempotency_key", "authorized_at"],
      "properties": {
        "schema_version": { "const": 1 },
        "invocation_id": { "type": "string", "pattern": "^invocation_[0-9a-z]{16,}$" },
        "meeting_id": { "type": "string", "pattern": "^meeting_[0-9a-z]{16,}$" },
        "organization_id": { "type": "string", "minLength": 1 },
        "project_id": { "type": "string", "minLength": 1 },
        "action_id": { "type": "string", "pattern": "^action_[0-9a-z]{16,}$" },
        "lease_id": { "type": "string", "minLength": 1 },
        "attempt_id": { "type": "string", "minLength": 1 },
        "operation": { "enum": ["notion.page.upsert", "sheets.values.read", "calendar.events.list", "gmail.draft.create", "gmail.draft.get", "gmail.draft.reconcile"] },
        "resource": { "type": "string", "minLength": 1 },
        "request_sha256": { "$ref": "#/$defs/sha256" },
        "idempotency_key": { "type": "string", "minLength": 1 },
        "authorized_at": { "$ref": "#/$defs/dateTime" }
      }
    },
    "invocationReceipt": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schema_version", "receipt_id", "invocation_id", "operation", "resource", "request_sha256", "outcome", "observed_at", "reconciled"],
      "properties": {
        "schema_version": { "const": 1 },
        "receipt_id": { "type": "string", "minLength": 1 },
        "invocation_id": { "type": "string", "pattern": "^invocation_[0-9a-z]{16,}$" },
        "operation": { "enum": ["notion.page.upsert", "sheets.values.read", "calendar.events.list", "gmail.draft.create", "gmail.draft.get", "gmail.draft.reconcile"] },
        "resource": { "type": "string", "minLength": 1 },
        "request_sha256": { "$ref": "#/$defs/sha256" },
        "outcome": { "enum": ["SUCCEEDED", "REFUSED", "AMBIGUOUS"] },
        "provider_object_id": { "type": "string" },
        "response_sha256": { "type": "string", "pattern": "^$|^[0-9a-f]{64}$" },
        "observed_at": { "$ref": "#/$defs/dateTime" },
        "reconciled": { "type": "boolean" }
      },
      "allOf": [{
        "if": { "properties": { "outcome": { "const": "SUCCEEDED" }, "operation": { "pattern": "\\.create$" } }, "required": ["outcome", "operation"] },
        "then": { "required": ["provider_object_id"], "properties": { "provider_object_id": { "minLength": 1 } } }
      }]
    },
    "invocationReconciliation": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schema_version", "reconciliation_id", "invocation_id", "outcome", "evidence_sha256", "observed_at"],
      "properties": {
        "schema_version": { "const": 1 },
        "reconciliation_id": { "type": "string", "minLength": 1 },
        "invocation_id": { "type": "string", "pattern": "^invocation_[0-9a-z]{16,}$" },
        "outcome": { "enum": ["SUCCEEDED", "REFUSED"] },
        "provider_object_id": { "type": "string" },
        "evidence_sha256": { "$ref": "#/$defs/sha256" },
        "observed_at": { "$ref": "#/$defs/dateTime" }
      }
    },
    "releaseActionRequest": {
      "type": "object",
      "additionalProperties": false,
      "required": ["project", "action_id", "packet_id", "ownership_key", "capsule_id", "github_subject_id", "acceptance_refs", "baselines"],
      "properties": {
        "project": { "$ref": "#/$defs/project" },
        "action_id": { "type": "string", "pattern": "^action_[0-9a-z]{16,}$" },
        "packet_id": { "type": "string", "minLength": 1 },
        "ownership_key": { "type": "string", "minLength": 1 },
        "capsule_id": { "type": "string", "minLength": 1 },
        "github_subject_id": { "type": "integer", "minimum": 1 },
        "acceptance_refs": { "type": "array", "minItems": 1, "items": { "type": "string", "minLength": 1 } },
        "baselines": { "type": "array", "minItems": 1, "items": { "type": "string", "minLength": 1 } }
      }
    }
  }
}

```


## Complete source: protocol/document-change-v1.schema.json

SHA-256: 2adc77838be6c806abb6cea5cc15f404b1182cbb14fe8649f15a28834076e9f6

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zero.employee/protocol/document-change-v1.schema.json",
  "title": "ZEO meeting-derived document change protocol v1",
  "oneOf": [
    { "$ref": "#/$defs/proposeRequest" },
    { "$ref": "#/$defs/getRequest" },
    { "$ref": "#/$defs/authorizeRequest" },
    { "$ref": "#/$defs/submitRequest" },
    { "$ref": "#/$defs/pullRequestReceipt" }
  ],
  "$defs": {
    "digest": { "type": "string", "pattern": "^sha256:[0-9a-f]{64}$" },
    "dateTime": { "type": "string", "format": "date-time" },
    "project": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schema_version", "organization_id", "project_id", "seats"],
      "properties": {
        "schema_version": { "const": 1 },
        "organization_id": { "type": "string", "minLength": 1 },
        "project_id": { "type": "string", "minLength": 1 },
        "seats": { "type": "array", "minItems": 4, "maxItems": 4, "uniqueItems": true, "items": { "enum": ["operator", "principal", "master", "sparring"] } }
      }
    },
    "proposeRequest": {
      "type": "object",
      "additionalProperties": false,
      "required": ["proposal_id", "meeting_id", "action_id", "organization_id", "project_id", "repository", "target_path", "destination_branch", "base_revision", "target_baseline", "proposed_content", "created_at"],
      "properties": {
        "proposal_id": { "type": "string", "pattern": "^proposal_[0-9a-z]{16,}$" },
        "supersedes_proposal_id": { "type": "string", "pattern": "^proposal_[0-9a-z]{16,}$" },
        "meeting_id": { "type": "string", "pattern": "^meeting_[0-9a-z]{16,}$" },
        "action_id": { "type": "string", "pattern": "^action_[0-9a-z]{16,}$" },
        "organization_id": { "type": "string", "minLength": 1 },
        "project_id": { "type": "string", "minLength": 1 },
        "repository": { "type": "string", "pattern": "^[^/]+/[^/]+$" },
        "target_path": { "type": "string", "minLength": 1, "pattern": "^[^/].*" },
        "destination_branch": { "type": "string", "minLength": 1 },
        "base_revision": { "type": "string", "minLength": 1 },
        "target_baseline": { "type": "string", "contentEncoding": "base64" },
        "proposed_content": { "type": "string", "contentEncoding": "base64" },
        "created_at": { "$ref": "#/$defs/dateTime" }
      }
    },
    "getRequest": {
      "type": "object",
      "additionalProperties": false,
      "required": ["proposal_id"],
      "properties": {
        "proposal_id": { "type": "string", "pattern": "^proposal_[0-9a-z]{16,}$" }
      }
    },
    "observation": {
      "type": "object",
      "additionalProperties": false,
      "required": ["base_revision", "target_content", "reconciled_content"],
      "properties": {
        "base_revision": { "type": "string", "minLength": 1 },
        "target_content": { "type": "string", "contentEncoding": "base64" },
        "reconciled_content": { "type": "string", "contentEncoding": "base64" }
      }
    },
    "confirmation": {
      "type": "object",
      "additionalProperties": false,
      "required": ["proposal_id", "preview_digest", "channel", "recognized_action", "consequence_presented", "consequence_read_back", "explicitly_confirmed", "confirmed_at"],
      "properties": {
        "proposal_id": { "type": "string", "pattern": "^proposal_[0-9a-z]{16,}$" },
        "preview_digest": { "$ref": "#/$defs/digest" },
        "channel": { "enum": ["VOICE", "TEXT"] },
        "recognized_action": { "const": "submit_for_review" },
        "consequence_presented": { "const": true },
        "consequence_read_back": { "type": "boolean" },
        "explicitly_confirmed": { "const": true },
        "confirmed_at": { "$ref": "#/$defs/dateTime" }
      },
      "allOf": [{
        "if": { "properties": { "channel": { "const": "VOICE" } }, "required": ["channel"] },
        "then": { "properties": { "consequence_read_back": { "const": true } } }
      }]
    },
    "authorizeRequest": {
      "type": "object",
      "additionalProperties": false,
      "required": ["proposal_id", "observation", "confirmation", "project", "capsule_id", "github_subject_id"],
      "properties": {
        "proposal_id": { "type": "string", "pattern": "^proposal_[0-9a-z]{16,}$" },
        "observation": { "$ref": "#/$defs/observation" },
        "confirmation": { "$ref": "#/$defs/confirmation" },
        "project": { "$ref": "#/$defs/project" },
        "capsule_id": { "type": "string", "minLength": 1 },
        "github_subject_id": { "type": "integer", "minimum": 1 }
      }
    },
    "proposal": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schema_version", "proposal_id", "meeting_id", "action_id", "organization_id", "project_id", "repository", "target_path", "destination_branch", "base_revision", "target_baseline_digest", "proposed_content_digest", "source_evidence_digest", "preview_digest", "consequence", "created_at"],
      "properties": {
        "schema_version": { "const": 1 },
        "proposal_id": { "type": "string", "pattern": "^proposal_[0-9a-z]{16,}$" },
        "supersedes_proposal_id": { "type": "string", "pattern": "^proposal_[0-9a-z]{16,}$" },
        "meeting_id": { "type": "string", "pattern": "^meeting_[0-9a-z]{16,}$" },
        "action_id": { "type": "string", "pattern": "^action_[0-9a-z]{16,}$" },
        "organization_id": { "type": "string", "minLength": 1 },
        "project_id": { "type": "string", "minLength": 1 },
        "repository": { "type": "string", "pattern": "^[^/]+/[^/]+$" },
        "target_path": { "type": "string", "minLength": 1 },
        "destination_branch": { "type": "string", "minLength": 1 },
        "base_revision": { "type": "string", "minLength": 1 },
        "target_baseline_digest": { "$ref": "#/$defs/digest" },
        "proposed_content_digest": { "$ref": "#/$defs/digest" },
        "source_evidence_digest": { "$ref": "#/$defs/digest" },
        "preview_digest": { "$ref": "#/$defs/digest" },
        "consequence": { "type": "string", "minLength": 1 },
        "created_at": { "$ref": "#/$defs/dateTime" }
      }
    },
    "authorization": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schema_version", "authorization_id", "authority_receipt_id", "proposal_id", "proposal_digest", "preview_digest", "effect_id", "idempotency_key", "channel", "authorized_at"],
      "properties": {
        "schema_version": { "const": 1 },
        "authorization_id": { "type": "string", "pattern": "^authorization_[0-9a-f]{20}$" },
        "authority_receipt_id": { "type": "string", "minLength": 1 },
        "proposal_id": { "type": "string", "pattern": "^proposal_[0-9a-z]{16,}$" },
        "proposal_digest": { "$ref": "#/$defs/digest" },
        "preview_digest": { "$ref": "#/$defs/digest" },
        "effect_id": { "type": "string", "pattern": "^effect_[0-9a-f]{20}$" },
        "idempotency_key": { "type": "string", "pattern": "^document-change/[0-9a-f]{64}$" },
        "channel": { "enum": ["VOICE", "TEXT"] },
        "authorized_at": { "$ref": "#/$defs/dateTime" }
      }
    },
    "submitRequest": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schema_version", "proposal", "authorization", "reviewed_base_revision", "proposed_content", "commit_message", "pull_request_title", "pull_request_body"],
      "properties": {
        "schema_version": { "const": 1 },
        "proposal": { "$ref": "#/$defs/proposal" },
        "authorization": { "$ref": "#/$defs/authorization" },
        "reviewed_base_revision": { "type": "string", "minLength": 1 },
        "proposed_content": { "type": "string", "minLength": 1 },
        "commit_message": { "type": "string", "minLength": 1 },
        "pull_request_title": { "type": "string", "minLength": 1 },
        "pull_request_body": { "type": "string" }
      }
    },
    "pullRequestReceipt": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schema_version", "effect_id", "idempotency_key", "proposal_id", "proposal_digest", "preview_digest", "repository", "target_path", "base_revision", "head_sha", "content_digest", "pull_request_number", "pull_request_url", "provider_acknowledged_at", "reconciled"],
      "properties": {
        "schema_version": { "const": 1 },
        "effect_id": { "type": "string", "minLength": 1 },
        "idempotency_key": { "type": "string", "minLength": 1 },
        "proposal_id": { "type": "string", "pattern": "^proposal_[0-9a-z]{16,}$" },
        "proposal_digest": { "$ref": "#/$defs/digest" },
        "preview_digest": { "$ref": "#/$defs/digest" },
        "repository": { "type": "string", "pattern": "^[^/]+/[^/]+$" },
        "target_path": { "type": "string", "minLength": 1 },
        "base_revision": { "type": "string", "minLength": 1 },
        "head_sha": { "type": "string", "pattern": "^[0-9a-f]{40}$" },
        "content_digest": { "$ref": "#/$defs/digest" },
        "pull_request_number": { "type": "integer", "minimum": 1 },
        "pull_request_url": { "type": "string", "format": "uri", "pattern": "^https://github.com/" },
        "provider_acknowledged_at": { "$ref": "#/$defs/dateTime" },
        "reconciled": { "type": "boolean" }
      }
    }
  }
}

```


## Exact implementation diff

```diff
diff --git a/.release/operator-gateway-shift-plan.md b/.release/operator-gateway-shift-plan.md
new file mode 100644
index 0000000..a447825
--- /dev/null
+++ b/.release/operator-gateway-shift-plan.md
@@ -0,0 +1,11 @@
+---
+kind: minor
+---
+
+Add a scoped operator gateway over framed stdio, with host-enrolled devices,
+revocation, durable operation replay and resumable event cursors. Add runtime
+shift planning, remote declared availability, revision-bound ratification and
+corrections, protected rest and quiet shutdown. Connect actual meeting artifacts
+and document reviews to the plan and existing GitHub effect reconciliation.
+Publish the v1 schema, fixtures and restricted SSH deployment contract. Client
+pairing and real two-Mac acceptance remain deployment work.
diff --git a/cmd/zeo/main.go b/cmd/zeo/main.go
index a91a391..4ad375a 100644
--- a/cmd/zeo/main.go
+++ b/cmd/zeo/main.go
@@ -39,6 +39,10 @@ func run(args []string) error {
 		return errors.New("usage: zeo daemon <run|install|start|stop|status>")
 	}
 	switch args[0] {
+	case "operator":
+		return operatorCommand(args[1:])
+	case "gateway":
+		return gatewayCommand(args[1:])
 	case "daemon":
 		return daemon(args[1:])
 	case "debug":
diff --git a/cmd/zeo/operator.go b/cmd/zeo/operator.go
new file mode 100644
index 0000000..1788368
--- /dev/null
+++ b/cmd/zeo/operator.go
@@ -0,0 +1,169 @@
+package main
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"flag"
+	"fmt"
+	"io"
+	"os"
+	"path/filepath"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
+	"github.com/zeroemployeeorg/zero-employee/internal/operator"
+	"github.com/zeroemployeeorg/zero-employee/internal/service"
+)
+
+func gatewayCommand(args []string) error {
+	if len(args) < 1 || args[0] != "serve" {
+		return errors.New("usage: zeo gateway serve --runtime-root ABSOLUTE --device ENROLLED_ID")
+	}
+	f := flag.NewFlagSet("gateway serve", flag.ContinueOnError)
+	root := f.String("runtime-root", "", "fixed server runtime root")
+	device := f.String("device", "", "fixed enrolled device selected by forced command")
+	if err := f.Parse(args[1:]); err != nil {
+		return err
+	}
+	if f.NArg() != 0 || !filepath.IsAbs(*root) || !operator.ID(*device) {
+		return operator.ErrInvalid
+	}
+	if os.Getenv("SSH_ORIGINAL_COMMAND") != "" {
+		return errors.New("gateway accepts the configured SSH command only; request no remote command")
+	}
+	return operator.Serve(os.Stdin, os.Stdout, func(r operator.Request) operator.Reply { return gatewayCall(*root, *device, r) })
+}
+
+func gatewayCall(root, device string, r operator.Request) operator.Reply {
+	params, _ := json.Marshal(operator.GatewayRequest{DeviceID: device, Request: r})
+	v, err := service.Call(context.Background(), filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: r.RequestID, Method: "operator.request", Params: params})
+	refuse := func(code string) operator.Reply {
+		return operator.Reply{Version: 1, RequestID: r.RequestID, Error: code}
+	}
+	if err != nil || v.Error != nil {
+		return refuse("operator.runtime_unavailable")
+	}
+	if v.APIVersion != service.APIVersion || v.RequestID != r.RequestID {
+		return refuse("operator.invalid_response")
+	}
+	var reply operator.Reply
+	b, err := json.Marshal(v.Result)
+	if err != nil || operator.Decode(b, &reply) != nil || reply.Version != 1 || reply.RequestID != r.RequestID {
+		return refuse("operator.invalid_response")
+	}
+	return reply
+}
+
+// Configuration and enrollment are host administration. These verbs are never
+// exposed in the remote method allow-list and never change shell or provider auth.
+func operatorCommand(args []string) error {
+	if len(args) < 1 {
+		return errors.New("usage: zeo operator <configure|enroll|revoke|decision|prepare|track-change|request> --runtime-root ABSOLUTE")
+	}
+	f := flag.NewFlagSet("operator "+args[0], flag.ContinueOnError)
+	root := f.String("runtime-root", "", "absolute host runtime root")
+	file := f.String("file", "", "absolute JSON input file")
+	device := f.String("device", "", "enrolled device")
+	proposal := f.String("proposal", "", "stored proposal id")
+	if err := f.Parse(args[1:]); err != nil {
+		return err
+	}
+	if f.NArg() != 0 || !filepath.IsAbs(*root) {
+		return operator.ErrInvalid
+	}
+	s := operator.Store{Root: *root}
+	load := func(target any) error {
+		if !filepath.IsAbs(*file) {
+			return operator.ErrInvalid
+		}
+		f, err := os.Open(*file)
+		if err != nil {
+			return err
+		}
+		defer f.Close()
+		b, err := io.ReadAll(io.LimitReader(f, operator.MaxFrameBytes+1))
+		if err != nil {
+			return err
+		}
+		if len(b) > operator.MaxFrameBytes {
+			return operator.ErrInvalid
+		}
+		return operator.Decode(b, target)
+	}
+	print := func(v any) error { return json.NewEncoder(os.Stdout).Encode(v) }
+	now := time.Now().UTC()
+	switch args[0] {
+	case "configure":
+		var p operator.Settings
+		if err := load(&p); err != nil {
+			return err
+		}
+		if err := s.Configure(p, now); err != nil {
+			return err
+		}
+		v, err := s.Prepare(now)
+		if err != nil {
+			return err
+		}
+		return print(v)
+	case "enroll":
+		var p operator.Device
+		if err := load(&p); err != nil {
+			return err
+		}
+		if err := s.Enroll(p, now); err != nil {
+			return err
+		}
+		return print(map[string]any{"device_id": p.ID, "revision": p.Revision, "revoked": p.Revoked})
+	case "revoke":
+		if !operator.ID(*device) {
+			return operator.ErrInvalid
+		}
+		if err := s.Revoke(*device, now); err != nil {
+			return err
+		}
+		return print(map[string]any{"device_id": *device, "revoked": true})
+	case "decision":
+		var p operator.Decision
+		if err := load(&p); err != nil {
+			return err
+		}
+		if err := s.PutDecision(p, now); err != nil {
+			return err
+		}
+		v, err := s.Prepare(now)
+		if err != nil {
+			return err
+		}
+		return print(v)
+	case "prepare":
+		v, err := s.Prepare(now)
+		if err != nil {
+			return err
+		}
+		return print(v)
+	case "track-change":
+		if !operator.ID(*proposal) {
+			return operator.ErrInvalid
+		}
+		return callActor(*root, "operator.track-change", meetings.GetDocumentChangeRequest{ProposalID: *proposal})
+	case "request":
+		if !operator.ID(*device) {
+			return operator.ErrInvalid
+		}
+		var p operator.Request
+		if err := load(&p); err != nil {
+			return err
+		}
+		v := gatewayCall(*root, *device, p)
+		if err := print(v); err != nil {
+			return err
+		}
+		if v.Error != "" {
+			return fmt.Errorf("%s", v.Error)
+		}
+		return nil
+	}
+	return operator.ErrInvalid
+}
diff --git a/cmd/zeo/operator_test.go b/cmd/zeo/operator_test.go
new file mode 100644
index 0000000..9868eb1
--- /dev/null
+++ b/cmd/zeo/operator_test.go
@@ -0,0 +1,141 @@
+package main
+
+import (
+	"context"
+	"encoding/json"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/operator"
+	"github.com/zeroemployeeorg/zero-employee/internal/service"
+)
+
+func TestGatewayProcessHelper(t *testing.T) {
+	if os.Getenv("ZEO_GATEWAY_TEST_CHILD") != "1" {
+		return
+	}
+	if err := gatewayCommand([]string{"serve", "--runtime-root", os.Getenv("ZEO_GATEWAY_TEST_ROOT"), "--device", "mac"}); err != nil {
+		os.Exit(2)
+	}
+	os.Exit(0)
+}
+func TestGatewaySubprocessReconnectDoesNotOwnRuntime(t *testing.T) {
+	root, err := os.MkdirTemp("/tmp", "zeo-gw-process-")
+	if err != nil {
+		t.Fatal(err)
+	}
+	t.Cleanup(func() { _ = os.RemoveAll(root) })
+	store := operator.Store{Root: root}
+	now := time.Now().UTC()
+	scope := operator.Scope{Organization: "org", Project: "project"}
+	if err := store.Configure(operator.Settings{OperatorID: "rod", ShiftID: "shift", Revision: 1, Timezone: "UTC", AvailabilitySource: "DECLARED", ValidUntil: now.Add(time.Hour), Projects: []operator.Scope{scope}, Policy: operator.Policy{MaxPrepared: 1}}, now); err != nil {
+		t.Fatal(err)
+	}
+	if err := store.Enroll(operator.Device{ID: "mac", OperatorID: "rod", Revision: 1, ExpiresAt: now.Add(time.Hour), Scopes: []operator.Scope{scope}, Capabilities: []string{"read", "plan"}}, now); err != nil {
+		t.Fatal(err)
+	}
+	server := service.NewAPIServer(root, func(ctx context.Context, r service.RequestEnvelope) service.ResponseEnvelope {
+		if r.Method != "operator.request" {
+			t.Errorf("gateway forwarded native method %s", r.Method)
+			return service.ResponseEnvelope{}
+		}
+		var p operator.GatewayRequest
+		if operator.Decode(r.Params, &p) != nil {
+			t.Error("bad host wrapper")
+		}
+		return service.ResponseEnvelope{Result: store.Handle(p.DeviceID, p.Request, time.Now(), nil)}
+	})
+	if err := server.Listen(); err != nil {
+		t.Fatal(err)
+	}
+	ctx, cancel := context.WithCancel(context.Background())
+	done := make(chan error, 1)
+	go func() { done <- server.Serve(ctx) }()
+	defer func() {
+		cancel()
+		if err := <-done; err != nil {
+			t.Error(err)
+		}
+	}()
+	client := func() (*exec.Cmd, func(operator.Request) operator.Reply) {
+		t.Helper()
+		exe, err := os.Executable()
+		if err != nil {
+			t.Fatal(err)
+		}
+		cmd := exec.Command(exe, "-test.run=^TestGatewayProcessHelper$")
+		cmd.Env = append(os.Environ(), "ZEO_GATEWAY_TEST_CHILD=1", "ZEO_GATEWAY_TEST_ROOT="+root, "SSH_ORIGINAL_COMMAND=")
+		in, err := cmd.StdinPipe()
+		if err != nil {
+			t.Fatal(err)
+		}
+		out, err := cmd.StdoutPipe()
+		if err != nil {
+			t.Fatal(err)
+		}
+		if err := cmd.Start(); err != nil {
+			t.Fatal(err)
+		}
+		t.Cleanup(func() { _ = in.Close(); _ = cmd.Process.Kill() })
+		return cmd, func(r operator.Request) operator.Reply {
+			t.Helper()
+			b, _ := json.Marshal(r)
+			if err := operator.WriteFrame(in, b); err != nil {
+				t.Fatal(err)
+			}
+			b, err = operator.ReadFrame(out)
+			if err != nil {
+				t.Fatal(err)
+			}
+			var reply operator.Reply
+			if err := json.Unmarshal(b, &reply); err != nil {
+				t.Fatalf("stdout protocol corrupted %q %v", b, err)
+			}
+			return reply
+		}
+	}
+	cmd, call := client()
+	r := operator.Request{Version: 1, RequestID: "first", Method: "plan.propose", OperationID: "plan", Params: json.RawMessage(`{"expected_revision":0}`)}
+	first := call(r)
+	if first.Error != "" {
+		t.Fatal(first)
+	}
+	if err := cmd.Process.Kill(); err != nil {
+		t.Fatal(err)
+	}
+	_ = cmd.Wait()
+	if _, err := os.Stat(filepath.Join(root, "service", "zeo.sock")); err != nil {
+		t.Fatal("client death removed runtime", err)
+	}
+	cmd2, again := client()
+	second := again(r)
+	if second.Error != "" || string(first.Result) != string(second.Result) {
+		t.Fatal("reconnect changed operation", second)
+	}
+	if err := store.Revoke("mac", time.Now()); err != nil {
+		t.Fatal(err)
+	}
+	r.Method = "hello"
+	r.Params = json.RawMessage(`{}`)
+	r.OperationID = ""
+	if reply := again(r); reply.Error != operator.ErrDenied.Error() {
+		t.Fatal("connected channel ignored revocation", reply)
+	}
+	_ = cmd2.Process.Kill()
+	_ = cmd2.Wait()
+}
+func TestGatewayRefusesClientCommandAndUnsafeArguments(t *testing.T) {
+	t.Setenv("SSH_ORIGINAL_COMMAND", "bash -c arbitrary-command")
+	if err := gatewayCommand([]string{"serve", "--runtime-root", t.TempDir(), "--device", "mac"}); err == nil {
+		t.Fatal("remote command selection accepted")
+	}
+	if err := gatewayCommand([]string{"serve", "--runtime-root", "relative", "--device", "mac"}); err == nil {
+		t.Fatal("relative root accepted")
+	}
+	if err := gatewayCommand([]string{"serve", "--runtime-root", t.TempDir(), "--device", "../victim"}); err == nil {
+		t.Fatal("invalid identity accepted")
+	}
+}
diff --git a/docs/operator-gateway-v1.md b/docs/operator-gateway-v1.md
new file mode 100644
index 0000000..ebf835d
--- /dev/null
+++ b/docs/operator-gateway-v1.md
@@ -0,0 +1,111 @@
+# Operator gateway and shift plan v1
+
+Created 2026-09-08. Runtime counterpart for org issue641. This describes implemented runtime code; client pairing, Swift transport integration and a real two-Mac/provider acceptance run are separate deployment evidence.
+
+ZEO is a native client connected to a standing runtime. The client captures/transcribes locally, renders native surfaces and keeps drafts and a private last-good cache. The server owns admitted work, the operator's plan, authority, actors, terminals, credentials and effects. Closing a client connection does not stop the runtime or an actor.
+
+The initial transport is an app-managed SSH session with a restricted server command. It carries the versioned operator protocol on stdin/stdout. The existing privileged Unix socket remains host-local. The remote API has no generic native-method proxy, filesystem-path reader, command runner, child activation, credential switch or tmux passthrough.
+
+## Host setup and device boundary
+
+Build with `go build -o /absolute/install/path/zeo ./cmd/zeo`. The commands below are host administration, performed once during deployment; they are not the app's everyday workflow.
+
+1. Start the existing daemon against its intended absolute runtime root. Configure the one operator calendar with `zeo operator configure --runtime-root /absolute/runtime --file /absolute/settings.json`.
+2. Enroll a device using `zeo operator enroll --runtime-root /absolute/runtime --file /absolute/device.json`. `protocol/fixtures/operator-v1/settings.json` and `device.json` show shapes, not real production identities or current availability. Supply actual agreed windows, shift ID, expiry, scopes and existing operator binding references. The command neither creates a seat nor logs into GitHub.
+3. Bind a dedicated SSH public key to a fixed command and fixed device. For a reviewed installation at the example paths, the key restriction is:
+
+   ```text
+   restrict,command="/absolute/install/path/zeo gateway serve --runtime-root /absolute/runtime --device rod-client-mac" ssh-ed25519 PUBLIC_KEY
+   ```
+
+   The paths above are placeholders. Do not reuse a shell/agent credential. The installed command path and root must be server-controlled. Configure sshd to disable forwarding, PTY, agent/X11 forwarding and user rc execution for this credential; `restrict` covers these in supported OpenSSH. A forced command alone does not disable forwarding. A dedicated Match policy can additionally enforce these restrictions. Set bounded SSH idle/liveness timeouts and connection limits. This implementation does not edit sshd, authorized_keys, firewall or services.
+4. The app pins the host key and uses the enrolled device key, requests no remote command and no PTY, disables forwarding and agent use, and opens a session channel. The forced command supplies identity. `gateway serve` rejects a nonempty `SSH_ORIGINAL_COMMAND`. It never uses it as a command. Arbitrary text before a frame is a protocol error, not a banner to skip.
+5. On every request the server checks enrollment, current revision, expiry, revocation, scopes and method capability. Revoke with `zeo operator revoke --runtime-root /absolute/runtime --device rod-client-mac`; the next request on an already open connection refuses. Remove/rotate the SSH key through host administration as well. Enrollment changes require the next consecutive device revision. Old operation results cannot be read through a changed device revision; retain the old device/effect journal for host reconciliation before retiring an uncertain operation.
+
+SSH authenticates the key; the fixed command maps it to an enrolled device. A client-supplied `device_id`, operator identity, capsule, GitHub subject or runtime root is not accepted in remote requests. A local process running as the runtime owner retains host trust and could invoke host administration; this gateway does not turn same-UID local processes into isolated tenants.
+
+The app must verify SSH host identity before sending any private data, store its device key in the client credential facility, and preserve readable cached state as stale when disconnected. No provider key, GitHub App private key, installation token or actor credential belongs on the client. First pairing and host-key changes are explicit setup decisions. No two-host pairing or consumer sandbox qualification is claimed by the source tests.
+
+## Wire format and limits
+
+Each frame is a four-byte unsigned big-endian byte length followed by exactly that many UTF-8 JSON bytes. Maximum frame size is 1 MiB; request params are bounded at 768 KiB. There is one request/reply at a time per channel. Invalid lengths, truncated JSON, unknown envelope fields or framing noise refuse. Do not wrap frames in newline-delimited JSON. stdout is protocol only; stderr must not be presented as trusted work content.
+
+```json
+{"version":1,"request_id":"request-1","method":"hello","params":{}}
+```
+
+```json
+{"version":1,"request_id":"request-2","operation_id":"operator-action-1","method":"plan.propose","params":{"expected_revision":0}}
+```
+
+A successful reply has `version`, the same `request_id`, and `result`. A refused reply has `error`, a stable code. `request_id` correlates transport; it is not idempotency. Every mutation requires an `operation_id`, stable across retries. IDs in this gateway are bounded ASCII letters, digits, underscore or hyphen; meeting/action/proposal IDs must also satisfy the existing typed kernel ID format. Domain time values are RFC3339 with explicit offset, never an ambiguous local wall-clock string.
+
+Schema: `protocol/operator-v1.schema.json`. It includes the remote request allow-list, host settings/device shapes, decision, correction, plan, slot and reply definitions and references the existing meeting/document-change schemas. Concrete Go wire types are `internal/operator/protocol.go`, `plan.go`, `operations.go` and `store.go`. JSON fixtures are under `protocol/fixtures/operator-v1/`; their schema validation and a runtime-generated plan are tested in `internal/operator/protocol_test.go`.
+
+The protocol is v1 only. An incompatible request refuses; it is never retried as an older privileged method. Responses expose machine codes such as `operator.denied`, `operator.revision_conflict`, `operator.snapshot_required`, `operator.runtime_unavailable` and `delivery.pull_request_submission_uncertain`. Unclassified backend errors become `operator.backend_unavailable`; paths, raw provider diagnostics and private content are not copied into remote errors.
+
+## Methods and app responsibilities
+
+| Method | Capability | Params and result |
+| --- | --- | --- |
+| `hello` | read | `{}` → protocol version, stable server/event epoch, operator/device ID, device revision, scopes/capabilities, server time and serving build identity |
+| `work.list` | read | `{}` → scoped prepared decision records, observation time and explicit source meaning; these are not live actor/activity counts |
+| `events.list` | read, all configured scopes | `{epoch,after,limit}` → ordered events, cursor and head. Limit 1–128. Wrong epoch, future cursor or expired history returns `snapshot_required`. After hello, keep its `event_cursor`, fetch snapshots, then resume events after that cursor |
+| `operation.get` | read | `{id}` → this device revision's durable operation, state, result/error and reservation time |
+| `plan.get` | plan, all configured scopes | `{}` → current plan, status, eligible/missed decision IDs, next scheduled need, observation and eligibility expiry, availability revision and recorded shift count |
+| `availability.update` | plan, all configured scopes | `{expected_revision,shift_id,timezone,valid_until,windows,rest,policy}` → persisted declared availability and freshly proposed plan. It cannot add project scopes or claim calendar-provider authorization |
+| `plan.propose` | plan, all configured scopes | `{expected_revision}` → runtime-compiled plan at the next revision |
+| `plan.ratify` | plan, all configured scopes | `{plan_id,revision,input_digest}` → ratified exact plan; not effect authority |
+| `plan.correct` | plan, all configured scopes | Plan ref plus `correction` → persisted correction and freshly proposed plan requiring ratification |
+| `plan.shutdown` | plan, all configured scopes | Plan ref → closed shift, unfinished decisions held, named rest exceptions and explicit absence of new effect authority |
+| `presentation.record` | plan, all configured scopes | Plan ref plus decision ID/revision → deduplicated presentation receipt only if eligible at server time |
+| `meeting.import` | intake | `{artifact,sha256}` → admitted artifact receipt after exact byte digest, scope, consent/retention and existing admission checks |
+| `meeting.get` | read | `{scope,meeting_id}` → actual scoped meeting snapshot, including transcript and grounded understanding |
+| `meeting.decide` | decide | Meeting ref plus interpretation/action ID, viewed artifact SHA and CONFIRMED/REFUSED → kernel action decision using the server-enrolled operator binding |
+| `change.get` | read | `{scope,proposal_id}` → immutable baseline/proposed bytes and content-bound proposal |
+| `change.authorize` | decide | Change ref, existing observation and explicit submission confirmation → existing kernel content authorization plus reviewed base revision |
+| `change.submit` | submit | Change ref and `authorization_operation_id` → observed PR receipt or reconciling operation, using the saved authorization result and server-fixed PR metadata |
+
+`read` does not imply `plan`, `decide` or `submit`. The consolidated plan and events require coverage of every configured organization/project to avoid leaking another organization's human schedule. A restricted device can still inspect its scoped work. Resource metadata is scope-checked before loading transcript/content bytes; absent and mismatched resources return the same unavailable result. New action authorization/submission rejects a superseded proposal, although its old bytes remain inspectable.
+
+The server records consent assertions and retention references using the existing meeting kernel. This adapter does not implement a new retention deletion scheduler, interpret a transcript with a new model or assert that imported text is an authorized instruction. A host worker admits grounded understanding and prepares the actual change; the client explicitly confirms understanding and later the external-effect consequence.
+
+The first runtime proof is `TestOperatorGatewayMeetingPlanAndReconciledPullRequest`: actual socket → transcript admission → grounded interpretation → explicit action decision → stored `app/README.md` proposal → automatic plan → ratification → exact change review → explicit authorization → provider reconciliation. The provider in that test is controlled, not a real GitHub account.
+
+For an already stored proposal, host recovery can run `zeo operator track-change --runtime-root /absolute/runtime --proposal proposal_ID`. Newly admitted proposals enter the configured plan through the native proposal handler automatically. Existing local-only installs opt into this projection by configuring operator settings. If a proposal was durably stored but planning failed, the local method reports `proposal_stored_plan_pending`; retry the track operation. The worker need not mint an artificial task row for Today.
+
+## Planning, corrections and quiet time
+
+There is one operator calendar over all configured organizations. Settings name a shift, availability revision, timezone, explicit windows/rest, validity horizon and policy. Empty windows mean no availability. `AUTHORIZED_FREE_BUSY` is an input classification available to trusted host administration; no Google/Apple calendar connector or inferred calendar consent is implemented. The client can provide explicit declared availability through `availability.update`.
+
+The deterministic planner sorts briefing first, then priority, deadline and stable ID. It allocates whole estimated engagement intervals without overlapping another decision or protected rest. Briefings must begin at a declared window boundary. Work that is not ready, cannot fit coherently, exceeds the prepared-decision buffer, was declined or has a matching durable answer gets a named hold. The buffer bounds proposed human engagements; it is not yet a universal actor-production admission controller.
+
+The plan's input digest binds settings, decision revisions/evidence and corrections. Changed inputs invalidate a ratified plan. Simultaneous clients cannot win the same expected revision. Ratification refuses stale evidence, expired availability, backwards time relative to compilation or an already missed slot. Missing a window never approves work or silently moves it into the next one. `plan.get` reports missed decision IDs; the client can request replanning with the current plan revision.
+
+Corrections are DEFER, DECLINE, SUPPRESS or PRIORITY, each against the displayed decision revision and a nonempty reason. DEFER includes a future `until`; PRIORITY includes a 0–100 priority. SUPPRESS is only for MISSING_INFORMATION. The server derives scope, question key and evidence digest. A repeated question with changed evidence or scope is not suppressed. No correction grants effect authority or suppresses a required artifact approval. Recompilation returns a proposed plan, never automatic re-ratification.
+
+Ordinary unsolicited presentation waits for its ratified slot. Only EXCEPTION, BLOCKED_REPAIR or UNCERTAINTY can appear in configured window/rest exception lists. Rest exceptions default empty. Deferral, holds, missing readiness, resolution, stale plans and expired availability still forbid presentation. A quota forecast is not automatically an exception.
+
+Before surfacing unsolicited work, use `plan.get` and obtain `presentation.record`. The eligibility lease ends no later than five seconds, device/availability expiry or the next known scheduling/rest boundary. Apply the server-time offset and a monotonic local deadline; never enqueue a notification to fire later with expired permission. Disconnect/stale cache gives no fresh presentation permission. On-demand user inspection is a separate activity and does not depend on an unsolicited-presentation window. Opening or keeping a surface focused is the app's decision; the server never sends a focus-replacement command.
+
+Shutdown preserves the unfinished work and the old plan. It states that authorized work can continue and unfinished decisions remain held; it makes no unconditional “nothing will need you” promise. Changing to a new explicitly named shift creates a new proposed plan. Re-ratifying revisions of the same shift does not inflate the shift count.
+
+The journal records proposal/ratification, corrections/reasons, presentations, holds in saved plans, decision resolution/supersession and shutdown. `aggregate_metrics_available` only marks the ten-ratified-shift threshold; it is not a computed productivity score or proof of accepted outcomes. Engagement measurement, terminal-departure recording and portfolio-wide controlling reports are not claimed by this protocol. A PR receipt explicitly reports `outcome_accepted:false`.
+
+## Durability and recovery
+
+Operator state is private under `<runtime>/operator`, with a 0700 directory, 0600 files, cross-process file locking, atomic replacement, file/directory fsync and a stable epoch. State includes devices, current/retained plans, corrections, presentation receipts, unique shift ratifications, events and operations. Symlink/nonprivate files refuse. The current implementation has a 32 MiB state limit and keeps the latest 4096 events; it refuses instead of discarding idempotency history to make room. Archival/migration for indefinite fleet history is a subsequent storage concern, not an implemented automatic purge.
+
+Before backend work, an operation reservation binds device ID/revision, operation ID, method and canonical payload digest. A changed payload under an existing key refuses. Completed operations replay the original result. A timeout or broken transport can mean an operation was committed: reconnect and query its original ID. Never manufacture a new ID because a reply disappeared.
+
+GitHub submission uses the existing durable effect journal. A submission with an uncertain result stays RECONCILING. Retry the same operation; the effect kernel observes provider state before any effect and, once submission was marked uncertain, will not blindly open another PR. Saved content, authorization and server-fixed metadata reconstruct the request. Every new submission/reconciliation also checks the current operator binding. The gateway returns the receipt, not the internal intent containing a second copy of private content. It marks the human review decision resolved only after the PR is observed; organizational acceptance remains separate.
+
+Host readback after an app disconnect remains possible through the journal. The gateway itself does not own an actor process, a tmux session, a runtime service or an execution lease. SSH idle/disconnect closes only that interface. Server-side provider calls have a 30-second budget; local forwarding has a 40-second response budget. A slow channel receives backpressure rather than an accumulating server queue.
+
+## Verification and remaining integration
+
+Run `go test -race ./internal/operator ./internal/service ./internal/meetings ./cmd/zeo` and the repository's `make verify` gate. Relevant tests include cross-org scheduling with the same project name, explicit DST offsets, zero/coherent availability, rest/deferral/suppression, changed evidence, scope/expiry/revocation, stale/two-client revisions, interrupted operation recovery, superseded content, provider uncertainty, schema parity and a killed/reconnected gateway subprocess while the runtime socket survives.
+
+The subprocess test runs the real gateway CLI against a private local API and durable store; the service integration test runs the real coordinator meeting/effect handlers. Neither is an SSH connection between Rod's two Macs. Complete deployment acceptance with the client app and pinned/restricted SSH credential, then a real meeting/dictation, actual reviewed README proposal and exactly one observed GitHub PR after reconnect. App-close actor continuity and the visual/focus/notification behavior require that integrated run.
+
+This delivery implements the immediate R1/bounded-R2/R3 runtime seam from the committed issue641 counterpart. It preserves the existing capacity work. General project provisioning, interactive remote console control, federated corpus-board discovery, calendar adapters, complete long-term task/account rotation and business controlling remain explicit R4/R5 work. None is advertised as a remote method or inferred from a connected device.
diff --git a/internal/meetings/document_change_store.go b/internal/meetings/document_change_store.go
index f9033f5..73da99d 100644
--- a/internal/meetings/document_change_store.go
+++ b/internal/meetings/document_change_store.go
@@ -175,6 +175,9 @@ func (s *Store) AuthorizeDocumentChangeReview(req ReviewDocumentChangeRequest) (
 			return DocumentChangeAuthorizationResult{}, err
 		}
 		existing, loadErr := loadJSON[SubmissionAuthorization](path)
+		// Reconnect may repeat the same content-bound confirmation. Preserve the
+		// original server timestamp after current authority was checked above.
+		authorization.AuthorizedAt = existing.AuthorizedAt
 		if loadErr != nil || existing != authorization {
 			return DocumentChangeAuthorizationResult{}, ErrConflict
 		}
diff --git a/internal/meetings/scoped.go b/internal/meetings/scoped.go
new file mode 100644
index 0000000..e0a1766
--- /dev/null
+++ b/internal/meetings/scoped.go
@@ -0,0 +1,52 @@
+package meetings
+
+import (
+	"path/filepath"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/domain"
+)
+
+// These metadata checks precede loading private transcript/content bytes at the
+// remote boundary. A missing resource and a resource in another scope agree.
+func (s *Store) CheckScope(req SnapshotRequest) error {
+	s.mu.Lock()
+	defer s.mu.Unlock()
+	if domain.ValidateID(req.MeetingID, "meeting") != nil {
+		return ErrInvalid
+	}
+	a, err := s.loadArtifactUnlocked(req.MeetingID)
+	if err != nil || a.OrganizationID != req.OrganizationID || a.ProjectID != req.ProjectID {
+		return ErrNotFound
+	}
+	return nil
+}
+func (s *Store) CheckDocumentScope(proposalID, orgID, projectID string) error {
+	s.mu.Lock()
+	defer s.mu.Unlock()
+	if domain.ValidateID(proposalID, "proposal") != nil {
+		return ErrInvalid
+	}
+	p, err := loadJSON[DocumentChangeProposal](filepath.Join(s.Root, "document-change-proposals", proposalID+".json"))
+	if err != nil || p.OrganizationID != orgID || p.ProjectID != projectID {
+		return ErrNotFound
+	}
+	return p.Validate()
+}
+
+// An immutable old preview remains inspectable but a superseding proposal
+// withdraws it from new effect authorization and submission.
+func (s *Store) CheckDocumentCurrent(proposalID string) error {
+	s.mu.Lock()
+	defer s.mu.Unlock()
+	if domain.ValidateID(proposalID, "proposal") != nil {
+		return ErrInvalid
+	}
+	rows, err := loadMatching[DocumentChangeProposal](filepath.Join(s.Root, "document-change-proposals"), func(p DocumentChangeProposal) bool { return p.SupersedesProposalID == proposalID })
+	if err != nil {
+		return err
+	}
+	if len(rows) > 0 {
+		return ErrReviewChanged
+	}
+	return nil
+}
diff --git a/internal/operator/lock_other.go b/internal/operator/lock_other.go
new file mode 100644
index 0000000..51b37b0
--- /dev/null
+++ b/internal/operator/lock_other.go
@@ -0,0 +1,11 @@
+//go:build !unix
+
+package operator
+
+import (
+	"errors"
+	"os"
+)
+
+func lockFile(*os.File) error { return errors.New("operator.platform_unsupported") }
+func unlockFile(*os.File)     {}
diff --git a/internal/operator/lock_unix.go b/internal/operator/lock_unix.go
new file mode 100644
index 0000000..50d4edc
--- /dev/null
+++ b/internal/operator/lock_unix.go
@@ -0,0 +1,11 @@
+//go:build unix
+
+package operator
+
+import (
+	"golang.org/x/sys/unix"
+	"os"
+)
+
+func lockFile(f *os.File) error { return unix.Flock(int(f.Fd()), unix.LOCK_EX) }
+func unlockFile(f *os.File)     { _ = unix.Flock(int(f.Fd()), unix.LOCK_UN) }
diff --git a/internal/operator/operations.go b/internal/operator/operations.go
new file mode 100644
index 0000000..3a191c9
--- /dev/null
+++ b/internal/operator/operations.go
@@ -0,0 +1,292 @@
+package operator
+
+import (
+	"errors"
+	"sort"
+	"time"
+)
+
+type PlanRef struct {
+	PlanID      string `json:"plan_id"`
+	Revision    uint64 `json:"revision"`
+	InputDigest string `json:"input_digest"`
+}
+type CorrectRequest struct {
+	PlanRef
+	Correction Correction `json:"correction"`
+}
+type PresentRequest struct {
+	PlanRef
+	DecisionID       string `json:"decision_id"`
+	DecisionRevision uint64 `json:"decision_revision"`
+}
+
+func planMatches(st *State, ref PlanRef, now time.Time) bool {
+	return st.Plan != nil && st.Settings != nil && !now.Before(st.Plan.CompiledAt) && st.Plan.State != "STALE" && st.Plan.State != "CLOSED" && st.Plan.ID == ref.PlanID && st.Plan.Revision == ref.Revision && st.Plan.InputDigest == ref.InputDigest && ref.InputDigest == inputDigest(*st.Settings, decisions(st), st.Corrections) && now.Before(st.Settings.ValidUntil)
+}
+func read(st *State, d Device, r Request, now time.Time) (any, error) {
+	switch r.Method {
+	case "hello":
+		if Decode(r.Params, &struct{}{}) != nil {
+			return nil, ErrInvalid
+		}
+		return map[string]any{"protocol_version": 1, "server_id": st.Epoch, "operator_id": d.OperatorID, "device_id": d.ID, "device_revision": d.Revision, "scopes": d.Scopes, "capabilities": d.Capabilities, "server_time": now.UTC(), "transport": "OPERATOR_GATEWAY", "authority": "SCOPED_DEVICE_NOT_ACTOR", "event_epoch": st.Epoch, "event_cursor": st.Sequence}, nil
+	case "operation.get":
+		var p struct {
+			ID string `json:"id"`
+		}
+		if Decode(r.Params, &p) != nil || !ID(p.ID) {
+			return nil, ErrInvalid
+		}
+		op, ok := st.Operations[d.ID+"/"+p.ID]
+		if !ok || op.DeviceRevision != d.Revision {
+			return nil, errors.New("operator.operation_unavailable")
+		}
+		return op, nil
+	case "work.list":
+		if Decode(r.Params, &struct{}{}) != nil {
+			return nil, ErrInvalid
+		}
+		out := []Decision{}
+		for _, v := range st.Decisions {
+			if AllowedScope(d.Scopes, v.Scope) {
+				out = append(out, v)
+			}
+		}
+		sort.Slice(out, func(i, j int) bool { return out[i].ID < out[j].ID })
+		return map[string]any{"decisions": out, "observed_at": now.UTC(), "meaning": "prepared decision records, not live actor activity"}, nil
+	case "events.list":
+		for _, scope := range st.Settings.Projects {
+			if !AllowedScope(d.Scopes, scope) {
+				return nil, ErrDenied
+			}
+		}
+		var p struct {
+			Epoch string `json:"epoch"`
+			After uint64 `json:"after"`
+			Limit int    `json:"limit"`
+		}
+		if Decode(r.Params, &p) != nil || p.Limit < 1 || p.Limit > 128 {
+			return nil, ErrInvalid
+		}
+		if p.Epoch != st.Epoch || p.After > st.Sequence || (len(st.Events) > 0 && p.After < st.Events[0].Sequence-1) {
+			return nil, errors.New("operator.snapshot_required")
+		}
+		out := []Event{}
+		cursor := p.After
+		for _, v := range st.Events {
+			if v.Sequence > p.After {
+				out = append(out, v)
+				cursor = v.Sequence
+				if len(out) == p.Limit {
+					break
+				}
+			}
+		}
+		return map[string]any{"epoch": st.Epoch, "events": out, "cursor": cursor, "head": st.Sequence}, nil
+	case "plan.get":
+		if Decode(r.Params, &struct{}{}) != nil {
+			return nil, ErrInvalid
+		}
+		eligible := []string{}
+		missed := []string{}
+		reason := "NO_PLAN"
+		expires := now.Add(5 * time.Second)
+		for _, boundary := range []time.Time{d.ExpiresAt, st.Settings.ValidUntil} {
+			if boundary.Before(expires) {
+				expires = boundary
+			}
+		}
+		for _, windows := range [][]Window{st.Settings.Windows, st.Settings.Rest} {
+			for _, w := range windows {
+				for _, boundary := range []time.Time{w.Start, w.End} {
+					if boundary.After(now) && boundary.Before(expires) {
+						expires = boundary
+					}
+				}
+			}
+		}
+		var next *time.Time
+		if st.Plan != nil {
+			reason = st.Plan.State
+			if !now.Before(st.Settings.ValidUntil) {
+				reason = "AVAILABILITY_EXPIRED"
+			}
+			for _, slot := range st.Plan.Slots {
+				for _, boundary := range []time.Time{slot.Start, slot.End, slot.Decision.Earliest, slot.Decision.Deadline} {
+					if boundary.After(now) && boundary.Before(expires) {
+						expires = boundary
+					}
+				}
+				decision, ok := st.Decisions[slot.Decision.ID]
+				if !ok || decision.Resolved {
+					continue
+				}
+				if slot.End.Compare(now) <= 0 && !decision.Resolved {
+					missed = append(missed, decision.ID)
+				}
+				if slot.Start.After(now) && (next == nil || slot.Start.Before(*next)) {
+					v := slot.Start
+					next = &v
+				}
+				if Eligible(*st.Settings, *st.Plan, decision, now) {
+					eligible = append(eligible, decision.ID)
+				}
+			}
+		}
+		return map[string]any{"plan": st.Plan, "status": reason, "observed_at": now.UTC(), "eligible_decision_ids": eligible, "missed_decision_ids": missed, "next_window": next, "availability": st.Settings, "availability_revision": st.Settings.Revision, "eligibility_expires_at": expires, "presentation_is_not_authority": true, "recorded_ratifications": st.RatifiedShifts, "aggregate_metrics_available": st.RatifiedShifts >= 10}, nil
+	}
+	return nil, ErrDenied
+}
+func mutate(st *State, d Device, r Request, now time.Time) (any, error) {
+	switch r.Method {
+	case "availability.update":
+		var p AvailabilityChange
+		if Decode(r.Params, &p) != nil {
+			return nil, ErrInvalid
+		}
+		if p.ExpectedRevision != st.Settings.Revision {
+			return nil, ErrConflict
+		}
+		settings := *st.Settings
+		settings.Revision++
+		settings.ShiftID = p.ShiftID
+		settings.Timezone = p.Timezone
+		settings.AvailabilitySource = "DECLARED"
+		settings.ValidUntil = p.ValidUntil
+		settings.Windows = p.Windows
+		settings.Rest = p.Rest
+		settings.Policy = p.Policy
+		normalizeSettings(&settings)
+		plan, err := Compile(settings, decisions(st), st.Corrections, now, st.PlanRevision+1)
+		if err != nil {
+			return nil, err
+		}
+		if st.Plan != nil {
+			prior := *st.Plan
+			prior.State = "STALE"
+			st.Plans[prior.ID] = prior
+		}
+		st.Settings = &settings
+		st.Plan = &plan
+		st.PlanRevision = plan.Revision
+		event(st, "availability.changed", settings.OperatorID, now)
+		event(st, "plan.proposed", plan.ID, now)
+		return map[string]any{"availability": settings, "plan": plan}, nil
+
+	case "plan.propose":
+		var p struct {
+			ExpectedRevision uint64 `json:"expected_revision"`
+		}
+		if Decode(r.Params, &p) != nil {
+			return nil, ErrInvalid
+		}
+		if p.ExpectedRevision != st.PlanRevision {
+			return nil, ErrConflict
+		}
+		plan, err := Compile(*st.Settings, decisions(st), st.Corrections, now, st.PlanRevision+1)
+		if err != nil {
+			return nil, err
+		}
+		st.PlanRevision = plan.Revision
+		st.Plan = &plan
+		event(st, "plan.proposed", plan.ID, now)
+		return plan, nil
+	case "plan.ratify":
+		var p PlanRef
+		if Decode(r.Params, &p) != nil {
+			return nil, ErrInvalid
+		}
+		if !planMatches(st, p, now) {
+			return nil, ErrConflict
+		}
+		if st.Plan.State == "RATIFIED" {
+			return st.Plan, nil
+		}
+		for _, slot := range st.Plan.Slots {
+			if !slot.End.After(now) {
+				return nil, errors.New("operator.window_missed")
+			}
+		}
+		st.Plan.State = "RATIFIED"
+		t := now.UTC()
+		st.Plan.RatifiedAt = &t
+		if _, ok := st.ShiftRatifications[st.Settings.ShiftID]; !ok {
+			st.ShiftRatifications[st.Settings.ShiftID] = now.UTC()
+			st.RatifiedShifts++
+		}
+		event(st, "plan.ratified", p.PlanID, now)
+		return st.Plan, nil
+	case "plan.correct":
+		var p CorrectRequest
+		if Decode(r.Params, &p) != nil {
+			return nil, ErrInvalid
+		}
+		if !planMatches(st, p.PlanRef, now) {
+			return nil, ErrConflict
+		}
+		v, ok := st.Decisions[p.Correction.DecisionID]
+		c := p.Correction
+		if !ok || c.Revision != v.Revision || !AllowedScope(d.Scopes, v.Scope) || c.Reason == "" || len(c.Reason) > 2048 {
+			return nil, ErrInvalid
+		}
+		if c.Kind != "DEFER" && c.Kind != "DECLINE" && c.Kind != "SUPPRESS" && c.Kind != "PRIORITY" {
+			return nil, ErrInvalid
+		}
+		if c.Kind == "PRIORITY" && (c.Priority == nil || *c.Priority < 0 || *c.Priority > 100) {
+			return nil, ErrInvalid
+		}
+		if c.Kind == "DEFER" && !c.Until.After(now) {
+			return nil, ErrInvalid
+		}
+		// A durable answer may suppress a repeated informational question, never a
+		// pending effect authorization or artifact review.
+		if c.Kind == "SUPPRESS" && v.Class != "MISSING_INFORMATION" {
+			return nil, ErrDenied
+		}
+		c.Scope = v.Scope
+		c.QuestionKey = v.QuestionKey
+		c.EvidenceDigest = v.EvidenceDigest
+		cs := append(append([]Correction(nil), st.Corrections...), c)
+		plan, err := Compile(*st.Settings, decisions(st), cs, now, st.PlanRevision+1)
+		if err != nil {
+			return nil, err
+		}
+		st.Corrections = cs
+		st.Plan = &plan
+		st.PlanRevision = plan.Revision
+		event(st, "plan.corrected", v.ID, now)
+		return map[string]any{"correction": c, "plan": plan}, nil
+	case "plan.shutdown":
+		var p PlanRef
+		if Decode(r.Params, &p) != nil {
+			return nil, ErrInvalid
+		}
+		if !planMatches(st, p, now) || st.Plan.State != "RATIFIED" {
+			return nil, ErrConflict
+		}
+		st.Plan.State = "CLOSED"
+		event(st, "shift.closed", p.PlanID, now)
+		return map[string]any{"state": "CLOSED", "message": "This shift is closed. Unfinished decisions remain held; authorized work may continue.", "rest_exceptions": st.Settings.Policy.RestExceptions, "no_new_effect_authority": true}, nil
+	case "presentation.record":
+		var p PresentRequest
+		if Decode(r.Params, &p) != nil {
+			return nil, ErrInvalid
+		}
+		if !planMatches(st, p.PlanRef, now) {
+			return nil, ErrConflict
+		}
+		v, ok := st.Decisions[p.DecisionID]
+		if !ok || v.Revision != p.DecisionRevision || !Eligible(*st.Settings, *st.Plan, v, now) {
+			return nil, errors.New("operator.presentation_not_eligible")
+		}
+		key := st.Plan.ID + "/" + v.ID
+		if at, ok := st.Presentations[key]; ok {
+			return map[string]any{"presented_at": at, "replayed": true}, nil
+		}
+		st.Presentations[key] = now.UTC()
+		event(st, "decision.presented", v.ID, now)
+		return map[string]any{"presented_at": now.UTC(), "replayed": false}, nil
+	}
+	return nil, ErrDenied
+}
diff --git a/internal/operator/operator_test.go b/internal/operator/operator_test.go
new file mode 100644
index 0000000..b40ee34
--- /dev/null
+++ b/internal/operator/operator_test.go
@@ -0,0 +1,387 @@
+package operator
+
+import (
+	"bytes"
+	"encoding/binary"
+	"encoding/json"
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"sync"
+	"sync/atomic"
+	"testing"
+	"time"
+)
+
+var instant = time.Date(2026, 9, 8, 8, 0, 0, 0, time.UTC)
+var alpha = Scope{Organization: "org-a", Project: "project"}
+var beta = Scope{Organization: "org-b", Project: "project"}
+
+func settings() Settings {
+	return Settings{OperatorID: "rod", ShiftID: "shift-1", Revision: 1, Timezone: "Europe/London", AvailabilitySource: "DECLARED", ValidUntil: instant.Add(24 * time.Hour), Projects: []Scope{alpha, beta}, Windows: []Window{{ID: "morning", Start: instant.Add(time.Hour), End: instant.Add(4 * time.Hour)}}, Rest: []Window{{ID: "rest", Start: instant.Add(2 * time.Hour), End: instant.Add(3 * time.Hour)}}, Policy: Policy{MaxPrepared: 10}}
+}
+func decision(id string, scope Scope) Decision {
+	return Decision{ID: id, Scope: scope, WorkID: id, Revision: 1, EvidenceDigest: strings.Repeat("a", 64), Title: "Review an actual artifact", Recommendation: "Review the prepared result", Consequence: "Approval is a separate content-bound action", Class: "ARTIFACT_REVIEW", QuestionKey: id, Ready: true, EstimatedSeconds: 1800, Priority: 50}
+}
+func device() Device {
+	return Device{ID: "mac", OperatorID: "rod", Revision: 1, ExpiresAt: instant.Add(48 * time.Hour), Scopes: []Scope{alpha, beta}, Capabilities: []string{"read", "plan", "intake", "decide", "submit"}}
+}
+func setup(t *testing.T) Store {
+	t.Helper()
+	s := Store{Root: t.TempDir()}
+	if err := s.Configure(settings(), instant); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.Enroll(device(), instant); err != nil {
+		t.Fatal(err)
+	}
+	return s
+}
+func request(method, id string, p any) Request {
+	b, _ := json.Marshal(p)
+	return Request{Version: 1, RequestID: "request", Method: method, OperationID: id, Params: b}
+}
+func call(t *testing.T, s Store, r Request, at time.Time) Reply {
+	t.Helper()
+	v := s.Handle("mac", r, at, nil)
+	if v.Error != "" {
+		t.Fatalf("%s: %s", r.Method, v.Error)
+	}
+	return v
+}
+func planOf(t *testing.T, r Reply) Plan {
+	t.Helper()
+	var p Plan
+	if err := json.Unmarshal(r.Result, &p); err != nil {
+		t.Fatal(err)
+	}
+	return p
+}
+func ref(p Plan) PlanRef { return PlanRef{p.ID, p.Revision, p.InputDigest} }
+
+func TestPlannerOneCalendarAcrossOrganizations(t *testing.T) {
+	s := settings()
+	a, b, c := decision("a", alpha), decision("b", beta), decision("c", alpha)
+	c.EstimatedSeconds = 3600
+	p, err := Compile(s, []Decision{c, b, a}, nil, instant, 1)
+	if err != nil {
+		t.Fatal(err)
+	}
+	q, err := Compile(s, []Decision{a, c, b}, nil, instant, 1)
+	if err != nil || !reflect.DeepEqual(p, q) {
+		t.Fatal("input ordering changed deterministic plan", err)
+	}
+	if len(p.Slots) != 3 || !p.Slots[0].Start.Equal(instant.Add(time.Hour)) || !p.Slots[2].Start.Equal(instant.Add(3*time.Hour)) {
+		t.Fatalf("slots=%+v", p.Slots)
+	}
+	for i, v := range p.Slots {
+		if i > 0 && v.Start.Before(p.Slots[i-1].End) {
+			t.Fatal("cross-org overlap")
+		}
+		for _, r := range s.Rest {
+			if v.Start.Before(r.End) && v.End.After(r.Start) {
+				t.Fatal("rest consumed")
+			}
+		}
+	}
+	if _, err := Compile(s, []Decision{a, a}, nil, instant, 1); err == nil {
+		t.Fatal("duplicate identity accepted")
+	}
+}
+func TestPlannerHoldsAndBoundaries(t *testing.T) {
+	for _, tc := range []struct {
+		name string
+		edit func(*Settings, *Decision)
+		want string
+	}{
+		{"empty", func(s *Settings, d *Decision) { s.Windows = nil }, "NO_COHERENT_WINDOW"},
+		{"notready", func(s *Settings, d *Decision) { d.Ready = false }, "NOT_READY"},
+		{"coherence", func(s *Settings, d *Decision) { d.EstimatedSeconds = 7200 }, "NO_COHERENT_WINDOW"},
+		{"deadline", func(s *Settings, d *Decision) { d.Deadline = instant.Add(time.Hour + time.Minute) }, "NO_COHERENT_WINDOW"},
+		{"briefing", func(s *Settings, d *Decision) {
+			d.Class = "BRIEFING"
+			d.Earliest = instant.Add(time.Hour + time.Second)
+		}, "NO_COHERENT_WINDOW"},
+	} {
+		t.Run(tc.name, func(t *testing.T) {
+			s, d := settings(), decision("d", alpha)
+			tc.edit(&s, &d)
+			p, err := Compile(s, []Decision{d}, nil, instant, 1)
+			if err != nil || len(p.Slots) != 0 || len(p.Held) != 1 || p.Held[0].Reason != tc.want {
+				t.Fatalf("%+v %v", p, err)
+			}
+		})
+	}
+	s := settings()
+	s.Policy.MaxPrepared = 1
+	p, _ := Compile(s, []Decision{decision("a", alpha), decision("b", beta)}, nil, instant, 1)
+	if p.Held[0].Reason != "PREPARATION_BUFFER_FULL" {
+		t.Fatal(p)
+	}
+	s.Windows = append(s.Windows, s.Windows[0])
+	if s.Validate() == nil {
+		t.Fatal("overlap accepted")
+	}
+	s = settings()
+	s.Policy.RestExceptions = []string{"ARTIFACT_REVIEW"}
+	if s.Validate() == nil {
+		t.Fatal("ordinary review admitted as rest exception")
+	}
+}
+func TestDSTRequiresExplicitInstants(t *testing.T) {
+	s := settings()
+	s.Timezone = "Europe/London"
+	a, _ := time.Parse(time.RFC3339, "2026-10-25T01:15:00+01:00")
+	b, _ := time.Parse(time.RFC3339, "2026-10-25T01:15:00Z")
+	s.ValidUntil = b.Add(24 * time.Hour)
+	s.Rest = nil
+	s.Windows = []Window{{"first", a, a.Add(30 * time.Minute)}, {"second", b, b.Add(30 * time.Minute)}}
+	p, err := Compile(s, []Decision{decision("a", alpha), decision("b", beta)}, nil, a.Add(-time.Minute), 1)
+	if err != nil || len(p.Slots) != 2 || p.Slots[1].Start.Sub(p.Slots[0].Start) != time.Hour {
+		t.Fatalf("DST ambiguity %+v %v", p, err)
+	}
+	var w Window
+	if Decode([]byte(`{"id":"x","start":"2026-10-25T01:15:00","end":"2026-10-25T02:00:00"}`), &w) == nil {
+		t.Fatal("unqualified wall clock accepted")
+	}
+}
+func TestRestSuppressionDeferralAndEligibility(t *testing.T) {
+	s := settings()
+	d := decision("d", alpha)
+	d.Class = "EXCEPTION"
+	s.Policy.WindowExceptions = []string{"EXCEPTION"}
+	p, _ := Compile(s, []Decision{d}, nil, instant, 1)
+	p.State = "RATIFIED"
+	if Eligible(s, p, d, instant.Add(2*time.Hour)) {
+		t.Fatal("default rest interrupted")
+	}
+	s.Policy.RestExceptions = []string{"EXCEPTION"}
+	if !Eligible(s, p, d, instant.Add(2*time.Hour)) {
+		t.Fatal("explicit rest exception ignored")
+	}
+	p.Held = []Held{{d.ID, "DECLINED"}}
+	if Eligible(s, p, d, instant.Add(2*time.Hour)) {
+		t.Fatal("decline resurfaced as emergency")
+	}
+	p, _ = Compile(s, []Decision{d}, []Correction{{DecisionID: d.ID, Revision: 1, Kind: "DEFER", Until: instant.Add(3 * time.Hour)}}, instant, 1)
+	p.State = "RATIFIED"
+	if Eligible(s, p, d, instant.Add(2*time.Hour)) {
+		t.Fatal("defer ignored by exception")
+	}
+	d.Class = "MISSING_INFORMATION"
+	p, _ = Compile(s, []Decision{d}, []Correction{{Kind: "SUPPRESS", Scope: alpha, QuestionKey: d.QuestionKey, EvidenceDigest: d.EvidenceDigest}}, instant, 1)
+	if len(p.Held) != 1 || p.Held[0].Reason != "DURABLE_ANSWER" {
+		t.Fatal(p)
+	}
+	d.Class = "ARTIFACT_REVIEW"
+	p, _ = Compile(s, []Decision{d}, []Correction{{Kind: "SUPPRESS", Scope: alpha, QuestionKey: d.QuestionKey, EvidenceDigest: d.EvidenceDigest}}, instant, 1)
+	if len(p.Slots) != 1 {
+		t.Fatal("informational answer suppressed mandatory review")
+	}
+}
+func TestDurableRevisionsCorrectionAndShiftAccounting(t *testing.T) {
+	s := setup(t)
+	d := decision("d", alpha)
+	if err := s.PutDecision(d, instant); err != nil {
+		t.Fatal(err)
+	}
+	p := planOf(t, call(t, s, request("plan.propose", "propose", map[string]any{"expected_revision": 0}), instant))
+	call(t, s, request("plan.ratify", "ratify", ref(p)), instant)
+	call(t, s, request("plan.correct", "defer", CorrectRequest{PlanRef: ref(p), Correction: Correction{DecisionID: d.ID, Revision: 1, Kind: "DEFER", Until: instant.Add(3 * time.Hour), Reason: "Meeting with a customer"}}), instant)
+	st, _ := s.Snapshot()
+	if st.Plan.State != "PROPOSED" || st.Plan.Revision != 2 {
+		t.Fatal("correction not recompiled")
+	}
+	call(t, s, request("plan.ratify", "ratify2", ref(*st.Plan)), instant)
+	st, _ = s.Snapshot()
+	if st.RatifiedShifts != 1 {
+		t.Fatal("revision inflated shifts")
+	}
+	d.Revision++
+	d.EvidenceDigest = strings.Repeat("b", 64)
+	if err := s.PutDecision(d, instant); err != nil {
+		t.Fatal(err)
+	}
+	if v := s.Handle("mac", request("plan.ratify", "old-ref", ref(p)), instant, nil); v.Error != ErrConflict.Error() {
+		t.Fatal("stale ratification", v)
+	}
+	restarted := Store{Root: s.Root}
+	after, err := restarted.Snapshot()
+	if err != nil || after.Epoch != st.Epoch || after.Plan.State != "STALE" || len(after.Corrections) != 1 {
+		t.Fatal("restart lost state", err)
+	}
+}
+func TestDeviceScopesRevocationAndUnknownMethods(t *testing.T) {
+	s := setup(t)
+	d := device()
+	d.ID = "limited"
+	d.Scopes = []Scope{alpha}
+	d.Capabilities = []string{"read", "plan"}
+	if err := s.Enroll(d, instant); err != nil {
+		t.Fatal(err)
+	}
+	for _, v := range []Decision{decision("a", alpha), decision("b", beta)} {
+		if err := s.PutDecision(v, instant); err != nil {
+			t.Fatal(err)
+		}
+	}
+	r := s.Handle("limited", request("work.list", "", struct{}{}), instant, nil)
+	if r.Error != "" || bytes.Contains(r.Result, []byte("org-b")) {
+		t.Fatal("cross-org projection", r)
+	}
+	for _, m := range []string{"plan.get", "terminal.activate", "debug.inject", "lifecycle.endpoint.register"} {
+		if v := s.Handle("limited", request(m, "x", struct{}{}), instant, nil); v.Error != ErrDenied.Error() {
+			t.Fatal("allowlist", m, v)
+		}
+	}
+	if err := s.Revoke("mac", instant); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.Revoke("mac", instant); err != nil {
+		t.Fatal("revoke not idempotent")
+	}
+	if r := s.Handle("mac", request("hello", "", struct{}{}), instant, nil); r.Error != ErrDenied.Error() {
+		t.Fatal("revocation", r)
+	}
+	if r := s.Handle("limited", request("hello", "", struct{}{}), d.ExpiresAt, nil); r.Error != ErrDenied.Error() {
+		t.Fatal("expiry", r)
+	}
+}
+func TestOperationsReplayConflictAndCrashReconciliation(t *testing.T) {
+	s := setup(t)
+	var effects atomic.Int32
+	backend := func(d Device, r Request, recovering bool, _ func(string) (Operation, bool)) (any, error) {
+		if recovering {
+			return map[string]any{"receipt": "already-observed"}, nil
+		}
+		effects.Add(1)
+		return map[string]any{"receipt": "observed"}, nil
+	}
+	r := request("change.submit", "submit", map[string]any{"proposal_id": "p"})
+	first := s.Handle("mac", r, instant, backend)
+	if first.Error != "" {
+		t.Fatal(first)
+	}
+	second := (Store{Root: s.Root}).Handle("mac", r, instant, backend)
+	if !bytes.Equal(first.Result, second.Result) || effects.Load() != 1 {
+		t.Fatal("duplicate effect")
+	}
+	r.Params = json.RawMessage(`{"proposal_id":"different"}`)
+	if got := s.Handle("mac", r, instant, backend); got.Error != ErrConflict.Error() {
+		t.Fatal("key collision", got)
+	}
+	crash := request("change.submit", "crash", struct{}{})
+	func() {
+		defer func() {
+			if recover() == nil {
+				t.Fatal("did not simulate crash")
+			}
+		}()
+		s.Handle("mac", crash, instant, func(Device, Request, bool, func(string) (Operation, bool)) (any, error) {
+			effects.Add(1)
+			panic("lost after provider commit")
+		})
+	}()
+	got := (Store{Root: s.Root}).Handle("mac", crash, instant, backend)
+	if got.Error != "" || effects.Load() != 2 || !bytes.Contains(got.Result, []byte("already-observed")) {
+		t.Fatal("crash repeated an effect", got)
+	}
+	private := s.Handle("mac", request("meeting.import", "failure", struct{}{}), instant, func(Device, Request, bool, func(string) (Operation, bool)) (any, error) {
+		return nil, errors.New("open /private/secret: token ABC")
+	})
+	if private.Error != "operator.backend_unavailable" {
+		t.Fatal("diagnostic leak", private)
+	}
+}
+func TestTwoClientsSerializeRatificationAndSubmission(t *testing.T) {
+	s := setup(t)
+	d := device()
+	d.ID = "second"
+	if err := s.Enroll(d, instant); err != nil {
+		t.Fatal(err)
+	}
+	var wg sync.WaitGroup
+	var success atomic.Int32
+	for _, id := range []string{"mac", "second"} {
+		wg.Add(1)
+		go func(id string) {
+			defer wg.Done()
+			r := s.Handle(id, request("plan.propose", "proposal", map[string]any{"expected_revision": 0}), instant, nil)
+			if r.Error == "" {
+				success.Add(1)
+			} else if r.Error != ErrConflict.Error() {
+				t.Error(r.Error)
+			}
+		}(id)
+	}
+	wg.Wait()
+	if success.Load() != 1 {
+		t.Fatal("two proposals won same revision")
+	}
+	var calls atomic.Int32
+	backend := func(Device, Request, bool, func(string) (Operation, bool)) (any, error) {
+		calls.Add(1)
+		return true, nil
+	}
+	for range 8 {
+		wg.Add(1)
+		go func() {
+			defer wg.Done()
+			v := s.Handle("mac", request("change.submit", "one", struct{}{}), instant, backend)
+			if v.Error != "" {
+				t.Error(v.Error)
+			}
+		}()
+	}
+	wg.Wait()
+	if calls.Load() != 1 {
+		t.Fatal("concurrent duplicate submission")
+	}
+}
+func TestCursorResetPermissionsAndFrames(t *testing.T) {
+	s := setup(t)
+	st, _ := s.Snapshot()
+	r := call(t, s, request("events.list", "", map[string]any{"epoch": st.Epoch, "after": 0, "limit": 1}), instant)
+	if !bytes.Contains(r.Result, []byte(`"cursor":1`)) {
+		t.Fatal(r)
+	}
+	for _, epoch := range []string{"other", ""} {
+		v := s.Handle("mac", request("events.list", "", map[string]any{"epoch": epoch, "after": 0, "limit": 1}), instant, nil)
+		if v.Error != "operator.snapshot_required" {
+			t.Fatal(v)
+		}
+	}
+	if err := os.Chmod(filepath.Join(s.Root, "operator", "state.json"), 0644); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.Snapshot(); err == nil {
+		t.Fatal("world readable store accepted")
+	}
+	var in, out bytes.Buffer
+	b, _ := json.Marshal(request("hello", "", struct{}{}))
+	if err := WriteFrame(&in, b); err != nil {
+		t.Fatal(err)
+	}
+	if err := Serve(&in, &out, func(r Request) Reply {
+		return Reply{Version: 1, RequestID: r.RequestID, Result: json.RawMessage(`{"ok":true}`)}
+	}); err != nil {
+		t.Fatal(err)
+	}
+	got, err := ReadFrame(&out)
+	if err != nil || !bytes.Contains(got, []byte(`"ok":true`)) {
+		t.Fatal(string(got), err)
+	}
+	var header [4]byte
+	binary.BigEndian.PutUint32(header[:], MaxFrameBytes+1)
+	if _, err := ReadFrame(bytes.NewReader(header[:])); err == nil {
+		t.Fatal("oversized frame")
+	}
+	if _, err := ReadFrame(bytes.NewReader([]byte{0, 0, 0, 4, 1})); err == nil {
+		t.Fatal("partial frame")
+	}
+	if Decode([]byte(`{"version":1,"device_id":"victim"}`), &Request{}) == nil {
+		t.Fatal("client-selected identity")
+	}
+}
diff --git a/internal/operator/plan.go b/internal/operator/plan.go
new file mode 100644
index 0000000..65f4f9f
--- /dev/null
+++ b/internal/operator/plan.go
@@ -0,0 +1,371 @@
+// Package operator owns the human attention plan and enrolled remote clients.
+// Scheduling never authorizes the work or the external effects being reviewed.
+package operator
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"encoding/json"
+	"errors"
+	"sort"
+	"strings"
+	"time"
+)
+
+var ErrInvalid = errors.New("operator.invalid")
+var ErrConflict = errors.New("operator.revision_conflict")
+var ErrDenied = errors.New("operator.denied")
+
+type Scope struct {
+	Organization string `json:"organization_id"`
+	Project      string `json:"project_id"`
+}
+
+func (s Scope) Valid() bool { return ID(s.Organization) && ID(s.Project) }
+func (s Scope) Key() string { return s.Organization + "/" + s.Project }
+func ID(s string) bool {
+	if len(s) == 0 || len(s) > 128 {
+		return false
+	}
+	for _, c := range s {
+		if !(c >= 'a' && c <= 'z' || c >= 'A' && c <= 'Z' || c >= '0' && c <= '9' || c == '_' || c == '-') {
+			return false
+		}
+	}
+	return true
+}
+func Digest(v any) string {
+	b, _ := json.Marshal(v)
+	h := sha256.Sum256(b)
+	return hex.EncodeToString(h[:])
+}
+func validDigest(s string) bool { _, err := hex.DecodeString(s); return len(s) == 64 && err == nil }
+
+type Window struct {
+	ID    string    `json:"id"`
+	Start time.Time `json:"start"`
+	End   time.Time `json:"end"`
+}
+type Policy struct {
+	WindowExceptions []string `json:"window_exceptions"`
+	RestExceptions   []string `json:"rest_exceptions"`
+	MaxPrepared      int      `json:"max_prepared"`
+}
+type Settings struct {
+	OperatorID         string    `json:"operator_id"`
+	ShiftID            string    `json:"shift_id"`
+	Revision           uint64    `json:"revision"`
+	Timezone           string    `json:"timezone"`
+	AvailabilitySource string    `json:"availability_source"`
+	ValidUntil         time.Time `json:"valid_until"`
+	Projects           []Scope   `json:"projects"`
+	Windows            []Window  `json:"windows"`
+	Rest               []Window  `json:"rest"`
+	Policy             Policy    `json:"policy"`
+}
+
+func (s Settings) Validate() error {
+	if !ID(s.OperatorID) || !ID(s.ShiftID) || s.Revision == 0 || s.ValidUntil.IsZero() || len(s.Projects) == 0 || len(s.Projects) > 128 || len(s.Windows) > 512 || len(s.Rest) > 512 || s.Policy.MaxPrepared < 1 || s.Policy.MaxPrepared > 500 {
+		return ErrInvalid
+	}
+	if _, err := time.LoadLocation(s.Timezone); err != nil {
+		return ErrInvalid
+	}
+	if s.AvailabilitySource != "DECLARED" && s.AvailabilitySource != "AUTHORIZED_FREE_BUSY" {
+		return ErrInvalid
+	}
+	seen := map[Scope]bool{}
+	for _, p := range s.Projects {
+		if !p.Valid() || seen[p] {
+			return ErrInvalid
+		}
+		seen[p] = true
+	}
+	for _, windows := range [][]Window{s.Windows, s.Rest} {
+		ids := map[string]bool{}
+		for _, w := range windows {
+			if !ID(w.ID) || ids[w.ID] || w.Start.IsZero() || !w.End.After(w.Start) || w.End.After(s.ValidUntil) {
+				return ErrInvalid
+			}
+			ids[w.ID] = true
+		}
+	}
+	ws := append([]Window(nil), s.Windows...)
+	sort.Slice(ws, func(i, j int) bool { return ws[i].Start.Before(ws[j].Start) })
+	for i := 1; i < len(ws); i++ {
+		if ws[i].Start.Before(ws[i-1].End) {
+			return ErrInvalid
+		}
+	}
+	for _, classes := range [][]string{s.Policy.WindowExceptions, s.Policy.RestExceptions} {
+		seen := map[string]bool{}
+		for _, c := range classes {
+			if !exception(c) || seen[c] {
+				return ErrInvalid
+			}
+			seen[c] = true
+		}
+	}
+	return nil
+}
+func exception(s string) bool { return s == "EXCEPTION" || s == "BLOCKED_REPAIR" || s == "UNCERTAINTY" }
+func contains(values []string, v string) bool {
+	for _, x := range values {
+		if x == v {
+			return true
+		}
+	}
+	return false
+}
+func AllowedScope(scopes []Scope, s Scope) bool {
+	for _, v := range scopes {
+		if v == s {
+			return true
+		}
+	}
+	return false
+}
+
+type Decision struct {
+	ID               string    `json:"id"`
+	Scope            Scope     `json:"scope"`
+	WorkID           string    `json:"work_id"`
+	Revision         uint64    `json:"revision"`
+	EvidenceDigest   string    `json:"evidence_digest"`
+	Title            string    `json:"title"`
+	Recommendation   string    `json:"recommendation"`
+	Consequence      string    `json:"consequence"`
+	Class            string    `json:"class"`
+	QuestionKey      string    `json:"question_key"`
+	Ready            bool      `json:"ready"`
+	Earliest         time.Time `json:"earliest"`
+	Deadline         time.Time `json:"deadline,omitempty"`
+	EstimatedSeconds int       `json:"estimated_seconds"`
+	Priority         int       `json:"priority"`
+	Resolved         bool      `json:"resolved"`
+}
+
+func (d Decision) Validate() error {
+	if !ID(d.ID) || !d.Scope.Valid() || !ID(d.WorkID) || d.Revision == 0 || !validDigest(d.EvidenceDigest) || strings.TrimSpace(d.Title) == "" || len(d.Title) > 512 || len(d.Recommendation) > 4096 || len(d.Consequence) > 4096 || d.Recommendation == "" || d.Consequence == "" || d.EstimatedSeconds < 1 || d.EstimatedSeconds > 86400 || d.Priority < 0 || d.Priority > 100 || !ID(d.QuestionKey) {
+		return ErrInvalid
+	}
+	if !contains([]string{"BRIEFING", "MISSING_INFORMATION", "ARTIFACT_REVIEW", "COMPARISON", "CONFIRMATION", "EXCEPTION", "BLOCKED_REPAIR", "UNCERTAINTY"}, d.Class) {
+		return ErrInvalid
+	}
+	return nil
+}
+
+type Correction struct {
+	EvidenceDigest string    `json:"evidence_digest"`
+	DecisionID     string    `json:"decision_id"`
+	Revision       uint64    `json:"decision_revision"`
+	Kind           string    `json:"kind"`
+	Until          time.Time `json:"until,omitempty"`
+	Reason         string    `json:"reason"`
+	Scope          Scope     `json:"scope"`
+	QuestionKey    string    `json:"question_key"`
+	Priority       *int      `json:"priority,omitempty"`
+}
+type Slot struct {
+	Decision Decision  `json:"decision"`
+	WindowID string    `json:"window_id"`
+	Start    time.Time `json:"start"`
+	End      time.Time `json:"end"`
+}
+type Held struct {
+	DecisionID string `json:"decision_id"`
+	Reason     string `json:"reason"`
+}
+type Plan struct {
+	ID               string     `json:"id"`
+	Revision         uint64     `json:"revision"`
+	InputDigest      string     `json:"input_digest"`
+	State            string     `json:"state"`
+	CompiledAt       time.Time  `json:"compiled_at"`
+	RatifiedAt       *time.Time `json:"ratified_at,omitempty"`
+	SettingsRevision uint64     `json:"settings_revision"`
+	Slots            []Slot     `json:"slots"`
+	Held             []Held     `json:"held"`
+}
+
+func inputDigest(s Settings, ds []Decision, cs []Correction) string {
+	ds = append([]Decision(nil), ds...)
+	sort.Slice(ds, func(i, j int) bool { return ds[i].ID < ds[j].ID })
+	return Digest(struct {
+		Settings    Settings
+		Decisions   []Decision
+		Corrections []Correction
+	}{s, ds, cs})
+}
+func Compile(s Settings, decisions []Decision, corrections []Correction, at time.Time, revision uint64) (Plan, error) {
+	if s.Validate() != nil || at.IsZero() || !s.ValidUntil.After(at) || revision == 0 {
+		return Plan{}, ErrInvalid
+	}
+	ds := append([]Decision(nil), decisions...)
+	seen := map[string]bool{}
+	for _, d := range ds {
+		if d.Validate() != nil || seen[d.ID] || !AllowedScope(s.Projects, d.Scope) {
+			return Plan{}, ErrInvalid
+		}
+		seen[d.ID] = true
+	}
+	for i := range ds {
+		for _, c := range corrections {
+			if c.Kind == "PRIORITY" && c.DecisionID == ds[i].ID && c.Revision == ds[i].Revision && c.Priority != nil {
+				ds[i].Priority = *c.Priority
+			}
+		}
+	}
+	sort.Slice(ds, func(i, j int) bool {
+		a, b := ds[i], ds[j]
+		if (a.Class == "BRIEFING") != (b.Class == "BRIEFING") {
+			return a.Class == "BRIEFING"
+		}
+		if a.Priority != b.Priority {
+			return a.Priority > b.Priority
+		}
+		if a.Deadline != b.Deadline {
+			if a.Deadline.IsZero() {
+				return false
+			}
+			if b.Deadline.IsZero() {
+				return true
+			}
+			return a.Deadline.Before(b.Deadline)
+		}
+		return a.ID < b.ID
+	})
+	p := Plan{Revision: revision, InputDigest: inputDigest(s, decisions, corrections), State: "PROPOSED", CompiledAt: at.UTC(), SettingsRevision: s.Revision, Slots: []Slot{}, Held: []Held{}}
+	ws := append([]Window(nil), s.Windows...)
+	sort.Slice(ws, func(i, j int) bool { return ws[i].Start.Before(ws[j].Start) })
+	rests := append([]Window(nil), s.Rest...)
+	sort.Slice(rests, func(i, j int) bool { return rests[i].Start.Before(rests[j].Start) })
+	for _, d := range ds {
+		if d.Resolved {
+			continue
+		}
+		reason := ""
+		earliest := at
+		if d.Earliest.After(earliest) {
+			earliest = d.Earliest
+		}
+		for _, c := range corrections {
+			if c.Kind == "SUPPRESS" && c.EvidenceDigest == d.EvidenceDigest && d.Class == "MISSING_INFORMATION" && c.Scope == d.Scope && c.QuestionKey == d.QuestionKey {
+				reason = "DURABLE_ANSWER"
+			}
+			if c.DecisionID == d.ID && c.Revision == d.Revision {
+				if c.Kind == "DECLINE" {
+					reason = "DECLINED"
+				}
+				if c.Kind == "DEFER" && c.Until.After(earliest) {
+					earliest = c.Until
+					d.Earliest = c.Until
+				}
+			}
+		}
+		if reason == "" && !d.Ready {
+			reason = "NOT_READY"
+		}
+		if reason == "" && len(p.Slots) >= s.Policy.MaxPrepared {
+			reason = "PREPARATION_BUFFER_FULL"
+		}
+		if reason != "" {
+			p.Held = append(p.Held, Held{d.ID, reason})
+			continue
+		}
+		placed := false
+		for _, w := range ws {
+			start := w.Start
+			if earliest.After(start) {
+				start = earliest
+			}
+			occupied := append([]Window(nil), rests...)
+			for _, slot := range p.Slots {
+				occupied = append(occupied, Window{Start: slot.Start, End: slot.End})
+			}
+			sort.Slice(occupied, func(i, j int) bool { return occupied[i].Start.Before(occupied[j].Start) })
+			duration := time.Duration(d.EstimatedSeconds) * time.Second
+			for _, o := range occupied {
+				if start.Before(o.End) && start.Add(duration).After(o.Start) {
+					start = o.End
+				}
+			}
+			// Briefings belong to a declared shift boundary, never a gap later in a window.
+			if d.Class == "BRIEFING" && !start.Equal(w.Start) {
+				continue
+			}
+			end := start.Add(duration)
+			if start.Before(w.Start) || end.After(w.End) || (!d.Deadline.IsZero() && end.After(d.Deadline)) {
+				continue
+			}
+			p.Slots = append(p.Slots, Slot{d, w.ID, start, end})
+			placed = true
+			break
+		}
+		if !placed {
+			p.Held = append(p.Held, Held{d.ID, "NO_COHERENT_WINDOW"})
+		}
+	}
+	sort.Slice(p.Slots, func(i, j int) bool { return p.Slots[i].Start.Before(p.Slots[j].Start) })
+	p.ID = "plan_" + Digest(struct {
+		Digest   string
+		At       time.Time
+		Revision uint64
+	}{p.InputDigest, p.CompiledAt, revision})[:24]
+	return p, nil
+}
+
+// Eligible is for unsolicited presentation; on-demand inspection is separate.
+func Eligible(s Settings, p Plan, d Decision, now time.Time) bool {
+	if now.Before(p.CompiledAt) || p.State != "RATIFIED" || p.SettingsRevision != s.Revision || !now.Before(s.ValidUntil) || d.Resolved || !d.Ready || now.Before(d.Earliest) {
+		return false
+	}
+	if !d.Deadline.IsZero() && !now.Before(d.Deadline) {
+		return false
+	}
+	for _, held := range p.Held {
+		if held.DecisionID == d.ID {
+			return false
+		}
+	}
+	var planned *Slot
+	for i := range p.Slots {
+		if p.Slots[i].Decision.ID == d.ID && p.Slots[i].Decision.Revision == d.Revision {
+			planned = &p.Slots[i]
+			break
+		}
+	}
+	if planned == nil || now.Before(planned.Decision.Earliest) {
+		return false
+	}
+	inRest := false
+	for _, r := range s.Rest {
+		if !now.Before(r.Start) && now.Before(r.End) {
+			inRest = true
+		}
+	}
+	if inRest {
+		return contains(s.Policy.RestExceptions, d.Class)
+	}
+	for _, slot := range p.Slots {
+		if slot.Decision.ID == d.ID && slot.Decision.Revision == d.Revision && !now.Before(slot.Start) && now.Before(slot.End) {
+			return true
+		}
+	}
+	return contains(s.Policy.WindowExceptions, d.Class)
+}
+
+func normalizeSettings(s *Settings) {
+	if s.Windows == nil {
+		s.Windows = []Window{}
+	}
+	if s.Rest == nil {
+		s.Rest = []Window{}
+	}
+	if s.Policy.WindowExceptions == nil {
+		s.Policy.WindowExceptions = []string{}
+	}
+	if s.Policy.RestExceptions == nil {
+		s.Policy.RestExceptions = []string{}
+	}
+}
diff --git a/internal/operator/protocol.go b/internal/operator/protocol.go
new file mode 100644
index 0000000..69d7cb3
--- /dev/null
+++ b/internal/operator/protocol.go
@@ -0,0 +1,127 @@
+package operator
+
+import (
+	"encoding/binary"
+	"encoding/json"
+	"errors"
+	"io"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
+)
+
+const MaxFrameBytes = 1 << 20
+
+// AvailabilityChange edits the one enrolled operator calendar. Clients cannot
+// add organization scopes or claim a calendar integration through this method.
+type AvailabilityChange struct {
+	ExpectedRevision uint64    `json:"expected_revision"`
+	ShiftID          string    `json:"shift_id"`
+	Timezone         string    `json:"timezone"`
+	ValidUntil       time.Time `json:"valid_until"`
+	Windows          []Window  `json:"windows"`
+	Rest             []Window  `json:"rest"`
+	Policy           Policy    `json:"policy"`
+}
+
+// GatewayRequest is host-local only. The SSH forced command selects DeviceID;
+// the remote Request deliberately has no device or runtime-root field.
+type GatewayRequest struct {
+	DeviceID string  `json:"device_id"`
+	Request  Request `json:"request"`
+}
+type MeetingRef struct {
+	Scope     Scope  `json:"scope"`
+	MeetingID string `json:"meeting_id"`
+}
+type ImportRequest struct {
+	Artifact meetings.AdmitTranscriptRequest `json:"artifact"`
+	SHA256   string                          `json:"sha256"`
+}
+type DecideRequest struct {
+	MeetingRef
+	InterpretationID string               `json:"interpretation_id"`
+	ActionID         string               `json:"action_id"`
+	ArtifactSHA256   string               `json:"artifact_sha256"`
+	State            meetings.ActionState `json:"state"`
+}
+type ChangeRef struct {
+	Scope      Scope  `json:"scope"`
+	ProposalID string `json:"proposal_id"`
+}
+type AuthorizeRequest struct {
+	ChangeRef
+	Observation  meetings.DocumentChangeObservation `json:"observation"`
+	Confirmation meetings.SubmissionConfirmation    `json:"confirmation"`
+}
+type AuthorizationResult struct {
+	Result               meetings.DocumentChangeAuthorizationResult `json:"result"`
+	ReviewedBaseRevision string                                     `json:"reviewed_base_revision"`
+}
+type SubmitRequest struct {
+	ChangeRef
+	AuthorizationOperationID string `json:"authorization_operation_id"`
+}
+
+// Serve processes one bounded request at a time. Backpressure never accumulates
+// an unbounded queue and a dropped channel never owns the lifetime of work.
+// The deployment adapter supplies read/write deadlines (SSH idle timeout).
+func Serve(in io.Reader, out io.Writer, dispatch func(Request) Reply) error {
+	for {
+		b, err := ReadFrame(in)
+		if err == io.EOF {
+			return nil
+		}
+		if err != nil {
+			return err
+		}
+		var r Request
+		if Decode(b, &r) != nil {
+			return errors.New("operator.invalid_request")
+		}
+		reply := dispatch(r)
+		encoded, err := json.Marshal(reply)
+		if err != nil {
+			return err
+		}
+		if len(encoded) > MaxFrameBytes {
+			encoded, _ = json.Marshal(Reply{Version: 1, RequestID: r.RequestID, Error: "operator.response_limit"})
+		}
+		if err := WriteFrame(out, encoded); err != nil {
+			return err
+		}
+	}
+}
+func ReadFrame(r io.Reader) ([]byte, error) {
+	var size [4]byte
+	if _, err := io.ReadFull(r, size[:]); err != nil {
+		return nil, err
+	}
+	n := binary.BigEndian.Uint32(size[:])
+	if n == 0 || n > MaxFrameBytes {
+		return nil, errors.New("operator.invalid_frame")
+	}
+	b := make([]byte, n)
+	_, err := io.ReadFull(r, b)
+	return b, err
+}
+func WriteFrame(w io.Writer, b []byte) error {
+	if len(b) == 0 || len(b) > MaxFrameBytes {
+		return errors.New("operator.invalid_frame")
+	}
+	var size [4]byte
+	binary.BigEndian.PutUint32(size[:], uint32(len(b)))
+	for _, part := range [][]byte{size[:], b} {
+		for len(part) > 0 {
+			n, err := w.Write(part)
+			if err != nil {
+				return err
+			}
+			if n <= 0 {
+				return io.ErrShortWrite
+			}
+			part = part[n:]
+		}
+	}
+	return nil
+}
diff --git a/internal/operator/protocol_test.go b/internal/operator/protocol_test.go
new file mode 100644
index 0000000..ccaa325
--- /dev/null
+++ b/internal/operator/protocol_test.go
@@ -0,0 +1,172 @@
+package operator
+
+import (
+	"encoding/json"
+	"os"
+	"path/filepath"
+	"testing"
+	"time"
+
+	"github.com/santhosh-tekuri/jsonschema/v6"
+)
+
+func protocolCompiler(t *testing.T) *jsonschema.Compiler {
+	t.Helper()
+	c := jsonschema.NewCompiler()
+	c.AssertFormat()
+	for _, name := range []string{"operator-v1.schema.json", "meeting-v1.schema.json", "document-change-v1.schema.json"} {
+		b, err := os.ReadFile(filepath.Join("..", "..", "protocol", name))
+		if err != nil {
+			t.Fatal(err)
+		}
+		var v any
+		if err := json.Unmarshal(b, &v); err != nil {
+			t.Fatal(err)
+		}
+		if err := c.AddResource("https://zero.employee/protocol/"+name, v); err != nil {
+			t.Fatal(err)
+		}
+	}
+	return c
+}
+func TestProtocolFixturesAndRuntimePlanConform(t *testing.T) {
+	c := protocolCompiler(t)
+	for _, tc := range []struct {
+		file, def string
+		target    any
+	}{
+		{"hello-request.json", "request", &Request{}}, {"propose-request.json", "request", &Request{}}, {"import-request.json", "request", &Request{}}, {"submit-request.json", "request", &Request{}},
+		{"settings.json", "settings", &Settings{}}, {"device.json", "device", &Device{}}, {"decision.json", "decision", &Decision{}},
+	} {
+		t.Run(tc.file, func(t *testing.T) {
+			b, err := os.ReadFile(filepath.Join("..", "..", "protocol", "fixtures", "operator-v1", tc.file))
+			if err != nil {
+				t.Fatal(err)
+			}
+			var v any
+			if err := json.Unmarshal(b, &v); err != nil {
+				t.Fatal(err)
+			}
+			schema, err := c.Compile("https://zero.employee/protocol/operator-v1.schema.json#/$defs/" + tc.def)
+			if err != nil {
+				t.Fatal(err)
+			}
+			if err := schema.Validate(v); err != nil {
+				t.Fatal(err)
+			}
+			if Decode(b, tc.target) != nil {
+				t.Fatal("Go/schema disagreement")
+			}
+		})
+	}
+	p, err := Compile(settings(), []Decision{decision("a", alpha)}, nil, instant, 1)
+	if err != nil {
+		t.Fatal(err)
+	}
+	b, _ := json.Marshal(p)
+	var v any
+	_ = json.Unmarshal(b, &v)
+	schema, err := c.Compile("https://zero.employee/protocol/operator-v1.schema.json#/$defs/plan")
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := schema.Validate(v); err != nil {
+		t.Fatal("runtime plan violates app schema", err)
+	}
+	schema, err = c.Compile("https://zero.employee/protocol/operator-v1.schema.json")
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, raw := range []string{`{"version":1,"request_id":"x","method":"terminal.activate","params":{}}`, `{"version":1,"request_id":"x","method":"hello","device_id":"victim","params":{}}`, `{"version":1,"request_id":"x","method":"change.submit","operation_id":"s","params":{"scope":{"organization_id":"a","project_id":"b"},"proposal_id":"proposal_gateway0123456789","authorization_operation_id":"a","github_subject_id":123}}`} {
+		var v any
+		_ = json.Unmarshal([]byte(raw), &v)
+		if schema.Validate(v) == nil {
+			t.Fatal("schema allowed privileged input", raw)
+		}
+	}
+}
+func TestEligibilityExpiresAtRestBoundaryAndNextShiftStartsFresh(t *testing.T) {
+	s := setup(t)
+	d := decision("d", alpha)
+	if err := s.PutDecision(d, instant); err != nil {
+		t.Fatal(err)
+	}
+	p, err := s.Prepare(instant)
+	if err != nil {
+		t.Fatal(err)
+	}
+	call(t, s, request("plan.ratify", "ratify", ref(p)), instant)
+	r := call(t, s, request("plan.get", "", struct{}{}), instant.Add(2*time.Hour-time.Second))
+	var v struct {
+		Expires time.Time `json:"eligibility_expires_at"`
+	}
+	if err := json.Unmarshal(r.Result, &v); err != nil {
+		t.Fatal(err)
+	}
+	if v.Expires.After(instant.Add(2 * time.Hour)) {
+		t.Fatal("late cached presentation can cross rest")
+	}
+	call(t, s, request("plan.shutdown", "shutdown", ref(p)), instant)
+	st, _ := s.Snapshot()
+	if st.Plan.State != "CLOSED" || st.Decisions[d.ID].Resolved {
+		t.Fatal("shutdown approved unfinished work")
+	}
+	next := settings()
+	next.Revision++
+	next.ShiftID = "shift-2"
+	if err := s.Configure(next, instant); err != nil {
+		t.Fatal(err)
+	}
+	q, err := s.Prepare(instant)
+	if err != nil || q.ID == p.ID || q.State != "PROPOSED" {
+		t.Fatal("new shift stuck in old shutdown", q, err)
+	}
+	st, _ = s.Snapshot()
+	if st.Plans[p.ID].State != "CLOSED" {
+		t.Fatal("old plan lost")
+	}
+}
+
+func TestRemoteAvailabilityCorrectionCannotExpandScope(t *testing.T) {
+	s := setup(t)
+	settings := settings()
+	change := AvailabilityChange{ExpectedRevision: 1, ShiftID: "tomorrow", Timezone: settings.Timezone, ValidUntil: settings.ValidUntil, Windows: settings.Windows, Rest: settings.Rest, Policy: settings.Policy}
+	call(t, s, request("availability.update", "calendar", change), instant)
+	st, err := s.Snapshot()
+	if err != nil || st.Settings.Revision != 2 || st.Settings.ShiftID != "tomorrow" || len(st.Settings.Projects) != 2 || st.Plan.State != "PROPOSED" {
+		t.Fatal("availability did not compile", st, err)
+	}
+	if v := s.Handle("mac", request("availability.update", "stale-calendar", change), instant, nil); v.Error != ErrConflict.Error() {
+		t.Fatal("stale availability accepted", v)
+	}
+	b, _ := json.Marshal(change)
+	var p map[string]any
+	_ = json.Unmarshal(b, &p)
+	p["projects"] = []Scope{{Organization: "victim", Project: "private"}}
+	p["expected_revision"] = 2
+	if v := s.Handle("mac", request("availability.update", "expand", p), instant, nil); v.Error != ErrInvalid.Error() {
+		t.Fatal("calendar altered authorization scope", v)
+	}
+}
+
+func TestDurableAnswerDoesNotHideChangedEvidence(t *testing.T) {
+	s := settings()
+	d := decision("d", alpha)
+	d.Class = "MISSING_INFORMATION"
+	c := Correction{Kind: "SUPPRESS", Scope: d.Scope, QuestionKey: d.QuestionKey, EvidenceDigest: d.EvidenceDigest}
+	d.EvidenceDigest = Digest("different relevant facts")
+	d.Revision++
+	p, err := Compile(s, []Decision{d}, []Correction{c}, instant, 1)
+	if err != nil || len(p.Slots) != 1 {
+		t.Fatal("material change silently suppressed", p, err)
+	}
+}
+
+func TestAmbiguousJSONIsRejected(t *testing.T) {
+	for _, b := range [][]byte{[]byte(`{"scope":{"project_id":"safe","project_id":"other"}}`), []byte("{\"method\":\"\xff\"}"), []byte(`{} {}`)} {
+		var v any
+		if Decode(b, &v) == nil {
+			t.Fatalf("ambiguous JSON accepted %q", b)
+		}
+	}
+}
diff --git a/internal/operator/store.go b/internal/operator/store.go
new file mode 100644
index 0000000..53dda21
--- /dev/null
+++ b/internal/operator/store.go
@@ -0,0 +1,653 @@
+package operator
+
+import (
+	"bytes"
+	"crypto/rand"
+	"encoding/hex"
+	"encoding/json"
+	"errors"
+	"io"
+	"os"
+	"path/filepath"
+	"strings"
+	"time"
+	"unicode/utf8"
+)
+
+type Binding struct {
+	Scope           Scope  `json:"scope"`
+	CapsuleID       string `json:"capsule_id"`
+	GitHubSubjectID int64  `json:"github_subject_id"`
+}
+type Device struct {
+	ID           string    `json:"id"`
+	OperatorID   string    `json:"operator_id"`
+	Revision     uint64    `json:"revision"`
+	Revoked      bool      `json:"revoked"`
+	ExpiresAt    time.Time `json:"expires_at"`
+	Scopes       []Scope   `json:"scopes"`
+	Capabilities []string  `json:"capabilities"`
+	Bindings     []Binding `json:"bindings"`
+}
+
+func (d Device) Validate() error {
+	if !ID(d.ID) || !ID(d.OperatorID) || d.Revision == 0 || d.ExpiresAt.IsZero() || len(d.Scopes) == 0 || len(d.Scopes) > 128 {
+		return ErrInvalid
+	}
+	seen := map[Scope]bool{}
+	for _, s := range d.Scopes {
+		if !s.Valid() || seen[s] {
+			return ErrInvalid
+		}
+		seen[s] = true
+	}
+	seenCapabilities := map[string]bool{}
+	for _, c := range d.Capabilities {
+		if seenCapabilities[c] {
+			return ErrInvalid
+		}
+		seenCapabilities[c] = true
+		if !contains([]string{"read", "plan", "intake", "decide", "submit"}, c) {
+			return ErrInvalid
+		}
+	}
+	seen = map[Scope]bool{}
+	for _, b := range d.Bindings {
+		if !AllowedScope(d.Scopes, b.Scope) || !ID(b.CapsuleID) || b.GitHubSubjectID <= 0 || seen[b.Scope] {
+			return ErrInvalid
+		}
+		seen[b.Scope] = true
+	}
+	return nil
+}
+
+type Request struct {
+	Version     int             `json:"version"`
+	RequestID   string          `json:"request_id"`
+	Method      string          `json:"method"`
+	OperationID string          `json:"operation_id,omitempty"`
+	Params      json.RawMessage `json:"params,omitempty"`
+}
+type Reply struct {
+	Version   int             `json:"version"`
+	RequestID string          `json:"request_id"`
+	Result    json.RawMessage `json:"result,omitempty"`
+	Error     string          `json:"error,omitempty"`
+}
+type Operation struct {
+	ID             string          `json:"id"`
+	DeviceID       string          `json:"device_id"`
+	DeviceRevision uint64          `json:"device_revision"`
+	Digest         string          `json:"digest"`
+	Method         string          `json:"method"`
+	State          string          `json:"state"`
+	Result         json.RawMessage `json:"result,omitempty"`
+	Error          string          `json:"error,omitempty"`
+	RecordedAt     time.Time       `json:"recorded_at"`
+}
+type Event struct {
+	Sequence  uint64    `json:"sequence"`
+	Kind      string    `json:"kind"`
+	Reference string    `json:"reference"`
+	At        time.Time `json:"at"`
+}
+type State struct {
+	Version            int                  `json:"version"`
+	Epoch              string               `json:"epoch"`
+	Settings           *Settings            `json:"settings,omitempty"`
+	Devices            map[string]Device    `json:"devices"`
+	Decisions          map[string]Decision  `json:"decisions"`
+	Corrections        []Correction         `json:"corrections"`
+	Plan               *Plan                `json:"plan,omitempty"`
+	Plans              map[string]Plan      `json:"plans"`
+	PlanRevision       uint64               `json:"plan_revision"`
+	Operations         map[string]Operation `json:"operations"`
+	Events             []Event              `json:"events"`
+	Sequence           uint64               `json:"sequence"`
+	Presentations      map[string]time.Time `json:"presentations"`
+	RatifiedShifts     uint64               `json:"ratified_shifts"`
+	ShiftRatifications map[string]time.Time `json:"shift_ratifications"`
+}
+type Store struct{ Root string }
+
+const maxStateBytes = 32 << 20
+
+func (s Store) directory() (string, error) {
+	if !filepath.IsAbs(s.Root) {
+		return "", ErrInvalid
+	}
+	root, err := filepath.EvalSymlinks(s.Root)
+	if err != nil {
+		return "", err
+	}
+	dir := filepath.Join(root, "operator")
+	if err = os.Mkdir(dir, 0700); err != nil && !errors.Is(err, os.ErrExist) {
+		return "", err
+	}
+	stat, err := os.Lstat(dir)
+	if err != nil || !stat.IsDir() || stat.Mode()&os.ModeSymlink != 0 || stat.Mode().Perm()&0077 != 0 {
+		return "", errors.New("operator.unsafe_store")
+	}
+	return dir, nil
+}
+func privateFile(path string) error {
+	st, err := os.Lstat(path)
+	if errors.Is(err, os.ErrNotExist) {
+		return nil
+	}
+	if err != nil {
+		return err
+	}
+	if !st.Mode().IsRegular() || st.Mode().Perm()&0077 != 0 {
+		return errors.New("operator.unsafe_file")
+	}
+	return nil
+}
+func (s Store) transaction(fn func(*State, func() error) error) error {
+	dir, err := s.directory()
+	if err != nil {
+		return err
+	}
+	lockPath := filepath.Join(dir, "lock")
+	if err = privateFile(lockPath); err != nil {
+		return err
+	}
+	lock, err := os.OpenFile(lockPath, os.O_CREATE|os.O_RDWR, 0600)
+	if err != nil {
+		return err
+	}
+	defer lock.Close()
+	if err = lockFile(lock); err != nil {
+		return err
+	}
+	defer unlockFile(lock)
+	path := filepath.Join(dir, "state.json")
+	if err = privateFile(path); err != nil {
+		return err
+	}
+	state := State{Version: 1, Devices: map[string]Device{}, Decisions: map[string]Decision{}, Operations: map[string]Operation{}, Presentations: map[string]time.Time{}, ShiftRatifications: map[string]time.Time{}, Plans: map[string]Plan{}}
+	f, err := os.Open(path)
+	if err == nil {
+		defer f.Close()
+		b, e := io.ReadAll(io.LimitReader(f, maxStateBytes+1))
+		if e != nil || len(b) > maxStateBytes {
+			return errors.New("operator.store_limit")
+		}
+		if json.Unmarshal(b, &state) != nil || state.Version != 1 || state.Epoch == "" || state.Devices == nil || state.Decisions == nil || state.Operations == nil || state.Presentations == nil || state.ShiftRatifications == nil || state.Plans == nil {
+			return errors.New("operator.corrupt_store")
+		}
+	}
+	if err != nil && !errors.Is(err, os.ErrNotExist) {
+		return err
+	}
+	if state.Epoch == "" {
+		var b [16]byte
+		if _, err = rand.Read(b[:]); err != nil {
+			return err
+		}
+		state.Epoch = hex.EncodeToString(b[:])
+	}
+	save := func() error {
+		if state.Plan != nil {
+			state.Plans[state.Plan.ID] = *state.Plan
+		}
+		b, e := json.Marshal(state)
+		if e != nil {
+			return e
+		}
+		if len(b) > maxStateBytes {
+			return errors.New("operator.store_limit")
+		}
+		tmp, e := os.CreateTemp(dir, ".state-")
+		if e != nil {
+			return e
+		}
+		defer os.Remove(tmp.Name())
+		if _, e = tmp.Write(b); e == nil {
+			e = tmp.Sync()
+		}
+		closeErr := tmp.Close()
+		if e != nil {
+			return e
+		}
+		if closeErr != nil {
+			return closeErr
+		}
+		if e = os.Rename(tmp.Name(), path); e != nil {
+			return e
+		}
+		folder, e := os.Open(dir)
+		if e != nil {
+			return e
+		}
+		defer folder.Close()
+		return folder.Sync()
+	}
+	return fn(&state, save)
+}
+func event(s *State, kind, reference string, now time.Time) {
+	s.Sequence++
+	s.Events = append(s.Events, Event{s.Sequence, kind, reference, now.UTC()})
+	if len(s.Events) > 4096 {
+		s.Events = append([]Event(nil), s.Events[len(s.Events)-4096:]...)
+	}
+}
+func stale(s *State) {
+	if s.Plan != nil && s.Plan.State != "CLOSED" {
+		s.Plan.State = "STALE"
+	}
+}
+func decisions(s *State) []Decision {
+	out := make([]Decision, 0, len(s.Decisions))
+	for _, d := range s.Decisions {
+		out = append(out, d)
+	}
+	return out
+}
+func (s Store) Configure(settings Settings, now time.Time) error {
+	normalizeSettings(&settings)
+	if settings.Validate() != nil || !settings.ValidUntil.After(now) {
+		return ErrInvalid
+	}
+	return s.transaction(func(st *State, save func() error) error {
+		if st.Settings != nil {
+			if Digest(*st.Settings) == Digest(settings) {
+				return nil
+			}
+			if st.Settings.OperatorID != settings.OperatorID || settings.Revision != st.Settings.Revision+1 {
+				return ErrConflict
+			}
+		}
+		if st.Settings == nil && settings.Revision != 1 {
+			return ErrConflict
+		}
+		for _, d := range st.Decisions {
+			if !AllowedScope(settings.Projects, d.Scope) && !d.Resolved {
+				return ErrConflict
+			}
+		}
+		if st.Settings != nil && st.Settings.ShiftID != settings.ShiftID {
+			st.Plan = nil
+		}
+		st.Settings = &settings
+		stale(st)
+		event(st, "availability.changed", settings.OperatorID, now)
+		return save()
+	})
+}
+func (s Store) Enroll(d Device, now time.Time) error {
+	if d.Validate() != nil || (!d.Revoked && !d.ExpiresAt.After(now)) {
+		return ErrInvalid
+	}
+	return s.transaction(func(st *State, save func() error) error {
+		if st.Settings == nil || d.OperatorID != st.Settings.OperatorID {
+			return ErrDenied
+		}
+		for _, scope := range d.Scopes {
+			if !AllowedScope(st.Settings.Projects, scope) {
+				return ErrDenied
+			}
+		}
+		if old, ok := st.Devices[d.ID]; ok {
+			if Digest(old) == Digest(d) {
+				return nil
+			}
+			if old.OperatorID != d.OperatorID || d.Revision != old.Revision+1 {
+				return ErrConflict
+			}
+		} else if d.Revision != 1 {
+			return ErrConflict
+		}
+		st.Devices[d.ID] = d
+		event(st, "device.changed", d.ID, now)
+		return save()
+	})
+}
+func (s Store) PutDecision(d Decision, now time.Time) error {
+	if d.Validate() != nil {
+		return ErrInvalid
+	}
+	return s.transaction(func(st *State, save func() error) error {
+		if st.Settings == nil || !AllowedScope(st.Settings.Projects, d.Scope) {
+			return ErrDenied
+		}
+		if old, ok := st.Decisions[d.ID]; ok {
+			if Digest(old) == Digest(d) {
+				return nil
+			}
+			if old.Scope != d.Scope || old.WorkID != d.WorkID || d.Revision != old.Revision+1 {
+				return ErrConflict
+			}
+		} else if d.Revision != 1 {
+			return ErrConflict
+		}
+		st.Decisions[d.ID] = d
+		stale(st)
+		event(st, "decision.changed", d.ID, now)
+		return save()
+	})
+}
+func (s Store) Snapshot() (State, error) {
+	var result State
+	err := s.transaction(func(st *State, _ func() error) error { result = *st; return nil })
+	return result, err
+}
+
+// Backend is called only after a durable operation reservation. On recovery it
+// must read back/reconcile its own effect journal, never blindly repeat effects.
+type Backend func(Device, Request, bool, func(string) (Operation, bool)) (any, error)
+
+func (s Store) Handle(deviceID string, r Request, now time.Time, backend Backend) Reply {
+	reply := Reply{Version: 1, RequestID: r.RequestID}
+	if r.Version != 1 || !ID(r.RequestID) || len(r.Params) > 768<<10 {
+		reply.Error = "operator.invalid_request"
+		return reply
+	}
+	err := s.transaction(func(st *State, save func() error) error {
+		d, ok := st.Devices[deviceID]
+		if !ok || d.Revoked || !now.Before(d.ExpiresAt) || st.Settings == nil || d.OperatorID != st.Settings.OperatorID {
+			return ErrDenied
+		}
+		for _, scope := range d.Scopes {
+			if !AllowedScope(st.Settings.Projects, scope) {
+				return ErrDenied
+			}
+		}
+		if st.Settings.Validate() != nil {
+			return ErrInvalid
+		}
+		capability, mutation := methodCapability(r.Method)
+		if capability == "" || !contains(d.Capabilities, capability) {
+			return ErrDenied
+		}
+		if capability == "plan" {
+			for _, scope := range st.Settings.Projects {
+				if !AllowedScope(d.Scopes, scope) {
+					return ErrDenied
+				}
+			}
+		}
+		lookup := func(id string) (Operation, bool) {
+			op, ok := st.Operations[d.ID+"/"+id]
+			return op, ok && op.DeviceRevision == d.Revision
+		}
+		if !mutation {
+			var value any
+			var e error
+			if r.Method == "meeting.get" || r.Method == "change.get" {
+				if backend == nil {
+					return ErrDenied
+				}
+				value, e = backend(d, r, false, lookup)
+			} else {
+				value, e = read(st, d, r, now)
+			}
+			if e != nil {
+				return e
+			}
+			reply.Result, _ = json.Marshal(value)
+			return nil
+		}
+		if !ID(r.OperationID) {
+			return ErrInvalid
+		}
+		key := d.ID + "/" + r.OperationID
+		canonical := any(nil)
+		if len(r.Params) > 0 {
+			dec := json.NewDecoder(bytes.NewReader(r.Params))
+			dec.UseNumber()
+			if dec.Decode(&canonical) != nil {
+				return ErrInvalid
+			}
+		}
+		digest := Digest(struct {
+			Method string
+			Params any
+		}{r.Method, canonical})
+		old, exists := st.Operations[key]
+		if exists && old.DeviceRevision != d.Revision {
+			return ErrDenied
+		}
+		if exists && old.Digest != digest {
+			return ErrConflict
+		}
+		if exists && old.State == "COMPLETED" {
+			reply.Result = old.Result
+			reply.Error = old.Error
+			return nil
+		}
+		if !exists {
+			old = Operation{ID: r.OperationID, DeviceID: d.ID, DeviceRevision: d.Revision, Digest: digest, Method: r.Method, State: "RESERVED", RecordedAt: now.UTC()}
+			st.Operations[key] = old
+			event(st, "operation.reserved", r.OperationID, now)
+			if err := save(); err != nil {
+				return err
+			}
+		}
+		var value any
+		var e error
+		if r.Method == "meeting.import" || r.Method == "meeting.decide" || r.Method == "change.authorize" || r.Method == "change.submit" {
+			if backend == nil {
+				return ErrDenied
+			}
+			value, e = backend(d, r, exists, lookup)
+		} else {
+			value, e = mutate(st, d, r, now)
+		}
+		if output, ok := value.(BackendOutput); ok && e == nil {
+			value = output.Value
+			if ref := output.ResolvedWork; ref != nil {
+				if v, ok := st.Decisions[ref.ProposalID]; ok && v.Scope == ref.Scope && !v.Resolved {
+					v.Resolved = true
+					v.Revision++
+					st.Decisions[v.ID] = v
+					stale(st)
+					event(st, "decision.resolved", v.ID, now)
+				}
+			}
+		}
+		if e != nil {
+			old.Error = publicError(e)
+			old.State = "COMPLETED"
+			if r.Method == "change.submit" {
+				old.State = "RECONCILING"
+			}
+		} else {
+			old.Error = ""
+			old.Result, e = json.Marshal(value)
+			if e != nil {
+				return e
+			}
+			old.State = "COMPLETED"
+		}
+		st.Operations[key] = old
+		event(st, "operation."+strings.ToLower(old.State), r.OperationID, now)
+		if err := save(); err != nil {
+			return err
+		}
+		reply.Result = old.Result
+		reply.Error = old.Error
+		return nil
+	})
+	if err != nil {
+		reply.Result = nil
+		reply.Error = publicError(err)
+	}
+	return reply
+}
+func methodCapability(m string) (string, bool) {
+	switch m {
+	case "hello", "operation.get", "work.list", "events.list":
+		return "read", false
+	case "meeting.get", "change.get":
+		return "read", false
+	case "plan.get":
+		return "plan", false
+	case "availability.update", "plan.propose", "plan.ratify", "plan.correct", "plan.shutdown", "presentation.record":
+		return "plan", true
+	case "meeting.import":
+		return "intake", true
+	case "meeting.decide", "change.authorize":
+		return "decide", true
+	case "change.submit":
+		return "submit", true
+	}
+	return "", false
+}
+func Decode(b []byte, v any) error {
+	if len(b) == 0 {
+		b = []byte("{}")
+	}
+	if !utf8.Valid(b) {
+		return ErrInvalid
+	}
+	check := json.NewDecoder(bytes.NewReader(b))
+	check.UseNumber()
+	if uniqueJSON(check, 0) != nil {
+		return ErrInvalid
+	}
+	if _, err := check.Token(); err != io.EOF {
+		return ErrInvalid
+	}
+	dec := json.NewDecoder(bytes.NewReader(b))
+	dec.DisallowUnknownFields()
+	if err := dec.Decode(v); err != nil {
+		return ErrInvalid
+	}
+	var extra any
+	if dec.Decode(&extra) != io.EOF {
+		return ErrInvalid
+	}
+	return nil
+}
+
+// Paths, transcripts and provider diagnostics stay on the host. Remote errors
+// are stable codes; no backend error message is serialized blindly.
+func publicError(err error) string {
+	for _, prefix := range []string{"operator.", "meetings.", "delivery."} {
+		v := err.Error()
+		if strings.HasPrefix(v, prefix) && len(v) <= 100 && !strings.ContainsAny(v, " /:\n\r\t") {
+			return v
+		}
+	}
+	return "operator.backend_unavailable"
+}
+
+// Prepare is host-driven and never rewrites a current ratified/proposed plan.
+func (s Store) Prepare(now time.Time) (Plan, error) {
+	var p Plan
+	err := s.transaction(func(st *State, save func() error) error {
+		if st.Settings == nil {
+			return ErrDenied
+		}
+		if st.Plan != nil && st.Plan.State != "STALE" {
+			p = *st.Plan
+			return nil
+		}
+		var err error
+		p, err = Compile(*st.Settings, decisions(st), st.Corrections, now, st.PlanRevision+1)
+		if err != nil {
+			return err
+		}
+		st.Plan = &p
+		st.PlanRevision = p.Revision
+		event(st, "plan.proposed", p.ID, now)
+		return save()
+	})
+	return p, err
+}
+
+type BackendOutput struct {
+	Value        any
+	ResolvedWork *ChangeRef
+}
+
+func (s Store) Revoke(id string, now time.Time) error {
+	return s.transaction(func(st *State, save func() error) error {
+		d, ok := st.Devices[id]
+		if !ok {
+			return ErrDenied
+		}
+		if d.Revoked {
+			return nil
+		}
+		d.Revoked = true
+		d.Revision++
+		st.Devices[id] = d
+		event(st, "device.revoked", id, now)
+		return save()
+	})
+}
+
+func (s Store) SupersedeDecision(previous, successor string, scope Scope, now time.Time) error {
+	return s.transaction(func(st *State, save func() error) error {
+		d, ok := st.Decisions[previous]
+		if !ok {
+			return nil
+		}
+		next, ok := st.Decisions[successor]
+		if !ok || d.Scope != scope || next.Scope != scope {
+			return ErrDenied
+		}
+		if d.Resolved {
+			return nil
+		}
+		d.Resolved = true
+		d.Revision++
+		st.Decisions[d.ID] = d
+		stale(st)
+		event(st, "decision.superseded", d.ID, now)
+		return save()
+	})
+}
+
+// Duplicate keys and excessive nesting are refused before decoding into a
+// typed request, so no parser can select a different scope/confirmation value.
+func uniqueJSON(dec *json.Decoder, depth int) error {
+	if depth > 64 {
+		return ErrInvalid
+	}
+	token, err := dec.Token()
+	if err != nil {
+		return err
+	}
+	delimiter, ok := token.(json.Delim)
+	if !ok {
+		return nil
+	}
+	switch delimiter {
+	case '{':
+		keys := map[string]bool{}
+		for dec.More() {
+			key, err := dec.Token()
+			if err != nil {
+				return err
+			}
+			name, ok := key.(string)
+			if !ok || keys[name] {
+				return ErrInvalid
+			}
+			keys[name] = true
+			if err := uniqueJSON(dec, depth+1); err != nil {
+				return err
+			}
+		}
+		end, err := dec.Token()
+		if err != nil || end != json.Delim('}') {
+			return ErrInvalid
+		}
+	case '[':
+		for dec.More() {
+			if err := uniqueJSON(dec, depth+1); err != nil {
+				return err
+			}
+		}
+		end, err := dec.Token()
+		if err != nil || end != json.Delim(']') {
+			return ErrInvalid
+		}
+	default:
+		return ErrInvalid
+	}
+	return nil
+}
diff --git a/internal/service/api.go b/internal/service/api.go
index 39c9590..5e1875b 100644
--- a/internal/service/api.go
+++ b/internal/service/api.go
@@ -183,6 +183,9 @@ func Call(ctx context.Context, socketPath string, request RequestEnvelope) (Resp
 		}
 	}
 	budget := 10 * time.Second
+	if request.Method == "operator.request" {
+		budget = 40 * time.Second
+	}
 	if request.Method == "terminal.activate" {
 		budget = TerminalActivationCallBudget
 	}
diff --git a/internal/service/coordinator.go b/internal/service/coordinator.go
index 22d0269..a43b5b6 100644
--- a/internal/service/coordinator.go
+++ b/internal/service/coordinator.go
@@ -255,6 +255,21 @@ func (c *Coordinator) handle(ctx context.Context, request RequestEnvelope) Respo
 		return c.handleTerminal(ctx, request)
 	}
 	switch request.Method {
+	case "operator.request":
+		return c.handleOperator(request)
+	case "operator.track-change":
+		var p meetings.GetDocumentChangeRequest
+		if err := json.Unmarshal(request.Params, &p); err != nil {
+			return responseError("invalid_params", err)
+		}
+		v, err := c.meetings.GetDocumentChange(p)
+		if err != nil {
+			return responseError("track_failed", err)
+		}
+		if err := c.trackOperatorChange(v.Proposal); err != nil {
+			return responseError("track_failed", err)
+		}
+		return ResponseEnvelope{Result: v.Proposal}
 	case "status":
 		identity := c.servingBuildIdentity()
 		return ResponseEnvelope{Result: map[string]any{"ready": true, "debug": c.Debug, "runtime_release_sha": identity.Revision, "build_identity_available": identity.Available, "build_identity_modified": identity.Modified}}
@@ -587,6 +602,9 @@ func (c *Coordinator) handle(ctx context.Context, request RequestEnvelope) Respo
 		if err != nil {
 			return responseError("meeting_document_change_refused", err)
 		}
+		if err := c.trackOperatorChange(proposal); err != nil {
+			return responseError("proposal_stored_plan_pending", err)
+		}
 		return ResponseEnvelope{Result: proposal}
 	case "meeting.document-change.get":
 		var params meetings.GetDocumentChangeRequest
diff --git a/internal/service/operator.go b/internal/service/operator.go
new file mode 100644
index 0000000..a538c07
--- /dev/null
+++ b/internal/service/operator.go
@@ -0,0 +1,226 @@
+package service
+
+import (
+	"context"
+	"crypto/sha256"
+	"encoding/hex"
+	"encoding/json"
+	"errors"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
+	"github.com/zeroemployeeorg/zero-employee/internal/domain"
+	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
+	"github.com/zeroemployeeorg/zero-employee/internal/operator"
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+)
+
+func (c *Coordinator) handleOperator(request RequestEnvelope) ResponseEnvelope {
+	var p operator.GatewayRequest
+	if operator.Decode(request.Params, &p) != nil || !operator.ID(p.DeviceID) {
+		return responseError("invalid_params", operator.ErrInvalid)
+	}
+	// Disconnecting stdio or the local forwarding socket does not cancel an
+	// authorized submission. Its own bounded provider call and journal own it.
+	reply := (operator.Store{Root: c.RuntimeRoot}).Handle(p.DeviceID, p.Request, time.Now().UTC(), c.operatorBackend)
+	if p.Request.Method == "hello" && reply.Error == "" {
+		var value map[string]any
+		if err := json.Unmarshal(reply.Result, &value); err != nil {
+			return responseError("invalid_response", err)
+		}
+		build := c.servingBuildIdentity()
+		value["runtime_release_sha"] = build.Revision
+		value["build_identity_available"] = build.Available
+		value["build_identity_modified"] = build.Modified
+		reply.Result, _ = json.Marshal(value)
+	}
+	return ResponseEnvelope{Result: reply}
+}
+
+func boundProject(d operator.Device, scope operator.Scope) (organization.Project, operator.Binding, error) {
+	p := organization.Project{SchemaVersion: 1, OrganizationID: scope.Organization, ProjectID: scope.Project, Seats: []string{"operator", "principal", "master", "sparring"}}
+	for _, b := range d.Bindings {
+		if b.Scope == scope {
+			return p, b, nil
+		}
+	}
+	return p, operator.Binding{}, operator.ErrDenied
+}
+func (c *Coordinator) operatorBackend(d operator.Device, r operator.Request, recovering bool, lookup func(string) (operator.Operation, bool)) (any, error) {
+	if c.meetings == nil {
+		return nil, errors.New("operator.backend_unavailable")
+	}
+	scopeOK := func(s operator.Scope) bool { return s.Valid() && operator.AllowedScope(d.Scopes, s) }
+	meeting := func(p operator.MeetingRef) error {
+		if !scopeOK(p.Scope) {
+			return operator.ErrDenied
+		}
+		return c.meetings.CheckScope(meetings.SnapshotRequest{MeetingID: p.MeetingID, OrganizationID: p.Scope.Organization, ProjectID: p.Scope.Project})
+	}
+	change := func(p operator.ChangeRef) error {
+		if !scopeOK(p.Scope) {
+			return operator.ErrDenied
+		}
+		if err := c.meetings.CheckDocumentScope(p.ProposalID, p.Scope.Organization, p.Scope.Project); err != nil {
+			return err
+		}
+		if r.Method != "change.get" {
+			return c.meetings.CheckDocumentCurrent(p.ProposalID)
+		}
+		return nil
+	}
+	switch r.Method {
+	case "meeting.import":
+		var p operator.ImportRequest
+		if operator.Decode(r.Params, &p) != nil {
+			return nil, operator.ErrInvalid
+		}
+		a := p.Artifact
+		if !scopeOK(operator.Scope{Organization: a.OrganizationID, Project: a.ProjectID}) {
+			return nil, operator.ErrDenied
+		}
+		digest := sha256.Sum256([]byte(a.Transcript))
+		if hex.EncodeToString(digest[:]) != p.SHA256 {
+			return nil, operator.ErrInvalid
+		}
+		// Idempotency belongs to the authenticated operation, not a supplied key.
+		a.IdempotencyKey = "gateway/" + d.ID + "/" + r.OperationID
+		return c.meetings.AdmitTranscript(a)
+	case "meeting.get":
+		var p operator.MeetingRef
+		if operator.Decode(r.Params, &p) != nil {
+			return nil, operator.ErrInvalid
+		}
+		if err := meeting(p); err != nil {
+			return nil, err
+		}
+		return c.meetings.Snapshot(meetings.SnapshotRequest{MeetingID: p.MeetingID, OrganizationID: p.Scope.Organization, ProjectID: p.Scope.Project})
+	case "meeting.decide":
+		var p operator.DecideRequest
+		if operator.Decode(r.Params, &p) != nil || domain.ValidateID(p.InterpretationID, "interpretation") != nil || domain.ValidateID(p.ActionID, "action") != nil {
+			return nil, operator.ErrInvalid
+		}
+		if err := meeting(p.MeetingRef); err != nil {
+			return nil, err
+		}
+		snapshot, err := c.meetings.Snapshot(meetings.SnapshotRequest{MeetingID: p.MeetingID, OrganizationID: p.Scope.Organization, ProjectID: p.Scope.Project})
+		if err != nil {
+			return nil, err
+		}
+		if snapshot.Artifact.SHA256 != p.ArtifactSHA256 {
+			return nil, operator.ErrConflict
+		}
+		project, b, err := boundProject(d, p.Scope)
+		if err != nil {
+			return nil, err
+		}
+		decision := meetings.ActionDecision{SchemaVersion: 1, DecisionID: "decision_" + operator.Digest(d.ID + "/" + r.OperationID)[:24], MeetingID: p.MeetingID, InterpretationID: p.InterpretationID, ActionID: p.ActionID, State: p.State, AuthorityRef: "operator-gateway/" + d.ID + "/" + r.OperationID}
+		return c.meetings.Decide(meetings.DecideActionRequest{Decision: decision, Project: project, CapsuleID: b.CapsuleID, GitHubSubjectID: b.GitHubSubjectID})
+	case "change.get":
+		var p operator.ChangeRef
+		if operator.Decode(r.Params, &p) != nil {
+			return nil, operator.ErrInvalid
+		}
+		if err := change(p); err != nil {
+			return nil, err
+		}
+		return c.meetings.GetDocumentChange(meetings.GetDocumentChangeRequest{ProposalID: p.ProposalID})
+	case "change.authorize":
+		var p operator.AuthorizeRequest
+		if operator.Decode(r.Params, &p) != nil {
+			return nil, operator.ErrInvalid
+		}
+		if err := change(p.ChangeRef); err != nil {
+			return nil, err
+		}
+		project, b, err := boundProject(d, p.Scope)
+		if err != nil {
+			return nil, err
+		}
+		v, err := c.meetings.AuthorizeDocumentChangeReview(meetings.ReviewDocumentChangeRequest{ProposalID: p.ProposalID, Observation: p.Observation, Confirmation: p.Confirmation, Project: project, CapsuleID: b.CapsuleID, GitHubSubjectID: b.GitHubSubjectID})
+		return operator.AuthorizationResult{Result: v, ReviewedBaseRevision: p.Observation.BaseRevision}, err
+	case "change.submit":
+		var p operator.SubmitRequest
+		if operator.Decode(r.Params, &p) != nil || !operator.ID(p.AuthorizationOperationID) {
+			return nil, operator.ErrInvalid
+		}
+		if err := change(p.ChangeRef); err != nil {
+			return nil, err
+		}
+		previous, ok := lookup(p.AuthorizationOperationID)
+		if !ok || previous.Method != "change.authorize" || previous.State != "COMPLETED" || previous.Error != "" {
+			return nil, operator.ErrDenied
+		}
+		var authorized operator.AuthorizationResult
+		if json.Unmarshal(previous.Result, &authorized) != nil {
+			return nil, operator.ErrDenied
+		}
+		proposal := authorized.Result.Proposal
+		if proposal.ProposalID != p.ProposalID || proposal.OrganizationID != p.Scope.Organization || proposal.ProjectID != p.Scope.Project {
+			return nil, operator.ErrDenied
+		}
+		project, b, err := boundProject(d, p.Scope)
+		if err != nil {
+			return nil, err
+		}
+		receipt, err := c.meetings.Organization.ValidateEffect(project, "operator", b.CapsuleID, b.GitHubSubjectID, "")
+		if err != nil || receipt.Decision != "AUTHORIZED" || receipt.ReceiptID != authorized.Result.Authorization.AuthorityReceiptID {
+			return nil, operator.ErrDenied
+		}
+		material, err := c.meetings.GetDocumentChange(meetings.GetDocumentChangeRequest{ProposalID: p.ProposalID})
+		if err != nil {
+			return nil, err
+		}
+		if material.Proposal != proposal {
+			return nil, operator.ErrConflict
+		}
+		ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
+		defer cancel()
+		// Metadata is fixed server-side; a retry cannot smuggle a new PR body or
+		// target behind a previously confirmed content digest.
+		v, err := c.submitDocumentChange(ctx, delivery.DocumentChangeRequest{SchemaVersion: 1, Proposal: proposal, Authorization: authorized.Result.Authorization, ReviewedBaseRevision: authorized.ReviewedBaseRevision, ProposedContent: string(material.ProposedContent), CommitMessage: "Apply reviewed meeting document change", PullRequestTitle: "Apply reviewed meeting document change", PullRequestBody: "Prepared from explicitly confirmed meeting work. Proposal: " + proposal.ProposalID})
+		if err != nil {
+			return nil, err
+		}
+		// Do not return the internal effect intent, which repeats private content.
+		result := map[string]any{"state": v.State, "receipt": v.Receipt, "outcome_accepted": false}
+		if v.State == delivery.PullRequestObserved {
+			return operator.BackendOutput{Value: result, ResolvedWork: &p.ChangeRef}, nil
+		}
+		return result, errors.New("delivery.pull_request_submission_uncertain")
+	}
+	return nil, operator.ErrDenied
+}
+
+// trackOperatorChange projects actual stored content into the human plan. It
+// schedules a review, never confirms it or grants submission authority.
+func (c *Coordinator) trackOperatorChange(proposal meetings.DocumentChangeProposal) error {
+	s := operator.Store{Root: c.RuntimeRoot}
+	state, err := s.Snapshot()
+	if err != nil {
+		return err
+	}
+	if state.Settings == nil {
+		return nil
+	} // Existing local-only installs opt in by configuration.
+	scope := operator.Scope{Organization: proposal.OrganizationID, Project: proposal.ProjectID}
+	if !operator.AllowedScope(state.Settings.Projects, scope) {
+		return nil
+	}
+	d := operator.Decision{ID: proposal.ProposalID, Scope: scope, WorkID: proposal.ProposalID, Revision: 1, EvidenceDigest: strings.TrimPrefix(proposal.PreviewDigest, "sha256:"), Title: "Review " + proposal.TargetPath, Recommendation: "Review the prepared change and submit it for review if it matches your instruction.", Consequence: "Submit for review creates a GitHub pull request. It does not merge or accept the outcome.", Class: "ARTIFACT_REVIEW", QuestionKey: proposal.ProposalID, Ready: true, EstimatedSeconds: 600, Priority: 50}
+	if old, ok := state.Decisions[d.ID]; ok {
+		if old.EvidenceDigest != d.EvidenceDigest || old.Scope != d.Scope {
+			return operator.ErrConflict
+		}
+	} else if err := s.PutDecision(d, time.Now().UTC()); err != nil {
+		return err
+	}
+	if proposal.SupersedesProposalID != "" {
+		if err := s.SupersedeDecision(proposal.SupersedesProposalID, proposal.ProposalID, scope, time.Now().UTC()); err != nil {
+			return err
+		}
+	}
+	_, err = s.Prepare(time.Now().UTC())
+	return err
+}
diff --git a/internal/service/operator_test.go b/internal/service/operator_test.go
new file mode 100644
index 0000000..da2b0ac
--- /dev/null
+++ b/internal/service/operator_test.go
@@ -0,0 +1,215 @@
+package service
+
+import (
+	"context"
+	"crypto/sha256"
+	"encoding/hex"
+	"encoding/json"
+	"os"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/capabilities"
+	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
+	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
+	"github.com/zeroemployeeorg/zero-employee/internal/operator"
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+)
+
+func TestOperatorGatewayMeetingPlanAndReconciledPullRequest(t *testing.T) {
+	root, err := os.MkdirTemp("/tmp", "zeo-gateway-")
+	if err != nil {
+		t.Fatal(err)
+	}
+	t.Cleanup(func() { _ = os.RemoveAll(root) })
+	ms, err := meetings.NewStore(root, capabilities.NewStore(root))
+	if err != nil {
+		t.Fatal(err)
+	}
+	c := &Coordinator{RuntimeRoot: root, meetings: ms}
+	server := NewAPIServer(root, c.handle)
+	if err := server.Listen(); err != nil {
+		t.Fatal(err)
+	}
+	ctx, cancel := context.WithCancel(context.Background())
+	defer cancel()
+	done := make(chan error, 1)
+	go func() { done <- server.Serve(ctx) }()
+	defer func() {
+		cancel()
+		if err := <-done; err != nil {
+			t.Error(err)
+		}
+	}()
+	now := time.Now().UTC()
+	scope := operator.Scope{Organization: "zeroemployeeorg", Project: "zero-employee"}
+	op := operator.Store{Root: root}
+	settings := operator.Settings{OperatorID: "rod", ShiftID: "morning", Revision: 1, Timezone: "Europe/London", AvailabilitySource: "DECLARED", ValidUntil: now.Add(24 * time.Hour), Projects: []operator.Scope{scope}, Windows: []operator.Window{{ID: "review", Start: now.Add(time.Minute), End: now.Add(time.Hour)}}, Policy: operator.Policy{MaxPrepared: 10}}
+	if err := op.Configure(settings, now); err != nil {
+		t.Fatal(err)
+	}
+	project := organization.Project{SchemaVersion: 1, OrganizationID: scope.Organization, ProjectID: scope.Project, Seats: []string{"operator", "principal", "master", "sparring"}}
+	binding := organization.BindingEvent{SchemaVersion: 1, EventID: "evt_operator", OrganizationID: scope.Organization, ProjectID: scope.Project, Seat: "operator", LeaseEpoch: 1, RuntimeID: "runtime-operator", ProviderSessionID: "provider-operator", CapsuleID: "capsule-operator", GitHubSubjectID: 100, GitHubLogin: "operator", RecordedAt: now.Format(time.RFC3339)}
+	if v, err := ms.Organization.Bind(project, binding); err != nil || v.Decision != "AUTHORIZED" {
+		t.Fatal(v, err)
+	}
+	device := operator.Device{ID: "client", OperatorID: "rod", Revision: 1, ExpiresAt: now.Add(time.Hour), Scopes: []operator.Scope{scope}, Capabilities: []string{"read", "plan", "intake", "decide", "submit"}, Bindings: []operator.Binding{{Scope: scope, CapsuleID: binding.CapsuleID, GitHubSubjectID: binding.GitHubSubjectID}}}
+	if err := op.Enroll(device, now); err != nil {
+		t.Fatal(err)
+	}
+	req := func(method, id string, p any) operator.Request {
+		b, _ := json.Marshal(p)
+		return operator.Request{Version: 1, RequestID: "request", Method: method, OperationID: id, Params: b}
+	}
+	invoke := func(r operator.Request) operator.Reply {
+		t.Helper()
+		var v operator.Reply
+		callMeetingAPI(t, ctx, server.SocketPath(), "operator.request", operator.GatewayRequest{DeviceID: device.ID, Request: r}, &v)
+		return v
+	}
+	ok := func(method, id string, p, target any) operator.Reply {
+		t.Helper()
+		v := invoke(req(method, id, p))
+		if v.Error != "" {
+			t.Fatalf("%s %s", method, v.Error)
+		}
+		if target != nil {
+			if err := json.Unmarshal(v.Result, target); err != nil {
+				t.Fatal(err)
+			}
+		}
+		return v
+	}
+	transcript := "Document that ZEO carries reviewed meeting work into a pull request."
+	h := sha256.Sum256([]byte(transcript))
+	admit := operator.ImportRequest{SHA256: hex.EncodeToString(h[:]), Artifact: meetings.AdmitTranscriptRequest{SchemaVersion: 1, MeetingID: "meeting_gateway0123456789", OrganizationID: scope.Organization, ProjectID: scope.Project, SourceKind: meetings.ImportedTranscript, SourceFilename: "dictation.txt", MediaType: "text/plain", MeetingStartedAt: now, MeetingTimezone: "Europe/London", Transcript: transcript, ConsentAttestedAt: now, RetentionPolicyRef: "operator-meetings-v1"}}
+	bad := admit
+	bad.SHA256 = strings.Repeat("0", 64)
+	if v := invoke(req("meeting.import", "bad-digest", bad)); v.Error == "" {
+		t.Fatal("unverified transfer")
+	}
+	var artifact meetings.MeetingArtifact
+	ok("meeting.import", "import", admit, &artifact)
+	if artifact.SHA256 != admit.SHA256 || artifact.ByteSize != len(transcript) {
+		t.Fatal("transfer receipt differs")
+	}
+	// Host interpretation is grounded in the real admitted transcript; the
+	// remote UI cannot manufacture an actor/capsule to bless its action.
+	interpretation := meetings.MeetingInterpretation{SchemaVersion: 1, InterpretationID: "interpretation_gateway0123456789", MeetingID: artifact.MeetingID, ArtifactSHA256: artifact.SHA256, Summary: meetings.GroundedClaim{Text: "Update documentation", SourceSpans: []meetings.SourceSpan{{Start: 0, End: len(transcript)}}}, Actions: []meetings.ActionCandidate{{SchemaVersion: 1, ActionID: "action_gateway0123456789", MeetingID: artifact.MeetingID, SourceSpans: []meetings.SourceSpan{{Start: 0, End: len(transcript)}}, ProposedOutcome: "Update app README", ProposedProjectID: scope.Project, SuggestedOwnerSeat: "master", EffectClass: "DRAFT_ONLY", State: meetings.ActionProposed}}, ModelProvenance: "test:grounded-host-worker", RuntimeVersion: "test"}
+	if _, err := ms.AdmitInterpretation(interpretation); err != nil {
+		t.Fatal(err)
+	}
+	decision := operator.DecideRequest{MeetingRef: operator.MeetingRef{Scope: scope, MeetingID: artifact.MeetingID}, InterpretationID: interpretation.InterpretationID, ActionID: interpretation.Actions[0].ActionID, ArtifactSHA256: artifact.SHA256, State: meetings.ActionConfirmed}
+	ok("meeting.decide", "confirm-understanding", decision, nil)
+	baseline, content := []byte("# ZEO\n"), []byte("# ZEO\n\nZEO carries reviewed meeting work into a pull request.\n")
+	proposalRequest := meetings.ProposeDocumentChangeRequest{ProposalID: "proposal_gateway0123456789", MeetingID: artifact.MeetingID, ActionID: decision.ActionID, OrganizationID: scope.Organization, ProjectID: scope.Project, Repository: "zeroemployeeorg/zero-employee", TargetPath: "app/README.md", DestinationBranch: "main", BaseRevision: strings.Repeat("a", 40), TargetBaseline: baseline, ProposedContent: content}
+	var proposal meetings.DocumentChangeProposal
+	callMeetingAPI(t, ctx, server.SocketPath(), "meeting.document-change.propose", proposalRequest, &proposal)
+	st, err := op.Snapshot()
+	if err != nil || st.Plan == nil || len(st.Plan.Slots) != 1 || st.Plan.Slots[0].Decision.WorkID != proposal.ProposalID {
+		t.Fatal("stored proposal not wired to Today", err)
+	}
+	planRef := operator.PlanRef{PlanID: st.Plan.ID, Revision: st.Plan.Revision, InputDigest: st.Plan.InputDigest}
+	ok("plan.ratify", "ratify", planRef, nil)
+	changeRef := operator.ChangeRef{Scope: scope, ProposalID: proposal.ProposalID}
+	submit := operator.SubmitRequest{ChangeRef: changeRef, AuthorizationOperationID: "approve"}
+	if v := invoke(req("change.submit", "no-approval", submit)); v.Error == "" {
+		t.Fatal("plan ratification authorized a PR")
+	}
+	var material meetings.DocumentChangeMaterial
+	ok("change.get", "", changeRef, &material)
+	if string(material.ProposedContent) != string(content) {
+		t.Fatal("review bytes missing")
+	}
+	wrong := changeRef
+	wrong.Scope.Project = "unrelated"
+	if v := invoke(req("change.get", "", wrong)); v.Error == "" || strings.Contains(string(v.Result), "reviewed meeting") {
+		t.Fatal("scope leak", v)
+	}
+	traversal := changeRef
+	traversal.ProposalID = "../private"
+	if v := invoke(req("change.get", "", traversal)); v.Error == "" {
+		t.Fatal("path traversal")
+	}
+	authorize := operator.AuthorizeRequest{ChangeRef: changeRef, Observation: meetings.DocumentChangeObservation{BaseRevision: strings.Repeat("b", 40), TargetContent: baseline, ReconciledContent: content}, Confirmation: meetings.SubmissionConfirmation{ProposalID: proposal.ProposalID, PreviewDigest: proposal.PreviewDigest, Channel: meetings.ConfirmationVoice, RecognizedAction: "submit_for_review", ConsequencePresented: true, ConsequenceReadBack: true, ExplicitlyConfirmed: true}}
+	changed := authorize
+	changed.Observation.TargetContent = []byte("# changed by someone else\n")
+	if v := invoke(req("change.authorize", "changed", changed)); v.Error == "" {
+		t.Fatal("stale content authorized")
+	}
+	var authorized operator.AuthorizationResult
+	ok("change.authorize", "approve", authorize, &authorized)
+	// Simulate loss of the gateway completion after the kernel persisted its
+	// content authorization: a new operation returns the original timestamp.
+	var repeated operator.AuthorizationResult
+	ok("change.authorize", "approve-recovered", authorize, &repeated)
+	if repeated.Result.Authorization != authorized.Result.Authorization {
+		t.Fatal("authorization recovery changed identity")
+	}
+	prepared := delivery.PreparedDocumentChange{Repository: proposal.Repository, Branch: "zeo/" + strings.ReplaceAll(proposal.ProposalID, "_", "-"), HeadSHA: strings.Repeat("c", 40), BaseRevision: authorize.Observation.BaseRevision, ContentDigest: proposal.ProposedContentDigest}
+	receipt := delivery.PullRequestReceipt{SchemaVersion: 1, EffectID: authorized.Result.Authorization.EffectID, IdempotencyKey: authorized.Result.Authorization.IdempotencyKey, ProposalID: proposal.ProposalID, ProposalDigest: authorized.Result.Authorization.ProposalDigest, PreviewDigest: proposal.PreviewDigest, Repository: proposal.Repository, TargetPath: proposal.TargetPath, BaseRevision: prepared.BaseRevision, HeadSHA: prepared.HeadSHA, ContentDigest: proposal.ProposedContentDigest, PullRequestNumber: 701, PullRequestURL: "https://github.com/zeroemployeeorg/zero-employee/pull/701", ProviderAcknowledgedAt: now}
+	provider := &gatewayLostReplyProvider{prepared: prepared, receipt: receipt}
+	c.DocumentChangeProvider = provider
+	first := invoke(req("change.submit", "submit", submit))
+	if first.Error == "" {
+		t.Fatal("uncertainty falsely completed")
+	}
+	var operation operator.Operation
+	ok("operation.get", "", map[string]string{"id": "submit"}, &operation)
+	if operation.State != "RECONCILING" {
+		t.Fatal(operation)
+	}
+	provider.observable = true // GitHub now exposes the PR whose response was lost.
+	var result struct {
+		State    string                       `json:"state"`
+		Receipt  *delivery.PullRequestReceipt `json:"receipt"`
+		Accepted bool                         `json:"outcome_accepted"`
+	}
+	recovered := ok("change.submit", "submit", submit, &result)
+	if result.State != "PULL_REQUEST_OBSERVED" || result.Receipt == nil || !result.Receipt.Reconciled || result.Accepted || provider.opens != 1 {
+		t.Fatal("reconciliation failed", result, provider.opens)
+	}
+	if replay := ok("change.submit", "submit", submit, nil); string(replay.Result) != string(recovered.Result) || provider.opens != 1 {
+		t.Fatal("reconnect duplicated effect")
+	}
+	st, _ = op.Snapshot()
+	if !st.Decisions[proposal.ProposalID].Resolved {
+		t.Fatal("observed review submission still pending human action")
+	}
+	newProposal := proposalRequest
+	newProposal.ProposalID = "proposal_successor0123456789"
+	newProposal.SupersedesProposalID = proposal.ProposalID
+	newProposal.ProposedContent = []byte("# ZEO\n\nA corrected documentation proposal.\n")
+	callMeetingAPI(t, ctx, server.SocketPath(), "meeting.document-change.propose", newProposal, &proposal)
+	if v := invoke(req("change.authorize", "superseded-preview", authorize)); v.Error != meetings.ErrReviewChanged.Error() {
+		t.Fatal("superseded preview check", v)
+	}
+	if err := op.Revoke(device.ID, time.Now()); err != nil {
+		t.Fatal(err)
+	}
+	if v := invoke(req("change.get", "", changeRef)); v.Error != operator.ErrDenied.Error() {
+		t.Fatal("live revoked device read", v)
+	}
+}
+
+type gatewayLostReplyProvider struct {
+	prepared   delivery.PreparedDocumentChange
+	receipt    delivery.PullRequestReceipt
+	opens      int
+	observable bool
+}
+
+func (p *gatewayLostReplyProvider) ObserveDocumentChange(context.Context, delivery.DocumentChangeRequest) (delivery.DocumentChangeProviderObservation, string) {
+	if p.observable {
+		return delivery.DocumentChangeProviderObservation{Prepared: &p.prepared, PullRequest: &p.receipt}, ""
+	}
+	return delivery.DocumentChangeProviderObservation{}, ""
+}
+func (p *gatewayLostReplyProvider) PrepareDocumentChange(context.Context, delivery.DocumentChangeRequest) (delivery.PreparedDocumentChange, string) {
+	return p.prepared, ""
+}
+func (p *gatewayLostReplyProvider) OpenDocumentChangePullRequest(context.Context, delivery.DocumentChangeRequest, delivery.PreparedDocumentChange) (delivery.PullRequestReceipt, string) {
+	p.opens++
+	return delivery.PullRequestReceipt{}, "delivery.response_lost"
+}
diff --git a/protocol/fixtures/operator-v1/decision.json b/protocol/fixtures/operator-v1/decision.json
new file mode 100644
index 0000000..4166422
--- /dev/null
+++ b/protocol/fixtures/operator-v1/decision.json
@@ -0,0 +1,19 @@
+{
+  "id": "proposal_gateway0123456789",
+  "scope": {
+    "organization_id": "zeroemployeeorg",
+    "project_id": "zero-employee"
+  },
+  "work_id": "proposal_gateway0123456789",
+  "revision": 1,
+  "evidence_digest": "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa",
+  "title": "Review app/README.md",
+  "recommendation": "Review the prepared documentation change",
+  "consequence": "Submission creates a pull request; merging and acceptance remain separate.",
+  "class": "ARTIFACT_REVIEW",
+  "question_key": "proposal_gateway0123456789",
+  "ready": true,
+  "estimated_seconds": 600,
+  "priority": 50,
+  "resolved": false
+}
diff --git a/protocol/fixtures/operator-v1/device.json b/protocol/fixtures/operator-v1/device.json
new file mode 100644
index 0000000..54c0124
--- /dev/null
+++ b/protocol/fixtures/operator-v1/device.json
@@ -0,0 +1,30 @@
+{
+  "id": "rod-client-mac",
+  "operator_id": "rod",
+  "revision": 1,
+  "revoked": false,
+  "expires_at": "2026-09-09T00:00:00Z",
+  "scopes": [
+    {
+      "organization_id": "zeroemployeeorg",
+      "project_id": "zero-employee"
+    }
+  ],
+  "capabilities": [
+    "read",
+    "plan",
+    "intake",
+    "decide",
+    "submit"
+  ],
+  "bindings": [
+    {
+      "scope": {
+        "organization_id": "zeroemployeeorg",
+        "project_id": "zero-employee"
+      },
+      "capsule_id": "capsule-operator",
+      "github_subject_id": 100
+    }
+  ]
+}
diff --git a/protocol/fixtures/operator-v1/hello-request.json b/protocol/fixtures/operator-v1/hello-request.json
new file mode 100644
index 0000000..9eb947b
--- /dev/null
+++ b/protocol/fixtures/operator-v1/hello-request.json
@@ -0,0 +1,6 @@
+{
+  "version": 1,
+  "request_id": "hello-1",
+  "method": "hello",
+  "params": {}
+}
diff --git a/protocol/fixtures/operator-v1/import-request.json b/protocol/fixtures/operator-v1/import-request.json
new file mode 100644
index 0000000..e0b9a60
--- /dev/null
+++ b/protocol/fixtures/operator-v1/import-request.json
@@ -0,0 +1,28 @@
+{
+  "version": 1,
+  "request_id": "meeting-1",
+  "operation_id": "op-import-1",
+  "method": "meeting.import",
+  "params": {
+    "artifact": {
+      "schema_version": 1,
+      "meeting_id": "meeting_0123456789abcdef",
+      "organization_id": "rasa",
+      "project_id": "rasa-community",
+      "source_kind": "ZOOM_LOCAL_TRANSCRIPT",
+      "source_filename": "office-hours.txt",
+      "media_type": "text/plain",
+      "meeting_started_at": "2026-09-05T09:00:00Z",
+      "meeting_timezone": "Europe/London",
+      "participants_as_asserted_by_operator": [
+        "Rod",
+        "Colleague"
+      ],
+      "transcript": "Please prepare individual outreach drafts.",
+      "capture_consent_attested_at": "2026-09-05T10:00:00Z",
+      "retention_policy_ref": "rasa-meetings-v1",
+      "idempotency_key": "rasa-office-hours-20260905"
+    },
+    "sha256": "44c97fc003b2651a72ceef3cc7e9852c075390bc6f7193b53e892ef16b4b8bf2"
+  }
+}
diff --git a/protocol/fixtures/operator-v1/propose-request.json b/protocol/fixtures/operator-v1/propose-request.json
new file mode 100644
index 0000000..112ee21
--- /dev/null
+++ b/protocol/fixtures/operator-v1/propose-request.json
@@ -0,0 +1,9 @@
+{
+  "version": 1,
+  "request_id": "plan-1",
+  "operation_id": "op-plan-1",
+  "method": "plan.propose",
+  "params": {
+    "expected_revision": 0
+  }
+}
diff --git a/protocol/fixtures/operator-v1/settings.json b/protocol/fixtures/operator-v1/settings.json
new file mode 100644
index 0000000..b9cde34
--- /dev/null
+++ b/protocol/fixtures/operator-v1/settings.json
@@ -0,0 +1,33 @@
+{
+  "operator_id": "rod",
+  "shift_id": "rod-20260908-evening",
+  "revision": 1,
+  "timezone": "Europe/London",
+  "availability_source": "DECLARED",
+  "valid_until": "2026-09-09T00:00:00Z",
+  "projects": [
+    {
+      "organization_id": "zeroemployeeorg",
+      "project_id": "zero-employee"
+    }
+  ],
+  "windows": [
+    {
+      "id": "review",
+      "start": "2026-09-08T22:00:00Z",
+      "end": "2026-09-08T23:00:00Z"
+    }
+  ],
+  "rest": [
+    {
+      "id": "rest",
+      "start": "2026-09-08T23:00:00Z",
+      "end": "2026-09-09T00:00:00Z"
+    }
+  ],
+  "policy": {
+    "max_prepared": 10,
+    "window_exceptions": [],
+    "rest_exceptions": []
+  }
+}
diff --git a/protocol/fixtures/operator-v1/submit-request.json b/protocol/fixtures/operator-v1/submit-request.json
new file mode 100644
index 0000000..b05897b
--- /dev/null
+++ b/protocol/fixtures/operator-v1/submit-request.json
@@ -0,0 +1,14 @@
+{
+  "version": 1,
+  "request_id": "submit-1",
+  "operation_id": "op-submit-1",
+  "method": "change.submit",
+  "params": {
+    "scope": {
+      "organization_id": "zeroemployeeorg",
+      "project_id": "zero-employee"
+    },
+    "proposal_id": "proposal_gateway0123456789",
+    "authorization_operation_id": "op-authorize-1"
+  }
+}
diff --git a/protocol/operator-v1.schema.json b/protocol/operator-v1.schema.json
new file mode 100644
index 0000000..1e72910
--- /dev/null
+++ b/protocol/operator-v1.schema.json
@@ -0,0 +1,1376 @@
+{
+  "$schema": "https://json-schema.org/draft/2020-12/schema",
+  "$id": "https://zero.employee/protocol/operator-v1.schema.json",
+  "title": "ZEO scoped operator gateway v1 request",
+  "$ref": "#/$defs/request",
+  "$defs": {
+    "scope": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "organization_id",
+        "project_id"
+      ],
+      "properties": {
+        "organization_id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "project_id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        }
+      }
+    },
+    "window": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "id",
+        "start",
+        "end"
+      ],
+      "properties": {
+        "id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "start": {
+          "type": "string",
+          "format": "date-time"
+        },
+        "end": {
+          "type": "string",
+          "format": "date-time"
+        }
+      }
+    },
+    "policy": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "max_prepared"
+      ],
+      "properties": {
+        "window_exceptions": {
+          "type": "array",
+          "items": {
+            "enum": [
+              "EXCEPTION",
+              "BLOCKED_REPAIR",
+              "UNCERTAINTY"
+            ]
+          },
+          "uniqueItems": true
+        },
+        "rest_exceptions": {
+          "type": "array",
+          "items": {
+            "enum": [
+              "EXCEPTION",
+              "BLOCKED_REPAIR",
+              "UNCERTAINTY"
+            ]
+          },
+          "uniqueItems": true
+        },
+        "max_prepared": {
+          "type": "integer",
+          "minimum": 1,
+          "maximum": 500
+        }
+      }
+    },
+    "settings": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "operator_id",
+        "shift_id",
+        "revision",
+        "timezone",
+        "availability_source",
+        "valid_until",
+        "projects",
+        "windows",
+        "rest",
+        "policy"
+      ],
+      "properties": {
+        "operator_id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "shift_id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "revision": {
+          "type": "integer",
+          "minimum": 1
+        },
+        "timezone": {
+          "type": "string"
+        },
+        "availability_source": {
+          "enum": [
+            "DECLARED",
+            "AUTHORIZED_FREE_BUSY"
+          ]
+        },
+        "valid_until": {
+          "type": "string",
+          "format": "date-time"
+        },
+        "projects": {
+          "type": "array",
+          "items": {
+            "$ref": "#/$defs/scope"
+          },
+          "minItems": 1,
+          "maxItems": 128,
+          "uniqueItems": true
+        },
+        "windows": {
+          "type": "array",
+          "items": {
+            "$ref": "#/$defs/window"
+          },
+          "maxItems": 512
+        },
+        "rest": {
+          "type": "array",
+          "items": {
+            "$ref": "#/$defs/window"
+          },
+          "maxItems": 512
+        },
+        "policy": {
+          "$ref": "#/$defs/policy"
+        }
+      }
+    },
+    "binding": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "scope",
+        "capsule_id",
+        "github_subject_id"
+      ],
+      "properties": {
+        "scope": {
+          "$ref": "#/$defs/scope"
+        },
+        "capsule_id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "github_subject_id": {
+          "type": "integer",
+          "minimum": 1
+        }
+      }
+    },
+    "device": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "id",
+        "operator_id",
+        "revision",
+        "expires_at",
+        "scopes",
+        "capabilities"
+      ],
+      "properties": {
+        "id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "operator_id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "revision": {
+          "type": "integer",
+          "minimum": 1
+        },
+        "revoked": {
+          "type": "boolean"
+        },
+        "expires_at": {
+          "type": "string",
+          "format": "date-time"
+        },
+        "scopes": {
+          "type": "array",
+          "items": {
+            "$ref": "#/$defs/scope"
+          },
+          "minItems": 1,
+          "maxItems": 128,
+          "uniqueItems": true
+        },
+        "capabilities": {
+          "type": "array",
+          "items": {
+            "enum": [
+              "read",
+              "plan",
+              "intake",
+              "decide",
+              "submit"
+            ]
+          },
+          "uniqueItems": true
+        },
+        "bindings": {
+          "type": "array",
+          "items": {
+            "$ref": "#/$defs/binding"
+          }
+        }
+      }
+    },
+    "decision": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "id",
+        "scope",
+        "work_id",
+        "revision",
+        "evidence_digest",
+        "title",
+        "recommendation",
+        "consequence",
+        "class",
+        "question_key",
+        "ready",
+        "estimated_seconds",
+        "priority"
+      ],
+      "properties": {
+        "id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "scope": {
+          "$ref": "#/$defs/scope"
+        },
+        "work_id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "revision": {
+          "type": "integer",
+          "minimum": 1
+        },
+        "evidence_digest": {
+          "type": "string",
+          "pattern": "^[0-9a-fA-F]{64}$"
+        },
+        "title": {
+          "type": "string",
+          "minLength": 1,
+          "maxLength": 512
+        },
+        "recommendation": {
+          "type": "string",
+          "minLength": 1,
+          "maxLength": 4096
+        },
+        "consequence": {
+          "type": "string",
+          "minLength": 1,
+          "maxLength": 4096
+        },
+        "class": {
+          "enum": [
+            "BRIEFING",
+            "MISSING_INFORMATION",
+            "ARTIFACT_REVIEW",
+            "COMPARISON",
+            "CONFIRMATION",
+            "EXCEPTION",
+            "BLOCKED_REPAIR",
+            "UNCERTAINTY"
+          ]
+        },
+        "question_key": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "ready": {
+          "type": "boolean"
+        },
+        "earliest": {
+          "type": "string",
+          "format": "date-time"
+        },
+        "deadline": {
+          "type": "string",
+          "format": "date-time"
+        },
+        "estimated_seconds": {
+          "type": "integer",
+          "minimum": 1,
+          "maximum": 86400
+        },
+        "priority": {
+          "type": "integer",
+          "minimum": 0,
+          "maximum": 100
+        },
+        "resolved": {
+          "type": "boolean"
+        }
+      }
+    },
+    "planRef": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "plan_id",
+        "revision",
+        "input_digest"
+      ],
+      "properties": {
+        "plan_id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "revision": {
+          "type": "integer",
+          "minimum": 1
+        },
+        "input_digest": {
+          "type": "string",
+          "pattern": "^[0-9a-fA-F]{64}$"
+        }
+      }
+    },
+    "correction": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "decision_id",
+        "decision_revision",
+        "kind",
+        "reason"
+      ],
+      "properties": {
+        "decision_id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "decision_revision": {
+          "type": "integer",
+          "minimum": 1
+        },
+        "kind": {
+          "enum": [
+            "DEFER",
+            "DECLINE",
+            "SUPPRESS",
+            "PRIORITY"
+          ]
+        },
+        "until": {
+          "type": "string",
+          "format": "date-time"
+        },
+        "reason": {
+          "type": "string",
+          "minLength": 1,
+          "maxLength": 2048
+        },
+        "scope": {
+          "$ref": "#/$defs/scope"
+        },
+        "question_key": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "priority": {
+          "type": "integer",
+          "minimum": 0,
+          "maximum": 100
+        },
+        "evidence_digest": {
+          "type": "string",
+          "pattern": "^[0-9a-fA-F]{64}$"
+        }
+      }
+    },
+    "slot": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "decision",
+        "window_id",
+        "start",
+        "end"
+      ],
+      "properties": {
+        "decision": {
+          "$ref": "#/$defs/decision"
+        },
+        "window_id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "start": {
+          "type": "string",
+          "format": "date-time"
+        },
+        "end": {
+          "type": "string",
+          "format": "date-time"
+        }
+      }
+    },
+    "plan": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "id",
+        "revision",
+        "input_digest",
+        "state",
+        "compiled_at",
+        "settings_revision",
+        "slots",
+        "held"
+      ],
+      "properties": {
+        "id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "revision": {
+          "type": "integer",
+          "minimum": 1
+        },
+        "input_digest": {
+          "type": "string",
+          "pattern": "^[0-9a-fA-F]{64}$"
+        },
+        "state": {
+          "enum": [
+            "PROPOSED",
+            "RATIFIED",
+            "STALE",
+            "CLOSED"
+          ]
+        },
+        "compiled_at": {
+          "type": "string",
+          "format": "date-time"
+        },
+        "ratified_at": {
+          "type": "string",
+          "format": "date-time"
+        },
+        "settings_revision": {
+          "type": "integer",
+          "minimum": 1
+        },
+        "slots": {
+          "type": "array",
+          "items": {
+            "$ref": "#/$defs/slot"
+          }
+        },
+        "held": {
+          "type": "array",
+          "items": {
+            "type": "object",
+            "additionalProperties": false,
+            "required": [
+              "decision_id",
+              "reason"
+            ],
+            "properties": {
+              "decision_id": {
+                "type": "string",
+                "pattern": "^[A-Za-z0-9_-]{1,128}$"
+              },
+              "reason": {
+                "enum": [
+                  "DURABLE_ANSWER",
+                  "DECLINED",
+                  "NOT_READY",
+                  "PREPARATION_BUFFER_FULL",
+                  "NO_COHERENT_WINDOW"
+                ]
+              }
+            }
+          }
+        }
+      }
+    },
+    "meetingRef": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "scope",
+        "meeting_id"
+      ],
+      "properties": {
+        "scope": {
+          "$ref": "#/$defs/scope"
+        },
+        "meeting_id": {
+          "type": "string",
+          "pattern": "^meeting_[0-9a-z]{16,}$"
+        }
+      }
+    },
+    "changeRef": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "scope",
+        "proposal_id"
+      ],
+      "properties": {
+        "scope": {
+          "$ref": "#/$defs/scope"
+        },
+        "proposal_id": {
+          "type": "string",
+          "pattern": "^proposal_[0-9a-z]{16,}$"
+        }
+      }
+    },
+    "authorize": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "scope",
+        "proposal_id",
+        "observation",
+        "confirmation"
+      ],
+      "properties": {
+        "scope": {
+          "$ref": "#/$defs/scope"
+        },
+        "proposal_id": {
+          "type": "string",
+          "pattern": "^proposal_[0-9a-z]{16,}$"
+        },
+        "observation": {
+          "$ref": "document-change-v1.schema.json#/$defs/observation"
+        },
+        "confirmation": {
+          "$ref": "#/$defs/confirmation"
+        }
+      }
+    },
+    "confirmation": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "proposal_id",
+        "preview_digest",
+        "channel",
+        "recognized_action",
+        "consequence_presented",
+        "consequence_read_back",
+        "explicitly_confirmed"
+      ],
+      "properties": {
+        "proposal_id": {
+          "type": "string",
+          "pattern": "^proposal_[0-9a-z]{16,}$"
+        },
+        "preview_digest": {
+          "$ref": "document-change-v1.schema.json#/$defs/digest"
+        },
+        "channel": {
+          "enum": [
+            "VOICE",
+            "TEXT"
+          ]
+        },
+        "recognized_action": {
+          "const": "submit_for_review"
+        },
+        "consequence_presented": {
+          "const": true
+        },
+        "consequence_read_back": {
+          "type": "boolean"
+        },
+        "explicitly_confirmed": {
+          "const": true
+        },
+        "confirmed_at": {
+          "$ref": "document-change-v1.schema.json#/$defs/dateTime"
+        }
+      },
+      "allOf": [
+        {
+          "if": {
+            "properties": {
+              "channel": {
+                "const": "VOICE"
+              }
+            },
+            "required": [
+              "channel"
+            ]
+          },
+          "then": {
+            "properties": {
+              "consequence_read_back": {
+                "const": true
+              }
+            }
+          }
+        }
+      ]
+    },
+    "request": {
+      "oneOf": [
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "hello"
+            },
+            "params": {
+              "type": "object",
+              "additionalProperties": false,
+              "required": [],
+              "properties": {}
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "work.list"
+            },
+            "params": {
+              "type": "object",
+              "additionalProperties": false,
+              "required": [],
+              "properties": {}
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "plan.get"
+            },
+            "params": {
+              "type": "object",
+              "additionalProperties": false,
+              "required": [],
+              "properties": {}
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "operation.get"
+            },
+            "params": {
+              "type": "object",
+              "additionalProperties": false,
+              "required": [
+                "id"
+              ],
+              "properties": {
+                "id": {
+                  "type": "string",
+                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
+                }
+              }
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "events.list"
+            },
+            "params": {
+              "type": "object",
+              "additionalProperties": false,
+              "required": [
+                "epoch",
+                "after",
+                "limit"
+              ],
+              "properties": {
+                "epoch": {
+                  "type": "string",
+                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
+                },
+                "after": {
+                  "type": "integer",
+                  "minimum": 0
+                },
+                "limit": {
+                  "type": "integer",
+                  "minimum": 1,
+                  "maximum": 128
+                }
+              }
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "meeting.get"
+            },
+            "params": {
+              "$ref": "#/$defs/meetingRef"
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "change.get"
+            },
+            "params": {
+              "$ref": "#/$defs/changeRef"
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params",
+            "operation_id"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "plan.propose"
+            },
+            "params": {
+              "type": "object",
+              "additionalProperties": false,
+              "required": [
+                "expected_revision"
+              ],
+              "properties": {
+                "expected_revision": {
+                  "type": "integer",
+                  "minimum": 0
+                }
+              }
+            },
+            "operation_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params",
+            "operation_id"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "plan.ratify"
+            },
+            "params": {
+              "$ref": "#/$defs/planRef"
+            },
+            "operation_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params",
+            "operation_id"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "plan.shutdown"
+            },
+            "params": {
+              "$ref": "#/$defs/planRef"
+            },
+            "operation_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params",
+            "operation_id"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "plan.correct"
+            },
+            "params": {
+              "type": "object",
+              "additionalProperties": false,
+              "required": [
+                "plan_id",
+                "revision",
+                "input_digest",
+                "correction"
+              ],
+              "properties": {
+                "plan_id": {
+                  "type": "string",
+                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
+                },
+                "revision": {
+                  "type": "integer",
+                  "minimum": 1
+                },
+                "input_digest": {
+                  "type": "string",
+                  "pattern": "^[0-9a-fA-F]{64}$"
+                },
+                "correction": {
+                  "$ref": "#/$defs/correction"
+                }
+              }
+            },
+            "operation_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params",
+            "operation_id"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "presentation.record"
+            },
+            "params": {
+              "type": "object",
+              "additionalProperties": false,
+              "required": [
+                "plan_id",
+                "revision",
+                "input_digest",
+                "decision_id",
+                "decision_revision"
+              ],
+              "properties": {
+                "plan_id": {
+                  "type": "string",
+                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
+                },
+                "revision": {
+                  "type": "integer",
+                  "minimum": 1
+                },
+                "input_digest": {
+                  "type": "string",
+                  "pattern": "^[0-9a-fA-F]{64}$"
+                },
+                "decision_id": {
+                  "type": "string",
+                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
+                },
+                "decision_revision": {
+                  "type": "integer",
+                  "minimum": 1
+                }
+              }
+            },
+            "operation_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params",
+            "operation_id"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "meeting.import"
+            },
+            "params": {
+              "type": "object",
+              "additionalProperties": false,
+              "required": [
+                "artifact",
+                "sha256"
+              ],
+              "properties": {
+                "artifact": {
+                  "$ref": "meeting-v1.schema.json#/$defs/admitTranscriptRequest"
+                },
+                "sha256": {
+                  "type": "string",
+                  "pattern": "^[0-9a-fA-F]{64}$"
+                }
+              }
+            },
+            "operation_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params",
+            "operation_id"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "meeting.decide"
+            },
+            "params": {
+              "type": "object",
+              "additionalProperties": false,
+              "required": [
+                "scope",
+                "meeting_id",
+                "interpretation_id",
+                "action_id",
+                "artifact_sha256",
+                "state"
+              ],
+              "properties": {
+                "scope": {
+                  "$ref": "#/$defs/scope"
+                },
+                "meeting_id": {
+                  "type": "string",
+                  "pattern": "^meeting_[0-9a-z]{16,}$"
+                },
+                "interpretation_id": {
+                  "type": "string",
+                  "pattern": "^interpretation_[0-9a-z]{16,}$"
+                },
+                "action_id": {
+                  "type": "string",
+                  "pattern": "^action_[0-9a-z]{16,}$"
+                },
+                "artifact_sha256": {
+                  "type": "string",
+                  "pattern": "^[0-9a-fA-F]{64}$"
+                },
+                "state": {
+                  "enum": [
+                    "CONFIRMED",
+                    "REFUSED"
+                  ]
+                }
+              }
+            },
+            "operation_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params",
+            "operation_id"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "change.authorize"
+            },
+            "params": {
+              "$ref": "#/$defs/authorize"
+            },
+            "operation_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "method",
+            "params",
+            "operation_id"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            },
+            "method": {
+              "const": "change.submit"
+            },
+            "params": {
+              "type": "object",
+              "additionalProperties": false,
+              "required": [
+                "scope",
+                "proposal_id",
+                "authorization_operation_id"
+              ],
+              "properties": {
+                "scope": {
+                  "$ref": "#/$defs/scope"
+                },
+                "proposal_id": {
+                  "type": "string",
+                  "pattern": "^proposal_[0-9a-z]{16,}$"
+                },
+                "authorization_operation_id": {
+                  "type": "string",
+                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
+                }
+              }
+            },
+            "operation_id": {
+              "type": "string",
+              "pattern": "^[A-Za-z0-9_-]{1,128}$"
+            }
+          }
+        },
+        {
+          "type": "object",
+          "additionalProperties": false,
+          "required": [
+            "version",
+            "request_id",
+            "operation_id",
+            "method",
+            "params"
+          ],
+          "properties": {
+            "version": {
+              "const": 1
+            },
+            "request_id": {
+              "$ref": "#/$defs/planRef/properties/plan_id"
+            },
+            "operation_id": {
+              "$ref": "#/$defs/planRef/properties/plan_id"
+            },
+            "method": {
+              "const": "availability.update"
+            },
+            "params": {
+              "type": "object",
+              "additionalProperties": false,
+              "required": [
+                "shift_id",
+                "timezone",
+                "valid_until",
+                "windows",
+                "rest",
+                "policy",
+                "expected_revision"
+              ],
+              "properties": {
+                "shift_id": {
+                  "type": "string",
+                  "pattern": "^[A-Za-z0-9_-]{1,128}$"
+                },
+                "timezone": {
+                  "type": "string"
+                },
+                "valid_until": {
+                  "type": "string",
+                  "format": "date-time"
+                },
+                "windows": {
+                  "type": "array",
+                  "items": {
+                    "$ref": "#/$defs/window"
+                  },
+                  "maxItems": 512
+                },
+                "rest": {
+                  "type": "array",
+                  "items": {
+                    "$ref": "#/$defs/window"
+                  },
+                  "maxItems": 512
+                },
+                "policy": {
+                  "$ref": "#/$defs/policy"
+                },
+                "expected_revision": {
+                  "type": "integer",
+                  "minimum": 1
+                }
+              }
+            }
+          }
+        }
+      ]
+    },
+    "reply": {
+      "type": "object",
+      "additionalProperties": false,
+      "required": [
+        "version",
+        "request_id"
+      ],
+      "properties": {
+        "version": {
+          "const": 1
+        },
+        "request_id": {
+          "type": "string",
+          "pattern": "^[A-Za-z0-9_-]{1,128}$"
+        },
+        "result": {},
+        "error": {
+          "type": "string",
+          "minLength": 1
+        }
+      },
+      "oneOf": [
+        {
+          "required": [
+            "result"
+          ],
+          "not": {
+            "required": [
+              "error"
+            ]
+          }
+        },
+        {
+          "required": [
+            "error"
+          ],
+          "not": {
+            "required": [
+              "result"
+            ]
+          }
+        }
+      ]
+    }
+  }
+}

```


## Verification evidence: compiled-cli-local-recovery-v1.json

```text
{
  "proof": "real compiled CLI and real coordinator on disposable local runtime",
  "ssh_tested": false,
  "real_provider_tested": false,
  "hello_build_identity_available": true,
  "hello_cursor_present": true,
  "dropped_reply_replayed_original_plan": true,
  "gateway_death_left_daemon_running": true,
  "daemon_restart_preserved_epoch_and_operation": true,
  "existing_channel_revocation_enforced": true,
  "completed_at": "2026-09-08T22:52:49.134490Z",
  "status": "PASS"
}

```


## Verification evidence: runtime-make-verify-v1.log

```text
project registry valid
  zeo-runtime: ACTIVE (verify-runtime, verify-projects)
  zeo-app: PLANNED (verify-app)
[34mRunning Python doctrine gate...(B[m

[34m[1/5] format-check(B[m
[34mChecking formatting with ruff...(B[m
169 files already formatted

[34m[2/5] lint(B[m
[34mRunning ruff linter...(B[m
All checks passed!

[34m[3/5] release-fragment(B[m
release-fragment: minor covers 11 public path(s)

[34m[4/5] test(B[m
[34mRunning pytest suite via uv...(B[m
........................................................................ [  6%]
........................................................................ [ 12%]
........................................................................ [ 18%]
........................................................................ [ 24%]
...s.................................................................... [ 31%]
........................................................................ [ 37%]
........................................................................ [ 43%]
........................................................................ [ 49%]
........................................................................ [ 56%]
........................................................................ [ 62%]
........................................................................ [ 68%]
........................................................................ [ 74%]
........................................................................ [ 80%]
........................................................................ [ 87%]
........................................................................ [ 93%]
........................................................................ [ 99%]
.....                                                                    [100%]
=========================== short test summary info ============================
SKIPPED [1] tests/test_digest_item4.py:187: sibling org repo's tools/hooks/zeo-digest.sh not found - structural tests above still cover the port
1156 passed, 1 skipped in 61.95s (0:01:01)

[34m[5/5] Python distribution coexistence(B[m
Building source distribution...
Building wheel from source distribution...
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-go5clkij/dist/zero_employee-0.12.0.tar.gz
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-go5clkij/dist/zero_employee-0.12.0-py3-none-any.whl
Using CPython 3.12.13
Creating virtual environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-go5clkij/venv
Activate with: source /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-go5clkij/venv/bin/activate
Using Python 3.12.13 environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-go5clkij/venv
Resolved 21 packages in 3ms
Prepared 1 package in 6ms
Installed 21 packages in 35ms
 + annotated-doc==0.0.5
 + annotated-types==0.8.0
 + certifi==2026.7.22
 + charset-normalizer==3.5.1
 + idna==3.19
 + markdown-it-py==4.2.0
 + mdurl==0.1.2
 + pydantic==2.13.5
 + pydantic-core==2.46.5
 + pygments==2.21.0
 + pyyaml==6.0.3
 + regex==2026.9.3
 + requests==2.34.2
 + rich==15.0.0
 + shellingham==1.5.4
 + tiktoken==0.14.0
 + typer==0.27.2
 + typing-extensions==4.16.0
 + typing-inspection==0.4.4
 + urllib3==2.7.0
 + zero-employee==0.12.0 (from file:///var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-go5clkij/dist/zero_employee-0.12.0-py3-none-any.whl)
0.12.0
python-distribution: wheel/sdist isolated; installed zeo entry point works

[32m=== make verify-python GREEN ===(B[m
[34mRunning Go Unit 1 gate...(B[m
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	4.578s
ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.539s
ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.979s
ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	2.242s
ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.783s
ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	2.720s
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	9.487s
ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.928s
ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	24.410s
ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	2.515s
ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	24.727s
ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	19.603s
ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	2.476s
ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.741s
ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	84.755s
ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	2.800s
ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	2.319s
ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.972s
?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.970s
ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.465s
ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	51.123s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	30.347s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.719s
ok  	github.com/zeroemployeeorg/zero-employee/internal/store	2.582s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	2.004s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	24.219s
[32m=== make verify-go GREEN ===(B[m

[32m=== make verify GREEN (registry + active projects) ===(B[m

```
