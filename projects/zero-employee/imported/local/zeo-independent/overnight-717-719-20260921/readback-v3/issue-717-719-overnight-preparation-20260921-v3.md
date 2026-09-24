# Issues 717 / 719: overnight preparation checkpoint 3

Status: PREPARED / UNQUALIFIED. No candidate compilation, behavioral test,
qualification run, source push, binary activation or new-code live publication.
Normal formatting/static commit checks passed. The full objective remains open.

This packet contains the exact patch after checkpoint2 head23fc8e5 through the
head printed below, plus the current scope document. Earlier source remains in
checkpoint1/comment5755145361 and checkpoint2/comment5755497134 on issue717.

New integration: historical informational findings and attributed dispositions
appear in the existing Architect socket inspection. Reads verify canonical
private artifact/attempt/packet/session provenance. Superseded and UNABLE reviews
remain visible; RECORDED_CLAIMS never means a claimed fix passed a gate or an
independent review. Dispositions require explicit artifact targets in canonical
admitted authoring work and current binding/ownership; originals remain immutable.

Recovery review fixes: joined failures retain authentication holds; explicitly
admitted v2 master review roles are accepted; publication checks private evidence
and prior receipt identity before provider access; review writers check lease
expiry after acquiring BOTH binding and ownership locks. Fixtures are retained,
including a writer waiting on ownership beyond lease expiry. They have NOT run.

C1 remains unresolved in executable behavior. The added design explains why
Serve/Fence currently kills active work, why retry-only/skip-stop fixes are
insufficient, and the custody supervisor/drain/unknown-effect proof required.

The prior configured plan/request covers ed1e4b96 ONLY. No execution was dispatched.
The broader current source needs a fresh plan/request covering reviewartifact,
organization and service as well as authorityjson/localci/delivery. Named venue
delegation is still pending. Capacity needs a fresh check; the last retained
host free-space observation was approximately2.9GiB. No storage cleanup occurred.

No reserved operational act was performed: no controller retry/start, worker
reload/relocation, owner/Keychain/ruleset write, act9 revocation or DuckTyper change.
Act9 live marker remains unestablished. Retained PR132 pipeline56 success does not
establish a current-head App attestation. No SOW SHIPPED claim is made.

The full #719 work-ledger design in comment5745116008 remains outstanding, beyond
the review journal. Existing authoring/corpus validation and context-ledger
primitives were identified for reuse; no second authority database was added and
no org repository files were changed. Automatic review assignment/socket writes,
execution/publication bridge and sweeps, credential-free containment, resource
and usage accounting, panels, finite remediation and remaining #717 operations
are still open. See embedded scope and C1 design for precise limits.

## Source head and new commits

```
f5db63e52f78f58faa298fa468568f668f01d68c
6669c9d5b2cf3d56c98dcbb59360f047af5241e6 Preserve authentication holds when lifecycle failures are joined
82c80253e96b9b3e08c0c2ff577ee74614e3dfa1 Specify custody-preserving worker drain and held recovery requirements
6a8dd0463eb0dc6e9a2d094606f946a82fe7efec Expose retained informational findings through existing Architect inspection
8ce1f9eb43912deebf5cc8ac689575b6f11df97f Label retained review source identities explicitly in operator facts
09bcda36a30bd3384abb26d0373080c0274bd1d2 Accept explicitly admitted v2 master review roles in finding identities
1ff880f262bbc659b2f1913b4ba5eb8cf9a497f0 Record review dispositions under explicit canonical authoring work scope
f2ec47fb79535447288321fda0ee9433effb7a48 Project attributed review dispositions without manufacturing resolution
95bcbf870dd2f4f356e5798b0236b7855b602e58 Validate review publication evidence custody before provider access
f5db63e52f78f58faa298fa468568f668f01d68c Fence review journal writes with canonical records and post-lock lease checks
```

## Current scope document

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

## Exact patch since checkpoint 2 (includes C1 design)

````diff
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index 03bcfc6..dac53e3 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -183,3 +183,57 @@ N12's atomic host-wide reservation registry and admission enforcement remain
 outstanding. New fixtures cover cross-root/swapped-port conflicts, provider
 identity, historical reuse, unsafe files and an unchanged empty root. No tests
 were executed and the inventory command has not been run from candidate code.
