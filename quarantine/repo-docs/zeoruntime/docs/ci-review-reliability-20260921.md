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

Prepared #719 publication rendering now constructs a deterministic effect intent
from the complete validated informational artifact. Exact head/base/role/result/
coverage/digest precede an escaped JSON payload. Model Markdown/HTML remains data;
invalid artifacts and comments beyond the effect body's bound refuse rather than
silently dropping findings. This renderer performs no I/O and grants no publication
authority. Its caller must still load canonical retained journal evidence and
installed publisher policy. Production coordinator/publisher wiring and GitHub
provider qualification remain open. Prepared data-fence/digest/determinism/invalid-
PASS/oversize fixtures are UNRUN; only gofmt/diff-check was performed.

Prepared publication material readback now requires an already RECORDED review
for the exact selected lifecycle job/outbox, grant-bound attempt/source and
organization journal record. It returns the full artifact plus job/organization/
record/attempt/result lineage without private paths. It rechecks selected state,
grant and delivery readback; pending, missing or changed evidence refuses.
Historical material remains readable after actor revocation, conferring no new
publication authority. Lifecycle result digest binds indented canonical bytes
with trailing newline; the artifact's compact semantic digest is a distinct
identity and must not be compared interchangeably. The existing delivery fixture
now prepares pending refusal, exact lineage, historical readback and missing-record
refusal assertions. UNRUN. The installed publisher policy, GitHub provider and
coordinator publication wiring remain outstanding; this method is read-only.

Prepared installed delivery policy now has optional review_publication scope:
organization, exact review-policy digest, bounded unique reviewer roles and exact
publisher user. Repository/App come from the enclosing policy. Omitted scope
confers no review-comment permission and preserves prior policy serialization.
PrepareReviewPublication rereads unexpired/unrevoked installed policy, refuses
scope/App-identity mismatch, and renders an intent binding its complete digest.
This preparation reads no credentials and sends no requests; the future executor
must revalidate authority and source at its live boundary. Canonical lifecycle
material must be supplied by the trusted bridge. No policy was installed live.
Prepared fixtures cover opt-in omission, organization/repository/policy/role/App
mismatch, revocation/expiry and duplicate/invalid roles. UNRUN; gofmt/diffcheck only.

Prepared PublishReviewWithPolicy combines installed-scope preparation with the
existing publication effect journal. It accepts canonical findings, not an arbitrary
comment body or caller publisher IDs. Its provider wrapper revalidates the exact
installed policy/intent before each provider operation; Create additionally reads
current source again and rechecks policy immediately before POST. Persisted auth/
scope holds are consulted before any wrapped provider call. Provider construction
must remain inert, including credential acquisition. This narrows local races;
it does not promise an atomic transaction with remote source/policy changes.
Prepared fixtures cover final-source-time revocation, source movement, success,
auth hold without provider retry, and lost reply reconciliation without repost.
UNRUN. Actual GitHub provider, canonical lifecycle bridge/coordinator wiring,
credential scope and independent qualification remain outstanding.

Prepared coordinator-owned publishRecordedReview now connects canonical lifecycle
material readback to installed-policy publication. It exposes no actor command,
accepts job/policy identity rather than actor-rendered findings, refuses missing
lifecycle/stopping coordinator, and rechecks the entire material before every
underlying provider operation. Outer delivery checks still bind exact request,
policy and source; provider methods must acquire credentials lazily after those
checks and persisted holds. Prepared boundary fixtures verify all four methods
refuse changed material and missing lifecycle reaches no provider. UNRUN. This
bridge is not scheduled yet: production inert GitHub provider, bounded sweep,
status projection, credential-scope validation and qualification remain open.

Prepared GitHub review-comment decoder now projects duplicate-safe bounded JSON,
requires positive comment IDs, a present bounded body and exact public API issue
URL for the admitted repository/PR. Extra provider metadata is permitted; malformed
or nonpositive explicit author/App IDs refuse. Null user or App attribution remains
zero/unknown, never filled from configured publisher identity. Thus the existing
exact effect matcher cannot accept unattributed evidence as publisher-authentic.
Prepared exact/null/foreign-source/spoof-origin/negative/missing/duplicate fixtures
are UNRUN. This is a decoder component, not completed HTTP provider integration.

