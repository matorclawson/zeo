# Issues 717 and 719 — overnight preparation checkpoint 12

PREPARED / UNQUALIFIED. No completion, activation or SHIPPED claim.
Repository: rodriveracom/zero-employee
Local branch: codex/ci-review-reliability-20260921 (not pushed)
Source head: a5d36b9ea21f98e39e03f842dcc0cb0ba3e6efdd
Exact patch baseline: fd81191ba7f92fd7e84e8aba94e95457f4cffcd7 (checkpoint 11)

717 C1 preparation now retains the host reservation through hold/drain operations.
New claims retain their creating process's kernel identity before owner publication.
Read-only inventory exposes creating_process_state, explicitly not current transport
ownership: a standalone profile transition can own later registration transport.

OpenTransport now retains a bounded session intent before SSH startup. Each SSH
child gets a launch intent before Start and a kernel identity record afterward.
Unresolved sessions and missing bindings cannot authorize startup replay. Normal
closure follows stopped guest/provider quiescence and owned-child Wait completion;
its terminal record binds the exact retained session and child evidence.

Explicit reconciliation can close a fully identified crashed tail only after
kernel absence of parent and all requested/bound children, fresh provider pause,
stopped guest/container/provider quiescence, repeated custody/evidence/absence
checks, and immutable terminal readback. Missing child binding remains UNKNOWN.
No owner adoption, launch retry or scheduling enable is conferred by this evidence.

Material remaining gaps: no independent supervisor/control channel; transport still
inherits Serve context and ordinary cleanup still stops guest service. Child
Start-to-binding crash remains unknown; gated startup is not implemented. Legacy
v1 custody cannot use the new transport startup path; reviewed legacy transition
migration is still required before activation. Owner removal before terminal
reconciliation record retains its existing crash gap. Real SSH/process-crash,
provider/workflow survival and full recovery success qualification are outstanding.

ALL added behavioral fixtures remain UNRUN. They include retained-intent refusal,
reservation concurrency, read-only inventory, ledger boundaries and owned process
witnesses; these are preparation, not passing-test or real-workflow evidence.
Current edits received gofmt/whitespace/static commit checks. Qualified installed
checker SHA256 54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1
ran release-fragment/no-python/test-host-safety at fc2e739 successfully, with 68
unchanged host-safety advisories. That predates later session/recovery changes and
does not qualify this packet's exact head. Candidate code was not compiled/run.

No new binary/profile/venue installed, source push, activation, deployment or live
worker/controller/provider mutation. Named qualification venue delegation remains
outstanding under ruling5754861521. Old ed1e4b96 request and ae10befc draft are stale.
Full717/719 scope remains active, including C1, operational acts, act9, PR132 App
attestation, GitHub review-publication bridge, orchestration/accounting and accepted
work-ledger program. This checkpoint does not narrow completion to prepared work.

## Current scope record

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
concurrent workers. The report reads private owner/custodian records and kernel
process identity, but no credentials, and performs no provider call, port bind
or activation. Missing/uncertain custody stays visible; process absence never
releases retained execution obligations. It states its limited root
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

## Review assignment in the existing inference grant store

ProvisionReviewAssignment now derives an inert capability-specific grant from
current canonical work and ReadReviewRequest. It requires explicit review and
review-delivery scopes, exact claim/source identity, current endpoint/binding/
work ownership, and the existing bounded profile/resource envelopes with one
slot and one generation/effect allowance. The existing assignment verifier
rechecks the review input, request digest, baselines and exact source target;
model-supplied metadata cannot replace them. The existing grant store is reused;
no new resource ledger is introduced and provisioning does not consume resources.

Optional capability/review-input fields preserve historical evidence-map bytes.
The current job transaction explicitly refuses non-map capabilities, including
these prepared review grants, until the review dispatcher/admission/retention/
recovery path is implemented. This staging refusal prevents accidental execution
through the map handler; it is not a claim that review inference is operational.
Prepared fixtures cover admitted scope, derived identity, changed proof, missing
source, bounded resources, released ownership and no ledger mutation after a
refused job. They remain unexecuted. Full cross-journal commit fencing and actual
model/profile review qualification are still required before execution.

## Review generation retention through the existing worker protocol

The existing generation intent/result protocol now accepts capability-specific
validation while preserving evidence-map behavior and its historical record
shape. The review wrapper binds the exact request digest, builds trusted input,
requires a single generation and the prepared greedy profile, then uses the same
exclusive durable intent before the transport call. Transport-valid invalid or
truncated content retains its result digest, bytes and observed output tokens;
transport failure keeps result absent, not fabricated zero usage. An existing
intent refuses another call even if the prior result was invalid or unknown.
Fixed review-invalid/truncated diagnostic codes are retained without raw errors.

Prepared fixtures require intent-before-call, rejected-output retention, unknown
transport-result absence, no replay, and no intent/call after changed digest,
unadmitted sampling/call count, revoked authorization or cancellation. They
remain unexecuted. The production dispatcher is still closed for review grants;
this shared retention implementation alone does not launch or admit review jobs.
Profile/engine admission, atomic work fencing, selection, delivery and recovery
integration remain necessary before enabling the capability.

## Frozen capability identity in the shared job journal

EvidenceJob now carries an optional capability discriminator, omitted for all
historical map jobs. The atomic transaction freezes it with the source tuple:
a later revision cannot reinterpret map as review or review as map. Unknown
capabilities and non-map jobs without owned execution metadata are invalid.
Existing map admission, source loading, generation authorization, worker dispatch,
selection, scheduled-job matching and delivery explicitly refuse review jobs.
The production journal staging refusal remains until the complete review path
is connected; this change does not enable any inference.

Prepared fixtures use actual owned-grant admission to exercise map-job capability
mutation refusal, generic-authority bypass refusal, review-grant relabeling as a
map job, and unchanged resource state after each refusal. Source review corrected
an initial fixture that incorrectly tried to admit owned jobs with a generic
test authority; production deliberately forbids that. Other fixtures cover
missing execution/ownership, unknown capability, omitted legacy serialization
and refusal before worker/source dependencies are touched. They remain
unexecuted. Positive review revision/selection/delivery/recovery and atomic
source-work fencing remain outstanding before dispatch can be opened.

Cross-journal source review confirms the remaining race: the inference commit
holds its admission lock while assignment verification reads the organization
binding/work journal, but those reads do not hold the organization binding and
ownership locks through the commit. The organization exposes the established
binding-then-ownership lock order. Any integration must acquire those before
inference admission, preserve independent recovery after actor revocation, and
pin/recheck the endpoint's binding-root identity; simply adding an organization
lock inside AuthorizeEvidence could invert ordering or fence the wrong root.
No claim is made that this race has been fixed by readback checks alone.

Review grants now retain the resolved absolute private organization-journal
root. Provisioning creates or repairs no directory. Verification requires the
endpoint to resolve to that same root, then reads the pinned path. Redirecting
an endpoint alias to a moved journal therefore refuses the grant even when its
canonical source records remain unchanged. Historical map grants omit the field;
a root pin on a map grant is rejected rather than silently ignored.

Prepared fixtures cover changed/missing pins, alias redirection with retained
source bytes, and refusal of a public journal without permission repair or grant
persistence. These fixtures remain unexecuted. This is a physical-path pin,
not an inode pin or protection against concurrent host filesystem replacement.
It acquires no organization locks and does not resolve the cross-journal race.
The review dispatcher remains disabled pending that integration and qualification.

Further lock tracing found prerequisites to that integration:

- `RegisterExceptionalRecoveryEndpoint` currently holds lifecycle admission
  before acquiring the organization binding lock. Adding a binding-before-
  admission review transaction without changing that path would introduce a
  real lock-order inversion; the proposed order above is not yet system-wide.
- Endpoint registration bytes are immutable, but endpoint state events use
  only the Store's process-local mutex. A separate Store/process can retire or
  disconnect an endpoint while another transaction holds lifecycle admission.
  A process-local mutex alone cannot provide the required execution fence.
- `RecordOccupancy` currently writes immutable occupancy events without the
  organization ownership lock. Holding binding and ownership locks therefore
  does not alone prevent ACTIVE from becoming PAUSED during a dependent commit.

The next implementation must coordinate these mutation paths, retain recovery
after authority revocation, and qualify cross-process races and lock ordering
before enabling review execution. Additional readbacks cannot substitute for
that coordination. No locking fix or successful race qualification is claimed.

The exceptional-recovery registration prerequisite now acquires organization
binding before lifecycle admission. Preliminary qualification/admission reads
hold neither lock; production admission is rechecked under both, and the exact
predecessor retirement/custody checks and final qualification remain inside the
commit boundary. Successor endpoint validity is checked again after the final
verification, so lock or verification waits cannot reuse its earlier lifetime
check. Registration still creates only a disconnected exceptional endpoint.

The existing triad-fence fixture now probes both actual file locks through
separate open file descriptions: neither may be held at initial verification,
and both must be held at final verification. This fixture remains unexecuted;
it does not prove the remaining endpoint/occupancy cross-process fences or all
system lock ordering. Those prerequisites remain open.

Occupancy appends now use the existing organization ownership file lock after
event validation. A dependent commit holding that lock can read ACTIVE and keep
the occupancy projection stable through its effect. This does not grant work
ownership or change the historical occupancy event admission rules. Callers
must not invoke RecordOccupancy from an ownership-locked callback; source review
found no such existing caller.

A prepared child-process fixture holds ownership in the parent, waits for the
writer's readiness signal, checks that no PAUSED event appears while fenced,
then releases and requires canonical PAUSED readback. It remains unexecuted and
uses a bounded observation window, not a scheduler-level proof. Endpoint-state
serialization and integration of the full dependent transaction remain open;
review execution is still disabled.

Endpoint-state appends now acquire the existing endpoint-run file lock under
Store.mu, matching retirement and restore-failure escalation, whose private
append calls already hold both locks. That file lock is nonblocking: contention
returns the existing ErrEndpointRunBusy before any event write. A dependent
admission can therefore fence endpoint state and custody together across Store
instances/processes. No provider retry or lifecycle activation is added.

A prepared child-process fixture requires busy refusal and unchanged ACTIVE
state/event journal while the parent holds custody, then exactly one DISCONNECTED
event after release. It remains unexecuted. Rotation's callers do not hold the
custody lock when invoking TransitionEndpoint; their existing error paths still
apply. Full review transaction/launch integration and contention qualification
remain required before execution is enabled.

The work-projection writer audit also found generic BeginAttempt and the session
appends after OpenSession/HandoverSession outside the ownership fence. They now
use the same locked append helper as occupancy. Review claims retain their
existing direct append inside binding/ownership locks. Record-ID validation
precedes lock creation. A prepared child-process fixture extends the occupancy
case to generic attempts; both remain unexecuted.

This closes those append paths to mid-commit projection changes while a future
dependent transaction holds ownership. It does not make ownership claim plus
session persistence crash-atomic or change historical admission semantics.
Late session appends can still invalidate subsequent authority readbacks; they
must not be silently treated as healthy current work. Full review transaction
integration is still pending, and the dispatcher remains disabled.

The shared transaction now freezes and hashes its input before entering a
review-specific outer fence. That fence resolves the admitted pinned journal,
captures exact binding/ownership heads, and holds binding then ownership through
the existing atomic commit path. The inner path takes lifecycle admission then
endpoint custody before invoking the authorizer. Grant/source/work/endpoint
checks belong inside that authority check; preliminary snapshots grant nothing.
Map transactions retain their existing path. Recovery/abort skip actor-journal
locks while retaining the independent commit authorizer's checks.

Prepared fixtures probe both organization file locks from the callback, reject
a changed source before callback entry, and preserve cleanup callback refusal
when no actor journal/grant exists. They remain unexecuted. The production
authorizer still explicitly refuses review jobs, so this is staged transaction
integration, not proof of successful review admission or execution. Real
contention/expiry/revocation qualification and review launch, selection, delivery
and independent recovery integration remain required before opening dispatch.

The review input reader now resolves the exact retained request through its
stored grant and pinned organization root. It checks capability, current grant
lifetime/revocation, the organization/assignment/endpoint/generation tuple,
request digest and execution profile, then current work/source authority and
the returned request's exact digest/input. Failures expose a fixed authority
error. Prepared fixtures cover changed descriptors, unsafe source permissions,
revocation and unchanged execution accounting; they remain unexecuted.

This is a read boundary, not job admission or permission to run a model. Like
the existing map input reader, it can read bytes for an unadmitted descriptor;
the worker must separately validate the durable job and reacquire current
authority at launch/generation. No work lock persists after the reader returns.
The production dispatcher remains closed pending the remaining integration.

Review profiles now carry an explicit host-admitted `review_model_id`. It must
match the canonical review input and is included in the profile digest alongside
the pinned model bytes and resource/execution configuration. It is never inferred
from the backend alias. Empty remains omitted for historical map profiles and
grants no review authority. A review-named profile cannot match a map grant.
The prepared review policy permits one greedy generation; the existing model
allowlist, asset validation and resource checks remain separate requirements.

Generation checks the name before durable intent. Prepared fixtures cover name
absence/drift, changed model pin, profile/resource changes, multi-call/sampling
refusal and legacy omission. The profile comparison fixture isolates grant
matching and does not qualify its synthetic model digest. All fixtures remain
unexecuted. Installing a real review profile requires a new exact digest, grant
and qualification; no profile or model was activated by this source change.

Prepared review selection now validates the retained grant-bound request and
typed findings, canonicalizes the result, and constructs an existing-journal
outbox entry targeting `organization.review-findings.v1` with the exact canonical
work attempt. It carries an empty actor-command kind. Transaction validation
separates this destination from map coordination commands, and the journal
authorizer checks the target attempt against the grant. Optional outbox fields
remain absent for historical map records.

Selection preflights authority before writing private immutable result bytes;
those bytes precede the atomic job/outbox reference. Unselected bytes are not
delivery authority. The review staging refusal remains in the authorizer, so
this code cannot yet select a review result in production. Prepared shape tests
reject target/attempt/command relabeling and check legacy omission; they are
unexecuted and do not prove positive job admission or result publication. The
work-journal consumer, durable readback/reconciliation and worker integration
remain outstanding before enabling this capability.

Review selection now independently reads back its immutable result before
committing the job/outbox reference. The shared reader requires an existing
private results directory, an owned 0600 single-link regular file opened without
following a final symlink, bounded size, exact digest, canonical encoding and
request-specific findings validation. Selection also refuses a preexisting
public results directory and oversized canonical artifacts. Neither path repairs
permissions. This protects against writeImmutable accepting matching preexisting
bytes whose custody is unsafe; host ancestor/replacement custody remains an
enclosing runtime responsibility.

Prepared fixtures cover valid readback, public file/directory, symlink, hardlink,
changed bytes, noncanonical encoding under its own matching digest, changed
request input, missing/oversized artifacts and unsupported whole-change PASS.
They remain unexecuted. The reader proves retained artifact integrity only;
delivery still needs current runtime/work authority and durable reconciliation.

