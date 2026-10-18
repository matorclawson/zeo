#717/#719 checkpoint: diagnostic journal contention and process-death recovery.

Implementation PR: https://github.com/rodriveracom/zero-employee/pull/138
Head e52b6ee55e54a7b7f664aff18adea4c3df31c250, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.

Six independent writers now qualify both duplicate observation replay and distinct ordered observations. Owned child processes are killed immediately before publication and after durable publication while holding the journal lock. Fresh-process recovery must retain the exact chain and timestamps, avoid duplicate observations and leave epoch-1 ownership unchanged. These fixtures do not cover interrupted temporary-file/link substeps, full daemon restart or power loss.

The source audit also identified a remaining production integration gap: review attempt creation and assignment admission currently have test callers but no production source bridge. Exact admission primitives are not a completed autonomous review scheduler. This remains implementation work alongside all other #717/#719 requirements.

This checkpoint uses the operator's explicit delegation of qualification on existing zeoci and receipt-bound publication. It does not consume reserved production activation, controller retry, live ownership, credential/ruleset or act9 authority.

## validation.md

~~~~~~~~~~~~~~~~
Validation: exact head e52b6ee55e54a7b7f664aff18adea4c3df31c250, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PASSED on the explicitly delegated existing zeoci venue, 2026-09-22T01:10:52.199996Z–01:25:41.424098Z. The full plan passed focused transaction/ruling tests, contracts, independent-process diagnostic writers and SIGKILL recovery, provider-stall/polling repetitions, managed socket fixtures, 13 targeted race packages, six Darwin arm64 Go compilation checks and full make verify. Native rendering, full daemon restart and power-loss recovery remain unproved.

Request d4dd07cad9497aade571df688b4c251cd618ffd2187675173d785264ed05a948; plan ci-review-e52b6ee5-v1; plan digest 10158afa4abf488056186f1e6689ec664d95781cae1fd1c5906b73f8bb26a5a7. Qualified receipt verification and exact source/log digest checks passed. Source SHA-256 c33b63537e548f8b7dbe5a88e2a0b7b68e708cbf4143f5e8b286a9f88dd2669b; log SHA-256 cb993b77c4adfb3a82fcdc7aacc2bf552702fcc982fe67ed24031910b72040ca, 25,727 bytes.

Post-run NTP was synchronized, the guest agent lacked CAP_SYS_TIME, and no containers remained. Archive SHA-256 10612b49f93c8ab6dd3ff92b32ce974a58fca933a3df4e2dc2713ce54710a44a; archived source, outcome and worker-log suffix matched. Qualified retirement completed 2026-09-22T01:26:57.417313Z while retaining host evidence. Receipt-bound publication returned PUBLISHED with receipt digest sha256:76742a63a26bb1086a3c2dd59b14d8fdd3644955f3b172ac6d600eb1c094c0f2. Independent remote-ref readback matched the exact head.

~~~~~~~~~~~~~~~~

## remaining.md

~~~~~~~~~~~~~~~~
Both #717/#719 remain incomplete. The diagnostic fixtures cover independent writers and process death immediately before/after complete publication. Replacement during completion, corruption after proven finalization, full daemon restart, fresh and foreign-source endpoint changes, and native rendered projection still need dedicated evidence. Coordinator configuration reopen is not full daemon restart. The fixed 256-observation cap is not obligation-aware archival or decades-scale retention. Interrupted temporary publication currently refuses and retains evidence; automated recovery and archival remain open.

Production source-to-review attempt orchestration is still absent: BeginReviewAttempt, ProvisionReviewAssignment and AdmitReviewFindings have prepared admission boundaries and test callers, but no production source bridge. Full A1–A12 requirements remain, including ordered trusted observations, queued-only coalescing, project budgets, active/UNKNOWN retention, panels, costs and author-fix loops. Reusable ledger indexes, further lane/blocked/project queries, mirrors, learnings and scheduled distillation also remain.

All #717 operational/native/cutover acceptance and SOW sequencing remain in scope. No production controller/worker activation, credentials/rulesets, live owner operation, controller retry, act9, DuckTyper or new venue act is included. Linux controlled children and Darwin compilation do not prove native behavior, paid-model judgment, hostile same-UID containment or power-loss recovery. Diagnostic and ledger records never authorize execution, retry, ownership release, approval or merge.

~~~~~~~~~~~~~~~~

## operational-readback.md

~~~~~~~~~~~~~~~~
Independent GitHub readback: PR138 is OPEN, draft, mergeable, head e52b6ee55e54a7b7f664aff18adea4c3df31c250. Its body matches the prepared body exactly. Woodpecker pipeline78 is pending; it is separate from the passed full zeoci qualification. There are no App check runs for this head. The retained standing-controller hold remains ci.github_source_observation_changed. No controller retry or current-head App attestation is claimed. Latest paginated issue717 comment before this publication was 5769775761; no newer elders instructions were observed.

~~~~~~~~~~~~~~~~

## implementation-notes.md

~~~~~~~~~~~~~~~~
Prepared heade52b6ee55e54a7b7f664aff18adea4c3df31c250, base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b. Delta from publishedf36337be is focused process-level diagnostic qualification; it is not yet qualified.
RecordRulingObservation delegates to a private helper with an optional test-only boundary callback. The production entry passes nil. Callbacks fire after validation immediately before durable publication, and after complete publication while the dedicated lock remains held. No socket or actor route can supply a callback.
Six independent child processes issue duplicate observations (one retained record, identical returned identity) or distinct fixed-code observations (six unique ordered records; each returned record matches the retained chain). Separate tests SIGKILL the owned child at ready and record boundaries, then inspect from a fresh Store and invoke recovery in two fresh processes. Exact publication replay preserves sequence and timestamp, retains the original record, adds no duplicate, and leaves epoch-1 ownership HELD.
The owned helper has private fixture input and bounded contexts. These are process/locking/publication tests, not full daemon restart, interrupted temp/link substeps, storage-device failure or power-loss recovery. Orphan temp evidence still causes an explicit refusal; no automatic repair or erasure is introduced.

~~~~~~~~~~~~~~~~

## review-source-bridge-audit.md

