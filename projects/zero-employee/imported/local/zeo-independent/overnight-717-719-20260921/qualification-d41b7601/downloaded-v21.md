# #717/#719 canonical publication integration qualification

Prepared head d41b7601597292773b7b0713a5a851b3680370b9 was qualified on the
explicitly delegated existing zeoci venue and published through the qualified
receipt-bound publisher to https://github.com/rodriveracom/zero-employee/pull/138.
Both issues remain incomplete; PR remains draft. No live activation was performed.
The previous checkpoint and its evidence remain at
https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5760423327.

## Change and qualification boundaries
The canonical publication integration fixture admits a real organization binding,
packet, session, source-bound review attempt, occupancy and findings using public
organization APIs. It installs an isolated lifecycle grant and seeds the selected
job/outbox/result snapshot to exercise the existing historical material reader.
No production test hook was introduced.

Tests join the service coordinator to installed publication scope and the durable
effect journal. They cover normal publication, an accepted write whose reply is
lost followed by a reopened lifecycle store/coordinator, repeated readback with
one total Create, a removed outbox between Current and Create, missing intent,
retained authentication hold and coordinator shutdown. They verify the lifecycle
snapshot and exact publication material remain unchanged, and UNABLE remains in
the informational comment. Provider methods are a deterministic fixture, not the
production GitHub adapter; earlier adapter integration remains separate.

This is canonical retained-data/service/effect integration. It does not qualify
model execution or accounting admission, lifecycle selection, fresh delivery to
a missing organization destination, production credential custody, real provider
behavior, native macOS runtime, power loss or full #717/#719 completion.

## Exact required gate plan
```json
{
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "commands": [
    "mkdir -m 0777 /tmp/zeo-publication",
    "chown -R nobody:$(id -g nobody) /woodpecker/src",
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-d41b7601-v1",
  "image": "sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a",
  "profile": "zeoci",
  "repository": "rodriveracom/zero-employee",
  "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921",
  "schema": "zeo.ci-plan/v1",
  "timeout_seconds": 1800,
  "worker_binary": ".local/bin/woodpecker-cli",
  "worker_sha256": "576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6"
}
```

## Signed receipt, verified by qualified binary
```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"92c3db85745fa5e7f6f355f2f21996d1b020b671e9f02808f31316550ae8c4cf","plan_id":"ci-review-d41b7601-v1","plan_digest":"a70a10ca5b7d2c732f1f3bbc27f69d2094af667f51be99330abd523233233b85","repository":"rodriveracom/zero-employee","head_sha":"d41b7601597292773b7b0713a5a851b3680370b9","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"7c1a712e3320248c6566db03314cde25f028178557e92af4540f07d703990f51","generation":"canonical1","created_at":"2026-09-21T12:35:31.626568Z"},"plan_digest":"a70a10ca5b7d2c732f1f3bbc27f69d2094af667f51be99330abd523233233b85","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T12:35:55.365145Z","completed_at":"2026-09-21T12:43:11.465392Z","log_digest":"97708868f79686f7ee49c04ded63702fd499e5986e3aa3e1de4ee20ce51e822e","log_bytes":22685,"signature":"Jpsl6bytCuz1NIaoO5ciO2CIdJaeLljWYQY8/SJWeDv1Uio+bZ+1kGFceLbt0dBb3prKuKHF2QbnVFj9dTGgBA=="}
```

## Receipt-bound source publication result
```json
{"receipt_digest":"sha256:5b2c68a85552db90b739ae9dee82b1e8d45d49b7508b3fcd57e9fbf946cdfb7e","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"92c3db85745fa5e7f6f355f2f21996d1b020b671e9f02808f31316550ae8c4cf","sha":"d41b7601597292773b7b0713a5a851b3680370b9","state":"PUBLISHED"}
```

