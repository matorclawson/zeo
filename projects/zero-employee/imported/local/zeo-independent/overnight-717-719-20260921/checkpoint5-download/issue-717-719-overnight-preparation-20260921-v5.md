# Issues 717 and 719 — overnight preparation checkpoint 5

Status: PREPARED / UNQUALIFIED. No completion, activation or SHIPPED claim.

Repository: rodriveracom/zero-employee
Local branch: codex/ci-review-reliability-20260921 (not pushed)
Source head: ab7b9219181db61fc1b082f3b1156cbd92264b43
Exact patch baseline: 22317b3cafcd5cb64e4a09f969265b526dbc3d5a (checkpoint 4)
Underlying main baseline: 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b

## Prepared behavior

719 source admission: source-bound review claims require an explicit admitted
packet target for the exact request digest and both source baselines. Canonical
private request bytes are retained and read back before the exclusive claim.
Replay cannot replace/drop the source binding or treat missing/changed retained
bytes as healthy. Source-bound findings enforce request-specific coverage and
citation checks at write/read boundaries; a partial view cannot become a
whole-change PASS through the generic findings API. Existing claims retain
historical serialization and gain no source or execution authority implicitly.

717 F20 diagnostic: bounded SSH stderr plus exit255 and the complete changed-key
refusal produces ci.worker_host_key_changed. Only fixed codes leave the boundary;
peer banners and suggested commands are not instructions. Lifecycle guidance
requires independent identity verification and admitted pins, preserving owner
custody and strict SSH. Joined authentication holds retain priority.

717 reconciliation ownership: prior exact ownership is checked before reservation
and again after acquiring it, before any fence. RECONCILING intent must persist
before live effects. Foreign, unreadable, lost or absent claims and unwritable
intent refuse without touching guest/transport. This fixes the observed
Fence-before-owner-check ordering in Reconcile, not Serve's C1 behavior.

717 F20 parked incoming-key recovery: `ci worker reconcile --plan OLD --next NEW`
loads already-installed policies. Only ID and a different known-hosts path/digest
may change; all other policy bytes remain equal. The old owner/policy identity
stays in force and strict SSH uses the incoming pinned known-hosts file. Under
reservation, fresh policy/pause/guest-input/quiescence reads precede transport
retirement and final owner release. Successful parked recovery has NO provider
pause write and NO guest stop/start command: it retires only the old policy's
proven orphaned transport handles. Final readback changes keep the owner held.
Both policy digests are retained in observations. No incoming activation occurs.

## Verification and outstanding gaps

Formatting, whitespace/static commit checks passed. Behavioral/concurrency/HTTP/
real-Git/host-sequence fixtures remain UNEXECUTED. The host fixture covers parked
success, active guest, active provider work, unpaused agent, authentication
failure, wrong key, changed installed policy and pause changing at final readback.
Refusals require retained owner bytes and no stop/start/provider mutation.
These are source assertions to qualify, not observed behavioral proof.

No candidate compilation/test, live reconciliation, key/owner mutation, model
invocation, source push, activation or deployment occurred. The existing frozen
ed1e4b96 request does not cover this head. Exact-head qualification requires a
fresh request and the still-pending named execution-venue delegation.

F20 recovery requires an already parked venue. It does not drain active work or
establish trust in new keys. A crash after owner removal but before terminal
recording remains an explicit recovery gap; missing ownership refuses rather
than fabricating success. General Reconcile without --next and Serve retain
destructive Fence behavior: C1 is NOT fixed. Act9, current-head PR132 independent
App attestation, reserved operational acts, venue/port registry, and other 717
requirements remain open. The 719 durable review worker/grant/resource/recovery/
publication bridge, full coverage/panels/fix loops and work-ledger program remain
open. Latest issue717 readback still had no newer elder ruling after 5754861521.

## Exact patch after checkpoint 4