API evidence consulted: https://docs.github.com/en/rest/issues/comments and GitHub's
https://github.com/github/rest-api-description/blob/main/descriptions/api.github.com/api.github.com.json
components.schemas.issue-comment (performed_via_github_app references nullable-
integration; user references nullable-simple-user). Official schema downloaded to
the overnight evidence directory as github-openapi-review-provider.json. Endpoint
permissions permit pull_requests write for PR issue comments; actual token scope,
lazy acquisition, request limits/pagination/source readback still require coding
and qualification. No credentials were read or live comment requests sent.

Prepared review GitHub HTTP transport now constructs inertly, invokes its token
callback at most once, verifies exact single-repository pull_requests:write scope,
and refuses expiry/failed acquisition/auth responses without refreshing. Allowed
routes are limited to the admitted PR read, its paginated comments, numeric comment
reads and comment creation. Production client disables proxies/redirects; requests
have 15-second bounds, response bodies 2MiB bounds and an episode has 64-request/
16MiB bounds. Non-success/partial/transport outcomes are fixed diagnostics, without
response bodies or credentials; no application-level retries occur. 401/403 and
429 latch a hold within the object. Effect-journal durability remains the outer
executor's responsibility. Prepared fake-transport fixtures cover inert creation,
foreign route, broad scope, auth hold, lost response, redirect and oversize; UNRUN.

This is not the finished provider. Production lazy token callback, list completeness,
comment/source methods and sweep remain unwired. In particular ComparisonBaseSHA
must retain its admitted comparison semantics; it must not silently be equated
with a moving GitHub base tip. Resolve that source-freshness contract before
implementing Current. No candidate execution, credentials or live requests ran.

Source audit located the earlier GitHubReviewComments adapter (pre-existing commit
95bcbf87 lineage) with Find/Create/Read and injected comparison-base observation.
NewLazyGitHubReviewComments now integrates the bounded lazy transport with that
adapter, rather than adding duplicate provider methods. Lazy mode permits at most
20 fixed pages, retains duplicate/comment-identity checks, and refuses short pages
advertising successors. It never follows provider-controlled pagination URLs.
Both adapter paths now use duplicate-safe DecodeProjection. Lazy comment readback
uses the strict exact-PR decoder; missing bodies/nonpositive explicit App IDs refuse.
Prepared effect-journal integration fixtures cover success, post-retention lost
reply, auth hold and one acquisition/one POST. UNRUN. Production token callback,
canonical source observer and coordinator sweep remain unwired and unqualified.

Prepared pagination hardening replaces literal rel="next" matching with bounded
Link parsing. Quoted/unquoted relations, mixed-case relation names and multi-value
relations expose advertised successors. Duplicate/unknown relations, malformed
parameters, foreign origin/PR, unexpected queries, skipped next pages and advertised
pages beyond the bound refuse. The adapter still requests only fixed local page
URLs and refuses a short page advertising next; previous/first links on a final
page are accepted. Full pages without next still require the next fixed-page read.
Prepared parser and HTTP short-unquoted-next fixtures are UNRUN; gofmt/diffcheck
only. Pagination checks cannot provide an atomic snapshot of concurrently edited
GitHub comments; exact fresh readback and uniqueness checks remain necessary.

Prepared NewPolicyGitHubReviewComments now supplies the production lazy Keychain/
installation-token callback, still requiring an explicit canonical source observer.
Construction reads installed scope only. First permitted HTTP access rechecks the
exact intent/policy, requests only the single repository's pull_requests:write
permission through a no-proxy/no-redirect bounded exchanger, then rechecks policy
and exact returned scope before returning the token. A revocation or replacement
during exchange discards the token for comment use. No credential refresh occurs;
callback scope/auth failures latch the transport. The outer effect journal and
policy/material wrappers remain mandatory before provider methods. Prepared
allowed/revoked-before/revoked-during/broad-token fixtures are UNRUN. This is source
wiring, not authorization to access live credentials or activate publication.
Canonical source freshness and the bounded coordinator sweep remain outstanding.

Review source contract audit: organization.ReadReviewRequest binds the immutable
request digest and both explicit source baselines; it does not declare comparison
base equal to a moving provider branch tip. Prepared ObservePullRequestSource now
reads the admitted PR through the same lazy bounded transport and projects exact
repository/number/API URL, head, target tip, target branch and open/closed/merged
facts. Missing merge state, malformed identities or open+merged contradiction
refuse. Closed/merged facts remain observable rather than being misreported as
source-current. TargetTipSHA deliberately remains distinct from ComparisonBaseSHA.
Prepared source fixtures are UNRUN; gofmt/diffcheck only. The source eligibility
predicate must combine independent current review admission with these provider
facts; this projection alone neither grants publication nor finishes Current.