## Independent GitHub readback
```json
{
  "url": "https://github.com/rodriveracom/zero-employee/pull/138",
  "headRefOid": "d41b7601597292773b7b0713a5a851b3680370b9",
  "baseRefOid": "9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b",
  "mergeable": "MERGEABLE",
  "isDraft": true,
  "statusCheckRollup": [
    {
      "__typename": "StatusContext",
      "context": "ci/woodpecker/pr/runtime-go-v1",
      "startedAt": "2026-09-21T12:44:21Z",
      "state": "PENDING",
      "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/59/1"
    }
  ]
}
```

## Post-gate venue and clock readback
```text
Mon Sep 21 12:43:34 UTC 2026
       Server: 91.189.91.157 (ntp.ubuntu.com)
Poll interval: 34min 8s (min: 32s; max 34min 8s)
         Leap: normal
      Version: 4
      Stratum: 2
    Reference: 84A36001
    Precision: 1us (-24)
Root distance: 23.238ms (max: 5s)
       Offset: +42.151ms
        Delay: 165.593ms
       Jitter: 80.324ms
 Packet count: 1763
    Frequency: +12.218ppm
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17969032   1235832  94% /
/dev/vdb1       40971488 15176464  23681592  40% /var/lib/docker
```

## Complete change since the previous checkpoint
```diff
diff --git a/internal/service/review_publication_integration_test.go b/internal/service/review_publication_integration_test.go
new file mode 100644
index 00000000..e46a9762
--- /dev/null
+++ b/internal/service/review_publication_integration_test.go
@@ -0,0 +1,244 @@
+package service
+
+import (
+	"context"
+	"crypto/sha256"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
+	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// This fixture admits real organization work and findings, then seeds only the
+// lifecycle post-selection snapshot. It qualifies the canonical read/publication
+// consumer, not model execution, resource accounting, or the GitHub transport.
+type recordedReviewFixture struct {
+	coordinator *Coordinator
+	authority   delivery.DeliveryAuthorityStore
+	policy      delivery.DeliveryPolicy
+	material    lifecycle.ReviewPublicationMaterial
+	statePath   string
+	state       lifecycle.EvidenceState
+}
+
+func reviewIntegrationJSON(t *testing.T, value any) []byte {
+	t.Helper()
+	data, err := json.MarshalIndent(value, "", "  ")
+	if err != nil {
+		t.Fatal(err)
+	}
+	return append(data, '\n')
+}
+func reviewIntegrationWrite(t *testing.T, path string, value any) {
+	t.Helper()
+	if err := os.MkdirAll(filepath.Dir(path), 0700); err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(path, reviewIntegrationJSON(t, value), 0600); err != nil {
+		t.Fatal(err)
+	}
+}
+func newRecordedReviewFixture(t *testing.T) recordedReviewFixture {
+	t.Helper()
+	root, err := filepath.EvalSymlinks(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Chmod(root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	journal := organization.Store{Root: filepath.Join(root, "organization")}
+	if err := os.Mkdir(journal.Root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	now := time.Now().UTC()
+	project := organization.Project{SchemaVersion: 1, OrganizationID: "org-review", ProjectID: "project-review", Seats: []string{"operator", "principal", "master", "sparring"}}
+	check := func(receipt organization.Receipt, err error) {
+		t.Helper()
+		if err != nil || receipt.Decision != "AUTHORIZED" {
+			t.Fatal(receipt, err)
+		}
+	}
+	binding := organization.BindingEvent{SchemaVersion: 1, EventID: "binding-review", OrganizationID: project.OrganizationID, ProjectID: project.ProjectID, Seat: "sparring", LeaseEpoch: 1, RuntimeID: "runtime-review", ProviderSessionID: "provider-review", CapsuleID: "capsule-review", GitHubSubjectID: 12345, RecordedAt: now.Format(time.RFC3339Nano)}
+	check(journal.Bind(project, binding))
+	input := reviewartifact.Input{Repository: "owner/repo", PullRequest: 132, HeadSHA: strings.Repeat("a", 40), ComparisonBaseSHA: strings.Repeat("b", 40), ReviewPolicyDigest: "sha256:" + strings.Repeat("c", 64), ReviewerRole: binding.Seat, ModelID: "fixture", PromptDigest: reviewartifact.RequestPromptDigest()}
+	text := "package candidate\n"
+	request := reviewartifact.Request{Schema: "zeo.review-request/v1", Input: input, Scope: "bounded_source_view", Sources: []reviewartifact.SourceView{{RevisionSHA: input.HeadSHA, Path: "candidate.go", Digest: fmt.Sprintf("sha256:%x", sha256.Sum256([]byte(text))), Text: text}}}
+	requestDigest, err := request.Digest()
+	if err != nil {
+		t.Fatal(err)
+	}
+	packet := organization.WorkPacket{SchemaVersion: 1, PacketID: "packet-review", Organization: project.OrganizationID, ProjectID: project.ProjectID, OwnerSeat: binding.Seat, MandateRefs: []string{"review-mandate"}, Scope: []string{lifecycle.ReviewFindingsCapability, "review.deliver_to_assignment.v1"}, AcceptanceRefs: []string{"retained-findings"}, Targets: []string{"review-request:" + requestDigest}, Baselines: []string{input.HeadSHA, input.ComparisonBaseSHA}, OwnershipKey: "review-lane", AuthorizationID: "review-admission", ReviewAdmission: &reviewartifact.Admission{Repository: input.Repository, PullRequests: []int{input.PullRequest}, ReviewPolicyDigest: input.ReviewPolicyDigest, ReviewerRole: input.ReviewerRole, ModelID: input.ModelID, PromptDigest: input.PromptDigest}}
+	check(journal.AdmitPacket(project, packet, binding.CapsuleID, binding.GitHubSubjectID))
+	session := organization.DeliverySession{SchemaVersion: 1, SessionID: "session-review", PacketID: packet.PacketID, Seat: binding.Seat, BindingEventID: binding.EventID, ProviderSessionID: binding.ProviderSessionID, OpenedAt: now.Format(time.RFC3339Nano)}
+	check(journal.OpenSession(project, packet, session, binding.CapsuleID, binding.GitHubSubjectID))
+	claim, err := journal.BeginReviewAttempt(project, organization.ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1, SourceRequest: &request}, binding.CapsuleID, binding.GitHubSubjectID)
+	if err != nil || claim.State != "CLAIMED" {
+		t.Fatal(claim, err)
+	}
+	check(journal.RecordOccupancy(claim.Attempt, organization.OccupancyEvent{SchemaVersion: 1, EventID: "review-occupancy", AttemptID: claim.Attempt.AttemptID, State: "ACTIVE", CreatedAt: now.Format(time.RFC3339Nano), RecordedAt: now.Format(time.RFC3339Nano), NextAction: "retain review", LastEvidence: requestDigest, ExpectedCheckpointAt: now.Add(time.Hour).Format(time.RFC3339Nano)}))
+	findings := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: input, Status: "UNABLE", Coverage: "partial", UnableReason: "Bounded source view only.", Findings: []reviewartifact.Finding{}}
+	check(journal.RecordReviewFindings(project, claim.Attempt.AttemptID, findings, binding.CapsuleID, binding.GitHubSubjectID))
+	store, err := lifecycle.NewStore(root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	envelope := func(unit lifecycle.StaffingResourceUnit, limit int64) lifecycle.StaffingResourceEnvelope {
+		return lifecycle.StaffingResourceEnvelope{Key: lifecycle.StaffingResourceKey{OrganizationID: project.OrganizationID, PoolID: "review-pool", ConstraintID: string(unit), Unit: unit, WindowID: "runtime"}, Mode: lifecycle.StaffingResourceBounded, Limit: limit, AuthorizedOrganizations: []string{project.OrganizationID}, GrantReferences: []string{"review-grant"}}
+	}
+	profile := strings.Repeat("d", 64)
+	grant := lifecycle.EvidenceGrant{ID: "review-grant", ActorID: "review-actor", WorkerID: "review-worker", RecoveryID: "review-recovery", OrganizationID: project.OrganizationID, AssignmentID: packet.PacketID, EndpointID: "review-endpoint", Generation: 1, IssuedAt: now.Add(-time.Hour), ExpiresAt: now.Add(time.Hour), RecoveryExpiresAt: now.Add(2 * time.Hour), MaxEffects: 1, Slots: envelope(lifecycle.StaffingConcurrency, 1), Resources: &lifecycle.EvidenceResourceGrant{ProfileSHA256: profile, Memory: envelope(lifecycle.StaffingMemoryBytes, 8<<30), MemoryBytes: 8 << 30, Context: envelope(lifecycle.StaffingContextTokens, 8192), ContextTokens: 8192}, Assignment: &lifecycle.EvidenceAssignment{BindingRoot: journal.Root, Capability: lifecycle.ReviewFindingsCapability, ReviewInput: &input, SessionID: session.SessionID, WorkAttemptID: claim.Attempt.AttemptID, InputSHA256: strings.TrimPrefix(requestDigest, "sha256:"), Candidate: input.HeadSHA, SourceReferences: []string{"review-request:" + requestDigest}}}
+	if err := store.ProvisionEvidenceGrant(grant); err != nil {
+		t.Fatal(err)
+	}
+	digest := fmt.Sprintf("%x", sha256.Sum256(reviewIntegrationJSON(t, findings)))
+	reviewIntegrationWrite(t, filepath.Join(store.Root, "evidence-results", digest+".json"), findings)
+	job := lifecycle.EvidenceJob{ID: "review-job", Capability: lifecycle.ReviewFindingsCapability, OrganizationID: grant.OrganizationID, AssignmentID: grant.AssignmentID, EndpointID: grant.EndpointID, Generation: grant.Generation, Revision: 2, RequestSHA256: grant.Assignment.InputSHA256, ResultSHA256: digest, Ownership: &lifecycle.EvidenceOwnership{GrantID: grant.ID, AttemptID: "generation-one"}, Execution: &lifecycle.EvidenceExecution{ProfileSHA256: profile}}
+	intent := lifecycle.EvidenceDeliveryIntent{ID: "evidence-" + job.ID, JobID: job.ID, EndpointID: job.EndpointID, Generation: job.Generation, ResultSHA256: digest, Target: "organization.review-findings.v1", ReviewAttemptID: claim.Attempt.AttemptID}
+	state := lifecycle.EvidenceState{SchemaVersion: 1, Jobs: map[string]lifecycle.EvidenceJob{job.ID: job}, Outbox: map[string]lifecycle.EvidenceDeliveryIntent{intent.ID: intent}}
+	statePath := filepath.Join(store.Root, "evidence-work-state.json")
+	reviewIntegrationWrite(t, statePath, state)
+	material, err := store.ReadReviewPublicationMaterial(job.ID)
+	if err != nil {
+		t.Fatal("canonical publication material", err)
+	}
+	authority := delivery.DeliveryAuthorityStore{Root: root}
+	policy := delivery.DeliveryPolicy{ID: "review-publisher", Repository: input.Repository, RepositoryPath: root, BaseBranch: "main", AuthorLogins: []string{"author"}, ReviewerLogins: []string{"reviewer"}, BranchPrefixes: []string{"master/"}, Paths: []string{"internal/**"}, Identity: delivery.AppIdentity{AppID: "4796237", InstallationID: 1, Slug: "fixture", APIBaseURL: "https://api.github.com", ExpectedIntegrationID: 4796237}, KeychainService: "never-accessed", KeychainAccount: "never-accessed", RulesetID: 1, RequiredChecks: []string{"ci/zeo/runtime"}, CheckPublisherID: 4796237, EvidenceURL: "https://github.com/owner/repo/issues/1", IssuedAt: now.Add(-time.Hour), ExpiresAt: now.Add(time.Hour), ReviewPublication: &delivery.ReviewPublicationScope{OrganizationID: project.OrganizationID, ReviewPolicyDigest: input.ReviewPolicyDigest, ReviewerRoles: []string{input.ReviewerRole}, PublisherUserID: 123}}
+	if err := authority.Install(policy); err != nil {
+		t.Fatal(err)
+	}
+	return recordedReviewFixture{coordinator: &Coordinator{RuntimeRoot: root, lifecycle: &lifecycle.Controller{Store: store}}, authority: authority, policy: policy, material: material, statePath: statePath, state: state}
+}
+
+type recordedReviewProvider struct {
+	comments        []delivery.ReviewComment
+	calls, creates  int
+	lostReply, auth bool
+	afterCurrent    func()
+}
+
+func (p *recordedReviewProvider) Current(context.Context, reviewartifact.Input) (bool, error) {
+	p.calls++
+	if p.auth {
+		return false, delivery.ErrReviewPublisherAuth
+	}
+	if p.afterCurrent != nil {
+		p.afterCurrent()
+	}
+	return true, nil
+}
+func (p *recordedReviewProvider) Find(context.Context, string, int, string) ([]delivery.ReviewComment, error) {
+	p.calls++
+	if p.auth {
+		return nil, delivery.ErrReviewPublisherAuth
+	}
+	return append([]delivery.ReviewComment(nil), p.comments...), nil
+}
+func (p *recordedReviewProvider) Read(_ context.Context, _ string, id int64) (delivery.ReviewComment, error) {
+	p.calls++
+	for _, comment := range p.comments {
+		if comment.ID == id {
+			return comment, nil
+		}
+	}
+	return delivery.ReviewComment{}, errors.New("fixture comment absent")
+}
+func (p *recordedReviewProvider) Create(_ context.Context, repo string, pull int, body string) (delivery.ReviewComment, error) {
+	p.calls++
+	p.creates++
+	comment := delivery.ReviewComment{ID: 41, Repository: repo, PullRequest: pull, AppID: 4796237, UserID: 123, Body: body}
+	p.comments = append(p.comments, comment)
+	if p.lostReply {
+		return delivery.ReviewComment{}, errors.New("fixture accepted write with lost reply")
+	}
+	return comment, nil
+}
+
+func TestRecordedReviewPublicationReconcilesAcrossCoordinatorRestart(t *testing.T) {
+	for _, lost := range []bool{false, true} {
+		t.Run(fmt.Sprint(lost), func(t *testing.T) {
+			f := newRecordedReviewFixture(t)
+			before, err := os.ReadFile(f.statePath)
+			if err != nil {
+				t.Fatal(err)
+			}
+			provider := &recordedReviewProvider{lostReply: lost}
+			out, err := f.coordinator.publishRecordedReview(context.Background(), f.material.JobID, f.policy.ID, provider)
+			if lost {
+				if !errors.Is(err, delivery.ErrReviewPublicationUnknown) {
+					t.Fatal(out, err)
+				}
+			} else if err != nil || out.State != "OBSERVED" {
+				t.Fatal(out, err)
+			}
+			reopened, err := lifecycle.NewStore(f.coordinator.RuntimeRoot)
+			if err != nil {
+				t.Fatal(err)
+			}
+			restarted := &Coordinator{RuntimeRoot: f.coordinator.RuntimeRoot, lifecycle: &lifecycle.Controller{Store: reopened}}
+			for i := 0; i < 2; i++ {
+				out, err = restarted.observeRecordedReview(context.Background(), f.material.JobID, f.policy.ID, provider, true)
+				if err != nil || out.State != "OBSERVED" || out.Receipt == nil || out.Receipt.CommentID != 41 || provider.creates != 1 {
+					t.Fatal(out, err, provider.creates)
+				}
+			}
+			after, err := os.ReadFile(f.statePath)
+			if err != nil || string(before) != string(after) {
+				t.Fatal("publication changed execution/accounting", err)
+			}
+			retained, err := reopened.ReadReviewPublicationMaterial(f.material.JobID)
+			if err != nil || !reflect.DeepEqual(retained, f.material) {
+				t.Fatal("publication changed findings", err)
+			}
+			if !strings.Contains(provider.comments[0].Body, "UNABLE") {
+				t.Fatal("publication concealed partial review", provider.comments[0].Body)
+			}
+		})
+	}
+}
+
+func TestRecordedReviewChangedOutboxStopsBeforeCreate(t *testing.T) {
+	f := newRecordedReviewFixture(t)
+	provider := &recordedReviewProvider{afterCurrent: func() {
+		delete(f.state.Outbox, "evidence-"+f.material.JobID)
+		reviewIntegrationWrite(t, f.statePath, f.state)
+	}}
+	out, err := f.coordinator.publishRecordedReview(context.Background(), f.material.JobID, f.policy.ID, provider)
+	if err == nil || out.State == "OBSERVED" || provider.creates != 0 {
+		t.Fatal("changed canonical outbox reached write", out, err, provider.creates)
+	}
+}
+
+func TestRecordedReviewRetainedAuthHoldAndMissingIntentNeverReachProvider(t *testing.T) {
+	for _, mode := range []string{"missing-intent", "auth-hold", "stopping"} {
+		t.Run(mode, func(t *testing.T) {
+			f := newRecordedReviewFixture(t)
+			provider := &recordedReviewProvider{}
+			if mode == "auth-hold" {
+				provider.auth = true
+				if _, err := f.coordinator.publishRecordedReview(context.Background(), f.material.JobID, f.policy.ID, provider); !errors.Is(err, delivery.ErrReviewPublisherAuth) {
+					t.Fatal(err)
+				}
+				provider.auth = false
+			}
+			if mode == "stopping" {
+				f.coordinator.stopping.Store(true)
+			}
+			calls := provider.calls
+			out, err := f.coordinator.observeRecordedReview(context.Background(), f.material.JobID, f.policy.ID, provider, true)
+			if err == nil || out.State == "OBSERVED" || provider.calls != calls || provider.creates != 0 {
+				t.Fatal(mode, out, err, provider.calls, calls)
+			}
+		})
+	}
+}
```