```diff
diff --git a/cmd/zeo/ci_worker.go b/cmd/zeo/ci_worker.go
index e3b56d1..aa9dd16 100644
--- a/cmd/zeo/ci_worker.go
+++ b/cmd/zeo/ci_worker.go
@@ -25,7 +25,7 @@ func workerCICommand(args []string) error {
 		return nil
 	})
 	id := f.String("plan", "", "installed worker policy ID")
-	next := f.String("next", "", "transition: already-installed incoming worker policy ID")
+	next := f.String("next", "", "transition/reconcile: already-installed incoming worker policy ID")
 	file := f.String("file", "", "private worker policy for installation")
 	binaryPath := f.String("binary", "", "launchd: reviewed qualified executable path")
 	binaryHash := f.String("binary-sha256", "", "launchd: reviewed executable SHA256")
@@ -47,7 +47,7 @@ func workerCICommand(args []string) error {
 	if (*restingExit && args[0] != "serve") || (*migrateLabels && args[0] != "transition") {
 		return errors.New("ci.worker_options_invalid")
 	}
-	if (*next != "") != (args[0] == "transition") {
+	if (args[0] == "transition" && *next == "") || (*next != "" && args[0] != "transition" && args[0] != "reconcile") {
 		return errors.New("ci.worker_options_invalid")
 	}
 	s := localci.Store{Root: *root}
@@ -85,6 +85,9 @@ func workerCICommand(args []string) error {
 		}
 		return err
 	case "reconcile":
+		if *next != "" {
+			return s.ReconcileWorkerNext(ctx, *id, *next)
+		}
 		return s.ReconcileWorker(ctx, *id)
 	case "transition":
 		if *migrateLabels {
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index 7efb2d6..e966fa1 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -332,3 +332,122 @@ to be absent. Additional cases cover a changed binary pin, public store,
 malformed framing and output bounds across io.Copy paths. These fixtures have
 not run; no subprocess from this candidate implementation was executed. Durable
 worker/grant integration remains outstanding.
+
+## Exact source admission in the existing review claim
+
+ReviewAttemptRequest can now carry a bounded SourceRequest. The existing packet
+must explicitly target `review-request:<sha256 digest>` and list both exact
+head/base baselines. The runtime-owned prompt and encoded request bounds are
+checked before claiming. Canonical source bytes are written into the existing
+work journal and independently read back as private immutable records before
+an exclusive claim binds their digest. A crash may leave unreferenced source
+bytes, but cannot leave a successful new claim without retained source bytes.
+No second database or execution ledger was added.
+
+An EXISTING claim revalidates its retained request; it cannot drop the source
+binding, substitute another catalog, or silently repair deleted/changed source.
+ReadReviewRequest is historical evidence access, not current execution authority.
+Source-bound findings use the request-specific coverage/citation validator at
+both write and read boundaries, so the generic findings API cannot convert a
+partial-view claim into whole-change PASS. Older claims retain their original
+serialization and behavior and do not acquire a source binding retroactively.
+
+Prepared fixtures cover explicit admission, retained-byte readback, replay,
+source replacement/deletion, unsafe source permissions and the findings bypass.
+They remain unexecuted. Source access before collection still needs its trusted
+runtime admission; a catalog's digest is not an authorization to fetch bytes.
+Durable inference grant/profile/resource/recovery integration remains outstanding.
+
+## F20 host-key diagnostic prerequisite
+
+Worker guest SSH observations now retain at most 4096 bytes of stderr in memory
+and classify an exit255 with both OpenSSH's changed-host-identity warning and
+verification refusal as `ci.worker_host_key_changed`. Only the fixed code leaves
+the boundary; peer banners, paths and suggested commands never become operator
+instructions. Excess stderr is drained without growing retained diagnostics.
+Other SSH failures retain the generic refusal. Wrapping worker stages preserve
+the typed failure instead of replacing it with a generic service/identity code.
+The lifecycle projection directs independent identity verification and supported
+pin admission, preserving owner custody and strict SSH checks. Authentication
+holds outrank joined host-identity failures regardless of ordering.
+
+Prepared fixtures distinguish changed keys from unknown keys, connection errors,
+remote-command exits and incomplete banners, and cover bounds and diagnostic
+precedence. They remain unexecuted. This is the F20 diagnostic prerequisite,
+not the entire accepted recovery feature: `ci worker reconcile --next`, incoming
+pin validation/custody and interrupted recovery are not implemented here. Tunnel
+startup has separate diagnostics not yet covered by this classifier. No host
+key, owner record, worker activation or live reconciliation was changed.
+
+## Reconciliation ownership ordering prerequisite
+
+Source inspection found that Reconcile invoked Fence before checking whether
+its backend owned the durable claim. Reconciliation now proves exact prior
+ownership, acquires the existing storage reservation, rechecks ownership after
+the wait, and durably records RECONCILING before any fence. Foreign, unreadable,
+missing or lost claims, reservation failure and unwritable intent therefore
+refuse before transport/guest effects. Claim retirement still requires the
+existing independent quiescence proof and remains inside the reservation.
+
+Prepared fixtures cover both initial and post-reservation ownership failures,
+intent failure, reservation release and the successful effect ordering. They
+remain unexecuted. This does not fix C1: Fence remains destructive for a proven
+owner, and Serve still has its original startup/failure fencing behavior. The
+safe custody/drain redesign and F20 incoming-pin reconciliation remain open.
+No live reconciliation or owner mutation was performed.
+
+## F20 incoming trust for parked reconciliation
+
+`ci worker reconcile --plan OLD --next NEW` now loads two already-installed
+policies and permits only a distinct policy ID plus a replacement known-hosts
+file at a separate path with a different digest. Credentials, storage, labels,
+repositories, executable/configuration pins, resource limits and ports must be
+identical. Old policy/owner identity remains in force; only SSH host-key lookup
+uses the explicitly admitted incoming file with strict verification. Neither
+policy nor trust is generated, overwritten or activated by reconciliation.
+
+Under the old owner's reservation, preflight re-reads both installed policies,
+requires provider pause, verifies pinned guest inputs, proves stopped guest and
+set-wide provider quiescence, then re-reads pause before intent/fencing. An active
+or unresolved guest/provider refuses before fence or owner release. Existing
+reconciliation independently checks quiescence again after fencing and only then
+retires the old claim. Observations retain both policy digests. A separate Serve
+would require its own admission; this operation never starts or enables work.
+
+This recovery path requires an already parked venue. It does not implement C1
+live draining, choose/approve replacement keys, or infer authority from observed
+SSH output. Missing ownership after an interrupted terminal write still refuses;
+there is no automatic replay or synthesized completion. Full interrupted-effect
+reconciliation and live end-to-end qualification remain outstanding. Prepared
+fixtures cover bounded policy deltas, unchanged owner/strict SSH args, read-only
+pause checks, preflight ordering/refusal and retained policy identities. They
+remain unexecuted; no live reconciliation, key installation or owner write ran.
+
+F20 now also has a prepared host-sequence fixture using the production preflight,
+pinned SSH subprocess, owner persistence, fencing, provider inventory and
+reconciliation logic. Only physical reservation and external guest/provider
+boundaries are fixtures. The fake SSH peer requires the exact incoming known-hosts
+path and strict verification. Cases include parked success, active guest,
+active provider execution, unpaused agent, 401, wrong incoming trust and changed
+installed policy. Every refusal requires byte-identical retained ownership,
+no provider mutation and no guest stop/start; active guest evidence must survive.
+The parked case requires no provider write or guest stop/start, retirement only after proof,
+and no activation of the incoming policy. This remains PREPARED/UNEXECUTED and
+is not evidence that the recovery path has passed qualification.
+
+Source review removed redundant live effects from parked incoming-key recovery.
+Its dedicated reconciliation fence now requires held reservation, exact old
+ownership, no in-process live transport, and fresh complete preflight before
+retiring only the old policy's orphaned transport handles. It does not PATCH
+provider pause or issue guest stop/start commands. A final preflight after
+transport retirement rechecks installed policy, pause and guest/provider
+quiescence before owner release. Completion failure retains the old claim and
+records BLOCKED; there is no fallback to the destructive general Fence.
+
+The host fixture now requires zero provider writes and no guest stop/start even
+on successful parked recovery, and includes pause changing during final readback.
+A sequence fixture requires completion failure to retain ownership without the
+fallback fence. All remain unexecuted. General reconciliation without --next and
+Serve still use the original destructive fencing; C1 remains unresolved. Durable
+recovery from a crash after owner removal but before terminal recording remains
+an explicit outstanding gap.
diff --git a/internal/delivery/lifecycle_diagnostic.go b/internal/delivery/lifecycle_diagnostic.go
index e8f790a..649a426 100644
--- a/internal/delivery/lifecycle_diagnostic.go
+++ b/internal/delivery/lifecycle_diagnostic.go
@@ -23,7 +23,9 @@ func DiagnoseLifecycle(code string) LifecycleDiagnostic {
 		switch d.Class {
 		case "unknown":
 			rank = 0
-		case "provider_auth", "provider_scope", "admission_mismatch":
+		case "provider_auth", "provider_scope":
+			rank = 5
+		case "admission_mismatch", "host_identity_changed":
 			rank = 4
 		case "publication_unknown", "receipt_invalid":
 			rank = 3
@@ -52,7 +54,9 @@ func diagnoseLifecycleCode(code string) LifecycleDiagnostic {
 		d = LifecycleDiagnostic{"stale_source", "source", "runtime", "Read the current head and comparison target; qualify the admitted current tuple."}
 	case "ci.storage_identity_unavailable", "ci.server_unavailable", "ci.worker_transport_unavailable":
 		d = LifecycleDiagnostic{"executor_unavailable", "execution", "runtime", "Inspect bounded observation evidence and retained custody before recovery."}
-	case "ci.server_lifecycle_authority_mismatch", "ci.delivery_policy_mismatch", "ci.server_credential_policy_mismatch":
+	case "ci.worker_host_key_changed":
+		d = LifecycleDiagnostic{"host_identity_changed", "execution", "operator", "Independently verify the guest identity and admit replacement host-key pins through supported recovery; preserve the owner record and do not retry with weakened SSH checks."}
+	case "ci.server_lifecycle_authority_mismatch", "ci.delivery_policy_mismatch", "ci.server_credential_policy_mismatch", "ci.worker_reconciliation_target_invalid", "ci.worker_reconciliation_policy_changed":
 		d = LifecycleDiagnostic{"admission_mismatch", "admission", "operator", "Compare installed admission digests; qualify any replacement through the supported path."}
 	case "ci.receipt_invalid", "ci.server_evidence_changed_after_signing", "ci.server_range_evidence_incomplete":
 		d = LifecycleDiagnostic{"receipt_invalid", "receipt", "runtime", "Retain the failed evidence and obtain a fresh qualification; never manufacture success."}
diff --git a/internal/delivery/provider_diagnostic_test.go b/internal/delivery/provider_diagnostic_test.go
index 075276f..0aab68a 100644
--- a/internal/delivery/provider_diagnostic_test.go
+++ b/internal/delivery/provider_diagnostic_test.go
@@ -55,3 +55,23 @@ func TestJoinedLifecycleFailuresPreserveAuthenticationPause(t *testing.T) {
 		t.Fatalf("classified arbitrary provider body: %+v", d)
 	}
 }
+
+func TestChangedWorkerHostKeyRequiresIdentityAdmission(t *testing.T) {
+	for _, code := range []string{"ci.worker_host_key_changed", "ci.worker_running_identity_mismatch\nci.worker_host_key_changed", "ci.worker_host_key_changed\nci.worker_transport_unavailable"} {
+		d := DiagnoseLifecycle(code)
+		if d.Class != "host_identity_changed" || d.NextActor != "operator" || d.Stage != "execution" {
+			t.Fatal("host identity failure became generic retry", d)
+		}
+	}
+	if d := DiagnoseLifecycle("peer banner says ci.worker_host_key_changed"); d.Class != "unknown" {
+		t.Fatal("untrusted text interpreted as diagnostic", d)
+	}
+}
+
+func TestAuthenticationHoldDominatesJoinedHostIdentityFailure(t *testing.T) {
+	for _, code := range []string{"ci.worker_host_key_changed\nci.worker_provider_http_401", "ci.worker_provider_http_401\nci.worker_host_key_changed"} {
+		if d := DiagnoseLifecycle(code); d.Class != "provider_auth" || d.NextActor != "operator" {
+			t.Fatal("authentication hold was obscured", d)
+		}
+	}
+}
diff --git a/internal/localci/worker_admission.go b/internal/localci/worker_admission.go
index 230f272..9ed3a1a 100644
--- a/internal/localci/worker_admission.go
+++ b/internal/localci/worker_admission.go
@@ -15,6 +15,8 @@ import (
 type WorkerAdmissionBackend interface {
 	Fence(context.Context) error
 	Reserve(context.Context) (func(), error)
+	// PriorOwnership returns true only for this backend's exact durable claim.
+	// Foreign or unreadable ownership must return an error, never true/nil.
 	PriorOwnership(context.Context) (bool, error)
 	Claim(context.Context) error
 	Prepare(context.Context) error
@@ -26,11 +28,19 @@ type WorkerAdmissionBackend interface {
 	Record(context.Context, WorkerAdmissionState) error
 }
 
+// WorkerReconciliationTarget records the two installed policy identities; it
+// is evidence of the requested recovery, not authority to activate either.
+type WorkerReconciliationTarget struct {
+	PreviousPolicyDigest string `json:"previous_policy_digest"`
+	IncomingPolicyDigest string `json:"incoming_policy_digest"`
+}
+
 type WorkerAdmissionState struct {
-	StorageObservation *StorageObservationDiagnostic `json:"storage_observation,omitempty"`
-	State              string                        `json:"state"`
-	Reason             string                        `json:"reason,omitempty"`
-	At                 time.Time                     `json:"at"`
+	ReconciliationTarget *WorkerReconciliationTarget   `json:"reconciliation_target,omitempty"`
+	StorageObservation   *StorageObservationDiagnostic `json:"storage_observation,omitempty"`
+	State                string                        `json:"state"`
+	Reason               string                        `json:"reason,omitempty"`
+	At                   time.Time                     `json:"at"`
 }
 
 // WorkerAdmission is an admission gate, not a job scheduler. A durable claim
@@ -170,10 +180,6 @@ func (a WorkerAdmission) Reconcile(ctx context.Context) error {
 		return errors.New("ci.worker_admission_options_invalid")
 	}
 	b := a.Backend
-	if err := b.Fence(ctx); err != nil {
-		_ = a.record(ctx, "BLOCKED", err)
-		return err
-	}
 	prior, err := b.PriorOwnership(ctx)
 	if err != nil {
 		return err
@@ -188,10 +194,43 @@ func (a WorkerAdmission) Reconcile(ctx context.Context) error {
 		return err
 	}
 	defer release()
+	// PriorOwnership must prove this backend's exact durable claim. A foreign
+	// or unreadable claim is an error, not permission to fence shared work.
+	// Check again after waiting for the reservation, before any live effect.
+	prior, err = b.PriorOwnership(ctx)
+	if err != nil {
+		return err
+	}
+	if !prior {
+		return errors.New("ci.worker_no_prior_ownership")
+	}
+	if preflight, ok := b.(interface{ ReconcilePreflight(context.Context) error }); ok {
+		if err := preflight.ReconcilePreflight(ctx); err != nil {
+			_ = a.record(ctx, "BLOCKED", err)
+			return err
+		}
+	}
+	if err := a.record(ctx, "RECONCILING", nil); err != nil {
+		return err
+	}
+	fence := b.Fence
+	if recovery, ok := b.(interface{ ReconcileFence(context.Context) error }); ok {
+		fence = recovery.ReconcileFence
+	}
+	if err := fence(ctx); err != nil {
+		_ = a.record(ctx, "BLOCKED", err)
+		return err
+	}
 	if err = b.Quiescent(ctx); err != nil {
 		_ = a.record(ctx, "BLOCKED", err)
 		return fmt.Errorf("ci.worker_reconciliation_refused: %w", err)
 	}
+	if completion, ok := b.(interface{ ReconcileCompletionPreflight(context.Context) error }); ok {
+		if err := completion.ReconcileCompletionPreflight(ctx); err != nil {
+			_ = a.record(ctx, "BLOCKED", err)
+			return err
+		}
+	}
 	if err = b.ReleaseOwnership(ctx); err != nil {
 		return err
 	}
diff --git a/internal/localci/worker_admission_host.go b/internal/localci/worker_admission_host.go
index 88ac89c..0aef9d0 100644
--- a/internal/localci/worker_admission_host.go
+++ b/internal/localci/worker_admission_host.go
@@ -243,6 +243,8 @@ type hostWorker struct {
 	previous         *WorkerPolicy
 	transitionInputs *WorkerPolicy
 	migrateLabels    bool
+	// Used only by explicit reconciliation, never a Serve or transition.
+	reconcileTrust *WorkerPolicy
 }
 
 func (s Store) workerBackend(id string) (*hostWorker, error) {
@@ -451,7 +453,7 @@ func (b *hostWorker) Prepare(ctx context.Context) error {
 		return err
 	}
 	if _, err = b.ssh(ctx, script); err != nil {
-		return errors.New("ci.worker_firewall_repair_failed")
+		return errors.Join(errors.New("ci.worker_firewall_repair_failed"), err)
 	}
 	// A disconnected agent can exit successfully, so Restart=on-failure is
 	// insufficient. Start it once under this admission claim after checking
@@ -460,7 +462,7 @@ func (b *hostWorker) Prepare(ctx context.Context) error {
 		return err
 	}
 	if _, err = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl start zeo-woodpecker-agent.service"); err != nil {
-		return errors.New("ci.worker_service_start_failed")
+		return errors.Join(errors.New("ci.worker_service_start_failed"), err)
 	}
 	return nil
 }
@@ -506,6 +508,9 @@ func (b *hostWorker) ReleaseOwnership(context.Context) error {
 	return d.Sync()
 }
 func (b *hostWorker) Record(_ context.Context, state WorkerAdmissionState) error {
+	if b.reconcileTrust != nil {
+		state.ReconciliationTarget = &WorkerReconciliationTarget{PreviousPolicyDigest: Digest(b.p), IncomingPolicyDigest: Digest(*b.reconcileTrust)}
+	}
 	dir := b.s.dir("workers", b.p.ID, "observations")
 	if err := write(filepath.Join(dir, fmt.Sprintf("%d-%s.json", state.At.UnixNano(), state.State)), state); err != nil {
 		return err
@@ -570,7 +575,7 @@ func (b *hostWorker) sshVenueArgs(config, host, portFile string) ([]string, erro
 	if err != nil {
 		return nil, err
 	}
-	return []string{"-F", config, "-p", port, "-o", "Hostname=127.0.0.1", "-o", "BatchMode=yes", "-o", "StrictHostKeyChecking=yes", "-o", "NoHostAuthenticationForLocalhost=no", "-o", "HostKeyAlias=" + host, "-o", "UserKnownHostsFile=" + b.p.KnownHosts.Path, "-o", "ProxyCommand=none", "-o", "ProxyJump=none", "-o", "PermitLocalCommand=no", "-o", "ForwardAgent=no", "-o", "IdentityAgent=none", "-o", "ConnectTimeout=5", "-o", "ServerAliveInterval=3", "-o", "ServerAliveCountMax=2"}, nil
+	return []string{"-F", config, "-p", port, "-o", "Hostname=127.0.0.1", "-o", "BatchMode=yes", "-o", "StrictHostKeyChecking=yes", "-o", "NoHostAuthenticationForLocalhost=no", "-o", "HostKeyAlias=" + host, "-o", "UserKnownHostsFile=" + b.sshKnownHosts().Path, "-o", "ProxyCommand=none", "-o", "ProxyJump=none", "-o", "PermitLocalCommand=no", "-o", "ForwardAgent=no", "-o", "IdentityAgent=none", "-o", "ConnectTimeout=5", "-o", "ServerAliveInterval=3", "-o", "ServerAliveCountMax=2"}, nil
 }
 func (b *hostWorker) ssh(ctx context.Context, script string) (string, error) {
 	if err := b.checkHostFiles(); err != nil {
@@ -586,12 +591,14 @@ func (b *hostWorker) ssh(ctx context.Context, script string) (string, error) {
 	cmd := exec.CommandContext(c, b.p.SSH.Path, args...)
 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
 	var out workerBuffer
+	var diagnostic workerSSHDiagnostic
 	cmd.Stdout = &out
+	cmd.Stderr = &diagnostic
 	if err := cmd.Run(); err != nil {
 		if ctx.Err() != nil {
 			return "", ctx.Err()
 		}
-		return "", errors.New("ci.worker_guest_observation_failed")
+		return "", workerSSHObservationError(err, &diagnostic)
 	}
 	return strings.TrimSpace(out.String()), nil
 }
@@ -665,7 +672,7 @@ func (b *hostWorker) checkVenue(ctx context.Context, registration bool, storageC
 	// different executable actually owns the service.
 	live, err := b.ssh(ctx, "test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl is-active --quiet zeo-woodpecker-agent.service; worker_pid=$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value); test \"$worker_pid\" -gt 1; sha256sum \"/proc/$worker_pid/exe\"")
 	if err != nil || !strings.HasPrefix(live, b.p.AgentSHA256+" ") {
-		return errors.New("ci.worker_running_identity_mismatch")
+		return errors.Join(errors.New("ci.worker_running_identity_mismatch"), err)
 	}
 	script := "sha256sum " + workerQuote(root+"/bin/woodpecker-agent") + " " + workerQuote(root+"/agent.env") + " /etc/systemd/system/zeo-woodpecker-agent.service\n" +
 		"sudo systemctl show zeo-woodpecker-agent.service -p MemoryMax -p CPUQuotaPerSecUSec -p TasksMax\n" +
@@ -723,6 +730,14 @@ func (b *hostWorker) checkVenue(ctx context.Context, registration bool, storageC
 }
 
 func (b *hostWorker) checkHostFiles() error {
+	if b.reconcileTrust != nil {
+		if !workerHostKeyRecoveryBounded(b.p, *b.reconcileTrust) {
+			return errors.New("ci.worker_reconciliation_target_invalid")
+		}
+		if err := checkWorkerFile(b.reconcileTrust.KnownHosts); err != nil {
+			return err
+		}
+	}
 	if err := seatprofile.ValidateExecutable(b.p.SSH); err != nil {
 		return err
 	}
@@ -801,7 +816,7 @@ func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Conte
 	}
 	out, err := b.ssh(ctx, fmt.Sprintf("ss -H -lnt 'sport = :%d'", b.p.WorkerPort))
 	if err != nil || !strings.Contains(out, fmt.Sprintf("127.0.0.1:%d", b.p.WorkerPort)) {
-		return errors.New("ci.worker_tunnel_unavailable")
+		return errors.Join(errors.New("ci.worker_tunnel_unavailable"), err)
 	}
 	return nil
 }
diff --git a/internal/localci/worker_admission_test.go b/internal/localci/worker_admission_test.go
index b3c9cb3..2fb3bed 100644
--- a/internal/localci/worker_admission_test.go
+++ b/internal/localci/worker_admission_test.go
@@ -148,3 +148,68 @@ func TestWorkerAdmissionLostProofClosesBeforeUnlock(t *testing.T) {
 		t.Fatal(joined)
 	}
 }
+
+type reconciliationOwnershipProbe struct {
+	admissionProbe
+	loseOnReserve    bool
+	foreignOnReserve bool
+}
+
+func (p *reconciliationOwnershipProbe) Reserve(ctx context.Context) (func(), error) {
+	release, err := p.admissionProbe.Reserve(ctx)
+	if p.loseOnReserve {
+		p.prior = false
+	}
+	if p.foreignOnReserve {
+		p.fail = "prior"
+	}
+	return release, err
+}
+
+func TestWorkerReconciliationProvesOwnershipBeforeLiveEffects(t *testing.T) {
+	for _, tc := range []struct {
+		name          string
+		prior         bool
+		fail          string
+		lost, foreign bool
+	}{
+		{"absent", false, "", false, false},
+		{"foreign-or-unreadable", true, "prior", false, false},
+		{"reserved-elsewhere", true, "reserve", false, false},
+		{"lost-while-waiting", true, "", true, false},
+		{"foreign-while-waiting", true, "", false, true},
+		{"intent-unwritable", true, "record", false, false},
+	} {
+		t.Run(tc.name, func(t *testing.T) {
+			p := &reconciliationOwnershipProbe{admissionProbe: admissionProbe{prior: tc.prior, claimed: true, fail: tc.fail}, loseOnReserve: tc.lost, foreignOnReserve: tc.foreign}
+			if err := (WorkerAdmission{Backend: p}).Reconcile(context.Background()); err == nil {
+				t.Fatal("reconciliation crossed missing ownership/intent proof")
+			}
+			for _, call := range p.calls {
+				switch call {
+				case "fence", "quiescent", "release-owner", "prepare", "transport", "enable":
+					t.Fatal("live effect before ownership proof", p.calls)
+				}
+			}
+			if !p.claimed {
+				t.Fatal("claim erased")
+			}
+			if tc.lost || tc.foreign || tc.fail == "record" {
+				if p.calls[len(p.calls)-1] != "unlock" {
+					t.Fatal("reservation leaked", p.calls)
+				}
+			}
+		})
+	}
+}
+
+func TestWorkerReconciliationRecordsIntentBeforeFencingAndRetiresOnlyAfterProof(t *testing.T) {
+	p := &admissionProbe{prior: true, claimed: true}
+	if err := (WorkerAdmission{Backend: p}).Reconcile(context.Background()); err != nil {
+		t.Fatal(err)
+	}
+	want := []string{"prior", "reserve", "prior", "record", "fence", "quiescent", "release-owner", "record", "unlock"}
+	if !reflect.DeepEqual(p.calls, want) || len(p.states) != 2 || p.states[0].State != "RECONCILING" || p.states[1].State != "RECONCILED" || p.claimed {
+		t.Fatal(p.calls, p.states, p.claimed)
+	}
+}
diff --git a/internal/localci/worker_migration_host_test.go b/internal/localci/worker_migration_host_test.go
index f840e9d..b7906ba 100644
--- a/internal/localci/worker_migration_host_test.go
+++ b/internal/localci/worker_migration_host_test.go
@@ -193,6 +193,17 @@ func TestWorkerMigrationSSHHelper(t *testing.T) {
 	if guest == "" {
 		return
 	}
+	if expected, err := os.ReadFile(filepath.Join(guest, "expected-known-hosts")); err == nil {
+		matched, strict := false, false
+		for _, arg := range os.Args {
+			matched = matched || arg == "UserKnownHostsFile="+strings.TrimSpace(string(expected))
+			strict = strict || arg == "StrictHostKeyChecking=yes"
+		}
+		if !matched || !strict {
+			fmt.Fprintln(os.Stderr, "@ WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED! @\nHost key verification failed.")
+			os.Exit(255)
+		}
+	}
 	script := strings.TrimPrefix(os.Args[len(os.Args)-1], "sh -eu -c ")
 	script = strings.ReplaceAll(strings.TrimSuffix(strings.TrimPrefix(script, "'"), "'"), "'\"'\"'", "'")
 	active := filepath.Join(guest, "active")
diff --git a/internal/localci/worker_reconcile_next.go b/internal/localci/worker_reconcile_next.go
new file mode 100644
index 0000000..fee0ecc
--- /dev/null
+++ b/internal/localci/worker_reconcile_next.go
@@ -0,0 +1,135 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"fmt"
+	"net/http"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// ReconcileWorkerNext retires an old claim using independently installed new
+// host-key pins. It never installs trust, rewrites the old policy/owner into the
+// new identity, starts the guest or enables scheduling. The venue must already
+// be paused and quiescent; live draining remains a separate custody operation.
+func (s Store) ReconcileWorkerNext(ctx context.Context, id, nextID string) error {
+	next, err := s.WorkerPolicy(nextID)
+	if err != nil {
+		return err
+	}
+	old, err := s.WorkerPolicy(id)
+	if err != nil {
+		return err
+	}
+	if !workerHostKeyRecoveryBounded(old, next) {
+		return errors.New("ci.worker_reconciliation_target_invalid")
+	}
+	b, err := s.workerBackend(id)
+	if err != nil {
+		return err
+	}
+	defer func() { b.token = "" }()
+	b.reconcileTrust = &next
+	return (WorkerAdmission{Backend: b, Interval: time.Second}).Reconcile(ctx)
+}
+
+func workerHostKeyRecoveryBounded(old, next WorkerPolicy) bool {
+	if old.validate() != nil || next.validate() != nil || old.ID == next.ID || old.KnownHosts.Path == next.KnownHosts.Path || old.KnownHosts.SHA256 == next.KnownHosts.SHA256 {
+		return false
+	}
+	normalized := next
+	normalized.ID = old.ID
+	normalized.KnownHosts = old.KnownHosts
+	return Digest(normalized) == Digest(old)
+}
+
+func (b *hostWorker) sshKnownHosts() seatprofile.FileReference {
+	if b.reconcileTrust != nil {
+		return b.reconcileTrust.KnownHosts
+	}
+	return b.p.KnownHosts
+}
+
+// ReconcilePreflight is called under the reservation after exact ownership is
+// rechecked and before the reconciliation intent/fence. Every live operation
+// here is a read. An active guest or unresolved provider execution refuses the
+// operation without stopping it or releasing its owner claim.
+func (b *hostWorker) ReconcilePreflight(ctx context.Context) error {
+	if b.reconcileTrust == nil {
+		return nil
+	}
+	if !workerHostKeyRecoveryBounded(b.p, *b.reconcileTrust) {
+		return errors.New("ci.worker_reconciliation_target_invalid")
+	}
+	old, err := b.s.WorkerPolicy(b.p.ID)
+	if err != nil || Digest(old) != Digest(b.p) {
+		return errors.New("ci.worker_reconciliation_policy_changed")
+	}
+	next, err := b.s.WorkerPolicy(b.reconcileTrust.ID)
+	if err != nil || Digest(next) != Digest(*b.reconcileTrust) {
+		return errors.New("ci.worker_reconciliation_policy_changed")
+	}
+	if err := b.requirePausedForReconciliation(ctx); err != nil {
+		return err
+	}
+	if err := b.verifyWorkerInputs(ctx); err != nil {
+		return err
+	}
+	if err := b.Quiescent(ctx); err != nil {
+		return err
+	}
+	return b.requirePausedForReconciliation(ctx)
+}
+
+func (b *hostWorker) requirePausedForReconciliation(ctx context.Context) error {
+	var agent struct {
+		ID     int64 `json:"id"`
+		Paused bool  `json:"no_schedule"`
+	}
+	if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &agent); err != nil {
+		return err
+	}
+	if agent.ID != b.p.AgentID || !agent.Paused {
+		return errors.New("ci.worker_reconciliation_pause_required")
+	}
+	return nil
+}
+
+// ReconcileFence avoids repeating a pause mutation or stopping a guest that
+// parked recovery has already proved inactive. Only this exact old policy's
+// orphaned transport handles are retired, after fresh observation. Ordinary
+// reconciliation retains its existing Fence behavior; this is not C1 draining.
+func (b *hostWorker) ReconcileFence(ctx context.Context) error {
+	if b.reconcileTrust == nil {
+		return b.Fence(ctx)
+	}
+	b.mu.Lock()
+	reserved := b.reserved
+	live := b.listener != nil || len(b.connections) != 0 || b.tunnel != nil || b.controlTunnel != nil
+	b.mu.Unlock()
+	if !reserved {
+		return errors.New("ci.worker_reservation_not_held")
+	}
+	if live {
+		return errors.New("ci.worker_reconciliation_live_transport")
+	}
+	certain, err := b.OwnershipCertain(ctx)
+	if err != nil {
+		return err
+	}
+	if !certain {
+		return errors.New("ci.worker_foreign_ownership")
+	}
+	if err := b.ReconcilePreflight(ctx); err != nil {
+		return err
+	}
+	return b.stopTunnels(ctx)
+}
+
+// A changed pause/policy or new execution after transport retirement must keep
+// ownership held. Readback cannot authorize another write or fabricate closure.
+func (b *hostWorker) ReconcileCompletionPreflight(ctx context.Context) error {
+	return b.ReconcilePreflight(ctx)
+}
diff --git a/internal/localci/worker_reconcile_next_host_test.go b/internal/localci/worker_reconcile_next_host_test.go
new file mode 100644
index 0000000..a6b216a
--- /dev/null
+++ b/internal/localci/worker_reconcile_next_host_test.go
@@ -0,0 +1,136 @@
+package localci
+
+import (
+	"context"
+	"io"
+	"net/http"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+)
+
+// Only provider transport and physical storage reservation are fixtures. The
+// production host preflight, pinned SSH subprocess, owner persistence, fence,
+// inventory and reconciliation run in their actual order against private data.
+type reconcileFixtureTransport struct {
+	delegate   http.RoundTripper
+	mode       string
+	writes     int
+	pauseReads int
+}
+
+func (r *reconcileFixtureTransport) RoundTrip(req *http.Request) (*http.Response, error) {
+	if req.Method != http.MethodGet {
+		r.writes++
+	}
+	status, body := 0, ""
+	if req.Method == http.MethodGet && req.URL.Path == "/api/agents/1" {
+		r.pauseReads++
+		if r.mode == "pause-changed" && r.pauseReads >= 5 {
+			status, body = 200, `{"id":1,"no_schedule":false}`
+		}
+	}
+	if r.mode == "provider-active" && strings.Contains(req.URL.Path, "/pipelines") {
+		status, body = 200, `[{"status":"running"}]`
+	}
+	if r.mode == "auth" {
+		status, body = 401, `{}`
+	}
+	if status != 0 {
+		return &http.Response{StatusCode: status, Header: make(http.Header), Request: req, Body: io.NopCloser(strings.NewReader(body))}, nil
+	}
+	return r.delegate.RoundTrip(req)
+}
+
+func TestIncomingKeyRecoveryHostRefusesUnresolvedWorkBeforeStop(t *testing.T) {
+	for _, mode := range []string{"parked", "guest-active", "provider-active", "unpaused", "auth", "wrong-key", "changed-policy", "pause-changed"} {
+		t.Run(mode, func(t *testing.T) {
+			b := newMigrationHostFixture(t)
+			b.next, b.previous, b.migrateLabels = nil, nil, false
+			b.mu.Lock()
+			b.paused = mode != "unpaused"
+			b.mu.Unlock()
+			next := b.p
+			next.ID += "-new-key"
+			next.KnownHosts.Path = filepath.Join(b.guest, "new-known-hosts")
+			keyBytes := []byte("independently-installed-fixture-host-key\n")
+			next.KnownHosts.SHA256 = BytesDigest(keyBytes)
+			if err := os.WriteFile(next.KnownHosts.Path, keyBytes, 0600); err != nil {
+				t.Fatal(err)
+			}
+			if err := b.s.InstallWorker(b.p); err != nil {
+				t.Fatal(err)
+			}
+			if err := b.s.InstallWorker(next); err != nil {
+				t.Fatal(err)
+			}
+			b.reconcileTrust = &next
+			expectedPath := next.KnownHosts.Path
+			if mode == "wrong-key" {
+				expectedPath += ".different-peer"
+			}
+			if err := os.WriteFile(filepath.Join(b.guest, "expected-known-hosts"), []byte(expectedPath), 0600); err != nil {
+				t.Fatal(err)
+			}
+			if mode == "guest-active" {
+				if err := os.WriteFile(filepath.Join(b.guest, "active"), []byte("retained execution"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if mode == "changed-policy" {
+				changed := next
+				changed.AgentID++
+				// Deliberate authority-file substitution, not a supported amendment.
+				data := mustWorkerJSON(changed)
+				if err := os.WriteFile(b.s.dir("workers", next.ID, "policy.json"), data, 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			transport := &reconcileFixtureTransport{delegate: b.client.Transport, mode: mode}
+			b.client.Transport = transport
+			ownerBefore, err := os.ReadFile(b.ownerPath())
+			if err != nil {
+				t.Fatal(err)
+			}
+			err = (WorkerAdmission{Backend: b}).Reconcile(context.Background())
+			calls, _ := os.ReadFile(filepath.Join(b.guest, "calls"))
+			if mode != "parked" {
+				if err == nil {
+					t.Fatal("unresolved recovery accepted")
+				}
+				ownerAfter, readErr := os.ReadFile(b.ownerPath())
+				if readErr != nil || string(ownerAfter) != string(ownerBefore) {
+					t.Fatal("owner changed on refusal", readErr)
+				}
+				if transport.writes != 0 || strings.Contains(string(calls), "systemctl stop") || strings.Contains(string(calls), "systemctl start") {
+					t.Fatal("preflight refusal mutated live boundary", transport.writes, string(calls))
+				}
+				if mode == "guest-active" {
+					if data, err := os.ReadFile(filepath.Join(b.guest, "active")); err != nil || string(data) != "retained execution" {
+						t.Fatal("guest execution destroyed", err)
+					}
+				}
+				if mode == "wrong-key" && err.Error() != "ci.worker_host_key_changed" {
+					t.Fatal("host-key diagnosis lost", err)
+				}
+			} else {
+				if err != nil {
+					t.Fatal(err)
+				}
+				if _, err := os.Stat(b.ownerPath()); !os.IsNotExist(err) {
+					t.Fatal("old claim not retired", err)
+				}
+				if transport.writes != 0 || strings.Contains(string(calls), "systemctl stop") || strings.Contains(string(calls), "systemctl start") {
+					t.Fatal("unexpected parked recovery effects", transport.writes, string(calls))
+				}
+				if b.p.ID == next.ID {
+					t.Fatal("incoming policy activated")
+				}
+			}
+			if b.reserved {
+				t.Fatal("reservation leaked")
+			}
+		})
+	}
+}
diff --git a/internal/localci/worker_reconcile_next_test.go b/internal/localci/worker_reconcile_next_test.go
new file mode 100644
index 0000000..35e2205
--- /dev/null
+++ b/internal/localci/worker_reconcile_next_test.go
@@ -0,0 +1,180 @@
+package localci
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"net/http"
+	"net/http/httptest"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+)
+
+func hostKeyRecoveryFixture() (WorkerPolicy, WorkerPolicy) {
+	old := testWorkerPolicy()
+	next := old
+	next.ID = "fixture-new-key"
+	next.KnownHosts.Path += ".next"
+	next.KnownHosts.SHA256 = strings.Repeat("b", 64)
+	return old, next
+}
+
+func TestWorkerHostKeyRecoveryAllowsOnlySeparateInstalledTrust(t *testing.T) {
+	old, next := hostKeyRecoveryFixture()
+	if !workerHostKeyRecoveryBounded(old, next) {
+		t.Fatal("bounded recovery refused")
+	}
+	for _, mutate := range []func(*WorkerPolicy){
+		func(p *WorkerPolicy) { p.ID = old.ID },
+		func(p *WorkerPolicy) { p.KnownHosts.Path = old.KnownHosts.Path },
+		func(p *WorkerPolicy) { p.KnownHosts.SHA256 = old.KnownHosts.SHA256 },
+		func(p *WorkerPolicy) { p.URL = "https://other.example" },
+		func(p *WorkerPolicy) { p.AgentID++ },
+		func(p *WorkerPolicy) { p.TokenFile += ".other" },
+		func(p *WorkerPolicy) { p.SSHConfig.Path += ".other" },
+		func(p *WorkerPolicy) { p.ControlSSHConfig.SHA256 = strings.Repeat("c", 64) },
+		func(p *WorkerPolicy) { p.SSHHost = "other" },
+		func(p *WorkerPolicy) { p.Storage.ColimaHome += "-other" },
+		func(p *WorkerPolicy) { p.EnvironmentSHA256 = strings.Repeat("c", 64) },
+		func(p *WorkerPolicy) { p.MemoryBytes += 1 },
+		func(p *WorkerPolicy) { p.ProxyPort++ },
+		func(p *WorkerPolicy) { p.SocketDirectory += "-other" },
+	} {
+		changed := next
+		mutate(&changed)
+		if workerHostKeyRecoveryBounded(old, changed) {
+			t.Fatal("unbounded change admitted", changed)
+		}
+	}
+}
+
+func TestIncomingKeyDoesNotChangeOwnerOrWeakenSSH(t *testing.T) {
+	old, next := hostKeyRecoveryFixture()
+	b := &hostWorker{s: Store{Root: t.TempDir()}, p: old, reconcileTrust: &next}
+	owner := b.owner()
+	port := filepath.Join(t.TempDir(), "port")
+	if err := os.WriteFile(port, []byte("Port 59999\n"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	args, err := b.sshVenueArgs(old.SSHConfig.Path, old.SSHHost, port)
+	if err != nil {
+		t.Fatal(err)
+	}
+	joined := strings.Join(args, "\n")
+	for _, required := range []string{"UserKnownHostsFile=" + next.KnownHosts.Path, "StrictHostKeyChecking=yes", "NoHostAuthenticationForLocalhost=no", "HostKeyAlias=" + old.SSHHost, "ForwardAgent=no", "IdentityAgent=none"} {
+		if !strings.Contains(joined, required) {
+			t.Fatal("missing identity constraint", required, args)
+		}
+	}
+	if b.owner() != owner || b.owner().PolicyDigest != Digest(old) || b.p.ID != old.ID {
+		t.Fatal("reconciliation transferred ownership or activated incoming policy")
+	}
+}
+
+func TestIncomingReconciliationRequiresObservedProviderPause(t *testing.T) {
+	for _, tc := range []struct {
+		name   string
+		status int
+		id     int64
+		paused bool
+		want   bool
+	}{
+		{"paused", 200, 1, true, true}, {"unpaused", 200, 1, false, false}, {"wrong-agent", 200, 2, true, false}, {"authentication", 401, 1, true, false},
+	} {
+		t.Run(tc.name, func(t *testing.T) {
+			calls := 0
+			server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+				calls++
+				if r.Method != http.MethodGet || r.URL.Path != "/api/agents/1" {
+					t.Error("preflight mutated or changed scope", r.Method, r.URL.Path)
+				}
+				w.WriteHeader(tc.status)
+				_ = json.NewEncoder(w).Encode(map[string]any{"id": tc.id, "no_schedule": tc.paused})
+			}))
+			defer server.Close()
+			b := &hostWorker{p: WorkerPolicy{URL: server.URL, AgentID: 1}, client: server.Client(), token: "fixture"}
+			err := b.requirePausedForReconciliation(context.Background())
+			if (err == nil) != tc.want || calls != 1 {
+				t.Fatal(err, calls)
+			}
+		})
+	}
+}
+
+type reconcilePreflightProbe struct {
+	admissionProbe
+	preflightErr error
+}
+
+func (p *reconcilePreflightProbe) ReconcilePreflight(context.Context) error {
+	p.calls = append(p.calls, "preflight")
+	return p.preflightErr
+}
+
+func TestIncomingReconciliationPreflightPrecedesIntentAndFence(t *testing.T) {
+	for _, refused := range []bool{false, true} {
+		p := &reconcilePreflightProbe{admissionProbe: admissionProbe{prior: true, claimed: true}}
+		if refused {
+			p.preflightErr = errors.New("ci.worker_guest_execution_unresolved")
+		}
+		err := (WorkerAdmission{Backend: p}).Reconcile(context.Background())
+		if refused {
+			if err == nil || !p.claimed || !reflect.DeepEqual(p.calls, []string{"prior", "reserve", "prior", "preflight", "record", "unlock"}) {
+				t.Fatal(p.calls, p.claimed, err)
+			}
+		} else if err != nil || !reflect.DeepEqual(p.calls, []string{"prior", "reserve", "prior", "preflight", "record", "fence", "quiescent", "release-owner", "record", "unlock"}) {
+			t.Fatal(p.calls, err)
+		}
+	}
+}
+
+func TestIncomingReconciliationObservationRetainsBothPolicyDigests(t *testing.T) {
+	old, next := hostKeyRecoveryFixture()
+	s := Store{Root: t.TempDir()}
+	b := &hostWorker{s: s, p: old, reconcileTrust: &next}
+	state := WorkerAdmissionState{State: "RECONCILING"}
+	if err := b.Record(context.Background(), state); err != nil {
+		t.Fatal(err)
+	}
+	entries, err := os.ReadDir(s.dir("workers", old.ID, "observations"))
+	if err != nil || len(entries) != 1 {
+		t.Fatal(entries, err)
+	}
+	var retained WorkerAdmissionState
+	if err := read(s.dir("workers", old.ID, "observations", entries[0].Name()), &retained); err != nil {
+		t.Fatal(err)
+	}
+	if retained.ReconciliationTarget == nil || retained.ReconciliationTarget.PreviousPolicyDigest != Digest(old) || retained.ReconciliationTarget.IncomingPolicyDigest != Digest(next) {
+		t.Fatal("recovery identity lost", retained)
+	}
+	if _, err := os.Stat(s.dir("workers", next.ID, "policy.json")); !os.IsNotExist(err) {
+		t.Fatal("observation installed incoming policy", err)
+	}
+}
+
+type reconcileCompletionProbe struct {
+	admissionProbe
+	completionErr error
+}
+
+func (p *reconcileCompletionProbe) ReconcileFence(context.Context) error {
+	return p.call("recovery-fence")
+}
+func (p *reconcileCompletionProbe) ReconcileCompletionPreflight(context.Context) error {
+	p.calls = append(p.calls, "completion-readback")
+	return p.completionErr
+}
+
+func TestRecoveryCompletionFailureRetainsOwnershipWithoutFallbackFence(t *testing.T) {
+	p := &reconcileCompletionProbe{admissionProbe: admissionProbe{prior: true, claimed: true}, completionErr: errors.New("ci.worker_reconciliation_pause_required")}
+	if err := (WorkerAdmission{Backend: p}).Reconcile(context.Background()); err == nil {
+		t.Fatal("changed completion evidence accepted")
+	}
+	want := []string{"prior", "reserve", "prior", "record", "recovery-fence", "quiescent", "completion-readback", "record", "unlock"}
+	if !reflect.DeepEqual(p.calls, want) || !p.claimed {
+		t.Fatal("fallback stop or premature retirement", p.calls, p.claimed)
+	}
+}
diff --git a/internal/localci/worker_ssh_diagnostic.go b/internal/localci/worker_ssh_diagnostic.go
new file mode 100644
index 0000000..ccb9f77
--- /dev/null
+++ b/internal/localci/worker_ssh_diagnostic.go
@@ -0,0 +1,44 @@
+package localci
+
+import (
+	"errors"
+	"strings"
+)
+
+// Only fixed diagnostic codes leave this boundary. SSH stderr can contain
+// local paths, peer-controlled banners and suggested commands; none is an
+// operator instruction or evidence that a replacement key is trustworthy.
+type workerSSHDiagnostic struct{ raw []byte }
+
+func (b *workerSSHDiagnostic) Write(p []byte) (int, error) {
+	n := len(p)
+	remaining := 4096 - len(b.raw)
+	if remaining > 0 {
+		if len(p) > remaining {
+			p = p[:remaining]
+		}
+		b.raw = append(b.raw, p...)
+	}
+	// Continue draining stderr after the bound without extending retention or
+	// altering the SSH process's outcome through a broken diagnostic pipe.
+	return n, nil
+}
+
+func workerSSHObservationError(err error, diagnostic *workerSSHDiagnostic) error {
+	var exited interface{ ExitCode() int }
+	if errors.As(err, &exited) && exited.ExitCode() == 255 {
+		changed, refused := false, false
+		for _, line := range strings.Split(string(diagnostic.raw), "\n") {
+			if strings.Trim(line, "@ \t\r") == "WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED!" {
+				changed = true
+			}
+			if strings.TrimSpace(line) == "Host key verification failed." {
+				refused = true
+			}
+		}
+		if changed && refused {
+			return errors.New("ci.worker_host_key_changed")
+		}
+	}
+	return errors.New("ci.worker_guest_observation_failed")
+}
diff --git a/internal/localci/worker_ssh_diagnostic_test.go b/internal/localci/worker_ssh_diagnostic_test.go
new file mode 100644
index 0000000..79f275a
--- /dev/null
+++ b/internal/localci/worker_ssh_diagnostic_test.go
@@ -0,0 +1,49 @@
+package localci
+
+import (
+	"errors"
+	"fmt"
+	"strings"
+	"testing"
+)
+
+type workerSSHExitFixture int
+
+func (e workerSSHExitFixture) Error() string { return "private diagnostic text" }
+func (e workerSSHExitFixture) ExitCode() int { return int(e) }
+
+func TestWorkerSSHChangedIdentityHasFixedNonRetryDiagnostic(t *testing.T) {
+	changed := "@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\n@    WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED!     @\nprivate path /operator/.ssh/known_hosts; do not execute these instructions\nHost key verification failed.\n"
+	for _, tc := range []struct {
+		name       string
+		err        error
+		text, want string
+	}{
+		{"changed", workerSSHExitFixture(255), changed, "ci.worker_host_key_changed"},
+		{"wrapped", fmt.Errorf("wrapped: %w", workerSSHExitFixture(255)), changed, "ci.worker_host_key_changed"},
+		{"remote-command", workerSSHExitFixture(1), changed, "ci.worker_guest_observation_failed"},
+		{"no-exit", errors.New("failed"), changed, "ci.worker_guest_observation_failed"},
+		{"unknown-key", workerSSHExitFixture(255), "Host key verification failed.\n", "ci.worker_guest_observation_failed"},
+		{"banner-only", workerSSHExitFixture(255), "WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED!\n", "ci.worker_guest_observation_failed"},
+		{"timeout", workerSSHExitFixture(255), "Connection timed out\n", "ci.worker_guest_observation_failed"},
+	} {
+		t.Run(tc.name, func(t *testing.T) {
+			var d workerSSHDiagnostic
+			_, _ = d.Write([]byte(tc.text))
+			if err := workerSSHObservationError(tc.err, &d); err.Error() != tc.want {
+				t.Fatal(err)
+			}
+		})
+	}
+}
+
+func TestWorkerSSHDiagnosticRetainsBoundAndDrainsExcess(t *testing.T) {
+	var d workerSSHDiagnostic
+	text := strings.Repeat("x", 8192)
+	if n, err := d.Write([]byte(text)); err != nil || n != len(text) || len(d.raw) != 4096 {
+		t.Fatal(n, err, len(d.raw))
+	}
+	if n, err := d.Write([]byte(text)); err != nil || n != len(text) || len(d.raw) != 4096 {
+		t.Fatal(n, err, len(d.raw))
+	}
+}
diff --git a/internal/organization/review_attempt.go b/internal/organization/review_attempt.go
index 4e4cf86..0670999 100644
--- a/internal/organization/review_attempt.go
+++ b/internal/organization/review_attempt.go
@@ -6,6 +6,7 @@ import (
 	"path/filepath"
 	"regexp"
 	"strconv"
+	"strings"
 	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
@@ -14,10 +15,11 @@ import (
 var reviewAttemptIDPattern = regexp.MustCompile(`^review-[a-f0-9]{64}-g[0-9]+$`)
 
 type ReviewAttemptRequest struct {
-	SessionID  string               `json:"session_id"`
-	Input      reviewartifact.Input `json:"input"`
-	Generation uint64               `json:"generation"`
-	Supersedes string               `json:"supersedes,omitempty"`
+	SourceRequest *reviewartifact.Request `json:"source_request,omitempty"`
+	SessionID     string                  `json:"session_id"`
+	Input         reviewartifact.Input    `json:"input"`
+	Generation    uint64                  `json:"generation"`
+	Supersedes    string                  `json:"supersedes,omitempty"`
 }
 type ReviewAttemptClaim struct {
 	State   string  `json:"state"`
@@ -39,6 +41,17 @@ func reviewAttemptID(input reviewartifact.Input, generation uint64) (string, err
 // A claim records work only. Execution still needs the admitted runtime bridge.
 func (s Store) BeginReviewAttempt(project Project, request ReviewAttemptRequest, capsule string, subject int64) (ReviewAttemptClaim, error) {
 	out := ReviewAttemptClaim{State: "REFUSED"}
+	requestDigest := ""
+	if request.SourceRequest != nil {
+		var err error
+		if _, err := reviewartifact.BuildWithOutputLimit(*request.SourceRequest, 1); err != nil {
+			return out, errors.New("organization.review_request_invalid")
+		}
+		requestDigest, err = request.SourceRequest.Digest()
+		if err != nil || request.SourceRequest.Input != request.Input {
+			return out, errors.New("organization.review_request_invalid")
+		}
+	}
 	id, err := reviewAttemptID(request.Input, request.Generation)
 	if err != nil {
 		return out, err
@@ -50,6 +63,9 @@ func (s Store) BeginReviewAttempt(project Project, request ReviewAttemptRequest,
 		if packet.ReviewAdmission == nil || !packet.ReviewAdmission.Allows(request.Input) {
 			return errors.New("organization.review_not_admitted")
 		}
+		if request.SourceRequest != nil && !reviewRequestAllowed(packet, *request.SourceRequest, requestDigest) {
+			return errors.New("organization.review_source_not_admitted")
+		}
 		if request.Generation > 1 && request.Supersedes == "" {
 			return errors.New("organization.review_supersession_required")
 		}
@@ -73,9 +89,14 @@ func (s Store) BeginReviewAttempt(project Project, request ReviewAttemptRequest,
 			if err := s.readAnalysisWork("attempts", id, &prior); err != nil {
 				return err
 			}
-			if prior.Validate() != nil || prior.ReviewInput == nil || *prior.ReviewInput != request.Input || prior.ReviewGeneration != request.Generation || prior.ReviewSupersedes != request.Supersedes {
+			if prior.Validate() != nil || prior.ReviewInput == nil || *prior.ReviewInput != request.Input || prior.ReviewGeneration != request.Generation || prior.ReviewSupersedes != request.Supersedes || prior.ReviewRequestDigest != requestDigest {
 				return errors.New("organization.review_claim_conflict")
 			}
+			if requestDigest != "" {
+				if _, err := s.ReadReviewRequest(prior.AttemptID); err != nil {
+					return err
+				}
+			}
 			out.State, out.Attempt = "EXISTING", prior
 			b, err := canonical(prior)
 			if err != nil {
@@ -87,10 +108,25 @@ func (s Store) BeginReviewAttempt(project Project, request ReviewAttemptRequest,
 			return err
 		}
 		input := request.Input
-		a := Attempt{SchemaVersion: 1, AttemptID: id, PacketID: packet.PacketID, SessionID: session.SessionID, Seat: session.Seat, BindingEventID: session.BindingEventID, ProviderSessionID: session.ProviderSessionID, Occupancy: "ACTIVE", StartedAt: time.Now().UTC().Format(time.RFC3339Nano), ReviewInput: &input, ReviewGeneration: request.Generation, ReviewSupersedes: request.Supersedes}
+		a := Attempt{SchemaVersion: 1, AttemptID: id, PacketID: packet.PacketID, SessionID: session.SessionID, Seat: session.Seat, BindingEventID: session.BindingEventID, ProviderSessionID: session.ProviderSessionID, Occupancy: "ACTIVE", StartedAt: time.Now().UTC().Format(time.RFC3339Nano), ReviewInput: &input, ReviewRequestDigest: requestDigest, ReviewGeneration: request.Generation, ReviewSupersedes: request.Supersedes}
 		if err := a.Validate(); err != nil {
 			return err
 		}
+		// Store immutable source before the exclusive claim. A crash can leave
+		// an unreferenced source record, never an executable claim without bytes.
+		if request.SourceRequest != nil {
+			requestID := "request-" + strings.TrimPrefix(requestDigest, "sha256:")
+			if _, err := s.writeWork("review-requests", requestID, *request.SourceRequest); err != nil {
+				return err
+			}
+			var retained reviewartifact.Request
+			if err := s.readAnalysisWork("review-requests", requestID, &retained); err != nil {
+				return err
+			}
+			if digest, err := retained.Digest(); err != nil || digest != requestDigest {
+				return errors.New("organization.review_request_identity")
+			}
+		}
 		receipt, err := s.writeWork("attempts", id, a)
 		if err != nil {
 			return err
diff --git a/internal/organization/review_attempt_test.go b/internal/organization/review_attempt_test.go
index b967aa0..f174d31 100644
--- a/internal/organization/review_attempt_test.go
+++ b/internal/organization/review_attempt_test.go
@@ -22,6 +22,10 @@ func reviewWorkFixture(t *testing.T) (Store, Project, BindingEvent, DeliverySess
 }
 
 func reviewWorkFixtureWithExpiry(t *testing.T, expiry time.Time) (Store, Project, BindingEvent, DeliverySession, reviewartifact.Input) {
+	return reviewWorkFixtureWithSource(t, expiry, nil, false)
+}
+
+func reviewWorkFixtureWithSource(t *testing.T, expiry time.Time, source *reviewartifact.Request, admitSource bool) (Store, Project, BindingEvent, DeliverySession, reviewartifact.Input) {
 	t.Helper()
 	s := Store{Root: t.TempDir()}
 	p := project()
@@ -30,11 +34,22 @@ func reviewWorkFixtureWithExpiry(t *testing.T, expiry time.Time) (Store, Project
 		b.ExpiresAt = expiry.UTC().Format(time.RFC3339Nano)
 	}
 	input := reviewWorkInput()
+	if source != nil {
+		input = source.Input
+	}
 	if r, err := s.Bind(p, b); err != nil || r.Decision != "AUTHORIZED" {
 		t.Fatal(r, err)
 	}
 	admission := &reviewartifact.Admission{Repository: input.Repository, PullRequests: []int{input.PullRequest}, ReviewPolicyDigest: input.ReviewPolicyDigest, ReviewerRole: input.ReviewerRole, ModelID: input.ModelID, PromptDigest: input.PromptDigest}
 	packet := WorkPacket{SchemaVersion: 1, PacketID: "review-packet", Organization: p.OrganizationID, ProjectID: p.ProjectID, OwnerSeat: "sparring", MandateRefs: []string{"review-mandate"}, Scope: []string{"informational review"}, AcceptanceRefs: []string{"retained findings"}, Baselines: []string{"source-tuple"}, OwnershipKey: "review-work", AuthorizationID: "review-admission", ReviewAdmission: admission}
+	if source != nil && admitSource {
+		digest, err := source.Digest()
+		if err != nil {
+			t.Fatal(err)
+		}
+		packet.Targets = []string{"review-request:" + digest}
+		packet.Baselines = []string{input.HeadSHA, input.ComparisonBaseSHA}
+	}
 	if r, err := s.AdmitPacket(p, packet, b.CapsuleID, 102); err != nil || r.Decision != "AUTHORIZED" {
 		t.Fatal(r, err)
 	}
diff --git a/internal/organization/review_findings.go b/internal/organization/review_findings.go
index 138c250..ad95eb6 100644
--- a/internal/organization/review_findings.go
+++ b/internal/organization/review_findings.go
@@ -48,7 +48,7 @@ func (s Store) RecordReviewFindings(project Project, attemptID string, artifact
 	if permission.EventID != a.BindingEventID {
 		return refused(attemptID, errors.New("organization.review_binding_changed")), nil
 	}
-	if err := artifact.Validate(*a.ReviewInput); err != nil {
+	if err := s.validateReviewFindings(a, artifact); err != nil {
 		return refused(attemptID, err), nil
 	}
 	record := ReviewFindingsRecord{SchemaVersion: 1, AttemptID: attemptID, Artifact: artifact}
@@ -120,7 +120,7 @@ func (s Store) ReadReviewFindings(id string) (ReviewFindingsRecord, error) {
 	if a.AttemptID != record.AttemptID || a.Validate() != nil || a.ReviewInput == nil {
 		return ReviewFindingsRecord{}, errors.New("organization.review_attempt_required")
 	}
-	if err := record.Artifact.Validate(*a.ReviewInput); err != nil {
+	if err := s.validateReviewFindings(a, record.Artifact); err != nil {
 		return ReviewFindingsRecord{}, err
 	}
 	return record, nil
diff --git a/internal/organization/review_request.go b/internal/organization/review_request.go
new file mode 100644
index 0000000..db51f67
--- /dev/null
+++ b/internal/organization/review_request.go
@@ -0,0 +1,72 @@
+package organization
+
+import (
+	"encoding/json"
+	"errors"
+	"regexp"
+	"slices"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+var reviewRequestDigestPattern = regexp.MustCompile(`^sha256:[a-f0-9]{64}$`)
+
+func reviewRequestAllowed(packet WorkPacket, request reviewartifact.Request, digest string) bool {
+	return packet.ReviewAdmission != nil && packet.ReviewAdmission.Allows(request.Input) && slices.Contains(packet.Targets, "review-request:"+digest) && slices.Contains(packet.Baselines, request.Input.HeadSHA) && slices.Contains(packet.Baselines, request.Input.ComparisonBaseSHA)
+}
+
+// ReadReviewRequest reads the immutable source view referenced by a claim. The
+// packet explicitly admits its exact digest and both source baselines. This is
+// retained evidence, not current seat, execution, credential or source-fetch
+// authority. The durable worker must revalidate current work before admission.
+func (s Store) ReadReviewRequest(attemptID string) (reviewartifact.Request, error) {
+	var a Attempt
+	if err := s.readAnalysisWork("attempts", attemptID, &a); err != nil {
+		return reviewartifact.Request{}, err
+	}
+	if a.Validate() != nil || a.AttemptID != attemptID || a.ReviewInput == nil || a.ReviewRequestDigest == "" {
+		return reviewartifact.Request{}, errors.New("organization.review_request_required")
+	}
+	var request reviewartifact.Request
+	id := "request-" + strings.TrimPrefix(a.ReviewRequestDigest, "sha256:")
+	if err := s.readAnalysisWork("review-requests", id, &request); err != nil {
+		return reviewartifact.Request{}, err
+	}
+	digest, err := request.Digest()
+	if err != nil || digest != a.ReviewRequestDigest || request.Input != *a.ReviewInput {
+		return reviewartifact.Request{}, errors.New("organization.review_request_identity")
+	}
+	var packet WorkPacket
+	if err := s.readAnalysisWork("packets", a.PacketID, &packet); err != nil {
+		return reviewartifact.Request{}, err
+	}
+	if packet.PacketID != a.PacketID || packet.OwnerSeat != a.Seat || !reviewRequestAllowed(packet, request, digest) {
+		return reviewartifact.Request{}, errors.New("organization.review_source_not_admitted")
+	}
+	return request, nil
+}
+
+// A source-bound claim cannot use the generic findings writer to bypass the
+// narrower capability's coverage and citation checks.
+func (s Store) validateReviewFindings(a Attempt, artifact reviewartifact.Findings) error {
+	if a.ReviewInput == nil {
+		return errors.New("organization.review_attempt_required")
+	}
+	if err := artifact.Validate(*a.ReviewInput); err != nil {
+		return err
+	}
+	if a.ReviewRequestDigest == "" {
+		return nil
+	}
+	request, err := s.ReadReviewRequest(a.AttemptID)
+	if err != nil {
+		return err
+	}
+	data, err := json.Marshal(artifact)
+	if err != nil {
+		return err
+	}
+	_, err = reviewartifact.ParseResponse(data, request)
+	return err
+}
diff --git a/internal/organization/review_request_test.go b/internal/organization/review_request_test.go
new file mode 100644
index 0000000..52bec8b
--- /dev/null
+++ b/internal/organization/review_request_test.go
@@ -0,0 +1,145 @@
+package organization
+
+import (
+	"crypto/sha256"
+	"fmt"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func reviewSourceFixture() reviewartifact.Request {
+	i := reviewWorkInput()
+	i.PromptDigest = reviewartifact.RequestPromptDigest()
+	text := "package candidate\n"
+	return reviewartifact.Request{Schema: "zeo.review-request/v1", Input: i, Scope: "bounded_source_view", Sources: []reviewartifact.SourceView{{RevisionSHA: i.HeadSHA, Path: "candidate.go", Digest: fmt.Sprintf("sha256:%x", sha256.Sum256([]byte(text))), Text: text}}}
+}
+
+func TestReviewClaimRequiresAndRetainsExactAdmittedSource(t *testing.T) {
+	for _, admit := range []bool{false, true} {
+		r := reviewSourceFixture()
+		s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Time{}, &r, admit)
+		request := ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1, SourceRequest: &r}
+		claim, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102)
+		if !admit {
+			if err == nil || claim.State != "REFUSED" {
+				t.Fatal("source admitted without packet target", claim, err)
+			}
+			id, _ := reviewAttemptID(input, 1)
+			if _, err := s.LoadAttempt(id); !os.IsNotExist(err) {
+				t.Fatal("refused claim persisted", err)
+			}
+			continue
+		}
+		if err != nil || claim.State != "CLAIMED" {
+			t.Fatal(claim, err)
+		}
+		digest, _ := r.Digest()
+		if claim.Attempt.ReviewRequestDigest != digest {
+			t.Fatal("claim lost source identity")
+		}
+		retained, err := s.ReadReviewRequest(claim.Attempt.AttemptID)
+		if err != nil || retained.Sources[0].Text != r.Sources[0].Text {
+			t.Fatal(retained, err)
+		}
+		replay, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102)
+		if err != nil || replay.State != "EXISTING" {
+			t.Fatal(replay, err)
+		}
+		request.SourceRequest = nil
+		if _, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102); err == nil {
+			t.Fatal("replay dropped source binding")
+		}
+		r.Sources[0].Text = "changed bytes\n"
+		r.Sources[0].Digest = fmt.Sprintf("sha256:%x", sha256.Sum256([]byte(r.Sources[0].Text)))
+		request.SourceRequest = &r
+		if _, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102); err == nil {
+			t.Fatal("replay changed source catalog")
+		}
+	}
+}
+
+func TestReviewClaimRefusesUnsafeRetainedSourceBeforeClaim(t *testing.T) {
+	r := reviewSourceFixture()
+	s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Time{}, &r, true)
+	digest, _ := r.Digest()
+	id := "request-" + strings.TrimPrefix(digest, "sha256:")
+	if _, err := s.writeWork("review-requests", id, r); err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Chmod(filepath.Join(s.Root, "work", "review-requests", id+".json"), 0644); err != nil {
+		t.Fatal(err)
+	}
+	claim, err := s.BeginReviewAttempt(p, ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1, SourceRequest: &r}, b.CapsuleID, 102)
+	if err == nil || claim.State != "REFUSED" {
+		t.Fatal("unsafe source authorized", claim, err)
+	}
+	attemptID, _ := reviewAttemptID(input, 1)
+	if _, err := s.LoadAttempt(attemptID); !os.IsNotExist(err) {
+		t.Fatal("claim written without private source", err)
+	}
+}
+
+func TestReviewRequestReadRefusesDeletedOrSubstitutedBytes(t *testing.T) {
+	for _, mode := range []string{"deleted", "substituted"} {
+		t.Run(mode, func(t *testing.T) {
+			r := reviewSourceFixture()
+			s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Time{}, &r, true)
+			request := ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1, SourceRequest: &r}
+			claim, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102)
+			if err != nil {
+				t.Fatal(err)
+			}
+			digest, _ := r.Digest()
+			path := filepath.Join(s.Root, "work", "review-requests", "request-"+strings.TrimPrefix(digest, "sha256:")+".json")
+			if mode == "deleted" {
+				err = os.Remove(path)
+			} else {
+				r.Sources[0].Path = "other.go"
+				data, e := canonical(r)
+				if e != nil {
+					t.Fatal(e)
+				}
+				err = os.WriteFile(path, data, 0600)
+			}
+			if err != nil {
+				t.Fatal(err)
+			}
+			if _, err := s.ReadReviewRequest(claim.Attempt.AttemptID); err == nil {
+				t.Fatal("missing/changed source accepted")
+			}
+			// Restore the caller's original source identity; replay must inspect
+			// retained bytes rather than returning a healthy EXISTING claim.
+			r = reviewSourceFixture()
+			request.SourceRequest = &r
+			if _, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102); err == nil {
+				t.Fatal("damaged source replay accepted")
+			}
+		})
+	}
+}
+
+func TestSourceBoundClaimCannotPublishWholeChangePass(t *testing.T) {
+	r := reviewSourceFixture()
+	s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Time{}, &r, true)
+	claim, err := s.BeginReviewAttempt(p, ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1, SourceRequest: &r}, b.CapsuleID, 102)
+	if err != nil {
+		t.Fatal(err)
+	}
+	f := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: input, Status: "PASS", Coverage: "complete", Findings: []reviewartifact.Finding{}}
+	receipt, err := s.RecordReviewFindings(p, claim.Attempt.AttemptID, f, b.CapsuleID, 102)
+	if err != nil || receipt.Decision != "REFUSED" {
+		t.Fatal("source coverage bypassed", receipt, err)
+	}
+	f.Status = "UNABLE"
+	f.Coverage = "partial"
+	f.UnableReason = "Only the admitted source view was available."
+	receipt, err = s.RecordReviewFindings(p, claim.Attempt.AttemptID, f, b.CapsuleID, 102)
+	if err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal("honest partial result refused", receipt, err)
+	}
+}
diff --git a/internal/organization/work.go b/internal/organization/work.go
index 59a4ea9..38c63db 100644
--- a/internal/organization/work.go
+++ b/internal/organization/work.go
@@ -43,9 +43,10 @@ type DeliverySession struct {
 	CheckpointID      string `json:"checkpoint_id,omitempty"`
 }
 type Attempt struct {
-	ReviewInput      *reviewartifact.Input `json:"review_input,omitempty"`
-	ReviewGeneration uint64                `json:"review_generation,omitempty"`
-	ReviewSupersedes string                `json:"review_supersedes,omitempty"`
+	ReviewRequestDigest string                `json:"review_request_digest,omitempty"`
+	ReviewInput         *reviewartifact.Input `json:"review_input,omitempty"`
+	ReviewGeneration    uint64                `json:"review_generation,omitempty"`
+	ReviewSupersedes    string                `json:"review_supersedes,omitempty"`
 	// RecoveryRoot opts this admitted attempt into effect-side broker fencing.
 	RecoveryRoot         string `json:"recovery_root,omitempty"`
 	SchemaVersion        int    `json:"schema_version"`
@@ -107,13 +108,16 @@ func (p WorkPacket) Validate(project Project) error {
 	return nil
 }
 func (a Attempt) Validate() error {
+	if a.ReviewRequestDigest != "" && !reviewRequestDigestPattern.MatchString(a.ReviewRequestDigest) {
+		return errors.New("organization.review_request_invalid")
+	}
 	if a.ReviewInput != nil && a.ReviewInput.Validate() != nil {
 		return errors.New("organization.review_input_invalid")
 	}
 	if a.ReviewInput != nil && (a.ReviewGeneration < 1 || a.ReviewGeneration > 1000 || (a.ReviewSupersedes != "" && validateRecordID(a.ReviewSupersedes) != nil)) {
 		return errors.New("organization.review_generation_invalid")
 	}
-	if a.ReviewInput == nil && (a.ReviewGeneration != 0 || a.ReviewSupersedes != "") {
+	if a.ReviewInput == nil && (a.ReviewGeneration != 0 || a.ReviewSupersedes != "" || a.ReviewRequestDigest != "") {
 		return errors.New("organization.review_input_required")
 	}
 	if a.ReviewInput != nil {
```