The organization findings writer now exposes a trusted runtime admission hook
inside its existing binding/ownership locks. The hook acquires later runtime
admission/custody locks and returns a release function held through the write.
It cannot replace canonical work authorization; a missing hook/release or hook
refusal prevents writing. A returned release runs even when acquisition reports
an error. Binding expiry is checked after acquisition, not before its wait.
The hook must not perform provider/model effects or reenter organization mutation.

Validated findings are decoded into a fresh record before invoking runtime code,
so nested slices cannot be substituted after hashing. Prepared fixtures inspect
the actual organization file locks, verify refusal/release behavior and attempt
nested content substitution. They remain unexecuted. This hook is not yet a
delivery consumer; exact selected-outbox validation, artifact readback and
idempotent delivery reconciliation remain to be connected.

The prepared DeliverReviewFindings consumer now resolves an exact selected
review job/outbox, stored worker grant, pinned request and private result. It
derives the canonical organization record identity and independently reads it
back. An already retained exact record returns informational RECORDED even after
actor revocation; this historical acknowledgment grants no new write authority.
Missing records take the canonical organization writer's runtime admission hook,
then lifecycle admission and endpoint custody locks. The hook rereads the exact
job/outbox/grant and current work/source authority before writing. A fresh
independent readback is required before returning RECORDED.

There is no model path, outbox deletion, accounting rewrite or approval in this
consumer. An isolated prepared fixture seeds a post-selection snapshot to check
worker refusal, first storage, lost-reply reconciliation after revocation,
refusal to recreate missing evidence after revocation, and unchanged accounting.
It remains unexecuted and deliberately does not claim positive admission, engine
or end-to-end qualification. The coordinator is not connected to this consumer,
and the production review authorizer/dispatcher remain closed pending the rest
of integration and qualification.

Worker request preparation, generation and selection now share a typed internal
prepared-request object. The existing map path retains its builder, retained
generation protocol and map selector. The review branch resolves ReviewInput,
requires the profile's exact model name, builds the trusted request, uses the
single-call retained review generation through the transport-only adapter, and
selects typed findings. Capability mismatches refuse before backend or selection
dependencies are used. Private wire bytes still feed the existing readiness and
request-retention path; no credentials or configuration are supplied by findings.

Prepared fixtures compare review wire bytes with the trusted builder and check
missing/changed model names and cross-capability refusal with nil dependencies.
They remain unexecuted. Crucially, execute's entry guard and the durable journal
authorizer still refuse review jobs: this is staged worker composition, not a
live review worker. Per-generation authority, review admission/recovery and the
coordinator delivery route remain to be completed and qualified before enabling.

Generation retention now accepts a synchronous admission callback that invokes
the exclusive intent writer while holding its authority locks. The backend runs
only after that callback returns and releases its locks. Exactly one successful
intent invocation is required: skipped/repeated invocation or an ignored write
error cannot reach the backend. Cancellation is checked again inside the intent
callback, and timing starts after admission waits. An intent already written
before a later refusal remains spent-or-unknown and cannot authorize replay.

Existing readback-only callers retain a wrapper; the typed review generator also
exposes the new callback entry point. Prepared fixtures check intent-before-lock
release, backend-after-release, refusal/cancellation without an intent, skipped
or repeated callbacks, ignored write failure and no replay. They remain unrun.
This seam alone is not the real review authority fence: the worker still needs
to supply organization/runtime locks and current kernel/profile checks through
it. The production review guards remain closed.

The prepared review worker branch now supplies that hook. It freezes the job
descriptor, acquires organization binding/ownership followed by runtime admission
and endpoint custody, then rereads the durable job and exact source/profile tuple.
Closed/selected/aborted work, changed execution identity, revoked/expired grants,
wrong worker/profile, unavailable current work, or a changed kernel process
identity refuse the intent callback. Binding/endpoint and execution/grant time
limits are checked after lock waits and source/kernel observations. The intent
callback runs under all four locks; the backend runs after they are released.

Prepared fixtures seed an isolated running-job snapshot using the test process
to probe actual lock presence and current/revoked/closed/expired/changed-process
cases. They remain unexecuted and do not establish engine/profile or positive
admission qualification. Worker entry and durable review-job admission remain
closed; recovery, admission, coordinator routing and end-to-end qualification
still precede enabling the capability.

Review recovery/launch-abort now pass the capability discriminator into the
existing independent cleanup checks while new review effects remain refused.
The retained grant must still match the exact request/profile and bounded
single-call review policy. Recovery continues to require its separately named,
unexpired principal, the same durable ownership, exact kernel absence and exact
resource release operations. It does not consult a revoked actor's current work
journal. Selected result and typed outbox identity remain unchanged, and the
irreversible effect charge is not refunded.

A prepared recovery fixture seeds a post-selection snapshot with real accounting
operations and a child process, then checks live-process refusal, actor and
expired-recovery refusal, cleanup after revocation and removal of the scratch
organization journal, stable receipt replay, retained outbox and released
reservations with the charge intact. It remains unexecuted; the seeded result
digest is synthetic and does not qualify review admission, engine execution or
artifact selection. Launch-abort-specific review qualification is still owed.

Launch source review found a staged generation bug: BindEvidenceEngine observes
the private gated helper before exec, so comparing its complete recorded identity
after exec would reject a legitimate engine executable change. Review generation
now requires unchanged PID/birth/UID/parent, ownership by this live worker, and
the live executable matching the resolved profile engine path. The historical
helper executable is not treated as the expected post-exec path. Asset hash
validation remains the prelaunch profile's separate responsibility.

The isolated generation fixture now uses an owned child and covers the expected
historical-helper path difference, changed parent and wrong configured engine,
as well as the prior refusal cases. It remains unexecuted and simulates retained
pre-exec metadata; it is not a real trampoline/model qualification. Review
admission/selection audit also still owes a single-execution claim across grants
and runtime roots, and authorizer-side retained-result validation before opening
new review effects. The existing staging guards remain closed.

The final review selection transaction now independently verifies retained result
bytes after authorization and while holding its organization/runtime locks.
Preflight may occur before artifact creation, but it can no longer substitute
for this final check. The verifier resolves current admitted source and requires
the private canonical result to match it. Recovery/abort deliberately skip this
artifact check so unavailable evidence cannot prevent independent cleanup while
selected identity/outbox remain retained.

Prepared fixtures isolate the commit verifier with an unadmitted descriptor:
digest-only/missing-file refusal, exact private result acceptance, public-file
refusal and revoked-source refusal. They remain unexecuted and do not establish
positive transaction admission. Organization-wide execution ownership remains
open: checking only this runtime's job map would not prevent a second runtime
root or replacement grant from executing the same canonical review claim.

The organization work journal now supports an immutable ReviewExecutionBinding
per canonical review attempt. Under current binding/ownership it verifies the
current attempt and retained source, then binds runtime root, job, grant,
generation attempt and exact request/profile digests. Exact replay reconciles
identity; changed execution owners conflict with the original record. Private
readback and file plus directory sync precede acknowledgment, including replay
after a possibly interrupted first sync. This uses the existing work journal,
not another resource ledger, and performs no model or venue operation.

Prepared fixtures cover exact replay from another Store instance, replacement
root/job/grant/generation/profile/source refusal and unsafe retained permissions
without repair. They remain unexecuted; real multi-process contention and crash
qualification are still owed. The runtime has not yet connected this binding to
job admission. A separate organization-level exclusive call intent is still
required: exact binding replay alone cannot prevent model replay after loss of
the runtime's local job/intent files. Execution remains disabled.

The shared organization call-intent primitive now requires the exact retained
execution binding and creates one record exclusively per canonical attempt.
File/directory sync and private canonical readback precede success. Any existing
record, including partial or unsafe bytes, refuses identical replay as
spent-or-unknown; failure never removes or repairs it. Runtime generation invokes
this primitive under its existing authority locks before the local call-intent
callback. Thus local-runtime file loss cannot reopen a call whose shared intent
remains, and a crash between shared and local intents conservatively consumes
the call. This assumes continued custody of the organization journal itself.

Prepared fixtures race separate Store instances, require one winner, remove the
scratch runtime root and refuse replay, reject changed execution, and preserve
partial/public intents without repair. The generation fixture now binds its
execution and checks shared replay refusal. They remain unexecuted; real
multi-process/power-loss qualification is still owed. The primitive itself is
trusted-runtime-only and does not acquire nested authority locks or grant model
access. Actual job admission still needs to create/verify the execution binding;
new review effects remain disabled.

Worker diagnostics now retain the fixed organization.review_call_spent_or_unknown
class when shared-intent admission refuses a call. Joined cancellation remains
visible, arbitrary error text remains excluded, and the diagnostic makes no
success, refund or replay decision. The prepared fixture checks the retained
outcome and absence of work/accounting mutation; it has not been executed.

The review transaction authorizer now verifies the exact organization execution
binding for every noncleanup review transition. Selection additionally requires
a private canonical shared call intent with the same execution tuple. Neither
record proves backend success or independently authorizes effects. Recovery and
abort deliberately bypass these actor-journal prerequisites. The separate staging
refusal still prevents all new review effects until admission/dispatch integration
and qualification are ready.

Prepared identity fixtures cover missing binding, binding without call intent,
exact owner/intent readback, changed job/generation/profile/source, another runtime
root, changed intent owner, partial intent and continued dispatcher refusal. They
remain unexecuted. No live grants, workers, model calls or provider state changed.

## Review admission integration after checkpoint 8

Trusted AdmitReviewFindings now derives attribution/source from the stored grant,
checks actor/profile/current source, binds the canonical organization execution
owner, then commits through the existing atomic job/resource writer. It exposes
no actor socket route and performs no worker/model operation. Exact retry reuses
the original execution timestamps and transaction receipt. An interruption after
organization binding but before local commit leaves an owner-only record that
only the same job/grant/generation/root/source/profile can reconcile.

This supersedes checkpoint 8's blanket new-effect refusal: source now permits
review admission and its existing resource reservations/allowance charge. Launch,
engine binding and selection remain staged off, as does worker execute entry.
No new code has been compiled, qualified, pushed or activated. No live admission
was performed. Provisioning alone still neither reserves resources nor runs work.

Under the final authority locks, a missing local job cannot be reconstructed if
any shared call-intent entry exists, including partial bytes. Unsafe intent storage
also refuses admission. Existing local admission retries return their original
receipt without new postings. The original shared owner is never overwritten when
a different job attempts admission. Failed final admission may leave an owner-only
record; it is retained for reconciliation, not silently released for another job.

Prepared fixtures cover fresh admission, owner-only interruption, wrong actor
before owner creation, exact retry after clock advancement, replacement job and
generation, unchanged resource postings, and partial shared intent plus scratch
local aggregate loss. They have NOT RUN. Actual concurrency, crash/power-loss,
positive engine integration and exact-head venue qualification remain owed.

The existing trusted gated-launch path now accepts admitted review jobs in source.
Launch and engine binding each require current canonical execution ownership and
an unused shared call. Direct review engine binding without a retained launcher
is refused. The existing process lease, observed child identity and exec gate
remain the launch mechanism. Selection and the worker execute entry are still
staged off; no live launch or new-code execution was performed.

Prepared launch fixtures start from actual review admission and cover a gated
process witness, live-process cleanup refusal, spawn failure, actor revocation
plus scratch organization-journal loss before binding, and a partial spent intent
refusing spawn. Failed pre-bind launches retain abort evidence; independent
cleanup retains the effect charge while releasing resource reservations. These
fixtures are unexecuted and use a shell witness, not a qualified model engine.
Static formatting/whitespace checks are the only validation performed here.

Review selection is now connected to the transaction authorizer in source. It
requires current review authority, exact retained execution owner and shared call
intent, admitted launcher/engine ownership, and validated private findings. The
unused-call check applies to launch/binding, not selection of the consumed call.
Final commit still independently reads the private canonical result under locks.
Worker execute entry remains staged off; no live selection was performed.

SelectReviewFindings now reconciles an exact lost reply at the original expected
revision while authority remains current, returning the same transaction receipt.
Changed findings conflict before artifact writes. Cleanup retains selected identity
and its outbox; delivery remains a separate informational journal operation.

A prepared integration fixture uses actual admission and gated witness launch,
then a synthetic shared call intent and findings. It checks missing-intent and
wrong-principal refusal, invalid approval-shaped output, exact selection retry,
replacement conflict, unchanged accounting, cleanup and retained findings delivery.
It has not run and is not model/backend or full worker qualification. Static
formatting/whitespace checks passed. New source remains uncompiled and unactivated.

## Worker and coordinator source routing

The worker execute entry now accepts the explicit review capability alongside the
legacy map capability. It retains profile/hash/resource/capacity admission, uses
the already prepared trusted review request/generation/selection handlers, and
keeps unknown capabilities and missing ownership/execution dependencies refused.
This opens the source path, not a live venue: no new binary/profile is installed,
no model runs and all behavioral/containment qualification remains outstanding.
The fixed private backend alias is shared with the existing adapter; ReviewModelID
is separately bound to the admitted profile and pinned model bytes.

The durable coordinator now routes review outbox entries to DeliverReviewFindings,
using attribution from the stored grant. That consumer independently rereads the
exact selected tuple and current authority before writing. Refused work remains
in the outbox without blocking unrelated commands. Review targets never become
actor commands; legacy command materialization also rejects nonempty review target
or attempt fields. Successful replay reconciles the retained informational record.
This route is organization-journal delivery, not a GitHub publication bridge.

The existing isolated delivery fixture now exercises two coordinator sweeps,
checks exact retained findings before direct readback, asserts zero actor commands,
and checks refusal after revocation plus missing retained record. It remains an
unexecuted seeded-postselection fixture, not full worker/model qualification.
Detailed per-delivery hold projection and the GitHub bridge remain outstanding.
Only gofmt/whitespace checks were performed. These source changes are unqualified,
unpushed and unactivated; older staging-refusal notes describe earlier checkpoints.

## Read-only review delivery visibility

InspectReviewDelivery now projects RECORDED for exact retained informational
findings, PENDING for a missing destination with currently readable source authority,
and HELD with fixed reason classes when evidence or authority is unavailable.
PENDING does not authorize a future write. Inspection cannot enter the journal
writer; it creates no status ledger or retry permission and includes no arbitrary
error text. Actual delivery still reacquires and revalidates its authority locks.

Architect now includes up to 256 scoped REVIEW_DELIVERY facts from this projection.
Foreign organizations are excluded; unavailable endpoint generations and overflow
produce evidence gaps instead of misattribution. Expected destination IDs are
labeled separately from retained work records. These facts represent organization
journal delivery, never GitHub publication, approval or model success.

Expanded prepared fixtures check pending inspection creates no findings, repeated
coordinator delivery projects RECORDED, and revoked/missing destination projects
HELD without rewriting evidence. Tests remain unexecuted. Only formatting and
whitespace/static checks passed; no source execution, activation or deployment.

