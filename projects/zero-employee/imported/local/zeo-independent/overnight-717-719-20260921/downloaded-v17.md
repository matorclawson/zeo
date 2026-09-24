# Issues717 and719 — preparation checkpoint17

PREPARED / UNQUALIFIED. No completion, activation, deployment or SHIPPED claim.
Repository rodriveracom/zero-employee; branch codex/ci-review-reliability-20260921.
Exact unpushed head b240fd075369f0af49a7805ebf544ad6f0b44bda.
Patch baseline5a8055bab9b8160678e2b35ecda8674763e92316 (checkpoint16).

Review publication: prepared integration fixture joins installed policy, lazy
credentials, actual GitHub adapter/decoder and effect journal under deterministic
transport for success and accepted-POST/lost-response reconciliation. One POST,
independent GET/list and historical receipt are asserted. Source-current and token
exchange remain injected; this is not full canonical-coordinator qualification.
Budget directory enumeration now caps allocation before checking its64-entry
limit, with non-followed directory descriptor and inode checks.

CI lifecycle: discovery now retains before/after target SHAs and observation time
in a typed fixed-code error and hold, preserving old candidate report history.
Projection validates diagnostic reports cannot contain processed candidates or
claim success. Scoped operator facts use a private digest-pinned startup mapping
of organization/project to runtime root, policy ID and exact policy digest. No
request may select a root. New reports/holds retain policy digest; scoped reads
refuse missing/mixed/replaced policy generations, including old evidence under a
new mapping pin. Legacy CLI inspection remains available without inventing pins.
Facts separate controller HELD state from candidate HISTORY and never assert
current provider freshness. Native rendering/live scope qualification remains open.

Read-only operational refresh: PR132 OPEN/MERGEABLE/APPROVED at
6a67eaf626d49fbf7da49e7049f402a7a0143931 against9ed71c3e; Woodpecker pipeline56
SUCCESS. Exact-head check-runs API total_count0: App attestation is missing, not
an observed pending CheckRun. Retained03:02 controller report covers oldPR13258d
against6f, so cannot attest6a67. Hold remainsci.github_source_observation_changed.
No controller retry or old evidence rewrite occurred. Issue719 comments unchanged.

Permitted static checks at exact cleanhead: qualifiedchecker SHA256
54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1 reverified;
release-fragment(base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b),no-python,
test-host-safety exit0.68advisories cmpidentical5a8055ba. gofmt-l empty/diffcheckclean.
All prepared behavioral tests UNRUN. Candidate compilation/execution forbidden
without named venue delegation under ruling5754861521; delegation outstanding.
Full717poll found no newer after owncheckpoint16comment5759160915.

Full717/719 remain ACTIVE/incomplete: C1/live recovery, operational gates/act9,
current-head App attestation, full canonical publication integration, orchestration,
accounting, containment and accepted work-ledger program still need completion.
No credentials, live policy/mapping/enrollment, service start/retry, source push,
provider mutation or model execution. Review evidence is not qualification.

## Incremental commits
50ea59b31483edd54aa69592cc7b5801c9970858 Prepare integrated review adapter publication and lost-reply readback fixture
60c5b7f3ddd7e00890dc3bb2dc11b8cbef918a04 Bound review budget directory reads before allocation
86842ecad860a57a65ccb09e7a269f3d6875490a Retain exact target revisions when CI discovery observes movement
5ba9cb16c390abf26a956b9a03da36713ec57cb9 Refuse success claims in retained source-change reports
74dfb63db32fc04d90c557d44456f04ccbc50d92 Project scoped controller evidence through pinned startup mappings
b240fd075369f0af49a7805ebf544ad6f0b44bda Bind scoped controller observations to policy and evidence identity

## Exact incremental patch