~~~~~~~~~~~~~~~~
Review source/queue wiring audit at e52b6ee5 — additional missing implementation, not completion

A repository-wide non-test Go call-site search finds no production caller of organization.Store.BeginReviewAttempt. Searches under cmd and service also find no production caller of lifecycle.Store.ProvisionReviewAssignment or AdmitReviewFindings. Their fixtures qualify primitives and boundaries, not an autonomous source-to-review workflow. This is a concrete prerequisite to the A6/A9 queue work identified in the previous packet.

Existing relevant contracts:
- BeginReviewAttempt retains an exact source request before an exclusive input/generation claim. Its ACTIVE occupancy is a work claim, not evidence of model dispatch. A queue cannot interpret that label alone as consumed capacity or silently change it to QUEUED without preserving existing work-session semantics.
- reviewRequestAllowed requires the packet's admitted reviewer role/model/prompt/policy plus the exact request digest and head/base baselines. A mutable head observation cannot authorize creating an attempt against an old packet. The trusted runtime bridge must explicitly admit or derive new exact work from protected scope; candidate configuration or incoming text cannot supply that authority.
- ProvisionReviewAssignment derives grant assignment fields from canonical organization work; it grants no execution by itself. AdmitReviewFindings binds one execution owner then commits job/resource admission. A partial owner-without-job is a retained reconciliation obligation.
- ReviewCallIntent is exclusive and conservatively spent/unknown after any partial publication. Queue supersession must never delete or reconstruct it to make a call repeatable.
- EvidenceWorker invokes QueueScheduledEvidence, but EvidenceSchedule.Input is evidencemap.Input and its job matching explicitly requires empty capability. It is not a review scheduler and must not be generalized by reinterpreting the same stored bytes.
- Existing resource envelopes identify organization-owned pool/constraint/window keys and authorized organizations. Project ownership of a review scheduling budget is not established merely by choosing a pool name containing the project. An explicit admitted project-to-budget binding and independent shared-pool constraints are needed.

Implementation order now indicated by source:
1. Protected opt-in runtime review-source admission, with exact organization/project/repository/PR set, reviewer role, policy/model/prompt/profile identities and original work mandate. Keep live installation/activation separate from source preparation.
2. Runtime-owned durable, ordered source observations (head and comparison base plus trusted policy) and a production caller that creates/reuses only exact admitted work/attempt identities. Stale observation arrival must fail a current-source fence, not become the newest head by wall-clock arrival.
3. Durable queue selection before the existing execution-owner/resource transaction. Only never-consumed queued entries may be superseded; distinguish queued, deferred capacity and blocked authority. Preserve active/unknown/partial admission evidence and reservations.
4. Connect review-specific scheduling to the existing admitted worker path, with fresh source/policy checks at admission and call intent, plus the existing publication freshness fences. Source availability, transport completion, findings, publication and capacity release remain separate facts.
5. End-to-end controlled-runtime fixture starts at trusted source observation, coalesces a push burst, executes only the selected admitted attempt, retains unknown outcomes across restart, and proves exact publication/retirement behavior under reordered source, changed base/policy and capacity contention. Library fixtures alone do not prove this wiring.

No production queue/source bridge was added by this audit. Full #719 A1/A6/A9 and the broader #717/#719 requirements remain open. Current e52 qualification concerns diagnostic cross-process evidence only.

Startup and execution boundary follow-up:
- Coordinator.Run loads protected recovery, CI observation, and work-ledger configuration before opening its runtime store and acquiring the singleton fence. A review configuration loader should likewise be read-only and install its complete validated configuration atomically. The actual review pass must run only after lifecycle initialization and under the existing supervised-task mechanism.
- cmd/zeo/main.go daemon has explicit paired path/digest flags and rejects them for install/start actions. Follow this boundary for any prepared review-source configuration; do not implicitly install it into live launchd services.
- service/ci_observation.go demonstrates private-document digest pinning and bounded duplicate rejection. service/work_ledger_config.go demonstrates complete mapping validation before installation. Neither existing configuration admits review execution.
- A first exact-source bridge can accept an explicitly configured existing endpoint/session and pinned review request, derive project, capsule and subject from that endpoint, verify current binding and source identity, and invoke BeginReviewAttempt. It must not accept actor-supplied credentials, fabricate a packet/session, or silently mint execution grants. BeginReviewAttempt remains the authoritative exact packet target/head/base and ownership verifier.
- ProvisionReviewAssignment requires an explicit EvidenceGrant with resource/profile envelopes, one slot/effect/generation call, and an already admitted canonical attempt. AdmitReviewFindings separately binds the execution owner before atomic local job/resource commit. A source-only manifest cannot substitute for these grants or authorize resources.
- Review publication integration fixtures seed post-selection job state explicitly. Reusing those fixtures alone would not qualify a new source-to-execution pipeline. New integration coverage must traverse the real bridge and admission boundaries, preserve exact identity on repeated supervised passes/config reload, reject changed private source and revoked/replaced bindings, and prove no model/resource effects from source-only claiming.
- A static exact-source manifest is only an initial bridge. Full A6 still requires runtime-ordered observations, queued-only supersession, current source/policy checks before execution admission, project-owned budgets and retained ACTIVE/UNKNOWN obligations. Do not describe a source claim as a completed scheduler.

~~~~~~~~~~~~~~~~

## review-queue-current-source-audit.md

~~~~~~~~~~~~~~~~
Current-source A6/A9 follow-up audit at f36337be (read-only; no queue implementation claim)

Authoritative issue719 body refreshed through GitHub API into issue-719-current.json. A6 requires coalescing before dispatch, superseding only obsolete queued work, tracking already-running attempts to terminal/unknown, project-owned budgets and attempt-owned sandboxes. Acceptance requires a push burst not spending its budget on obsolete reviews, current-head/current-policy published gates, and reconciliation before capacity reclamation.

