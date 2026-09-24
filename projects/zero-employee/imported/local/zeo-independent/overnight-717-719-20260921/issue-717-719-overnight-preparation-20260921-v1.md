# Issues 717/719 — overnight preparation, checkpoint 1

2026-09-21. Operator requested unsupervised implementation of both issues.
Local branch `codex/ci-review-reliability-20260921`, base main `9ed71c3e`,
prepared head `1d25f96a`. Nothing in this source packet is qualified or activated.

Prepared: R-21 discovery and signed snapshot evidence; F-21 structured bounded
storage observations; F-23 independently read-back check identity with additive
immutable publication records; first 719 A3/A8 slice (fixed provider diagnostics
and local read-only CLI projection); F-18 socket readiness at install. Exact
implementation and regression-test bytes follow. Installed gofmt and static
commit hooks passed. Candidate compilation, behavioral tests, and make verify
have NOT run: R-20's named execution-venue boundary remains in effect.

PR132 current head `6a67eaf626d49fbf7da49e7049f402a7a0143931`: pipeline56,
workflow135, agent4 completed SUCCESS, full make verify GREEN. Evidence:
`pr131-reconcile-20260921/provider-94305852`. This does not transfer the previous
head's App attestation. The parked controller still needs the named retry/start
act. No restart, relocation, merge, credential, ruleset, owner or DuckTyper act
was performed during this checkpoint.

Act9 Go source follows the patch. Original A-3 fixture SHA
`08b416ef2e4f1ee15b63433f7e90f00db274d978024feb22f030565f61489674` was installed,
revoked, independently read back, and probed in a NEW scratch runtime by the
unchanged qualified binary `54800dd4…`. The probe returned exit1 and exactly
`zeo: delivery.policy_revoked`; additive subset metadata and three negative
subset cases were rehearsed. Evidence directory:
`overnight-717-719-20260921/act9-a3-rehearsal-3685746340`.

Go source SHA `f295681ded708b8130a6e249d34861830e7cb1d640272e7cf375a31a97f61ec0`.
Compiled helper SHA `a8a17e55a1f8969acb23f4aa9b74094649d2daefab22342e9701bb2315790894`.
`--check` STOPPED at the missing independent
`r16a-transfer-20260920/standing-attestation-verified.json`. The helper does not
manufacture that marker. `--revoke` was NOT invoked. Live act9 remains reserved;
this is a reviewed-path preparation and scratch rehearsal, not SOW-01 shipped.

The implementation program remains active. Full 719 ledger/review orchestration,
runtime/UI integration, C-1 custody handling, venue/port/host-key/reboot work and
the other accepted 717 findings remain open. The proposed `require_current_base`
source default is false as R-21 recommends; live policy selection is still Rod's.

## Exact prepared patch (base 9ed71c3e through 1d25f96a)

