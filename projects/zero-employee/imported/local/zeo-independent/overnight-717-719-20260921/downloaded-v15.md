# Issues 717 and 719 — preparation checkpoint 15

PREPARED / UNQUALIFIED. No completion, activation, deployment or SHIPPED claim.
Repository rodriveracom/zero-employee; local branch codex/ci-review-reliability-20260921.
Source head d16d25f8c3a1ad75313f3a296e831e72b90e89f4 (not pushed).
Exact patch baseline db289ac572271d63825673dea1f3d5e91223d5a5 (checkpoint14).

719: The production lazy credential callback now binds the installed publisher
policy before and after exchange, with exact one-repository pull_requests:write
scope and no credential refresh. Production source observation checks the open
PR's exact head and target branch together with canonical selected organization
review evidence. The admitted comparison revision remains explicit; a moving
GitHub target tip does not replace it. Superseded and unreadable-latest journal
fixtures are prepared, not executed.

Read-only publication inspection distinguishes absent, intent-only, historical,
held and unknown evidence without provider calls or filesystem mutation. Complete
bounded publisher inventory must select exactly one matching policy. Optional
Sweep policy grants bounded automatic attempts; omission grants none. Durable
attempt records preserve cooldown and lifetime exhaustion through restarts and
refuse corrupt, partial, noncontiguous or changed-intent history. Effect directory
ancestor entries are synced before intent publication.

The coordinator publication loop is now wired in SOURCE, not live. Each pass has
a five-minute deadline, complete inventory limit4096, rotating32 candidates and
max4 provider attempts, additionally constrained by installed timeout/cooldown/
lifetime limits. It requires canonical recorded/current material and only attempts
NOT_RECORDED effects. Intent-only, held, unknown and historical evidence requires
explicit reconciliation or remains historical. No model is rerun. Every provider
method rechecks exact reserved intent and unambiguous current publisher selection.

Outstanding: operator projection of skipped/budget/publication states, explicit
reconciliation/retry UX, end-to-end production integration and credential/provider/
restart/concurrency fault qualification. Prepared tests are UNRUN. No installed
policy changed, no service activated, no credentials/provider operation performed.
Full717 scope including C1/live qualification, act9, PR132 current-head App
attestation and operational gates remains open. Full719 orchestration, accounting,
containment and accepted work-ledger scope remains open; no reduced completion.

Permitted static verification at EXACT CLEAN HEAD: installed qualified checker
SHA25654800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1;
release-fragment(base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b), no-python,
test-host-safety exit0. 68 advisories byte-identical to db289ac5. gofmt-l empty,
diff-check clean. Candidate compilation/behavioral tests remain forbidden without
named qualification venue delegation under ruling5754861521. No source push.
Full717 comment read found nothing after owncheckpoint14 comment5758655738;
silence is not new authority. This packet is review evidence, not qualification.

## Incremental commits
75957db922350542e131bac4a7c4b86ac6c47325 Bind lazy review credentials to current installed publisher policy
eb7533a183144bf7e3af06627923f951b71eb794 Observe review PR source without conflating target and comparison base
9398950b058906eb59bcb84cb5c879f917210c96 Connect canonical review selection and live PR source predicates
10190c60bef5a5d921239147e254f819f1a27fd7 Prepare review supersession and unreadable-latest publication fixtures
e0e3ca88173c6ed840e5ee5a359e077567069d36 Inspect retained review publication state without provider effects
5c7a2298e62c886f6911b9756bd07a56e47d5558 Select one explicitly scoped review publisher from bounded inventory
49c7739de6a7a06880336a05bf0cd3daade47f50 Retain bounded review sweep attempts across restarts
d16d25f8c3a1ad75313f3a296e831e72b90e89f4 Schedule bounded review publication under explicit sweep policy

## Exact incremental patch