+
+## A4 / A8 retained findings in the existing inspection path
+
+The existing Architect socket inspection now includes informational review facts
+from the canonical organization work journal, including old attempts and UNABLE
+artifacts. The reader verifies canonical private artifact/attempt/packet/session
+bytes and exact admission provenance, bounds its directory scan and refuses a
+changed or corrupt journal. Reads remain independent of provider/model presence
+and current seat ownership. Facts say RETAINED and do not assert current-source
+eligibility, publication success, approval or a fabricated observation time.
+The existing socket fixture was extended to carry an unavailable review while
+all provider drivers are absent; additional fixtures cover superseded history,
+seat rotation and unsafe/corrupt records. All fixtures remain unexecuted. This
+connects retained findings to the existing projection; execution/publication and
+full source-to-release lifecycle integration remain outstanding.
+
+## A4 disposition journal preparation
+
+Work packets may explicitly name review artifacts they are authorized to
+address. `RecordReviewDisposition` requires that canonical target scope, the
+current bound authoring session and its owned work lane, and a complete set of
+finding decisions with evidence references. The immutable identity is one
+findings artifact plus one authoring attempt; input order is normalized, replay
+is idempotent and a conflicting decision requires a new admitted attempt.
+Original findings are never rewritten. Historical reads verify the work/source
+provenance without requiring a currently live seat. Fixtures cover explicit
+scope, missing findings/evidence, foreign credentials/project, replay conflicts
+and seat rotation. They remain unexecuted. This retains attributed decisions;
+evidence-reference presence does not establish that a claimed fix actually
+passed a fresh gate or independent review. Automatic assignment, socket write
+routing and disposition projection remain outstanding.
+
+Disposition inspection is now connected to the existing Architect fact stream
+as RECORDED_CLAIMS with original-finding and authoring-attempt references. It
+reports claimed-fixed/accepted/not-applicable/deferred counts without copying
+model rationale into operator instructions or asserting gate/approval success.
+Canonical reads retain historical attribution after seat rotation. Automatic
+assignment and socket write routing are still outstanding.
+
+Publication evidence custody was tightened during source review: existing intent
+and receipt bytes now use the private-document reader, effect directories are
+validated before provider access, and retained receipt identity is checked
+before any external observation. Public/symlinked evidence fixtures require
+zero additional provider calls. Typed auth/scope/rate failures remain available
+to callers; POST uncertainty still cannot authorize replay. These fixtures are
+prepared but unexecuted.
+
+Review writer custody now also requires canonical private packet/session/attempt
+bytes, including supersession reads. Lease expiry is checked after acquiring
+both the binding and ownership locks, immediately before the journal write;
+waiting for ownership can no longer outlive an earlier expiry check. Prepared
+concurrency fixtures hold ownership past a valid lease while confirming the
+writer has reached its binding fence, then require refusal and no appended
+claim/findings. These behavioral fixtures remain unexecuted.
diff --git a/docs/worker-custody-recovery-717.md b/docs/worker-custody-recovery-717.md
new file mode 100644
index 0000000..7475937
--- /dev/null
+++ b/docs/worker-custody-recovery-717.md
@@ -0,0 +1,119 @@
+# Worker custody during failed observations (#717 C-1 / F14)
+
+Status: implementation design, not a qualified behavior change. The current
+Serve/Fence path still stops the guest agent. This document records the concrete
+integration constraints found while preparing the #717/#719 source branch.
+
+## Observed code path
+
+`WorkerAdmission.Serve` returns immediately when a periodic `Check` fails. Its
+deferred cleanup invokes `Fence`, then `Quiescent`, then releases ownership only
+if both succeed. `hostWorker.Fence` closes the listener and existing connections,
+exits both SSH masters, pauses the provider, and stops the guest agent service.
+That service stop can interrupt an already assigned workflow. Keeping the owner
+file afterward does not undo the interrupted execution.
+
+The reverse worker tunnel and forward control tunnel are `exec.CommandContext`
+children of Serve's context. The proxy uses a whole-connection `io.Copy` pair;
+it cannot distinguish a request for another workflow from telemetry for a
+running workflow on the same connection. Therefore these shortcuts are unsafe:
+
+- Return from Serve after recording an observation error: cleanup still fences.
+- Skip only `systemctl stop`: closing transport or canceling its parent context
+  can still interrupt the worker's reporting and leave assignment uncertain.
+- Retry `Check` while leaving scheduling enabled: failed custody/capacity proof
+  would continue to admit work during the retry window.
+- Close established gRPC streams to stop new scheduling: existing work shares
+  those streams. A byte proxy is not a method-aware scheduling boundary.
+- Treat empty `docker ps` as idle: an assigned workflow may not have created its
+  first container. Existing `Quiescent` correctly requires the service stopped
+  plus set-wide provider inventory; that proof cannot be reused unchanged for a
+  running service's drain phase.
+
+## Required separation
+
+The supported runtime must distinguish **new scheduling**, **existing execution
+custody**, **provider observation**, and **ownership release**. The installed
+policy, pinned volumes, reserves, guest limits and repository admission remain
+unchanged. A failed read is not evidence that storage identity changed, and a
+successful later read is not permission to forget an unknown provider effect.
+
+| State | New scheduling | Existing execution | Claim/reservation |
+| --- | --- | --- | --- |
+| ENABLED | Allowed after all checks | Observed normally | Held |
+| DRAINING | Independently confirmed paused | Transport and service retained | Held |
+| HELD_UNKNOWN | No new authorization; scheduling control may be uncertain | Retain evidence and custody, escalate | Held |
+| HELD_IDLE | Paused and set-wide idle proved | May close transport and stop service | Held for explicit transition/recovery |
+| RECONCILED | Remains paused | Stopped and independent quiescence proved | Release only through reconciliation |
+
+F14 is the HELD_IDLE behavior: an intentional hold preserves the claim for a
+bounded profile transition. A graceful hold is different from release, and must
+not manufacture a new claim after the old one has been removed.
+
+## Proposed runtime transaction
+
+1. Before enabling a worker, persist the policy/execution custody identity and
+   establish a separately managed custody lifetime. An observer's timeout must
+   not cancel the transport owner. This requires a supported control channel or
+   supervisor; simply detaching an unrecorded goroutine/process is insufficient.
+2. On loss of observation, serialize a durable hold intent before the provider
+   scheduling mutation. Stop admitting new proxy connections; preserve existing
+   connections while independently setting and reading back `no_schedule=true`.
+3. Distinguish a confirmed pause from an unknown pause. After a dropped PATCH
+   response, observe the provider state by exact agent identity before any
+   further mutation. A 401/403 creates an explicit authentication/scope hold;
+   do not poll credentials or replay PATCH automatically. Failure to establish
+   the scheduling boundary must remain visible as HELD_UNKNOWN, not DRAINING.
+4. Once paused, retain the running service and tunnels while reading all admitted
+   repositories' active/pending workflow assignments and guest containers. The
+   scan must be bounded and refuse incomplete pages, missing workflow details,
+   mismatched agent IDs and foreign/unresolved executions. The source set
+   includes both sides of any interrupted profile transition.
+5. Only typed, read-only observation failures may consume an admitted retry
+   budget. Start conservatively with a wrapped storage identity deadline, using
+   F21's call site/mount/cause. A volume UUID mismatch, missing ownership,
+   admission denial, authentication refusal or uncertain mutation is not this
+   retry class. Both attempt count and elapsed time must be explicit policy.
+6. Recovered observations do not silently re-enable scheduling. Drain to an
+   independently established idle boundary and retain HELD_IDLE with its exact
+   evidence. Require the supported retry/transition authorization for enable.
+7. A drain timeout is not a kill deadline and not resource release. Persist the
+   unresolved execution inventory and retain claim/reservation obligations.
+   The custody owner must survive observer restart and expose a supported
+   reconciliation operation. Unknown execution cannot be aged into free space.
+8. Only after idle proof may shutdown close transport, stop the service and run
+   the existing stopped-service plus provider `Quiescent` checks. A requested
+   hold retains ownership; explicit reconciliation may release it.
+
+The startup path also needs this distinction. Today it calls destructive Fence
+before examining a prior claim. Recovery must first identify certain self-owned
+custody under the host reservation lock. Foreign/unreadable ownership cannot
+justify stopping an arbitrary guest. A previous HELD_UNKNOWN state must resume
+observation of the same custody, never create a second executor.
+
+## Required qualification cases
+
+- A storage deadline occurs while an actual workflow executes: provider pause
+  is read back, the workflow completes, logs/receipt remain observable, no
+  `systemctl stop` or transport close occurs before the independent idle proof.
+- A pending workflow is already assigned but has no container: retain custody
+  and wait for its resolved provider outcome; never infer idle from Docker.
+- PATCH accepted / response lost; PATCH rejected; readback lost; 401; scope
+  refusal; provider unavailable: each has an explicit state and no blind replay.
+- Observer cancellation/restart during drain preserves the same transport and
+  durable claim. A custody-process crash becomes an unresolved obligation,
+  never an automatic second Serve/admission.
+- Storage returns to the same identity within the read budget, returns a
+  different UUID, remains unavailable, or reports insufficient capacity: none
+  automatically re-enable scheduling, delete evidence or release reservations.
+- A second runtime root contends for the same venue during every hold state:
+  admission remains refused. Foreign ownership is not mutated during recovery.
+- Explicit hold on an idle worker preserves the owner and permits only the
+  reviewed transition. A normal reconciliation releases only after full proof.
+- Disconnects and SIGTERM are tested separately from forced process death; no
+  claim of graceful survival is inferred from in-process fixture tests alone.
+
+This needs a new qualified binary and a separately reviewed operational cutover.
+The active worker, controller and operator-owned files have not been changed by
+writing this design. F21 diagnostics and F22 scheduling settings are useful
+independent slices; neither is a substitute for custody-safe recovery.
diff --git a/internal/delivery/lifecycle_diagnostic.go b/internal/delivery/lifecycle_diagnostic.go
index 13ffedb..e8f790a 100644
--- a/internal/delivery/lifecycle_diagnostic.go
+++ b/internal/delivery/lifecycle_diagnostic.go
@@ -12,15 +12,41 @@ type LifecycleDiagnostic struct {
 }
 
 func DiagnoseLifecycle(code string) LifecycleDiagnostic {
+	// Cleanup can join a primary failure with another observation failure.
+	// Preserve the most restrictive known next action, particularly an auth
+	// pause, instead of losing it in an undifferentiated unknown diagnostic.
+	selected := diagnoseLifecycleCode("")
+	priority := 0
+	for _, part := range strings.Split(code, "\n") {
+		d := diagnoseLifecycleCode(part)
+		rank := 1
+		switch d.Class {
+		case "unknown":
+			rank = 0
+		case "provider_auth", "provider_scope", "admission_mismatch":
+			rank = 4
+		case "publication_unknown", "receipt_invalid":
+			rank = 3
+		case "executor_unavailable", "provider_unavailable", "provider_invalid":
+			rank = 2
+		}
+		if rank > priority {
+			selected, priority = d, rank
+		}
+	}
+	return selected
+}
+
+func diagnoseLifecycleCode(code string) LifecycleDiagnostic {
 	d := LifecycleDiagnostic{Class: "unknown", Stage: "observation", NextActor: "runtime", SafeAction: "Inspect retained evidence; preserve unresolved effects."}
 	// Match complete fixed codes only. Raw stderr, URLs and credential-bearing
 	// provider bodies cannot become either a classification or display text.
 	switch code {
-	case "ci.server_http_401", "app_auth.installation_token_http_401", "github_app.provider_http_401":
+	case "ci.server_http_401", "ci.worker_provider_http_401", "app_auth.installation_token_http_401", "github_app.provider_http_401", "review.publisher_auth_refused":
 		d = LifecycleDiagnostic{"provider_auth", "provider", "operator", "Repair the admitted identity; do not retry authentication automatically."}
-	case "ci.server_http_403", "app_auth.installation_token_http_403", "github_app.provider_http_403":
+	case "ci.server_http_403", "ci.worker_provider_http_403", "app_auth.installation_token_http_403", "github_app.provider_http_403", "review.publisher_scope_refused":
 		d = LifecycleDiagnostic{"provider_scope", "provider", "operator", "Inspect admitted repository permissions before an explicitly authorized retry."}
-	case "ci.server_http_429", "app_auth.installation_token_http_429", "github_app.provider_http_429":
+	case "ci.server_http_429", "ci.worker_provider_http_429", "app_auth.installation_token_http_429", "github_app.provider_http_429", "review.publisher_rate_limited":
 		d = LifecycleDiagnostic{"rate_limit", "provider", "runtime", "Wait for the provider observation window; reconcile any uncertain write before retrying it."}
 	case "ci.github_source_observation_changed", "ci.github_source_superseded", "ci.server_stale_base", "ci.receipt_superseded":
 		d = LifecycleDiagnostic{"stale_source", "source", "runtime", "Read the current head and comparison target; qualify the admitted current tuple."}
@@ -30,8 +56,10 @@ func DiagnoseLifecycle(code string) LifecycleDiagnostic {
 		d = LifecycleDiagnostic{"admission_mismatch", "admission", "operator", "Compare installed admission digests; qualify any replacement through the supported path."}
 	case "ci.receipt_invalid", "ci.server_evidence_changed_after_signing", "ci.server_range_evidence_incomplete":
 		d = LifecycleDiagnostic{"receipt_invalid", "receipt", "runtime", "Retain the failed evidence and obtain a fresh qualification; never manufacture success."}
-	case "ci.check_not_converged", "ci.server_trigger_requires_reconciliation", "ci.check_conflict":
+	case "ci.check_not_converged", "ci.server_trigger_requires_reconciliation", "ci.check_conflict", "review.publication_requires_reconciliation", "review.publication_identity_conflict", "review.publication_receipt_conflict":
 		d = LifecycleDiagnostic{"publication_unknown", "publication", "runtime", "Observe the existing provider effect by exact identity before any new write."}
+	case "review.publisher_requires_explicit_retry":
+		d = LifecycleDiagnostic{"provider_auth", "publication", "operator", "Inspect the retained authentication or scope hold before an explicitly authorized retry."}
 	case "ci.server_candidate_limit":
 		d = LifecycleDiagnostic{"capacity_deferred", "admission", "runtime", "Wait for an admitted candidate slot; retain this deferred row."}
 	case diagProviderUnavailable:
diff --git a/internal/delivery/provider_diagnostic_test.go b/internal/delivery/provider_diagnostic_test.go
index 4adfa25..075276f 100644
--- a/internal/delivery/provider_diagnostic_test.go
+++ b/internal/delivery/provider_diagnostic_test.go
@@ -30,3 +30,28 @@ func TestProviderDiagnosticPreservesStatusWithoutBodyOrReplay(t *testing.T) {
 		}
 	}
 }
+
+func TestJoinedLifecycleFailuresPreserveAuthenticationPause(t *testing.T) {
+	for _, code := range []string{
+		"ci.storage_identity_unavailable\nci.worker_provider_http_401",
+		"ci.worker_provider_http_401\nci.storage_identity_unavailable",
+		"untrusted private body\nreview.publisher_auth_refused",
+		"ci.check_conflict\nreview.publisher_requires_explicit_retry",
+	} {
+		d := DiagnoseLifecycle(code)
+		if d.Class != "provider_auth" || d.NextActor != "operator" {
+			t.Fatalf("%q: %+v", code, d)
+		}
+		if strings.Contains(fmt.Sprint(d), "private") || strings.Contains(diagnosticCodesOnly(code), "private") {
+			t.Fatal("raw diagnostic leaked")
+		}
+	}
+	for _, code := range []string{"review.publisher_scope_refused", "ci.worker_provider_http_403"} {
+		if d := DiagnoseLifecycle(code); d.Class != "provider_scope" || d.NextActor != "operator" {
+			t.Fatalf("%q: %+v", code, d)
+		}
+	}
+	if d := DiagnoseLifecycle("private URL says ci.worker_provider_http_401"); d.Class != "unknown" {
+		t.Fatalf("classified arbitrary provider body: %+v", d)
+	}
+}
diff --git a/internal/delivery/review_github.go b/internal/delivery/review_github.go
index 4823d81..0d5d942 100644
--- a/internal/delivery/review_github.go
+++ b/internal/delivery/review_github.go
@@ -121,7 +121,7 @@ func (p GitHubReviewComments) request(ctx context.Context, method, path string,
 	case http.StatusForbidden, http.StatusNotFound:
 		return nil, ErrReviewPublisherScope
 	case http.StatusTooManyRequests:
-		return nil, errors.New("review.publisher_rate_limited")
+		return nil, ErrReviewPublisherRate
 	}
 	expected := http.StatusOK
 	if method == http.MethodPost {
diff --git a/internal/delivery/review_publication.go b/internal/delivery/review_publication.go
index 0ae096f..1f543aa 100644
--- a/internal/delivery/review_publication.go
+++ b/internal/delivery/review_publication.go
@@ -12,10 +12,12 @@ import (
 	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
 	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
 )
 
 var ErrReviewPublisherAuth = errors.New("review.publisher_auth_refused")
 var ErrReviewPublisherScope = errors.New("review.publisher_scope_refused")
+var ErrReviewPublisherRate = errors.New("review.publisher_rate_limited")
 var ErrReviewPublicationUnknown = errors.New("review.publication_requires_reconciliation")
 
 // ReviewPublicationIntent must be constructed from canonical admitted work by
@@ -114,6 +116,9 @@ func (s DeliveryEffectStore) PublishOrReconcileReview(ctx context.Context, inten
 	if err != nil {
 		return out, err
 	}
+	if err := prepareReviewEffectDirectory(s.Root, dir); err != nil {
+		return out, err
+	}
 	intentPath, ackPath, holdPath := filepath.Join(dir, "review-intent.json"), filepath.Join(dir, "review-observed.json"), filepath.Join(dir, "review-auth-held.json")
 	if _, err := os.Lstat(holdPath); err == nil {
 		return out, errors.New("review.publisher_requires_explicit_retry")
@@ -133,23 +138,32 @@ func (s DeliveryEffectStore) PublishOrReconcileReview(ctx context.Context, inten
 	}
 	if priorIntent {
 		var prior ReviewPublicationIntent
-		if authorityjson.ReadFile(intentPath, &prior) != nil || localci.Digest(prior) != localci.Digest(intent) {
+		if readReviewEffect(intentPath, &prior) != nil || localci.Digest(prior) != localci.Digest(intent) {
 			return out, errors.New("review.publication_identity_conflict")
 		}
 	}
+	var priorReceipt ReviewPublicationReceipt
+	if priorAck {
+		if readReviewEffect(ackPath, &priorReceipt) != nil || priorReceipt.Schema != "zeo.review-publication/v1" || priorReceipt.EffectID != key || priorReceipt.CommentID < 1 || priorReceipt.ArtifactDigest != intent.ArtifactDigest || priorReceipt.BodyDigest != "sha256:"+localci.BytesDigest([]byte(intent.body())) || priorReceipt.PublisherAppID != intent.PublisherAppID || priorReceipt.PublisherUserID != intent.PublisherUserID || priorReceipt.ObservedAt.IsZero() {
+			return out, errors.New("review.publication_receipt_conflict")
+		}
+	}
 	fail := func(err error) (ReviewPublicationResult, error) {
-		code := "review.publication_observation_failed"
+		failure := errors.New("review.publication_observation_failed")
 		if errors.Is(err, ErrReviewPublisherAuth) {
-			code = ErrReviewPublisherAuth.Error()
+			failure = ErrReviewPublisherAuth
 		} else if errors.Is(err, ErrReviewPublisherScope) {
-			code = ErrReviewPublisherScope.Error()
+			failure = ErrReviewPublisherScope
+		} else if errors.Is(err, ErrReviewPublisherRate) {
+			failure = ErrReviewPublisherRate
 		}
+		code := failure.Error()
 		if code == ErrReviewPublisherAuth.Error() || code == ErrReviewPublisherScope.Error() {
 			if saveErr := writeReviewEffect(holdPath, map[string]string{"state": "HELD", "reason": code}); saveErr != nil {
 				return out, saveErr
 			}
 		}
-		return out, errors.New(code)
+		return out, failure
 	}
 	comments, err := provider.Find(ctx, intent.Input.Repository, intent.Input.PullRequest, intent.marker())
 	if err != nil {
@@ -212,11 +226,10 @@ func (s DeliveryEffectStore) PublishOrReconcileReview(ctx context.Context, inten
 	}
 	receipt := ReviewPublicationReceipt{Schema: "zeo.review-publication/v1", EffectID: key, CommentID: readback.ID, ArtifactDigest: intent.ArtifactDigest, BodyDigest: "sha256:" + localci.BytesDigest([]byte(readback.Body)), PublisherAppID: readback.AppID, PublisherUserID: readback.UserID, ObservedAt: time.Now().UTC()}
 	if priorAck {
-		var prior ReviewPublicationReceipt
-		if authorityjson.ReadFile(ackPath, &prior) != nil || prior.Schema != receipt.Schema || prior.EffectID != key || prior.CommentID != receipt.CommentID || prior.ArtifactDigest != receipt.ArtifactDigest || prior.BodyDigest != receipt.BodyDigest || prior.PublisherAppID != receipt.PublisherAppID || prior.PublisherUserID != receipt.PublisherUserID || prior.ObservedAt.IsZero() {
+		if priorReceipt.CommentID != receipt.CommentID {
 			return out, errors.New("review.publication_receipt_conflict")
 		}
-		receipt = prior
+		receipt = priorReceipt
 	} else if err := writeReviewEffect(ackPath, receipt); err != nil {
 		return out, err
 	}
@@ -265,13 +278,44 @@ func writeReviewEffect(path string, value any) error {
 	if err != nil {
 		return err
 	}
-	if old, err := os.ReadFile(path); err == nil {
+	if exists, err := reviewDocumentExists(path); err != nil {
+		return err
+	} else if exists {
+		old, err := seatprofile.ReadPrivateDocument(path)
+		if err != nil {
+			return errors.New("review.publication_evidence_unsafe")
+		}
 		if string(old) == string(b) {
 			return nil
 		}
 		return errors.New("review.publication_identity_conflict")
-	} else if !errors.Is(err, os.ErrNotExist) {
-		return err
 	}
 	return writeEffectImmutable(path, b)
 }
+
+func readReviewEffect(path string, target any) error {
+	raw, err := seatprofile.ReadPrivateDocument(path)
+	if err != nil || authorityjson.Decode(raw, target) != nil {
+		return errors.New("review.publication_evidence_unsafe")
+	}
+	return nil
+}
+
+func prepareReviewEffectDirectory(root, dir string) error {
+	if seatprofile.ValidatePrivateDirectory(root) != nil {
+		return errors.New("review.publication_evidence_unsafe")
+	}
+	for _, path := range []string{filepath.Join(root, "delivery-effects"), dir} {
+		if _, err := os.Lstat(path); errors.Is(err, os.ErrNotExist) {
+			if err := os.Mkdir(path, 0700); err != nil && !errors.Is(err, os.ErrExist) {
+				return errors.New("review.publication_evidence_unsafe")
+			}
+		} else if err != nil {
+			return errors.New("review.publication_evidence_unsafe")
+		}
+		if seatprofile.ValidatePrivateDirectory(path) != nil {
+			return errors.New("review.publication_evidence_unsafe")
+		}
+	}
+	return nil
+}
diff --git a/internal/delivery/review_publication_test.go b/internal/delivery/review_publication_test.go
index 7df5b78..c51a661 100644
--- a/internal/delivery/review_publication_test.go
+++ b/internal/delivery/review_publication_test.go
@@ -212,3 +212,50 @@ func TestReviewPublicationCrashBeforePostStaysHeldAndDuplicatesRefuse(t *testing
 		t.Fatal("ambiguous effects acquired acknowledgement")
 	}
 }
+
+func TestReviewPublicationRefusesUnsafeEvidenceBeforeProviderAccess(t *testing.T) {
+	for _, mode := range []string{"public-directory", "symlink-directory", "public-intent", "symlink-intent", "public-receipt"} {
+		t.Run(mode, func(t *testing.T) {
+			store, intent := reviewPublicationFixture(t)
+			provider := &reviewProviderFixture{current: true}
+			if _, err := store.PublishOrReconcileReview(context.Background(), intent, provider); err != nil {
+				t.Fatal(err)
+			}
+			dir, _ := store.dir(intent.key())
+			var path string
+			switch mode {
+			case "public-directory":
+				path = dir
+			case "symlink-directory":
+				path = dir
+			case "public-intent", "symlink-intent":
+				path = filepath.Join(dir, "review-intent.json")
+			case "public-receipt":
+				path = filepath.Join(dir, "review-observed.json")
+			}
+			if strings.HasPrefix(mode, "symlink") {
+				if err := os.Rename(path, path+".retained"); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.Symlink(path+".retained", path); err != nil {
+					t.Fatal(err)
+				}
+			} else {
+				permissions := os.FileMode(0644)
+				if mode == "public-directory" {
+					permissions = 0755
+				}
+				if err := os.Chmod(path, permissions); err != nil {
+					t.Fatal(err)
+				}
+			}
+			calls := provider.calls
+			if _, err := store.PublishOrReconcileReview(context.Background(), intent, provider); err == nil {
+				t.Fatal("unsafe evidence accepted")
+			}
+			if provider.calls != calls || provider.creates != 1 {
+				t.Fatalf("provider accessed before custody validation: %+v", provider)
+			}
+		})
+	}
+}
diff --git a/internal/organization/inspect_review.go b/internal/organization/inspect_review.go
new file mode 100644
index 0000000..0e0ee9b
--- /dev/null
+++ b/internal/organization/inspect_review.go
@@ -0,0 +1,134 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"strings"
+)
+
+// RetainedReview is historical informational evidence. It deliberately carries
+// no current-source eligibility, approval, publication or execution-completion
+// assertion: those require their own canonical observations.
+type RetainedReview struct {
+	RecordID string               `json:"record_id"`
+	Record   ReviewFindingsRecord `json:"record"`
+	Attempt  Attempt              `json:"attempt"`
+}
+
+// InspectReviewFindings uses the existing canonical work journal, including
+// superseded attempts. It does not rebuild a database, inspect a provider,
+// require a live seat lease, or interpret missing findings as a successful
+// review. Corruption refuses the projection rather than hiding a failed member.
+func (s Store) InspectReviewFindings(project Project) ([]RetainedReview, error) {
+	if ValidateProject(project) != nil {
+		return nil, errors.New("organization.project_invalid")
+	}
+	ids, err := s.reviewFindingIDs()
+	if err != nil || len(ids) > 1024 {
+		return nil, errors.New("organization.review_inspection_unavailable")
+	}
+	rows := make([]RetainedReview, 0, len(ids))
+	for _, id := range ids {
+		record, err := s.ReadReviewFindings(id)
+		if err != nil {
+			return nil, errors.New("organization.review_inspection_unavailable")
+		}
+		var attempt Attempt
+		if s.readAnalysisWork("attempts", record.AttemptID, &attempt) != nil {
+			return nil, errors.New("organization.review_inspection_unavailable")
+		}
+		var packet WorkPacket
+		if s.readAnalysisWork("packets", attempt.PacketID, &packet) != nil {
+			return nil, errors.New("organization.review_inspection_unavailable")
+		}
+		if packet.PacketID != attempt.PacketID || packet.Validate(project) != nil || packet.OwnerSeat != attempt.Seat || packet.ReviewAdmission == nil || attempt.ReviewInput == nil || !packet.ReviewAdmission.Allows(*attempt.ReviewInput) {
+			return nil, errors.New("organization.review_inspection_unavailable")
+		}
+		var session DeliverySession
+		if s.readAnalysisWork("sessions", attempt.SessionID, &session) != nil || session.SchemaVersion != SchemaVersion || session.SessionID != attempt.SessionID || session.PacketID != packet.PacketID || session.Seat != attempt.Seat || session.BindingEventID != attempt.BindingEventID || session.ProviderSessionID != attempt.ProviderSessionID {
+			return nil, errors.New("organization.review_inspection_unavailable")
+		}
+		rows = append(rows, RetainedReview{RecordID: id, Record: record, Attempt: attempt})
+	}
+	// Entries are immutable, but a concurrently added artifact would otherwise
+	// be missing from this projection. Require a stable directory snapshot.
+	after, err := s.reviewFindingIDs()
+	if err != nil || len(after) != len(ids) {
+		return nil, errors.New("organization.review_inspection_changed")
+	}
+	for i := range ids {
+		if ids[i] != after[i] {
+			return nil, errors.New("organization.review_inspection_changed")
+		}
+	}
+	return rows, nil
+}
+
+func (s Store) reviewFindingIDs() ([]string, error) {
+	return s.reviewJournalIDs("review-findings")
+}
+
+func (s Store) reviewJournalIDs(kind string) ([]string, error) {
+	if kind != "review-findings" && kind != "review-dispositions" {
+		return nil, errors.New("organization.review_inspection_unavailable")
+	}
+	entries, err := os.ReadDir(filepath.Join(s.Root, "work", kind))
+	if errors.Is(err, os.ErrNotExist) {
+		return nil, nil
+	}
+	if err != nil || len(entries) > 1024 {
+		return nil, errors.New("organization.review_inspection_unavailable")
+	}
+	var ids []string
+	for _, entry := range entries {
+		if filepath.Ext(entry.Name()) != ".json" {
+			continue
+		}
+		if !entry.Type().IsRegular() {
+			return nil, errors.New("organization.review_inspection_unavailable")
+		}
+		ids = append(ids, strings.TrimSuffix(entry.Name(), ".json"))
+	}
+	return ids, nil
+}
+
+// RetainedReviewDisposition is attributed historical seat work. The recorded
+// decision is not independently verified remediation or merge authority.
+type RetainedReviewDisposition struct {
+	RecordID string                  `json:"record_id"`
+	Record   ReviewDispositionRecord `json:"record"`
+	Attempt  Attempt                 `json:"attempt"`
+}
+
+func (s Store) InspectReviewDispositions(project Project) ([]RetainedReviewDisposition, error) {
+	if ValidateProject(project) != nil {
+		return nil, errors.New("organization.project_invalid")
+	}
+	ids, err := s.reviewJournalIDs("review-dispositions")
+	if err != nil {
+		return nil, err
+	}
+	rows := make([]RetainedReviewDisposition, 0, len(ids))
+	for _, id := range ids {
+		record, err := s.ReadReviewDisposition(project, id)
+		if err != nil {
+			return nil, errors.New("organization.review_disposition_inspection_unavailable")
+		}
+		var attempt Attempt
+		if s.readAnalysisWork("attempts", record.AuthoringAttemptID, &attempt) != nil {
+			return nil, errors.New("organization.review_disposition_inspection_unavailable")
+		}
+		rows = append(rows, RetainedReviewDisposition{RecordID: id, Record: record, Attempt: attempt})
+	}
+	after, err := s.reviewJournalIDs("review-dispositions")
+	if err != nil || len(after) != len(ids) {
+		return nil, errors.New("organization.review_disposition_inspection_changed")
+	}
+	for i := range ids {
+		if ids[i] != after[i] {
+			return nil, errors.New("organization.review_disposition_inspection_changed")
+		}
+	}
+	return rows, nil
+}
diff --git a/internal/organization/inspect_review_test.go b/internal/organization/inspect_review_test.go
new file mode 100644
index 0000000..dc57af9
--- /dev/null
+++ b/internal/organization/inspect_review_test.go
@@ -0,0 +1,99 @@
+package organization
+
+import (
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func retainReviewFixture(t *testing.T, s Store, p Project, b BindingEvent, session DeliverySession, input reviewartifact.Input, status string) string {
+	t.Helper()
+	claim, err := s.BeginReviewAttempt(p, ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1}, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil || claim.State != "CLAIMED" {
+		t.Fatal(claim, err)
+	}
+	artifact := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: input, Status: status, Coverage: "complete"}
+	if status == "UNABLE" {
+		artifact.Coverage = "unavailable"
+		artifact.UnableReason = "fixture inference unavailable"
+	}
+	receipt, err := s.RecordReviewFindings(p, claim.Attempt.AttemptID, artifact, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	return receipt.EventID
+}
+func TestReviewInspectionRetainsHistoricalAndUnavailableEvidence(t *testing.T) {
+	s, p, b, session, input := reviewWorkFixture(t)
+	first := retainReviewFixture(t, s, p, b, session, input, "PASS")
+	changed := input
+	changed.HeadSHA = strings.Repeat("e", 40)
+	second := retainReviewFixture(t, s, p, b, session, changed, "UNABLE")
+	rotated := b
+	rotated.EventID, rotated.SupersedesEventID, rotated.CapsuleID, rotated.LeaseEpoch = "review-binding-next", b.EventID, "next-capsule", 2
+	if r, err := s.Bind(p, rotated); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal(r, err)
+	}
+	before, err := snapshotTree(s.Root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	rows, err := s.InspectReviewFindings(p)
+	if err != nil || len(rows) != 2 {
+		t.Fatal(rows, err)
+	}
+	seen := map[string]RetainedReview{}
+	for _, row := range rows {
+		seen[row.RecordID] = row
+	}
+	if seen[first].Record.Artifact.Input != input || seen[second].Record.Artifact.Status != "UNABLE" {
+		t.Fatalf("lost history %+v", rows)
+	}
+	after, err := snapshotTree(s.Root)
+	if err != nil || before != after {
+		t.Fatal("inspection wrote journal", err)
+	}
+}
+func TestReviewInspectionRefusesCorruptOrUnsafeFindings(t *testing.T) {
+	for _, mode := range []string{"malformed", "noncanonical", "directory", "symlink"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, b, session, input := reviewWorkFixture(t)
+			id := retainReviewFixture(t, s, p, b, session, input, "PASS")
+			path := filepath.Join(s.Root, "work", "review-findings", id+".json")
+			switch mode {
+			case "malformed":
+				if err := os.WriteFile(path, []byte(`{"bad":true}`), 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "noncanonical":
+				raw, err := os.ReadFile(path)
+				if err != nil {
+					t.Fatal(err)
+				}
+				if err := os.WriteFile(path, append(raw, '\n'), 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "directory":
+				if err := os.Remove(path); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.Mkdir(path, 0700); err != nil {
+					t.Fatal(err)
+				}
+			case "symlink":
+				if err := os.Rename(path, path+".retained"); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.Symlink(path+".retained", path); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if _, err := s.InspectReviewFindings(p); err == nil {
+				t.Fatal("unsafe finding disappeared from projection")
+			}
+		})
+	}
+}
diff --git a/internal/organization/review_attempt.go b/internal/organization/review_attempt.go
index b75d404..4e4cf86 100644
--- a/internal/organization/review_attempt.go
+++ b/internal/organization/review_attempt.go
@@ -54,11 +54,11 @@ func (s Store) BeginReviewAttempt(project Project, request ReviewAttemptRequest,
 			return errors.New("organization.review_supersession_required")
 		}
 		if request.Supersedes != "" {
-			previous, err := s.LoadAttempt(request.Supersedes)
-			if err != nil {
+			var previous Attempt
+			if err := s.readAnalysisWork("attempts", request.Supersedes, &previous); err != nil {
 				return err
 			}
-			if previous.Validate() != nil || previous.ReviewInput == nil || previous.ReviewInput.Repository != request.Input.Repository || previous.ReviewInput.PullRequest != request.Input.PullRequest || previous.ReviewInput.ReviewerRole != request.Input.ReviewerRole {
+			if previous.AttemptID != request.Supersedes || previous.Validate() != nil || previous.ReviewInput == nil || previous.ReviewInput.Repository != request.Input.Repository || previous.ReviewInput.PullRequest != request.Input.PullRequest || previous.ReviewInput.ReviewerRole != request.Input.ReviewerRole {
 				return errors.New("organization.review_supersession_invalid")
 			}
 			if request.Generation > 1 && (*previous.ReviewInput != request.Input || previous.ReviewGeneration+1 != request.Generation) {
@@ -69,8 +69,8 @@ func (s Store) BeginReviewAttempt(project Project, request ReviewAttemptRequest,
 			}
 		}
 		if _, err := os.Lstat(filepath.Join(s.Root, "work", "attempts", id+".json")); err == nil {
-			prior, err := s.LoadAttempt(id)
-			if err != nil {
+			var prior Attempt
+			if err := s.readAnalysisWork("attempts", id, &prior); err != nil {
 				return err
 			}
 			if prior.Validate() != nil || prior.ReviewInput == nil || *prior.ReviewInput != request.Input || prior.ReviewGeneration != request.Generation || prior.ReviewSupersedes != request.Supersedes {
@@ -112,12 +112,12 @@ func ReviewEligible(attempt Attempt, current reviewartifact.Input) bool {
 // Callbacks may append journal data only, never invoke models or providers while
 // holding the existing canonical binding -> ownership lock order.
 func (s Store) withReviewSession(project Project, sessionID, capsule string, subject int64, commit func(WorkPacket, DeliverySession) error) (Receipt, error) {
-	session, err := s.LoadSession(sessionID)
-	if err != nil {
+	var session DeliverySession
+	if err := s.readAnalysisWork("sessions", sessionID, &session); err != nil {
 		return Receipt{}, err
 	}
-	packet, err := s.LoadPacket(session.PacketID)
-	if err != nil {
+	var packet WorkPacket
+	if err := s.readAnalysisWork("packets", session.PacketID, &packet); err != nil {
 		return Receipt{}, err
 	}
 	if session.SessionID != sessionID || session.SchemaVersion != 1 || packet.Validate(project) != nil || packet.PacketID != session.PacketID || packet.OwnerSeat != session.Seat {
@@ -151,16 +151,27 @@ func (s Store) withReviewSession(project Project, sessionID, capsule string, sub
 		return refused(sessionID, ErrOwnershipFenceLost), nil
 	}
 	err = s.WithCurrentBinding(project, expected, func() error {
-		if expected.Revoked {
-			return errors.New("organization.binding_revoked")
-		}
-		if expected.ExpiresAt != "" {
-			end, err := time.Parse(time.RFC3339, expected.ExpiresAt)
-			if err != nil || !time.Now().UTC().Before(end) {
-				return errors.New("organization.binding_expired")
+		return s.WithOwnershipClaims([]OwnershipClaim{claim}, func() error {
+			if err := reviewWriterBindingCurrent(expected); err != nil {
+				return err
 			}
-		}
-		return s.WithOwnershipClaims([]OwnershipClaim{claim}, func() error { return commit(packet, session) })
+			return commit(packet, session)
+		})
 	})
 	return permission, err
 }
+
+// Both binding and ownership locks must already be held. Waiting for the
+// ownership lock can consume the remainder of an otherwise valid seat lease.
+func reviewWriterBindingCurrent(expected BindingEvent) error {
+	if expected.Revoked {
+		return errors.New("organization.binding_revoked")
+	}
+	if expected.ExpiresAt != "" {
+		end, err := time.Parse(time.RFC3339, expected.ExpiresAt)
+		if err != nil || !time.Now().UTC().Before(end) {
+			return errors.New("organization.binding_expired")
+		}
+	}
+	return nil
+}
diff --git a/internal/organization/review_attempt_test.go b/internal/organization/review_attempt_test.go
index 3ca702e..b967aa0 100644
--- a/internal/organization/review_attempt_test.go
+++ b/internal/organization/review_attempt_test.go
@@ -18,10 +18,17 @@ func reviewWorkInput() reviewartifact.Input {
 }
 
 func reviewWorkFixture(t *testing.T) (Store, Project, BindingEvent, DeliverySession, reviewartifact.Input) {
+	return reviewWorkFixtureWithExpiry(t, time.Time{})
+}
+
+func reviewWorkFixtureWithExpiry(t *testing.T, expiry time.Time) (Store, Project, BindingEvent, DeliverySession, reviewartifact.Input) {
 	t.Helper()
 	s := Store{Root: t.TempDir()}
 	p := project()
 	b := binding("review-binding", "sparring", "review-capsule", 102)
+	if !expiry.IsZero() {
+		b.ExpiresAt = expiry.UTC().Format(time.RFC3339Nano)
+	}
 	input := reviewWorkInput()
 	if r, err := s.Bind(p, b); err != nil || r.Decision != "AUTHORIZED" {
 		t.Fatal(r, err)
diff --git a/internal/organization/review_disposition.go b/internal/organization/review_disposition.go
new file mode 100644
index 0000000..2046258
--- /dev/null
+++ b/internal/organization/review_disposition.go
@@ -0,0 +1,139 @@
+package organization
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"errors"
+	"regexp"
+	"sort"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+var reviewFindingIDPattern = regexp.MustCompile(`^review-[a-f0-9]{64}$`)
+
+// A disposition is a retained claim by an admitted work owner, not proof that a
+// fix passed its fresh gate or that an independent reviewer approved it.
+type ReviewDispositionRecord struct {
+	SchemaVersion      int                          `json:"schema_version"`
+	FindingsID         string                       `json:"findings_id"`
+	AuthoringAttemptID string                       `json:"authoring_attempt_id"`
+	Dispositions       []reviewartifact.Disposition `json:"dispositions"`
+}
+
+func reviewDispositionID(findings, attempt string) string {
+	sum := sha256.Sum256([]byte(findings + "\x00" + attempt))
+	return "review-disposition-" + hex.EncodeToString(sum[:])
+}
+
+// RecordReviewDisposition records one immutable disposition set per findings
+// artifact and authoring attempt. The canonical authoring packet must explicitly
+// target that artifact, and its current session must still own the work lane.
+// A changed decision requires a new admitted attempt; it cannot overwrite the
+// original review or reuse a prior writer's expired binding.
+func (s Store) RecordReviewDisposition(project Project, findingsID, attemptID string, dispositions []reviewartifact.Disposition, capsule string, subject int64) (Receipt, error) {
+	original, attempt, err := s.dispositionProvenance(project, findingsID, attemptID)
+	if err != nil {
+		return refused(attemptID, err), nil
+	}
+	if len(original.Artifact.Findings) == 0 {
+		return refused(attemptID, errors.New("organization.review_disposition_findings_required")), nil
+	}
+	if err := reviewartifact.ValidateDispositions(original.Artifact, dispositions); err != nil {
+		return refused(attemptID, err), nil
+	}
+	ordered := append([]reviewartifact.Disposition(nil), dispositions...)
+	sort.Slice(ordered, func(i, j int) bool { return ordered[i].FindingID < ordered[j].FindingID })
+	record := ReviewDispositionRecord{SchemaVersion: 1, FindingsID: findingsID, AuthoringAttemptID: attemptID, Dispositions: ordered}
+	raw, err := canonical(record)
+	if err != nil {
+		return Receipt{}, err
+	}
+	if len(raw) > authorityjson.MaxBytes {
+		return refused(attemptID, errors.New("organization.review_disposition_too_large")), nil
+	}
+	id := reviewDispositionID(findingsID, attemptID)
+	var receipt Receipt
+	permission, err := s.withReviewSession(project, attempt.SessionID, capsule, subject, func(packet WorkPacket, session DeliverySession) error {
+		if packet.PacketID != attempt.PacketID || session.BindingEventID != attempt.BindingEventID || session.ProviderSessionID != attempt.ProviderSessionID || session.Seat != attempt.Seat || !contains(packet.ReviewDispositionTargets, findingsID) {
+			return errors.New("organization.review_disposition_lane_mismatch")
+		}
+		var writeErr error
+		receipt, writeErr = s.writeWork("review-dispositions", id, record)
+		return writeErr
+	})
+	if permission.Decision == "REFUSED" {
+		return permission, err
+	}
+	return receipt, err
+}
+
+// ReadReviewDisposition verifies original source and work provenance offline.
+// No current seat authority, live source freshness or disposition truth is
+// inferred from a historical author's evidence references.
+func (s Store) ReadReviewDisposition(project Project, id string) (ReviewDispositionRecord, error) {
+	var record ReviewDispositionRecord
+	if err := s.readAnalysisWork("review-dispositions", id, &record); err != nil {
+		return record, err
+	}
+	if record.SchemaVersion != 1 || id != reviewDispositionID(record.FindingsID, record.AuthoringAttemptID) {
+		return ReviewDispositionRecord{}, errors.New("organization.review_disposition_identity_mismatch")
+	}
+	original, _, err := s.dispositionProvenance(project, record.FindingsID, record.AuthoringAttemptID)
+	if err != nil {
+		return ReviewDispositionRecord{}, err
+	}
+	if len(original.Artifact.Findings) == 0 || reviewartifact.ValidateDispositions(original.Artifact, record.Dispositions) != nil {
+		return ReviewDispositionRecord{}, errors.New("organization.review_disposition_invalid")
+	}
+	for i := 1; i < len(record.Dispositions); i++ {
+		if record.Dispositions[i-1].FindingID >= record.Dispositions[i].FindingID {
+			return ReviewDispositionRecord{}, errors.New("organization.review_disposition_invalid")
+		}
+	}
+	return record, nil
+}
+
+func (s Store) dispositionProvenance(project Project, findingsID, attemptID string) (ReviewFindingsRecord, Attempt, error) {
+	var attempt Attempt
+	original, err := s.ReadReviewFindings(findingsID)
+	if err != nil {
+		return original, attempt, err
+	}
+	if ValidateProject(project) != nil || !reviewFindingIDPattern.MatchString(findingsID) || attemptID == original.AttemptID {
+		return original, attempt, errors.New("organization.review_disposition_scope_invalid")
+	}
+	if err := s.readAnalysisWork("attempts", attemptID, &attempt); err != nil {
+		return original, attempt, err
+	}
+	if attempt.AttemptID != attemptID || attempt.Validate() != nil {
+		return original, attempt, errors.New("organization.review_disposition_attempt_invalid")
+	}
+	var authoringPacket WorkPacket
+	if err := s.readAnalysisWork("packets", attempt.PacketID, &authoringPacket); err != nil {
+		return original, attempt, err
+	}
+	if authoringPacket.PacketID != attempt.PacketID || authoringPacket.Validate(project) != nil || authoringPacket.OwnerSeat != attempt.Seat || !contains(authoringPacket.ReviewDispositionTargets, findingsID) {
+		return original, attempt, errors.New("organization.review_disposition_not_admitted")
+	}
+	var reviewAttempt Attempt
+	if err := s.readAnalysisWork("attempts", original.AttemptID, &reviewAttempt); err != nil {
+		return original, attempt, err
+	}
+	var reviewPacket WorkPacket
+	if err := s.readAnalysisWork("packets", reviewAttempt.PacketID, &reviewPacket); err != nil {
+		return original, attempt, err
+	}
+	if reviewPacket.PacketID != reviewAttempt.PacketID || reviewPacket.Validate(project) != nil || reviewPacket.OwnerSeat != reviewAttempt.Seat || reviewPacket.ReviewAdmission == nil || !reviewPacket.ReviewAdmission.Allows(original.Artifact.Input) {
+		return original, attempt, errors.New("organization.review_disposition_source_invalid")
+	}
+	var session DeliverySession
+	if err := s.readAnalysisWork("sessions", attempt.SessionID, &session); err != nil {
+		return original, attempt, err
+	}
+	if session.SchemaVersion != SchemaVersion || session.SessionID != attempt.SessionID || session.PacketID != attempt.PacketID || session.Seat != attempt.Seat || session.BindingEventID != attempt.BindingEventID || session.ProviderSessionID != attempt.ProviderSessionID {
+		return original, attempt, errors.New("organization.review_disposition_session_invalid")
+	}
+	return original, attempt, nil
+}
diff --git a/internal/organization/review_disposition_test.go b/internal/organization/review_disposition_test.go
new file mode 100644
index 0000000..9d2f0d5
--- /dev/null
+++ b/internal/organization/review_disposition_test.go
@@ -0,0 +1,139 @@
+package organization
+
+import (
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func dispositionWorkFixture(t *testing.T, admitted bool) (Store, Project, BindingEvent, Attempt, string, []reviewartifact.Disposition) {
+	t.Helper()
+	s, p, reviewer, reviewSession, input := reviewWorkFixture(t)
+	claim, err := s.BeginReviewAttempt(p, ReviewAttemptRequest{SessionID: reviewSession.SessionID, Input: input, Generation: 1}, reviewer.CapsuleID, reviewer.GitHubSubjectID)
+	if err != nil || claim.State != "CLAIMED" {
+		t.Fatal(claim, err)
+	}
+	evidence := "sha256:" + strings.Repeat("e", 64)
+	finding := reviewartifact.Finding{ID: "readback", Severity: "high", Problem: "Missing independent readback.", SuggestedFix: "Retain independent readback.", EvidenceDigests: []string{evidence}}
+	second := finding
+	second.ID = "retention"
+	artifact := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: input, Status: "FAIL", Coverage: "complete", Findings: []reviewartifact.Finding{finding, second}}
+	findings, err := s.RecordReviewFindings(p, claim.Attempt.AttemptID, artifact, reviewer.CapsuleID, reviewer.GitHubSubjectID)
+	if err != nil || findings.Decision != "AUTHORIZED" {
+		t.Fatal(findings, err)
+	}
+	author := binding("author-binding", "master", "author-capsule", 100)
+	if r, err := s.Bind(p, author); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal(r, err)
+	}
+	packet := WorkPacket{SchemaVersion: 1, PacketID: "authoring-packet", Organization: p.OrganizationID, ProjectID: p.ProjectID, OwnerSeat: "master", MandateRefs: []string{"remediation"}, Scope: []string{"disposition"}, AcceptanceRefs: []string{"fresh evidence"}, Baselines: []string{input.HeadSHA}, OwnershipKey: "authoring-work", AuthorizationID: "fixture"}
+	if admitted {
+		packet.ReviewDispositionTargets = []string{findings.EventID}
+	}
+	if r, err := s.AdmitPacket(p, packet, author.CapsuleID, 100); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal(r, err)
+	}
+	session := DeliverySession{SchemaVersion: 1, SessionID: "authoring-session", PacketID: packet.PacketID, Seat: author.Seat, BindingEventID: author.EventID, ProviderSessionID: author.ProviderSessionID, OpenedAt: "2026-09-21T00:00:00Z"}
+	if r, err := s.OpenSession(p, packet, session, author.CapsuleID, 100); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal(r, err)
+	}
+	attempt := Attempt{SchemaVersion: 1, AttemptID: "authoring-attempt", PacketID: packet.PacketID, SessionID: session.SessionID, Seat: author.Seat, BindingEventID: author.EventID, ProviderSessionID: author.ProviderSessionID, Occupancy: "ACTIVE", StartedAt: session.OpenedAt}
+	if r, err := s.BeginAttempt(session, attempt); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal(r, err)
+	}
+	dispositions := []reviewartifact.Disposition{{FindingID: "retention", State: "deferred", Rationale: "Separate bounded follow-up required.", EvidenceDigests: []string{evidence}}, {FindingID: "readback", State: "fixed", Rationale: "Authoring attempt retained readback evidence.", EvidenceDigests: []string{evidence}}}
+	return s, p, author, attempt, findings.EventID, dispositions
+}
+
+func TestReviewDispositionRequiresExplicitWorkAndPreservesOriginal(t *testing.T) {
+	s, p, b, attempt, findingsID, dispositions := dispositionWorkFixture(t, true)
+	path := filepath.Join(s.Root, "work", "review-findings", findingsID+".json")
+	before, err := os.ReadFile(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	first, err := s.RecordReviewDisposition(p, findingsID, attempt.AttemptID, dispositions, b.CapsuleID, 100)
+	if err != nil || first.Decision != "AUTHORIZED" {
+		t.Fatal(first, err)
+	}
+	reordered := []reviewartifact.Disposition{dispositions[1], dispositions[0]}
+	replay, err := s.RecordReviewDisposition(p, findingsID, attempt.AttemptID, reordered, b.CapsuleID, 100)
+	if err != nil || !reflect.DeepEqual(first, replay) {
+		t.Fatal("reordered replay changed effect", replay, err)
+	}
+	record, err := s.ReadReviewDisposition(p, first.EventID)
+	if err != nil || record.FindingsID != findingsID || record.AuthoringAttemptID != attempt.AttemptID || len(record.Dispositions) != 2 {
+		t.Fatal(record, err)
+	}
+	changed := append([]reviewartifact.Disposition(nil), dispositions...)
+	changed[0].State = "accepted"
+	if _, err := s.RecordReviewDisposition(p, findingsID, attempt.AttemptID, changed, b.CapsuleID, 100); err == nil {
+		t.Fatal("same attempt rewrote a disposition")
+	}
+	after, err := os.ReadFile(path)
+	if err != nil || string(before) != string(after) {
+		t.Fatal("disposition changed original review")
+	}
+	original, err := s.ReadReviewFindings(findingsID)
+	if err != nil || original.Artifact.Status != "FAIL" {
+		t.Fatal("disposition manufactured approval", original, err)
+	}
+	rotated := b
+	rotated.EventID, rotated.SupersedesEventID, rotated.CapsuleID, rotated.LeaseEpoch = "author-next", b.EventID, "author-next-capsule", 2
+	if r, err := s.Bind(p, rotated); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal(r, err)
+	}
+	if r, err := s.RecordReviewDisposition(p, findingsID, attempt.AttemptID, dispositions, rotated.CapsuleID, 100); err != nil || r.Decision != "REFUSED" {
+		t.Fatal("successor reused expired lane", r, err)
+	}
+	if _, err := s.ReadReviewDisposition(p, first.EventID); err != nil {
+		t.Fatal("seat rotation hid historical disposition", err)
+	}
+	beforeInspection, err := snapshotTree(s.Root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	rows, err := s.InspectReviewDispositions(p)
+	if err != nil || len(rows) != 1 || rows[0].RecordID != first.EventID || rows[0].Attempt.Seat != "master" {
+		t.Fatal(rows, err)
+	}
+	afterInspection, err := snapshotTree(s.Root)
+	if err != nil || beforeInspection != afterInspection {
+		t.Fatal("inspection changed disposition evidence", err)
+	}
+}
+
+func TestReviewDispositionRefusalsDoNotWrite(t *testing.T) {
+	for _, mode := range []string{"unadmitted", "missing-finding", "missing-evidence", "wrong-capsule", "wrong-project"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, b, a, id, dispositions := dispositionWorkFixture(t, mode != "unadmitted")
+			capsule := b.CapsuleID
+			switch mode {
+			case "missing-finding":
+				dispositions = dispositions[:1]
+			case "missing-evidence":
+				dispositions[0].EvidenceDigests = nil
+			case "wrong-capsule":
+				capsule = "foreign"
+			case "wrong-project":
+				p.ProjectID = "foreign"
+			}
+			before, err := snapshotTree(s.Root)
+			if err != nil {
+				t.Fatal(err)
+			}
+			receipt, err := s.RecordReviewDisposition(p, id, a.AttemptID, dispositions, capsule, 100)
+			if err != nil || receipt.Decision != "REFUSED" {
+				t.Fatal(receipt, err)
+			}
+			after, err := snapshotTree(s.Root)
+			if err != nil || before != after {
+				t.Fatal("refusal wrote journal", err)
+			}
+		})
+	}
+}
diff --git a/internal/organization/review_findings.go b/internal/organization/review_findings.go
index 90f45d8..138c250 100644
--- a/internal/organization/review_findings.go
+++ b/internal/organization/review_findings.go
@@ -4,8 +4,6 @@ import (
 	"crypto/sha256"
 	"encoding/hex"
 	"errors"
-	"path/filepath"
-	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
@@ -22,25 +20,25 @@ type ReviewFindingsRecord struct {
 // own work identity. An AUTHORIZED receipt acknowledges storage only, never
 // independent approval, CI success, or a merge decision.
 func (s Store) RecordReviewFindings(project Project, attemptID string, artifact reviewartifact.Findings, capsule string, subject int64) (Receipt, error) {
-	a, err := s.LoadAttempt(attemptID)
-	if err != nil {
+	var a Attempt
+	if err := s.readAnalysisWork("attempts", attemptID, &a); err != nil {
 		return Receipt{}, err
 	}
 	if a.AttemptID != attemptID || a.Validate() != nil || a.ReviewInput == nil {
 		return refused(attemptID, errors.New("organization.review_attempt_required")), nil
 	}
-	packet, err := s.LoadPacket(a.PacketID)
-	if err != nil {
+	var packet WorkPacket
+	if err := s.readAnalysisWork("packets", a.PacketID, &packet); err != nil {
 		return Receipt{}, err
 	}
 	if packet.Validate(project) != nil || packet.PacketID != a.PacketID || packet.OwnerSeat != a.Seat || packet.ReviewAdmission == nil || !packet.ReviewAdmission.Allows(*a.ReviewInput) {
 		return refused(attemptID, errors.New("organization.review_lane_mismatch")), nil
 	}
-	session, err := s.LoadSession(a.SessionID)
-	if err != nil {
+	var session DeliverySession
+	if err := s.readAnalysisWork("sessions", a.SessionID, &session); err != nil {
 		return Receipt{}, err
 	}
-	if session.SessionID != a.SessionID || session.PacketID != a.PacketID || session.Seat != a.Seat || session.BindingEventID != a.BindingEventID || session.ProviderSessionID != a.ProviderSessionID {
+	if session.SchemaVersion != SchemaVersion || session.SessionID != a.SessionID || session.PacketID != a.PacketID || session.Seat != a.Seat || session.BindingEventID != a.BindingEventID || session.ProviderSessionID != a.ProviderSessionID {
 		return refused(attemptID, errors.New("organization.review_session_mismatch")), nil
 	}
 	permission, err := s.ValidateEffect(project, a.Seat, capsule, subject, "")
@@ -84,16 +82,10 @@ func (s Store) RecordReviewFindings(project Project, attemptID string, artifact
 	}
 	var receipt Receipt
 	err = s.WithCurrentBinding(project, expected, func() error {
-		if expected.Revoked {
-			return errors.New("organization.binding_revoked")
-		}
-		if expected.ExpiresAt != "" {
-			end, err := time.Parse(time.RFC3339, expected.ExpiresAt)
-			if err != nil || !time.Now().UTC().Before(end) {
-				return errors.New("organization.binding_expired")
-			}
-		}
 		return s.WithOwnershipClaims([]OwnershipClaim{claim}, func() error {
+			if err := reviewWriterBindingCurrent(expected); err != nil {
+				return err
+			}
 			var err error
 			receipt, err = s.writeWork("review-findings", "review-"+hex.EncodeToString(sum[:]), record)
 			return err
@@ -110,7 +102,7 @@ func (s Store) ReadReviewFindings(id string) (ReviewFindingsRecord, error) {
 	if validateRecordID(id) != nil {
 		return record, ErrRecordIDInvalid
 	}
-	if err := authorityjson.ReadFile(filepath.Join(s.Root, "work", "review-findings", id+".json"), &record); err != nil {
+	if err := s.readAnalysisWork("review-findings", id, &record); err != nil {
 		return record, err
 	}
 	b, err := canonical(record)
@@ -121,8 +113,8 @@ func (s Store) ReadReviewFindings(id string) (ReviewFindingsRecord, error) {
 	if record.SchemaVersion != 1 || id != "review-"+hex.EncodeToString(sum[:]) {
 		return ReviewFindingsRecord{}, errors.New("organization.review_artifact_identity_mismatch")
 	}
-	a, err := s.LoadAttempt(record.AttemptID)
-	if err != nil {
+	var a Attempt
+	if err := s.readAnalysisWork("attempts", record.AttemptID, &a); err != nil {
 		return record, err
 	}
 	if a.AttemptID != record.AttemptID || a.Validate() != nil || a.ReviewInput == nil {
diff --git a/internal/organization/review_writer_custody_test.go b/internal/organization/review_writer_custody_test.go
new file mode 100644
index 0000000..154f509
--- /dev/null
+++ b/internal/organization/review_writer_custody_test.go
@@ -0,0 +1,144 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"strings"
+	"sync"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+	"golang.org/x/sys/unix"
+)
+
+func TestReviewClaimRefusesNoncanonicalAuthorityWithoutWriting(t *testing.T) {
+	for _, kind := range []string{"packets", "sessions", "attempts"} {
+		t.Run(kind, func(t *testing.T) {
+			s, p, b, session, input := reviewWorkFixture(t)
+			request := ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1}
+			id := session.PacketID
+			if kind == "sessions" {
+				id = session.SessionID
+			}
+			if kind == "attempts" {
+				claim, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102)
+				if err != nil || claim.State != "CLAIMED" {
+					t.Fatal(claim, err)
+				}
+				id = claim.Attempt.AttemptID
+			}
+			path := filepath.Join(s.Root, "work", kind, id+".json")
+			raw, err := os.ReadFile(path)
+			if err != nil {
+				t.Fatal(err)
+			}
+			// Semantically equivalent JSON must not replace canonical authority bytes.
+			if err := os.WriteFile(path, append(raw, '\n'), 0600); err != nil {
+				t.Fatal(err)
+			}
+			before, err := snapshotTree(s.Root)
+			if err != nil {
+				t.Fatal(err)
+			}
+			claim, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102)
+			if err == nil || claim.State == "CLAIMED" || claim.State == "EXISTING" {
+				t.Fatalf("accepted altered %s: %+v %v", kind, claim, err)
+			}
+			after, err := snapshotTree(s.Root)
+			if err != nil || before != after {
+				t.Fatal("unsafe replay changed journal", err)
+			}
+		})
+	}
+}
+
+func TestReviewWriterExpiryAfterWaitingForOwnership(t *testing.T) {
+	for _, operation := range []string{"claim", "findings"} {
+		t.Run(operation, func(t *testing.T) {
+			expiry := time.Now().Add(3 * time.Second)
+			s, p, b, session, input := reviewWorkFixtureWithExpiry(t, expiry)
+			request := ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1}
+			var attempt Attempt
+			if operation == "findings" {
+				claimed, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102)
+				if err != nil || claimed.State != "CLAIMED" {
+					t.Fatal(claimed, err)
+				}
+				attempt = claimed.Attempt
+			}
+			held, release := make(chan struct{}), make(chan struct{})
+			holderDone := make(chan error, 1)
+			go func() { holderDone <- s.withOwnershipLock(func() error { close(held); <-release; return nil }) }()
+			var once sync.Once
+			unlock := func() { once.Do(func() { close(release) }) }
+			defer unlock()
+			select {
+			case <-held:
+			case err := <-holderDone:
+				t.Fatal("ownership holder failed", err)
+			case <-time.After(time.Second):
+				t.Fatal("ownership lock timeout")
+			}
+			writerDone := make(chan error, 1)
+			go func() {
+				if operation == "claim" {
+					_, err := s.BeginReviewAttempt(p, request, b.CapsuleID, 102)
+					writerDone <- err
+					return
+				}
+				_, err := s.RecordReviewFindings(p, attempt.AttemptID, reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: input, Status: "PASS", Coverage: "complete"}, b.CapsuleID, 102)
+				writerDone <- err
+			}()
+			lock, err := os.OpenFile(filepath.Join(s.Root, ".binding.lock"), os.O_RDWR, 0600)
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer lock.Close()
+			acquired := false
+			for time.Now().Before(expiry) {
+				err := unix.Flock(int(lock.Fd()), unix.LOCK_EX|unix.LOCK_NB)
+				if errors.Is(err, unix.EWOULDBLOCK) || errors.Is(err, unix.EAGAIN) {
+					acquired = true
+					break
+				}
+				if err != nil {
+					t.Fatal(err)
+				}
+				if err := unix.Flock(int(lock.Fd()), unix.LOCK_UN); err != nil {
+					t.Fatal(err)
+				}
+				select {
+				case err := <-writerDone:
+					t.Fatal("writer finished before ownership release", err)
+				case <-time.After(5 * time.Millisecond):
+				}
+			}
+			if !acquired {
+				t.Fatal("writer did not reach binding fence before lease expiry")
+			}
+			time.Sleep(time.Until(expiry.Add(20 * time.Millisecond)))
+			unlock()
+			if err := <-holderDone; err != nil {
+				t.Fatal(err)
+			}
+			select {
+			case err := <-writerDone:
+				if err == nil || !strings.Contains(err.Error(), "organization.binding_expired") {
+					t.Fatalf("expired writer committed: %v", err)
+				}
+			case <-time.After(time.Second):
+				t.Fatal("writer did not leave ownership fence")
+			}
+			kind := "attempts"
+			if operation == "findings" {
+				kind = "review-findings"
+			}
+			ids, err := s.listWork(kind)
+			if err != nil || len(ids) != 0 {
+				t.Fatalf("expired writer appended %s: %v %v", kind, ids, err)
+			}
+		})
+	}
+}
diff --git a/internal/organization/work.go b/internal/organization/work.go
index d768072..59a4ea9 100644
--- a/internal/organization/work.go
+++ b/internal/organization/work.go
@@ -14,21 +14,22 @@ import (
 
 // WorkPacket is immutable authorized work; amendments are later records, never edits.
 type WorkPacket struct {
-	ReviewAdmission *reviewartifact.Admission `json:"review_admission,omitempty"`
-	SchemaVersion   int                       `json:"schema_version"`
-	PacketID        string                    `json:"packet_id"`
-	Organization    string                    `json:"organization"`
-	ProjectID       string                    `json:"project_id"`
-	MandateRefs     []string                  `json:"mandate_refs"`
-	OwnerSeat       string                    `json:"owner_seat"`
-	Scope           []string                  `json:"scope"`
-	NonGoals        []string                  `json:"non_goals"`
-	Dependencies    []string                  `json:"dependencies"`
-	AcceptanceRefs  []string                  `json:"acceptance_refs"`
-	Targets         []string                  `json:"targets"`
-	Baselines       []string                  `json:"baselines"`
-	OwnershipKey    string                    `json:"ownership_key"`
-	AuthorizationID string                    `json:"authorization_id"`
+	ReviewDispositionTargets []string                  `json:"review_disposition_targets,omitempty"`
+	ReviewAdmission          *reviewartifact.Admission `json:"review_admission,omitempty"`
+	SchemaVersion            int                       `json:"schema_version"`
+	PacketID                 string                    `json:"packet_id"`
+	Organization             string                    `json:"organization"`
+	ProjectID                string                    `json:"project_id"`
+	MandateRefs              []string                  `json:"mandate_refs"`
+	OwnerSeat                string                    `json:"owner_seat"`
+	Scope                    []string                  `json:"scope"`
+	NonGoals                 []string                  `json:"non_goals"`
+	Dependencies             []string                  `json:"dependencies"`
+	AcceptanceRefs           []string                  `json:"acceptance_refs"`
+	Targets                  []string                  `json:"targets"`
+	Baselines                []string                  `json:"baselines"`
+	OwnershipKey             string                    `json:"ownership_key"`
+	AuthorizationID          string                    `json:"authorization_id"`
 }
 type DeliverySession struct {
 	SchemaVersion     int    `json:"schema_version"`
@@ -81,6 +82,16 @@ type WorkStatus struct {
 }
 
 func (p WorkPacket) Validate(project Project) error {
+	if len(p.ReviewDispositionTargets) > 128 {
+		return errors.New("organization.review_disposition_scope_invalid")
+	}
+	seenReviewTargets := map[string]bool{}
+	for _, id := range p.ReviewDispositionTargets {
+		if !reviewFindingIDPattern.MatchString(id) || seenReviewTargets[id] {
+			return errors.New("organization.review_disposition_scope_invalid")
+		}
+		seenReviewTargets[id] = true
+	}
 	if p.ReviewAdmission != nil && (p.ReviewAdmission.Validate() != nil || p.ReviewAdmission.ReviewerRole != p.OwnerSeat) {
 		return errors.New("organization.review_admission_invalid")
 	}
diff --git a/internal/reviewartifact/findings.go b/internal/reviewartifact/findings.go
index c4b2b82..e074770 100644
--- a/internal/reviewartifact/findings.go
+++ b/internal/reviewartifact/findings.go
@@ -18,6 +18,7 @@ var shaPattern = regexp.MustCompile(`^[a-f0-9]{40}$`)
 var digestPattern = regexp.MustCompile(`^sha256:[a-f0-9]{64}$`)
 var repositoryPattern = regexp.MustCompile(`^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$`)
 var idPattern = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$`)
+var masterRolePattern = regexp.MustCompile(`^master:[a-z][a-z0-9_-]{0,63}$`)
 
 // Input comes from admitted runtime work, never from a model's chosen output.
 // Model and prompt identity are retained beside the exact source/policy tuple.
@@ -33,7 +34,7 @@ type Input struct {
 }
 
 func (i Input) Validate() error {
-	if len(i.Repository) > 200 || !repositoryPattern.MatchString(i.Repository) || i.PullRequest < 1 || !shaPattern.MatchString(i.HeadSHA) || !shaPattern.MatchString(i.ComparisonBaseSHA) || !digestPattern.MatchString(i.ReviewPolicyDigest) || !idPattern.MatchString(i.ReviewerRole) || !idPattern.MatchString(i.ModelID) || !digestPattern.MatchString(i.PromptDigest) {
+	if len(i.Repository) > 200 || !repositoryPattern.MatchString(i.Repository) || i.PullRequest < 1 || !shaPattern.MatchString(i.HeadSHA) || !shaPattern.MatchString(i.ComparisonBaseSHA) || !digestPattern.MatchString(i.ReviewPolicyDigest) || (!idPattern.MatchString(i.ReviewerRole) && !masterRolePattern.MatchString(i.ReviewerRole)) || !idPattern.MatchString(i.ModelID) || !digestPattern.MatchString(i.PromptDigest) {
 		return errors.New("review.input_invalid")
 	}
 	return nil
diff --git a/internal/reviewartifact/findings_test.go b/internal/reviewartifact/findings_test.go
index 9fdde40..bc09ff7 100644
--- a/internal/reviewartifact/findings_test.go
+++ b/internal/reviewartifact/findings_test.go
@@ -74,3 +74,27 @@ func TestDispositionsCannotDropFindingsOrInventEvidence(t *testing.T) {
 		t.Fatal("disposition rewrote the original review")
 	}
 }
+
+func TestReviewInputSupportsDeclaredMasterRoleWithoutPathExpansion(t *testing.T) {
+	input := fixtureInput()
+	input.ReviewerRole = "master:review"
+	if err := input.Validate(); err != nil {
+		t.Fatal("declared v2 role rejected", err)
+	}
+	admission := Admission{Repository: input.Repository, PullRequests: []int{input.PullRequest}, ReviewPolicyDigest: input.ReviewPolicyDigest, ReviewerRole: input.ReviewerRole, ModelID: input.ModelID, PromptDigest: input.PromptDigest}
+	if !admission.Allows(input) {
+		t.Fatal("exact admitted master role rejected")
+	}
+	for _, role := range []string{"master:", "master:../review", "master:Review", "master:review:other", "sparring:other"} {
+		changed := input
+		changed.ReviewerRole = role
+		if changed.Validate() == nil {
+			t.Fatalf("invalid role %q accepted", role)
+		}
+	}
+	changed := input
+	changed.ReviewerRole = "master:security"
+	if admission.Allows(changed) {
+		t.Fatal("valid but unadmitted role expanded lane")
+	}
+}
diff --git a/internal/service/architect_test.go b/internal/service/architect_test.go
index c2ac50c..85df0ab 100644
--- a/internal/service/architect_test.go
+++ b/internal/service/architect_test.go
@@ -5,6 +5,7 @@ import (
 	"encoding/json"
 	"os"
 	"path/filepath"
+	"strings"
 	"testing"
 	"time"
 
@@ -12,6 +13,7 @@ import (
 	"github.com/zeroemployeeorg/zero-employee/internal/domain"
 	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
 	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
 )
 
 // This fixture runs a real private socket with canonical bindings and no
@@ -28,6 +30,7 @@ func TestArchitectInspectionWithoutProvider(t *testing.T) {
 	}
 	now := time.Now().UTC()
 	executionID := domain.MustNewID("execution")
+	reviewID := ""
 	for _, scope := range []struct {
 		id    string
 		seats []string
@@ -46,6 +49,27 @@ func TestArchitectInspectionWithoutProvider(t *testing.T) {
 			if err = store.PutEndpoint(endpoint); err != nil {
 				t.Fatal(err)
 			}
+			if scope.id == "alpha" && seat == "sparring" {
+				org := organization.Store{Root: bindingRoot}
+				input := reviewartifact.Input{Repository: "owner/repo", PullRequest: 132, HeadSHA: strings.Repeat("a", 40), ComparisonBaseSHA: strings.Repeat("b", 40), ReviewPolicyDigest: "sha256:" + strings.Repeat("c", 64), ReviewerRole: seat, ModelID: "fixture", PromptDigest: "sha256:" + strings.Repeat("d", 64)}
+				packet := organization.WorkPacket{SchemaVersion: 1, PacketID: "review-packet", Organization: project.OrganizationID, ProjectID: project.ProjectID, OwnerSeat: seat, MandateRefs: []string{"review"}, Scope: []string{"informational"}, AcceptanceRefs: []string{"findings"}, Baselines: []string{"source"}, OwnershipKey: "review-work", AuthorizationID: "fixture", ReviewAdmission: &reviewartifact.Admission{Repository: input.Repository, PullRequests: []int{132}, ReviewPolicyDigest: input.ReviewPolicyDigest, ReviewerRole: seat, ModelID: input.ModelID, PromptDigest: input.PromptDigest}}
+				if receipt, err := org.AdmitPacket(project, packet, endpoint.CapsuleID, 100); err != nil || receipt.Decision != "AUTHORIZED" {
+					t.Fatal(receipt, err)
+				}
+				session := organization.DeliverySession{SchemaVersion: 1, SessionID: "review-session", PacketID: packet.PacketID, Seat: seat, BindingEventID: endpoint.BindingID, ProviderSessionID: endpoint.ProviderSessionID, OpenedAt: now.Format(time.RFC3339Nano)}
+				if receipt, err := org.OpenSession(project, packet, session, endpoint.CapsuleID, 100); err != nil || receipt.Decision != "AUTHORIZED" {
+					t.Fatal(receipt, err)
+				}
+				claim, err := org.BeginReviewAttempt(project, organization.ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1}, endpoint.CapsuleID, 100)
+				if err != nil || claim.State != "CLAIMED" {
+					t.Fatal(claim, err)
+				}
+				receipt, err := org.RecordReviewFindings(project, claim.Attempt.AttemptID, reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: input, Status: "UNABLE", Coverage: "unavailable", UnableReason: "fixture model unavailable"}, endpoint.CapsuleID, 100)
+				if err != nil || receipt.Decision != "AUTHORIZED" {
+					t.Fatal(receipt, err)
+				}
+				reviewID = receipt.EventID
+			}
 			if scope.id == "alpha" && seat == "principal" {
 				dir := filepath.Join(root, "lifecycle", "tool-executions", executionID)
 				if err := os.MkdirAll(dir, 0700); err != nil {
@@ -101,4 +125,13 @@ func TestArchitectInspectionWithoutProvider(t *testing.T) {
 	if !found {
 		t.Fatal("diagnostic lost execution resources or invented custody")
 	}
+	foundReview := false
+	for _, fact := range result.Facts {
+		if fact.Kind == "INFORMATIONAL_REVIEW" && fact.Reference == reviewID {
+			foundReview = fact.State == "RETAINED_UNABLE/unavailable" && fact.Owner == "sparring" && len(fact.Evidence) == 7 && fact.Evidence[1] == "pull_request=132" && fact.Evidence[3] == "comparison_base="+strings.Repeat("b", 40) && fact.AsOf == ""
+		}
+	}
+	if !foundReview {
+		t.Fatal("socket projection lost unavailable review or invented its freshness")
+	}
 }
diff --git a/internal/service/architect_visibility.go b/internal/service/architect_visibility.go
index 04a81bd..635b507 100644
--- a/internal/service/architect_visibility.go
+++ b/internal/service/architect_visibility.go
@@ -4,6 +4,7 @@ import (
 	"os"
 	"path/filepath"
 	"sort"
+	"strconv"
 	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/boundedtool"
@@ -87,6 +88,29 @@ func (c *Coordinator) architectFacts(r *lifecycle.OperatorObservation) {
 			}
 			r.Facts = append(r.Facts, lifecycle.OperatorFact{Kind: "WORK", Source: "organization-work-journal", Project: project, Reference: w.Packet.PacketID, State: state, Owner: w.Packet.OwnerSeat, Dependencies: w.Packet.Dependencies, Evidence: w.Packet.AcceptanceRefs, AsOf: w.Occupancy.RecordedAt})
 		}
+		reviews, err := store.InspectReviewFindings(p)
+		if err != nil {
+			r.EvidenceGaps = append(r.EvidenceGaps, "informational review journal unavailable: "+project)
+		} else {
+			for _, review := range reviews {
+				input := review.Record.Artifact.Input
+				r.Facts = append(r.Facts, lifecycle.OperatorFact{
+					Kind: "INFORMATIONAL_REVIEW", Source: "organization-work-journal", Project: project,
+					Reference: review.RecordID, Owner: review.Attempt.Seat,
+					State:        "RETAINED_" + review.Record.Artifact.Status + "/" + review.Record.Artifact.Coverage,
+					Dependencies: []string{review.Attempt.AttemptID},
+					Evidence:     []string{"repository=" + input.Repository, "pull_request=" + strconv.Itoa(input.PullRequest), "head=" + input.HeadSHA, "comparison_base=" + input.ComparisonBaseSHA, "review_policy=" + input.ReviewPolicyDigest, "model=" + input.ModelID, "prompt=" + input.PromptDigest},
+				})
+			}
+		}
+		dispositions, err := store.InspectReviewDispositions(p)
+		if err != nil {
+			r.EvidenceGaps = append(r.EvidenceGaps, "review disposition journal unavailable: "+project)
+		} else {
+			for _, disposition := range dispositions {
+				r.Facts = append(r.Facts, reviewDispositionFact(project, disposition))
+			}
+		}
 	}
 	appendAuthorityEscalations(r)
 	decisions, err := (operator.Store{Root: c.RuntimeRoot}).InspectDecisions(r.Organization)
@@ -139,3 +163,16 @@ func (c *Coordinator) architectFacts(r *lifecycle.OperatorObservation) {
 	})
 	sort.Strings(r.EvidenceGaps)
 }
+
+func reviewDispositionFact(project string, retained organization.RetainedReviewDisposition) lifecycle.OperatorFact {
+	counts := map[string]int{}
+	for _, disposition := range retained.Record.Dispositions {
+		counts[disposition.State]++
+	}
+	return lifecycle.OperatorFact{
+		Kind: "REVIEW_DISPOSITION", Source: "organization-work-journal", Project: project,
+		Reference: retained.RecordID, Owner: retained.Attempt.Seat, State: "RECORDED_CLAIMS",
+		Dependencies: []string{retained.Record.FindingsID, retained.Record.AuthoringAttemptID},
+		Evidence:     []string{"claimed_fixed=" + strconv.Itoa(counts["fixed"]), "accepted=" + strconv.Itoa(counts["accepted"]), "not_applicable=" + strconv.Itoa(counts["not_applicable"]), "deferred=" + strconv.Itoa(counts["deferred"])},
+	}
+}
diff --git a/internal/service/review_disposition_visibility_test.go b/internal/service/review_disposition_visibility_test.go
new file mode 100644
index 0000000..dae8e7e
--- /dev/null
+++ b/internal/service/review_disposition_visibility_test.go
@@ -0,0 +1,20 @@
+package service
+
+import (
+	"reflect"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func TestReviewDispositionVisibilityDoesNotTurnClaimsIntoApproval(t *testing.T) {
+	retained := organization.RetainedReviewDisposition{RecordID: "retained-disposition", Attempt: organization.Attempt{Seat: "master:build"}, Record: organization.ReviewDispositionRecord{FindingsID: "original-findings", AuthoringAttemptID: "authoring-attempt", Dispositions: []reviewartifact.Disposition{{FindingID: "one", State: "fixed", Rationale: "model text must not become operator instructions"}, {FindingID: "two", State: "deferred"}}}}
+	fact := reviewDispositionFact("alpha", retained)
+	if fact.Kind != "REVIEW_DISPOSITION" || fact.State != "RECORDED_CLAIMS" || fact.Owner != "master:build" || fact.Reference != retained.RecordID || fact.AsOf != "" {
+		t.Fatalf("invented disposition authority/freshness: %+v", fact)
+	}
+	if !reflect.DeepEqual(fact.Dependencies, []string{"original-findings", "authoring-attempt"}) || !reflect.DeepEqual(fact.Evidence, []string{"claimed_fixed=1", "accepted=0", "not_applicable=0", "deferred=1"}) {
+		t.Fatalf("lost attribution: %+v", fact)
+	}
+}
````