Prepared canonical source eligibility now reads the latest authority-sensitive
organization session/attempt for the selected job, verifies its exact admitted
review request and both revisions, and repeats journal/material reads. A later
session/attempt is not current. Historical bytes alone do not supply this fact.
Worker grant revocation does not erase retained source or require another model
run; separate installed publisher scope still controls external effects.

Coordinator publishRecordedReviewWithPolicy now constructs the production lazy
provider and source observer: canonical source must be current before and after
provider readback; PR repository/number/head and configured target branch must
match, and PR must be open/unmerged. TargetTipSHA is not substituted for the
explicitly admitted comparison revision. This is current informational review of
that selected source view, not target-tip integration/CI/merge approval. Closing
the transaction clears its retained token and idle connections. The method is not
scheduled yet; bounded discovery/sweep/status and end-to-end qualification remain.
Prepared canonical comparison/worker-revocation and provider head/retarget/closed/
merged/foreign-source predicates are UNRUN. gofmt/diffcheck only; no live calls.

Prepared publication-source fixture now supersedes the selected review through
organization.BeginReviewAttempt with an explicit next generation and Supersedes
link. It checks the old attempt becomes non-current while its exact recorded
material remains readable, and that corrupting the later scratch attempt refuses
observation instead of falling back to the older record. This exercises the real
journal writer/reader boundary in fixture source, not synthesized successful
provider facts or an additional model call. UNRUN; gofmt/diffcheck only.

Prepared InspectReviewPublication provides a no-provider/no-directory/no-lock
projection of one exact rendered intent. Repeated private evidence reads distinguish
NOT_RECORDED, INTENT_RECORDED, HELD, OBSERVED_HISTORICAL and UNKNOWN. Acknowledgement
validation is shared with live reconciliation; damaged/orphaned/mismatched receipt
or intent is not accepted. Any retained auth-hold entry prevents eligibility even
if its body is damaged. Historical acknowledgement does not assert current source,
comment existence today or new write permission. Prepared absence/no-mutation,
intent/lost-reply, receipt, auth and corrupt-ack fixtures are UNRUN; gofmt/diffcheck
only. This prepares bounded sweep decisions; the sweep is still outstanding.

Prepared sweep publisher selection now uses a complete inventory bounded at 256
installed policy IDs. Revoked/expired entries are excluded; unreadable or invalid
entries refuse the inventory. Selection requires exactly one matching explicit
organization/repository/review-policy/role scope; overlaps refuse independent of
order. Review-scoped policies now require numeric App ID equal to their expected
integration ID at installation validation. Shared scope matching keeps preparation
and selection aligned. Selection is not a transferable authority lease; effects
still reread installed policy. Prepared inventory/revocation/ambiguity/order/scope/
invalid-identity/bound fixtures are UNRUN. gofmt/diffcheck only; no live installs.

Prepared automatic publication now has an explicit optional sweep policy (interval
60–3600s, timeout1–300s, lifetime attempts1–16). Omission grants no automatic sweep
permission. ReserveReviewPublicationAttempt serializes a bounded durable attempt
history before returning READY. Restart observes cooldown/exhaustion; partial,
noncontiguous, changed-intent or regressed-clock evidence holds rather than resets.
A replacement publisher policy cannot silently get a new budget for the same effect.
Each consumed attempt includes uncertainty/crash, not just successful provider
calls. The effect directory chain is now synced before any effect intent, closing
an ancestor-entry durability gap in the shared preparation routine. Prepared
restart/cooldown/exhaustion/replacement/partial-record fixtures are UNRUN. This
prepares scheduling; the coordinator sweep is not yet wired or activated.

### Coordinator publication sweep prepared (after 49c7739d)

The coordinator now owns one review-publication loop. Installed review scopes
must explicitly opt into Sweep; ordinary publisher policies grant no automatic
attempts. Each pass has a five-minute deadline, reads at most 4096 jobs, rotates
through 32 selected-result candidates, and permits at most four reserved provider
attempts. Per-policy timeout, cooldown and lifetime attempt limits remain durable.
The cursor advances past deferred jobs and is only a fairness hint, not authority.