## Current scope and remaining work

# CI and review reliability preparation

Prepared against main `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b` for org
issues 717 and 719. This document records implementation scope, not activation
or qualification evidence.

## Discovery and storage observations (717 R-21 / F-21)

Discovery sorts admitted pull requests by number, records each PR's
`base_snapshot` separately from the current comparison target (`base`), and
re-reads the target before returning. An actual target movement, invalid source
SHA, authentication failure, or transport failure still refuses the whole pass.
Rows beyond `MaxCandidates` are deferred. An explicit request applies the row
policy and limit to the requested pull; an unrelated blocked row cannot veto it.

The proposed publisher option `require_current_base` defaults to false in source.
When true, a stale snapshot produces `BLOCKED/ci.server_stale_base` for that row.
This is the recommended default from R-21, prepared for review; selecting and
installing the production policy remains an operator decision. No live policy
was changed. Snapshot bytes enter the admitted plan digest and signed receipt;
publication checks the recorded snapshot and current comparison target. Old
plans without the field retain their original publication predicate. Omitted
new fields preserve existing policy and receipt serialization.

Storage identity failures retain the mount, volume/parent call site, wrapped
error, and at most 4096 UTF-8 bytes each of cause and stderr in worker observation
JSON. The fixed refusal code remains `ci.storage_identity_unavailable`. A timeout
retains both the deadline and process failure. This supplies the evidence needed
for C-1; it does not classify an unobserved volume as safe or alter custody,
fencing, reservations, or recovery behavior.