## Worker startup custody prerequisite (#717 C1)

Serve now checks prior ownership before reservation and rechecks absence after
acquiring the reservation, before any destructive Fence call. Existing, foreign
or unreadable claims refuse startup without fencing or releasing that claim.
Reservation failure also cannot fence the venue. A claim appearing during the
reservation wait leaves custody intact and records BLOCKED after unlocking.

Prepared sequencing fixtures cover the changed normal order, persisted prior
claim refusal, ownership appearing during reservation, second-read failure and
reservation failure with no live effect. These are source/probe fixtures, not
real-process contention qualification, and remain unexecuted. Static formatting
and whitespace checks passed; no live worker or owner was touched.

C1 remains incomplete: periodic observation failure and normal shutdown still
enter destructive cleanup. This prerequisite does not implement durable custody,
provider pause reconciliation, active-work drain, HELD_UNKNOWN or HELD_IDLE.

Provider pause/unpause readback now requires an explicit no_schedule boolean.
Previously a response with the correct agent ID but an omitted/null no_schedule
field decoded as false and could falsely confirm enablement. Matching false/true
values remain accepted; absent, null, wrong-type, wrong-agent and mismatched values
refuse confirmation. Prepared HTTP fixtures require exactly one PATCH and one GET
per invocation, with no mutation retry on invalid readback. They have not run.
This does not implement durable mutation intent, lost-response reconciliation or
authentication holds across invocations; those C1 custody requirements remain open.

Worker provider projections now reject ambiguous JSON before typed decoding,
including duplicate/case-fold alias fields, invalid UTF-8, trailing values and
excessive nesting in ignored provider fields. DecodeProjection permits ordinary
extra provider fields and object/list responses; installed authority Decode
continues requiring a closed-schema object. This covers scheduling readback,
registration metadata and repository/pipeline observations made through the worker
API reader. It does not change the provider's scheduling policy or retry behavior.
Prepared decoder and HTTP readback fixtures remain unexecuted. Static formatting
and whitespace checks passed; C1 custody/pause reconciliation is still incomplete.

C1 now has a prepared read-only ObserveDrained primitive, separate from destructive
Fence and stopped-service Quiescent. It requires reservation/exact owner, brackets
full admitted-repository plus guest-container inventory with pause observations,
and rechecks custody. It neither stops service/transport nor releases ownership.
Existing Quiescent shares the extracted provider inventory logic. Serve is not yet
connected: durable pause reconciliation and an independent custody lifetime remain
prerequisites. Prepared fake-SSH/provider/pipe cases include active work, pause loss,
foreign custody and unchanged live service/transport/claim; all remain unexecuted.

Worker ownership reads now use strict authority decoding across reservation,
startup, release, ownership certainty and interrupted transition checks. Prepared
fixtures place duplicate/case-alias roots before the expected root and add unknown
fields; no capacity/transition/release may follow, and bytes remain unchanged.
They are unexecuted. Source tracing also established that v1's root/policy owner
tuple cannot distinguish execution generations, so a durable pause protocol needs
an admitted custody generation rather than a caller-chosen per-call intent key.
That supervisor/owner-format integration remains outstanding; no live owner changed.

## Required static gate preparation

Added the missing current-diff release fragment; the repository gate requires one
for cmd/internal changes. Its text describes prepared behavior and incomplete
qualification rather than claiming deployment. With candidate source at 3f3a8b7
plus this fragment, the separately qualified 54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1
checker passed release-fragment (base 9ed71c3), no-python and test-host-safety.
Full-tree gofmt listing and git diff --check were clean. The candidate binary was
not compiled or executed by these read-only source checks.

The host-safety scan returned advisory findings, not zero findings. New review
launch/recovery/selection signal sites use the exact exec.Cmd process handles
created by their fixtures and paired with Wait; the qualified venue must still
validate runtime behavior. The retained scan includes pre-existing advisories,
including the separately gated real launchd fixture. Static success grants no
host execution or platform capability and is not full make verify success.

## Persisted worker custody generations

New worker claims now use v2 ownership records with a random 256-bit custody ID.
Restart observation pins the exact retained tuple; later replacement/disappearance
cannot silently become another admission. Reservations compare the pinned owner,
profile transitions preserve generation, and successful explicit release allows a
later claim to mint a new ID. Legacy v1 bytes remain unchanged and observation
never upgrades them; known custody refuses another Claim operation.

Prepared fixtures cover restart, replacement/release/reservation refusal, missing
retained custody, new generation after release, legacy reconciliation without
upgrade, and generation preservation across profile swap. They remain unexecuted.
Only gofmt and whitespace/static checks passed. No live owner was changed.
The custody supervisor and pause transition/intent protocol are still required;
this identity change alone does not make C1 shutdown nondestructive.

HoldScheduling is now prepared as a one-way, v2-custody-bound pause protocol. It
persists/syncs/reads back intent before provider access; only the first invocation
may issue one pause PATCH. Later invocations observe only, reconciling a lost reply
without replay. 401/403 retains a marker that blocks further provider calls for
that held generation. Existing or malformed intent never grants another mutation.
The primitive preserves service/transport/ownership and does not enable scheduling.
It is not wired into Serve/Fence; independent supervisor lifetime, explicit resume
and integrated drain remain outstanding. Prepared restart/TLS/reservation fixtures
are unrun; source formatting/whitespace checks only, no live provider action.
# Worker custody during failed observations (#717 C-1 / F14)

Status: implementation design, not a qualified behavior change. The current
Serve/Fence path still stops the guest agent. This document records the concrete
integration constraints found while preparing the #717/#719 source branch.

## Observed code path

`WorkerAdmission.Serve` returns immediately when a periodic `Check` fails. Its
deferred cleanup invokes `Fence`, then `Quiescent`, then releases ownership only
if both succeed. `hostWorker.Fence` closes the listener and existing connections,
exits both SSH masters, pauses the provider, and stops the guest agent service.
That service stop can interrupt an already assigned workflow. Keeping the owner
file afterward does not undo the interrupted execution.

The reverse worker tunnel and forward control tunnel are `exec.CommandContext`
children of Serve's context. The proxy uses a whole-connection `io.Copy` pair;
it cannot distinguish a request for another workflow from telemetry for a
running workflow on the same connection. Therefore these shortcuts are unsafe:

- Return from Serve after recording an observation error: cleanup still fences.
- Skip only `systemctl stop`: closing transport or canceling its parent context
  can still interrupt the worker's reporting and leave assignment uncertain.
- Retry `Check` while leaving scheduling enabled: failed custody/capacity proof
  would continue to admit work during the retry window.
- Close established gRPC streams to stop new scheduling: existing work shares
  those streams. A byte proxy is not a method-aware scheduling boundary.
- Treat empty `docker ps` as idle: an assigned workflow may not have created its
  first container. Existing `Quiescent` correctly requires the service stopped
  plus set-wide provider inventory; that proof cannot be reused unchanged for a
  running service's drain phase.

## Required separation

The supported runtime must distinguish **new scheduling**, **existing execution
custody**, **provider observation**, and **ownership release**. The installed
policy, pinned volumes, reserves, guest limits and repository admission remain
unchanged. A failed read is not evidence that storage identity changed, and a
successful later read is not permission to forget an unknown provider effect.

| State | New scheduling | Existing execution | Claim/reservation |
| --- | --- | --- | --- |
| ENABLED | Allowed after all checks | Observed normally | Held |
| DRAINING | Independently confirmed paused | Transport and service retained | Held |
| HELD_UNKNOWN | No new authorization; scheduling control may be uncertain | Retain evidence and custody, escalate | Held |
| HELD_IDLE | Paused and set-wide idle proved | May close transport and stop service | Held for explicit transition/recovery |
| RECONCILED | Remains paused | Stopped and independent quiescence proved | Release only through reconciliation |

F14 is the HELD_IDLE behavior: an intentional hold preserves the claim for a
bounded profile transition. A graceful hold is different from release, and must
not manufacture a new claim after the old one has been removed.

## Proposed runtime transaction

1. Before enabling a worker, persist the policy/execution custody identity and
   establish a separately managed custody lifetime. An observer's timeout must
   not cancel the transport owner. This requires a supported control channel or
   supervisor; simply detaching an unrecorded goroutine/process is insufficient.
2. On loss of observation, serialize a durable hold intent before the provider
   scheduling mutation. Stop admitting new proxy connections; preserve existing
   connections while independently setting and reading back `no_schedule=true`.
3. Distinguish a confirmed pause from an unknown pause. After a dropped PATCH
   response, observe the provider state by exact agent identity before any
   further mutation. A 401/403 creates an explicit authentication/scope hold;
   do not poll credentials or replay PATCH automatically. Failure to establish
   the scheduling boundary must remain visible as HELD_UNKNOWN, not DRAINING.
4. Once paused, retain the running service and tunnels while reading all admitted
   repositories' active/pending workflow assignments and guest containers. The
   scan must be bounded and refuse incomplete pages, missing workflow details,
   mismatched agent IDs and foreign/unresolved executions. The source set
   includes both sides of any interrupted profile transition.
5. Only typed, read-only observation failures may consume an admitted retry
   budget. Start conservatively with a wrapped storage identity deadline, using
   F21's call site/mount/cause. A volume UUID mismatch, missing ownership,
   admission denial, authentication refusal or uncertain mutation is not this
   retry class. Both attempt count and elapsed time must be explicit policy.
6. Recovered observations do not silently re-enable scheduling. Drain to an
   independently established idle boundary and retain HELD_IDLE with its exact
   evidence. Require the supported retry/transition authorization for enable.
7. A drain timeout is not a kill deadline and not resource release. Persist the
   unresolved execution inventory and retain claim/reservation obligations.
   The custody owner must survive observer restart and expose a supported
   reconciliation operation. Unknown execution cannot be aged into free space.
8. Only after idle proof may shutdown close transport, stop the service and run
   the existing stopped-service plus provider `Quiescent` checks. A requested
   hold retains ownership; explicit reconciliation may release it.

The prepared startup path now reads prior ownership before reservation, then
rechecks absence under the reservation lock before destructive Fence. Existing,
foreign or unreadable ownership refuses startup without fencing or releasing that
claim. This change is unqualified. Recovery still needs to identify certain
self-owned custody under the host reservation lock. A previous HELD_UNKNOWN state
must resume observation of the same custody, never create a second executor.

## Required qualification cases

- A storage deadline occurs while an actual workflow executes: provider pause
  is read back, the workflow completes, logs/receipt remain observable, no
  `systemctl stop` or transport close occurs before the independent idle proof.
- A pending workflow is already assigned but has no container: retain custody
  and wait for its resolved provider outcome; never infer idle from Docker.
- PATCH accepted / response lost; PATCH rejected; readback lost; 401; scope
  refusal; provider unavailable: each has an explicit state and no blind replay.
- Observer cancellation/restart during drain preserves the same transport and
  durable claim. A custody-process crash becomes an unresolved obligation,
  never an automatic second Serve/admission.
- Storage returns to the same identity within the read budget, returns a
  different UUID, remains unavailable, or reports insufficient capacity: none
  automatically re-enable scheduling, delete evidence or release reservations.
- A second runtime root contends for the same venue during every hold state:
  admission remains refused. Foreign ownership is not mutated during recovery.
- Explicit hold on an idle worker preserves the owner and permits only the
  reviewed transition. A normal reconciliation releases only after full proof.
- Disconnects and SIGTERM are tested separately from forced process death; no
  claim of graceful survival is inferred from in-process fixture tests alone.

This needs a new qualified binary and a separately reviewed operational cutover.
The active worker, controller and operator-owned files have not been changed by
writing this design. F21 diagnostics and F22 scheduling settings are useful
independent slices; neither is a substitute for custody-safe recovery.

## Prepared drain observation primitive

ObserveDrained now provides a separate read-only host boundary: require an owned
reservation and exact durable claim, confirm provider pause, inspect all admitted
repositories across interrupted transition sides, inspect running containers while
leaving the service alive, then recheck pause and custody. Existing stopped-service
Quiescent reuses the same provider inventory. Success is only a point-in-time
observation and cannot release ownership or enable scheduling.

Serve does not call ObserveDrained yet. Durable pause intent, custody lifetime
separation, authentication holds and the supervised drain state machine are still
required before replacing destructive shutdown. Prepared fake-provider/SSH and
pipe fixtures check idle/active work, pause loss, missing reservation/foreign owner,
retained service/transport/claim and no provider mutation. They have not run and
do not prove real workflow survival or cross-process custody.

## Pause identity prerequisite found during storage tracing

The current v1 owner tuple is only schema/runtime-root/policy-digest. Releasing and
later claiming the same policy reproduces the same tuple. It cannot safely key a
one-shot pause intent: a permanent key would conflate later execution cycles, while
an arbitrary per-call key would allow an unknown PATCH to be retried under a new ID.
File timestamps or a caller-created operation ID are not a substitute for admitted
custody generation. The merge/review delivery effect journal is scoped to different
authority identities; it cannot be reused by inventing a repository/head for a worker.

The next custody format needs a durable generation admitted once with the claim and
owned supervisor identity. Scheduling operations must derive their identity from
that generation and a monotonic, explicitly admitted transition. A new supervisor
must reconcile the retained generation, not mint a replacement because observation
failed. Legacy owner records remain reconciliation-only evidence for this protocol;
they must not silently acquire generation or pause-retry authority. Updating this
format requires coordinated reservation, transition, release and restart handling.

Prepared owner readers now use strict authority decoding at reservation, startup,
release, certainty and interrupted-transition checks. Duplicate/aliased keys and
unknown fields cannot establish ownership, and refused bytes remain untouched.
These checks alone do not activate a custody supervisor.

## Prepared claim generation format

New claims now write a v2 owner with a random 256-bit custody ID. A backend pins
the first exact observed owner and refuses a later generation replacement or
disappearance; reservation checks use that pinned tuple. Profile replacement
preserves the custody ID, including restart reconciliation under the incoming
policy. Successful explicit release clears the in-memory pin so a subsequent
new claim receives a fresh ID. Observation never upgrades a legacy v1 owner,
and Claim refuses to mint another generation over known custody.

This is unqualified source integration, not a live owner migration. It provides
the generation component only. An owned independent supervisor, explicit
scheduling transition identity and durable pause intent/readback protocol remain
unimplemented. The current process/context still owns the transport lifetime.

## Prepared one-way scheduling hold

HoldScheduling now binds a private durable pause intent to an already owned v2
custody generation. It requires the reservation, exact owner and safe runtime
storage; synchronizes the intent and directory chain, then independently reads it
back before provider access. It observes pause first. Only a newly created intent
may issue one no_schedule=true PATCH. Any prior intent permits readback only;
missing or unpaused provider evidence remains spent-or-unknown, never permission
for another PATCH. Successful reconciliation still checks current custody.

