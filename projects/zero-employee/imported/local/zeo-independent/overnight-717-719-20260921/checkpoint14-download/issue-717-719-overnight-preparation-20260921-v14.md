# Issues 717 and 719 — preparation checkpoint 14

PREPARED / UNQUALIFIED. No completion, activation, deployment or SHIPPED claim.
Repository rodriveracom/zero-employee; local branch codex/ci-review-reliability-20260921.
Source head db289ac572271d63825673dea1f3d5e91223d5a5 (not pushed).
Exact patch baseline 0c76b87133fe3b838e84395a35ee67be1fab2f15 (checkpoint13).

717: V2 owner release retains generation-bound release-ready evidence before
removal and requires exact reserved custody. Read-only release-status distinguishes
retained/absent/other owner observations without reconstructing RECONCILED or
conferring startup authority. Final-outcome crash recovery and interruption
qualification remain incomplete. Scratch release fixtures now hold reservations.

719: Deterministic rendering binds the complete informational findings artifact;
canonical lifecycle material readback requires selected outbox and recorded org
journal evidence. Explicit optional installed review-publication scope binds org,
repository, review-policy digest, roles and publisher identity. The coordinator
bridge combines material readback with policy-fenced effect execution, rechecking
evidence before provider calls and policy/source before POST. It is UNSCHEDULED.

The earlier GitHubReviewComments adapter already existed; this checkpoint connects
new lazy bounded HTTP transport to it rather than creating parallel methods.
Credential callbacks are inert until first provider access; exact one-repository
pull_requests:write scope is checked, no refresh or application-level retry occurs,
and auth failures hold. Strict comment decoding never invents nullable App
attribution. Pagination now handles quoted/unquoted/multiple next relations and
refuses malformed, foreign or incomplete history. The exact-effect journal still
reconciles lost replies without a second POST. Source comparison-base authority
remains injected; moving GitHub base.sha is not assumed to be the reviewed base.

Production credential callback, canonical source observer, bounded coordinator
publication sweep, status projection and end-to-end qualification remain open.
No live review-publication policy was installed. Existing policies gain no scope
when the optional field is omitted. Prepared tests are not passing-test evidence.

Permitted static checks at this EXACT CLEAN HEAD: qualified installed checker
SHA25654800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1;
release-fragment(base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b),no-python,
test-host-safety all exit0. 68 host-safety advisories byte-identical to74f1841d.
gofmt-l cmd/contracts/internal empty; git diff--check clean. Candidate compilation,
behavioral/race/process/provider/model tests all UNRUN. Named qualification venue
delegation remains outstanding under ruling5754861521; old requests are stale.

No source push, credentials, installation, activation, worker/controller restart,
provider mutation or deployment. GitHub API/schema documentation was read to
prepare provider decoding. Full717/719 scope remains active, including C1/live
qualification, operational acts/act9, PR132 current-head App attestation, orchestration,
accounting and the accepted work-ledger program. No reduced completion definition.
Full717 comment read before this packet found nothing after owncheckpoint13
comment5758303354. No new elder instruction was inferred from silence.

## Incremental commits
4901b6f8744992086a62be259a81bc5cd4dc07da Retain generation-bound evidence before owner release
74f1841d110be08ecf6508050672c4a25eb9772e Hold scratch reservations in persisted release fixtures
ab48abfdb19c6809bb1f306fe5b375cd14d7c6d5 Expose read-only release evidence for explicit custody generations
fb5128c074e0e9527419011ead0d09153b889837 Render informational review publication from exact artifact
755f59db90983806f7ca8ec52f5375aef2b3131c Read publication material from selected retained review records
19783e2fb12d963d3994124447b0cc0cf5ca086b Require explicit installed scope for review publication preparation
c04bb69dc2040f09facbc5af618c6aec380997f0 Fence review publication effects with current installed scope
c491520df2cb12deda88d416a92d3de0d825ec64 Bridge retained review material to scoped publication effects
b2fc51f828a0ac45e0b334fee49180250b31e5fd Decode GitHub review comments without inventing App attribution
e89c4436b545f27fe7d38b788af75861bba2be7c Prepare bounded lazy GitHub review HTTP transport
ee4f6bc75534ecc5b79ca5678afeeede1b203956 Integrate lazy transport with existing review comment adapter
db289ac572271d63825673dea1f3d5e91223d5a5 Refuse ambiguous or incomplete review comment pagination

## Exact incremental source patch

