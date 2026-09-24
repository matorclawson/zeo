# Issues 717 and 719 — overnight preparation checkpoint 7

Status: PREPARED / UNQUALIFIED. No completion, activation or SHIPPED claim.
Repository: rodriveracom/zero-employee
Local branch: codex/ci-review-reliability-20260921 (not pushed)
Source head: d082f5ae110545b6db9d37be45bc7c629d65a790
Exact patch baseline: 4afe021488c6f6b5bce1e9bc690c825ed0d5d6bb (checkpoint 6)

Prepared source connects organization projection locking to staged review
transactions; adds grant-bound input reading and explicit model/profile identity;
stages typed findings selection and private artifact readback; adds a runtime
admission hook inside the organization writer; implements selected-result delivery
and historical reconciliation; and composes capability-specific worker requests.

Review execute entry, per-generation authority and the durable journal authorizer
still refuse review execution. The coordinator is not wired to the new consumer.
No engine or model was run. Consumer fixtures explicitly seed post-selection
snapshots and do not establish job admission or end-to-end qualification.

Validation: gofmt/whitespace/static commit checks only. Candidate compilation,
behavioral and race fixtures, and full qualification remain UNRUN. No venue
borrowed/started, no source push, no activation. The old ed1e4b96 request does not
cover this source. Fresh exact-head qualification and named venue delegation
remain required under ruling 5754861521. No new elder ruling was present in the
latest issue readback before this checkpoint.

Remaining work includes review admission, independent recovery, generation-effect
fencing, coordinator routing and real qualification; C1 nondestructive custody
recovery; act9; current-head PR132 App attestation; the reserved operational acts;
and the full 717/719 orchestration/work-ledger program. Retained findings and
RECORDED delivery readbacks convey no approval, gate success or merge authority.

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

## Exact source patch since checkpoint 6

