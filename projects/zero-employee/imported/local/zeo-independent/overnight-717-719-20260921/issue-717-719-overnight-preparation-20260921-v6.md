# Issues 717 and 719 — overnight preparation checkpoint 6

Status: PREPARED / UNQUALIFIED. No completion, activation or SHIPPED claim.
Repository: rodriveracom/zero-employee
Local branch: codex/ci-review-reliability-20260921 (not pushed)
Source head: 4afe021488c6f6b5bce1e9bc690c825ed0d5d6bb
Exact patch baseline: ab7b9219181db61fc1b082f3b1156cbd92264b43 (checkpoint 5)

Prepared review grants derive exact admitted source identity and bounded resource
scope from canonical work. Grants pin the physical journal path; redirected
aliases cannot retain authority merely by preserving record bytes. The shared
job journal freezes capability identity and refuses relabeling. Shared generation
retention preserves exclusive intent and invalid/truncated transport-valid output
without authorizing replay. The production review dispatcher remains CLOSED.

Source review found cross-journal admission races. Prerequisite changes order
exceptional recovery binding before lifecycle admission, revalidate after waits,
serialize occupancy writes under ownership, and serialize endpoint-state writes
under the existing custody file lock. Prepared process fixtures accompany these
changes. These are prerequisites, not a completed execution fence or dispatcher.
An earlier owned-job fixture incorrectly used generic test authority; it was
corrected to actual owned grant admission. No behavioral PASS is claimed.

Validation: gofmt, whitespace and static commit checks only. Candidate compilation,
behavioral tests, model invocation and full qualification have NOT run. No venue
borrowed/started, no source push, no activation. The old ed1e4b96 qualification
request does not cover this source; a fresh exact-head request and named execution
venue delegation remain required under ruling 5754861521.

Open: review admission/launch/selection/delivery/recovery integration, the full
719 orchestration/work-ledger program, C1 nondestructive custody recovery, act9,
current-head PR132 App attestation and reserved operational acts. All broader
717/719 requirements remain in scope. The root pin is not an inode/lifetime fence.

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

## Exact source patch since checkpoint 5