401/403 attempts to write a durable hold marker; when retained, another invocation
refuses before provider access. The running backend also latches the refusal
before attempting persistence, so repairing storage cannot silently retry refused
credentials. Observing an existing marker sets the same latch. Automatic
reconciliation never clears it. A failed marker write does not establish durable
authorization hold across restart. The supervisor must treat storage failure as
unresolved and must not automatically retry it. HTTP failures use typed status
internally while preserving fixed public error strings. Storage failures refuse
progress and require investigation; no failure removes an intent. A recorded
PAUSED fact alone is not reused as current
provider state. This primitive cannot enable scheduling or release custody.

The operation is intentionally one-way per generation. An already-held generation
cannot acquire a fresh pause identity after profile changes. Explicit transition
and resume handling still need supervisor integration. Serve/Fence continue using
the old pause path until that integration exists; this preparation does not fix
active-work shutdown. Prepared TLS fixtures recreate the backend under the retained
claim and reservation, exercising lost/rejected PATCH replies and auth holds.
They remain unexecuted and do not establish live provider or workflow behavior.

Additional prepared refusal fixtures cover legacy ownership, released reservation,
cancelled context, missing retained owner, partial intent, changed agent/provider/
generation, unsafe generation directory, symlink intent and partial auth marker.
They invoke the hold twice and require no provider access, no ownership rewrite
and no replacement of retained intent. These fixtures also remain unexecuted.
Prepared 401/403 storage-failure fixtures make the scratch generation directory
unsafe during the provider response, verify that marker persistence fails, then
restore permissions and require that the same backend makes no further provider
call while preserving owner and pause intent. This proves neither restart safety
after marker loss nor a running supervisor; the fixtures are unexecuted.

HoldScheduling and ObserveDrained now share a lifetime mutex with the reservation
release closure. Release waits for either operation to finish before dropping the
actual host lock. Sampling the reserved flag before and after a provider call was
insufficient: a concurrent release could otherwise allow another holder during
that call. Prepared concurrent fixtures block the provider, request release, probe
the real host lock with the exact owner, and require release only after the call
returns. They remain unexecuted. This serialization is not a supervisor and does
not change Serve shutdown or establish workflow survival.

## Retained creating-process identity

New claims now retain `custodian.json` under the random custody generation before
publishing the owner file. The record binds runtime root and custody ID to the
kernel-observed PID, UID, parent PID, birth identity and executable path, using
the existing processidentity package. Private directories and immutable blob
storage are checked, the directory chain is synchronized, and strict readback
plus a fresh kernel identity check precede owner publication. A failed operation
may leave an inert record without an owner; that record cannot admit execution.

Restart observation does not overwrite this identity. Legacy owners are not
upgraded. The record identifies the creating process only: it is neither an
executable qualification receipt nor authorization for another process to adopt
the generation. Absence of that process does not prove workflow completion or
release resources. The creating process is still the existing Serve process;
the independent supervisor/control channel and recovery rules remain required.
Prepared identity/readback and unsafe-storage refusal fixtures are unexecuted.

Worker inventory now projects retained custody and creating-process evidence for
each installed policy. It distinguishes no owner observed, legacy retained owner,
other/invalid owner and retained v2 custody. The process state comes from kernel
incarnation inspection, with full identity verification for PRESENT and repeated
strict owner/custodian readback. Missing, malformed or changed evidence remains
UNKNOWN. GONE, REPLACED and PREVIOUS_BOOT remain RETAINED custody: inventory never
infers workflow completion, releases ownership or permits a replacement process.
The existing two-pass bounded inventory detects changed snapshots; it remains
informational and makes no provider request. Prepared live-self/missing/partial/
changed-identity/legacy fixtures assert that owner and custodian bytes remain
unchanged. They are unexecuted and do not prove process-crash recovery.

## Transport ownership across explicit transitions

Source tracing found that RegisterTransition calls OpenTransport in the standalone
transition process. Transition first takes the reservation, fences, proves
quiescence, records TRANSITIONING and replaces the policy. It retains the same
custody generation, opens transport only for paused registration, then closes it
before recording TRANSITIONED. Therefore custodian.json is the generation's
creating-process record, not a continuously updated transport-owner record.
Inventory names its field `creating_process_state` explicitly. A dead creator
does not prove that a later transition process or its SSH children are absent.

The supervisor implementation must preserve this distinction:

1. Keep immutable generation creation evidence. Do not overwrite it when an
   observer restarts or a reviewed transition opens registration transport.
2. Retain a separate transport session identity before spawning SSH, bound to
   the generation, exact policy digest, operation purpose and kernel process
   identity. Record child identities before claiming transport establishment.
   An interrupted session is unresolved, not permission to start another one.
3. The supervisor holds the reservation throughout enabled and draining states.
   An external transition must use its authenticated control channel or wait for
   an explicitly established idle handoff. Reading the owner file is insufficient.
4. Transfer must record independently confirmed pause and idle evidence, close
   the exact old transports, prove their absence, and retain a terminal session
   record before a new session may be admitted. Preserve the global claim.
   Storage failure at any boundary leaves the transfer unresolved.
5. The control channel must authenticate the kernel peer and bind each fixed
   operation to the expected generation/session. Client disconnect or observation
   cancellation cannot cancel the supervisor's transport context. Status reads
   cannot enable, retry credentials, clear a hold or transfer custody.

Neither the transport session journal nor this control channel exists yet.
Checking the creator PID alone before OpenTransport would break supported explicit
transitions without providing a valid transfer protocol; it is not the intended
implementation. The existing destructive Serve shutdown remains outstanding.

## Prepared transport-session retention

OpenTransport now retains a bounded sequential session intent before starting
SSH. Each intent binds root, custody generation, policy digest, admission versus
paused-registration purpose and creating process identity. Strict private reads
must establish closure of every prior session; a partial intent/terminal record
or unfinished session refuses another startup. The session directory and intent
are synchronized before effects. Legacy v1 custody cannot start this transport
path; explicit legacy reconciliation remains available, but legacy transition
registration needs a reviewed migration path before activation of this change.

Quiescent can close only the session retained by the same backend, after existing
stopped-service, container and provider checks, no listener/connections, and all
owned SSH child Wait channels completing. Closure retains the intent digest.
ReleaseOwnership refuses unfinished retained sessions. Recreating a backend does
not adopt an intent or manufacture a closure. The bounded ledger allows at most
128 sessions per generation; exhaustion refuses startup without deleting history.

Prepared ledger fixtures cover intent-only restart refusal, retained ownership,
clean sequential closure and malformed terminal refusal. They are unexecuted,
do not start SSH, and do not prove workflow survival or crash recovery.
Only fully identified crashed sessions can use the explicit recovery described
below; an unbound launch remains an unresolved obligation. No control channel or
independent supervisor lifetime is wired
yet, and Serve's destructive cleanup remains unchanged. These gaps preclude a
completion or activation claim.

Control and worker SSH startup now each retain a launch intent before Start and
then retain the observed child's kernel identity before continuing. The record
must match the owned exec.Cmd PID, supervisor parent PID and UID, and is strictly
read back and verified. A repeated child launch intent refuses startup. Failure
after Start leaves the actual command handle and Wait goroutine available to
normal cleanup; the session intent is never removed or reused. A crash between
Start and child identity retention remains UNKNOWN, not proof that no child ran.

Terminal session records commit the exact launch/child evidence digest. Missing
bindings can be closed only by the original backend after its owned child waits;
they cannot establish independent crash recovery. Missing, extra, malformed or
changed evidence invalidates the retained closure. Child directories are bounded
to the four expected files. A prepared process witness fixture retains an actual
owned child identity, closes its inherited lifetime pipe, waits for that child,
and checks terminal evidence tampering refusal. It remains unexecuted and is not
an SSH/provider/workflow qualification. Gated child startup and full crash
qualification still remain outstanding.

## Prepared explicit crashed-session closure

ReconcileCompletionPreflight now examines a strictly validated unfinished tail
after the existing fence and quiescence sequence. Earlier sessions must already
have valid closure, and the tail must match the current policy and custody. The
kernel must report the session process and every requested, bound child as GONE,
REPLACED or PREVIOUS_BOOT. PRESENT and observation errors refuse closure. A launch
without a retained child identity always refuses; a missing socket is never used
as absence evidence. No session is adopted and no launch is retried.

While retaining the reservation, recovery rechecks provider pause, stopped guest,
empty containers and all admitted provider repositories, then repeats pause,
custody, immutable evidence and kernel-absence checks. Only then may it retain a
terminal record with basis `kernel-absence-and-quiescence`; normal owned-child
closure uses `owned-wait-and-quiescence`. Release still follows the existing
explicit reconciliation path. These fixed basis labels describe performed checks,
not an external qualification receipt or permission to enable scheduling.

Prepared fixtures refuse live-session recovery before provider access and use an
owned process witness to distinguish live/absent kernel state while refusing an
unbound child launch after parent exit. They remain unexecuted. Real orphaned SSH
children, interruption at every write boundary, guest/provider races and the full
success path still require qualification. Ordinary ReconcileFence remains
destructive; this closure protocol does not solve active-work preservation or the
owner-removal-to-terminal-reconciliation-record crash gap.

## Exact source delta from checkpoint 11