```diff
diff --git a/cmd/zeo/main.go b/cmd/zeo/main.go
index 54a8ebc9..fdc19a32 100644
--- a/cmd/zeo/main.go
+++ b/cmd/zeo/main.go
@@ -597,12 +597,17 @@ func daemon(args []string) error {
 	claudePermissionMode := flags.String("claude-permission-mode", "", "explicit Claude Code permission mode for managed endpoints")
 	recoveryProposal := flags.String("recovery-proposals", "", "private reviewed standing-policy proposals (run only; does not admit)")
 	recoveryDigest := flags.String("recovery-proposals-sha256", "", "independently pinned proposal file digest (run only)")
+	ciObservations := flags.String("ci-observations", "", "private organization-scoped controller observation map (run only)")
+	ciObservationDigest := flags.String("ci-observations-sha256", "", "pinned observation map digest (run only)")
 	if err := flags.Parse(args[1:]); err != nil {
 		return err
 	}
 	if action != "run" && (*recoveryProposal != "" || *recoveryDigest != "") {
 		return errors.New("recovery proposals require explicit daemon run; service installation is separate")
 	}
+	if action != "run" && (*ciObservations != "" || *ciObservationDigest != "") {
+		return errors.New("CI observations require explicit daemon run; service installation is separate")
+	}
 	executable, err := os.Executable()
 	if err != nil {
 		return err
@@ -613,7 +618,7 @@ func daemon(args []string) error {
 	case "run":
 		ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
 		defer cancel()
-		return (&service.Coordinator{RuntimeRoot: *root, Debug: *debugMode, Executable: executable, ClaudePermissionMode: *claudePermissionMode, RecoveryProposalPath: *recoveryProposal, RecoveryProposalSHA256: *recoveryDigest}).Run(ctx)
+		return (&service.Coordinator{RuntimeRoot: *root, Debug: *debugMode, Executable: executable, ClaudePermissionMode: *claudePermissionMode, RecoveryProposalPath: *recoveryProposal, RecoveryProposalSHA256: *recoveryDigest, CIObservationPath: *ciObservations, CIObservationSHA256: *ciObservationDigest}).Run(ctx)
 	case "install":
 		return manager.Install()
 	case "start":
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index 7e3f6e5f..e61c4c64 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -1444,3 +1444,110 @@ The fixture uses isolated scratch state and no provider. It is UNRUN under the
 candidate-execution restriction. Installed gofmt and diff-check pass. Successful
 canonical review/provider integration, true process death, expiry during a call,
 concurrent revocation and the full qualification gate remain outstanding.
+
+### Policy/adapter/effect integration fixture prepared
+
+The new delivery fixture joins installed review scope, lazy policy-bound token
+exchange, the production GitHub comment adapter/strict HTTP decoder, exact body
+rendering and the durable effect journal. A deterministic RoundTripper simulates
+normal success and an accepted POST whose response is lost. The lost-response
+case constructs a new provider instance and invokes reconciliation-only execution,
+requiring one total POST, independent comment GET, fresh list uniqueness and an
+OBSERVED_HISTORICAL disk receipt. It also checks one exchange per used provider
+instance and zero credential access at construction.
+
+This fixture is UNRUN. It injects source-current observation and token exchange;
+it does not qualify canonical lifecycle selection, Keychain, real GitHub, the
+full coordinator, or true process interruption. Those remain explicit gaps.
+Installed gofmt and diff-check pass. No production injection API was added and
+no candidate/provider operation ran.
+
+### Budget directory allocation bound corrected
+
+The shared budget reader previously called os.ReadDir before enforcing its
+64-entry limit. It now opens a non-followed directory descriptor and requests at
+most 65 entries, refusing overflow without accepting a partial inventory. Private
+path and inode identity checks surround the descriptor read; non-directory or
+symlink replacement is refused. This closes an allocation-bound gap in both
+reservation and operator observation, without claiming an atomic filesystem view.
+
+Prepared fixtures cover the 64-entry boundary, 65-entry refusal and symlink
+refusal. They are UNRUN. Installed gofmt and diff-check pass; no candidate
+execution or live operations occurred. Full integration/qualification remains open.
+
+### Exact target-movement diagnostics prepared
+
+The observed PR132 operational gap was an old passing report beside a
+ci.github_source_observation_changed hold with no revision pair. Discovery now
+returns a typed error whose message remains the same fixed code, with validated
+before/after target SHAs and observation time. Tick retains that structured data
+in the hold and returns it in its report; the previous persisted candidate report
+is preserved. Read-only lifecycle projection exposes the hold's source_change
+separately from historical candidate rows. Legacy holds omit it and remain valid;
+no old revisions are reconstructed. Projection refuses invalid/equal revisions,
+future timestamps or a source_change attached to a different hold reason.
+
+Prepared discovery/projection assertions cover exact movement, legacy hold
+compatibility, history retention and malformed diagnostic refusal. Tests remain
+UNRUN. Formatting/diff checks pass. No live hold/report was edited, and no
+controller retry or App publication occurred. Current PR132 attestation remains
+missing; this improves future diagnosis without claiming its operational closure.
+
+### Persisted source-change report semantics tightened
+
+Although the controller preserves its previous report file on discovery failure,
+a caller can retain the returned report. Projection now validates that optional
+source_change evidence too: valid distinct revisions, observation at/after report
+start and not in the future, and no processed candidates. Such a report projects
+BLOCKED with the stale-source diagnostic, never a successful observation. Local
+freshness uses the diagnostic observation timestamp. Prepared five-case report
+fixtures are UNRUN; installed gofmt and diff-check pass.
+
+CLI server status already consumes ReadServerLifecycleProjection. No direct
+service/Architect consumer was found in this source search. Exposing a dedicated
+controller root to an organization-scoped UI needs explicit trusted root/scope
+mapping; no arbitrary runtime root was added to a request. That UI integration
+remains open alongside qualification and current-head App attestation.
+
+### Scoped controller facts wired in source
+
+Daemon run now accepts paired --ci-observations and --ci-observations-sha256
+startup options for a private digest-pinned JSON array. Entries contain id,
+scope:{organization,project}, runtime_root and policy_id. The loader accepts at
+most128 entries, rejects duplicate IDs/source-policy pairs, requires absolute
+clean roots, and adds no request-time root selector. Omission adds no mapping.
+Other daemon verbs refuse these flags instead of silently discarding them.
+
+Architect/operator facts consume each mapped local lifecycle projection only for
+its configured organization. CI_CONTROLLER exposes retained state/freshness,
+diagnostic safe action/next actor, and optional target-change SHAs. Separate
+CI_CANDIDATE_HISTORY rows retain exact head/base/request references alongside the
+controller state and explicit unobserved provider freshness. Private root paths
+are not projected. Unavailable evidence produces UNKNOWN. Local report decoding
+now also enforces26 candidates (the installed25 maximum plus main).
+
+Prepared fixture checks pinned config, foreign-org exclusion, a held controller
+beside historical PASS, no path disclosure, unchanged report/hold bytes and
+changed-config refusal. Tests remain UNRUN; gofmt/diff-check pass. No live mapping
+was installed or service started. Native rendering/interaction and live scope
+qualification remain outstanding; these facts grant no retry or publication.
+
+### Controller observation binds policy and evidence generation
+
+Observation mappings now additionally require policy_digest, the lowercase
+64-hex localci digest of the installed ServerLifecyclePolicy. The pinned reader
+validates private policy storage and exact policy identity, then repeats the
+policy byte read after projection. Replacement or missing policy yields UNKNOWN
+instead of exposing candidates under a stale organization label.
+
+New controller reports and holds retain policy_digest from validated installed
+policy. Scoped projection requires both report/hold evidence, when present, to
+carry that same digest; differing generations cannot be combined. A newly admitted
+mapping pin cannot relabel an older report. The ordinary local CLI still reads
+legacy records without a digest as historical evidence, while externally scoped
+observation refuses them. No live legacy record is rewritten or attributed.
+
+Prepared mapping fixture now includes policy storage and checks replacement both
+before and after changing the expected pin. Tests remain UNRUN; formatting and
+diff checks pass. Mapping example in the prior section is superseded by this
+required policy_digest field. No live configuration or controller execution ran.
diff --git a/internal/delivery/review_budget_directory_test.go b/internal/delivery/review_budget_directory_test.go
new file mode 100644
index 00000000..7e3df903
--- /dev/null
+++ b/internal/delivery/review_budget_directory_test.go
@@ -0,0 +1,39 @@
+package delivery
+
+import (
+	"fmt"
+	"os"
+	"path/filepath"
+	"testing"
+)
+
+func TestReviewBudgetDirectoryRefusesOversizeAndSymlink(t *testing.T) {
+	root, err := filepath.EvalSymlinks(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Chmod(root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	for i := 0; i < 64; i++ {
+		if err := os.WriteFile(filepath.Join(root, fmt.Sprint(i)), nil, 0600); err != nil {
+			t.Fatal(err)
+		}
+	}
+	if entries, err := readReviewBudgetDirectory(root); err != nil || len(entries) != 64 {
+		t.Fatal("valid bounded inventory refused", len(entries), err)
+	}
+	if err := os.WriteFile(filepath.Join(root, "overflow"), nil, 0600); err != nil {
+		t.Fatal(err)
+	}
+	if entries, err := readReviewBudgetDirectory(root); err == nil || entries != nil {
+		t.Fatal("oversize inventory accepted partially", len(entries), err)
+	}
+	link := filepath.Join(t.TempDir(), "linked-budget")
+	if err := os.Symlink(root, link); err != nil {
+		t.Fatal(err)
+	}
+	if entries, err := readReviewBudgetDirectory(link); err == nil || entries != nil {
+		t.Fatal("symlink budget inventory accepted", entries, err)
+	}
+}
diff --git a/internal/delivery/review_publication_adapter_integration_test.go b/internal/delivery/review_publication_adapter_integration_test.go
new file mode 100644
index 00000000..888e3953
--- /dev/null
+++ b/internal/delivery/review_publication_adapter_integration_test.go
@@ -0,0 +1,123 @@
+package delivery
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"io"
+	"net/http"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// This joins the actual adapter, credential fence and effect journal with a
+// deterministic transport. It does not qualify canonical lifecycle selection.
+func TestReviewPolicyAdapterPublishesAndReconcilesOneExactComment(t *testing.T) {
+	for _, lostReply := range []bool{false, true} {
+		t.Run(fmt.Sprint("lost_reply=", lostReply), func(t *testing.T) {
+			s, p, _ := standingFixture(t)
+			_, seed := reviewPublicationFixture(t)
+			seed.Input.Repository = p.Repository
+			findings := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: seed.Input, Status: "PASS", Coverage: "complete"}
+			p.ID = "review-adapter-integration"
+			p.Identity.AppID, p.Identity.ExpectedIntegrationID = "4796237", 4796237
+			p.ReviewPublication = &ReviewPublicationScope{OrganizationID: "org", ReviewPolicyDigest: findings.Input.ReviewPolicyDigest, ReviewerRoles: []string{findings.Input.ReviewerRole}, PublisherUserID: 123}
+			if err := s.Install(p); err != nil {
+				t.Fatal(err)
+			}
+			intent, err := s.PrepareReviewPublication(p.ID, "org", seed.AttemptID, findings)
+			if err != nil {
+				t.Fatal(err)
+			}
+			exchanges, posts, reads, lists := 0, 0, 0, 0
+			body := ""
+			comment := func() map[string]any {
+				return map[string]any{"id": 41, "body": body, "issue_url": fmt.Sprintf("https://api.github.com/repos/%s/issues/%d", p.Repository, findings.Input.PullRequest), "user": map[string]any{"id": 123}, "performed_via_github_app": map[string]any{"id": 4796237}}
+			}
+			newAdapter := func() GitHubReviewComments {
+				t.Helper()
+				adapter, err := s.newPolicyGitHubReviewComments(p.ID, "org", seed.AttemptID, findings, func(_ context.Context, input reviewartifact.Input) (bool, error) {
+					return input == findings.Input, nil
+				}, func(_ context.Context, _ DeliveryPolicy, scope InstallationScope) (InstallationToken, error) {
+					exchanges++
+					return InstallationToken{Token: "fixture-not-secret", ExpiresAt: time.Now().Add(time.Hour), Repositories: scope.Repositories, Permissions: scope.Permissions}, nil
+				})
+				if err != nil {
+					t.Fatal(err)
+				}
+				adapter.transport.client.Transport = reviewHTTPRoundTrip(func(r *http.Request) (*http.Response, error) {
+					if r.URL.Host != "api.github.com" || r.Header.Get("Authorization") != "Bearer fixture-not-secret" {
+						t.Fatal("unexpected provider identity")
+					}
+					status := http.StatusOK
+					var value any
+					listPath := fmt.Sprintf("/repos/%s/issues/%d/comments", p.Repository, findings.Input.PullRequest)
+					switch {
+					case r.Method == http.MethodGet && r.URL.Path == listPath:
+						lists++
+						value = []any{}
+						if body != "" {
+							value = []any{comment()}
+						}
+					case r.Method == http.MethodPost && r.URL.Path == listPath:
+						posts++
+						var payload struct {
+							Body string `json:"body"`
+						}
+						if json.NewDecoder(r.Body).Decode(&payload) != nil || payload.Body != intent.body() {
+							t.Fatal("publication changed exact rendered artifact")
+						}
+						body = payload.Body
+						if lostReply {
+							return nil, errors.New("fixture lost response after accepted write")
+						}
+						status, value = http.StatusCreated, comment()
+					case r.Method == http.MethodGet && r.URL.Path == fmt.Sprintf("/repos/%s/issues/comments/41", p.Repository):
+						reads++
+						value = comment()
+					default:
+						t.Fatalf("unexpected provider operation %s %s", r.Method, r.URL.Path)
+					}
+					raw, err := json.Marshal(value)
+					if err != nil {
+						t.Fatal(err)
+					}
+					return &http.Response{StatusCode: status, Header: http.Header{}, Body: io.NopCloser(strings.NewReader(string(raw))), Request: r}, nil
+				})
+				return adapter
+			}
+			adapter := newAdapter()
+			if exchanges != 0 {
+				t.Fatal("construction accessed credentials")
+			}
+			out, err := s.PublishReviewWithPolicy(context.Background(), p.ID, "org", seed.AttemptID, findings, adapter)
+			adapter.Close()
+			if lostReply {
+				if !errors.Is(err, ErrReviewPublicationUnknown) {
+					t.Fatal(out, err)
+				}
+				adapter = newAdapter()
+				out, err = s.ReconcileReviewWithPolicy(context.Background(), p.ID, "org", seed.AttemptID, findings, adapter)
+				adapter.Close()
+			}
+			if err != nil || out.State != "OBSERVED" || !out.SourceCurrent || out.Receipt == nil || out.Receipt.CommentID != 41 || posts != 1 || reads != 1 || lists < 2 {
+				t.Fatal("exact comment not independently acknowledged", out, err, posts, reads, lists)
+			}
+			wantExchanges := 1
+			if lostReply {
+				wantExchanges = 2
+			}
+			if exchanges != wantExchanges {
+				t.Fatal("credential exchange retried within provider instance", exchanges)
+			}
+			inspection, err := (DeliveryEffectStore{Root: s.Root}).InspectReviewPublication(intent)
+			if err != nil || inspection.State != "OBSERVED_HISTORICAL" || inspection.Receipt == nil || inspection.Receipt.CommentID != 41 {
+				t.Fatal(inspection, err)
+			}
+		})
+	}
+}
diff --git a/internal/delivery/review_publication_budget.go b/internal/delivery/review_publication_budget.go
index 51120267..6c6c7b22 100644
--- a/internal/delivery/review_publication_budget.go
+++ b/internal/delivery/review_publication_budget.go
@@ -4,6 +4,7 @@ import (
 	"context"
 	"errors"
 	"fmt"
+	"io"
 	"os"
 	"path/filepath"
 	"strings"
@@ -11,6 +12,7 @@ import (
 
 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"golang.org/x/sys/unix"
 )
 
 // Sweep is opt-in installed policy. Attempts include uncertain/crashed runs;
@@ -129,8 +131,8 @@ func readReviewPublicationBudget(root, dir string, intent ReviewPublicationInten
 			return out, unknown
 		}
 	}
-	entries, err := os.ReadDir(dir)
-	if err != nil || len(entries) > 64 {
+	entries, err := readReviewBudgetDirectory(dir)
+	if err != nil {
 		return out, unknown
 	}
 	allowedNames := map[string]bool{}
@@ -161,3 +163,32 @@ func readReviewPublicationBudget(root, dir string, intent ReviewPublicationInten
 	}
 	return out, nil
 }
+
+// Read one entry beyond the accepted limit rather than allocating an unbounded
+// directory listing. Refuse symlink/non-directory replacement and retain inode
+// identity through the read. This is observation, not a filesystem transaction.
+func readReviewBudgetDirectory(dir string) ([]os.DirEntry, error) {
+	unknown := errors.New("review.publication_budget_unknown")
+	before, err := os.Lstat(dir)
+	if err != nil || !before.IsDir() || seatprofile.ValidatePrivateDirectory(dir) != nil {
+		return nil, unknown
+	}
+	f, err := os.OpenFile(dir, os.O_RDONLY|unix.O_DIRECTORY|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0)
+	if err != nil {
+		return nil, unknown
+	}
+	defer f.Close()
+	opened, err := f.Stat()
+	if err != nil || !os.SameFile(before, opened) {
+		return nil, unknown
+	}
+	entries, err := f.ReadDir(65)
+	if (err != nil && !errors.Is(err, io.EOF)) || len(entries) > 64 {
+		return nil, unknown
+	}
+	after, err := os.Lstat(dir)
+	if err != nil || !os.SameFile(opened, after) || seatprofile.ValidatePrivateDirectory(dir) != nil {
+		return nil, unknown
+	}
+	return entries, nil
+}
diff --git a/internal/delivery/server_discovery_test.go b/internal/delivery/server_discovery_test.go
index 51e4d842..717daeaf 100644
--- a/internal/delivery/server_discovery_test.go
+++ b/internal/delivery/server_discovery_test.go
@@ -3,6 +3,7 @@ package delivery
 import (
 	"context"
 	"encoding/json"
+	"errors"
 	"fmt"
 	"net/http"
 	"net/http/httptest"
@@ -84,6 +85,12 @@ func TestServerDiscoverySeparatesSnapshotFromTarget(t *testing.T) {
 				if err == nil || !strings.Contains(err.Error(), tc.wantErr) || rows != nil {
 					t.Fatalf("rows=%v err=%v", rows, err)
 				}
+				if tc.moving {
+					var changed *serverSourceChangedError
+					if !errors.As(err, &changed) || !changed.observation.valid() || changed.observation.Before != target || changed.observation.After != stale {
+						t.Fatal("source movement lost exact revisions", err)
+					}
+				}
 				return
 			}
 			if err != nil {
diff --git a/internal/delivery/server_lifecycle.go b/internal/delivery/server_lifecycle.go
index d2e89280..30be46da 100644
--- a/internal/delivery/server_lifecycle.go
+++ b/internal/delivery/server_lifecycle.go
@@ -81,9 +81,34 @@ type ServerLifecycleResult struct {
 	Reason       string `json:"reason,omitempty"`
 }
 type ServerLifecycleReport struct {
-	PolicyID   string                  `json:"policy_id"`
-	At         time.Time               `json:"at"`
-	Candidates []ServerLifecycleResult `json:"candidates"`
+	PolicyDigest string                  `json:"policy_digest,omitempty"`
+	PolicyID     string                  `json:"policy_id"`
+	At           time.Time               `json:"at"`
+	Candidates   []ServerLifecycleResult `json:"candidates"`
+	SourceChange *ServerSourceChange     `json:"source_change,omitempty"`
+}
+
+// ServerSourceChange retains only validated target revisions and observation
+// time. It is diagnostic evidence, never a candidate or permission to retry.
+type ServerSourceChange struct {
+	Before     string    `json:"before"`
+	After      string    `json:"after"`
+	ObservedAt time.Time `json:"observed_at"`
+}
+
+func (s ServerSourceChange) valid() bool {
+	return validSHA(s.Before) && validSHA(s.After) && s.Before != s.After && !s.ObservedAt.IsZero()
+}
+
+type serverSourceChangedError struct{ observation ServerSourceChange }
+
+func (e *serverSourceChangedError) Error() string { return "ci.github_source_observation_changed" }
+
+type serverLifecycleHold struct {
+	PolicyDigest string              `json:"policy_digest,omitempty"`
+	State        string              `json:"state"`
+	Reason       string              `json:"reason"`
+	SourceChange *ServerSourceChange `json:"source_change,omitempty"`
 }
 type serverCandidate struct {
 	pull               int
@@ -129,7 +154,13 @@ func TickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleR
 	}
 	report, err := tickServerLifecycle(ctx, root, id)
 	if err != nil && ctx.Err() == nil {
-		if persistErr := queueJSON(hold, map[string]string{"state": "BLOCKED", "reason": err.Error()}, true); persistErr != nil {
+		held := serverLifecycleHold{State: "BLOCKED", Reason: err.Error(), PolicyDigest: report.PolicyDigest}
+		var changed *serverSourceChangedError
+		if errors.As(err, &changed) && changed.observation.valid() {
+			observation := changed.observation
+			held.SourceChange, report.SourceChange = &observation, &observation
+		}
+		if persistErr := queueJSON(hold, held, true); persistErr != nil {
 			return report, errors.Join(err, persistErr)
 		}
 	}
@@ -184,6 +215,7 @@ func tickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleR
 	if policy.ID != id || policy.validate() != nil {
 		return report, errors.New("ci.server_lifecycle_policy_invalid")
 	}
+	report.PolicyDigest = localci.Digest(policy)
 	template, publisher, err := serverLifecycleAuthorities(root, policy)
 	if err != nil {
 		return report, err
@@ -281,7 +313,7 @@ func (c GitHubAppClient) discoverServerCandidates(ctx context.Context, p Deliver
 		return nil, err
 	}
 	if current != target {
-		return nil, errors.New("ci.github_source_observation_changed")
+		return nil, &serverSourceChangedError{observation: ServerSourceChange{Before: target, After: current, ObservedAt: time.Now().UTC()}}
 	}
 	return candidates, nil
 }
diff --git a/internal/delivery/server_projection.go b/internal/delivery/server_projection.go
index 85b363ea..e47f90b1 100644
--- a/internal/delivery/server_projection.go
+++ b/internal/delivery/server_projection.go
@@ -15,14 +15,17 @@ import (
 // display its freshness; it is never evidence of current provider state,
 // independent approval, merge, or resource release.
 type ServerLifecycleProjection struct {
-	Schema     string                      `json:"schema"`
-	PolicyID   string                      `json:"policy_id"`
-	ReadAt     time.Time                   `json:"read_at"`
-	ObservedAt time.Time                   `json:"observed_at,omitempty"`
-	Freshness  string                      `json:"freshness"`
-	State      string                      `json:"state"`
-	Diagnostic *LifecycleDiagnostic        `json:"diagnostic,omitempty"`
-	Candidates []ServerCandidateProjection `json:"candidates"`
+	PolicyDigest  string `json:"policy_digest,omitempty"`
+	policyUnbound bool
+	Schema        string                      `json:"schema"`
+	PolicyID      string                      `json:"policy_id"`
+	ReadAt        time.Time                   `json:"read_at"`
+	ObservedAt    time.Time                   `json:"observed_at,omitempty"`
+	Freshness     string                      `json:"freshness"`
+	State         string                      `json:"state"`
+	Diagnostic    *LifecycleDiagnostic        `json:"diagnostic,omitempty"`
+	Candidates    []ServerCandidateProjection `json:"candidates"`
+	SourceChange  *ServerSourceChange         `json:"source_change,omitempty"`
 }
 
 type ServerCandidateProjection struct {
@@ -56,13 +59,32 @@ func ReadServerLifecycleProjection(root, id string, now time.Time, maxAge time.D
 		if err := decodeProjectionDocument(reportBytes, &report); err != nil {
 			return out, err
 		}
-		if report.PolicyID != id || report.At.IsZero() || report.At.After(now) {
+		if report.PolicyID != id || report.At.IsZero() || report.At.After(now) || len(report.Candidates) > 26 {
 			return out, errors.New("ci.lifecycle_projection_evidence_invalid")
 		}
+		if report.PolicyDigest != "" && !validDigest("sha256:"+report.PolicyDigest) {
+			return out, errors.New("ci.lifecycle_projection_evidence_invalid")
+		}
+		out.PolicyDigest, out.policyUnbound = report.PolicyDigest, report.PolicyDigest == ""
 		out.ObservedAt, out.State, out.Freshness = report.At, "OBSERVED", "recent"
 		if now.Sub(report.At) > maxAge {
 			out.Freshness = "stale"
 		}
+		if report.SourceChange != nil {
+			// Discovery aborted before candidate processing. A caller may retain
+			// that returned report, but it cannot also claim processed candidates.
+			change := report.SourceChange
+			if !change.valid() || change.ObservedAt.Before(report.At) || change.ObservedAt.After(now) || len(report.Candidates) != 0 {
+				return out, errors.New("ci.lifecycle_projection_evidence_invalid")
+			}
+			out.SourceChange, out.State, out.ObservedAt = change, "BLOCKED", change.ObservedAt
+			diagnostic := DiagnoseLifecycle("ci.github_source_observation_changed")
+			out.Diagnostic = &diagnostic
+			out.Freshness = "recent"
+			if now.Sub(change.ObservedAt) > maxAge {
+				out.Freshness = "stale"
+			}
+		}
 		seen := map[int]bool{}
 		for _, row := range report.Candidates {
 			if row.PullRequest < 0 || seen[row.PullRequest] || !validSHA(row.Head) || !validSHA(row.Base) || (row.BaseSnapshot != "" && !validSHA(row.BaseSnapshot)) || (row.RequestID != "" && !validDigest("sha256:"+row.RequestID)) {
@@ -84,16 +106,27 @@ func ReadServerLifecycleProjection(root, id string, now time.Time, maxAge time.D
 		}
 	}
 	if holdBytes != nil {
-		var hold struct {
-			State  string `json:"state"`
-			Reason string `json:"reason"`
-		}
+		var hold serverLifecycleHold
 		if err := decodeProjectionDocument(holdBytes, &hold); err != nil {
 			return out, err
 		}
 		if hold.State != "BLOCKED" || hold.Reason == "" {
 			return out, errors.New("ci.lifecycle_projection_evidence_invalid")
 		}
+		if hold.PolicyDigest == "" {
+			out.policyUnbound = true
+		} else {
+			if !validDigest("sha256:"+hold.PolicyDigest) || (out.PolicyDigest != "" && out.PolicyDigest != hold.PolicyDigest) {
+				return out, errors.New("ci.lifecycle_projection_evidence_invalid")
+			}
+			out.PolicyDigest = hold.PolicyDigest
+		}
+		if hold.SourceChange != nil {
+			if hold.Reason != "ci.github_source_observation_changed" || !hold.SourceChange.valid() || hold.SourceChange.ObservedAt.After(now) {
+				return out, errors.New("ci.lifecycle_projection_evidence_invalid")
+			}
+			out.SourceChange = hold.SourceChange
+		}
 		d := DiagnoseLifecycle(hold.Reason)
 		out.State, out.Diagnostic = "HELD", &d
 		// Old reports remain useful history, but a hold supersedes their status.
diff --git a/internal/delivery/server_projection_pinned.go b/internal/delivery/server_projection_pinned.go
new file mode 100644
index 00000000..a8bda7df
--- /dev/null
+++ b/internal/delivery/server_projection_pinned.go
@@ -0,0 +1,44 @@
+package delivery
+
+import (
+	"bytes"
+	"errors"
+	"path/filepath"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// ReadPinnedServerLifecycleProjection binds an externally scoped observer to
+// installed controller policy identity. It does not renew publisher authority.
+func ReadPinnedServerLifecycleProjection(root, id, policyDigest string, now time.Time, maxAge time.Duration) (ServerLifecycleProjection, error) {
+	fail := errors.New("ci.controller_observation_policy_unavailable")
+	if !authorityName(id) || !validDigest("sha256:"+policyDigest) {
+		return ServerLifecycleProjection{}, fail
+	}
+	for _, dir := range []string{root, filepath.Join(root, "server-ci"), filepath.Join(root, "server-ci", "policies")} {
+		if seatprofile.ValidatePrivateDirectory(dir) != nil {
+			return ServerLifecycleProjection{}, fail
+		}
+	}
+	path := filepath.Join(root, "server-ci", "policies", id+".json")
+	before, err := seatprofile.ReadPrivateDocument(path)
+	var policy ServerLifecyclePolicy
+	if err != nil || authorityjson.Decode(before, &policy) != nil || policy.ID != id || policy.validate() != nil || localci.Digest(policy) != policyDigest {
+		return ServerLifecycleProjection{}, fail
+	}
+	view, err := ReadServerLifecycleProjection(root, id, now, maxAge)
+	if err != nil {
+		return view, err
+	}
+	if view.policyUnbound || view.PolicyDigest != policyDigest {
+		return ServerLifecycleProjection{}, fail
+	}
+	after, err := seatprofile.ReadPrivateDocument(path)
+	if err != nil || !bytes.Equal(before, after) {
+		return ServerLifecycleProjection{}, fail
+	}
+	return view, nil
+}
diff --git a/internal/delivery/server_projection_test.go b/internal/delivery/server_projection_test.go
index 3afc73e6..20fa4279 100644
--- a/internal/delivery/server_projection_test.go
+++ b/internal/delivery/server_projection_test.go
@@ -55,6 +55,31 @@ func TestServerProjectionIsReadOnlyAndDoesNotHideHold(t *testing.T) {
 	if !reflect.DeepEqual(before, after) || !reflect.DeepEqual(heldBefore, heldAfter) {
 		t.Fatal("projection mutated evidence")
 	}
+	for _, mode := range []string{"valid", "same-revision", "invalid-revision", "future", "wrong-reason"} {
+		change := ServerSourceChange{Before: strings.Repeat("c", 40), After: strings.Repeat("d", 40), ObservedAt: now.Add(-time.Second)}
+		hold := serverLifecycleHold{State: "BLOCKED", Reason: "ci.github_source_observation_changed", SourceChange: &change}
+		switch mode {
+		case "same-revision":
+			change.After = change.Before
+		case "invalid-revision":
+			change.Before = "invalid"
+		case "future":
+			change.ObservedAt = now.Add(time.Second)
+		case "wrong-reason":
+			hold.Reason = "ci.other"
+		}
+		if err := queueJSON(holdPath, hold, false); err != nil {
+			t.Fatal(err)
+		}
+		view, err := ReadServerLifecycleProjection(root, "test", now, time.Minute)
+		if mode == "valid" {
+			if err != nil || view.SourceChange == nil || *view.SourceChange != change || view.State != "HELD" || len(view.Candidates) != 1 || view.Candidates[0].Head != report.Candidates[0].Head {
+				t.Fatal("source change obscured historical evidence", view, err)
+			}
+		} else if err == nil {
+			t.Fatal("invalid source change projected", mode, view)
+		}
+	}
 }
 
 func TestServerProjectionRefusesMalformedAndUnsafeEvidence(t *testing.T) {
diff --git a/internal/delivery/server_source_report_test.go b/internal/delivery/server_source_report_test.go
new file mode 100644
index 00000000..6c959e72
--- /dev/null
+++ b/internal/delivery/server_source_report_test.go
@@ -0,0 +1,50 @@
+package delivery
+
+import (
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+	"time"
+)
+
+func TestServerSourceChangeReportCannotClaimProcessedCandidates(t *testing.T) {
+	for _, mode := range []string{"valid", "before-report", "future", "invalid", "candidate-pass"} {
+		t.Run(mode, func(t *testing.T) {
+			root, err := filepath.EvalSymlinks(t.TempDir())
+			if err != nil {
+				t.Fatal(err)
+			}
+			if err := os.Chmod(root, 0700); err != nil {
+				t.Fatal(err)
+			}
+			now := time.Now().UTC()
+			change := ServerSourceChange{Before: strings.Repeat("a", 40), After: strings.Repeat("b", 40), ObservedAt: now.Add(-time.Second)}
+			report := ServerLifecycleReport{PolicyID: "fixture", At: now.Add(-2 * time.Second), Candidates: []ServerLifecycleResult{}, SourceChange: &change}
+			switch mode {
+			case "before-report":
+				change.ObservedAt = report.At.Add(-time.Second)
+			case "future":
+				change.ObservedAt = now.Add(time.Second)
+			case "invalid":
+				change.After = "unknown"
+			case "candidate-pass":
+				report.Candidates = []ServerLifecycleResult{{PullRequest: 132, Head: change.Before, Base: change.After, State: "PASSED"}}
+			}
+			path := filepath.Join(root, "server-ci", "reports", "fixture.json")
+			if err := queueJSON(path, report, false); err != nil {
+				t.Fatal(err)
+			}
+			out, err := ReadServerLifecycleProjection(root, "fixture", now, time.Minute)
+			if mode != "valid" {
+				if err == nil {
+					t.Fatal("contradictory diagnostic accepted", out)
+				}
+				return
+			}
+			if err != nil || out.State != "BLOCKED" || out.Diagnostic == nil || out.SourceChange == nil || *out.SourceChange != change || len(out.Candidates) != 0 {
+				t.Fatal(out, err)
+			}
+		})
+	}
+}
diff --git a/internal/service/architect_visibility.go b/internal/service/architect_visibility.go
index eb715600..b2bec16b 100644
--- a/internal/service/architect_visibility.go
+++ b/internal/service/architect_visibility.go
@@ -15,6 +15,7 @@ import (
 )
 
 func (c *Coordinator) architectFacts(r *lifecycle.OperatorObservation) {
+	c.ciObservationFacts(r)
 	c.architectRecoveryFacts(r)
 	c.standingRecoveryFacts(r)
 	endpoints, err := c.lifecycle.Store.Endpoints()
diff --git a/internal/service/ci_observation.go b/internal/service/ci_observation.go
new file mode 100644
index 00000000..e1daeff0
--- /dev/null
+++ b/internal/service/ci_observation.go
@@ -0,0 +1,100 @@
+package service
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"errors"
+	"path/filepath"
+	"strconv"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
+	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+	"github.com/zeroemployeeorg/zero-employee/internal/operator"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+type ciObservationScope struct {
+	ID           string         `json:"id"`
+	Scope        operator.Scope `json:"scope"`
+	RuntimeRoot  string         `json:"runtime_root"`
+	PolicyID     string         `json:"policy_id"`
+	PolicyDigest string         `json:"policy_digest"`
+}
+
+// Only startup configuration supplies roots. Loading it does not open a CI
+// client, change a policy, create a root or start a controller.
+func (c *Coordinator) loadCIObservations() error {
+	if c.CIObservationPath == "" && c.CIObservationSHA256 == "" {
+		return nil
+	}
+	fail := errors.New("ci.observation_configuration_invalid")
+	if !filepath.IsAbs(c.CIObservationPath) || len(c.ciObservations) != 0 {
+		return fail
+	}
+	raw, err := seatprofile.ReadPrivateDocument(c.CIObservationPath)
+	if err != nil {
+		return fail
+	}
+	digest := sha256.Sum256(raw)
+	if hex.EncodeToString(digest[:]) != c.CIObservationSHA256 {
+		return fail
+	}
+	var scopes []ciObservationScope
+	if operator.Decode(raw, &scopes) != nil || len(scopes) < 1 || len(scopes) > 128 {
+		return fail
+	}
+	ids, sources := map[string]bool{}, map[string]bool{}
+	for _, scope := range scopes {
+		decoded, err := hex.DecodeString(scope.PolicyDigest)
+		if err != nil || len(decoded) != sha256.Size || hex.EncodeToString(decoded) != scope.PolicyDigest {
+			return fail
+		}
+		key := scope.RuntimeRoot + "\x00" + scope.PolicyID
+		if !operator.ID(scope.ID) || !scope.Scope.Valid() || !operator.ID(scope.PolicyID) || !filepath.IsAbs(scope.RuntimeRoot) || filepath.Clean(scope.RuntimeRoot) != scope.RuntimeRoot || strings.ContainsRune(scope.RuntimeRoot, '\x00') || ids[scope.ID] || sources[key] {
+			return fail
+		}
+		ids[scope.ID], sources[key] = true, true
+	}
+	c.ciObservations = scopes
+	return nil
+}
+
+func (c *Coordinator) ciObservationFacts(r *lifecycle.OperatorObservation) {
+	for _, scope := range c.ciObservations {
+		if scope.Scope.Organization != r.Organization {
+			continue
+		}
+		fact := lifecycle.OperatorFact{Kind: "CI_CONTROLLER", Source: "retained-controller-projection", Project: scope.Scope.Project, Reference: scope.ID, State: "UNKNOWN", Evidence: []string{"policy_id=" + scope.PolicyID, "provider_freshness=not_observed"}}
+		view, err := delivery.ReadPinnedServerLifecycleProjection(scope.RuntimeRoot, scope.PolicyID, scope.PolicyDigest, time.Now().UTC(), 5*time.Minute)
+		if err != nil {
+			fact.Evidence = append(fact.Evidence, "ci.controller_evidence_unavailable")
+			r.Facts = append(r.Facts, fact)
+			continue
+		}
+		fact.State = view.State
+		fact.Evidence = append(fact.Evidence, "retained_freshness="+view.Freshness)
+		if !view.ObservedAt.IsZero() {
+			fact.AsOf = view.ObservedAt.Format(time.RFC3339Nano)
+		}
+		if view.Diagnostic != nil {
+			fact.Action, fact.ActionOwner = view.Diagnostic.SafeAction, view.Diagnostic.NextActor
+			fact.Evidence = append(fact.Evidence, "diagnostic_class="+view.Diagnostic.Class)
+		}
+		if view.SourceChange != nil {
+			fact.Evidence = append(fact.Evidence, "target_before="+view.SourceChange.Before, "target_after="+view.SourceChange.After, "target_observed_at="+view.SourceChange.ObservedAt.Format(time.RFC3339Nano))
+		}
+		r.Facts = append(r.Facts, fact)
+		for _, candidate := range view.Candidates {
+			row := lifecycle.OperatorFact{Kind: "CI_CANDIDATE_HISTORY", Source: fact.Source, Project: fact.Project, Reference: scope.ID + "/" + strconv.Itoa(candidate.PullRequest), State: candidate.State, AsOf: fact.AsOf, Dependencies: []string{scope.ID}, Evidence: []string{"head_sha=" + candidate.Head, "base_sha=" + candidate.Base, "controller_state=" + view.State, "provider_freshness=not_observed"}}
+			if candidate.RequestID != "" {
+				row.Evidence = append(row.Evidence, "request_id="+candidate.RequestID)
+			}
+			if candidate.Diagnostic != nil {
+				row.Action, row.ActionOwner = candidate.Diagnostic.SafeAction, candidate.Diagnostic.NextActor
+			}
+			r.Facts = append(r.Facts, row)
+		}
+	}
+}
diff --git a/internal/service/ci_observation_test.go b/internal/service/ci_observation_test.go
new file mode 100644
index 00000000..5ba831ed
--- /dev/null
+++ b/internal/service/ci_observation_test.go
@@ -0,0 +1,114 @@
+package service
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"encoding/json"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
+	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+	"github.com/zeroemployeeorg/zero-employee/internal/operator"
+)
+
+func TestCIObservationConfigurationPinsScopeAndPreservesHeldHistory(t *testing.T) {
+	root, err := filepath.EvalSymlinks(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Chmod(root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	scope := ciObservationScope{ID: "controller", Scope: operator.Scope{Organization: "org", Project: "project"}, RuntimeRoot: root, PolicyID: "policy"}
+	policy := delivery.ServerLifecyclePolicy{Schema: "zeo.server-lifecycle-policy/v1", ID: scope.PolicyID, TemplatePlanID: "template", TemplateDigest: strings.Repeat("a", 64), PublisherPolicyID: "publisher", PublisherDigest: strings.Repeat("b", 64), FirstPipeline: 1, MaxCandidates: 25, MaxSourceBytes: 1 << 20, MaxRequests: 100, MaxStoredSourceBytes: 2 << 20, FetchTimeoutSeconds: 30}
+	scope.PolicyDigest = localci.Digest(policy)
+	policyDir := filepath.Join(root, "server-ci", "policies")
+	if err := os.MkdirAll(policyDir, 0700); err != nil {
+		t.Fatal(err)
+	}
+	policyBytes, _ := json.Marshal(policy)
+	policyPath := filepath.Join(policyDir, policy.ID+".json")
+	if err := os.WriteFile(policyPath, policyBytes, 0600); err != nil {
+		t.Fatal(err)
+	}
+	raw, _ := json.Marshal([]ciObservationScope{scope})
+	digest := sha256.Sum256(raw)
+	config := filepath.Join(root, "observation-config.json")
+	if err := os.WriteFile(config, raw, 0600); err != nil {
+		t.Fatal(err)
+	}
+	c := &Coordinator{CIObservationPath: config, CIObservationSHA256: hex.EncodeToString(digest[:])}
+	if err := c.loadCIObservations(); err != nil {
+		t.Fatal(err)
+	}
+	foreign := lifecycle.OperatorObservation{Organization: "other"}
+	c.ciObservationFacts(&foreign)
+	if len(foreign.Facts) != 0 {
+		t.Fatal("cross-organization controller exposed", foreign)
+	}
+	for _, name := range []string{"reports", "held"} {
+		if err := os.MkdirAll(filepath.Join(root, "server-ci", name), 0700); err != nil {
+			t.Fatal(err)
+		}
+	}
+	report := delivery.ServerLifecycleReport{PolicyID: scope.PolicyID, PolicyDigest: scope.PolicyDigest, At: time.Now().UTC().Add(-time.Minute), Candidates: []delivery.ServerLifecycleResult{{PullRequest: 132, Head: strings.Repeat("a", 40), Base: strings.Repeat("b", 40), State: "PASSED"}}}
+	reportBytes, _ := json.Marshal(report)
+	reportPath := filepath.Join(root, "server-ci", "reports", "policy.json")
+	if err := os.WriteFile(reportPath, reportBytes, 0600); err != nil {
+		t.Fatal(err)
+	}
+	hold, _ := json.Marshal(map[string]string{"state": "BLOCKED", "reason": "ci.github_source_observation_changed", "policy_digest": scope.PolicyDigest})
+	holdPath := filepath.Join(root, "server-ci", "held", "policy.json")
+	if err := os.WriteFile(holdPath, hold, 0600); err != nil {
+		t.Fatal(err)
+	}
+	view := lifecycle.OperatorObservation{Organization: "org"}
+	c.ciObservationFacts(&view)
+	if len(view.Facts) != 2 || view.Facts[0].State != "HELD" || view.Facts[0].ActionOwner == "" || view.Facts[1].Kind != "CI_CANDIDATE_HISTORY" || view.Facts[1].State != "PASSED" {
+		t.Fatal("held history lost", view)
+	}
+	for _, fact := range view.Facts {
+		if strings.Contains(strings.Join(fact.Evidence, " "), root) {
+			t.Fatal("private root exposed", fact)
+		}
+	}
+	after, _ := os.ReadFile(reportPath)
+	if !reflect.DeepEqual(after, reportBytes) {
+		t.Fatal("observation changed report")
+	}
+	after, _ = os.ReadFile(holdPath)
+	if !reflect.DeepEqual(after, hold) {
+		t.Fatal("observation changed hold")
+	}
+	policy.PublisherPolicyID = "different-publisher"
+	policyBytes, _ = json.Marshal(policy)
+	if err := os.WriteFile(policyPath, policyBytes, 0600); err != nil {
+		t.Fatal(err)
+	}
+	replaced := lifecycle.OperatorObservation{Organization: "org"}
+	c.ciObservationFacts(&replaced)
+	if len(replaced.Facts) != 1 || replaced.Facts[0].State != "UNKNOWN" {
+		t.Fatal("replacement policy exposed old scoped history", replaced)
+	}
+	// Even after a new mapping pin is admitted, old report/hold bytes cannot
+	// be relabeled as evidence produced by that replacement policy.
+	c.ciObservations[0].PolicyDigest = localci.Digest(policy)
+	replaced = lifecycle.OperatorObservation{Organization: "org"}
+	c.ciObservationFacts(&replaced)
+	if len(replaced.Facts) != 1 || replaced.Facts[0].State != "UNKNOWN" {
+		t.Fatal("new policy pin adopted old evidence", replaced)
+	}
+	if err := os.WriteFile(config, append(raw, ' '), 0600); err != nil {
+		t.Fatal(err)
+	}
+	changed := &Coordinator{CIObservationPath: config, CIObservationSHA256: c.CIObservationSHA256}
+	if err := changed.loadCIObservations(); err == nil || len(changed.ciObservations) != 0 {
+		t.Fatal("changed configuration accepted")
+	}
+}
diff --git a/internal/service/coordinator.go b/internal/service/coordinator.go
index 66622e12..7f786de4 100644
--- a/internal/service/coordinator.go
+++ b/internal/service/coordinator.go
@@ -38,6 +38,9 @@ type Coordinator struct {
 	RecoveryScopes         map[string]standingrecovery.Store
 	RecoveryProposalPath   string
 	RecoveryProposalSHA256 string
+	CIObservationPath      string
+	CIObservationSHA256    string
+	ciObservations         []ciObservationScope
 	RuntimeRoot            string
 	Debug                  bool
 	Executable             string
@@ -106,6 +109,9 @@ func (c *Coordinator) Run(ctx context.Context) (runErr error) {
 	if err := c.loadRecoveryProposals(); err != nil {
 		return err
 	}
+	if err := c.loadCIObservations(); err != nil {
+		return err
+	}
 	if c.RuntimeFactory == nil {
 		c.RuntimeFactory = func(mode fake.Mode) providers.IntelligenceRuntime {
 			runtime := fake.New(mode)
```