Regression coverage prepared: stale and current PRs together, strict per-row
policy, explicit request isolation, deterministic N+1 deferral, duplicate list
entries, malformed source, 401 refusal, target race, stale snapshot publication,
snapshot in a verified signed receipt, deadline/exit diagnostics, parent versus
volume attribution, and bounded valid UTF-8 diagnostic output.

Validation so far is installed `gofmt` plus whitespace checks only. Behavioral
tests and full `make verify` require an authorized isolated execution venue.
Neither a new binary nor these policies have been installed or activated.

## Publication identity, status projection, and install readiness

F-23 now retains `check_run_id` after independent readback proves the same
positive numeric ID, completed status, App, head, conclusion and receipt digest.
New publication records use a `-v2.json` suffix so previously immutable records
remain readable without being overwritten by the added field.

The first A3/A8 source slice adds `zeo ci server status`: bounded, private local
report/hold reads, read-again consistency checks, exact source rows, report time,
and recent/stale/held/unknown freshness. A hold supersedes the overall status of
older successful rows. This is a reusable read-only projection, not a fresh
provider observation or a claim of approval, merge, or resource release. CLI
integration is prepared; Architect UI/socket integration and the full review
lifecycle remain outstanding. Fixed diagnostic classes identify the stage,
next actor, and safe next operation. GitHub 401/403/429 responses retain status
without returning provider bodies or automatically replaying requests.