## Complete signed-receipt log
```text
Note: switching to 'd41b7601597292773b7b0713a5a851b3680370b9'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "d41b7601597292773b7b0713a5a851b3680370b9"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L9:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L10:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:0s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L13:0s] go: downloading golang.org/x/text v0.14.0
[verification:L14:7s] go: downloading modernc.org/libc v1.74.4
[verification:L15:10s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:10s] go: downloading github.com/google/uuid v1.6.0
[verification:L17:10s] go: downloading modernc.org/mathutil v1.7.1
[verification:L18:10s] go: downloading modernc.org/memory v1.11.0
[verification:L19:10s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L20:35s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.262s
[verification:L21:35s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.036s
[verification:L22:47s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.091s
[verification:L23:47s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.323s
[verification:L24:47s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.034s
[verification:L25:60s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	13.275s
[verification:L26:120s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	70.080s
[verification:L27:120s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.116s
[verification:L28:120s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	35.269s
[verification:L29:130s] project registry valid
[verification:L30:130s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L31:130s]   zeo-app: PLANNED (verify-app)
[verification:L32:130s] [34mRunning Go Unit 1 gate...(B[m
[verification:L33:176s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	35.961s
[verification:L34:176s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.015s
[verification:L35:176s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.022s
[verification:L36:176s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.008s
[verification:L37:176s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L38:176s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L39:176s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L40:176s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.054s
[verification:L41:176s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L42:176s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.011s
[verification:L43:176s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L44:176s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.013s
[verification:L45:176s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L46:176s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.266s
[verification:L47:176s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.339s
[verification:L48:176s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.117s
[verification:L49:176s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.545s
[verification:L50:176s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.027s
[verification:L51:176s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.106s
[verification:L52:176s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.039s
[verification:L53:177s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.320s
[verification:L54:182s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.751s
[verification:L55:182s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L56:182s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.008s
[verification:L57:182s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.557s
[verification:L58:182s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L59:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	41.443s
[verification:L60:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.893s
[verification:L61:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.033s
[verification:L62:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.014s
[verification:L63:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.986s
[verification:L64:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	1.016s
[verification:L65:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.520s
[verification:L66:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.488s
[verification:L67:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	12.807s
[verification:L68:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.628s
[verification:L69:224s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.039s
[verification:L70:224s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.008s
[verification:L71:226s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L72:228s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.102s
[verification:L73:228s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.021s
[verification:L74:228s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.147s
[verification:L75:229s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.010s
[verification:L76:289s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	60.572s
[verification:L77:289s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.701s
[verification:L78:289s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.046s
[verification:L79:289s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.282s
[verification:L80:289s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.012s
[verification:L81:290s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	45.980s
[verification:L82:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	125.023s
[verification:L83:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.925s
[verification:L84:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.642s
[verification:L85:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.247s
[verification:L86:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.970s
[verification:L87:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.086s
[verification:L88:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	13.170s
[verification:L89:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L90:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.440s
[verification:L91:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.025s
[verification:L92:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.034s
[verification:L93:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.094s
[verification:L94:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.063s
[verification:L95:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.008s
[verification:L96:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
[verification:L97:415s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L98:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
[verification:L99:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.502s
[verification:L100:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
[verification:L101:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.680s
[verification:L102:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.071s
[verification:L103:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.178s
[verification:L104:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.047s
[verification:L105:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.486s
[verification:L106:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.363s
[verification:L107:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.143s
[verification:L108:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	11.274s
[verification:L109:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.122s
[verification:L110:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.703s
[verification:L111:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
[verification:L112:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.563s
[verification:L113:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.068s
[verification:L114:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.085s
[verification:L115:415s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.355s
[verification:L116:418s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.442s
[verification:L117:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.534s
[verification:L118:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.150s
[verification:L119:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.797s
[verification:L120:434s] [32m=== make verify-go GREEN ===(B[m
[verification:L121:434s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L122:434s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L123:434s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L124:434s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L125:434s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L126:434s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L127:434s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L128:434s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L129:434s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L130:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L131:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L132:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L133:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L134:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L135:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L136:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L137:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L138:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L139:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L140:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L141:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L142:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L143:434s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L144:434s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L145:434s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L146:434s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L147:434s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L148:434s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L149:434s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L150:434s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L151:434s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L152:434s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L153:434s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L154:434s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L155:434s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L156:434s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
[verification:L157:434s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L158:434s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L159:434s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L160:434s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L161:434s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L162:434s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L163:434s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L164:434s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L165:434s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L166:434s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L167:434s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L168:434s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L169:434s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L170:434s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L171:434s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L172:434s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L173:434s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L174:434s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L175:434s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L176:434s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L177:434s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L178:434s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L179:434s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L180:434s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L181:434s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L182:434s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L183:434s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L184:434s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L185:434s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L186:434s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L187:434s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L188:434s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L189:434s] 
[verification:L190:434s] [32m=== make verify GREEN (registry + active projects) ===(B[m

```

## Remaining work

No App attestation is inferred from local qualification or Woodpecker status.
Live C1/provider recovery, native/window behavior, real model behavior, power-loss
qualification, act9 and the full work-ledger program remain outstanding alongside
the larger #717/#719 acceptance ledger. Existing-zeoci qualification and
receipt-bound publication are delegated; this run made no controller/worker
activation, live owner operation, credential-policy change or bootstrap revocation.

The previous successful guest checkout was externally archived, its source,
outcome and log hashes checked, then retired with the pinned qualified helper.
Host receipt, source bundle and log remain retained. An inactive Homebrew cache
was moved to the external archive volume to restore qualification headroom; it
was not discarded. No new venue was provisioned or activated.