Canonical recorded material and current organization source must be readable.
Only NOT_RECORDED publication evidence is automatically eligible: retained
intents without receipts, historical receipts, auth holds and unknown records
remain available for explicit reconciliation rather than automatic retries.
Before provider access the production bridge requires the exact intent whose
budget was reserved, and rechecks unique publisher selection before each method.
Policy replacement or newly ambiguous scopes cannot reuse the reservation.
Provider error bodies and credentials are excluded from attempt logs.

Prepared rotation, removed-cursor and oversized-inventory fixtures are UNRUN.
Installed gofmt and git diff --check pass. Compilation, runtime integration,
restart/concurrency/credential fault qualification and operator status projection
remain outstanding. No policy was installed, service activated or provider called.

### Read-only operator publication facts prepared (after d16d25f8)

Recorded review deliveries now contribute a separate REVIEW_PUBLICATION fact to
Architect/operator observation. Facts bind the selected job/attempt/work record,
repository/PR/head/comparison revision, lifecycle result and artifact digests,
publisher policy and retained effect identity. Receipt IDs are explicitly
historical; provider freshness is always not_observed. No current-source or
provider existence claim follows from disk readback. Missing/ambiguous publisher
scope is UNKNOWN, not evidence of no historical publication. Scope omission is
shown as automatic_publication=not_authorized, separately from effect state.

This uses the existing bounded review delivery projection and one publisher
inventory per observation, with no provider construction, credentials, directory
creation, attempt reservation or journal mutation. Installed gofmt/diff checks
pass; candidate compilation and behavior tests remain UNRUN. Budget cooldown,
exhaustion and held budget evidence still need a read-only projection. Historical
inspection after policy revocation remains conservatively UNKNOWN rather than
reconstructing authority from old policy material.

### Read-only publication budget observation prepared (after 7f1fc4d2)

InspectReviewPublicationBudget reports AVAILABLE, COOLDOWN, EXHAUSTED,
NOT_AUTHORIZED or UNKNOWN without locks, directory creation, reservations,
credentials or provider calls. AVAILABLE describes disk budget evidence only;
it never grants publication permission. Known attempt counts/limits are explicit
pointers; unknown evidence omits counts rather than presenting zero. Cooldown
includes the next-attempt timestamp. Two complete record snapshots and repeated
installed-policy identity checks refuse observed changes.

Reservation and inspection now share one strict 16-slot reader, including private
ancestor checks, complete bounded directory inventory, contiguous sequence,
exact intent digest and increasing timestamps. Operator REVIEW_PUBLICATION facts
include the separate budget state/count/limit/deadline without replacing retained
effect state or claiming current provider freshness. This supersedes the earlier
policy-opt-in-only visibility label.

Prepared fixture assertions cover repeated non-consuming reads, absent effect
directory remaining absent, restart cooldown, available/exhausted counts, changed
policy identity and damaged evidence retaining UNKNOWN with no invented count or
repair. All behavioral fixtures remain UNRUN. Installed gofmt and diff-check pass.
End-to-end operator/production qualification and explicit reconciliation remain
outstanding; no candidate execution or live activation occurred.

### Reconciliation-only publication boundary prepared (after 06f0f128)

DeliveryEffectStore.ReconcileReview and the current-policy-fenced
ReconcileReviewWithPolicy now provide a separate reconciliation-only path.
Under the existing cross-process effect lock, an exact retained publication
intent is mandatory before any provider call. Missing intent cannot be rebuilt;
absent provider evidence remains unknown and can never call Create. Existing
lookup/independent read/uniqueness/source readback and immutable acknowledgement
logic is shared with publication. Historical superseded effects remain evidence.

This operation may create local lock/directories or acknowledgement/auth-hold
records; it is not a disk-only inspection. It cannot clear auth holds, refresh
credentials, restart a model, or create comments. It is not yet exposed as an
actor/operator command or automatically scheduled. Explicit bounded command
admission and end-to-end qualification remain outstanding.

Prepared fixtures cover missing intent with zero provider calls, one lost write
reply reconciled without another POST, absent evidence staying unknown, durable
auth hold preventing subsequent reads, and superseded historical receipt retention.
Fixtures are UNRUN; installed gofmt and diff-check pass. No candidate execution
or live provider operation occurred.

### Coordinator reconciliation bridge prepared (after 791c721c)

The production coordinator now has a separately selected reconciliation path
through the same lazy provider, exact reserved-intent/unique-policy checks and
canonical material fence. It delegates to ReconcileReviewWithPolicy, preserving
the executor's no-Create guarantee. The automatic sweep still selects publication
only and skips retained intent-only effects. The caller remains responsible for
explicit operation admission and durable attempt reservation; this helper is not
an actor or gateway command.