```diff
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index e966fa1..a7acc34 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -451,3 +451,150 @@ fallback fence. All remain unexecuted. General reconciliation without --next and
 Serve still use the original destructive fencing; C1 remains unresolved. Durable
 recovery from a crash after owner removal but before terminal recording remains
 an explicit outstanding gap.
+
+## Review assignment in the existing inference grant store
+
+ProvisionReviewAssignment now derives an inert capability-specific grant from
+current canonical work and ReadReviewRequest. It requires explicit review and
+review-delivery scopes, exact claim/source identity, current endpoint/binding/
+work ownership, and the existing bounded profile/resource envelopes with one
+slot and one generation/effect allowance. The existing assignment verifier
+rechecks the review input, request digest, baselines and exact source target;
+model-supplied metadata cannot replace them. The existing grant store is reused;
+no new resource ledger is introduced and provisioning does not consume resources.
+
+Optional capability/review-input fields preserve historical evidence-map bytes.
+The current job transaction explicitly refuses non-map capabilities, including
+these prepared review grants, until the review dispatcher/admission/retention/
+recovery path is implemented. This staging refusal prevents accidental execution
+through the map handler; it is not a claim that review inference is operational.
+Prepared fixtures cover admitted scope, derived identity, changed proof, missing
+source, bounded resources, released ownership and no ledger mutation after a
+refused job. They remain unexecuted. Full cross-journal commit fencing and actual
+model/profile review qualification are still required before execution.
+
+## Review generation retention through the existing worker protocol
+
+The existing generation intent/result protocol now accepts capability-specific
+validation while preserving evidence-map behavior and its historical record
+shape. The review wrapper binds the exact request digest, builds trusted input,
+requires a single generation and the prepared greedy profile, then uses the same
+exclusive durable intent before the transport call. Transport-valid invalid or
+truncated content retains its result digest, bytes and observed output tokens;
+transport failure keeps result absent, not fabricated zero usage. An existing
+intent refuses another call even if the prior result was invalid or unknown.
+Fixed review-invalid/truncated diagnostic codes are retained without raw errors.
+
+Prepared fixtures require intent-before-call, rejected-output retention, unknown
+transport-result absence, no replay, and no intent/call after changed digest,
+unadmitted sampling/call count, revoked authorization or cancellation. They
+remain unexecuted. The production dispatcher is still closed for review grants;
+this shared retention implementation alone does not launch or admit review jobs.
+Profile/engine admission, atomic work fencing, selection, delivery and recovery
+integration remain necessary before enabling the capability.
+
+## Frozen capability identity in the shared job journal
+
+EvidenceJob now carries an optional capability discriminator, omitted for all
+historical map jobs. The atomic transaction freezes it with the source tuple:
+a later revision cannot reinterpret map as review or review as map. Unknown
+capabilities and non-map jobs without owned execution metadata are invalid.
+Existing map admission, source loading, generation authorization, worker dispatch,
+selection, scheduled-job matching and delivery explicitly refuse review jobs.
+The production journal staging refusal remains until the complete review path
+is connected; this change does not enable any inference.
+
+Prepared fixtures use actual owned-grant admission to exercise map-job capability
+mutation refusal, generic-authority bypass refusal, review-grant relabeling as a
+map job, and unchanged resource state after each refusal. Source review corrected
+an initial fixture that incorrectly tried to admit owned jobs with a generic
+test authority; production deliberately forbids that. Other fixtures cover
+missing execution/ownership, unknown capability, omitted legacy serialization
+and refusal before worker/source dependencies are touched. They remain
+unexecuted. Positive review revision/selection/delivery/recovery and atomic
+source-work fencing remain outstanding before dispatch can be opened.
+
+Cross-journal source review confirms the remaining race: the inference commit
+holds its admission lock while assignment verification reads the organization
+binding/work journal, but those reads do not hold the organization binding and
+ownership locks through the commit. The organization exposes the established
+binding-then-ownership lock order. Any integration must acquire those before
+inference admission, preserve independent recovery after actor revocation, and
+pin/recheck the endpoint's binding-root identity; simply adding an organization
+lock inside AuthorizeEvidence could invert ordering or fence the wrong root.
+No claim is made that this race has been fixed by readback checks alone.
+
+Review grants now retain the resolved absolute private organization-journal
+root. Provisioning creates or repairs no directory. Verification requires the
+endpoint to resolve to that same root, then reads the pinned path. Redirecting
+an endpoint alias to a moved journal therefore refuses the grant even when its
+canonical source records remain unchanged. Historical map grants omit the field;
+a root pin on a map grant is rejected rather than silently ignored.
+
+Prepared fixtures cover changed/missing pins, alias redirection with retained
+source bytes, and refusal of a public journal without permission repair or grant
+persistence. These fixtures remain unexecuted. This is a physical-path pin,
+not an inode pin or protection against concurrent host filesystem replacement.
+It acquires no organization locks and does not resolve the cross-journal race.
+The review dispatcher remains disabled pending that integration and qualification.
+
+Further lock tracing found prerequisites to that integration:
+
+- `RegisterExceptionalRecoveryEndpoint` currently holds lifecycle admission
+  before acquiring the organization binding lock. Adding a binding-before-
+  admission review transaction without changing that path would introduce a
+  real lock-order inversion; the proposed order above is not yet system-wide.
+- Endpoint registration bytes are immutable, but endpoint state events use
+  only the Store's process-local mutex. A separate Store/process can retire or
+  disconnect an endpoint while another transaction holds lifecycle admission.
+  A process-local mutex alone cannot provide the required execution fence.
+- `RecordOccupancy` currently writes immutable occupancy events without the
+  organization ownership lock. Holding binding and ownership locks therefore
+  does not alone prevent ACTIVE from becoming PAUSED during a dependent commit.
+
+The next implementation must coordinate these mutation paths, retain recovery
+after authority revocation, and qualify cross-process races and lock ordering
+before enabling review execution. Additional readbacks cannot substitute for
+that coordination. No locking fix or successful race qualification is claimed.
+
+The exceptional-recovery registration prerequisite now acquires organization
+binding before lifecycle admission. Preliminary qualification/admission reads
+hold neither lock; production admission is rechecked under both, and the exact
+predecessor retirement/custody checks and final qualification remain inside the
+commit boundary. Successor endpoint validity is checked again after the final
+verification, so lock or verification waits cannot reuse its earlier lifetime
+check. Registration still creates only a disconnected exceptional endpoint.
+
+The existing triad-fence fixture now probes both actual file locks through
+separate open file descriptions: neither may be held at initial verification,
+and both must be held at final verification. This fixture remains unexecuted;
+it does not prove the remaining endpoint/occupancy cross-process fences or all
+system lock ordering. Those prerequisites remain open.
+
+Occupancy appends now use the existing organization ownership file lock after
+event validation. A dependent commit holding that lock can read ACTIVE and keep
+the occupancy projection stable through its effect. This does not grant work
+ownership or change the historical occupancy event admission rules. Callers
+must not invoke RecordOccupancy from an ownership-locked callback; source review
+found no such existing caller.
+
+A prepared child-process fixture holds ownership in the parent, waits for the
+writer's readiness signal, checks that no PAUSED event appears while fenced,
+then releases and requires canonical PAUSED readback. It remains unexecuted and
+uses a bounded observation window, not a scheduler-level proof. Endpoint-state
+serialization and integration of the full dependent transaction remain open;
+review execution is still disabled.
+
+Endpoint-state appends now acquire the existing endpoint-run file lock under
+Store.mu, matching retirement and restore-failure escalation, whose private
+append calls already hold both locks. That file lock is nonblocking: contention
+returns the existing ErrEndpointRunBusy before any event write. A dependent
+admission can therefore fence endpoint state and custody together across Store
+instances/processes. No provider retry or lifecycle activation is added.
+
+A prepared child-process fixture requires busy refusal and unchanged ACTIVE
+state/event journal while the parent holds custody, then exactly one DISCONNECTED
+event after release. It remains unexecuted. Rotation's callers do not hold the
+custody lock when invoking TransitionEndpoint; their existing error paths still
+apply. Full review transaction/launch integration and contention qualification
+remain required before execution is enabled.
diff --git a/internal/lifecycle/endpoint_state_fence_test.go b/internal/lifecycle/endpoint_state_fence_test.go
new file mode 100644
index 0000000..7583309
--- /dev/null
+++ b/internal/lifecycle/endpoint_state_fence_test.go
@@ -0,0 +1,76 @@
+package lifecycle
+
+import (
+	"context"
+	"errors"
+	"os"
+	"os/exec"
+	"testing"
+	"time"
+)
+
+func TestEndpointStateAppendUsesCrossProcessCustodyFence(t *testing.T) {
+	runtimeRoot := t.TempDir()
+	s, err := NewStore(runtimeRoot)
+	if err != nil {
+		t.Fatal(err)
+	}
+	e := endpointAt(time.Now().UTC())
+	if err := s.PutEndpoint(e); err != nil {
+		t.Fatal(err)
+	}
+	release, err := s.lockEndpointRun(e.EndpointID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	held := true
+	defer func() {
+		if held {
+			release()
+		}
+	}()
+	run := func(expect string) {
+		t.Helper()
+		ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
+		defer cancel()
+		cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestEndpointStateFenceProcessHelper$")
+		cmd.Env = append(os.Environ(), "ZEO_ENDPOINT_STATE_ROOT="+runtimeRoot, "ZEO_ENDPOINT_STATE_ID="+e.EndpointID, "ZEO_ENDPOINT_STATE_EXPECT="+expect)
+		if output, err := cmd.CombinedOutput(); err != nil {
+			t.Fatalf("endpoint state helper: %v %s", err, output)
+		}
+	}
+	run("busy")
+	if events, err := s.EndpointEvents(e.EndpointID); err != nil || len(events) != 0 {
+		t.Fatal("busy writer changed state journal", events, err)
+	}
+	if current, err := s.Endpoint(e.EndpointID); err != nil || current.State != EndpointActive {
+		t.Fatal("busy writer changed endpoint", current.State, err)
+	}
+	release()
+	held = false
+	run("commit")
+	if events, err := s.EndpointEvents(e.EndpointID); err != nil || len(events) != 1 || events[0].To != EndpointDisconnected {
+		t.Fatal("released writer did not commit exactly one transition", events, err)
+	}
+}
+
+func TestEndpointStateFenceProcessHelper(t *testing.T) {
+	root := os.Getenv("ZEO_ENDPOINT_STATE_ROOT")
+	if root == "" {
+		t.Skip("owned child only")
+	}
+	s, err := NewStore(root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	err = s.TransitionEndpoint(os.Getenv("ZEO_ENDPOINT_STATE_ID"), EndpointActive, EndpointDisconnected, "fixture state fence")
+	if os.Getenv("ZEO_ENDPOINT_STATE_EXPECT") == "busy" {
+		if !errors.Is(err, ErrEndpointRunBusy) {
+			t.Fatal("held custody fence did not refuse state append", err)
+		}
+		return
+	}
+	if err != nil {
+		t.Fatal(err)
+	}
+}
diff --git a/internal/lifecycle/evidence_assignment.go b/internal/lifecycle/evidence_assignment.go
index d570f61..3b0e239 100644
--- a/internal/lifecycle/evidence_assignment.go
+++ b/internal/lifecycle/evidence_assignment.go
@@ -6,6 +6,7 @@ import (
 
 	"github.com/zeroemployeeorg/zero-employee/internal/evidencemap"
 	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
 )
 
 const EvidenceMapCapability = "evidence.map_claims.v1"
@@ -24,13 +25,16 @@ func (s *Store) SubmitAssignedEvidenceMap(jobID, grantID, attemptID, profileSHA2
 // EvidenceAssignment binds a grant to the existing admitted work journal and
 // endpoint. The control plane derives it from records, not actor-supplied roles.
 type EvidenceAssignment struct {
-	QualificationOnly bool     `json:"qualification_only,omitempty"`
-	TaskFamily        string   `json:"task_family,omitempty"`
-	SessionID         string   `json:"session_id"`
-	WorkAttemptID     string   `json:"work_attempt_id"`
-	InputSHA256       string   `json:"input_sha256"`
-	Candidate         string   `json:"candidate"`
-	SourceReferences  []string `json:"source_references"`
+	BindingRoot       string                `json:"binding_root,omitempty"`
+	Capability        string                `json:"capability,omitempty"`
+	ReviewInput       *reviewartifact.Input `json:"review_input,omitempty"`
+	QualificationOnly bool                  `json:"qualification_only,omitempty"`
+	TaskFamily        string                `json:"task_family,omitempty"`
+	SessionID         string                `json:"session_id"`
+	WorkAttemptID     string                `json:"work_attempt_id"`
+	InputSHA256       string                `json:"input_sha256"`
+	Candidate         string                `json:"candidate"`
+	SourceReferences  []string              `json:"source_references"`
 }
 
 func evidenceSourceReferences(input evidencemap.Input) []string {
@@ -86,6 +90,16 @@ func (s *Store) verifyEvidenceAssignment(g EvidenceGrant) error {
 	if err != nil || endpoint.OrganizationID != g.OrganizationID || endpoint.Generation != g.Generation || endpoint.EndpointID != g.ActorID || endpoint.State != EndpointActive || !s.now().Before(endpoint.OwnershipExpiresAt) {
 		return ErrEvidenceAuthority
 	}
+	if proof.Capability == ReviewFindingsCapability {
+		root, err := canonicalReviewBindingRoot(endpoint.BindingRoot)
+		if err != nil || proof.BindingRoot != root {
+			return ErrEvidenceAuthority
+		}
+		// Read and later fence the pinned physical journal, not an endpoint alias.
+		endpoint.BindingRoot = proof.BindingRoot
+	} else if proof.BindingRoot != "" {
+		return ErrEvidenceAuthority
+	}
 	if err := (OrganizationBindingVerifier{}).VerifyBinding(endpoint); err != nil {
 		return ErrEvidenceAuthority
 	}
@@ -96,7 +110,7 @@ func (s *Store) verifyEvidenceAssignment(g EvidenceGrant) error {
 	project := organization.Project{SchemaVersion: version, OrganizationID: endpoint.OrganizationID, ProjectID: endpoint.ProjectID, Seats: endpoint.DeclaredSeats}
 	workStore := organization.Store{Root: endpoint.BindingRoot}
 	work, err := workStore.AnalysisWorkStatusFor(g.AssignmentID)
-	if err != nil || work.Packet.Validate(project) != nil || work.Packet.OwnerSeat != endpoint.Seat || work.Session.Seat != endpoint.Seat || work.Attempt.Seat != endpoint.Seat || work.Session.SessionID != proof.SessionID || work.Session.ProviderSessionID != endpoint.ProviderSessionID || work.Session.BindingEventID != endpoint.BindingID || work.Attempt.AttemptID != proof.WorkAttemptID || work.Attempt.ProviderSessionID != endpoint.ProviderSessionID || work.Attempt.BindingEventID != endpoint.BindingID || work.Occupancy.State != "ACTIVE" || !slices.Contains(work.Packet.Scope, EvidenceMapCapability) || !slices.Contains(work.Packet.Scope, "evidence.deliver_to_assignment.v1") {
+	if err != nil || work.Packet.Validate(project) != nil || work.Packet.OwnerSeat != endpoint.Seat || work.Session.Seat != endpoint.Seat || work.Attempt.Seat != endpoint.Seat || work.Session.SessionID != proof.SessionID || work.Session.ProviderSessionID != endpoint.ProviderSessionID || work.Session.BindingEventID != endpoint.BindingID || work.Attempt.AttemptID != proof.WorkAttemptID || work.Attempt.ProviderSessionID != endpoint.ProviderSessionID || work.Attempt.BindingEventID != endpoint.BindingID || work.Occupancy.State != "ACTIVE" {
 		return ErrEvidenceAuthority
 	}
 	// ACTIVE occupancy is retained history, not proof that its session still
@@ -105,6 +119,18 @@ func (s *Store) verifyEvidenceAssignment(g EvidenceGrant) error {
 	if err != nil || !held || claim.State != organization.OwnershipHeld || claim.PacketID != work.Packet.PacketID || claim.SessionID != work.Session.SessionID || claim.Seat != work.Packet.OwnerSeat {
 		return ErrEvidenceAuthority
 	}
+	switch proof.Capability {
+	case "":
+		if proof.ReviewInput != nil || !slices.Contains(work.Packet.Scope, EvidenceMapCapability) || !slices.Contains(work.Packet.Scope, "evidence.deliver_to_assignment.v1") {
+			return ErrEvidenceAuthority
+		}
+	case ReviewFindingsCapability:
+		if err := verifyReviewAssignmentSource(workStore, work, proof); err != nil {
+			return err
+		}
+	default:
+		return ErrEvidenceAuthority
+	}
 	family, familyErr := evidenceTaskFamily(work.Packet.Scope)
 	if familyErr != nil || proof.TaskFamily != family || proof.QualificationOnly != slices.Contains(work.Packet.Scope, evidenceQualificationScope) {
 		return ErrEvidenceAuthority
diff --git a/internal/lifecycle/evidence_capability_test.go b/internal/lifecycle/evidence_capability_test.go
new file mode 100644
index 0000000..b4174d5
--- /dev/null
+++ b/internal/lifecycle/evidence_capability_test.go
@@ -0,0 +1,112 @@
+package lifecycle
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+)
+
+func capabilityTransaction(capability string) EvidenceTransaction {
+	t := evidenceTestAdmission("capability-job")
+	t.Job.Capability = capability
+	t.Job.Ownership = &EvidenceOwnership{GrantID: "fixture-grant", AttemptID: "fixture-attempt"}
+	now := time.Now().UTC()
+	t.Job.Execution = &EvidenceExecution{ProfileSHA256: strings.Repeat("c", 64), AdmittedAt: now, Deadline: now.Add(time.Minute)}
+	return t
+}
+
+func TestOwnedMapJobCannotChangeCapabilityOrUseGenericAuthority(t *testing.T) {
+	s := ownedStore(t, t.TempDir())
+	g := ownedGrant()
+	if err := s.ProvisionEvidenceGrant(g); err != nil {
+		t.Fatal(err)
+	}
+	job := capabilityTransaction("").Job
+	job.Ownership = nil
+	if _, err := s.AdmitOwnedEvidence(job, g.ID, "fixture-attempt", g.ActorID); err != nil {
+		t.Fatal(err)
+	}
+	before, err := s.readEvidenceState()
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, generic := range []bool{false, true} {
+		changed := before.Jobs[job.ID]
+		changed.Capability = ReviewFindingsCapability
+		changed.Revision++
+		tx := EvidenceTransaction{SchemaVersion: 1, ID: "change-capability", ExpectedJobRevision: 1, Job: changed}
+		var authority EvidenceAuthority = &evidenceJournalAuthority{store: s, principal: g.WorkerID}
+		if generic {
+			authority = evidenceTestAuthority{limit: 10}
+		}
+		if _, err := s.CommitEvidenceTransaction(tx, authority); !errors.Is(err, ErrEvidenceAuthority) {
+			t.Fatal("owned capability bypass accepted", generic, err)
+		}
+		after, err := s.readEvidenceState()
+		if err != nil || !reflect.DeepEqual(before, after) {
+			t.Fatal("refusal changed obligations", err)
+		}
+	}
+}
+
+func TestReviewGrantCannotBeRelabeledAsMapJob(t *testing.T) {
+	s, g, _, _ := assignedReviewFixture(t, true)
+	if err := s.ProvisionReviewAssignment(g); err != nil {
+		t.Fatal(err)
+	}
+	stored, err := s.readEvidenceGrant(g.ID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	job := capabilityTransaction("").Job
+	job.Ownership = nil
+	job.OrganizationID, job.AssignmentID, job.EndpointID, job.Generation = g.OrganizationID, g.AssignmentID, g.EndpointID, g.Generation
+	job.RequestSHA256 = stored.Assignment.InputSHA256
+	job.Execution.ProfileSHA256 = g.Resources.ProfileSHA256
+	before, err := s.readEvidenceState()
+	if err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.AdmitOwnedEvidence(job, g.ID, "fixture-attempt", g.ActorID); !errors.Is(err, ErrEvidenceAuthority) {
+		t.Fatal("review grant laundered through map job", err)
+	}
+	after, err := s.readEvidenceState()
+	if err != nil || !reflect.DeepEqual(before, after) {
+		t.Fatal("refusal changed obligations", err)
+	}
+}
+
+func TestEvidenceCapabilityRequiresKnownOwnedExecutionAndPreservesLegacyBytes(t *testing.T) {
+	legacy := evidenceTestAdmission("legacy")
+	raw, err := json.Marshal(legacy.Job)
+	if err != nil || strings.Contains(string(raw), "capability") {
+		t.Fatal("legacy job shape changed", string(raw), err)
+	}
+	for _, mutate := range []func(*EvidenceTransaction){
+		func(x *EvidenceTransaction) { x.Job.Capability = "unadmitted" },
+		func(x *EvidenceTransaction) { x.Job.Ownership = nil },
+		func(x *EvidenceTransaction) { x.Job.Execution = nil },
+	} {
+		candidate := capabilityTransaction(ReviewFindingsCapability)
+		mutate(&candidate)
+		if err := candidate.validate(); !errors.Is(err, ErrEvidenceInvalid) {
+			t.Fatal("invalid capability shape accepted", err)
+		}
+	}
+}
+
+func TestMapWorkerAndReaderRejectReviewBeforeAnyDependency(t *testing.T) {
+	job := capabilityTransaction(ReviewFindingsCapability).Job
+	// Nil dependencies prove the capability refuses before source reads,
+	// capacity admission, credential construction or process launch.
+	if err := (&EvidenceWorker{}).execute(context.Background(), job); !errors.Is(err, ErrEvidenceInvalid) {
+		t.Fatal(err)
+	}
+	if _, err := (&Store{}).EvidenceInput(job); !errors.Is(err, ErrEvidenceInvalid) {
+		t.Fatal(err)
+	}
+}
diff --git a/internal/lifecycle/evidence_delivery.go b/internal/lifecycle/evidence_delivery.go
index aebaad4..7d9595b 100644
--- a/internal/lifecycle/evidence_delivery.go
+++ b/internal/lifecycle/evidence_delivery.go
@@ -27,7 +27,7 @@ func (s *Store) EvidenceDeliveryCommand(jobID string) (LifecycleCommand, error)
 		return command, err
 	}
 	j, ok := state.Jobs[jobID]
-	if !ok || j.Ownership == nil || j.Execution == nil || !validEvidenceDigest(j.ResultSHA256) {
+	if !ok || j.Capability != "" || j.Ownership == nil || j.Execution == nil || !validEvidenceDigest(j.ResultSHA256) {
 		return command, ErrEvidenceAuthority
 	}
 	intent, ok := state.Outbox["evidence-"+jobID]
diff --git a/internal/lifecycle/evidence_generation.go b/internal/lifecycle/evidence_generation.go
index d043124..5e57b74 100644
--- a/internal/lifecycle/evidence_generation.go
+++ b/internal/lifecycle/evidence_generation.go
@@ -57,7 +57,7 @@ func (w *EvidenceWorker) authorizeGeneration(j EvidenceJob) error {
 		return err
 	}
 	current, ok := jobs[j.ID]
-	if !ok || current.AccountingClosed || current.ResultSHA256 != "" || current.Ownership == nil || j.Ownership == nil || current.Ownership.AttemptID != j.Ownership.AttemptID || current.Ownership.GrantID != j.Ownership.GrantID || current.Ownership.Engine == nil || current.Execution == nil || current.Execution.ProfileSHA256 != w.Profile.Digest() || current.RequestSHA256 != j.RequestSHA256 || !w.Store.now().Before(current.Execution.Deadline) {
+	if !ok || current.Capability != "" || j.Capability != "" || current.AccountingClosed || current.ResultSHA256 != "" || current.Ownership == nil || j.Ownership == nil || current.Ownership.AttemptID != j.Ownership.AttemptID || current.Ownership.GrantID != j.Ownership.GrantID || current.Ownership.Engine == nil || current.Execution == nil || current.Execution.ProfileSHA256 != w.Profile.Digest() || current.RequestSHA256 != j.RequestSHA256 || !w.Store.now().Before(current.Execution.Deadline) {
 		return ErrEvidenceAuthority
 	}
 	g, err := w.Store.readEvidenceGrant(current.Ownership.GrantID)
@@ -95,7 +95,19 @@ type evidenceGenerationRecord struct {
 // sample refuses selection of the entire series. The final ordinal is fixed in
 // advance, never selected by quality. Warm labels refer to this SAME live engine.
 func runEvidenceGenerations(ctx context.Context, input evidencemap.Input, request []byte, dir string, profile EvidenceProfile, authorize func() error, generate func(context.Context, []byte, int) (inferenceadapter.Result, error)) (inferenceadapter.Result, error) {
-	if profile.validateGenerationPolicy() != nil || authorize == nil || generate == nil {
+	return runRetainedGenerations(ctx, request, dir, profile, authorize, generate, func(generated inferenceadapter.Result) error {
+		if generated.FinishReason != "stop" {
+			return evidencemap.ErrInvalid
+		}
+		_, err := evidencemap.ValidateResult(input, []byte(generated.Content))
+		return err
+	})
+}
+
+// The existing exclusive intent and generation evidence format are shared by
+// capabilities; a validator changes interpretation, never call/retry authority.
+func runRetainedGenerations(ctx context.Context, request []byte, dir string, profile EvidenceProfile, authorize func() error, generate func(context.Context, []byte, int) (inferenceadapter.Result, error), validate func(inferenceadapter.Result) error) (inferenceadapter.Result, error) {
+	if profile.validateGenerationPolicy() != nil || authorize == nil || generate == nil || validate == nil {
 		return inferenceadapter.Result{}, ErrEvidenceInvalid
 	}
 	var last inferenceadapter.Result
@@ -133,11 +145,7 @@ func runEvidenceGenerations(ctx context.Context, input evidencemap.Input, reques
 			}
 			sum := sha256.Sum256(raw)
 			record.ResultSHA256 = hex.EncodeToString(sum[:])
-			if generated.FinishReason != "stop" {
-				validationErr = evidencemap.ErrInvalid
-			} else {
-				_, validationErr = evidencemap.ValidateResult(input, []byte(generated.Content))
-			}
+			validationErr = validate(generated)
 			record.StructurallyValid = validationErr == nil
 		}
 		if validationErr != nil {
diff --git a/internal/lifecycle/evidence_map.go b/internal/lifecycle/evidence_map.go
index a88ecdf..9aa7587 100644
--- a/internal/lifecycle/evidence_map.go
+++ b/internal/lifecycle/evidence_map.go
@@ -19,7 +19,7 @@ func (s *Store) SelectEvidenceMap(jobID, attemptID, principal string, revision u
 		return EvidenceTransactionReceipt{}, err
 	}
 	j, ok := state.Jobs[jobID]
-	if !ok || j.Ownership == nil || j.Ownership.AttemptID != attemptID {
+	if !ok || j.Capability != "" || j.Ownership == nil || j.Ownership.AttemptID != attemptID {
 		return EvidenceTransactionReceipt{}, ErrEvidenceAuthority
 	}
 	fingerprint, err := input.Fingerprint()
diff --git a/internal/lifecycle/evidence_outcome.go b/internal/lifecycle/evidence_outcome.go
index de57f1b..9a895a3 100644
--- a/internal/lifecycle/evidence_outcome.go
+++ b/internal/lifecycle/evidence_outcome.go
@@ -21,7 +21,7 @@ var (
 )
 
 func evidenceDiagnosticErrors() []error {
-	return []error{errEvidenceMemoryStop, errEvidenceFootprintRead, errEvidenceFootprintParse, errEvidencePressureRead, errEvidenceHostMemoryRead, errEvidenceIncarnation, evidencemap.ErrInvalid, inferenceadapter.ErrRequest, inferenceadapter.ErrBackend, inferenceadapter.ErrConfiguration, ErrEvidenceAuthority, ErrEvidenceInvalid, context.DeadlineExceeded, context.Canceled}
+	return []error{errEvidenceMemoryStop, errEvidenceFootprintRead, errEvidenceFootprintParse, errEvidencePressureRead, errEvidenceHostMemoryRead, errEvidenceIncarnation, evidencemap.ErrInvalid, inferenceadapter.ErrReviewResult, inferenceadapter.ErrReviewTruncated, inferenceadapter.ErrRequest, inferenceadapter.ErrBackend, inferenceadapter.ErrConfiguration, ErrEvidenceAuthority, ErrEvidenceInvalid, context.DeadlineExceeded, context.Canceled}
 }
 
 type evidenceWorkerOutcome struct {
diff --git a/internal/lifecycle/evidence_ownership.go b/internal/lifecycle/evidence_ownership.go
index 321e0fc..774fbec 100644
--- a/internal/lifecycle/evidence_ownership.go
+++ b/internal/lifecycle/evidence_ownership.go
@@ -156,6 +156,11 @@ func (a *evidenceJournalAuthority) AuthorizeEvidence(t EvidenceTransaction) ([]S
 		return nil, err
 	}
 	j := t.Job
+	// The current job dispatcher accepts evidence maps only. Retained review
+	// grants are preparation, not permission to run them through that handler.
+	if j.Capability != "" || (g.Assignment != nil && g.Assignment.Capability != "") {
+		return nil, ErrEvidenceAuthority
+	}
 	if g.Resources != nil && (j.Execution == nil || j.Execution.ProfileSHA256 != g.Resources.ProfileSHA256) {
 		return nil, ErrEvidenceAuthority
 	}
diff --git a/internal/lifecycle/evidence_schedule.go b/internal/lifecycle/evidence_schedule.go
index f4025ed..eb0e892 100644
--- a/internal/lifecycle/evidence_schedule.go
+++ b/internal/lifecycle/evidence_schedule.go
@@ -193,7 +193,7 @@ func (s *Store) EvidenceSchedules() ([]EvidenceScheduleStatus, error) {
 
 func (p EvidenceSchedule) matches(j EvidenceJob) bool {
 	fingerprint, err := p.Input.Fingerprint()
-	return err == nil && j.ID == p.jobID() && j.Execution != nil && j.Ownership != nil && j.Ownership.GrantID == p.GrantID && j.Execution.ProfileSHA256 == p.ProfileSHA256 && j.RequestSHA256 == fingerprint
+	return err == nil && j.Capability == "" && j.ID == p.jobID() && j.Execution != nil && j.Ownership != nil && j.Ownership.GrantID == p.GrantID && j.Execution.ProfileSHA256 == p.ProfileSHA256 && j.RequestSHA256 == fingerprint
 }
 
 func readEvidenceScheduleJSON(path string, target any, maximum int64) error {
diff --git a/internal/lifecycle/evidence_transaction.go b/internal/lifecycle/evidence_transaction.go
index 5b4ef28..52bdf2f 100644
--- a/internal/lifecycle/evidence_transaction.go
+++ b/internal/lifecycle/evidence_transaction.go
@@ -35,6 +35,7 @@ var (
 // EvidenceJob identifies a frozen job revision. Result selection and delivery
 // are different facts: a persisted outbox intent is never an actor receipt.
 type EvidenceJob struct {
+	Capability       string             `json:"capability,omitempty"`
 	Execution        *EvidenceExecution `json:"execution,omitempty"`
 	Ownership        *EvidenceOwnership `json:"ownership,omitempty"`
 	ID               string             `json:"id"`
@@ -115,6 +116,12 @@ func validEvidenceJobID(id string) bool {
 
 func (t EvidenceTransaction) validate() error {
 	j := t.Job
+	if j.Capability != "" && j.Capability != ReviewFindingsCapability {
+		return ErrEvidenceInvalid
+	}
+	if j.Capability != "" && (j.Ownership == nil || j.Execution == nil) {
+		return ErrEvidenceInvalid
+	}
 	if !validEvidenceJobID(j.ID) {
 		return ErrEvidenceInvalid
 	}
@@ -285,7 +292,7 @@ func (s *Store) commitEvidenceTransaction(t EvidenceTransaction, authority Evide
 		}
 		if previous.Revision != t.ExpectedJobRevision || previous.OrganizationID != t.Job.OrganizationID ||
 			previous.AssignmentID != t.Job.AssignmentID || previous.EndpointID != t.Job.EndpointID ||
-			previous.Generation != t.Job.Generation || previous.RequestSHA256 != t.Job.RequestSHA256 ||
+			previous.Generation != t.Job.Generation || previous.RequestSHA256 != t.Job.RequestSHA256 || previous.Capability != t.Job.Capability ||
 			(previous.ResultSHA256 != "" && previous.ResultSHA256 != t.Job.ResultSHA256) {
 			return zero, ErrEvidenceConflict
 		}
diff --git a/internal/lifecycle/evidence_work.go b/internal/lifecycle/evidence_work.go
index b54611b..a273a3b 100644
--- a/internal/lifecycle/evidence_work.go
+++ b/internal/lifecycle/evidence_work.go
@@ -17,7 +17,7 @@ import (
 // The source snapshot is immutable before the atomic job/charge transaction.
 func (s *Store) AdmitEvidenceMap(j EvidenceJob, grantID, attemptID, principal, profileSHA256 string, input evidencemap.Input) (EvidenceTransactionReceipt, error) {
 	fingerprint, err := input.Fingerprint()
-	if err != nil || !validEvidenceDigest(profileSHA256) || j.Execution != nil {
+	if err != nil || !validEvidenceDigest(profileSHA256) || j.Execution != nil || j.Capability != "" {
 		return EvidenceTransactionReceipt{}, ErrEvidenceInvalid
 	}
 	g, err := s.readEvidenceGrant(grantID)
@@ -70,7 +70,7 @@ func (s *Store) EvidenceJobs() (map[string]EvidenceJob, error) {
 
 func (s *Store) EvidenceInput(j EvidenceJob) (evidencemap.Input, error) {
 	var input evidencemap.Input
-	if !validEvidenceDigest(j.RequestSHA256) {
+	if j.Capability != "" || !validEvidenceDigest(j.RequestSHA256) {
 		return input, ErrEvidenceInvalid
 	}
 	f, err := os.OpenFile(filepath.Join(s.Root, "evidence-inputs", j.RequestSHA256+".json"), os.O_RDONLY|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0)
diff --git a/internal/lifecycle/evidence_worker.go b/internal/lifecycle/evidence_worker.go
index d88c05b..0fad3d7 100644
--- a/internal/lifecycle/evidence_worker.go
+++ b/internal/lifecycle/evidence_worker.go
@@ -188,7 +188,7 @@ func (w *EvidenceWorker) Tick(ctx context.Context) error {
 }
 
 func (w *EvidenceWorker) execute(parent context.Context, j EvidenceJob) (resultErr error) {
-	if !validEvidenceJobID(j.ID) {
+	if !validEvidenceJobID(j.ID) || j.Capability != "" {
 		return ErrEvidenceInvalid
 	}
 	grant, grantErr := w.Store.readEvidenceGrant(j.Ownership.GrantID)
diff --git a/internal/lifecycle/exceptional_recovery.go b/internal/lifecycle/exceptional_recovery.go
index b95f823..232f592 100644
--- a/internal/lifecycle/exceptional_recovery.go
+++ b/internal/lifecycle/exceptional_recovery.go
@@ -18,21 +18,16 @@ func (c *Controller) RegisterExceptionalRecoveryEndpoint(prior, next ActorEndpoi
 	}
 	c.mu.Lock()
 	defer c.mu.Unlock()
-	release, err := c.Store.lockAdmissionTransaction()
-	if err != nil {
-		return err
-	}
-	defer release()
-	if err = verify(); err != nil {
+	if err := verify(); err != nil {
 		return err
 	}
-	if err = c.Store.VerifyProductionEndpointAdmission(prior, true); err != nil {
+	if err := c.Store.VerifyProductionEndpointAdmission(prior, true); err != nil {
 		return err
 	}
 	if prior.Seat != "principal" || next.State != EndpointDisconnected || next.Mode != ModeManagedStdio || next.AdmissionID != prior.AdmissionID || next.EndpointID == prior.EndpointID || next.ProviderSessionID == prior.ProviderSessionID || next.OrganizationID != prior.OrganizationID || next.ProjectID != prior.ProjectID || next.Seat != prior.Seat || next.ExternalSubjectID != prior.ExternalSubjectID || next.ExternalSubject != prior.ExternalSubject || next.Provider != prior.Provider || next.BindingRoot != prior.BindingRoot || next.CapsuleRef != prior.CapsuleRef || next.CapsuleSHA256 != prior.CapsuleSHA256 || next.Worktree != prior.Worktree || next.Model != prior.Model || next.Agent != prior.Agent || next.LeaseEpoch != prior.LeaseEpoch+1 || next.Generation <= prior.Generation || !reflect.DeepEqual(next.DeclaredSeats, prior.DeclaredSeats) || !reflect.DeepEqual(next.Capabilities, prior.Capabilities) {
 		return errors.New("lifecycle.exceptional_scope_changed")
 	}
-	if err = next.Validate(c.now()); err != nil {
+	if err := next.Validate(c.now()); err != nil {
 		return err
 	}
 	project := organization.Project{SchemaVersion: 1, OrganizationID: next.OrganizationID, ProjectID: next.ProjectID, Seats: next.DeclaredSeats}
@@ -50,6 +45,17 @@ func (c *Controller) RegisterExceptionalRecoveryEndpoint(prior, next ActorEndpoi
 		return errors.New("lifecycle.exceptional_binding_mismatch")
 	}
 	return (organization.Store{Root: next.BindingRoot}).WithCurrentBinding(project, binding, func() error {
+		// Binding precedes lifecycle admission: dependent work transactions
+		// must be able to use the same order without deadlocking recovery.
+		// Preliminary readbacks above confer no authority across this wait.
+		release, err := c.Store.lockAdmissionTransaction()
+		if err != nil {
+			return err
+		}
+		defer release()
+		if err := c.Store.VerifyProductionEndpointAdmission(prior, true); err != nil {
+			return err
+		}
 		c.Store.mu.Lock()
 		defer c.Store.mu.Unlock()
 		releaseRun, err := c.Store.lockEndpointRun(prior.EndpointID)
@@ -77,6 +83,9 @@ func (c *Controller) RegisterExceptionalRecoveryEndpoint(prior, next ActorEndpoi
 		if err = verify(); err != nil {
 			return err
 		}
+		if err := next.Validate(c.now()); err != nil {
+			return err
+		}
 		return c.Store.PutEndpoint(next)
 	})
 }
diff --git a/internal/lifecycle/exceptional_recovery_test.go b/internal/lifecycle/exceptional_recovery_test.go
index 6c09d4b..00662c5 100644
--- a/internal/lifecycle/exceptional_recovery_test.go
+++ b/internal/lifecycle/exceptional_recovery_test.go
@@ -3,12 +3,15 @@ package lifecycle
 import (
 	"encoding/json"
 	"errors"
+	"os"
+	"path/filepath"
 	"reflect"
 	"testing"
 	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/domain"
 	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"golang.org/x/sys/unix"
 )
 
 func TestExceptionalProductionRegistrationPreservesTriadFence(t *testing.T) {
@@ -107,9 +110,37 @@ func TestExceptionalProductionRegistrationPreservesTriadFence(t *testing.T) {
 	if err != nil {
 		t.Fatal(err)
 	}
-	if err = control.RegisterExceptionalRecoveryEndpoint(prior, next, permit); err != nil {
+	checks := 0
+	inspectLocks := func() error {
+		checks++
+		// Separate file descriptions probe the actual interprocess locks,
+		// rather than only the mutex on this Store instance. Preliminary
+		// verification must hold neither lock; final verification holds both.
+		for _, path := range []string{filepath.Join(org.Root, ".binding.lock"), filepath.Join(store.Root, "production-admission.lock")} {
+			f, err := os.OpenFile(path, os.O_RDWR, 0600)
+			if err != nil {
+				return err
+			}
+			err = unix.Flock(int(f.Fd()), unix.LOCK_EX|unix.LOCK_NB)
+			if err == nil {
+				_ = unix.Flock(int(f.Fd()), unix.LOCK_UN)
+			}
+			_ = f.Close()
+			if checks == 1 && err != nil {
+				return errors.New("preliminary verification holds a canonical lock")
+			}
+			if checks == 2 && !errors.Is(err, unix.EWOULDBLOCK) {
+				return errors.New("final verification lacks a canonical lock")
+			}
+		}
+		return nil
+	}
+	if err = control.RegisterExceptionalRecoveryEndpoint(prior, next, inspectLocks); err != nil {
 		t.Fatal(err)
 	}
+	if checks != 2 {
+		t.Fatal("registration did not reverify after acquiring both locks", checks)
+	}
 	if err = control.RegisterExceptionalRecoveryEndpoint(prior, next, permit); err != nil {
 		t.Fatal("immutable registration reconciliation failed", err)
 	}
diff --git a/internal/lifecycle/review_assignment.go b/internal/lifecycle/review_assignment.go
new file mode 100644
index 0000000..59f2749
--- /dev/null
+++ b/internal/lifecycle/review_assignment.go
@@ -0,0 +1,93 @@
+package lifecycle
+
+import (
+	"path/filepath"
+	"slices"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+const ReviewFindingsCapability = "review.findings.v1"
+const reviewDeliveryCapability = "review.deliver_to_assignment.v1"
+
+// ProvisionReviewAssignment derives an inert review grant from already admitted
+// canonical work and its retained source request. It shares the existing grant
+// store, profile/resource envelopes and current ownership verifier. Only the
+// host control plane may provision it; this is not an actor-facing grant API.
+//
+// The existing job dispatcher refuses this capability until its review handler,
+// atomic admission, generation retention and recovery integration are installed.
+// Provisioning alone cannot run a model or reserve/consume execution resources.
+func (s *Store) ProvisionReviewAssignment(g EvidenceGrant) error {
+	if g.Assignment != nil || g.Resources == nil || g.MaxEffects != 1 || g.Slots.Limit != 1 || evidenceGenerationCalls(g.GenerationCalls) != 1 {
+		return ErrEvidenceInvalid
+	}
+	endpoint, err := s.Endpoint(g.EndpointID)
+	if err != nil {
+		return ErrEvidenceAuthority
+	}
+	root, err := canonicalReviewBindingRoot(endpoint.BindingRoot)
+	if err != nil {
+		return ErrEvidenceAuthority
+	}
+	workStore := organization.Store{Root: root}
+	work, err := workStore.AnalysisWorkStatusFor(g.AssignmentID)
+	if err != nil {
+		return ErrEvidenceAuthority
+	}
+	request, err := workStore.ReadReviewRequest(work.Attempt.AttemptID)
+	if err != nil {
+		return ErrEvidenceAuthority
+	}
+	digest, err := request.Digest()
+	if err != nil {
+		return ErrEvidenceAuthority
+	}
+	family, err := evidenceTaskFamily(work.Packet.Scope)
+	if err != nil {
+		return err
+	}
+	input := request.Input
+	g.Assignment = &EvidenceAssignment{
+		BindingRoot: root, Capability: ReviewFindingsCapability, ReviewInput: &input,
+		QualificationOnly: slices.Contains(work.Packet.Scope, evidenceQualificationScope), TaskFamily: family,
+		SessionID: work.Session.SessionID, WorkAttemptID: work.Attempt.AttemptID,
+		InputSHA256: strings.TrimPrefix(digest, "sha256:"), Candidate: input.HeadSHA,
+		SourceReferences: []string{"review-request:" + digest},
+	}
+	if err := s.verifyEvidenceAssignment(g); err != nil {
+		return err
+	}
+	return s.ProvisionEvidenceGrant(g)
+}
+
+func verifyReviewAssignmentSource(store organization.Store, work organization.WorkStatus, proof *EvidenceAssignment) error {
+	if proof.ReviewInput == nil || work.Attempt.ReviewInput == nil || *proof.ReviewInput != *work.Attempt.ReviewInput || !slices.Contains(work.Packet.Scope, ReviewFindingsCapability) || !slices.Contains(work.Packet.Scope, reviewDeliveryCapability) {
+		return ErrEvidenceAuthority
+	}
+	request, err := store.ReadReviewRequest(work.Attempt.AttemptID)
+	if err != nil {
+		return ErrEvidenceAuthority
+	}
+	digest, err := request.Digest()
+	if err != nil || request.Input != *proof.ReviewInput || proof.InputSHA256 != strings.TrimPrefix(digest, "sha256:") || work.Attempt.ReviewRequestDigest != digest || proof.Candidate != request.Input.HeadSHA || !slices.Equal(proof.SourceReferences, []string{"review-request:" + digest}) || !slices.Contains(work.Packet.Baselines, request.Input.ComparisonBaseSHA) {
+		return ErrEvidenceAuthority
+	}
+	return nil
+}
+
+// Resolve existing aliases once at admission; later verification must resolve
+// the endpoint to the same private physical root. No directory is created or
+// repaired here, and this pin itself does not acquire journal locks.
+func canonicalReviewBindingRoot(root string) (string, error) {
+	if !filepath.IsAbs(root) || filepath.Clean(root) != root {
+		return "", ErrEvidenceAuthority
+	}
+	physical, err := filepath.EvalSymlinks(root)
+	if err != nil || seatprofile.ValidatePrivateDirectory(physical) != nil {
+		return "", ErrEvidenceAuthority
+	}
+	return physical, nil
+}
diff --git a/internal/lifecycle/review_assignment_test.go b/internal/lifecycle/review_assignment_test.go
new file mode 100644
index 0000000..aae8ad7
--- /dev/null
+++ b/internal/lifecycle/review_assignment_test.go
@@ -0,0 +1,226 @@
+package lifecycle
+
+import (
+	"crypto/sha256"
+	"fmt"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func assignedReviewFixture(t *testing.T, permit bool) (*Store, EvidenceGrant, organization.Store, organization.WorkStatus) {
+	t.Helper()
+	s, g, _, o, _ := assignedEvidenceFixture(t, true)
+	e, err := s.Endpoint(g.EndpointID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	p := organization.Project{SchemaVersion: 1, OrganizationID: e.OrganizationID, ProjectID: e.ProjectID, Seats: e.DeclaredSeats}
+	i := reviewartifact.Input{Repository: "owner/repo", PullRequest: 132, HeadSHA: strings.Repeat("a", 40), ComparisonBaseSHA: strings.Repeat("b", 40), ReviewPolicyDigest: "sha256:" + strings.Repeat("c", 64), ReviewerRole: e.Seat, ModelID: "fixture-model", PromptDigest: reviewartifact.RequestPromptDigest()}
+	text := "package candidate\n"
+	r := reviewartifact.Request{Schema: "zeo.review-request/v1", Input: i, Scope: "bounded_source_view", Sources: []reviewartifact.SourceView{{RevisionSHA: i.HeadSHA, Path: "candidate.go", Digest: fmt.Sprintf("sha256:%x", sha256.Sum256([]byte(text))), Text: text}}}
+	digest, err := r.Digest()
+	if err != nil {
+		t.Fatal(err)
+	}
+	packet := organization.WorkPacket{SchemaVersion: 1, PacketID: "review-packet", Organization: e.OrganizationID, ProjectID: e.ProjectID, OwnerSeat: e.Seat, MandateRefs: []string{"review-mandate"}, Scope: []string{"informational review"}, AcceptanceRefs: []string{"retained findings"}, Targets: []string{"review-request:" + digest}, Baselines: []string{i.HeadSHA, i.ComparisonBaseSHA}, OwnershipKey: "review-lane", AuthorizationID: "review-admission", ReviewAdmission: &reviewartifact.Admission{Repository: i.Repository, PullRequests: []int{i.PullRequest}, ReviewPolicyDigest: i.ReviewPolicyDigest, ReviewerRole: i.ReviewerRole, ModelID: i.ModelID, PromptDigest: i.PromptDigest}}
+	if permit {
+		packet.Scope = append(packet.Scope, ReviewFindingsCapability, reviewDeliveryCapability)
+	}
+	check := func(receipt organization.Receipt, err error) {
+		t.Helper()
+		if err != nil || receipt.Decision != "AUTHORIZED" {
+			t.Fatal(receipt, err)
+		}
+	}
+	check(o.AdmitPacket(p, packet, e.CapsuleID, e.ExternalSubjectID))
+	now := time.Now().UTC()
+	session := organization.DeliverySession{SchemaVersion: 1, SessionID: "review-session", PacketID: packet.PacketID, Seat: e.Seat, BindingEventID: e.BindingID, ProviderSessionID: e.ProviderSessionID, OpenedAt: now.Format(time.RFC3339Nano)}
+	check(o.OpenSession(p, packet, session, e.CapsuleID, e.ExternalSubjectID))
+	claim, err := o.BeginReviewAttempt(p, organization.ReviewAttemptRequest{SessionID: session.SessionID, Input: i, Generation: 1, SourceRequest: &r}, e.CapsuleID, e.ExternalSubjectID)
+	if err != nil || claim.State != "CLAIMED" {
+		t.Fatal(claim, err)
+	}
+	check(o.RecordOccupancy(claim.Attempt, organization.OccupancyEvent{SchemaVersion: 1, EventID: "review-occupancy", AttemptID: claim.Attempt.AttemptID, State: "ACTIVE", CreatedAt: now.Format(time.RFC3339Nano), RecordedAt: now.Format(time.RFC3339Nano), NextAction: "review admitted source", LastEvidence: digest, ExpectedCheckpointAt: now.Add(time.Hour).Format(time.RFC3339Nano)}))
+	g.AssignmentID = packet.PacketID
+	g.MaxEffects, g.Slots.Limit = 1, 1
+	g.Resources = resourceGrant().Resources
+	for _, envelope := range []*StaffingResourceEnvelope{&g.Resources.Memory, &g.Resources.Context} {
+		envelope.Key.OrganizationID = g.OrganizationID
+		envelope.AuthorizedOrganizations = []string{g.OrganizationID}
+	}
+	work, err := o.AnalysisWorkStatusFor(packet.PacketID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	return s, g, o, work
+}
+
+func TestReviewGrantDerivesSourceIdentityButCannotEnterMapDispatcher(t *testing.T) {
+	for _, permit := range []bool{false, true} {
+		s, g, _, work := assignedReviewFixture(t, permit)
+		err := s.ProvisionReviewAssignment(g)
+		if (err == nil) != permit {
+			t.Fatal("review capability admission", permit, err)
+		}
+		if !permit {
+			continue
+		}
+		retained, err := s.readEvidenceGrant(g.ID)
+		if err != nil {
+			t.Fatal(err)
+		}
+		proof := retained.Assignment
+		if proof == nil || proof.Capability != ReviewFindingsCapability || proof.WorkAttemptID != work.Attempt.AttemptID || proof.ReviewInput == nil || *proof.ReviewInput != *work.Attempt.ReviewInput || proof.InputSHA256 != strings.TrimPrefix(work.Attempt.ReviewRequestDigest, "sha256:") {
+			t.Fatal("wrong derived review grant", proof)
+		}
+		if err := s.verifyEvidenceAssignment(retained); err != nil {
+			t.Fatal(err)
+		}
+		before, err := s.readEvidenceState()
+		if err != nil {
+			t.Fatal(err)
+		}
+		now := time.Now().UTC()
+		job := EvidenceJob{ID: "review-job", OrganizationID: g.OrganizationID, AssignmentID: g.AssignmentID, EndpointID: g.EndpointID, Generation: g.Generation, Revision: 1, RequestSHA256: proof.InputSHA256, Execution: &EvidenceExecution{ProfileSHA256: g.Resources.ProfileSHA256, AdmittedAt: now, Deadline: now.Add(time.Minute)}}
+		if _, err := s.AdmitOwnedEvidence(job, g.ID, "review-generation", g.ActorID); err == nil {
+			t.Fatal("unwired review ran through map admission")
+		}
+		after, err := s.readEvidenceState()
+		if err != nil || !reflect.DeepEqual(before, after) {
+			t.Fatal("refused capability changed jobs or resource obligations", err)
+		}
+	}
+}
+
+func TestReviewGrantRejectsChangedProofAndMissingSource(t *testing.T) {
+	s, g, o, work := assignedReviewFixture(t, true)
+	if err := s.ProvisionReviewAssignment(g); err != nil {
+		t.Fatal(err)
+	}
+	for _, mutate := range []func(*EvidenceAssignment){
+		func(p *EvidenceAssignment) { p.Capability = "" },
+		func(p *EvidenceAssignment) { p.BindingRoot = "" },
+		func(p *EvidenceAssignment) { p.BindingRoot = "/different/journal" },
+		func(p *EvidenceAssignment) { p.Capability = "arbitrary" },
+		func(p *EvidenceAssignment) { p.ReviewInput = nil },
+		func(p *EvidenceAssignment) { p.ReviewInput.ModelID = "other-model" },
+		func(p *EvidenceAssignment) { p.InputSHA256 = strings.Repeat("f", 64) },
+		func(p *EvidenceAssignment) { p.SourceReferences = nil },
+		func(p *EvidenceAssignment) { p.Candidate = p.ReviewInput.ComparisonBaseSHA },
+	} {
+		stored, err := s.readEvidenceGrant(g.ID)
+		if err != nil {
+			t.Fatal(err)
+		}
+		mutate(stored.Assignment)
+		if err := s.verifyEvidenceAssignment(stored); err == nil {
+			t.Fatal("changed review proof admitted")
+		}
+	}
+	path := filepath.Join(o.Root, "work", "review-requests", "request-"+strings.TrimPrefix(work.Attempt.ReviewRequestDigest, "sha256:")+".json")
+	if err := os.Remove(path); err != nil {
+		t.Fatal(err)
+	}
+	stored, err := s.readEvidenceGrant(g.ID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := s.verifyEvidenceAssignment(stored); err == nil {
+		t.Fatal("missing frozen source admitted")
+	}
+}
+
+func TestReviewGrantRequiresBoundedResourcesAndCurrentOwnership(t *testing.T) {
+	for _, mode := range []string{"no-resources", "extra-effects", "extra-slots", "released"} {
+		t.Run(mode, func(t *testing.T) {
+			s, g, o, work := assignedReviewFixture(t, true)
+			switch mode {
+			case "no-resources":
+				g.Resources = nil
+			case "extra-effects":
+				g.MaxEffects = 2
+			case "extra-slots":
+				g.Slots.Limit = 2
+			case "released":
+				e, err := s.Endpoint(g.EndpointID)
+				if err != nil {
+					t.Fatal(err)
+				}
+				p := organization.Project{SchemaVersion: 1, OrganizationID: e.OrganizationID, ProjectID: e.ProjectID, Seats: e.DeclaredSeats}
+				claim, held, err := o.OwnershipStatusFor(work.Packet.OwnershipKey)
+				if err != nil || !held {
+					t.Fatal(claim, err)
+				}
+				if receipt, err := o.CloseSession(p, work.Packet, work.Session, claim.Epoch, e.CapsuleID, e.ExternalSubjectID, time.Now().UTC().Format(time.RFC3339Nano)); err != nil || receipt.Decision != "AUTHORIZED" {
+					t.Fatal(receipt, err)
+				}
+			}
+			if err := s.ProvisionReviewAssignment(g); err == nil {
+				t.Fatal("unbounded or released review admitted")
+			}
+			if _, err := s.readEvidenceGrant(g.ID); err == nil {
+				t.Fatal("refused review grant persisted")
+			}
+		})
+	}
+}
+
+func TestReviewGrantPinsCanonicalJournalRootAndRefusesRedirectedAlias(t *testing.T) {
+	s, g, o, work := assignedReviewFixture(t, true)
+	if err := s.ProvisionReviewAssignment(g); err != nil {
+		t.Fatal(err)
+	}
+	stored, err := s.readEvidenceGrant(g.ID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	physical, err := filepath.EvalSymlinks(o.Root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if stored.Assignment.BindingRoot != physical {
+		t.Fatal("journal root not pinned", stored.Assignment.BindingRoot, physical)
+	}
+	if err := s.verifyEvidenceAssignment(stored); err != nil {
+		t.Fatal(err)
+	}
+	moved := filepath.Join(t.TempDir(), "same-journal-different-root")
+	if err := os.Rename(o.Root, moved); err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Symlink(moved, o.Root); err != nil {
+		t.Fatal(err)
+	}
+	// All the old canonical bytes are still readable through the endpoint's
+	// unchanged pathname; a readback-only verifier would accept that redirect.
+	if retained, err := o.ReadReviewRequest(work.Attempt.AttemptID); err != nil || retained.Input != *work.Attempt.ReviewInput {
+		t.Fatal("fixture lost source rather than redirecting it", err)
+	}
+	if err := s.verifyEvidenceAssignment(stored); err == nil {
+		t.Fatal("redirected journal retained execution authority")
+	}
+}
+
+func TestReviewGrantRefusesPublicJournalWithoutRepair(t *testing.T) {
+	s, g, o, _ := assignedReviewFixture(t, true)
+	if err := os.Chmod(o.Root, 0755); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.ProvisionReviewAssignment(g); err == nil {
+		t.Fatal("public journal admitted")
+	}
+	info, err := os.Stat(o.Root)
+	if err != nil || info.Mode().Perm() != 0755 {
+		t.Fatal("admission repaired directory permissions", err)
+	}
+	if _, err := s.readEvidenceGrant(g.ID); err == nil {
+		t.Fatal("refused grant persisted")
+	}
+}
diff --git a/internal/lifecycle/review_generation.go b/internal/lifecycle/review_generation.go
new file mode 100644
index 0000000..b5a9502
--- /dev/null
+++ b/internal/lifecycle/review_generation.go
@@ -0,0 +1,33 @@
+package lifecycle
+
+import (
+	"context"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+// runReviewGeneration uses the existing durable generation intent/result
+// protocol. The callback is the adapter's transport-only Generate method; review
+// interpretation occurs after retaining transport-valid bytes and observed
+// usage. Invalid/truncated output cannot erase evidence or authorize a retry.
+// The enclosing worker still owes current work/profile/engine authorization.
+func runReviewGeneration(ctx context.Context, input reviewartifact.Request, expectedDigest string, dir string, profile EvidenceProfile, authorize func() error, generate func(context.Context, []byte, int) (inferenceadapter.Result, error)) (inferenceadapter.Result, error) {
+	digest, err := input.Digest()
+	if err != nil || digest != expectedDigest || evidenceGenerationCalls(profile.GenerationCalls) != 1 || profile.Sampling != inferenceadapter.EvidenceSamplingGreedy {
+		return inferenceadapter.Result{}, ErrEvidenceInvalid
+	}
+	request, err := reviewartifact.BuildWithOutputLimit(input, profile.outputTokenLimit())
+	if err != nil {
+		return inferenceadapter.Result{}, ErrEvidenceInvalid
+	}
+	return runRetainedGenerations(ctx, request, dir, profile, authorize, generate, func(result inferenceadapter.Result) error {
+		if result.FinishReason != "stop" {
+			return inferenceadapter.ErrReviewTruncated
+		}
+		if _, err := reviewartifact.ParseResponse([]byte(result.Content), input); err != nil {
+			return inferenceadapter.ErrReviewResult
+		}
+		return nil
+	})
+}
diff --git a/internal/lifecycle/review_generation_test.go b/internal/lifecycle/review_generation_test.go
new file mode 100644
index 0000000..674d2b1
--- /dev/null
+++ b/internal/lifecycle/review_generation_test.go
@@ -0,0 +1,124 @@
+package lifecycle
+
+import (
+	"context"
+	"crypto/sha256"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func reviewGenerationFixture() (reviewartifact.Request, inferenceadapter.Result) {
+	i := reviewartifact.Input{Repository: "owner/repo", PullRequest: 132, HeadSHA: strings.Repeat("a", 40), ComparisonBaseSHA: strings.Repeat("b", 40), ReviewPolicyDigest: "sha256:" + strings.Repeat("c", 64), ReviewerRole: "sparring", ModelID: "fixture-model", PromptDigest: reviewartifact.RequestPromptDigest()}
+	text := "package candidate\n"
+	r := reviewartifact.Request{Schema: "zeo.review-request/v1", Input: i, Scope: "bounded_source_view", Sources: []reviewartifact.SourceView{{RevisionSHA: i.HeadSHA, Path: "candidate.go", Digest: fmt.Sprintf("sha256:%x", sha256.Sum256([]byte(text))), Text: text}}}
+	f := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: i, Status: "UNABLE", Coverage: "partial", UnableReason: "Only the admitted source view was available.", Findings: []reviewartifact.Finding{}}
+	b, _ := json.Marshal(f)
+	return r, inferenceadapter.Result{Content: string(b), OutputTokens: 101, FinishReason: "stop"}
+}
+
+func TestReviewGenerationRetainsRejectedOutputAndNeverReplaysIntent(t *testing.T) {
+	for _, mode := range []string{"unable", "invalid", "truncated", "transport-failure"} {
+		t.Run(mode, func(t *testing.T) {
+			input, generated := reviewGenerationFixture()
+			var generationErr, errorWant error
+			switch mode {
+			case "invalid":
+				generated.Content = `{"approval":true}`
+				errorWant = inferenceadapter.ErrReviewResult
+			case "truncated":
+				generated.FinishReason = "length"
+				errorWant = inferenceadapter.ErrReviewTruncated
+			case "transport-failure":
+				generated = inferenceadapter.Result{}
+				generationErr = inferenceadapter.ErrBackend
+				errorWant = generationErr
+			}
+			dir := t.TempDir()
+			digest, _ := input.Digest()
+			calls := 0
+			generate := func(_ context.Context, wire []byte, limit int) (inferenceadapter.Result, error) {
+				calls++
+				// Intent must be durable before the callback can consume a call.
+				if _, err := os.Stat(filepath.Join(dir, "generation-01-intent.json")); err != nil {
+					t.Fatal("missing pre-call intent", err)
+				}
+				if limit != 512 || !strings.Contains(string(wire), `"role":"system"`) {
+					t.Fatal("request builder bypassed")
+				}
+				return generated, generationErr
+			}
+			result, err := runReviewGeneration(context.Background(), input, digest, dir, EvidenceProfile{OutputTokens: 512}, func() error { return nil }, generate)
+			if (errorWant == nil && err != nil) || (errorWant != nil && !errors.Is(err, errorWant)) || calls != 1 || result != generated {
+				t.Fatal(result, err, calls)
+			}
+			data, err := os.ReadFile(filepath.Join(dir, "generation-01-result.json"))
+			if err != nil {
+				t.Fatal(err)
+			}
+			var retained evidenceGenerationRecord
+			if err := json.Unmarshal(data, &retained); err != nil {
+				t.Fatal(err)
+			}
+			if mode == "transport-failure" {
+				if retained.Result != nil || retained.ResultSHA256 != "" {
+					t.Fatal("unknown transport response became observed zero usage", retained)
+				}
+			} else if retained.Result == nil || *retained.Result != generated || retained.ResultSHA256 == "" {
+				t.Fatal("rejected generation evidence lost", retained)
+			}
+			if retained.StructurallyValid != (mode == "unable") {
+				t.Fatal("wrong structural result", retained)
+			}
+			if errorWant != nil && retained.Failure != errorWant.Error() {
+				t.Fatal("failure classification lost", retained.Failure)
+			}
+			if _, err := runReviewGeneration(context.Background(), input, digest, dir, EvidenceProfile{OutputTokens: 512}, func() error { return nil }, generate); err == nil || calls != 1 {
+				t.Fatal("intent replayed a model call", err, calls)
+			}
+		})
+	}
+}
+
+func TestReviewGenerationChecksScopeAndPolicyBeforeIntent(t *testing.T) {
+	for _, mode := range []string{"digest-drift", "multiple-calls", "sampling", "revoked", "canceled"} {
+		t.Run(mode, func(t *testing.T) {
+			input, result := reviewGenerationFixture()
+			digest, _ := input.Digest()
+			profile := EvidenceProfile{OutputTokens: 512}
+			ctx := context.Background()
+			authorize := func() error { return nil }
+			switch mode {
+			case "digest-drift":
+				digest = "sha256:" + strings.Repeat("f", 64)
+			case "multiple-calls":
+				profile.GenerationCalls = 2
+			case "sampling":
+				profile.Sampling = inferenceadapter.EvidenceSamplingQwenNonThinking
+			case "revoked":
+				authorize = func() error { return ErrEvidenceAuthority }
+			case "canceled":
+				var cancel context.CancelFunc
+				ctx, cancel = context.WithCancel(ctx)
+				cancel()
+			}
+			calls := 0
+			dir := t.TempDir()
+			_, err := runReviewGeneration(ctx, input, digest, dir, profile, authorize, func(context.Context, []byte, int) (inferenceadapter.Result, error) { calls++; return result, nil })
+			if err == nil || calls != 0 {
+				t.Fatal("unadmitted generation occurred", err, calls)
+			}
+			entries, err := os.ReadDir(dir)
+			if err != nil || len(entries) != 0 {
+				t.Fatal("refused generation wrote intent", entries, err)
+			}
+		})
+	}
+}
diff --git a/internal/lifecycle/store.go b/internal/lifecycle/store.go
index 8466fad..9100591 100644
--- a/internal/lifecycle/store.go
+++ b/internal/lifecycle/store.go
@@ -125,8 +125,17 @@ func (s *Store) Endpoints() ([]ActorEndpoint, error) {
 func (s *Store) AppendEndpointEvent(event EndpointEvent) error {
 	s.mu.Lock()
 	defer s.mu.Unlock()
+	release, err := s.lockEndpointRun(event.EndpointID)
+	if err != nil {
+		return err
+	}
+	defer release()
 	return s.appendEndpointEventUnlocked(event)
 }
+
+// Caller holds Store.mu and the endpoint-run file lock. The latter serializes
+// state transitions with custody and dependent commits across Store instances
+// and processes; a process-local mutex alone cannot fence endpoint authority.
 func (s *Store) appendEndpointEventUnlocked(event EndpointEvent) error {
 	paths, err := jsonPaths(filepath.Join(s.Root, "endpoint-events", event.EndpointID))
 	if err != nil {
diff --git a/internal/organization/occupancy_fence_test.go b/internal/organization/occupancy_fence_test.go
new file mode 100644
index 0000000..7dc6d28
--- /dev/null
+++ b/internal/organization/occupancy_fence_test.go
@@ -0,0 +1,77 @@
+package organization
+
+import (
+	"bufio"
+	"context"
+	"errors"
+	"fmt"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"testing"
+	"time"
+)
+
+func TestOccupancyAppendWaitsForCrossProcessOwnershipFence(t *testing.T) {
+	s := Store{Root: t.TempDir()}
+	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
+	defer cancel()
+	done := make(chan error, 1)
+	path := filepath.Join(s.Root, "work", "occupancy", "paused-event.json")
+	err := s.withOwnershipLock(func() error {
+		cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestOccupancyFenceProcessHelper$")
+		cmd.Env = append(os.Environ(), "ZEO_OCCUPANCY_FENCE_ROOT="+s.Root)
+		stdout, err := cmd.StdoutPipe()
+		if err != nil {
+			return err
+		}
+		if err := cmd.Start(); err != nil {
+			return err
+		}
+		ready, err := bufio.NewReader(stdout).ReadString('\n')
+		go func() { done <- cmd.Wait() }()
+		if err != nil || ready != "occupancy-writer-ready\n" {
+			return fmt.Errorf("occupancy helper readiness: %q %v", ready, err)
+		}
+		select {
+		case err := <-done:
+			return fmt.Errorf("occupancy writer completed while ownership was fenced: %v", err)
+		case <-time.After(200 * time.Millisecond):
+		}
+		if _, err := os.Stat(path); !errors.Is(err, os.ErrNotExist) {
+			return fmt.Errorf("occupancy append became visible inside fence: %v", err)
+		}
+		return nil
+	})
+	if err != nil {
+		t.Fatal(err)
+	}
+	select {
+	case err := <-done:
+		if err != nil {
+			t.Fatal("occupancy writer after release", err)
+		}
+	case <-ctx.Done():
+		t.Fatal("occupancy writer did not finish after fence release")
+	}
+	var event OccupancyEvent
+	if err := s.readAnalysisWork("occupancy", "paused-event", &event); err != nil || event.State != "PAUSED" {
+		t.Fatal("missing canonical paused event after release", event, err)
+	}
+}
+
+func TestOccupancyFenceProcessHelper(t *testing.T) {
+	root := os.Getenv("ZEO_OCCUPANCY_FENCE_ROOT")
+	if root == "" {
+		t.Skip("owned child only")
+	}
+	s := Store{Root: root}
+	now := time.Now().UTC().Format(time.RFC3339Nano)
+	attempt := Attempt{AttemptID: "fenced-attempt", Occupancy: "PAUSED"}
+	event := OccupancyEvent{SchemaVersion: 1, EventID: "paused-event", AttemptID: attempt.AttemptID, State: "PAUSED", CreatedAt: now, RecordedAt: now}
+	fmt.Println("occupancy-writer-ready")
+	receipt, err := s.RecordOccupancy(attempt, event)
+	if err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+}
diff --git a/internal/organization/work.go b/internal/organization/work.go
index 38c63db..39c3b89 100644
--- a/internal/organization/work.go
+++ b/internal/organization/work.go
@@ -191,6 +191,9 @@ func (s Store) BeginAttempt(session DeliverySession, attempt Attempt) (Receipt,
 	}
 	return s.writeWork("attempts", attempt.AttemptID, attempt)
 }
+
+// RecordOccupancy appends under the ownership fence. Callers must not already
+// hold that lock (including a WithOwnershipClaims callback).
 func (s Store) RecordOccupancy(attempt Attempt, event OccupancyEvent) (Receipt, error) {
 	if event.SchemaVersion != SchemaVersion || event.EventID == "" || event.AttemptID != attempt.AttemptID || event.RecordedAt == "" || event.CreatedAt == "" || event.State != attempt.Occupancy {
 		return refused(event.EventID, errors.New("organization.occupancy_invalid")), nil
@@ -212,7 +215,17 @@ func (s Store) RecordOccupancy(attempt Attempt, event OccupancyEvent) (Receipt,
 			return refused(event.EventID, errors.New("organization.expected_checkpoint_at_invalid")), nil
 		}
 	}
-	return s.writeWork("occupancy", event.EventID, event)
+	// Occupancy participates in dependent execution admission. Serialize its
+	// append with ownership-fenced commits so ACTIVE cannot change after their
+	// final readback and before their durable effect. This lock does not confer
+	// ownership or change the historical event's authority/validation rules.
+	var receipt Receipt
+	err := s.withOwnershipLock(func() error {
+		var err error
+		receipt, err = s.writeWork("occupancy", event.EventID, event)
+		return err
+	})
+	return receipt, err
 }
 func (s Store) Checkpoint(attempt Attempt, id, recordedAt string) (Receipt, error) {
 	// Resolve canonical attempt bytes: a caller cannot strip the opt-in fence.
```
