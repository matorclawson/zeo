# Issues 717 / 719: overnight preparation checkpoint 2

Status: PREPARED SOURCE ONLY; UNQUALIFIED. This is not a deployment, gate receipt,
act-9 completion, App attestation, or approval claim.

Operator asked to continue unsupervised and implement both issues. Reserved
operational actions still follow ruling 5754861521. No new venue execution,
controller retry/start, worker reload/relocation, owner/Keychain/ruleset write,
bootstrap revocation, or DuckTyper change was performed in this preparation.

Source: rodriveracom/zero-employee, local branch
codex/ci-review-reliability-20260921, based on main 9ed71c3e.
This packet contains the exact subsequent patch after checkpoint-1 head
1d25f96a through the head printed below. It is self-contained for source review.
Checkpoint 1 is retained at issue comment 5755145361 and the release asset
issue-717-719-overnight-preparation-20260921-v1.md.

New slices: F22 inert launchd generator; strict authority JSON decoding;
A4 typed informational findings/synthesis/dispositions in the existing journal;
A1 exact-input exclusive review claims; A2 durable intent/readback publication
protocol plus bounded GitHub HTTP adapter; F15/N12 read-only cross-root home and
port inventory. Scope and explicit remaining work are in the embedded document.

Validation: gofmt and normal static commit checks only. No candidate build or
behavioral test was run, no source pushed, no new binary installed. Fixtures are
prepared, not claimed passing. Production review bridge, admission/execution,
credential containment, publication sweep/retry, full lifecycle projection,
resource/usage accounting, panel/repair loops, host-wide port enforcement,
C1 custody-preserving drain and the other accepted program items remain.

Qualification plan ci-review-ed1e4b96-v1 was installed CONFIGURED and source
request 6a90d66d9a34977e0a8a10d6bd5ce37b2fa834f013fee3a7ce9c2172ed28d3a4
was frozen, but not dispatched. That request covers ed1e4b96 only, not this head.
Named existing-zeoci execution delegation is pending operator response; a fresh
request including all later packages will be needed. Host capacity must be
checked again before qualification.

No new live attestation is asserted for PR132. Last retained provider pipeline56
passed at 6a67eaf6; controller remained held on source observation changed. The
old PR132 head's App attestation does not transfer. Act9 Go rehearsal passed,
but live marker was absent and live revocation was not run.

## Exact source head and commits

```
23fc8e519c9d3df2d4c533e3cb5b8ac85c63d066
a383954e6d1348cd01a99bc4a1bc65a72a18d8a4 Prepare pinned worker launchd artifacts with standard scheduling
ed1e4b966abb79238e9f5035f60ed37fcccbf607 Reject ambiguous authority JSON at installation and policy use
fb1c1653db2eba1e5adb63df113d1f5daab6b06a Retain exact-input informational review findings in the existing work journal
b7cb5e614ea6f9eb7407871c9cfd6f56263a7e76 Recheck review writer expiry under the existing binding fence
fac3337e8de0150799942acf4559d3bf1ea35022 Claim exact-input review attempts through existing work authority and locks
79f2f1c0b846e6c2bd7dd50bd78fa8aac1312d43 Reconcile informational review publication through the existing effect journal
e0e619af6ac67438e9fc9bd1df04d943bb068135 Add bounded GitHub adapter for informational review comment reconciliation
23fc8e519c9d3df2d4c533e3cb5b8ac85c63d066 Expose read-only cross-root worker home and port conflict inventory
```

## Scope and remaining work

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

## Exact patch since checkpoint 1

````diff
diff --git a/cmd/zeo/ci_local.go b/cmd/zeo/ci_local.go
index 1217a1b..2f8cbf3 100644
--- a/cmd/zeo/ci_local.go
+++ b/cmd/zeo/ci_local.go
@@ -8,6 +8,7 @@ import (
 	"os"
 	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
 )