Gateway inspection confirms enrolled-device capabilities and durable operation
identity already exist. A forthcoming command must bind exact selected job,
organization/project scope, publisher policy and intent; reserve within existing
budget; handle replay/uncertain operation state without resetting attempts; and
retain bounded provider lifetime and device revocation checks. No gateway method
or enrollment permission has been added by this bridge change. Missing lifecycle
fixture now covers both modes; all behavioral tests remain UNRUN. Formatting and
whitespace checks pass, with no candidate execution or live provider operation.

### Explicit operator reconciliation command prepared (after 093dd4a0)

The operator gateway now admits review.reconcile only for a separately enrolled
review-reconcile capability. Existing read/operate/decide/submit permissions do
not grant it. Parameters bind scope, job_id, policy_id and intent_digest; the
publication fact exposes that exact digest. Canonical recorded material and the
matching endpoint generation must belong to the device's organization/project
scope. Only retained intent or historical receipt evidence is eligible.

The gateway's existing operation journal owns idempotency. Completed replay uses
the saved receipt; an interrupted reserved operation returns an interruption
error without another provider call. A fresh explicit operation still consumes
the existing immutable lifetime budget under an installed Sweep policy. No budget
reset, auth-hold clearing or model restart is supplied. The provider phase uses
the lesser of policy timeout, 30 seconds and device expiry. Device revocation
serializes with the existing gateway transaction lock; this may delay revocation
until the bounded call releases that lock. Publisher-policy checks continue at
each provider method. Reconciliation cannot create a comment.

Prepared gateway fixtures cover dedicated-capability admission, denial for
ordinary/operate devices, completed receipt replay and changed-operation conflict.
They are UNRUN. Formatting/diff checks pass. Authenticated socket end-to-end,
expiry/revocation/interruption faults, CLI affordance and runtime qualification
remain outstanding. No device enrollment, live command or provider call occurred.

### Reconciliation CLI contract and safe error projection prepared

The existing operator request CLI already carries the new method. The candidate
procedure in operator-review-reconciliation-719.md supplies exact request and
operation.get shapes, stable operation identity, explicit capability/scope,
budget/replay limits and the historical-evidence distinction. No command ran.
Reconciliation errors now map to fixed operator-prefixed codes so the gateway
retains useful uncertainty/auth/scope/rate/interruption distinctions without
exposing provider diagnostics. Prepared error-projection fixtures are UNRUN;
gofmt/diff-check pass. This does not complete socket or live qualification.

### Socket admission and interrupted-operation fixture prepared

A new service fixture drives review.reconcile through the actual local API socket
and operator gateway. It checks ordinary-capability denial, explicit-capability
refusal when canonical material is absent, a durably reserved operation after an
injected backend unwind, completed interruption receipt through operation.get,
revoked-device replay refusal, and no publication effect-directory creation.
The unwind is deliberately not described as process-death qualification.

The fixture uses isolated scratch state and no provider. It is UNRUN under the
candidate-execution restriction. Installed gofmt and diff-check pass. Successful
canonical review/provider integration, true process death, expiry during a call,
concurrent revocation and the full qualification gate remain outstanding.

### Policy/adapter/effect integration fixture prepared

The new delivery fixture joins installed review scope, lazy policy-bound token
exchange, the production GitHub comment adapter/strict HTTP decoder, exact body
rendering and the durable effect journal. A deterministic RoundTripper simulates
normal success and an accepted POST whose response is lost. The lost-response
case constructs a new provider instance and invokes reconciliation-only execution,
requiring one total POST, independent comment GET, fresh list uniqueness and an
OBSERVED_HISTORICAL disk receipt. It also checks one exchange per used provider
instance and zero credential access at construction.

This fixture is UNRUN. It injects source-current observation and token exchange;
it does not qualify canonical lifecycle selection, Keychain, real GitHub, the
full coordinator, or true process interruption. Those remain explicit gaps.
Installed gofmt and diff-check pass. No production injection API was added and
no candidate/provider operation ran.

### Budget directory allocation bound corrected

The shared budget reader previously called os.ReadDir before enforcing its
64-entry limit. It now opens a non-followed directory descriptor and requests at
most 65 entries, refusing overflow without accepting a partial inventory. Private
path and inode identity checks surround the descriptor read; non-directory or
symlink replacement is refused. This closes an allocation-bound gap in both
reservation and operator observation, without claiming an atomic filesystem view.

