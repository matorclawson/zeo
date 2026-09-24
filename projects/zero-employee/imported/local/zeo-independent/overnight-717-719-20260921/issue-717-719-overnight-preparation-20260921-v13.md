# Issues 717 and 719 — overnight preparation checkpoint 13

PREPARED / UNQUALIFIED. No completion, activation, deployment or SHIPPED claim.
Repository: rodriveracom/zero-employee
Local branch: codex/ci-review-reliability-20260921 (not pushed)
Source head: 0c76b87133fe3b838e84395a35ee67be1fab2f15
Exact patch baseline: a5d36b9ea21f98e39e03f842dcc0cb0ba3e6efdd (checkpoint 12)

C1 source now gates SSH exec on retained session/child authority, closes new
connection admission on hold while retaining established streams, and classifies
attributed active work separately from unknown provider observations. Parking
requires fresh idle proof before closing transport/stopping the guest service;
the durable owner remains. A policy-bounded, persisted drain episode cannot be
reset by a repeated invocation, including after authentication failures.

A private Unix supervisor endpoint supports status and retained hold requests.
The client verifies process/socket/custody identity and treats lost acknowledgement
as unknown without retransmission. These host identity checks are not an
organization-principal authorization boundary or binary qualification proof.

For v2 policies explicitly configuring drain_observation, Serve now owns the
supervisor and transport lifetime. Holds cancel admission observations and startup
authentication, independently of transport. The watcher is joined before drain.
Verified idle closes the control endpoint and releases the host reservation but
retains the durable owner for reconciliation. HELD/HELD_UNKNOWN retains the Serve
frame, reservation, transport context and endpoint; repeated holds cannot reset
the spent episode. Idle status follows retention of the durable drain result.

Material limits: existing policies without drain configuration keep legacy
shutdown. No installed-policy cutover occurred. There is no resume/explicit retry
supervisor verb. Cancellation cannot undo a provider PATCH already transmitted.
Real active workflows, reconnect behavior, process-death recovery, storage faults,
production Unix control-to-drain integration, and host reservation lifetime remain
unqualified. Legacy v1 migration and the owner-removal/reconciliation-record crash
gap remain open. Retained unknown state is not permission to force-stop or restart.

ALL added behavioral fixtures remain UNRUN. They include gated child-to-exec,
provider attribution, bounded drain, Unix control/client, supervised cancellation,
and process-isolated repeated-hold witnesses with injected boundaries. The latter
use an owned/reaped child test process and do not prove real SSH/provider/flock
behavior. Current edits received gofmt and git diff --check only. Last qualified
installed static checker run was at fc2e739, predating these changes; its results
do not qualify this head. No candidate compilation, tests or model execution ran.

No source push or live worker/controller/provider mutation. Named venue delegation
remains outstanding under ruling5754861521; old qualification requests are stale.
Full #717/#719 scope remains active: C1 qualification, operational acts, act9,
PR132 current-head App attestation, GitHub review-publication bridge, orchestration,
accounting, and the accepted work-ledger program. This is an incremental review
packet, not a reduced definition of completion. Issue717 was read before this
packet: no comments appeared after checkpoint12 comment5757721534.

## Exact incremental commits
ae9fe4720e2d164eb653d2f3238c1af557206579 feat(ci): gate SSH exec on retained child custody
4a26c2c8efe5f1f0dc158162855d73a1f1b35a45 test(ci): prepare retained transport gate exec fixtures
c284cb59d6d5e563214aa98a335f646c0e219321 feat(ci): close new connection admission during scheduling hold
3b12e1a399015ca8a67fb14edef9228f5f1815b6 feat(ci): park drained workers without releasing custody
f50b87f4c1aa5eefeb51fffc20f4de9b13720c7d feat(ci): distinguish attributed active work during drain
01b4ba3c06ff59dfe43660de0c0d4669f069ff5f feat(ci): bound drain observations to a retained policy episode
a82a5fb24a4b8accc3a849a807bf292bd7882ef1 feat(ci): prepare generation-bound supervisor control channel
735217ec4343bbf25b15a661558efac9e0fa96a6 feat(ci): add verified supervisor status and hold clients
2ac64c3304da0a951dacbbc3e9e8b5e3899ade5b Retain supervised worker custody through bounded drain
5b5c5384d0958e6f4facf8be16d0dbae3f79e125 Prepare process-isolated unresolved custody witnesses
0c76b87133fe3b838e84395a35ee67be1fab2f15 Cancel admission observations when supervised hold arrives

## Exact incremental source patch