```diff
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index 2f379fa4..187760bd 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -1204,3 +1204,109 @@ page are accepted. Full pages without next still require the next fixed-page rea
 Prepared parser and HTTP short-unquoted-next fixtures are UNRUN; gofmt/diffcheck
 only. Pagination checks cannot provide an atomic snapshot of concurrently edited
 GitHub comments; exact fresh readback and uniqueness checks remain necessary.
+
+Prepared NewPolicyGitHubReviewComments now supplies the production lazy Keychain/
+installation-token callback, still requiring an explicit canonical source observer.
+Construction reads installed scope only. First permitted HTTP access rechecks the
+exact intent/policy, requests only the single repository's pull_requests:write
+permission through a no-proxy/no-redirect bounded exchanger, then rechecks policy
+and exact returned scope before returning the token. A revocation or replacement
+during exchange discards the token for comment use. No credential refresh occurs;
+callback scope/auth failures latch the transport. The outer effect journal and
+policy/material wrappers remain mandatory before provider methods. Prepared
+allowed/revoked-before/revoked-during/broad-token fixtures are UNRUN. This is source
+wiring, not authorization to access live credentials or activate publication.
+Canonical source freshness and the bounded coordinator sweep remain outstanding.
+
+Review source contract audit: organization.ReadReviewRequest binds the immutable
+request digest and both explicit source baselines; it does not declare comparison
+base equal to a moving provider branch tip. Prepared ObservePullRequestSource now
+reads the admitted PR through the same lazy bounded transport and projects exact
+repository/number/API URL, head, target tip, target branch and open/closed/merged
+facts. Missing merge state, malformed identities or open+merged contradiction
+refuse. Closed/merged facts remain observable rather than being misreported as
+source-current. TargetTipSHA deliberately remains distinct from ComparisonBaseSHA.
+Prepared source fixtures are UNRUN; gofmt/diffcheck only. The source eligibility
+predicate must combine independent current review admission with these provider
+facts; this projection alone neither grants publication nor finishes Current.
+
+Prepared canonical source eligibility now reads the latest authority-sensitive
+organization session/attempt for the selected job, verifies its exact admitted
+review request and both revisions, and repeats journal/material reads. A later
+session/attempt is not current. Historical bytes alone do not supply this fact.
+Worker grant revocation does not erase retained source or require another model
+run; separate installed publisher scope still controls external effects.
+
+Coordinator publishRecordedReviewWithPolicy now constructs the production lazy
+provider and source observer: canonical source must be current before and after
+provider readback; PR repository/number/head and configured target branch must
+match, and PR must be open/unmerged. TargetTipSHA is not substituted for the
+explicitly admitted comparison revision. This is current informational review of
+that selected source view, not target-tip integration/CI/merge approval. Closing
+the transaction clears its retained token and idle connections. The method is not
+scheduled yet; bounded discovery/sweep/status and end-to-end qualification remain.
+Prepared canonical comparison/worker-revocation and provider head/retarget/closed/
+merged/foreign-source predicates are UNRUN. gofmt/diffcheck only; no live calls.
+
+Prepared publication-source fixture now supersedes the selected review through
+organization.BeginReviewAttempt with an explicit next generation and Supersedes
+link. It checks the old attempt becomes non-current while its exact recorded
+material remains readable, and that corrupting the later scratch attempt refuses
+observation instead of falling back to the older record. This exercises the real
+journal writer/reader boundary in fixture source, not synthesized successful
+provider facts or an additional model call. UNRUN; gofmt/diffcheck only.
+
+Prepared InspectReviewPublication provides a no-provider/no-directory/no-lock
+projection of one exact rendered intent. Repeated private evidence reads distinguish
+NOT_RECORDED, INTENT_RECORDED, HELD, OBSERVED_HISTORICAL and UNKNOWN. Acknowledgement
+validation is shared with live reconciliation; damaged/orphaned/mismatched receipt
+or intent is not accepted. Any retained auth-hold entry prevents eligibility even
+if its body is damaged. Historical acknowledgement does not assert current source,
+comment existence today or new write permission. Prepared absence/no-mutation,
+intent/lost-reply, receipt, auth and corrupt-ack fixtures are UNRUN; gofmt/diffcheck
+only. This prepares bounded sweep decisions; the sweep is still outstanding.
+
+Prepared sweep publisher selection now uses a complete inventory bounded at 256
+installed policy IDs. Revoked/expired entries are excluded; unreadable or invalid
+entries refuse the inventory. Selection requires exactly one matching explicit
+organization/repository/review-policy/role scope; overlaps refuse independent of
+order. Review-scoped policies now require numeric App ID equal to their expected
+integration ID at installation validation. Shared scope matching keeps preparation
+and selection aligned. Selection is not a transferable authority lease; effects
+still reread installed policy. Prepared inventory/revocation/ambiguity/order/scope/
+invalid-identity/bound fixtures are UNRUN. gofmt/diffcheck only; no live installs.
+
+Prepared automatic publication now has an explicit optional sweep policy (interval
+60–3600s, timeout1–300s, lifetime attempts1–16). Omission grants no automatic sweep
+permission. ReserveReviewPublicationAttempt serializes a bounded durable attempt
+history before returning READY. Restart observes cooldown/exhaustion; partial,
+noncontiguous, changed-intent or regressed-clock evidence holds rather than resets.
+A replacement publisher policy cannot silently get a new budget for the same effect.
+Each consumed attempt includes uncertainty/crash, not just successful provider
+calls. The effect directory chain is now synced before any effect intent, closing
+an ancestor-entry durability gap in the shared preparation routine. Prepared
+restart/cooldown/exhaustion/replacement/partial-record fixtures are UNRUN. This
+prepares scheduling; the coordinator sweep is not yet wired or activated.
+
+### Coordinator publication sweep prepared (after 49c7739d)
+
+The coordinator now owns one review-publication loop. Installed review scopes
+must explicitly opt into Sweep; ordinary publisher policies grant no automatic
+attempts. Each pass has a five-minute deadline, reads at most 4096 jobs, rotates
+through 32 selected-result candidates, and permits at most four reserved provider
+attempts. Per-policy timeout, cooldown and lifetime attempt limits remain durable.
+The cursor advances past deferred jobs and is only a fairness hint, not authority.
+
+Canonical recorded material and current organization source must be readable.
+Only NOT_RECORDED publication evidence is automatically eligible: retained
+intents without receipts, historical receipts, auth holds and unknown records
+remain available for explicit reconciliation rather than automatic retries.
+Before provider access the production bridge requires the exact intent whose
+budget was reserved, and rechecks unique publisher selection before each method.
+Policy replacement or newly ambiguous scopes cannot reuse the reservation.
+Provider error bodies and credentials are excluded from attempt logs.
+
+Prepared rotation, removed-cursor and oversized-inventory fixtures are UNRUN.
+Installed gofmt and git diff --check pass. Compilation, runtime integration,
+restart/concurrency/credential fault qualification and operator status projection
+remain outstanding. No policy was installed, service activated or provider called.
diff --git a/internal/delivery/authority_store.go b/internal/delivery/authority_store.go
index b191e16c..c908f031 100644
--- a/internal/delivery/authority_store.go
+++ b/internal/delivery/authority_store.go
@@ -8,6 +8,7 @@ import (
 	"errors"
 	"os"
 	"path/filepath"
+	"strconv"
 	"strings"
 	"time"
 
@@ -51,6 +52,10 @@ func (p DeliveryPolicy) Validate() error {
 		if err := p.ReviewPublication.validate(); err != nil {
 			return err
 		}
+		appID, err := strconv.ParseInt(p.Identity.AppID, 10, 64)
+		if err != nil || appID < 1 || appID != p.Identity.ExpectedIntegrationID {
+			return errors.New("review.publisher_policy_invalid")
+		}
 	}
 	if err := validateCIPolicyAdmissionPin(p.CIPolicyAdmission); err != nil {
 		return err
diff --git a/internal/delivery/review_github.go b/internal/delivery/review_github.go
index 37b069b1..4f2ae2fd 100644
--- a/internal/delivery/review_github.go
+++ b/internal/delivery/review_github.go
@@ -27,6 +27,18 @@ type GitHubReviewComments struct {
 	transport      *reviewGitHubTransport
 }
 
+// Close ends a lazy transaction's credential lifetime and idle connections.
+func (p GitHubReviewComments) Close() {
+	if p.transport == nil {
+		return
+	}
+	p.transport.mu.Lock()
+	defer p.transport.mu.Unlock()
+	p.transport.token.Token = ""
+	p.transport.held = ErrReviewPublisherScope
+	p.transport.client.CloseIdleConnections()
+}
+
 // NewLazyGitHubReviewComments acquires no credentials and performs no requests.
 // The runtime must provide canonical source observation and a policy-bound token
 // callback. The surrounding effect journal must be consulted before methods run.
diff --git a/internal/delivery/review_github_credentials.go b/internal/delivery/review_github_credentials.go
new file mode 100644
index 00000000..ca8c3d0e
--- /dev/null
+++ b/internal/delivery/review_github_credentials.go
@@ -0,0 +1,68 @@
+package delivery
+
+import (
+	"context"
+	"net/http"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// NewPolicyGitHubReviewComments reads installed scope but is otherwise inert.
+// Keychain and token exchange are deferred until the effect journal permits a
+// provider call. The observer must establish canonical source/base freshness.
+func (s DeliveryAuthorityStore) NewPolicyGitHubReviewComments(policyID, organizationID, attemptID string, findings reviewartifact.Findings, observe func(context.Context, reviewartifact.Input) (bool, error)) (GitHubReviewComments, error) {
+	return s.newPolicyGitHubReviewComments(policyID, organizationID, attemptID, findings, observe, func(ctx context.Context, p DeliveryPolicy, scope InstallationScope) (InstallationToken, error) {
+		transport := http.DefaultTransport.(*http.Transport).Clone()
+		transport.Proxy = nil
+		client := &http.Client{Transport: transport, Timeout: 15 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return http.ErrUseLastResponse }}
+		defer transport.CloseIdleConnections()
+		return ExchangeInstallationToken(ctx, p.Identity, KeychainSecretSource{ServiceName: p.KeychainService, AccountName: p.KeychainAccount}, GitHubInstallationTokenExchanger{BaseURL: p.Identity.APIBaseURL, HTTPClient: client}, scope, time.Now().UTC())
+	})
+}
+
+func (s DeliveryAuthorityStore) newPolicyGitHubReviewComments(policyID, organizationID, attemptID string, findings reviewartifact.Findings, observe func(context.Context, reviewartifact.Input) (bool, error), exchange func(context.Context, DeliveryPolicy, InstallationScope) (InstallationToken, error)) (GitHubReviewComments, error) {
+	intent, err := s.PrepareReviewPublication(policyID, organizationID, attemptID, findings)
+	if err != nil {
+		return GitHubReviewComments{}, err
+	}
+	if exchange == nil {
+		return GitHubReviewComments{}, ErrReviewPublisherScope
+	}
+	check := func(ctx context.Context) (DeliveryPolicy, error) {
+		if err := ctx.Err(); err != nil {
+			return DeliveryPolicy{}, err
+		}
+		current, err := s.PrepareReviewPublication(policyID, organizationID, attemptID, findings)
+		if err != nil || current != intent {
+			return DeliveryPolicy{}, ErrReviewPublisherScope
+		}
+		p, err := s.Policy(policyID)
+		if err != nil || "sha256:"+localci.Digest(p) != intent.PublisherPolicyDigest {
+			return DeliveryPolicy{}, ErrReviewPublisherScope
+		}
+		return p, nil
+	}
+	return NewLazyGitHubReviewComments(findings.Input, func(ctx context.Context) (InstallationToken, error) {
+		p, err := check(ctx)
+		if err != nil {
+			return InstallationToken{}, err
+		}
+		scope := InstallationScope{Repositories: []string{strings.Split(p.Repository, "/")[1]}, Permissions: map[string]string{"pull_requests": "write"}}
+		token, err := exchange(ctx, p, scope)
+		if err != nil {
+			return InstallationToken{}, ErrReviewPublisherAuth
+		}
+		// Revocation or policy replacement while exchange was in flight makes
+		// the resulting token unusable here. Never return it for a comment call.
+		if _, err := check(ctx); err != nil {
+			return InstallationToken{}, err
+		}
+		if verifyExactScope(scope, token) != nil {
+			return InstallationToken{}, ErrReviewPublisherScope
+		}
+		return token, nil
+	}, observe)
+}
diff --git a/internal/delivery/review_github_credentials_test.go b/internal/delivery/review_github_credentials_test.go
new file mode 100644
index 00000000..6af0d5aa
--- /dev/null
+++ b/internal/delivery/review_github_credentials_test.go
@@ -0,0 +1,78 @@
+package delivery
+
+import (
+	"context"
+	"io"
+	"net/http"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func TestReviewCredentialsAreLazyAndRevocationFencesUse(t *testing.T) {
+	for _, mode := range []string{"allowed", "revoked-before", "revoked-during", "broad-token"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, _ := standingFixture(t)
+			_, seed := reviewPublicationFixture(t)
+			seed.Input.Repository = p.Repository
+			f := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: seed.Input, Status: "PASS", Coverage: "complete"}
+			p.ID = "review-lazy-credentials"
+			p.Identity.AppID, p.Identity.ExpectedIntegrationID = "4796237", 4796237
+			p.ReviewPublication = &ReviewPublicationScope{OrganizationID: "org", ReviewPolicyDigest: f.Input.ReviewPolicyDigest, ReviewerRoles: []string{f.Input.ReviewerRole}, PublisherUserID: 123}
+			if err := s.Install(p); err != nil {
+				t.Fatal(err)
+			}
+			exchanges, calls := 0, 0
+			adapter, err := s.newPolicyGitHubReviewComments(p.ID, "org", seed.AttemptID, f, func(context.Context, reviewartifact.Input) (bool, error) { return true, nil }, func(_ context.Context, actual DeliveryPolicy, scope InstallationScope) (InstallationToken, error) {
+				exchanges++
+				want := InstallationScope{Repositories: []string{strings.Split(p.Repository, "/")[1]}, Permissions: map[string]string{"pull_requests": "write"}}
+				if !reflect.DeepEqual(actual, p) || !reflect.DeepEqual(scope, want) {
+					t.Fatal("exchange scope changed")
+				}
+				if mode == "revoked-during" {
+					if err := s.Revoke(p.ID); err != nil {
+						t.Fatal(err)
+					}
+				}
+				token := InstallationToken{Token: "fixture", ExpiresAt: time.Now().Add(time.Hour), Repositories: scope.Repositories, Permissions: scope.Permissions}
+				if mode == "broad-token" {
+					token.Permissions = map[string]string{"pull_requests": "write", "contents": "write"}
+				}
+				return token, nil
+			})
+			if err != nil || exchanges != 0 {
+				t.Fatal("construction read credentials", err)
+			}
+			adapter.transport.client.Transport = reviewHTTPRoundTrip(func(r *http.Request) (*http.Response, error) {
+				calls++
+				return &http.Response{StatusCode: 200, Header: http.Header{}, Body: io.NopCloser(strings.NewReader("[]")), Request: r}, nil
+			})
+			if mode == "revoked-before" {
+				if err := s.Revoke(p.ID); err != nil {
+					t.Fatal(err)
+				}
+			}
+			_, err = adapter.Find(context.Background(), p.Repository, f.Input.PullRequest, "marker")
+			if mode == "allowed" {
+				if err != nil || exchanges != 1 || calls != 1 {
+					t.Fatal(err, exchanges, calls)
+				}
+				return
+			}
+			if err == nil || calls != 0 {
+				t.Fatal("unusable token reached provider", err, calls)
+			}
+			wantExchanges := 1
+			if mode == "revoked-before" {
+				wantExchanges = 0
+			}
+			_, _ = adapter.Find(context.Background(), p.Repository, f.Input.PullRequest, "marker")
+			if exchanges != wantExchanges || calls != 0 {
+				t.Fatal("held exchange retried", exchanges, calls)
+			}
+		})
+	}
+}
diff --git a/internal/delivery/review_github_source.go b/internal/delivery/review_github_source.go
new file mode 100644
index 00000000..201008c9
--- /dev/null
+++ b/internal/delivery/review_github_source.go
@@ -0,0 +1,61 @@
+package delivery
+
+import (
+	"context"
+	"errors"
+	"fmt"
+	"net/http"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+)
+
+// ReviewPullRequestSource is provider evidence only. TargetTipSHA is deliberately
+// not named ComparisonBaseSHA: an admitted review may compare another revision.
+// No bool here grants source-current, review approval or publication authority.
+type ReviewPullRequestSource struct {
+	Repository   string `json:"repository"`
+	PullRequest  int    `json:"pull_request"`
+	HeadSHA      string `json:"head_sha"`
+	TargetTipSHA string `json:"target_tip_sha"`
+	TargetBranch string `json:"target_branch"`
+	State        string `json:"state"`
+	Merged       bool   `json:"merged"`
+}
+
+// ObservePullRequestSource uses the same lazy, bounded transaction transport.
+// The source observer supplied to Current must decide eligibility from these
+// facts together with independently admitted comparison and review policy.
+func (p GitHubReviewComments) ObservePullRequestSource(ctx context.Context) (ReviewPullRequestSource, error) {
+	if p.transport == nil {
+		return ReviewPullRequestSource{}, ErrReviewPublisherScope
+	}
+	input := p.transport.input
+	raw, _, err := p.transport.request(ctx, http.MethodGet, fmt.Sprintf("/repos/%s/pulls/%d", input.Repository, input.PullRequest), nil)
+	if err != nil {
+		return ReviewPullRequestSource{}, err
+	}
+	return decodeReviewPullRequestSource(raw, input.Repository, input.PullRequest)
+}
+
+func decodeReviewPullRequestSource(raw []byte, repository string, pull int) (ReviewPullRequestSource, error) {
+	var value struct {
+		Number int    `json:"number"`
+		State  string `json:"state"`
+		Merged *bool  `json:"merged"`
+		URL    string `json:"url"`
+		Head   struct {
+			SHA string `json:"sha"`
+		} `json:"head"`
+		Base struct {
+			SHA  string `json:"sha"`
+			Ref  string `json:"ref"`
+			Repo struct {
+				FullName string `json:"full_name"`
+			} `json:"repo"`
+		} `json:"base"`
+	}
+	if authorityjson.DecodeProjection(raw, &value) != nil || pull < 1 || value.Number != pull || value.URL != fmt.Sprintf("https://api.github.com/repos/%s/pulls/%d", repository, pull) || value.Base.Repo.FullName != repository || !validSHA(value.Head.SHA) || !validSHA(value.Base.SHA) || value.Base.Ref == "" || len(value.Base.Ref) > 255 || value.Merged == nil || (value.State != "open" && value.State != "closed") || (value.State == "open" && *value.Merged) {
+		return ReviewPullRequestSource{}, errors.New("review.publisher_source_invalid")
+	}
+	return ReviewPullRequestSource{Repository: repository, PullRequest: pull, HeadSHA: value.Head.SHA, TargetTipSHA: value.Base.SHA, TargetBranch: value.Base.Ref, State: value.State, Merged: *value.Merged}, nil
+}
diff --git a/internal/delivery/review_github_source_test.go b/internal/delivery/review_github_source_test.go
new file mode 100644
index 00000000..ee09b879
--- /dev/null
+++ b/internal/delivery/review_github_source_test.go
@@ -0,0 +1,46 @@
+package delivery
+
+import (
+	"encoding/json"
+	"strings"
+	"testing"
+)
+
+func TestReviewSourcePreservesTargetFactsWithoutInventingComparison(t *testing.T) {
+	for _, mode := range []string{"open", "closed", "merged", "missing-merged", "foreign-repo", "wrong-pr", "invalid-head", "contradiction"} {
+		t.Run(mode, func(t *testing.T) {
+			head, target := strings.Repeat("a", 40), strings.Repeat("b", 40)
+			v := map[string]any{"number": 132, "state": "open", "merged": false, "url": "https://api.github.com/repos/owner/repo/pulls/132", "head": map[string]any{"sha": head}, "base": map[string]any{"sha": target, "ref": "main", "repo": map[string]any{"full_name": "owner/repo"}}}
+			switch mode {
+			case "closed":
+				v["state"] = "closed"
+			case "merged":
+				v["state"], v["merged"] = "closed", true
+			case "missing-merged":
+				delete(v, "merged")
+			case "foreign-repo":
+				v["base"].(map[string]any)["repo"] = map[string]any{"full_name": "other/repo"}
+			case "wrong-pr":
+				v["number"] = 133
+			case "invalid-head":
+				v["head"] = map[string]any{"sha": "unknown"}
+			case "contradiction":
+				v["merged"] = true
+			}
+			raw, err := json.Marshal(v)
+			if err != nil {
+				t.Fatal(err)
+			}
+			out, err := decodeReviewPullRequestSource(raw, "owner/repo", 132)
+			if mode != "open" && mode != "closed" && mode != "merged" {
+				if err == nil {
+					t.Fatal("invalid source accepted", mode)
+				}
+				return
+			}
+			if err != nil || out.HeadSHA != head || out.TargetTipSHA != target || out.TargetBranch != "main" || out.State != v["state"] || out.Merged != v["merged"] {
+				t.Fatal(out, err)
+			}
+		})
+	}
+}
diff --git a/internal/delivery/review_github_transport.go b/internal/delivery/review_github_transport.go
index 10b78227..5ae13501 100644
--- a/internal/delivery/review_github_transport.go
+++ b/internal/delivery/review_github_transport.go
@@ -88,6 +88,10 @@ func (g *reviewGitHubTransport) request(ctx context.Context, method, path string
 		g.token, err = g.acquire(bounded)
 		if err != nil {
 			g.held = ErrReviewPublisherAuth
+			if errors.Is(err, ErrReviewPublisherScope) {
+				g.held = ErrReviewPublisherScope
+			}
+			g.token.Token = ""
 			return nil, nil, g.held
 		}
 		scope := InstallationScope{Repositories: []string{strings.Split(g.input.Repository, "/")[1]}, Permissions: map[string]string{"pull_requests": "write"}}
diff --git a/internal/delivery/review_publication.go b/internal/delivery/review_publication.go
index 1f543aa6..68e56d61 100644
--- a/internal/delivery/review_publication.go
+++ b/internal/delivery/review_publication.go
@@ -144,7 +144,7 @@ func (s DeliveryEffectStore) PublishOrReconcileReview(ctx context.Context, inten
 	}
 	var priorReceipt ReviewPublicationReceipt
 	if priorAck {
-		if readReviewEffect(ackPath, &priorReceipt) != nil || priorReceipt.Schema != "zeo.review-publication/v1" || priorReceipt.EffectID != key || priorReceipt.CommentID < 1 || priorReceipt.ArtifactDigest != intent.ArtifactDigest || priorReceipt.BodyDigest != "sha256:"+localci.BytesDigest([]byte(intent.body())) || priorReceipt.PublisherAppID != intent.PublisherAppID || priorReceipt.PublisherUserID != intent.PublisherUserID || priorReceipt.ObservedAt.IsZero() {
+		if readReviewEffect(ackPath, &priorReceipt) != nil || !validReviewPublicationReceipt(intent, priorReceipt) {
 			return out, errors.New("review.publication_receipt_conflict")
 		}
 	}
@@ -317,5 +317,18 @@ func prepareReviewEffectDirectory(root, dir string) error {
 			return errors.New("review.publication_evidence_unsafe")
 		}
 	}
+	// The effect's file fsync does not persist newly created ancestor entries.
+	// Retain the whole directory chain before any intent can permit an effect.
+	for _, path := range []string{dir, filepath.Join(root, "delivery-effects"), root} {
+		f, err := os.Open(path)
+		if err != nil {
+			return err
+		}
+		syncErr := f.Sync()
+		closeErr := f.Close()
+		if syncErr != nil || closeErr != nil {
+			return errors.New("review.publication_directory_sync_failed")
+		}
+	}
 	return nil
 }
diff --git a/internal/delivery/review_publication_budget.go b/internal/delivery/review_publication_budget.go
new file mode 100644
index 00000000..5ee21b5d
--- /dev/null
+++ b/internal/delivery/review_publication_budget.go
@@ -0,0 +1,134 @@
+package delivery
+
+import (
+	"context"
+	"errors"
+	"fmt"
+	"os"
+	"path/filepath"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+)
+
+// Sweep is opt-in installed policy. Attempts include uncertain/crashed runs;
+// successful readback does not refund them. A later policy cannot reset history.
+type ReviewPublicationSweepPolicy struct {
+	IntervalSeconds int `json:"interval_seconds"`
+	TimeoutSeconds  int `json:"timeout_seconds"`
+	MaxAttempts     int `json:"max_attempts"`
+}
+
+func (p ReviewPublicationSweepPolicy) validate() error {
+	if p.IntervalSeconds < 60 || p.IntervalSeconds > 3600 || p.TimeoutSeconds < 1 || p.TimeoutSeconds > 300 || p.MaxAttempts < 1 || p.MaxAttempts > 16 {
+		return errors.New("review.publication_sweep_policy_invalid")
+	}
+	return nil
+}
+
+type reviewPublicationSweepAttempt struct {
+	Schema       string    `json:"schema"`
+	EffectID     string    `json:"effect_id"`
+	IntentDigest string    `json:"intent_digest"`
+	Sequence     int       `json:"sequence"`
+	StartedAt    time.Time `json:"started_at"`
+}
+
+// ReserveReviewPublicationAttempt consumes durable permission for one sweep
+// attempt. It performs no provider/credential operation. READY is not permission
+// to bypass canonical material or the normal policy/effect-journal checks.
+func (s DeliveryAuthorityStore) ReserveReviewPublicationAttempt(ctx context.Context, policyID, organizationID, attemptID string, findingsIntent ReviewPublicationIntent) (string, error) {
+	if findingsIntent.validate() != nil || findingsIntent.AttemptID != attemptID {
+		return "HELD", ErrReviewPublisherScope
+	}
+	check := func() (ReviewPublicationSweepPolicy, error) {
+		p, err := s.Policy(policyID)
+		if err != nil || "sha256:"+localci.Digest(p) != findingsIntent.PublisherPolicyDigest {
+			return ReviewPublicationSweepPolicy{}, ErrReviewPublisherScope
+		}
+		if _, allowed := p.reviewPublisherFor(organizationID, findingsIntent.Input); !allowed || p.ReviewPublication.Sweep == nil {
+			return ReviewPublicationSweepPolicy{}, ErrReviewPublisherScope
+		}
+		return *p.ReviewPublication.Sweep, nil
+	}
+	if _, err := check(); err != nil {
+		return "HELD", err
+	}
+	key := findingsIntent.key()
+	release, err := (localci.Store{Root: s.Root}).LockPublication(ctx, findingsIntent.Input.Repository, findingsIntent.Input.HeadSHA, "review-sweep-"+key)
+	if err != nil {
+		return "HELD", err
+	}
+	defer release()
+	policy, err := check()
+	if err != nil {
+		return "HELD", err
+	}
+	dir, err := (DeliveryEffectStore{Root: s.Root}).dir(key)
+	if err != nil {
+		return "HELD", err
+	}
+	if err := prepareReviewEffectDirectory(s.Root, dir); err != nil {
+		return "HELD", err
+	}
+	entries, err := os.ReadDir(dir)
+	if err != nil || len(entries) > 64 {
+		return "HELD", errors.New("review.publication_budget_unknown")
+	}
+	allowedNames := map[string]bool{}
+	for i := 1; i <= 16; i++ {
+		allowedNames[fmt.Sprintf("review-sweep-attempt-%02d.json", i)] = true
+	}
+	for _, entry := range entries {
+		if strings.HasPrefix(entry.Name(), "review-sweep-attempt-") && !allowedNames[entry.Name()] {
+			return "HELD", errors.New("review.publication_budget_unknown")
+		}
+	}
+	count, gap := 0, false
+	var latest time.Time
+	for i := 1; i <= 16; i++ {
+		path := filepath.Join(dir, fmt.Sprintf("review-sweep-attempt-%02d.json", i))
+		exists, err := reviewDocumentExists(path)
+		if err != nil {
+			return "HELD", err
+		}
+		if !exists {
+			gap = true
+			continue
+		}
+		var retained reviewPublicationSweepAttempt
+		if gap || readReviewEffect(path, &retained) != nil || retained.Schema != "zeo.review-publication-sweep-attempt/v1" || retained.EffectID != key || retained.IntentDigest != localci.Digest(findingsIntent) || retained.Sequence != i || retained.StartedAt.IsZero() || (!latest.IsZero() && !retained.StartedAt.After(latest)) {
+			return "HELD", errors.New("review.publication_budget_unknown")
+		}
+		count, latest = i, retained.StartedAt
+	}
+	if count >= policy.MaxAttempts {
+		return "EXHAUSTED", nil
+	}
+	now := s.now()
+	if !latest.IsZero() {
+		if now.Before(latest) {
+			return "HELD", errors.New("review.publication_budget_clock_regressed")
+		}
+		if now.Sub(latest) < time.Duration(policy.IntervalSeconds)*time.Second {
+			return "COOLDOWN", nil
+		}
+	}
+	if err := ctx.Err(); err != nil {
+		return "HELD", err
+	}
+	if _, err := check(); err != nil {
+		return "HELD", err
+	}
+	record := reviewPublicationSweepAttempt{Schema: "zeo.review-publication-sweep-attempt/v1", EffectID: key, IntentDigest: localci.Digest(findingsIntent), Sequence: count + 1, StartedAt: now}
+	path := filepath.Join(dir, fmt.Sprintf("review-sweep-attempt-%02d.json", record.Sequence))
+	if err := writeReviewEffect(path, record); err != nil {
+		return "HELD", err
+	}
+	var retained reviewPublicationSweepAttempt
+	if readReviewEffect(path, &retained) != nil || retained != record {
+		return "HELD", errors.New("review.publication_budget_unknown")
+	}
+	return "READY", nil
+}
diff --git a/internal/delivery/review_publication_budget_test.go b/internal/delivery/review_publication_budget_test.go
new file mode 100644
index 00000000..228315e3
--- /dev/null
+++ b/internal/delivery/review_publication_budget_test.go
@@ -0,0 +1,66 @@
+package delivery
+
+import (
+	"context"
+	"os"
+	"path/filepath"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func TestReviewSweepBudgetSurvivesRestartAndCannotChangeIdentity(t *testing.T) {
+	s, p, _ := standingFixture(t)
+	_, seed := reviewPublicationFixture(t)
+	seed.Input.Repository = p.Repository
+	f := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: seed.Input, Status: "PASS", Coverage: "complete"}
+	p.ID = "review-budget"
+	p.Identity.AppID, p.Identity.ExpectedIntegrationID = "4796237", 4796237
+	p.ReviewPublication = &ReviewPublicationScope{OrganizationID: "org", ReviewPolicyDigest: f.Input.ReviewPolicyDigest, ReviewerRoles: []string{f.Input.ReviewerRole}, PublisherUserID: 123, Sweep: &ReviewPublicationSweepPolicy{IntervalSeconds: 60, TimeoutSeconds: 30, MaxAttempts: 2}}
+	if err := s.Install(p); err != nil {
+		t.Fatal(err)
+	}
+	intent, err := s.PrepareReviewPublication(p.ID, "org", seed.AttemptID, f)
+	if err != nil {
+		t.Fatal(err)
+	}
+	now := s.now()
+	s.Now = func() time.Time { return now }
+	reserve := func(store DeliveryAuthorityStore, expected string) {
+		t.Helper()
+		state, err := store.ReserveReviewPublicationAttempt(context.Background(), p.ID, "org", seed.AttemptID, intent)
+		if err != nil || state != expected {
+			t.Fatal(state, expected, err)
+		}
+	}
+	reserve(s, "READY")
+	restarted := DeliveryAuthorityStore{Root: s.Root, Now: s.Now}
+	reserve(restarted, "COOLDOWN")
+	now = now.Add(time.Minute)
+	reserve(restarted, "READY")
+	now = now.Add(time.Minute)
+	reserve(DeliveryAuthorityStore{Root: s.Root, Now: s.Now}, "EXHAUSTED")
+	changed := p
+	changed.ID = "review-budget-replacement"
+	if err := s.Install(changed); err != nil {
+		t.Fatal(err)
+	}
+	changedIntent, err := s.PrepareReviewPublication(changed.ID, "org", seed.AttemptID, f)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if state, err := s.ReserveReviewPublicationAttempt(context.Background(), changed.ID, "org", seed.AttemptID, changedIntent); err == nil || state != "HELD" {
+		t.Fatal("replacement reset budget", state, err)
+	}
+	dir, err := (DeliveryEffectStore{Root: s.Root}).dir(intent.key())
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(filepath.Join(dir, "review-sweep-attempt-01.json"), []byte("{"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if state, err := s.ReserveReviewPublicationAttempt(context.Background(), p.ID, "org", seed.AttemptID, intent); err == nil || state != "HELD" {
+		t.Fatal("partial record reset budget", state, err)
+	}
+}
diff --git a/internal/delivery/review_publication_inspect.go b/internal/delivery/review_publication_inspect.go
new file mode 100644
index 00000000..31da6969
--- /dev/null
+++ b/internal/delivery/review_publication_inspect.go
@@ -0,0 +1,118 @@
+package delivery
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+type ReviewPublicationInspection struct {
+	EffectID string                    `json:"effect_id"`
+	State    string                    `json:"state"`
+	Reason   string                    `json:"reason,omitempty"`
+	Receipt  *ReviewPublicationReceipt `json:"receipt,omitempty"`
+}
+
+// InspectReviewPublication creates no directories/locks and makes no provider
+// calls. A retained acknowledgement is historical evidence, never a fresh
+// source-current assertion. Missing intent does not authorize a write by itself.
+func (s DeliveryEffectStore) InspectReviewPublication(intent ReviewPublicationIntent) (ReviewPublicationInspection, error) {
+	out := ReviewPublicationInspection{State: "UNKNOWN"}
+	if err := intent.validate(); err != nil {
+		return out, err
+	}
+	out.EffectID = intent.key()
+	dir, err := s.dir(out.EffectID)
+	if err != nil {
+		return out, err
+	}
+	type snapshot struct {
+		Present [3]bool
+		Data    [3]string
+	}
+	read := func() (snapshot, error) {
+		var snap snapshot
+		if seatprofile.ValidatePrivateDirectory(s.Root) != nil {
+			return snap, errors.New("unsafe root")
+		}
+		for _, path := range []string{filepath.Join(s.Root, "delivery-effects"), dir} {
+			if _, err := os.Lstat(path); errors.Is(err, os.ErrNotExist) {
+				return snap, nil
+			} else if err != nil {
+				return snap, err
+			}
+			if seatprofile.ValidatePrivateDirectory(path) != nil {
+				return snap, errors.New("unsafe directory")
+			}
+		}
+		for i, name := range []string{"review-intent.json", "review-observed.json", "review-auth-held.json"} {
+			path := filepath.Join(dir, name)
+			_, err := os.Lstat(path)
+			if errors.Is(err, os.ErrNotExist) {
+				continue
+			}
+			if err != nil {
+				return snap, err
+			}
+			snap.Present[i] = true
+			// Any auth hold entry refuses future provider access, even when its
+			// body is damaged. Do not dereference or repair it during inspection.
+			if i == 2 {
+				continue
+			}
+			raw, err := seatprofile.ReadPrivateDocument(path)
+			if err != nil {
+				return snap, err
+			}
+			snap.Data[i] = string(raw)
+		}
+		return snap, nil
+	}
+	before, err := read()
+	if err != nil {
+		out.Reason = "review.publication_evidence_unavailable"
+		return out, nil
+	}
+	after, err := read()
+	if err != nil || before != after {
+		out.Reason = "review.publication_evidence_changed"
+		return out, nil
+	}
+	if before.Present[2] {
+		out.State = "HELD"
+		out.Reason = "review.publisher_requires_explicit_retry"
+		return out, nil
+	}
+	if !before.Present[0] {
+		if before.Present[1] {
+			out.Reason = "review.publication_intent_missing"
+		} else {
+			out.State = "NOT_RECORDED"
+		}
+		return out, nil
+	}
+	var retained ReviewPublicationIntent
+	if authorityjson.Decode([]byte(before.Data[0]), &retained) != nil || retained != intent {
+		out.Reason = "review.publication_identity_conflict"
+		return out, nil
+	}
+	if !before.Present[1] {
+		out.State = "INTENT_RECORDED"
+		return out, nil
+	}
+	var receipt ReviewPublicationReceipt
+	if authorityjson.Decode([]byte(before.Data[1]), &receipt) != nil || !validReviewPublicationReceipt(intent, receipt) {
+		out.Reason = "review.publication_receipt_conflict"
+		return out, nil
+	}
+	out.State, out.Receipt = "OBSERVED_HISTORICAL", &receipt
+	return out, nil
+}
+
+func validReviewPublicationReceipt(intent ReviewPublicationIntent, receipt ReviewPublicationReceipt) bool {
+	return receipt.Schema == "zeo.review-publication/v1" && receipt.EffectID == intent.key() && receipt.CommentID > 0 && receipt.ArtifactDigest == intent.ArtifactDigest && receipt.BodyDigest == "sha256:"+localci.BytesDigest([]byte(intent.body())) && receipt.PublisherAppID == intent.PublisherAppID && receipt.PublisherUserID == intent.PublisherUserID && !receipt.ObservedAt.IsZero()
+}
diff --git a/internal/delivery/review_publication_inspect_test.go b/internal/delivery/review_publication_inspect_test.go
new file mode 100644
index 00000000..d57018f3
--- /dev/null
+++ b/internal/delivery/review_publication_inspect_test.go
@@ -0,0 +1,61 @@
+package delivery
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"testing"
+)
+
+func TestReviewPublicationInspectionIsReadOnlyAndHistorical(t *testing.T) {
+	for _, mode := range []string{"absent", "intent", "observed", "auth", "corrupt-ack"} {
+		t.Run(mode, func(t *testing.T) {
+			s, intent := reviewPublicationFixture(t)
+			out, err := s.InspectReviewPublication(intent)
+			if err != nil || out.State != "NOT_RECORDED" {
+				t.Fatal(out, err)
+			}
+			if _, err := os.Lstat(filepath.Join(s.Root, "delivery-effects")); !errors.Is(err, os.ErrNotExist) {
+				t.Fatal("inspection created evidence storage", err)
+			}
+			p := &reviewProviderFixture{current: true}
+			want := "NOT_RECORDED"
+			if mode != "absent" {
+				p.lostResponse = mode == "intent"
+				p.auth = mode == "auth"
+				_, publishErr := s.PublishOrReconcileReview(context.Background(), intent, p)
+				if (publishErr != nil) != (mode == "intent" || mode == "auth") {
+					t.Fatal("fixture setup", publishErr)
+				}
+				switch mode {
+				case "intent":
+					want = "INTENT_RECORDED"
+				case "auth":
+					want = "HELD"
+				case "corrupt-ack":
+					want = "UNKNOWN"
+					dir, err := s.dir(intent.key())
+					if err != nil {
+						t.Fatal(err)
+					}
+					if err := os.WriteFile(filepath.Join(dir, "review-observed.json"), []byte("{}"), 0600); err != nil {
+						t.Fatal(err)
+					}
+				default:
+					want = "OBSERVED_HISTORICAL"
+				}
+			}
+			calls := p.calls
+			for i := 0; i < 2; i++ {
+				out, err = s.InspectReviewPublication(intent)
+				if err != nil || out.State != want || out.EffectID != intent.key() || p.calls != calls {
+					t.Fatal(out, err, p.calls, calls)
+				}
+				if mode == "observed" && (out.Receipt == nil || out.Receipt.CommentID != 41) {
+					t.Fatal("historical receipt lost", out)
+				}
+			}
+		})
+	}
+}
diff --git a/internal/delivery/review_publication_policy.go b/internal/delivery/review_publication_policy.go
index 0f3082bb..ca2524f1 100644
--- a/internal/delivery/review_publication_policy.go
+++ b/internal/delivery/review_publication_policy.go
@@ -13,16 +13,20 @@ import (
 // comments only. Omission adds no permission to existing delivery policies.
 // Repository and App identity come from the enclosing installed policy.
 type ReviewPublicationScope struct {
-	OrganizationID     string   `json:"organization_id"`
-	ReviewPolicyDigest string   `json:"review_policy_digest"`
-	ReviewerRoles      []string `json:"reviewer_roles"`
-	PublisherUserID    int64    `json:"publisher_user_id"`
+	Sweep              *ReviewPublicationSweepPolicy `json:"sweep,omitempty"`
+	OrganizationID     string                        `json:"organization_id"`
+	ReviewPolicyDigest string                        `json:"review_policy_digest"`
+	ReviewerRoles      []string                      `json:"reviewer_roles"`
+	PublisherUserID    int64                         `json:"publisher_user_id"`
 }
 
 var reviewScopeID = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$`)
 var reviewScopeMasterRole = regexp.MustCompile(`^master:[a-z][a-z0-9_-]{0,63}$`)
 
 func (s ReviewPublicationScope) validate() error {
+	if s.Sweep != nil && s.Sweep.validate() != nil {
+		return errors.New("review.publisher_policy_invalid")
+	}
 	if !reviewScopeID.MatchString(s.OrganizationID) || !validDigest(s.ReviewPolicyDigest) || s.PublisherUserID < 1 || len(s.ReviewerRoles) < 1 || len(s.ReviewerRoles) > 32 {
 		return errors.New("review.publisher_policy_invalid")
 	}
@@ -36,6 +40,70 @@ func (s ReviewPublicationScope) validate() error {
 	return nil
 }
 
+func (p DeliveryPolicy) reviewPublisherFor(organizationID string, input reviewartifact.Input) (int64, bool) {
+	scope := p.ReviewPublication
+	if input.Validate() != nil || scope == nil || scope.validate() != nil || scope.OrganizationID != organizationID || p.Repository != input.Repository || scope.ReviewPolicyDigest != input.ReviewPolicyDigest {
+		return 0, false
+	}
+	allowed := false
+	for _, role := range scope.ReviewerRoles {
+		if role == input.ReviewerRole {
+			allowed = true
+		}
+	}
+	appID, err := strconv.ParseInt(p.Identity.AppID, 10, 64)
+	return appID, allowed && err == nil && appID > 0 && appID == p.Identity.ExpectedIntegrationID
+}
+
+// ReviewPublicationPolicies reads a complete bounded inventory. Invalid policy
+// evidence cannot disappear from selection and make another publisher eligible.
+func (s DeliveryAuthorityStore) ReviewPublicationPolicies() ([]DeliveryPolicy, error) {
+	ids, err := s.PolicyIDs()
+	if err != nil || len(ids) > 256 {
+		return nil, errors.New("review.publisher_inventory_unavailable")
+	}
+	policies := []DeliveryPolicy{}
+	for _, id := range ids {
+		p, err := s.Policy(id)
+		if err != nil {
+			if err.Error() == "delivery.policy_revoked" || err.Error() == "delivery.policy_expired" {
+				continue
+			}
+			return nil, errors.New("review.publisher_inventory_unavailable")
+		}
+		if p.ReviewPublication != nil {
+			policies = append(policies, p)
+		}
+	}
+	return policies, nil
+}
+
+// SelectReviewPublisher chooses exactly one scoped policy, never first-match.
+// Use a fresh ReviewPublicationPolicies inventory; selection is not a lease and
+// publication execution still revalidates installed authority at every boundary.
+func SelectReviewPublisher(policies []DeliveryPolicy, organizationID string, input reviewartifact.Input) (DeliveryPolicy, error) {
+	var selected DeliveryPolicy
+	if len(policies) > 256 || input.Validate() != nil || !reviewScopeID.MatchString(organizationID) {
+		return selected, errors.New("review.publisher_inventory_unavailable")
+	}
+	for _, p := range policies {
+		if p.Validate() != nil {
+			return DeliveryPolicy{}, errors.New("review.publisher_inventory_unavailable")
+		}
+		if _, allowed := p.reviewPublisherFor(organizationID, input); !allowed {
+			continue
+		}
+		if selected.ID != "" {
+			return DeliveryPolicy{}, errors.New("review.publisher_ambiguous")
+		}
+		selected = p
+	}
+	if selected.ID == "" {
+		return selected, ErrReviewPublisherScope
+	}
+	return selected, nil
+}
+
 // PrepareReviewPublication reads installed, unexpired, unrevoked authority and
 // renders exact informational data. Callers must supply canonical material from
 // lifecycle readback, not an actor-provided artifact. Preparation performs no
@@ -47,22 +115,9 @@ func (s DeliveryAuthorityStore) PrepareReviewPublication(policyID, organizationI
 	if err != nil {
 		return zero, err
 	}
-	scope := p.ReviewPublication
-	if scope == nil || scope.OrganizationID != organizationID || p.Repository != findings.Input.Repository || scope.ReviewPolicyDigest != findings.Input.ReviewPolicyDigest {
-		return zero, ErrReviewPublisherScope
-	}
-	allowed := false
-	for _, role := range scope.ReviewerRoles {
-		if role == findings.Input.ReviewerRole {
-			allowed = true
-		}
-	}
+	appID, allowed := p.reviewPublisherFor(organizationID, findings.Input)
 	if !allowed {
 		return zero, ErrReviewPublisherScope
 	}
-	appID, err := strconv.ParseInt(p.Identity.AppID, 10, 64)
-	if err != nil || appID < 1 || appID != p.Identity.ExpectedIntegrationID {
-		return zero, ErrReviewPublisherScope
-	}
-	return RenderReviewPublication(attemptID, findings, "sha256:"+localci.Digest(p), appID, scope.PublisherUserID)
+	return RenderReviewPublication(attemptID, findings, "sha256:"+localci.Digest(p), appID, p.ReviewPublication.PublisherUserID)
 }
diff --git a/internal/delivery/review_publication_policy_test.go b/internal/delivery/review_publication_policy_test.go
index 74d68acb..36e82f34 100644
--- a/internal/delivery/review_publication_policy_test.go
+++ b/internal/delivery/review_publication_policy_test.go
@@ -23,6 +23,10 @@ func TestReviewPublicationRequiresExplicitInstalledScope(t *testing.T) {
 			}
 			if mode == "app" {
 				p.Identity.AppID = "not-a-number"
+				if err := s.Install(p); err == nil {
+					t.Fatal("invalid publisher App installed")
+				}
+				return
 			}
 			if err := s.Install(p); err != nil {
 				t.Fatal(err)
diff --git a/internal/delivery/review_publisher_selection_test.go b/internal/delivery/review_publisher_selection_test.go
new file mode 100644
index 00000000..7f89732e
--- /dev/null
+++ b/internal/delivery/review_publisher_selection_test.go
@@ -0,0 +1,50 @@
+package delivery
+
+import (
+	"testing"
+)
+
+func TestReviewPublisherSelectionRefusesAmbiguityAndIncompleteInventory(t *testing.T) {
+	s, p, _ := standingFixture(t)
+	_, seed := reviewPublicationFixture(t)
+	seed.Input.Repository = p.Repository
+	p.ID = "review-scope-one"
+	p.Identity.AppID, p.Identity.ExpectedIntegrationID = "4796237", 4796237
+	p.ReviewPublication = &ReviewPublicationScope{OrganizationID: "org", ReviewPolicyDigest: seed.Input.ReviewPolicyDigest, ReviewerRoles: []string{seed.Input.ReviewerRole}, PublisherUserID: 123}
+	if err := s.Install(p); err != nil {
+		t.Fatal(err)
+	}
+	policies, err := s.ReviewPublicationPolicies()
+	if err != nil || len(policies) != 1 {
+		t.Fatal(policies, err)
+	}
+	selected, err := SelectReviewPublisher(policies, "org", seed.Input)
+	if err != nil || selected.ID != p.ID {
+		t.Fatal(selected, err)
+	}
+	other := p
+	other.ID = "review-scope-two"
+	for _, entries := range [][]DeliveryPolicy{{p, other}, {other, p}} {
+		if _, err := SelectReviewPublisher(entries, "org", seed.Input); err == nil || err.Error() != "review.publisher_ambiguous" {
+			t.Fatal("order picked publisher", err)
+		}
+	}
+	bad := other
+	bad.Identity.AppID = "invalid"
+	if _, err := SelectReviewPublisher([]DeliveryPolicy{p, bad}, "org", seed.Input); err == nil {
+		t.Fatal("malformed candidate silently dropped")
+	}
+	if _, err := SelectReviewPublisher([]DeliveryPolicy{p}, "other-org", seed.Input); err == nil {
+		t.Fatal("organization scope ignored")
+	}
+	if _, err := SelectReviewPublisher(make([]DeliveryPolicy, 257), "org", seed.Input); err == nil {
+		t.Fatal("unbounded policy inventory")
+	}
+	if err := s.Revoke(p.ID); err != nil {
+		t.Fatal(err)
+	}
+	policies, err = s.ReviewPublicationPolicies()
+	if err != nil || len(policies) != 0 {
+		t.Fatal("revoked policy eligible", policies, err)
+	}
+}
diff --git a/internal/lifecycle/review_delivery_test.go b/internal/lifecycle/review_delivery_test.go
index 4f09ee86..60819b03 100644
--- a/internal/lifecycle/review_delivery_test.go
+++ b/internal/lifecycle/review_delivery_test.go
@@ -94,6 +94,14 @@ func TestReviewDeliveryReconcilesRecordedEvidenceButCannotWriteAfterRevocation(t
 	if err != nil || material.JobID != j.ID || material.OrganizationID != j.OrganizationID || material.WorkRecordID != first.WorkRecordID || material.AttemptID != work.Attempt.AttemptID || material.ResultSHA256 != digest || !reflect.DeepEqual(material.Findings, findings) {
 		t.Fatal("publication material lost canonical lineage", material, err)
 	}
+	if current, err := s.ReviewPublicationSourceCurrent(j.ID, findings.Input); err != nil || !current {
+		t.Fatal("selected canonical review not current", current, err)
+	}
+	changedInput := findings.Input
+	changedInput.ComparisonBaseSHA = findings.Input.HeadSHA
+	if current, err := s.ReviewPublicationSourceCurrent(j.ID, changedInput); err != nil || current {
+		t.Fatal("changed comparison admitted as current", current, err)
+	}
 	if err := s.RevokeEvidenceActor(g.ID); err != nil {
 		t.Fatal(err)
 	}
@@ -104,6 +112,40 @@ func TestReviewDeliveryReconcilesRecordedEvidenceButCannotWriteAfterRevocation(t
 	if historical, err := s.ReadReviewPublicationMaterial(j.ID); err != nil || !reflect.DeepEqual(historical, material) {
 		t.Fatal("historical material required actor renewal", err)
 	}
+	if current, err := s.ReviewPublicationSourceCurrent(j.ID, findings.Input); err != nil || !current {
+		t.Fatal("retained source required worker reactivation", current, err)
+	}
+	endpoint, err := s.Endpoint(g.EndpointID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	project := organization.Project{SchemaVersion: organization.SchemaVersion, OrganizationID: endpoint.OrganizationID, ProjectID: endpoint.ProjectID, Seats: endpoint.DeclaredSeats}
+	// Supersede through the real organization claim writer, not a synthesized
+	// latest-record fixture. A new claim is work data, not a new model call.
+	newer, err := journal.BeginReviewAttempt(project, organization.ReviewAttemptRequest{SessionID: work.Session.SessionID, Input: request.Input, SourceRequest: &request, Generation: work.Attempt.ReviewGeneration + 1, Supersedes: work.Attempt.AttemptID}, endpoint.CapsuleID, endpoint.ExternalSubjectID)
+	if err != nil || newer.State != "CLAIMED" {
+		t.Fatal("failed to prepare real superseding claim", newer, err)
+	}
+	if current, err := s.ReviewPublicationSourceCurrent(j.ID, findings.Input); err != nil || current {
+		t.Fatal("superseded attempt remained source-current", current, err)
+	}
+	if historical, err := s.ReadReviewPublicationMaterial(j.ID); err != nil || !reflect.DeepEqual(historical, material) {
+		t.Fatal("superseding work destroyed historical material", err)
+	}
+	newerPath := filepath.Join(journal.Root, "work", "attempts", newer.Attempt.AttemptID+".json")
+	newerBytes, err := os.ReadFile(newerPath)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(newerPath, []byte("{incomplete"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if current, err := s.ReviewPublicationSourceCurrent(j.ID, findings.Input); err == nil || current {
+		t.Fatal("unreadable later attempt fell back to old source", current, err)
+	}
+	if err := os.WriteFile(newerPath, newerBytes, 0600); err != nil {
+		t.Fatal(err)
+	}
 	path := filepath.Join(journal.Root, "work", "review-findings", first.WorkRecordID+".json")
 	if err := os.Remove(path); err != nil {
 		t.Fatal(err)
diff --git a/internal/lifecycle/review_publication_source.go b/internal/lifecycle/review_publication_source.go
new file mode 100644
index 00000000..820d50d9
--- /dev/null
+++ b/internal/lifecycle/review_publication_source.go
@@ -0,0 +1,61 @@
+package lifecycle
+
+import (
+	"reflect"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// ReviewPublicationSourceCurrent checks the current canonical review selection,
+// including both explicitly admitted revisions. It does not check GitHub head or
+// confer publisher authority. A completed worker need not regain an execution
+// lease merely to publish its retained findings under separate installed scope.
+func (s *Store) ReviewPublicationSourceCurrent(jobID string, input reviewartifact.Input) (bool, error) {
+	material, err := s.ReadReviewPublicationMaterial(jobID)
+	if err != nil {
+		return false, err
+	}
+	if material.Findings.Input != input {
+		return false, nil
+	}
+	state, err := s.readEvidenceState()
+	if err != nil {
+		return false, err
+	}
+	j, ok := state.Jobs[jobID]
+	if !ok || j.Ownership == nil {
+		return false, ErrEvidenceAuthority
+	}
+	g, err := s.readEvidenceGrant(j.Ownership.GrantID)
+	if err != nil || g.Assignment == nil {
+		return false, ErrEvidenceAuthority
+	}
+	root, err := canonicalReviewBindingRoot(g.Assignment.BindingRoot)
+	if err != nil || root != g.Assignment.BindingRoot {
+		return false, ErrEvidenceAuthority
+	}
+	journal := organization.Store{Root: root}
+	work, err := journal.AnalysisWorkStatusFor(g.AssignmentID)
+	if err != nil {
+		return false, ErrEvidenceAuthority
+	}
+	if work.Packet.Organization != material.OrganizationID || work.Packet.PacketID != g.AssignmentID {
+		return false, ErrEvidenceAuthority
+	}
+	if work.Session.SessionID != g.Assignment.SessionID || work.Attempt.AttemptID != material.AttemptID || !organization.ReviewEligible(work.Attempt, input) {
+		return false, nil
+	}
+	if verifyReviewAssignmentSource(journal, work, g.Assignment) != nil {
+		return false, ErrEvidenceAuthority
+	}
+	again, err := journal.AnalysisWorkStatusFor(g.AssignmentID)
+	if err != nil || !reflect.DeepEqual(again, work) {
+		return false, ErrEvidenceAuthority
+	}
+	current, err := s.ReadReviewPublicationMaterial(jobID)
+	if err != nil || !reflect.DeepEqual(current, material) {
+		return false, ErrEvidenceAuthority
+	}
+	return true, nil
+}
diff --git a/internal/service/coordinator.go b/internal/service/coordinator.go
index c689d762..66622e12 100644
--- a/internal/service/coordinator.go
+++ b/internal/service/coordinator.go
@@ -225,6 +225,7 @@ func (c *Coordinator) Run(ctx context.Context) (runErr error) {
 	}
 	c.tasks.start(ctx, "supervisor-loop", 0, c.runLifecycleSupervisor)
 	c.tasks.start(ctx, "delivery-loop", 0, c.runDeliveryQueue)
+	c.tasks.start(ctx, "review-publication-loop", 0, c.runReviewPublication)
 	c.tasks.start(ctx, "local-ci-loop", 0, c.runLocalCI)
 	c.tasks.start(ctx, "fleet-ci-loop", 0, c.runFleetCI)
 	c.tasks.start(ctx, "native-ci-loop", 0, c.runNativeCI)
diff --git a/internal/service/review_publication.go b/internal/service/review_publication.go
index 49078bed..b6896a5f 100644
--- a/internal/service/review_publication.go
+++ b/internal/service/review_publication.go
@@ -8,6 +8,74 @@ import (
 	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
 )
 
+// publishRecordedReviewWithPolicy constructs the production lazy provider for
+// one selected job. Scheduling/budgets remain the caller's responsibility.
+func (c *Coordinator) publishRecordedReviewWithPolicy(ctx context.Context, jobID, policyID string, reserved delivery.ReviewPublicationIntent) (delivery.ReviewPublicationResult, error) {
+	held := delivery.ReviewPublicationResult{State: "HELD"}
+	if c.lifecycle == nil || c.lifecycle.Store == nil || c.stopping.Load() {
+		return held, delivery.ErrReviewPublisherScope
+	}
+	material, err := c.lifecycle.Store.ReadReviewPublicationMaterial(jobID)
+	if err != nil {
+		return held, err
+	}
+	authority := delivery.DeliveryAuthorityStore{Root: c.RuntimeRoot}
+	checkReserved := func(ctx context.Context) error {
+		if err := ctx.Err(); err != nil {
+			return err
+		}
+		intent, err := authority.PrepareReviewPublication(policyID, material.OrganizationID, material.AttemptID, material.Findings)
+		if err != nil || intent != reserved {
+			return delivery.ErrReviewPublisherScope
+		}
+		policies, err := authority.ReviewPublicationPolicies()
+		if err != nil {
+			return delivery.ErrReviewPublisherScope
+		}
+		selected, err := delivery.SelectReviewPublisher(policies, material.OrganizationID, material.Findings.Input)
+		if err != nil || selected.ID != policyID {
+			return delivery.ErrReviewPublisherScope
+		}
+		return nil
+	}
+	if err := checkReserved(ctx); err != nil {
+		return held, err
+	}
+	var provider delivery.GitHubReviewComments
+	provider, err = authority.NewPolicyGitHubReviewComments(policyID, material.OrganizationID, material.AttemptID, material.Findings, func(ctx context.Context, input reviewartifact.Input) (bool, error) {
+		if input != material.Findings.Input {
+			return false, delivery.ErrReviewPublisherScope
+		}
+		current, err := c.lifecycle.Store.ReviewPublicationSourceCurrent(jobID, input)
+		if err != nil || !current {
+			return false, err
+		}
+		policy, err := authority.Policy(policyID)
+		if err != nil {
+			return false, delivery.ErrReviewPublisherScope
+		}
+		source, err := provider.ObservePullRequestSource(ctx)
+		if err != nil {
+			return false, err
+		}
+		if !reviewPublicationSourceMatches(source, input, policy.BaseBranch) {
+			return false, nil
+		}
+		return c.lifecycle.Store.ReviewPublicationSourceCurrent(jobID, input)
+	})
+	if err != nil {
+		return held, err
+	}
+	defer provider.Close()
+	return c.publishRecordedReview(ctx, jobID, policyID, reviewMaterialProvider{provider: provider, check: checkReserved})
+}
+
+func reviewPublicationSourceMatches(source delivery.ReviewPullRequestSource, input reviewartifact.Input, targetBranch string) bool {
+	// The canonical journal separately verifies the admitted comparison revision.
+	// A moving target tip is evidence, not a replacement for that revision.
+	return source.Repository == input.Repository && source.PullRequest == input.PullRequest && source.HeadSHA == input.HeadSHA && source.TargetBranch == targetBranch && source.State == "open" && !source.Merged
+}
+
 // publishRecordedReview is a coordinator-owned bridge, never an actor command.
 // It reads the selected result from the lifecycle/organization journals and
 // cannot generate findings or create a missing destination. The provider must
diff --git a/internal/service/review_publication_sweep.go b/internal/service/review_publication_sweep.go
new file mode 100644
index 00000000..de4c463e
--- /dev/null
+++ b/internal/service/review_publication_sweep.go
@@ -0,0 +1,123 @@
+package service
+
+import (
+	"context"
+	"errors"
+	"sort"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
+	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+)
+
+// One coordinator-owned loop; no actor command starts publication. Installation
+// of an explicit sweep policy is required even when a publisher already exists.
+func (c *Coordinator) runReviewPublication(ctx context.Context) {
+	ticker := time.NewTicker(time.Minute)
+	defer ticker.Stop()
+	cursor := ""
+	for {
+		if ctx.Err() != nil || c.stopping.Load() {
+			return
+		}
+		pass, cancel := context.WithTimeout(ctx, 5*time.Minute)
+		next, err := c.sweepReviewPublications(pass, cursor)
+		cancel()
+		cursor = next
+		if err != nil && ctx.Err() == nil && c.Logger != nil {
+			c.Logger.Warn("review publication sweep held", "reason", err)
+		}
+		select {
+		case <-ctx.Done():
+			return
+		case <-ticker.C:
+		}
+	}
+}
+
+// Selection is complete before limiting a pass. A cursor rotates past skipped
+// and held jobs too, so one unavailable journal cannot starve later work. It is
+// only a scheduling hint; durable effect budgets provide restart safety.
+func reviewPublicationSweepJobs(jobs map[string]lifecycle.EvidenceJob, after string) ([]string, error) {
+	if len(jobs) > 4096 {
+		return nil, errors.New("review.publication_job_inventory_limit")
+	}
+	ids := []string{}
+	for id, job := range jobs {
+		if job.Capability == lifecycle.ReviewFindingsCapability && job.ResultSHA256 != "" {
+			ids = append(ids, id)
+		}
+	}
+	sort.Strings(ids)
+	start := sort.Search(len(ids), func(i int) bool { return ids[i] > after })
+	rotated := append(append([]string{}, ids[start:]...), ids[:start]...)
+	if len(rotated) > 32 {
+		rotated = rotated[:32]
+	}
+	return rotated, nil
+}
+
+func (c *Coordinator) sweepReviewPublications(ctx context.Context, cursor string) (string, error) {
+	if c.lifecycle == nil || c.lifecycle.Store == nil || c.stopping.Load() {
+		return cursor, nil
+	}
+	authority := delivery.DeliveryAuthorityStore{Root: c.RuntimeRoot}
+	policies, err := authority.ReviewPublicationPolicies()
+	if err != nil {
+		return cursor, errors.New("review.publisher_inventory_unavailable")
+	}
+	if len(policies) == 0 {
+		return cursor, nil
+	}
+	jobs, err := c.lifecycle.Store.EvidenceJobs()
+	if err != nil {
+		return cursor, errors.New("review.publication_jobs_unavailable")
+	}
+	ids, err := reviewPublicationSweepJobs(jobs, cursor)
+	if err != nil {
+		return cursor, err
+	}
+	attempts := 0
+	for _, id := range ids {
+		if ctx.Err() != nil || c.stopping.Load() || attempts >= 4 {
+			break
+		}
+		cursor = id
+		material, err := c.lifecycle.Store.ReadReviewPublicationMaterial(id)
+		if err != nil {
+			continue
+		}
+		policy, err := delivery.SelectReviewPublisher(policies, material.OrganizationID, material.Findings.Input)
+		if err != nil || policy.ReviewPublication.Sweep == nil {
+			continue
+		}
+		intent, err := authority.PrepareReviewPublication(policy.ID, material.OrganizationID, material.AttemptID, material.Findings)
+		if err != nil {
+			continue
+		}
+		inspection, err := (delivery.DeliveryEffectStore{Root: c.RuntimeRoot}).InspectReviewPublication(intent)
+		if err != nil || inspection.State != "NOT_RECORDED" {
+			// Intent without readback requires explicit reconciliation. Historical
+			// receipts and uncertain/held evidence never trigger another attempt.
+			continue
+		}
+		current, err := c.lifecycle.Store.ReviewPublicationSourceCurrent(id, material.Findings.Input)
+		if err != nil || !current {
+			continue
+		}
+		attempt, cancel := context.WithTimeout(ctx, time.Duration(policy.ReviewPublication.Sweep.TimeoutSeconds)*time.Second)
+		state, reserveErr := authority.ReserveReviewPublicationAttempt(attempt, policy.ID, material.OrganizationID, material.AttemptID, intent)
+		if reserveErr != nil || state != "READY" {
+			cancel()
+			continue
+		}
+		attempts++
+		result, publishErr := c.publishRecordedReviewWithPolicy(attempt, id, policy.ID, intent)
+		cancel()
+		if c.Logger != nil {
+			// Provider bodies, credentials and raw errors are not log fields.
+			c.Logger.Info("review publication attempt", "job_id", id, "policy_id", policy.ID, "state", result.State, "failed", publishErr != nil)
+		}
+	}
+	return cursor, nil
+}
diff --git a/internal/service/review_publication_sweep_test.go b/internal/service/review_publication_sweep_test.go
new file mode 100644
index 00000000..cf594622
--- /dev/null
+++ b/internal/service/review_publication_sweep_test.go
@@ -0,0 +1,50 @@
+package service
+
+import (
+	"fmt"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+)
+
+func TestReviewPublicationSweepRotatesPastDeferredJobs(t *testing.T) {
+	jobs := map[string]lifecycle.EvidenceJob{
+		"unselected": {Capability: lifecycle.ReviewFindingsCapability},
+		"other":      {ResultSHA256: "retained"},
+	}
+	for i := 0; i < 70; i++ {
+		id := fmt.Sprintf("job-%03d", i)
+		jobs[id] = lifecycle.EvidenceJob{ID: id, Capability: lifecycle.ReviewFindingsCapability, ResultSHA256: "retained"}
+	}
+	cursor := ""
+	seen := map[string]bool{}
+	for pass := 0; pass < 3; pass++ {
+		ids, err := reviewPublicationSweepJobs(jobs, cursor)
+		if err != nil || len(ids) != 32 {
+			t.Fatalf("pass %d: %d jobs, %v", pass, len(ids), err)
+		}
+		for _, id := range ids {
+			seen[id] = true
+		}
+		cursor = ids[len(ids)-1]
+	}
+	if len(seen) != 70 || seen["other"] || seen["unselected"] {
+		t.Fatalf("rotation lost or admitted jobs: %d", len(seen))
+	}
+	// A removed cursor still advances by ordering, not an array index.
+	delete(jobs, "job-010")
+	ids, err := reviewPublicationSweepJobs(jobs, "job-010")
+	if err != nil || ids[0] != "job-011" {
+		t.Fatalf("removed cursor: %v %v", ids, err)
+	}
+}
+
+func TestReviewPublicationSweepRefusesOversizedInventory(t *testing.T) {
+	jobs := map[string]lifecycle.EvidenceJob{}
+	for i := 0; i < 4097; i++ {
+		jobs[fmt.Sprint(i)] = lifecycle.EvidenceJob{}
+	}
+	if ids, err := reviewPublicationSweepJobs(jobs, ""); err == nil || len(ids) != 0 {
+		t.Fatalf("partial inventory accepted: %d %v", len(ids), err)
+	}
+}
diff --git a/internal/service/review_publication_test.go b/internal/service/review_publication_test.go
index ad45d8da..5a355ede 100644
--- a/internal/service/review_publication_test.go
+++ b/internal/service/review_publication_test.go
@@ -3,12 +3,40 @@ package service
 import (
 	"context"
 	"errors"
+	"strings"
 	"testing"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
 	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
 )
 
+func TestReviewPublicationSourceUsesAdmittedComparisonAndCurrentHead(t *testing.T) {
+	input := reviewartifact.Input{Repository: "owner/repo", PullRequest: 132, HeadSHA: strings.Repeat("a", 40), ComparisonBaseSHA: strings.Repeat("b", 40)}
+	for _, mode := range []string{"current", "target-tip-moved", "head-moved", "retargeted", "closed", "merged", "foreign-repo", "foreign-pr"} {
+		source := delivery.ReviewPullRequestSource{Repository: input.Repository, PullRequest: input.PullRequest, HeadSHA: input.HeadSHA, TargetTipSHA: input.ComparisonBaseSHA, TargetBranch: "main", State: "open"}
+		switch mode {
+		case "target-tip-moved":
+			source.TargetTipSHA = strings.Repeat("c", 40)
+		case "head-moved":
+			source.HeadSHA = strings.Repeat("c", 40)
+		case "retargeted":
+			source.TargetBranch = "other"
+		case "closed":
+			source.State = "closed"
+		case "merged":
+			source.Merged = true
+		case "foreign-repo":
+			source.Repository = "other/repo"
+		case "foreign-pr":
+			source.PullRequest++
+		}
+		want := mode == "current" || mode == "target-tip-moved"
+		if got := reviewPublicationSourceMatches(source, input, "main"); got != want {
+			t.Fatal(mode, got, want)
+		}
+	}
+}
+
 type materialProviderProbe struct{ calls int }
 
 func (p *materialProviderProbe) Current(context.Context, reviewartifact.Input) (bool, error) {
```