Prepared fixtures cover the 64-entry boundary, 65-entry refusal and symlink
refusal. They are UNRUN. Installed gofmt and diff-check pass; no candidate
execution or live operations occurred. Full integration/qualification remains open.

### Exact target-movement diagnostics prepared

The observed PR132 operational gap was an old passing report beside a
ci.github_source_observation_changed hold with no revision pair. Discovery now
returns a typed error whose message remains the same fixed code, with validated
before/after target SHAs and observation time. Tick retains that structured data
in the hold and returns it in its report; the previous persisted candidate report
is preserved. Read-only lifecycle projection exposes the hold's source_change
separately from historical candidate rows. Legacy holds omit it and remain valid;
no old revisions are reconstructed. Projection refuses invalid/equal revisions,
future timestamps or a source_change attached to a different hold reason.

Prepared discovery/projection assertions cover exact movement, legacy hold
compatibility, history retention and malformed diagnostic refusal. Tests remain
UNRUN. Formatting/diff checks pass. No live hold/report was edited, and no
controller retry or App publication occurred. Current PR132 attestation remains
missing; this improves future diagnosis without claiming its operational closure.

### Persisted source-change report semantics tightened

Although the controller preserves its previous report file on discovery failure,
a caller can retain the returned report. Projection now validates that optional
source_change evidence too: valid distinct revisions, observation at/after report
start and not in the future, and no processed candidates. Such a report projects
BLOCKED with the stale-source diagnostic, never a successful observation. Local
freshness uses the diagnostic observation timestamp. Prepared five-case report
fixtures are UNRUN; installed gofmt and diff-check pass.

CLI server status already consumes ReadServerLifecycleProjection. No direct
service/Architect consumer was found in this source search. Exposing a dedicated
controller root to an organization-scoped UI needs explicit trusted root/scope
mapping; no arbitrary runtime root was added to a request. That UI integration
remains open alongside qualification and current-head App attestation.

### Scoped controller facts wired in source

Daemon run now accepts paired --ci-observations and --ci-observations-sha256
startup options for a private digest-pinned JSON array. Entries contain id,
scope:{organization,project}, runtime_root and policy_id. The loader accepts at
most128 entries, rejects duplicate IDs/source-policy pairs, requires absolute
clean roots, and adds no request-time root selector. Omission adds no mapping.
Other daemon verbs refuse these flags instead of silently discarding them.

Architect/operator facts consume each mapped local lifecycle projection only for
its configured organization. CI_CONTROLLER exposes retained state/freshness,
diagnostic safe action/next actor, and optional target-change SHAs. Separate
CI_CANDIDATE_HISTORY rows retain exact head/base/request references alongside the
controller state and explicit unobserved provider freshness. Private root paths
are not projected. Unavailable evidence produces UNKNOWN. Local report decoding
now also enforces26 candidates (the installed25 maximum plus main).

Prepared fixture checks pinned config, foreign-org exclusion, a held controller
beside historical PASS, no path disclosure, unchanged report/hold bytes and
changed-config refusal. Tests remain UNRUN; gofmt/diff-check pass. No live mapping
was installed or service started. Native rendering/interaction and live scope
qualification remain outstanding; these facts grant no retry or publication.

### Controller observation binds policy and evidence generation

Observation mappings now additionally require policy_digest, the lowercase
64-hex localci digest of the installed ServerLifecyclePolicy. The pinned reader
validates private policy storage and exact policy identity, then repeats the
policy byte read after projection. Replacement or missing policy yields UNKNOWN
instead of exposing candidates under a stale organization label.

New controller reports and holds retain policy_digest from validated installed
policy. Scoped projection requires both report/hold evidence, when present, to
carry that same digest; differing generations cannot be combined. A newly admitted
mapping pin cannot relabel an older report. The ordinary local CLI still reads
legacy records without a digest as historical evidence, while externally scoped
observation refuses them. No live legacy record is rewritten or attributed.

Prepared mapping fixture now includes policy storage and checks replacement both
before and after changing the expected pin. Tests remain UNRUN; formatting and
diff checks pass. Mapping example in the prior section is superseded by this
required policy_digest field. No live configuration or controller execution ran.

### Enrolled project observation gateway prepared

