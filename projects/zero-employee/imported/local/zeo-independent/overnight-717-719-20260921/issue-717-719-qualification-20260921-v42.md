# #717/#719 qualification and publication checkpoint v42

Exact head: 71ee022f571069bfb5dd20339ffdb3652b06dba2. PR: https://github.com/rodriveracom/zero-employee/pull/138

Existing-zeoci qualification and receipt-bound publication were explicitly delegated by the operator. No reserved live activation or controller retry was performed. Both issues remain incomplete. Woodpecker80 is pending at publication readback; previous Woodpecker79 failed.


## implementation-notes.md

~~~~~~~~~~~~~~~~
This source checkpoint combines the explicit source-to-review-job admission bridge, its qualification fixes, and bounded ruling-completion recovery changes. It is not yet qualified or published.

The first failed admission qualification (4e1) exposed the strict grant reader's deliberately masked absence error. e673 distinguishes actual entry absence from corrupt or aliased retained authority. Its qualification exposed fixture paths aimed at the coordinator root rather than lifecycle.Store.Root. 07d775be fixes those paths; its running qualification has passed occupancy and source-admission tests. Retained failed receipts and archives remain under qualification-4e1e11c6 and qualification-e673ec97.

Woodpecker79 on published19a failed all three five-second completion passes. fe0e46e7 removes a duplicate complete-history scan inside one locked answer proof. The same validated index reconstructs the receipt before closing; no proof or index survives an authority guard. Existing strict intent, receipt, session, parent and history checks remain. New tests must reject invalid current history after a previously successful answer proof. Five focused automatic-completion repetitions have passed on07d, but that does not prove Woodpecker's failure resolved.

f0d66bd5 resumes finalization from the first missing stage. Retained intent, exact own release and completed receipt are validated under the existing locks. Every new write requires fresh independent proof; completed replay also requires fresh proof. Tests expire the third proof check of each pass and require exact durable progression intent -> release -> receipt, retaining the same finalization identity and the original epoch1/exact epoch2 ownership boundaries.

71ee022f preserves the custody and durability checks previously supplied by replaying the immutable writes. A decoded ownership census does not establish safe release-file custody. Retained stages use exact canonical bytes, nofollow, regular file,0600, current UID,nlink1, file synchronization and parent-directory synchronization before skipping any stage. Tests reject symlink, hardlink,0644 and extra-newline release entries even after a successful finalization. These storage tests use a stub verifier and do not qualify full daemon or power-loss recovery.

The next full plan adds focused TestRulingFinalization race tests before the existing occupancy/admission/automatic-completion and complete gate. Run only after the current07d job reaches a terminal state, evidence is verified and archived, guest retirement completes, capacity/clock checks pass, and the primary qualification checkout is fast-forwarded to this exact head. No receipt for07d may publish71ee. No current-head App attestation or controller retry is included. No production settings or reserved live acts have been changed.

All remaining #717/#719 scope remains open, including native/cutover acceptance, worker capacity and custody, ordered source observations and queued-only coalescing, project budgets, panels, costs, finite author-fix loops, remaining ledger queries, mirrors, learnings and distillation. Neither source admission nor completion recovery alone establishes the complete autonomous workflow.

~~~~~~~~~~~~~~~~

## validation.md

~~~~~~~~~~~~~~~~
Validation: exact head71ee022f571069bfb5dd20339ffdb3652b06dba2, base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PASSED on the explicitly delegated existing zeoci venue,2026-09-22T03:09:53.381171Z–03:27:44.150837Z. The full plan passed focused finalization recovery/custody tests, occupancy and source-admission tests, five automatic-completion race repetitions, prior focused ruling/provider/socket tests,13 race packages,six Darwin arm64 Go compilation checks and full make verify. These checks do not prove native rendering, full daemon restart, power-loss recovery or production worker containment.

Request148ca3837088fb60151298b0255160ad3ad013c94942a6e0676f7b9721d0048b; plan ci-review-71ee022f-v1 digest84dfda703113ad80dd4af9430c0a55ddf9a4d8f5516ce286d3467403e8298401. Qualified receipt verification and source/log digest and size comparisons passed. Source SHA-256378484000b9bdba832bb59e1e3af59661e09aeadc7ddc4d35504cbad2cc2d462; log SHA-2568a1bbba2372b94c1e529c61d063afd7a5fb505c94a30b6dcbcbffb954bea66ac,26522 bytes.

Post-run NTP was synchronized, the guest agent lacked CAP_SYS_TIME and no containers remained. Full guest archive SHA-2566fcdbd5581ea3e76dc849c1e67647797fd19c96e7478d9834f3d77ec8c5ea5a5; archived source,outcome0 and worker-log suffix matched. Qualified retirement completed2026-09-22T03:28:29.342713Z while retaining host evidence. Publication and its independent readbacks are recorded separately. A passing zeoci receipt does not establish success of the separate published-head Woodpecker check or current-head App attestation.

~~~~~~~~~~~~~~~~

## prior-qualification-validation.md

~~~~~~~~~~~~~~~~
Prior qualification evidence retained for this change:

- 4e1e11c68fc14205aa0400c777e13adf198b6730, request fac41985f1291e3df645a836f20b0d80b7f5c389525d6af021e86f45af703330: FAILED at first explicit admission with lifecycle.evidence_authority_required. Occupancy tests passed. The strict grant reader masks absence; e673 distinguishes genuine entry absence before using the strict retained-authority reader. Log5066 bytes SHA-256 f8ac97514779a830dc913d41a08bf079127f862853fd8455ab6953303dc5338e. External retained-fac41985 archive SHA-2569e092d708f911753737173963ca7fb3c23ab08060f167b8a3472f1f44bffd137; source/outcome1/worker-log suffix verified. Qualified retirement2026-09-22T02:36:33.744431Z.

- e673ec975657d1acde9352b2db521c8249302690, request0a73283353ca47bb272cfb3d38e0aba374a3cced22eb531125f53968ee1da3c3: FAILED2026-09-22T02:42:24.381245Z–02:46:06.133861Z. Admission created a job, but fixtures inspected/corrupted the coordinator root rather than lifecycle.Store.Root. Nine paths were corrected in07d775be. Log6078 bytes SHA-256e5fea7346f19704692d7258556edaeb837fd2cb6127300ab3dacd9663d57e7e9. External retained-0a732833 archive SHA-256ae4fc1edd4f9bb9d566153fca58607a81fcfab38d7d40c4a1f4d8354d1834642; source/outcome1/worker-log suffix verified. Qualified retirement2026-09-22T02:47:24.149582Z.

- 07d775be1d69e84c203826e0f20bffae699cf363, requestf2a0c9a5ca828b5c068178adeae0aa26158476974434fff5805326fa4ed383ff: full PASSED2026-09-22T02:48:31.930499Z–03:07:49.355346Z. Plan ci-review-07d775be-v1 digest023da9183933740f96814736c00d35a7881b6428f472d7107095bd33ef62f283; source SHA-256dbcad92ed7181f2440aff0f0c281d525cbdf26a5152c814ee3bded6d0e761182; log26382 bytes SHA-256d66a71deb240df11fb1f0650589c4d88f4fcfbed4c3a446dd0ecb6b3b7c6c174. Includes focused admission and five automatic-completion race repetitions,13 race packages,six Darwin compilation checks and full make verify. External retained-f2a0c9a5 archive SHA-2563d098538fde1d40d0430fce468b55c3e7b54e0439b129511d473d556c50c837f; source/outcome0/worker-log suffix verified. Post-run NTP synchronized, guest agent without CAP_SYS_TIME, no containers remaining. Qualified retirement2026-09-22T03:08:59.266435Z. This head was not published, allowing qualification of the additional finalization recovery fixes before the next publication.

Each receipt was verified with the qualified CLI and source/log digests and size matched. Host request evidence and per-head packets remain retained. None of these receipts qualifies71ee022f or proves native behavior. Separate published19a Woodpecker79 failure remains open until an actual replacement-head check succeeds; its authenticated log is retained in qualification-e673ec97/woodpecker-79-log.json and woodpecker-79.log.

~~~~~~~~~~~~~~~~

## remaining.md

~~~~~~~~~~~~~~~~
Both #717 and #719 remain incomplete. Exact-source admission now has production callers for attempt creation, non-resuming occupancy initialization and explicit grant/job/resource admission. Worker startup, qualified production capacity and custody, ordered source observations, queued-only coalescing, project budgets, panels, costs and author-fix loops remain. A protected startup map is not a complete autonomous review scheduler; source input alone cannot mint execution authority. The experimental CanaryCapacity implementation is not production containment or all-consumer capacity qualification.

Ruling diagnostics still need replacement during completion, corruption after proven finalization, full daemon restart, fresh/foreign-source endpoint changes and native rendered evidence. Configuration reopen, storage process death and bounded proof callbacks do not prove full daemon or power-loss recovery. The256-observation limit is not obligation-aware archival; interrupted temporary publication currently refuses and retains evidence. Reusable ledger indexes, further queries, mirrors, learnings and scheduled distillation remain. Reusing an index within one locked proof is not a persistent index or retention implementation.