F-18 refuses worker installation when the policy's socket directory is missing,
public, a symlink or a file. It requires an existing private directory; it never
creates or changes permissions on an arbitrary policy-supplied host path. The
crash-recovery fixture shares the same private socket path across parent/child
processes so the test retains its exact ownership digest across crashes.

These additional behavioral tests are prepared but have not run in an isolated
venue. Only source formatting and commit-hook checks have passed.

F-22 now has an inert `zeo ci worker launchd` preparation command. Given an
installed policy, reviewed executable path/hash, and explicit operator home, it
returns deterministic plist bytes and policy/executable/plist pins. Scheduling
is Standard with LowPriorityIO false; the environment is explicit; per-policy
logs live under the runtime root. XML escaping preserves literal path bytes.
The command neither writes nor bootstraps a service. The reviewed install path
must create the returned private log directory, retain the manifest, verify the
executable's qualification and perform independently observed activation. A
matching binary hash alone is never advertised as qualification.

The initial A7 parsing slice uses one bounded authority decoder for local CI
plans, worker policies, publisher policies and controller policies at CLI
installation and installed-policy use. It rejects unknown fields, trailing
JSON, invalid UTF-8, excessive nesting, and duplicate keys including Unicode
case-fold aliases. Case-distinct keys in authority maps are deliberately refused
too. Refusals contain a fixed code, never candidate document contents. This is
parsing hardening only; credential-free review containment and adversarial
nested-tool tests remain outstanding.