The native client uses OperatorGateway, while architect.observe is a separate
local-peer path. New runtime.observe uses existing enrolled read capability and
requires params.scope:{organization,project}. It returns observed_at, only that
project's retained facts, and a bounded generic evidence-gap indication. It does
not return organization-wide seats/bindings, unscoped facts, arbitrary roots or
other projects' gap details. More than512 matching facts refuses the observation
instead of silently truncating it. No execution/retry operation is invoked.

Existing socket fixture now prepares same-scope read and foreign-scope denial
assertions. Tests remain UNRUN; installed gofmt/diff-check pass. Native view/model
integration still remains to be implemented. Native-macos-delight skill and its
Apple reference notes were read; real-window verification remains unavailable
under the independent candidate-execution restriction, not a new skill approval.

### Native observation model and scope contract prepared

OperatorRuntimeObservation/OperatorRuntimeFact now preserve the gateway's retained
facts, evidence, dependencies, timestamps and next-action metadata. The gateway
extension sends the existing OperatorScope wire shape: organization_id/project_id.
It rejects wrong response scope, foreign-project facts, duplicate identities,
invalid timestamps and oversized collections. The model adds no action execution
or automatic retry. The native shell source glob includes the file, and the
explicit client test target now includes it too.

Corrected the reconciliation request example: earlier prose/examples using
scope:{organization,project} were inaccurate; all actual operator.Scope JSON uses
scope:{organization_id,project_id}, including CI observation mapping entries.
Go fixtures used the typed struct and did not have that wire-format mistake.

Prepared native model assertions cover retained HELD/next actor, duplicate facts
and foreign scope. They are UNRUN. Diff-check passes. No Swift compilation,
behavioral or actual-window verification ran. The native view/state integration
remains unfinished; this is not a completed interface or live qualification.

### Native project runtime status sheet prepared

The selected enrolled project now has a Runtime status button that captures its
scope before opening a native sheet. The sheet performs one asynchronous retained
observation and supports explicit Refresh and Done/Esc. It displays readback time,
controller/review states, expandable exact evidence and next actor/action as text.
It does not turn diagnostic actions into commands or color historical PASS as a
new approval. Empty, disconnected, loading and failed-refresh states are explicit;
a failed refresh keeps the earlier readback labeled as such.

Changing selected project or connection dismisses the scope-bound sheet. A request
generation plus task-cancellation check discards late results after dismissal.
Networking remains in the existing detached gateway transport, outside view body
construction. Synthetic review scenarios cannot open a live observation. The
production shell source glob includes both new model and view files.

Diff-check passes. No Swift compilation, behavior tests, pointer/keyboard tests,
actual-window capture or appearance/accessibility verification ran. These remain
required by native-macos-delight's verification workflow and blocked by the
separate candidate-execution restriction; this source is PREPARED, not a verified
interface. Next qualification must exercise scope/connection changes during a
slow reply, refresh failure preserving history, disclosure selection/copy, Esc,
keyboard traversal and empty/held/historical states in the real window.

### Native observation edge cases corrected

Standing recovery facts now omit as_of when no recovery clock has been observed,
instead of serializing year-one time that the native timestamp validator correctly
rejects. Unknown observation time remains unknown. The status sheet resets its
loading flag as well as request generation on disappearance, allowing a retained
view instance to refresh after reappearance while still discarding old results.
Expanded facts now show owner and dependency references alongside evidence.

Installed gofmt for the Go change and diff-check pass. No candidate compilation,
Swift behavior tests or real-window verification ran. These corrections do not
establish visual/interaction qualification or complete either issue.

### Native observation request state is shared with fixtures

The sheet now uses OperatorRuntimeReadState for request identity, loading,
completion, failure and cancellation. Only the active request can change state;
late completion, failure or deferred cleanup cannot cancel a newer read. A failed
same-scope refresh retains labeled history. Beginning another scope clears the
old observation, and completion revalidates the response against the scope
captured at admission. The view retains task-cancellation checks.

Prepared client fixtures exercise duplicate begin, dismissal/reopen, old response
and cleanup arriving during a new request, current completion, failed refresh and
foreign response refusal without retaining another scope's data. Tests are UNRUN;
diff-check passes. This provides reviewable state coverage, not actual-window or
behavioral qualification. No native app or candidate executable ran.

### Native history is bound to connection identity