```diff
diff --git a/cmd/zeo/ci_server.go b/cmd/zeo/ci_server.go
index 160034ce..31312e91 100644
--- a/cmd/zeo/ci_server.go
+++ b/cmd/zeo/ci_server.go
@@ -14,7 +14,7 @@ import (
 
 func serverCICommand(args []string) error {
 	if len(args) == 0 {
-		return errors.New("usage: zeo ci server <install|tick|serve> --runtime-root ROOT --policy ID")
+		return errors.New("usage: zeo ci server <install|status|tick|serve|request|retry> --runtime-root ROOT --policy ID")
 	}
 	flags := flag.NewFlagSet("ci server", flag.ContinueOnError)
 	root := flags.String("runtime-root", "", "private CI runtime root")
@@ -29,6 +29,13 @@ func serverCICommand(args []string) error {
 	if flags.NArg() != 0 || *root == "" || *interval < 5 || *interval > 300 {
 		return errors.New("ci.server_options_invalid")
 	}
+	if args[0] == "status" {
+		projection, err := delivery.ReadServerLifecycleProjection(*root, *id, time.Now().UTC(), 5*time.Minute)
+		if err != nil {
+			return err
+		}
+		return writeBufferedJSON(projection)
+	}
 	if args[0] == "install" {
 		var p delivery.ServerLifecyclePolicy
 		if err := readSingleJSON(*file, &p); err != nil {
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
new file mode 100644
index 00000000..f8717db4
--- /dev/null
+++ b/docs/ci-review-reliability-20260921.md
@@ -0,0 +1,87 @@
+# CI and review reliability preparation
+
+Prepared against main `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b` for org
+issues 717 and 719. This document records implementation scope, not activation
+or qualification evidence.
+
+## Discovery and storage observations (717 R-21 / F-21)
+
+Discovery sorts admitted pull requests by number, records each PR's
+`base_snapshot` separately from the current comparison target (`base`), and
+re-reads the target before returning. An actual target movement, invalid source
+SHA, authentication failure, or transport failure still refuses the whole pass.
+Rows beyond `MaxCandidates` are deferred. An explicit request applies the row
+policy and limit to the requested pull; an unrelated blocked row cannot veto it.
+
+The proposed publisher option `require_current_base` defaults to false in source.
+When true, a stale snapshot produces `BLOCKED/ci.server_stale_base` for that row.
+This is the recommended default from R-21, prepared for review; selecting and
+installing the production policy remains an operator decision. No live policy
+was changed. Snapshot bytes enter the admitted plan digest and signed receipt;
+publication checks the recorded snapshot and current comparison target. Old
+plans without the field retain their original publication predicate. Omitted
+new fields preserve existing policy and receipt serialization.
+
+Storage identity failures retain the mount, volume/parent call site, wrapped
+error, and at most 4096 UTF-8 bytes each of cause and stderr in worker observation
+JSON. The fixed refusal code remains `ci.storage_identity_unavailable`. A timeout
+retains both the deadline and process failure. This supplies the evidence needed
+for C-1; it does not classify an unobserved volume as safe or alter custody,
+fencing, reservations, or recovery behavior.
+
+Regression coverage prepared: stale and current PRs together, strict per-row
+policy, explicit request isolation, deterministic N+1 deferral, duplicate list
+entries, malformed source, 401 refusal, target race, stale snapshot publication,
+snapshot in a verified signed receipt, deadline/exit diagnostics, parent versus
+volume attribution, and bounded valid UTF-8 diagnostic output.
+
+Validation so far is installed `gofmt` plus whitespace checks only. Behavioral
+tests and full `make verify` require an authorized isolated execution venue.
+Neither a new binary nor these policies have been installed or activated.
+
+## Publication identity, status projection, and install readiness
+
+F-23 now retains `check_run_id` after independent readback proves the same
+positive numeric ID, completed status, App, head, conclusion and receipt digest.
+New publication records use a `-v2.json` suffix so previously immutable records
+remain readable without being overwritten by the added field.
+
+The first A3/A8 source slice adds `zeo ci server status`: bounded, private local
+report/hold reads, read-again consistency checks, exact source rows, report time,
+and recent/stale/held/unknown freshness. A hold supersedes the overall status of
+older successful rows. This is a reusable read-only projection, not a fresh
+provider observation or a claim of approval, merge, or resource release. CLI
+integration is prepared; Architect UI/socket integration and the full review
+lifecycle remain outstanding. Fixed diagnostic classes identify the stage,
+next actor, and safe next operation. GitHub 401/403/429 responses retain status
+without returning provider bodies or automatically replaying requests.
+
+F-18 refuses worker installation when the policy's socket directory is missing,
+public, a symlink or a file. It requires an existing private directory; it never
+creates or changes permissions on an arbitrary policy-supplied host path. The
+crash-recovery fixture shares the same private socket path across parent/child
+processes so the test retains its exact ownership digest across crashes.
+
+These additional behavioral tests are prepared but have not run in an isolated
+venue. Only source formatting and commit-hook checks have passed.
+
+## Remaining program
+
+717 also requires act-9 Go revocation preparation/rehearsal and independently
+verified revocation; C-1 custody-safe transient observation handling; generated
+worker scheduling settings; retained numeric check IDs; host key persistence and
+reconciliation; venue storage/TTL/teardown; controller consolidation and explicit
+repository admission; socket/port/reboot recovery; publisher renewal; and the
+remaining findings in the issue's accepted backlog. Operational acts stay bound
+to their named operator authority and stage prerequisites.
+
+719 is a program, including the work-ledger design in comment 5745116008. Its
+first slice is bounded diagnostics and a shared read-only lifecycle projection.
+Subsequent slices are durable exact-source attempts and publication recovery;
+typed informational findings and credential-free containment; coalescing and
+receipt-bound retention; bounded panels and usage accounting; finite remediation
+loops; and explicit repository admission through the consolidated controller.
+The ledger must reuse the existing runtime store and socket authority, preserve
+content-addressed records offline, enforce seat lanes, and treat GitHub as a
+reconciled projection. No informational finding substitutes for independent
+approval, a signed gate receipt, or merge authority.
diff --git a/internal/delivery/authority_store.go b/internal/delivery/authority_store.go
index 29ba893d..a559eee7 100644
--- a/internal/delivery/authority_store.go
+++ b/internal/delivery/authority_store.go
@@ -18,6 +18,7 @@ import (
 // by the runtime socket or a transaction caller. Same-UID file access is trusted;
 // this is durable delegated authority, not a sandbox or an identity assertion.
 type DeliveryPolicy struct {
+	RequireCurrentBase  bool                       `json:"require_current_base,omitempty"`
 	CIPolicyAdmission   *runtimecutover.PinnedFile `json:"ci_policy_admission,omitempty"`
 	ID                  string                     `json:"id"`
 	Repository          string                     `json:"repository"`
diff --git a/internal/delivery/github_client.go b/internal/delivery/github_client.go
index da3e796a..886a02ee 100644
--- a/internal/delivery/github_client.go
+++ b/internal/delivery/github_client.go
@@ -79,6 +79,10 @@ func (c GitHubAppClient) do(ctx context.Context, method, path string, body any,
 	defer response.Body.Close()
 	if response.StatusCode < 200 || response.StatusCode >= 300 {
 		_, _ = io.Copy(io.Discard, response.Body)
+		switch response.StatusCode {
+		case http.StatusUnauthorized, http.StatusForbidden, http.StatusTooManyRequests:
+			return "github_app.provider_http_" + strconv.Itoa(response.StatusCode)
+		}
 		return diagProviderRefused
 	}
 	if target == nil {
diff --git a/internal/delivery/lifecycle_diagnostic.go b/internal/delivery/lifecycle_diagnostic.go
new file mode 100644
index 00000000..13ffedba
--- /dev/null
+++ b/internal/delivery/lifecycle_diagnostic.go
@@ -0,0 +1,58 @@
+package delivery
+
+import "strings"
+
+// LifecycleDiagnostic is presentation data. It grants no retry, credential,
+// execution or publication authority. Unknown provider text is never echoed.
+type LifecycleDiagnostic struct {
+	Class      string `json:"class"`
+	Stage      string `json:"stage"`
+	NextActor  string `json:"next_actor"`
+	SafeAction string `json:"safe_action"`
+}
+
+func DiagnoseLifecycle(code string) LifecycleDiagnostic {
+	d := LifecycleDiagnostic{Class: "unknown", Stage: "observation", NextActor: "runtime", SafeAction: "Inspect retained evidence; preserve unresolved effects."}
+	// Match complete fixed codes only. Raw stderr, URLs and credential-bearing
+	// provider bodies cannot become either a classification or display text.
+	switch code {
+	case "ci.server_http_401", "app_auth.installation_token_http_401", "github_app.provider_http_401":
+		d = LifecycleDiagnostic{"provider_auth", "provider", "operator", "Repair the admitted identity; do not retry authentication automatically."}
+	case "ci.server_http_403", "app_auth.installation_token_http_403", "github_app.provider_http_403":
+		d = LifecycleDiagnostic{"provider_scope", "provider", "operator", "Inspect admitted repository permissions before an explicitly authorized retry."}
+	case "ci.server_http_429", "app_auth.installation_token_http_429", "github_app.provider_http_429":
+		d = LifecycleDiagnostic{"rate_limit", "provider", "runtime", "Wait for the provider observation window; reconcile any uncertain write before retrying it."}
+	case "ci.github_source_observation_changed", "ci.github_source_superseded", "ci.server_stale_base", "ci.receipt_superseded":
+		d = LifecycleDiagnostic{"stale_source", "source", "runtime", "Read the current head and comparison target; qualify the admitted current tuple."}
+	case "ci.storage_identity_unavailable", "ci.server_unavailable", "ci.worker_transport_unavailable":
+		d = LifecycleDiagnostic{"executor_unavailable", "execution", "runtime", "Inspect bounded observation evidence and retained custody before recovery."}
+	case "ci.server_lifecycle_authority_mismatch", "ci.delivery_policy_mismatch", "ci.server_credential_policy_mismatch":
+		d = LifecycleDiagnostic{"admission_mismatch", "admission", "operator", "Compare installed admission digests; qualify any replacement through the supported path."}
+	case "ci.receipt_invalid", "ci.server_evidence_changed_after_signing", "ci.server_range_evidence_incomplete":
+		d = LifecycleDiagnostic{"receipt_invalid", "receipt", "runtime", "Retain the failed evidence and obtain a fresh qualification; never manufacture success."}
+	case "ci.check_not_converged", "ci.server_trigger_requires_reconciliation", "ci.check_conflict":
+		d = LifecycleDiagnostic{"publication_unknown", "publication", "runtime", "Observe the existing provider effect by exact identity before any new write."}
+	case "ci.server_candidate_limit":
+		d = LifecycleDiagnostic{"capacity_deferred", "admission", "runtime", "Wait for an admitted candidate slot; retain this deferred row."}
+	case diagProviderUnavailable:
+		d = LifecycleDiagnostic{"provider_unavailable", "provider", "runtime", "Refresh observations when reachable; reconcile uncertain effects before any new write."}
+	case diagProviderInvalid, "ci.github_source_invalid", "ci.github_target_invalid":
+		d = LifecycleDiagnostic{"provider_invalid", "source", "runtime", "Retain the refusal and obtain valid independent source observations before proceeding."}
+	}
+	return d
+}
+
+func diagnosticCodesOnly(code string) string {
+	// Joined failures retain only recognized codes; detailed causes remain in
+	// their private evidence artifacts. Never return arbitrary error strings.
+	var known []string
+	for _, part := range strings.Split(code, "\n") {
+		if DiagnoseLifecycle(part).Class != "unknown" {
+			known = append(known, part)
+		}
+	}
+	if len(known) == 0 {
+		return "ci.lifecycle_diagnostic_unknown"
+	}
+	return strings.Join(known, "\n")
+}
diff --git a/internal/delivery/local_ci.go b/internal/delivery/local_ci.go
index 84c7cc97..2c7ac8d2 100644
--- a/internal/delivery/local_ci.go
+++ b/internal/delivery/local_ci.go
@@ -206,7 +206,7 @@ func (c GitHubAppClient) publishCI(ctx context.Context, p localci.Plan, r localc
 	if code := c.do(ctx, method, endpoint, body, &published); code != "" {
 		return nil, errors.New(code)
 	}
-	if published.App.ID != c.AppID || published.HeadSHA != r.Request.HeadSHA || published.ExternalID != external || published.Conclusion != conclusion || published.Output.Summary != digest {
+	if published.ID <= 0 || published.Status != "completed" || published.App.ID != c.AppID || published.HeadSHA != r.Request.HeadSHA || published.ExternalID != external || published.Conclusion != conclusion || published.Output.Summary != digest {
 		return nil, errors.New("ci.check_not_converged")
 	}
 	// Read back the independently fetched provider state, not only write reply.
@@ -218,7 +218,7 @@ func (c GitHubAppClient) publishCI(ctx context.Context, p localci.Plan, r localc
 	for _, v := range fetched {
 		if v.App.ID == c.AppID && v.Name == p.CheckName {
 			matches++
-			if v.HeadSHA != r.Request.HeadSHA || v.ExternalID != external || v.Output.Summary != digest || v.Conclusion != conclusion {
+			if v.ID != published.ID || v.Status != "completed" || v.HeadSHA != r.Request.HeadSHA || v.ExternalID != external || v.Output.Summary != digest || v.Conclusion != conclusion {
 				return nil, errors.New("ci.check_not_converged")
 			}
 		}
@@ -226,7 +226,7 @@ func (c GitHubAppClient) publishCI(ctx context.Context, p localci.Plan, r localc
 	if matches != 1 {
 		return nil, errors.New("ci.check_not_converged")
 	}
-	return map[string]any{"request_id": r.Request.ID, "check": p.CheckName, "head_sha": r.Request.HeadSHA, "conclusion": conclusion, "publisher_app_id": c.AppID, "receipt_digest": digest}, nil
+	return map[string]any{"request_id": r.Request.ID, "check": p.CheckName, "check_run_id": published.ID, "head_sha": r.Request.HeadSHA, "conclusion": conclusion, "publisher_app_id": c.AppID, "receipt_digest": digest}, nil
 }
 
 // CIDiscoverySource is exactly what DiscoverCI/discoverCI read from (and
@@ -359,7 +359,7 @@ func CIKnownPublication(root, id string) bool {
 		return false
 	}
 	digest := "sha256:" + localci.Digest(receipt)
-	for _, path := range []string{filepath.Join(root, "local-ci", "published", id, localci.Digest(receipt)+".json"), filepath.Join(root, "local-ci", "published", id+".json")} {
+	for _, path := range []string{filepath.Join(root, "local-ci", "published", id, localci.Digest(receipt)+"-v2.json"), filepath.Join(root, "local-ci", "published", id, localci.Digest(receipt)+".json"), filepath.Join(root, "local-ci", "published", id+".json")} {
 		var prior struct {
 			ReceiptDigest string `json:"receipt_digest"`
 		}
@@ -374,7 +374,9 @@ func RecordCIPublication(root, id string, value any) error {
 	if err != nil {
 		return err
 	}
-	return queueJSON(filepath.Join(root, "local-ci", "published", id, localci.Digest(receipt)+".json"), value, true)
+	// Retain legacy immutable records. A fresh independently verified publication
+	// can add the check ID without overwriting or conflicting with its old record.
+	return queueJSON(filepath.Join(root, "local-ci", "published", id, localci.Digest(receipt)+"-v2.json"), value, true)
 }
 func (s DeliveryAuthorityStore) RetryCIDiscovery(id string) error {
 	if _, err := s.Policy(id); err != nil {
diff --git a/internal/delivery/local_ci_test.go b/internal/delivery/local_ci_test.go
index f2e61e7a..dae2e391 100644
--- a/internal/delivery/local_ci_test.go
+++ b/internal/delivery/local_ci_test.go
@@ -52,12 +52,55 @@ func TestLocalCIPublicationRecordsBothSuccessAndFailure(t *testing.T) {
 			if state == "PASSED" {
 				want = "success"
 			}
-			if result["conclusion"] != want || writes != 1 {
+			if result["conclusion"] != want || result["check_run_id"] != int64(1) || writes != 1 {
 				t.Fatal(result, writes)
 			}
 		})
 	}
 }
+
+func TestCIPublicationRequiresSameCompletedCheckOnReadback(t *testing.T) {
+	for _, mutation := range []string{"missing-id", "different-id", "unfinished"} {
+		t.Run(mutation, func(t *testing.T) {
+			p := localci.Plan{Repository: "owner/repo", CheckName: "ci/zeo/go"}
+			r := localci.Receipt{State: "PASSED", Request: localci.Request{HeadSHA: strings.Repeat("a", 40), ID: strings.Repeat("b", 64)}}
+			var stored map[string]any
+			writes := 0
+			server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
+				if req.Method == http.MethodGet {
+					runs := []any{}
+					if stored != nil {
+						if mutation == "different-id" {
+							stored["id"] = 2
+						}
+						if mutation == "unfinished" {
+							stored["status"] = "in_progress"
+						}
+						runs = append(runs, stored)
+					}
+					json.NewEncoder(w).Encode(map[string]any{"check_runs": runs})
+					return
+				}
+				writes++
+				if err := json.NewDecoder(req.Body).Decode(&stored); err != nil {
+					t.Error(err)
+				}
+				stored["id"] = 1
+				if mutation == "missing-id" {
+					delete(stored, "id")
+				}
+				stored["app"] = map[string]int{"id": 4796237}
+				json.NewEncoder(w).Encode(stored)
+			}))
+			defer server.Close()
+			c := GitHubAppClient{BaseURL: server.URL, Token: "fixture", AppID: 4796237}
+			result, err := c.publishCI(context.Background(), p, r, "sha256:"+localci.Digest(r))
+			if err == nil || err.Error() != "ci.check_not_converged" || result != nil || writes != 1 {
+				t.Fatalf("result=%v err=%v writes=%d", result, err, writes)
+			}
+		})
+	}
+}
 func TestCIPublisherHoldRequiresExplicitRetry(t *testing.T) {
 	root := t.TempDir()
 	id := strings.Repeat("a", 64)
diff --git a/internal/delivery/provider_diagnostic_test.go b/internal/delivery/provider_diagnostic_test.go
new file mode 100644
index 00000000..4adfa251
--- /dev/null
+++ b/internal/delivery/provider_diagnostic_test.go
@@ -0,0 +1,32 @@
+package delivery
+
+import (
+	"context"
+	"fmt"
+	"net/http"
+	"net/http/httptest"
+	"strings"
+	"testing"
+)
+
+func TestProviderDiagnosticPreservesStatusWithoutBodyOrReplay(t *testing.T) {
+	for _, method := range []string{http.MethodGet, http.MethodPost} {
+		for status, class := range map[int]string{401: "provider_auth", 403: "provider_scope", 429: "rate_limit"} {
+			t.Run(fmt.Sprintf("%s-%d", method, status), func(t *testing.T) {
+				calls := 0
+				server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+					calls++
+					w.Header().Set("Retry-After", "0")
+					w.WriteHeader(status)
+					fmt.Fprint(w, "private-token-from-provider-body")
+				}))
+				defer server.Close()
+				client := GitHubAppClient{BaseURL: server.URL, AppID: 1, Token: "private-request-token"}
+				code := client.do(context.Background(), method, "/repos/owner/repo/check-runs", nil, nil)
+				if DiagnoseLifecycle(code).Class != class || calls != 1 || strings.Contains(code, "private") {
+					t.Fatalf("code=%q calls=%d", code, calls)
+				}
+			})
+		}
+	}
+}
diff --git a/internal/delivery/server_discovery_test.go b/internal/delivery/server_discovery_test.go
new file mode 100644
index 00000000..51e4d842
--- /dev/null
+++ b/internal/delivery/server_discovery_test.go
@@ -0,0 +1,125 @@
+package delivery
+
+import (
+	"context"
+	"encoding/json"
+	"fmt"
+	"net/http"
+	"net/http/httptest"
+	"strings"
+	"testing"
+)
+
+func TestServerDiscoverySeparatesSnapshotFromTarget(t *testing.T) {
+	for _, tc := range []struct {
+		name                          string
+		strict                        bool
+		requested                     int
+		limit                         int
+		badHead, moving, unauthorized bool
+		wantErr                       string
+	}{
+		{name: "stale snapshot is evidence", requested: -1, limit: 2},
+		{name: "strict snapshot blocks only row", strict: true, requested: -1, limit: 2},
+		{name: "explicit ignores unrelated blocked and limit", strict: true, requested: 132, limit: 1},
+		{name: "explicit stale is blocked", strict: true, requested: 131, limit: 1},
+		{name: "overflow deferred", requested: -1, limit: 1},
+		{name: "invalid head remains global", requested: 132, limit: 2, badHead: true, wantErr: "ci.github_source_invalid"},
+		{name: "moving target remains global", requested: -1, limit: 2, moving: true, wantErr: "ci.github_source_observation_changed"},
+		{name: "401 remains global", requested: -1, limit: 2, unauthorized: true, wantErr: "github_app.provider_http_401"},
+	} {
+		t.Run(tc.name, func(t *testing.T) {
+			target, stale, head := strings.Repeat("a", 40), strings.Repeat("b", 40), strings.Repeat("c", 40)
+			pulls := map[int]livePull{}
+			for _, id := range []int{131, 132} {
+				p := livePull{Number: id, State: "open"}
+				p.Head.SHA, p.Head.Ref, p.Head.Repo.FullName = head, "principal/change", "owner/repo"
+				p.Base.SHA, p.Base.Ref, p.User.Login = target, "main", "author"
+				if id == 131 {
+					p.Base.SHA = stale
+					if tc.badHead {
+						p.Head.SHA = "invalid"
+					}
+				}
+				pulls[id] = p
+			}
+			reads := 0
+			server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+				if r.Method != http.MethodGet {
+					t.Errorf("discovery attempted effect: %s", r.Method)
+					w.WriteHeader(405)
+					return
+				}
+				switch r.URL.Path {
+				case "/repos/owner/repo/git/ref/heads/main":
+					reads++
+					observed := target
+					if tc.moving && reads > 1 {
+						observed = stale
+					}
+					json.NewEncoder(w).Encode(map[string]any{"object": map[string]string{"sha": observed}})
+				case "/repos/owner/repo/pulls":
+					if tc.unauthorized {
+						w.WriteHeader(401)
+						return
+					}
+					// Deliberately reverse provider order and duplicate a row.
+					json.NewEncoder(w).Encode([]livePull{pulls[132], pulls[131], pulls[131]})
+				case "/repos/owner/repo/pulls/131":
+					json.NewEncoder(w).Encode(pulls[131])
+				case "/repos/owner/repo/pulls/132":
+					json.NewEncoder(w).Encode(pulls[132])
+				case "/repos/owner/repo/commits/" + target:
+					json.NewEncoder(w).Encode(map[string]any{"sha": target, "parents": []map[string]string{{"sha": stale}}})
+				default:
+					t.Errorf("unexpected path %s", r.URL.Path)
+					w.WriteHeader(404)
+				}
+			}))
+			defer server.Close()
+			client := GitHubAppClient{BaseURL: server.URL, Repository: "owner/repo", Token: "test", AppID: 1}
+			policy := DeliveryPolicy{Repository: "owner/repo", BaseBranch: "main", AuthorLogins: []string{"author"}, BranchPrefixes: []string{"principal/"}, RequireCurrentBase: tc.strict}
+			rows, err := client.discoverServerCandidates(context.Background(), policy, tc.limit, tc.requested)
+			if tc.wantErr != "" {
+				if err == nil || !strings.Contains(err.Error(), tc.wantErr) || rows != nil {
+					t.Fatalf("rows=%v err=%v", rows, err)
+				}
+				return
+			}
+			if err != nil {
+				t.Fatal(err)
+			}
+			wantCount := 3
+			if tc.requested >= 0 {
+				wantCount = 1
+			}
+			if len(rows) != wantCount || reads != 2 {
+				t.Fatalf("rows=%v target reads=%d", rows, reads)
+			}
+			for i, row := range rows {
+				if tc.requested < 0 && i < 2 && row.pull != 131+i {
+					t.Fatal("not deterministically ordered")
+				}
+				if row.pull == 0 {
+					continue
+				}
+				if row.base != target || row.baseSnapshot != pulls[row.pull].Base.SHA {
+					t.Fatal("snapshot conflated with comparison target")
+				}
+				wantState, wantReason := "", ""
+				if tc.strict && row.pull == 131 {
+					wantState, wantReason = "BLOCKED", "ci.server_stale_base"
+				} else if tc.requested < 0 && i >= tc.limit {
+					wantState, wantReason = "DEFERRED", "ci.server_candidate_limit"
+				}
+				if row.state != wantState || row.reason != wantReason {
+					t.Fatalf("row=%+v want %s/%s", row, wantState, wantReason)
+				}
+				b, _ := json.Marshal(row.result())
+				if !strings.Contains(string(b), fmt.Sprintf(`"base_snapshot":"%s"`, row.baseSnapshot)) {
+					t.Fatal("snapshot missing from report")
+				}
+			}
+		})
+	}
+}
diff --git a/internal/delivery/server_lifecycle.go b/internal/delivery/server_lifecycle.go
index 9d2fb240..7040ce8f 100644
--- a/internal/delivery/server_lifecycle.go
+++ b/internal/delivery/server_lifecycle.go
@@ -6,6 +6,7 @@ import (
 	"fmt"
 	"os"
 	"path/filepath"
+	"sort"
 	"strconv"
 	"time"
 
@@ -69,13 +70,14 @@ func serverLifecycleAuthorities(root string, p ServerLifecyclePolicy) (localci.P
 }
 
 type ServerLifecycleResult struct {
-	PullRequest int    `json:"pull_request"`
-	Head        string `json:"head"`
-	Base        string `json:"base"`
-	Pipeline    int64  `json:"pipeline,omitempty"`
-	RequestID   string `json:"request_id,omitempty"`
-	State       string `json:"state"`
-	Reason      string `json:"reason,omitempty"`
+	PullRequest  int    `json:"pull_request"`
+	Head         string `json:"head"`
+	Base         string `json:"base"`
+	BaseSnapshot string `json:"base_snapshot,omitempty"`
+	Pipeline     int64  `json:"pipeline,omitempty"`
+	RequestID    string `json:"request_id,omitempty"`
+	State        string `json:"state"`
+	Reason       string `json:"reason,omitempty"`
 }
 type ServerLifecycleReport struct {
 	PolicyID   string                  `json:"policy_id"`
@@ -85,6 +87,16 @@ type ServerLifecycleReport struct {
 type serverCandidate struct {
 	pull               int
 	head, base, branch string
+	baseSnapshot       string
+	state, reason      string
+}
+
+func (c serverCandidate) result() ServerLifecycleResult {
+	state := c.state
+	if state == "" {
+		state = "WAITING"
+	}
+	return ServerLifecycleResult{PullRequest: c.pull, Head: c.head, Base: c.base, BaseSnapshot: c.baseSnapshot, State: state, Reason: c.reason}
 }
 
 func serverPipelineMatches(run localci.ServerPipeline, c serverCandidate, first int64) bool {
@@ -200,7 +212,10 @@ func tickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleR
 		if ctx.Err() != nil {
 			return report, ctx.Err()
 		}
-		result := processServerCandidate(ctx, root, policy, template, publisher, client, candidate, runs)
+		result := candidate.result()
+		if candidate.state == "" {
+			result = processServerCandidate(ctx, root, policy, template, publisher, client, candidate, runs)
+		}
 		report.Candidates = append(report.Candidates, result)
 	}
 	err = queueJSON(filepath.Join(root, "server-ci", "reports", id+".json"), report, false)
@@ -210,6 +225,12 @@ func tickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleR
 func stringRepeatZeroSHA() string { return "0000000000000000000000000000000000000000" }
 
 func (c GitHubAppClient) serverCandidates(ctx context.Context, p DeliveryPolicy, limit int) ([]serverCandidate, error) {
+	return c.discoverServerCandidates(ctx, p, limit, -1)
+}
+
+// A requested pull is selected before candidate policy and capacity decisions.
+// Provider integrity, authentication and a moving target still refuse globally.
+func (c GitHubAppClient) discoverServerCandidates(ctx context.Context, p DeliveryPolicy, limit, requested int) ([]serverCandidate, error) {
 	target, err := c.serverTarget(ctx, p.Repository, p.BaseBranch)
 	if err != nil {
 		return nil, err
@@ -219,7 +240,13 @@ func (c GitHubAppClient) serverCandidates(ctx context.Context, p DeliveryPolicy,
 		return nil, errors.New(code)
 	}
 	candidates := []serverCandidate{}
+	sort.Ints(ids)
+	seen := map[int]bool{}
 	for _, id := range ids {
+		if seen[id] {
+			continue
+		}
+		seen[id] = true
 		pull, code := c.pull(ctx, p.Repository, id)
 		if code != "" {
 			return nil, errors.New(code)
@@ -227,24 +254,39 @@ func (c GitHubAppClient) serverCandidates(ctx context.Context, p DeliveryPolicy,
 		if pull.Number != id || pull.Merged || pull.Draft || pull.State != "open" || pull.Head.Repo.FullName != p.Repository || pull.Base.Ref != p.BaseBranch || !containsString(p.AuthorLogins, pull.User.Login) || !p.allowsBranch(pull.Head.Ref) {
 			continue
 		}
-		if !validSHA(pull.Head.SHA) || pull.Base.SHA != target {
-			return nil, errors.New("ci.github_source_observation_changed")
+		if !validSHA(pull.Head.SHA) || !validSHA(pull.Base.SHA) {
+			return nil, errors.New("ci.github_source_invalid")
 		}
-		if len(candidates) >= limit {
-			return nil, errors.New("ci.server_candidate_limit")
+		if requested >= 0 && id != requested {
+			continue
+		}
+		candidate := serverCandidate{pull: id, head: pull.Head.SHA, base: target, branch: pull.Head.Ref, baseSnapshot: pull.Base.SHA}
+		if p.RequireCurrentBase && pull.Base.SHA != target {
+			candidate.state, candidate.reason = "BLOCKED", "ci.server_stale_base"
+		} else if len(candidates) >= limit {
+			candidate.state, candidate.reason = "DEFERRED", "ci.server_candidate_limit"
 		}
-		candidates = append(candidates, serverCandidate{id, pull.Head.SHA, target, pull.Head.Ref})
+		candidates = append(candidates, candidate)
 	}
 	parent, err := c.serverParent(ctx, p.Repository, target)
 	if err != nil {
 		return nil, err
 	}
-	candidates = append(candidates, serverCandidate{0, target, parent, p.BaseBranch})
+	if requested <= 0 {
+		candidates = append(candidates, serverCandidate{pull: 0, head: target, base: parent, branch: p.BaseBranch})
+	}
+	current, err := c.serverTarget(ctx, p.Repository, p.BaseBranch)
+	if err != nil {
+		return nil, err
+	}
+	if current != target {
+		return nil, errors.New("ci.github_source_observation_changed")
+	}
 	return candidates, nil
 }
 
 func processServerCandidate(ctx context.Context, root string, policy ServerLifecyclePolicy, template localci.Plan, publisher DeliveryPolicy, client GitHubAppClient, candidate serverCandidate, runs []localci.ServerPipeline) ServerLifecycleResult {
-	result := ServerLifecycleResult{PullRequest: candidate.pull, Head: candidate.head, Base: candidate.base, State: "WAITING"}
+	result := candidate.result()
 	var admittedPlan localci.Plan
 	var admittedRequest localci.Request
 	fail := func(err error) ServerLifecycleResult {
@@ -258,6 +300,7 @@ func processServerCandidate(ctx context.Context, root string, policy ServerLifec
 				pendingPlan = template
 				server, source := *template.Server, *template.Server.Source
 				source.PullRequest = candidate.pull
+				source.BaseSnapshot = candidate.baseSnapshot
 				server.Source, server.BaseSHA = &source, candidate.base
 				pendingPlan.Server = &server
 				pendingRequest = localci.Request{HeadSHA: candidate.head, BaseSHA: candidate.base, PlanDigest: localci.Digest(pendingPlan)}
@@ -317,13 +360,14 @@ func processServerCandidate(ctx context.Context, root string, policy ServerLifec
 	plan.Server = &server
 	source.PullRequest = candidate.pull
 	source.PipelineNumber = selected.Number
+	source.BaseSnapshot = candidate.baseSnapshot
 	server.BaseSHA = candidate.base
 	server.Event = selected.Event
 	server.Ref = selected.Ref
 	plan.ID = "server-" + localci.Digest(struct {
-		Policy, Head, Base string
-		Pipeline           int64
-	}{localci.Digest(policy), candidate.head, candidate.base, selected.Number})[:40]
+		Policy, Head, Base, Snapshot string
+		Pipeline                     int64
+	}{localci.Digest(policy), candidate.head, candidate.base, candidate.baseSnapshot, selected.Number})[:40]
 	store := localci.Store{Root: root}
 	if err := store.Install(plan); err != nil {
 		return fail(err)
diff --git a/internal/delivery/server_projection.go b/internal/delivery/server_projection.go
new file mode 100644
index 00000000..7011df3b
--- /dev/null
+++ b/internal/delivery/server_projection.go
@@ -0,0 +1,144 @@
+package delivery
+
+import (
+	"bytes"
+	"encoding/json"
+	"errors"
+	"io"
+	"os"
+	"path/filepath"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// ServerLifecycleProjection is a local, read-only observation. Consumers must
+// display its freshness; it is never evidence of current provider state,
+// independent approval, merge, or resource release.
+type ServerLifecycleProjection struct {
+	Schema     string                      `json:"schema"`
+	PolicyID   string                      `json:"policy_id"`
+	ReadAt     time.Time                   `json:"read_at"`
+	ObservedAt time.Time                   `json:"observed_at,omitempty"`
+	Freshness  string                      `json:"freshness"`
+	State      string                      `json:"state"`
+	Diagnostic *LifecycleDiagnostic        `json:"diagnostic,omitempty"`
+	Candidates []ServerCandidateProjection `json:"candidates"`
+}
+
+type ServerCandidateProjection struct {
+	ServerLifecycleResult
+	Diagnostic *LifecycleDiagnostic `json:"diagnostic,omitempty"`
+}
+
+// ReadServerLifecycleProjection does not open a provider client, read secrets,
+// create directories, reset holds, or run the controller. Read twice to refuse
+// an inconsistent hold/report pair while the controller updates it.
+func ReadServerLifecycleProjection(root, id string, now time.Time, maxAge time.Duration) (ServerLifecycleProjection, error) {
+	out := ServerLifecycleProjection{Schema: "zeo.server-lifecycle-projection/v1", PolicyID: id, ReadAt: now.UTC(), Freshness: "unknown", State: "UNOBSERVED", Candidates: []ServerCandidateProjection{}}
+	if !authorityName(id) || now.IsZero() || maxAge <= 0 || maxAge > 24*time.Hour {
+		return out, errors.New("ci.lifecycle_projection_options_invalid")
+	}
+	if err := seatprofile.ValidatePrivateDirectory(root); err != nil {
+		return out, err
+	}
+	reportPath := filepath.Join(root, "server-ci", "reports", id+".json")
+	holdPath := filepath.Join(root, "server-ci", "held", id+".json")
+	holdBytes, err := readProjectionDocument(holdPath)
+	if err != nil {
+		return out, err
+	}
+	reportBytes, err := readProjectionDocument(reportPath)
+	if err != nil {
+		return out, err
+	}
+	if reportBytes != nil {
+		var report ServerLifecycleReport
+		if err := decodeProjectionDocument(reportBytes, &report); err != nil {
+			return out, err
+		}
+		if report.PolicyID != id || report.At.IsZero() || report.At.After(now) {
+			return out, errors.New("ci.lifecycle_projection_evidence_invalid")
+		}
+		out.ObservedAt, out.State, out.Freshness = report.At, "OBSERVED", "recent"
+		if now.Sub(report.At) > maxAge {
+			out.Freshness = "stale"
+		}
+		seen := map[int]bool{}
+		for _, row := range report.Candidates {
+			if row.PullRequest < 0 || seen[row.PullRequest] || !validSHA(row.Head) || !validSHA(row.Base) || (row.BaseSnapshot != "" && !validSHA(row.BaseSnapshot)) || (row.RequestID != "" && !validDigest("sha256:"+row.RequestID)) {
+				return out, errors.New("ci.lifecycle_projection_evidence_invalid")
+			}
+			seen[row.PullRequest] = true
+			switch row.State {
+			case "WAITING", "RUNNING", "PASSED", "FAILED", "UNKNOWN", "BLOCKED", "DEFERRED":
+			default:
+				return out, errors.New("ci.lifecycle_projection_evidence_invalid")
+			}
+			projected := ServerCandidateProjection{ServerLifecycleResult: row}
+			if row.Reason != "" {
+				d := DiagnoseLifecycle(row.Reason)
+				projected.Diagnostic = &d
+				projected.Reason = diagnosticCodesOnly(row.Reason)
+			}
+			out.Candidates = append(out.Candidates, projected)
+		}
+	}
+	if holdBytes != nil {
+		var hold struct {
+			State  string `json:"state"`
+			Reason string `json:"reason"`
+		}
+		if err := decodeProjectionDocument(holdBytes, &hold); err != nil {
+			return out, err
+		}
+		if hold.State != "BLOCKED" || hold.Reason == "" {
+			return out, errors.New("ci.lifecycle_projection_evidence_invalid")
+		}
+		d := DiagnoseLifecycle(hold.Reason)
+		out.State, out.Diagnostic = "HELD", &d
+		// Old reports remain useful history, but a hold supersedes their status.
+		out.Freshness = "held"
+	}
+	for _, doc := range []struct {
+		path   string
+		before []byte
+	}{{holdPath, holdBytes}, {reportPath, reportBytes}} {
+		after, err := readProjectionDocument(doc.path)
+		if err != nil {
+			return out, err
+		}
+		if !bytes.Equal(doc.before, after) {
+			return out, errors.New("ci.lifecycle_projection_changed")
+		}
+	}
+	return out, nil
+}
+
+func readProjectionDocument(path string) ([]byte, error) {
+	info, err := os.Lstat(path)
+	if errors.Is(err, os.ErrNotExist) {
+		return nil, nil
+	}
+	if err != nil || !info.Mode().IsRegular() || info.Size() > 1<<20 {
+		return nil, errors.New("ci.lifecycle_projection_evidence_unavailable")
+	}
+	b, err := seatprofile.ReadPrivateDocument(path)
+	if err != nil {
+		return nil, errors.New("ci.lifecycle_projection_evidence_unavailable")
+	}
+	return b, nil
+}
+
+func decodeProjectionDocument(b []byte, target any) error {
+	d := json.NewDecoder(bytes.NewReader(b))
+	d.DisallowUnknownFields()
+	if d.Decode(target) != nil {
+		return errors.New("ci.lifecycle_projection_evidence_invalid")
+	}
+	var extra any
+	if d.Decode(&extra) != io.EOF {
+		return errors.New("ci.lifecycle_projection_evidence_invalid")
+	}
+	return nil
+}
diff --git a/internal/delivery/server_projection_test.go b/internal/delivery/server_projection_test.go
new file mode 100644
index 00000000..3afc73e6
--- /dev/null
+++ b/internal/delivery/server_projection_test.go
@@ -0,0 +1,129 @@
+package delivery
+
+import (
+	"encoding/json"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+)
+
+func TestServerProjectionIsReadOnlyAndDoesNotHideHold(t *testing.T) {
+	root, err := filepath.EvalSymlinks(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Chmod(root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	now := time.Date(2026, 9, 21, 3, 0, 0, 0, time.UTC)
+	empty, err := ReadServerLifecycleProjection(root, "test", now, time.Minute)
+	if err != nil || empty.State != "UNOBSERVED" || empty.Freshness != "unknown" {
+		t.Fatalf("%+v %v", empty, err)
+	}
+	entries, err := os.ReadDir(root)
+	if err != nil || len(entries) != 0 {
+		t.Fatal("read created state")
+	}
+	report := ServerLifecycleReport{PolicyID: "test", At: now.Add(-30 * time.Second), Candidates: []ServerLifecycleResult{{PullRequest: 132, Head: strings.Repeat("a", 40), Base: strings.Repeat("b", 40), State: "PASSED"}}}
+	reportPath := filepath.Join(root, "server-ci", "reports", "test.json")
+	holdPath := filepath.Join(root, "server-ci", "held", "test.json")
+	if err := queueJSON(reportPath, report, false); err != nil {
+		t.Fatal(err)
+	}
+	before, _ := os.ReadFile(reportPath)
+	view, err := ReadServerLifecycleProjection(root, "test", now, time.Minute)
+	if err != nil || view.State != "OBSERVED" || view.Freshness != "recent" || len(view.Candidates) != 1 || view.Candidates[0].Head != report.Candidates[0].Head {
+		t.Fatalf("%+v %v", view, err)
+	}
+	stale, err := ReadServerLifecycleProjection(root, "test", now.Add(time.Hour), time.Minute)
+	if err != nil || stale.Freshness != "stale" {
+		t.Fatalf("%+v %v", stale, err)
+	}
+	if err := queueJSON(holdPath, map[string]string{"state": "BLOCKED", "reason": "ci.github_source_observation_changed"}, true); err != nil {
+		t.Fatal(err)
+	}
+	heldBefore, _ := os.ReadFile(holdPath)
+	held, err := ReadServerLifecycleProjection(root, "test", now, time.Minute)
+	if err != nil || held.State != "HELD" || held.Freshness != "held" || held.Diagnostic == nil || held.Diagnostic.Class != "stale_source" || held.Candidates[0].State != "PASSED" {
+		t.Fatalf("%+v %v", held, err)
+	}
+	after, _ := os.ReadFile(reportPath)
+	heldAfter, _ := os.ReadFile(holdPath)
+	if !reflect.DeepEqual(before, after) || !reflect.DeepEqual(heldBefore, heldAfter) {
+		t.Fatal("projection mutated evidence")
+	}
+}
+
+func TestServerProjectionRefusesMalformedAndUnsafeEvidence(t *testing.T) {
+	now := time.Date(2026, 9, 21, 3, 0, 0, 0, time.UTC)
+	for _, mode := range []string{"future", "wrong-policy", "invalid-head", "unknown-field", "trailing-json", "symlink", "public-mode"} {
+		t.Run(mode, func(t *testing.T) {
+			root, err := filepath.EvalSymlinks(t.TempDir())
+			if err != nil {
+				t.Fatal(err)
+			}
+			if err := os.Chmod(root, 0700); err != nil {
+				t.Fatal(err)
+			}
+			report := ServerLifecycleReport{PolicyID: "test", At: now, Candidates: []ServerLifecycleResult{{Head: strings.Repeat("a", 40), Base: strings.Repeat("b", 40), State: "WAITING"}}}
+			if mode == "future" {
+				report.At = now.Add(time.Hour)
+			}
+			if mode == "wrong-policy" {
+				report.PolicyID = "other"
+			}
+			if mode == "invalid-head" {
+				report.Candidates[0].Head = "invalid"
+			}
+			b, _ := json.Marshal(report)
+			if mode == "unknown-field" {
+				b = append([]byte(`{"unexpected":true,`), b[1:]...)
+			}
+			if mode == "trailing-json" {
+				b = append(b, []byte(` {}`)...)
+			}
+			path := filepath.Join(root, "server-ci", "reports", "test.json")
+			if err := os.MkdirAll(filepath.Dir(path), 0700); err != nil {
+				t.Fatal(err)
+			}
+			if err := os.WriteFile(path, b, 0600); err != nil {
+				t.Fatal(err)
+			}
+			if mode == "public-mode" {
+				if err := os.Chmod(path, 0644); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if mode == "symlink" {
+				if err := os.Rename(path, path+".real"); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.Symlink(path+".real", path); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if _, err := ReadServerLifecycleProjection(root, "test", now, time.Minute); err == nil {
+				t.Fatal("accepted unsafe evidence")
+			}
+		})
+	}
+}
+
+func TestLifecycleDiagnosticsDoNotEchoProviderText(t *testing.T) {
+	for code, want := range map[string]string{"ci.server_http_401": "provider_auth", "ci.server_http_403": "provider_scope", "ci.server_http_429": "rate_limit", "ci.receipt_invalid": "receipt_invalid", "ci.server_trigger_requires_reconciliation": "publication_unknown"} {
+		d := DiagnoseLifecycle(code)
+		if d.Class != want || d.NextActor == "" || d.SafeAction == "" {
+			t.Fatalf("%s: %+v", code, d)
+		}
+	}
+	secret := "Bearer private-fixture-token"
+	for _, code := range []string{secret, "ci.server_http_401 " + secret, "https://user:password@example.invalid", "ci.check_not_converged\n" + secret} {
+		b, _ := json.Marshal(DiagnoseLifecycle(code))
+		if strings.Contains(string(b), secret) || strings.Contains(diagnosticCodesOnly(code), secret) || strings.Contains(string(b), "password") {
+			t.Fatal("provider text escaped into projection")
+		}
+	}
+}
diff --git a/internal/delivery/server_source.go b/internal/delivery/server_source.go
index 8081d0f1..4675e7c7 100644
--- a/internal/delivery/server_source.go
+++ b/internal/delivery/server_source.go
@@ -70,7 +70,11 @@ func (c GitHubAppClient) validateServerSource(ctx context.Context, plan localci.
 		if code != "" {
 			return errors.New(code)
 		}
-		if pull.Number != source.PullRequest || pull.Merged || pull.State != "open" || pull.Draft || pull.Head.Repo.FullName != plan.Repository || pull.Head.SHA != request.HeadSHA || pull.Base.SHA != request.BaseSHA || pull.Base.Ref != source.TargetBranch || target != request.BaseSHA {
+		snapshot := source.BaseSnapshot
+		if snapshot == "" {
+			snapshot = request.BaseSHA
+		} // Previously admitted plans retain their original predicate.
+		if pull.Number != source.PullRequest || pull.Merged || pull.State != "open" || pull.Draft || pull.Head.Repo.FullName != plan.Repository || pull.Head.SHA != request.HeadSHA || pull.Base.SHA != snapshot || pull.Base.Ref != source.TargetBranch || target != request.BaseSHA {
 			return errors.New("ci.github_source_superseded")
 		}
 	} else {
diff --git a/internal/delivery/server_source_test.go b/internal/delivery/server_source_test.go
index 4e031b01..ad3c23f3 100644
--- a/internal/delivery/server_source_test.go
+++ b/internal/delivery/server_source_test.go
@@ -38,6 +38,13 @@ func TestServerPublicationChecksLivePullHeadAndTarget(t *testing.T) {
 	if err := client.validateServerSource(context.Background(), plan, request); err != nil {
 		t.Fatal(err)
 	}
+	plan.Server.Source.BaseSnapshot = strings.Repeat("f", 40)
+	pull.Base.SHA = plan.Server.Source.BaseSnapshot
+	if err := client.validateServerSource(context.Background(), plan, request); err != nil {
+		t.Fatalf("snapshot behind stable target: %v", err)
+	}
+	plan.Server.Source.BaseSnapshot = ""
+	pull.Base.SHA = base
 	for _, mutate := range []func(){func() { target = strings.Repeat("c", 40) }, func() { pull.Head.SHA = strings.Repeat("d", 40) }, func() { pull.Base.SHA = strings.Repeat("e", 40) }, func() { pull.Draft = true }, func() { pull.Merged = true }, func() { pull.Head.Repo.FullName = "foreign/repo" }} {
 		old := pull
 		oldTarget := target
diff --git a/internal/delivery/server_trigger.go b/internal/delivery/server_trigger.go
index f985bdcc..cb2e5934 100644
--- a/internal/delivery/server_trigger.go
+++ b/internal/delivery/server_trigger.go
@@ -36,11 +36,7 @@ func RequestServerQualification(ctx context.Context, root, id string, pull int,
 		return result, err
 	}
 	defer func() { client.Token = "" }()
-	candidates, err := client.serverCandidates(ctx, publisher, policy.MaxCandidates)
-	if err != nil {
-		return result, err
-	}
-	runs, err := localci.ServerPipelines(ctx, template)
+	candidates, err := client.discoverServerCandidates(ctx, publisher, policy.MaxCandidates, pull)
 	if err != nil {
 		return result, err
 	}
@@ -48,7 +44,14 @@ func RequestServerQualification(ctx context.Context, root, id string, pull int,
 		if candidate.pull != pull {
 			continue
 		}
-		result = ServerLifecycleResult{PullRequest: pull, Head: candidate.head, Base: candidate.base, State: "WAITING"}
+		result = candidate.result()
+		if candidate.state != "" {
+			return result, errors.New(candidate.reason)
+		}
+		runs, err := localci.ServerPipelines(ctx, template)
+		if err != nil {
+			return result, err
+		}
 		for _, run := range runs {
 			if serverPipelineMatches(run, candidate, policy.FirstPipeline) && (run.Status == "pending" || run.Status == "running") {
 				return result, errors.New("ci.server_execution_already_pending")
@@ -122,6 +125,7 @@ func startServerCandidate(ctx context.Context, root string, policy ServerLifecyc
 	pendingPlan := template
 	server, source := *template.Server, *template.Server.Source
 	source.PullRequest = candidate.pull
+	source.BaseSnapshot = candidate.baseSnapshot
 	server.Source, server.BaseSHA = &source, candidate.base
 	pendingPlan.Server = &server
 	pending := localci.Request{HeadSHA: candidate.head, BaseSHA: candidate.base, PlanDigest: localci.Digest(pendingPlan)}
diff --git a/internal/localci/external_storage.go b/internal/localci/external_storage.go
index a869b9e1..53fd2709 100644
--- a/internal/localci/external_storage.go
+++ b/internal/localci/external_storage.go
@@ -114,7 +114,12 @@ func validateVolume(path, uuid string, reserve uint64) error {
 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
 	raw, err := cmd.Output()
 	if err != nil || len(raw) > 1<<20 {
-		return errors.New("ci.storage_identity_unavailable")
+		// CommandContext may report "signal: killed" on timeout. Retain both
+		// the deadline and ExitError (including stderr) instead of losing either.
+		if ctx.Err() != nil {
+			err = errors.Join(ctx.Err(), err)
+		}
+		return storageIdentityFailure(path, err)
 	}
 	values, err := volumeStrings(raw)
 	if err != nil || values["MountPoint"] != path || !strings.EqualFold(values["VolumeUUID"], uuid) {
@@ -137,10 +142,10 @@ func (s ExternalStorage) validateLive() error {
 	}
 	// No MkdirAll occurs before these checks: a missing mount stays missing.
 	if err := validateVolume(s.MountPoint, s.VolumeUUID, s.ReservedBytes); err != nil {
-		return err
+		return storageCallSite(err, "volume")
 	}
 	if err := validateVolume(s.ParentMountPoint, s.ParentVolumeUUID, s.ParentReservedBytes); err != nil {
-		return err
+		return storageCallSite(err, "parent")
 	}
 	if err := seatprofile.ValidatePrivateDirectory(s.ColimaHome); err != nil {
 		return errors.New("ci.storage_root_unsafe")
diff --git a/internal/localci/model.go b/internal/localci/model.go
index 36716783..b00de0bd 100644
--- a/internal/localci/model.go
+++ b/internal/localci/model.go
@@ -133,6 +133,7 @@ func (r Request) Validate() error {
 }
 
 type Receipt struct {
+	BaseSnapshot string    `json:"base_snapshot,omitempty"`
 	Schema       string    `json:"schema"`
 	Request      Request   `json:"request"`
 	PlanDigest   string    `json:"plan_digest"`
@@ -150,6 +151,13 @@ type Receipt struct {
 
 func (r Receipt) signingBytes() []byte { r.Signature = nil; b, _ := json.Marshal(r); return b }
 func (r Receipt) Verify(public ed25519.PublicKey, p Plan) error {
+	snapshot := ""
+	if p.Server != nil && p.Server.Source != nil {
+		snapshot = p.Server.Source.BaseSnapshot
+	}
+	if r.BaseSnapshot != snapshot {
+		return errors.New("ci.receipt_invalid")
+	}
 	if len(public) != ed25519.PublicKeySize || !ed25519.Verify(public, r.signingBytes(), r.Signature) || r.Schema != "zeo.ci-receipt/v1" || r.Request.Validate() != nil || r.PlanDigest != Digest(p) || r.Request.PlanDigest != r.PlanDigest || r.Request.PlanID != p.ID || r.Request.Repository != p.Repository || r.Image != p.Image || r.WorkerSHA256 != p.WorkerSHA256 || r.Executor != p.executorIdentity() || !digestPattern.MatchString(r.LogDigest) || r.LogBytes < 0 || r.StartedAt.IsZero() || r.CompletedAt.Before(r.StartedAt) {
 		return errors.New("ci.receipt_invalid")
 	}
diff --git a/internal/localci/runner.go b/internal/localci/runner.go
index 2257ae26..6efe3c33 100644
--- a/internal/localci/runner.go
+++ b/internal/localci/runner.go
@@ -122,6 +122,9 @@ func (s Store) run(ctx context.Context, id string, execute executor) (Receipt, e
 		return empty, errors.New("ci.log_persistence_failed")
 	}
 	receipt := Receipt{Schema: "zeo.ci-receipt/v1", Request: r, PlanDigest: r.PlanDigest, Executor: p.executorIdentity(), Image: p.Image, WorkerSHA256: p.WorkerSHA256, State: "UNKNOWN", StartedAt: started, CompletedAt: time.Now().UTC(), LogBytes: limited.n}
+	if p.Server != nil && p.Server.Source != nil {
+		receipt.BaseSnapshot = p.Server.Source.BaseSnapshot
+	}
 	data, err := readBlob(filepath.Join(dir, "output.log"), maxLogBytes)
 	if err != nil {
 		return empty, err
diff --git a/internal/localci/server_policy.go b/internal/localci/server_policy.go
index fb9dfea9..50d639e1 100644
--- a/internal/localci/server_policy.go
+++ b/internal/localci/server_policy.go
@@ -30,6 +30,7 @@ type ServerPolicy struct {
 // ServerSource binds a standing qualification to GitHub's current target and
 // a real comparison-range marker emitted by the independently pinned workflow.
 type ServerSource struct {
+	BaseSnapshot   string `json:"base_snapshot,omitempty"`
 	PipelineNumber int64  `json:"pipeline_number"`
 	TargetBranch   string `json:"target_branch"`
 	PullRequest    int    `json:"pull_request"`
@@ -38,6 +39,9 @@ type ServerSource struct {
 
 func (p Plan) validateServerPlan() error {
 	s := p.Server
+	if s.Source != nil && s.Source.BaseSnapshot != "" && !shaPattern.MatchString(s.Source.BaseSnapshot) {
+		return errors.New("ci.server_source_policy_invalid")
+	}
 	if s.Source != nil && (!namePattern.MatchString(s.Source.TargetBranch) || s.Source.PullRequest < 0 || s.Source.PipelineNumber < 0 || !namePattern.MatchString(s.Source.RangeLeaf)) {
 		return errors.New("ci.server_source_policy_invalid")
 	}
diff --git a/internal/localci/server_range_test.go b/internal/localci/server_range_test.go
index 36e38566..caedaea7 100644
--- a/internal/localci/server_range_test.go
+++ b/internal/localci/server_range_test.go
@@ -41,7 +41,7 @@ func TestStandingServerRequiresActualRangeAndCompleteSuccessfulLog(t *testing.T)
 		}
 		v.Server.BaseSHA = head
 		v.Server.URL = server.URL
-		v.Server.Source = &ServerSource{TargetBranch: "main", PullRequest: 12, PipelineNumber: 7, RangeLeaf: "governance"}
+		v.Server.Source = &ServerSource{TargetBranch: "main", PullRequest: 12, PipelineNumber: 7, RangeLeaf: "governance", BaseSnapshot: strings.Repeat("e", 40)}
 		*p = v
 	})
 	plan = installed
@@ -62,6 +62,12 @@ func TestStandingServerRequiresActualRangeAndCompleteSuccessfulLog(t *testing.T)
 	if err != nil || receipt.State != "PASSED" {
 		t.Fatalf("valid range: %s %v", receipt.State, err)
 	}
+	if receipt.BaseSnapshot != plan.Server.Source.BaseSnapshot {
+		t.Fatal("signed receipt lost base snapshot")
+	}
+	if _, err := store.Receipt(request.ID); err != nil {
+		t.Fatalf("snapshot receipt verification: %v", err)
+	}
 }
 
 func TestManualServerOutcomeRequiresItsOwnPipeline(t *testing.T) {
diff --git a/internal/localci/storage_observation.go b/internal/localci/storage_observation.go
new file mode 100644
index 00000000..2af18d05
--- /dev/null
+++ b/internal/localci/storage_observation.go
@@ -0,0 +1,54 @@
+package localci
+
+import (
+	"errors"
+	"os/exec"
+	"strings"
+)
+
+// StorageObservationDiagnostic describes a failed read, not proof that custody
+// or capacity changed. Keep the fixed refusal code separate for callers.
+type StorageObservationDiagnostic struct {
+	MountPath string `json:"mount_path"`
+	CallSite  string `json:"call_site"`
+	Cause     string `json:"cause"`
+	Stderr    string `json:"stderr,omitempty"`
+}
+
+type storageObservationError struct {
+	diagnostic StorageObservationDiagnostic
+	cause      error
+}
+
+func (e *storageObservationError) Error() string { return "ci.storage_identity_unavailable" }
+func (e *storageObservationError) Unwrap() error { return e.cause }
+
+func storageIdentityFailure(path string, err error) error {
+	if err == nil {
+		err = errors.New("diskutil output exceeds 1 MiB")
+	}
+	d := StorageObservationDiagnostic{MountPath: path, Cause: boundedStorageDiagnostic(err.Error())}
+	var exit *exec.ExitError
+	if errors.As(err, &exit) {
+		d.Stderr = boundedStorageDiagnostic(string(exit.Stderr))
+	}
+	return &storageObservationError{diagnostic: d, cause: err}
+}
+
+func boundedStorageDiagnostic(value string) string {
+	value = strings.ToValidUTF8(value, "?")
+	if len(value) > 4096 {
+		value = strings.ToValidUTF8(value[:4096], "")
+	}
+	return value
+}
+
+func storageCallSite(err error, site string) error {
+	var observation *storageObservationError
+	if !errors.As(err, &observation) {
+		return err
+	}
+	copy := *observation
+	copy.diagnostic.CallSite = site
+	return &copy
+}
diff --git a/internal/localci/storage_observation_test.go b/internal/localci/storage_observation_test.go
new file mode 100644
index 00000000..dd4223af
--- /dev/null
+++ b/internal/localci/storage_observation_test.go
@@ -0,0 +1,64 @@
+package localci
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"os/exec"
+	"strings"
+	"testing"
+	"unicode/utf8"
+)
+
+func TestWorkerRetainsStorageObservationCauseWithoutChangingRefusal(t *testing.T) {
+	for _, site := range []string{"volume", "parent"} {
+		t.Run(site, func(t *testing.T) {
+			exit := &exec.ExitError{Stderr: []byte(strings.Repeat("failure ", 1000))}
+			cause := errors.Join(context.DeadlineExceeded, exit)
+			err := storageCallSite(storageIdentityFailure("/Volumes/test", cause), site)
+			if err.Error() != "ci.storage_identity_unavailable" || !errors.Is(err, context.DeadlineExceeded) {
+				t.Fatalf("lost stable code or deadline: %v", err)
+			}
+			var retained *exec.ExitError
+			if !errors.As(err, &retained) || retained != exit {
+				t.Fatal("lost wrapped process failure")
+			}
+			probe := &admissionProbe{}
+			if err := (WorkerAdmission{Backend: probe}).record(context.Background(), "BLOCKED", errors.Join(err, errors.New("custody retained"))); err != nil {
+				t.Fatal(err)
+			}
+			d := probe.states[0].StorageObservation
+			if d == nil || d.CallSite != site || d.MountPath != "/Volumes/test" || !strings.Contains(d.Cause, "context deadline exceeded") || len(d.Stderr) != 4096 {
+				t.Fatalf("diagnostic=%+v", d)
+			}
+			b, err := json.Marshal(probe.states[0])
+			if err != nil || !strings.Contains(string(b), `"storage_observation"`) {
+				t.Fatal("not serializable")
+			}
+		})
+	}
+}
+
+func TestStorageDiagnosticBoundsAndOrdinaryErrors(t *testing.T) {
+	for _, value := range []string{strings.Repeat("é", 3000), strings.Repeat("a", 4095) + "é", "bad\xffutf8"} {
+		out := boundedStorageDiagnostic(value)
+		if len(out) > 4096 || !utf8.ValidString(out) {
+			t.Fatal("unbounded or invalid diagnostic")
+		}
+	}
+	err := errors.New("ci.storage_volume_mismatch")
+	if storageCallSite(err, "parent") != err {
+		t.Fatal("changed non-observation refusal")
+	}
+	probe := &admissionProbe{}
+	if err := (WorkerAdmission{Backend: probe}).record(context.Background(), "ENABLED", nil); err != nil {
+		t.Fatal(err)
+	}
+	if probe.states[0].StorageObservation != nil {
+		t.Fatal("invented diagnostics for success")
+	}
+	var oversize *storageObservationError
+	if !errors.As(storageIdentityFailure("/Volumes/test", nil), &oversize) || !strings.Contains(oversize.diagnostic.Cause, "1 MiB") {
+		t.Fatal("missing oversized-output cause")
+	}
+}
diff --git a/internal/localci/worker_admission.go b/internal/localci/worker_admission.go
index 54560bb1..230f272a 100644
--- a/internal/localci/worker_admission.go
+++ b/internal/localci/worker_admission.go
@@ -27,9 +27,10 @@ type WorkerAdmissionBackend interface {
 }
 
 type WorkerAdmissionState struct {
-	State  string    `json:"state"`
-	Reason string    `json:"reason,omitempty"`
-	At     time.Time `json:"at"`
+	StorageObservation *StorageObservationDiagnostic `json:"storage_observation,omitempty"`
+	State              string                        `json:"state"`
+	Reason             string                        `json:"reason,omitempty"`
+	At                 time.Time                     `json:"at"`
 }
 
 // WorkerAdmission is an admission gate, not a job scheduler. A durable claim
@@ -44,6 +45,11 @@ func (a WorkerAdmission) record(ctx context.Context, state string, cause error)
 	s := WorkerAdmissionState{State: state, At: time.Now().UTC()}
 	if cause != nil {
 		s.Reason = cause.Error()
+		var observation *storageObservationError
+		if errors.As(cause, &observation) {
+			d := observation.diagnostic
+			s.StorageObservation = &d
+		}
 	}
 	return a.Backend.Record(ctx, s)
 }
diff --git a/internal/localci/worker_admission_host.go b/internal/localci/worker_admission_host.go
index 160a59a7..63961901 100644
--- a/internal/localci/worker_admission_host.go
+++ b/internal/localci/worker_admission_host.go
@@ -186,10 +186,16 @@ func (p WorkerPolicy) validate() error {
 }
 
 func (s Store) InstallWorker(p WorkerPolicy) error {
-	if err := s.init(); err != nil {
+	if err := p.validate(); err != nil {
 		return err
 	}
-	if err := p.validate(); err != nil {
+	// Installation must not report CONFIGURED for a document guaranteed to
+	// fail before opening its first control socket. Do not create or chmod an
+	// arbitrary policy-supplied path; its private parent is operator-owned.
+	if seatprofile.ValidatePrivateDirectory(p.SocketDirectory) != nil {
+		return errors.New("ci.worker_socket_directory_unsafe")
+	}
+	if err := s.init(); err != nil {
 		return err
 	}
 	return write(s.dir("workers", p.ID, "policy.json"), p)
diff --git a/internal/localci/worker_install_test.go b/internal/localci/worker_install_test.go
new file mode 100644
index 00000000..63474c69
--- /dev/null
+++ b/internal/localci/worker_install_test.go
@@ -0,0 +1,84 @@
+package localci
+
+import (
+	"os"
+	"path/filepath"
+	"testing"
+)
+
+func privateWorkerSocketFixture(t *testing.T) string {
+	t.Helper()
+	// Unix socket policies deliberately bound path length; the default macOS
+	// TMPDIR and testing's named directories can exceed that bound.
+	dir, err := os.MkdirTemp("/tmp", "zeo-ws-")
+	if err != nil {
+		t.Fatal(err)
+	}
+	t.Cleanup(func() {
+		if err := os.RemoveAll(dir); err != nil {
+			t.Error(err)
+		}
+	})
+	resolved, err := filepath.EvalSymlinks(dir)
+	if err != nil {
+		t.Fatal(err)
+	}
+	return resolved
+}
+
+func TestWorkerInstallRefusesUnsafeSocketsBeforeWritingPolicy(t *testing.T) {
+	for _, mode := range []string{"missing", "public", "symlink", "file", "private"} {
+		t.Run(mode, func(t *testing.T) {
+			root, err := filepath.EvalSymlinks(t.TempDir())
+			if err != nil {
+				t.Fatal(err)
+			}
+			if err := os.Chmod(root, 0700); err != nil {
+				t.Fatal(err)
+			}
+			p := testWorkerPolicy()
+			dir := privateWorkerSocketFixture(t)
+			p.SocketDirectory = filepath.Join(dir, "s")
+			switch mode {
+			case "public":
+				if err := os.Mkdir(p.SocketDirectory, 0755); err != nil {
+					t.Fatal(err)
+				}
+			case "private":
+				if err := os.Mkdir(p.SocketDirectory, 0700); err != nil {
+					t.Fatal(err)
+				}
+			case "symlink":
+				if err := os.Symlink(dir, p.SocketDirectory); err != nil {
+					t.Fatal(err)
+				}
+			case "file":
+				if err := os.WriteFile(p.SocketDirectory, []byte("not a directory"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			s := Store{Root: root}
+			err = s.InstallWorker(p)
+			if mode == "private" {
+				if err != nil {
+					t.Fatal(err)
+				}
+				if _, err := s.WorkerPolicy(p.ID); err != nil {
+					t.Fatal(err)
+				}
+				return
+			}
+			if err == nil || err.Error() != "ci.worker_socket_directory_unsafe" {
+				t.Fatalf("got %v", err)
+			}
+			if _, err := os.Lstat(s.dir("workers", p.ID, "policy.json")); !os.IsNotExist(err) {
+				t.Fatal("unsafe install wrote policy")
+			}
+			if mode == "missing" {
+				if _, err := os.Lstat(p.SocketDirectory); !os.IsNotExist(err) {
+					t.Fatal("install silently created operator path")
+				}
+			}
+		})
+	}
+}
diff --git a/internal/localci/worker_transition_host_test.go b/internal/localci/worker_transition_host_test.go
index b6aea9a5..ae6a2cbd 100644
--- a/internal/localci/worker_transition_host_test.go
+++ b/internal/localci/worker_transition_host_test.go
@@ -31,6 +31,10 @@ func transitionFixture(t *testing.T, home string) (Store, WorkerPolicy, WorkerPo
 		t.Fatal(err)
 	}
 	current := testWorkerPolicy()
+	current.SocketDirectory = os.Getenv("ZEO_TRANSITION_CRASH_SOCKET")
+	if current.SocketDirectory == "" {
+		current.SocketDirectory = privateWorkerSocketFixture(t)
+	}
 	current.Storage.MountPoint = home
 	current.Storage.ColimaHome = colima
 	current.WorkerPortFile = filepath.Join(colima, "_lima/worker/ssh.config")
@@ -147,7 +151,7 @@ func TestHostTransitionCrashRecovery(t *testing.T) {
 	}
 	for _, stage := range []string{"before-replace", "after-install", "after-swap"} {
 		cmd := exec.Command(os.Args[0], "-test.run", "TestTransitionCrashHelper")
-		cmd.Env = append(os.Environ(), "ZEO_TRANSITION_CRASH_HOME="+home, "ZEO_TRANSITION_CRASH_STAGE="+stage)
+		cmd.Env = append(os.Environ(), "ZEO_TRANSITION_CRASH_HOME="+home, "ZEO_TRANSITION_CRASH_STAGE="+stage, "ZEO_TRANSITION_CRASH_SOCKET="+current.SocketDirectory)
 		out, err := cmd.CombinedOutput()
 		if err == nil {
 			t.Fatalf("stage %s: helper did not crash: %s", stage, out)
```

## Exact Go act9 helper (prepared, live path not executed)

```go
// Act 9 preparation. Live revocation requires explicit operator delegation.
// --rehearse uses only a fresh scratch root and the original pinned A-3 fixture.
package main

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
	"time"
)

const packet = "/Users/rodbot/.local/share/zeo-independent/overnight-717-719-20260921"
const transfer = "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920"
const binary = "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64"
const binarySHA = "54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1"
const liveRoot = "/Users/rodbot/.local/share/zeo/go-only-migration-20260911"

type row struct {
	Root string `json:"root"`
	ID   string `json:"id"`
	SHA  string `json:"policy_sha256"`
}
type commandResult struct {
	Exit   int    `json:"exit_code"`
	Stdout string `json:"stdout"`
	Stderr string `json:"stderr"`
}

func main() {
	if err := run(); err != nil {
		fmt.Fprintln(os.Stderr, "STOP:", err)
		os.Exit(1)
	}
}

func run() error {
	syscall.Umask(0077)
	if len(os.Args) != 2 || (os.Args[1] != "--rehearse" && os.Args[1] != "--check" && os.Args[1] != "--revoke") {
		return errors.New("usage: act9 --rehearse|--check|--revoke")
	}
	if _, err := pinnedRead(binary, binarySHA, false); err != nil {
		return err
	}
	if os.Args[1] == "--rehearse" {
		return rehearse()
	}
	// The helper never creates or refreshes its own independent attestation.
	b, err := safeRead(filepath.Join(transfer, "standing-attestation-verified.json"), true)
	if err != nil {
		return fmt.Errorf("independent attestation marker unavailable: %w", err)
	}
	var proof struct {
		Live       bool   `json:"standing_controller_live"`
		Agent      int    `json:"worker_agent_id"`
		App        int    `json:"publisher_app_id"`
		Conclusion string `json:"conclusion"`
		Head       string `json:"head_sha"`
	}
	if json.Unmarshal(b, &proof) != nil || !proof.Live || proof.Agent != 4 || proof.App != 4796237 || proof.Conclusion != "success" || proof.Head != "58d06c7aed009c90b3fdf3458827a10d5e42e2a1" {
		return errors.New("independent standing attestation does not match reviewed act 8")
	}
	b, err = pinnedRead(filepath.Join(transfer, "bootstrap-root-inventory.json"), "434154d45ad9127c60bdaf81a866ea4a4fc7f5aaaa0468248534ac071de37a9e", true)
	if err != nil {
		return err
	}
	var inventory []row
	if json.Unmarshal(b, &inventory) != nil {
		return errors.New("inventory malformed")
	}
	rows := []row{}
	seen := map[string]bool{}
	for _, r := range inventory {
		if r.Root != liveRoot {
			continue
		}
		if !safeID(r.ID) || seen[r.ID] {
			return errors.New("inventory duplicate or unsafe id")
		}
		seen[r.ID] = true
		rows = append(rows, r)
	}
	if len(rows) != 5 {
		return errors.New("inventory does not contain exactly five targets")
	}
	for _, r := range rows {
		if err := checkPolicy(r); err != nil {
			return err
		}
	}
	if os.Args[1] == "--check" {
		fmt.Println("CHECK PASSED: five pinned policies; no revocation dispatched")
		return nil
	}
	// Fixed exclusive directory is a durable no-replay barrier. A partial run
	// requires independent reconciliation; rerunning this helper cannot dispatch.
	out := filepath.Join(packet, "act9-live-dispatched")
	if err := os.Mkdir(out, 0700); err != nil {
		return fmt.Errorf("live intent directory must be new; do not replay: %w", err)
	}
	if err := writeJSON(filepath.Join(out, "intent.json"), rows); err != nil {
		return err
	}
	for _, r := range rows {
		if err := checkPolicy(r); err != nil {
			return err
		}
		if err := revokeAndRead(r.Root, r.ID, out); err != nil {
			return err
		}
	}
	fmt.Println("PASSED: five revoked records and five policy_revoked refusal probes; evidence", out)
	return nil
}

func rehearse() error {
	source := filepath.Join(transfer, "standing-activation-review-v2/a3-revocation-rehearsal/policy.json")
	b, err := pinnedRead(source, "08b416ef2e4f1ee15b63433f7e90f00db274d978024feb22f030565f61489674", true)
	if err != nil {
		return err
	}
	var policy struct {
		ID string `json:"id"`
	}
	if json.Unmarshal(b, &policy) != nil || policy.ID != "issue-717-a3-rehearsal-20260920" {
		return errors.New("A-3 fixture identity mismatch")
	}
	out, err := os.MkdirTemp(packet, "act9-a3-rehearsal-")
	if err != nil {
		return err
	}
	root := filepath.Join(out, "runtime")
	if err := os.Mkdir(root, 0700); err != nil {
		return err
	}
	fixture := filepath.Join(out, "policy.json")
	if err := os.WriteFile(fixture, b, 0600); err != nil {
		return err
	}
	result := command("delivery", "policy", "install", "--runtime-root", root, "--file", fixture)
	if err := writeJSON(filepath.Join(out, "install.json"), result); err != nil {
		return err
	}
	if result.Exit != 0 {
		return errors.New("scratch policy install refused; inspect retained evidence")
	}
	if err := revokeAndRead(root, policy.ID, out); err != nil {
		return err
	}
	// The predicate accepts additive metadata but rejects a different ID/state.
	for _, tc := range []struct {
		raw  string
		want bool
	}{
		{`{"id":"fixture","state":"REVOKED","extra":"retained"}`, true},
		{`{"id":"other","state":"REVOKED"}`, false},
		{`{"id":"fixture","state":"ACTIVE"}`, false},
		{`{"id":"fixture"}`, false},
	} {
		if revokedSubset([]byte(tc.raw), "fixture") != tc.want {
			return errors.New("subset rehearsal failed")
		}
	}
	if err := writeJSON(filepath.Join(out, "result.json"), map[string]any{"state": "PASSED", "fixture_sha256": "08b416ef2e4f1ee15b63433f7e90f00db274d978024feb22f030565f61489674", "binary_sha256": binarySHA, "live_root_touched": false, "subset_negative_fixtures": 3}); err != nil {
		return err
	}
	fmt.Println("A-3 GO REHEARSAL PASSED; live authority untouched. Evidence", out)
	return nil
}

func checkPolicy(r row) error {
	b, err := pinnedRead(filepath.Join(r.Root, "delivery-authority/policies", r.ID+".json"), r.SHA, true)
	if err != nil {
		return err
	}
	var p struct {
		ID string `json:"id"`
	}
	if json.Unmarshal(b, &p) != nil || p.ID != r.ID {
		return errors.New("policy identity mismatch")
	}
	_, err = os.Lstat(filepath.Join(r.Root, "delivery-authority/revocations", r.ID+".json"))
	if !errors.Is(err, os.ErrNotExist) {
		return errors.New("revocation exists or cannot be independently excluded")
	}
	return nil
}

func revokeAndRead(root, id, out string) error {
	if root != liveRoot && !strings.HasPrefix(root, packet+"/act9-a3-rehearsal-") {
		return errors.New("unreviewed root")
	}
	result := command("delivery", "policy", "revoke", "--runtime-root", root, "--id", id)
	if err := writeJSON(filepath.Join(out, id+"-revoke.json"), result); err != nil {
		return err
	}
	if result.Exit != 0 {
		return errors.New("revocation result unresolved; do not replay")
	}
	b, err := safeRead(filepath.Join(root, "delivery-authority/revocations", id+".json"), true)
	if err != nil {
		return err
	}
	if !revokedSubset(b, id) {
		return errors.New("revoked subset readback failed")
	}
	if err := os.WriteFile(filepath.Join(out, id+"-readback.json"), b, 0600); err != nil {
		return err
	}
	probe := command("delivery", "policy", "probe", "--runtime-root", root, "--id", id)
	if err := writeJSON(filepath.Join(out, id+"-probe.json"), probe); err != nil {
		return err
	}
	if probe.Exit != 1 || strings.TrimSpace(probe.Stderr) != "zeo: delivery.policy_revoked" || strings.TrimSpace(probe.Stdout) != "" {
		return errors.New("revoked policy probe did not refuse exactly before credentials")
	}
	return nil
}

func revokedSubset(b []byte, id string) bool {
	var v map[string]any
	return json.Unmarshal(b, &v) == nil && v["id"] == id && v["state"] == "REVOKED"
}
func safeID(id string) bool {
	return id != "" && id != "." && id != ".." && !strings.ContainsAny(id, "/\\\r\n\x00")
}
func safeRead(path string, private bool) ([]byte, error) {
	info, err := os.Lstat(path)
	if err != nil {
		return nil, err
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	if !ok || int(stat.Uid) != os.Getuid() || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 || (private && info.Mode().Perm()&0077 != 0) {
		return nil, errors.New("unsafe file identity or mode")
	}
	f, err := os.OpenFile(path, os.O_RDONLY|syscall.O_NOFOLLOW, 0)
	if err != nil {
		return nil, err
	}
	defer f.Close()
	opened, err := f.Stat()
	if err != nil || !os.SameFile(info, opened) {
		return nil, errors.New("file identity changed")
	}
	if info.Size() > 128<<20 {
		return nil, errors.New("file too large")
	}
	b, err := io.ReadAll(io.LimitReader(f, 128<<20+1))
	if err != nil || len(b) > 128<<20 {
		return nil, errors.New("file read failed or exceeded bound")
	}
	after, err := os.Lstat(path)
	if err != nil || !os.SameFile(info, after) || info.Size() != after.Size() || !info.ModTime().Equal(after.ModTime()) {
		return nil, errors.New("file changed")
	}
	return b, nil
}
func pinnedRead(path, want string, private bool) ([]byte, error) {
	b, err := safeRead(path, private)
	if err != nil {
		return nil, err
	}
	sum := sha256.Sum256(b)
	if hex.EncodeToString(sum[:]) != want {
		return nil, errors.New("file hash mismatch: " + path)
	}
	return b, nil
}
func command(args ...string) commandResult {
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	cmd := exec.CommandContext(ctx, binary, args...)
	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
	var out, stderr bytes.Buffer
	cmd.Stdout = &out
	cmd.Stderr = &stderr
	err := cmd.Run()
	code := 0
	if err != nil {
		code = -1
		var exit *exec.ExitError
		if errors.As(err, &exit) {
			code = exit.ExitCode()
		}
	}
	return commandResult{code, out.String(), stderr.String()}
}
func writeJSON(path string, v any) error {
	b, err := json.MarshalIndent(v, "", "  ")
	if err != nil {
		return err
	}
	f, err := os.OpenFile(path, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0600)
	if err != nil {
		return err
	}
	defer f.Close()
	if _, err = f.Write(append(b, '\n')); err != nil {
		return err
	}
	if err = f.Sync(); err != nil {
		return err
	}
	d, err := os.Open(filepath.Dir(path))
	if err != nil {
		return err
	}
	defer d.Close()
	return d.Sync()
}
```

The helper uses a fixed new live intent directory to stop ambiguous partial
replays. A partial live result requires independent reconciliation. Scratch
rehearsal roots are separate; no live revocation was dispatched.