All #717 operational/native/cutover acceptance and SOW sequencing remain in scope. No production controller/worker activation, credentials/rulesets, live owner operation, controller retry, act9, DuckTyper or new venue act is included. No current-head App attestation is claimed. The published-head Woodpecker failure requires an actual successful check on the replacement head; a zeoci receipt alone does not resolve that separate check. Diagnostic and ledger facts never authorize execution, retry, ownership release, approval or merge.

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-71ee022f-v1",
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
{"schema":"zeo.ci-request/v1","id":"148ca3837088fb60151298b0255160ad3ad013c94942a6e0676f7b9721d0048b","plan_id":"ci-review-71ee022f-v1","plan_digest":"84dfda703113ad80dd4af9430c0a55ddf9a4d8f5516ce286d3467403e8298401","repository":"rodriveracom/zero-employee","head_sha":"71ee022f571069bfb5dd20339ffdb3652b06dba2","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"378484000b9bdba832bb59e1e3af59661e09aeadc7ddc4d35504cbad2cc2d462","generation":"reviewexecutionbridge4","created_at":"2026-09-22T03:09:19.981277Z"}

~~~~~~~~~~~~~~~~

## receipt.json

~~~~~~~~~~~~~~~~
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"148ca3837088fb60151298b0255160ad3ad013c94942a6e0676f7b9721d0048b","plan_id":"ci-review-71ee022f-v1","plan_digest":"84dfda703113ad80dd4af9430c0a55ddf9a4d8f5516ce286d3467403e8298401","repository":"rodriveracom/zero-employee","head_sha":"71ee022f571069bfb5dd20339ffdb3652b06dba2","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"378484000b9bdba832bb59e1e3af59661e09aeadc7ddc4d35504cbad2cc2d462","generation":"reviewexecutionbridge4","created_at":"2026-09-22T03:09:19.981277Z"},"plan_digest":"84dfda703113ad80dd4af9430c0a55ddf9a4d8f5516ce286d3467403e8298401","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T03:09:53.381171Z","completed_at":"2026-09-22T03:27:44.150837Z","log_digest":"8a1bbba2372b94c1e529c61d063afd7a5fb505c94a30b6dcbcbffb954bea66ac","log_bytes":26522,"signature":"oylXOT52A4eenvuTRuvmhcKwG8xubqan6g0JLZX3jur9R89CHKbvp8aPiZMYSlyzVetFZnMftb7s19L1p8JHBA=="}

~~~~~~~~~~~~~~~~

## publication.json

~~~~~~~~~~~~~~~~
{"receipt_digest":"sha256:882e2837f2dddec85f96cc37bc9109bae52b85820ffbb2b353e692a8039c0576","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"148ca3837088fb60151298b0255160ad3ad013c94942a6e0676f7b9721d0048b","sha":"71ee022f571069bfb5dd20339ffdb3652b06dba2","state":"PUBLISHED"}

~~~~~~~~~~~~~~~~

## host-capacity.txt

~~~~~~~~~~~~~~~~
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 455747732   3430512   100%    /System/Volumes/Data

~~~~~~~~~~~~~~~~

## preflight.txt

~~~~~~~~~~~~~~~~
Tue Sep 22 03:08:59 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889628   1315236      94% /
/dev/vdb1         40971488 15177224  23680832      40% /var/lib/docker

~~~~~~~~~~~~~~~~

## post-clock.txt

~~~~~~~~~~~~~~~~
Tue Sep 22 03:28:29 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17971476   1233388      94% /
/dev/vdb1         40971488 15177240  23680816      40% /var/lib/docker

~~~~~~~~~~~~~~~~

## archive.sha256

~~~~~~~~~~~~~~~~
6fcdbd5581ea3e76dc849c1e67647797fd19c96e7478d9834f3d77ec8c5ea5a5  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-148ca383/guest.tar.gz

~~~~~~~~~~~~~~~~

## retirement.json

~~~~~~~~~~~~~~~~
{"request_id":"148ca3837088fb60151298b0255160ad3ad013c94942a6e0676f7b9721d0048b","receipt_digest":"882e2837f2dddec85f96cc37bc9109bae52b85820ffbb2b353e692a8039c0576","retired_at":"2026-09-22T03:28:29.342713Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

~~~~~~~~~~~~~~~~

## source-delta.diff

~~~~~~~~~~~~~~~~
diff --git a/internal/lifecycle/review_source_admission.go b/internal/lifecycle/review_source_admission.go
new file mode 100644
index 00000000..fd3b9f02
--- /dev/null
+++ b/internal/lifecycle/review_source_admission.go
@@ -0,0 +1,102 @@
+package lifecycle
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// ReviewSourceAdmission is explicit protected control-plane authority. Source
+// requests alone cannot supply it. Accounting admission does not start a worker
+// or replace its separately admitted profile and capacity venue.
+type ReviewSourceAdmission struct {
+	Grant        EvidenceGrant `json:"grant"`
+	JobID        string        `json:"job_id"`
+	GenerationID string        `json:"generation_id"`
+}
+
+func (a ReviewSourceAdmission) Validate() error {
+	g := a.Grant
+	if g.validate() != nil || g.Assignment != nil || g.Resources == nil || g.Revoked || g.MaxEffects != 1 || g.Slots.Limit != 1 || evidenceGenerationCalls(g.GenerationCalls) != 1 || g.ActorID != g.EndpointID {
+		return ErrEvidenceInvalid
+	}
+	for _, id := range []string{a.JobID, a.GenerationID} {
+		if !staffingCanonicalID(id) || len(id) > 128 {
+			return ErrEvidenceInvalid
+		}
+	}
+	return nil
+}
+
+// AdmitReviewSource connects a canonical source claim to explicit assignment
+// and job admission. Every partial stage is retained; replay uses the same
+// attempt, grant, job and generation rather than constructing a replacement.
+func (s *Store) AdmitReviewSource(workAttemptID string, admission ReviewSourceAdmission) (EvidenceTransactionReceipt, error) {
+	var zero EvidenceTransactionReceipt
+	if admission.Validate() != nil {
+		return zero, ErrEvidenceInvalid
+	}
+	g := admission.Grant
+	if seatprofile.ValidatePrivateDirectory(s.Root) != nil {
+		return zero, ErrEvidenceAuthority
+	}
+	grantDir := filepath.Join(s.Root, "evidence-grants")
+	if _, err := os.Lstat(grantDir); err == nil {
+		if seatprofile.ValidatePrivateDirectory(grantDir) != nil {
+			return zero, ErrEvidenceAuthority
+		}
+	} else if !errors.Is(err, os.ErrNotExist) {
+		return zero, ErrEvidenceAuthority
+	}
+	// The authority-sensitive reader deliberately hides absence. Probe the
+	// directory entry first; every existing entry still requires strict read.
+	if _, err := os.Lstat(filepath.Join(grantDir, g.ID+".json")); err == nil {
+		retained, err := s.readEvidenceGrant(g.ID)
+		if err != nil {
+			return zero, err
+		}
+		retained.Assignment = nil
+		if retained.Revoked || !reflect.DeepEqual(retained, g) {
+			return zero, ErrEvidenceAuthority
+		}
+	} else if !errors.Is(err, os.ErrNotExist) {
+		return zero, err
+	}
+	now := s.now()
+	if now.Before(g.IssuedAt) || !now.Before(g.ExpiresAt) {
+		return zero, ErrEvidenceAuthority
+	}
+	ep, err := s.Endpoint(g.EndpointID)
+	if err != nil || ep.OrganizationID != g.OrganizationID || ep.Generation != g.Generation || ep.State != EndpointActive || ep.Validate(now) != nil {
+		return zero, ErrEvidenceAuthority
+	}
+	if err := (OrganizationBindingVerifier{}).VerifyBinding(ep); err != nil {
+		return zero, err
+	}
+	root, err := canonicalReviewBindingRoot(ep.BindingRoot)
+	if err != nil {
+		return zero, err
+	}
+	journal := organization.Store{Root: root}
+	work, err := journal.AnalysisWorkStatusFor(g.AssignmentID)
+	if err != nil || work.Attempt.AttemptID != workAttemptID || work.Attempt.ReviewInput == nil || work.Attempt.SessionID != work.Session.SessionID {
+		return zero, ErrEvidenceAuthority
+	}
+	version := ep.BindingSchemaVersion
+	if version == 0 {
+		version = organization.SchemaVersion
+	}
+	project := organization.Project{SchemaVersion: version, OrganizationID: ep.OrganizationID, ProjectID: ep.ProjectID, Seats: ep.DeclaredSeats}
+	occupancy, err := journal.EnsureReviewOccupancy(project, workAttemptID, ep.CapsuleID, ep.ExternalSubjectID)
+	if err != nil || occupancy.State != "ACTIVE" {
+		return zero, ErrEvidenceAuthority
+	}
+	if err := s.ProvisionReviewAssignment(g); err != nil {
+		return zero, err
+	}
+	return s.AdmitReviewFindings(admission.JobID, g.ID, admission.GenerationID, ep.EndpointID, g.Resources.ProfileSHA256)
+}
diff --git a/internal/organization/review_occupancy.go b/internal/organization/review_occupancy.go
new file mode 100644
index 00000000..893cb673
--- /dev/null
+++ b/internal/organization/review_occupancy.go
@@ -0,0 +1,72 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"time"
+)
+
+// EnsureReviewOccupancy initializes the history of an already claimed review
+// attempt. It is for the trusted admission bridge, not an actor resume command.
+// Any existing occupancy is returned unchanged, including PAUSED/BLOCKED/ENDED.
+// The event grants no execution, resource, worker or publication authority.
+func (s Store) EnsureReviewOccupancy(project Project, attemptID, capsule string, subject int64) (OccupancyEvent, error) {
+	var result OccupancyEvent
+	var attempt Attempt
+	if err := s.readAnalysisWork("attempts", attemptID, &attempt); err != nil {
+		return result, err
+	}
+	if attempt.AttemptID != attemptID || attempt.Validate() != nil || attempt.ReviewInput == nil || attempt.ReviewRequestDigest == "" {
+		return result, errors.New("organization.review_occupancy_attempt_invalid")
+	}
+	permission, err := s.withGuardedCanonicalWorkSession(project, attempt.SessionID, capsule, subject, "review_occupancy", func(packet WorkPacket, session DeliverySession, guard func() error) error {
+		current, err := s.AnalysisWorkStatusFor(packet.PacketID)
+		if err != nil {
+			return err
+		}
+		if !reflect.DeepEqual(current.Attempt, attempt) || !reflect.DeepEqual(current.Session, session) || attempt.PacketID != packet.PacketID {
+			return errors.New("organization.review_occupancy_attempt_changed")
+		}
+		request, err := s.ReadReviewRequest(attemptID)
+		if err != nil || packet.ReviewAdmission == nil || !packet.ReviewAdmission.Allows(request.Input) || !reviewRequestAllowed(packet, request, attempt.ReviewRequestDigest) {
+			return errors.New("organization.review_occupancy_source_invalid")
+		}
+		if current.Occupancy.EventID != "" {
+			result = current.Occupancy
+			return guard()
+		}
+		// Missing initial history after execution admission is a reconciliation
+		// obligation, never permission to reconstruct an ACTIVE assignment.
+		for _, kind := range []string{"review-executions", "review-call-intents"} {
+			_, err := os.Lstat(filepath.Join(s.Root, "work", kind, attemptID+".json"))
+			if !errors.Is(err, os.ErrNotExist) {
+				return errors.New("organization.review_occupancy_execution_history_missing")
+			}
+		}
+		if attempt.Occupancy != "ACTIVE" {
+			return errors.New("organization.review_occupancy_initial_state_invalid")
+		}
+		now := time.Now().UTC()
+		started, err := parseRecordedTime(attempt.StartedAt)
+		if err != nil || now.Before(started) {
+			return errors.New("organization.review_occupancy_clock_invalid")
+		}
+		result = OccupancyEvent{SchemaVersion: SchemaVersion, EventID: "initial-" + attemptID, AttemptID: attemptID, State: "ACTIVE", CreatedAt: now.Format(time.RFC3339Nano), RecordedAt: now.Format(time.RFC3339Nano), NextAction: "admit separately authorized review execution", LastEvidence: attempt.ReviewRequestDigest, ExpectedCheckpointAt: now.Add(7 * time.Minute).Format(time.RFC3339Nano)}
+		// The guarded session already holds binding -> ownership. Do not call
+		// RecordOccupancy, which would acquire the ownership lock again.
+		if err := guard(); err != nil {
+			return err
+		}
+		_, err = s.writeWork("occupancy", result.EventID, result)
+		return err
+	})
+	if err != nil {
+		return OccupancyEvent{}, err
+	}
+	if permission.Decision != "AUTHORIZED" {
+		return OccupancyEvent{}, errors.New("organization.review_occupancy_refused")
+	}
+	return result, nil
+}
diff --git a/internal/organization/review_occupancy_test.go b/internal/organization/review_occupancy_test.go
new file mode 100644
index 00000000..c61db106
--- /dev/null
+++ b/internal/organization/review_occupancy_test.go
@@ -0,0 +1,142 @@
+package organization
+
+import (
+	"os"
+	"path/filepath"
+	"reflect"
+	"sync"
+	"testing"
+	"time"
+)
+
+func reviewOccupancyFixture(t *testing.T) (Store, Project, BindingEvent, Attempt) {
+	t.Helper()
+	source := reviewSourceFixture()
+	s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Time{}, &source, true)
+	claim, err := s.BeginReviewAttempt(p, ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1, SourceRequest: &source}, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil || claim.State != "CLAIMED" {
+		t.Fatal(claim, err)
+	}
+	return s, p, b, claim.Attempt
+}
+
+func TestReviewOccupancyInitializesOnceAndPreservesLaterState(t *testing.T) {
+	for _, state := range []string{"PAUSED", "BLOCKED", "ENDED"} {
+		t.Run(state, func(t *testing.T) {
+			s, p, b, attempt := reviewOccupancyFixture(t)
+			const writers = 8
+			results := make(chan OccupancyEvent, writers)
+			failures := make(chan error, writers)
+			var wg sync.WaitGroup
+			for i := 0; i < writers; i++ {
+				wg.Add(1)
+				go func() {
+					defer wg.Done()
+					event, err := (Store{Root: s.Root}).EnsureReviewOccupancy(p, attempt.AttemptID, b.CapsuleID, b.GitHubSubjectID)
+					if err != nil {
+						failures <- err
+						return
+					}
+					results <- event
+				}()
+			}
+			wg.Wait()
+			close(results)
+			close(failures)
+			for err := range failures {
+				t.Fatal(err)
+			}
+			var first OccupancyEvent
+			count := 0
+			for event := range results {
+				if count == 0 {
+					first = event
+				} else if !reflect.DeepEqual(first, event) {
+					t.Fatal("duplicate initialization changed identity")
+				}
+				count++
+			}
+			if count != writers || first.State != "ACTIVE" || first.LastEvidence != attempt.ReviewRequestDigest {
+				t.Fatal(first, count)
+			}
+			entries, err := os.ReadDir(filepath.Join(s.Root, "work", "occupancy"))
+			if err != nil || len(entries) != 1 {
+				t.Fatal("initial event count", len(entries), err)
+			}
+			later := first
+			later.EventID = "later-occupancy"
+			later.State = state
+			stamp, err := time.Parse(time.RFC3339Nano, first.RecordedAt)
+			if err != nil {
+				t.Fatal(err)
+			}
+			later.CreatedAt, later.RecordedAt = stamp.Add(time.Nanosecond).Format(time.RFC3339Nano), stamp.Add(time.Nanosecond).Format(time.RFC3339Nano)
+			if state == "BLOCKED" {
+				later.Blocker = "awaiting explicit resource authority"
+				later.ActionOwner = "runtime"
+			}
+			changed := attempt
+			changed.Occupancy = state
+			receipt, err := s.RecordOccupancy(changed, later)
+			if err != nil || receipt.Decision != "AUTHORIZED" {
+				t.Fatal(receipt, err)
+			}
+			for i := 0; i < 3; i++ {
+				got, err := (Store{Root: s.Root}).EnsureReviewOccupancy(p, attempt.AttemptID, b.CapsuleID, b.GitHubSubjectID)
+				if err != nil || !reflect.DeepEqual(got, later) {
+					t.Fatal("initialization overwrote later state", got, err)
+				}
+			}
+			entries, err = os.ReadDir(filepath.Join(s.Root, "work", "occupancy"))
+			if err != nil || len(entries) != 2 {
+				t.Fatal("replay appended an event", len(entries), err)
+			}
+			jobs, err := os.ReadDir(filepath.Join(s.Root, "work", "review-executions"))
+			if !os.IsNotExist(err) || len(jobs) != 0 {
+				t.Fatal("initialization created execution", err)
+			}
+		})
+	}
+}
+
+func TestReviewOccupancyRefusesRevokedBindingAndUnreadableHistory(t *testing.T) {
+	for _, mode := range []string{"revoked", "corrupt", "execution-history"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, b, attempt := reviewOccupancyFixture(t)
+			if mode == "revoked" {
+				revoked := b
+				revoked.EventID = "review-revoked"
+				revoked.SupersedesEventID = b.EventID
+				revoked.LeaseEpoch++
+				revoked.Revoked = true
+				revoked.RecordedAt = time.Now().UTC().Format(time.RFC3339Nano)
+				r, err := s.Bind(p, revoked)
+				if err != nil || r.Decision != "AUTHORIZED" {
+					t.Fatal(r, err)
+				}
+			} else if mode == "execution-history" {
+				dir := filepath.Join(s.Root, "work", "review-call-intents")
+				if err := os.MkdirAll(dir, 0700); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.WriteFile(filepath.Join(dir, attempt.AttemptID+".json"), []byte("{"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			} else {
+				dir := filepath.Join(s.Root, "work", "occupancy")
+				if err := os.MkdirAll(dir, 0700); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.WriteFile(filepath.Join(dir, "unreadable.json"), []byte("{"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if _, err := s.EnsureReviewOccupancy(p, attempt.AttemptID, b.CapsuleID, b.GitHubSubjectID); err == nil {
+				t.Fatal("invalid authority initialized occupancy")
+			}
+			if _, err := os.Lstat(filepath.Join(s.Root, "work", "occupancy", "initial-"+attempt.AttemptID+".json")); !os.IsNotExist(err) {
+				t.Fatal("refusal wrote occupancy", err)
+			}
+		})
+	}
+}
diff --git a/internal/organization/ruling_finalization.go b/internal/organization/ruling_finalization.go
index adc452bd..b2009f20 100644
--- a/internal/organization/ruling_finalization.go
+++ b/internal/organization/ruling_finalization.go
@@ -143,32 +143,66 @@ func (s Store) finalizeRulingDelivery(project Project, binding BindingEvent, id
 			} else if !errors.Is(completedErr, os.ErrNotExist) {
 				return completedErr
 			}
-			if err := guard(); err != nil {
-				return err
+			// Skipping a retained write must preserve the writer's exact-byte,
+			// private-file and durability checks. ownershipHead alone is only
+			// a decoded census and cannot establish custody of the release file.
+			verifyRetained := func(path string, value any) error {
+				raw, err := canonical(value)
+				if err != nil {
+					return err
+				}
+				return verifyRulingRecord(path, raw)
 			}
-			if err := s.persistRulingWork("ruling-finalization-intents", id, proposed); err != nil {
-				return err
+			if readErr == nil {
+				if err := verifyRetained(filepath.Join(s.Root, "work", "ruling-finalization-intents", id+".json"), proposed); err != nil {
+					return err
+				}
 			}
-			if after != nil {
-				after("intent")
+			if ownRelease {
+				if err := verifyRetained(filepath.Join(dir, "2.json"), proposed.Release); err != nil {
+					return err
+				}
 			}
-			if err := guard(); err != nil {
-				return err
+			if completedErr == nil {
+				if err := verifyRetained(filepath.Join(s.Root, "work", "ruling-finalizations", id+".json"), proposed); err != nil {
+					return err
+				}
 			}
-			if err := persistRulingRecord(filepath.Join(dir, "2.json"), proposed.Release); err != nil {
-				return err
+			// Retained stages were validated above under the same locks. Resume
+			// at the first missing write, so a bounded pass can make durable
+			// progress instead of repeating completed stages after every expiry.
+			if errors.Is(readErr, os.ErrNotExist) {
+				if err := guard(); err != nil {
+					return err
+				}
+				if err := s.persistRulingWork("ruling-finalization-intents", id, proposed); err != nil {
+					return err
+				}
+				if after != nil {
+					after("intent")
+				}
 			}
-			if after != nil {
-				after("release")
+			if original {
+				if err := guard(); err != nil {
+					return err
+				}
+				if err := persistRulingRecord(filepath.Join(dir, "2.json"), proposed.Release); err != nil {
+					return err
+				}
+				if after != nil {
+					after("release")
+				}
 			}
 			if err := guard(); err != nil {
 				return err
 			}
-			if err := s.persistRulingWork("ruling-finalizations", id, proposed); err != nil {
-				return err
-			}
-			if after != nil {
-				after("receipt")
+			if errors.Is(completedErr, os.ErrNotExist) {
+				if err := s.persistRulingWork("ruling-finalizations", id, proposed); err != nil {
+					return err
+				}
+				if after != nil {
+					after("receipt")
+				}
 			}
 			result = proposed
 			return nil
diff --git a/internal/organization/ruling_finalization_test.go b/internal/organization/ruling_finalization_test.go
index 4e5a6f2b..d368c23e 100644
--- a/internal/organization/ruling_finalization_test.go
+++ b/internal/organization/ruling_finalization_test.go
@@ -1,6 +1,7 @@
 package organization
 
 import (
+	"context"
 	"errors"
 	"os"
 	"path/filepath"
@@ -13,6 +14,97 @@ import (
 	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
 )
 
+func TestRulingFinalizationMakesProgressAcrossBoundedProofPasses(t *testing.T) {
+	s, p, b, delivery, proof := rulingFinalizationFixture(t)
+	var retained RulingFinalization
+	for pass, stage := range []string{"intent", "release", "receipt"} {
+		calls := 0
+		var writes []string
+		got, err := s.finalizeRulingDelivery(p, b, delivery.ID, proof, func() error {
+			calls++
+			if calls > 2 {
+				return context.DeadlineExceeded
+			}
+			return nil
+		}, func(at string) { writes = append(writes, at) })
+		if !reflect.DeepEqual(writes, []string{stage}) {
+			t.Fatal("bounded recovery did not advance one exact stage", pass, writes, err)
+		}
+		if pass < 2 {
+			if !errors.Is(err, context.DeadlineExceeded) || !reflect.DeepEqual(got, RulingFinalization{}) {
+				t.Fatal("partial progress reported complete", got, err)
+			}
+		} else if err != nil || !reflect.DeepEqual(got, retained) {
+			t.Fatal("bounded passes failed to retain exact finalization", got, err)
+		}
+		var intent RulingFinalization
+		if err := s.readRulingWork("ruling-finalization-intents", delivery.ID, &intent); err != nil {
+			t.Fatal(err)
+		}
+		if pass == 0 {
+			retained = intent
+		} else if !reflect.DeepEqual(intent, retained) {
+			t.Fatal("recovery changed its retained proof")
+		}
+		head, present, err := s.OwnershipStatusFor(delivery.Packet.OwnershipKey)
+		want := rulingDeliveryClaim(delivery)
+		if pass > 0 {
+			want = retained.Release
+		}
+		if err != nil || !present || !reflect.DeepEqual(head, want) {
+			t.Fatal("bounded recovery crossed wrong ownership boundary", head, err)
+		}
+	}
+	_, err := s.FinalizeRulingDelivery(p, b, delivery.ID, proof, func() error { return context.DeadlineExceeded })
+	if !errors.Is(err, context.DeadlineExceeded) {
+		t.Fatal("retained receipt bypassed current proof", err)
+	}
+}
+
+func TestRulingFinalizationRecoveryRequiresPrivateExactRelease(t *testing.T) {
+	for _, mode := range []string{"symlink", "hardlink", "public", "noncanonical"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, b, delivery, proof := rulingFinalizationFixture(t)
+			if _, err := s.FinalizeRulingDelivery(p, b, delivery.ID, proof, func() error { return nil }); err != nil {
+				t.Fatal(err)
+			}
+			dir, err := s.ownershipClaimsDir(delivery.Packet.OwnershipKey)
+			if err != nil {
+				t.Fatal(err)
+			}
+			path := filepath.Join(dir, "2.json")
+			raw, err := os.ReadFile(path)
+			if err != nil {
+				t.Fatal(err)
+			}
+			switch mode {
+			case "symlink":
+				saved := filepath.Join(t.TempDir(), "release")
+				if os.Rename(path, saved) != nil || os.Symlink(saved, path) != nil {
+					t.Fatal("alias fixture")
+				}
+			case "hardlink":
+				if err := os.Link(path, filepath.Join(t.TempDir(), "release")); err != nil {
+					t.Fatal(err)
+				}
+			case "public":
+				if err := os.Chmod(path, 0644); err != nil {
+					t.Fatal(err)
+				}
+			case "noncanonical":
+				if err := os.WriteFile(path, append(raw, '\n'), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			var writes []string
+			got, err := s.finalizeRulingDelivery(p, b, delivery.ID, proof, func() error { return nil }, func(at string) { writes = append(writes, at) })
+			if err == nil || !reflect.DeepEqual(got, RulingFinalization{}) || len(writes) != 0 {
+				t.Fatal("retained completion bypassed release custody", got, writes, err)
+			}
+		})
+	}
+}
+
 // The callback stands in for independent runtime proof verification in these
 // storage tests. It is not evidence of provider completion or service wiring.
 func rulingFinalizationFixture(t *testing.T) (Store, Project, BindingEvent, RulingDelivery, RulingCompletion) {
@@ -49,10 +141,23 @@ func TestRulingFinalizationRetainsExactReleaseAcrossInterruptions(t *testing.T)
 				t.Fatal(err)
 			}
 			for i := 0; i < 2; i++ {
-				got, err := s.FinalizeRulingDelivery(p, b, delivery.ID, proof, func() error { return nil })
+				var writes []string
+				got, err := s.finalizeRulingDelivery(p, b, delivery.ID, proof, func() error { return nil }, func(at string) { writes = append(writes, at) })
 				if err != nil || !reflect.DeepEqual(got, intent) {
 					t.Fatal("finalization identity changed", err)
 				}
+				var wantWrites []string
+				if i == 0 {
+					switch stage {
+					case "intent":
+						wantWrites = []string{"release", "receipt"}
+					case "release":
+						wantWrites = []string{"receipt"}
+					}
+				}
+				if !reflect.DeepEqual(writes, wantWrites) {
+					t.Fatal("recovery repeated a retained stage", writes, wantWrites)
+				}
 			}
 			head, present, err := s.OwnershipStatusFor(delivery.Packet.OwnershipKey)
 			if err != nil || !present || !reflect.DeepEqual(head, intent.Release) || head.Epoch != 2 || head.State != OwnershipReleased {
diff --git a/internal/service/review_source.go b/internal/service/review_source.go
index 19873044..76807bf1 100644
--- a/internal/service/review_source.go
+++ b/internal/service/review_source.go
@@ -18,14 +18,16 @@ import (
 )
 
 // Protected startup supplies exact source bytes and an existing admitted
-// session. This map cannot create packets, bindings, execution grants or jobs.
-// It is not a current-head observer or a pre-dispatch coalescing queue.
+// session. Optional explicit admission adds protected grant/job authority;
+// source bytes alone never supply it. Neither form creates packets or bindings.
+// This is not a current-head observer or a pre-dispatch coalescing queue.
 type reviewSource struct {
-	EndpointID string                 `json:"endpoint_id"`
-	SessionID  string                 `json:"session_id"`
-	Generation uint64                 `json:"generation"`
-	Supersedes string                 `json:"supersedes,omitempty"`
-	Request    reviewartifact.Request `json:"request"`
+	Admission  *lifecycle.ReviewSourceAdmission `json:"admission,omitempty"`
+	EndpointID string                           `json:"endpoint_id"`
+	SessionID  string                           `json:"session_id"`
+	Generation uint64                           `json:"generation"`
+	Supersedes string                           `json:"supersedes,omitempty"`
+	Request    reviewartifact.Request           `json:"request"`
 }
 
 type reviewSourceConfig struct {
@@ -67,7 +69,14 @@ func (c *Coordinator) loadReviewSources() error {
 		return errReviewSource
 	}
 	seen := map[string]bool{}
+	jobs, grants := map[string]bool{}, map[string]bool{}
 	for _, source := range config.Sources {
+		if a := source.Admission; a != nil {
+			if a.Validate() != nil || a.Grant.EndpointID != source.EndpointID || jobs[a.JobID] || grants[a.Grant.ID] {
+				return errReviewSource
+			}
+			jobs[a.JobID], grants[a.Grant.ID] = true, true
+		}
 		key, err := source.Request.Input.Key()
 		if err != nil || domain.ValidateID(source.EndpointID, "endpoint") != nil || source.SessionID == "" || source.Generation < 1 || source.Generation > 1000 || (source.Generation > 1 && source.Supersedes == "") {
 			return errReviewSource
@@ -89,7 +98,8 @@ func (c *Coordinator) loadReviewSources() error {
 
 // Each pass considers one configured source, including after an earlier source
 // was refused. The cursor is disposable; exact claims are durable and replay
-// through BeginReviewAttempt. Claiming does not dispatch or reserve resources.
+// through BeginReviewAttempt. Source-only claiming neither dispatches nor
+// reserves resources. Explicit admission separately fences job/accounting writes.
 func (c *Coordinator) claimReviewSource(ctx context.Context) error {
 	c.reviewSourceMu.Lock()
 	defer c.reviewSourceMu.Unlock()
@@ -136,5 +146,18 @@ func (c *Coordinator) claimReviewSource(ctx context.Context) error {
 	if claim.Attempt.SessionID != source.SessionID || claim.Attempt.BindingEventID != ep.BindingID || claim.Attempt.ProviderSessionID != ep.ProviderSessionID {
 		return errors.New("review.source_claim_identity_changed")
 	}
+	if source.Admission != nil {
+		if source.Admission.Grant.AssignmentID != claim.Attempt.PacketID {
+			return errors.New("review.source_assignment_mismatch")
+		}
+		if err := ctx.Err(); err != nil {
+			return err
+		}
+		if _, err := c.readPinnedReviewSources(); err != nil {
+			return err
+		}
+		_, err := c.lifecycle.Store.AdmitReviewSource(claim.Attempt.AttemptID, *source.Admission)
+		return err
+	}
 	return nil
 }
diff --git a/internal/service/review_source_test.go b/internal/service/review_source_test.go
index f651e839..910c3665 100644
--- a/internal/service/review_source_test.go
+++ b/internal/service/review_source_test.go
@@ -130,7 +130,7 @@ func TestReviewSourceClaimReopensWithoutExecution(t *testing.T) {
 	if first.SessionID != "session-review" || first.ReviewInput == nil || *first.ReviewInput != f.config.Sources[0].Request.Input {
 		t.Fatal("wrong attribution", first)
 	}
-	for _, path := range []string{filepath.Join(f.c.RuntimeRoot, "evidence-work-state.json"), filepath.Join(f.c.RuntimeRoot, "evidence-grants"), filepath.Join(f.journal.Root, "work", "review-executions"), filepath.Join(f.journal.Root, "work", "review-call-intents")} {
+	for _, path := range []string{filepath.Join(f.c.lifecycle.Store.Root, "evidence-work-state.json"), filepath.Join(f.c.lifecycle.Store.Root, "evidence-grants"), filepath.Join(f.journal.Root, "work", "review-executions"), filepath.Join(f.journal.Root, "work", "review-call-intents")} {
 		if _, err := os.Lstat(path); !os.IsNotExist(err) {
 			t.Fatal("source claim created execution state", path, err)
 		}
@@ -256,3 +256,179 @@ func TestReviewSourceConfigurationRejectsUntrustedFile(t *testing.T) {
 		})
 	}
 }
+
+func reviewSourceAdmissionFixture(t *testing.T) reviewSourceFixture {
+	t.Helper()
+	f := newReviewSourceFixture(t)
+	source := &f.config.Sources[0]
+	ep, err := f.c.lifecycle.Store.Endpoint(source.EndpointID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	envelope := func(unit lifecycle.StaffingResourceUnit, limit int64) lifecycle.StaffingResourceEnvelope {
+		return lifecycle.StaffingResourceEnvelope{Key: lifecycle.StaffingResourceKey{OrganizationID: ep.OrganizationID, PoolID: "review-pool", ConstraintID: string(unit), Unit: unit, WindowID: "runtime"}, Mode: lifecycle.StaffingResourceBounded, Limit: limit, AuthorizedOrganizations: []string{ep.OrganizationID}, GrantReferences: []string{"review-grant"}}
+	}
+	now := time.Now().UTC()
+	source.Admission = &lifecycle.ReviewSourceAdmission{JobID: "review-job", GenerationID: "generation-one", Grant: lifecycle.EvidenceGrant{ID: "review-grant", ActorID: ep.EndpointID, WorkerID: "review-worker", RecoveryID: "review-recovery", OrganizationID: ep.OrganizationID, AssignmentID: f.packet.PacketID, EndpointID: ep.EndpointID, Generation: ep.Generation, IssuedAt: now.Add(-time.Minute), ExpiresAt: now.Add(time.Hour), RecoveryExpiresAt: now.Add(2 * time.Hour), MaxEffects: 1, GenerationCalls: 1, Slots: envelope(lifecycle.StaffingConcurrency, 1), Resources: &lifecycle.EvidenceResourceGrant{ProfileSHA256: strings.Repeat("b", 64), Memory: envelope(lifecycle.StaffingMemoryBytes, 8<<30), MemoryBytes: 8 << 30, Context: envelope(lifecycle.StaffingContextTokens, 8192), ContextTokens: 8192}}}
+	reloadReviewSourceFixture(t, &f)
+	return f
+}
+
+func reloadReviewSourceFixture(t *testing.T, f *reviewSourceFixture) {
+	t.Helper()
+	path, digest := reviewSourceConfigFile(t, f.c.ReviewSourcesPath, f.config)
+	f.c = &Coordinator{RuntimeRoot: f.c.RuntimeRoot, ReviewSourcesPath: path, ReviewSourcesSHA256: digest, lifecycle: f.c.lifecycle}
+	if err := f.c.loadReviewSources(); err != nil {
+		t.Fatal(err)
+	}
+}
+
+func TestReviewSourceAdmissionRetainsOneJobAndAccountingAcrossReload(t *testing.T) {
+	f := reviewSourceAdmissionFixture(t)
+	var before []byte
+	for i := 0; i < 4; i++ {
+		if err := f.c.claimReviewSource(context.Background()); err != nil {
+			t.Fatal("explicit source admission", err)
+		}
+		jobs, err := f.c.lifecycle.Store.EvidenceJobs()
+		if err != nil || len(jobs) != 1 {
+			t.Fatal("job count", jobs, err)
+		}
+		job := jobs["review-job"]
+		if job.Capability != lifecycle.ReviewFindingsCapability || job.Ownership == nil || job.Ownership.AttemptID != "generation-one" || job.Ownership.Engine != nil || job.Ownership.Launcher != nil {
+			t.Fatal("wrong admitted job or invented worker", job)
+		}
+		raw, err := os.ReadFile(filepath.Join(f.c.lifecycle.Store.Root, "evidence-work-state.json"))
+		if err != nil {
+			t.Fatal(err)
+		}
+		if i == 0 {
+			before = raw
+		} else if string(raw) != string(before) {
+			t.Fatal("replay changed job, receipt or accounting")
+		}
+		if len(reviewSourceAttempts(t, f)) != 1 {
+			t.Fatal("replay duplicated attempt")
+		}
+		reloadReviewSourceFixture(t, &f)
+	}
+	f.config.Sources[0].Admission.JobID = "replacement-job"
+	reloadReviewSourceFixture(t, &f)
+	if err := f.c.claimReviewSource(context.Background()); err == nil {
+		t.Fatal("replacement execution admitted")
+	}
+	after, err := os.ReadFile(filepath.Join(f.c.lifecycle.Store.Root, "evidence-work-state.json"))
+	if err != nil || string(before) != string(after) {
+		t.Fatal("replacement changed accounting", err)
+	}
+}
+
+func TestReviewSourceAdmissionDoesNotResumeBlockedWork(t *testing.T) {
+	f := reviewSourceAdmissionFixture(t)
+	if err := f.c.claimReviewSource(context.Background()); err != nil {
+		t.Fatal(err)
+	}
+	before, err := os.ReadFile(filepath.Join(f.c.lifecycle.Store.Root, "evidence-work-state.json"))
+	if err != nil {
+		t.Fatal(err)
+	}
+	work, err := f.journal.AnalysisWorkStatusFor(f.packet.PacketID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	paused := work.Occupancy
+	paused.EventID = "paused-review"
+	paused.State = "PAUSED"
+	paused.RecordedAt = time.Now().UTC().Add(time.Second).Format(time.RFC3339Nano)
+	attempt := work.Attempt
+	attempt.Occupancy = "PAUSED"
+	r, err := f.journal.RecordOccupancy(attempt, paused)
+	if err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal(r, err)
+	}
+	if err := f.c.claimReviewSource(context.Background()); err == nil {
+		t.Fatal("source admission resumed paused work")
+	}
+	current, err := f.journal.AnalysisWorkStatusFor(f.packet.PacketID)
+	if err != nil || !reflect.DeepEqual(current.Occupancy, paused) {
+		t.Fatal("paused history changed", err)
+	}
+	after, err := os.ReadFile(filepath.Join(f.c.lifecycle.Store.Root, "evidence-work-state.json"))
+	if err != nil || string(before) != string(after) {
+		t.Fatal("paused refusal changed accounting", err)
+	}
+}
+
+func TestReviewSourceAdmissionCannotReconstructUnknownCall(t *testing.T) {
+	f := reviewSourceAdmissionFixture(t)
+	if err := f.c.claimReviewSource(context.Background()); err != nil {
+		t.Fatal(err)
+	}
+	work, err := f.journal.AnalysisWorkStatusFor(f.packet.PacketID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	dir := filepath.Join(f.journal.Root, "work", "review-call-intents")
+	if err := os.MkdirAll(dir, 0700); err != nil {
+		t.Fatal(err)
+	}
+	path := filepath.Join(dir, work.Attempt.AttemptID+".json")
+	if err := os.WriteFile(path, []byte("{"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	aggregate := filepath.Join(f.c.lifecycle.Store.Root, "evidence-work-state.json")
+	if err := os.Remove(aggregate); err != nil {
+		t.Fatal(err)
+	}
+	reloadReviewSourceFixture(t, &f)
+	if err := f.c.claimReviewSource(context.Background()); err == nil {
+		t.Fatal("unknown call reconstructed accounting")
+	}
+	if _, err := os.Lstat(aggregate); !os.IsNotExist(err) {
+		t.Fatal("refusal recreated local state", err)
+	}
+	retained, err := os.ReadFile(path)
+	if err != nil || string(retained) != "{" {
+		t.Fatal("unknown intent changed", err)
+	}
+}
+
+func TestReviewSourceAdmissionRefusesInvalidRetainedGrantBeforeOccupancy(t *testing.T) {
+	for _, mode := range []string{"corrupt", "dangling", "parent-alias"} {
+		t.Run(mode, func(t *testing.T) {
+			f := reviewSourceAdmissionFixture(t)
+			dir := filepath.Join(f.c.lifecycle.Store.Root, "evidence-grants")
+			if mode == "parent-alias" {
+				target := filepath.Join(f.c.lifecycle.Store.Root, "other-grants")
+				if err := os.Mkdir(target, 0700); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.Symlink(target, dir); err != nil {
+					t.Fatal(err)
+				}
+			} else {
+				if err := os.Mkdir(dir, 0700); err != nil {
+					t.Fatal(err)
+				}
+				path := filepath.Join(dir, f.config.Sources[0].Admission.Grant.ID+".json")
+				if mode == "dangling" {
+					if err := os.Symlink(filepath.Join(dir, "absent.json"), path); err != nil {
+						t.Fatal(err)
+					}
+				} else if err := os.WriteFile(path, []byte("{"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if err := f.c.claimReviewSource(context.Background()); err == nil {
+				t.Fatal("invalid retained grant admitted")
+			}
+			entries, err := os.ReadDir(filepath.Join(f.journal.Root, "work", "occupancy"))
+			if !os.IsNotExist(err) || len(entries) != 0 {
+				t.Fatal("invalid grant initialized occupancy", entries, err)
+			}
+			if _, err := os.Lstat(filepath.Join(f.c.lifecycle.Store.Root, "evidence-work-state.json")); !os.IsNotExist(err) {
+				t.Fatal("invalid grant created accounting", err)
+			}
+		})
+	}
+}
diff --git a/internal/workledger/ruling_answer_origin.go b/internal/workledger/ruling_answer_origin.go
index 708137a1..189ac6dc 100644
--- a/internal/workledger/ruling_answer_origin.go
+++ b/internal/workledger/ruling_answer_origin.go
@@ -47,6 +47,7 @@ func (s *GitStore) ReadRulingAnswerOrigin(ctx context.Context, target PendingRul
 		return RulingAnswerOrigin{}, err
 	}
 	var answer *Record
+	var committed *BatchAppendReceipt
 	_, _, err = s.withLaneIndex(ctx, head, target.Request.Scope, func(db *sql.DB, _ int64) (*Record, *Record, error) {
 		rows, err := db.QueryContext(ctx, `SELECT path FROM records WHERE kind='ruling' ORDER BY seq`)
 		if err != nil {
@@ -90,7 +91,19 @@ func (s *GitStore) ReadRulingAnswerOrigin(ctx context.Context, target PendingRul
 			}
 			answer = &record
 		}
-		return nil, nil, rows.Err()
+		if err := rows.Err(); err != nil {
+			return nil, nil, err
+		}
+		// Release the single SQL connection before reconstructing the receipt
+		// from this same fully validated history snapshot.
+		if err := rows.Close(); err != nil {
+			return nil, nil, err
+		}
+		if answer == nil {
+			return nil, nil, ErrOperationConflict
+		}
+		committed, err = s.rulingReceiptFromValidatedIndex(ctx, head, target.Request.Scope, db, answer.Envelope.Transaction.OperationID, answer.Envelope.RequestDigest)
+		return nil, nil, err
 	})
 	if err != nil {
 		return RulingAnswerOrigin{}, err
@@ -124,8 +137,7 @@ func (s *GitStore) ReadRulingAnswerOrigin(ctx context.Context, target PendingRul
 	if err != nil || !bytes.Equal(raw, canonical) {
 		return RulingAnswerOrigin{}, ErrStore
 	}
-	committed, err := s.rulingReceiptFromHistory(ctx, head, intent.Scope, operation, intent.RequestDigest)
-	if err != nil || committed == nil || !reflect.DeepEqual(*committed, receipt) {
+	if committed == nil || !reflect.DeepEqual(*committed, receipt) {
 		return RulingAnswerOrigin{}, ErrStore
 	}
 	parent, err := s.run(ctx, nil, nil, 4096, "rev-parse", receipt.Commit+"^")
diff --git a/internal/workledger/ruling_answer_origin_test.go b/internal/workledger/ruling_answer_origin_test.go
index 9068d4bc..a65ed1aa 100644
--- a/internal/workledger/ruling_answer_origin_test.go
+++ b/internal/workledger/ruling_answer_origin_test.go
@@ -146,3 +146,37 @@ func TestRulingAnswerOriginRefusesChangedOrIncompleteEvidence(t *testing.T) {
 		})
 	}
 }
+
+func TestRulingAnswerOriginRevalidatesHistoryAfterSuccessfulRead(t *testing.T) {
+	for _, mode := range []string{"missing-closure", "corrupt-charter"} {
+		t.Run(mode, func(t *testing.T) {
+			s, target, receipt := completedRulingOriginFixture(t)
+			ctx := context.Background()
+			if _, err := s.ReadRulingAnswerOrigin(ctx, target, "architect-answer"); err != nil {
+				t.Fatal(err)
+			}
+			page, err := s.QueryChain(ctx, target.Request.Scope, ChainQuery{Limit: 1})
+			if err != nil || len(page.Records) != 1 {
+				t.Fatal("charter fixture", err)
+			}
+			if mode == "missing-closure" {
+				storeGit(t, s.root, "rm", "--", receipt.Records[1].Path)
+			} else {
+				path := page.Records[0].RelativePath
+				if err := os.WriteFile(filepath.Join(s.root, path), []byte("corrupt history\n"), 0644); err != nil {
+					t.Fatal(err)
+				}
+				storeGit(t, s.root, "add", "--", path)
+			}
+			storeGit(t, s.root, "commit", "-m", "import invalid history after proven answer")
+			before := storeGit(t, s.root, "rev-parse", "HEAD")
+			got, err := s.ReadRulingAnswerOrigin(ctx, target, "architect-answer")
+			if err == nil || !reflect.DeepEqual(got, RulingAnswerOrigin{}) {
+				t.Fatal("prior answer proof hid invalid current history", got, err)
+			}
+			if storeGit(t, s.root, "rev-parse", "HEAD") != before || storeGit(t, s.root, "status", "--porcelain") != "" {
+				t.Fatal("proof read repaired invalid history")
+			}
+		})
+	}
+}
diff --git a/internal/workledger/ruling_append.go b/internal/workledger/ruling_append.go
index cab98262..321b1a89 100644
--- a/internal/workledger/ruling_append.go
+++ b/internal/workledger/ruling_append.go
@@ -183,44 +183,53 @@ func (s *GitStore) AppendGuardedRuling(ctx context.Context, grant RulingAdmissio
 func (s *GitStore) rulingReceiptFromHistory(ctx context.Context, head string, scope Scope, operation, want string) (*BatchAppendReceipt, error) {
 	var receipt *BatchAppendReceipt
 	_, _, err := s.withLaneIndex(ctx, head, scope, func(db *sql.DB, _ int64) (*Record, *Record, error) {
-		var single int
-		if err := db.QueryRowContext(ctx, `SELECT count(*) FROM records WHERE operation=?`, operation).Scan(&single); err != nil {
-			return nil, nil, ErrStore
-		}
-		if single != 0 {
-			return nil, nil, ErrOperationConflict
-		}
-		var records []Record
-		for ordinal := 1; ordinal <= 2; ordinal++ {
-			var path string
-			err := db.QueryRowContext(ctx, `SELECT path FROM records WHERE transaction_id=? AND ordinal=?`, operation, ordinal).Scan(&path)
-			if errors.Is(err, sql.ErrNoRows) && ordinal == 1 {
-				return nil, nil, nil
-			}
-			if err != nil {
-				return nil, nil, ErrRecord
-			}
-			data, err := s.object(ctx, head, path)
-			if err != nil {
-				return nil, nil, err
-			}
-			record, err := ReadRecord(s.root, scope, path, data)
-			if err != nil {
-				return nil, nil, err
-			}
-			if record.Envelope.RequestDigest != want {
-				return nil, nil, ErrOperationConflict
-			}
-			records = append(records, record)
-		}
-		raw, err := s.run(ctx, nil, nil, 4096, "log", "-1", "--format=%H", head, "--", records[0].RelativePath)
-		commit := strings.TrimSpace(string(raw))
-		if err != nil || !gitObjectID.MatchString(commit) {
-			return nil, nil, ErrStore
-		}
-		r := batchReceiptFor(rulingIntent{Scope: scope, Operation: SOWOperation{ID: operation}, RequestDigest: want, Records: records}, commit)
-		receipt = &r
-		return nil, nil, nil
+		var err error
+		receipt, err = s.rulingReceiptFromValidatedIndex(ctx, head, scope, db, operation, want)
+		return nil, nil, err
 	})
 	return receipt, err
 }
+
+// rulingReceiptFromValidatedIndex is used only inside a withLaneIndex callback
+// for this exact head and scope while the checkout lock remains held. It reuses
+// that invocation's complete history validation, never a retained index or a
+// proof from an earlier authority guard.
+func (s *GitStore) rulingReceiptFromValidatedIndex(ctx context.Context, head string, scope Scope, db *sql.DB, operation, want string) (*BatchAppendReceipt, error) {
+	var single int
+	if err := db.QueryRowContext(ctx, `SELECT count(*) FROM records WHERE operation=?`, operation).Scan(&single); err != nil {
+		return nil, ErrStore
+	}
+	if single != 0 {
+		return nil, ErrOperationConflict
+	}
+	var records []Record
+	for ordinal := 1; ordinal <= 2; ordinal++ {
+		var path string
+		err := db.QueryRowContext(ctx, `SELECT path FROM records WHERE transaction_id=? AND ordinal=?`, operation, ordinal).Scan(&path)
+		if errors.Is(err, sql.ErrNoRows) && ordinal == 1 {
+			return nil, nil
+		}
+		if err != nil {
+			return nil, ErrRecord
+		}
+		data, err := s.object(ctx, head, path)
+		if err != nil {
+			return nil, err
+		}
+		record, err := ReadRecord(s.root, scope, path, data)
+		if err != nil {
+			return nil, err
+		}
+		if record.Envelope.RequestDigest != want {
+			return nil, ErrOperationConflict
+		}
+		records = append(records, record)
+	}
+	raw, err := s.run(ctx, nil, nil, 4096, "log", "-1", "--format=%H", head, "--", records[0].RelativePath)
+	commit := strings.TrimSpace(string(raw))
+	if err != nil || !gitObjectID.MatchString(commit) {
+		return nil, ErrStore
+	}
+	r := batchReceiptFor(rulingIntent{Scope: scope, Operation: SOWOperation{ID: operation}, RequestDigest: want, Records: records}, commit)
+	return &r, nil
+}

~~~~~~~~~~~~~~~~

## verified-full-gate.log

~~~~~~~~~~~~~~~~
Note: switching to '71ee022f571069bfb5dd20339ffdb3652b06dba2'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "71ee022f571069bfb5dd20339ffdb3652b06dba2"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:5s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:6s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:9s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:20s] go: downloading modernc.org/libc v1.74.4
[verification:L14:26s] go: downloading modernc.org/mathutil v1.7.1
[verification:L15:26s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:26s] go: downloading modernc.org/memory v1.11.0
[verification:L17:26s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:53s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.565s
[verification:L19:54s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.172s
[verification:L20:62s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.432s
[verification:L21:131s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	68.333s
[verification:L22:179s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	46.854s
[verification:L23:179s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L24:181s] go: downloading golang.org/x/text v0.14.0
[verification:L25:288s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.344s
[verification:L26:308s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	19.753s
[verification:L27:355s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	47.057s
[verification:L28:359s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.263s
[verification:L29:361s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.373s
[verification:L30:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	53.975s
[verification:L31:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.025s
[verification:L32:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.351s
[verification:L33:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	85.739s
[verification:L34:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.117s
[verification:L35:503s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.380s
[verification:L36:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.036s
[verification:L37:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.373s
[verification:L38:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	10.590s
[verification:L39:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.110s
[verification:L40:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	43.038s
[verification:L41:565s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	72.185s
[verification:L42:565s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.078s
[verification:L43:603s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	97.006s
[verification:L44:613s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L45:629s] project registry valid
[verification:L46:629s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L47:629s]   zeo-app: PLANNED (verify-app)
[verification:L48:629s] [34mRunning Go Unit 1 gate...(B[m
[verification:L49:676s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.740s
[verification:L50:676s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.018s
[verification:L51:676s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.017s
[verification:L52:676s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.019s
[verification:L53:676s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L54:676s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L55:676s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L56:676s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.068s
[verification:L57:676s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L58:676s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.024s
[verification:L59:676s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L60:676s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.015s
[verification:L61:676s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L62:676s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.455s
[verification:L63:676s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.800s
[verification:L64:676s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.259s
[verification:L65:676s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.519s
[verification:L66:676s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.026s
[verification:L67:676s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.180s
[verification:L68:676s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.044s
[verification:L69:678s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.339s
[verification:L70:682s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.760s
[verification:L71:682s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L72:682s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.008s
[verification:L73:683s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.651s
[verification:L74:683s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L75:724s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	41.404s
[verification:L76:724s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.874s
[verification:L77:724s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.033s
[verification:L78:724s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.011s
[verification:L79:724s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.051s
[verification:L80:724s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.148s
[verification:L81:724s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.568s
[verification:L82:724s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.249s
[verification:L83:724s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	12.368s
[verification:L84:724s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.264s
[verification:L85:725s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.041s
[verification:L86:726s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.009s
[verification:L87:726s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.014s
[verification:L88:729s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.216s
[verification:L89:729s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.022s
[verification:L90:729s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.117s
[verification:L91:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
[verification:L92:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	63.572s
[verification:L93:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.366s
[verification:L94:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.031s
[verification:L95:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.311s
[verification:L96:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.005s
[verification:L97:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	47.407s
[verification:L98:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	130.130s
[verification:L99:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	3.149s
[verification:L100:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.678s
[verification:L101:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.282s
[verification:L102:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.982s
[verification:L103:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.103s
[verification:L104:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	41.784s
[verification:L105:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L106:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.441s
[verification:L107:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.019s
[verification:L108:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.033s
[verification:L109:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.097s
[verification:L110:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.065s
[verification:L111:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
[verification:L112:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.011s
[verification:L113:924s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L114:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.008s
[verification:L115:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.543s
[verification:L116:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
[verification:L117:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.702s
[verification:L118:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.068s
[verification:L119:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.209s
[verification:L120:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.042s
[verification:L121:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.650s
[verification:L122:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.393s
[verification:L123:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.421s
[verification:L124:978s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	77.773s
[verification:L125:978s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.124s
[verification:L126:978s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.964s
[verification:L127:978s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.026s
[verification:L128:978s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	5.203s
[verification:L129:978s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.073s
[verification:L130:978s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.090s
[verification:L131:978s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	19.912s
[verification:L132:978s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.485s
[verification:L133:986s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.252s
[verification:L134:1068s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	90.187s
[verification:L135:1068s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.216s
[verification:L136:1068s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	2.007s
[verification:L137:1068s] [32m=== make verify-go GREEN ===(B[m
[verification:L138:1068s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L139:1068s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L140:1068s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L141:1068s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L142:1068s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L143:1068s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L144:1068s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L145:1068s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L146:1068s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L147:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L148:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L149:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L150:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L151:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L152:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L153:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L154:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L155:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L156:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L157:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L158:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L159:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L160:1068s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L161:1068s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L162:1068s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L163:1068s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L164:1068s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L165:1068s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L166:1068s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L167:1068s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L168:1068s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L169:1068s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L170:1068s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L171:1068s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L172:1068s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L173:1068s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L174:1068s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L175:1068s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L176:1068s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L177:1068s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L178:1068s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L179:1068s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L180:1068s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L181:1068s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L182:1068s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L183:1068s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L184:1068s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L185:1068s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L186:1068s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L187:1068s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L188:1068s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L189:1068s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L190:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L191:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L192:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L193:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L194:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L195:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L196:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L197:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L198:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L199:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L200:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L201:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L202:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L203:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L204:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L205:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L206:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L207:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L208:1068s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L209:1069s] 
[verification:L210:1069s] [32m=== make verify GREEN (registry + active projects) ===(B[m


~~~~~~~~~~~~~~~~

## remote-ref.json

~~~~~~~~~~~~~~~~
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"71ee022f571069bfb5dd20339ffdb3652b06dba2","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/71ee022f571069bfb5dd20339ffdb3652b06dba2"}}
~~~~~~~~~~~~~~~~

## commit-status.json

~~~~~~~~~~~~~~~~
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/71ee022f571069bfb5dd20339ffdb3652b06dba2","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54636021635,"node_id":"SC_kwDOTyiKvc8AAAAMuI-Hgw","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/80/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T03:29:07Z","updated_at":"2026-09-22T03:29:07Z"}],"sha":"71ee022f571069bfb5dd20339ffdb3652b06dba2","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/71ee022f571069bfb5dd20339ffdb3652b06dba2","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/71ee022f571069bfb5dd20339ffdb3652b06dba2/status"}
~~~~~~~~~~~~~~~~

## check-runs.json

~~~~~~~~~~~~~~~~
{"total_count":0,"check_runs":[]}
~~~~~~~~~~~~~~~~

## pr-body.md

~~~~~~~~~~~~~~~~
This draft prepares runtime custody, review execution and work-ledger changes for [#717](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717) and [#719](https://github.com/rodriveracom/org-zeroemployeeorg/issues/719). Both issues still have implementation and operational acceptance work; this branch does not activate production controllers, workers or owners.

Review execution binds the exact source, comparison base, policy, model and prompt to retained attempts, execution ownership and findings. Informational publication retains intent and reconciles unknown outcomes without automatically repeating a model call or POST. Worker custody, generation fencing, supervised holds and receipt-bound retirement preserve unresolved obligations. Context-ledger summaries and cursors retain exact-source, bounded validation. These primitives do not yet establish the full A1–A12 review scheduler, panels, costs or author-fix loop.

The work ledger appends immutable SOW and message records to a privately configured organization Git checkout. Managed-peer, endpoint, binding/session, packet and held-ownership checks supply attribution and lane scope. Durable intents, private indexes and compare-and-swap refs preserve retries and unrelated work. Bounded metadata/document reads validate complete referenced history and retain a disclosure audit, including permitted cross-lane reads. Runtime SOW updates preserve original prose and separate event continuity from SOW ancestry. Fresh clones remain readable without GitHub.

`ledger.ask` retains its canonical source authorization and appends an unresolved question. `ledger.rule` requires the organization Architect's exact request/question grant and commits the answer plus SOW closure as one replayable two-record transaction. History validation requires ordered membership, exact request hash, expected closure and one introducing commit. Recovery fixtures cover real child-process exits around durable publication boundaries, duplicate and competing answers, and offline reconstruction. `ledger.rulings` identifies the original request for each unchanged open question, ordered by request sequence; copied SOW rows do not reissue requests.

Pinned source mappings and an optional exact Architect endpoint drive supervised delivery. Historical source authorization survives source-session closure. The runtime retains the destination packet/session/original claim and derives one stable lifecycle command, independently verified at admission and immediately before provider injection. Unresolved commands block new ruling dispatch to that endpoint. Unknown outcomes retain the original obligation rather than triggering another injection. Provider receipt polling defers through an active driver transition and rechecks session/turn afterward; dispatch remains fenced.

Completion discovers retained delivery intents even after answered questions leave the pending view. It requires the exact accepted provider receipt, one injection, unchanged claimed process incarnation, historical source authorization and private local answer provenance. A retained finalization intent precedes release of the original epoch-1 claim. Replay accepts only its own exact epoch-2 release; later ownership, foreign releases and changed evidence refuse. Controlled provider fixtures exercise actual ask/read/answer/receipt flow, receipt without answer, and answer without receipt. Storage fixtures terminate child processes after intent, release and receipt, then run competing recovery processes. These are not full daemon, native or power-loss acceptance tests.

Ruling diagnostics retain an immutable sequence and previous-record digest, original request scope, fixed stage codes, command/evidence digests and observation timestamp. Consecutive unchanged observations deduplicate; later recurrence remains visible. A historical identity reader verifies the original private binding record after replacement or revocation. Dedicated context-bounded locks serialize observations outside effect locks. Corrupt, aliased, incomplete or full history refuses without erasure or partial projection; the 256-record cap is an explicit limit, not long-term archival.

The completion sweep records PENDING, UNKNOWN, HELD or COMPLETED observations after independent effect checks. Pending requires matching, undispatched evidence. Shared runtime observations retain the original source project, evidence, next actor/action and an explicit retained-freshness label. The enrolled gateway filters by project and rejects unauthorized or oversized responses. Fixtures require stable diagnostics across configuration reopenings and no cross-project disclosure. A corruption fixture requires valid completion to remain governed by its independent proofs while the diagnostic error remains visible and the corrupt bytes stay untouched. Diagnostic records never authorize execution, retry, release, approval or merge.

Diagnostic journal fixtures additionally exercise six independent duplicate or distinct writers and SIGKILL immediately before publication or after durable publication while the observation lock is held. Fresh processes must recover the exact chain and timestamp without duplicate records or ownership changes. Interrupted temporary-file/link substeps, full daemon restart and power loss remain separate acceptance work.

A protected daemon startup map now connects exact review sources to retained attempt creation. The runtime validates the entire private, digest-pinned map before installation, then supervises one source per pass. Current endpoint/binding and the existing session/packet/request/head/base/ownership checks govern each claim. Repeated passes and configuration reloads preserve the exact attempt. Changed source bytes, unadmitted bases, replacement bindings and invalid mappings refuse. A refused entry does not starve later entries. Sources without an explicit admission remain claim-only. An optional separately protected admission now connects that claim to initial occupancy, canonical assignment and a single retained job/resource transaction. Initialization preserves existing PAUSED/BLOCKED/ENDED occupancy and refuses to reconstruct missing state over retained execution or unknown-call evidence. Existing grants require exact identity and private custody; genuine absence permits first provisioning. Reopening preserves the exact attempt, job and accounting bytes. Worker startup, production capacity and dynamic queue orchestration remain open.

The automatic ruling-completion fixture now follows bounded supervisor recovery after a deadline. It permits at most three five-second passes, retries only deadline errors and checks after each expiry that the original ownership and single command/injection are preserved. Other errors and non-convergence still fail. The production budget and independent proof checks are unchanged.

Completion proof reuses one fully validated history index for answer selection and receipt reconstruction under the same checkout lock. It retains all private provenance checks and builds a fresh proof at every authority guard. Finalization validates retained stages and resumes from the first missing write. Each new effect remains guarded; retained files retain exact-byte, private-file, link and synchronization checks. A completed receipt does not bypass current proof. Tests exercise bounded successive proof expiry and refuse altered release-file custody. The five-second production budget remains unchanged; the previous published-head Woodpecker timeout remains unresolved until a replacement-head check succeeds.

Validation: exact head71ee022f571069bfb5dd20339ffdb3652b06dba2, base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PASSED on the explicitly delegated existing zeoci venue,2026-09-22T03:09:53.381171Z–03:27:44.150837Z. The full plan passed focused finalization recovery/custody tests, occupancy and source-admission tests, five automatic-completion race repetitions, prior focused ruling/provider/socket tests,13 race packages,six Darwin arm64 Go compilation checks and full make verify. These checks do not prove native rendering, full daemon restart, power-loss recovery or production worker containment.

Request148ca3837088fb60151298b0255160ad3ad013c94942a6e0676f7b9721d0048b; plan ci-review-71ee022f-v1 digest84dfda703113ad80dd4af9430c0a55ddf9a4d8f5516ce286d3467403e8298401. Qualified receipt verification and source/log digest and size comparisons passed. Source SHA-256378484000b9bdba832bb59e1e3af59661e09aeadc7ddc4d35504cbad2cc2d462; log SHA-2568a1bbba2372b94c1e529c61d063afd7a5fb505c94a30b6dcbcbffb954bea66ac,26522 bytes.

Post-run NTP was synchronized, the guest agent lacked CAP_SYS_TIME and no containers remained. Full guest archive SHA-2566fcdbd5581ea3e76dc849c1e67647797fd19c96e7478d9834f3d77ec8c5ea5a5; archived source,outcome0 and worker-log suffix matched. Qualified retirement completed2026-09-22T03:28:29.342713Z while retaining host evidence. Publication and its independent readbacks are recorded separately. A passing zeoci receipt does not establish success of the separate published-head Woodpecker check or current-head App attestation.

Both #717 and #719 remain incomplete. Exact-source admission now has production callers for attempt creation, non-resuming occupancy initialization and explicit grant/job/resource admission. Worker startup, qualified production capacity and custody, ordered source observations, queued-only coalescing, project budgets, panels, costs and author-fix loops remain. A protected startup map is not a complete autonomous review scheduler; source input alone cannot mint execution authority. The experimental CanaryCapacity implementation is not production containment or all-consumer capacity qualification.

Ruling diagnostics still need replacement during completion, corruption after proven finalization, full daemon restart, fresh/foreign-source endpoint changes and native rendered evidence. Configuration reopen, storage process death and bounded proof callbacks do not prove full daemon or power-loss recovery. The256-observation limit is not obligation-aware archival; interrupted temporary publication currently refuses and retains evidence. Reusable ledger indexes, further queries, mirrors, learnings and scheduled distillation remain. Reusing an index within one locked proof is not a persistent index or retention implementation.

All #717 operational/native/cutover acceptance and SOW sequencing remain in scope. No production controller/worker activation, credentials/rulesets, live owner operation, controller retry, act9, DuckTyper or new venue act is included. No current-head App attestation is claimed. The published-head Woodpecker failure requires an actual successful check on the replacement head; a zeoci receipt alone does not resolve that separate check. Diagnostic and ledger facts never authorize execution, retry, ownership release, approval or merge.

~~~~~~~~~~~~~~~~

## Previous published-head failure: woodpecker-79.log

~~~~~~~~~~~~~~~~
+ test "$(git rev-parse HEAD)" = "$CI_COMMIT_SHA"
+ test ! -e /var/run/docker.sock
+ test ! -e /Users
+ test -z ""
+ chown -R 65534:65534 .
+ su -s /bin/bash nobody -c 'set -euo pipefail; test "$(id -u)" -ne 0; export HOME=/opt/zeo-home GOCACHE=/opt/zeo-home/cache GOMODCACHE=/opt/zeo-home/mod; export GOTOOLCHAIN=local GOMAXPROCS=2 GOFLAGS=-p=2; if test "$CI_COMMIT_REF" = refs/heads/main; then
  RELEASE_BASE=$(git rev-parse HEAD^1);
elif test "$CI_PIPELINE_EVENT" = manual; then
  RELEASE_BASE=$(git rev-parse --verify "$ZEO_GOVERNANCE_BASE^{commit}");
else
  RELEASE_BASE=$(git rev-parse refs/remotes/origin/main);
fi; export RELEASE_BASE; printf "ZEO_GOVERNANCE_RANGE %s %s
" "$RELEASE_BASE" "$CI_COMMIT_SHA"; make verify; printf "make verify GREEN: every configured Go corpus gate passed
"'
ZEO_GOVERNANCE_RANGE 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b 19a084130b4b4fdc12d7df6ab156db44e65d99a7
project registry valid
  zeo-runtime: ACTIVE (verify-runtime, verify-projects)
  zeo-app: PLANNED (verify-app)
[34mRunning Go Unit 1 gate...(B[m
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.792s
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.015s
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.022s
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.020s
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.069s
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.024s
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.021s
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.348s
ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.368s
ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.336s
ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.537s
ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.025s
ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.209s
ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.035s
ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.592s
ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.795s
ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.006s
ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.007s
ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.669s
?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	53.611s
ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	4.286s
ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.030s
ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.010s
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.079s
ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.681s
ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.619s
ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.516s
ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	19.093s
ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.430s
ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.037s
ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.017s
ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.196s
ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.045s
ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.075s
ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.046s
ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	64.901s
ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.574s
ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.049s
ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.440s
ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.005s
ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	48.667s
ok  	github.com/zeroemployeeorg/zero-employee/internal/money	141.112s
ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	3.094s
ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.696s
ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.298s
ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	2.215s
ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.170s
ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	44.319s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.591s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.031s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.032s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.153s
ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.107s
ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.625s
ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.905s
ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.066s
ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.234s
ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.062s
ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	7.573s
ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.548s
ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	5.041s
2026/09/22 02:31:37 ERROR restore Codex lifecycle endpoint failed endpoint_id=endpoint_restore error="test startup failed"
2026/09/22 02:31:37 ERROR local CI held request=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa error=ci.recovery_outcome_unavailable
{"time":"2026-09-22T02:31:46.81036767Z","level":"INFO","msg":"coordinator ready","socket":"/tmp/zeo-boot-218172398/service/zeo.sock"}
{"time":"2026-09-22T02:31:46.914179738Z","level":"ERROR","msg":"restore Codex lifecycle endpoint failed","endpoint_id":"blocked","error":"context canceled"}
2026/09/22 02:31:46 ERROR restore Codex lifecycle endpoint failed endpoint_id=endpoint_fixture error="synthetic unrestorable seat"
--- FAIL: TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer (23.98s)
    work_ledger_socket_test.go:338: completion deadline retained the original obligation; observing next bounded pass
    work_ledger_socket_test.go:338: completion deadline retained the original obligation; observing next bounded pass
    work_ledger_socket_test.go:338: completion deadline retained the original obligation; observing next bounded pass
    work_ledger_socket_test.go:338: completion did not converge within three bounded passes ledger.ruling_answer_unproven
        workledger.store_refused
        context deadline exceeded
FAIL
FAIL	github.com/zeroemployeeorg/zero-employee/internal/service	92.881s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.119s
ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.967s
ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	5.429s
ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.094s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.122s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	21.307s
ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.527s
ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.345s
ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	78.493s
ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.173s
ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	2.125s
FAIL
make: *** [Makefile:201: verify-go] Error 1

~~~~~~~~~~~~~~~~