```diff
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index a7acc34..20ebf44 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -598,3 +598,146 @@ event after release. It remains unexecuted. Rotation's callers do not hold the
 custody lock when invoking TransitionEndpoint; their existing error paths still
 apply. Full review transaction/launch integration and contention qualification
 remain required before execution is enabled.
+
+The work-projection writer audit also found generic BeginAttempt and the session
+appends after OpenSession/HandoverSession outside the ownership fence. They now
+use the same locked append helper as occupancy. Review claims retain their
+existing direct append inside binding/ownership locks. Record-ID validation
+precedes lock creation. A prepared child-process fixture extends the occupancy
+case to generic attempts; both remain unexecuted.
+
+This closes those append paths to mid-commit projection changes while a future
+dependent transaction holds ownership. It does not make ownership claim plus
+session persistence crash-atomic or change historical admission semantics.
+Late session appends can still invalidate subsequent authority readbacks; they
+must not be silently treated as healthy current work. Full review transaction
+integration is still pending, and the dispatcher remains disabled.
+
+The shared transaction now freezes and hashes its input before entering a
+review-specific outer fence. That fence resolves the admitted pinned journal,
+captures exact binding/ownership heads, and holds binding then ownership through
+the existing atomic commit path. The inner path takes lifecycle admission then
+endpoint custody before invoking the authorizer. Grant/source/work/endpoint
+checks belong inside that authority check; preliminary snapshots grant nothing.
+Map transactions retain their existing path. Recovery/abort skip actor-journal
+locks while retaining the independent commit authorizer's checks.
+
+Prepared fixtures probe both organization file locks from the callback, reject
+a changed source before callback entry, and preserve cleanup callback refusal
+when no actor journal/grant exists. They remain unexecuted. The production
+authorizer still explicitly refuses review jobs, so this is staged transaction
+integration, not proof of successful review admission or execution. Real
+contention/expiry/revocation qualification and review launch, selection, delivery
+and independent recovery integration remain required before opening dispatch.
+
+The review input reader now resolves the exact retained request through its
+stored grant and pinned organization root. It checks capability, current grant
+lifetime/revocation, the organization/assignment/endpoint/generation tuple,
+request digest and execution profile, then current work/source authority and
+the returned request's exact digest/input. Failures expose a fixed authority
+error. Prepared fixtures cover changed descriptors, unsafe source permissions,
+revocation and unchanged execution accounting; they remain unexecuted.
+
+This is a read boundary, not job admission or permission to run a model. Like
+the existing map input reader, it can read bytes for an unadmitted descriptor;
+the worker must separately validate the durable job and reacquire current
+authority at launch/generation. No work lock persists after the reader returns.
+The production dispatcher remains closed pending the remaining integration.
+
+Review profiles now carry an explicit host-admitted `review_model_id`. It must
+match the canonical review input and is included in the profile digest alongside
+the pinned model bytes and resource/execution configuration. It is never inferred
+from the backend alias. Empty remains omitted for historical map profiles and
+grants no review authority. A review-named profile cannot match a map grant.
+The prepared review policy permits one greedy generation; the existing model
+allowlist, asset validation and resource checks remain separate requirements.
+
+Generation checks the name before durable intent. Prepared fixtures cover name
+absence/drift, changed model pin, profile/resource changes, multi-call/sampling
+refusal and legacy omission. The profile comparison fixture isolates grant
+matching and does not qualify its synthetic model digest. All fixtures remain
+unexecuted. Installing a real review profile requires a new exact digest, grant
+and qualification; no profile or model was activated by this source change.
+
+Prepared review selection now validates the retained grant-bound request and
+typed findings, canonicalizes the result, and constructs an existing-journal
+outbox entry targeting `organization.review-findings.v1` with the exact canonical
+work attempt. It carries an empty actor-command kind. Transaction validation
+separates this destination from map coordination commands, and the journal
+authorizer checks the target attempt against the grant. Optional outbox fields
+remain absent for historical map records.
+
+Selection preflights authority before writing private immutable result bytes;
+those bytes precede the atomic job/outbox reference. Unselected bytes are not
+delivery authority. The review staging refusal remains in the authorizer, so
+this code cannot yet select a review result in production. Prepared shape tests
+reject target/attempt/command relabeling and check legacy omission; they are
+unexecuted and do not prove positive job admission or result publication. The
+work-journal consumer, durable readback/reconciliation and worker integration
+remain outstanding before enabling this capability.
+
+Review selection now independently reads back its immutable result before
+committing the job/outbox reference. The shared reader requires an existing
+private results directory, an owned 0600 single-link regular file opened without
+following a final symlink, bounded size, exact digest, canonical encoding and
+request-specific findings validation. Selection also refuses a preexisting
+public results directory and oversized canonical artifacts. Neither path repairs
+permissions. This protects against writeImmutable accepting matching preexisting
+bytes whose custody is unsafe; host ancestor/replacement custody remains an
+enclosing runtime responsibility.
+
+Prepared fixtures cover valid readback, public file/directory, symlink, hardlink,
+changed bytes, noncanonical encoding under its own matching digest, changed
+request input, missing/oversized artifacts and unsupported whole-change PASS.
+They remain unexecuted. The reader proves retained artifact integrity only;
+delivery still needs current runtime/work authority and durable reconciliation.
+
+The organization findings writer now exposes a trusted runtime admission hook
+inside its existing binding/ownership locks. The hook acquires later runtime
+admission/custody locks and returns a release function held through the write.
+It cannot replace canonical work authorization; a missing hook/release or hook
+refusal prevents writing. A returned release runs even when acquisition reports
+an error. Binding expiry is checked after acquisition, not before its wait.
+The hook must not perform provider/model effects or reenter organization mutation.
+
+Validated findings are decoded into a fresh record before invoking runtime code,
+so nested slices cannot be substituted after hashing. Prepared fixtures inspect
+the actual organization file locks, verify refusal/release behavior and attempt
+nested content substitution. They remain unexecuted. This hook is not yet a
+delivery consumer; exact selected-outbox validation, artifact readback and
+idempotent delivery reconciliation remain to be connected.
+
+The prepared DeliverReviewFindings consumer now resolves an exact selected
+review job/outbox, stored worker grant, pinned request and private result. It
+derives the canonical organization record identity and independently reads it
+back. An already retained exact record returns informational RECORDED even after
+actor revocation; this historical acknowledgment grants no new write authority.
+Missing records take the canonical organization writer's runtime admission hook,
+then lifecycle admission and endpoint custody locks. The hook rereads the exact
+job/outbox/grant and current work/source authority before writing. A fresh
+independent readback is required before returning RECORDED.
+
+There is no model path, outbox deletion, accounting rewrite or approval in this
+consumer. An isolated prepared fixture seeds a post-selection snapshot to check
+worker refusal, first storage, lost-reply reconciliation after revocation,
+refusal to recreate missing evidence after revocation, and unchanged accounting.
+It remains unexecuted and deliberately does not claim positive admission, engine
+or end-to-end qualification. The coordinator is not connected to this consumer,
+and the production review authorizer/dispatcher remain closed pending the rest
+of integration and qualification.
+
+Worker request preparation, generation and selection now share a typed internal
+prepared-request object. The existing map path retains its builder, retained
+generation protocol and map selector. The review branch resolves ReviewInput,
+requires the profile's exact model name, builds the trusted request, uses the
+single-call retained review generation through the transport-only adapter, and
+selects typed findings. Capability mismatches refuse before backend or selection
+dependencies are used. Private wire bytes still feed the existing readiness and
+request-retention path; no credentials or configuration are supplied by findings.
+
+Prepared fixtures compare review wire bytes with the trusted builder and check
+missing/changed model names and cross-capability refusal with nil dependencies.
+They remain unexecuted. Crucially, execute's entry guard and the durable journal
+authorizer still refuse review jobs: this is staged worker composition, not a
+live review worker. Per-generation authority, review admission/recovery and the
+coordinator delivery route remain to be completed and qualified before enabling.
diff --git a/internal/lifecycle/evidence_ownership.go b/internal/lifecycle/evidence_ownership.go
index 774fbec..467e723 100644
--- a/internal/lifecycle/evidence_ownership.go
+++ b/internal/lifecycle/evidence_ownership.go
@@ -156,6 +156,11 @@ func (a *evidenceJournalAuthority) AuthorizeEvidence(t EvidenceTransaction) ([]S
 		return nil, err
 	}
 	j := t.Job
+	if j.Capability == ReviewFindingsCapability && t.Delivery != nil {
+		if g.Assignment == nil || g.Assignment.Capability != ReviewFindingsCapability || t.Delivery.Target != reviewFindingsDeliveryTarget || t.Delivery.Kind != "" || t.Delivery.ReviewAttemptID != g.Assignment.WorkAttemptID {
+			return nil, ErrEvidenceAuthority
+		}
+	}
 	// The current job dispatcher accepts evidence maps only. Retained review
 	// grants are preparation, not permission to run them through that handler.
 	if j.Capability != "" || (g.Assignment != nil && g.Assignment.Capability != "") {
diff --git a/internal/lifecycle/evidence_request.go b/internal/lifecycle/evidence_request.go
new file mode 100644
index 0000000..0bcc82d
--- /dev/null
+++ b/internal/lifecycle/evidence_request.go
@@ -0,0 +1,73 @@
+package lifecycle
+
+import (
+	"context"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/evidencemap"
+	"github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// A prepared request belongs to exactly one capability. Wire is reused for
+// retention/readiness; capability validation is applied to generation/selection.
+type preparedEvidenceRequest struct {
+	wire   []byte
+	input  evidencemap.Input
+	review *reviewartifact.Request
+}
+
+func (w *EvidenceWorker) prepareRequest(j EvidenceJob) (preparedEvidenceRequest, error) {
+	var prepared preparedEvidenceRequest
+	switch j.Capability {
+	case "":
+		input, err := w.Store.EvidenceInput(j)
+		if err != nil {
+			return prepared, err
+		}
+		prepared.input = input
+		wire, err := evidencemap.BuildWithOutputLimit(input, w.Profile.outputTokenLimit())
+		prepared.wire = wire
+		return prepared, err
+	case ReviewFindingsCapability:
+		request, err := w.Store.ReviewInput(j)
+		if err != nil {
+			return prepared, err
+		}
+		if w.Profile.ReviewModelID == "" || w.Profile.ReviewModelID != request.Input.ModelID || w.Profile.validateReviewPolicy() != nil {
+			return prepared, ErrEvidenceAuthority
+		}
+		wire, err := reviewartifact.BuildWithOutputLimit(request, w.Profile.outputTokenLimit())
+		prepared.wire, prepared.review = wire, &request
+		return prepared, err
+	default:
+		return prepared, ErrEvidenceInvalid
+	}
+}
+
+func (p preparedEvidenceRequest) generate(ctx context.Context, j EvidenceJob, dir string, profile EvidenceProfile, authorize func() error, adapter *inferenceadapter.Adapter) (inferenceadapter.Result, error) {
+	if p.review != nil {
+		if j.Capability != ReviewFindingsCapability {
+			return inferenceadapter.Result{}, ErrEvidenceAuthority
+		}
+		return runReviewGeneration(ctx, *p.review, "sha256:"+j.RequestSHA256, dir, profile, authorize, adapter.Generate)
+	}
+	if j.Capability != "" {
+		return inferenceadapter.Result{}, ErrEvidenceAuthority
+	}
+	return runEvidenceGenerations(ctx, p.input, p.wire, dir, profile, authorize, func(ctx context.Context, wire []byte, limit int) (inferenceadapter.Result, error) {
+		return adapter.GenerateEvidenceMap(ctx, wire, limit, p.input, profile.Sampling)
+	})
+}
+
+func (p preparedEvidenceRequest) selectResult(s *Store, j EvidenceJob, principal string, revision uint64, output []byte) (EvidenceTransactionReceipt, error) {
+	if p.review != nil {
+		if j.Capability != ReviewFindingsCapability {
+			return EvidenceTransactionReceipt{}, ErrEvidenceAuthority
+		}
+		return s.SelectReviewFindings(j.ID, j.Ownership.AttemptID, principal, revision, output)
+	}
+	if j.Capability != "" {
+		return EvidenceTransactionReceipt{}, ErrEvidenceAuthority
+	}
+	return s.SelectEvidenceMap(j.ID, j.Ownership.AttemptID, principal, revision, p.input, output)
+}
diff --git a/internal/lifecycle/evidence_request_test.go b/internal/lifecycle/evidence_request_test.go
new file mode 100644
index 0000000..e46699d
--- /dev/null
+++ b/internal/lifecycle/evidence_request_test.go
@@ -0,0 +1,62 @@
+package lifecycle
+
+import (
+	"bytes"
+	"context"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func TestPreparedReviewRequestUsesTrustedBuilderAndModelIdentity(t *testing.T) {
+	s, g, journal, work := assignedReviewFixture(t, true)
+	if err := s.ProvisionReviewAssignment(g); err != nil {
+		t.Fatal(err)
+	}
+	g, err := s.readEvidenceGrant(g.ID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	j := EvidenceJob{Capability: ReviewFindingsCapability, OrganizationID: g.OrganizationID, AssignmentID: g.AssignmentID, EndpointID: g.EndpointID, Generation: g.Generation, RequestSHA256: g.Assignment.InputSHA256, Ownership: &EvidenceOwnership{GrantID: g.ID}, Execution: &EvidenceExecution{ProfileSHA256: g.Resources.ProfileSHA256}}
+	request, err := journal.ReadReviewRequest(work.Attempt.AttemptID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	w := EvidenceWorker{Store: s, Profile: EvidenceProfile{ReviewModelID: request.Input.ModelID, OutputTokens: 512}}
+	prepared, err := w.prepareRequest(j)
+	want, buildErr := reviewartifact.BuildWithOutputLimit(request, 512)
+	if err != nil || buildErr != nil || prepared.review == nil || !bytes.Equal(prepared.wire, want) {
+		t.Fatal("prepared review bypassed trusted builder", err, buildErr)
+	}
+	for _, name := range []string{"", "different-model"} {
+		w.Profile.ReviewModelID = name
+		if _, err := w.prepareRequest(j); err == nil {
+			t.Fatal("unmatched model prepared for generation")
+		}
+	}
+	// This is preparation only: the descriptor is not an admitted job and no
+	// engine/profile assets are executed or qualified by this fixture.
+}
+
+func TestPreparedCapabilityCannotCrossGenerationOrSelectionHandlers(t *testing.T) {
+	request, _ := reviewGenerationFixture()
+	for _, pair := range []struct {
+		prepared preparedEvidenceRequest
+		job      EvidenceJob
+	}{
+		{preparedEvidenceRequest{review: &request}, EvidenceJob{}},
+		{preparedEvidenceRequest{}, EvidenceJob{Capability: ReviewFindingsCapability}},
+	} {
+		// Nil dependencies prove refusal happens before invoking a backend or
+		// reading/writing a result journal for the other capability.
+		if _, err := pair.prepared.generate(context.Background(), pair.job, "", EvidenceProfile{}, nil, nil); err == nil {
+			t.Fatal("capability crossed generation handler")
+		}
+		if _, err := pair.prepared.selectResult(nil, pair.job, "", 0, nil); err == nil {
+			t.Fatal("capability crossed selection handler")
+		}
+	}
+	if _, err := (&EvidenceWorker{}).prepareRequest(EvidenceJob{Capability: "unknown"}); err == nil {
+		t.Fatal("unknown capability prepared")
+	}
+}
diff --git a/internal/lifecycle/evidence_resources.go b/internal/lifecycle/evidence_resources.go
index 2e28014..f252e1a 100644
--- a/internal/lifecycle/evidence_resources.go
+++ b/internal/lifecycle/evidence_resources.go
@@ -18,6 +18,16 @@ func (p EvidenceProfile) validateResourceProfile() error {
 }
 
 func (p EvidenceProfile) matchesResourceGrant(g EvidenceGrant) bool {
+	if p.validateReviewPolicy() != nil {
+		return false
+	}
+	if g.Assignment != nil && g.Assignment.Capability == ReviewFindingsCapability {
+		if g.Assignment.ReviewInput == nil || p.ReviewModelID == "" || p.ReviewModelID != g.Assignment.ReviewInput.ModelID || p.Resources == nil || g.Resources == nil {
+			return false
+		}
+	} else if p.ReviewModelID != "" {
+		return false
+	}
 	if p.ModelSHA256 == evidenceQwen35ResearchSHA256 && (p.validateModelPolicy() != nil || g.Assignment == nil || !g.Assignment.QualificationOnly) {
 		return false
 	}
diff --git a/internal/lifecycle/evidence_transaction.go b/internal/lifecycle/evidence_transaction.go
index 52bdf2f..956b52b 100644
--- a/internal/lifecycle/evidence_transaction.go
+++ b/internal/lifecycle/evidence_transaction.go
@@ -57,12 +57,14 @@ type EvidenceExecution struct {
 }
 
 type EvidenceDeliveryIntent struct {
-	ID           string      `json:"id"`
-	JobID        string      `json:"job_id"`
-	EndpointID   string      `json:"endpoint_id"`
-	Generation   uint64      `json:"generation"`
-	ResultSHA256 string      `json:"result_sha256"`
-	Kind         CommandKind `json:"kind"`
+	Target          string      `json:"target,omitempty"`
+	ReviewAttemptID string      `json:"review_attempt_id,omitempty"`
+	ID              string      `json:"id"`
+	JobID           string      `json:"job_id"`
+	EndpointID      string      `json:"endpoint_id"`
+	Generation      uint64      `json:"generation"`
+	ResultSHA256    string      `json:"result_sha256"`
+	Kind            CommandKind `json:"kind"`
 }
 
 // A transaction changes one job and its associated resource postings. Resource
@@ -164,8 +166,14 @@ func (t EvidenceTransaction) validate() error {
 	if d := t.Delivery; d != nil {
 		if !staffingCanonicalID(d.ID) || len(d.ID) > 256 || d.JobID != j.ID ||
 			d.EndpointID != j.EndpointID || d.Generation != j.Generation ||
-			d.ResultSHA256 == "" || d.ResultSHA256 != j.ResultSHA256 ||
-			d.Kind != CommandCoordinationUpdate {
+			d.ResultSHA256 == "" || d.ResultSHA256 != j.ResultSHA256 {
+			return ErrEvidenceInvalid
+		}
+		if j.Capability == ReviewFindingsCapability {
+			if d.Kind != "" || d.Target != reviewFindingsDeliveryTarget || !staffingCanonicalID(d.ReviewAttemptID) || !safeOpaque(d.ReviewAttemptID) || len(d.ReviewAttemptID) > 249 {
+				return ErrEvidenceInvalid
+			}
+		} else if d.Kind != CommandCoordinationUpdate || d.Target != "" || d.ReviewAttemptID != "" {
 			return ErrEvidenceInvalid
 		}
 	}
@@ -252,16 +260,30 @@ func (s *Store) commitEvidenceTransaction(t EvidenceTransaction, authority Evide
 	}
 	sum := sha256.Sum256(data)
 	digest := hex.EncodeToString(sum[:])
+	return s.withReviewTransactionFence(frozen, authority, func() (EvidenceTransactionReceipt, error) {
+		return s.commitFrozenEvidenceTransaction(frozen, authorizationInput, digest, authority, boundary)
+	})
+}
+
+func (s *Store) commitFrozenEvidenceTransaction(frozen, authorizationInput EvidenceTransaction, digest string, authority EvidenceAuthority, boundary func(string)) (EvidenceTransactionReceipt, error) {
+	var zero EvidenceTransactionReceipt
 	release, err := s.lockAdmissionTransaction()
 	if err != nil {
 		return zero, err
 	}
 	defer release()
+	if a, ok := authority.(*evidenceJournalAuthority); ok && frozen.Job.Capability == ReviewFindingsCapability && !a.recovery && !a.abort {
+		releaseEndpoint, err := s.lockEndpointRun(frozen.Job.EndpointID)
+		if err != nil {
+			return zero, err
+		}
+		defer releaseEndpoint()
+	}
 	envelopes, err := authority.AuthorizeEvidence(authorizationInput)
 	if err != nil {
 		return zero, err
 	}
-	t = frozen
+	t := frozen
 	state, err := s.readEvidenceState()
 	if err != nil {
 		return zero, err
diff --git a/internal/lifecycle/evidence_worker.go b/internal/lifecycle/evidence_worker.go
index 0fad3d7..bba748c 100644
--- a/internal/lifecycle/evidence_worker.go
+++ b/internal/lifecycle/evidence_worker.go
@@ -15,7 +15,6 @@ import (
 	"strconv"
 	"time"
 
-	"github.com/zeroemployeeorg/zero-employee/internal/evidencemap"
 	"github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter"
 	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
 	"golang.org/x/sys/unix"
@@ -25,6 +24,9 @@ import (
 // CapacityReference identifies separately reviewed venue/memory evidence. A
 // process-slot allowance or executable hash alone is not capacity admission.
 type EvidenceProfile struct {
+	// ReviewModelID is the host-admitted name bound to this profile's pinned
+	// model bytes. It is not a backend alias or a model-supplied identity.
+	ReviewModelID     string                            `json:"review_model_id,omitempty"`
 	Sampling          inferenceadapter.EvidenceSampling `json:"sampling,omitempty"`
 	GenerationCalls   int                               `json:"generation_calls,omitempty"`
 	OutputTokens      int                               `json:"output_tokens,omitempty"`
@@ -86,6 +88,9 @@ func evidencePinnedFile(path, digest string, maximum int64, executable bool) err
 }
 
 func (p EvidenceProfile) Validate() error {
+	if p.validateReviewPolicy() != nil {
+		return ErrEvidenceInvalid
+	}
 	if p.validateReasoningPolicy() != nil {
 		return ErrEvidenceInvalid
 	}
@@ -206,14 +211,11 @@ func (w *EvidenceWorker) execute(parent context.Context, j EvidenceJob) (resultE
 	if err := w.Profile.Validate(); err != nil {
 		return err
 	}
-	input, err := w.Store.EvidenceInput(j)
-	if err != nil {
-		return err
-	}
-	request, err := evidencemap.BuildWithOutputLimit(input, w.Profile.outputTokenLimit())
+	prepared, err := w.prepareRequest(j)
 	if err != nil {
 		return err
 	}
+	request := prepared.wire
 	release, err := w.Capacity.Admit(ctx, w.Profile, j)
 	if err != nil {
 		return err
@@ -384,9 +386,7 @@ func (w *EvidenceWorker) execute(parent context.Context, j EvidenceJob) (resultE
 		case <-time.After(250 * time.Millisecond):
 		}
 	}
-	generated, generationErr := runEvidenceGenerations(ctx, input, request, dir, w.Profile, func() error { return w.authorizeGeneration(j) }, func(ctx context.Context, request []byte, limit int) (inferenceadapter.Result, error) {
-		return adapter.GenerateEvidenceMap(ctx, request, limit, input, w.Profile.Sampling)
-	})
+	generated, generationErr := prepared.generate(ctx, j, dir, w.Profile, func() error { return w.authorizeGeneration(j) }, adapter)
 	// Stop and join the observer before releasing its capacity reservation.
 	cancel()
 	<-monitorDone
@@ -416,7 +416,7 @@ func (w *EvidenceWorker) execute(parent context.Context, j EvidenceJob) (resultE
 		return err
 	}
 	current := jobs[j.ID]
-	if _, err := w.Store.SelectEvidenceMap(j.ID, j.Ownership.AttemptID, w.Profile.WorkerID, current.Revision, input, []byte(generated.Content)); err != nil {
+	if _, err := prepared.selectResult(w.Store, j, w.Profile.WorkerID, current.Revision, []byte(generated.Content)); err != nil {
 		return err
 	}
 	return nil
diff --git a/internal/lifecycle/review_delivery.go b/internal/lifecycle/review_delivery.go
new file mode 100644
index 0000000..1eeac2e
--- /dev/null
+++ b/internal/lifecycle/review_delivery.go
@@ -0,0 +1,123 @@
+package lifecycle
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"errors"
+	"os"
+	"reflect"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+)
+
+// ReviewDeliveryReadback acknowledges retained informational evidence only.
+// RECORDED is not actor authority, approval, execution success, or publication.
+type ReviewDeliveryReadback struct {
+	JobID        string `json:"job_id"`
+	ResultSHA256 string `json:"result_sha256"`
+	WorkRecordID string `json:"work_record_id"`
+	State        string `json:"state"`
+}
+
+// DeliverReviewFindings consumes an already selected outbox, never generates
+// findings. It is a trusted runtime boundary, not an actor socket command.
+// Production review admission remains disabled; no coordinator calls this yet.
+func (s *Store) DeliverReviewFindings(jobID, principal string) (ReviewDeliveryReadback, error) {
+	var zero ReviewDeliveryReadback
+	state, err := s.readEvidenceState()
+	if err != nil {
+		return zero, err
+	}
+	j, ok := state.Jobs[jobID]
+	if !ok || j.Capability != ReviewFindingsCapability || j.Ownership == nil || j.Execution == nil || !validEvidenceDigest(j.ResultSHA256) {
+		return zero, ErrEvidenceAuthority
+	}
+	g, err := s.readEvidenceGrant(j.Ownership.GrantID)
+	if err != nil || g.WorkerID != principal || g.Assignment == nil || g.Assignment.Capability != ReviewFindingsCapability || g.Assignment.ReviewInput == nil || g.Resources == nil {
+		return zero, ErrEvidenceAuthority
+	}
+	if j.OrganizationID != g.OrganizationID || j.AssignmentID != g.AssignmentID || j.EndpointID != g.EndpointID || j.Generation != g.Generation || j.RequestSHA256 != g.Assignment.InputSHA256 || j.Execution.ProfileSHA256 != g.Resources.ProfileSHA256 {
+		return zero, ErrEvidenceAuthority
+	}
+	intent, present := state.Outbox["evidence-"+jobID]
+	expected := EvidenceDeliveryIntent{ID: "evidence-" + jobID, JobID: jobID, EndpointID: j.EndpointID, Generation: j.Generation, ResultSHA256: j.ResultSHA256, Target: reviewFindingsDeliveryTarget, ReviewAttemptID: g.Assignment.WorkAttemptID}
+	if !present || intent != expected {
+		return zero, ErrEvidenceAuthority
+	}
+	root, err := canonicalReviewBindingRoot(g.Assignment.BindingRoot)
+	if err != nil || root != g.Assignment.BindingRoot {
+		return zero, ErrEvidenceAuthority
+	}
+	journal := organization.Store{Root: root}
+	request, err := journal.ReadReviewRequest(intent.ReviewAttemptID)
+	if err != nil || request.Input != *g.Assignment.ReviewInput {
+		return zero, ErrEvidenceAuthority
+	}
+	digest, err := request.Digest()
+	if err != nil || digest != "sha256:"+j.RequestSHA256 {
+		return zero, ErrEvidenceAuthority
+	}
+	findings, err := s.readReviewResult(request, j.ResultSHA256)
+	if err != nil {
+		return zero, err
+	}
+	record := organization.ReviewFindingsRecord{SchemaVersion: 1, AttemptID: intent.ReviewAttemptID, Artifact: findings}
+	data, err := canonicalJSON(record)
+	if err != nil {
+		return zero, ErrEvidenceInvalid
+	}
+	sum := sha256.Sum256(data)
+	id := "review-" + hex.EncodeToString(sum[:])
+	readback := ReviewDeliveryReadback{JobID: jobID, ResultSHA256: j.ResultSHA256, WorkRecordID: id, State: "RECORDED"}
+	if retained, err := journal.ReadReviewFindings(id); err == nil {
+		if !reflect.DeepEqual(retained, record) {
+			return zero, ErrEvidenceInvalid
+		}
+		// Reconciliation is historical readback even after revocation or
+		// accounting closure. It cannot authorize a new journal write.
+		return readback, nil
+	} else if !errors.Is(err, os.ErrNotExist) {
+		return zero, ErrEvidenceInvalid
+	}
+	endpoint, err := s.Endpoint(j.EndpointID)
+	if err != nil {
+		return zero, ErrEvidenceAuthority
+	}
+	version := endpoint.BindingSchemaVersion
+	if version == 0 {
+		version = organization.SchemaVersion
+	}
+	project := organization.Project{SchemaVersion: version, OrganizationID: endpoint.OrganizationID, ProjectID: endpoint.ProjectID, Seats: endpoint.DeclaredSeats}
+	receipt, err := journal.RecordReviewFindingsWithAdmission(project, intent.ReviewAttemptID, findings, endpoint.CapsuleID, endpoint.ExternalSubjectID, func() (func(), error) {
+		releaseAdmission, err := s.lockAdmissionTransaction()
+		if err != nil {
+			return nil, err
+		}
+		releaseEndpoint, err := s.lockEndpointRun(j.EndpointID)
+		if err != nil {
+			return releaseAdmission, err
+		}
+		release := func() { releaseEndpoint(); releaseAdmission() }
+		current, err := s.readEvidenceState()
+		if err != nil || !reflect.DeepEqual(current.Jobs[jobID], j) || current.Outbox[intent.ID] != intent {
+			return release, ErrEvidenceAuthority
+		}
+		grant, err := s.readEvidenceGrant(g.ID)
+		if err != nil || !reflect.DeepEqual(grant, g) {
+			return release, ErrEvidenceAuthority
+		}
+		currentRequest, err := s.ReviewInput(j)
+		if err != nil || !reflect.DeepEqual(currentRequest, request) {
+			return release, ErrEvidenceAuthority
+		}
+		return release, nil
+	})
+	if err != nil || receipt.Decision != "AUTHORIZED" || receipt.EventID != id {
+		return zero, ErrEvidenceAuthority
+	}
+	retained, err := journal.ReadReviewFindings(id)
+	if err != nil || !reflect.DeepEqual(retained, record) {
+		return zero, ErrEvidenceInvalid
+	}
+	return readback, nil
+}
diff --git a/internal/lifecycle/review_delivery_test.go b/internal/lifecycle/review_delivery_test.go
new file mode 100644
index 0000000..68c5581
--- /dev/null
+++ b/internal/lifecycle/review_delivery_test.go
@@ -0,0 +1,82 @@
+package lifecycle
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"os"
+	"path/filepath"
+	"reflect"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func TestReviewDeliveryReconcilesRecordedEvidenceButCannotWriteAfterRevocation(t *testing.T) {
+	s, g, journal, work := assignedReviewFixture(t, true)
+	if err := s.ProvisionReviewAssignment(g); err != nil {
+		t.Fatal(err)
+	}
+	g, err := s.readEvidenceGrant(g.ID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	request, err := journal.ReadReviewRequest(work.Attempt.AttemptID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	findings := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: request.Input, Status: "UNABLE", Coverage: "partial", UnableReason: "Bounded source view only.", Findings: []reviewartifact.Finding{}}
+	data, err := canonicalJSON(findings)
+	if err != nil {
+		t.Fatal(err)
+	}
+	sum := sha256.Sum256(data)
+	digest := hex.EncodeToString(sum[:])
+	if err := writeImmutable(filepath.Join(s.Root, "evidence-results", digest+".json"), data); err != nil {
+		t.Fatal(err)
+	}
+	j := EvidenceJob{ID: "review-delivery-fixture", Capability: ReviewFindingsCapability, OrganizationID: g.OrganizationID, AssignmentID: g.AssignmentID, EndpointID: g.EndpointID, Generation: g.Generation, Revision: 2, RequestSHA256: g.Assignment.InputSHA256, ResultSHA256: digest, Ownership: &EvidenceOwnership{GrantID: g.ID, AttemptID: "generation-one"}, Execution: &EvidenceExecution{ProfileSHA256: g.Resources.ProfileSHA256}}
+	intent := EvidenceDeliveryIntent{ID: "evidence-" + j.ID, JobID: j.ID, EndpointID: j.EndpointID, Generation: j.Generation, ResultSHA256: digest, Target: reviewFindingsDeliveryTarget, ReviewAttemptID: work.Attempt.AttemptID}
+	// Seed a post-selection snapshot solely to isolate this consumer. The
+	// production review authorizer remains closed; this is not an admission,
+	// engine, accounting, or end-to-end qualification fixture.
+	state, err := s.readEvidenceState()
+	if err != nil {
+		t.Fatal(err)
+	}
+	state.Jobs[j.ID], state.Outbox[intent.ID] = j, intent
+	if err := atomicJSON(filepath.Join(s.Root, "evidence-work-state.json"), state); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.DeliverReviewFindings(j.ID, "unadmitted-worker"); err == nil {
+		t.Fatal("wrong worker delivered findings")
+	}
+	first, err := s.DeliverReviewFindings(j.ID, g.WorkerID)
+	if err != nil || first.State != "RECORDED" || first.ResultSHA256 != digest {
+		t.Fatal(first, err)
+	}
+	retained, err := journal.ReadReviewFindings(first.WorkRecordID)
+	if err != nil || retained.AttemptID != work.Attempt.AttemptID || !reflect.DeepEqual(retained.Artifact, findings) {
+		t.Fatal("delivery changed findings", retained, err)
+	}
+	if err := s.RevokeEvidenceActor(g.ID); err != nil {
+		t.Fatal(err)
+	}
+	second, err := s.DeliverReviewFindings(j.ID, g.WorkerID)
+	if err != nil || second != first {
+		t.Fatal("lost-reply reconciliation required live actor authority", second, err)
+	}
+	path := filepath.Join(journal.Root, "work", "review-findings", first.WorkRecordID+".json")
+	if err := os.Remove(path); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.DeliverReviewFindings(j.ID, g.WorkerID); err == nil {
+		t.Fatal("historical receipt authority recreated missing evidence after revocation")
+	}
+	if _, err := os.Stat(path); !os.IsNotExist(err) {
+		t.Fatal("revoked delivery wrote a record", err)
+	}
+	after, err := s.readEvidenceState()
+	if err != nil || !reflect.DeepEqual(state, after) {
+		t.Fatal("delivery changed execution accounting or selected outbox", err)
+	}
+}
diff --git a/internal/lifecycle/review_generation.go b/internal/lifecycle/review_generation.go
index b5a9502..eb6671d 100644
--- a/internal/lifecycle/review_generation.go
+++ b/internal/lifecycle/review_generation.go
@@ -14,7 +14,7 @@ import (
 // The enclosing worker still owes current work/profile/engine authorization.
 func runReviewGeneration(ctx context.Context, input reviewartifact.Request, expectedDigest string, dir string, profile EvidenceProfile, authorize func() error, generate func(context.Context, []byte, int) (inferenceadapter.Result, error)) (inferenceadapter.Result, error) {
 	digest, err := input.Digest()
-	if err != nil || digest != expectedDigest || evidenceGenerationCalls(profile.GenerationCalls) != 1 || profile.Sampling != inferenceadapter.EvidenceSamplingGreedy {
+	if err != nil || digest != expectedDigest || profile.ReviewModelID == "" || profile.ReviewModelID != input.Input.ModelID || profile.validateReviewPolicy() != nil || evidenceGenerationCalls(profile.GenerationCalls) != 1 || profile.Sampling != inferenceadapter.EvidenceSamplingGreedy {
 		return inferenceadapter.Result{}, ErrEvidenceInvalid
 	}
 	request, err := reviewartifact.BuildWithOutputLimit(input, profile.outputTokenLimit())
diff --git a/internal/lifecycle/review_generation_test.go b/internal/lifecycle/review_generation_test.go
index 674d2b1..74e2afa 100644
--- a/internal/lifecycle/review_generation_test.go
+++ b/internal/lifecycle/review_generation_test.go
@@ -55,7 +55,7 @@ func TestReviewGenerationRetainsRejectedOutputAndNeverReplaysIntent(t *testing.T
 				}
 				return generated, generationErr
 			}
-			result, err := runReviewGeneration(context.Background(), input, digest, dir, EvidenceProfile{OutputTokens: 512}, func() error { return nil }, generate)
+			result, err := runReviewGeneration(context.Background(), input, digest, dir, EvidenceProfile{ReviewModelID: input.Input.ModelID, OutputTokens: 512}, func() error { return nil }, generate)
 			if (errorWant == nil && err != nil) || (errorWant != nil && !errors.Is(err, errorWant)) || calls != 1 || result != generated {
 				t.Fatal(result, err, calls)
 			}
@@ -80,7 +80,7 @@ func TestReviewGenerationRetainsRejectedOutputAndNeverReplaysIntent(t *testing.T
 			if errorWant != nil && retained.Failure != errorWant.Error() {
 				t.Fatal("failure classification lost", retained.Failure)
 			}
-			if _, err := runReviewGeneration(context.Background(), input, digest, dir, EvidenceProfile{OutputTokens: 512}, func() error { return nil }, generate); err == nil || calls != 1 {
+			if _, err := runReviewGeneration(context.Background(), input, digest, dir, EvidenceProfile{ReviewModelID: input.Input.ModelID, OutputTokens: 512}, func() error { return nil }, generate); err == nil || calls != 1 {
 				t.Fatal("intent replayed a model call", err, calls)
 			}
 		})
@@ -88,14 +88,18 @@ func TestReviewGenerationRetainsRejectedOutputAndNeverReplaysIntent(t *testing.T
 }
 
 func TestReviewGenerationChecksScopeAndPolicyBeforeIntent(t *testing.T) {
-	for _, mode := range []string{"digest-drift", "multiple-calls", "sampling", "revoked", "canceled"} {
+	for _, mode := range []string{"digest-drift", "multiple-calls", "sampling", "revoked", "canceled", "missing-model", "changed-model"} {
 		t.Run(mode, func(t *testing.T) {
 			input, result := reviewGenerationFixture()
 			digest, _ := input.Digest()
-			profile := EvidenceProfile{OutputTokens: 512}
+			profile := EvidenceProfile{ReviewModelID: input.Input.ModelID, OutputTokens: 512}
 			ctx := context.Background()
 			authorize := func() error { return nil }
 			switch mode {
+			case "missing-model":
+				profile.ReviewModelID = ""
+			case "changed-model":
+				profile.ReviewModelID = "another-model"
 			case "digest-drift":
 				digest = "sha256:" + strings.Repeat("f", 64)
 			case "multiple-calls":
diff --git a/internal/lifecycle/review_input.go b/internal/lifecycle/review_input.go
new file mode 100644
index 0000000..a64a896
--- /dev/null
+++ b/internal/lifecycle/review_input.go
@@ -0,0 +1,36 @@
+package lifecycle
+
+import (
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// ReviewInput reads the retained request named by an admitted grant. As with
+// EvidenceInput, reading bytes neither admits a job nor authorizes an engine or
+// model call. The worker must reauthorize the durable job at those boundaries.
+// In particular, this readback does not hold work locks after returning.
+func (s *Store) ReviewInput(j EvidenceJob) (reviewartifact.Request, error) {
+	var zero reviewartifact.Request
+	if j.Capability != ReviewFindingsCapability || j.Ownership == nil || j.Execution == nil || !validEvidenceDigest(j.RequestSHA256) {
+		return zero, ErrEvidenceAuthority
+	}
+	g, err := s.readEvidenceGrant(j.Ownership.GrantID)
+	if err != nil || g.Revoked || s.now().Before(g.IssuedAt) || !s.now().Before(g.ExpiresAt) || g.Assignment == nil || g.Assignment.Capability != ReviewFindingsCapability || g.Assignment.ReviewInput == nil || g.Resources == nil {
+		return zero, ErrEvidenceAuthority
+	}
+	if j.OrganizationID != g.OrganizationID || j.AssignmentID != g.AssignmentID || j.EndpointID != g.EndpointID || j.Generation != g.Generation || j.RequestSHA256 != g.Assignment.InputSHA256 || j.Execution.ProfileSHA256 != g.Resources.ProfileSHA256 {
+		return zero, ErrEvidenceAuthority
+	}
+	if err := s.verifyEvidenceAssignment(g); err != nil {
+		return zero, ErrEvidenceAuthority
+	}
+	request, err := (organization.Store{Root: g.Assignment.BindingRoot}).ReadReviewRequest(g.Assignment.WorkAttemptID)
+	if err != nil {
+		return zero, ErrEvidenceAuthority
+	}
+	digest, err := request.Digest()
+	if err != nil || digest != "sha256:"+j.RequestSHA256 || request.Input != *g.Assignment.ReviewInput {
+		return zero, ErrEvidenceAuthority
+	}
+	return request, nil
+}
diff --git a/internal/lifecycle/review_input_test.go b/internal/lifecycle/review_input_test.go
new file mode 100644
index 0000000..a57f404
--- /dev/null
+++ b/internal/lifecycle/review_input_test.go
@@ -0,0 +1,73 @@
+package lifecycle
+
+import (
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+)
+
+func TestReviewInputReadsOnlyGrantBoundRequest(t *testing.T) {
+	s, g, journal, work := assignedReviewFixture(t, true)
+	if err := s.ProvisionReviewAssignment(g); err != nil {
+		t.Fatal(err)
+	}
+	g, err := s.readEvidenceGrant(g.ID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	// This descriptor is not admitted. Reading retained bytes must not create
+	// a job/resource obligation or bypass the closed production dispatcher.
+	j := EvidenceJob{Capability: ReviewFindingsCapability, OrganizationID: g.OrganizationID, AssignmentID: g.AssignmentID, EndpointID: g.EndpointID, Generation: g.Generation, RequestSHA256: g.Assignment.InputSHA256, Ownership: &EvidenceOwnership{GrantID: g.ID}, Execution: &EvidenceExecution{ProfileSHA256: g.Resources.ProfileSHA256}}
+	want, err := journal.ReadReviewRequest(work.Attempt.AttemptID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	before, err := s.readEvidenceState()
+	if err != nil {
+		t.Fatal(err)
+	}
+	got, err := s.ReviewInput(j)
+	if err != nil || !reflect.DeepEqual(got, want) {
+		t.Fatal("changed retained request", err)
+	}
+	for _, change := range []func(*EvidenceJob){
+		func(j *EvidenceJob) { j.Capability = "" },
+		func(j *EvidenceJob) { j.Ownership = nil },
+		func(j *EvidenceJob) { j.Execution = nil },
+		func(j *EvidenceJob) { j.Generation++ },
+		func(j *EvidenceJob) { j.OrganizationID = "other" },
+		func(j *EvidenceJob) { j.AssignmentID = "other" },
+		func(j *EvidenceJob) { j.EndpointID = "other" },
+		func(j *EvidenceJob) { j.RequestSHA256 = "changed" },
+		func(j *EvidenceJob) { j.RequestSHA256 = strings.Repeat("e", 64) },
+		func(j *EvidenceJob) { j.Execution = &EvidenceExecution{ProfileSHA256: "changed"} },
+	} {
+		changed := j
+		change(&changed)
+		if _, err := s.ReviewInput(changed); err == nil {
+			t.Fatal("changed descriptor read source")
+		}
+	}
+	path := filepath.Join(journal.Root, "work", "review-requests", "request-"+g.Assignment.InputSHA256+".json")
+	if err := os.Chmod(path, 0644); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.ReviewInput(j); err == nil {
+		t.Fatal("public source read")
+	}
+	if err := os.Chmod(path, 0600); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.RevokeEvidenceActor(g.ID); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.ReviewInput(j); err == nil {
+		t.Fatal("revoked grant read source")
+	}
+	after, err := s.readEvidenceState()
+	if err != nil || !reflect.DeepEqual(before, after) {
+		t.Fatal("source reader mutated execution accounting", err)
+	}
+}
diff --git a/internal/lifecycle/review_profile.go b/internal/lifecycle/review_profile.go
new file mode 100644
index 0000000..42815a0
--- /dev/null
+++ b/internal/lifecycle/review_profile.go
@@ -0,0 +1,22 @@
+package lifecycle
+
+import (
+	"regexp"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter"
+)
+
+var reviewModelIDPattern = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$`)
+
+// Empty preserves historical map-profile bytes and confers no review authority.
+// A name is meaningful only together with the profile digest, which includes
+// the separately verified ModelSHA256 and the execution/resource configuration.
+func (p EvidenceProfile) validateReviewPolicy() error {
+	if p.ReviewModelID == "" {
+		return nil
+	}
+	if !reviewModelIDPattern.MatchString(p.ReviewModelID) || evidenceGenerationCalls(p.GenerationCalls) != 1 || p.Sampling != inferenceadapter.EvidenceSamplingGreedy {
+		return ErrEvidenceInvalid
+	}
+	return nil
+}
diff --git a/internal/lifecycle/review_profile_test.go b/internal/lifecycle/review_profile_test.go
new file mode 100644
index 0000000..fed112f
--- /dev/null
+++ b/internal/lifecycle/review_profile_test.go
@@ -0,0 +1,51 @@
+package lifecycle
+
+import (
+	"encoding/json"
+	"strings"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter"
+)
+
+func TestReviewProfileBindsModelNameAndExactPinnedConfiguration(t *testing.T) {
+	request, _ := reviewGenerationFixture()
+	p := EvidenceProfile{ReviewModelID: request.Input.ModelID, ModelSHA256: strings.Repeat("a", 64), Resources: &EvidenceProfileResources{MemoryBytes: 8 << 30, ContextTokens: 8192}}
+	g := resourceGrant()
+	g.Assignment = &EvidenceAssignment{Capability: ReviewFindingsCapability, ReviewInput: &request.Input}
+	g.Resources.ProfileSHA256 = p.Digest()
+	if !p.matchesResourceGrant(g) {
+		t.Fatal("matching review profile refused")
+	}
+	for _, change := range []func(*EvidenceProfile){
+		func(p *EvidenceProfile) { p.ReviewModelID = "" },
+		func(p *EvidenceProfile) { p.ReviewModelID = "other-model" },
+		func(p *EvidenceProfile) { p.ModelSHA256 = strings.Repeat("b", 64) },
+		func(p *EvidenceProfile) { p.GenerationCalls = 2 },
+		func(p *EvidenceProfile) { p.Sampling = inferenceadapter.EvidenceSamplingQwenNonThinking },
+		func(p *EvidenceProfile) { p.Resources = nil },
+	} {
+		changed := p
+		change(&changed)
+		if changed.matchesResourceGrant(g) {
+			t.Fatal("changed review profile matched grant")
+		}
+	}
+	g.Assignment = nil
+	if p.matchesResourceGrant(g) {
+		t.Fatal("review profile accepted map grant")
+	}
+}
+
+func TestReviewProfileIdentityIsOptionalOnlyForLegacyMaps(t *testing.T) {
+	legacy := EvidenceProfile{}
+	data, err := json.Marshal(legacy)
+	if err != nil || strings.Contains(string(data), "review_model_id") || legacy.validateReviewPolicy() != nil {
+		t.Fatal("legacy profile serialization changed", err)
+	}
+	for _, id := range []string{"../model", "model name", "model\n", strings.Repeat("a", 129)} {
+		if (EvidenceProfile{ReviewModelID: id}).validateReviewPolicy() == nil {
+			t.Fatal("invalid profile model identity accepted")
+		}
+	}
+}
diff --git a/internal/lifecycle/review_result.go b/internal/lifecycle/review_result.go
new file mode 100644
index 0000000..6de63c2
--- /dev/null
+++ b/internal/lifecycle/review_result.go
@@ -0,0 +1,48 @@
+package lifecycle
+
+import (
+	"bytes"
+	"crypto/sha256"
+	"encoding/hex"
+	"io"
+	"os"
+	"path/filepath"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"golang.org/x/sys/unix"
+)
+
+// readReviewResult validates retained bytes only. It does not authorize selection
+// or delivery, create directories, repair permissions, or run a model.
+func (s *Store) readReviewResult(request reviewartifact.Request, digest string) (reviewartifact.Findings, error) {
+	var zero reviewartifact.Findings
+	dir := filepath.Join(s.Root, "evidence-results")
+	if !validEvidenceDigest(digest) || seatprofile.ValidatePrivateDirectory(dir) != nil {
+		return zero, ErrEvidenceInvalid
+	}
+	f, err := os.OpenFile(filepath.Join(dir, digest+".json"), os.O_RDONLY|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0)
+	if err != nil {
+		return zero, ErrEvidenceInvalid
+	}
+	defer f.Close()
+	var stat unix.Stat_t
+	if unix.Fstat(int(f.Fd()), &stat) != nil || stat.Mode&unix.S_IFMT != unix.S_IFREG || stat.Mode&0777 != 0600 || stat.Uid != uint32(os.Geteuid()) || stat.Nlink != 1 || stat.Size > authorityjson.MaxBytes {
+		return zero, ErrEvidenceInvalid
+	}
+	data, err := io.ReadAll(io.LimitReader(f, authorityjson.MaxBytes+1))
+	sum := sha256.Sum256(data)
+	if err != nil || len(data) > authorityjson.MaxBytes || hex.EncodeToString(sum[:]) != digest {
+		return zero, ErrEvidenceInvalid
+	}
+	result, err := reviewartifact.ParseResponse(data, request)
+	if err != nil {
+		return zero, ErrEvidenceInvalid
+	}
+	canonical, err := canonicalJSON(result)
+	if err != nil || !bytes.Equal(canonical, data) {
+		return zero, ErrEvidenceInvalid
+	}
+	return result, nil
+}
diff --git a/internal/lifecycle/review_result_test.go b/internal/lifecycle/review_result_test.go
new file mode 100644
index 0000000..382053e
--- /dev/null
+++ b/internal/lifecycle/review_result_test.go
@@ -0,0 +1,89 @@
+package lifecycle
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"os"
+	"path/filepath"
+	"reflect"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func TestReviewResultRequiresPrivateCanonicalExactArtifact(t *testing.T) {
+	for _, mode := range []string{"valid", "public-file", "public-directory", "symlink", "hardlink", "changed-bytes", "noncanonical", "wrong-input", "missing", "oversize", "whole-change-pass"} {
+		t.Run(mode, func(t *testing.T) {
+			s := ownedStore(t, t.TempDir())
+			request, generated := reviewGenerationFixture()
+			findings, err := reviewartifact.ParseResponse([]byte(generated.Content), request)
+			if err != nil {
+				t.Fatal(err)
+			}
+			if mode == "whole-change-pass" {
+				findings.Status, findings.Coverage, findings.UnableReason = "PASS", "complete", ""
+			}
+			data, err := canonicalJSON(findings)
+			if err != nil {
+				t.Fatal(err)
+			}
+			if mode == "noncanonical" {
+				data = append(data, '\n')
+			}
+			if mode == "oversize" {
+				data = make([]byte, authorityjson.MaxBytes+1)
+			}
+			sum := sha256.Sum256(data)
+			digest := hex.EncodeToString(sum[:])
+			dir := filepath.Join(s.Root, "evidence-results")
+			if err := os.Mkdir(dir, 0700); err != nil {
+				t.Fatal(err)
+			}
+			path := filepath.Join(dir, digest+".json")
+			if err := os.WriteFile(path, data, 0600); err != nil {
+				t.Fatal(err)
+			}
+			switch mode {
+			case "public-file":
+				err = os.Chmod(path, 0644)
+			case "public-directory":
+				err = os.Chmod(dir, 0755)
+			case "symlink":
+				err = os.Rename(path, path+".target")
+				if err == nil {
+					err = os.Symlink(path+".target", path)
+				}
+			case "hardlink":
+				err = os.Link(path, path+".alias")
+			case "changed-bytes":
+				err = os.WriteFile(path, []byte("changed"), 0600)
+			case "wrong-input":
+				request.Input.ModelID = "other-model"
+			case "missing":
+				err = os.Remove(path)
+			}
+			if err != nil {
+				t.Fatal(err)
+			}
+			got, err := s.readReviewResult(request, digest)
+			if mode == "valid" {
+				if err != nil || !reflect.DeepEqual(got, findings) {
+					t.Fatal("valid retained result lost", err)
+				}
+			} else if err == nil {
+				t.Fatal("unsafe retained result accepted")
+			}
+			if mode == "public-directory" || mode == "public-file" {
+				check, want := path, os.FileMode(0644)
+				if mode == "public-directory" {
+					check, want = dir, 0755
+				}
+				info, err := os.Stat(check)
+				if err != nil || info.Mode().Perm() != want {
+					t.Fatal("reader repaired permissions", err)
+				}
+			}
+		})
+	}
+}
diff --git a/internal/lifecycle/review_selection.go b/internal/lifecycle/review_selection.go
new file mode 100644
index 0000000..3faa2ab
--- /dev/null
+++ b/internal/lifecycle/review_selection.go
@@ -0,0 +1,74 @@
+package lifecycle
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"os"
+	"path/filepath"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// This is a work-journal destination, not a lifecycle command for an actor.
+const reviewFindingsDeliveryTarget = "organization.review-findings.v1"
+
+// SelectReviewFindings retains validated informational findings and selects a
+// work-journal outbox entry atomically with the job. The production authorizer
+// still refuses review jobs until the complete dispatcher is integrated.
+func (s *Store) SelectReviewFindings(jobID, attemptID, principal string, revision uint64, output []byte) (EvidenceTransactionReceipt, error) {
+	var zero EvidenceTransactionReceipt
+	state, err := s.readEvidenceState()
+	if err != nil {
+		return zero, err
+	}
+	j, ok := state.Jobs[jobID]
+	if !ok || j.Capability != ReviewFindingsCapability || j.Ownership == nil || j.Ownership.AttemptID != attemptID || j.Revision != revision || revision == ^uint64(0) {
+		return zero, ErrEvidenceAuthority
+	}
+	request, err := s.ReviewInput(j)
+	if err != nil {
+		return zero, err
+	}
+	findings, err := reviewartifact.ParseResponse(output, request)
+	if err != nil {
+		return zero, ErrEvidenceInvalid
+	}
+	g, err := s.readEvidenceGrant(j.Ownership.GrantID)
+	if err != nil || g.Assignment == nil {
+		return zero, ErrEvidenceAuthority
+	}
+	data, err := canonicalJSON(findings)
+	if err != nil || len(data) > authorityjson.MaxBytes {
+		return zero, ErrEvidenceInvalid
+	}
+	sum := sha256.Sum256(data)
+	j.ResultSHA256 = hex.EncodeToString(sum[:])
+	j.Revision = revision + 1
+	tx := EvidenceTransaction{SchemaVersion: 1, ID: "select-" + jobID, ExpectedJobRevision: revision, Job: j,
+		Delivery: &EvidenceDeliveryIntent{ID: "evidence-" + jobID, JobID: jobID, EndpointID: j.EndpointID, Generation: j.Generation, ResultSHA256: j.ResultSHA256, Target: reviewFindingsDeliveryTarget, ReviewAttemptID: g.Assignment.WorkAttemptID}}
+	if err := tx.validate(); err != nil {
+		return zero, err
+	}
+	authority := &evidenceJournalAuthority{store: s, principal: principal, selection: true}
+	if _, err := authority.AuthorizeEvidence(tx); err != nil {
+		return zero, err
+	}
+	dir := filepath.Join(s.Root, "evidence-results")
+	if err := os.MkdirAll(dir, 0700); err != nil {
+		return zero, err
+	}
+	if err := seatprofile.ValidatePrivateDirectory(dir); err != nil {
+		return zero, ErrEvidenceInvalid
+	}
+	// Unselected bytes may survive a crash. No outbox can reference missing
+	// bytes, and retaining bytes alone confers no delivery authority.
+	if err := writeImmutable(filepath.Join(dir, j.ResultSHA256+".json"), data); err != nil {
+		return zero, err
+	}
+	if _, err := s.readReviewResult(request, j.ResultSHA256); err != nil {
+		return zero, err
+	}
+	return s.CommitEvidenceTransaction(tx, authority)
+}
diff --git a/internal/lifecycle/review_selection_test.go b/internal/lifecycle/review_selection_test.go
new file mode 100644
index 0000000..f72bcaa
--- /dev/null
+++ b/internal/lifecycle/review_selection_test.go
@@ -0,0 +1,43 @@
+package lifecycle
+
+import (
+	"encoding/json"
+	"strings"
+	"testing"
+)
+
+func TestReviewDeliveryShapeCannotBecomeActorCommand(t *testing.T) {
+	tx := evidenceTestCompletion(evidenceTestAdmission("review-job"))
+	tx.Job.Capability = ReviewFindingsCapability
+	tx.Job.Ownership = &EvidenceOwnership{GrantID: "review-grant", AttemptID: "generation-one"}
+	tx.Job.Execution = &EvidenceExecution{}
+	tx.Delivery.Kind = ""
+	tx.Delivery.Target = reviewFindingsDeliveryTarget
+	tx.Delivery.ReviewAttemptID = "review-attempt"
+	if err := tx.validate(); err != nil {
+		t.Fatal(err)
+	}
+	// Shape validation is deliberately not grant/job admission. It proves
+	// only that the typed outbox cannot be relabeled as an actor command.
+	for _, change := range []func(*EvidenceTransaction){
+		func(t *EvidenceTransaction) { t.Delivery.Kind = CommandCoordinationUpdate },
+		func(t *EvidenceTransaction) { t.Delivery.Target = "" },
+		func(t *EvidenceTransaction) { t.Delivery.Target = "other-journal" },
+		func(t *EvidenceTransaction) { t.Delivery.ReviewAttemptID = "" },
+		func(t *EvidenceTransaction) { t.Delivery.ReviewAttemptID = "../attempt" },
+		func(t *EvidenceTransaction) { t.Job.Capability = "" },
+	} {
+		changed := tx
+		delivery := *tx.Delivery
+		changed.Delivery = &delivery
+		change(&changed)
+		if err := changed.validate(); err == nil {
+			t.Fatal("invalid review delivery shape accepted")
+		}
+	}
+	legacy := evidenceTestCompletion(evidenceTestAdmission("map-job"))
+	data, err := json.Marshal(legacy.Delivery)
+	if err != nil || strings.Contains(string(data), "target") || strings.Contains(string(data), "review_attempt_id") || legacy.validate() != nil {
+		t.Fatal("legacy map delivery changed", err)
+	}
+}
diff --git a/internal/lifecycle/review_transaction_fence.go b/internal/lifecycle/review_transaction_fence.go
new file mode 100644
index 0000000..5a0bca4
--- /dev/null
+++ b/internal/lifecycle/review_transaction_fence.go
@@ -0,0 +1,67 @@
+package lifecycle
+
+import "github.com/zeroemployeeorg/zero-employee/internal/organization"
+
+// Input must already be an owned, validated copy. Organization locks precede
+// lifecycle admission and endpoint custody, acquired by the commit callback.
+// Recovery/abort retain their independent authority path after actor revocation.
+// This does not enable review dispatch: the journal authorizer still refuses it.
+func (s *Store) withReviewTransactionFence(t EvidenceTransaction, authority EvidenceAuthority, commit func() (EvidenceTransactionReceipt, error)) (EvidenceTransactionReceipt, error) {
+	var zero EvidenceTransactionReceipt
+	if t.Job.Capability != ReviewFindingsCapability {
+		return commit()
+	}
+	a, ok := authority.(*evidenceJournalAuthority)
+	if !ok || a.store != s || t.Job.Ownership == nil {
+		return zero, ErrEvidenceAuthority
+	}
+	if a.recovery || a.abort {
+		return commit()
+	}
+	g, err := s.readEvidenceGrant(t.Job.Ownership.GrantID)
+	if err != nil || g.Assignment == nil || g.Assignment.Capability != ReviewFindingsCapability || g.EndpointID != t.Job.EndpointID || g.AssignmentID != t.Job.AssignmentID || g.Assignment.InputSHA256 != t.Job.RequestSHA256 || s.verifyEvidenceAssignment(g) != nil {
+		return zero, ErrEvidenceAuthority
+	}
+	endpoint, err := s.Endpoint(g.EndpointID)
+	if err != nil {
+		return zero, ErrEvidenceAuthority
+	}
+	version := endpoint.BindingSchemaVersion
+	if version == 0 {
+		version = organization.SchemaVersion
+	}
+	project := organization.Project{SchemaVersion: version, OrganizationID: endpoint.OrganizationID, ProjectID: endpoint.ProjectID, Seats: endpoint.DeclaredSeats}
+	journal := organization.Store{Root: g.Assignment.BindingRoot}
+	status, err := journal.InspectStatus(project)
+	if err != nil {
+		return zero, ErrEvidenceAuthority
+	}
+	var expected organization.BindingEvent
+	for _, binding := range status.Bindings {
+		if binding.Seat == endpoint.Seat && binding.EventID == endpoint.BindingID {
+			expected = binding
+		}
+	}
+	if expected.EventID == "" {
+		return zero, ErrEvidenceAuthority
+	}
+	work, err := journal.AnalysisWorkStatusFor(g.AssignmentID)
+	if err != nil {
+		return zero, ErrEvidenceAuthority
+	}
+	claim, present, err := journal.OwnershipStatusFor(work.Packet.OwnershipKey)
+	if err != nil || !present || claim.State != organization.OwnershipHeld || claim.SessionID != g.Assignment.SessionID || claim.PacketID != g.AssignmentID {
+		return zero, ErrEvidenceAuthority
+	}
+	var receipt EvidenceTransactionReceipt
+	err = journal.WithCurrentBinding(project, expected, func() error {
+		return journal.WithOwnershipClaims([]organization.OwnershipClaim{claim}, func() error {
+			// The callback rereads grant, endpoint, source and current work under
+			// admission/custody locks; preliminary snapshots cannot grant authority.
+			var err error
+			receipt, err = commit()
+			return err
+		})
+	})
+	return receipt, err
+}
diff --git a/internal/lifecycle/review_transaction_fence_test.go b/internal/lifecycle/review_transaction_fence_test.go
new file mode 100644
index 0000000..2a75862
--- /dev/null
+++ b/internal/lifecycle/review_transaction_fence_test.go
@@ -0,0 +1,71 @@
+package lifecycle
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"testing"
+
+	"golang.org/x/sys/unix"
+)
+
+func TestReviewTransactionOuterFenceHoldsCanonicalWorkLocks(t *testing.T) {
+	s, g, journal, _ := assignedReviewFixture(t, true)
+	if err := s.ProvisionReviewAssignment(g); err != nil {
+		t.Fatal(err)
+	}
+	g, err := s.readEvidenceGrant(g.ID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	tx := EvidenceTransaction{Job: EvidenceJob{Capability: ReviewFindingsCapability, EndpointID: g.EndpointID, AssignmentID: g.AssignmentID, RequestSHA256: g.Assignment.InputSHA256, Ownership: &EvidenceOwnership{GrantID: g.ID}}}
+	called := false
+	_, err = s.withReviewTransactionFence(tx, &evidenceJournalAuthority{store: s, principal: g.ActorID}, func() (EvidenceTransactionReceipt, error) {
+		called = true
+		for _, name := range []string{".binding.lock", ".ownership.lock"} {
+			f, err := os.OpenFile(filepath.Join(journal.Root, name), os.O_RDWR, 0600)
+			if err != nil {
+				return EvidenceTransactionReceipt{}, err
+			}
+			err = unix.Flock(int(f.Fd()), unix.LOCK_EX|unix.LOCK_NB)
+			if err == nil {
+				_ = unix.Flock(int(f.Fd()), unix.LOCK_UN)
+			}
+			_ = f.Close()
+			if !errors.Is(err, unix.EWOULDBLOCK) {
+				return EvidenceTransactionReceipt{}, errors.New("work lock absent inside transaction")
+			}
+		}
+		return EvidenceTransactionReceipt{}, nil
+	})
+	if err != nil || !called {
+		t.Fatal("review outer fence", called, err)
+	}
+	tx.Job.RequestSHA256 = "changed"
+	called = false
+	_, err = s.withReviewTransactionFence(tx, &evidenceJournalAuthority{store: s}, func() (EvidenceTransactionReceipt, error) {
+		called = true
+		return EvidenceTransactionReceipt{}, nil
+	})
+	if err == nil || called {
+		t.Fatal("changed source entered commit", called, err)
+	}
+}
+
+func TestReviewTransactionRecoveryDoesNotRequireActorJournal(t *testing.T) {
+	s := ownedStore(t, t.TempDir())
+	for _, abort := range []bool{false, true} {
+		called := false
+		a := &evidenceJournalAuthority{store: s, recovery: !abort, abort: abort}
+		tx := EvidenceTransaction{Job: EvidenceJob{Capability: ReviewFindingsCapability, Ownership: &EvidenceOwnership{GrantID: "absent-grant"}}}
+		_, err := s.withReviewTransactionFence(tx, a, func() (EvidenceTransactionReceipt, error) {
+			called = true
+			// The actual commit authorizer must still validate independent
+			// recovery/abort authority. Bypassing actor locks is not admission.
+			return EvidenceTransactionReceipt{}, ErrEvidenceAuthority
+		})
+		if !called || !errors.Is(err, ErrEvidenceAuthority) {
+			t.Fatal("cleanup required actor journal or swallowed refusal", called, err)
+		}
+	}
+}
diff --git a/internal/organization/occupancy_fence_test.go b/internal/organization/occupancy_fence_test.go
index 7dc6d28..bf8a0c7 100644
--- a/internal/organization/occupancy_fence_test.go
+++ b/internal/organization/occupancy_fence_test.go
@@ -13,14 +13,23 @@ import (
 )
 
 func TestOccupancyAppendWaitsForCrossProcessOwnershipFence(t *testing.T) {
+	testProjectionAppendFence(t, "occupancy")
+}
+
+func TestGenericAttemptAppendWaitsForCrossProcessOwnershipFence(t *testing.T) {
+	testProjectionAppendFence(t, "attempts")
+}
+
+func testProjectionAppendFence(t *testing.T, kind string) {
+	t.Helper()
 	s := Store{Root: t.TempDir()}
 	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
 	defer cancel()
 	done := make(chan error, 1)
-	path := filepath.Join(s.Root, "work", "occupancy", "paused-event.json")
+	path := filepath.Join(s.Root, "work", kind, "paused-event.json")
 	err := s.withOwnershipLock(func() error {
 		cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestOccupancyFenceProcessHelper$")
-		cmd.Env = append(os.Environ(), "ZEO_OCCUPANCY_FENCE_ROOT="+s.Root)
+		cmd.Env = append(os.Environ(), "ZEO_OCCUPANCY_FENCE_ROOT="+s.Root, "ZEO_WORK_FENCE_KIND="+kind)
 		stdout, err := cmd.StdoutPipe()
 		if err != nil {
 			return err
@@ -54,9 +63,16 @@ func TestOccupancyAppendWaitsForCrossProcessOwnershipFence(t *testing.T) {
 	case <-ctx.Done():
 		t.Fatal("occupancy writer did not finish after fence release")
 	}
-	var event OccupancyEvent
-	if err := s.readAnalysisWork("occupancy", "paused-event", &event); err != nil || event.State != "PAUSED" {
-		t.Fatal("missing canonical paused event after release", event, err)
+	if kind == "attempts" {
+		var attempt Attempt
+		if err := s.readAnalysisWork(kind, "paused-event", &attempt); err != nil || attempt.Validate() != nil || attempt.Occupancy != "PAUSED" {
+			t.Fatal("missing canonical paused attempt after release", attempt, err)
+		}
+	} else {
+		var event OccupancyEvent
+		if err := s.readAnalysisWork(kind, "paused-event", &event); err != nil || event.State != "PAUSED" {
+			t.Fatal("missing canonical paused event after release", event, err)
+		}
 	}
 }
 
@@ -70,6 +86,15 @@ func TestOccupancyFenceProcessHelper(t *testing.T) {
 	attempt := Attempt{AttemptID: "fenced-attempt", Occupancy: "PAUSED"}
 	event := OccupancyEvent{SchemaVersion: 1, EventID: "paused-event", AttemptID: attempt.AttemptID, State: "PAUSED", CreatedAt: now, RecordedAt: now}
 	fmt.Println("occupancy-writer-ready")
+	if os.Getenv("ZEO_WORK_FENCE_KIND") == "attempts" {
+		session := DeliverySession{SessionID: "fenced-session", PacketID: "fenced-packet", Seat: "master"}
+		attempt := Attempt{SchemaVersion: 1, AttemptID: "paused-event", PacketID: session.PacketID, SessionID: session.SessionID, Seat: session.Seat, BindingEventID: "fenced-binding", ProviderSessionID: "fenced-provider", StartedAt: now, Occupancy: "PAUSED"}
+		receipt, err := s.BeginAttempt(session, attempt)
+		if err != nil || receipt.Decision != "AUTHORIZED" {
+			t.Fatal(receipt, err)
+		}
+		return
+	}
 	receipt, err := s.RecordOccupancy(attempt, event)
 	if err != nil || receipt.Decision != "AUTHORIZED" {
 		t.Fatal(receipt, err)
diff --git a/internal/organization/ownership.go b/internal/organization/ownership.go
index cb3376b..f992aa5 100644
--- a/internal/organization/ownership.go
+++ b/internal/organization/ownership.go
@@ -493,7 +493,7 @@ func (s Store) HandoverSession(project Project, packet WorkPacket, predecessorSe
 	if err != nil || handover.Decision == "REFUSED" {
 		return handover, err
 	}
-	return s.writeWork("sessions", successor.SessionID, successor)
+	return s.writeOwnershipWork("sessions", successor.SessionID, successor)
 }
 
 // ReclaimOwnership is the case that actually matters: the holder is gone and
diff --git a/internal/organization/review_findings.go b/internal/organization/review_findings.go
index ad95eb6..a47b3b8 100644
--- a/internal/organization/review_findings.go
+++ b/internal/organization/review_findings.go
@@ -3,6 +3,7 @@ package organization
 import (
 	"crypto/sha256"
 	"encoding/hex"
+	"encoding/json"
 	"errors"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
@@ -20,6 +21,22 @@ type ReviewFindingsRecord struct {
 // own work identity. An AUTHORIZED receipt acknowledges storage only, never
 // independent approval, CI success, or a merge decision.
 func (s Store) RecordReviewFindings(project Project, attemptID string, artifact reviewartifact.Findings, capsule string, subject int64) (Receipt, error) {
+	return s.recordReviewFindings(project, attemptID, artifact, capsule, subject, nil)
+}
+
+// RecordReviewFindingsWithAdmission is a trusted runtime integration boundary.
+// acquire runs after binding/ownership locks and must acquire only later locks
+// (runtime admission/custody), returning their release function. It must not
+// call models/providers or reenter organization mutation. A refusal writes no
+// findings. The hook supplements, never replaces, canonical work authorization.
+func (s Store) RecordReviewFindingsWithAdmission(project Project, attemptID string, artifact reviewartifact.Findings, capsule string, subject int64, acquire func() (func(), error)) (Receipt, error) {
+	if acquire == nil {
+		return Receipt{}, errors.New("organization.review_runtime_admission_required")
+	}
+	return s.recordReviewFindings(project, attemptID, artifact, capsule, subject, acquire)
+}
+
+func (s Store) recordReviewFindings(project Project, attemptID string, artifact reviewartifact.Findings, capsule string, subject int64, acquire func() (func(), error)) (Receipt, error) {
 	var a Attempt
 	if err := s.readAnalysisWork("attempts", attemptID, &a); err != nil {
 		return Receipt{}, err
@@ -59,6 +76,13 @@ func (s Store) RecordReviewFindings(project Project, attemptID string, artifact
 	if len(b) > authorityjson.MaxBytes {
 		return refused(attemptID, errors.New("organization.review_artifact_too_large")), nil
 	}
+	// Own nested slices before invoking runtime code. Its callback cannot
+	// substitute content after validation or change the hashed record identity.
+	var frozen ReviewFindingsRecord
+	if err := json.Unmarshal(b, &frozen); err != nil {
+		return Receipt{}, err
+	}
+	record = frozen
 	sum := sha256.Sum256(b)
 	status, err := s.InspectStatus(project)
 	if err != nil {
@@ -83,6 +107,19 @@ func (s Store) RecordReviewFindings(project Project, attemptID string, artifact
 	var receipt Receipt
 	err = s.WithCurrentBinding(project, expected, func() error {
 		return s.WithOwnershipClaims([]OwnershipClaim{claim}, func() error {
+			if acquire != nil {
+				release, err := acquire()
+				if release != nil {
+					defer release()
+				}
+				if err != nil {
+					return err
+				}
+				if release == nil {
+					return errors.New("organization.review_runtime_admission_required")
+				}
+			}
+			// Admission may have waited; recheck the lease after every lock.
 			if err := reviewWriterBindingCurrent(expected); err != nil {
 				return err
 			}
diff --git a/internal/organization/review_runtime_admission_test.go b/internal/organization/review_runtime_admission_test.go
new file mode 100644
index 0000000..0778bc3
--- /dev/null
+++ b/internal/organization/review_runtime_admission_test.go
@@ -0,0 +1,74 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+	"golang.org/x/sys/unix"
+)
+
+func TestReviewRuntimeAdmissionHoldsLocksAndFreezesContent(t *testing.T) {
+	for _, mode := range []string{"commit", "refuse", "missing-release"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, b, session, input := reviewWorkFixture(t)
+			claim, err := s.BeginReviewAttempt(p, ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1}, b.CapsuleID, 102)
+			if err != nil || claim.State != "CLAIMED" {
+				t.Fatal(claim, err)
+			}
+			artifact := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: input, Status: "FAIL", Coverage: "partial", Findings: []reviewartifact.Finding{{ID: "finding", Severity: "low", Problem: "original problem", SuggestedFix: "inspect source", EvidenceDigests: []string{"sha256:" + strings.Repeat("a", 64)}}}}
+			acquired, released := false, false
+			admit := func() (func(), error) {
+				acquired = true
+				for _, name := range []string{".binding.lock", ".ownership.lock"} {
+					f, err := os.OpenFile(filepath.Join(s.Root, name), os.O_RDWR, 0600)
+					if err != nil {
+						return nil, err
+					}
+					err = unix.Flock(int(f.Fd()), unix.LOCK_EX|unix.LOCK_NB)
+					if err == nil {
+						_ = unix.Flock(int(f.Fd()), unix.LOCK_UN)
+					}
+					_ = f.Close()
+					if !errors.Is(err, unix.EWOULDBLOCK) {
+						return nil, errors.New("runtime admission outside organization locks")
+					}
+				}
+				artifact.Findings[0].Problem = "callback substitution"
+				artifact.Findings[0].EvidenceDigests[0] = "changed"
+				release := func() { released = true }
+				if mode == "refuse" {
+					return release, errors.New("runtime admission refused")
+				}
+				if mode == "missing-release" {
+					return nil, nil
+				}
+				return release, nil
+			}
+			receipt, err := s.RecordReviewFindingsWithAdmission(p, claim.Attempt.AttemptID, artifact, b.CapsuleID, 102, admit)
+			if !acquired || released != (mode != "missing-release") {
+				t.Fatal("incorrect admission lifetime", acquired, released)
+			}
+			if mode == "commit" {
+				if err != nil || receipt.Decision != "AUTHORIZED" {
+					t.Fatal(receipt, err)
+				}
+				record, err := s.ReadReviewFindings(receipt.EventID)
+				if err != nil || record.Artifact.Findings[0].Problem != "original problem" || record.Artifact.Findings[0].EvidenceDigests[0] != "sha256:"+strings.Repeat("a", 64) {
+					t.Fatal("runtime callback changed frozen findings", err)
+				}
+			} else {
+				if err == nil {
+					t.Fatal("runtime refusal ignored")
+				}
+				entries, readErr := os.ReadDir(filepath.Join(s.Root, "work", "review-findings"))
+				if !errors.Is(readErr, os.ErrNotExist) && (readErr != nil || len(entries) != 0) {
+					t.Fatal("refused runtime admission wrote findings", entries, readErr)
+				}
+			}
+		})
+	}
+}
diff --git a/internal/organization/work.go b/internal/organization/work.go
index 39c3b89..1352c33 100644
--- a/internal/organization/work.go
+++ b/internal/organization/work.go
@@ -180,7 +180,7 @@ func (s Store) OpenSession(project Project, packet WorkPacket, session DeliveryS
 	if claimed.Decision == "REFUSED" {
 		return claimed, nil
 	}
-	return s.writeWork("sessions", session.SessionID, session)
+	return s.writeOwnershipWork("sessions", session.SessionID, session)
 }
 func (s Store) BeginAttempt(session DeliverySession, attempt Attempt) (Receipt, error) {
 	if attempt.ReviewInput != nil || reviewAttemptIDPattern.MatchString(attempt.AttemptID) {
@@ -189,7 +189,7 @@ func (s Store) BeginAttempt(session DeliverySession, attempt Attempt) (Receipt,
 	if attempt.Validate() != nil || attempt.SessionID != session.SessionID || attempt.PacketID != session.PacketID || attempt.Seat != session.Seat {
 		return refused(attempt.AttemptID, errors.New("organization.attempt_invalid")), nil
 	}
-	return s.writeWork("attempts", attempt.AttemptID, attempt)
+	return s.writeOwnershipWork("attempts", attempt.AttemptID, attempt)
 }
 
 // RecordOccupancy appends under the ownership fence. Callers must not already
@@ -219,13 +219,7 @@ func (s Store) RecordOccupancy(attempt Attempt, event OccupancyEvent) (Receipt,
 	// append with ownership-fenced commits so ACTIVE cannot change after their
 	// final readback and before their durable effect. This lock does not confer
 	// ownership or change the historical event's authority/validation rules.
-	var receipt Receipt
-	err := s.withOwnershipLock(func() error {
-		var err error
-		receipt, err = s.writeWork("occupancy", event.EventID, event)
-		return err
-	})
-	return receipt, err
+	return s.writeOwnershipWork("occupancy", event.EventID, event)
 }
 func (s Store) Checkpoint(attempt Attempt, id, recordedAt string) (Receipt, error) {
 	// Resolve canonical attempt bytes: a caller cannot strip the opt-in fence.
@@ -247,6 +241,24 @@ func (s Store) checkpoint(attempt Attempt, id, recordedAt string) (Receipt, erro
 	}
 	return s.writeWork("checkpoints", id, map[string]string{"attempt_id": attempt.AttemptID, "recorded_at": recordedAt})
 }
+
+// writeOwnershipWork serializes mutable work-projection inputs with dependent
+// commits. Callers must not hold the ownership lock. Review claim writers already
+// hold it with the binding lock and therefore call writeWork directly.
+// This does not make the preceding claim and this append crash-atomic.
+func (s Store) writeOwnershipWork(kind, id string, value any) (Receipt, error) {
+	if err := validateRecordID(id); err != nil {
+		return Receipt{}, err
+	}
+	var receipt Receipt
+	err := s.withOwnershipLock(func() error {
+		var err error
+		receipt, err = s.writeWork(kind, id, value)
+		return err
+	})
+	return receipt, err
+}
+
 func (s Store) writeWork(kind, id string, value any) (Receipt, error) {
 	if err := validateRecordID(id); err != nil {
 		return Receipt{}, err
```