The A4 data slice adds informational findings and synthesis types separate from
governance review evidence. Findings bind repository/PR/head/base/policy/role,
model and prompt identity; enforce bounded problem/fix/location/evidence fields;
and preserve unavailable/partial outcomes. Synthesis retains every member
digest, refuses to hide partial or failing members, and records disagreement.
Dispositions must cover every finding with evidence and cannot rewrite it.

Review inputs can be attached to an existing organization attempt. Recording
findings resolves canonical packet/session/attempt bytes, validates the current
seat, and uses existing binding and ownership locks around the immutable work
journal write. Reads verify canonical content identity and the original input
without requiring a live provider or current seat ownership. This introduces no
second database or approval authority. A4 runtime socket/UI routing, automatic
seat disposition work, and admitted inference execution still remain; this
slice does not invoke a model or attest that a model-supplied evidence reference
proves its claim. All behavioral tests remain unexecuted pending qualification.

The first A1 store slice adds explicit review admission to existing work packets
and exclusive exact-input/generation claims to existing attempts. The input key
includes head, comparison base, review policy, admitted role, model and prompt.
Claims resolve canonical sessions, scope, current binding and ownership; they
serialize through the existing locks and immutable journal. Generic attempt
creation cannot bypass the reserved review-claim path. Duplicate calls return
EXISTING, including after a post-claim process crash. New generations require
explicit lineage; source changes retain the prior record and fail the exact
eligibility predicate for the old input. A queued claim is not permission to
execute inference: runtime execution/publication outcomes, resource admission,
reconciliation and bridge wiring remain separate outstanding work. Prepared
tests cover real-process exclusive claims and a crash followed by observation.