The status sheet now captures both scope and connection when opened, with a new
presentation UUID each time. Parent selection/connection changes still dismiss
it, but the live view no longer reads a replacement connection from mutable store
state. OperatorRuntimeReadState compares the complete OperatorConnection value
before retaining earlier observations; a different server, device or transport
configuration clears same-name project history before requesting new evidence.

Prepared client assertions cover identical scope names on two runtimes and a
failed read after switching, which must stay unavailable rather than display the
first runtime's history. Fixtures remain UNRUN; diff-check passes. No native
window or candidate executable ran. Live interaction qualification remains open.

### Gateway observation response limits align with native validation

The runtime.observe service now validates scoped fact identity, duplicates,
collection bounds and optional timestamps before returning data. Unknown clocks
must be omitted. Identity separators that would collide in native view IDs are
refused. Each fact's raw text is bounded before JSON allocation; accumulated
encoded facts and the final response must fit768KiB, leaving gateway frame space.
Evidence is never truncated to force a successful response.

Prepared fixtures cover duplicate/foreign facts, zero/invalid time, separator
collision, collection and text overflow, and HTML-escaped JSON expanding a small
raw payload beyond the response budget. Tests remain UNRUN; installed gofmt and
diff-check pass. Full native/gateway integration and live qualification remain open.

The #717 release path now retains a separate immutable post-unlink receipt after
syncing the owner directory, bound to its pre-removal record. Read-only inspection
exposes historical release completion independently from current owner presence;
unknown outcomes are not reconstructed. This is not a RECONCILED receipt or new
worker admission authority. See worker-custody-recovery-717.md for the remaining
crash window and prepared, not yet executed, fixtures.

First delegated zeoci qualification (b5e520ca, request fcab6772ff3d5f12e4281c13429f04cebcfc4506425793e7109e7afc0e26c3d6)
returned a signed FAILED receipt. Targeted race packages authorityjson,
reviewartifact, inferenceadapter and service passed. Localci exposed that storage
probing preceded refusal of changed/ambiguous custody. The reservation now checks
custody before probing and repeats the same check under its flock. Delivery,
organization and lifecycle review fixtures also failed private-directory admission:
their pre-existing TempDir roots followed the process umask. Those test fixtures
now explicitly create the private root required by production; production
permissions validation remains strict. The full make verify stage was not reached.
These fixes require a fresh exact-head qualification and do not inherit coverage
from the failed request. The operator has now explicitly delegated existing-zeoci
qualification and receipt-bound publication; other reserved live acts remain outside
that delegation.

Second zeoci run (b7f7c586, request 2dce4cf8c47c59b3e37483f23d2a3737b22520339e4a4090b63292e7783545f6)
passed every targeted package except one stale lifecycle assertion. The shared
worker now recognizes review capability and rejects missing store/capacity as
ErrEvidenceAuthority; the old fixture still expected an unknown-capability error.
Updated that assertion and test name while retaining the separate map reader's
ErrEvidenceInvalid expectation. No production acceptance boundary was changed by
this correction. Full make verify still awaits the next exact-head run.

Third zeoci run (1467e56d, request a893d0e5dffd8a0c64afa4e25d8e657e8b266caabce09d9e4c2e50831dd6357c)
passed all eight targeted race packages and entered make verify. The full gate
exposed missing JSON schema properties for the new work-packet review admission/
disposition targets and attempt review input/request digest/generation/supersession.
The schemas now describe those fields, with strict nested objects, digest patterns,
bounded unique PR/target lists, and paired review input/generation requirements.
New contract fixtures check positive admission/input and reject missing fields,
malformed digests, unknown nested properties, duplicate PRs and excess generations;
nested Go field/schema parity is also asserted. Legacy JSON fixture coverage stays
in place. This correction requires a fresh exact-head gate.

Post-qualification source adds generation-bound worker reconciliation completion
and an explicit reconcile-finalize command. It can restore a missing final local
observation from a retained completed-release receipt, without repeating live
fencing or removing an owner. The owner-unlink-before-release-receipt crash window
remains UNKNOWN pending atomic owner retirement. This source is newer than the
qualified/published 5542a86e checkpoint and requires fresh qualification.

Worker v2 owner release now prepares atomic same-directory retirement using Linux
RENAME_NOREPLACE or Darwin RENAME_EXCL. Explicit finalization can recover the
release receipt from exact retained owner bytes after a rename-before-sync crash,
without inferring success from absence or repeating live fencing. Read-only
inspection exposes retirement separately from completion. New source requires
fresh Linux tests, Darwin cross-compilation and the full publication gate.