Source findings:
- organization/review_attempt.go BeginReviewAttempt uses immutable exact-input/generation identity, exclusive current work-session locks, source-before-claim retention and explicit supersession. Its new Attempt has Occupancy ACTIVE immediately. Supersedes records lineage, not a QUEUED-to-SUPERSEDED scheduling transition. There is no pre-dispatch coalescing state here.
- lifecycle/review_assignment.go ProvisionReviewAssignment derives input from the admitted work journal and prepares a grant; provisioning explicitly does not execute or reserve resources.
- lifecycle/review_admission.go AdmitReviewFindings verifies the grant/current request, retains organization execution binding, then commits the atomic job/resource transaction. This is the boundary a scheduler must precede; the queue must not infer admission from a request or claim record.
- lifecycle/review_generation.go uses the existing retained generation intent/result protocol and rejects malformed/truncated output without inventing retry permission. review_generation_admission.go fences the exact current work/runtime authority at call intent. These are execution safeguards, not a queue.
- service/review_publication.go requires current policy/material and observes repository/PR/head/target/open state through the runtime provider. Current publication fences must remain intact when old queued entries are superseded. Historical results are data, not current approval.
- delivery/queue.go's QUEUED/RUNNING/HELD/CERTIFIED queue is for merge delivery transactions. It cannot be reused as review authority merely because it has a queue state.
- delivery/fleet_discovery.go retains CI supersession evidence, but that is not proof of a review scheduler with project cost/slot budgets or retained ACTIVE/UNKNOWN execution obligations.

Required next implementation boundary:
A trusted coordinator records admitted exact source/policy observations before making a review runnable; candidate or seat-provided text cannot declare the newest head. Queued entries need immutable source tuple, organization/project/repository/PR/role scope, generation/lineage and an ordered controller observation fence. Under one scheduler serialization boundary, a new current observation may supersede only unconsumed queued entries in the same scope. Admission must independently recheck current source/policy and exact queue selection before calling the existing job/resource transaction. An execution binding, call intent, job or unknown result must prevent queued-only cancellation from erasing or reclaiming active work.

Budget/retention integration must use retained reservations and job ownership rather than age/name or ACTIVE label alone. Distinct QUEUED/DEFERRED/BLOCKED and executing/UNKNOWN projections need source SHA/base/policy, retained freshness and permitted next actor. An unchanged exact input deduplicates; changed base/policy must not reuse old eligibility. A stale observer arriving after a new one must not supersede the new queue head.

Evidence needed: concurrent push burst, stale observation reordering, restart at queue selection and admission boundaries, changed head/base/policy immediately before resource transaction/call intent, partial admission with organization owner but no job, active/UNKNOWN predecessor retained while successor queues, exact reservation reconciliation, publication of old results refused as current, and identity-bound retirement refusal for active/held/unknown/recovery work. No existing green ruling test is evidence for these queue requirements.

~~~~~~~~~~~~~~~~

## source-delta.diff