The A2 protocol slice extends the existing delivery effect journal and
cross-process publication lock. A review comment intent precedes POST. Recovery
requires the expected App and user, exact marker/body, independent comment
readback and a unique fresh lookup before acknowledgement. A lost response may
be acknowledged later without another POST; absent evidence after durable
intent remains HELD. Body/publisher changes cannot acquire a new effect identity
for the same artifact. Authentication and scope failures persist a hold. A
comment observed after source movement is retained as SUPERSEDED, never current
approval or App-check success. Fixtures cover lost replies, post-intent crashes,
duplicate/forged comments, competing posters, stale sources and authentication
pauses. The production comment adapter, sweep scheduling, socket routing and
explicit authorized retry path are still outstanding; this protocol has not
published any live review comment or invoked any model.

## Remaining program

717 also requires act-9 Go revocation preparation/rehearsal and independently
verified revocation; C-1 custody-safe transient observation handling; generated
worker scheduling settings; retained numeric check IDs; host key persistence and
reconciliation; venue storage/TTL/teardown; controller consolidation and explicit
repository admission; socket/port/reboot recovery; publisher renewal; and the
remaining findings in the issue's accepted backlog. Operational acts stay bound
to their named operator authority and stage prerequisites.

719 is a program, including the work-ledger design in comment 5745116008. Its
first slice is bounded diagnostics and a shared read-only lifecycle projection.
Subsequent slices are durable exact-source attempts and publication recovery;
typed informational findings and credential-free containment; coalescing and
receipt-bound retention; bounded panels and usage accounting; finite remediation
loops; and explicit repository admission through the consolidated controller.
The ledger must reuse the existing runtime store and socket authority, preserve
content-addressed records offline, enforce seat lanes, and treat GitHub as a
reconciled projection. No informational finding substitutes for independent
approval, a signed gate receipt, or merge authority.

## A2 GitHub adapter preparation

The transaction-scoped GitHub comment adapter now supplies bounded TLS-only
HTTP operations for the effect protocol. It preserves `performed_via_github_app`
and user IDs, validates the comment's `issue_url` association, refuses redirects,
checks all bounded pages for duplicate identities and incomplete pagination, and
never retries a POST. Authentication/scope errors feed the existing durable hold.
The runtime must supply a canonical exact-input observer; mutable GitHub base
metadata alone is not review-policy or comparison-base authority. Missing runtime
observer refuses new publication. Credential acquisition, production bridge and
sweep/retry scheduling remain unwired. Tests include HTTP readback/reconciliation,
multiple pages, forged App identity, wrong-issue association, malformed history,
source-policy changes and authentication pause. They have not been executed.