```diff
diff --git a/cmd/zeo/ci_worker.go b/cmd/zeo/ci_worker.go
index aa9dd164..aa095f39 100644
--- a/cmd/zeo/ci_worker.go
+++ b/cmd/zeo/ci_worker.go
@@ -15,7 +15,7 @@ import (
 
 func workerCICommand(args []string) error {
 	if len(args) == 0 {
-		return errors.New("usage: zeo ci worker <install|inventory|launchd|serve|reconcile|transition> --runtime-root ROOT --plan ID")
+		return errors.New("usage: zeo ci worker <install|inventory|launchd|serve|supervisor-status|hold|reconcile|transition> --runtime-root ROOT --plan ID")
 	}
 	f := flag.NewFlagSet("ci worker", flag.ContinueOnError)
 	root := f.String("runtime-root", "", "private host runtime root")
@@ -54,6 +54,19 @@ func workerCICommand(args []string) error {
 	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
 	defer cancel()
 	switch args[0] {
+	case "supervisor-status", "hold":
+		if *file != "" || *id == "" {
+			return errors.New("ci.worker_options_invalid")
+		}
+		operation := "status"
+		if args[0] == "hold" {
+			operation = "hold"
+		}
+		status, err := s.WorkerSupervisorControl(ctx, *id, operation)
+		if err != nil {
+			return err
+		}
+		return writeBufferedJSON(status)
 	case "inventory":
 		if *id != "" || *file != "" {
 			return errors.New("ci.worker_options_invalid")
diff --git a/cmd/zeo/main.go b/cmd/zeo/main.go
index eea28073..54a8ebc9 100644
--- a/cmd/zeo/main.go
+++ b/cmd/zeo/main.go
@@ -16,6 +16,7 @@ import (
 	"github.com/zeroemployeeorg/zero-employee/internal/boundedtool"
 	"github.com/zeroemployeeorg/zero-employee/internal/domain"
 	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
 	"github.com/zeroemployeeorg/zero-employee/internal/migrate"
 	"github.com/zeroemployeeorg/zero-employee/internal/service"
 	"github.com/zeroemployeeorg/zero-employee/internal/service/launchd"
@@ -56,6 +57,8 @@ func run(args []string) error {
 		return inferenceCommand(args[1:])
 	case "inference-engine-child":
 		return lifecycle.ExecEvidenceEngine(args[1:])
+	case "worker-transport-child":
+		return localci.ExecWorkerTransport(args[1:])
 	case "operator":
 		return operatorCommand(args[1:])
 	case "gateway":
diff --git a/docs/worker-custody-recovery-717.md b/docs/worker-custody-recovery-717.md
index 4488727d..8d2c5cd1 100644
--- a/docs/worker-custody-recovery-717.md
+++ b/docs/worker-custody-recovery-717.md
@@ -284,7 +284,8 @@ The supervisor implementation must preserve this distinction:
    cancellation cannot cancel the supervisor's transport context. Status reads
    cannot enable, retry credentials, clear a hold or transfer custody.
 
-Neither the transport session journal nor this control channel exists yet.
+The prepared transport journal is described below; the control channel is still
+unimplemented.
 Checking the creator PID alone before OpenTransport would break supported explicit
 transitions without providing a valid transfer protocol; it is not the intended
 implementation. The existing destructive Serve shutdown remains outstanding.
@@ -331,8 +332,8 @@ changed evidence invalidates the retained closure. Child directories are bounded
 to the four expected files. A prepared process witness fixture retains an actual
 owned child identity, closes its inherited lifetime pipe, waits for that child,
 and checks terminal evidence tampering refusal. It remains unexecuted and is not
-an SSH/provider/workflow qualification. Gated child startup and full crash
-qualification still remain outstanding.
+an SSH/provider/workflow qualification. Full crash qualification remains
+outstanding; the prepared gate is described below.
 
 ## Prepared explicit crashed-session closure
 
@@ -359,3 +360,217 @@ children, interruption at every write boundary, guest/provider races and the ful
 success path still require qualification. Ordinary ReconcileFence remains
 destructive; this closure protocol does not solve active-work preservation or the
 owner-removal-to-terminal-reconciliation-record crash gap.
+
+## Prepared pre-exec SSH gate
+
+Both SSH children now start as a bounded internal worker-transport-child helper
+through the running runtime executable. The parent retains launch intent with
+the exact argument digest, starts the helper with an inherited pipe, retains and
+verifies its kernel identity, rechecks custody, then writes one authorization byte
+and closes the pipe. Failure closes the gate without authorization while retaining
+the owned process handle and Wait goroutine for cleanup.
+
+The helper requires a same-user pipe, exactly one valid byte followed by EOF, and
+a maximum 30-second gate wait. It then reads the installed policy, exact retained
+owner/session/launch/child binding, verifies its own and its parent's kernel
+identity, refuses an already-closed session, matches SSH argument bytes and checks
+the installed SSH executable pin before exec. The child record identifies the
+pre-exec helper incarnation; exec retains that incarnation, and absence checks do
+not confuse an executable change with process death. Parent and SSH environments
+remain explicitly constructed without forge credentials.
+
+Prepared gate fixtures cover EOF without authorization, wrong/repeated tokens,
+accepted token plus EOF and refusal of a regular-file gate. They remain unexecuted.
+They do not qualify the complete helper-to-SSH path, timeout behavior, parent
+crashes, exec failures or hostile replacement races. Independent recovery still
+refuses missing child bindings; no new absence inference is introduced by the
+gate. Supervisor/control-channel lifetime separation remains outstanding.
+
+A further prepared helper-to-exec fixture uses a parent-owned test process and a
+pinned harmless script that writes only a scratch marker. It calls the production
+ExecWorkerTransport entry point in that process, retaining the actual kernel
+child identity before releasing the gate. Cases include authorized execution,
+EOF without a token, absent child binding, changed arguments, changed child birth
+identity, a closed session, modified executable bytes and changed owner policy.
+It asserts no marker before authorization or after any refusal; a process timeout
+is explicitly a failure, not refusal evidence. This fixture is unexecuted. It
+does not cover production CLI dispatch, the parent's complete OpenTransport path,
+actual SSH, provider behavior or independent supervisor lifetime.
+
+## Prepared connection-admission hold
+
+After exact reservation/owner/generation checks, HoldScheduling now closes the
+proxy listener before attempting provider pause or processing a retained auth
+hold. It clears the listener under the same mutex that proxy uses before adding
+accepted connections to the established-stream set. Already registered streams,
+SSH command handles and the guest service are untouched. Provider or storage
+failure cannot silently reopen admission. A failed close remains HELD_UNKNOWN;
+it does not authorize destructive Fence or claim that provider scheduling paused.
+
+Prepared loopback-listener and pipe fixtures cover already-paused success, 401
+and 503 responses, refusal of new connections and continued data transfer on an
+existing stream with unchanged owner/SSH handles. No SSH process is started by
+these fixtures, and they remain unexecuted. Actual gRPC reconnect behavior and
+workflow survival require qualification. Serve still does not invoke the hold;
+its observer/transport lifetime and shutdown integration remain outstanding.
+
+## Prepared idle parking boundary
+
+ParkDrained composes the one-way scheduling hold with a fresh drain observation.
+It retains the host reservation through observation and parking, writes and reads
+back a generation-bound park intent, then closes transport and stops the guest
+only after the idle proof. It does not repeat the provider pause mutation. It
+rechecks stopped-service/container/provider quiescence, pause and custody, closes
+the owned transport session, then retains a private HELD_IDLE readback. Neither
+the owner claim nor reservation is released. Any failure leaves the result held
+or unknown and cannot justify release or re-enable.
+
+Legacy Fence now calls factored transport/service-stop helpers with its existing
+ordering and behavior. The new parking boundary does not call Fence. Prepared
+Linux fake-SSH/provider fixtures exercise idle parking and provider-active,
+container-active and pause-lost refusals, with original owner bytes retained and
+existing pipe/service untouched on pre-parking refusal. Idle closure requires EOF,
+not a read timeout. These fixtures are unexecuted and do not prove real workflow
+survival. Serve still does not call this boundary: the independent supervisor and
+control-channel integration remain required before C1/F14 can be considered done.
+
+## Known active work versus unresolved observations
+
+Provider inventory now has a distinct owned-execution-active result. Running and
+pending summaries require matching positive pipeline identity, commit, state and
+rerun count in detail. The active classifier requires unique workflow IDs, exact
+pipeline linkage, consistent timestamps and assignment of every nonterminal
+assigned workflow to this worker. Unknown states, foreign assignments, missing
+workflows and inconsistent evidence remain unresolved. Assigned pending work can
+be known active before any container exists.
+
+A known active repository does not end the inventory: remaining repositories and
+pages are inspected, and any uncertainty overrides the active classification.
+Only a complete bounded scan may return the distinct active result. ParkDrained
+reports DRAINING for that result without stopping transport/service. Other errors
+remain held/unknown. Prepared attribution and multi-repository TLS fixtures are
+unexecuted. This supplies a classifier for a future bounded observation loop;
+it does not introduce automatic retries or relax authentication/storage holds.
+
+## Prepared bounded drain episode
+
+An explicitly configured v2 worker policy may now pin drain_observation limits:
+1–120 attempts, a 1–60 second interval and at most 3600 elapsed seconds. Omission
+preserves existing policy bytes and does not enable this behavior. DrainOwned
+retains a single-use generation/owner/policy/time-bound episode before any drain
+attempt. Any existing episode, including one interrupted before result retention,
+refuses another invocation; restart cannot silently reset the budget.
+
+The bounded loop invokes ParkDrained again only for its exact DRAINING plus
+owned-execution-active result. Authentication refusal, unknown evidence, changed
+custody, cancellation and budget exhaustion stop observations while retaining
+custody. The result is privately retained and strictly read back. A lifetime mutex
+prevents reservation or owner release during the episode, including timer waits.
+Returning HELD/HELD_UNKNOWN does not authorize Fence, transport cancellation or
+release. The caller must preserve its independently owned transport lifetime.
+
+Prepared fixtures cover active-to-idle, budget exhaustion, immediate auth/unknown
+refusal, cancellation, changed custody and a durable episode that cannot restart
+after 401. They are unexecuted. This loop is not yet connected to Serve or a
+supervisor control channel, and it does not add retries for storage deadlines or
+other uncertain observations. Those integration and qualification requirements
+remain outstanding.
+
+## Prepared supervisor control listener
+
+The local supervisor-control component exposes only status and hold, bound to the
+exact custody generation. Startup requires the installed v2 drain policy, held
+reservation, matching owner and the generation's creating kernel process. This
+starts the initial supervisor listener; it does not authorize a later process to
+adopt transport or a retained claim. A private descriptor binds owner, process and
+socket. Existing socket paths are refused, not replaced or deleted on startup.
+
+Requests use strict bounded JSON and kernel peer identity with matching host UID
+and runtime executable path. These are host control fences, not organization
+principal authorization or independent executable qualification. There are eight
+concurrent connection slots and two-second network deadlines. Status does not
+contact providers. Hold retention precedes notification and acknowledgement;
+duplicates preserve the original requester and do not notify twice. A same-process
+listener restart observes a retained hold. Client disconnect cannot cancel worker
+transport. Shutdown closes only this listener and unlinks only the same socket
+inode, retaining descriptor and request evidence.
+
+Prepared private Unix-socket fixtures cover status, invalid/ambiguous/wrong-generation
+requests, durable hold acknowledgement, duplicate notification refusal, retained
+request after listener restart and preservation of a replacement pathname. They
+remain unexecuted. The component is not yet started by Serve, and its notification
+is not yet connected to the bounded drain episode. No live listener was started by
+preparing this source; supervisor lifetime integration and qualification remain.
+
+The prepared client is exposed as `zeo ci worker supervisor-status` and
+`zeo ci worker hold`, with the existing runtime-root and plan flags. It reads no
+provider credentials. It requires the exact retained owner/descriptor, private
+socket directory and owner-only socket, checks the server's kernel incarnation
+before connecting and its kernel peer identity on the connected socket, and
+refuses pathname replacement. The bounded exchange accepts only the expected
+generation/schema/state. A hold acknowledgement also requires the durable request
+readback. A lost or malformed reply is UNKNOWN and is never resent automatically.
+Missing servers are refused without starting a replacement.
+
+Prepared Unix-socket client fixtures cover status, hold, unsupported operations,
+missing server and a retained hold whose reply is deliberately dropped, with no
+second connection. They are unexecuted. The CLI does not start the still-unwired
+supervisor; production Serve integration remains required before these commands
+can control a running worker from the new implementation.
+
+### Prepared Serve integration: supervised drain lifetime
+
+For a v2 policy that explicitly configures `drain_observation`, `ServeWorker`
+now opens the retained supervisor control endpoint after claiming custody.
+The transport context belongs to the Serve frame and survives cancellation of
+its observation context. A hold request, observation cancellation, or an error
+after control establishment enters the single persisted drain episode.
+Validated continuing active work publishes DRAINING. HELD_IDLE is published
+only after the episode result and admission record have been retained.
+
+Verified idle closes the control endpoint and releases the host reservation,
+but keeps the durable owner for explicit reconciliation. HELD or HELD_UNKNOWN
+keeps the Serve frame, reservation, transport context and control endpoint
+alive. Further hold requests do not reset or retry the spent episode. There is
+no resume or explicit retry control operation in this slice; recovery from an
+unresolved episode still needs the separately authorized recovery procedure.
+Policies without drain observation keep the legacy shutdown path. This is
+prepared source, not an installed-policy cutover or runtime qualification.
+
+Prepared admission fixtures cover observation cancellation, explicit hold and
+an enable error, checking transport lifetime through drain, one startup fence,
+reservation release only after idle, and retained ownership. They have not been
+compiled or run. Process-isolated unknown-state lifetime, reconnect behavior,
+real process death, storage failures and provider/guest interruption still need
+qualification in a named authorized venue. The synchronous unresolved wait is
+intentional; it must not be replaced with a detached goroutine or a timeout
+that falls into destructive cleanup.
+
+Prepared subprocess lifetime witnesses now cover HELD and HELD_UNKNOWN after
+observation cancellation. The parent owns a bounded child test process and
+reaps it; the child retains the actual Serve frame and responds to three
+successive hold challenges. Each challenge checks one drain only, an uncanceled
+transport context, no second fence, no reservation or owner release, and an
+open control abstraction. Deadline expiry is failure, not proof. These are
+prepared, unrun fixtures using an injected backend, not evidence for live SSH,
+provider state, durable host reservation, or the production Unix control path.
+A separate prepared drain fixture checks that progress cannot publish idle
+before final result retention and that progress-record failure stops attempts.
+
+### Prepared hold cancellation during startup
+
+The supervised Serve frame now owns a joined observation watcher. A retained
+hold cancels admission before preparation; a hold received during checks or
+Enable cancels their observation context, including authentication waits.
+Proxy admission checks combine that context with the connection context.
+Transport children retain their separate lifetime context. Cleanup cancels and
+joins the watcher before taking the admission gate and entering drain, so later
+holds belong exclusively to the unresolved-custody frame. A fresh context check
+also precedes the provider enable call, and a canceled startup does not publish
+ENABLED after Enable returns.
+
+Cancellation is not a rollback of a provider request already transmitted, nor
+is hold acknowledgement proof that the provider has paused. Such outcomes still
+require the one-way pause/readback and bounded drain path. Prepared fixtures
+add hold-during-authentication and retained-startup-hold/watcher-join coverage.
+They remain unrun; provider-request races require named-venue qualification.
diff --git a/internal/localci/worker_admission.go b/internal/localci/worker_admission.go
index a06e68a3..5d2c070d 100644
--- a/internal/localci/worker_admission.go
+++ b/internal/localci/worker_admission.go
@@ -49,6 +49,7 @@ type WorkerAdmissionState struct {
 type WorkerAdmission struct {
 	Backend  WorkerAdmissionBackend
 	Interval time.Duration
+	custody  *workerAdmissionCustody
 }
 
 func (a WorkerAdmission) record(ctx context.Context, state string, cause error) error {
@@ -69,6 +70,17 @@ func (a WorkerAdmission) Serve(ctx context.Context) (result error) {
 		return errors.New("ci.worker_admission_options_invalid")
 	}
 	b := a.Backend
+	transportCtx := ctx
+	if a.custody != nil {
+		if a.custody.open == nil || a.custody.drain == nil {
+			return errors.New("ci.worker_supervisor_options_invalid")
+		}
+		var cancel context.CancelFunc
+		transportCtx, cancel = context.WithCancel(context.WithoutCancel(ctx))
+		defer cancel()
+	}
+	var control workerCustodyControl
+	var stopObservation func()
 	// Existing or uncertain custody requires explicit reconciliation. Reading
 	// it must precede any destructive fence, including before a reservation wait.
 	prior, err := b.PriorOwnership(ctx)
@@ -104,9 +116,21 @@ func (a WorkerAdmission) Serve(ctx context.Context) (result error) {
 	var gate sync.Mutex
 	closed := false
 	defer func() {
+		if stopObservation != nil {
+			stopObservation()
+		}
 		gate.Lock()
 		closed = true
 		gate.Unlock()
+		if control != nil {
+			if result == context.Canceled && ctx.Err() == context.Canceled {
+				result = nil
+			}
+			result = a.finishCustody(transportCtx, control, result)
+			control.close()
+			release()
+			return
+		}
 		cleanup, cancel := context.WithTimeout(context.Background(), 30*time.Second)
 		defer cancel()
 		fenceErr := b.Fence(cleanup)
@@ -142,36 +166,79 @@ func (a WorkerAdmission) Serve(ctx context.Context) (result error) {
 		return err
 	}
 	claimed = true
+	if a.custody != nil {
+		control, err = a.custody.open(transportCtx)
+		if err != nil {
+			return err
+		}
+		ctx, stopObservation = workerAdmissionObservation(ctx, control.requests())
+	}
+	requestedHold := func() bool {
+		if control == nil {
+			return false
+		}
+		return ctx.Err() != nil
+	}
+	if requestedHold() {
+		return nil
+	}
 	if err = a.record(ctx, "PREPARING", nil); err != nil {
 		return err
 	}
 	if err = b.Prepare(ctx); err != nil {
 		return err
 	}
+	if requestedHold() {
+		return nil
+	}
 	check := func(c context.Context) error {
 		gate.Lock()
 		defer gate.Unlock()
 		if closed {
 			return errors.New("ci.worker_admission_closed")
 		}
-		return b.Check(c)
+		if control == nil {
+			return b.Check(c)
+		}
+		if ctx.Err() != nil {
+			return ctx.Err()
+		}
+		observation, cancel := context.WithCancel(ctx)
+		stop := context.AfterFunc(c, cancel)
+		defer stop()
+		defer cancel()
+		if c.Err() != nil {
+			return c.Err()
+		}
+		return b.Check(observation)
 	}
 	if err = check(ctx); err != nil {
 		return err
 	}
-	if err = b.OpenTransport(ctx, check); err != nil {
+	if err = b.OpenTransport(transportCtx, check); err != nil {
 		return err
 	}
 	// Check again after transport establishment; connecting is not admission.
 	if err = check(ctx); err != nil {
 		return err
 	}
+	if requestedHold() {
+		return nil
+	}
 	if err = b.Enable(ctx); err != nil {
 		return err
 	}
+	if requestedHold() {
+		return nil
+	}
 	if err = a.record(ctx, "ENABLED", nil); err != nil {
 		return err
 	}
+	if control != nil {
+		if err = control.setState("ENABLED"); err != nil {
+			return err
+		}
+	}
 	ticker := time.NewTicker(a.Interval)
 	defer ticker.Stop()
 	for {
diff --git a/internal/localci/worker_admission_custody.go b/internal/localci/worker_admission_custody.go
new file mode 100644
index 00000000..becd6f7b
--- /dev/null
+++ b/internal/localci/worker_admission_custody.go
@@ -0,0 +1,83 @@
+package localci
+
+import (
+	"context"
+	"errors"
+)
+
+type workerCustodyControl interface {
+	requests() <-chan struct{}
+	setState(string) error
+	close()
+}
+
+type workerAdmissionCustody struct {
+	open  func(context.Context) (workerCustodyControl, error)
+	drain func(context.Context, func(WorkerDrainResult) error) (WorkerDrainResult, error)
+}
+
+func (c *workerSupervisorControl) requests() <-chan struct{} { return c.hold }
+
+// A hold cancels admission observations, including authentication in Enable,
+// independently of the transport lifetime. The owner joins this watcher before
+// draining, so only the retained Serve frame consumes subsequent hold requests.
+func workerAdmissionObservation(parent context.Context, requests <-chan struct{}) (context.Context, func()) {
+	ctx, cancel := context.WithCancel(parent)
+	stop, done := make(chan struct{}), make(chan struct{})
+	// A request retained before startup must fence the first observation too.
+	select {
+	case <-requests:
+		cancel()
+	default:
+	}
+	go func() {
+		defer close(done)
+		select {
+		case <-requests:
+			cancel()
+		case <-ctx.Done():
+		case <-stop:
+		}
+	}()
+	return ctx, func() {
+		cancel()
+		close(stop)
+		<-done
+	}
+}
+
+// This remains in the owning Serve frame. Unknown custody does not return into
+// deferred transport cancellation, release the reservation, or run Fence. The
+// control endpoint stays available; duplicate holds cannot reset the episode.
+func (a WorkerAdmission) finishCustody(ctx context.Context, control workerCustodyControl, cause error) error {
+	_ = control.setState("HELD_UNKNOWN")
+	out, err := a.custody.drain(ctx, func(progress WorkerDrainResult) error {
+		if err := control.setState(progress.State); err != nil {
+			return err
+		}
+		return a.record(ctx, progress.State, nil)
+	})
+	if err == nil && out.State == "HELD_IDLE" {
+		err = a.record(ctx, "HELD_IDLE", cause)
+		if err == nil {
+			err = control.setState("HELD_IDLE")
+		}
+		if err == nil {
+			return cause
+		}
+	}
+	state := "HELD_UNKNOWN"
+	if out.State == "HELD" {
+		state = "HELD"
+	}
+	_ = control.setState(state)
+	_ = a.record(ctx, state, errors.Join(cause, err))
+	requests := control.requests()
+	for {
+		// A closed/broken control channel must not create a hot retry loop or
+		// turn unknown execution into permission to terminate the supervisor.
+		if _, ok := <-requests; !ok {
+			requests = nil
+		}
+	}
+}
diff --git a/internal/localci/worker_admission_custody_test.go b/internal/localci/worker_admission_custody_test.go
new file mode 100644
index 00000000..74d675e4
--- /dev/null
+++ b/internal/localci/worker_admission_custody_test.go
@@ -0,0 +1,136 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"testing"
+	"time"
+)
+
+type custodyControlProbe struct {
+	hold   chan struct{}
+	states []string
+	closed bool
+}
+
+func (p *custodyControlProbe) requests() <-chan struct{} { return p.hold }
+func (p *custodyControlProbe) setState(state string) error {
+	p.states = append(p.states, state)
+	return nil
+}
+func (p *custodyControlProbe) close() { p.closed = true }
+
+type custodyAdmissionProbe struct {
+	admissionProbe
+	transport context.Context
+	control   *custodyControlProbe
+	trigger   string
+}
+
+func (p *custodyAdmissionProbe) OpenTransport(ctx context.Context, check func(context.Context) error) error {
+	p.transport = ctx
+	return p.admissionProbe.OpenTransport(ctx, check)
+}
+func (p *custodyAdmissionProbe) Enable(ctx context.Context) error {
+	if err := p.admissionProbe.Enable(ctx); err != nil {
+		return err
+	}
+	switch p.trigger {
+	case "hold":
+		p.control.hold <- struct{}{}
+	case "error":
+		return errors.New("enable observation unknown")
+	case "hold-during-authentication":
+		p.control.hold <- struct{}{}
+		select {
+		case <-ctx.Done():
+			return ctx.Err()
+		case <-time.After(time.Second):
+			return errors.New("hold did not cancel authentication")
+		}
+	}
+	return nil
+}
+
+func TestSupervisedAdmissionRetainsTransportUntilIdleAndKeepsOwner(t *testing.T) {
+	for _, trigger := range []string{"cancel", "hold", "error", "hold-during-authentication"} {
+		t.Run(trigger, func(t *testing.T) {
+			ctx, cancel := context.WithCancel(context.Background())
+			defer cancel()
+			control := &custodyControlProbe{hold: make(chan struct{}, 1)}
+			p := &custodyAdmissionProbe{control: control, trigger: trigger}
+			if trigger == "cancel" {
+				p.cancel = cancel
+			}
+			drains := 0
+			a := WorkerAdmission{Backend: p, Interval: time.Second, custody: &workerAdmissionCustody{
+				open: func(c context.Context) (workerCustodyControl, error) {
+					if c.Err() != nil {
+						t.Fatal("control context canceled")
+					}
+					return control, nil
+				},
+				drain: func(c context.Context, progress func(WorkerDrainResult) error) (WorkerDrainResult, error) {
+					drains++
+					if c.Err() != nil || p.transport == nil || p.transport.Err() != nil {
+						t.Fatal("transport canceled before drain proof")
+					}
+					if control.closed || !p.claimed {
+						t.Fatal("custody closed before drain")
+					}
+					for _, call := range p.calls {
+						if call == "unlock" {
+							t.Fatal("reservation released before drain")
+						}
+					}
+					out := WorkerDrainResult{WorkerSchedulingHold: WorkerSchedulingHold{State: "DRAINING"}}
+					if err := progress(out); err != nil {
+						return out, err
+					}
+					out.State = "HELD_IDLE"
+					return out, nil
+				},
+			}}
+			err := a.Serve(ctx)
+			if (err != nil) != (trigger == "error") {
+				t.Fatalf("result: %v", err)
+			}
+			if drains != 1 || !control.closed || !p.claimed || p.transport.Err() == nil {
+				t.Fatalf("drains=%d closed=%v claimed=%v transport=%v", drains, control.closed, p.claimed, p.transport.Err())
+			}
+			fences, unlocks := 0, 0
+			for _, call := range p.calls {
+				switch call {
+				case "fence":
+					fences++
+				case "unlock":
+					unlocks++
+				case "release-owner":
+					t.Fatal("supervised shutdown released durable owner")
+				}
+			}
+			if fences != 1 || unlocks != 1 {
+				t.Fatalf("fences=%d unlocks=%d", fences, unlocks)
+			}
+			if control.states[len(control.states)-1] != "HELD_IDLE" {
+				t.Fatalf("states %v", control.states)
+			}
+		})
+	}
+}
+
+func TestWorkerAdmissionObservationConsumesOnlyFirstHold(t *testing.T) {
+	requests := make(chan struct{}, 2)
+	requests <- struct{}{}
+	ctx, stop := workerAdmissionObservation(context.Background(), requests)
+	if ctx.Err() != context.Canceled {
+		t.Fatal("retained hold did not fence startup")
+	}
+	stop()
+	requests <- struct{}{}
+	select {
+	case <-requests:
+	default:
+		t.Fatal("joined watcher consumed a later hold")
+	}
+}
diff --git a/internal/localci/worker_admission_host.go b/internal/localci/worker_admission_host.go
index 92722ed6..092b07ea 100644
--- a/internal/localci/worker_admission_host.go
+++ b/internal/localci/worker_admission_host.go
@@ -28,21 +28,22 @@ import (
 // bind the venue's executable, complete service/environment and firewall. The
 // explicit limits below are also checked semantically, not inferred from hashes.
 type WorkerPolicy struct {
-	Schema           string                    `json:"schema"`
-	ID               string                    `json:"id"`
-	Repository       string                    `json:"repository"`
-	RepositoryID     int64                     `json:"repository_id"`
-	AgentID          int64                     `json:"agent_id"`
-	URL              string                    `json:"url"`
-	TokenFile        string                    `json:"token_file"`
-	Storage          ExternalStorage           `json:"storage"`
-	SSH              seatprofile.FileReference `json:"ssh"`
-	SSHConfig        seatprofile.FileReference `json:"ssh_config"`
-	KnownHosts       seatprofile.FileReference `json:"known_hosts"`
-	ControlSSHConfig seatprofile.FileReference `json:"control_ssh_config"`
-	ControlSSHHost   string                    `json:"control_ssh_host"`
-	WorkerPortFile   string                    `json:"worker_port_file"`
-	ControlPortFile  string                    `json:"control_port_file"`
+	DrainObservation *WorkerDrainObservationPolicy `json:"drain_observation,omitempty"`
+	Schema           string                        `json:"schema"`
+	ID               string                        `json:"id"`
+	Repository       string                        `json:"repository"`
+	RepositoryID     int64                         `json:"repository_id"`
+	AgentID          int64                         `json:"agent_id"`
+	URL              string                        `json:"url"`
+	TokenFile        string                        `json:"token_file"`
+	Storage          ExternalStorage               `json:"storage"`
+	SSH              seatprofile.FileReference     `json:"ssh"`
+	SSHConfig        seatprofile.FileReference     `json:"ssh_config"`
+	KnownHosts       seatprofile.FileReference     `json:"known_hosts"`
+	ControlSSHConfig seatprofile.FileReference     `json:"control_ssh_config"`
+	ControlSSHHost   string                        `json:"control_ssh_host"`
+	WorkerPortFile   string                        `json:"worker_port_file"`
+	ControlPortFile  string                        `json:"control_port_file"`
 	// ControlPortSourceRoot is read-only port data, never worker-owned storage.
 	// Omission preserves the legacy single-home policy bytes and digest.
 	ControlPortSourceRoot string                `json:"control_port_source_root,omitempty"`
@@ -93,6 +94,9 @@ const (
 )
 
 func (p WorkerPolicy) validate() error {
+	if p.DrainObservation != nil && (p.Schema != workerPolicySchemaV2 || p.DrainObservation.validate() != nil) {
+		return errors.New("ci.worker_drain_policy_invalid")
+	}
 	u, e := url.Parse(p.URL)
 	if (p.Schema != workerPolicySchemaV1 && p.Schema != workerPolicySchemaV2) || !namePattern.MatchString(p.ID) || p.AgentID < 1 || e != nil || u.Scheme != "https" || u.Host == "" || u.User != nil || u.Path != "" || u.RawQuery != "" || u.Fragment != "" {
 		return errors.New("ci.worker_policy_invalid")
@@ -234,6 +238,7 @@ type hostWorker struct {
 	token           string
 	mu              sync.Mutex
 	schedulingMu    sync.Mutex
+	drainMu         sync.Mutex
 	listener        net.Listener
 	connections     map[net.Conn]bool
 	tunnel          *exec.Cmd
@@ -280,7 +285,11 @@ func (s Store) ServeWorker(ctx context.Context, id string) error {
 		return err
 	}
 	defer func() { b.token = "" }()
-	return (WorkerAdmission{Backend: b, Interval: 5 * time.Second}).Serve(ctx)
+	admission := WorkerAdmission{Backend: b, Interval: 5 * time.Second}
+	if b.p.DrainObservation != nil {
+		admission.custody = &workerAdmissionCustody{open: func(c context.Context) (workerCustodyControl, error) { return b.startSupervisorControl(c) }, drain: b.drainOwned}
+	}
+	return admission.Serve(ctx)
 }
 func (s Store) ReconcileWorker(ctx context.Context, id string) error {
 	b, err := s.workerBackend(id)
@@ -349,6 +358,15 @@ func (b *hostWorker) pause(ctx context.Context, value bool) error {
 }
 
 func (b *hostWorker) Fence(ctx context.Context) error {
+	stopErr := b.closeWorkerTransport(ctx)
+	pauseErr := b.pause(ctx, true)
+	// Legacy fencing can stop an assigned executor. Custody draining uses the
+	// separate idle-proven parking path instead of this destructive boundary.
+	workerErr := b.stopWorkerService(ctx)
+	return errors.Join(stopErr, pauseErr, workerErr)
+}
+
+func (b *hostWorker) closeWorkerTransport(ctx context.Context) error {
 	b.mu.Lock()
 	if b.listener != nil {
 		_ = b.listener.Close()
@@ -366,15 +384,15 @@ func (b *hostWorker) Fence(ctx context.Context) error {
 			_ = cmd.Process.Kill()
 		}
 	}
-	pauseErr := b.pause(ctx, true)
-	// Closing transport prevents new delivery, but a live agent may already
-	// hold a workflow that has not created its first container. Fence that
-	// executor before treating an empty Docker inventory as quiescence.
+	return stopErr
+}
+
+func (b *hostWorker) stopWorkerService(ctx context.Context) error {
 	workerErr := b.verifyWorkerInputs(ctx)
 	if workerErr == nil {
 		_, workerErr = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl stop zeo-woodpecker-agent.service; test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0")
 	}
-	return errors.Join(stopErr, pauseErr, workerErr)
+	return workerErr
 }
 
 func (b *hostWorker) socketPath(kind string) string {
@@ -463,6 +481,8 @@ func (b *hostWorker) reserve(validateStorage func() error) (func(), error) {
 	b.reserved = true
 	b.mu.Unlock()
 	return func() {
+		b.drainMu.Lock()
+		defer b.drainMu.Unlock()
 		// Hold/drain must retain the actual host reservation for their whole
 		// observation/mutation, not merely sample reserved at either end.
 		b.schedulingMu.Lock()
@@ -539,6 +559,8 @@ func (b *hostWorker) verifyWorkerInputs(ctx context.Context) error {
 }
 func mustWorkerJSON(v any) []byte { raw, _ := json.Marshal(v); return raw }
 func (b *hostWorker) ReleaseOwnership(context.Context) error {
+	b.drainMu.Lock()
+	defer b.drainMu.Unlock()
 	b.schedulingMu.Lock()
 	defer b.schedulingMu.Unlock()
 	var old workerOwner
@@ -821,21 +843,8 @@ func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Conte
 		return err
 	}
 	controlArgs = append(controlArgs, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("control"), "-N", "-o", "ExitOnForwardFailure=yes", "-L", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.ControlPort, b.p.ControlRemotePort), b.p.ControlSSHHost)
-	control := exec.CommandContext(ctx, b.p.SSH.Path, controlArgs...)
-	control.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
-	if err := b.prepareTransportChild(ctx, "control"); err != nil {
-		return err
-	}
-	if err := control.Start(); err != nil {
-		return errors.New("ci.worker_control_tunnel_start_failed")
-	}
-	controlDone := make(chan error, 1)
-	b.mu.Lock()
-	b.controlTunnel = control
-	b.controlDone = controlDone
-	b.mu.Unlock()
-	go func() { controlDone <- control.Wait(); close(controlDone) }()
-	if err := b.retainTransportChild("control", control); err != nil {
+	_, controlDone, err := b.startTransportChild(ctx, "control", controlArgs)
+	if err != nil {
 		return err
 	}
 	select {
@@ -866,21 +875,8 @@ func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Conte
 		return err
 	}
 	args = append(args, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("worker"), "-N", "-o", "ExitOnForwardFailure=yes", "-R", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.WorkerPort, b.p.ProxyPort), b.p.SSHHost)
-	cmd := exec.CommandContext(ctx, b.p.SSH.Path, args...)
-	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
-	if err := b.prepareTransportChild(ctx, "worker"); err != nil {
-		return err
-	}
-	if err := cmd.Start(); err != nil {
-		return errors.New("ci.worker_tunnel_start_failed")
-	}
-	done := make(chan error, 1)
-	b.mu.Lock()
-	b.tunnel = cmd
-	b.tunnelDone = done
-	b.mu.Unlock()
-	go func() { done <- cmd.Wait(); close(done) }()
-	if err := b.retainTransportChild("worker", cmd); err != nil {
+	_, done, err := b.startTransportChild(ctx, "worker", args)
+	if err != nil {
 		return err
 	}
 	// Do not interpret merely starting ssh as a successful authenticated tunnel.
@@ -936,6 +932,9 @@ func (b *hostWorker) enable(ctx context.Context, check func(context.Context) err
 	if err := check(ctx); err != nil {
 		return err
 	}
+	if err := ctx.Err(); err != nil {
+		return err
+	}
 	return b.pause(ctx, false)
 }
 
@@ -997,6 +996,7 @@ func (b *hostWorker) observeStoppedQuiescent(ctx context.Context) error {
 }
 
 func (b *hostWorker) providerQuiescent(ctx context.Context) error {
+	active := false
 	// Inventory covers EVERY admitted repository: quiescence of one member
 	// never proves quiescence of the set.
 	repositories := append([]WorkerRepository(nil), b.p.admittedRepositories()...)
@@ -1013,13 +1013,20 @@ func (b *hostWorker) providerQuiescent(ctx context.Context) error {
 		}
 		seen[admitted] = true
 		if err := b.repositoryInventory(ctx, admitted); err != nil {
-			return err
+			if !errors.Is(err, errWorkerDrainActive) {
+				return err
+			}
+			active = true
 		}
 	}
+	if active {
+		return errWorkerDrainActive
+	}
 	return nil
 }
 
 func (b *hostWorker) repositoryInventory(ctx context.Context, admitted WorkerRepository) error {
+	active := false
 	for page := 1; page <= 20; page++ {
 		var runs []ServerPipeline
 		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines?perPage=50&page=%d", admitted.RepositoryID, page), nil, &runs); err != nil {
@@ -1028,19 +1035,32 @@ func (b *hostWorker) repositoryInventory(ctx context.Context, admitted WorkerRep
 		for _, r := range runs {
 			switch r.Status {
 			case "success", "failure", "error", "canceled", "killed":
-			case "pending":
+			case "pending", "running":
+				if r.ID < 1 || r.Number < 1 || !shaPattern.MatchString(r.Commit) {
+					return errors.New("ci.worker_provider_execution_unresolved")
+				}
 				var detail ServerPipeline
 				if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines/%d", admitted.RepositoryID, r.Number), nil, &detail); err != nil {
 					return err
 				}
-				if detail.ID != r.ID || detail.Number != r.Number || detail.Commit != r.Commit || !workerPipelineUnassigned(detail) {
+				if detail.ID != r.ID || detail.Number != r.Number || detail.Commit != r.Commit || detail.Status != r.Status || detail.RerunCount != r.RerunCount {
 					return errors.New("ci.worker_pending_execution_unresolved")
 				}
+				if workerPipelineUnassigned(detail) {
+					continue
+				}
+				if !workerPipelineOwnedActive(detail, b.p.AgentID) {
+					return errors.New("ci.worker_provider_execution_unresolved")
+				}
+				active = true
 			default:
 				return errors.New("ci.worker_provider_execution_unresolved")
 			}
 		}
 		if len(runs) < 50 {
+			if active {
+				return errWorkerDrainActive
+			}
 			return nil
 		}
 	}
diff --git a/internal/localci/worker_custody_lifetime_test.go b/internal/localci/worker_custody_lifetime_test.go
new file mode 100644
index 00000000..9ffe00d5
--- /dev/null
+++ b/internal/localci/worker_custody_lifetime_test.go
@@ -0,0 +1,154 @@
+package localci
+
+import (
+	"bufio"
+	"context"
+	"fmt"
+	"os"
+	"os/exec"
+	"sync/atomic"
+	"testing"
+	"time"
+)
+
+type custodyLifetimeControl struct {
+	hold    chan struct{}
+	ready   chan struct{}
+	closed  chan struct{}
+	drained bool // Accessed only by the owning Serve frame.
+}
+
+func (c *custodyLifetimeControl) requests() <-chan struct{} {
+	if c.drained && c.ready != nil {
+		close(c.ready)
+		c.ready = nil
+	}
+	return c.hold
+}
+func (c *custodyLifetimeControl) setState(string) error { return nil }
+func (c *custodyLifetimeControl) close()                { close(c.closed) }
+
+type custodyLifetimeBackend struct {
+	admissionProbe
+	transport     context.Context
+	fences        atomic.Int32
+	unlocks       atomic.Int32
+	ownerReleases atomic.Int32
+}
+
+func (p *custodyLifetimeBackend) Fence(context.Context) error { p.fences.Add(1); return nil }
+func (p *custodyLifetimeBackend) Reserve(context.Context) (func(), error) {
+	return func() { p.unlocks.Add(1) }, nil
+}
+func (p *custodyLifetimeBackend) ReleaseOwnership(context.Context) error {
+	p.ownerReleases.Add(1)
+	return nil
+}
+func (p *custodyLifetimeBackend) OpenTransport(ctx context.Context, check func(context.Context) error) error {
+	p.transport = ctx
+	return check(ctx)
+}
+
+// This helper intentionally owns a Serve frame that must not return. It runs
+// only in a child test process; the parent owns its handle and always reaps it.
+// No production escape hatch is added to make unresolved custody terminate.
+func TestWorkerCustodyLifetimeWitness(t *testing.T) {
+	state := os.Getenv("ZEO_WORKER_CUSTODY_LIFETIME_FIXTURE")
+	if state == "" {
+		return
+	}
+	if state != "HELD" && state != "HELD_UNKNOWN" {
+		t.Fatal("invalid fixture state")
+	}
+	ctx, cancel := context.WithCancel(context.Background())
+	defer cancel()
+	ready := make(chan struct{})
+	control := &custodyLifetimeControl{hold: make(chan struct{}), ready: ready, closed: make(chan struct{})}
+	b := &custodyLifetimeBackend{admissionProbe: admissionProbe{cancel: cancel}}
+	var drains atomic.Int32
+	a := WorkerAdmission{Backend: b, Interval: time.Second, custody: &workerAdmissionCustody{
+		open: func(context.Context) (workerCustodyControl, error) { return control, nil },
+		drain: func(context.Context, func(WorkerDrainResult) error) (WorkerDrainResult, error) {
+			drains.Add(1)
+			control.drained = true
+			return WorkerDrainResult{WorkerSchedulingHold: WorkerSchedulingHold{State: state}}, errWorkerDrainSpent
+		},
+	}}
+	returned := make(chan error, 1)
+	go func() { returned <- a.Serve(ctx) }()
+	select {
+	case <-ready:
+	case err := <-returned:
+		t.Fatal("Serve returned before retained hold", err)
+	case <-time.After(5 * time.Second):
+		t.Fatal("hold was never reached")
+	}
+	input := bufio.NewScanner(os.Stdin)
+	fmt.Println("custody-ready")
+	for input.Scan() {
+		if input.Text() != "hold" {
+			t.Fatal("invalid fixture request")
+		}
+		select {
+		case control.hold <- struct{}{}:
+		case err := <-returned:
+			t.Fatal("Serve returned from unresolved custody", err)
+		case <-time.After(time.Second):
+			t.Fatal("supervisor stopped consuming holds")
+		}
+		if b.transport == nil || b.transport.Err() != nil || drains.Load() != 1 || b.fences.Load() != 1 || b.unlocks.Load() != 0 || b.ownerReleases.Load() != 0 {
+			t.Fatal("unresolved hold lost custody or repeated drain")
+		}
+		select {
+		case <-control.closed:
+			t.Fatal("control closed")
+		default:
+		}
+		select {
+		case err := <-returned:
+			t.Fatal("Serve returned", err)
+		default:
+		}
+		fmt.Println("custody-retained")
+	}
+	t.Fatal("parent input ended before owned termination")
+}
+
+func TestWorkerCustodyUnknownLifetimeSurvivesRepeatedHolds(t *testing.T) {
+	for _, state := range []string{"HELD", "HELD_UNKNOWN"} {
+		t.Run(state, func(t *testing.T) {
+			ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
+			defer cancel()
+			cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestWorkerCustodyLifetimeWitness$")
+			cmd.Env = append(os.Environ(), "ZEO_WORKER_CUSTODY_LIFETIME_FIXTURE="+state)
+			input, err := cmd.StdinPipe()
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer input.Close()
+			output, err := cmd.StdoutPipe()
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer output.Close()
+			if err := cmd.Start(); err != nil {
+				t.Fatal(err)
+			}
+			defer func() { cancel(); _ = cmd.Wait() }()
+			scanner := bufio.NewScanner(output)
+			expect := func(want string) {
+				t.Helper()
+				if !scanner.Scan() || scanner.Text() != want || ctx.Err() != nil {
+					t.Fatalf("witness response %q, want %q; read=%v deadline=%v", scanner.Text(), want, scanner.Err(), ctx.Err())
+				}
+			}
+			expect("custody-ready")
+			for i := 0; i < 3; i++ {
+				if _, err := fmt.Fprintln(input, "hold"); err != nil {
+					t.Fatal(err)
+				}
+				expect("custody-retained")
+			}
+		})
+	}
+}
diff --git a/internal/localci/worker_drain_active.go b/internal/localci/worker_drain_active.go
new file mode 100644
index 00000000..f47288c6
--- /dev/null
+++ b/internal/localci/worker_drain_active.go
@@ -0,0 +1,53 @@
+package localci
+
+import "errors"
+
+// This category is a complete, attributed provider observation. It is distinct
+// from missing inventory, unknown status, foreign work or an HTTP failure.
+var errWorkerDrainActive = errors.New("ci.worker_owned_execution_active")
+
+func workerPipelineOwnedActive(p ServerPipeline, agentID int64) bool {
+	if agentID < 1 || p.ID < 1 || p.Number < 1 || !shaPattern.MatchString(p.Commit) || p.Finished != 0 || p.Started < 0 || len(p.Workflows) == 0 || len(p.Workflows) > 256 {
+		return false
+	}
+	if p.Status != "pending" && p.Status != "running" {
+		return false
+	}
+	if p.Status == "running" && p.Started == 0 {
+		return false
+	}
+	active := false
+	seen := map[int64]bool{}
+	for _, w := range p.Workflows {
+		if w.ID < 1 || w.PipelineID != p.ID || seen[w.ID] || w.Started < 0 || w.Finished < 0 {
+			return false
+		}
+		seen[w.ID] = true
+		switch w.State {
+		case "success", "failure", "error", "canceled", "killed", "skipped":
+			if w.Finished == 0 {
+				return false
+			}
+		case "pending", "running":
+			if w.Finished != 0 {
+				return false
+			}
+			if w.State == "pending" && w.Started != 0 {
+				return false
+			}
+			if w.State == "running" && w.Started == 0 {
+				return false
+			}
+			if w.AgentID == 0 && w.State == "pending" {
+				continue
+			}
+			if w.AgentID != agentID {
+				return false
+			}
+			active = true
+		default:
+			return false
+		}
+	}
+	return active
+}
diff --git a/internal/localci/worker_drain_active_test.go b/internal/localci/worker_drain_active_test.go
new file mode 100644
index 00000000..e0c9663d
--- /dev/null
+++ b/internal/localci/worker_drain_active_test.go
@@ -0,0 +1,103 @@
+package localci
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"net/http"
+	"net/http/httptest"
+	"strings"
+	"sync"
+	"testing"
+)
+
+func ownedActivePipelineFixture() ServerPipeline {
+	return ServerPipeline{ID: 10, Number: 2, Commit: strings.Repeat("a", 40), Status: "running", Started: 1,
+		Workflows: []ServerWorkflow{{ID: 20, PipelineID: 10, AgentID: 1, State: "running", Started: 1}}}
+}
+
+func TestWorkerDrainActiveRequiresCompleteOwnedAttribution(t *testing.T) {
+	for _, mode := range []string{"running", "assigned-pending", "foreign", "duplicate", "missing-workflows", "wrong-pipeline", "unknown-state", "unassigned", "missing-start", "malformed-commit"} {
+		t.Run(mode, func(t *testing.T) {
+			p := ownedActivePipelineFixture()
+			switch mode {
+			case "assigned-pending":
+				p.Status, p.Started, p.Workflows[0].State, p.Workflows[0].Started = "pending", 0, "pending", 0
+			case "foreign":
+				p.Workflows[0].AgentID++
+			case "duplicate":
+				p.Workflows = append(p.Workflows, p.Workflows[0])
+			case "missing-workflows":
+				p.Workflows = nil
+			case "wrong-pipeline":
+				p.Workflows[0].PipelineID++
+			case "unknown-state":
+				p.Workflows[0].State = "unknown"
+			case "unassigned":
+				p.Status, p.Started, p.Workflows[0].State, p.Workflows[0].Started, p.Workflows[0].AgentID = "pending", 0, "pending", 0, 0
+			case "missing-start":
+				p.Workflows[0].Started = 0
+			case "malformed-commit":
+				p.Commit = "unknown"
+			}
+			want := mode == "running" || mode == "assigned-pending"
+			if workerPipelineOwnedActive(p, 1) != want {
+				t.Fatal("incorrect active-work classification", mode)
+			}
+		})
+	}
+}
+
+func TestWorkerKnownActiveDoesNotHideOtherRepositoryUncertainty(t *testing.T) {
+	for _, mode := range []string{"known-active", "other-unknown", "other-auth-refused", "changed-detail"} {
+		t.Run(mode, func(t *testing.T) {
+			_, _, p := transitionFixture(t, t.TempDir())
+			var mu sync.Mutex
+			secondSeen := false
+			server := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+				if r.Method != http.MethodGet {
+					t.Error("inventory mutation")
+				}
+				active := ownedActivePipelineFixture()
+				switch r.URL.Path {
+				case "/api/repos/1/pipelines":
+					_ = json.NewEncoder(w).Encode([]ServerPipeline{active})
+				case "/api/repos/1/pipelines/2":
+					if mode == "changed-detail" {
+						active.RerunCount++
+					}
+					_ = json.NewEncoder(w).Encode(active)
+				case "/api/repos/2/pipelines":
+					mu.Lock()
+					secondSeen = true
+					mu.Unlock()
+					if mode == "other-auth-refused" {
+						w.WriteHeader(http.StatusUnauthorized)
+						return
+					}
+					if mode == "other-unknown" {
+						_ = json.NewEncoder(w).Encode([]ServerPipeline{{Status: "unknown"}})
+						return
+					}
+					_ = json.NewEncoder(w).Encode([]ServerPipeline{})
+				default:
+					t.Error("unexpected inventory request", r.URL.Path)
+					w.WriteHeader(http.StatusNotFound)
+				}
+			}))
+			defer server.Close()
+			p.URL = server.URL
+			b := &hostWorker{p: p, client: server.Client(), token: "fixture"}
+			err := b.providerQuiescent(context.Background())
+			if errors.Is(err, errWorkerDrainActive) != (mode == "known-active") || err == nil {
+				t.Fatal("uncertainty became retryable active work", mode, err)
+			}
+			mu.Lock()
+			seen := secondSeen
+			mu.Unlock()
+			if mode != "changed-detail" && !seen {
+				t.Fatal("active first repository suppressed remaining inventory")
+			}
+		})
+	}
+}
diff --git a/internal/localci/worker_drain_episode.go b/internal/localci/worker_drain_episode.go
new file mode 100644
index 00000000..d2343288
--- /dev/null
+++ b/internal/localci/worker_drain_episode.go
@@ -0,0 +1,152 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"time"
+)
+
+type WorkerDrainObservationPolicy struct {
+	MaxAttempts       int `json:"max_attempts"`
+	MaxElapsedSeconds int `json:"max_elapsed_seconds"`
+	IntervalSeconds   int `json:"interval_seconds"`
+}
+
+func (p WorkerDrainObservationPolicy) validate() error {
+	if p.MaxAttempts < 1 || p.MaxAttempts > 120 || p.IntervalSeconds < 1 || p.IntervalSeconds > 60 || p.MaxElapsedSeconds < p.IntervalSeconds || p.MaxElapsedSeconds > 3600 {
+		return errors.New("ci.worker_drain_policy_invalid")
+	}
+	return nil
+}
+
+type WorkerDrainResult struct {
+	WorkerSchedulingHold
+	Attempts int `json:"attempts"`
+}
+
+type workerDrainEpisode struct {
+	Schema    string                       `json:"schema"`
+	Owner     workerOwner                  `json:"owner"`
+	Policy    WorkerDrainObservationPolicy `json:"policy"`
+	StartedAt time.Time                    `json:"started_at"`
+}
+
+var errWorkerDrainBudget = errors.New("ci.worker_drain_observation_budget_exhausted")
+var errWorkerDrainSpent = errors.New("ci.worker_drain_episode_spent_or_unknown")
+
+// DrainOwned consumes one installed, bounded observation episode. Returning does
+// not end transport lifetime or release any custody. The supervisor must keep
+// both on HELD/HELD_UNKNOWN; it must never defer Fence around this operation.
+func (b *hostWorker) DrainOwned(ctx context.Context) (WorkerDrainResult, error) {
+	return b.drainOwned(ctx, nil)
+}
+
+func (b *hostWorker) drainOwned(ctx context.Context, progress func(WorkerDrainResult) error) (WorkerDrainResult, error) {
+	b.drainMu.Lock()
+	defer b.drainMu.Unlock()
+	out := WorkerDrainResult{WorkerSchedulingHold: WorkerSchedulingHold{State: "HELD_UNKNOWN"}}
+	if b.p.Schema != workerPolicySchemaV2 || b.p.DrainObservation == nil || b.p.DrainObservation.validate() != nil {
+		return out, errors.New("ci.worker_drain_policy_required")
+	}
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return out, err
+	}
+	owner := b.owner()
+	if owner.Schema != "zeo.worker-admission-owner/v2" {
+		return out, errWorkerDrainSpent
+	}
+	out.CustodyID = owner.CustodyID
+	path := b.s.dir("worker-custody", owner.CustodyID, "drain-episode.json")
+	if _, err := os.Lstat(path); !errors.Is(err, os.ErrNotExist) {
+		return out, errWorkerDrainSpent
+	}
+	policy := *b.p.DrainObservation
+	episode := workerDrainEpisode{Schema: "zeo.worker-drain-episode/v1", Owner: owner, Policy: policy, StartedAt: time.Now().UTC()}
+	if err := writeBlob(path, mustWorkerJSON(episode)); err != nil {
+		return out, err
+	}
+	var retained workerDrainEpisode
+	if readAuthority(path, &retained) != nil || retained != episode {
+		return out, errWorkerDrainSpent
+	}
+	bounded, cancel := context.WithDeadline(ctx, episode.StartedAt.Add(time.Duration(policy.MaxElapsedSeconds)*time.Second))
+	defer cancel()
+	out, runErr := runWorkerDrainEpisode(bounded, policy, owner.CustodyID, b.ParkDrained, progress)
+	result := struct {
+		Schema        string            `json:"schema"`
+		EpisodeDigest string            `json:"episode_digest"`
+		Result        WorkerDrainResult `json:"result"`
+	}{"zeo.worker-drain-result/v1", Digest(episode), out}
+	if err := writeBlob(filepath.Join(filepath.Dir(path), "drain-result.json"), mustWorkerJSON(result)); err != nil {
+		out.State = "HELD_UNKNOWN"
+		return out, errors.Join(runErr, err)
+	}
+	readback := result
+	if readAuthority(filepath.Join(filepath.Dir(path), "drain-result.json"), &readback) != nil || readback != result {
+		out.State = "HELD_UNKNOWN"
+		return out, errors.Join(runErr, errWorkerDrainSpent)
+	}
+	return out, runErr
+}
+
+func runWorkerDrainEpisode(ctx context.Context, policy WorkerDrainObservationPolicy, custodyID string, park func(context.Context) (WorkerSchedulingHold, error), observers ...func(WorkerDrainResult) error) (WorkerDrainResult, error) {
+	out := WorkerDrainResult{WorkerSchedulingHold: WorkerSchedulingHold{State: "HELD_UNKNOWN", CustodyID: custodyID}}
+	if policy.validate() != nil || park == nil {
+		return out, errors.New("ci.worker_drain_policy_invalid")
+	}
+	for attempt := 1; attempt <= policy.MaxAttempts; attempt++ {
+		if err := ctx.Err(); err != nil {
+			out.State = "HELD_UNKNOWN"
+			return out, err
+		}
+		hold, err := park(ctx)
+		out.Attempts = attempt
+		if hold.CustodyID != custodyID {
+			out.State = "HELD_UNKNOWN"
+			return out, errWorkerDrainSpent
+		}
+		out.WorkerSchedulingHold = hold
+		if contextErr := ctx.Err(); contextErr != nil {
+			out.State = "HELD_UNKNOWN"
+			return out, contextErr
+		}
+		if err == nil {
+			if hold.State != "HELD_IDLE" {
+				out.State = "HELD_UNKNOWN"
+				return out, errWorkerDrainSpent
+			}
+			return out, nil
+		}
+		if hold.State != "DRAINING" || !errors.Is(err, errWorkerDrainActive) {
+			if hold.State != "HELD" && hold.State != "HELD_UNKNOWN" {
+				out.State = "HELD_UNKNOWN"
+			}
+			return out, err
+		}
+		if attempt == policy.MaxAttempts {
+			out.State = "HELD_UNKNOWN"
+			return out, errWorkerDrainBudget
+		}
+		// Only report validated, continuing active work here. HELD_IDLE is
+		// published by the caller after the durable episode result is retained.
+		for _, observe := range observers {
+			if observe != nil {
+				if observeErr := observe(out); observeErr != nil {
+					out.State = "HELD_UNKNOWN"
+					return out, observeErr
+				}
+			}
+		}
+		timer := time.NewTimer(time.Duration(policy.IntervalSeconds) * time.Second)
+		select {
+		case <-ctx.Done():
+			timer.Stop()
+			out.State = "HELD_UNKNOWN"
+			return out, ctx.Err()
+		case <-timer.C:
+		}
+	}
+	return out, errWorkerDrainBudget
+}
diff --git a/internal/localci/worker_drain_episode_test.go b/internal/localci/worker_drain_episode_test.go
new file mode 100644
index 00000000..713c22ec
--- /dev/null
+++ b/internal/localci/worker_drain_episode_test.go
@@ -0,0 +1,146 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"net/http"
+	"net/http/httptest"
+	"os"
+	"path/filepath"
+	"sync"
+	"testing"
+	"time"
+)
+
+func TestWorkerDrainEpisodeRepeatsOnlyAttributedActiveWork(t *testing.T) {
+	for _, mode := range []string{"active-then-idle", "budget", "auth", "unknown", "cancel", "wrong-custody"} {
+		t.Run(mode, func(t *testing.T) {
+			ctx, cancel := context.WithCancel(context.Background())
+			defer cancel()
+			calls := 0
+			policy := WorkerDrainObservationPolicy{MaxAttempts: 2, MaxElapsedSeconds: 5, IntervalSeconds: 1}
+			out, err := runWorkerDrainEpisode(ctx, policy, "retained", func(context.Context) (WorkerSchedulingHold, error) {
+				calls++
+				hold := WorkerSchedulingHold{State: "DRAINING", CustodyID: "retained"}
+				switch mode {
+				case "active-then-idle":
+					if calls == 2 {
+						hold.State = "HELD_IDLE"
+						return hold, nil
+					}
+				case "auth":
+					hold.State = "HELD"
+					return hold, errWorkerPauseRetry
+				case "unknown":
+					hold.State = "HELD_UNKNOWN"
+					return hold, errors.New("unknown")
+				case "cancel":
+					cancel()
+				case "wrong-custody":
+					hold.CustodyID = "replacement"
+				}
+				return hold, errWorkerDrainActive
+			})
+			if mode == "active-then-idle" {
+				if err != nil || out.State != "HELD_IDLE" || calls != 2 {
+					t.Fatal(out, calls, err)
+				}
+			} else {
+				if err == nil || out.State == "HELD_IDLE" || out.State == "DRAINING" {
+					t.Fatal(out, err)
+				}
+				want := 1
+				if mode == "budget" {
+					want = 2
+					if !errors.Is(err, errWorkerDrainBudget) {
+						t.Fatal(err)
+					}
+				}
+				if calls != want {
+					t.Fatal("unexpected automatic retry", calls)
+				}
+			}
+		})
+	}
+}
+
+func TestWorkerDrainEpisodeCannotResetAfterAuthFailure(t *testing.T) {
+	s, _, p := transitionFixture(t, t.TempDir())
+	var mu sync.Mutex
+	calls := 0
+	server := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+		mu.Lock()
+		calls++
+		mu.Unlock()
+		w.WriteHeader(http.StatusUnauthorized)
+	}))
+	defer server.Close()
+	p.URL = server.URL
+	p.DrainObservation = &WorkerDrainObservationPolicy{MaxAttempts: 2, MaxElapsedSeconds: 5, IntervalSeconds: 1}
+	b := &hostWorker{s: s, p: p, client: server.Client(), token: "fixture"}
+	release, err := b.reserve(func() error { return nil })
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer release()
+	if err := b.Claim(context.Background()); err != nil {
+		t.Fatal(err)
+	}
+	owner := b.owner()
+	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
+	defer cancel()
+	out, err := b.DrainOwned(ctx)
+	if !errors.Is(err, errWorkerPauseRetry) || out.State != "HELD" || out.Attempts != 1 {
+		t.Fatal(out, err)
+	}
+	if _, err := b.DrainOwned(ctx); !errors.Is(err, errWorkerDrainSpent) {
+		t.Fatal("episode budget reset", err)
+	}
+	mu.Lock()
+	count := calls
+	mu.Unlock()
+	if count != 1 {
+		t.Fatal("auth credentials retried", count)
+	}
+	if ownerOf(t, b.ownerPath()) != owner || !b.reserved {
+		t.Fatal("episode released custody")
+	}
+	dir := s.dir("worker-custody", owner.CustodyID)
+	for _, name := range []string{"drain-episode.json", "drain-result.json"} {
+		if _, err := os.Stat(filepath.Join(dir, name)); err != nil {
+			t.Fatal(err)
+		}
+	}
+}
+
+func TestWorkerDrainProgressCannotPublishUnretainedIdle(t *testing.T) {
+	for _, state := range []string{"HELD_IDLE", "ENABLED", "DRAINING"} {
+		t.Run(state, func(t *testing.T) {
+			observations, attempts := 0, 0
+			observerErr := errors.New("progress retention failed")
+			out, err := runWorkerDrainEpisode(context.Background(), WorkerDrainObservationPolicy{MaxAttempts: 2, MaxElapsedSeconds: 5, IntervalSeconds: 1}, "custody", func(context.Context) (WorkerSchedulingHold, error) {
+				attempts++
+				hold := WorkerSchedulingHold{State: state, CustodyID: "custody"}
+				if state == "DRAINING" {
+					return hold, errWorkerDrainActive
+				}
+				return hold, nil
+			}, func(WorkerDrainResult) error { observations++; return observerErr })
+			if attempts != 1 {
+				t.Fatal("observer failure retried drain", attempts)
+			}
+			if state == "DRAINING" {
+				if observations != 1 || !errors.Is(err, observerErr) || out.State != "HELD_UNKNOWN" {
+					t.Fatal(out, observations, err)
+				}
+			} else {
+				if observations != 0 {
+					t.Fatal("published unvalidated or unretained result", observations)
+				}
+				if (err == nil) != (state == "HELD_IDLE") {
+					t.Fatal(out, err)
+				}
+			}
+		})
+	}
+}
diff --git a/internal/localci/worker_drain_observation.go b/internal/localci/worker_drain_observation.go
index 63c6d714..d5bf56cd 100644
--- a/internal/localci/worker_drain_observation.go
+++ b/internal/localci/worker_drain_observation.go
@@ -13,6 +13,10 @@ import (
 func (b *hostWorker) ObserveDrained(ctx context.Context) error {
 	b.schedulingMu.Lock()
 	defer b.schedulingMu.Unlock()
+	return b.observeDrained(ctx)
+}
+
+func (b *hostWorker) observeDrained(ctx context.Context) error {
 	if err := b.requireDrainCustody(ctx); err != nil {
 		return err
 	}
diff --git a/internal/localci/worker_hold_connections_test.go b/internal/localci/worker_hold_connections_test.go
new file mode 100644
index 00000000..cdc4fb1e
--- /dev/null
+++ b/internal/localci/worker_hold_connections_test.go
@@ -0,0 +1,78 @@
+package localci
+
+import (
+	"context"
+	"encoding/json"
+	"io"
+	"net"
+	"net/http"
+	"net/http/httptest"
+	"os/exec"
+	"testing"
+	"time"
+)
+
+func TestWorkerHoldClosesAdmissionButPreservesExistingTransport(t *testing.T) {
+	for _, status := range []int{http.StatusOK, http.StatusUnauthorized, http.StatusServiceUnavailable} {
+		t.Run(http.StatusText(status), func(t *testing.T) {
+			s, p, _ := transitionFixture(t, t.TempDir())
+			server := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+				if r.Method != http.MethodGet {
+					t.Error("already-paused fixture attempted mutation")
+				}
+				w.WriteHeader(status)
+				if status == http.StatusOK {
+					_ = json.NewEncoder(w).Encode(map[string]any{"id": 1, "no_schedule": true})
+				}
+			}))
+			defer server.Close()
+			p.URL = server.URL
+			listener, err := net.Listen("tcp", "127.0.0.1:0")
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer listener.Close()
+			address := listener.Addr().String()
+			left, right := net.Pipe()
+			defer left.Close()
+			defer right.Close()
+			// Handles are identity witnesses only; no SSH process is started.
+			worker, control := &exec.Cmd{}, &exec.Cmd{}
+			b := &hostWorker{s: s, p: p, client: server.Client(), token: "fixture", listener: listener, connections: map[net.Conn]bool{left: true}, tunnel: worker, controlTunnel: control}
+			release, err := b.reserve(func() error { return nil })
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer release()
+			if err := b.Claim(context.Background()); err != nil {
+				t.Fatal(err)
+			}
+			owner := b.owner()
+			out, err := b.HoldScheduling(context.Background())
+			if (err == nil) != (status == http.StatusOK) {
+				t.Fatal(out, err)
+			}
+			if b.listener != nil || len(b.connections) != 1 || !b.connections[left] || b.tunnel != worker || b.controlTunnel != control {
+				t.Fatal("hold disturbed established transport or kept admission open")
+			}
+			if c, err := net.DialTimeout("tcp", address, time.Second); err == nil {
+				c.Close()
+				t.Fatal("new proxy connection accepted after hold")
+			}
+			_ = left.SetDeadline(time.Now().Add(time.Second))
+			_ = right.SetDeadline(time.Now().Add(time.Second))
+			sent := make(chan error, 1)
+			go func() { _, err := left.Write([]byte("retained")); sent <- err }()
+			var received [8]byte
+			if _, err := io.ReadFull(right, received[:]); err != nil {
+				t.Fatal("existing stream was closed", err)
+			}
+			if err := <-sent; err != nil || string(received[:]) != "retained" {
+				t.Fatal("existing stream lost data", err)
+			}
+			if ownerOf(t, b.ownerPath()) != owner {
+				t.Fatal("hold changed ownership")
+			}
+		})
+	}
+}
diff --git a/internal/localci/worker_park_drained.go b/internal/localci/worker_park_drained.go
new file mode 100644
index 00000000..9596e47b
--- /dev/null
+++ b/internal/localci/worker_park_drained.go
@@ -0,0 +1,73 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"path/filepath"
+)
+
+type workerParkRecord struct {
+	Schema string      `json:"schema"`
+	Owner  workerOwner `json:"owner"`
+}
+
+// ParkDrained is a one-way idle hold, never ownership release. It confirms the
+// scheduling hold and independently observes all execution before stopping any
+// established stream or guest service. The supervisor must retain transport
+// lifetime when this returns an unresolved observation, not defer Fence.
+func (b *hostWorker) ParkDrained(ctx context.Context) (WorkerSchedulingHold, error) {
+	out, err := b.HoldScheduling(ctx)
+	if err != nil {
+		return out, err
+	}
+	b.schedulingMu.Lock()
+	defer b.schedulingMu.Unlock()
+	out.State = "HELD_UNKNOWN"
+	if err := b.observeDrained(ctx); err != nil {
+		if errors.Is(err, errWorkerDrainActive) {
+			out.State = "DRAINING"
+		}
+		return out, err
+	}
+	owner := b.owner()
+	dir := b.s.dir("worker-custody", owner.CustodyID)
+	intent := workerParkRecord{Schema: "zeo.worker-park-intent/v1", Owner: owner}
+	path := filepath.Join(dir, "park-intent.json")
+	if err := writeBlob(path, mustWorkerJSON(intent)); err != nil {
+		return out, err
+	}
+	var retained workerParkRecord
+	if readAuthority(path, &retained) != nil || retained != intent {
+		return out, errWorkerTransportUnresolved
+	}
+	// No provider mutation occurs here. The durable pause and fresh idle proof
+	// precede closing transport; failure retains the claim and reservation.
+	if err := b.closeWorkerTransport(ctx); err != nil {
+		return out, err
+	}
+	if err := b.stopWorkerService(ctx); err != nil {
+		return out, err
+	}
+	if err := b.observeStoppedQuiescent(ctx); err != nil {
+		return out, err
+	}
+	if err := b.requirePausedForReconciliation(ctx); err != nil {
+		return out, err
+	}
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return out, err
+	}
+	if err := b.finishTransportSession(ctx); err != nil {
+		return out, err
+	}
+	parked := workerParkRecord{Schema: "zeo.worker-parked/v1", Owner: owner}
+	path = filepath.Join(dir, "parked.json")
+	if err := writeBlob(path, mustWorkerJSON(parked)); err != nil {
+		return out, err
+	}
+	if readAuthority(path, &retained) != nil || retained != parked {
+		return out, errWorkerTransportUnresolved
+	}
+	out.State = "HELD_IDLE"
+	return out, nil
+}
diff --git a/internal/localci/worker_park_drained_test.go b/internal/localci/worker_park_drained_test.go
new file mode 100644
index 00000000..c75ca8f2
--- /dev/null
+++ b/internal/localci/worker_park_drained_test.go
@@ -0,0 +1,97 @@
+package localci
+
+import (
+	"bytes"
+	"context"
+	"errors"
+	"io"
+	"net"
+	"os"
+	"path/filepath"
+	"testing"
+	"time"
+)
+
+func TestWorkerParkDrainedRetainsClaimAndRefusesActiveExecution(t *testing.T) {
+	for _, mode := range []string{"idle", "provider-active", "guest-active", "pause-lost"} {
+		t.Run(mode, func(t *testing.T) {
+			b := newMigrationHostFixture(t)
+			b.mu.Lock()
+			b.paused, b.activePipeline = true, mode == "provider-active"
+			b.mu.Unlock()
+			b.client.Transport = drainReadOnlyTransport{t: t, base: b.client.Transport, afterAgentRead: func() {
+				if mode == "pause-lost" {
+					b.mu.Lock()
+					b.paused = false
+					b.mu.Unlock()
+				}
+			}}
+			release, err := b.hostWorker.reserve(func() error { return nil })
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer release()
+			active := filepath.Join(b.guest, "active")
+			if err := os.WriteFile(active, []byte("running-service"), 0600); err != nil {
+				t.Fatal(err)
+			}
+			if mode == "guest-active" {
+				if err := os.WriteFile(filepath.Join(b.guest, "drain-container"), []byte("active"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			before, err := os.ReadFile(b.ownerPath())
+			if err != nil {
+				t.Fatal(err)
+			}
+			local, peer := net.Pipe()
+			defer local.Close()
+			defer peer.Close()
+			b.connections = map[net.Conn]bool{local: true}
+			out, err := b.ParkDrained(context.Background())
+			if (err == nil) != (mode == "idle") {
+				t.Fatal("incorrect parking result", out, err)
+			}
+			after, err := os.ReadFile(b.ownerPath())
+			if err != nil || !bytes.Equal(before, after) || !b.reserved {
+				t.Fatal("parking released custody", err)
+			}
+			parked := b.s.dir("worker-custody", b.owner().CustodyID, "parked.json")
+			if mode == "idle" {
+				if out.State != "HELD_IDLE" {
+					t.Fatal(out)
+				}
+				if _, err := os.Stat(active); !errors.Is(err, os.ErrNotExist) {
+					t.Fatal("idle service was not stopped", err)
+				}
+				var record workerParkRecord
+				if readAuthority(parked, &record) != nil || record.Owner != b.owner() || record.Schema != "zeo.worker-parked/v1" {
+					t.Fatal("missing parked readback")
+				}
+				_ = peer.SetReadDeadline(time.Now().Add(time.Second))
+				var one [1]byte
+				if _, err := peer.Read(one[:]); !errors.Is(err, io.EOF) {
+					t.Fatal("idle transport closure not proved", err)
+				}
+				return
+			}
+			if _, err := os.Stat(parked); !errors.Is(err, os.ErrNotExist) {
+				t.Fatal("unresolved work reported parked", err)
+			}
+			if data, err := os.ReadFile(active); err != nil || string(data) != "running-service" {
+				t.Fatal("unresolved service stopped", err)
+			}
+			_ = local.SetDeadline(time.Now().Add(time.Second))
+			_ = peer.SetDeadline(time.Now().Add(time.Second))
+			written := make(chan error, 1)
+			go func() { _, err := peer.Write([]byte{1}); written <- err }()
+			var one [1]byte
+			if _, err := local.Read(one[:]); err != nil || one[0] != 1 {
+				t.Fatal("unresolved transport stopped", err)
+			}
+			if err := <-written; err != nil {
+				t.Fatal(err)
+			}
+		})
+	}
+}
diff --git a/internal/localci/worker_scheduling_hold.go b/internal/localci/worker_scheduling_hold.go
index e8fec51d..06d89788 100644
--- a/internal/localci/worker_scheduling_hold.go
+++ b/internal/localci/worker_scheduling_hold.go
@@ -4,6 +4,7 @@ import (
 	"context"
 	"errors"
 	"fmt"
+	"net"
 	"net/http"
 	"os"
 	"path/filepath"
@@ -35,10 +36,11 @@ var errWorkerPauseUnknown = errors.New("ci.worker_pause_spent_or_unknown")
 var errWorkerPauseRetry = errors.New("ci.worker_pause_requires_explicit_retry")
 
 // HoldScheduling is a one-way hold for an already owned v2 custody generation.
-// It never enables scheduling, stops a service/transport, or releases ownership.
+// It refuses new proxy connections while retaining existing streams and tunnels.
+// It never enables scheduling, stops the guest service, or releases ownership.
 // The caller must retain the host reservation throughout. Repeated calls only
 // observe: an unknown PATCH cannot obtain a new identity or another mutation.
-// Serve does not yet use this primitive; supervisor lifetime remains separate.
+// Configured supervised Serve uses this through its bounded drain episode.
 func (b *hostWorker) HoldScheduling(ctx context.Context) (WorkerSchedulingHold, error) {
 	b.schedulingMu.Lock()
 	defer b.schedulingMu.Unlock()
@@ -51,6 +53,9 @@ func (b *hostWorker) HoldScheduling(ctx context.Context) (WorkerSchedulingHold,
 		return out, errors.New("ci.worker_pause_generation_required")
 	}
 	out.CustodyID = owner.CustodyID
+	if err := b.holdNewConnections(); err != nil {
+		return out, err
+	}
 	if b.schedulingAuthHeld {
 		out.State = "HELD"
 		return out, errWorkerPauseRetry
@@ -165,3 +170,19 @@ func (b *hostWorker) HoldScheduling(ctx context.Context) (WorkerSchedulingHold,
 	out.State = "PAUSED"
 	return out, nil
 }
+
+// Closing admission is separate from Fence: do not close registered streams,
+// SSH masters or the guest service. proxy checks listener under the same mutex
+// before registering either connection, covering accepts already in flight.
+func (b *hostWorker) holdNewConnections() error {
+	b.mu.Lock()
+	listener := b.listener
+	b.listener = nil
+	b.mu.Unlock()
+	if listener != nil {
+		if err := listener.Close(); err != nil && !errors.Is(err, net.ErrClosed) {
+			return errors.New("ci.worker_admission_listener_close_failed")
+		}
+	}
+	return nil
+}
diff --git a/internal/localci/worker_supervisor_client.go b/internal/localci/worker_supervisor_client.go
new file mode 100644
index 00000000..9eb0a8f2
--- /dev/null
+++ b/internal/localci/worker_supervisor_client.go
@@ -0,0 +1,110 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"io"
+	"net"
+	"os"
+	"path/filepath"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"golang.org/x/sys/unix"
+)
+
+// WorkerSupervisorControl only speaks to the retained live supervisor. It never
+// reads provider credentials, starts a replacement or retries an unknown write.
+func (s Store) WorkerSupervisorControl(ctx context.Context, id, operation string) (WorkerSupervisorStatus, error) {
+	var out WorkerSupervisorStatus
+	unavailable := errors.New("ci.worker_supervisor_unavailable")
+	unknown := errors.New("ci.worker_supervisor_response_unknown")
+	if operation != "status" && operation != "hold" {
+		return out, errors.New("ci.worker_supervisor_operation_invalid")
+	}
+	p, err := s.WorkerPolicy(id)
+	if err != nil {
+		return out, unavailable
+	}
+	var owner workerOwner
+	ownerPath := filepath.Join(p.Storage.ColimaHome, workerOwnerName)
+	if readAuthority(ownerPath, &owner) != nil || owner.Schema != "zeo.worker-admission-owner/v2" || !owner.matchesPolicy(s.Root, Digest(p)) {
+		return out, unavailable
+	}
+	var descriptor workerSupervisorDescriptor
+	dir := s.dir("worker-custody", owner.CustodyID)
+	if readAuthority(filepath.Join(dir, "supervisor.json"), &descriptor) != nil || descriptor.Schema != "zeo.worker-supervisor/v1" || descriptor.Owner != owner || descriptor.Process.UID != uint32(os.Geteuid()) || processidentity.Verify(descriptor.Process) != nil {
+		return out, unavailable
+	}
+	wantPath := filepath.Join(p.SocketDirectory, BytesDigest([]byte(s.Root + "\x00" + owner.CustodyID))[:32]+"-supervisor.sock")
+	if descriptor.Socket != wantPath || seatprofile.ValidatePrivateDirectory(p.SocketDirectory) != nil {
+		return out, unavailable
+	}
+	var stat unix.Stat_t
+	if unix.Lstat(wantPath, &stat) != nil || stat.Mode&unix.S_IFMT != unix.S_IFSOCK || stat.Mode&0777 != 0600 || stat.Uid != uint32(os.Geteuid()) {
+		return out, unavailable
+	}
+	before, err := os.Lstat(wantPath)
+	if err != nil {
+		return out, unavailable
+	}
+	bounded, cancel := context.WithTimeout(ctx, 3*time.Second)
+	defer cancel()
+	connection, err := (&net.Dialer{}).DialContext(bounded, "unix", wantPath)
+	if err != nil {
+		return out, unavailable
+	}
+	defer connection.Close()
+	stopCancel := context.AfterFunc(bounded, func() { connection.Close() })
+	defer stopCancel()
+	conn, ok := connection.(*net.UnixConn)
+	if !ok {
+		return out, unavailable
+	}
+	deadline, _ := bounded.Deadline()
+	if conn.SetDeadline(deadline) != nil {
+		return out, unavailable
+	}
+	peer, err := processidentity.Peer(conn)
+	after, statErr := os.Lstat(wantPath)
+	if err != nil || peer != descriptor.Process || statErr != nil || !os.SameFile(before, after) {
+		return out, unavailable
+	}
+	request := workerSupervisorRequest{Schema: "zeo.worker-supervisor-request/v1", CustodyID: owner.CustodyID, Operation: operation}
+	if _, err := conn.Write(mustWorkerJSON(request)); err != nil {
+		return out, unknown
+	}
+	if err := conn.CloseWrite(); err != nil {
+		return out, unknown
+	}
+	raw, err := io.ReadAll(io.LimitReader(conn, 4097))
+	if err != nil || len(raw) > 4096 || authorityjson.Decode(raw, &out) != nil || out.Schema != "zeo.worker-supervisor-status/v1" || out.CustodyID != owner.CustodyID {
+		return WorkerSupervisorStatus{}, unknown
+	}
+	switch out.State {
+	case "PREPARING", "ENABLED", "DRAINING", "HELD", "HELD_UNKNOWN", "HELD_IDLE":
+	default:
+		return WorkerSupervisorStatus{}, unknown
+	}
+	if out.Error != "" {
+		switch out.Error {
+		case "ci.worker_supervisor_custody_changed", "ci.worker_supervisor_hold_unavailable":
+			return out, errors.New(out.Error)
+		default:
+			return WorkerSupervisorStatus{}, unknown
+		}
+	}
+	var current workerOwner
+	if readAuthority(ownerPath, &current) != nil || current != owner || processidentity.Verify(peer) != nil {
+		return WorkerSupervisorStatus{}, unknown
+	}
+	if operation == "hold" {
+		var retained workerSupervisorHoldRequest
+		if !out.HoldRequested || readAuthority(filepath.Join(dir, "supervisor-hold.json"), &retained) != nil || retained.Schema != "zeo.worker-supervisor-hold/v1" || retained.Owner != owner || retained.Requester.PID < 1 || retained.Requester.Birth == "" || retained.Requester.UID != peer.UID || retained.Requester.Executable != peer.Executable {
+			return WorkerSupervisorStatus{}, unknown
+		}
+	}
+	return out, nil
+}
diff --git a/internal/localci/worker_supervisor_client_test.go b/internal/localci/worker_supervisor_client_test.go
new file mode 100644
index 00000000..f5d6e170
--- /dev/null
+++ b/internal/localci/worker_supervisor_client_test.go
@@ -0,0 +1,119 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"io"
+	"net"
+	"os"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+)
+
+func supervisorClientFixture(t *testing.T) (Store, *hostWorker, *workerSupervisorControl) {
+	t.Helper()
+	s, _, p := transitionFixture(t, t.TempDir())
+	p.DrainObservation = &WorkerDrainObservationPolicy{MaxAttempts: 2, MaxElapsedSeconds: 5, IntervalSeconds: 1}
+	if err := s.InstallWorker(p); err != nil {
+		t.Fatal(err)
+	}
+	b := &hostWorker{s: s, p: p}
+	release, err := b.reserve(func() error { return nil })
+	if err != nil {
+		t.Fatal(err)
+	}
+	t.Cleanup(release)
+	if err := b.Claim(context.Background()); err != nil {
+		t.Fatal(err)
+	}
+	c, err := b.startSupervisorControl(context.Background())
+	if err != nil {
+		t.Fatal(err)
+	}
+	t.Cleanup(c.close)
+	return s, b, c
+}
+
+func TestWorkerSupervisorClientStatusHoldAndUnavailableSocket(t *testing.T) {
+	s, b, c := supervisorClientFixture(t)
+	ctx := context.Background()
+	status, err := s.WorkerSupervisorControl(ctx, b.p.ID, "status")
+	if err != nil || status.State != "PREPARING" || status.HoldRequested {
+		t.Fatal(status, err)
+	}
+	status, err = s.WorkerSupervisorControl(ctx, b.p.ID, "hold")
+	if err != nil || !status.HoldRequested || status.CustodyID != b.owner().CustodyID {
+		t.Fatal(status, err)
+	}
+	select {
+	case <-c.hold:
+	default:
+		t.Fatal("retained hold not delivered")
+	}
+	if _, err := s.WorkerSupervisorControl(ctx, b.p.ID, "resume"); err == nil {
+		t.Fatal("client accepted unsupported mutation")
+	}
+	c.close()
+	if _, err := s.WorkerSupervisorControl(ctx, b.p.ID, "hold"); err == nil {
+		t.Fatal("missing server treated as successful hold")
+	}
+	if !b.reserved {
+		t.Fatal("client released reservation")
+	}
+}
+
+func TestWorkerSupervisorClientDoesNotReplayLostHoldReply(t *testing.T) {
+	s, b, c := supervisorClientFixture(t)
+	c.close()
+	listener, err := net.ListenUnix("unix", &net.UnixAddr{Name: c.descriptor.Socket, Net: "unix"})
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer listener.Close()
+	if err := os.Chmod(c.descriptor.Socket, 0600); err != nil {
+		t.Fatal(err)
+	}
+	completed := make(chan error, 1)
+	go func() {
+		_ = listener.SetDeadline(time.Now().Add(3 * time.Second))
+		conn, err := listener.AcceptUnix()
+		if err != nil {
+			completed <- err
+			return
+		}
+		defer conn.Close()
+		_ = conn.SetDeadline(time.Now().Add(2 * time.Second))
+		peer, err := processidentity.Peer(conn)
+		if err == nil {
+			_, err = io.ReadAll(io.LimitReader(conn, 2049))
+		}
+		if err == nil {
+			err = c.retainHoldRequest(peer)
+		}
+		// Retain the effect, then close without acknowledging it.
+		conn.Close()
+		completed <- err
+	}()
+	if _, err := s.WorkerSupervisorControl(context.Background(), b.p.ID, "hold"); err == nil || err.Error() != "ci.worker_supervisor_response_unknown" {
+		t.Fatal("lost reply was not unknown", err)
+	}
+	if err := <-completed; err != nil {
+		t.Fatal(err)
+	}
+	_ = listener.SetDeadline(time.Now().Add(50 * time.Millisecond))
+	if conn, err := listener.AcceptUnix(); err == nil {
+		conn.Close()
+		t.Fatal("client automatically replayed hold")
+	} else {
+		var timeout net.Error
+		if !errors.As(err, &timeout) || !timeout.Timeout() {
+			t.Fatal("could not verify no second connection", err)
+		}
+	}
+	var request workerSupervisorHoldRequest
+	if readAuthority(s.dir("worker-custody", b.owner().CustodyID, "supervisor-hold.json"), &request) != nil || request.Owner != b.owner() {
+		t.Fatal("lost reply erased retained request")
+	}
+}
diff --git a/internal/localci/worker_supervisor_control.go b/internal/localci/worker_supervisor_control.go
new file mode 100644
index 00000000..e0147e5f
--- /dev/null
+++ b/internal/localci/worker_supervisor_control.go
@@ -0,0 +1,216 @@
+package localci
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"io"
+	"net"
+	"os"
+	"path/filepath"
+	"sync"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+type workerSupervisorDescriptor struct {
+	Schema  string                   `json:"schema"`
+	Owner   workerOwner              `json:"owner"`
+	Socket  string                   `json:"socket"`
+	Process processidentity.Identity `json:"process"`
+}
+
+type workerSupervisorRequest struct {
+	Schema    string `json:"schema"`
+	CustodyID string `json:"custody_id"`
+	Operation string `json:"operation"`
+}
+
+type WorkerSupervisorStatus struct {
+	Schema        string `json:"schema"`
+	CustodyID     string `json:"custody_id"`
+	State         string `json:"state"`
+	HoldRequested bool   `json:"hold_requested"`
+	Error         string `json:"error,omitempty"`
+}
+
+type workerSupervisorHoldRequest struct {
+	Schema    string                   `json:"schema"`
+	Owner     workerOwner              `json:"owner"`
+	Requester processidentity.Identity `json:"requester"`
+}
+
+type workerSupervisorControl struct {
+	b          *hostWorker
+	descriptor workerSupervisorDescriptor
+	listener   *net.UnixListener
+	socketInfo os.FileInfo
+	hold       chan struct{}
+	mu         sync.Mutex
+	status     WorkerSupervisorStatus
+	wg         sync.WaitGroup
+	closeOnce  sync.Once
+}
+
+func (b *hostWorker) startSupervisorControl(ctx context.Context) (*workerSupervisorControl, error) {
+	if b.p.Schema != workerPolicySchemaV2 || b.p.DrainObservation == nil || b.p.DrainObservation.validate() != nil {
+		return nil, errors.New("ci.worker_supervisor_policy_required")
+	}
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return nil, err
+	}
+	owner := b.owner()
+	identity, err := processidentity.Observe(os.Getpid())
+	if err != nil || identity.UID != uint32(os.Geteuid()) || owner.Schema != "zeo.worker-admission-owner/v2" {
+		return nil, errWorkerTransportUnresolved
+	}
+	var creator workerCustodian
+	if readAuthority(b.s.dir("worker-custody", owner.CustodyID, "custodian.json"), &creator) != nil || creator.Schema != "zeo.worker-custodian/v1" || creator.Root != b.s.Root || creator.CustodyID != owner.CustodyID || creator.Process != identity {
+		return nil, errors.New("ci.worker_supervisor_adoption_refused")
+	}
+	installed, err := b.s.WorkerPolicy(b.p.ID)
+	if err != nil || Digest(installed) != Digest(b.p) || seatprofile.ValidatePrivateDirectory(b.p.SocketDirectory) != nil {
+		return nil, errWorkerTransportUnresolved
+	}
+	path := filepath.Join(b.p.SocketDirectory, BytesDigest([]byte(b.s.Root + "\x00" + owner.CustodyID))[:32]+"-supervisor.sock")
+	if _, err := os.Lstat(path); !errors.Is(err, os.ErrNotExist) {
+		return nil, errors.New("ci.worker_supervisor_socket_exists")
+	}
+	listener, err := net.ListenUnix("unix", &net.UnixAddr{Name: path, Net: "unix"})
+	if err != nil {
+		return nil, err
+	}
+	listener.SetUnlinkOnClose(false)
+	info, err := os.Lstat(path)
+	if err != nil {
+		listener.Close()
+		return nil, err
+	}
+	c := &workerSupervisorControl{b: b, descriptor: workerSupervisorDescriptor{Schema: "zeo.worker-supervisor/v1", Owner: owner, Socket: path, Process: identity}, listener: listener, socketInfo: info, hold: make(chan struct{}, 1), status: WorkerSupervisorStatus{Schema: "zeo.worker-supervisor-status/v1", CustodyID: owner.CustodyID, State: "PREPARING"}}
+	if err := os.Chmod(path, 0600); err != nil {
+		c.close()
+		return nil, err
+	}
+	descriptorPath := b.s.dir("worker-custody", owner.CustodyID, "supervisor.json")
+	if err := writeBlob(descriptorPath, mustWorkerJSON(c.descriptor)); err != nil {
+		c.close()
+		return nil, err
+	}
+	var readback workerSupervisorDescriptor
+	if readAuthority(descriptorPath, &readback) != nil || readback != c.descriptor || processidentity.Verify(identity) != nil {
+		c.close()
+		return nil, errWorkerTransportUnresolved
+	}
+	holdPath := b.s.dir("worker-custody", owner.CustodyID, "supervisor-hold.json")
+	if _, err := os.Lstat(holdPath); err == nil {
+		if err := c.retainHoldRequest(identity); err != nil {
+			c.close()
+			return nil, err
+		}
+		c.status.HoldRequested = true
+		c.hold <- struct{}{}
+	} else if !errors.Is(err, os.ErrNotExist) {
+		c.close()
+		return nil, err
+	}
+	c.wg.Add(1)
+	go c.serve()
+	return c, nil
+}
+
+func (c *workerSupervisorControl) close() {
+	c.closeOnce.Do(func() {
+		c.listener.Close()
+		c.wg.Wait()
+		if current, err := os.Lstat(c.descriptor.Socket); err == nil && current.Mode()&os.ModeSocket != 0 && os.SameFile(c.socketInfo, current) {
+			_ = os.Remove(c.descriptor.Socket)
+		}
+	})
+}
+
+func (c *workerSupervisorControl) setState(state string) error {
+	switch state {
+	case "PREPARING", "ENABLED", "DRAINING", "HELD", "HELD_UNKNOWN", "HELD_IDLE":
+	default:
+		return errors.New("ci.worker_supervisor_state_invalid")
+	}
+	c.mu.Lock()
+	defer c.mu.Unlock()
+	c.status.State = state
+	return nil
+}
+
+func (c *workerSupervisorControl) serve() {
+	defer c.wg.Done()
+	slots := make(chan struct{}, 8)
+	for {
+		conn, err := c.listener.AcceptUnix()
+		if err != nil {
+			return
+		}
+		select {
+		case slots <- struct{}{}:
+		default:
+			conn.Close()
+			continue
+		}
+		c.wg.Add(1)
+		go func() { defer c.wg.Done(); defer func() { <-slots }(); c.handle(conn) }()
+	}
+}
+
+func (c *workerSupervisorControl) handle(conn *net.UnixConn) {
+	defer conn.Close()
+	_ = conn.SetDeadline(time.Now().Add(2 * time.Second))
+	peer, err := processidentity.Peer(conn)
+	if err != nil || peer.UID != c.descriptor.Process.UID || peer.Executable != c.descriptor.Process.Executable {
+		return
+	}
+	raw, err := io.ReadAll(io.LimitReader(conn, 2049))
+	var request workerSupervisorRequest
+	if err != nil || len(raw) > 2048 || authorityjson.Decode(raw, &request) != nil || request.Schema != "zeo.worker-supervisor-request/v1" || request.CustodyID != c.descriptor.Owner.CustodyID || (request.Operation != "status" && request.Operation != "hold") {
+		return
+	}
+	if processidentity.Verify(peer) != nil {
+		return
+	}
+	c.mu.Lock()
+	defer c.mu.Unlock()
+	response := c.status
+	if err := c.b.requireDrainCustody(context.Background()); err != nil || c.b.owner() != c.descriptor.Owner {
+		response.Error = "ci.worker_supervisor_custody_changed"
+	} else if request.Operation == "hold" {
+		if err := c.retainHoldRequest(peer); err != nil {
+			response.Error = "ci.worker_supervisor_hold_unavailable"
+		} else {
+			if !c.status.HoldRequested {
+				c.status.HoldRequested = true
+				c.hold <- struct{}{}
+			}
+			response = c.status
+		}
+	}
+	_ = json.NewEncoder(conn).Encode(response)
+}
+
+// c.mu serializes same-generation idempotence. Persist before notification or
+// acknowledgement; the socket callback never contacts a provider or cancels work.
+func (c *workerSupervisorControl) retainHoldRequest(peer processidentity.Identity) error {
+	path := c.b.s.dir("worker-custody", c.descriptor.Owner.CustodyID, "supervisor-hold.json")
+	var retained workerSupervisorHoldRequest
+	if _, err := os.Lstat(path); errors.Is(err, os.ErrNotExist) {
+		retained = workerSupervisorHoldRequest{Schema: "zeo.worker-supervisor-hold/v1", Owner: c.descriptor.Owner, Requester: peer}
+		if err := writeBlob(path, mustWorkerJSON(retained)); err != nil {
+			return err
+		}
+	} else if err != nil {
+		return err
+	}
+	if readAuthority(path, &retained) != nil || retained.Schema != "zeo.worker-supervisor-hold/v1" || retained.Owner != c.descriptor.Owner || retained.Requester.PID < 1 || retained.Requester.Birth == "" || retained.Requester.UID != c.descriptor.Process.UID || retained.Requester.Executable != c.descriptor.Process.Executable {
+		return errWorkerTransportUnresolved
+	}
+	return nil
+}
diff --git a/internal/localci/worker_supervisor_control_test.go b/internal/localci/worker_supervisor_control_test.go
new file mode 100644
index 00000000..7f043621
--- /dev/null
+++ b/internal/localci/worker_supervisor_control_test.go
@@ -0,0 +1,123 @@
+package localci
+
+import (
+	"bytes"
+	"context"
+	"io"
+	"net"
+	"os"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+)
+
+func supervisorRequestFixture(t *testing.T, c *workerSupervisorControl, raw []byte) []byte {
+	t.Helper()
+	conn, err := net.DialUnix("unix", nil, &net.UnixAddr{Name: c.descriptor.Socket, Net: "unix"})
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer conn.Close()
+	_ = conn.SetDeadline(time.Now().Add(3 * time.Second))
+	if _, err := conn.Write(raw); err != nil {
+		t.Fatal(err)
+	}
+	if err := conn.CloseWrite(); err != nil {
+		t.Fatal(err)
+	}
+	response, err := io.ReadAll(conn)
+	if err != nil {
+		t.Fatal(err)
+	}
+	return response
+}
+
+func TestWorkerSupervisorControlRetainsOneHoldWithoutProviderEffects(t *testing.T) {
+	s, _, p := transitionFixture(t, t.TempDir())
+	p.DrainObservation = &WorkerDrainObservationPolicy{MaxAttempts: 2, MaxElapsedSeconds: 5, IntervalSeconds: 1}
+	if err := s.InstallWorker(p); err != nil {
+		t.Fatal(err)
+	}
+	b := &hostWorker{s: s, p: p}
+	release, err := b.reserve(func() error { return nil })
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer release()
+	if err := b.Claim(context.Background()); err != nil {
+		t.Fatal(err)
+	}
+	c, err := b.startSupervisorControl(context.Background())
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer c.close()
+	owner := b.owner()
+	request := workerSupervisorRequest{Schema: "zeo.worker-supervisor-request/v1", CustodyID: owner.CustodyID, Operation: "status"}
+	var status WorkerSupervisorStatus
+	if authorityjson.Decode(supervisorRequestFixture(t, c, mustWorkerJSON(request)), &status) != nil || status.State != "PREPARING" || status.HoldRequested {
+		t.Fatal("status created a hold", status)
+	}
+	for _, raw := range [][]byte{
+		[]byte(`{"schema":"zeo.worker-supervisor-request/v1","schema":"alias"}`),
+		mustWorkerJSON(workerSupervisorRequest{Schema: request.Schema, CustodyID: owner.CustodyID, Operation: "resume"}),
+		mustWorkerJSON(workerSupervisorRequest{Schema: request.Schema, CustodyID: strings.Repeat("0", 64), Operation: "hold"}),
+	} {
+		if response := supervisorRequestFixture(t, c, raw); len(response) != 0 {
+			t.Fatal("invalid control request accepted")
+		}
+	}
+	request.Operation = "hold"
+	if authorityjson.Decode(supervisorRequestFixture(t, c, mustWorkerJSON(request)), &status) != nil || !status.HoldRequested || status.Error != "" {
+		t.Fatal("hold not acknowledged", status)
+	}
+	path := s.dir("worker-custody", owner.CustodyID, "supervisor-hold.json")
+	before, err := os.ReadFile(path)
+	if err != nil {
+		t.Fatal("acknowledged without durable request", err)
+	}
+	select {
+	case <-c.hold:
+	default:
+		t.Fatal("durable request not notified")
+	}
+	if authorityjson.Decode(supervisorRequestFixture(t, c, mustWorkerJSON(request)), &status) != nil || !status.HoldRequested {
+		t.Fatal("idempotent request failed")
+	}
+	select {
+	case <-c.hold:
+		t.Fatal("duplicate hold notification")
+	default:
+	}
+	if after, err := os.ReadFile(path); err != nil || !bytes.Equal(before, after) {
+		t.Fatal("hold identity replaced", err)
+	}
+	if ownerOf(t, b.ownerPath()) != owner || !b.reserved {
+		t.Fatal("control request changed custody")
+	}
+	c.close()
+	// A same-process control listener restart must observe the retained hold.
+	c2, err := b.startSupervisorControl(context.Background())
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer c2.close()
+	select {
+	case <-c2.hold:
+	default:
+		t.Fatal("control restart forgot retained request")
+	}
+	// Closing only our socket must not unlink a replacement pathname.
+	if err := os.Remove(c2.descriptor.Socket); err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(c2.descriptor.Socket, []byte("replacement"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	c2.close()
+	if raw, err := os.ReadFile(c2.descriptor.Socket); err != nil || string(raw) != "replacement" {
+		t.Fatal("close removed foreign replacement", err)
+	}
+}
diff --git a/internal/localci/worker_transport_child.go b/internal/localci/worker_transport_child.go
index 9a21d217..0aafa0ef 100644
--- a/internal/localci/worker_transport_child.go
+++ b/internal/localci/worker_transport_child.go
@@ -13,9 +13,10 @@ import (
 )
 
 type workerTransportLaunch struct {
-	Schema        string `json:"schema"`
-	SessionDigest string `json:"session_digest"`
-	Kind          string `json:"kind"`
+	Schema          string `json:"schema"`
+	SessionDigest   string `json:"session_digest"`
+	Kind            string `json:"kind"`
+	ArgumentsDigest string `json:"arguments_digest"`
 }
 
 type workerTransportChild struct {
@@ -30,7 +31,7 @@ func transportChildDir(dir string, sequence int) string {
 
 // schedulingMu and the reservation cover launch intent, Start and child binding.
 // A crash between Start and binding remains unknown; it never permits replay.
-func (b *hostWorker) prepareTransportChild(ctx context.Context, kind string) error {
+func (b *hostWorker) prepareTransportChild(ctx context.Context, kind string, args ...string) error {
 	if b.transportSession == nil || (kind != "control" && kind != "worker") {
 		return errWorkerTransportUnresolved
 	}
@@ -45,7 +46,7 @@ func (b *hostWorker) prepareTransportChild(ctx context.Context, kind string) err
 	if _, err := os.Lstat(path); !errors.Is(err, os.ErrNotExist) {
 		return errWorkerTransportUnresolved
 	}
-	launch := workerTransportLaunch{Schema: "zeo.worker-transport-launch/v1", SessionDigest: Digest(*b.transportSession), Kind: kind}
+	launch := workerTransportLaunch{Schema: "zeo.worker-transport-launch/v1", SessionDigest: Digest(*b.transportSession), Kind: kind, ArgumentsDigest: Digest(args)}
 	if err := writeBlob(path, mustWorkerJSON(launch)); err != nil {
 		return err
 	}
@@ -111,7 +112,7 @@ func transportChildrenDigest(dir string, session workerTransportSession) (string
 		path := filepath.Join(dir, kind+".launch")
 		var launch workerTransportLaunch
 		if _, err := os.Lstat(path); err == nil {
-			if readAuthority(path, &launch) != nil || launch.Schema != "zeo.worker-transport-launch/v1" || launch.SessionDigest != Digest(session) || launch.Kind != kind {
+			if readAuthority(path, &launch) != nil || launch.Schema != "zeo.worker-transport-launch/v1" || launch.SessionDigest != Digest(session) || launch.Kind != kind || !digestPattern.MatchString(launch.ArgumentsDigest) {
 				return "", errWorkerTransportUnresolved
 			}
 			evidence[kind+".launch"] = Digest(launch)
diff --git a/internal/localci/worker_transport_gate.go b/internal/localci/worker_transport_gate.go
new file mode 100644
index 00000000..a654b15a
--- /dev/null
+++ b/internal/localci/worker_transport_gate.go
@@ -0,0 +1,151 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"fmt"
+	"io"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"strconv"
+	"syscall"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"golang.org/x/sys/unix"
+)
+
+func (b *hostWorker) startTransportChild(ctx context.Context, kind string, args []string) (*exec.Cmd, chan error, error) {
+	if err := b.prepareTransportChild(ctx, kind, args...); err != nil {
+		return nil, nil, err
+	}
+	self, err := os.Executable()
+	if err != nil || !filepath.IsAbs(self) {
+		return nil, nil, errWorkerTransportUnresolved
+	}
+	read, write, err := os.Pipe()
+	if err != nil {
+		return nil, nil, err
+	}
+	defer read.Close()
+	defer write.Close()
+	childArgs := []string{"worker-transport-child", b.s.Root, b.p.ID, b.owner().CustodyID, strconv.Itoa(b.transportSession.Sequence), kind, "--"}
+	cmd := exec.CommandContext(ctx, self, append(childArgs, args...)...)
+	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
+	cmd.ExtraFiles = []*os.File{read}
+	if err := cmd.Start(); err != nil {
+		return nil, nil, errors.New("ci.worker_transport_child_start_failed")
+	}
+	read.Close()
+	done := make(chan error, 1)
+	b.mu.Lock()
+	if kind == "control" {
+		b.controlTunnel, b.controlDone = cmd, done
+	} else {
+		b.tunnel, b.tunnelDone = cmd, done
+	}
+	b.mu.Unlock()
+	go func() { done <- cmd.Wait(); close(done) }()
+	if err := b.retainTransportChild(kind, cmd); err != nil {
+		return cmd, done, err // Closing the gate refuses exec; keep the handle.
+	}
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return cmd, done, err
+	}
+	if _, err := write.Write([]byte{1}); err != nil {
+		return cmd, done, errWorkerTransportUnresolved
+	}
+	if err := write.Close(); err != nil {
+		return cmd, done, errWorkerTransportUnresolved
+	}
+	return cmd, done, nil
+}
+
+// ExecWorkerTransport is the internal gated child entry point. The inherited
+// one-use pipe and retained kernel identity are both required before exec.
+func ExecWorkerTransport(args []string) error {
+	if len(args) < 7 || len(args) > 256 || args[5] != "--" || (args[4] != "control" && args[4] != "worker") || !digestPattern.MatchString(args[2]) {
+		return errWorkerTransportUnresolved
+	}
+	total := 0
+	for _, arg := range args {
+		total += len(arg)
+	}
+	if total > 65536 {
+		return errWorkerTransportUnresolved
+	}
+	sequence, err := strconv.Atoi(args[3])
+	if err != nil || sequence < 1 || sequence > 128 {
+		return errWorkerTransportUnresolved
+	}
+	gate := os.NewFile(3, "worker-transport-exec-gate")
+	if gate == nil {
+		return errWorkerTransportUnresolved
+	}
+	defer gate.Close()
+	if err := awaitWorkerTransportGate(gate); err != nil {
+		return err
+	}
+	return execRetainedWorkerTransport(args, sequence, gate)
+}
+
+func awaitWorkerTransportGate(gate *os.File) error {
+	if gate == nil {
+		return errWorkerTransportUnresolved
+	}
+	var stat unix.Stat_t
+	if unix.Fstat(int(gate.Fd()), &stat) != nil || stat.Mode&unix.S_IFMT != unix.S_IFIFO || stat.Uid != uint32(os.Geteuid()) {
+		return errWorkerTransportUnresolved
+	}
+	ready := make(chan bool, 1)
+	go func() {
+		var token [2]byte
+		n, err := io.ReadFull(gate, token[:])
+		ready <- n == 1 && token[0] == 1 && errors.Is(err, io.ErrUnexpectedEOF)
+	}()
+	select {
+	case accepted := <-ready:
+		if !accepted {
+			return errWorkerTransportUnresolved
+		}
+	case <-time.After(30 * time.Second):
+		return errWorkerTransportUnresolved
+	}
+	return nil
+}
+
+func execRetainedWorkerTransport(args []string, sequence int, gate *os.File) error {
+	s := Store{Root: args[0]}
+	p, err := s.WorkerPolicy(args[1])
+	if err != nil {
+		return errWorkerTransportUnresolved
+	}
+	var owner workerOwner
+	if readAuthority(filepath.Join(p.Storage.ColimaHome, workerOwnerName), &owner) != nil || owner.Schema != "zeo.worker-admission-owner/v2" || !owner.matchesPolicy(s.Root, Digest(p)) || owner.CustodyID != args[2] {
+		return errWorkerTransportUnresolved
+	}
+	dir := s.dir("worker-custody", owner.CustodyID, "transport-sessions")
+	if _, err := os.Lstat(filepath.Join(dir, fmt.Sprintf("%04d.json.closed", sequence))); !errors.Is(err, os.ErrNotExist) {
+		return errWorkerTransportUnresolved
+	}
+	var session workerTransportSession
+	if readAuthority(filepath.Join(dir, fmt.Sprintf("%04d.json", sequence)), &session) != nil || session.Schema != "zeo.worker-transport-session/v1" || session.Root != s.Root || session.CustodyID != owner.CustodyID || session.PolicyDigest != Digest(p) || session.Sequence != sequence || processidentity.Verify(session.Process) != nil {
+		return errWorkerTransportUnresolved
+	}
+	children := transportChildDir(dir, sequence)
+	var launch workerTransportLaunch
+	var child workerTransportChild
+	if readAuthority(filepath.Join(children, args[4]+".launch"), &launch) != nil || launch.Schema != "zeo.worker-transport-launch/v1" || launch.SessionDigest != Digest(session) || launch.Kind != args[4] || launch.ArgumentsDigest != Digest(args[6:]) {
+		return errWorkerTransportUnresolved
+	}
+	if readAuthority(filepath.Join(children, args[4]+".child"), &child) != nil || child.Schema != "zeo.worker-transport-child/v1" || child.LaunchDigest != Digest(launch) || child.Process.PID != os.Getpid() || child.Process.ParentPID != session.Process.PID || child.Process.UID != session.Process.UID || processidentity.Verify(child.Process) != nil {
+		return errWorkerTransportUnresolved
+	}
+	if err := seatprofile.ValidateExecutable(p.SSH); err != nil {
+		return errWorkerTransportUnresolved
+	}
+	gate.Close()
+	return syscall.Exec(p.SSH.Path, append([]string{p.SSH.Path}, args[6:]...), os.Environ())
+}
diff --git a/internal/localci/worker_transport_gate_integration_test.go b/internal/localci/worker_transport_gate_integration_test.go
new file mode 100644
index 00000000..d770cbc8
--- /dev/null
+++ b/internal/localci/worker_transport_gate_integration_test.go
@@ -0,0 +1,142 @@
+package localci
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+func TestWorkerTransportGateExecWitness(t *testing.T) {
+	raw := os.Getenv("ZEO_WORKER_GATE_EXEC_FIXTURE")
+	if raw == "" {
+		return
+	}
+	var args []string
+	if err := json.Unmarshal([]byte(raw), &args); err != nil {
+		t.Fatal(err)
+	}
+	if err := ExecWorkerTransport(args); err != nil {
+		t.Fatal(err)
+	}
+	t.Fatal("exec returned without replacing the witness")
+}
+
+func TestWorkerTransportGateExecRequiresRetainedAuthority(t *testing.T) {
+	for _, mode := range []string{"accepted", "no-token", "no-child", "changed-arguments", "changed-child", "closed-session", "changed-executable", "changed-owner"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, _ := transitionFixture(t, t.TempDir())
+			marker := filepath.Join(s.Root, "executed")
+			driver := []byte("#!/bin/sh\nprintf executed > \"$1\"\n")
+			ssh := filepath.Join(s.Root, "ssh-fixture")
+			if err := os.WriteFile(ssh, driver, 0700); err != nil {
+				t.Fatal(err)
+			}
+			p.SSH = seatprofile.FileReference{Path: ssh, SHA256: BytesDigest(driver)}
+			if err := s.InstallWorker(p); err != nil {
+				t.Fatal(err)
+			}
+			b := &hostWorker{s: s, p: p}
+			release, err := b.reserve(func() error { return nil })
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer release()
+			ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
+			defer cancel()
+			if err := b.Claim(ctx); err != nil {
+				t.Fatal(err)
+			}
+			if err := b.beginTransportSession(ctx); err != nil {
+				t.Fatal(err)
+			}
+			if err := b.prepareTransportChild(ctx, "control", marker); err != nil {
+				t.Fatal(err)
+			}
+			args := []string{s.Root, p.ID, b.owner().CustodyID, "1", "control", "--", marker}
+			if mode == "changed-arguments" {
+				args[6] = marker + "-wrong"
+			}
+			raw, err := json.Marshal(args)
+			if err != nil {
+				t.Fatal(err)
+			}
+			read, write, err := os.Pipe()
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer read.Close()
+			defer write.Close()
+			cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestWorkerTransportGateExecWitness$")
+			cmd.Env = append(os.Environ(), "ZEO_WORKER_GATE_EXEC_FIXTURE="+string(raw))
+			cmd.ExtraFiles = []*os.File{read}
+			if err := cmd.Start(); err != nil {
+				t.Fatal(err)
+			}
+			read.Close()
+			done := make(chan error, 1)
+			go func() { done <- cmd.Wait(); close(done) }()
+			defer func() { write.Close(); cancel(); <-done }()
+			b.controlTunnel, b.controlDone = cmd, done
+			if mode != "no-child" {
+				if err := b.retainTransportChild("control", cmd); err != nil {
+					t.Fatal(err)
+				}
+			}
+			switch mode {
+			case "changed-child":
+				path := filepath.Join(transportChildDir(b.transportSessionDir(), 1), "control.child")
+				var child workerTransportChild
+				if err := readAuthority(path, &child); err != nil {
+					t.Fatal(err)
+				}
+				child.Process.Birth += "changed"
+				err = os.WriteFile(path, mustWorkerJSON(child), 0600)
+			case "closed-session":
+				err = os.WriteFile(filepath.Join(b.transportSessionDir(), "0001.json.closed"), []byte("{}"), 0600)
+			case "changed-executable":
+				err = os.WriteFile(ssh, append(driver, []byte("# changed pin\n")...), 0700)
+			case "changed-owner":
+				owner := b.owner()
+				owner.PolicyDigest = "changed"
+				err = os.WriteFile(b.ownerPath(), mustWorkerJSON(owner), 0600)
+			}
+			if err != nil {
+				t.Fatal(err)
+			}
+			if _, err := os.Lstat(marker); !errors.Is(err, os.ErrNotExist) {
+				t.Fatal("executed before gate authorization", err)
+			}
+			if mode != "no-token" {
+				if _, err := write.Write([]byte{1}); err != nil {
+					t.Fatal(err)
+				}
+			}
+			write.Close()
+			err = <-done
+			if ctx.Err() != nil {
+				t.Fatal("fixture deadline is not a refusal proof", ctx.Err())
+			}
+			if (err == nil) != (mode == "accepted") {
+				t.Fatal("unexpected child exit", err)
+			}
+			data, readErr := os.ReadFile(marker)
+			if mode == "accepted" {
+				if readErr != nil || string(data) != "executed" {
+					t.Fatal("authorized exec did not run", readErr)
+				}
+			} else if !errors.Is(readErr, os.ErrNotExist) {
+				t.Fatal("refused exec ran", readErr)
+			}
+			if _, err := os.Lstat(marker + "-wrong"); !errors.Is(err, os.ErrNotExist) {
+				t.Fatal("changed arguments executed", err)
+			}
+		})
+	}
+}
diff --git a/internal/localci/worker_transport_gate_test.go b/internal/localci/worker_transport_gate_test.go
new file mode 100644
index 00000000..9319e67a
--- /dev/null
+++ b/internal/localci/worker_transport_gate_test.go
@@ -0,0 +1,59 @@
+package localci
+
+import (
+	"errors"
+	"os"
+	"testing"
+)
+
+func TestWorkerTransportGateRequiresOneTokenAndEOF(t *testing.T) {
+	for _, tc := range []struct {
+		name     string
+		token    []byte
+		accepted bool
+	}{
+		{"parent-gone", nil, false},
+		{"wrong-token", []byte{0}, false},
+		{"repeated-token", []byte{1, 1}, false},
+		{"accepted", []byte{1}, true},
+	} {
+		t.Run(tc.name, func(t *testing.T) {
+			read, write, err := os.Pipe()
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer read.Close()
+			defer write.Close()
+			if _, err := write.Write(tc.token); err != nil {
+				t.Fatal(err)
+			}
+			if err := write.Close(); err != nil {
+				t.Fatal(err)
+			}
+			err = awaitWorkerTransportGate(read)
+			if (err == nil) != tc.accepted {
+				t.Fatal("wrong gate result", err)
+			}
+			if err != nil && !errors.Is(err, errWorkerTransportUnresolved) {
+				t.Fatal(err)
+			}
+		})
+	}
+}
+
+func TestWorkerTransportGateRefusesRegularFile(t *testing.T) {
+	f, err := os.CreateTemp(t.TempDir(), "not-a-parent-pipe")
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer f.Close()
+	if _, err := f.Write([]byte{1}); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := f.Seek(0, 0); err != nil {
+		t.Fatal(err)
+	}
+	if err := awaitWorkerTransportGate(f); !errors.Is(err, errWorkerTransportUnresolved) {
+		t.Fatal("regular file accepted as launch gate", err)
+	}
+}
diff --git a/internal/localci/worker_transport_recovery_test.go b/internal/localci/worker_transport_recovery_test.go
index e5ab9cd2..6fe0adb9 100644
--- a/internal/localci/worker_transport_recovery_test.go
+++ b/internal/localci/worker_transport_recovery_test.go
@@ -102,7 +102,7 @@ func TestTransportSessionAbsenceRefusesMissingChildBinding(t *testing.T) {
 	if err := os.Mkdir(children, 0700); err != nil {
 		t.Fatal(err)
 	}
-	launch := workerTransportLaunch{Schema: "zeo.worker-transport-launch/v1", SessionDigest: Digest(session), Kind: "control"}
+	launch := workerTransportLaunch{Schema: "zeo.worker-transport-launch/v1", SessionDigest: Digest(session), Kind: "control", ArgumentsDigest: Digest([]string{})}
 	if err := writeBlob(filepath.Join(children, "control.launch"), mustWorkerJSON(launch)); err != nil {
 		t.Fatal(err)
 	}
```