~~~~~~~~~~~~~~~~
diff --git a/internal/organization/ruling_observation.go b/internal/organization/ruling_observation.go
index 18a1486a..bce2e1fa 100644
--- a/internal/organization/ruling_observation.go
+++ b/internal/organization/ruling_observation.go
@@ -176,6 +176,10 @@ func readRulingObservations(ctx context.Context, dir string, delivery RulingDeli
 // state observation, not current provider freshness. Call only outside effect
 // guards; recording failure must not turn a refused effect into success.
 func (s Store) RecordRulingObservation(ctx context.Context, project Project, id string, detail RulingObservationDetail) (RulingObservation, error) {
+	return s.recordRulingObservation(ctx, project, id, detail, nil)
+}
+
+func (s Store) recordRulingObservation(ctx context.Context, project Project, id string, detail RulingObservationDetail, boundary func(string)) (RulingObservation, error) {
 	if err := ctx.Err(); err != nil {
 		return RulingObservation{}, err
 	}
@@ -232,7 +236,16 @@ func (s Store) RecordRulingObservation(ctx context.Context, project Project, id
 		if err := ctx.Err(); err != nil {
 			return err
 		}
-		return persistRulingRecord(filepath.Join(dir, strconv.Itoa(result.Sequence)+".json"), result)
+		if boundary != nil {
+			boundary("ready")
+		}
+		if err := persistRulingRecord(filepath.Join(dir, strconv.Itoa(result.Sequence)+".json"), result); err != nil {
+			return err
+		}
+		if boundary != nil {
+			boundary("record")
+		}
+		return nil
 	})
 	if err != nil {
 		return RulingObservation{}, err
diff --git a/internal/organization/ruling_observation_process_test.go b/internal/organization/ruling_observation_process_test.go
new file mode 100644
index 00000000..b43d57ef
--- /dev/null
+++ b/internal/organization/ruling_observation_process_test.go
@@ -0,0 +1,204 @@
+package organization
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"reflect"
+	"syscall"
+	"testing"
+	"time"
+)
+
+type rulingObservationProcessInput struct {
+	Store      Store
+	Project    Project
+	DeliveryID string
+	Detail     RulingObservationDetail
+	Crash      string
+	Result     string
+}
+
+func rulingObservationChild(t *testing.T, ctx context.Context, input rulingObservationProcessInput) *exec.Cmd {
+	t.Helper()
+	path := filepath.Join(t.TempDir(), "input.json")
+	raw, err := json.Marshal(input)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(path, raw, 0600); err != nil {
+		t.Fatal(err)
+	}
+	cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestRulingObservationProcessHelper$")
+	cmd.Env = append(os.Environ(), "ZEO_RULING_OBSERVATION_INPUT="+path)
+	return cmd
+}
+
+func TestRulingObservationSerializesIndependentProcesses(t *testing.T) {
+	for _, distinct := range []bool{false, true} {
+		name := "duplicate"
+		if distinct {
+			name = "distinct"
+		}
+		t.Run(name, func(t *testing.T) {
+			s, p, _, delivery, _ := rulingFinalizationFixture(t)
+			ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
+			defer cancel()
+			inputs := make([]rulingObservationProcessInput, 6)
+			commands := make([]*exec.Cmd, len(inputs))
+			for i := range inputs {
+				detail := RulingObservationDetail{Code: "PROVIDER_UNKNOWN"}
+				if distinct {
+					detail.Code = []string{"SOURCE_UNPROVEN", "DESTINATION_UNPROVEN", "PROVIDER_PENDING", "PROVIDER_UNKNOWN", "ANSWER_UNPROVEN", "FINALIZATION_UNPROVEN"}[i]
+				}
+				inputs[i] = rulingObservationProcessInput{Store: s, Project: p, DeliveryID: delivery.ID, Detail: detail, Result: filepath.Join(t.TempDir(), "result.json")}
+				commands[i] = rulingObservationChild(t, ctx, inputs[i])
+			}
+			type outcome struct {
+				raw []byte
+				err error
+			}
+			results := make(chan outcome, len(commands))
+			for _, cmd := range commands {
+				go func(cmd *exec.Cmd) { raw, err := cmd.CombinedOutput(); results <- outcome{raw, err} }(cmd)
+			}
+			for range commands {
+				result := <-results
+				if result.err != nil {
+					t.Fatalf("child failed: %v %s", result.err, result.raw)
+				}
+			}
+			history, err := (Store{Root: s.Root}).InspectRulingObservations(ctx, p, delivery.ID)
+			want := 1
+			if distinct {
+				want = len(inputs)
+			}
+			if err != nil || len(history) != want {
+				t.Fatal("wrong cross-process history", len(history), err)
+			}
+			seen := map[int]bool{}
+			for _, input := range inputs {
+				raw, err := os.ReadFile(input.Result)
+				if err != nil {
+					t.Fatal(err)
+				}
+				var result RulingObservation
+				if json.Unmarshal(raw, &result) != nil || result.Sequence < 1 || result.Sequence > len(history) || !reflect.DeepEqual(result.Detail, input.Detail) || !reflect.DeepEqual(result, history[result.Sequence-1]) {
+					t.Fatal("child result differs from retained chain")
+				}
+				if distinct && seen[result.Sequence] {
+					t.Fatal("different observations shared a sequence")
+				}
+				seen[result.Sequence] = true
+			}
+		})
+	}
+}
+
+// These boundaries prove process death while holding the observation lock and
+// exact replay after complete durable publication. They do not interrupt the
+// temp/link substeps or establish storage-device/power-loss recovery.
+func TestRulingObservationRecoversAfterProcessDeath(t *testing.T) {
+	for _, stage := range []string{"ready", "record"} {
+		t.Run(stage, func(t *testing.T) {
+			s, p, _, delivery, _ := rulingFinalizationFixture(t)
+			ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
+			defer cancel()
+			initial, err := s.RecordRulingObservation(ctx, p, delivery.ID, RulingObservationDetail{Code: "PROVIDER_PENDING"})
+			if err != nil {
+				t.Fatal(err)
+			}
+			input := rulingObservationProcessInput{Store: s, Project: p, DeliveryID: delivery.ID, Detail: RulingObservationDetail{Code: "PROVIDER_UNKNOWN"}, Crash: stage, Result: filepath.Join(t.TempDir(), "result.json")}
+			out, err := rulingObservationChild(t, ctx, input).CombinedOutput()
+			var exited *exec.ExitError
+			if !errors.As(err, &exited) || ctx.Err() != nil {
+				t.Fatalf("missing child termination: %v %s", err, out)
+			}
+			status, ok := exited.Sys().(syscall.WaitStatus)
+			if !ok || !status.Signaled() || status.Signal() != syscall.SIGKILL {
+				t.Fatalf("wrong termination: %v %s", err, out)
+			}
+			history, err := (Store{Root: s.Root}).InspectRulingObservations(ctx, p, delivery.ID)
+			want := 1
+			if stage == "record" {
+				want = 2
+			}
+			if err != nil || len(history) != want || !reflect.DeepEqual(history[0], initial) {
+				t.Fatal("wrong death boundary", history, err)
+			}
+			var retained RulingObservation
+			if stage == "record" {
+				retained = history[1]
+			}
+			input.Crash = ""
+			for i := 0; i < 2; i++ {
+				if out, err := rulingObservationChild(t, ctx, input).CombinedOutput(); err != nil {
+					t.Fatalf("recovery child: %v %s", err, out)
+				}
+				raw, err := os.ReadFile(input.Result)
+				if err != nil {
+					t.Fatal(err)
+				}
+				var result RulingObservation
+				if json.Unmarshal(raw, &result) != nil || result.Sequence != 2 {
+					t.Fatal("recovery changed sequence")
+				}
+				if i == 0 && stage == "ready" {
+					retained = result
+				}
+				if !reflect.DeepEqual(result, retained) {
+					t.Fatal("recovery changed retained observation")
+				}
+			}
+			history, err = s.InspectRulingObservations(ctx, p, delivery.ID)
+			if err != nil || !reflect.DeepEqual(history, []RulingObservation{initial, retained}) {
+				t.Fatal("recovery duplicated/lost observation", err)
+			}
+			claim, present, err := s.OwnershipStatusFor(delivery.Packet.OwnershipKey)
+			if err != nil || !present || claim.Epoch != 1 || claim.State != OwnershipHeld {
+				t.Fatal("observation recovery changed ownership", err)
+			}
+		})
+	}
+}
+
+func TestRulingObservationProcessHelper(t *testing.T) {
+	path := os.Getenv("ZEO_RULING_OBSERVATION_INPUT")
+	if path == "" {
+		t.Skip("owned child only")
+	}
+	raw, err := os.ReadFile(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	var input rulingObservationProcessInput
+	if json.Unmarshal(raw, &input) != nil {
+		t.Fatal("invalid child input")
+	}
+	ctx, cancel := context.WithTimeout(context.Background(), 20*time.Second)
+	defer cancel()
+	result, err := input.Store.recordRulingObservation(ctx, input.Project, input.DeliveryID, input.Detail, func(stage string) {
+		if input.Crash == stage {
+			if err := syscall.Kill(os.Getpid(), syscall.SIGKILL); err != nil {
+				t.Fatal(err)
+			}
+			t.Fatal("self termination returned")
+		}
+	})
+	if err != nil {
+		t.Fatal(err)
+	}
+	if input.Crash != "" {
+		t.Fatal("termination boundary not reached")
+	}
+	raw, err = json.Marshal(result)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(input.Result, raw, 0600); err != nil {
+		t.Fatal(err)
+	}
+}

~~~~~~~~~~~~~~~~

## gate-plan.json

~~~~~~~~~~~~~~~~
{
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "commands": [
    "mkdir -m 0777 /tmp/zeo-publication",
    "chown -R nobody:$(id -g nobody) /woodpecker/src",
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-e52b6ee5-v1",
  "image": "sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a",
  "profile": "zeoci",
  "repository": "rodriveracom/zero-employee",
  "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921",
  "schema": "zeo.ci-plan/v1",
  "timeout_seconds": 1800,
  "worker_binary": ".local/bin/woodpecker-cli",
  "worker_sha256": "576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6"
}

~~~~~~~~~~~~~~~~

## request.json

~~~~~~~~~~~~~~~~
{"schema":"zeo.ci-request/v1","id":"d4dd07cad9497aade571df688b4c251cd618ffd2187675173d785264ed05a948","plan_id":"ci-review-e52b6ee5-v1","plan_digest":"10158afa4abf488056186f1e6689ec664d95781cae1fd1c5906b73f8bb26a5a7","repository":"rodriveracom/zero-employee","head_sha":"e52b6ee55e54a7b7f664aff18adea4c3df31c250","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"c33b63537e548f8b7dbe5a88e2a0b7b68e708cbf4143f5e8b286a9f88dd2669b","generation":"rulingobservationprocess1","created_at":"2026-09-22T01:10:01.412025Z"}

~~~~~~~~~~~~~~~~

## receipt.json

~~~~~~~~~~~~~~~~
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"d4dd07cad9497aade571df688b4c251cd618ffd2187675173d785264ed05a948","plan_id":"ci-review-e52b6ee5-v1","plan_digest":"10158afa4abf488056186f1e6689ec664d95781cae1fd1c5906b73f8bb26a5a7","repository":"rodriveracom/zero-employee","head_sha":"e52b6ee55e54a7b7f664aff18adea4c3df31c250","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"c33b63537e548f8b7dbe5a88e2a0b7b68e708cbf4143f5e8b286a9f88dd2669b","generation":"rulingobservationprocess1","created_at":"2026-09-22T01:10:01.412025Z"},"plan_digest":"10158afa4abf488056186f1e6689ec664d95781cae1fd1c5906b73f8bb26a5a7","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T01:10:52.199996Z","completed_at":"2026-09-22T01:25:41.424098Z","log_digest":"cb993b77c4adfb3a82fcdc7aacc2bf552702fcc982fe67ed24031910b72040ca","log_bytes":25727,"signature":"vQkWw0HNbO3GuEECkv6fi6RLCRmkgEUoMa8cOgDl+9iLfg6rCpJQ2o7muOJ2mZ6om4/ksa5FXJxCM1dpdeUKCA=="}

~~~~~~~~~~~~~~~~

## verified-full-gate.log

~~~~~~~~~~~~~~~~
Note: switching to 'e52b6ee55e54a7b7f664aff18adea4c3df31c250'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

# workflow
[verification:L0:0s] + git config --global --add safe.directory /woodpecker/src
[verification:L1:0s] + test ! -e /var/run/docker.sock
[verification:L2:0s] + test -z "$SSH_AUTH_SOCK"
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "e52b6ee55e54a7b7f664aff18adea4c3df31c250"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:2s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:2s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:3s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:11s] go: downloading modernc.org/libc v1.74.4
[verification:L14:17s] go: downloading modernc.org/mathutil v1.7.1
[verification:L15:17s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:17s] go: downloading modernc.org/memory v1.11.0
[verification:L17:17s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	43.304s
[verification:L19:82s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L20:86s] go: downloading golang.org/x/text v0.14.0
[verification:L21:139s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.328s
[verification:L22:159s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	18.879s
[verification:L23:201s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	42.189s
[verification:L24:205s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.244s
[verification:L25:206s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.384s
[verification:L26:265s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	56.300s
[verification:L27:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.025s
[verification:L28:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.337s
[verification:L29:343s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	75.552s
[verification:L30:343s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.118s
[verification:L31:343s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.363s
[verification:L32:343s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.034s
[verification:L33:343s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.333s
[verification:L34:343s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.757s
[verification:L35:343s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.038s
[verification:L36:343s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	41.976s
[verification:L37:410s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	71.091s
[verification:L38:410s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.078s
[verification:L39:446s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	100.368s
[verification:L40:455s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L41:475s] project registry valid
[verification:L42:475s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L43:475s]   zeo-app: PLANNED (verify-app)
[verification:L44:475s] [34mRunning Go Unit 1 gate...(B[m
[verification:L45:521s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.109s
[verification:L46:521s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.012s
[verification:L47:521s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.032s
[verification:L48:521s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.020s
[verification:L49:521s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L50:521s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L51:521s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L52:521s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.054s
[verification:L53:521s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L54:521s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.013s
[verification:L55:521s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L56:521s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.019s
[verification:L57:521s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L58:521s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.332s
[verification:L59:521s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.342s
[verification:L60:521s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.150s
[verification:L61:521s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.566s
[verification:L62:521s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.028s
[verification:L63:521s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.146s
[verification:L64:521s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.036s
[verification:L65:522s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.351s
[verification:L66:527s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.856s
[verification:L67:527s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.006s
[verification:L68:527s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.008s
[verification:L69:527s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.596s
[verification:L70:527s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L71:566s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.475s
[verification:L72:566s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.974s
[verification:L73:566s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.023s
[verification:L74:566s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.007s
[verification:L75:566s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.974s
[verification:L76:566s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.173s
[verification:L77:566s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.493s
[verification:L78:566s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.327s
[verification:L79:566s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.982s
[verification:L80:566s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.639s
[verification:L81:567s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.041s
[verification:L82:567s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.009s
[verification:L83:568s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L84:570s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.891s
[verification:L85:570s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.022s
[verification:L86:570s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.083s
[verification:L87:571s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.008s
[verification:L88:632s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	61.096s
[verification:L89:632s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.675s
[verification:L90:632s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.028s
[verification:L91:632s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.279s
[verification:L92:632s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.008s
[verification:L93:632s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.196s
[verification:L94:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.580s
[verification:L95:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.923s
[verification:L96:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.656s
[verification:L97:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.241s
[verification:L98:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.915s
[verification:L99:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.092s
[verification:L100:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	41.171s
[verification:L101:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.017s
[verification:L102:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.415s
[verification:L103:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.018s
[verification:L104:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.031s
[verification:L105:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.104s
[verification:L106:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.059s
[verification:L107:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
[verification:L108:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.013s
[verification:L109:757s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L110:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
[verification:L111:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.474s
[verification:L112:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.009s
[verification:L113:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.686s
[verification:L114:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.071s
[verification:L115:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.192s
[verification:L116:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.037s
[verification:L117:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.376s
[verification:L118:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.357s
[verification:L119:757s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.163s
[verification:L120:815s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	78.400s
[verification:L121:815s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.120s
[verification:L122:815s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.767s
[verification:L123:815s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
[verification:L124:815s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	5.005s
[verification:L125:815s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.074s
[verification:L126:815s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.086s
[verification:L127:815s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.450s
[verification:L128:815s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.454s
[verification:L129:817s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.274s
[verification:L130:887s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	71.413s
[verification:L131:887s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.184s
[verification:L132:887s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.850s
[verification:L133:887s] [32m=== make verify-go GREEN ===(B[m
[verification:L134:887s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L135:887s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L136:887s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L137:887s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L138:887s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L139:887s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L140:887s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L141:887s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L142:887s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L143:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L144:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L145:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L146:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L147:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L148:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L149:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L150:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L151:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L152:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L153:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L154:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L155:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L156:887s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L157:887s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L158:887s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L159:887s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L160:887s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L161:887s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L162:887s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L163:887s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L164:887s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L165:887s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L166:887s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L167:887s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L168:887s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L169:887s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L170:887s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L171:887s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L172:887s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L173:887s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L174:887s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L175:887s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L176:887s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L177:887s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L178:887s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L179:887s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L180:887s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L181:887s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L182:887s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L183:887s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L184:887s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L185:887s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L186:887s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L187:887s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L188:887s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L189:887s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L190:887s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L191:887s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L192:887s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L193:887s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L194:887s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L195:887s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L196:887s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L197:887s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L198:887s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L199:887s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L200:887s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L201:887s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L202:887s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L203:887s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L204:887s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L205:887s] 
[verification:L206:887s] [32m=== make verify GREEN (registry + active projects) ===(B[m


~~~~~~~~~~~~~~~~

## preflight.txt

~~~~~~~~~~~~~~~~
Tue Sep 22 01:09:48 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889592   1315272      94% /
/dev/vdb1         40971488 15177140  23680916      40% /var/lib/docker

~~~~~~~~~~~~~~~~

## host-capacity.txt

~~~~~~~~~~~~~~~~
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 450396716   8781524    99%    /System/Volumes/Data

~~~~~~~~~~~~~~~~

## post-clock.txt

~~~~~~~~~~~~~~~~
Tue Sep 22 01:26:01 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17971280   1233584      94% /
/dev/vdb1         40971488 15177152  23680904      40% /var/lib/docker

~~~~~~~~~~~~~~~~

## archive.sha256

~~~~~~~~~~~~~~~~
10612b49f93c8ab6dd3ff92b32ce974a58fca933a3df4e2dc2713ce54710a44a  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-d4dd07ca/guest.tar.gz

~~~~~~~~~~~~~~~~

## retirement.json

~~~~~~~~~~~~~~~~
{"request_id":"d4dd07cad9497aade571df688b4c251cd618ffd2187675173d785264ed05a948","receipt_digest":"76742a63a26bb1086a3c2dd59b14d8fdd3644955f3b172ac6d600eb1c094c0f2","retired_at":"2026-09-22T01:26:57.417313Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

~~~~~~~~~~~~~~~~

## publication.json

~~~~~~~~~~~~~~~~
{"receipt_digest":"sha256:76742a63a26bb1086a3c2dd59b14d8fdd3644955f3b172ac6d600eb1c094c0f2","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"d4dd07cad9497aade571df688b4c251cd618ffd2187675173d785264ed05a948","sha":"e52b6ee55e54a7b7f664aff18adea4c3df31c250","state":"PUBLISHED"}

~~~~~~~~~~~~~~~~

## published-ref.json

~~~~~~~~~~~~~~~~
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"e52b6ee55e54a7b7f664aff18adea4c3df31c250","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/e52b6ee55e54a7b7f664aff18adea4c3df31c250"}}
~~~~~~~~~~~~~~~~

## pr-readback.json

~~~~~~~~~~~~~~~~
{"url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/138","id":4591142025,"node_id":"PR_kwDOTyiKvc8AAAABEadEiQ","html_url":"https://github.com/rodriveracom/zero-employee/pull/138","diff_url":"https://github.com/rodriveracom/zero-employee/pull/138.diff","patch_url":"https://github.com/rodriveracom/zero-employee/pull/138.patch","issue_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/138","number":138,"state":"open","locked":false,"title":"Prepare durable worker custody, reviews, and work history (#717/#719)","user":{"login":"matorclawson","id":261499607,"node_id":"U_kgDOD5Yq1w","avatar_url":"https://avatars.githubusercontent.com/u/261499607?v=4","gravatar_id":"","url":"https://api.github.com/users/matorclawson","html_url":"https://github.com/matorclawson","followers_url":"https://api.github.com/users/matorclawson/followers","following_url":"https://api.github.com/users/matorclawson/following{/other_user}","gists_url":"https://api.github.com/users/matorclawson/gists{/gist_id}","starred_url":"https://api.github.com/users/matorclawson/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/matorclawson/subscriptions","organizations_url":"https://api.github.com/users/matorclawson/orgs","repos_url":"https://api.github.com/users/matorclawson/repos","events_url":"https://api.github.com/users/matorclawson/events{/privacy}","received_events_url":"https://api.github.com/users/matorclawson/received_events","type":"User","user_view_type":"public","site_admin":false},"body":"This draft prepares runtime custody, review execution and work-ledger changes for [#717](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717) and [#719](https://github.com/rodriveracom/org-zeroemployeeorg/issues/719). Both issues still have implementation and operational acceptance work; this branch does not activate production controllers, workers or owners.\n\nReview execution binds the exact source, comparison base, policy, model and prompt to retained attempts, execution ownership and findings. Informational publication retains intent and reconciles unknown outcomes without automatically repeating a model call or POST. Worker custody, generation fencing, supervised holds and receipt-bound retirement preserve unresolved obligations. Context-ledger summaries and cursors retain exact-source, bounded validation. These primitives do not yet establish the full A1–A12 review scheduler, panels, costs or author-fix loop.\n\nThe work ledger appends immutable SOW and message records to a privately configured organization Git checkout. Managed-peer, endpoint, binding/session, packet and held-ownership checks supply attribution and lane scope. Durable intents, private indexes and compare-and-swap refs preserve retries and unrelated work. Bounded metadata/document reads validate complete referenced history and retain a disclosure audit, including permitted cross-lane reads. Runtime SOW updates preserve original prose and separate event continuity from SOW ancestry. Fresh clones remain readable without GitHub.\n\n`ledger.ask` retains its canonical source authorization and appends an unresolved question. `ledger.rule` requires the organization Architect's exact request/question grant and commits the answer plus SOW closure as one replayable two-record transaction. History validation requires ordered membership, exact request hash, expected closure and one introducing commit. Recovery fixtures cover real child-process exits around durable publication boundaries, duplicate and competing answers, and offline reconstruction. `ledger.rulings` identifies the original request for each unchanged open question, ordered by request sequence; copied SOW rows do not reissue requests.\n\nPinned source mappings and an optional exact Architect endpoint drive supervised delivery. Historical source authorization survives source-session closure. The runtime retains the destination packet/session/original claim and derives one stable lifecycle command, independently verified at admission and immediately before provider injection. Unresolved commands block new ruling dispatch to that endpoint. Unknown outcomes retain the original obligation rather than triggering another injection. Provider receipt polling defers through an active driver transition and rechecks session/turn afterward; dispatch remains fenced.\n\nCompletion discovers retained delivery intents even after answered questions leave the pending view. It requires the exact accepted provider receipt, one injection, unchanged claimed process incarnation, historical source authorization and private local answer provenance. A retained finalization intent precedes release of the original epoch-1 claim. Replay accepts only its own exact epoch-2 release; later ownership, foreign releases and changed evidence refuse. Controlled provider fixtures exercise actual ask/read/answer/receipt flow, receipt without answer, and answer without receipt. Storage fixtures terminate child processes after intent, release and receipt, then run competing recovery processes. These are not full daemon, native or power-loss acceptance tests.\n\nRuling diagnostics retain an immutable sequence and previous-record digest, original request scope, fixed stage codes, command/evidence digests and observation timestamp. Consecutive unchanged observations deduplicate; later recurrence remains visible. A historical identity reader verifies the original private binding record after replacement or revocation. Dedicated context-bounded locks serialize observations outside effect locks. Corrupt, aliased, incomplete or full history refuses without erasure or partial projection; the 256-record cap is an explicit limit, not long-term archival.\n\nThe completion sweep records PENDING, UNKNOWN, HELD or COMPLETED observations after independent effect checks. Pending requires matching, undispatched evidence. Shared runtime observations retain the original source project, evidence, next actor/action and an explicit retained-freshness label. The enrolled gateway filters by project and rejects unauthorized or oversized responses. Fixtures require stable diagnostics across configuration reopenings and no cross-project disclosure. A corruption fixture requires valid completion to remain governed by its independent proofs while the diagnostic error remains visible and the corrupt bytes stay untouched. Diagnostic records never authorize execution, retry, release, approval or merge.\n\nDiagnostic journal fixtures additionally exercise six independent duplicate or distinct writers and SIGKILL immediately before publication or after durable publication while the observation lock is held. Fresh processes must recover the exact chain and timestamp without duplicate records or ownership changes. Interrupted temporary-file/link substeps, full daemon restart and power loss remain separate acceptance work.\n\nValidation: exact head e52b6ee55e54a7b7f664aff18adea4c3df31c250, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PASSED on the explicitly delegated existing zeoci venue, 2026-09-22T01:10:52.199996Z–01:25:41.424098Z. The full plan passed focused transaction/ruling tests, contracts, independent-process diagnostic writers and SIGKILL recovery, provider-stall/polling repetitions, managed socket fixtures, 13 targeted race packages, six Darwin arm64 Go compilation checks and full make verify. Native rendering, full daemon restart and power-loss recovery remain unproved.\n\nRequest d4dd07cad9497aade571df688b4c251cd618ffd2187675173d785264ed05a948; plan ci-review-e52b6ee5-v1; plan digest 10158afa4abf488056186f1e6689ec664d95781cae1fd1c5906b73f8bb26a5a7. Qualified receipt verification and exact source/log digest checks passed. Source SHA-256 c33b63537e548f8b7dbe5a88e2a0b7b68e708cbf4143f5e8b286a9f88dd2669b; log SHA-256 cb993b77c4adfb3a82fcdc7aacc2bf552702fcc982fe67ed24031910b72040ca, 25,727 bytes.\n\nPost-run NTP was synchronized, the guest agent lacked CAP_SYS_TIME, and no containers remained. Archive SHA-256 10612b49f93c8ab6dd3ff92b32ce974a58fca933a3df4e2dc2713ce54710a44a; archived source, outcome and worker-log suffix matched. Qualified retirement completed 2026-09-22T01:26:57.417313Z while retaining host evidence. Receipt-bound publication returned PUBLISHED with receipt digest sha256:76742a63a26bb1086a3c2dd59b14d8fdd3644955f3b172ac6d600eb1c094c0f2. Independent remote-ref readback matched the exact head.\n\nBoth #717/#719 remain incomplete. The diagnostic fixtures cover independent writers and process death immediately before/after complete publication. Replacement during completion, corruption after proven finalization, full daemon restart, fresh and foreign-source endpoint changes, and native rendered projection still need dedicated evidence. Coordinator configuration reopen is not full daemon restart. The fixed 256-observation cap is not obligation-aware archival or decades-scale retention. Interrupted temporary publication currently refuses and retains evidence; automated recovery and archival remain open.\n\nProduction source-to-review attempt orchestration is still absent: BeginReviewAttempt, ProvisionReviewAssignment and AdmitReviewFindings have prepared admission boundaries and test callers, but no production source bridge. Full A1–A12 requirements remain, including ordered trusted observations, queued-only coalescing, project budgets, active/UNKNOWN retention, panels, costs and author-fix loops. Reusable ledger indexes, further lane/blocked/project queries, mirrors, learnings and scheduled distillation also remain.\n\nAll #717 operational/native/cutover acceptance and SOW sequencing remain in scope. No production controller/worker activation, credentials/rulesets, live owner operation, controller retry, act9, DuckTyper or new venue act is included. Linux controlled children and Darwin compilation do not prove native behavior, paid-model judgment, hostile same-UID containment or power-loss recovery. Diagnostic and ledger records never authorize execution, retry, ownership release, approval or merge.\n","created_at":"2026-09-21T11:49:55Z","updated_at":"2026-09-22T01:28:06Z","closed_at":null,"merged_at":null,"merge_commit_sha":"1a6a5c19b4354e70b181aac91c16348900042512","assignees":[],"requested_reviewers":[],"requested_teams":[],"labels":[],"milestone":null,"draft":true,"commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/138/commits","review_comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/138/comments","review_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/comments{/number}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/138/comments","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/e52b6ee55e54a7b7f664aff18adea4c3df31c250","head":{"label":"rodriveracom:principal/ci-review-reliability-20260921","ref":"principal/ci-review-reliability-20260921","sha":"e52b6ee55e54a7b7f664aff18adea4c3df31c250","user":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"repo":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments","created_at":"2026-08-08T18:37:51Z","updated_at":"2026-09-21T03:03:18Z","pushed_at":"2026-09-22T01:27:17Z","git_url":"git://github.com/rodriveracom/zero-employee.git","ssh_url":"git@github.com:rodriveracom/zero-employee.git","clone_url":"https://github.com/rodriveracom/zero-employee.git","svn_url":"https://github.com/rodriveracom/zero-employee","homepage":"https://pypi.org/project/zero-employee/","size":12263,"stargazers_count":0,"watchers_count":0,"language":"Go","has_issues":false,"has_projects":true,"has_downloads":false,"has_wiki":true,"has_pages":false,"has_discussions":false,"forks_count":0,"mirror_url":null,"archived":false,"disabled":false,"open_issues_count":2,"license":{"key":"mit","name":"MIT License","spdx_id":"MIT","url":"https://api.github.com/licenses/mit","node_id":"MDc6TGljZW5zZTEz"},"allow_forking":true,"is_template":false,"web_commit_signoff_required":false,"has_pull_requests":true,"pull_request_creation_policy":"all","topics":[],"visibility":"private","forks":0,"open_issues":2,"watchers":0,"default_branch":"main"}},"base":{"label":"rodriveracom:main","ref":"main","sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","user":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"repo":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments","created_at":"2026-08-08T18:37:51Z","updated_at":"2026-09-21T03:03:18Z","pushed_at":"2026-09-22T01:27:17Z","git_url":"git://github.com/rodriveracom/zero-employee.git","ssh_url":"git@github.com:rodriveracom/zero-employee.git","clone_url":"https://github.com/rodriveracom/zero-employee.git","svn_url":"https://github.com/rodriveracom/zero-employee","homepage":"https://pypi.org/project/zero-employee/","size":12263,"stargazers_count":0,"watchers_count":0,"language":"Go","has_issues":false,"has_projects":true,"has_downloads":false,"has_wiki":true,"has_pages":false,"has_discussions":false,"forks_count":0,"mirror_url":null,"archived":false,"disabled":false,"open_issues_count":2,"license":{"key":"mit","name":"MIT License","spdx_id":"MIT","url":"https://api.github.com/licenses/mit","node_id":"MDc6TGljZW5zZTEz"},"allow_forking":true,"is_template":false,"web_commit_signoff_required":false,"has_pull_requests":true,"pull_request_creation_policy":"all","topics":[],"visibility":"private","forks":0,"open_issues":2,"watchers":0,"default_branch":"main"}},"_links":{"self":{"href":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/138"},"html":{"href":"https://github.com/rodriveracom/zero-employee/pull/138"},"issue":{"href":"https://api.github.com/repos/rodriveracom/zero-employee/issues/138"},"comments":{"href":"https://api.github.com/repos/rodriveracom/zero-employee/issues/138/comments"},"review_comments":{"href":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/138/comments"},"review_comment":{"href":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/comments{/number}"},"commits":{"href":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/138/commits"},"statuses":{"href":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/e52b6ee55e54a7b7f664aff18adea4c3df31c250"}},"author_association":"COLLABORATOR","auto_merge":null,"assignee":null,"active_lock_reason":null,"merged":false,"mergeable":true,"rebaseable":false,"mergeable_state":"blocked","merged_by":null,"comments":0,"review_comments":0,"maintainer_can_modify":false,"commits":232,"additions":38894,"deletions":361,"changed_files":361}
~~~~~~~~~~~~~~~~

## github-status.json

~~~~~~~~~~~~~~~~
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/e52b6ee55e54a7b7f664aff18adea4c3df31c250","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54631814561,"node_id":"SC_kwDOTyiKvc8AAAAMuE9VoQ","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/78/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T01:27:55Z","updated_at":"2026-09-22T01:27:55Z"}],"sha":"e52b6ee55e54a7b7f664aff18adea4c3df31c250","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/e52b6ee55e54a7b7f664aff18adea4c3df31c250","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/e52b6ee55e54a7b7f664aff18adea4c3df31c250/status"}
~~~~~~~~~~~~~~~~

## github-check-runs.json

~~~~~~~~~~~~~~~~
{"total_count":0,"check_runs":[]}
~~~~~~~~~~~~~~~~

## controller-held.json

~~~~~~~~~~~~~~~~
{"reason":"ci.github_source_observation_changed","state":"BLOCKED"}
~~~~~~~~~~~~~~~~