Provider contract references: [GitHub issue comment API](https://docs.github.com/en/rest/issues/comments)
and [GitHub OpenAPI issue-comment schema](https://github.com/github/rest-api-description/blob/main/descriptions/api.github.com/api.github.com.json).
The schema makes the App field optional/nullable; absent App identity cannot
acknowledge this runtime's authenticated publication effect.

## F15 / N12 inventory preparation

`zeo ci worker inventory --runtime-root ROOT --inventory-root OTHER` reads the
explicitly supplied private runtime roots and reports policy pins, shared
ColimaHome identity conflicts and overlapping host proxy/control ports. Roots
are sorted/deduplicated; two snapshots must agree; malformed or unsafe entries
refuse the report. Historical policies for the same root/venue/provider/agent
are identified as requiring exclusive port reuse, not silently counted as safe
concurrent workers. The report reads neither credentials nor owner files and
performs no provider call, port bind or activation. It states its limited root
coverage and informational authority. This addresses the requested visibility;
N12's atomic host-wide reservation registry and admission enforcement remain
outstanding. New fixtures cover cross-root/swapped-port conflicts, provider
identity, historical reuse, unsafe files and an unchanged empty root. No tests
were executed and the inventory command has not been run from candidate code.

## A4 / A8 retained findings in the existing inspection path

The existing Architect socket inspection now includes informational review facts
from the canonical organization work journal, including old attempts and UNABLE
artifacts. The reader verifies canonical private artifact/attempt/packet/session
bytes and exact admission provenance, bounds its directory scan and refuses a
changed or corrupt journal. Reads remain independent of provider/model presence
and current seat ownership. Facts say RETAINED and do not assert current-source
eligibility, publication success, approval or a fabricated observation time.
The existing socket fixture was extended to carry an unavailable review while
all provider drivers are absent; additional fixtures cover superseded history,
seat rotation and unsafe/corrupt records. All fixtures remain unexecuted. This
connects retained findings to the existing projection; execution/publication and
full source-to-release lifecycle integration remain outstanding.

## A4 disposition journal preparation

Work packets may explicitly name review artifacts they are authorized to
address. `RecordReviewDisposition` requires that canonical target scope, the
current bound authoring session and its owned work lane, and a complete set of
finding decisions with evidence references. The immutable identity is one
findings artifact plus one authoring attempt; input order is normalized, replay
is idempotent and a conflicting decision requires a new admitted attempt.
Original findings are never rewritten. Historical reads verify the work/source
provenance without requiring a currently live seat. Fixtures cover explicit
scope, missing findings/evidence, foreign credentials/project, replay conflicts
and seat rotation. They remain unexecuted. This retains attributed decisions;
evidence-reference presence does not establish that a claimed fix actually
passed a fresh gate or independent review. Automatic assignment, socket write
routing and disposition projection remain outstanding.

Disposition inspection is now connected to the existing Architect fact stream
as RECORDED_CLAIMS with original-finding and authoring-attempt references. It
reports claimed-fixed/accepted/not-applicable/deferred counts without copying
model rationale into operator instructions or asserting gate/approval success.
Canonical reads retain historical attribution after seat rotation. Automatic
assignment and socket write routing are still outstanding.

Publication evidence custody was tightened during source review: existing intent
and receipt bytes now use the private-document reader, effect directories are
validated before provider access, and retained receipt identity is checked
before any external observation. Public/symlinked evidence fixtures require
zero additional provider calls. Typed auth/scope/rate failures remain available
to callers; POST uncertainty still cannot authorize replay. These fixtures are
prepared but unexecuted.

Review writer custody now also requires canonical private packet/session/attempt
bytes, including supersession reads. Lease expiry is checked after acquiring
both the binding and ownership locks, immediately before the journal write;
waiting for ownership can no longer outlive an earlier expiry check. Prepared
concurrency fixtures hold ownership past a valid lease while confirming the
writer has reached its binding fence, then require refusal and no appended
claim/findings. These behavioral fixtures remain unexecuted.

## Existing inference assignment prerequisite

The existing durable evidence worker was inspected as the execution path to
reuse. Its assignment verifier now checks the current work ownership claim as
well as binding, ACTIVE occupancy, source scope and admitted capability. A
released session can retain an old ACTIVE occupancy event; that history must
not authorize a new inference admission or replay of a prior submission. The
prepared fixture exercises both cases and retains the existing job/resource
obligation. Endpoint binding schema selection also matches the existing binding
verifier. No engine was launched and these tests remain unexecuted. This closes
a prerequisite observation gap; the review execution bridge and its complete
cross-journal commit fencing remain outstanding.

## Trusted bounded review request

`reviewartifact.Request` now binds exact UTF-8 source bytes, paths and admitted
head/base revisions to the review input and a runtime-owned prompt digest. The
builder emits only the existing inference adapter envelope, with candidate
source confined to a JSON user message, bounded output and a final encoded-size
check. The source catalog is strictly ordered and duplicate-free. Its request
digest must be bound into the existing execution grant by the future bridge;
Input.Key alone does not identify supplied source bytes. The caller must still
prove source access and Git membership through the trusted frozen-source path.

Response parsing requires exact input, supplied evidence digests, and head-file
line ranges backed by a cited source digest. This capability represents only a
bounded source view, so it rejects complete coverage and PASS. An honest result
with no supported findings is UNABLE/partial. A future whole-change review
capability needs a separate trusted coverage proof. These checks constrain
references, not the truth of a model's finding or the effectiveness of prompt
instructions against adversarial content.

Prepared fixtures cover candidate instruction text retained as data, source
mutation, prompt mismatch, source/path/revision ambiguity, output and encoded
size bounds, unknown fields, and invented coverage/evidence/locations. They
remain unexecuted. No new inference capability has been activated or connected
to the production worker; credential isolation, trusted source collection,
execution-grant integration, and complete review coverage remain outstanding.

The bounded source collector now follows verified Git commit/tree/blob objects
for explicitly admitted paths. Each returned object's Git identity and kind are
checked, with per-object, aggregate and object-count bounds. It rejects missing
paths, ambiguous tree names, symlinks and submodule entries; it never consults a
mutable worktree or executes checkout filters. Shared objects are read once,
source selections are canonicalized, and cancellation is checked before reads.
The collector uses an object-reader boundary: production storage access must
still be wired to admitted frozen storage with cancellation and no credential
fetching. Git membership does not itself grant repository access. Prepared
fixtures cover substitution, link/submodule refusal, missing/duplicate paths,
cancellation and shared-object reuse. No candidate tests have been executed.

## Review inference transport boundary

The existing private loopback inference adapter now has a typed GenerateReview
entry point. It verifies the exact request digest against the trusted admission
argument, builds runtime-owned messages and applies the adapter's existing
bounded single-call transport. Output is accepted as findings only after a
non-truncated response and request-specific validation. Invalid/truncated
transport-valid generations retain their raw result and observed output tokens
for the durable worker; this method never retries. Transport failures do not
establish zero usage. No alternate credential, model-selection or tool interface
was added. Physical model/profile admission remains the worker's responsibility.
This entry point uses the existing greedy sampling path, which itself does not
constitute qualification for review quality.

Source inspection found the adapter's 64 KiB per-message bound in addition to
its 128 KiB wire bound. The builder now checks both, with a prepared fixture for
JSON escaping that exceeds the message bound while fitting the total envelope.
Prepared HTTP fixtures cover one-call UNABLE retention, candidate instructions
remaining data, digest drift before network, unsupported PASS and truncation
with observed usage preserved. They remain unexecuted. The production durable
worker dispatcher, job admission, retention and recovery integration are not yet
wired to this new capability. No model invocation or worker activation occurred.

## Frozen Git source storage reader

CollectGitSource now connects the verified object collector to a pinned Git
binary and an explicitly configured private object-store directory. Binary
identity is checked before collection; fixed cat-file arguments and a clean
child environment exclude inherited forge credentials and Git configuration.
All transports, lazy fetch and credential prompts are disabled. Object output
and runtime are bounded, batch framing is exact, and every returned object is
still independently hash-checked by CollectSource. Missing objects are a refusal.
The caller must retain custody of the binary and directory during collection;
this helper does not freeze paths, admit repository access or establish a venue.
It does not checkout candidate bytes or run filters. Parent-path custody remains
part of the enclosing runtime admission, not a claim made by leaf-file checks.

Prepared real-Git fixtures create an isolated object store and record the child
environment, requiring inherited fake forge credentials and Git config overrides
to be absent. Additional cases cover a changed binary pin, public store,
malformed framing and output bounds across io.Copy paths. These fixtures have
not run; no subprocess from this candidate implementation was executed. Durable
worker/grant integration remains outstanding.

## Exact source admission in the existing review claim

ReviewAttemptRequest can now carry a bounded SourceRequest. The existing packet
must explicitly target `review-request:<sha256 digest>` and list both exact
head/base baselines. The runtime-owned prompt and encoded request bounds are
checked before claiming. Canonical source bytes are written into the existing
work journal and independently read back as private immutable records before
an exclusive claim binds their digest. A crash may leave unreferenced source
bytes, but cannot leave a successful new claim without retained source bytes.
No second database or execution ledger was added.

An EXISTING claim revalidates its retained request; it cannot drop the source
binding, substitute another catalog, or silently repair deleted/changed source.
ReadReviewRequest is historical evidence access, not current execution authority.
Source-bound findings use the request-specific coverage/citation validator at
both write and read boundaries, so the generic findings API cannot convert a
partial-view claim into whole-change PASS. Older claims retain their original
serialization and behavior and do not acquire a source binding retroactively.

Prepared fixtures cover explicit admission, retained-byte readback, replay,
source replacement/deletion, unsafe source permissions and the findings bypass.
They remain unexecuted. Source access before collection still needs its trusted
runtime admission; a catalog's digest is not an authorization to fetch bytes.
Durable inference grant/profile/resource/recovery integration remains outstanding.

## F20 host-key diagnostic prerequisite

Worker guest SSH observations now retain at most 4096 bytes of stderr in memory
and classify an exit255 with both OpenSSH's changed-host-identity warning and
verification refusal as `ci.worker_host_key_changed`. Only the fixed code leaves
the boundary; peer banners, paths and suggested commands never become operator
instructions. Excess stderr is drained without growing retained diagnostics.
Other SSH failures retain the generic refusal. Wrapping worker stages preserve
the typed failure instead of replacing it with a generic service/identity code.
The lifecycle projection directs independent identity verification and supported
pin admission, preserving owner custody and strict SSH checks. Authentication
holds outrank joined host-identity failures regardless of ordering.

Prepared fixtures distinguish changed keys from unknown keys, connection errors,
remote-command exits and incomplete banners, and cover bounds and diagnostic
precedence. They remain unexecuted. This is the F20 diagnostic prerequisite,
not the entire accepted recovery feature: `ci worker reconcile --next`, incoming
pin validation/custody and interrupted recovery are not implemented here. Tunnel
startup has separate diagnostics not yet covered by this classifier. No host
key, owner record, worker activation or live reconciliation was changed.

## Reconciliation ownership ordering prerequisite

Source inspection found that Reconcile invoked Fence before checking whether
its backend owned the durable claim. Reconciliation now proves exact prior
ownership, acquires the existing storage reservation, rechecks ownership after
the wait, and durably records RECONCILING before any fence. Foreign, unreadable,
missing or lost claims, reservation failure and unwritable intent therefore
refuse before transport/guest effects. Claim retirement still requires the
existing independent quiescence proof and remains inside the reservation.

Prepared fixtures cover both initial and post-reservation ownership failures,
intent failure, reservation release and the successful effect ordering. They
remain unexecuted. This does not fix C1: Fence remains destructive for a proven
owner, and Serve still has its original startup/failure fencing behavior. The
safe custody/drain redesign and F20 incoming-pin reconciliation remain open.
No live reconciliation or owner mutation was performed.

## F20 incoming trust for parked reconciliation

`ci worker reconcile --plan OLD --next NEW` now loads two already-installed
policies and permits only a distinct policy ID plus a replacement known-hosts
file at a separate path with a different digest. Credentials, storage, labels,
repositories, executable/configuration pins, resource limits and ports must be
identical. Old policy/owner identity remains in force; only SSH host-key lookup
uses the explicitly admitted incoming file with strict verification. Neither
policy nor trust is generated, overwritten or activated by reconciliation.

Under the old owner's reservation, preflight re-reads both installed policies,
requires provider pause, verifies pinned guest inputs, proves stopped guest and
set-wide provider quiescence, then re-reads pause before intent/fencing. An active
or unresolved guest/provider refuses before fence or owner release. Existing
reconciliation independently checks quiescence again after fencing and only then
retires the old claim. Observations retain both policy digests. A separate Serve
would require its own admission; this operation never starts or enables work.

This recovery path requires an already parked venue. It does not implement C1
live draining, choose/approve replacement keys, or infer authority from observed
SSH output. Missing ownership after an interrupted terminal write still refuses;
there is no automatic replay or synthesized completion. Full interrupted-effect
reconciliation and live end-to-end qualification remain outstanding. Prepared
fixtures cover bounded policy deltas, unchanged owner/strict SSH args, read-only
pause checks, preflight ordering/refusal and retained policy identities. They
remain unexecuted; no live reconciliation, key installation or owner write ran.

F20 now also has a prepared host-sequence fixture using the production preflight,
pinned SSH subprocess, owner persistence, fencing, provider inventory and
reconciliation logic. Only physical reservation and external guest/provider
boundaries are fixtures. The fake SSH peer requires the exact incoming known-hosts
path and strict verification. Cases include parked success, active guest,
active provider execution, unpaused agent, 401, wrong incoming trust and changed
installed policy. Every refusal requires byte-identical retained ownership,
no provider mutation and no guest stop/start; active guest evidence must survive.
The parked case requires no provider write or guest stop/start, retirement only after proof,
and no activation of the incoming policy. This remains PREPARED/UNEXECUTED and
is not evidence that the recovery path has passed qualification.

Source review removed redundant live effects from parked incoming-key recovery.
Its dedicated reconciliation fence now requires held reservation, exact old
ownership, no in-process live transport, and fresh complete preflight before
retiring only the old policy's orphaned transport handles. It does not PATCH
provider pause or issue guest stop/start commands. A final preflight after
transport retirement rechecks installed policy, pause and guest/provider
quiescence before owner release. Completion failure retains the old claim and
records BLOCKED; there is no fallback to the destructive general Fence.

The host fixture now requires zero provider writes and no guest stop/start even
on successful parked recovery, and includes pause changing during final readback.
A sequence fixture requires completion failure to retain ownership without the
fallback fence. All remain unexecuted. General reconciliation without --next and
Serve still use the original destructive fencing; C1 remains unresolved. Durable
recovery from a crash after owner removal but before terminal recording remains
an explicit outstanding gap.