```diff
diff --git a/cmd/zeo/ci_worker.go b/cmd/zeo/ci_worker.go
index aa095f39..8dc4125b 100644
--- a/cmd/zeo/ci_worker.go
+++ b/cmd/zeo/ci_worker.go
@@ -15,7 +15,7 @@ import (
 
 func workerCICommand(args []string) error {
 	if len(args) == 0 {
-		return errors.New("usage: zeo ci worker <install|inventory|launchd|serve|supervisor-status|hold|reconcile|transition> --runtime-root ROOT --plan ID")
+		return errors.New("usage: zeo ci worker <install|inventory|launchd|serve|supervisor-status|release-status|hold|reconcile|transition> --runtime-root ROOT --plan ID")
 	}
 	f := flag.NewFlagSet("ci worker", flag.ContinueOnError)
 	root := f.String("runtime-root", "", "private host runtime root")
@@ -25,6 +25,7 @@ func workerCICommand(args []string) error {
 		return nil
 	})
 	id := f.String("plan", "", "installed worker policy ID")
+	custodyID := f.String("custody-id", "", "release-status: exact retained custody generation")
 	next := f.String("next", "", "transition/reconcile: already-installed incoming worker policy ID")
 	file := f.String("file", "", "private worker policy for installation")
 	binaryPath := f.String("binary", "", "launchd: reviewed qualified executable path")
@@ -41,6 +42,9 @@ func workerCICommand(args []string) error {
 	if len(inventoryRoots) > 0 && args[0] != "inventory" {
 		return errors.New("ci.worker_options_invalid")
 	}
+	if *custodyID != "" && args[0] != "release-status" {
+		return errors.New("ci.worker_options_invalid")
+	}
 	if args[0] != "launchd" && (*binaryPath != "" || *binaryHash != "" || *homeDirectory != "") {
 		return errors.New("ci.worker_options_invalid")
 	}
@@ -54,6 +58,15 @@ func workerCICommand(args []string) error {
 	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
 	defer cancel()
 	switch args[0] {
+	case "release-status":
+		if *file != "" || *id == "" || *custodyID == "" {
+			return errors.New("ci.worker_options_invalid")
+		}
+		status, err := s.InspectWorkerOwnerRelease(ctx, *id, *custodyID)
+		if err != nil {
+			return err
+		}
+		return writeBufferedJSON(status)
 	case "supervisor-status", "hold":
 		if *file != "" || *id == "" {
 			return errors.New("ci.worker_options_invalid")
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index a34b1c08..2f379fa4 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -1086,3 +1086,121 @@ The primitive preserves service/transport/ownership and does not enable scheduli
 It is not wired into Serve/Fence; independent supervisor lifetime, explicit resume
 and integrated drain remain outstanding. Prepared restart/TLS/reservation fixtures
 are unrun; source formatting/whitespace checks only, no live provider action.
+
+Prepared #719 publication rendering now constructs a deterministic effect intent
+from the complete validated informational artifact. Exact head/base/role/result/
+coverage/digest precede an escaped JSON payload. Model Markdown/HTML remains data;
+invalid artifacts and comments beyond the effect body's bound refuse rather than
+silently dropping findings. This renderer performs no I/O and grants no publication
+authority. Its caller must still load canonical retained journal evidence and
+installed publisher policy. Production coordinator/publisher wiring and GitHub
+provider qualification remain open. Prepared data-fence/digest/determinism/invalid-
+PASS/oversize fixtures are UNRUN; only gofmt/diff-check was performed.
+
+Prepared publication material readback now requires an already RECORDED review
+for the exact selected lifecycle job/outbox, grant-bound attempt/source and
+organization journal record. It returns the full artifact plus job/organization/
+record/attempt/result lineage without private paths. It rechecks selected state,
+grant and delivery readback; pending, missing or changed evidence refuses.
+Historical material remains readable after actor revocation, conferring no new
+publication authority. Lifecycle result digest binds indented canonical bytes
+with trailing newline; the artifact's compact semantic digest is a distinct
+identity and must not be compared interchangeably. The existing delivery fixture
+now prepares pending refusal, exact lineage, historical readback and missing-record
+refusal assertions. UNRUN. The installed publisher policy, GitHub provider and
+coordinator publication wiring remain outstanding; this method is read-only.
+
+Prepared installed delivery policy now has optional review_publication scope:
+organization, exact review-policy digest, bounded unique reviewer roles and exact
+publisher user. Repository/App come from the enclosing policy. Omitted scope
+confers no review-comment permission and preserves prior policy serialization.
+PrepareReviewPublication rereads unexpired/unrevoked installed policy, refuses
+scope/App-identity mismatch, and renders an intent binding its complete digest.
+This preparation reads no credentials and sends no requests; the future executor
+must revalidate authority and source at its live boundary. Canonical lifecycle
+material must be supplied by the trusted bridge. No policy was installed live.
+Prepared fixtures cover opt-in omission, organization/repository/policy/role/App
+mismatch, revocation/expiry and duplicate/invalid roles. UNRUN; gofmt/diffcheck only.
+
+Prepared PublishReviewWithPolicy combines installed-scope preparation with the
+existing publication effect journal. It accepts canonical findings, not an arbitrary
+comment body or caller publisher IDs. Its provider wrapper revalidates the exact
+installed policy/intent before each provider operation; Create additionally reads
+current source again and rechecks policy immediately before POST. Persisted auth/
+scope holds are consulted before any wrapped provider call. Provider construction
+must remain inert, including credential acquisition. This narrows local races;
+it does not promise an atomic transaction with remote source/policy changes.
+Prepared fixtures cover final-source-time revocation, source movement, success,
+auth hold without provider retry, and lost reply reconciliation without repost.
+UNRUN. Actual GitHub provider, canonical lifecycle bridge/coordinator wiring,
+credential scope and independent qualification remain outstanding.
+
+Prepared coordinator-owned publishRecordedReview now connects canonical lifecycle
+material readback to installed-policy publication. It exposes no actor command,
+accepts job/policy identity rather than actor-rendered findings, refuses missing
+lifecycle/stopping coordinator, and rechecks the entire material before every
+underlying provider operation. Outer delivery checks still bind exact request,
+policy and source; provider methods must acquire credentials lazily after those
+checks and persisted holds. Prepared boundary fixtures verify all four methods
+refuse changed material and missing lifecycle reaches no provider. UNRUN. This
+bridge is not scheduled yet: production inert GitHub provider, bounded sweep,
+status projection, credential-scope validation and qualification remain open.
+
+Prepared GitHub review-comment decoder now projects duplicate-safe bounded JSON,
+requires positive comment IDs, a present bounded body and exact public API issue
+URL for the admitted repository/PR. Extra provider metadata is permitted; malformed
+or nonpositive explicit author/App IDs refuse. Null user or App attribution remains
+zero/unknown, never filled from configured publisher identity. Thus the existing
+exact effect matcher cannot accept unattributed evidence as publisher-authentic.
+Prepared exact/null/foreign-source/spoof-origin/negative/missing/duplicate fixtures
+are UNRUN. This is a decoder component, not completed HTTP provider integration.
+
+API evidence consulted: https://docs.github.com/en/rest/issues/comments and GitHub's
+https://github.com/github/rest-api-description/blob/main/descriptions/api.github.com/api.github.com.json
+components.schemas.issue-comment (performed_via_github_app references nullable-
+integration; user references nullable-simple-user). Official schema downloaded to
+the overnight evidence directory as github-openapi-review-provider.json. Endpoint
+permissions permit pull_requests write for PR issue comments; actual token scope,
+lazy acquisition, request limits/pagination/source readback still require coding
+and qualification. No credentials were read or live comment requests sent.
+
+Prepared review GitHub HTTP transport now constructs inertly, invokes its token
+callback at most once, verifies exact single-repository pull_requests:write scope,
+and refuses expiry/failed acquisition/auth responses without refreshing. Allowed
+routes are limited to the admitted PR read, its paginated comments, numeric comment
+reads and comment creation. Production client disables proxies/redirects; requests
+have 15-second bounds, response bodies 2MiB bounds and an episode has 64-request/
+16MiB bounds. Non-success/partial/transport outcomes are fixed diagnostics, without
+response bodies or credentials; no application-level retries occur. 401/403 and
+429 latch a hold within the object. Effect-journal durability remains the outer
+executor's responsibility. Prepared fake-transport fixtures cover inert creation,
+foreign route, broad scope, auth hold, lost response, redirect and oversize; UNRUN.
+
+This is not the finished provider. Production lazy token callback, list completeness,
+comment/source methods and sweep remain unwired. In particular ComparisonBaseSHA
+must retain its admitted comparison semantics; it must not silently be equated
+with a moving GitHub base tip. Resolve that source-freshness contract before
+implementing Current. No candidate execution, credentials or live requests ran.
+
+Source audit located the earlier GitHubReviewComments adapter (pre-existing commit
+95bcbf87 lineage) with Find/Create/Read and injected comparison-base observation.
+NewLazyGitHubReviewComments now integrates the bounded lazy transport with that
+adapter, rather than adding duplicate provider methods. Lazy mode permits at most
+20 fixed pages, retains duplicate/comment-identity checks, and refuses short pages
+advertising successors. It never follows provider-controlled pagination URLs.
+Both adapter paths now use duplicate-safe DecodeProjection. Lazy comment readback
+uses the strict exact-PR decoder; missing bodies/nonpositive explicit App IDs refuse.
+Prepared effect-journal integration fixtures cover success, post-retention lost
+reply, auth hold and one acquisition/one POST. UNRUN. Production token callback,
+canonical source observer and coordinator sweep remain unwired and unqualified.
+
+Prepared pagination hardening replaces literal rel="next" matching with bounded
+Link parsing. Quoted/unquoted relations, mixed-case relation names and multi-value
+relations expose advertised successors. Duplicate/unknown relations, malformed
+parameters, foreign origin/PR, unexpected queries, skipped next pages and advertised
+pages beyond the bound refuse. The adapter still requests only fixed local page
+URLs and refuses a short page advertising next; previous/first links on a final
+page are accepted. Full pages without next still require the next fixed-page read.
+Prepared parser and HTTP short-unquoted-next fixtures are UNRUN; gofmt/diffcheck
+only. Pagination checks cannot provide an atomic snapshot of concurrently edited
+GitHub comments; exact fresh readback and uniqueness checks remain necessary.
diff --git a/docs/worker-custody-recovery-717.md b/docs/worker-custody-recovery-717.md
index 8d2c5cd1..48e71ee0 100644
--- a/docs/worker-custody-recovery-717.md
+++ b/docs/worker-custody-recovery-717.md
@@ -574,3 +574,37 @@ is hold acknowledgement proof that the provider has paused. Such outcomes still
 require the one-way pause/readback and bounded drain path. Prepared fixtures
 add hold-during-authentication and retained-startup-hold/watcher-join coverage.
 They remain unrun; provider-request races require named-venue qualification.
+
+### Prepared owner release evidence before removal
+
+V2 ReleaseOwnership now requires retained reservation/custody and writes a
+strict immutable generation-bound owner-release-ready.json after closed-session
+checks, before removing the owner. It binds the exact owner and any reconciliation
+target. Record conflict, readback failure, cancellation or absent reservation
+refuses removal. The record describes authorization to release, not successful
+reconciliation; no inspector may treat its presence alone as completed release.
+Legacy v1 release remains unchanged because it lacks a unique generation.
+
+Prepared fixtures cover successful record retention, conflicting evidence,
+cancellation and unreserved refusal. Existing generation replacement fixture now
+holds a real scratch reservation for release. Tests remain unrun. This preserves
+pre-removal evidence across the existing removal-to-RECONCILED crash interval;
+read-only recovery of the final outcome and interruption qualification remain
+necessary before claiming the full reconciliation crash gap is closed.
+
+### Prepared read-only generation release status
+
+`zeo ci worker release-status --runtime-root ROOT --plan ID --custody-id HEX`
+reads one explicit generation's release-ready evidence and owner state. It never
+loads provider credentials, reserves storage, removes owners, starts work or
+reconstructs a success receipt. It re-reads the documents and installed policy
+and reports changing/malformed evidence as UNKNOWN. This is a bounded repeated
+read, not an atomic snapshot or proof of which process removed an owner.
+
+States distinguish NO_RELEASE_RECORD, RELEASE_READY_OWNER_RETAINED,
+RELEASE_READY_OWNER_ABSENT and RELEASE_READY_OTHER_OWNER_PRESENT. None means
+RECONCILED or confers startup/retry authority. A changed installed policy makes
+historical evidence unknown until separately reconciled, rather than silently
+rebinding it. Prepared fixtures cover those states plus malformed records/owners
+and repeated-read nonmutation. They are UNRUN. The final-outcome crash-recovery
+protocol and its independent interruption qualification remain incomplete.
diff --git a/internal/delivery/authority_store.go b/internal/delivery/authority_store.go
index 13564262..b191e16c 100644
--- a/internal/delivery/authority_store.go
+++ b/internal/delivery/authority_store.go
@@ -19,6 +19,7 @@ import (
 // by the runtime socket or a transaction caller. Same-UID file access is trusted;
 // this is durable delegated authority, not a sandbox or an identity assertion.
 type DeliveryPolicy struct {
+	ReviewPublication   *ReviewPublicationScope    `json:"review_publication,omitempty"`
 	RequireCurrentBase  bool                       `json:"require_current_base,omitempty"`
 	CIPolicyAdmission   *runtimecutover.PinnedFile `json:"ci_policy_admission,omitempty"`
 	ID                  string                     `json:"id"`
@@ -46,6 +47,11 @@ func authorityName(s string) bool {
 	return s != "" && s != "." && s != ".." && !strings.ContainsAny(s, "/\\\x00\n\r")
 }
 func (p DeliveryPolicy) Validate() error {
+	if p.ReviewPublication != nil {
+		if err := p.ReviewPublication.validate(); err != nil {
+			return err
+		}
+	}
 	if err := validateCIPolicyAdmissionPin(p.CIPolicyAdmission); err != nil {
 		return err
 	}
diff --git a/internal/delivery/review_github.go b/internal/delivery/review_github.go
index 0d5d942f..37b069b1 100644
--- a/internal/delivery/review_github.go
+++ b/internal/delivery/review_github.go
@@ -12,6 +12,7 @@ import (
 	"strings"
 	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
 )
 
@@ -23,12 +24,27 @@ import (
 type GitHubReviewComments struct {
 	Client         GitHubAppClient
 	ObserveCurrent func(context.Context, reviewartifact.Input) (bool, error)
+	transport      *reviewGitHubTransport
+}
+
+// NewLazyGitHubReviewComments acquires no credentials and performs no requests.
+// The runtime must provide canonical source observation and a policy-bound token
+// callback. The surrounding effect journal must be consulted before methods run.
+func NewLazyGitHubReviewComments(input reviewartifact.Input, acquire func(context.Context) (InstallationToken, error), observe func(context.Context, reviewartifact.Input) (bool, error)) (GitHubReviewComments, error) {
+	if observe == nil {
+		return GitHubReviewComments{}, ErrReviewPublisherScope
+	}
+	transport, err := newReviewGitHubTransport(input, acquire)
+	if err != nil {
+		return GitHubReviewComments{}, err
+	}
+	return GitHubReviewComments{Client: GitHubAppClient{BaseURL: "https://api.github.com", Repository: input.Repository}, ObserveCurrent: observe, transport: transport}, nil
 }
 
 type githubInformationalComment struct {
-	ID       int64  `json:"id"`
-	IssueURL string `json:"issue_url"`
-	Body     string `json:"body"`
+	ID       int64   `json:"id"`
+	IssueURL string  `json:"issue_url"`
+	Body     *string `json:"body"`
 	User     struct {
 		ID int64 `json:"id"`
 	} `json:"user"`
@@ -57,6 +73,9 @@ func (p GitHubReviewComments) scope(repository string) error {
 }
 
 func (p GitHubReviewComments) Current(ctx context.Context, input reviewartifact.Input) (bool, error) {
+	if p.transport != nil && input != p.transport.input {
+		return false, ErrReviewPublisherScope
+	}
 	if err := p.scope(input.Repository); err != nil {
 		return false, err
 	}
@@ -81,6 +100,16 @@ func (p GitHubReviewComments) Current(ctx context.Context, input reviewartifact.
 // runtime diagnostics. The transaction journal decides whether a write became
 // unknown; this adapter never retries it.
 func (p GitHubReviewComments) request(ctx context.Context, method, path string, body any, target any) (http.Header, error) {
+	if p.transport != nil {
+		raw, header, err := p.transport.request(ctx, method, path, body)
+		if err != nil {
+			return nil, err
+		}
+		if authorityjson.DecodeProjection(raw, target) != nil {
+			return nil, errors.New("review.publisher_response_invalid")
+		}
+		return header, nil
+	}
 	base, err := url.Parse(strings.TrimRight(p.Client.BaseURL, "/"))
 	if err != nil || base.Scheme != "https" || base.Host == "" || base.User != nil || base.RawQuery != "" || base.Fragment != "" || p.Client.AppID < 1 || strings.TrimSpace(p.Client.Token) == "" {
 		return nil, errors.New("review.publisher_client_invalid")
@@ -135,16 +164,22 @@ func (p GitHubReviewComments) request(ctx context.Context, method, path string,
 	if err != nil || len(raw) > bound {
 		return nil, errors.New("review.publisher_response_invalid")
 	}
-	decoder := json.NewDecoder(bytes.NewReader(raw))
-	if decoder.Decode(target) != nil || decoder.Decode(new(any)) != io.EOF {
+	if authorityjson.DecodeProjection(raw, target) != nil {
 		return nil, errors.New("review.publisher_response_invalid")
 	}
 	return response.Header, nil
 }
 
 func (p GitHubReviewComments) comment(repository string, raw githubInformationalComment) (ReviewComment, error) {
+	if p.transport != nil {
+		data, err := json.Marshal(raw)
+		if err != nil {
+			return ReviewComment{}, errors.New("review.publisher_comment_invalid")
+		}
+		return decodeGitHubReviewComment(data, repository, p.transport.input.PullRequest)
+	}
 	prefix := strings.TrimRight(p.Client.BaseURL, "/") + "/repos/" + repository + "/issues/"
-	if raw.ID < 1 || raw.User.ID < 1 || !strings.HasPrefix(raw.IssueURL, prefix) || len(raw.Body) > 65536 {
+	if raw.ID < 1 || raw.User.ID < 1 || raw.Body == nil || !strings.HasPrefix(raw.IssueURL, prefix) || len(*raw.Body) > 65536 || (raw.App != nil && raw.App.ID < 1) {
 		return ReviewComment{}, errors.New("review.publisher_comment_invalid")
 	}
 	number := strings.TrimPrefix(raw.IssueURL, prefix)
@@ -152,7 +187,7 @@ func (p GitHubReviewComments) comment(repository string, raw githubInformational
 	if err != nil || pull < 1 || strconv.Itoa(pull) != number {
 		return ReviewComment{}, errors.New("review.publisher_comment_invalid")
 	}
-	result := ReviewComment{ID: raw.ID, Repository: repository, PullRequest: pull, UserID: raw.User.ID, Body: raw.Body}
+	result := ReviewComment{ID: raw.ID, Repository: repository, PullRequest: pull, UserID: raw.User.ID, Body: *raw.Body}
 	// A user comment or another App is legitimate provider data, but cannot
 	// acknowledge our effect. Preserve its actual identity for the journal.
 	if raw.App != nil {
@@ -170,7 +205,11 @@ func (p GitHubReviewComments) Find(ctx context.Context, repository string, pull
 	}
 	var matches []ReviewComment
 	seen := map[int64]bool{}
-	for page := 1; page <= 100; page++ {
+	maxPages := 100
+	if p.transport != nil {
+		maxPages = 20
+	}
+	for page := 1; page <= maxPages; page++ {
 		var batch []githubInformationalComment
 		path := "/repos/" + repository + "/issues/" + strconv.Itoa(pull) + "/comments?per_page=100&page=" + strconv.Itoa(page)
 		header, err := p.request(ctx, http.MethodGet, path, nil, &batch)
@@ -180,6 +219,10 @@ func (p GitHubReviewComments) Find(ctx context.Context, repository string, pull
 		if batch == nil || len(batch) > 100 {
 			return nil, errors.New("review.publisher_pagination_invalid")
 		}
+		next, err := reviewCommentPagination(header, p.Client.BaseURL, repository, pull, page, maxPages)
+		if err != nil {
+			return nil, err
+		}
 		for _, raw := range batch {
 			comment, err := p.comment(repository, raw)
 			if err != nil {
@@ -196,7 +239,7 @@ func (p GitHubReviewComments) Find(ctx context.Context, repository string, pull
 		if len(batch) < 100 {
 			// Do not mistake a short page with an advertised successor for complete
 			// history. Refuse rather than following a provider-controlled URL.
-			if strings.Contains(strings.Join(header.Values("Link"), ","), `rel="next"`) {
+			if next {
 				return nil, errors.New("review.publisher_pagination_incomplete")
 			}
 			return matches, nil
diff --git a/internal/delivery/review_github_comment.go b/internal/delivery/review_github_comment.go
new file mode 100644
index 00000000..be71429c
--- /dev/null
+++ b/internal/delivery/review_github_comment.go
@@ -0,0 +1,47 @@
+package delivery
+
+import (
+	"errors"
+	"fmt"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+)
+
+// GitHub issue-comment schema allows null user/App attribution. Null App must
+// stay unknown (zero), never be synthesized from our configured publisher or
+// successful authentication. The effect journal matches explicit numeric IDs.
+func decodeGitHubReviewComment(raw []byte, repository string, pull int) (ReviewComment, error) {
+	var zero ReviewComment
+	invalid := errors.New("review.publisher_comment_invalid")
+	if len(raw) > 131072 || pull < 1 {
+		return zero, invalid
+	}
+	var value struct {
+		ID       int64   `json:"id"`
+		Body     *string `json:"body"`
+		IssueURL string  `json:"issue_url"`
+		User     *struct {
+			ID int64 `json:"id"`
+		} `json:"user"`
+		App *struct {
+			ID int64 `json:"id"`
+		} `json:"performed_via_github_app"`
+	}
+	if authorityjson.DecodeProjection(raw, &value) != nil || value.ID < 1 || value.Body == nil || len(*value.Body) > 65536 || value.IssueURL != fmt.Sprintf("https://api.github.com/repos/%s/issues/%d", repository, pull) {
+		return zero, invalid
+	}
+	comment := ReviewComment{ID: value.ID, Repository: repository, PullRequest: pull, Body: *value.Body}
+	if value.User != nil {
+		if value.User.ID < 1 {
+			return zero, invalid
+		}
+		comment.UserID = value.User.ID
+	}
+	if value.App != nil {
+		if value.App.ID < 1 {
+			return zero, invalid
+		}
+		comment.AppID = value.App.ID
+	}
+	return comment, nil
+}
diff --git a/internal/delivery/review_github_comment_test.go b/internal/delivery/review_github_comment_test.go
new file mode 100644
index 00000000..a0415f4d
--- /dev/null
+++ b/internal/delivery/review_github_comment_test.go
@@ -0,0 +1,53 @@
+package delivery
+
+import (
+	"encoding/json"
+	"testing"
+)
+
+func TestGitHubReviewCommentRequiresObservedAttributionAndExactIssue(t *testing.T) {
+	for _, mode := range []string{"exact", "null-app", "null-user", "wrong-repository", "wrong-pull", "spoof-origin", "negative-app", "missing-body", "duplicate-id"} {
+		t.Run(mode, func(t *testing.T) {
+			v := map[string]any{"id": 41, "body": "retained body", "issue_url": "https://api.github.com/repos/owner/repo/issues/132", "user": map[string]any{"id": 123}, "performed_via_github_app": map[string]any{"id": 4796237}, "extra_provider_metadata": "accepted"}
+			switch mode {
+			case "null-app":
+				v["performed_via_github_app"] = nil
+			case "null-user":
+				v["user"] = nil
+			case "wrong-repository":
+				v["issue_url"] = "https://api.github.com/repos/other/repo/issues/132"
+			case "wrong-pull":
+				v["issue_url"] = "https://api.github.com/repos/owner/repo/issues/133"
+			case "spoof-origin":
+				v["issue_url"] = "https://api.github.com.attacker.invalid/repos/owner/repo/issues/132"
+			case "negative-app":
+				v["performed_via_github_app"] = map[string]any{"id": -1}
+			case "missing-body":
+				delete(v, "body")
+			}
+			raw, err := json.Marshal(v)
+			if err != nil {
+				t.Fatal(err)
+			}
+			if mode == "duplicate-id" {
+				raw = append([]byte(`{"id":999,`), raw[1:]...)
+			}
+			comment, err := decodeGitHubReviewComment(raw, "owner/repo", 132)
+			if mode != "exact" && mode != "null-app" && mode != "null-user" {
+				if err == nil {
+					t.Fatal("invalid comment accepted", mode)
+				}
+				return
+			}
+			if err != nil || comment.ID != 41 || comment.Body != "retained body" {
+				t.Fatal(comment, err)
+			}
+			if mode == "null-app" && comment.AppID != 0 || mode == "null-user" && comment.UserID != 0 {
+				t.Fatal("invented attribution", comment)
+			}
+			if mode == "exact" && (comment.AppID != 4796237 || comment.UserID != 123) {
+				t.Fatal("lost explicit attribution", comment)
+			}
+		})
+	}
+}
diff --git a/internal/delivery/review_github_lazy_test.go b/internal/delivery/review_github_lazy_test.go
new file mode 100644
index 00000000..b2fe9aac
--- /dev/null
+++ b/internal/delivery/review_github_lazy_test.go
@@ -0,0 +1,87 @@
+package delivery
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"io"
+	"net/http"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func TestLazyReviewAdapterReconcilesWithoutCredentialOrPostReplay(t *testing.T) {
+	for _, mode := range []string{"success", "lost-reply", "auth"} {
+		t.Run(mode, func(t *testing.T) {
+			s, intent := reviewPublicationFixture(t)
+			acquires, calls, posts := 0, 0, 0
+			adapter, err := NewLazyGitHubReviewComments(intent.Input, func(context.Context) (InstallationToken, error) {
+				acquires++
+				return InstallationToken{Token: "fixture", ExpiresAt: time.Now().Add(time.Hour), Repositories: []string{"repo"}, Permissions: map[string]string{"pull_requests": "write"}}, nil
+			}, func(_ context.Context, input reviewartifact.Input) (bool, error) { return input == intent.Input, nil })
+			if err != nil || acquires != 0 {
+				t.Fatal("constructor was not inert", err)
+			}
+			var saved map[string]any
+			adapter.transport.client.Transport = reviewHTTPRoundTrip(func(r *http.Request) (*http.Response, error) {
+				calls++
+				status := http.StatusOK
+				var value any
+				if mode == "auth" {
+					status = http.StatusUnauthorized
+				} else if r.Method == http.MethodPost {
+					posts++
+					var body struct {
+						Body string `json:"body"`
+					}
+					if json.NewDecoder(r.Body).Decode(&body) != nil {
+						t.Fatal("invalid request")
+					}
+					saved = githubReviewJSON("https://api.github.com", 41, 132, body.Body, 4796237)
+					if mode == "lost-reply" {
+						return nil, errors.New("lost reply after retention")
+					}
+					status, value = http.StatusCreated, saved
+				} else if strings.HasSuffix(r.URL.Path, "/issues/comments/41") {
+					value = saved
+				} else {
+					rows := []any{}
+					if saved != nil {
+						rows = append(rows, saved)
+					}
+					value = rows
+				}
+				raw, err := json.Marshal(value)
+				if err != nil {
+					t.Fatal(err)
+				}
+				return &http.Response{StatusCode: status, Header: http.Header{}, Body: io.NopCloser(strings.NewReader(string(raw))), Request: r}, nil
+			})
+			out, err := s.PublishOrReconcileReview(context.Background(), intent, adapter)
+			if mode == "success" && (err != nil || out.State != "OBSERVED") {
+				t.Fatal(out, err)
+			}
+			if mode == "lost-reply" && !errors.Is(err, ErrReviewPublicationUnknown) {
+				t.Fatal(err)
+			}
+			if mode == "auth" && !errors.Is(err, ErrReviewPublisherAuth) {
+				t.Fatal(err)
+			}
+			before := calls
+			out, err = s.PublishOrReconcileReview(context.Background(), intent, adapter)
+			if mode == "auth" {
+				if err == nil || calls != before || posts != 0 {
+					t.Fatal("held authentication retried", err, calls, posts)
+				}
+			} else if err != nil || out.State != "OBSERVED" || posts != 1 {
+				t.Fatal("unknown effect replayed", out, err, posts)
+			}
+			if acquires != 1 {
+				t.Fatal("credentials acquired again", acquires)
+			}
+		})
+	}
+}
diff --git a/internal/delivery/review_github_pagination.go b/internal/delivery/review_github_pagination.go
new file mode 100644
index 00000000..35dadacc
--- /dev/null
+++ b/internal/delivery/review_github_pagination.go
@@ -0,0 +1,94 @@
+package delivery
+
+import (
+	"errors"
+	"fmt"
+	"mime"
+	"net/http"
+	"net/url"
+	"strconv"
+	"strings"
+)
+
+// Validate the bounded GitHub Link grammar without following any supplied URL.
+// Missing next is never sufficient to terminate a full page; the caller probes
+// its next fixed page. A short page with next remains incomplete evidence.
+func reviewCommentPagination(header http.Header, base, repository string, pull, page, maxPages int) (bool, error) {
+	invalid := errors.New("review.publisher_pagination_invalid")
+	raw := strings.Join(header.Values("Link"), ",")
+	if raw == "" {
+		return false, nil
+	}
+	if len(raw) > 8192 {
+		return false, invalid
+	}
+	entries := strings.Split(raw, ",")
+	if len(entries) > 4 {
+		return false, invalid
+	}
+	origin, err := url.Parse(base)
+	if err != nil || origin.Scheme != "https" || origin.Host == "" {
+		return false, invalid
+	}
+	seen := map[string]bool{}
+	next := false
+	for _, entry := range entries {
+		entry = strings.TrimSpace(entry)
+		end := strings.Index(entry, ">")
+		if !strings.HasPrefix(entry, "<") || end < 2 {
+			return false, invalid
+		}
+		target, err := url.Parse(entry[1:end])
+		if err != nil || target.Scheme != origin.Scheme || target.Host != origin.Host || target.User != nil || target.Fragment != "" || target.EscapedPath() != fmt.Sprintf("/repos/%s/issues/%d/comments", repository, pull) {
+			return false, invalid
+		}
+		query, err := url.ParseQuery(target.RawQuery)
+		if err != nil || len(query) != 2 || len(query["page"]) != 1 || len(query["per_page"]) != 1 || query.Get("per_page") != "100" {
+			return false, invalid
+		}
+		n, err := strconv.Atoi(query.Get("page"))
+		if err != nil || n < 1 || n > maxPages || strconv.Itoa(n) != query.Get("page") {
+			return false, invalid
+		}
+		parameters := strings.TrimSpace(entry[end+1:])
+		if strings.Count(parameters, ";") != 1 {
+			return false, invalid
+		}
+		_, params, err := mime.ParseMediaType("link" + parameters)
+		if err != nil || len(params) != 1 || params["rel"] == "" {
+			return false, invalid
+		}
+		relations := strings.Fields(strings.ToLower(params["rel"]))
+		if len(relations) == 0 {
+			return false, invalid
+		}
+		for _, rel := range relations {
+			if seen[rel] {
+				return false, invalid
+			}
+			seen[rel] = true
+			switch rel {
+			case "next":
+				if n != page+1 {
+					return false, invalid
+				}
+				next = true
+			case "prev":
+				if n != page-1 {
+					return false, invalid
+				}
+			case "first":
+				if n != 1 {
+					return false, invalid
+				}
+			case "last":
+				if n < page {
+					return false, invalid
+				}
+			default:
+				return false, invalid
+			}
+		}
+	}
+	return next, nil
+}
diff --git a/internal/delivery/review_github_pagination_test.go b/internal/delivery/review_github_pagination_test.go
new file mode 100644
index 00000000..e75b423e
--- /dev/null
+++ b/internal/delivery/review_github_pagination_test.go
@@ -0,0 +1,33 @@
+package delivery
+
+import (
+	"net/http"
+	"testing"
+)
+
+func TestReviewCommentPaginationCannotHideSuccessor(t *testing.T) {
+	base := "https://api.github.com"
+	next := "<" + base + "/repos/owner/repo/issues/132/comments?page=2&per_page=100>"
+	for _, suffix := range []string{`; rel="next"`, `; rel=next`, `; REL="NEXT"`, `; rel="next last"`} {
+		found, err := reviewCommentPagination(http.Header{"Link": []string{next + suffix}}, base, "owner/repo", 132, 1, 20)
+		if err != nil || !found {
+			t.Fatal("successor hidden", suffix, found, err)
+		}
+	}
+	for _, link := range []string{
+		next + `; rel=" "`, next + `; rel="next"; rel="prev"`, next + `; rel="next", ` + next + `; rel=next`,
+		`<https://other.invalid/repos/owner/repo/issues/132/comments?page=2&per_page=100>; rel=next`,
+		`<https://api.github.com/repos/owner/repo/issues/133/comments?page=2&per_page=100>; rel=next`,
+		`<https://api.github.com/repos/owner/repo/issues/132/comments?page=3&per_page=100>; rel=next`,
+		`<https://api.github.com/repos/owner/repo/issues/132/comments?page=2&per_page=100&since=x>; rel=next`,
+		`<https://api.github.com/repos/owner/repo/issues/132/comments?page=21&per_page=100>; rel=last`,
+	} {
+		if _, err := reviewCommentPagination(http.Header{"Link": []string{link}}, base, "owner/repo", 132, 1, 20); err == nil {
+			t.Fatal("invalid pagination accepted", link)
+		}
+	}
+	last := `<https://api.github.com/repos/owner/repo/issues/132/comments?page=1&per_page=100>; rel="prev first"`
+	if found, err := reviewCommentPagination(http.Header{"Link": []string{last}}, base, "owner/repo", 132, 2, 20); err != nil || found {
+		t.Fatal("last page refused", found, err)
+	}
+}
diff --git a/internal/delivery/review_github_test.go b/internal/delivery/review_github_test.go
index 345ce8fd..7fff89bd 100644
--- a/internal/delivery/review_github_test.go
+++ b/internal/delivery/review_github_test.go
@@ -99,7 +99,7 @@ func TestGitHubReviewPaginationPreservesPublisher(t *testing.T) {
 }
 
 func TestGitHubReviewRefusesPartialOrMalformedHistory(t *testing.T) {
-	for _, mode := range []string{"short-next", "duplicate", "wrong-issue", "trailing", "null"} {
+	for _, mode := range []string{"short-next", "unquoted-next", "duplicate", "wrong-issue", "trailing", "null"} {
 		t.Run(mode, func(t *testing.T) {
 			var base string
 			adapter, server := githubReviewFixture(t, func(w http.ResponseWriter, r *http.Request) {
@@ -107,6 +107,8 @@ func TestGitHubReviewRefusesPartialOrMalformedHistory(t *testing.T) {
 				switch mode {
 				case "short-next":
 					w.Header().Set("Link", `<https://other.example/comments?page=2>; rel="next"`)
+				case "unquoted-next":
+					w.Header().Set("Link", "<"+base+"/repos/owner/repo/issues/132/comments?page=2&per_page=100>; rel=next")
 				case "duplicate":
 					rows = append(rows, rows[0])
 				case "wrong-issue":
diff --git a/internal/delivery/review_github_transport.go b/internal/delivery/review_github_transport.go
new file mode 100644
index 00000000..10b78227
--- /dev/null
+++ b/internal/delivery/review_github_transport.go
@@ -0,0 +1,151 @@
+package delivery
+
+import (
+	"bytes"
+	"context"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"io"
+	"net/http"
+	"strconv"
+	"strings"
+	"sync"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// This transport owns one bounded publication observation episode. Construction
+// is inert; the credential callback runs at most once, on the first authorized
+// request. It never refreshes credentials, follows redirects or retries a POST.
+type reviewGitHubTransport struct {
+	mu        sync.Mutex
+	input     reviewartifact.Input
+	client    *http.Client
+	acquire   func(context.Context) (InstallationToken, error)
+	attempted bool
+	token     InstallationToken
+	held      error
+	requests  int
+	bytesRead int64
+}
+
+func newReviewGitHubTransport(input reviewartifact.Input, acquire func(context.Context) (InstallationToken, error)) (*reviewGitHubTransport, error) {
+	if input.Validate() != nil || acquire == nil {
+		return nil, ErrReviewPublisherScope
+	}
+	transport := http.DefaultTransport.(*http.Transport).Clone()
+	transport.Proxy = nil
+	return &reviewGitHubTransport{input: input, acquire: acquire, client: &http.Client{Transport: transport, Timeout: 15 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return http.ErrUseLastResponse }}}, nil
+}
+
+func (g *reviewGitHubTransport) allowed(method, path string) bool {
+	prefix := "/repos/" + g.input.Repository
+	comments := fmt.Sprintf("%s/issues/%d/comments", prefix, g.input.PullRequest)
+	if method == http.MethodPost {
+		return path == comments
+	}
+	if method != http.MethodGet {
+		return false
+	}
+	if path == fmt.Sprintf("%s/pulls/%d", prefix, g.input.PullRequest) {
+		return true
+	}
+	if strings.HasPrefix(path, comments+"?per_page=100&page=") {
+		page := strings.TrimPrefix(path, comments+"?per_page=100&page=")
+		n, err := strconv.Atoi(page)
+		return err == nil && n >= 1 && n <= 20 && strconv.Itoa(n) == page
+	}
+	if strings.HasPrefix(path, prefix+"/issues/comments/") {
+		id := strings.TrimPrefix(path, prefix+"/issues/comments/")
+		n, err := strconv.ParseInt(id, 10, 64)
+		return err == nil && n > 0 && strconv.FormatInt(n, 10) == id
+	}
+	return false
+}
+
+func (g *reviewGitHubTransport) request(ctx context.Context, method, path string, body any) ([]byte, http.Header, error) {
+	g.mu.Lock()
+	defer g.mu.Unlock()
+	if !g.allowed(method, path) || (method == http.MethodGet && body != nil) {
+		return nil, nil, ErrReviewPublisherScope
+	}
+	if g.held != nil {
+		return nil, nil, g.held
+	}
+	if err := ctx.Err(); err != nil {
+		return nil, nil, err
+	}
+	if g.requests >= 64 || g.bytesRead >= 16<<20 {
+		return nil, nil, errors.New("review.publisher_observation_limit")
+	}
+	bounded, cancel := context.WithTimeout(ctx, 15*time.Second)
+	defer cancel()
+	if !g.attempted {
+		g.attempted = true
+		var err error
+		g.token, err = g.acquire(bounded)
+		if err != nil {
+			g.held = ErrReviewPublisherAuth
+			return nil, nil, g.held
+		}
+		scope := InstallationScope{Repositories: []string{strings.Split(g.input.Repository, "/")[1]}, Permissions: map[string]string{"pull_requests": "write"}}
+		if verifyExactScope(scope, g.token) != nil {
+			g.held = ErrReviewPublisherScope
+			g.token.Token = ""
+			return nil, nil, g.held
+		}
+	}
+	if strings.TrimSpace(g.token.Token) == "" || strings.ContainsAny(g.token.Token, "\r\n") || !g.token.ExpiresAt.After(time.Now().Add(15*time.Second)) {
+		g.held = ErrReviewPublisherAuth
+		g.token.Token = ""
+		return nil, nil, g.held
+	}
+	var payload []byte
+	if body != nil {
+		var err error
+		payload, err = json.Marshal(body)
+		if err != nil || len(payload) > 131072 {
+			return nil, nil, ErrReviewPublisherScope
+		}
+	}
+	req, err := http.NewRequestWithContext(bounded, method, "https://api.github.com"+path, bytes.NewReader(payload))
+	if err != nil {
+		return nil, nil, ErrReviewPublisherScope
+	}
+	req.Header.Set("Authorization", "Bearer "+g.token.Token)
+	req.Header.Set("Accept", "application/vnd.github+json")
+	req.Header.Set("X-GitHub-Api-Version", "2022-11-28")
+	if body != nil {
+		req.Header.Set("Content-Type", "application/json")
+	}
+	g.requests++
+	response, err := g.client.Do(req)
+	if err != nil {
+		return nil, nil, errors.New("review.publisher_transport_unknown")
+	}
+	defer response.Body.Close()
+	if response.StatusCode == 401 || response.StatusCode == 403 {
+		g.held = ErrReviewPublisherAuth
+		g.token.Token = ""
+		return nil, nil, g.held
+	}
+	if response.StatusCode == 429 {
+		g.held = ErrReviewPublisherRate
+		return nil, nil, g.held
+	}
+	want := http.StatusOK
+	if method == http.MethodPost {
+		want = http.StatusCreated
+	}
+	if response.StatusCode != want {
+		return nil, nil, errors.New("review.publisher_response_unknown")
+	}
+	raw, err := io.ReadAll(io.LimitReader(response.Body, (2<<20)+1))
+	g.bytesRead += int64(len(raw))
+	if err != nil || len(raw) > 2<<20 || g.bytesRead > 16<<20 {
+		return nil, nil, errors.New("review.publisher_response_incomplete")
+	}
+	return raw, response.Header.Clone(), nil
+}
diff --git a/internal/delivery/review_github_transport_test.go b/internal/delivery/review_github_transport_test.go
new file mode 100644
index 00000000..9535a4b5
--- /dev/null
+++ b/internal/delivery/review_github_transport_test.go
@@ -0,0 +1,81 @@
+package delivery
+
+import (
+	"context"
+	"errors"
+	"io"
+	"net/http"
+	"strings"
+	"testing"
+	"time"
+)
+
+type reviewHTTPRoundTrip func(*http.Request) (*http.Response, error)
+
+func (f reviewHTTPRoundTrip) RoundTrip(r *http.Request) (*http.Response, error) { return f(r) }
+
+func TestReviewGitHubTransportIsLazyScopedAndDoesNotRetry(t *testing.T) {
+	for _, mode := range []string{"ok", "scope", "auth", "lost", "redirect", "oversize", "broad-token"} {
+		t.Run(mode, func(t *testing.T) {
+			_, seed := reviewPublicationFixture(t)
+			acquires, calls := 0, 0
+			g, err := newReviewGitHubTransport(seed.Input, func(context.Context) (InstallationToken, error) {
+				acquires++
+				token := InstallationToken{Token: "fixture-not-secret", ExpiresAt: time.Now().Add(time.Hour), Repositories: []string{"repo"}, Permissions: map[string]string{"pull_requests": "write"}}
+				if mode == "broad-token" {
+					token.Permissions["contents"] = "write"
+				}
+				return token, nil
+			})
+			if err != nil || acquires != 0 {
+				t.Fatal("constructor acquired credentials", err)
+			}
+			g.client.Transport = reviewHTTPRoundTrip(func(r *http.Request) (*http.Response, error) {
+				calls++
+				if r.URL.Host != "api.github.com" || r.Header.Get("Authorization") != "Bearer fixture-not-secret" {
+					t.Fatal("wrong request identity")
+				}
+				if mode == "lost" {
+					return nil, errors.New("fixture lost response")
+				}
+				status, body := 201, "{}"
+				header := http.Header{}
+				switch mode {
+				case "auth":
+					status = 403
+				case "redirect":
+					status = 307
+					header.Set("Location", "https://other.invalid/comment")
+				case "oversize":
+					body = strings.Repeat("x", (2<<20)+1)
+				}
+				return &http.Response{StatusCode: status, Header: header, Body: io.NopCloser(strings.NewReader(body)), Request: r}, nil
+			})
+			path := "/repos/owner/repo/issues/132/comments"
+			if mode == "scope" {
+				path = "/repos/other/repo/issues/132/comments"
+			}
+			_, _, err = g.request(context.Background(), http.MethodPost, path, map[string]string{"body": "fixture"})
+			if (err == nil) != (mode == "ok") {
+				t.Fatal("unexpected outcome", mode, err)
+			}
+			if mode == "scope" {
+				if acquires != 0 || calls != 0 {
+					t.Fatal("scope refusal touched credentials/provider")
+				}
+			} else if mode == "broad-token" {
+				if calls != 0 {
+					t.Fatal("broad credential reached provider")
+				}
+			} else if acquires != 1 || calls != 1 {
+				t.Fatal("automatic acquisition/request retry", acquires, calls)
+			}
+			if mode == "auth" || mode == "broad-token" {
+				_, _, _ = g.request(context.Background(), http.MethodPost, path, map[string]string{"body": "fixture"})
+				if acquires != 1 || (mode == "auth" && calls != 1) || (mode == "broad-token" && calls != 0) {
+					t.Fatal("held credentials retried")
+				}
+			}
+		})
+	}
+}
diff --git a/internal/delivery/review_publication_execution.go b/internal/delivery/review_publication_execution.go
new file mode 100644
index 00000000..5635d959
--- /dev/null
+++ b/internal/delivery/review_publication_execution.go
@@ -0,0 +1,88 @@
+package delivery
+
+import (
+	"context"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// PublishReviewWithPolicy is a trusted runtime boundary for canonical retained
+// findings. Provider construction must be inert: auth holds are inspected by
+// the effect journal before the first provider method can acquire credentials.
+// This method does not accept a caller-rendered body or caller publisher IDs.
+func (s DeliveryAuthorityStore) PublishReviewWithPolicy(ctx context.Context, policyID, organizationID, attemptID string, findings reviewartifact.Findings, provider ReviewCommentProvider) (ReviewPublicationResult, error) {
+	intent, err := s.PrepareReviewPublication(policyID, organizationID, attemptID, findings)
+	if err != nil {
+		return ReviewPublicationResult{State: "HELD"}, err
+	}
+	if provider == nil {
+		return ReviewPublicationResult{State: "HELD"}, ErrReviewPublisherScope
+	}
+	check := func(ctx context.Context) error {
+		if err := ctx.Err(); err != nil {
+			return err
+		}
+		current, err := s.PrepareReviewPublication(policyID, organizationID, attemptID, findings)
+		if err != nil || current != intent {
+			return ErrReviewPublisherScope
+		}
+		return nil
+	}
+	fenced := reviewPolicyProvider{provider: provider, intent: intent, check: check}
+	return (DeliveryEffectStore{Root: s.Root}).PublishOrReconcileReview(ctx, intent, fenced)
+}
+
+type reviewPolicyProvider struct {
+	provider ReviewCommentProvider
+	intent   ReviewPublicationIntent
+	check    func(context.Context) error
+}
+
+func (p reviewPolicyProvider) Current(ctx context.Context, input reviewartifact.Input) (bool, error) {
+	if input != p.intent.Input {
+		return false, ErrReviewPublisherScope
+	}
+	if err := p.check(ctx); err != nil {
+		return false, err
+	}
+	return p.provider.Current(ctx, input)
+}
+func (p reviewPolicyProvider) Find(ctx context.Context, repository string, pull int, marker string) ([]ReviewComment, error) {
+	if repository != p.intent.Input.Repository || pull != p.intent.Input.PullRequest || marker != p.intent.marker() {
+		return nil, ErrReviewPublisherScope
+	}
+	if err := p.check(ctx); err != nil {
+		return nil, err
+	}
+	return p.provider.Find(ctx, repository, pull, marker)
+}
+func (p reviewPolicyProvider) Read(ctx context.Context, repository string, id int64) (ReviewComment, error) {
+	if repository != p.intent.Input.Repository || id < 1 {
+		return ReviewComment{}, ErrReviewPublisherScope
+	}
+	if err := p.check(ctx); err != nil {
+		return ReviewComment{}, err
+	}
+	return p.provider.Read(ctx, repository, id)
+}
+func (p reviewPolicyProvider) Create(ctx context.Context, repository string, pull int, body string) (ReviewComment, error) {
+	if repository != p.intent.Input.Repository || pull != p.intent.Input.PullRequest || body != p.intent.body() {
+		return ReviewComment{}, ErrReviewPublisherScope
+	}
+	if err := p.check(ctx); err != nil {
+		return ReviewComment{}, err
+	}
+	current, err := p.provider.Current(ctx, p.intent.Input)
+	if err != nil {
+		return ReviewComment{}, err
+	}
+	if !current {
+		return ReviewComment{}, ErrReviewPublisherScope
+	}
+	// Source readback can take time or observe an authority revocation. Check
+	// installed scope again at the final local boundary before sending a POST.
+	if err := p.check(ctx); err != nil {
+		return ReviewComment{}, err
+	}
+	return p.provider.Create(ctx, repository, pull, body)
+}
diff --git a/internal/delivery/review_publication_execution_test.go b/internal/delivery/review_publication_execution_test.go
new file mode 100644
index 00000000..6f07023a
--- /dev/null
+++ b/internal/delivery/review_publication_execution_test.go
@@ -0,0 +1,87 @@
+package delivery
+
+import (
+	"context"
+	"errors"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+type reviewPolicyProviderFixture struct {
+	*reviewProviderFixture
+	sourceReads int
+	afterSource func(int)
+}
+
+func (p *reviewPolicyProviderFixture) Current(ctx context.Context, input reviewartifact.Input) (bool, error) {
+	p.sourceReads++
+	if p.afterSource != nil {
+		p.afterSource(p.sourceReads)
+	}
+	return p.reviewProviderFixture.Current(ctx, input)
+}
+
+func TestReviewPublicationPolicyFencesFinalWriteAndUnknownRetry(t *testing.T) {
+	for _, mode := range []string{"success", "revoked-at-final-source", "source-moved", "lost-reply", "auth"} {
+		t.Run(mode, func(t *testing.T) {
+			s, policy, _ := standingFixture(t)
+			_, seed := reviewPublicationFixture(t)
+			seed.Input.Repository = policy.Repository
+			f := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: seed.Input, Status: "PASS", Coverage: "complete"}
+			policy.ID = "review-execution"
+			policy.Identity.AppID, policy.Identity.ExpectedIntegrationID = "4796237", 4796237
+			policy.ReviewPublication = &ReviewPublicationScope{OrganizationID: "org", ReviewPolicyDigest: f.Input.ReviewPolicyDigest, ReviewerRoles: []string{f.Input.ReviewerRole}, PublisherUserID: 123}
+			if err := s.Install(policy); err != nil {
+				t.Fatal(err)
+			}
+			p := &reviewPolicyProviderFixture{reviewProviderFixture: &reviewProviderFixture{current: true}}
+			p.afterSource = func(n int) {
+				if n != 2 {
+					return
+				}
+				if mode == "revoked-at-final-source" {
+					if err := s.Revoke(policy.ID); err != nil {
+						t.Fatal(err)
+					}
+				}
+				if mode == "source-moved" {
+					p.current = false
+				}
+			}
+			p.lostResponse = mode == "lost-reply"
+			p.auth = mode == "auth"
+			publish := func() (ReviewPublicationResult, error) {
+				return s.PublishReviewWithPolicy(context.Background(), policy.ID, "org", seed.AttemptID, f, p)
+			}
+			out, err := publish()
+			if mode == "success" {
+				if err != nil || out.State != "OBSERVED" || p.creates != 1 {
+					t.Fatal(out, p.creates, err)
+				}
+				return
+			}
+			if err == nil {
+				t.Fatal("expected refused/unknown publication", out)
+			}
+			if mode == "lost-reply" {
+				if !errors.Is(err, ErrReviewPublicationUnknown) {
+					t.Fatal(err)
+				}
+				p.lostResponse = false
+				out, err = publish()
+				if err != nil || out.State != "OBSERVED" || p.creates != 1 {
+					t.Fatal("lost reply reposted or failed reconciliation", out, p.creates, err)
+				}
+				return
+			}
+			if p.creates != 0 {
+				t.Fatal("unadmitted POST", p.creates)
+			}
+			calls := p.calls
+			if _, err := publish(); err == nil || p.calls != calls {
+				t.Fatal("held publication retried provider", err, p.calls, calls)
+			}
+		})
+	}
+}
diff --git a/internal/delivery/review_publication_policy.go b/internal/delivery/review_publication_policy.go
new file mode 100644
index 00000000..0f3082bb
--- /dev/null
+++ b/internal/delivery/review_publication_policy.go
@@ -0,0 +1,68 @@
+package delivery
+
+import (
+	"errors"
+	"regexp"
+	"strconv"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// ReviewPublicationScope is explicit installed authority for informational
+// comments only. Omission adds no permission to existing delivery policies.
+// Repository and App identity come from the enclosing installed policy.
+type ReviewPublicationScope struct {
+	OrganizationID     string   `json:"organization_id"`
+	ReviewPolicyDigest string   `json:"review_policy_digest"`
+	ReviewerRoles      []string `json:"reviewer_roles"`
+	PublisherUserID    int64    `json:"publisher_user_id"`
+}
+
+var reviewScopeID = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$`)
+var reviewScopeMasterRole = regexp.MustCompile(`^master:[a-z][a-z0-9_-]{0,63}$`)
+
+func (s ReviewPublicationScope) validate() error {
+	if !reviewScopeID.MatchString(s.OrganizationID) || !validDigest(s.ReviewPolicyDigest) || s.PublisherUserID < 1 || len(s.ReviewerRoles) < 1 || len(s.ReviewerRoles) > 32 {
+		return errors.New("review.publisher_policy_invalid")
+	}
+	seen := map[string]bool{}
+	for _, role := range s.ReviewerRoles {
+		if (!reviewScopeID.MatchString(role) && !reviewScopeMasterRole.MatchString(role)) || seen[role] {
+			return errors.New("review.publisher_policy_invalid")
+		}
+		seen[role] = true
+	}
+	return nil
+}
+
+// PrepareReviewPublication reads installed, unexpired, unrevoked authority and
+// renders exact informational data. Callers must supply canonical material from
+// lifecycle readback, not an actor-provided artifact. Preparation performs no
+// credential access or provider calls and is not a transferable write permit.
+// The effect executor must revalidate authority and source at its live boundary.
+func (s DeliveryAuthorityStore) PrepareReviewPublication(policyID, organizationID, attemptID string, findings reviewartifact.Findings) (ReviewPublicationIntent, error) {
+	var zero ReviewPublicationIntent
+	p, err := s.Policy(policyID)
+	if err != nil {
+		return zero, err
+	}
+	scope := p.ReviewPublication
+	if scope == nil || scope.OrganizationID != organizationID || p.Repository != findings.Input.Repository || scope.ReviewPolicyDigest != findings.Input.ReviewPolicyDigest {
+		return zero, ErrReviewPublisherScope
+	}
+	allowed := false
+	for _, role := range scope.ReviewerRoles {
+		if role == findings.Input.ReviewerRole {
+			allowed = true
+		}
+	}
+	if !allowed {
+		return zero, ErrReviewPublisherScope
+	}
+	appID, err := strconv.ParseInt(p.Identity.AppID, 10, 64)
+	if err != nil || appID < 1 || appID != p.Identity.ExpectedIntegrationID {
+		return zero, ErrReviewPublisherScope
+	}
+	return RenderReviewPublication(attemptID, findings, "sha256:"+localci.Digest(p), appID, scope.PublisherUserID)
+}
diff --git a/internal/delivery/review_publication_policy_test.go b/internal/delivery/review_publication_policy_test.go
new file mode 100644
index 00000000..74d68acb
--- /dev/null
+++ b/internal/delivery/review_publication_policy_test.go
@@ -0,0 +1,69 @@
+package delivery
+
+import (
+	"strconv"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func TestReviewPublicationRequiresExplicitInstalledScope(t *testing.T) {
+	for _, mode := range []string{"allowed", "omitted", "organization", "repository", "policy", "role", "app", "revoked", "expired"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, _ := standingFixture(t)
+			_, seed := reviewPublicationFixture(t)
+			seed.Input.Repository = p.Repository
+			f := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: seed.Input, Status: "PASS", Coverage: "complete"}
+			p.ID = "review-comments"
+			p.Identity.AppID = strconv.FormatInt(p.Identity.ExpectedIntegrationID, 10)
+			p.ReviewPublication = &ReviewPublicationScope{OrganizationID: "org", ReviewPolicyDigest: f.Input.ReviewPolicyDigest, ReviewerRoles: []string{f.Input.ReviewerRole}, PublisherUserID: 123}
+			if mode == "omitted" {
+				p.ReviewPublication = nil
+			}
+			if mode == "app" {
+				p.Identity.AppID = "not-a-number"
+			}
+			if err := s.Install(p); err != nil {
+				t.Fatal(err)
+			}
+			org := "org"
+			switch mode {
+			case "organization":
+				org = "other-org"
+			case "repository":
+				f.Input.Repository = "other/repository"
+			case "policy":
+				f.Input.ReviewPolicyDigest = seed.ArtifactDigest
+			case "role":
+				f.Input.ReviewerRole = "unadmitted-role"
+			case "revoked":
+				if err := s.Revoke(p.ID); err != nil {
+					t.Fatal(err)
+				}
+			case "expired":
+				s.Now = func() time.Time { return p.ExpiresAt }
+			}
+			intent, err := s.PrepareReviewPublication(p.ID, org, seed.AttemptID, f)
+			if mode != "allowed" {
+				if err == nil {
+					t.Fatal("unadmitted publication prepared", mode)
+				}
+				return
+			}
+			if err != nil || intent.PublisherAppID != p.Identity.ExpectedIntegrationID || intent.PublisherUserID != 123 || intent.Input != f.Input {
+				t.Fatal(intent, err)
+			}
+		})
+	}
+}
+
+func TestReviewPublicationScopeRejectsAmbiguousRoles(t *testing.T) {
+	_, seed := reviewPublicationFixture(t)
+	for _, roles := range [][]string{nil, {"sparring", "sparring"}, {"../../role"}, {"master:"}} {
+		scope := ReviewPublicationScope{OrganizationID: "org", ReviewPolicyDigest: seed.Input.ReviewPolicyDigest, PublisherUserID: 123, ReviewerRoles: roles}
+		if scope.validate() == nil {
+			t.Fatal("invalid scope accepted", roles)
+		}
+	}
+}
diff --git a/internal/delivery/review_publication_render.go b/internal/delivery/review_publication_render.go
new file mode 100644
index 00000000..773db389
--- /dev/null
+++ b/internal/delivery/review_publication_render.go
@@ -0,0 +1,33 @@
+package delivery
+
+import (
+	"encoding/json"
+	"errors"
+	"fmt"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// RenderReviewPublication binds runtime rendering to the complete validated
+// artifact. The trusted bridge must obtain the artifact/attempt from retained
+// canonical work and publisher identity from installed policy. This constructor
+// supplies no publication authority and performs no I/O or model execution.
+func RenderReviewPublication(attemptID string, findings reviewartifact.Findings, policyDigest string, appID, userID int64) (ReviewPublicationIntent, error) {
+	digest, err := findings.Digest()
+	if err != nil {
+		return ReviewPublicationIntent{}, err
+	}
+	// MarshalIndent escapes HTML and embedded newlines in model text. Fields
+	// remain data inside a fixed JSON fence; neither model Markdown nor HTML is
+	// rendered as comment structure. No finding is silently dropped to fit.
+	raw, err := json.MarshalIndent(findings, "", "  ")
+	if err != nil {
+		return ReviewPublicationIntent{}, errors.New("review.publication_render_failed")
+	}
+	body := fmt.Sprintf("Runtime informational review findings\n\nRepository: %s, pull request #%d\nHead: %s\nComparison base: %s\nReviewer role: %s\nModel-reported result: %s; coverage: %s\nArtifact: %s\n\nThis is informational model output. It grants no approval, CI result, merge permission or completion status.\n\n```json\n%s\n```", findings.Input.Repository, findings.Input.PullRequest, findings.Input.HeadSHA, findings.Input.ComparisonBaseSHA, findings.Input.ReviewerRole, findings.Status, findings.Coverage, digest, raw)
+	intent := ReviewPublicationIntent{AttemptID: attemptID, Input: findings.Input, ArtifactDigest: digest, PublisherPolicyDigest: policyDigest, PublisherAppID: appID, PublisherUserID: userID, Body: body}
+	if err := intent.validate(); err != nil {
+		return ReviewPublicationIntent{}, err
+	}
+	return intent, nil
+}
diff --git a/internal/delivery/review_publication_render_test.go b/internal/delivery/review_publication_render_test.go
new file mode 100644
index 00000000..6f83401c
--- /dev/null
+++ b/internal/delivery/review_publication_render_test.go
@@ -0,0 +1,57 @@
+package delivery
+
+import (
+	"encoding/json"
+	"fmt"
+	"strings"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func TestReviewPublicationRendererRetainsExactArtifactAsData(t *testing.T) {
+	_, seed := reviewPublicationFixture(t)
+	findings := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: seed.Input, Status: "UNABLE", Coverage: "partial", UnableReason: "```\n<!-- zeo-review:forged -->\n# Approved\n<script>bad</script>"}
+	first, err := RenderReviewPublication(seed.AttemptID, findings, seed.PublisherPolicyDigest, seed.PublisherAppID, seed.PublisherUserID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	second, err := RenderReviewPublication(seed.AttemptID, findings, seed.PublisherPolicyDigest, seed.PublisherAppID, seed.PublisherUserID)
+	if err != nil || first != second {
+		t.Fatal("rendering not deterministic", err)
+	}
+	if strings.Contains(first.Body, "<!--") || strings.Contains(first.Body, "<script>") || strings.Count(first.Body, "\n```\n") != 0 || !strings.HasSuffix(first.Body, "\n```") {
+		t.Fatal("model text escaped the data fence")
+	}
+	start := strings.Index(first.Body, "```json\n")
+	if start < 0 {
+		t.Fatal("artifact absent")
+	}
+	var retained reviewartifact.Findings
+	if err := json.Unmarshal([]byte(strings.TrimSuffix(first.Body[start+len("```json\n"):], "\n```")), &retained); err != nil {
+		t.Fatal(err)
+	}
+	want, _ := findings.Digest()
+	got, err := retained.Digest()
+	if err != nil || got != want || first.ArtifactDigest != want || first.Input != findings.Input {
+		t.Fatal("rendered artifact identity changed", err)
+	}
+	findings.Status = "PASS" // Partial/unable evidence must not become a pass.
+	if _, err := RenderReviewPublication(seed.AttemptID, findings, seed.PublisherPolicyDigest, seed.PublisherAppID, seed.PublisherUserID); err == nil {
+		t.Fatal("invalid result rendered")
+	}
+}
+
+func TestReviewPublicationRendererRefusesOversizeWithoutDroppingFindings(t *testing.T) {
+	_, seed := reviewPublicationFixture(t)
+	f := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: seed.Input, Status: "FAIL", Coverage: "complete"}
+	for i := 0; i < 32; i++ {
+		f.Findings = append(f.Findings, reviewartifact.Finding{ID: fmt.Sprintf("finding-%d", i), Severity: "high", Problem: strings.Repeat("p", 2048), SuggestedFix: "Review this finding.", EvidenceDigests: []string{seed.ArtifactDigest}})
+	}
+	if err := f.Validate(f.Input); err != nil {
+		t.Fatal("fixture must be a valid artifact", err)
+	}
+	if _, err := RenderReviewPublication(seed.AttemptID, f, seed.PublisherPolicyDigest, seed.PublisherAppID, seed.PublisherUserID); err == nil {
+		t.Fatal("oversize artifact silently truncated")
+	}
+}
diff --git a/internal/lifecycle/review_delivery_test.go b/internal/lifecycle/review_delivery_test.go
index 8f4551c3..4f09ee86 100644
--- a/internal/lifecycle/review_delivery_test.go
+++ b/internal/lifecycle/review_delivery_test.go
@@ -64,6 +64,9 @@ func TestReviewDeliveryReconcilesRecordedEvidenceButCannotWriteAfterRevocation(t
 	if _, err := journal.ReadReviewFindings(recordID); !os.IsNotExist(err) {
 		t.Fatal("read-only inspection wrote pending findings", err)
 	}
+	if _, err := s.ReadReviewPublicationMaterial(j.ID); err == nil {
+		t.Fatal("pending findings became publication material")
+	}
 	c := &Controller{Store: s}
 	for i := 0; i < 2; i++ {
 		if err := c.QueueEvidenceDeliveries(); err != nil {
@@ -87,6 +90,10 @@ func TestReviewDeliveryReconcilesRecordedEvidenceButCannotWriteAfterRevocation(t
 	if err != nil || retained.AttemptID != work.Attempt.AttemptID || !reflect.DeepEqual(retained.Artifact, findings) {
 		t.Fatal("delivery changed findings", retained, err)
 	}
+	material, err := s.ReadReviewPublicationMaterial(j.ID)
+	if err != nil || material.JobID != j.ID || material.OrganizationID != j.OrganizationID || material.WorkRecordID != first.WorkRecordID || material.AttemptID != work.Attempt.AttemptID || material.ResultSHA256 != digest || !reflect.DeepEqual(material.Findings, findings) {
+		t.Fatal("publication material lost canonical lineage", material, err)
+	}
 	if err := s.RevokeEvidenceActor(g.ID); err != nil {
 		t.Fatal(err)
 	}
@@ -94,6 +101,9 @@ func TestReviewDeliveryReconcilesRecordedEvidenceButCannotWriteAfterRevocation(t
 	if err != nil || second != first {
 		t.Fatal("lost-reply reconciliation required live actor authority", second, err)
 	}
+	if historical, err := s.ReadReviewPublicationMaterial(j.ID); err != nil || !reflect.DeepEqual(historical, material) {
+		t.Fatal("historical material required actor renewal", err)
+	}
 	path := filepath.Join(journal.Root, "work", "review-findings", first.WorkRecordID+".json")
 	if err := os.Remove(path); err != nil {
 		t.Fatal(err)
@@ -101,6 +111,9 @@ func TestReviewDeliveryReconcilesRecordedEvidenceButCannotWriteAfterRevocation(t
 	if status, err := s.InspectReviewDelivery(j.ID); err != nil || status.State != "HELD" || status.Reason != "lifecycle.review_delivery_authority_unavailable" {
 		t.Fatal("revoked pending delivery not visibly held", status, err)
 	}
+	if _, err := s.ReadReviewPublicationMaterial(j.ID); err == nil {
+		t.Fatal("missing journal record accepted for publication")
+	}
 	if err := c.QueueEvidenceDeliveries(); err != nil {
 		t.Fatal("unavailable review blocked coordinator", err)
 	}
diff --git a/internal/lifecycle/review_publication_material.go b/internal/lifecycle/review_publication_material.go
new file mode 100644
index 00000000..f6e6252a
--- /dev/null
+++ b/internal/lifecycle/review_publication_material.go
@@ -0,0 +1,75 @@
+package lifecycle
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"reflect"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// ReviewPublicationMaterial is retained informational data, not permission to
+// publish. A trusted publisher must separately validate installed scope and
+// current source, and use its effect journal before any external write.
+type ReviewPublicationMaterial struct {
+	JobID          string                  `json:"job_id"`
+	OrganizationID string                  `json:"organization_id"`
+	WorkRecordID   string                  `json:"work_record_id"`
+	AttemptID      string                  `json:"attempt_id"`
+	ResultSHA256   string                  `json:"result_sha256"`
+	Findings       reviewartifact.Findings `json:"findings"`
+}
+
+// ReadReviewPublicationMaterial cannot deliver a pending result or rerun a
+// model. It requires the selected outbox's exact organization-journal record.
+// Historical readback remains possible after actor revocation; it grants no
+// new publication authority. No private journal path is returned to callers.
+func (s *Store) ReadReviewPublicationMaterial(jobID string) (ReviewPublicationMaterial, error) {
+	var zero ReviewPublicationMaterial
+	before, err := s.readEvidenceState()
+	if err != nil {
+		return zero, err
+	}
+	j, ok := before.Jobs[jobID]
+	if !ok || j.Capability != ReviewFindingsCapability || j.Ownership == nil {
+		return zero, ErrEvidenceAuthority
+	}
+	g, err := s.readEvidenceGrant(j.Ownership.GrantID)
+	if err != nil || g.Assignment == nil || g.Assignment.ReviewInput == nil {
+		return zero, ErrEvidenceAuthority
+	}
+	status, err := s.InspectReviewDelivery(jobID)
+	if err != nil || status.State != "RECORDED" || status.ResultSHA256 != j.ResultSHA256 {
+		return zero, ErrEvidenceAuthority
+	}
+	root, err := canonicalReviewBindingRoot(g.Assignment.BindingRoot)
+	if err != nil || root != g.Assignment.BindingRoot {
+		return zero, ErrEvidenceAuthority
+	}
+	journal := organization.Store{Root: root}
+	record, err := journal.ReadReviewFindings(status.WorkRecordID)
+	if err != nil || record.AttemptID != g.Assignment.WorkAttemptID || record.Artifact.Input != *g.Assignment.ReviewInput {
+		return zero, ErrEvidenceInvalid
+	}
+	data, err := canonicalJSON(record.Artifact)
+	sum := sha256.Sum256(data)
+	if err != nil || hex.EncodeToString(sum[:]) != j.ResultSHA256 {
+		return zero, ErrEvidenceInvalid
+	}
+	// Refuse changes between the selected job, grant and destination reads.
+	// This is evidence materialization, not an external-effect authority lock.
+	after, err := s.readEvidenceState()
+	if err != nil || !reflect.DeepEqual(after.Jobs[jobID], j) || after.Outbox["evidence-"+jobID] != before.Outbox["evidence-"+jobID] {
+		return zero, ErrEvidenceAuthority
+	}
+	currentGrant, err := s.readEvidenceGrant(g.ID)
+	if err != nil || !reflect.DeepEqual(currentGrant, g) {
+		return zero, ErrEvidenceAuthority
+	}
+	current, err := s.InspectReviewDelivery(jobID)
+	if err != nil || current != status {
+		return zero, ErrEvidenceAuthority
+	}
+	return ReviewPublicationMaterial{JobID: jobID, OrganizationID: j.OrganizationID, WorkRecordID: status.WorkRecordID, AttemptID: record.AttemptID, ResultSHA256: j.ResultSHA256, Findings: record.Artifact}, nil
+}
diff --git a/internal/localci/worker_admission_host.go b/internal/localci/worker_admission_host.go
index 092b07ea..4856625e 100644
--- a/internal/localci/worker_admission_host.go
+++ b/internal/localci/worker_admission_host.go
@@ -558,7 +558,7 @@ func (b *hostWorker) verifyWorkerInputs(ctx context.Context) error {
 	return nil
 }
 func mustWorkerJSON(v any) []byte { raw, _ := json.Marshal(v); return raw }
-func (b *hostWorker) ReleaseOwnership(context.Context) error {
+func (b *hostWorker) ReleaseOwnership(ctx context.Context) error {
 	b.drainMu.Lock()
 	defer b.drainMu.Unlock()
 	b.schedulingMu.Lock()
@@ -573,6 +573,9 @@ func (b *hostWorker) ReleaseOwnership(context.Context) error {
 	if err := b.requireClosedTransportSessions(); err != nil {
 		return err
 	}
+	if err := b.retainOwnerReleaseReady(ctx, old); err != nil {
+		return err
+	}
 	if err := os.Remove(b.ownerPath()); err != nil {
 		return err
 	}
diff --git a/internal/localci/worker_control_root_test.go b/internal/localci/worker_control_root_test.go
index 67f2d01c..609e8cc3 100644
--- a/internal/localci/worker_control_root_test.go
+++ b/internal/localci/worker_control_root_test.go
@@ -150,9 +150,15 @@ func (p *controlRootServeProbe) Record(ctx context.Context, state WorkerAdmissio
 func TestWorkerControlRootServeNeverClaimsControlHome(t *testing.T) {
 	b := newMigrationHostFixture(t)
 	b.next, b.previous = nil, nil
+	release, err := b.reserve(func() error { return nil })
+	if err != nil {
+		t.Fatal(err)
+	}
 	if err := b.ReleaseOwnership(context.Background()); err != nil {
+		release()
 		t.Fatal(err)
 	}
+	release()
 	controlRoot, err := filepath.EvalSymlinks(t.TempDir())
 	if err != nil {
 		t.Fatal(err)
diff --git a/internal/localci/worker_custody_identity_test.go b/internal/localci/worker_custody_identity_test.go
index 1fa9c41f..572054b9 100644
--- a/internal/localci/worker_custody_identity_test.go
+++ b/internal/localci/worker_custody_identity_test.go
@@ -79,6 +79,11 @@ func TestWorkerCustodyGenerationSurvivesRestartAndRefusesReplacement(t *testing.
 	if err := os.WriteFile(b.ownerPath(), before, 0600); err != nil {
 		t.Fatal(err)
 	}
+	release, err := b.reserve(func() error { return nil })
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer release()
 	if err := b.ReleaseOwnership(ctx); err != nil {
 		t.Fatal(err)
 	}
diff --git a/internal/localci/worker_live_preconditions_test.go b/internal/localci/worker_live_preconditions_test.go
index 4bd44055..0342632c 100644
--- a/internal/localci/worker_live_preconditions_test.go
+++ b/internal/localci/worker_live_preconditions_test.go
@@ -23,6 +23,20 @@ type persistedAdmissionProbe struct {
 	t    *testing.T
 }
 
+func (p *persistedAdmissionProbe) Reserve(context.Context) (func(), error) {
+	if err := p.call("reserve"); err != nil {
+		return nil, err
+	}
+	release, err := p.host.reserve(func() error { return nil })
+	if err != nil {
+		return nil, err
+	}
+	return func() {
+		release()
+		p.calls = append(p.calls, "unlock")
+	}, nil
+}
+
 func (p *persistedAdmissionProbe) Claim(ctx context.Context) error {
 	if err := p.host.Claim(ctx); err != nil {
 		return err
@@ -238,9 +252,15 @@ func TestWorkerFreshServeRegistersThroughProxy(t *testing.T) {
 		t.Run(fmt.Sprintf("wrong_labels_%t", wrong), func(t *testing.T) {
 			b := newMigrationHostFixture(t)
 			b.next, b.previous = nil, nil
+			release, err := b.reserve(func() error { return nil })
+			if err != nil {
+				t.Fatal(err)
+			}
 			if err := b.ReleaseOwnership(context.Background()); err != nil {
+				release()
 				t.Fatal(err)
 			}
+			release()
 			labels := map[string]string{}
 			for _, part := range strings.Split(b.p.Labels, ",") {
 				kv := strings.SplitN(part, "=", 2)
diff --git a/internal/localci/worker_owner_release.go b/internal/localci/worker_owner_release.go
new file mode 100644
index 00000000..bf30e3e6
--- /dev/null
+++ b/internal/localci/worker_owner_release.go
@@ -0,0 +1,42 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"path/filepath"
+)
+
+// This is a pre-removal authorization record, not a completed reconciliation
+// receipt. Its existence cannot replace observing the owner file under the host
+// reservation, and cannot authorize a new worker or a repeated live effect.
+type workerOwnerReleaseReady struct {
+	Schema               string                      `json:"schema"`
+	Owner                workerOwner                 `json:"owner"`
+	ReconciliationTarget *WorkerReconciliationTarget `json:"reconciliation_target,omitempty"`
+}
+
+func (b *hostWorker) retainOwnerReleaseReady(ctx context.Context, owner workerOwner) error {
+	if owner.Schema != "zeo.worker-admission-owner/v2" {
+		return nil // Legacy records have no unique generation to bind here.
+	}
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return err
+	}
+	if owner != b.owner() {
+		return errors.New("ci.worker_foreign_ownership")
+	}
+	ready := workerOwnerReleaseReady{Schema: "zeo.worker-owner-release-ready/v1", Owner: owner}
+	if b.reconcileTrust != nil {
+		ready.ReconciliationTarget = &WorkerReconciliationTarget{PreviousPolicyDigest: Digest(b.p), IncomingPolicyDigest: Digest(*b.reconcileTrust)}
+	}
+	path := filepath.Join(b.s.dir("worker-custody", owner.CustodyID), "owner-release-ready.json")
+	if err := writeBlob(path, mustWorkerJSON(ready)); err != nil {
+		return err
+	}
+	var retained workerOwnerReleaseReady
+	if readAuthority(path, &retained) != nil || Digest(retained) != Digest(ready) {
+		return errors.New("ci.worker_owner_release_readback_invalid")
+	}
+	// A failed or interrupted record must never fall through into unlinking.
+	return b.requireDrainCustody(ctx)
+}
diff --git a/internal/localci/worker_owner_release_inspect.go b/internal/localci/worker_owner_release_inspect.go
new file mode 100644
index 00000000..5467a0d6
--- /dev/null
+++ b/internal/localci/worker_owner_release_inspect.go
@@ -0,0 +1,109 @@
+package localci
+
+import (
+	"bytes"
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+type WorkerOwnerReleaseObservation struct {
+	Schema    string `json:"schema"`
+	PlanID    string `json:"plan_id"`
+	CustodyID string `json:"custody_id"`
+	State     string `json:"state"`
+	Reason    string `json:"reason,omitempty"`
+}
+
+// InspectWorkerOwnerRelease observes one explicitly selected generation. It does
+// not reserve, load credentials, contact the provider or reconstruct a success
+// receipt. OWNER_ABSENT is a bounded filesystem observation, not proof of how or
+// when removal happened, or authority to admit replacement work.
+func (s Store) InspectWorkerOwnerRelease(ctx context.Context, id, custodyID string) (WorkerOwnerReleaseObservation, error) {
+	out := WorkerOwnerReleaseObservation{Schema: "zeo.worker-owner-release-observation/v1", PlanID: id, CustodyID: custodyID, State: "UNKNOWN"}
+	if !namePattern.MatchString(id) || !digestPattern.MatchString(custodyID) {
+		return out, errors.New("ci.worker_release_observation_options_invalid")
+	}
+	unknown := func(reason string) (WorkerOwnerReleaseObservation, error) {
+		out.State = "UNKNOWN"
+		out.Reason = reason
+		return out, nil
+	}
+	if err := ctx.Err(); err != nil {
+		return out, err
+	}
+	p, err := s.WorkerPolicy(id)
+	if err != nil {
+		return unknown("policy_unavailable")
+	}
+	dir := s.dir("worker-custody", custodyID)
+	for _, path := range []string{s.Root, s.dir(), s.dir("worker-custody"), dir, p.Storage.ColimaHome} {
+		if seatprofile.ValidatePrivateDirectory(path) != nil {
+			return unknown("storage_unavailable")
+		}
+	}
+	path := filepath.Join(dir, "owner-release-ready.json")
+	read := func(path string) ([]byte, bool, error) {
+		raw, err := readBlob(path, 16384)
+		if errors.Is(err, os.ErrNotExist) {
+			return nil, true, nil
+		}
+		return raw, false, err
+	}
+	raw, missing, err := read(path)
+	if err != nil {
+		return unknown("release_record_unavailable")
+	}
+	var ready workerOwnerReleaseReady
+	if !missing {
+		if authorityjson.Decode(raw, &ready) != nil || ready.Schema != "zeo.worker-owner-release-ready/v1" || ready.Owner.Schema != "zeo.worker-admission-owner/v2" || ready.Owner.CustodyID != custodyID || !ready.Owner.matchesPolicy(s.Root, Digest(p)) {
+			return unknown("release_record_invalid")
+		}
+		if target := ready.ReconciliationTarget; target != nil && (target.PreviousPolicyDigest != Digest(p) || !digestPattern.MatchString(target.IncomingPolicyDigest)) {
+			return unknown("release_target_invalid")
+		}
+	}
+	ownerPath := filepath.Join(p.Storage.ColimaHome, workerOwnerName)
+	ownerRaw, absent, err := read(ownerPath)
+	if err != nil {
+		return unknown("owner_unavailable")
+	}
+	var owner workerOwner
+	if !absent {
+		if authorityjson.Decode(ownerRaw, &owner) != nil || !filepath.IsAbs(owner.Root) || filepath.Clean(owner.Root) != owner.Root || !digestPattern.MatchString(owner.PolicyDigest) || !owner.matchesPolicy(owner.Root, owner.PolicyDigest) {
+			return unknown("owner_invalid")
+		}
+	}
+	// Re-read both documents and installed policy. This detects changes during
+	// inspection; it is deliberately not advertised as an atomic snapshot.
+	again, missingAgain, err := read(path)
+	if err != nil || missingAgain != missing || !bytes.Equal(again, raw) {
+		return unknown("release_record_changed")
+	}
+	again, absentAgain, err := read(ownerPath)
+	if err != nil || absentAgain != absent || !bytes.Equal(again, ownerRaw) {
+		return unknown("owner_changed")
+	}
+	current, err := s.WorkerPolicy(id)
+	if err != nil || Digest(current) != Digest(p) {
+		return unknown("policy_changed")
+	}
+	if err := ctx.Err(); err != nil {
+		return out, err
+	}
+	switch {
+	case missing:
+		out.State = "NO_RELEASE_RECORD"
+	case absent:
+		out.State = "RELEASE_READY_OWNER_ABSENT"
+	case owner == ready.Owner:
+		out.State = "RELEASE_READY_OWNER_RETAINED"
+	default:
+		out.State = "RELEASE_READY_OTHER_OWNER_PRESENT"
+	}
+	return out, nil
+}
diff --git a/internal/localci/worker_owner_release_inspect_test.go b/internal/localci/worker_owner_release_inspect_test.go
new file mode 100644
index 00000000..6c9e8eb1
--- /dev/null
+++ b/internal/localci/worker_owner_release_inspect_test.go
@@ -0,0 +1,80 @@
+package localci
+
+import (
+	"bytes"
+	"context"
+	"os"
+	"strings"
+	"testing"
+)
+
+func TestWorkerOwnerReleaseInspectionNeverCompletesReconciliation(t *testing.T) {
+	for _, mode := range []string{"no-record", "ready", "removed", "other", "malformed-owner", "malformed-record"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, _ := transitionFixture(t, t.TempDir())
+			if err := s.InstallWorker(p); err != nil {
+				t.Fatal(err)
+			}
+			b := &hostWorker{s: s, p: p}
+			release, err := b.reserve(func() error { return nil })
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer release()
+			ctx := context.Background()
+			if err := b.Claim(ctx); err != nil {
+				t.Fatal(err)
+			}
+			owner := b.owner()
+			path := s.dir("worker-custody", owner.CustodyID, "owner-release-ready.json")
+			if mode != "no-record" {
+				if err := b.retainOwnerReleaseReady(ctx, owner); err != nil {
+					t.Fatal(err)
+				}
+			}
+			want := "RELEASE_READY_OWNER_RETAINED"
+			switch mode {
+			case "no-record":
+				want = "NO_RELEASE_RECORD"
+			case "removed":
+				if err := b.ReleaseOwnership(ctx); err != nil {
+					t.Fatal(err)
+				}
+				want = "RELEASE_READY_OWNER_ABSENT"
+			case "other":
+				other := owner
+				other.CustodyID = strings.Repeat("0", 64)
+				if other.CustodyID == owner.CustodyID {
+					other.CustodyID = strings.Repeat("1", 64)
+				}
+				if err := os.WriteFile(b.ownerPath(), mustWorkerJSON(other), 0600); err != nil {
+					t.Fatal(err)
+				}
+				want = "RELEASE_READY_OTHER_OWNER_PRESENT"
+			case "malformed-owner":
+				if err := os.WriteFile(b.ownerPath(), []byte("{}"), 0600); err != nil {
+					t.Fatal(err)
+				}
+				want = "UNKNOWN"
+			case "malformed-record":
+				if err := os.WriteFile(path, []byte("{}"), 0600); err != nil {
+					t.Fatal(err)
+				}
+				want = "UNKNOWN"
+			}
+			beforeOwner, beforeOwnerErr := os.ReadFile(b.ownerPath())
+			beforeRecord, beforeRecordErr := os.ReadFile(path)
+			for i := 0; i < 2; i++ {
+				out, err := s.InspectWorkerOwnerRelease(ctx, p.ID, owner.CustodyID)
+				if err != nil || out.State != want || out.CustodyID != owner.CustodyID {
+					t.Fatal(out, err)
+				}
+			}
+			afterOwner, afterOwnerErr := os.ReadFile(b.ownerPath())
+			afterRecord, afterRecordErr := os.ReadFile(path)
+			if !bytes.Equal(beforeOwner, afterOwner) || !bytes.Equal(beforeRecord, afterRecord) || (beforeOwnerErr == nil) != (afterOwnerErr == nil) || (beforeRecordErr == nil) != (afterRecordErr == nil) {
+				t.Fatal("inspection mutated retained evidence")
+			}
+		})
+	}
+}
diff --git a/internal/localci/worker_owner_release_test.go b/internal/localci/worker_owner_release_test.go
new file mode 100644
index 00000000..97a4ae50
--- /dev/null
+++ b/internal/localci/worker_owner_release_test.go
@@ -0,0 +1,56 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"os"
+	"testing"
+)
+
+func TestWorkerOwnerReleaseRetainsGenerationBeforeRemoval(t *testing.T) {
+	for _, mode := range []string{"release", "conflict", "canceled", "unreserved"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, _ := transitionFixture(t, t.TempDir())
+			b := &hostWorker{s: s, p: p}
+			ctx, cancel := context.WithCancel(context.Background())
+			defer cancel()
+			if mode != "unreserved" {
+				release, err := b.reserve(func() error { return nil })
+				if err != nil {
+					t.Fatal(err)
+				}
+				defer release()
+			}
+			if err := b.Claim(ctx); err != nil {
+				t.Fatal(err)
+			}
+			owner := b.owner()
+			path := s.dir("worker-custody", owner.CustodyID, "owner-release-ready.json")
+			if mode == "conflict" {
+				if err := os.WriteFile(path, []byte("{}"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if mode == "canceled" {
+				cancel()
+			}
+			err := b.ReleaseOwnership(ctx)
+			if mode != "release" {
+				if err == nil || ownerOf(t, b.ownerPath()) != owner {
+					t.Fatal("refusal lost owner", err)
+				}
+				return
+			}
+			if err != nil {
+				t.Fatal(err)
+			}
+			if _, err := os.Lstat(b.ownerPath()); !errors.Is(err, os.ErrNotExist) {
+				t.Fatal("owner retained", err)
+			}
+			var ready workerOwnerReleaseReady
+			if readAuthority(path, &ready) != nil || ready.Schema != "zeo.worker-owner-release-ready/v1" || ready.Owner != owner {
+				t.Fatal("removed owner lacks exact release record")
+			}
+		})
+	}
+}
diff --git a/internal/service/review_publication.go b/internal/service/review_publication.go
new file mode 100644
index 00000000..49078bed
--- /dev/null
+++ b/internal/service/review_publication.go
@@ -0,0 +1,72 @@
+package service
+
+import (
+	"context"
+	"reflect"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// publishRecordedReview is a coordinator-owned bridge, never an actor command.
+// It reads the selected result from the lifecycle/organization journals and
+// cannot generate findings or create a missing destination. The provider must
+// be inert until called, so a retained auth hold also fences credential access.
+func (c *Coordinator) publishRecordedReview(ctx context.Context, jobID, policyID string, provider delivery.ReviewCommentProvider) (delivery.ReviewPublicationResult, error) {
+	held := delivery.ReviewPublicationResult{State: "HELD"}
+	if c.lifecycle == nil || c.lifecycle.Store == nil || c.stopping.Load() || provider == nil {
+		return held, delivery.ErrReviewPublisherScope
+	}
+	material, err := c.lifecycle.Store.ReadReviewPublicationMaterial(jobID)
+	if err != nil {
+		return held, err
+	}
+	check := func(ctx context.Context) error {
+		if err := ctx.Err(); err != nil {
+			return err
+		}
+		if c.stopping.Load() {
+			return delivery.ErrReviewPublisherScope
+		}
+		current, err := c.lifecycle.Store.ReadReviewPublicationMaterial(jobID)
+		if err != nil || !reflect.DeepEqual(current, material) {
+			return delivery.ErrReviewPublisherScope
+		}
+		return nil
+	}
+	fenced := reviewMaterialProvider{provider: provider, check: check}
+	return (delivery.DeliveryAuthorityStore{Root: c.RuntimeRoot}).PublishReviewWithPolicy(ctx, policyID, material.OrganizationID, material.AttemptID, material.Findings, fenced)
+}
+
+// The outer delivery wrapper checks installed policy and exact request shape;
+// this inner boundary rechecks canonical selected evidence before every method.
+// Neither wrapper claims a distributed atomic snapshot with the provider.
+type reviewMaterialProvider struct {
+	provider delivery.ReviewCommentProvider
+	check    func(context.Context) error
+}
+
+func (p reviewMaterialProvider) Current(ctx context.Context, input reviewartifact.Input) (bool, error) {
+	if err := p.check(ctx); err != nil {
+		return false, err
+	}
+	return p.provider.Current(ctx, input)
+}
+func (p reviewMaterialProvider) Find(ctx context.Context, repository string, pull int, marker string) ([]delivery.ReviewComment, error) {
+	if err := p.check(ctx); err != nil {
+		return nil, err
+	}
+	return p.provider.Find(ctx, repository, pull, marker)
+}
+func (p reviewMaterialProvider) Read(ctx context.Context, repository string, id int64) (delivery.ReviewComment, error) {
+	if err := p.check(ctx); err != nil {
+		return delivery.ReviewComment{}, err
+	}
+	return p.provider.Read(ctx, repository, id)
+}
+func (p reviewMaterialProvider) Create(ctx context.Context, repository string, pull int, body string) (delivery.ReviewComment, error) {
+	if err := p.check(ctx); err != nil {
+		return delivery.ReviewComment{}, err
+	}
+	return p.provider.Create(ctx, repository, pull, body)
+}
diff --git a/internal/service/review_publication_test.go b/internal/service/review_publication_test.go
new file mode 100644
index 00000000..ad45d8da
--- /dev/null
+++ b/internal/service/review_publication_test.go
@@ -0,0 +1,79 @@
+package service
+
+import (
+	"context"
+	"errors"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+type materialProviderProbe struct{ calls int }
+
+func (p *materialProviderProbe) Current(context.Context, reviewartifact.Input) (bool, error) {
+	p.calls++
+	return true, nil
+}
+func (p *materialProviderProbe) Find(context.Context, string, int, string) ([]delivery.ReviewComment, error) {
+	p.calls++
+	return nil, nil
+}
+func (p *materialProviderProbe) Read(context.Context, string, int64) (delivery.ReviewComment, error) {
+	p.calls++
+	return delivery.ReviewComment{}, nil
+}
+func (p *materialProviderProbe) Create(context.Context, string, int, string) (delivery.ReviewComment, error) {
+	p.calls++
+	return delivery.ReviewComment{}, nil
+}
+
+func TestReviewMaterialChangeFencesEveryProviderOperation(t *testing.T) {
+	ctx := context.Background()
+	for _, operation := range []string{"current", "find", "read", "create"} {
+		t.Run(operation, func(t *testing.T) {
+			probe := &materialProviderProbe{}
+			allowed := true
+			checks := 0
+			p := reviewMaterialProvider{provider: probe, check: func(context.Context) error {
+				checks++
+				if !allowed {
+					return delivery.ErrReviewPublisherScope
+				}
+				return nil
+			}}
+			call := func() error {
+				switch operation {
+				case "current":
+					_, err := p.Current(ctx, reviewartifact.Input{})
+					return err
+				case "find":
+					_, err := p.Find(ctx, "owner/repo", 1, "marker")
+					return err
+				case "read":
+					_, err := p.Read(ctx, "owner/repo", 1)
+					return err
+				default:
+					_, err := p.Create(ctx, "owner/repo", 1, "body")
+					return err
+				}
+			}
+			if err := call(); err != nil || probe.calls != 1 {
+				t.Fatal(err, probe.calls)
+			}
+			allowed = false
+			if err := call(); !errors.Is(err, delivery.ErrReviewPublisherScope) || probe.calls != 1 || checks != 2 {
+				t.Fatal("changed material reached provider", err, probe.calls, checks)
+			}
+		})
+	}
+}
+
+func TestReviewPublicationWithoutLifecycleCannotReachProvider(t *testing.T) {
+	c := &Coordinator{}
+	p := &materialProviderProbe{}
+	out, err := c.publishRecordedReview(context.Background(), "job", "policy", p)
+	if err == nil || out.State != "HELD" || p.calls != 0 {
+		t.Fatal(out, err, p.calls)
+	}
+}
```