```diff
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index cd80836f..a34b1c08 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -176,8 +176,10 @@ ColimaHome identity conflicts and overlapping host proxy/control ports. Roots
 are sorted/deduplicated; two snapshots must agree; malformed or unsafe entries
 refuse the report. Historical policies for the same root/venue/provider/agent
 are identified as requiring exclusive port reuse, not silently counted as safe
-concurrent workers. The report reads neither credentials nor owner files and
-performs no provider call, port bind or activation. It states its limited root
+concurrent workers. The report reads private owner/custodian records and kernel
+process identity, but no credentials, and performs no provider call, port bind
+or activation. Missing/uncertain custody stays visible; process absence never
+releases retained execution obligations. It states its limited root
 coverage and informational authority. This addresses the requested visibility;
 N12's atomic host-wide reservation registry and admission enforcement remain
 outstanding. New fixtures cover cross-root/swapped-port conflicts, provider
diff --git a/docs/worker-custody-recovery-717.md b/docs/worker-custody-recovery-717.md
index dc7ad6f8..4488727d 100644
--- a/docs/worker-custody-recovery-717.md
+++ b/docs/worker-custody-recovery-717.md
@@ -213,3 +213,149 @@ unsafe during the provider response, verify that marker persistence fails, then
 restore permissions and require that the same backend makes no further provider
 call while preserving owner and pause intent. This proves neither restart safety
 after marker loss nor a running supervisor; the fixtures are unexecuted.
+
+HoldScheduling and ObserveDrained now share a lifetime mutex with the reservation
+release closure. Release waits for either operation to finish before dropping the
+actual host lock. Sampling the reserved flag before and after a provider call was
+insufficient: a concurrent release could otherwise allow another holder during
+that call. Prepared concurrent fixtures block the provider, request release, probe
+the real host lock with the exact owner, and require release only after the call
+returns. They remain unexecuted. This serialization is not a supervisor and does
+not change Serve shutdown or establish workflow survival.
+
+## Retained creating-process identity
+
+New claims now retain `custodian.json` under the random custody generation before
+publishing the owner file. The record binds runtime root and custody ID to the
+kernel-observed PID, UID, parent PID, birth identity and executable path, using
+the existing processidentity package. Private directories and immutable blob
+storage are checked, the directory chain is synchronized, and strict readback
+plus a fresh kernel identity check precede owner publication. A failed operation
+may leave an inert record without an owner; that record cannot admit execution.
+
+Restart observation does not overwrite this identity. Legacy owners are not
+upgraded. The record identifies the creating process only: it is neither an
+executable qualification receipt nor authorization for another process to adopt
+the generation. Absence of that process does not prove workflow completion or
+release resources. The creating process is still the existing Serve process;
+the independent supervisor/control channel and recovery rules remain required.
+Prepared identity/readback and unsafe-storage refusal fixtures are unexecuted.
+
+Worker inventory now projects retained custody and creating-process evidence for
+each installed policy. It distinguishes no owner observed, legacy retained owner,
+other/invalid owner and retained v2 custody. The process state comes from kernel
+incarnation inspection, with full identity verification for PRESENT and repeated
+strict owner/custodian readback. Missing, malformed or changed evidence remains
+UNKNOWN. GONE, REPLACED and PREVIOUS_BOOT remain RETAINED custody: inventory never
+infers workflow completion, releases ownership or permits a replacement process.
+The existing two-pass bounded inventory detects changed snapshots; it remains
+informational and makes no provider request. Prepared live-self/missing/partial/
+changed-identity/legacy fixtures assert that owner and custodian bytes remain
+unchanged. They are unexecuted and do not prove process-crash recovery.
+
+## Transport ownership across explicit transitions
+
+Source tracing found that RegisterTransition calls OpenTransport in the standalone
+transition process. Transition first takes the reservation, fences, proves
+quiescence, records TRANSITIONING and replaces the policy. It retains the same
+custody generation, opens transport only for paused registration, then closes it
+before recording TRANSITIONED. Therefore custodian.json is the generation's
+creating-process record, not a continuously updated transport-owner record.
+Inventory names its field `creating_process_state` explicitly. A dead creator
+does not prove that a later transition process or its SSH children are absent.
+
+The supervisor implementation must preserve this distinction:
+
+1. Keep immutable generation creation evidence. Do not overwrite it when an
+   observer restarts or a reviewed transition opens registration transport.
+2. Retain a separate transport session identity before spawning SSH, bound to
+   the generation, exact policy digest, operation purpose and kernel process
+   identity. Record child identities before claiming transport establishment.
+   An interrupted session is unresolved, not permission to start another one.
+3. The supervisor holds the reservation throughout enabled and draining states.
+   An external transition must use its authenticated control channel or wait for
+   an explicitly established idle handoff. Reading the owner file is insufficient.
+4. Transfer must record independently confirmed pause and idle evidence, close
+   the exact old transports, prove their absence, and retain a terminal session
+   record before a new session may be admitted. Preserve the global claim.
+   Storage failure at any boundary leaves the transfer unresolved.
+5. The control channel must authenticate the kernel peer and bind each fixed
+   operation to the expected generation/session. Client disconnect or observation
+   cancellation cannot cancel the supervisor's transport context. Status reads
+   cannot enable, retry credentials, clear a hold or transfer custody.
+
+Neither the transport session journal nor this control channel exists yet.
+Checking the creator PID alone before OpenTransport would break supported explicit
+transitions without providing a valid transfer protocol; it is not the intended
+implementation. The existing destructive Serve shutdown remains outstanding.
+
+## Prepared transport-session retention
+
+OpenTransport now retains a bounded sequential session intent before starting
+SSH. Each intent binds root, custody generation, policy digest, admission versus
+paused-registration purpose and creating process identity. Strict private reads
+must establish closure of every prior session; a partial intent/terminal record
+or unfinished session refuses another startup. The session directory and intent
+are synchronized before effects. Legacy v1 custody cannot start this transport
+path; explicit legacy reconciliation remains available, but legacy transition
+registration needs a reviewed migration path before activation of this change.
+
+Quiescent can close only the session retained by the same backend, after existing
+stopped-service, container and provider checks, no listener/connections, and all
+owned SSH child Wait channels completing. Closure retains the intent digest.
+ReleaseOwnership refuses unfinished retained sessions. Recreating a backend does
+not adopt an intent or manufacture a closure. The bounded ledger allows at most
+128 sessions per generation; exhaustion refuses startup without deleting history.
+
+Prepared ledger fixtures cover intent-only restart refusal, retained ownership,
+clean sequential closure and malformed terminal refusal. They are unexecuted,
+do not start SSH, and do not prove workflow survival or crash recovery.
+Only fully identified crashed sessions can use the explicit recovery described
+below; an unbound launch remains an unresolved obligation. No control channel or
+independent supervisor lifetime is wired
+yet, and Serve's destructive cleanup remains unchanged. These gaps preclude a
+completion or activation claim.
+
+Control and worker SSH startup now each retain a launch intent before Start and
+then retain the observed child's kernel identity before continuing. The record
+must match the owned exec.Cmd PID, supervisor parent PID and UID, and is strictly
+read back and verified. A repeated child launch intent refuses startup. Failure
+after Start leaves the actual command handle and Wait goroutine available to
+normal cleanup; the session intent is never removed or reused. A crash between
+Start and child identity retention remains UNKNOWN, not proof that no child ran.
+
+Terminal session records commit the exact launch/child evidence digest. Missing
+bindings can be closed only by the original backend after its owned child waits;
+they cannot establish independent crash recovery. Missing, extra, malformed or
+changed evidence invalidates the retained closure. Child directories are bounded
+to the four expected files. A prepared process witness fixture retains an actual
+owned child identity, closes its inherited lifetime pipe, waits for that child,
+and checks terminal evidence tampering refusal. It remains unexecuted and is not
+an SSH/provider/workflow qualification. Gated child startup and full crash
+qualification still remain outstanding.
+
+## Prepared explicit crashed-session closure
+
+ReconcileCompletionPreflight now examines a strictly validated unfinished tail
+after the existing fence and quiescence sequence. Earlier sessions must already
+have valid closure, and the tail must match the current policy and custody. The
+kernel must report the session process and every requested, bound child as GONE,
+REPLACED or PREVIOUS_BOOT. PRESENT and observation errors refuse closure. A launch
+without a retained child identity always refuses; a missing socket is never used
+as absence evidence. No session is adopted and no launch is retried.
+
+While retaining the reservation, recovery rechecks provider pause, stopped guest,
+empty containers and all admitted provider repositories, then repeats pause,
+custody, immutable evidence and kernel-absence checks. Only then may it retain a
+terminal record with basis `kernel-absence-and-quiescence`; normal owned-child
+closure uses `owned-wait-and-quiescence`. Release still follows the existing
+explicit reconciliation path. These fixed basis labels describe performed checks,
+not an external qualification receipt or permission to enable scheduling.
+
+Prepared fixtures refuse live-session recovery before provider access and use an
+owned process witness to distinguish live/absent kernel state while refusing an
+unbound child launch after parent exit. They remain unexecuted. Real orphaned SSH
+children, interruption at every write boundary, guest/provider races and the full
+success path still require qualification. Ordinary ReconcileFence remains
+destructive; this closure protocol does not solve active-work preservation or the
+owner-removal-to-terminal-reconciliation-record crash gap.
diff --git a/internal/localci/worker_admission_host.go b/internal/localci/worker_admission_host.go
index 65008727..92722ed6 100644
--- a/internal/localci/worker_admission_host.go
+++ b/internal/localci/worker_admission_host.go
@@ -254,6 +254,8 @@ type hostWorker struct {
 	// Protected by schedulingMu; never cleared by automatic reconciliation.
 	// Retains an auth refusal even if its durable marker cannot be written.
 	schedulingAuthHeld bool
+	// Protected by schedulingMu. Never reconstructed from a retained intent.
+	transportSession *workerTransportSession
 }
 
 func (s Store) workerBackend(id string) (*hostWorker, error) {
@@ -460,7 +462,16 @@ func (b *hostWorker) reserve(validateStorage func() error) (func(), error) {
 	b.mu.Lock()
 	b.reserved = true
 	b.mu.Unlock()
-	return func() { b.mu.Lock(); b.reserved = false; b.mu.Unlock(); release() }, nil
+	return func() {
+		// Hold/drain must retain the actual host reservation for their whole
+		// observation/mutation, not merely sample reserved at either end.
+		b.schedulingMu.Lock()
+		defer b.schedulingMu.Unlock()
+		b.mu.Lock()
+		b.reserved = false
+		b.mu.Unlock()
+		release()
+	}, nil
 }
 func (b *hostWorker) Claim(context.Context) error {
 	b.mu.Lock()
@@ -473,6 +484,9 @@ func (b *hostWorker) Claim(context.Context) error {
 		return err
 	}
 	owner := workerOwner{Schema: "zeo.worker-admission-owner/v2", Root: b.s.Root, PolicyDigest: Digest(b.p), CustodyID: hex.EncodeToString(nonce[:])}
+	if err := b.s.retainWorkerCustodian(owner); err != nil {
+		return err
+	}
 	if err := writeBlob(b.ownerPath(), mustWorkerJSON(owner)); err != nil {
 		return err
 	}
@@ -525,6 +539,8 @@ func (b *hostWorker) verifyWorkerInputs(ctx context.Context) error {
 }
 func mustWorkerJSON(v any) []byte { raw, _ := json.Marshal(v); return raw }
 func (b *hostWorker) ReleaseOwnership(context.Context) error {
+	b.schedulingMu.Lock()
+	defer b.schedulingMu.Unlock()
 	var old workerOwner
 	if err := readAuthority(b.ownerPath(), &old); err != nil {
 		return err
@@ -532,6 +548,9 @@ func (b *hostWorker) ReleaseOwnership(context.Context) error {
 	if old != b.owner() {
 		return errors.New("ci.worker_foreign_ownership")
 	}
+	if err := b.requireClosedTransportSessions(); err != nil {
+		return err
+	}
 	if err := os.Remove(b.ownerPath()); err != nil {
 		return err
 	}
@@ -791,6 +810,11 @@ func (b *hostWorker) checkHostFiles() error {
 }
 
 func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Context) error) error {
+	b.schedulingMu.Lock()
+	defer b.schedulingMu.Unlock()
+	if err := b.beginTransportSession(ctx); err != nil {
+		return err
+	}
 	b.transportOpened = time.Now()
 	controlArgs, err := b.sshVenueArgs(b.p.ControlSSHConfig.Path, b.p.ControlSSHHost, b.p.ControlPortFile)
 	if err != nil {
@@ -799,6 +823,9 @@ func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Conte
 	controlArgs = append(controlArgs, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("control"), "-N", "-o", "ExitOnForwardFailure=yes", "-L", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.ControlPort, b.p.ControlRemotePort), b.p.ControlSSHHost)
 	control := exec.CommandContext(ctx, b.p.SSH.Path, controlArgs...)
 	control.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
+	if err := b.prepareTransportChild(ctx, "control"); err != nil {
+		return err
+	}
 	if err := control.Start(); err != nil {
 		return errors.New("ci.worker_control_tunnel_start_failed")
 	}
@@ -808,6 +835,9 @@ func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Conte
 	b.controlDone = controlDone
 	b.mu.Unlock()
 	go func() { controlDone <- control.Wait(); close(controlDone) }()
+	if err := b.retainTransportChild("control", control); err != nil {
+		return err
+	}
 	select {
 	case <-ctx.Done():
 		return ctx.Err()
@@ -838,6 +868,9 @@ func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Conte
 	args = append(args, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("worker"), "-N", "-o", "ExitOnForwardFailure=yes", "-R", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.WorkerPort, b.p.ProxyPort), b.p.SSHHost)
 	cmd := exec.CommandContext(ctx, b.p.SSH.Path, args...)
 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
+	if err := b.prepareTransportChild(ctx, "worker"); err != nil {
+		return err
+	}
 	if err := cmd.Start(); err != nil {
 		return errors.New("ci.worker_tunnel_start_failed")
 	}
@@ -847,6 +880,9 @@ func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Conte
 	b.tunnelDone = done
 	b.mu.Unlock()
 	go func() { done <- cmd.Wait(); close(done) }()
+	if err := b.retainTransportChild("worker", cmd); err != nil {
+		return err
+	}
 	// Do not interpret merely starting ssh as a successful authenticated tunnel.
 	select {
 	case <-ctx.Done():
@@ -939,6 +975,15 @@ func (b *hostWorker) awaitAuthentication(ctx context.Context) error {
 	}
 }
 func (b *hostWorker) Quiescent(ctx context.Context) error {
+	b.schedulingMu.Lock()
+	defer b.schedulingMu.Unlock()
+	if err := b.observeStoppedQuiescent(ctx); err != nil {
+		return err
+	}
+	return b.finishTransportSession(ctx)
+}
+
+func (b *hostWorker) observeStoppedQuiescent(ctx context.Context) error {
 	// Repository-filtered venue: no running container can be discarded merely
 	// because the provider lost its matching execution record.
 	out, err := b.ssh(ctx, "test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0; docker ps -q")
diff --git a/internal/localci/worker_custodian.go b/internal/localci/worker_custodian.go
new file mode 100644
index 00000000..25406789
--- /dev/null
+++ b/internal/localci/worker_custodian.go
@@ -0,0 +1,64 @@
+package localci
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// This record identifies the process which created a custody generation. It is
+// not permission to adopt that generation, start another transport, or reclaim
+// resources when the process disappears. Supervisor recovery must independently
+// reconcile the provider and execution obligations.
+type workerCustodian struct {
+	Schema    string                   `json:"schema"`
+	Root      string                   `json:"root"`
+	CustodyID string                   `json:"custody_id"`
+	Process   processidentity.Identity `json:"process"`
+}
+
+// Called before publishing the owner claim, so no enabled generation can lack
+// its original process identity. Failure can leave an inert record without an
+// owner; it cannot authorize execution or replace an existing generation.
+func (s Store) retainWorkerCustodian(owner workerOwner) error {
+	if owner.Schema != "zeo.worker-admission-owner/v2" || owner.Root != s.Root || !digestPattern.MatchString(owner.CustodyID) {
+		return errors.New("ci.worker_custodian_identity_invalid")
+	}
+	identity, err := processidentity.Observe(os.Getpid())
+	if err != nil || identity.UID != uint32(os.Geteuid()) {
+		return errors.New("ci.worker_custodian_unavailable")
+	}
+	if seatprofile.ValidatePrivateDirectory(s.Root) != nil {
+		return errors.New("ci.worker_custodian_storage_unsafe")
+	}
+	dir := s.dir("worker-custody", owner.CustodyID)
+	for _, path := range []string{s.dir(), s.dir("worker-custody"), dir} {
+		if err := os.MkdirAll(path, 0700); err != nil || seatprofile.ValidatePrivateDirectory(path) != nil {
+			return errors.New("ci.worker_custodian_storage_unsafe")
+		}
+	}
+	record := workerCustodian{Schema: "zeo.worker-custodian/v1", Root: s.Root, CustodyID: owner.CustodyID, Process: identity}
+	path := filepath.Join(dir, "custodian.json")
+	if err := writeBlob(path, mustWorkerJSON(record)); err != nil {
+		return err
+	}
+	for _, path := range []string{dir, s.dir("worker-custody"), s.dir(), s.Root} {
+		f, err := os.Open(path)
+		if err != nil {
+			return err
+		}
+		err = f.Sync()
+		closeErr := f.Close()
+		if err != nil || closeErr != nil {
+			return errors.New("ci.worker_custodian_sync_failed")
+		}
+	}
+	var retained workerCustodian
+	if readAuthority(path, &retained) != nil || retained != record || processidentity.Verify(identity) != nil {
+		return errors.New("ci.worker_custodian_readback_invalid")
+	}
+	return nil
+}
diff --git a/internal/localci/worker_custodian_test.go b/internal/localci/worker_custodian_test.go
new file mode 100644
index 00000000..ae64ef3c
--- /dev/null
+++ b/internal/localci/worker_custodian_test.go
@@ -0,0 +1,39 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"os"
+	"testing"
+)
+
+func TestWorkerClaimRefusesUnsafeCustodianStorageBeforePublishingOwner(t *testing.T) {
+	for _, mode := range []string{"permissions", "symlink"} {
+		t.Run(mode, func(t *testing.T) {
+			s, policy, _ := transitionFixture(t, t.TempDir())
+			path := s.dir("worker-custody")
+			if mode == "symlink" {
+				if err := os.Symlink(t.TempDir(), path); err != nil {
+					t.Fatal(err)
+				}
+			} else {
+				if err := os.MkdirAll(path, 0700); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.Chmod(path, 0755); err != nil {
+					t.Fatal(err)
+				}
+			}
+			b := &hostWorker{s: s, p: policy}
+			if err := b.Claim(context.Background()); err == nil {
+				t.Fatal("claim accepted unsafe custodian storage")
+			}
+			if _, err := os.Lstat(b.ownerPath()); !errors.Is(err, os.ErrNotExist) {
+				t.Fatal("claim published owner before retaining process identity", err)
+			}
+			if b.knownOwner != nil {
+				t.Fatal("failed claim became known custody")
+			}
+		})
+	}
+}
diff --git a/internal/localci/worker_custody_identity_test.go b/internal/localci/worker_custody_identity_test.go
index fcf56603..1fa9c41f 100644
--- a/internal/localci/worker_custody_identity_test.go
+++ b/internal/localci/worker_custody_identity_test.go
@@ -6,6 +6,8 @@ import (
 	"os"
 	"strings"
 	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
 )
 
 func TestWorkerCustodyGenerationSurvivesRestartAndRefusesReplacement(t *testing.T) {
@@ -19,6 +21,15 @@ func TestWorkerCustodyGenerationSurvivesRestartAndRefusesReplacement(t *testing.
 	if first.Schema != "zeo.worker-admission-owner/v2" || !digestPattern.MatchString(first.CustodyID) {
 		t.Fatal("claim did not retain a generation")
 	}
+	custodianPath := s.dir("worker-custody", first.CustodyID, "custodian.json")
+	var custodian workerCustodian
+	if readAuthority(custodianPath, &custodian) != nil || custodian.Schema != "zeo.worker-custodian/v1" || custodian.Root != s.Root || custodian.CustodyID != first.CustodyID || custodian.Process.PID != os.Getpid() || processidentity.Verify(custodian.Process) != nil {
+		t.Fatal("claim lacks its original kernel process identity")
+	}
+	custodianBytes, err := os.ReadFile(custodianPath)
+	if err != nil {
+		t.Fatal(err)
+	}
 	before, err := os.ReadFile(b.ownerPath())
 	if err != nil {
 		t.Fatal(err)
@@ -33,6 +44,9 @@ func TestWorkerCustodyGenerationSurvivesRestartAndRefusesReplacement(t *testing.
 	if after, err := os.ReadFile(b.ownerPath()); err != nil || !bytes.Equal(before, after) {
 		t.Fatal("observation or refused claim changed owner", err)
 	}
+	if after, err := os.ReadFile(custodianPath); err != nil || !bytes.Equal(custodianBytes, after) {
+		t.Fatal("observation replaced original custodian", err)
+	}
 	replacement := first
 	replacement.CustodyID = strings.Repeat("a", 64)
 	if replacement.CustodyID == first.CustodyID {
diff --git a/internal/localci/worker_custody_observation.go b/internal/localci/worker_custody_observation.go
new file mode 100644
index 00000000..ed304bb1
--- /dev/null
+++ b/internal/localci/worker_custody_observation.go
@@ -0,0 +1,69 @@
+package localci
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// Process absence is informational, never evidence of released execution or
+// permission to start a replacement. No provider/workflow state is inferred.
+type WorkerCustodyObservation struct {
+	State                string `json:"state"`
+	CustodyID            string `json:"custody_id,omitempty"`
+	CreatingProcessState string `json:"creating_process_state,omitempty"`
+	Reason               string `json:"reason,omitempty"`
+}
+
+func (s Store) inspectWorkerCustody(p WorkerPolicy) WorkerCustodyObservation {
+	out := WorkerCustodyObservation{State: "UNKNOWN", Reason: "ci.worker_custody_unavailable"}
+	if seatprofile.ValidatePrivateDirectory(p.Storage.ColimaHome) != nil {
+		return out
+	}
+	ownerPath := filepath.Join(p.Storage.ColimaHome, workerOwnerName)
+	if _, err := os.Lstat(ownerPath); errors.Is(err, os.ErrNotExist) {
+		return WorkerCustodyObservation{State: "NO_OWNER_OBSERVED"}
+	} else if err != nil {
+		return out
+	}
+	var owner workerOwner
+	if readAuthority(ownerPath, &owner) != nil {
+		return out
+	}
+	if !owner.matchesPolicy(s.Root, Digest(p)) {
+		return WorkerCustodyObservation{State: "OTHER_OR_INVALID_OWNER", Reason: "ci.worker_foreign_ownership"}
+	}
+	if owner.Schema == "zeo.worker-admission-owner/v1" {
+		return WorkerCustodyObservation{State: "LEGACY_RETAINED", CreatingProcessState: "UNKNOWN"}
+	}
+	out = WorkerCustodyObservation{State: "RETAINED", CustodyID: owner.CustodyID, CreatingProcessState: "UNKNOWN", Reason: "ci.worker_custodian_unavailable"}
+	path := s.dir("worker-custody", owner.CustodyID, "custodian.json")
+	var custodian workerCustodian
+	if readAuthority(path, &custodian) != nil || custodian.Schema != "zeo.worker-custodian/v1" || custodian.Root != s.Root || custodian.CustodyID != owner.CustodyID || custodian.Process.PID < 1 || custodian.Process.Birth == "" || !filepath.IsAbs(custodian.Process.Executable) {
+		return out
+	}
+	state, err := processidentity.IncarnationState(custodian.Process)
+	if err != nil {
+		return out
+	}
+	if state == "PRESENT" && processidentity.Verify(custodian.Process) != nil {
+		out.Reason = "ci.worker_custodian_identity_changed"
+		return out
+	}
+	// A concurrent owner or record replacement invalidates the observation.
+	var afterOwner workerOwner
+	var afterCustodian workerCustodian
+	if readAuthority(ownerPath, &afterOwner) != nil || afterOwner != owner || readAuthority(path, &afterCustodian) != nil || afterCustodian != custodian {
+		out.Reason = "ci.worker_custody_changed"
+		return out
+	}
+	switch state {
+	case "PRESENT", "GONE", "REPLACED", "PREVIOUS_BOOT":
+		out.CreatingProcessState = state
+		out.Reason = ""
+	}
+	return out
+}
diff --git a/internal/localci/worker_custody_observation_test.go b/internal/localci/worker_custody_observation_test.go
new file mode 100644
index 00000000..32be76d7
--- /dev/null
+++ b/internal/localci/worker_custody_observation_test.go
@@ -0,0 +1,73 @@
+package localci
+
+import (
+	"bytes"
+	"context"
+	"os"
+	"testing"
+)
+
+func TestWorkerInventoryCustodyObservationDoesNotAdoptOrRelease(t *testing.T) {
+	for _, mode := range []string{"present", "missing-record", "partial-record", "changed-process", "changed-generation", "legacy", "missing-owner", "partial-owner"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, _ := transitionFixture(t, t.TempDir())
+			if err := s.InstallWorker(p); err != nil {
+				t.Fatal(err)
+			}
+			b := &hostWorker{s: s, p: p}
+			if err := b.Claim(context.Background()); err != nil {
+				t.Fatal(err)
+			}
+			path := s.dir("worker-custody", b.owner().CustodyID, "custodian.json")
+			var record workerCustodian
+			if err := readAuthority(path, &record); err != nil {
+				t.Fatal(err)
+			}
+			wantState, wantProcess := "RETAINED", "UNKNOWN"
+			var err error
+			switch mode {
+			case "present":
+				wantProcess = "PRESENT"
+			case "missing-record":
+				err = os.Remove(path)
+			case "partial-record":
+				err = os.WriteFile(path, []byte("{"), 0600)
+			case "changed-process":
+				record.Process.Executable += ".different"
+				err = os.WriteFile(path, mustWorkerJSON(record), 0600)
+			case "changed-generation":
+				record.CustodyID = "different"
+				err = os.WriteFile(path, mustWorkerJSON(record), 0600)
+			case "legacy":
+				owner := b.owner()
+				owner.Schema, owner.CustodyID = "zeo.worker-admission-owner/v1", ""
+				err = os.WriteFile(b.ownerPath(), mustWorkerJSON(owner), 0600)
+				wantState = "LEGACY_RETAINED"
+			case "missing-owner":
+				err = os.Remove(b.ownerPath())
+				wantState, wantProcess = "NO_OWNER_OBSERVED", ""
+			case "partial-owner":
+				err = os.WriteFile(b.ownerPath(), []byte("{"), 0600)
+				wantState, wantProcess = "UNKNOWN", ""
+			}
+			if err != nil {
+				t.Fatal(err)
+			}
+			ownerBefore, ownerErr := os.ReadFile(b.ownerPath())
+			recordBefore, recordErr := os.ReadFile(path)
+			inventory, err := InspectWorkerInventory([]string{s.Root})
+			if err != nil || len(inventory.Entries) != 1 {
+				t.Fatal("inventory failed", err)
+			}
+			got := inventory.Entries[0].Custody
+			if inventory.Authority != "INFORMATIONAL" || got.State != wantState || got.CreatingProcessState != wantProcess {
+				t.Fatal("custody observation inferred unsupported state", got)
+			}
+			ownerAfter, afterOwnerErr := os.ReadFile(b.ownerPath())
+			recordAfter, afterRecordErr := os.ReadFile(path)
+			if !bytes.Equal(ownerBefore, ownerAfter) || !bytes.Equal(recordBefore, recordAfter) || (ownerErr == nil) != (afterOwnerErr == nil) || (recordErr == nil) != (afterRecordErr == nil) {
+				t.Fatal("inventory mutated custody evidence")
+			}
+		})
+	}
+}
diff --git a/internal/localci/worker_custody_reservation_test.go b/internal/localci/worker_custody_reservation_test.go
new file mode 100644
index 00000000..2dbcceb4
--- /dev/null
+++ b/internal/localci/worker_custody_reservation_test.go
@@ -0,0 +1,92 @@
+package localci
+
+import (
+	"context"
+	"net/http"
+	"net/http/httptest"
+	"sync"
+	"testing"
+	"time"
+)
+
+func TestWorkerCustodyOperationRetainsReservationUntilProviderReturns(t *testing.T) {
+	for _, operation := range []string{"hold", "drain"} {
+		t.Run(operation, func(t *testing.T) {
+			s, policy, _ := transitionFixture(t, t.TempDir())
+			entered, resume := make(chan struct{}), make(chan struct{})
+			var unblock sync.Once
+			finishProvider := func() { unblock.Do(func() { close(resume) }) }
+			server := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+				close(entered)
+				<-resume
+				w.WriteHeader(http.StatusServiceUnavailable)
+			}))
+			defer server.Close()
+			defer finishProvider()
+			policy.URL = server.URL
+			b := &hostWorker{s: s, p: policy, client: server.Client(), token: "fixture"}
+			release, err := b.reserve(func() error { return nil })
+			if err != nil {
+				t.Fatal(err)
+			}
+			var releaseOnce sync.Once
+			releaseReservation := func() { releaseOnce.Do(release) }
+			defer func() { finishProvider(); releaseReservation() }()
+			ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
+			defer cancel()
+			if err := b.Claim(context.Background()); err != nil {
+				t.Fatal(err)
+			}
+			owner := b.owner()
+			done := make(chan error, 1)
+			go func() {
+				if operation == "hold" {
+					_, err := b.HoldScheduling(ctx)
+					done <- err
+				} else {
+					done <- b.ObserveDrained(ctx)
+				}
+			}()
+			select {
+			case <-entered:
+			case <-time.After(2 * time.Second):
+				t.Fatal("operation never reached provider")
+			}
+			released := make(chan struct{})
+			go func() { releaseReservation(); close(released) }()
+			select {
+			case <-released:
+				t.Fatal("reservation released during provider operation")
+			case <-time.After(50 * time.Millisecond):
+			}
+			// Probe the real host lock with the matching durable owner, so an
+			// ownership mismatch cannot disguise an accidentally released lock.
+			if competingRelease, err := reserveExternalStorageChecked(&policy.Storage, &owner, func() error { return nil }); err == nil {
+				competingRelease()
+				t.Fatal("another holder acquired custody during provider call")
+			}
+			finishProvider()
+			select {
+			case err := <-done:
+				if err == nil {
+					t.Fatal("provider failure accepted")
+				}
+			case <-time.After(2 * time.Second):
+				t.Fatal("custody operation did not return")
+			}
+			select {
+			case <-released:
+			case <-time.After(2 * time.Second):
+				t.Fatal("reservation was not released after operation")
+			}
+			if ownerOf(t, b.ownerPath()) != owner {
+				t.Fatal("reservation release changed durable custody")
+			}
+			competingRelease, err := reserveExternalStorageChecked(&policy.Storage, &owner, func() error { return nil })
+			if err != nil {
+				t.Fatal("completed operation retained host lock", err)
+			}
+			competingRelease()
+		})
+	}
+}
diff --git a/internal/localci/worker_drain_observation.go b/internal/localci/worker_drain_observation.go
index 02a97a28..63c6d714 100644
--- a/internal/localci/worker_drain_observation.go
+++ b/internal/localci/worker_drain_observation.go
@@ -11,6 +11,8 @@ import (
 // ownership or restart scheduling. Serve does not yet use this primitive: durable
 // custody and pause-intent reconciliation must precede the drain transition.
 func (b *hostWorker) ObserveDrained(ctx context.Context) error {
+	b.schedulingMu.Lock()
+	defer b.schedulingMu.Unlock()
 	if err := b.requireDrainCustody(ctx); err != nil {
 		return err
 	}
diff --git a/internal/localci/worker_inventory.go b/internal/localci/worker_inventory.go
index 99304dbb..5a3afbe3 100644
--- a/internal/localci/worker_inventory.go
+++ b/internal/localci/worker_inventory.go
@@ -10,16 +10,17 @@ import (
 )
 
 type WorkerInventoryEntry struct {
-	RuntimeRoot  string `json:"runtime_root"`
-	PolicyID     string `json:"policy_id"`
-	PolicyDigest string `json:"policy_digest"`
-	ColimaHome   string `json:"colima_home"`
-	AgentID      int64  `json:"agent_id"`
-	ProviderURL  string `json:"provider_url"`
-	WorkerHost   string `json:"worker_host"`
-	GuestRoot    string `json:"guest_root"`
-	ProxyPort    int    `json:"proxy_port"`
-	ControlPort  int    `json:"control_port"`
+	Custody      WorkerCustodyObservation `json:"custody"`
+	RuntimeRoot  string                   `json:"runtime_root"`
+	PolicyID     string                   `json:"policy_id"`
+	PolicyDigest string                   `json:"policy_digest"`
+	ColimaHome   string                   `json:"colima_home"`
+	AgentID      int64                    `json:"agent_id"`
+	ProviderURL  string                   `json:"provider_url"`
+	WorkerHost   string                   `json:"worker_host"`
+	GuestRoot    string                   `json:"guest_root"`
+	ProxyPort    int                      `json:"proxy_port"`
+	ControlPort  int                      `json:"control_port"`
 }
 type WorkerInventoryFinding struct {
 	Code  string `json:"code"`
@@ -37,7 +38,8 @@ type WorkerInventory struct {
 }
 
 // InspectWorkerInventory is a read-only snapshot of explicitly supplied roots.
-// It never reads tokens or owner files, opens a provider, probes a port, or
+// It reads private custody evidence and kernel process identity, but never
+// reads tokens, opens a provider, probes a port, or
 // declares activation safe. Installed historical policies remain visible:
 // shared ports must be resolved by exclusive ownership before activation.
 // A host-wide registry/admission fence is separate outstanding work.
@@ -140,7 +142,7 @@ func readWorkerInventory(roots []string) ([]WorkerInventoryEntry, error) {
 			if err != nil {
 				return nil, err
 			}
-			rows = append(rows, WorkerInventoryEntry{RuntimeRoot: root, PolicyID: p.ID, PolicyDigest: Digest(p), ColimaHome: p.Storage.ColimaHome, AgentID: p.AgentID, ProviderURL: p.URL, WorkerHost: p.SSHHost, GuestRoot: p.GuestRoot, ProxyPort: p.ProxyPort, ControlPort: p.ControlPort})
+			rows = append(rows, WorkerInventoryEntry{Custody: s.inspectWorkerCustody(p), RuntimeRoot: root, PolicyID: p.ID, PolicyDigest: Digest(p), ColimaHome: p.Storage.ColimaHome, AgentID: p.AgentID, ProviderURL: p.URL, WorkerHost: p.SSHHost, GuestRoot: p.GuestRoot, ProxyPort: p.ProxyPort, ControlPort: p.ControlPort})
 		}
 	}
 	return rows, nil
diff --git a/internal/localci/worker_reconcile_next.go b/internal/localci/worker_reconcile_next.go
index fee0eccf..315e004f 100644
--- a/internal/localci/worker_reconcile_next.go
+++ b/internal/localci/worker_reconcile_next.go
@@ -131,5 +131,8 @@ func (b *hostWorker) ReconcileFence(ctx context.Context) error {
 // A changed pause/policy or new execution after transport retirement must keep
 // ownership held. Readback cannot authorize another write or fabricate closure.
 func (b *hostWorker) ReconcileCompletionPreflight(ctx context.Context) error {
-	return b.ReconcilePreflight(ctx)
+	if err := b.ReconcilePreflight(ctx); err != nil {
+		return err
+	}
+	return b.reconcileTransportSession(ctx)
 }
diff --git a/internal/localci/worker_transport_child.go b/internal/localci/worker_transport_child.go
new file mode 100644
index 00000000..9a21d217
--- /dev/null
+++ b/internal/localci/worker_transport_child.go
@@ -0,0 +1,133 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"fmt"
+	"os"
+	"os/exec"
+	"path/filepath"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+type workerTransportLaunch struct {
+	Schema        string `json:"schema"`
+	SessionDigest string `json:"session_digest"`
+	Kind          string `json:"kind"`
+}
+
+type workerTransportChild struct {
+	Schema       string                   `json:"schema"`
+	LaunchDigest string                   `json:"launch_digest"`
+	Process      processidentity.Identity `json:"process"`
+}
+
+func transportChildDir(dir string, sequence int) string {
+	return filepath.Join(dir, fmt.Sprintf("%04d.children", sequence))
+}
+
+// schedulingMu and the reservation cover launch intent, Start and child binding.
+// A crash between Start and binding remains unknown; it never permits replay.
+func (b *hostWorker) prepareTransportChild(ctx context.Context, kind string) error {
+	if b.transportSession == nil || (kind != "control" && kind != "worker") {
+		return errWorkerTransportUnresolved
+	}
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return err
+	}
+	dir := transportChildDir(b.transportSessionDir(), b.transportSession.Sequence)
+	if err := os.MkdirAll(dir, 0700); err != nil || seatprofile.ValidatePrivateDirectory(dir) != nil {
+		return errWorkerTransportUnresolved
+	}
+	path := filepath.Join(dir, kind+".launch")
+	if _, err := os.Lstat(path); !errors.Is(err, os.ErrNotExist) {
+		return errWorkerTransportUnresolved
+	}
+	launch := workerTransportLaunch{Schema: "zeo.worker-transport-launch/v1", SessionDigest: Digest(*b.transportSession), Kind: kind}
+	if err := writeBlob(path, mustWorkerJSON(launch)); err != nil {
+		return err
+	}
+	f, err := os.Open(b.transportSessionDir())
+	if err != nil {
+		return err
+	}
+	err = f.Sync()
+	closeErr := f.Close()
+	var retained workerTransportLaunch
+	if err != nil || closeErr != nil || readAuthority(path, &retained) != nil || retained != launch {
+		return errWorkerTransportUnresolved
+	}
+	return nil
+}
+
+func (b *hostWorker) retainTransportChild(kind string, cmd *exec.Cmd) error {
+	if b.transportSession == nil || cmd == nil || cmd.Process == nil || (kind != "control" && kind != "worker") {
+		return errWorkerTransportUnresolved
+	}
+	dir := transportChildDir(b.transportSessionDir(), b.transportSession.Sequence)
+	var launch workerTransportLaunch
+	if readAuthority(filepath.Join(dir, kind+".launch"), &launch) != nil || launch.Schema != "zeo.worker-transport-launch/v1" || launch.SessionDigest != Digest(*b.transportSession) || launch.Kind != kind {
+		return errWorkerTransportUnresolved
+	}
+	identity, err := processidentity.Observe(cmd.Process.Pid)
+	if err != nil || identity.ParentPID != os.Getpid() || identity.UID != b.transportSession.Process.UID {
+		return errWorkerTransportUnresolved
+	}
+	child := workerTransportChild{Schema: "zeo.worker-transport-child/v1", LaunchDigest: Digest(launch), Process: identity}
+	path := filepath.Join(dir, kind+".child")
+	if err := writeBlob(path, mustWorkerJSON(child)); err != nil {
+		return err
+	}
+	var retained workerTransportChild
+	if readAuthority(path, &retained) != nil || retained != child || processidentity.Verify(identity) != nil {
+		return errWorkerTransportUnresolved
+	}
+	return nil
+}
+
+// Closed sessions commit the exact child evidence, including absent bindings.
+// Missing bindings cannot support independent crash recovery. The original
+// backend may close only after waiting on all children it actually started.
+func transportChildrenDigest(dir string, session workerTransportSession) (string, error) {
+	dir = transportChildDir(dir, session.Sequence)
+	evidence := map[string]string{}
+	if _, err := os.Lstat(dir); errors.Is(err, os.ErrNotExist) {
+		return Digest(evidence), nil
+	} else if err != nil || seatprofile.ValidatePrivateDirectory(dir) != nil {
+		return "", errWorkerTransportUnresolved
+	}
+	entries, err := os.ReadDir(dir)
+	if err != nil || len(entries) > 4 {
+		return "", errWorkerTransportUnresolved
+	}
+	for _, entry := range entries {
+		if entry.Name() != "control.launch" && entry.Name() != "worker.launch" && entry.Name() != "control.child" && entry.Name() != "worker.child" {
+			return "", errWorkerTransportUnresolved
+		}
+	}
+	for _, kind := range []string{"control", "worker"} {
+		path := filepath.Join(dir, kind+".launch")
+		var launch workerTransportLaunch
+		if _, err := os.Lstat(path); err == nil {
+			if readAuthority(path, &launch) != nil || launch.Schema != "zeo.worker-transport-launch/v1" || launch.SessionDigest != Digest(session) || launch.Kind != kind {
+				return "", errWorkerTransportUnresolved
+			}
+			evidence[kind+".launch"] = Digest(launch)
+		} else if !errors.Is(err, os.ErrNotExist) {
+			return "", errWorkerTransportUnresolved
+		}
+		path = filepath.Join(dir, kind+".child")
+		if _, err := os.Lstat(path); err == nil {
+			var child workerTransportChild
+			if launch.Schema == "" || readAuthority(path, &child) != nil || child.Schema != "zeo.worker-transport-child/v1" || child.LaunchDigest != Digest(launch) || child.Process.PID < 1 || child.Process.ParentPID != session.Process.PID || child.Process.UID != session.Process.UID || child.Process.Birth == "" || !filepath.IsAbs(child.Process.Executable) {
+				return "", errWorkerTransportUnresolved
+			}
+			evidence[kind+".child"] = Digest(child)
+		} else if !errors.Is(err, os.ErrNotExist) {
+			return "", errWorkerTransportUnresolved
+		}
+	}
+	return Digest(evidence), nil
+}
diff --git a/internal/localci/worker_transport_child_test.go b/internal/localci/worker_transport_child_test.go
new file mode 100644
index 00000000..17408f63
--- /dev/null
+++ b/internal/localci/worker_transport_child_test.go
@@ -0,0 +1,91 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"io"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"testing"
+	"time"
+)
+
+func TestWorkerTransportChildWitness(t *testing.T) {
+	if os.Getenv("ZEO_WORKER_TRANSPORT_CHILD_FIXTURE") != "1" {
+		return
+	}
+	f := os.NewFile(3, "parent-owned-lifetime")
+	defer f.Close()
+	if _, err := io.Copy(io.Discard, f); err != nil {
+		t.Fatal(err)
+	}
+}
+
+func TestWorkerTransportRetainsOwnedChildAndCommitsEvidenceAtClosure(t *testing.T) {
+	s, p, _ := transitionFixture(t, t.TempDir())
+	b := &hostWorker{s: s, p: p}
+	release, err := b.reserve(func() error { return nil })
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer release()
+	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
+	defer cancel()
+	if err := b.Claim(ctx); err != nil {
+		t.Fatal(err)
+	}
+	if err := b.beginTransportSession(ctx); err != nil {
+		t.Fatal(err)
+	}
+	if err := b.prepareTransportChild(ctx, "control"); err != nil {
+		t.Fatal(err)
+	}
+	if err := b.prepareTransportChild(ctx, "control"); !errors.Is(err, errWorkerTransportUnresolved) {
+		t.Fatal("launch intent permitted replay", err)
+	}
+	read, write, err := os.Pipe()
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer read.Close()
+	defer write.Close()
+	cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestWorkerTransportChildWitness$")
+	cmd.Env = append(os.Environ(), "ZEO_WORKER_TRANSPORT_CHILD_FIXTURE=1")
+	cmd.ExtraFiles = []*os.File{read}
+	if err := cmd.Start(); err != nil {
+		t.Fatal(err)
+	}
+	read.Close()
+	done := make(chan error, 1)
+	b.controlTunnel, b.controlDone = cmd, done
+	go func() { done <- cmd.Wait(); close(done) }()
+	defer func() { write.Close(); <-done }()
+	if err := b.retainTransportChild("control", cmd); err != nil {
+		t.Fatal(err)
+	}
+	path := filepath.Join(transportChildDir(b.transportSessionDir(), 1), "control.child")
+	var child workerTransportChild
+	if readAuthority(path, &child) != nil || child.Process.PID != cmd.Process.Pid || child.Process.ParentPID != os.Getpid() {
+		t.Fatal("child identity does not match owned process")
+	}
+	write.Close()
+	if err := <-done; err != nil {
+		t.Fatal("owned witness failed", err)
+	}
+	// Exercise the ledger boundary after this exact witness exits; no real
+	// provider/guest quiescence or SSH behavior is claimed by this fixture.
+	if err := b.finishTransportSession(ctx); err != nil {
+		t.Fatal(err)
+	}
+	if next, err := b.nextTransportSession(); err != nil || next != 2 {
+		t.Fatal("closed child evidence rejected", next, err)
+	}
+	child.Process.Birth += "changed"
+	if err := os.WriteFile(path, mustWorkerJSON(child), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := b.nextTransportSession(); !errors.Is(err, errWorkerTransportUnresolved) {
+		t.Fatal("changed terminal child evidence accepted", err)
+	}
+}
diff --git a/internal/localci/worker_transport_recovery.go b/internal/localci/worker_transport_recovery.go
new file mode 100644
index 00000000..af59c999
--- /dev/null
+++ b/internal/localci/worker_transport_recovery.go
@@ -0,0 +1,108 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"fmt"
+	"os"
+	"path/filepath"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+)
+
+func transportProcessAbsent(identity processidentity.Identity) error {
+	state, err := processidentity.IncarnationState(identity)
+	if err != nil || (state != "GONE" && state != "REPLACED" && state != "PREVIOUS_BOOT") {
+		return errWorkerTransportUnresolved
+	}
+	return nil
+}
+
+func transportSessionAbsent(dir string, session workerTransportSession) error {
+	if err := transportProcessAbsent(session.Process); err != nil {
+		return err
+	}
+	if _, err := transportChildrenDigest(dir, session); err != nil {
+		return err
+	}
+	dir = transportChildDir(dir, session.Sequence)
+	for _, kind := range []string{"control", "worker"} {
+		if _, err := os.Lstat(filepath.Join(dir, kind+".launch")); errors.Is(err, os.ErrNotExist) {
+			continue // No durable request to start this child.
+		} else if err != nil {
+			return errWorkerTransportUnresolved
+		}
+		var child workerTransportChild
+		if readAuthority(filepath.Join(dir, kind+".child"), &child) != nil {
+			// Start may have succeeded before the process could retain its PID.
+			return errWorkerTransportUnresolved
+		}
+		if err := transportProcessAbsent(child.Process); err != nil {
+			return err
+		}
+	}
+	return nil
+}
+
+// Called only by explicit reconciliation after fencing and Quiescent. It cannot
+// adopt a session, start children, retry a launch, or clear an unknown binding.
+func (b *hostWorker) reconcileTransportSession(ctx context.Context) error {
+	b.schedulingMu.Lock()
+	defer b.schedulingMu.Unlock()
+	if b.owner().Schema != "zeo.worker-admission-owner/v2" {
+		return nil
+	}
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return err
+	}
+	dir := b.transportSessionDir()
+	if _, err := os.Lstat(dir); errors.Is(err, os.ErrNotExist) {
+		return nil
+	}
+	sessions, err := b.readTransportSessions(true)
+	if err != nil || len(sessions) == 0 {
+		return err
+	}
+	session := sessions[len(sessions)-1]
+	path := filepath.Join(dir, fmt.Sprintf("%04d.json", session.Sequence))
+	if _, err := os.Lstat(path + ".closed"); err == nil {
+		return nil // Already strictly checked; no new closure or live effect.
+	} else if !errors.Is(err, os.ErrNotExist) {
+		return errWorkerTransportUnresolved
+	}
+	if b.transportSession != nil || session.PolicyDigest != Digest(b.p) {
+		return errWorkerTransportUnresolved
+	}
+	children, err := transportChildrenDigest(dir, session)
+	if err != nil || transportSessionAbsent(dir, session) != nil {
+		return errWorkerTransportUnresolved
+	}
+	// Process absence is insufficient. Reobserve scheduling and both guest
+	// and provider obligations while retaining the same host reservation.
+	if err := b.requirePausedForReconciliation(ctx); err != nil {
+		return err
+	}
+	if err := b.observeStoppedQuiescent(ctx); err != nil {
+		return err
+	}
+	if err := b.requirePausedForReconciliation(ctx); err != nil {
+		return err
+	}
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return err
+	}
+	var retained workerTransportSession
+	latestChildren, err := transportChildrenDigest(dir, session)
+	if err != nil || latestChildren != children || readAuthority(path, &retained) != nil || retained != session || transportSessionAbsent(dir, session) != nil {
+		return errWorkerTransportUnresolved
+	}
+	closed := workerTransportClosed{Schema: "zeo.worker-transport-closed/v1", SessionDigest: Digest(session), ChildrenDigest: children, Basis: "kernel-absence-and-quiescence"}
+	if err := writeBlob(path+".closed", mustWorkerJSON(closed)); err != nil {
+		return err
+	}
+	var readback workerTransportClosed
+	if readAuthority(path+".closed", &readback) != nil || readback != closed {
+		return errWorkerTransportUnresolved
+	}
+	return nil
+}
diff --git a/internal/localci/worker_transport_recovery_test.go b/internal/localci/worker_transport_recovery_test.go
new file mode 100644
index 00000000..e5ab9cd2
--- /dev/null
+++ b/internal/localci/worker_transport_recovery_test.go
@@ -0,0 +1,112 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"net/http"
+	"net/http/httptest"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+)
+
+func TestTransportRecoveryRefusesLiveSessionBeforeProvider(t *testing.T) {
+	s, p, _ := transitionFixture(t, t.TempDir())
+	server := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+		t.Error("live session recovery reached provider")
+		w.WriteHeader(http.StatusInternalServerError)
+	}))
+	defer server.Close()
+	p.URL = server.URL
+	b := &hostWorker{s: s, p: p}
+	release, err := b.reserve(func() error { return nil })
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer func() {
+		if release != nil {
+			release()
+		}
+	}()
+	ctx := context.Background()
+	if err := b.Claim(ctx); err != nil {
+		t.Fatal(err)
+	}
+	if err := b.beginTransportSession(ctx); err != nil {
+		t.Fatal(err)
+	}
+	owner := b.owner()
+	release()
+	release = nil
+	restarted := &hostWorker{s: s, p: p, client: server.Client(), token: "fixture"}
+	if prior, err := restarted.PriorOwnership(ctx); err != nil || !prior {
+		t.Fatal(err)
+	}
+	release, err = restarted.reserve(func() error { return nil })
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := restarted.ReconcileCompletionPreflight(ctx); !errors.Is(err, errWorkerTransportUnresolved) {
+		t.Fatal("live session could be closed", err)
+	}
+	if _, err := os.Lstat(filepath.Join(b.transportSessionDir(), "0001.json.closed")); !errors.Is(err, os.ErrNotExist) {
+		t.Fatal("refusal fabricated closure", err)
+	}
+	if ownerOf(t, b.ownerPath()) != owner {
+		t.Fatal("refusal changed custody")
+	}
+}
+
+func TestTransportSessionAbsenceRefusesMissingChildBinding(t *testing.T) {
+	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
+	defer cancel()
+	read, write, err := os.Pipe()
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer read.Close()
+	defer write.Close()
+	cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestWorkerTransportChildWitness$")
+	cmd.Env = append(os.Environ(), "ZEO_WORKER_TRANSPORT_CHILD_FIXTURE=1")
+	cmd.ExtraFiles = []*os.File{read}
+	if err := cmd.Start(); err != nil {
+		t.Fatal(err)
+	}
+	read.Close()
+	done := make(chan error, 1)
+	go func() { done <- cmd.Wait(); close(done) }()
+	defer func() { write.Close(); <-done }()
+	identity, err := processidentity.Observe(cmd.Process.Pid)
+	if err != nil {
+		t.Fatal(err)
+	}
+	// Only the process-absence boundary is under test: this owned witness
+	// does not claim to be a real supervisor or an SSH provider session.
+	session := workerTransportSession{Sequence: 1, Process: identity}
+	dir := inventoryRootFixture(t)
+	if err := transportSessionAbsent(dir, session); !errors.Is(err, errWorkerTransportUnresolved) {
+		t.Fatal("live witness treated as absent", err)
+	}
+	write.Close()
+	if err := <-done; err != nil {
+		t.Fatal(err)
+	}
+	if err := transportSessionAbsent(dir, session); err != nil {
+		t.Fatal("exited witness not absent", err)
+	}
+	children := transportChildDir(dir, 1)
+	if err := os.Mkdir(children, 0700); err != nil {
+		t.Fatal(err)
+	}
+	launch := workerTransportLaunch{Schema: "zeo.worker-transport-launch/v1", SessionDigest: Digest(session), Kind: "control"}
+	if err := writeBlob(filepath.Join(children, "control.launch"), mustWorkerJSON(launch)); err != nil {
+		t.Fatal(err)
+	}
+	if err := transportSessionAbsent(dir, session); !errors.Is(err, errWorkerTransportUnresolved) {
+		t.Fatal("parent absence concealed an unbound child launch", err)
+	}
+}
diff --git a/internal/localci/worker_transport_session.go b/internal/localci/worker_transport_session.go
new file mode 100644
index 00000000..c9f550c6
--- /dev/null
+++ b/internal/localci/worker_transport_session.go
@@ -0,0 +1,216 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"fmt"
+	"os"
+	"path/filepath"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+type workerTransportSession struct {
+	Schema       string                   `json:"schema"`
+	Root         string                   `json:"root"`
+	CustodyID    string                   `json:"custody_id"`
+	PolicyDigest string                   `json:"policy_digest"`
+	Sequence     int                      `json:"sequence"`
+	Purpose      string                   `json:"purpose"`
+	Process      processidentity.Identity `json:"process"`
+}
+
+type workerTransportClosed struct {
+	Basis          string `json:"basis"`
+	Schema         string `json:"schema"`
+	SessionDigest  string `json:"session_digest"`
+	ChildrenDigest string `json:"children_digest"`
+}
+
+var errWorkerTransportUnresolved = errors.New("ci.worker_transport_session_unresolved")
+
+func (b *hostWorker) transportSessionDir() string {
+	return b.s.dir("worker-custody", b.owner().CustodyID, "transport-sessions")
+}
+
+// Requires schedulingMu and the host reservation. An unfinished or ambiguous
+// session consumes its place permanently until explicit recovery proves closure.
+// Neither process absence nor a missing SSH socket establishes that proof.
+func (b *hostWorker) nextTransportSession() (int, error) {
+	sessions, err := b.readTransportSessions(false)
+	return len(sessions) + 1, err
+}
+
+// Only explicit reconciliation may inspect the single unfinished tail. Earlier
+// sessions must already have valid closure; gaps and unknown files are refused.
+func (b *hostWorker) readTransportSessions(allowUnclosedTail bool) ([]workerTransportSession, error) {
+	dir := b.transportSessionDir()
+	if seatprofile.ValidatePrivateDirectory(dir) != nil {
+		return nil, errWorkerTransportUnresolved
+	}
+	entries, err := os.ReadDir(dir)
+	if err != nil || len(entries) > 384 {
+		return nil, errWorkerTransportUnresolved
+	}
+	count := 0
+	for _, entry := range entries {
+		if strings.HasSuffix(entry.Name(), ".json") {
+			count++
+		}
+	}
+	if count > 128 {
+		return nil, errWorkerTransportUnresolved
+	}
+	allowed := map[string]bool{}
+	owner := b.owner()
+	var sessions []workerTransportSession
+	for i := 1; i <= count; i++ {
+		var session workerTransportSession
+		var closed workerTransportClosed
+		path := filepath.Join(dir, fmt.Sprintf("%04d.json", i))
+		if readAuthority(path, &session) != nil || session.Schema != "zeo.worker-transport-session/v1" || session.Root != b.s.Root || session.CustodyID != owner.CustodyID || session.Sequence != i || !digestPattern.MatchString(session.PolicyDigest) || session.Process.PID < 1 || session.Process.Birth == "" || !filepath.IsAbs(session.Process.Executable) {
+			return nil, errWorkerTransportUnresolved
+		}
+		if session.Purpose != "worker-admission" && session.Purpose != "paused-registration" {
+			return nil, errWorkerTransportUnresolved
+		}
+		children, err := transportChildrenDigest(dir, session)
+		if err != nil {
+			return nil, errWorkerTransportUnresolved
+		}
+		_, closedErr := os.Lstat(path + ".closed")
+		if !(allowUnclosedTail && i == count && errors.Is(closedErr, os.ErrNotExist)) {
+			if closedErr != nil || readAuthority(path+".closed", &closed) != nil || closed.Schema != "zeo.worker-transport-closed/v1" || closed.SessionDigest != Digest(session) || closed.ChildrenDigest != children {
+				return nil, errWorkerTransportUnresolved
+			}
+			if closed.Basis != "owned-wait-and-quiescence" && closed.Basis != "kernel-absence-and-quiescence" {
+				return nil, errWorkerTransportUnresolved
+			}
+		}
+		sessions = append(sessions, session)
+		allowed[fmt.Sprintf("%04d.json", i)] = true
+		allowed[fmt.Sprintf("%04d.json.closed", i)] = true
+		allowed[fmt.Sprintf("%04d.children", i)] = true
+	}
+	for _, entry := range entries {
+		if !allowed[entry.Name()] {
+			return nil, errWorkerTransportUnresolved
+		}
+	}
+	return sessions, nil
+}
+
+func (b *hostWorker) beginTransportSession(ctx context.Context) error {
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return err
+	}
+	owner := b.owner()
+	if owner.Schema != "zeo.worker-admission-owner/v2" || b.transportSession != nil {
+		return errWorkerTransportUnresolved
+	}
+	parent := b.s.dir("worker-custody", owner.CustodyID)
+	if seatprofile.ValidatePrivateDirectory(parent) != nil {
+		return errWorkerTransportUnresolved
+	}
+	dir := b.transportSessionDir()
+	if err := os.MkdirAll(dir, 0700); err != nil {
+		return err
+	}
+	sequence, err := b.nextTransportSession()
+	if err != nil {
+		return err
+	}
+	if sequence > 128 {
+		return errors.New("ci.worker_transport_session_limit")
+	}
+	identity, err := processidentity.Observe(os.Getpid())
+	if err != nil || identity.UID != uint32(os.Geteuid()) {
+		return errWorkerTransportUnresolved
+	}
+	purpose := "worker-admission"
+	if b.next != nil {
+		purpose = "paused-registration"
+	}
+	session := workerTransportSession{Schema: "zeo.worker-transport-session/v1", Root: b.s.Root, CustodyID: owner.CustodyID, PolicyDigest: Digest(b.p), Sequence: sequence, Purpose: purpose, Process: identity}
+	path := filepath.Join(dir, fmt.Sprintf("%04d.json", sequence))
+	if err := writeBlob(path, mustWorkerJSON(session)); err != nil {
+		return err
+	}
+	// Retain the new directory entry before any SSH child can start.
+	f, err := os.Open(parent)
+	if err != nil {
+		return err
+	}
+	err = f.Sync()
+	closeErr := f.Close()
+	if err != nil || closeErr != nil {
+		return errWorkerTransportUnresolved
+	}
+	var readback workerTransportSession
+	if readAuthority(path, &readback) != nil || readback != session || processidentity.Verify(identity) != nil {
+		return errWorkerTransportUnresolved
+	}
+	b.transportSession = &session
+	return nil
+}
+
+// Called only after stopped-service and provider quiescence. Only this backend's
+// retained session may complete; an observer cannot adopt a crashed session.
+func (b *hostWorker) finishTransportSession(ctx context.Context) error {
+	if b.transportSession == nil {
+		return nil
+	}
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return err
+	}
+	session := *b.transportSession
+	if processidentity.Verify(session.Process) != nil {
+		return errWorkerTransportUnresolved
+	}
+	b.mu.Lock()
+	listener, connections := b.listener, len(b.connections)
+	workerDone, controlDone := b.tunnelDone, b.controlDone
+	b.mu.Unlock()
+	if listener != nil || connections != 0 {
+		return errWorkerTransportUnresolved
+	}
+	for _, done := range []chan error{workerDone, controlDone} {
+		if done != nil {
+			select {
+			case <-done:
+			case <-ctx.Done():
+				return ctx.Err()
+			}
+		}
+	}
+	path := filepath.Join(b.transportSessionDir(), fmt.Sprintf("%04d.json", session.Sequence))
+	var retained workerTransportSession
+	if readAuthority(path, &retained) != nil || retained != session {
+		return errWorkerTransportUnresolved
+	}
+	children, err := transportChildrenDigest(b.transportSessionDir(), session)
+	if err != nil {
+		return err
+	}
+	closed := workerTransportClosed{Schema: "zeo.worker-transport-closed/v1", SessionDigest: Digest(session), ChildrenDigest: children, Basis: "owned-wait-and-quiescence"}
+	if err := writeBlob(path+".closed", mustWorkerJSON(closed)); err != nil {
+		return err
+	}
+	b.transportSession = nil
+	return nil
+}
+
+func (b *hostWorker) requireClosedTransportSessions() error {
+	if b.owner().Schema != "zeo.worker-admission-owner/v2" {
+		return nil
+	}
+	if _, err := os.Lstat(b.transportSessionDir()); errors.Is(err, os.ErrNotExist) {
+		return nil
+	} else if err != nil {
+		return errWorkerTransportUnresolved
+	}
+	_, err := b.nextTransportSession()
+	return err
+}
diff --git a/internal/localci/worker_transport_session_test.go b/internal/localci/worker_transport_session_test.go
new file mode 100644
index 00000000..630d9a12
--- /dev/null
+++ b/internal/localci/worker_transport_session_test.go
@@ -0,0 +1,89 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"testing"
+)
+
+func TestWorkerTransportIntentRefusesReplayAndOwnershipRelease(t *testing.T) {
+	s, p, _ := transitionFixture(t, t.TempDir())
+	b := &hostWorker{s: s, p: p}
+	release, err := b.reserve(func() error { return nil })
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer func() {
+		if release != nil {
+			release()
+		}
+	}()
+	ctx := context.Background()
+	if err := b.Claim(ctx); err != nil {
+		t.Fatal(err)
+	}
+	owner := b.owner()
+	// Exercise intent persistence without starting an SSH child. A crash at
+	// this boundary must still consume the session; absence is not closure.
+	if err := b.beginTransportSession(ctx); err != nil {
+		t.Fatal(err)
+	}
+	if err := b.ReleaseOwnership(ctx); !errors.Is(err, errWorkerTransportUnresolved) {
+		t.Fatal("unfinished transport allowed owner release", err)
+	}
+	release()
+	release = nil
+	restarted := &hostWorker{s: s, p: p}
+	if prior, err := restarted.PriorOwnership(ctx); err != nil || !prior {
+		t.Fatal("lost retained claim", err)
+	}
+	release, err = restarted.reserve(func() error { return nil })
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := restarted.OpenTransport(ctx, func(context.Context) error { t.Error("replay reached transport check"); return nil }); !errors.Is(err, errWorkerTransportUnresolved) {
+		t.Fatal("restarted backend attempted another transport", err)
+	}
+	if ownerOf(t, b.ownerPath()) != owner {
+		t.Fatal("refusal changed custody")
+	}
+}
+
+func TestWorkerTransportSessionClosureAndMalformedTerminal(t *testing.T) {
+	s, p, _ := transitionFixture(t, t.TempDir())
+	b := &hostWorker{s: s, p: p}
+	release, err := b.reserve(func() error { return nil })
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer release()
+	ctx := context.Background()
+	if err := b.Claim(ctx); err != nil {
+		t.Fatal(err)
+	}
+	if err := b.beginTransportSession(ctx); err != nil {
+		t.Fatal(err)
+	}
+	// These are ledger boundary fixtures only. Production calls finish only
+	// after Quiescent; this does not simulate an actual idle guest/provider.
+	if err := b.finishTransportSession(ctx); err != nil {
+		t.Fatal(err)
+	}
+	if err := b.beginTransportSession(ctx); err != nil || b.transportSession.Sequence != 2 {
+		t.Fatal("closed session did not admit next sequence", err)
+	}
+	if err := b.finishTransportSession(ctx); err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(filepath.Join(b.transportSessionDir(), "0002.json.closed"), []byte("{"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if err := b.beginTransportSession(ctx); !errors.Is(err, errWorkerTransportUnresolved) {
+		t.Fatal("partial closure admitted another session", err)
+	}
+	if err := b.ReleaseOwnership(ctx); !errors.Is(err, errWorkerTransportUnresolved) {
+		t.Fatal("partial closure released ownership", err)
+	}
+}
```