@@ -53,7 +54,7 @@ func localCICommand(args []string) error {
 	switch args[0] {
 	case "install":
 		var p localci.Plan
-		if err := readSingleJSON(*file, &p); err != nil {
+		if err := authorityjson.ReadFile(*file, &p); err != nil {
 			return err
 		}
 		err = store.Install(p)
diff --git a/cmd/zeo/ci_server.go b/cmd/zeo/ci_server.go
index 31312e9..ae19c80 100644
--- a/cmd/zeo/ci_server.go
+++ b/cmd/zeo/ci_server.go
@@ -9,6 +9,7 @@ import (
 	"syscall"
 	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
 )
 
@@ -38,7 +39,7 @@ func serverCICommand(args []string) error {
 	}
 	if args[0] == "install" {
 		var p delivery.ServerLifecyclePolicy
-		if err := readSingleJSON(*file, &p); err != nil {
+		if err := authorityjson.ReadFile(*file, &p); err != nil {
 			return err
 		}
 		if err := delivery.InstallServerLifecycle(*root, p); err != nil {
diff --git a/cmd/zeo/ci_worker.go b/cmd/zeo/ci_worker.go
index 0a977f2..e3b56d1 100644
--- a/cmd/zeo/ci_worker.go
+++ b/cmd/zeo/ci_worker.go
@@ -8,18 +8,28 @@ import (
 	"os/signal"
 	"syscall"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
 )
 
 func workerCICommand(args []string) error {
 	if len(args) == 0 {
-		return errors.New("usage: zeo ci worker <install|serve|reconcile|transition> --runtime-root ROOT --plan ID")
+		return errors.New("usage: zeo ci worker <install|inventory|launchd|serve|reconcile|transition> --runtime-root ROOT --plan ID")
 	}
 	f := flag.NewFlagSet("ci worker", flag.ContinueOnError)
 	root := f.String("runtime-root", "", "private host runtime root")
+	var inventoryRoots []string
+	f.Func("inventory-root", "inventory: additional private runtime root (repeatable)", func(value string) error {
+		inventoryRoots = append(inventoryRoots, value)
+		return nil
+	})
 	id := f.String("plan", "", "installed worker policy ID")
 	next := f.String("next", "", "transition: already-installed incoming worker policy ID")
 	file := f.String("file", "", "private worker policy for installation")
+	binaryPath := f.String("binary", "", "launchd: reviewed qualified executable path")
+	binaryHash := f.String("binary-sha256", "", "launchd: reviewed executable SHA256")
+	homeDirectory := f.String("home-directory", "", "launchd: operator home directory")
 	migrateLabels := f.Bool("migrate-labels", false, "transition: atomically migrate the pinned guest labels and authenticate while paused")
 	restingExit := f.Bool("resting-exit", false, "serve: report BLOCKED and exit normally so a service manager does not retry a missing prerequisite")
 	if err := f.Parse(args[1:]); err != nil {
@@ -28,6 +38,12 @@ func workerCICommand(args []string) error {
 	if f.NArg() != 0 || *root == "" {
 		return errors.New("ci.worker_options_invalid")
 	}
+	if len(inventoryRoots) > 0 && args[0] != "inventory" {
+		return errors.New("ci.worker_options_invalid")
+	}
+	if args[0] != "launchd" && (*binaryPath != "" || *binaryHash != "" || *homeDirectory != "") {
+		return errors.New("ci.worker_options_invalid")
+	}
 	if (*restingExit && args[0] != "serve") || (*migrateLabels && args[0] != "transition") {
 		return errors.New("ci.worker_options_invalid")
 	}
@@ -38,9 +54,24 @@ func workerCICommand(args []string) error {
 	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
 	defer cancel()
 	switch args[0] {
+	case "inventory":
+		if *id != "" || *file != "" {
+			return errors.New("ci.worker_options_invalid")
+		}
+		report, err := localci.InspectWorkerInventory(append([]string{*root}, inventoryRoots...))
+		if err != nil {
+			return err
+		}
+		return writeBufferedJSON(report)
+	case "launchd":
+		prepared, err := s.PrepareWorkerLaunchd(*id, seatprofile.FileReference{Path: *binaryPath, SHA256: *binaryHash}, *homeDirectory)
+		if err != nil {
+			return err
+		}
+		return writeBufferedJSON(prepared)
 	case "install":
 		var p localci.WorkerPolicy
-		if err := readSingleJSON(*file, &p); err != nil {
+		if err := authorityjson.ReadFile(*file, &p); err != nil {
 			return err
 		}
 		if err := s.InstallWorker(p); err != nil {
diff --git a/cmd/zeo/delivery_policy.go b/cmd/zeo/delivery_policy.go
index 021346c..22ba516 100644
--- a/cmd/zeo/delivery_policy.go
+++ b/cmd/zeo/delivery_policy.go
@@ -6,6 +6,7 @@ import (
 	"flag"
 	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
 )
 
@@ -31,7 +32,7 @@ func deliveryPolicyCommand(args []string) error {
 			return errors.New("policy install requires --file")
 		}
 		var p delivery.DeliveryPolicy
-		if err := readSingleJSON(*file, &p); err != nil {
+		if err := authorityjson.ReadFile(*file, &p); err != nil {
 			return err
 		}
 		if err := store.Install(p); err != nil {
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index f8717db..03bcfc6 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -65,6 +65,69 @@ processes so the test retains its exact ownership digest across crashes.
 These additional behavioral tests are prepared but have not run in an isolated
 venue. Only source formatting and commit-hook checks have passed.
 
+F-22 now has an inert `zeo ci worker launchd` preparation command. Given an
+installed policy, reviewed executable path/hash, and explicit operator home, it
+returns deterministic plist bytes and policy/executable/plist pins. Scheduling
+is Standard with LowPriorityIO false; the environment is explicit; per-policy
+logs live under the runtime root. XML escaping preserves literal path bytes.
+The command neither writes nor bootstraps a service. The reviewed install path
+must create the returned private log directory, retain the manifest, verify the
+executable's qualification and perform independently observed activation. A
+matching binary hash alone is never advertised as qualification.
+
+The initial A7 parsing slice uses one bounded authority decoder for local CI
+plans, worker policies, publisher policies and controller policies at CLI
+installation and installed-policy use. It rejects unknown fields, trailing
+JSON, invalid UTF-8, excessive nesting, and duplicate keys including Unicode
+case-fold aliases. Case-distinct keys in authority maps are deliberately refused
+too. Refusals contain a fixed code, never candidate document contents. This is
+parsing hardening only; credential-free review containment and adversarial
+nested-tool tests remain outstanding.
+
+The A4 data slice adds informational findings and synthesis types separate from
+governance review evidence. Findings bind repository/PR/head/base/policy/role,
+model and prompt identity; enforce bounded problem/fix/location/evidence fields;
+and preserve unavailable/partial outcomes. Synthesis retains every member
+digest, refuses to hide partial or failing members, and records disagreement.
+Dispositions must cover every finding with evidence and cannot rewrite it.
+
+Review inputs can be attached to an existing organization attempt. Recording
+findings resolves canonical packet/session/attempt bytes, validates the current
+seat, and uses existing binding and ownership locks around the immutable work
+journal write. Reads verify canonical content identity and the original input
+without requiring a live provider or current seat ownership. This introduces no
+second database or approval authority. A4 runtime socket/UI routing, automatic
+seat disposition work, and admitted inference execution still remain; this
+slice does not invoke a model or attest that a model-supplied evidence reference
+proves its claim. All behavioral tests remain unexecuted pending qualification.
+
+The first A1 store slice adds explicit review admission to existing work packets
+and exclusive exact-input/generation claims to existing attempts. The input key
+includes head, comparison base, review policy, admitted role, model and prompt.
+Claims resolve canonical sessions, scope, current binding and ownership; they
+serialize through the existing locks and immutable journal. Generic attempt
+creation cannot bypass the reserved review-claim path. Duplicate calls return
+EXISTING, including after a post-claim process crash. New generations require
+explicit lineage; source changes retain the prior record and fail the exact
+eligibility predicate for the old input. A queued claim is not permission to
+execute inference: runtime execution/publication outcomes, resource admission,
+reconciliation and bridge wiring remain separate outstanding work. Prepared
+tests cover real-process exclusive claims and a crash followed by observation.
+
+The A2 protocol slice extends the existing delivery effect journal and
+cross-process publication lock. A review comment intent precedes POST. Recovery
+requires the expected App and user, exact marker/body, independent comment
+readback and a unique fresh lookup before acknowledgement. A lost response may
+be acknowledged later without another POST; absent evidence after durable
+intent remains HELD. Body/publisher changes cannot acquire a new effect identity
+for the same artifact. Authentication and scope failures persist a hold. A
+comment observed after source movement is retained as SUPERSEDED, never current
+approval or App-check success. Fixtures cover lost replies, post-intent crashes,
+duplicate/forged comments, competing posters, stale sources and authentication
+pauses. The production comment adapter, sweep scheduling, socket routing and
+explicit authorized retry path are still outstanding; this protocol has not
+published any live review comment or invoked any model.
+
 ## Remaining program
 
 717 also requires act-9 Go revocation preparation/rehearsal and independently
@@ -85,3 +148,38 @@ The ledger must reuse the existing runtime store and socket authority, preserve
 content-addressed records offline, enforce seat lanes, and treat GitHub as a
 reconciled projection. No informational finding substitutes for independent
 approval, a signed gate receipt, or merge authority.
+
+## A2 GitHub adapter preparation
+
+The transaction-scoped GitHub comment adapter now supplies bounded TLS-only
+HTTP operations for the effect protocol. It preserves `performed_via_github_app`
+and user IDs, validates the comment's `issue_url` association, refuses redirects,
+checks all bounded pages for duplicate identities and incomplete pagination, and
+never retries a POST. Authentication/scope errors feed the existing durable hold.
+The runtime must supply a canonical exact-input observer; mutable GitHub base
+metadata alone is not review-policy or comparison-base authority. Missing runtime
+observer refuses new publication. Credential acquisition, production bridge and
+sweep/retry scheduling remain unwired. Tests include HTTP readback/reconciliation,
+multiple pages, forged App identity, wrong-issue association, malformed history,
+source-policy changes and authentication pause. They have not been executed.
+
+Provider contract references: [GitHub issue comment API](https://docs.github.com/en/rest/issues/comments)
+and [GitHub OpenAPI issue-comment schema](https://github.com/github/rest-api-description/blob/main/descriptions/api.github.com/api.github.com.json).
+The schema makes the App field optional/nullable; absent App identity cannot
+acknowledge this runtime's authenticated publication effect.
+
+## F15 / N12 inventory preparation
+
+`zeo ci worker inventory --runtime-root ROOT --inventory-root OTHER` reads the
+explicitly supplied private runtime roots and reports policy pins, shared
+ColimaHome identity conflicts and overlapping host proxy/control ports. Roots
+are sorted/deduplicated; two snapshots must agree; malformed or unsafe entries
+refuse the report. Historical policies for the same root/venue/provider/agent
+are identified as requiring exclusive port reuse, not silently counted as safe
+concurrent workers. The report reads neither credentials nor owner files and
+performs no provider call, port bind or activation. It states its limited root
+coverage and informational authority. This addresses the requested visibility;
+N12's atomic host-wide reservation registry and admission enforcement remain
+outstanding. New fixtures cover cross-root/swapped-port conflicts, provider
+identity, historical reuse, unsafe files and an unchanged empty root. No tests
+were executed and the inventory command has not been run from candidate code.
diff --git a/internal/authorityjson/decode.go b/internal/authorityjson/decode.go
new file mode 100644
index 0000000..d89740b
--- /dev/null
+++ b/internal/authorityjson/decode.go
@@ -0,0 +1,124 @@
+// Package authorityjson rejects ambiguous authority documents before decoding
+// them into policy types. It does not validate the authority's semantic scope.
+package authorityjson
+
+import (
+	"bytes"
+	"encoding/json"
+	"errors"
+	"io"
+	"os"
+	"strings"
+	"unicode"
+	"unicode/utf8"
+)
+
+const MaxBytes = 1 << 20
+
+var ErrInvalid = errors.New("authority.json_invalid")
+
+func ReadFile(path string, target any) error {
+	f, err := os.Open(path)
+	if err != nil {
+		return ErrInvalid
+	}
+	defer f.Close()
+	b, err := io.ReadAll(io.LimitReader(f, MaxBytes+1))
+	if err != nil {
+		return ErrInvalid
+	}
+	return Decode(b, target)
+}
+
+// Decode accepts one object, rejects duplicate (including case-fold alias)
+// keys at every nesting level, rejects unknown typed fields, and never returns
+// source text in an error. Case-distinct map keys are deliberately refused in
+// authority documents too: review and execution must have one interpretation.
+func Decode(b []byte, target any) error {
+	trimmed := bytes.TrimSpace(b)
+	if len(b) > MaxBytes || len(trimmed) == 0 || trimmed[0] != '{' || !utf8.Valid(b) {
+		return ErrInvalid
+	}
+	scan := json.NewDecoder(bytes.NewReader(b))
+	scan.UseNumber()
+	if walk(scan, 0) != nil {
+		return ErrInvalid
+	}
+	if _, err := scan.Token(); err != io.EOF {
+		return ErrInvalid
+	}
+	d := json.NewDecoder(bytes.NewReader(b))
+	d.DisallowUnknownFields()
+	if d.Decode(target) != nil {
+		return ErrInvalid
+	}
+	if d.Decode(new(any)) != io.EOF {
+		return ErrInvalid
+	}
+	return nil
+}
+
+func foldKey(key string) string {
+	return strings.Map(func(r rune) rune {
+		minimum := r
+		for next := unicode.SimpleFold(r); next != r; next = unicode.SimpleFold(next) {
+			if next < minimum {
+				minimum = next
+			}
+		}
+		return minimum
+	}, key)
+}
+
+func walk(d *json.Decoder, depth int) error {
+	if depth > 64 {
+		return ErrInvalid
+	}
+	token, err := d.Token()
+	if err != nil {
+		return ErrInvalid
+	}
+	delim, ok := token.(json.Delim)
+	if !ok {
+		return nil
+	}
+	switch delim {
+	case '{':
+		seen := map[string]bool{}
+		for d.More() {
+			token, err := d.Token()
+			if err != nil {
+				return ErrInvalid
+			}
+			key, ok := token.(string)
+			if !ok {
+				return ErrInvalid
+			}
+			folded := foldKey(key)
+			if seen[folded] {
+				return ErrInvalid
+			}
+			seen[folded] = true
+			if err := walk(d, depth+1); err != nil {
+				return err
+			}
+		}
+		end, err := d.Token()
+		if err != nil || end != json.Delim('}') {
+			return ErrInvalid
+		}
+	case '[':
+		for d.More() {
+			if err := walk(d, depth+1); err != nil {
+				return err
+			}
+		}
+		end, err := d.Token()
+		if err != nil || end != json.Delim(']') {
+			return ErrInvalid
+		}
+	default:
+		return ErrInvalid
+	}
+	return nil
+}
diff --git a/internal/authorityjson/decode_test.go b/internal/authorityjson/decode_test.go
new file mode 100644
index 0000000..c7335fd
--- /dev/null
+++ b/internal/authorityjson/decode_test.go
@@ -0,0 +1,44 @@
+package authorityjson
+
+import (
+	"strings"
+	"testing"
+)
+
+type fixture struct {
+	ID     string `json:"id"`
+	Scope  string `json:"scope"`
+	Nested struct {
+		Enabled bool `json:"enabled"`
+	} `json:"nested"`
+}
+
+func TestAuthorityDecoderRefusesAmbiguousAndMalformedDocuments(t *testing.T) {
+	for _, raw := range []string{
+		`{"id":"first","id":"second"}`,
+		`{"id":"first","ID":"second"}`,
+		`{"scope":"first","ſcope":"second"}`,
+		`{"nested":{"enabled":true,"enabled":false}}`,
+		`{"id":"private-secret","unknown":"private-secret"}`,
+		`{"id":"first"} {"id":"second"}`,
+		`null`, `[]`, `{"id":false}`, `{"id":"unterminated}`,
+		"{\"id\":\"\xff\"}",
+		strings.Repeat(" ", MaxBytes) + `{}`,
+		`{"nested":` + strings.Repeat("[", 70) + `0` + strings.Repeat("]", 70) + `}`,
+	} {
+		var out fixture
+		if err := Decode([]byte(raw), &out); err != ErrInvalid {
+			t.Fatalf("expected fixed refusal, got %v", err)
+		}
+	}
+}
+
+func TestAuthorityDecoderAcceptsOneUnambiguousTypedObject(t *testing.T) {
+	var out fixture
+	if err := Decode([]byte(" \n"+`{"id":"admitted","scope":"ci","nested":{"enabled":true}}`+"\n"), &out); err != nil {
+		t.Fatal(err)
+	}
+	if out.ID != "admitted" || !out.Nested.Enabled {
+		t.Fatal("lost policy value")
+	}
+}
diff --git a/internal/delivery/authority_store.go b/internal/delivery/authority_store.go
index a559eee..1356426 100644
--- a/internal/delivery/authority_store.go
+++ b/internal/delivery/authority_store.go
@@ -11,6 +11,7 @@ import (
 	"strings"
 	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/runtimecutover"
 )
 
@@ -124,7 +125,7 @@ func (s DeliveryAuthorityStore) Policy(id string) (DeliveryPolicy, error) {
 	} else if !errors.Is(err, os.ErrNotExist) {
 		return p, err
 	}
-	if err := readEffectJSON(s.path("policies", id+".json"), &p); err != nil {
+	if err := authorityjson.ReadFile(s.path("policies", id+".json"), &p); err != nil {
 		return p, errors.New("delivery.policy_unavailable")
 	}
 	if p.ID != id || p.Validate() != nil {
diff --git a/internal/delivery/review_github.go b/internal/delivery/review_github.go
new file mode 100644
index 0000000..4823d81
--- /dev/null
+++ b/internal/delivery/review_github.go
@@ -0,0 +1,252 @@
+package delivery
+
+import (
+	"bytes"
+	"context"
+	"encoding/json"
+	"errors"
+	"io"
+	"net/http"
+	"net/url"
+	"strconv"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// GitHubReviewComments is a transaction-scoped runtime adapter. The caller
+// supplies an already down-scoped App client and a canonical input observer.
+// Neither construction nor Current opens credentials. ObserveCurrent must
+// resolve admitted policy and exact source, including the comparison base;
+// GitHub's mutable base.sha alone cannot establish that authority.
+type GitHubReviewComments struct {
+	Client         GitHubAppClient
+	ObserveCurrent func(context.Context, reviewartifact.Input) (bool, error)
+}
+
+type githubInformationalComment struct {
+	ID       int64  `json:"id"`
+	IssueURL string `json:"issue_url"`
+	Body     string `json:"body"`
+	User     struct {
+		ID int64 `json:"id"`
+	} `json:"user"`
+	App *struct {
+		ID int64 `json:"id"`
+	} `json:"performed_via_github_app"`
+}
+
+func (p GitHubReviewComments) scope(repository string) error {
+	// Use Input's repository grammar without accepting path/query escapes.
+	parts := strings.Split(repository, "/")
+	if len(parts) != 2 || repository != p.Client.Repository {
+		return ErrReviewPublisherScope
+	}
+	for _, part := range parts {
+		if part == "" || part == "." || part == ".." {
+			return ErrReviewPublisherScope
+		}
+		for _, r := range part {
+			if !(r >= 'a' && r <= 'z' || r >= 'A' && r <= 'Z' || r >= '0' && r <= '9' || r == '-' || r == '_' || r == '.') {
+				return ErrReviewPublisherScope
+			}
+		}
+	}
+	return nil
+}
+
+func (p GitHubReviewComments) Current(ctx context.Context, input reviewartifact.Input) (bool, error) {
+	if err := p.scope(input.Repository); err != nil {
+		return false, err
+	}
+	if input.Validate() != nil || p.ObserveCurrent == nil {
+		return false, errors.New("review.current_observer_missing_or_invalid")
+	}
+	current, err := p.ObserveCurrent(ctx, input)
+	if err != nil {
+		if errors.Is(err, ErrReviewPublisherAuth) {
+			return false, ErrReviewPublisherAuth
+		}
+		if errors.Is(err, ErrReviewPublisherScope) {
+			return false, ErrReviewPublisherScope
+		}
+		return false, errors.New("review.current_observation_failed")
+	}
+	return current, nil
+}
+
+// request deliberately does not follow redirects or replay transport failures.
+// A bounded response and fixed errors keep provider bodies/credentials out of
+// runtime diagnostics. The transaction journal decides whether a write became
+// unknown; this adapter never retries it.
+func (p GitHubReviewComments) request(ctx context.Context, method, path string, body any, target any) (http.Header, error) {
+	base, err := url.Parse(strings.TrimRight(p.Client.BaseURL, "/"))
+	if err != nil || base.Scheme != "https" || base.Host == "" || base.User != nil || base.RawQuery != "" || base.Fragment != "" || p.Client.AppID < 1 || strings.TrimSpace(p.Client.Token) == "" {
+		return nil, errors.New("review.publisher_client_invalid")
+	}
+	var reader io.Reader
+	if body != nil {
+		raw, err := json.Marshal(body)
+		if err != nil {
+			return nil, errors.New("review.publisher_request_invalid")
+		}
+		reader = bytes.NewReader(raw)
+	}
+	ctx, cancel := context.WithTimeout(ctx, 15*time.Second)
+	defer cancel()
+	req, err := http.NewRequestWithContext(ctx, method, strings.TrimRight(p.Client.BaseURL, "/")+path, reader)
+	if err != nil {
+		return nil, errors.New("review.publisher_request_invalid")
+	}
+	req.Header.Set("Accept", "application/vnd.github+json")
+	req.Header.Set("Authorization", "Bearer "+p.Client.Token)
+	req.Header.Set("X-GitHub-Api-Version", "2022-11-28")
+	if body != nil {
+		req.Header.Set("Content-Type", "application/json")
+	}
+	client := http.Client{Timeout: 15 * time.Second}
+	if p.Client.HTTPClient != nil {
+		client = *p.Client.HTTPClient
+	}
+	client.CheckRedirect = func(*http.Request, []*http.Request) error { return http.ErrUseLastResponse }
+	response, err := client.Do(req)
+	if err != nil {
+		return nil, errors.New("review.publisher_transport_failed")
+	}
+	defer response.Body.Close()
+	switch response.StatusCode {
+	case http.StatusUnauthorized:
+		return nil, ErrReviewPublisherAuth
+	case http.StatusForbidden, http.StatusNotFound:
+		return nil, ErrReviewPublisherScope
+	case http.StatusTooManyRequests:
+		return nil, errors.New("review.publisher_rate_limited")
+	}
+	expected := http.StatusOK
+	if method == http.MethodPost {
+		expected = http.StatusCreated
+	}
+	if response.StatusCode != expected {
+		return nil, errors.New("review.publisher_http_refused")
+	}
+	const bound = 8 << 20
+	raw, err := io.ReadAll(io.LimitReader(response.Body, bound+1))
+	if err != nil || len(raw) > bound {
+		return nil, errors.New("review.publisher_response_invalid")
+	}
+	decoder := json.NewDecoder(bytes.NewReader(raw))
+	if decoder.Decode(target) != nil || decoder.Decode(new(any)) != io.EOF {
+		return nil, errors.New("review.publisher_response_invalid")
+	}
+	return response.Header, nil
+}
+
+func (p GitHubReviewComments) comment(repository string, raw githubInformationalComment) (ReviewComment, error) {
+	prefix := strings.TrimRight(p.Client.BaseURL, "/") + "/repos/" + repository + "/issues/"
+	if raw.ID < 1 || raw.User.ID < 1 || !strings.HasPrefix(raw.IssueURL, prefix) || len(raw.Body) > 65536 {
+		return ReviewComment{}, errors.New("review.publisher_comment_invalid")
+	}
+	number := strings.TrimPrefix(raw.IssueURL, prefix)
+	pull, err := strconv.Atoi(number)
+	if err != nil || pull < 1 || strconv.Itoa(pull) != number {
+		return ReviewComment{}, errors.New("review.publisher_comment_invalid")
+	}
+	result := ReviewComment{ID: raw.ID, Repository: repository, PullRequest: pull, UserID: raw.User.ID, Body: raw.Body}
+	// A user comment or another App is legitimate provider data, but cannot
+	// acknowledge our effect. Preserve its actual identity for the journal.
+	if raw.App != nil {
+		result.AppID = raw.App.ID
+	}
+	return result, nil
+}
+
+func (p GitHubReviewComments) Find(ctx context.Context, repository string, pull int, marker string) ([]ReviewComment, error) {
+	if err := p.scope(repository); err != nil {
+		return nil, err
+	}
+	if pull < 1 || marker == "" || len(marker) > 512 {
+		return nil, errors.New("review.publisher_lookup_invalid")
+	}
+	var matches []ReviewComment
+	seen := map[int64]bool{}
+	for page := 1; page <= 100; page++ {
+		var batch []githubInformationalComment
+		path := "/repos/" + repository + "/issues/" + strconv.Itoa(pull) + "/comments?per_page=100&page=" + strconv.Itoa(page)
+		header, err := p.request(ctx, http.MethodGet, path, nil, &batch)
+		if err != nil {
+			return nil, err
+		}
+		if batch == nil || len(batch) > 100 {
+			return nil, errors.New("review.publisher_pagination_invalid")
+		}
+		for _, raw := range batch {
+			comment, err := p.comment(repository, raw)
+			if err != nil {
+				return nil, err
+			}
+			if comment.PullRequest != pull || seen[comment.ID] {
+				return nil, errors.New("review.publisher_pagination_changed")
+			}
+			seen[comment.ID] = true
+			if strings.Contains(comment.Body, marker) {
+				matches = append(matches, comment)
+			}
+		}
+		if len(batch) < 100 {
+			// Do not mistake a short page with an advertised successor for complete
+			// history. Refuse rather than following a provider-controlled URL.
+			if strings.Contains(strings.Join(header.Values("Link"), ","), `rel="next"`) {
+				return nil, errors.New("review.publisher_pagination_incomplete")
+			}
+			return matches, nil
+		}
+	}
+	return nil, errors.New("review.publisher_pagination_incomplete")
+}
+
+func (p GitHubReviewComments) Create(ctx context.Context, repository string, pull int, body string) (ReviewComment, error) {
+	if err := p.scope(repository); err != nil {
+		return ReviewComment{}, err
+	}
+	if pull < 1 || strings.TrimSpace(body) == "" || len(body) > 65536 {
+		return ReviewComment{}, errors.New("review.publisher_request_invalid")
+	}
+	var raw githubInformationalComment
+	_, err := p.request(ctx, http.MethodPost, "/repos/"+repository+"/issues/"+strconv.Itoa(pull)+"/comments", map[string]string{"body": body}, &raw)
+	if err != nil {
+		return ReviewComment{}, err
+	}
+	comment, err := p.comment(repository, raw)
+	if err != nil {
+		return ReviewComment{}, err
+	}
+	if comment.PullRequest != pull {
+		return ReviewComment{}, errors.New("review.publisher_comment_invalid")
+	}
+	return comment, nil
+}
+
+func (p GitHubReviewComments) Read(ctx context.Context, repository string, id int64) (ReviewComment, error) {
+	if err := p.scope(repository); err != nil {
+		return ReviewComment{}, err
+	}
+	if id < 1 {
+		return ReviewComment{}, errors.New("review.publisher_request_invalid")
+	}
+	var raw githubInformationalComment
+	_, err := p.request(ctx, http.MethodGet, "/repos/"+repository+"/issues/comments/"+strconv.FormatInt(id, 10), nil, &raw)
+	if err != nil {
+		return ReviewComment{}, err
+	}
+	comment, err := p.comment(repository, raw)
+	if err != nil {
+		return ReviewComment{}, err
+	}
+	if comment.ID != id {
+		return ReviewComment{}, errors.New("review.publisher_comment_invalid")
+	}
+	return comment, nil
+}
+
+var _ ReviewCommentProvider = GitHubReviewComments{}
diff --git a/internal/delivery/review_github_test.go b/internal/delivery/review_github_test.go
new file mode 100644
index 0000000..345ce8f
--- /dev/null
+++ b/internal/delivery/review_github_test.go
@@ -0,0 +1,180 @@
+package delivery
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"net/http"
+	"net/http/httptest"
+	"strconv"
+	"strings"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func githubReviewFixture(t *testing.T, handler http.HandlerFunc) (GitHubReviewComments, *httptest.Server) {
+	t.Helper()
+	server := httptest.NewTLSServer(handler)
+	t.Cleanup(server.Close)
+	return GitHubReviewComments{Client: GitHubAppClient{BaseURL: server.URL, Token: "fixture-not-a-secret", AppID: 4796237, Repository: "owner/repo", HTTPClient: server.Client()}}, server
+}
+func githubReviewJSON(base string, id int64, pull int, body string, app int64) map[string]any {
+	return map[string]any{"id": id, "issue_url": fmt.Sprintf("%s/repos/owner/repo/issues/%d", base, pull), "body": body, "user": map[string]any{"id": 123}, "performed_via_github_app": map[string]any{"id": app}}
+}
+
+func TestGitHubReviewPublicationHTTPReadback(t *testing.T) {
+	store, intent := reviewPublicationFixture(t)
+	var saved map[string]any
+	posts, reads, lists := 0, 0, 0
+	var base string
+	adapter, server := githubReviewFixture(t, func(w http.ResponseWriter, r *http.Request) {
+		if r.Header.Get("Authorization") != "Bearer fixture-not-a-secret" {
+			t.Error("missing scoped client token")
+		}
+		switch {
+		case r.Method == http.MethodPost && r.URL.Path == "/repos/owner/repo/issues/132/comments":
+			posts++
+			var body struct {
+				Body string `json:"body"`
+			}
+			if json.NewDecoder(r.Body).Decode(&body) != nil {
+				t.Error("bad request body")
+			}
+			saved = githubReviewJSON(base, 41, 132, body.Body, 4796237)
+			w.WriteHeader(http.StatusCreated)
+			_ = json.NewEncoder(w).Encode(saved)
+		case r.Method == http.MethodGet && r.URL.Path == "/repos/owner/repo/issues/comments/41":
+			reads++
+			_ = json.NewEncoder(w).Encode(saved)
+		case r.Method == http.MethodGet && r.URL.Path == "/repos/owner/repo/issues/132/comments":
+			lists++
+			rows := []any{}
+			if saved != nil {
+				rows = append(rows, saved)
+			}
+			_ = json.NewEncoder(w).Encode(rows)
+		default:
+			t.Errorf("unexpected request %s %s", r.Method, r.URL)
+			w.WriteHeader(500)
+		}
+	})
+	base = server.URL
+	adapter.ObserveCurrent = func(_ context.Context, got reviewartifact.Input) (bool, error) { return got == intent.Input, nil }
+	for n := 0; n < 2; n++ {
+		result, err := store.PublishOrReconcileReview(context.Background(), intent, adapter)
+		if err != nil || result.State != "OBSERVED" || result.Receipt == nil || result.Receipt.CommentID != 41 {
+			t.Fatalf("result=%+v error=%v", result, err)
+		}
+	}
+	if posts != 1 || reads != 2 || lists != 4 {
+		t.Fatalf("posts=%d reads=%d lists=%d", posts, reads, lists)
+	}
+}
+
+func TestGitHubReviewPaginationPreservesPublisher(t *testing.T) {
+	var base string
+	pages := 0
+	adapter, server := githubReviewFixture(t, func(w http.ResponseWriter, r *http.Request) {
+		pages++
+		page, _ := strconv.Atoi(r.URL.Query().Get("page"))
+		rows := []any{}
+		if page == 1 {
+			for n := 1; n <= 100; n++ {
+				rows = append(rows, githubReviewJSON(base, int64(n), 132, "unrelated", 4796237))
+			}
+		} else if page == 2 {
+			rows = append(rows, githubReviewJSON(base, 101, 132, "marker", 99), githubReviewJSON(base, 102, 132, "marker", 4796237))
+		} else {
+			t.Errorf("unexpected page %d", page)
+		}
+		_ = json.NewEncoder(w).Encode(rows)
+	})
+	base = server.URL
+	found, err := adapter.Find(context.Background(), "owner/repo", 132, "marker")
+	if err != nil || pages != 2 || len(found) != 2 || found[0].AppID != 99 || found[1].AppID != 4796237 {
+		t.Fatalf("pages=%d found=%+v err=%v", pages, found, err)
+	}
+}
+
+func TestGitHubReviewRefusesPartialOrMalformedHistory(t *testing.T) {
+	for _, mode := range []string{"short-next", "duplicate", "wrong-issue", "trailing", "null"} {
+		t.Run(mode, func(t *testing.T) {
+			var base string
+			adapter, server := githubReviewFixture(t, func(w http.ResponseWriter, r *http.Request) {
+				rows := []any{githubReviewJSON(base, 1, 132, "marker", 4796237)}
+				switch mode {
+				case "short-next":
+					w.Header().Set("Link", `<https://other.example/comments?page=2>; rel="next"`)
+				case "duplicate":
+					rows = append(rows, rows[0])
+				case "wrong-issue":
+					rows[0] = githubReviewJSON(base, 1, 133, "marker", 4796237)
+				case "null":
+					_, _ = w.Write([]byte("null"))
+					return
+				}
+				_ = json.NewEncoder(w).Encode(rows)
+				if mode == "trailing" {
+					_, _ = w.Write([]byte(`{"extra":true}`))
+				}
+			})
+			base = server.URL
+			if _, err := adapter.Find(context.Background(), "owner/repo", 132, "marker"); err == nil {
+				t.Fatal("accepted incomplete or malformed history")
+			}
+		})
+	}
+}
+
+func TestGitHubReviewAuthHoldAndNoRedirect(t *testing.T) {
+	for _, status := range []int{401, 403, 404, 302} {
+		t.Run(strconv.Itoa(status), func(t *testing.T) {
+			calls := 0
+			adapter, _ := githubReviewFixture(t, func(w http.ResponseWriter, r *http.Request) {
+				calls++
+				w.Header().Set("Location", "https://example.invalid/credential-sink")
+				w.WriteHeader(status)
+				_, _ = w.Write([]byte("provider-sensitive-body"))
+			})
+			store, intent := reviewPublicationFixture(t)
+			for n := 0; n < 2; n++ {
+				_, err := store.PublishOrReconcileReview(context.Background(), intent, adapter)
+				if err == nil || strings.Contains(err.Error(), "sensitive") {
+					t.Fatalf("error %v", err)
+				}
+			}
+			expected := 1
+			if status == 302 {
+				expected = 2
+			} // read-only failures have no authentication hold
+			if calls != expected {
+				t.Fatalf("calls=%d expected=%d", calls, expected)
+			}
+		})
+	}
+}
+
+func TestGitHubReviewScopeAndCanonicalCurrent(t *testing.T) {
+	calls := 0
+	adapter, _ := githubReviewFixture(t, func(w http.ResponseWriter, r *http.Request) { calls++; w.WriteHeader(500) })
+	for _, repository := range []string{"other/repo", "owner/../repo", "owner/repo?x=1"} {
+		if _, err := adapter.Find(context.Background(), repository, 132, "marker"); !errors.Is(err, ErrReviewPublisherScope) {
+			t.Fatalf("scope error=%v", err)
+		}
+	}
+	_, intent := reviewPublicationFixture(t)
+	if _, err := adapter.Current(context.Background(), intent.Input); err == nil {
+		t.Fatal("missing runtime observer accepted")
+	}
+	adapter.ObserveCurrent = func(_ context.Context, got reviewartifact.Input) (bool, error) { return got == intent.Input, nil }
+	changed := intent.Input
+	changed.ReviewPolicyDigest = "sha256:" + strings.Repeat("0", 64)
+	if current, err := adapter.Current(context.Background(), changed); err != nil || current {
+		t.Fatalf("stale policy current=%v error=%v", current, err)
+	}
+	if calls != 0 {
+		t.Fatalf("unauthorized HTTP calls %d", calls)
+	}
+}
diff --git a/internal/delivery/review_publication.go b/internal/delivery/review_publication.go
new file mode 100644
index 0000000..0ae096f
--- /dev/null
+++ b/internal/delivery/review_publication.go
@@ -0,0 +1,277 @@
+package delivery
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"os"
+	"path/filepath"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+var ErrReviewPublisherAuth = errors.New("review.publisher_auth_refused")
+var ErrReviewPublisherScope = errors.New("review.publisher_scope_refused")
+var ErrReviewPublicationUnknown = errors.New("review.publication_requires_reconciliation")
+
+// ReviewPublicationIntent must be constructed from canonical admitted work by
+// the runtime bridge. It contains no credential and cannot authorize a review,
+// gate, or merge. Body is a bounded informational comment rendered by runtime.
+type ReviewPublicationIntent struct {
+	AttemptID             string               `json:"attempt_id"`
+	Input                 reviewartifact.Input `json:"input"`
+	ArtifactDigest        string               `json:"artifact_digest"`
+	PublisherPolicyDigest string               `json:"publisher_policy_digest"`
+	PublisherAppID        int64                `json:"publisher_app_id"`
+	PublisherUserID       int64                `json:"publisher_user_id"`
+	Body                  string               `json:"body"`
+}
+
+type ReviewComment struct {
+	ID          int64  `json:"id"`
+	Repository  string `json:"repository"`
+	PullRequest int    `json:"pull_request"`
+	AppID       int64  `json:"app_id"`
+	UserID      int64  `json:"user_id"`
+	Body        string `json:"body"`
+}
+
+// ReviewCommentProvider is implemented by the trusted runtime, not the model.
+// Find returns all marker matches or refuses incomplete pagination. Current
+// observes head, comparison base and admitted review policy. Constructors must
+// be inert: the persisted auth hold is checked before any method is invoked.
+type ReviewCommentProvider interface {
+	Current(context.Context, reviewartifact.Input) (bool, error)
+	Find(context.Context, string, int, string) ([]ReviewComment, error)
+	Create(context.Context, string, int, string) (ReviewComment, error)
+	Read(context.Context, string, int64) (ReviewComment, error)
+}
+
+type ReviewPublicationReceipt struct {
+	Schema          string    `json:"schema"`
+	EffectID        string    `json:"effect_id"`
+	CommentID       int64     `json:"comment_id"`
+	ArtifactDigest  string    `json:"artifact_digest"`
+	BodyDigest      string    `json:"body_digest"`
+	PublisherAppID  int64     `json:"publisher_app_id"`
+	PublisherUserID int64     `json:"publisher_user_id"`
+	ObservedAt      time.Time `json:"observed_at"`
+}
+type ReviewPublicationResult struct {
+	EffectID      string                    `json:"effect_id"`
+	State         string                    `json:"state"`
+	SourceCurrent bool                      `json:"source_current"`
+	Receipt       *ReviewPublicationReceipt `json:"receipt,omitempty"`
+}
+
+func (i ReviewPublicationIntent) validate() error {
+	if !authorityName(i.AttemptID) || len(i.AttemptID) > 200 || i.Input.Validate() != nil || !validDigest(i.ArtifactDigest) || !validDigest(i.PublisherPolicyDigest) || i.PublisherAppID < 1 || i.PublisherUserID < 1 || strings.TrimSpace(i.Body) == "" || len(i.Body) > 60000 || strings.ContainsRune(i.Body, '\x00') || strings.Contains(i.Body, "<!-- zeo-review:") {
+		return errors.New("review.publication_intent_invalid")
+	}
+	return nil
+}
+func (i ReviewPublicationIntent) key() string {
+	// A changed rendering or publisher cannot silently acquire a new effect ID
+	// for the same artifact. The retained intent then detects identity conflict.
+	return "review-comment-" + localci.Digest(struct {
+		AttemptID      string
+		Input          reviewartifact.Input
+		ArtifactDigest string
+	}{i.AttemptID, i.Input, i.ArtifactDigest})
+}
+func (i ReviewPublicationIntent) marker() string {
+	return "<!-- zeo-review:" + i.key() + " artifact=" + i.ArtifactDigest + " -->"
+}
+func (i ReviewPublicationIntent) body() string { return i.Body + "\n\n" + i.marker() }
+func (i ReviewPublicationIntent) matches(c ReviewComment) bool {
+	return c.ID > 0 && c.Repository == i.Input.Repository && c.PullRequest == i.Input.PullRequest && c.AppID == i.PublisherAppID && c.UserID == i.PublisherUserID && c.Body == i.body()
+}
+
+// PublishOrReconcileReview uses the existing effect journal and cross-process
+// publication lock. Once intent exists, absent provider evidence NEVER permits
+// another POST. A lost response is reconciled by authentic marker lookup and
+// an independent comment read; model execution is outside this protocol.
+func (s DeliveryEffectStore) PublishOrReconcileReview(ctx context.Context, intent ReviewPublicationIntent, provider ReviewCommentProvider) (ReviewPublicationResult, error) {
+	out := ReviewPublicationResult{State: "HELD"}
+	if err := intent.validate(); err != nil {
+		return out, err
+	}
+	if provider == nil {
+		return out, errors.New("review.publisher_missing")
+	}
+	key := intent.key()
+	out.EffectID = key
+	unlock, err := (localci.Store{Root: s.Root}).LockPublication(ctx, intent.Input.Repository, intent.Input.HeadSHA, key)
+	if err != nil {
+		return out, err
+	}
+	defer unlock()
+	dir, err := s.dir(key)
+	if err != nil {
+		return out, err
+	}
+	intentPath, ackPath, holdPath := filepath.Join(dir, "review-intent.json"), filepath.Join(dir, "review-observed.json"), filepath.Join(dir, "review-auth-held.json")
+	if _, err := os.Lstat(holdPath); err == nil {
+		return out, errors.New("review.publisher_requires_explicit_retry")
+	} else if !errors.Is(err, os.ErrNotExist) {
+		return out, err
+	}
+	priorIntent, err := reviewDocumentExists(intentPath)
+	if err != nil {
+		return out, err
+	}
+	priorAck, err := reviewDocumentExists(ackPath)
+	if err != nil {
+		return out, err
+	}
+	if priorAck && !priorIntent {
+		return out, errors.New("review.publication_intent_missing")
+	}
+	if priorIntent {
+		var prior ReviewPublicationIntent
+		if authorityjson.ReadFile(intentPath, &prior) != nil || localci.Digest(prior) != localci.Digest(intent) {
+			return out, errors.New("review.publication_identity_conflict")
+		}
+	}
+	fail := func(err error) (ReviewPublicationResult, error) {
+		code := "review.publication_observation_failed"
+		if errors.Is(err, ErrReviewPublisherAuth) {
+			code = ErrReviewPublisherAuth.Error()
+		} else if errors.Is(err, ErrReviewPublisherScope) {
+			code = ErrReviewPublisherScope.Error()
+		}
+		if code == ErrReviewPublisherAuth.Error() || code == ErrReviewPublisherScope.Error() {
+			if saveErr := writeReviewEffect(holdPath, map[string]string{"state": "HELD", "reason": code}); saveErr != nil {
+				return out, saveErr
+			}
+		}
+		return out, errors.New(code)
+	}
+	comments, err := provider.Find(ctx, intent.Input.Repository, intent.Input.PullRequest, intent.marker())
+	if err != nil {
+		return fail(err)
+	}
+	found, err := matchingReviewComment(intent, comments)
+	if err != nil {
+		return out, err
+	}
+	if found == nil {
+		if priorIntent || priorAck {
+			return out, ErrReviewPublicationUnknown
+		}
+		current, err := provider.Current(ctx, intent.Input)
+		if err != nil {
+			return fail(err)
+		}
+		if !current {
+			out.State = "SUPERSEDED"
+			return out, nil
+		}
+		if err := writeReviewEffect(intentPath, intent); err != nil {
+			return out, err
+		}
+		published, err := provider.Create(ctx, intent.Input.Repository, intent.Input.PullRequest, intent.body())
+		if err != nil {
+			if errors.Is(err, ErrReviewPublisherAuth) || errors.Is(err, ErrReviewPublisherScope) {
+				return fail(err)
+			}
+			return out, ErrReviewPublicationUnknown
+		}
+		if !intent.matches(published) {
+			return out, ErrReviewPublicationUnknown
+		}
+		found = &published
+	}
+	// A write reply or a list result alone never acknowledges the effect.
+	readback, err := provider.Read(ctx, intent.Input.Repository, found.ID)
+	if err != nil {
+		return fail(err)
+	}
+	if !intent.matches(readback) || readback.ID != found.ID {
+		return out, ErrReviewPublicationUnknown
+	}
+	fresh, err := provider.Find(ctx, intent.Input.Repository, intent.Input.PullRequest, intent.marker())
+	if err != nil {
+		return fail(err)
+	}
+	unique, err := matchingReviewComment(intent, fresh)
+	if err != nil {
+		return out, err
+	}
+	if unique == nil || unique.ID != readback.ID {
+		return out, ErrReviewPublicationUnknown
+	}
+	if !priorIntent {
+		if err := writeReviewEffect(intentPath, intent); err != nil {
+			return out, err
+		}
+	}
+	receipt := ReviewPublicationReceipt{Schema: "zeo.review-publication/v1", EffectID: key, CommentID: readback.ID, ArtifactDigest: intent.ArtifactDigest, BodyDigest: "sha256:" + localci.BytesDigest([]byte(readback.Body)), PublisherAppID: readback.AppID, PublisherUserID: readback.UserID, ObservedAt: time.Now().UTC()}
+	if priorAck {
+		var prior ReviewPublicationReceipt
+		if authorityjson.ReadFile(ackPath, &prior) != nil || prior.Schema != receipt.Schema || prior.EffectID != key || prior.CommentID != receipt.CommentID || prior.ArtifactDigest != receipt.ArtifactDigest || prior.BodyDigest != receipt.BodyDigest || prior.PublisherAppID != receipt.PublisherAppID || prior.PublisherUserID != receipt.PublisherUserID || prior.ObservedAt.IsZero() {
+			return out, errors.New("review.publication_receipt_conflict")
+		}
+		receipt = prior
+	} else if err := writeReviewEffect(ackPath, receipt); err != nil {
+		return out, err
+	}
+	out.Receipt = &receipt
+	// Stale source still retains an observed historical effect. It does not
+	// cause deletion, another post, or an eligible current-source claim.
+	current, err := provider.Current(ctx, intent.Input)
+	if err != nil {
+		return fail(err)
+	}
+	out.SourceCurrent = current
+	out.State = "OBSERVED"
+	if !current {
+		out.State = "SUPERSEDED"
+	}
+	return out, nil
+}
+
+func matchingReviewComment(intent ReviewPublicationIntent, comments []ReviewComment) (*ReviewComment, error) {
+	var found *ReviewComment
+	for _, comment := range comments {
+		if comment.AppID != intent.PublisherAppID || comment.UserID != intent.PublisherUserID || !strings.Contains(comment.Body, intent.marker()) {
+			continue
+		}
+		if !intent.matches(comment) || found != nil {
+			return nil, errors.New("review.publication_provider_conflict")
+		}
+		copy := comment
+		found = &copy
+	}
+	return found, nil
+}
+
+func reviewDocumentExists(path string) (bool, error) {
+	_, err := os.Lstat(path)
+	if err == nil {
+		return true, nil
+	}
+	if errors.Is(err, os.ErrNotExist) {
+		return false, nil
+	}
+	return false, err
+}
+func writeReviewEffect(path string, value any) error {
+	b, err := json.Marshal(value)
+	if err != nil {
+		return err
+	}
+	if old, err := os.ReadFile(path); err == nil {
+		if string(old) == string(b) {
+			return nil
+		}
+		return errors.New("review.publication_identity_conflict")
+	} else if !errors.Is(err, os.ErrNotExist) {
+		return err
+	}
+	return writeEffectImmutable(path, b)
+}
diff --git a/internal/delivery/review_publication_test.go b/internal/delivery/review_publication_test.go
new file mode 100644
index 0000000..7df5b78
--- /dev/null
+++ b/internal/delivery/review_publication_test.go
@@ -0,0 +1,214 @@
+package delivery
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"strings"
+	"sync"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+type reviewProviderFixture struct {
+	mu                                            sync.Mutex
+	comments                                      []ReviewComment
+	creates, calls                                int
+	current                                       bool
+	lostResponse, absentResponse, moveAfterCreate bool
+	auth                                          bool
+}
+
+func (p *reviewProviderFixture) Current(context.Context, reviewartifact.Input) (bool, error) {
+	p.mu.Lock()
+	defer p.mu.Unlock()
+	p.calls++
+	if p.auth {
+		return false, ErrReviewPublisherAuth
+	}
+	return p.current, nil
+}
+func (p *reviewProviderFixture) Find(context.Context, string, int, string) ([]ReviewComment, error) {
+	p.mu.Lock()
+	defer p.mu.Unlock()
+	p.calls++
+	if p.auth {
+		return nil, ErrReviewPublisherAuth
+	}
+	return append([]ReviewComment(nil), p.comments...), nil
+}
+func (p *reviewProviderFixture) Create(_ context.Context, repository string, pull int, body string) (ReviewComment, error) {
+	p.mu.Lock()
+	defer p.mu.Unlock()
+	p.calls++
+	p.creates++
+	comment := ReviewComment{ID: 41, Repository: repository, PullRequest: pull, AppID: 4796237, UserID: 123, Body: body}
+	if !p.absentResponse {
+		p.comments = append(p.comments, comment)
+	}
+	if p.moveAfterCreate {
+		p.current = false
+	}
+	if p.lostResponse || p.absentResponse {
+		return ReviewComment{}, errors.New("fixture lost write reply")
+	}
+	return comment, nil
+}
+func (p *reviewProviderFixture) Read(_ context.Context, _ string, id int64) (ReviewComment, error) {
+	p.mu.Lock()
+	defer p.mu.Unlock()
+	p.calls++
+	if p.auth {
+		return ReviewComment{}, ErrReviewPublisherAuth
+	}
+	for _, c := range p.comments {
+		if c.ID == id {
+			return c, nil
+		}
+	}
+	return ReviewComment{}, errors.New("fixture missing comment")
+}
+
+func reviewPublicationFixture(t *testing.T) (DeliveryEffectStore, ReviewPublicationIntent) {
+	t.Helper()
+	root, err := filepath.EvalSymlinks(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Chmod(root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	input := reviewartifact.Input{Repository: "owner/repo", PullRequest: 132, HeadSHA: strings.Repeat("a", 40), ComparisonBaseSHA: strings.Repeat("b", 40), ReviewPolicyDigest: "sha256:" + strings.Repeat("c", 64), ReviewerRole: "sparring", ModelID: "fixture", PromptDigest: "sha256:" + strings.Repeat("d", 64)}
+	return DeliveryEffectStore{Root: root}, ReviewPublicationIntent{AttemptID: "review-attempt", Input: input, ArtifactDigest: "sha256:" + strings.Repeat("e", 64), PublisherPolicyDigest: "sha256:" + strings.Repeat("f", 64), PublisherAppID: 4796237, PublisherUserID: 123, Body: "Runtime informational review findings."}
+}
+
+func TestReviewPublicationLostReplyReconcilesWithoutSecondPost(t *testing.T) {
+	s, intent := reviewPublicationFixture(t)
+	p := &reviewProviderFixture{current: true, lostResponse: true}
+	if _, err := s.PublishOrReconcileReview(context.Background(), intent, p); !errors.Is(err, ErrReviewPublicationUnknown) {
+		t.Fatal(err)
+	}
+	result, err := s.PublishOrReconcileReview(context.Background(), intent, p)
+	if err != nil || result.State != "OBSERVED" || result.Receipt == nil || result.Receipt.CommentID != 41 || p.creates != 1 {
+		t.Fatal(result, err, p.creates)
+	}
+	p.current = false
+	stale, err := s.PublishOrReconcileReview(context.Background(), intent, p)
+	if err != nil || stale.State != "SUPERSEDED" || stale.SourceCurrent || stale.Receipt == nil || p.creates != 1 {
+		t.Fatal(stale, err, p.creates)
+	}
+}
+
+func TestReviewPublicationUnknownAbsenceAndAuthNeverReplay(t *testing.T) {
+	s, intent := reviewPublicationFixture(t)
+	p := &reviewProviderFixture{current: true, absentResponse: true}
+	for i := 0; i < 3; i++ {
+		if _, err := s.PublishOrReconcileReview(context.Background(), intent, p); !errors.Is(err, ErrReviewPublicationUnknown) {
+			t.Fatal(err)
+		}
+	}
+	if p.creates != 1 {
+		t.Fatal("absent observation replayed uncertain POST", p.creates)
+	}
+	s2, intent2 := reviewPublicationFixture(t)
+	auth := &reviewProviderFixture{current: true, auth: true}
+	if _, err := s2.PublishOrReconcileReview(context.Background(), intent2, auth); err == nil || err.Error() != ErrReviewPublisherAuth.Error() {
+		t.Fatal(err)
+	}
+	calls := auth.calls
+	auth.auth = false
+	if _, err := s2.PublishOrReconcileReview(context.Background(), intent2, auth); err == nil || err.Error() != "review.publisher_requires_explicit_retry" {
+		t.Fatal(err)
+	}
+	if auth.calls != calls || auth.creates != 0 {
+		t.Fatal("auth pause automatically retried")
+	}
+}
+
+func TestReviewPublicationRequiresAuthenticPublisherAndExactIntent(t *testing.T) {
+	s, intent := reviewPublicationFixture(t)
+	p := &reviewProviderFixture{current: true, absentResponse: true}
+	if _, err := s.PublishOrReconcileReview(context.Background(), intent, p); !errors.Is(err, ErrReviewPublicationUnknown) {
+		t.Fatal(err)
+	}
+	p.comments = []ReviewComment{{ID: 9, Repository: intent.Input.Repository, PullRequest: intent.Input.PullRequest, AppID: 999, UserID: 123, Body: intent.body()}}
+	if _, err := s.PublishOrReconcileReview(context.Background(), intent, p); !errors.Is(err, ErrReviewPublicationUnknown) {
+		t.Fatal("forged marker acknowledged", err)
+	}
+	changed := intent
+	changed.Body = "Changed rendering"
+	if _, err := s.PublishOrReconcileReview(context.Background(), changed, p); err == nil || err.Error() != "review.publication_identity_conflict" {
+		t.Fatal(err)
+	}
+	if p.creates != 1 {
+		t.Fatal("identity change acquired another POST")
+	}
+}
+
+func TestCompetingReviewPostersObserveOneEffect(t *testing.T) {
+	s, intent := reviewPublicationFixture(t)
+	p := &reviewProviderFixture{current: true}
+	errs := make(chan error, 6)
+	for i := 0; i < 6; i++ {
+		go func() {
+			result, err := s.PublishOrReconcileReview(context.Background(), intent, p)
+			if err == nil && (result.State != "OBSERVED" || result.Receipt == nil) {
+				err = errors.New("missing observation")
+			}
+			errs <- err
+		}()
+	}
+	for i := 0; i < 6; i++ {
+		if err := <-errs; err != nil {
+			t.Fatal(err)
+		}
+	}
+	if p.creates != 1 {
+		t.Fatal("competing callers posted more than once", p.creates)
+	}
+}
+
+func TestReviewPublicationMovingSourceRemainsHistoricalOnly(t *testing.T) {
+	s, intent := reviewPublicationFixture(t)
+	p := &reviewProviderFixture{current: true, moveAfterCreate: true}
+	result, err := s.PublishOrReconcileReview(context.Background(), intent, p)
+	if err != nil || result.State != "SUPERSEDED" || result.SourceCurrent || result.Receipt == nil || p.creates != 1 {
+		t.Fatal(result, err, p.creates)
+	}
+	s2, intent2 := reviewPublicationFixture(t)
+	before := &reviewProviderFixture{current: false}
+	result, err = s2.PublishOrReconcileReview(context.Background(), intent2, before)
+	if err != nil || result.State != "SUPERSEDED" || result.Receipt != nil || before.creates != 0 {
+		t.Fatal(result, err, before.creates)
+	}
+}
+
+func TestReviewPublicationCrashBeforePostStaysHeldAndDuplicatesRefuse(t *testing.T) {
+	s, intent := reviewPublicationFixture(t)
+	dir, err := s.dir(intent.key())
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := writeReviewEffect(filepath.Join(dir, "review-intent.json"), intent); err != nil {
+		t.Fatal(err)
+	}
+	p := &reviewProviderFixture{current: true}
+	if _, err := s.PublishOrReconcileReview(context.Background(), intent, p); !errors.Is(err, ErrReviewPublicationUnknown) {
+		t.Fatal(err)
+	}
+	if p.creates != 0 {
+		t.Fatal("post-intent crash replayed a write")
+	}
+	comment := ReviewComment{ID: 41, Repository: intent.Input.Repository, PullRequest: intent.Input.PullRequest, AppID: intent.PublisherAppID, UserID: intent.PublisherUserID, Body: intent.body()}
+	other := comment
+	other.ID = 42
+	p.comments = []ReviewComment{comment, other}
+	if _, err := s.PublishOrReconcileReview(context.Background(), intent, p); err == nil || err.Error() != "review.publication_provider_conflict" {
+		t.Fatal("duplicate authentic effects acknowledged", err)
+	}
+	if _, err := os.Stat(filepath.Join(dir, "review-observed.json")); !os.IsNotExist(err) {
+		t.Fatal("ambiguous effects acquired acknowledgement")
+	}
+}
diff --git a/internal/delivery/server_lifecycle.go b/internal/delivery/server_lifecycle.go
index 7040ce8..d2e8928 100644
--- a/internal/delivery/server_lifecycle.go
+++ b/internal/delivery/server_lifecycle.go
@@ -10,6 +10,7 @@ import (
 	"strconv"
 	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
 )
@@ -140,7 +141,7 @@ func RetryServerLifecycle(root, id string) error {
 		return errors.New("ci.server_lifecycle_policy_invalid")
 	}
 	var p ServerLifecyclePolicy
-	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &p); err != nil {
+	if err := authorityjson.ReadFile(filepath.Join(root, "server-ci", "policies", id+".json"), &p); err != nil {
 		return err
 	}
 	if _, _, err := serverLifecycleAuthorities(root, p); err != nil {
@@ -177,7 +178,7 @@ func tickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleR
 		return report, errors.New("ci.server_lifecycle_policy_invalid")
 	}
 	var policy ServerLifecyclePolicy
-	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &policy); err != nil {
+	if err := authorityjson.ReadFile(filepath.Join(root, "server-ci", "policies", id+".json"), &policy); err != nil {
 		return report, err
 	}
 	if policy.ID != id || policy.validate() != nil {
diff --git a/internal/delivery/server_projection.go b/internal/delivery/server_projection.go
index 7011df3..85b363e 100644
--- a/internal/delivery/server_projection.go
+++ b/internal/delivery/server_projection.go
@@ -2,13 +2,12 @@ package delivery
 
 import (
 	"bytes"
-	"encoding/json"
 	"errors"
-	"io"
 	"os"
 	"path/filepath"
 	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
 )
 
@@ -131,13 +130,7 @@ func readProjectionDocument(path string) ([]byte, error) {
 }
 
 func decodeProjectionDocument(b []byte, target any) error {
-	d := json.NewDecoder(bytes.NewReader(b))
-	d.DisallowUnknownFields()
-	if d.Decode(target) != nil {
-		return errors.New("ci.lifecycle_projection_evidence_invalid")
-	}
-	var extra any
-	if d.Decode(&extra) != io.EOF {
+	if authorityjson.Decode(b, target) != nil {
 		return errors.New("ci.lifecycle_projection_evidence_invalid")
 	}
 	return nil
diff --git a/internal/delivery/server_trigger.go b/internal/delivery/server_trigger.go
index cb2e593..02730b0 100644
--- a/internal/delivery/server_trigger.go
+++ b/internal/delivery/server_trigger.go
@@ -5,6 +5,7 @@ import (
 	"errors"
 	"path/filepath"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
 )
 
@@ -16,7 +17,7 @@ func RequestServerQualification(ctx context.Context, root, id string, pull int,
 		return result, errors.New("ci.server_manual_request_invalid")
 	}
 	var policy ServerLifecyclePolicy
-	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &policy); err != nil {
+	if err := authorityjson.ReadFile(filepath.Join(root, "server-ci", "policies", id+".json"), &policy); err != nil {
 		return result, err
 	}
 	if policy.ID != id || policy.validate() != nil {
diff --git a/internal/localci/authority_decode_test.go b/internal/localci/authority_decode_test.go
new file mode 100644
index 0000000..b2ea69c
--- /dev/null
+++ b/internal/localci/authority_decode_test.go
@@ -0,0 +1,39 @@
+package localci
+
+import (
+	"encoding/json"
+	"os"
+	"path/filepath"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+)
+
+func TestInstalledWorkerPolicyRefusesAmbiguousAuthorityBytes(t *testing.T) {
+	root, err := filepath.EvalSymlinks(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Chmod(root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	s := Store{Root: root}
+	p := testWorkerPolicy()
+	path := s.dir("workers", p.ID, "policy.json")
+	if err := write(path, p); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.WorkerPolicy(p.ID); err != nil {
+		t.Fatalf("valid policy refused: %v", err)
+	}
+	raw, _ := json.Marshal(p)
+	for _, prefix := range []string{`{"id":"fixture",`, `{"ID":"fixture",`, `{"unexpected":"secret",`} {
+		bad := append([]byte(prefix), raw[1:]...)
+		if err := os.WriteFile(path, bad, 0600); err != nil {
+			t.Fatal(err)
+		}
+		if _, err := s.WorkerPolicy(p.ID); err != authorityjson.ErrInvalid {
+			t.Fatalf("ambiguous installed policy returned %v", err)
+		}
+	}
+}
diff --git a/internal/localci/store.go b/internal/localci/store.go
index 1f8b4bc..e8ee38e 100644
--- a/internal/localci/store.go
+++ b/internal/localci/store.go
@@ -12,6 +12,7 @@ import (
 	"strings"
 	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
 	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
 )
@@ -44,6 +45,14 @@ func read(path string, v any) error {
 	}
 	return json.Unmarshal(b, v)
 }
+
+func readAuthority(path string, v any) error {
+	b, err := seatprofile.ReadPrivateDocument(path)
+	if err != nil {
+		return err
+	}
+	return authorityjson.Decode(b, v)
+}
 func (s Store) Install(p Plan) error {
 	if err := s.init(); err != nil {
 		return err
@@ -58,7 +67,7 @@ func (s Store) Plan(id string) (Plan, error) {
 	if !namePattern.MatchString(id) {
 		return p, errors.New("ci.plan_invalid")
 	}
-	if err := read(s.dir("plans", id+".json"), &p); err != nil {
+	if err := readAuthority(s.dir("plans", id+".json"), &p); err != nil {
 		return p, err
 	}
 	if p.ID != id {
diff --git a/internal/localci/worker_admission_host.go b/internal/localci/worker_admission_host.go
index 6396190..88ac89c 100644
--- a/internal/localci/worker_admission_host.go
+++ b/internal/localci/worker_admission_host.go
@@ -206,7 +206,7 @@ func (s Store) WorkerPolicy(id string) (WorkerPolicy, error) {
 	if !namePattern.MatchString(id) {
 		return p, errors.New("ci.worker_id_invalid")
 	}
-	if err := read(s.dir("workers", id, "policy.json"), &p); err != nil {
+	if err := readAuthority(s.dir("workers", id, "policy.json"), &p); err != nil {
 		return p, err
 	}
 	if p.ID != id {
diff --git a/internal/localci/worker_inventory.go b/internal/localci/worker_inventory.go
new file mode 100644
index 0000000..99304db
--- /dev/null
+++ b/internal/localci/worker_inventory.go
@@ -0,0 +1,147 @@
+package localci
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"sort"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+type WorkerInventoryEntry struct {
+	RuntimeRoot  string `json:"runtime_root"`
+	PolicyID     string `json:"policy_id"`
+	PolicyDigest string `json:"policy_digest"`
+	ColimaHome   string `json:"colima_home"`
+	AgentID      int64  `json:"agent_id"`
+	ProviderURL  string `json:"provider_url"`
+	WorkerHost   string `json:"worker_host"`
+	GuestRoot    string `json:"guest_root"`
+	ProxyPort    int    `json:"proxy_port"`
+	ControlPort  int    `json:"control_port"`
+}
+type WorkerInventoryFinding struct {
+	Code  string `json:"code"`
+	Left  int    `json:"left"`
+	Right int    `json:"right"`
+	Port  int    `json:"port,omitempty"`
+}
+type WorkerInventory struct {
+	Schema    string                   `json:"schema"`
+	Authority string                   `json:"authority"`
+	Scope     string                   `json:"scope"`
+	Roots     []string                 `json:"roots"`
+	Entries   []WorkerInventoryEntry   `json:"entries"`
+	Findings  []WorkerInventoryFinding `json:"findings"`
+}
+
+// InspectWorkerInventory is a read-only snapshot of explicitly supplied roots.
+// It never reads tokens or owner files, opens a provider, probes a port, or
+// declares activation safe. Installed historical policies remain visible:
+// shared ports must be resolved by exclusive ownership before activation.
+// A host-wide registry/admission fence is separate outstanding work.
+func InspectWorkerInventory(roots []string) (WorkerInventory, error) {
+	out := WorkerInventory{Schema: "zeo.worker-inventory/v1", Authority: "INFORMATIONAL", Scope: "explicit_roots_only", Entries: []WorkerInventoryEntry{}, Findings: []WorkerInventoryFinding{}}
+	if len(roots) == 0 || len(roots) > 64 {
+		return out, errors.New("ci.worker_inventory_roots_invalid")
+	}
+	seen := map[string]bool{}
+	for _, root := range roots {
+		if !filepath.IsAbs(root) || filepath.Clean(root) != root || seatprofile.ValidatePrivateDirectory(root) != nil {
+			return out, errors.New("ci.worker_inventory_root_unsafe")
+		}
+		if !seen[root] {
+			out.Roots = append(out.Roots, root)
+			seen[root] = true
+		}
+	}
+	sort.Strings(out.Roots)
+	first, err := readWorkerInventory(out.Roots)
+	if err != nil {
+		return out, err
+	}
+	second, err := readWorkerInventory(out.Roots)
+	if err != nil {
+		return out, err
+	}
+	if Digest(first) != Digest(second) {
+		return out, errors.New("ci.worker_inventory_changed")
+	}
+	out.Entries = first
+	for left, a := range first {
+		for right := left + 1; right < len(first); right++ {
+			b := first[right]
+			if a.ColimaHome == b.ColimaHome && (a.AgentID != b.AgentID || a.ProviderURL != b.ProviderURL || a.WorkerHost != b.WorkerHost || a.GuestRoot != b.GuestRoot) {
+				out.Findings = append(out.Findings, WorkerInventoryFinding{Code: "ci.worker_shared_colima_home", Left: left, Right: right})
+			}
+			ports := map[int]bool{}
+			for _, p := range []int{a.ProxyPort, a.ControlPort} {
+				if p == b.ProxyPort || p == b.ControlPort {
+					ports[p] = true
+				}
+			}
+			ordered := make([]int, 0, len(ports))
+			for p := range ports {
+				ordered = append(ordered, p)
+			}
+			sort.Ints(ordered)
+			for _, p := range ordered {
+				code := "ci.worker_host_port_conflict"
+				if a.RuntimeRoot == b.RuntimeRoot && a.ColimaHome == b.ColimaHome && a.AgentID == b.AgentID && a.ProviderURL == b.ProviderURL && a.WorkerHost == b.WorkerHost && a.GuestRoot == b.GuestRoot {
+					code = "ci.worker_host_port_exclusive_reuse"
+				}
+				out.Findings = append(out.Findings, WorkerInventoryFinding{Code: code, Left: left, Right: right, Port: p})
+			}
+			if len(out.Findings) > 4096 {
+				return WorkerInventory{}, errors.New("ci.worker_inventory_findings_limit")
+			}
+		}
+	}
+	return out, nil
+}
+
+func readWorkerInventory(roots []string) ([]WorkerInventoryEntry, error) {
+	rows := []WorkerInventoryEntry{}
+	for _, root := range roots {
+		s := Store{Root: root}
+		// Validate existing parents without creating missing directories. An empty
+		// private root has an empty inventory; an unsafe existing tree is refused.
+		localDir := s.dir()
+		if _, err := os.Lstat(localDir); os.IsNotExist(err) {
+			continue
+		} else if err != nil {
+			return nil, err
+		}
+		if seatprofile.ValidatePrivateDirectory(localDir) != nil {
+			return nil, errors.New("ci.worker_inventory_directory_unsafe")
+		}
+		dir := s.dir("workers")
+		if _, err := os.Lstat(dir); os.IsNotExist(err) {
+			continue
+		} else if err != nil {
+			return nil, err
+		}
+		if seatprofile.ValidatePrivateDirectory(dir) != nil {
+			return nil, errors.New("ci.worker_inventory_directory_unsafe")
+		}
+		entries, err := os.ReadDir(dir)
+		if err != nil {
+			return nil, err
+		}
+		if len(entries) > 1024 || len(rows)+len(entries) > 1024 {
+			return nil, errors.New("ci.worker_inventory_limit")
+		}
+		for _, entry := range entries {
+			if !entry.IsDir() || !namePattern.MatchString(entry.Name()) || seatprofile.ValidatePrivateDirectory(filepath.Join(dir, entry.Name())) != nil {
+				return nil, errors.New("ci.worker_inventory_entry_unsafe")
+			}
+			p, err := s.WorkerPolicy(entry.Name())
+			if err != nil {
+				return nil, err
+			}
+			rows = append(rows, WorkerInventoryEntry{RuntimeRoot: root, PolicyID: p.ID, PolicyDigest: Digest(p), ColimaHome: p.Storage.ColimaHome, AgentID: p.AgentID, ProviderURL: p.URL, WorkerHost: p.SSHHost, GuestRoot: p.GuestRoot, ProxyPort: p.ProxyPort, ControlPort: p.ControlPort})
+		}
+	}
+	return rows, nil
+}
diff --git a/internal/localci/worker_inventory_test.go b/internal/localci/worker_inventory_test.go
new file mode 100644
index 0000000..7ece64c
--- /dev/null
+++ b/internal/localci/worker_inventory_test.go
@@ -0,0 +1,115 @@
+package localci
+
+import (
+	"os"
+	"path/filepath"
+	"testing"
+)
+
+func inventoryRootFixture(t *testing.T) string {
+	t.Helper()
+	root, err := filepath.EvalSymlinks(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Chmod(root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	return root
+}
+func inventoryInstallFixture(t *testing.T, root string, p WorkerPolicy) {
+	t.Helper()
+	p.SocketDirectory = privateWorkerSocketFixture(t)
+	if err := (Store{Root: root}).InstallWorker(p); err != nil {
+		t.Fatal(err)
+	}
+}
+func TestWorkerInventoryCrossRootConflictAndExclusiveHistory(t *testing.T) {
+	a, b := inventoryRootFixture(t), inventoryRootFixture(t)
+	p := testWorkerPolicy()
+	inventoryInstallFixture(t, a, p)
+	p.ID = "fixture-next"
+	inventoryInstallFixture(t, a, p)
+	p.ID = "other-agent"
+	p.AgentID++
+	p.GuestRoot = "/home/worker/other-agent"
+	// Swapped host endpoints must still conflict.
+	p.ProxyPort, p.ControlPort = p.ControlPort, p.ProxyPort
+	inventoryInstallFixture(t, b, p)
+	result, err := InspectWorkerInventory([]string{b, a, a})
+	if err != nil {
+		t.Fatal(err)
+	}
+	if result.Authority != "INFORMATIONAL" || result.Scope != "explicit_roots_only" || len(result.Roots) != 2 || len(result.Entries) != 3 {
+		t.Fatalf("result=%+v", result)
+	}
+	counts := map[string]int{}
+	for _, finding := range result.Findings {
+		counts[finding.Code]++
+	}
+	if counts["ci.worker_shared_colima_home"] != 2 || counts["ci.worker_host_port_conflict"] != 4 || counts["ci.worker_host_port_exclusive_reuse"] != 2 {
+		t.Fatalf("findings=%+v", result.Findings)
+	}
+	reordered, err := InspectWorkerInventory([]string{a, b})
+	if err != nil || Digest(reordered) != Digest(result) {
+		t.Fatalf("non-deterministic inventory %v", err)
+	}
+}
+func TestWorkerInventoryDoesNotInitializeEmptyRoot(t *testing.T) {
+	root := inventoryRootFixture(t)
+	result, err := InspectWorkerInventory([]string{root})
+	if err != nil || len(result.Entries) != 0 || len(result.Findings) != 0 {
+		t.Fatalf("%+v %v", result, err)
+	}
+	entries, err := os.ReadDir(root)
+	if err != nil || len(entries) != 0 {
+		t.Fatalf("inventory changed root %v %v", entries, err)
+	}
+}
+func TestWorkerInventoryRefusesUnsafeOrMalformedInstalledEntry(t *testing.T) {
+	for _, mode := range []string{"symlink", "public", "malformed"} {
+		t.Run(mode, func(t *testing.T) {
+			root := inventoryRootFixture(t)
+			p := testWorkerPolicy()
+			inventoryInstallFixture(t, root, p)
+			s := Store{Root: root}
+			switch mode {
+			case "public":
+				if err := os.Chmod(s.dir("workers"), 0755); err != nil {
+					t.Fatal(err)
+				}
+			case "symlink":
+				if err := os.Symlink(root, s.dir("workers", "alias")); err != nil {
+					t.Fatal(err)
+				}
+			case "malformed":
+				if err := os.WriteFile(s.dir("workers", p.ID, "policy.json"), []byte(`{"schema":"untrusted"}`), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if _, err := InspectWorkerInventory([]string{root}); err == nil {
+				t.Fatal("unsafe inventory accepted")
+			}
+		})
+	}
+}
+func TestWorkerInventoryProviderIdentityIsNotJustAgentNumber(t *testing.T) {
+	root := inventoryRootFixture(t)
+	p := testWorkerPolicy()
+	inventoryInstallFixture(t, root, p)
+	p.ID = "different-provider"
+	p.URL = "https://other-ci.example"
+	inventoryInstallFixture(t, root, p)
+	result, err := InspectWorkerInventory([]string{root})
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, f := range result.Findings {
+		if f.Code == "ci.worker_host_port_exclusive_reuse" {
+			t.Fatal("different provider treated as historical same-owner policy")
+		}
+	}
+	if len(result.Findings) != 3 {
+		t.Fatalf("findings=%+v", result.Findings)
+	}
+}
diff --git a/internal/localci/worker_launchd.go b/internal/localci/worker_launchd.go
new file mode 100644
index 0000000..aeef9b2
--- /dev/null
+++ b/internal/localci/worker_launchd.go
@@ -0,0 +1,122 @@
+package localci
+
+import (
+	"bytes"
+	"encoding/json"
+	"encoding/xml"
+	"errors"
+	"fmt"
+	"path/filepath"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// WorkerLaunchdPreparation is inert output for the operator's reviewed install
+// path. A matching executable pin is not, by itself, a qualification receipt.
+// This function never writes a plist, loads a service, or changes live custody.
+type WorkerLaunchdPreparation struct {
+	State        string                    `json:"state"`
+	Label        string                    `json:"label"`
+	PolicyID     string                    `json:"policy_id"`
+	PolicyDigest string                    `json:"policy_digest"`
+	Policy       seatprofile.FileReference `json:"policy"`
+	Binary       seatprofile.FileReference `json:"binary"`
+	PlistSHA256  string                    `json:"plist_sha256"`
+	Plist        string                    `json:"plist"`
+	LogDirectory string                    `json:"log_directory"`
+}
+
+func (s Store) PrepareWorkerLaunchd(id string, binary seatprofile.FileReference, homeDirectory string) (WorkerLaunchdPreparation, error) {
+	var out WorkerLaunchdPreparation
+	if err := seatprofile.ValidatePrivateDirectory(s.Root); err != nil {
+		return out, err
+	}
+	p, err := s.WorkerPolicy(id)
+	if err != nil {
+		return out, err
+	}
+	if err := seatprofile.ValidateExecutable(binary); err != nil {
+		return out, err
+	}
+	policyPath := s.dir("workers", id, "policy.json")
+	raw, err := seatprofile.ReadPrivateDocument(policyPath)
+	if err != nil {
+		return out, err
+	}
+	// Read again through the typed accessor so a concurrent file replacement
+	// cannot bind the first decoded policy to another policy's raw file pin.
+	again, err := s.WorkerPolicy(id)
+	if err != nil || Digest(again) != Digest(p) {
+		return out, errors.New("ci.worker_policy_changed")
+	}
+	var decoded WorkerPolicy
+	if err := json.Unmarshal(raw, &decoded); err != nil || Digest(decoded) != Digest(p) {
+		return out, errors.New("ci.worker_policy_changed")
+	}
+	plist, label, logs, err := renderWorkerLaunchd(s.Root, p.ID, binary.Path, homeDirectory)
+	if err != nil {
+		return out, err
+	}
+	out = WorkerLaunchdPreparation{State: "PREPARED", Label: label, PolicyID: id, PolicyDigest: Digest(p), Policy: seatprofile.FileReference{Path: policyPath, SHA256: BytesDigest(raw)}, Binary: binary, PlistSHA256: BytesDigest(plist), Plist: string(plist), LogDirectory: logs}
+	return out, nil
+}
+
+func renderWorkerLaunchd(root, id, binary, homeDirectory string) ([]byte, string, string, error) {
+	if !namePattern.MatchString(id) {
+		return nil, "", "", errors.New("ci.worker_id_invalid")
+	}
+	for _, path := range []string{root, binary, homeDirectory} {
+		if !filepath.IsAbs(path) || filepath.Clean(path) != path || strings.ContainsAny(path, "\x00\r\n") {
+			return nil, "", "", errors.New("ci.worker_launchd_path_invalid")
+		}
+	}
+	label := "org.zeroemployee.zeo.ci.worker." + id
+	logs := filepath.Join(root, "local-ci", "workers", id, "logs")
+	var b bytes.Buffer
+	b.WriteString(xml.Header)
+	b.WriteString(`<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">` + "\n<plist version=\"1.0\"><dict>\n")
+	str := func(value string) {
+		b.WriteString("<string>")
+		_ = xml.EscapeText(&b, []byte(value))
+		b.WriteString("</string>\n")
+	}
+	key := func(value string) { fmt.Fprintf(&b, "<key>%s</key>\n", value) }
+	key("Label")
+	str(label)
+	key("ProcessType")
+	str("Standard")
+	key("LowPriorityIO")
+	b.WriteString("<false/>\n")
+	key("RunAtLoad")
+	b.WriteString("<true/>\n")
+	// --resting-exit reports a known prerequisite failure as success, so the
+	// manager restarts crashes but never spins on a durable BLOCKED record.
+	key("KeepAlive")
+	b.WriteString("<dict><key>SuccessfulExit</key><false/></dict>\n")
+	key("ExitTimeOut")
+	b.WriteString("<integer>40</integer>\n")
+	key("ThrottleInterval")
+	b.WriteString("<integer>10</integer>\n")
+	key("ProgramArguments")
+	b.WriteString("<array>\n")
+	for _, arg := range []string{binary, "ci", "worker", "serve", "--runtime-root", root, "--plan", id, "--resting-exit"} {
+		str(arg)
+	}
+	b.WriteString("</array>\n")
+	key("EnvironmentVariables")
+	b.WriteString("<dict>\n")
+	key("HOME")
+	str(homeDirectory)
+	key("LC_ALL")
+	str("C")
+	key("PATH")
+	str("/usr/bin:/bin:/usr/sbin:/sbin")
+	b.WriteString("</dict>\n")
+	key("StandardOutPath")
+	str(filepath.Join(logs, "worker.stdout"))
+	key("StandardErrorPath")
+	str(filepath.Join(logs, "worker.stderr"))
+	b.WriteString("</dict></plist>\n")
+	return b.Bytes(), label, logs, nil
+}
diff --git a/internal/localci/worker_launchd_test.go b/internal/localci/worker_launchd_test.go
new file mode 100644
index 0000000..a897458
--- /dev/null
+++ b/internal/localci/worker_launchd_test.go
@@ -0,0 +1,91 @@
+package localci
+
+import (
+	"bytes"
+	"encoding/xml"
+	"io"
+	"strings"
+	"testing"
+)
+
+func TestWorkerLaunchdPinsSchedulingAndEscapesPaths(t *testing.T) {
+	root, binary, operatorHome := "/private/runtime & review", "/private/bin/zeo<reviewed>", "/Users/operator & test"
+	b, label, logs, err := renderWorkerLaunchd(root, "fixture", binary, operatorHome)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if label != "org.zeroemployee.zeo.ci.worker.fixture" || !strings.HasPrefix(logs, root+"/local-ci/workers/fixture/") {
+		t.Fatal(label, logs)
+	}
+	d := xml.NewDecoder(bytes.NewReader(b))
+	key := ""
+	values := map[string][]string{}
+	var args []string
+	inArgs := false
+	for {
+		tok, err := d.Token()
+		if err == io.EOF {
+			break
+		}
+		if err != nil {
+			t.Fatal(err)
+		}
+		if end, ok := tok.(xml.EndElement); ok && end.Name.Local == "array" {
+			inArgs = false
+		}
+		start, ok := tok.(xml.StartElement)
+		if !ok {
+			continue
+		}
+		switch start.Name.Local {
+		case "key":
+			if err := d.DecodeElement(&key, &start); err != nil {
+				t.Fatal(err)
+			}
+		case "array":
+			inArgs = key == "ProgramArguments"
+		case "string":
+			var value string
+			if err := d.DecodeElement(&value, &start); err != nil {
+				t.Fatal(err)
+			}
+			if inArgs {
+				args = append(args, value)
+			} else {
+				values[key] = append(values[key], value)
+			}
+		case "true", "false":
+			values[key] = append(values[key], start.Name.Local)
+		}
+	}
+	for key, want := range map[string]string{"ProcessType": "Standard", "LowPriorityIO": "false", "HOME": operatorHome, "PATH": "/usr/bin:/bin:/usr/sbin:/sbin", "SuccessfulExit": "false", "RunAtLoad": "true"} {
+		if len(values[key]) != 1 || values[key][0] != want {
+			t.Fatalf("%s = %v", key, values[key])
+		}
+	}
+	want := []string{binary, "ci", "worker", "serve", "--runtime-root", root, "--plan", "fixture", "--resting-exit"}
+	if strings.Join(args, "\x00") != strings.Join(want, "\x00") {
+		t.Fatalf("arguments %q", args)
+	}
+	if strings.Contains(string(b), "GITHUB_TOKEN") || strings.Contains(string(b), "Background") {
+		t.Fatal("unexpected inherited environment or scheduling")
+	}
+	second, _, _, err := renderWorkerLaunchd(root, "fixture", binary, operatorHome)
+	if err != nil || !bytes.Equal(b, second) {
+		t.Fatal("non-deterministic manifest bytes")
+	}
+}
+
+func TestWorkerLaunchdRefusesPathAndIDInjection(t *testing.T) {
+	for _, path := range []string{"relative", "/private/../other", "/private/new\nkey", "/private/zero\x00"} {
+		if _, _, _, err := renderWorkerLaunchd(path, "fixture", "/bin/zeo", "/Users/operator"); err == nil {
+			t.Fatalf("accepted root %q", path)
+		}
+		if _, _, _, err := renderWorkerLaunchd("/private/root", "fixture", path, "/Users/operator"); err == nil {
+			t.Fatalf("accepted binary %q", path)
+		}
+	}
+	if _, _, _, err := renderWorkerLaunchd("/private/root", "../other", "/bin/zeo", "/Users/operator"); err == nil {
+		t.Fatal("accepted unsafe ID")
+	}
+}
diff --git a/internal/organization/review_attempt.go b/internal/organization/review_attempt.go
new file mode 100644
index 0000000..b75d404
--- /dev/null
+++ b/internal/organization/review_attempt.go
@@ -0,0 +1,166 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"regexp"
+	"strconv"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+var reviewAttemptIDPattern = regexp.MustCompile(`^review-[a-f0-9]{64}-g[0-9]+$`)
+
+type ReviewAttemptRequest struct {
+	SessionID  string               `json:"session_id"`
+	Input      reviewartifact.Input `json:"input"`
+	Generation uint64               `json:"generation"`
+	Supersedes string               `json:"supersedes,omitempty"`
+}
+type ReviewAttemptClaim struct {
+	State   string  `json:"state"`
+	Attempt Attempt `json:"attempt"`
+	Receipt Receipt `json:"receipt"`
+}
+
+func reviewAttemptID(input reviewartifact.Input, generation uint64) (string, error) {
+	key, err := input.Key()
+	if err != nil || generation < 1 || generation > 1000 {
+		return "", errors.New("organization.review_generation_invalid")
+	}
+	return "review-" + key + "-g" + strconv.FormatUint(generation, 10), nil
+}
+
+// BeginReviewAttempt exclusively claims one exact input/generation using the
+// existing work journal and binding/ownership serialization. EXISTING means
+// observe/reconcile the original execution; it never means run the model again.
+// A claim records work only. Execution still needs the admitted runtime bridge.
+func (s Store) BeginReviewAttempt(project Project, request ReviewAttemptRequest, capsule string, subject int64) (ReviewAttemptClaim, error) {
+	out := ReviewAttemptClaim{State: "REFUSED"}
+	id, err := reviewAttemptID(request.Input, request.Generation)
+	if err != nil {
+		return out, err
+	}
+	if request.Supersedes != "" && (validateRecordID(request.Supersedes) != nil || request.Supersedes == id) {
+		return out, errors.New("organization.review_supersession_invalid")
+	}
+	permission, err := s.withReviewSession(project, request.SessionID, capsule, subject, func(packet WorkPacket, session DeliverySession) error {
+		if packet.ReviewAdmission == nil || !packet.ReviewAdmission.Allows(request.Input) {
+			return errors.New("organization.review_not_admitted")
+		}
+		if request.Generation > 1 && request.Supersedes == "" {
+			return errors.New("organization.review_supersession_required")
+		}
+		if request.Supersedes != "" {
+			previous, err := s.LoadAttempt(request.Supersedes)
+			if err != nil {
+				return err
+			}
+			if previous.Validate() != nil || previous.ReviewInput == nil || previous.ReviewInput.Repository != request.Input.Repository || previous.ReviewInput.PullRequest != request.Input.PullRequest || previous.ReviewInput.ReviewerRole != request.Input.ReviewerRole {
+				return errors.New("organization.review_supersession_invalid")
+			}
+			if request.Generation > 1 && (*previous.ReviewInput != request.Input || previous.ReviewGeneration+1 != request.Generation) {
+				return errors.New("organization.review_supersession_invalid")
+			}
+			if request.Generation == 1 && *previous.ReviewInput == request.Input {
+				return errors.New("organization.review_supersession_invalid")
+			}
+		}
+		if _, err := os.Lstat(filepath.Join(s.Root, "work", "attempts", id+".json")); err == nil {
+			prior, err := s.LoadAttempt(id)
+			if err != nil {
+				return err
+			}
+			if prior.Validate() != nil || prior.ReviewInput == nil || *prior.ReviewInput != request.Input || prior.ReviewGeneration != request.Generation || prior.ReviewSupersedes != request.Supersedes {
+				return errors.New("organization.review_claim_conflict")
+			}
+			out.State, out.Attempt = "EXISTING", prior
+			b, err := canonical(prior)
+			if err != nil {
+				return err
+			}
+			out.Receipt = authorized(id, b)
+			return nil
+		} else if !errors.Is(err, os.ErrNotExist) {
+			return err
+		}
+		input := request.Input
+		a := Attempt{SchemaVersion: 1, AttemptID: id, PacketID: packet.PacketID, SessionID: session.SessionID, Seat: session.Seat, BindingEventID: session.BindingEventID, ProviderSessionID: session.ProviderSessionID, Occupancy: "ACTIVE", StartedAt: time.Now().UTC().Format(time.RFC3339Nano), ReviewInput: &input, ReviewGeneration: request.Generation, ReviewSupersedes: request.Supersedes}
+		if err := a.Validate(); err != nil {
+			return err
+		}
+		receipt, err := s.writeWork("attempts", id, a)
+		if err != nil {
+			return err
+		}
+		out.State, out.Attempt, out.Receipt = "CLAIMED", a, receipt
+		return nil
+	})
+	if permission.Decision == "REFUSED" {
+		out.Receipt = permission
+	}
+	return out, err
+}
+
+// ReviewEligible is informational source freshness, not independent approval.
+func ReviewEligible(attempt Attempt, current reviewartifact.Input) bool {
+	return attempt.Validate() == nil && attempt.ReviewInput != nil && current.Validate() == nil && *attempt.ReviewInput == current
+}
+
+// Callbacks may append journal data only, never invoke models or providers while
+// holding the existing canonical binding -> ownership lock order.
+func (s Store) withReviewSession(project Project, sessionID, capsule string, subject int64, commit func(WorkPacket, DeliverySession) error) (Receipt, error) {
+	session, err := s.LoadSession(sessionID)
+	if err != nil {
+		return Receipt{}, err
+	}
+	packet, err := s.LoadPacket(session.PacketID)
+	if err != nil {
+		return Receipt{}, err
+	}
+	if session.SessionID != sessionID || session.SchemaVersion != 1 || packet.Validate(project) != nil || packet.PacketID != session.PacketID || packet.OwnerSeat != session.Seat {
+		return refused(sessionID, errors.New("organization.review_lane_mismatch")), nil
+	}
+	permission, err := s.ValidateEffect(project, session.Seat, capsule, subject, "")
+	if err != nil || permission.Decision == "REFUSED" {
+		return permission, err
+	}
+	if permission.EventID != session.BindingEventID {
+		return refused(sessionID, errors.New("organization.review_binding_changed")), nil
+	}
+	status, err := s.InspectStatus(project)
+	if err != nil {
+		return Receipt{}, err
+	}
+	var expected BindingEvent
+	for _, b := range status.Bindings {
+		if b.EventID == session.BindingEventID && b.Seat == session.Seat && b.ProviderSessionID == session.ProviderSessionID {
+			expected = b
+		}
+	}
+	if expected.EventID == "" {
+		return refused(sessionID, errors.New("organization.review_binding_changed")), nil
+	}
+	claim, present, err := s.OwnershipStatusFor(packet.OwnershipKey)
+	if err != nil {
+		return Receipt{}, err
+	}
+	if !present || claim.State != OwnershipHeld || claim.SessionID != sessionID || claim.PacketID != packet.PacketID || claim.Seat != session.Seat {
+		return refused(sessionID, ErrOwnershipFenceLost), nil
+	}
+	err = s.WithCurrentBinding(project, expected, func() error {
+		if expected.Revoked {
+			return errors.New("organization.binding_revoked")
+		}
+		if expected.ExpiresAt != "" {
+			end, err := time.Parse(time.RFC3339, expected.ExpiresAt)
+			if err != nil || !time.Now().UTC().Before(end) {
+				return errors.New("organization.binding_expired")
+			}
+		}
+		return s.WithOwnershipClaims([]OwnershipClaim{claim}, func() error { return commit(packet, session) })
+	})
+	return permission, err
+}
diff --git a/internal/organization/review_attempt_test.go b/internal/organization/review_attempt_test.go
new file mode 100644
index 0000000..3ca702e
--- /dev/null
+++ b/internal/organization/review_attempt_test.go
@@ -0,0 +1,156 @@
+package organization
+
+import (
+	"context"
+	"errors"
+	"fmt"
+	"os"
+	"os/exec"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func reviewWorkInput() reviewartifact.Input {
+	return reviewartifact.Input{Repository: "owner/repo", PullRequest: 132, HeadSHA: strings.Repeat("a", 40), ComparisonBaseSHA: strings.Repeat("b", 40), ReviewPolicyDigest: "sha256:" + strings.Repeat("c", 64), ReviewerRole: "sparring", ModelID: "fixture", PromptDigest: "sha256:" + strings.Repeat("d", 64)}
+}
+
+func reviewWorkFixture(t *testing.T) (Store, Project, BindingEvent, DeliverySession, reviewartifact.Input) {
+	t.Helper()
+	s := Store{Root: t.TempDir()}
+	p := project()
+	b := binding("review-binding", "sparring", "review-capsule", 102)
+	input := reviewWorkInput()
+	if r, err := s.Bind(p, b); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal(r, err)
+	}
+	admission := &reviewartifact.Admission{Repository: input.Repository, PullRequests: []int{input.PullRequest}, ReviewPolicyDigest: input.ReviewPolicyDigest, ReviewerRole: input.ReviewerRole, ModelID: input.ModelID, PromptDigest: input.PromptDigest}
+	packet := WorkPacket{SchemaVersion: 1, PacketID: "review-packet", Organization: p.OrganizationID, ProjectID: p.ProjectID, OwnerSeat: "sparring", MandateRefs: []string{"review-mandate"}, Scope: []string{"informational review"}, AcceptanceRefs: []string{"retained findings"}, Baselines: []string{"source-tuple"}, OwnershipKey: "review-work", AuthorizationID: "review-admission", ReviewAdmission: admission}
+	if r, err := s.AdmitPacket(p, packet, b.CapsuleID, 102); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal(r, err)
+	}
+	session := DeliverySession{SchemaVersion: 1, SessionID: "review-session", PacketID: packet.PacketID, Seat: "sparring", BindingEventID: b.EventID, ProviderSessionID: b.ProviderSessionID, OpenedAt: "2026-09-21T00:00:00Z"}
+	if r, err := s.OpenSession(p, packet, session, b.CapsuleID, 102); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal(r, err)
+	}
+	return s, p, b, session, input
+}
+
+func TestReviewAttemptUsesExactInputAndExplicitGeneration(t *testing.T) {
+	s, p, b, session, input := reviewWorkFixture(t)
+	request := ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1}
+	first, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102)
+	if err != nil || first.State != "CLAIMED" {
+		t.Fatal(first, err)
+	}
+	replay, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102)
+	if err != nil || replay.State != "EXISTING" || replay.Attempt.AttemptID != first.Attempt.AttemptID {
+		t.Fatal(replay, err)
+	}
+	if !ReviewEligible(first.Attempt, input) {
+		t.Fatal("exact input not eligible")
+	}
+	changed := input
+	changed.ComparisonBaseSHA = strings.Repeat("e", 40)
+	if ReviewEligible(first.Attempt, changed) {
+		t.Fatal("stale base eligible")
+	}
+	next, err := s.BeginReviewAttempt(p, ReviewAttemptRequest{SessionID: session.SessionID, Input: changed, Generation: 1, Supersedes: first.Attempt.AttemptID}, b.CapsuleID, 102)
+	if err != nil || next.State != "CLAIMED" || next.Attempt.AttemptID == first.Attempt.AttemptID {
+		t.Fatal(next, err)
+	}
+	if _, err := s.LoadAttempt(first.Attempt.AttemptID); err != nil {
+		t.Fatal("supersession deleted evidence", err)
+	}
+	request.Generation = 2
+	if _, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102); err == nil {
+		t.Fatal("implicit retry generation accepted")
+	}
+	request.Supersedes = first.Attempt.AttemptID
+	if v, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102); err != nil || v.State != "CLAIMED" {
+		t.Fatal(v, err)
+	}
+	request.Input.PullRequest = 999
+	if _, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102); err == nil {
+		t.Fatal("unadmitted PR expanded the lane")
+	}
+	if r, err := s.BeginAttempt(session, first.Attempt); err != nil || r.Decision != "REFUSED" {
+		t.Fatal("generic attempt bypassed review claim", r, err)
+	}
+}
+
+func TestReviewClaimExclusiveAcrossProcessesAndSurvivesCrash(t *testing.T) {
+	for _, crash := range []bool{false, true} {
+		t.Run(fmt.Sprint(crash), func(t *testing.T) {
+			s, p, b, session, input := reviewWorkFixture(t)
+			ctx, cancel := context.WithTimeout(context.Background(), time.Minute)
+			defer cancel()
+			if crash {
+				cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestReviewClaimProcessHelper$")
+				cmd.Env = append(os.Environ(), "ZEO_REVIEW_CLAIM_ROOT="+s.Root, "ZEO_REVIEW_CLAIM_CRASH=1")
+				var exited *exec.ExitError
+				if err := cmd.Run(); !errors.As(err, &exited) || exited.ExitCode() != 17 {
+					t.Fatalf("helper did not reach the post-claim crash: %v", err)
+				}
+				claim, err := s.BeginReviewAttempt(p, ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1}, b.CapsuleID, 102)
+				if err != nil || claim.State != "EXISTING" {
+					t.Fatal("crash reopened claim", claim, err)
+				}
+				return
+			}
+			type outcome struct {
+				raw []byte
+				err error
+			}
+			results := make(chan outcome, 6)
+			for i := 0; i < 6; i++ {
+				go func() {
+					cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestReviewClaimProcessHelper$")
+					cmd.Env = append(os.Environ(), "ZEO_REVIEW_CLAIM_ROOT="+s.Root, "ZEO_REVIEW_CLAIM_CRASH=0")
+					raw, err := cmd.CombinedOutput()
+					results <- outcome{raw, err}
+				}()
+			}
+			claimed, existing := 0, 0
+			for i := 0; i < 6; i++ {
+				result := <-results
+				if result.err != nil {
+					t.Fatalf("claim helper: %v %s", result.err, result.raw)
+				}
+				if strings.Contains(string(result.raw), "CLAIMED-REVIEW") {
+					claimed++
+				}
+				if strings.Contains(string(result.raw), "EXISTING-REVIEW") {
+					existing++
+				}
+			}
+			if claimed != 1 || existing != 5 {
+				t.Fatalf("claimed=%d existing=%d", claimed, existing)
+			}
+		})
+	}
+}
+
+func TestReviewClaimProcessHelper(t *testing.T) {
+	root := os.Getenv("ZEO_REVIEW_CLAIM_ROOT")
+	if root == "" {
+		t.Skip("owned child only")
+	}
+	s := Store{Root: root}
+	claim, err := s.BeginReviewAttempt(project(), ReviewAttemptRequest{SessionID: "review-session", Input: reviewWorkInput(), Generation: 1}, "review-capsule", 102)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if os.Getenv("ZEO_REVIEW_CLAIM_CRASH") == "1" {
+		if claim.State != "CLAIMED" {
+			t.Fatal(claim)
+		}
+		os.Exit(17)
+	}
+	if claim.State != "CLAIMED" && claim.State != "EXISTING" {
+		t.Fatal(claim)
+	}
+	fmt.Println(claim.State + "-REVIEW")
+}
diff --git a/internal/organization/review_findings.go b/internal/organization/review_findings.go
new file mode 100644
index 0000000..90f45d8
--- /dev/null
+++ b/internal/organization/review_findings.go
@@ -0,0 +1,135 @@
+package organization
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"errors"
+	"path/filepath"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+type ReviewFindingsRecord struct {
+	SchemaVersion int                     `json:"schema_version"`
+	AttemptID     string                  `json:"attempt_id"`
+	Artifact      reviewartifact.Findings `json:"artifact"`
+}
+
+// RecordReviewFindings extends the existing work journal. Canonical work and a
+// current seat binding authorize the write; the model output cannot supply its
+// own work identity. An AUTHORIZED receipt acknowledges storage only, never
+// independent approval, CI success, or a merge decision.
+func (s Store) RecordReviewFindings(project Project, attemptID string, artifact reviewartifact.Findings, capsule string, subject int64) (Receipt, error) {
+	a, err := s.LoadAttempt(attemptID)
+	if err != nil {
+		return Receipt{}, err
+	}
+	if a.AttemptID != attemptID || a.Validate() != nil || a.ReviewInput == nil {
+		return refused(attemptID, errors.New("organization.review_attempt_required")), nil
+	}
+	packet, err := s.LoadPacket(a.PacketID)
+	if err != nil {
+		return Receipt{}, err
+	}
+	if packet.Validate(project) != nil || packet.PacketID != a.PacketID || packet.OwnerSeat != a.Seat || packet.ReviewAdmission == nil || !packet.ReviewAdmission.Allows(*a.ReviewInput) {
+		return refused(attemptID, errors.New("organization.review_lane_mismatch")), nil
+	}
+	session, err := s.LoadSession(a.SessionID)
+	if err != nil {
+		return Receipt{}, err
+	}
+	if session.SessionID != a.SessionID || session.PacketID != a.PacketID || session.Seat != a.Seat || session.BindingEventID != a.BindingEventID || session.ProviderSessionID != a.ProviderSessionID {
+		return refused(attemptID, errors.New("organization.review_session_mismatch")), nil
+	}
+	permission, err := s.ValidateEffect(project, a.Seat, capsule, subject, "")
+	if err != nil || permission.Decision == "REFUSED" {
+		return permission, err
+	}
+	if permission.EventID != a.BindingEventID {
+		return refused(attemptID, errors.New("organization.review_binding_changed")), nil
+	}
+	if err := artifact.Validate(*a.ReviewInput); err != nil {
+		return refused(attemptID, err), nil
+	}
+	record := ReviewFindingsRecord{SchemaVersion: 1, AttemptID: attemptID, Artifact: artifact}
+	b, err := canonical(record)
+	if err != nil {
+		return Receipt{}, err
+	}
+	if len(b) > authorityjson.MaxBytes {
+		return refused(attemptID, errors.New("organization.review_artifact_too_large")), nil
+	}
+	sum := sha256.Sum256(b)
+	status, err := s.InspectStatus(project)
+	if err != nil {
+		return Receipt{}, err
+	}
+	var expected BindingEvent
+	for _, current := range status.Bindings {
+		if current.EventID == a.BindingEventID && current.Seat == a.Seat {
+			expected = current
+		}
+	}
+	if expected.EventID == "" {
+		return refused(attemptID, errors.New("organization.review_binding_changed")), nil
+	}
+	claim, present, err := s.OwnershipStatusFor(packet.OwnershipKey)
+	if err != nil {
+		return Receipt{}, err
+	}
+	if !present || claim.State != OwnershipHeld || claim.SessionID != session.SessionID || claim.PacketID != packet.PacketID || claim.Seat != a.Seat {
+		return refused(attemptID, ErrOwnershipFenceLost), nil
+	}
+	var receipt Receipt
+	err = s.WithCurrentBinding(project, expected, func() error {
+		if expected.Revoked {
+			return errors.New("organization.binding_revoked")
+		}
+		if expected.ExpiresAt != "" {
+			end, err := time.Parse(time.RFC3339, expected.ExpiresAt)
+			if err != nil || !time.Now().UTC().Before(end) {
+				return errors.New("organization.binding_expired")
+			}
+		}
+		return s.WithOwnershipClaims([]OwnershipClaim{claim}, func() error {
+			var err error
+			receipt, err = s.writeWork("review-findings", "review-"+hex.EncodeToString(sum[:]), record)
+			return err
+		})
+	})
+	return receipt, err
+}
+
+// ReadReviewFindings works from retained journal bytes, even after the seat
+// rotates or the provider is offline. It verifies canonical content identity
+// and the original attempt binding; it never grants current execution rights.
+func (s Store) ReadReviewFindings(id string) (ReviewFindingsRecord, error) {
+	var record ReviewFindingsRecord
+	if validateRecordID(id) != nil {
+		return record, ErrRecordIDInvalid
+	}
+	if err := authorityjson.ReadFile(filepath.Join(s.Root, "work", "review-findings", id+".json"), &record); err != nil {
+		return record, err
+	}
+	b, err := canonical(record)
+	if err != nil {
+		return record, err
+	}
+	sum := sha256.Sum256(b)
+	if record.SchemaVersion != 1 || id != "review-"+hex.EncodeToString(sum[:]) {
+		return ReviewFindingsRecord{}, errors.New("organization.review_artifact_identity_mismatch")
+	}
+	a, err := s.LoadAttempt(record.AttemptID)
+	if err != nil {
+		return record, err
+	}
+	if a.AttemptID != record.AttemptID || a.Validate() != nil || a.ReviewInput == nil {
+		return ReviewFindingsRecord{}, errors.New("organization.review_attempt_required")
+	}
+	if err := record.Artifact.Validate(*a.ReviewInput); err != nil {
+		return ReviewFindingsRecord{}, err
+	}
+	return record, nil
+}
diff --git a/internal/organization/review_findings_test.go b/internal/organization/review_findings_test.go
new file mode 100644
index 0000000..985c6d5
--- /dev/null
+++ b/internal/organization/review_findings_test.go
@@ -0,0 +1,68 @@
+package organization
+
+import (
+	"reflect"
+	"strings"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func TestReviewFindingsUseCanonicalWorkAndCannotGrantApproval(t *testing.T) {
+	s, p, b, session, input := reviewWorkFixture(t)
+	claim, err := s.BeginReviewAttempt(p, ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1}, b.CapsuleID, 102)
+	if err != nil || claim.State != "CLAIMED" {
+		t.Fatal(claim, err)
+	}
+	attempt := claim.Attempt
+	artifact := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: input, Status: "PASS", Coverage: "complete"}
+	first, err := s.RecordReviewFindings(p, attempt.AttemptID, artifact, b.CapsuleID, 102)
+	if err != nil || first.Decision != "AUTHORIZED" {
+		t.Fatal(first, err)
+	}
+	second, err := s.RecordReviewFindings(p, attempt.AttemptID, artifact, b.CapsuleID, 102)
+	if err != nil || !reflect.DeepEqual(first, second) {
+		t.Fatal("replay changed immutable identity", first, second, err)
+	}
+	record, err := s.ReadReviewFindings(first.EventID)
+	if err != nil || record.Artifact.Authority != "INFORMATIONAL" || record.Artifact.Input != input {
+		t.Fatal(record, err)
+	}
+	before, err := snapshotTree(s.Root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	bad := artifact
+	bad.Input.HeadSHA = strings.Repeat("e", 40)
+	for _, call := range []func() (Receipt, error){
+		func() (Receipt, error) { return s.RecordReviewFindings(p, attempt.AttemptID, bad, b.CapsuleID, 102) },
+		func() (Receipt, error) {
+			return s.RecordReviewFindings(p, attempt.AttemptID, artifact, "wrong-capsule", 102)
+		},
+		func() (Receipt, error) {
+			other := p
+			other.OrganizationID = "other"
+			return s.RecordReviewFindings(other, attempt.AttemptID, artifact, b.CapsuleID, 102)
+		},
+	} {
+		r, err := call()
+		if err != nil || r.Decision != "REFUSED" {
+			t.Fatal(r, err)
+		}
+	}
+	after, err := snapshotTree(s.Root)
+	if err != nil || before != after {
+		t.Fatal("refusal changed journal")
+	}
+	rotated := b
+	rotated.EventID, rotated.SupersedesEventID, rotated.CapsuleID, rotated.LeaseEpoch = "review-binding-next", b.EventID, "next-capsule", 2
+	if r, err := s.Bind(p, rotated); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal(r, err)
+	}
+	if r, err := s.RecordReviewFindings(p, attempt.AttemptID, artifact, rotated.CapsuleID, 102); err != nil || r.Decision != "REFUSED" {
+		t.Fatal("successor reused predecessor attempt", r, err)
+	}
+	if _, err := s.ReadReviewFindings(first.EventID); err != nil {
+		t.Fatal("rotation erased historical findings", err)
+	}
+}
diff --git a/internal/organization/work.go b/internal/organization/work.go
index 3af579f..d768072 100644
--- a/internal/organization/work.go
+++ b/internal/organization/work.go
@@ -8,24 +8,27 @@ import (
 	"path/filepath"
 	"sort"
 	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
 )
 
 // WorkPacket is immutable authorized work; amendments are later records, never edits.
 type WorkPacket struct {
-	SchemaVersion   int      `json:"schema_version"`
-	PacketID        string   `json:"packet_id"`
-	Organization    string   `json:"organization"`
-	ProjectID       string   `json:"project_id"`
-	MandateRefs     []string `json:"mandate_refs"`
-	OwnerSeat       string   `json:"owner_seat"`
-	Scope           []string `json:"scope"`
-	NonGoals        []string `json:"non_goals"`
-	Dependencies    []string `json:"dependencies"`
-	AcceptanceRefs  []string `json:"acceptance_refs"`
-	Targets         []string `json:"targets"`
-	Baselines       []string `json:"baselines"`
-	OwnershipKey    string   `json:"ownership_key"`
-	AuthorizationID string   `json:"authorization_id"`
+	ReviewAdmission *reviewartifact.Admission `json:"review_admission,omitempty"`
+	SchemaVersion   int                       `json:"schema_version"`
+	PacketID        string                    `json:"packet_id"`
+	Organization    string                    `json:"organization"`
+	ProjectID       string                    `json:"project_id"`
+	MandateRefs     []string                  `json:"mandate_refs"`
+	OwnerSeat       string                    `json:"owner_seat"`
+	Scope           []string                  `json:"scope"`
+	NonGoals        []string                  `json:"non_goals"`
+	Dependencies    []string                  `json:"dependencies"`
+	AcceptanceRefs  []string                  `json:"acceptance_refs"`
+	Targets         []string                  `json:"targets"`
+	Baselines       []string                  `json:"baselines"`
+	OwnershipKey    string                    `json:"ownership_key"`
+	AuthorizationID string                    `json:"authorization_id"`
 }
 type DeliverySession struct {
 	SchemaVersion     int    `json:"schema_version"`
@@ -39,6 +42,9 @@ type DeliverySession struct {
 	CheckpointID      string `json:"checkpoint_id,omitempty"`
 }
 type Attempt struct {
+	ReviewInput      *reviewartifact.Input `json:"review_input,omitempty"`
+	ReviewGeneration uint64                `json:"review_generation,omitempty"`
+	ReviewSupersedes string                `json:"review_supersedes,omitempty"`
 	// RecoveryRoot opts this admitted attempt into effect-side broker fencing.
 	RecoveryRoot         string `json:"recovery_root,omitempty"`
 	SchemaVersion        int    `json:"schema_version"`
@@ -75,6 +81,9 @@ type WorkStatus struct {
 }
 
 func (p WorkPacket) Validate(project Project) error {
+	if p.ReviewAdmission != nil && (p.ReviewAdmission.Validate() != nil || p.ReviewAdmission.ReviewerRole != p.OwnerSeat) {
+		return errors.New("organization.review_admission_invalid")
+	}
 	if p.SchemaVersion != SchemaVersion || p.PacketID == "" || p.Organization != project.OrganizationID || p.ProjectID != project.ProjectID || !contains(project.Seats, p.OwnerSeat) || p.OwnershipKey == "" || p.AuthorizationID == "" || len(p.MandateRefs) == 0 || len(p.Scope) == 0 || len(p.AcceptanceRefs) == 0 || len(p.Baselines) == 0 {
 		return errors.New("organization.packet_invalid")
 	}
@@ -87,6 +96,21 @@ func (p WorkPacket) Validate(project Project) error {
 	return nil
 }
 func (a Attempt) Validate() error {
+	if a.ReviewInput != nil && a.ReviewInput.Validate() != nil {
+		return errors.New("organization.review_input_invalid")
+	}
+	if a.ReviewInput != nil && (a.ReviewGeneration < 1 || a.ReviewGeneration > 1000 || (a.ReviewSupersedes != "" && validateRecordID(a.ReviewSupersedes) != nil)) {
+		return errors.New("organization.review_generation_invalid")
+	}
+	if a.ReviewInput == nil && (a.ReviewGeneration != 0 || a.ReviewSupersedes != "") {
+		return errors.New("organization.review_input_required")
+	}
+	if a.ReviewInput != nil {
+		id, err := reviewAttemptID(*a.ReviewInput, a.ReviewGeneration)
+		if err != nil || a.AttemptID != id || a.ReviewInput.ReviewerRole != a.Seat || a.ReviewSupersedes == id {
+			return errors.New("organization.review_identity_invalid")
+		}
+	}
 	if a.SchemaVersion != SchemaVersion || a.AttemptID == "" || a.PacketID == "" || a.SessionID == "" || a.Seat == "" || a.BindingEventID == "" || a.ProviderSessionID == "" || a.StartedAt == "" {
 		return errors.New("organization.attempt_invalid")
 	}
@@ -144,6 +168,9 @@ func (s Store) OpenSession(project Project, packet WorkPacket, session DeliveryS
 	return s.writeWork("sessions", session.SessionID, session)
 }
 func (s Store) BeginAttempt(session DeliverySession, attempt Attempt) (Receipt, error) {
+	if attempt.ReviewInput != nil || reviewAttemptIDPattern.MatchString(attempt.AttemptID) {
+		return refused(attempt.AttemptID, errors.New("organization.review_claim_required")), nil
+	}
 	if attempt.Validate() != nil || attempt.SessionID != session.SessionID || attempt.PacketID != session.PacketID || attempt.Seat != session.Seat {
 		return refused(attempt.AttemptID, errors.New("organization.attempt_invalid")), nil
 	}
diff --git a/internal/reviewartifact/admission.go b/internal/reviewartifact/admission.go
new file mode 100644
index 0000000..0357645
--- /dev/null
+++ b/internal/reviewartifact/admission.go
@@ -0,0 +1,58 @@
+package reviewartifact
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"encoding/json"
+	"errors"
+)
+
+// Admission is an explicit review lane in an already admitted work packet.
+// Inventory discovery and model output cannot expand its repository/PR scope.
+type Admission struct {
+	Repository         string `json:"repository"`
+	PullRequests       []int  `json:"pull_requests"`
+	ReviewPolicyDigest string `json:"review_policy_digest"`
+	ReviewerRole       string `json:"reviewer_role"`
+	ModelID            string `json:"model_id"`
+	PromptDigest       string `json:"prompt_digest"`
+}
+
+func (a Admission) Validate() error {
+	probe := Input{Repository: a.Repository, PullRequest: 1, HeadSHA: "0000000000000000000000000000000000000000", ComparisonBaseSHA: "0000000000000000000000000000000000000000", ReviewPolicyDigest: a.ReviewPolicyDigest, ReviewerRole: a.ReviewerRole, ModelID: a.ModelID, PromptDigest: a.PromptDigest}
+	if probe.Validate() != nil || len(a.PullRequests) < 1 || len(a.PullRequests) > 128 {
+		return errors.New("review.admission_invalid")
+	}
+	seen := map[int]bool{}
+	for _, pr := range a.PullRequests {
+		if pr < 1 || seen[pr] {
+			return errors.New("review.admission_invalid")
+		}
+		seen[pr] = true
+	}
+	return nil
+}
+
+func (a Admission) Allows(i Input) bool {
+	if a.Validate() != nil || i.Validate() != nil || a.Repository != i.Repository || a.ReviewPolicyDigest != i.ReviewPolicyDigest || a.ReviewerRole != i.ReviewerRole || a.ModelID != i.ModelID || a.PromptDigest != i.PromptDigest {
+		return false
+	}
+	for _, pr := range a.PullRequests {
+		if pr == i.PullRequest {
+			return true
+		}
+	}
+	return false
+}
+
+func (i Input) Key() (string, error) {
+	if err := i.Validate(); err != nil {
+		return "", err
+	}
+	b, err := json.Marshal(i)
+	if err != nil {
+		return "", err
+	}
+	sum := sha256.Sum256(b)
+	return hex.EncodeToString(sum[:]), nil
+}
diff --git a/internal/reviewartifact/findings.go b/internal/reviewartifact/findings.go
new file mode 100644
index 0000000..c4b2b82
--- /dev/null
+++ b/internal/reviewartifact/findings.go
@@ -0,0 +1,193 @@
+// Package reviewartifact holds informational model findings. These types are
+// deliberately separate from governance.ReviewEvidence and grant no approval.
+package reviewartifact
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"encoding/json"
+	"errors"
+	"path"
+	"regexp"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+)
+
+var shaPattern = regexp.MustCompile(`^[a-f0-9]{40}$`)
+var digestPattern = regexp.MustCompile(`^sha256:[a-f0-9]{64}$`)
+var repositoryPattern = regexp.MustCompile(`^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$`)
+var idPattern = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$`)
+
+// Input comes from admitted runtime work, never from a model's chosen output.
+// Model and prompt identity are retained beside the exact source/policy tuple.
+type Input struct {
+	Repository         string `json:"repository"`
+	PullRequest        int    `json:"pull_request"`
+	HeadSHA            string `json:"head_sha"`
+	ComparisonBaseSHA  string `json:"comparison_base_sha"`
+	ReviewPolicyDigest string `json:"review_policy_digest"`
+	ReviewerRole       string `json:"reviewer_role"`
+	ModelID            string `json:"model_id"`
+	PromptDigest       string `json:"prompt_digest"`
+}
+
+func (i Input) Validate() error {
+	if len(i.Repository) > 200 || !repositoryPattern.MatchString(i.Repository) || i.PullRequest < 1 || !shaPattern.MatchString(i.HeadSHA) || !shaPattern.MatchString(i.ComparisonBaseSHA) || !digestPattern.MatchString(i.ReviewPolicyDigest) || !idPattern.MatchString(i.ReviewerRole) || !idPattern.MatchString(i.ModelID) || !digestPattern.MatchString(i.PromptDigest) {
+		return errors.New("review.input_invalid")
+	}
+	return nil
+}
+
+type Location struct {
+	Path      string `json:"path"`
+	StartLine int    `json:"start_line"`
+	EndLine   int    `json:"end_line"`
+}
+
+type Finding struct {
+	ID              string    `json:"id"`
+	Severity        string    `json:"severity"`
+	Problem         string    `json:"problem"`
+	SuggestedFix    string    `json:"suggested_fix"`
+	Location        *Location `json:"location,omitempty"`
+	EvidenceDigests []string  `json:"evidence_digests"`
+}
+
+type Findings struct {
+	Schema       string    `json:"schema"`
+	Authority    string    `json:"authority"`
+	Input        Input     `json:"input"`
+	Status       string    `json:"status"`
+	Coverage     string    `json:"coverage"`
+	UnableReason string    `json:"unable_reason,omitempty"`
+	Findings     []Finding `json:"findings"`
+}
+
+func Parse(raw []byte, expected Input) (Findings, error) {
+	var out Findings
+	if authorityjson.Decode(raw, &out) != nil {
+		return out, errors.New("review.artifact_malformed")
+	}
+	if err := out.Validate(expected); err != nil {
+		return Findings{}, err
+	}
+	return out, nil
+}
+
+func (f Findings) Validate(expected Input) error {
+	if expected.Validate() != nil || f.Input != expected {
+		return errors.New("review.input_mismatch")
+	}
+	if f.Schema != "zeo.review-findings/v1" || f.Authority != "INFORMATIONAL" || len(f.Findings) > 128 {
+		return errors.New("review.artifact_invalid")
+	}
+	if f.UnableReason != "" && !boundedText(f.UnableReason, 4096) {
+		return errors.New("review.artifact_invalid")
+	}
+	switch f.Coverage {
+	case "complete", "partial", "unavailable":
+	default:
+		return errors.New("review.coverage_invalid")
+	}
+	switch f.Status {
+	case "PASS":
+		if f.Coverage != "complete" || len(f.Findings) != 0 || f.UnableReason != "" {
+			return errors.New("review.incomplete_cannot_pass")
+		}
+	case "FAIL":
+		if len(f.Findings) == 0 {
+			return errors.New("review.failure_evidence_missing")
+		}
+	case "UNABLE":
+		if !boundedText(f.UnableReason, 4096) {
+			return errors.New("review.unavailable_reason_missing")
+		}
+	default:
+		return errors.New("review.status_invalid")
+	}
+	seen := map[string]bool{}
+	for _, finding := range f.Findings {
+		if !idPattern.MatchString(finding.ID) || seen[finding.ID] || !boundedText(finding.Problem, 8192) || !boundedText(finding.SuggestedFix, 8192) {
+			return errors.New("review.finding_invalid")
+		}
+		seen[finding.ID] = true
+		switch finding.Severity {
+		case "info", "low", "medium", "high", "critical":
+		default:
+			return errors.New("review.severity_invalid")
+		}
+		if loc := finding.Location; loc != nil {
+			if loc.Path == "" || loc.Path == "." || len(loc.Path) > 1024 || path.IsAbs(loc.Path) || path.Clean(loc.Path) != loc.Path || loc.Path == ".." || strings.HasPrefix(loc.Path, "../") || strings.ContainsAny(loc.Path, "\\\x00\r\n") || loc.StartLine < 1 || loc.EndLine < loc.StartLine || loc.EndLine-loc.StartLine > 10000 {
+				return errors.New("review.location_invalid")
+			}
+		}
+		if !validEvidence(finding.EvidenceDigests) {
+			return errors.New("review.evidence_invalid")
+		}
+	}
+	return nil
+}
+
+func boundedText(value string, limit int) bool {
+	return strings.TrimSpace(value) != "" && len(value) <= limit && !strings.ContainsRune(value, '\x00')
+}
+func validEvidence(refs []string) bool {
+	if len(refs) == 0 || len(refs) > 32 {
+		return false
+	}
+	seen := map[string]bool{}
+	for _, ref := range refs {
+		if !digestPattern.MatchString(ref) || seen[ref] {
+			return false
+		}
+		seen[ref] = true
+	}
+	return true
+}
+
+func (f Findings) Digest() (string, error) {
+	if err := f.Validate(f.Input); err != nil {
+		return "", err
+	}
+	b, err := json.Marshal(f)
+	if err != nil {
+		return "", err
+	}
+	sum := sha256.Sum256(b)
+	return "sha256:" + hex.EncodeToString(sum[:]), nil
+}
+
+// Dispositions are seat work and retain the evidence behind each decision.
+// They do not change the source review or turn a finding into an approval.
+type Disposition struct {
+	FindingID       string   `json:"finding_id"`
+	State           string   `json:"state"`
+	Rationale       string   `json:"rationale"`
+	EvidenceDigests []string `json:"evidence_digests"`
+}
+
+func ValidateDispositions(f Findings, dispositions []Disposition) error {
+	if err := f.Validate(f.Input); err != nil {
+		return err
+	}
+	if len(dispositions) != len(f.Findings) {
+		return errors.New("review.dispositions_incomplete")
+	}
+	known := map[string]bool{}
+	for _, finding := range f.Findings {
+		known[finding.ID] = true
+	}
+	for _, d := range dispositions {
+		if !known[d.FindingID] || !boundedText(d.Rationale, 4096) || !validEvidence(d.EvidenceDigests) {
+			return errors.New("review.disposition_invalid")
+		}
+		delete(known, d.FindingID)
+		switch d.State {
+		case "fixed", "accepted", "not_applicable", "deferred":
+		default:
+			return errors.New("review.disposition_invalid")
+		}
+	}
+	return nil
+}
diff --git a/internal/reviewartifact/findings_test.go b/internal/reviewartifact/findings_test.go
new file mode 100644
index 0000000..9fdde40
--- /dev/null
+++ b/internal/reviewartifact/findings_test.go
@@ -0,0 +1,76 @@
+package reviewartifact
+
+import (
+	"encoding/json"
+	"strings"
+	"testing"
+)
+
+func fixtureInput() Input {
+	return Input{Repository: "owner/repo", PullRequest: 132, HeadSHA: strings.Repeat("a", 40), ComparisonBaseSHA: strings.Repeat("b", 40), ReviewPolicyDigest: "sha256:" + strings.Repeat("c", 64), ReviewerRole: "sparring", ModelID: "model-fixture", PromptDigest: "sha256:" + strings.Repeat("d", 64)}
+}
+func fixtureFindings() Findings {
+	return Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: fixtureInput(), Status: "FAIL", Coverage: "complete", Findings: []Finding{{ID: "missing-readback", Severity: "high", Problem: "Write acknowledgement is not independently observed.", SuggestedFix: "Read the effect back before acknowledging publication.", Location: &Location{Path: "internal/example.go", StartLine: 10, EndLine: 12}, EvidenceDigests: []string{"sha256:" + strings.Repeat("e", 64)}}}}
+}
+
+func TestReviewFindingsRequireExactRuntimeInputAndCompleteCoverage(t *testing.T) {
+	for _, mutate := range []func(*Findings){
+		func(f *Findings) { f.Input.HeadSHA = strings.Repeat("f", 40) },
+		func(f *Findings) { f.Input.ComparisonBaseSHA = strings.Repeat("f", 40) },
+		func(f *Findings) { f.Input.ReviewPolicyDigest = "sha256:" + strings.Repeat("f", 64) },
+		func(f *Findings) { f.Input.ReviewerRole = "author" },
+		func(f *Findings) { f.Input.ModelID = "other" },
+		func(f *Findings) { f.Input.PromptDigest = "sha256:" + strings.Repeat("f", 64) },
+		func(f *Findings) { f.Authority = "APPROVAL" },
+		func(f *Findings) { f.Status = "PASS" },
+		func(f *Findings) { f.Status = "PASS"; f.Findings = nil; f.Coverage = "partial" },
+		func(f *Findings) { f.Status = "UNABLE" },
+		func(f *Findings) { f.Findings[0].Location.Path = "../outside" },
+		func(f *Findings) { f.Findings[0].EvidenceDigests = nil },
+		func(f *Findings) { f.Findings = append(f.Findings, f.Findings[0]) },
+	} {
+		f := fixtureFindings()
+		mutate(&f)
+		b, _ := json.Marshal(f)
+		if _, err := Parse(b, fixtureInput()); err == nil {
+			t.Fatal("invalid finding became admitted data")
+		}
+	}
+	f := fixtureFindings()
+	b, _ := json.Marshal(f)
+	parsed, err := Parse(b, fixtureInput())
+	if err != nil {
+		t.Fatal(err)
+	}
+	digest, err := parsed.Digest()
+	if err != nil || !digestPattern.MatchString(digest) {
+		t.Fatal(digest, err)
+	}
+	if _, err := Parse(append([]byte(`{"approval":true,`), b[1:]...), fixtureInput()); err == nil {
+		t.Fatal("authority field accepted")
+	}
+	f.Status, f.Coverage, f.UnableReason = "UNABLE", "partial", "Reviewer timed out after inspecting one file."
+	if err := f.Validate(fixtureInput()); err != nil {
+		t.Fatal("partial findings were lost", err)
+	}
+	f.Status, f.Coverage, f.UnableReason, f.Findings = "PASS", "complete", "", nil
+	if err := f.Validate(fixtureInput()); err != nil {
+		t.Fatal(err)
+	}
+}
+
+func TestDispositionsCannotDropFindingsOrInventEvidence(t *testing.T) {
+	f := fixtureFindings()
+	d := Disposition{FindingID: f.Findings[0].ID, State: "fixed", Rationale: "A later authoring attempt added an independent readback.", EvidenceDigests: []string{"sha256:" + strings.Repeat("f", 64)}}
+	if err := ValidateDispositions(f, []Disposition{d}); err != nil {
+		t.Fatal(err)
+	}
+	for _, bad := range [][]Disposition{nil, {d, d}, {{FindingID: "unknown", State: "fixed", Rationale: d.Rationale, EvidenceDigests: d.EvidenceDigests}}, {{FindingID: d.FindingID, State: "fixed", Rationale: d.Rationale}}} {
+		if err := ValidateDispositions(f, bad); err == nil {
+			t.Fatal("incomplete disposition accepted")
+		}
+	}
+	if f.Status != "FAIL" {
+		t.Fatal("disposition rewrote the original review")
+	}
+}
diff --git a/internal/reviewartifact/synthesis.go b/internal/reviewartifact/synthesis.go
new file mode 100644
index 0000000..0628866
--- /dev/null
+++ b/internal/reviewartifact/synthesis.go
@@ -0,0 +1,98 @@
+package reviewartifact
+
+import (
+	"errors"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+)
+
+type Disagreement struct {
+	MemberDigests []string `json:"member_digests"`
+	Reason        string   `json:"reason"`
+}
+
+// Synthesis is a second informational artifact that retains every member.
+// A partial/unavailable member or unresolved failure cannot disappear behind
+// an optimistic synthesized result. Disposition is a separate retained act.
+type Synthesis struct {
+	Schema        string         `json:"schema"`
+	Authority     string         `json:"authority"`
+	Input         Input          `json:"input"`
+	Status        string         `json:"status"`
+	Coverage      string         `json:"coverage"`
+	MemberDigests []string       `json:"member_digests"`
+	Disagreements []Disagreement `json:"disagreements"`
+}
+
+func ParseSynthesis(raw []byte, expected Input, members map[string]Findings) (Synthesis, error) {
+	var out Synthesis
+	if authorityjson.Decode(raw, &out) != nil {
+		return out, errors.New("review.synthesis_malformed")
+	}
+	if err := out.Validate(expected, members); err != nil {
+		return Synthesis{}, err
+	}
+	return out, nil
+}
+
+func (s Synthesis) Validate(expected Input, members map[string]Findings) error {
+	if expected.Validate() != nil || s.Input != expected {
+		return errors.New("review.input_mismatch")
+	}
+	if s.Schema != "zeo.review-synthesis/v1" || s.Authority != "INFORMATIONAL" || len(s.MemberDigests) < 2 || len(s.MemberDigests) > 8 || len(members) != len(s.MemberDigests) || len(s.Disagreements) > 32 {
+		return errors.New("review.synthesis_invalid")
+	}
+	seen := map[string]bool{}
+	wantStatus, wantCoverage := "PASS", "complete"
+	for _, digest := range s.MemberDigests {
+		member, ok := members[digest]
+		actual, err := member.Digest()
+		if !ok || err != nil || digest != actual || seen[digest] {
+			return errors.New("review.synthesis_member_invalid")
+		}
+		seen[digest] = true
+		if member.Input.Repository != expected.Repository || member.Input.PullRequest != expected.PullRequest || member.Input.HeadSHA != expected.HeadSHA || member.Input.ComparisonBaseSHA != expected.ComparisonBaseSHA || member.Input.ReviewPolicyDigest != expected.ReviewPolicyDigest {
+			return errors.New("review.synthesis_source_mismatch")
+		}
+		if member.Coverage != "complete" || member.Status == "UNABLE" {
+			wantStatus, wantCoverage = "UNABLE", "partial"
+		} else if member.Status == "FAIL" && wantStatus != "UNABLE" {
+			wantStatus = "FAIL"
+		}
+	}
+	if s.Status != wantStatus || s.Coverage != wantCoverage {
+		return errors.New("review.synthesis_hides_member_outcome")
+	}
+	for _, d := range s.Disagreements {
+		if !boundedText(d.Reason, 4096) || len(d.MemberDigests) < 2 || len(d.MemberDigests) > len(s.MemberDigests) {
+			return errors.New("review.disagreement_invalid")
+		}
+		unique := map[string]bool{}
+		for _, digest := range d.MemberDigests {
+			if !seen[digest] || unique[digest] {
+				return errors.New("review.disagreement_invalid")
+			}
+			unique[digest] = true
+		}
+	}
+	for i, left := range s.MemberDigests {
+		for _, right := range s.MemberDigests[i+1:] {
+			if members[left].Status == members[right].Status {
+				continue
+			}
+			retained := false
+			for _, d := range s.Disagreements {
+				l, r := false, false
+				for _, ref := range d.MemberDigests {
+					l = l || ref == left
+					r = r || ref == right
+				}
+				retained = retained || (l && r)
+			}
+			if !retained {
+				return errors.New("review.disagreement_missing")
+			}
+		}
+	}
+	return nil
+}
diff --git a/internal/reviewartifact/synthesis_test.go b/internal/reviewartifact/synthesis_test.go
new file mode 100644
index 0000000..acf3ac4
--- /dev/null
+++ b/internal/reviewartifact/synthesis_test.go
@@ -0,0 +1,58 @@
+package reviewartifact
+
+import "testing"
+
+func TestSynthesisRetainsDisagreementAndPartialMembers(t *testing.T) {
+	failed := fixtureFindings()
+	passed := fixtureFindings()
+	passed.Input.ReviewerRole = "design"
+	passed.Status = "PASS"
+	passed.Findings = nil
+	left, err := failed.Digest()
+	if err != nil {
+		t.Fatal(err)
+	}
+	right, err := passed.Digest()
+	if err != nil {
+		t.Fatal(err)
+	}
+	members := map[string]Findings{left: failed, right: passed}
+	input := fixtureInput()
+	input.ReviewerRole = "synthesis"
+	s := Synthesis{Schema: "zeo.review-synthesis/v1", Authority: "INFORMATIONAL", Input: input, Status: "FAIL", Coverage: "complete", MemberDigests: []string{left, right}, Disagreements: []Disagreement{{MemberDigests: []string{left, right}, Reason: "Correctness found a defect; design found none."}}}
+	if err := s.Validate(input, members); err != nil {
+		t.Fatal(err)
+	}
+	green := s
+	green.Status = "PASS"
+	if err := green.Validate(input, members); err == nil {
+		t.Fatal("failure hidden by synthesis")
+	}
+	quiet := s
+	quiet.Disagreements = nil
+	if err := quiet.Validate(input, members); err == nil {
+		t.Fatal("disagreement discarded")
+	}
+	partial := passed
+	partial.Status = "UNABLE"
+	partial.Coverage = "partial"
+	partial.UnableReason = "Review budget exhausted."
+	partialDigest, err := partial.Digest()
+	if err != nil {
+		t.Fatal(err)
+	}
+	members = map[string]Findings{left: failed, partialDigest: partial}
+	s.MemberDigests = []string{left, partialDigest}
+	s.Disagreements[0].MemberDigests = s.MemberDigests
+	if err := s.Validate(input, members); err == nil {
+		t.Fatal("unavailable member hidden")
+	}
+	s.Status, s.Coverage = "UNABLE", "partial"
+	if err := s.Validate(input, members); err != nil {
+		t.Fatal(err)
+	}
+	s.MemberDigests = []string{left, left}
+	if err := s.Validate(input, members); err == nil {
+		t.Fatal("duplicated member substituted for missing evidence")
+	}
+}
````
