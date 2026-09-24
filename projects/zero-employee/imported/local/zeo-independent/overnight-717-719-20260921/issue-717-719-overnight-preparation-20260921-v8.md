# Issues 717 and 719 — overnight preparation checkpoint 8

Status: PREPARED / UNQUALIFIED. No completion, activation or SHIPPED claim.
Repository: rodriveracom/zero-employee
Local branch: codex/ci-review-reliability-20260921 (not pushed)
Source head: d6636dbb36f5db2d49691721a6fe9de48ade053c
Exact patch baseline: d082f5ae110545b6db9d37be45bc7c629d65a790 (checkpoint 7)

Prepared source fences generation intent with current organization ownership,
runtime admission and endpoint custody. Shared organization execution ownership
and exclusive durable call intent prevent a retained canonical attempt from
reopening a model call after local runtime state loss. A crash between shared
and local intents conservatively leaves the call spent or unknown. Historical
intent is not proof of model success. The organization journal itself requires
continued custody. File/directory sync is explicit for these new records; generic
historical organization writes have not all been established power-loss durable.

Other changes prepare independent review cleanup after actor/journal loss, verify
selected private artifact bytes inside final transaction locks, correct process
identity checks across the launch-helper exec transition, require shared execution
identity in noncleanup authorization, and retain a fixed spent-or-unknown diagnostic.

Review execute entry and the durable authorizer still refuse new review effects.
Actual job admission must create/verify shared execution ownership; the coordinator
is not connected to the new review consumer. Synthetic running/postselection
fixtures isolate boundaries and do not prove admission, engine or end-to-end success.

Validation: gofmt/whitespace/static commit checks only. Candidate compilation,
behavioral/race/process/crash fixtures and full qualification remain UNRUN. No
model, source push, venue borrowing/start, activation or deployment. The frozen
ed1e4b96 request does not cover this head. Fresh exact-head qualification and named
venue delegation remain required under ruling 5754861521. Latest issue readback
contained no new elder ruling.

Remaining work includes admission and coordinator integration, positive execution
and failure qualification, C1 nondestructive custody recovery, act9, current-head
PR132 App attestation, reserved operational acts and the full 717/719 orchestration
and work-ledger program. Findings and delivery receipts confer no approval,
gate success or merge authority.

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

## Exact source patch since checkpoint 7

```diff
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index 20ebf44..667225f 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -741,3 +741,138 @@ They remain unexecuted. Crucially, execute's entry guard and the durable journal
 authorizer still refuse review jobs: this is staged worker composition, not a
 live review worker. Per-generation authority, review admission/recovery and the
 coordinator delivery route remain to be completed and qualified before enabling.
+
+Generation retention now accepts a synchronous admission callback that invokes
+the exclusive intent writer while holding its authority locks. The backend runs
+only after that callback returns and releases its locks. Exactly one successful
+intent invocation is required: skipped/repeated invocation or an ignored write
+error cannot reach the backend. Cancellation is checked again inside the intent
+callback, and timing starts after admission waits. An intent already written
+before a later refusal remains spent-or-unknown and cannot authorize replay.
+
+Existing readback-only callers retain a wrapper; the typed review generator also
+exposes the new callback entry point. Prepared fixtures check intent-before-lock
+release, backend-after-release, refusal/cancellation without an intent, skipped
+or repeated callbacks, ignored write failure and no replay. They remain unrun.
+This seam alone is not the real review authority fence: the worker still needs
+to supply organization/runtime locks and current kernel/profile checks through
+it. The production review guards remain closed.
+
+The prepared review worker branch now supplies that hook. It freezes the job
+descriptor, acquires organization binding/ownership followed by runtime admission
+and endpoint custody, then rereads the durable job and exact source/profile tuple.
+Closed/selected/aborted work, changed execution identity, revoked/expired grants,
+wrong worker/profile, unavailable current work, or a changed kernel process
+identity refuse the intent callback. Binding/endpoint and execution/grant time
+limits are checked after lock waits and source/kernel observations. The intent
+callback runs under all four locks; the backend runs after they are released.
+
+Prepared fixtures seed an isolated running-job snapshot using the test process
+to probe actual lock presence and current/revoked/closed/expired/changed-process
+cases. They remain unexecuted and do not establish engine/profile or positive
+admission qualification. Worker entry and durable review-job admission remain
+closed; recovery, admission, coordinator routing and end-to-end qualification
+still precede enabling the capability.
+
+Review recovery/launch-abort now pass the capability discriminator into the
+existing independent cleanup checks while new review effects remain refused.
+The retained grant must still match the exact request/profile and bounded
+single-call review policy. Recovery continues to require its separately named,
+unexpired principal, the same durable ownership, exact kernel absence and exact
+resource release operations. It does not consult a revoked actor's current work
+journal. Selected result and typed outbox identity remain unchanged, and the
+irreversible effect charge is not refunded.
+
+A prepared recovery fixture seeds a post-selection snapshot with real accounting
+operations and a child process, then checks live-process refusal, actor and
+expired-recovery refusal, cleanup after revocation and removal of the scratch
+organization journal, stable receipt replay, retained outbox and released
+reservations with the charge intact. It remains unexecuted; the seeded result
+digest is synthetic and does not qualify review admission, engine execution or
+artifact selection. Launch-abort-specific review qualification is still owed.
+
+Launch source review found a staged generation bug: BindEvidenceEngine observes
+the private gated helper before exec, so comparing its complete recorded identity
+after exec would reject a legitimate engine executable change. Review generation
+now requires unchanged PID/birth/UID/parent, ownership by this live worker, and
+the live executable matching the resolved profile engine path. The historical
+helper executable is not treated as the expected post-exec path. Asset hash
+validation remains the prelaunch profile's separate responsibility.
+
+The isolated generation fixture now uses an owned child and covers the expected
+historical-helper path difference, changed parent and wrong configured engine,
+as well as the prior refusal cases. It remains unexecuted and simulates retained
+pre-exec metadata; it is not a real trampoline/model qualification. Review
+admission/selection audit also still owes a single-execution claim across grants
+and runtime roots, and authorizer-side retained-result validation before opening
+new review effects. The existing staging guards remain closed.
+
+The final review selection transaction now independently verifies retained result
+bytes after authorization and while holding its organization/runtime locks.
+Preflight may occur before artifact creation, but it can no longer substitute
+for this final check. The verifier resolves current admitted source and requires
+the private canonical result to match it. Recovery/abort deliberately skip this
+artifact check so unavailable evidence cannot prevent independent cleanup while
+selected identity/outbox remain retained.
+
+Prepared fixtures isolate the commit verifier with an unadmitted descriptor:
+digest-only/missing-file refusal, exact private result acceptance, public-file
+refusal and revoked-source refusal. They remain unexecuted and do not establish
+positive transaction admission. Organization-wide execution ownership remains
+open: checking only this runtime's job map would not prevent a second runtime
+root or replacement grant from executing the same canonical review claim.
+
+The organization work journal now supports an immutable ReviewExecutionBinding
+per canonical review attempt. Under current binding/ownership it verifies the
+current attempt and retained source, then binds runtime root, job, grant,
+generation attempt and exact request/profile digests. Exact replay reconciles
+identity; changed execution owners conflict with the original record. Private
+readback and file plus directory sync precede acknowledgment, including replay
+after a possibly interrupted first sync. This uses the existing work journal,
+not another resource ledger, and performs no model or venue operation.
+
+Prepared fixtures cover exact replay from another Store instance, replacement
+root/job/grant/generation/profile/source refusal and unsafe retained permissions
+without repair. They remain unexecuted; real multi-process contention and crash
+qualification are still owed. The runtime has not yet connected this binding to
+job admission. A separate organization-level exclusive call intent is still
+required: exact binding replay alone cannot prevent model replay after loss of
+the runtime's local job/intent files. Execution remains disabled.
+
+The shared organization call-intent primitive now requires the exact retained
+execution binding and creates one record exclusively per canonical attempt.
+File/directory sync and private canonical readback precede success. Any existing
+record, including partial or unsafe bytes, refuses identical replay as
+spent-or-unknown; failure never removes or repairs it. Runtime generation invokes
+this primitive under its existing authority locks before the local call-intent
+callback. Thus local-runtime file loss cannot reopen a call whose shared intent
+remains, and a crash between shared and local intents conservatively consumes
+the call. This assumes continued custody of the organization journal itself.
+
+Prepared fixtures race separate Store instances, require one winner, remove the
+scratch runtime root and refuse replay, reject changed execution, and preserve
+partial/public intents without repair. The generation fixture now binds its
+execution and checks shared replay refusal. They remain unexecuted; real
+multi-process/power-loss qualification is still owed. The primitive itself is
+trusted-runtime-only and does not acquire nested authority locks or grant model
+access. Actual job admission still needs to create/verify the execution binding;
+new review effects remain disabled.
+
+Worker diagnostics now retain the fixed organization.review_call_spent_or_unknown
+class when shared-intent admission refuses a call. Joined cancellation remains
+visible, arbitrary error text remains excluded, and the diagnostic makes no
+success, refund or replay decision. The prepared fixture checks the retained
+outcome and absence of work/accounting mutation; it has not been executed.
+
+The review transaction authorizer now verifies the exact organization execution
+binding for every noncleanup review transition. Selection additionally requires
+a private canonical shared call intent with the same execution tuple. Neither
+record proves backend success or independently authorizes effects. Recovery and
+abort deliberately bypass these actor-journal prerequisites. The separate staging
+refusal still prevents all new review effects until admission/dispatch integration
+and qualification are ready.
+
+Prepared identity fixtures cover missing binding, binding without call intent,
+exact owner/intent readback, changed job/generation/profile/source, another runtime
+root, changed intent owner, partial intent and continued dispatcher refusal. They
+remain unexecuted. No live grants, workers, model calls or provider state changed.
diff --git a/internal/lifecycle/evidence_generation.go b/internal/lifecycle/evidence_generation.go
index 5e57b74..e6b2b3c 100644
--- a/internal/lifecycle/evidence_generation.go
+++ b/internal/lifecycle/evidence_generation.go
@@ -107,7 +107,22 @@ func runEvidenceGenerations(ctx context.Context, input evidencemap.Input, reques
 // The existing exclusive intent and generation evidence format are shared by
 // capabilities; a validator changes interpretation, never call/retry authority.
 func runRetainedGenerations(ctx context.Context, request []byte, dir string, profile EvidenceProfile, authorize func() error, generate func(context.Context, []byte, int) (inferenceadapter.Result, error), validate func(inferenceadapter.Result) error) (inferenceadapter.Result, error) {
-	if profile.validateGenerationPolicy() != nil || authorize == nil || generate == nil || validate == nil {
+	if authorize == nil {
+		return inferenceadapter.Result{}, ErrEvidenceInvalid
+	}
+	return runRetainedGenerationsWithAdmission(ctx, request, dir, profile, func(commit func() error) error {
+		if err := authorize(); err != nil {
+			return err
+		}
+		return commit()
+	}, generate, validate)
+}
+
+// admit synchronously invokes commit exactly once while holding authority
+// locks, and releases all locks before returning. No backend call runs inside it.
+// An intent is a spent-or-unknown call after a crash, never a retry permission.
+func runRetainedGenerationsWithAdmission(ctx context.Context, request []byte, dir string, profile EvidenceProfile, admit func(func() error) error, generate func(context.Context, []byte, int) (inferenceadapter.Result, error), validate func(inferenceadapter.Result) error) (inferenceadapter.Result, error) {
+	if profile.validateGenerationPolicy() != nil || admit == nil || generate == nil || validate == nil {
 		return inferenceadapter.Result{}, ErrEvidenceInvalid
 	}
 	var last inferenceadapter.Result
@@ -116,22 +131,40 @@ func runRetainedGenerations(ctx context.Context, request []byte, dir string, pro
 		if err := ctx.Err(); err != nil {
 			return last, errors.Join(refused, err)
 		}
-		if err := authorize(); err != nil {
-			return last, errors.Join(refused, err)
-		}
 		phase := "first-after-ready"
 		if ordinal > 1 {
 			phase = "warm-after-prior-generation"
 		}
-		start := time.Now()
-		record := evidenceGenerationRecord{Ordinal: ordinal, Phase: phase, StartedAt: start.UTC(), OutputLimit: profile.outputTokenLimit()}
+		var start time.Time
+		record := evidenceGenerationRecord{Ordinal: ordinal, Phase: phase, OutputLimit: profile.outputTokenLimit()}
 		name := fmt.Sprintf("generation-%02d", ordinal)
-		intent, err := json.Marshal(record)
-		if err != nil {
-			return last, err
+		commits := 0
+		var intentErr error
+		admissionErr := admit(func() error {
+			commits++
+			if commits != 1 {
+				intentErr = ErrEvidenceAuthority
+				return intentErr
+			}
+			if err := ctx.Err(); err != nil {
+				intentErr = err
+				return intentErr
+			}
+			start = time.Now()
+			record.StartedAt = start.UTC()
+			intent, err := json.Marshal(record)
+			if err != nil {
+				intentErr = err
+				return intentErr
+			}
+			intentErr = writeEvidenceGenerationIntent(filepath.Join(dir, name+"-intent.json"), intent)
+			return intentErr
+		})
+		if commits != 1 && admissionErr == nil {
+			admissionErr = ErrEvidenceAuthority
 		}
-		if err := writeEvidenceGenerationIntent(filepath.Join(dir, name+"-intent.json"), intent); err != nil {
-			return last, err
+		if admissionErr != nil || intentErr != nil {
+			return last, errors.Join(refused, admissionErr, intentErr)
 		}
 		generated, generationErr := generate(ctx, request, profile.outputTokenLimit())
 		record.ElapsedNanoseconds = time.Since(start).Nanoseconds()
diff --git a/internal/lifecycle/evidence_generation_admission_test.go b/internal/lifecycle/evidence_generation_admission_test.go
new file mode 100644
index 0000000..bbf6f78
--- /dev/null
+++ b/internal/lifecycle/evidence_generation_admission_test.go
@@ -0,0 +1,84 @@
+package lifecycle
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter"
+)
+
+func TestGenerationAdmissionSpansIntentButNotBackend(t *testing.T) {
+	for _, mode := range []string{"commit", "refuse", "skipped", "repeated", "canceled", "existing-intent", "ignored-write-error"} {
+		t.Run(mode, func(t *testing.T) {
+			dir := t.TempDir()
+			path := filepath.Join(dir, "generation-01-intent.json")
+			if mode == "existing-intent" || mode == "ignored-write-error" {
+				if err := os.WriteFile(path, []byte("retained unknown call"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			ctx, cancel := context.WithCancel(context.Background())
+			defer cancel()
+			held, released, calls := false, false, 0
+			admit := func(commit func() error) error {
+				held = true
+				release := func() {
+					if mode == "commit" {
+						if _, err := os.Stat(path); err != nil {
+							t.Error("admission released before intent", err)
+						}
+					}
+					held, released = false, true
+				}
+				defer release()
+				if mode == "refuse" {
+					return ErrEvidenceAuthority
+				}
+				if mode == "skipped" {
+					return nil
+				}
+				if mode == "canceled" {
+					cancel()
+				}
+				err := commit()
+				if mode == "repeated" {
+					_ = commit()
+					return nil
+				}
+				if mode == "ignored-write-error" {
+					return nil
+				}
+				return err
+			}
+			generate := func(context.Context, []byte, int) (inferenceadapter.Result, error) {
+				calls++
+				if held || !released {
+					t.Error("backend invoked while admission held")
+				}
+				return inferenceadapter.Result{Content: "retained", FinishReason: "stop", OutputTokens: 1}, nil
+			}
+			_, err := runRetainedGenerationsWithAdmission(ctx, nil, dir, EvidenceProfile{}, admit, generate, func(inferenceadapter.Result) error { return nil })
+			if mode == "commit" {
+				if err != nil || calls != 1 {
+					t.Fatal("admitted call failed", calls, err)
+				}
+				if _, err := runRetainedGenerationsWithAdmission(ctx, nil, dir, EvidenceProfile{}, admit, generate, func(inferenceadapter.Result) error { return nil }); err == nil || calls != 1 {
+					t.Fatal("durable intent replayed backend", calls, err)
+				}
+			} else if err == nil || calls != 0 {
+				t.Fatal("refused generation reached backend", calls, err)
+			}
+			if held || !released {
+				t.Fatal("incorrect admission release", held, released)
+			}
+			if mode == "refuse" || mode == "skipped" || mode == "canceled" {
+				if _, err := os.Stat(path); !errors.Is(err, os.ErrNotExist) {
+					t.Fatal("refusal wrote call intent", err)
+				}
+			}
+		})
+	}
+}
diff --git a/internal/lifecycle/evidence_outcome.go b/internal/lifecycle/evidence_outcome.go
index 9a895a3..39e9105 100644
--- a/internal/lifecycle/evidence_outcome.go
+++ b/internal/lifecycle/evidence_outcome.go
@@ -9,6 +9,7 @@ import (
 
 	"github.com/zeroemployeeorg/zero-employee/internal/evidencemap"
 	"github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter"
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
 )
 
 var (
@@ -21,7 +22,7 @@ var (
 )
 
 func evidenceDiagnosticErrors() []error {
-	return []error{errEvidenceMemoryStop, errEvidenceFootprintRead, errEvidenceFootprintParse, errEvidencePressureRead, errEvidenceHostMemoryRead, errEvidenceIncarnation, evidencemap.ErrInvalid, inferenceadapter.ErrReviewResult, inferenceadapter.ErrReviewTruncated, inferenceadapter.ErrRequest, inferenceadapter.ErrBackend, inferenceadapter.ErrConfiguration, ErrEvidenceAuthority, ErrEvidenceInvalid, context.DeadlineExceeded, context.Canceled}
+	return []error{errEvidenceMemoryStop, errEvidenceFootprintRead, errEvidenceFootprintParse, errEvidencePressureRead, errEvidenceHostMemoryRead, errEvidenceIncarnation, organization.ErrReviewCallConsumed, evidencemap.ErrInvalid, inferenceadapter.ErrReviewResult, inferenceadapter.ErrReviewTruncated, inferenceadapter.ErrRequest, inferenceadapter.ErrBackend, inferenceadapter.ErrConfiguration, ErrEvidenceAuthority, ErrEvidenceInvalid, context.DeadlineExceeded, context.Canceled}
 }
 
 type evidenceWorkerOutcome struct {
diff --git a/internal/lifecycle/evidence_outcome_test.go b/internal/lifecycle/evidence_outcome_test.go
index 4d8d54e..b815ba0 100644
--- a/internal/lifecycle/evidence_outcome_test.go
+++ b/internal/lifecycle/evidence_outcome_test.go
@@ -10,6 +10,8 @@ import (
 	"strings"
 	"testing"
 	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
 )
 
 func TestEvidenceOutcomePreservesObserverCauseAndHistory(t *testing.T) {
@@ -74,3 +76,28 @@ func TestEvidenceOutcomeUnknownFailureIsOpaque(t *testing.T) {
 		}
 	}
 }
+
+func TestEvidenceOutcomePreservesSpentOrUnknownReviewCall(t *testing.T) {
+	s, err := NewStore(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	failure := errors.Join(context.Canceled, organization.ErrReviewCallConsumed, errors.New("private-journal-location"))
+	if err := s.recordEvidenceWorkerOutcome("job-review-consumed", failure); err != nil {
+		t.Fatal(err)
+	}
+	raw, err := os.ReadFile(filepath.Join(s.Root, "evidence-worker-outcomes", "job-review-consumed.json"))
+	if err != nil {
+		t.Fatal(err)
+	}
+	var outcome evidenceWorkerOutcome
+	if err := json.Unmarshal(raw, &outcome); err != nil {
+		t.Fatal(err)
+	}
+	if outcome.Success || outcome.Failure != organization.ErrReviewCallConsumed.Error() || !reflect.DeepEqual(outcome.Causes, []string{organization.ErrReviewCallConsumed.Error(), context.Canceled.Error()}) || strings.Contains(string(raw), "private-journal-location") {
+		t.Fatal("lost spent-or-unknown state or exposed arbitrary error", outcome)
+	}
+	if _, err := os.Stat(filepath.Join(s.Root, "evidence-work-state.json")); !errors.Is(err, os.ErrNotExist) {
+		t.Fatal("diagnostic changed job/accounting authority", err)
+	}
+}
diff --git a/internal/lifecycle/evidence_ownership.go b/internal/lifecycle/evidence_ownership.go
index 467e723..0b536ba 100644
--- a/internal/lifecycle/evidence_ownership.go
+++ b/internal/lifecycle/evidence_ownership.go
@@ -161,9 +161,25 @@ func (a *evidenceJournalAuthority) AuthorizeEvidence(t EvidenceTransaction) ([]S
 			return nil, ErrEvidenceAuthority
 		}
 	}
-	// The current job dispatcher accepts evidence maps only. Retained review
-	// grants are preparation, not permission to run them through that handler.
-	if j.Capability != "" || (g.Assignment != nil && g.Assignment.Capability != "") {
+	switch j.Capability {
+	case "":
+		if g.Assignment != nil && g.Assignment.Capability != "" {
+			return nil, ErrEvidenceAuthority
+		}
+	case ReviewFindingsCapability:
+		if g.Assignment == nil || g.Assignment.Capability != ReviewFindingsCapability || g.Assignment.ReviewInput == nil || g.Assignment.ReviewInput.Validate() != nil || g.Assignment.InputSHA256 != j.RequestSHA256 || g.Resources == nil || g.MaxEffects != 1 || g.Slots.Limit != 1 || evidenceGenerationCalls(g.GenerationCalls) != 1 {
+			return nil, ErrEvidenceAuthority
+		}
+		// New review effects remain disabled. Cleanup uses the independent
+		// recovery/abort checks below, without requiring the actor journal to
+		// remain available or the original seat/grant to remain active.
+		if !a.recovery && !a.abort {
+			if err := a.store.verifyReviewExecutionBinding(g, j, a.selection); err != nil {
+				return nil, err
+			}
+			return nil, ErrEvidenceAuthority
+		}
+	default:
 		return nil, ErrEvidenceAuthority
 	}
 	if g.Resources != nil && (j.Execution == nil || j.Execution.ProfileSHA256 != g.Resources.ProfileSHA256) {
diff --git a/internal/lifecycle/evidence_request.go b/internal/lifecycle/evidence_request.go
index 0bcc82d..89e7551 100644
--- a/internal/lifecycle/evidence_request.go
+++ b/internal/lifecycle/evidence_request.go
@@ -44,12 +44,12 @@ func (w *EvidenceWorker) prepareRequest(j EvidenceJob) (preparedEvidenceRequest,
 	}
 }
 
-func (p preparedEvidenceRequest) generate(ctx context.Context, j EvidenceJob, dir string, profile EvidenceProfile, authorize func() error, adapter *inferenceadapter.Adapter) (inferenceadapter.Result, error) {
+func (p preparedEvidenceRequest) generate(ctx context.Context, j EvidenceJob, dir string, profile EvidenceProfile, authorize func() error, admitReview func(func() error) error, adapter *inferenceadapter.Adapter) (inferenceadapter.Result, error) {
 	if p.review != nil {
-		if j.Capability != ReviewFindingsCapability {
+		if j.Capability != ReviewFindingsCapability || admitReview == nil {
 			return inferenceadapter.Result{}, ErrEvidenceAuthority
 		}
-		return runReviewGeneration(ctx, *p.review, "sha256:"+j.RequestSHA256, dir, profile, authorize, adapter.Generate)
+		return runReviewGenerationWithAdmission(ctx, *p.review, "sha256:"+j.RequestSHA256, dir, profile, admitReview, adapter.Generate)
 	}
 	if j.Capability != "" {
 		return inferenceadapter.Result{}, ErrEvidenceAuthority
diff --git a/internal/lifecycle/evidence_request_test.go b/internal/lifecycle/evidence_request_test.go
index e46699d..5fb9c98 100644
--- a/internal/lifecycle/evidence_request_test.go
+++ b/internal/lifecycle/evidence_request_test.go
@@ -49,7 +49,7 @@ func TestPreparedCapabilityCannotCrossGenerationOrSelectionHandlers(t *testing.T
 	} {
 		// Nil dependencies prove refusal happens before invoking a backend or
 		// reading/writing a result journal for the other capability.
-		if _, err := pair.prepared.generate(context.Background(), pair.job, "", EvidenceProfile{}, nil, nil); err == nil {
+		if _, err := pair.prepared.generate(context.Background(), pair.job, "", EvidenceProfile{}, nil, nil, nil); err == nil {
 			t.Fatal("capability crossed generation handler")
 		}
 		if _, err := pair.prepared.selectResult(nil, pair.job, "", 0, nil); err == nil {
diff --git a/internal/lifecycle/evidence_transaction.go b/internal/lifecycle/evidence_transaction.go
index 956b52b..63ba5b7 100644
--- a/internal/lifecycle/evidence_transaction.go
+++ b/internal/lifecycle/evidence_transaction.go
@@ -283,6 +283,14 @@ func (s *Store) commitFrozenEvidenceTransaction(frozen, authorizationInput Evide
 	if err != nil {
 		return zero, err
 	}
+	if a, ok := authority.(*evidenceJournalAuthority); ok && frozen.Job.Capability == ReviewFindingsCapability && frozen.Job.ResultSHA256 != "" && !a.recovery && !a.abort {
+		// Preflight runs before the immutable artifact is written. The final
+		// commit must independently verify its bytes under all authority locks.
+		// Cleanup preserves selected identity without requiring artifact access.
+		if err := s.verifyReviewSelectedResult(frozen.Job); err != nil {
+			return zero, err
+		}
+	}
 	t := frozen
 	state, err := s.readEvidenceState()
 	if err != nil {
diff --git a/internal/lifecycle/evidence_worker.go b/internal/lifecycle/evidence_worker.go
index bba748c..ab8380d 100644
--- a/internal/lifecycle/evidence_worker.go
+++ b/internal/lifecycle/evidence_worker.go
@@ -386,7 +386,7 @@ func (w *EvidenceWorker) execute(parent context.Context, j EvidenceJob) (resultE
 		case <-time.After(250 * time.Millisecond):
 		}
 	}
-	generated, generationErr := prepared.generate(ctx, j, dir, w.Profile, func() error { return w.authorizeGeneration(j) }, adapter)
+	generated, generationErr := prepared.generate(ctx, j, dir, w.Profile, func() error { return w.authorizeGeneration(j) }, func(commit func() error) error { return w.admitReviewGeneration(ctx, j, commit) }, adapter)
 	// Stop and join the observer before releasing its capacity reservation.
 	cancel()
 	<-monitorDone
diff --git a/internal/lifecycle/review_execution_binding.go b/internal/lifecycle/review_execution_binding.go
new file mode 100644
index 0000000..55b9c82
--- /dev/null
+++ b/internal/lifecycle/review_execution_binding.go
@@ -0,0 +1,42 @@
+package lifecycle
+
+import "github.com/zeroemployeeorg/zero-employee/internal/organization"
+
+func (s *Store) reviewExecutionBinding(g EvidenceGrant, j EvidenceJob) (organization.ReviewExecutionBinding, error) {
+	var zero organization.ReviewExecutionBinding
+	if g.Assignment == nil || g.Assignment.Capability != ReviewFindingsCapability || j.Capability != ReviewFindingsCapability || j.Ownership == nil || j.Execution == nil || j.Ownership.GrantID != g.ID || j.RequestSHA256 != g.Assignment.InputSHA256 {
+		return zero, ErrEvidenceAuthority
+	}
+	root, err := canonicalReviewBindingRoot(s.Root)
+	if err != nil {
+		return zero, err
+	}
+	return organization.ReviewExecutionBinding{SchemaVersion: 1, AttemptID: g.Assignment.WorkAttemptID, RuntimeRoot: root, JobID: j.ID, GrantID: g.ID, GenerationID: j.Ownership.AttemptID, RequestDigest: "sha256:" + j.RequestSHA256, ProfileDigest: "sha256:" + j.Execution.ProfileSHA256}, nil
+}
+
+// Verify identity under the surrounding transaction's authority locks. These
+// retained records are necessary evidence, not current actor authorization or
+// proof of a successful backend call. Cleanup deliberately does not use this
+// check: losing the organization journal must not prevent independent recovery.
+func (s *Store) verifyReviewExecutionBinding(g EvidenceGrant, j EvidenceJob, requireCall bool) error {
+	expected, err := s.reviewExecutionBinding(g, j)
+	if err != nil {
+		return ErrEvidenceAuthority
+	}
+	root, err := canonicalReviewBindingRoot(g.Assignment.BindingRoot)
+	if err != nil || root != g.Assignment.BindingRoot {
+		return ErrEvidenceAuthority
+	}
+	journal := organization.Store{Root: root}
+	retained, err := journal.ReadReviewExecution(expected.AttemptID)
+	if err != nil || retained != expected {
+		return ErrEvidenceAuthority
+	}
+	if requireCall {
+		intent, err := journal.ReadReviewCallIntent(expected.AttemptID)
+		if err != nil || intent.Execution != expected {
+			return ErrEvidenceAuthority
+		}
+	}
+	return nil
+}
diff --git a/internal/lifecycle/review_execution_binding_test.go b/internal/lifecycle/review_execution_binding_test.go
new file mode 100644
index 0000000..31011a9
--- /dev/null
+++ b/internal/lifecycle/review_execution_binding_test.go
@@ -0,0 +1,112 @@
+package lifecycle
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+)
+
+func TestReviewExecutionIdentityRequiresSharedOwnerAndCall(t *testing.T) {
+	s, g, journal, _ := assignedReviewFixture(t, true)
+	if err := s.ProvisionReviewAssignment(g); err != nil {
+		t.Fatal(err)
+	}
+	g, err := s.readEvidenceGrant(g.ID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	j := EvidenceJob{ID: "review-owner-fixture", Capability: ReviewFindingsCapability, OrganizationID: g.OrganizationID, AssignmentID: g.AssignmentID, EndpointID: g.EndpointID, Generation: g.Generation, RequestSHA256: g.Assignment.InputSHA256, Ownership: &EvidenceOwnership{GrantID: g.ID, AttemptID: "generation-one"}, Execution: &EvidenceExecution{ProfileSHA256: g.Resources.ProfileSHA256}}
+	// This descriptor isolates retained identity; it is not an admitted job.
+	if err := s.verifyReviewExecutionBinding(g, j, false); !errors.Is(err, ErrEvidenceAuthority) {
+		t.Fatal("missing organization execution owner accepted", err)
+	}
+	binding, err := s.reviewExecutionBinding(g, j)
+	if err != nil {
+		t.Fatal(err)
+	}
+	endpoint, err := s.Endpoint(g.EndpointID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	project := organization.Project{SchemaVersion: 1, OrganizationID: endpoint.OrganizationID, ProjectID: endpoint.ProjectID, Seats: endpoint.DeclaredSeats}
+	if receipt, err := journal.BindReviewExecution(project, binding, endpoint.CapsuleID, endpoint.ExternalSubjectID); err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	if err := s.verifyReviewExecutionBinding(g, j, false); err != nil {
+		t.Fatal("retained owner refused", err)
+	}
+	if err := s.verifyReviewExecutionBinding(g, j, true); !errors.Is(err, ErrEvidenceAuthority) {
+		t.Fatal("binding alone represented a model call", err)
+	}
+	// Exercise the actual organization lock wrapper before writing the trusted
+	// shared-intent primitive. No engine or backend is invoked by this fixture.
+	authority := &evidenceJournalAuthority{store: s, principal: g.WorkerID}
+	if _, err := s.withReviewTransactionFence(EvidenceTransaction{Job: j}, authority, func() (EvidenceTransactionReceipt, error) {
+		release, err := s.lockAdmissionTransaction()
+		if err != nil {
+			return EvidenceTransactionReceipt{}, err
+		}
+		defer release()
+		releaseEndpoint, err := s.lockEndpointRun(j.EndpointID)
+		if err != nil {
+			return EvidenceTransactionReceipt{}, err
+		}
+		defer releaseEndpoint()
+		return EvidenceTransactionReceipt{}, journal.RecordReviewCallIntent(binding)
+	}); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.verifyReviewExecutionBinding(g, j, true); err != nil {
+		t.Fatal("matching retained intent refused", err)
+	}
+	for _, change := range []func(*EvidenceJob){
+		func(j *EvidenceJob) { j.ID = "replacement-job" },
+		func(j *EvidenceJob) { j.Ownership.AttemptID = "generation-two" },
+		func(j *EvidenceJob) { j.Execution.ProfileSHA256 = strings.Repeat("f", 64) },
+		func(j *EvidenceJob) { j.RequestSHA256 = strings.Repeat("e", 64) },
+	} {
+		changed := j
+		ownership, execution := *j.Ownership, *j.Execution
+		changed.Ownership, changed.Execution = &ownership, &execution
+		change(&changed)
+		if err := s.verifyReviewExecutionBinding(g, changed, true); !errors.Is(err, ErrEvidenceAuthority) {
+			t.Fatal("replacement execution accepted", err)
+		}
+	}
+	other, err := NewStore(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := other.verifyReviewExecutionBinding(g, j, true); !errors.Is(err, ErrEvidenceAuthority) {
+		t.Fatal("another runtime root accepted retained owner", err)
+	}
+	// Even matching owner/intent records must not open the staged dispatcher.
+	for _, selection := range []bool{false, true} {
+		a := &evidenceJournalAuthority{store: s, principal: g.ActorID, selection: selection}
+		if _, err := a.AuthorizeEvidence(EvidenceTransaction{Job: j}); !errors.Is(err, ErrEvidenceAuthority) {
+			t.Fatal("retained identity enabled staged review effects", err)
+		}
+	}
+	intentPath := filepath.Join(journal.Root, "work", "review-call-intents", binding.AttemptID+".json")
+	intent, err := journal.ReadReviewCallIntent(binding.AttemptID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	intent.Execution.JobID = "replacement-job"
+	if err := atomicJSON(intentPath, intent); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.verifyReviewExecutionBinding(g, j, true); !errors.Is(err, ErrEvidenceAuthority) {
+		t.Fatal("call from a different execution accepted", err)
+	}
+	if err := os.WriteFile(intentPath, []byte("{"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.verifyReviewExecutionBinding(g, j, true); !errors.Is(err, ErrEvidenceAuthority) {
+		t.Fatal("partial intent represented a completed call", err)
+	}
+}
diff --git a/internal/lifecycle/review_generation.go b/internal/lifecycle/review_generation.go
index eb6671d..ef95a2c 100644
--- a/internal/lifecycle/review_generation.go
+++ b/internal/lifecycle/review_generation.go
@@ -13,6 +13,18 @@ import (
 // usage. Invalid/truncated output cannot erase evidence or authorize a retry.
 // The enclosing worker still owes current work/profile/engine authorization.
 func runReviewGeneration(ctx context.Context, input reviewartifact.Request, expectedDigest string, dir string, profile EvidenceProfile, authorize func() error, generate func(context.Context, []byte, int) (inferenceadapter.Result, error)) (inferenceadapter.Result, error) {
+	if authorize == nil {
+		return inferenceadapter.Result{}, ErrEvidenceInvalid
+	}
+	return runReviewGenerationWithAdmission(ctx, input, expectedDigest, dir, profile, func(commit func() error) error {
+		if err := authorize(); err != nil {
+			return err
+		}
+		return commit()
+	}, generate)
+}
+
+func runReviewGenerationWithAdmission(ctx context.Context, input reviewartifact.Request, expectedDigest string, dir string, profile EvidenceProfile, admit func(func() error) error, generate func(context.Context, []byte, int) (inferenceadapter.Result, error)) (inferenceadapter.Result, error) {
 	digest, err := input.Digest()
 	if err != nil || digest != expectedDigest || profile.ReviewModelID == "" || profile.ReviewModelID != input.Input.ModelID || profile.validateReviewPolicy() != nil || evidenceGenerationCalls(profile.GenerationCalls) != 1 || profile.Sampling != inferenceadapter.EvidenceSamplingGreedy {
 		return inferenceadapter.Result{}, ErrEvidenceInvalid
@@ -21,7 +33,7 @@ func runReviewGeneration(ctx context.Context, input reviewartifact.Request, expe
 	if err != nil {
 		return inferenceadapter.Result{}, ErrEvidenceInvalid
 	}
-	return runRetainedGenerations(ctx, request, dir, profile, authorize, generate, func(result inferenceadapter.Result) error {
+	return runRetainedGenerationsWithAdmission(ctx, request, dir, profile, admit, generate, func(result inferenceadapter.Result) error {
 		if result.FinishReason != "stop" {
 			return inferenceadapter.ErrReviewTruncated
 		}
diff --git a/internal/lifecycle/review_generation_admission.go b/internal/lifecycle/review_generation_admission.go
new file mode 100644
index 0000000..92ff515
--- /dev/null
+++ b/internal/lifecycle/review_generation_admission.go
@@ -0,0 +1,100 @@
+package lifecycle
+
+import (
+	"context"
+	"encoding/json"
+	"os"
+	"path/filepath"
+	"reflect"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+)
+
+// admitReviewGeneration holds current work/runtime authority only through the
+// durable intent callback. It must never wrap a model/provider call. The intent
+// is the admission point; a later crash leaves a spent-or-unknown call.
+func (w *EvidenceWorker) admitReviewGeneration(ctx context.Context, job EvidenceJob, commit func() error) error {
+	if w.Store == nil || commit == nil || job.Capability != ReviewFindingsCapability || job.Ownership == nil || job.Execution == nil || !validEvidenceJobID(job.ID) {
+		return ErrEvidenceAuthority
+	}
+	if err := ctx.Err(); err != nil {
+		return err
+	}
+	data, err := canonicalJSON(job)
+	if err != nil || len(data) > 256<<10 {
+		return ErrEvidenceInvalid
+	}
+	var frozen EvidenceJob
+	if err := json.Unmarshal(data, &frozen); err != nil {
+		return ErrEvidenceInvalid
+	}
+	s := w.Store
+	_, err = s.withReviewTransactionFence(EvidenceTransaction{Job: frozen}, &evidenceJournalAuthority{store: s, principal: w.Profile.WorkerID}, func() (EvidenceTransactionReceipt, error) {
+		var zero EvidenceTransactionReceipt
+		release, err := s.lockAdmissionTransaction()
+		if err != nil {
+			return zero, err
+		}
+		defer release()
+		releaseEndpoint, err := s.lockEndpointRun(frozen.EndpointID)
+		if err != nil {
+			return zero, err
+		}
+		defer releaseEndpoint()
+		jobs, err := s.EvidenceJobs()
+		if err != nil {
+			return zero, ErrEvidenceAuthority
+		}
+		current, ok := jobs[frozen.ID]
+		if !ok || current.Capability != ReviewFindingsCapability || current.AccountingClosed || current.ResultSHA256 != "" || current.Ownership == nil || current.Ownership.Engine == nil || current.Ownership.LaunchAborted || current.Ownership.GrantID != frozen.Ownership.GrantID || current.Ownership.AttemptID != frozen.Ownership.AttemptID || current.OrganizationID != frozen.OrganizationID || current.AssignmentID != frozen.AssignmentID || current.EndpointID != frozen.EndpointID || current.Generation != frozen.Generation || current.RequestSHA256 != frozen.RequestSHA256 || current.Execution == nil || !reflect.DeepEqual(current.Execution, frozen.Execution) || current.Execution.ProfileSHA256 != w.Profile.Digest() {
+			return zero, ErrEvidenceAuthority
+		}
+		g, err := s.readEvidenceGrant(current.Ownership.GrantID)
+		if err != nil || g.WorkerID != w.Profile.WorkerID || !w.Profile.matchesResourceGrant(g) {
+			return zero, ErrEvidenceAuthority
+		}
+		if _, err := s.ReviewInput(current); err != nil {
+			return zero, ErrEvidenceAuthority
+		}
+		if err := w.verifyReviewEngine(*current.Ownership.Engine); err != nil {
+			return zero, ErrEvidenceAuthority
+		}
+		endpoint, err := s.Endpoint(current.EndpointID)
+		if err != nil || endpoint.State != EndpointActive || (OrganizationBindingVerifier{Now: s.now}).VerifyBinding(endpoint) != nil {
+			return zero, ErrEvidenceAuthority
+		}
+		// Check time after the lock waits and kernel/source observations.
+		now := s.now()
+		if now.Before(current.Execution.AdmittedAt) || !now.Before(current.Execution.Deadline) || now.Before(g.IssuedAt) || !now.Before(g.ExpiresAt) || !now.Before(endpoint.OwnershipExpiresAt) {
+			return zero, ErrEvidenceAuthority
+		}
+		if err := ctx.Err(); err != nil {
+			return zero, err
+		}
+		binding, err := s.reviewExecutionBinding(g, current)
+		if err != nil {
+			return zero, err
+		}
+		if err := (organization.Store{Root: g.Assignment.BindingRoot}).RecordReviewCallIntent(binding); err != nil {
+			return zero, err
+		}
+		return zero, commit()
+	})
+	return err
+}
+
+// The journal captures the gated launcher before exec. Its executable is
+// expected to change to the pinned engine, but PID/birth/UID/parent must not.
+// Profile asset hashes are validated before launch; this checks live identity.
+func (w *EvidenceWorker) verifyReviewEngine(expected processidentity.Identity) error {
+	current, err := processidentity.Observe(expected.PID)
+	if err != nil || current.PID != expected.PID || current.Birth != expected.Birth || current.UID != expected.UID || current.UID != uint32(os.Geteuid()) || current.ParentPID != expected.ParentPID || current.ParentPID != os.Getpid() {
+		return ErrEvidenceAuthority
+	}
+	engine, err := filepath.EvalSymlinks(w.Profile.EnginePath)
+	if err != nil || !filepath.IsAbs(engine) || current.Executable != engine {
+		return ErrEvidenceAuthority
+	}
+	return nil
+}
diff --git a/internal/lifecycle/review_generation_admission_test.go b/internal/lifecycle/review_generation_admission_test.go
new file mode 100644
index 0000000..48a355c
--- /dev/null
+++ b/internal/lifecycle/review_generation_admission_test.go
@@ -0,0 +1,115 @@
+package lifecycle
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"golang.org/x/sys/unix"
+)
+
+func TestReviewGenerationAdmissionFencesIntentAndRefusesStaleAuthority(t *testing.T) {
+	for _, mode := range []string{"commit", "exec-transition", "revoked", "closed", "expired", "changed-process", "changed-parent", "wrong-engine"} {
+		t.Run(mode, func(t *testing.T) {
+			s, g, journal, _ := assignedReviewFixture(t, true)
+			child := ownedChild(t)
+			identity, err := processidentity.Observe(child.Process.Pid)
+			if err != nil {
+				t.Fatal(err)
+			}
+			profile := EvidenceProfile{ReviewModelID: "fixture-model", EnginePath: identity.Executable, WorkerID: g.WorkerID, RecoveryID: g.RecoveryID, Resources: &EvidenceProfileResources{MemoryBytes: 8 << 30, ContextTokens: 8192}}
+			if mode == "wrong-engine" {
+				profile.EnginePath = "/definitely-absent-fixture-engine"
+			}
+			g.Resources.ProfileSHA256 = profile.Digest()
+			if err := s.ProvisionReviewAssignment(g); err != nil {
+				t.Fatal(err)
+			}
+			g, err = s.readEvidenceGrant(g.ID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			now := time.Now().UTC()
+			j := EvidenceJob{ID: "review-generation-fixture", Capability: ReviewFindingsCapability, OrganizationID: g.OrganizationID, AssignmentID: g.AssignmentID, EndpointID: g.EndpointID, Generation: g.Generation, Revision: 3, RequestSHA256: g.Assignment.InputSHA256, Ownership: &EvidenceOwnership{GrantID: g.ID, AttemptID: "generation-one", Engine: &identity}, Execution: &EvidenceExecution{ProfileSHA256: profile.Digest(), AdmittedAt: now.Add(-time.Second), Deadline: now.Add(time.Minute)}}
+			switch mode {
+			case "exec-transition":
+				identity.Executable = "/fixture/private-launch-trampoline"
+			case "changed-parent":
+				identity.ParentPID++
+			case "revoked":
+				if err := s.RevokeEvidenceActor(g.ID); err != nil {
+					t.Fatal(err)
+				}
+			case "closed":
+				j.AccountingClosed = true
+			case "expired":
+				j.Execution.Deadline = now.Add(-time.Millisecond)
+			case "changed-process":
+				identity.Birth += "-changed"
+			}
+			// Seed a running-job snapshot using an owned child solely to
+			// isolate authority/locking. No engine or profile is qualified here.
+			state, err := s.readEvidenceState()
+			if err != nil {
+				t.Fatal(err)
+			}
+			state.Jobs[j.ID] = j
+			if err := atomicJSON(filepath.Join(s.Root, "evidence-work-state.json"), state); err != nil {
+				t.Fatal(err)
+			}
+			execution, err := s.reviewExecutionBinding(g, j)
+			if err != nil {
+				t.Fatal(err)
+			}
+			endpoint, err := s.Endpoint(g.EndpointID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			project := organization.Project{SchemaVersion: 1, OrganizationID: endpoint.OrganizationID, ProjectID: endpoint.ProjectID, Seats: endpoint.DeclaredSeats}
+			if receipt, err := journal.BindReviewExecution(project, execution, endpoint.CapsuleID, endpoint.ExternalSubjectID); err != nil || receipt.Decision != "AUTHORIZED" {
+				t.Fatal(receipt, err)
+			}
+			called := false
+			w := EvidenceWorker{Store: s, Profile: profile}
+			err = w.admitReviewGeneration(context.Background(), j, func() error {
+				called = true
+				for _, path := range []string{filepath.Join(journal.Root, ".binding.lock"), filepath.Join(journal.Root, ".ownership.lock"), filepath.Join(s.Root, "production-admission.lock")} {
+					f, err := os.OpenFile(path, os.O_RDWR, 0600)
+					if err != nil {
+						return err
+					}
+					err = unix.Flock(int(f.Fd()), unix.LOCK_EX|unix.LOCK_NB)
+					if err == nil {
+						_ = unix.Flock(int(f.Fd()), unix.LOCK_UN)
+					}
+					_ = f.Close()
+					if !errors.Is(err, unix.EWOULDBLOCK) {
+						return errors.New("authority lock absent at intent commit")
+					}
+				}
+				if release, err := s.lockEndpointRun(j.EndpointID); !errors.Is(err, ErrEndpointRunBusy) {
+					if release != nil {
+						release()
+					}
+					return errors.New("endpoint custody not held at intent commit")
+				}
+				return nil
+			})
+			if mode == "commit" || mode == "exec-transition" {
+				if err != nil || !called {
+					t.Fatal("current authority failed", called, err)
+				}
+				if err := w.admitReviewGeneration(context.Background(), j, func() error { t.Error("shared call intent replayed"); return nil }); !errors.Is(err, organization.ErrReviewCallConsumed) {
+					t.Fatal("shared call intent did not fence replay", err)
+				}
+			} else if err == nil || called {
+				t.Fatal("stale authority reached intent", called, err)
+			}
+		})
+	}
+}
diff --git a/internal/lifecycle/review_recovery_test.go b/internal/lifecycle/review_recovery_test.go
new file mode 100644
index 0000000..0c9c517
--- /dev/null
+++ b/internal/lifecycle/review_recovery_test.go
@@ -0,0 +1,99 @@
+package lifecycle
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+)
+
+func TestReviewRecoveryPreservesSelectedOutboxAndChargeAfterActorRevocation(t *testing.T) {
+	s, g, journal, work := assignedReviewFixture(t, true)
+	if err := s.ProvisionReviewAssignment(g); err != nil {
+		t.Fatal(err)
+	}
+	g, err := s.readEvidenceGrant(g.ID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	child := ownedChild(t)
+	identity, err := processidentity.Observe(child.Process.Pid)
+	if err != nil {
+		t.Fatal(err)
+	}
+	now := time.Now().UTC()
+	j := EvidenceJob{ID: "review-recovery-fixture", Capability: ReviewFindingsCapability, OrganizationID: g.OrganizationID, AssignmentID: g.AssignmentID, EndpointID: g.EndpointID, Generation: g.Generation, Revision: 3, RequestSHA256: g.Assignment.InputSHA256, ResultSHA256: strings.Repeat("e", 64), Ownership: &EvidenceOwnership{GrantID: g.ID, AttemptID: "generation-one", Engine: &identity}, Execution: &EvidenceExecution{ProfileSHA256: g.Resources.ProfileSHA256, AdmittedAt: now, Deadline: now.Add(time.Minute)}}
+	intent := EvidenceDeliveryIntent{ID: "evidence-" + j.ID, JobID: j.ID, EndpointID: j.EndpointID, Generation: j.Generation, ResultSHA256: j.ResultSHA256, Target: reviewFindingsDeliveryTarget, ReviewAttemptID: work.Attempt.AttemptID}
+	// Isolate recovery from a seeded post-selection snapshot. Derive postings
+	// with the real accounting operations; this is not review admission or
+	// engine qualification, and the result digest is deliberately synthetic.
+	operations, err := (&evidenceJournalAuthority{store: s}).chargedResources(EvidenceTransaction{Job: j, Resources: evidenceAdmissionResources(g, j.ID)})
+	if err != nil {
+		t.Fatal(err)
+	}
+	resources, err := ApplyStaffingResources(g.envelopes(), nil, operations)
+	if err != nil {
+		t.Fatal(err)
+	}
+	state, err := s.readEvidenceState()
+	if err != nil {
+		t.Fatal(err)
+	}
+	state.Jobs[j.ID], state.Outbox[intent.ID], state.Postings = j, intent, resources.Postings
+	if err := atomicJSON(filepath.Join(s.Root, "evidence-work-state.json"), state); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.RevokeEvidenceActor(g.ID); err != nil {
+		t.Fatal(err)
+	}
+	if err := os.RemoveAll(journal.Root); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.RecoverOwnedEvidence(j.ID, j.Ownership.AttemptID, g.RecoveryID, j.Revision); !errors.Is(err, ErrEvidenceAuthority) {
+		t.Fatal("live review process reclaimed", err)
+	}
+	before, err := s.readEvidenceState()
+	if err != nil || !reflect.DeepEqual(state, before) {
+		t.Fatal("refused cleanup changed obligations", err)
+	}
+	if err := child.Process.Kill(); err != nil {
+		t.Fatal(err)
+	}
+	_ = child.Wait()
+	clock := s.now
+	s.now = func() time.Time { return g.RecoveryExpiresAt.Add(time.Second) }
+	if _, err := s.RecoverOwnedEvidence(j.ID, j.Ownership.AttemptID, g.RecoveryID, j.Revision); !errors.Is(err, ErrEvidenceAuthority) {
+		t.Fatal("expired independent authority reclaimed review", err)
+	}
+	s.now = clock
+	if _, err := s.RecoverOwnedEvidence(j.ID, j.Ownership.AttemptID, g.ActorID, j.Revision); !errors.Is(err, ErrEvidenceAuthority) {
+		t.Fatal("actor gained recovery authority", err)
+	}
+	receipt, err := s.RecoverOwnedEvidence(j.ID, j.Ownership.AttemptID, g.RecoveryID, j.Revision)
+	if err != nil {
+		t.Fatal("independent cleanup required actor journal", err)
+	}
+	again, err := s.RecoverOwnedEvidence(j.ID, j.Ownership.AttemptID, g.RecoveryID, j.Revision)
+	if err != nil || again != receipt {
+		t.Fatal("cleanup replay changed receipt", again, err)
+	}
+	after, err := s.readEvidenceState()
+	if err != nil || !after.Jobs[j.ID].AccountingClosed || after.Jobs[j.ID].ResultSHA256 != j.ResultSHA256 || after.Outbox[intent.ID] != intent {
+		t.Fatal("cleanup lost selected evidence", err)
+	}
+	ownedAssert(t, s, g, 1, 1, 1, 0)
+	balances, err := ApplyStaffingResources(g.envelopes(), after.Postings, nil)
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, balance := range balances.States {
+		if balance.Reserved != 0 {
+			t.Fatal("cleanup retained a resource reservation", balance.Envelope.Key)
+		}
+	}
+}
diff --git a/internal/lifecycle/review_selection.go b/internal/lifecycle/review_selection.go
index 3faa2ab..7af6bc9 100644
--- a/internal/lifecycle/review_selection.go
+++ b/internal/lifecycle/review_selection.go
@@ -14,6 +14,18 @@ import (
 // This is a work-journal destination, not a lifecycle command for an actor.
 const reviewFindingsDeliveryTarget = "organization.review-findings.v1"
 
+func (s *Store) verifyReviewSelectedResult(j EvidenceJob) error {
+	if j.Capability != ReviewFindingsCapability || !validEvidenceDigest(j.ResultSHA256) {
+		return ErrEvidenceAuthority
+	}
+	request, err := s.ReviewInput(j)
+	if err != nil {
+		return err
+	}
+	_, err = s.readReviewResult(request, j.ResultSHA256)
+	return err
+}
+
 // SelectReviewFindings retains validated informational findings and selects a
 // work-journal outbox entry atomically with the job. The production authorizer
 // still refuses review jobs until the complete dispatcher is integrated.
diff --git a/internal/lifecycle/review_selection_test.go b/internal/lifecycle/review_selection_test.go
index f72bcaa..27b5a04 100644
--- a/internal/lifecycle/review_selection_test.go
+++ b/internal/lifecycle/review_selection_test.go
@@ -1,9 +1,15 @@
 package lifecycle
 
 import (
+	"crypto/sha256"
+	"encoding/hex"
 	"encoding/json"
+	"os"
+	"path/filepath"
 	"strings"
 	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
 )
 
 func TestReviewDeliveryShapeCannotBecomeActorCommand(t *testing.T) {
@@ -41,3 +47,52 @@ func TestReviewDeliveryShapeCannotBecomeActorCommand(t *testing.T) {
 		t.Fatal("legacy map delivery changed", err)
 	}
 }
+
+func TestReviewSelectionCommitRequiresRetainedPrivateFindings(t *testing.T) {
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
+	findings := reviewartifact.Findings{Schema: "zeo.review-findings/v1", Authority: "INFORMATIONAL", Input: request.Input, Status: "UNABLE", Coverage: "partial", UnableReason: "Bounded source only."}
+	data, err := canonicalJSON(findings)
+	if err != nil {
+		t.Fatal(err)
+	}
+	sum := sha256.Sum256(data)
+	digest := hex.EncodeToString(sum[:])
+	j := EvidenceJob{Capability: ReviewFindingsCapability, OrganizationID: g.OrganizationID, AssignmentID: g.AssignmentID, EndpointID: g.EndpointID, Generation: g.Generation, RequestSHA256: g.Assignment.InputSHA256, ResultSHA256: digest, Ownership: &EvidenceOwnership{GrantID: g.ID}, Execution: &EvidenceExecution{ProfileSHA256: g.Resources.ProfileSHA256}}
+	// Isolate the final artifact check; this descriptor is not an admitted job.
+	if err := s.verifyReviewSelectedResult(j); err == nil {
+		t.Fatal("result digest alone authorized selection")
+	}
+	path := filepath.Join(s.Root, "evidence-results", digest+".json")
+	if err := writeImmutable(path, data); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.verifyReviewSelectedResult(j); err != nil {
+		t.Fatal("exact private artifact refused", err)
+	}
+	if err := os.Chmod(path, 0644); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.verifyReviewSelectedResult(j); err == nil {
+		t.Fatal("public artifact authorized selection")
+	}
+	if err := os.Chmod(path, 0600); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.RevokeEvidenceActor(g.ID); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.verifyReviewSelectedResult(j); err == nil {
+		t.Fatal("retained artifact bypassed revoked source authority")
+	}
+}
diff --git a/internal/organization/review_call_intent.go b/internal/organization/review_call_intent.go
new file mode 100644
index 0000000..fa42444
--- /dev/null
+++ b/internal/organization/review_call_intent.go
@@ -0,0 +1,97 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"golang.org/x/sys/unix"
+)
+
+var ErrReviewCallConsumed = errors.New("organization.review_call_spent_or_unknown")
+
+// A retained intent says the single call may have happened, not that it
+// succeeded. It is never deleted or reused to authorize another generation.
+type ReviewCallIntent struct {
+	SchemaVersion int                    `json:"schema_version"`
+	Execution     ReviewExecutionBinding `json:"execution"`
+	RecordedAt    string                 `json:"recorded_at"`
+}
+
+// RecordReviewCallIntent is a trusted runtime primitive. The caller must hold
+// current organization binding/ownership and runtime authority locks. This
+// primitive deliberately acquires no nested locks and grants no authority by
+// itself. Persist it before the local intent; any interruption then consumes
+// the call conservatively, even when no backend was reached.
+func (s Store) RecordReviewCallIntent(binding ReviewExecutionBinding) error {
+	if binding.validate() != nil {
+		return errors.New("organization.review_execution_invalid")
+	}
+	retained, err := s.ReadReviewExecution(binding.AttemptID)
+	if err != nil || retained != binding {
+		return errors.New("organization.review_execution_changed")
+	}
+	intent := ReviewCallIntent{SchemaVersion: 1, Execution: binding, RecordedAt: time.Now().UTC().Format(time.RFC3339Nano)}
+	data, err := canonical(intent)
+	if err != nil {
+		return err
+	}
+	dir := filepath.Join(s.Root, "work", "review-call-intents")
+	for _, path := range []string{s.Root, filepath.Join(s.Root, "work"), dir} {
+		if err := os.MkdirAll(path, 0700); err != nil || seatprofile.ValidatePrivateDirectory(path) != nil {
+			return errors.New("organization.review_call_storage_unsafe")
+		}
+	}
+	f, err := os.OpenFile(filepath.Join(dir, binding.AttemptID+".json"), os.O_WRONLY|os.O_CREATE|os.O_EXCL|unix.O_NOFOLLOW, 0600)
+	if errors.Is(err, os.ErrExist) {
+		return ErrReviewCallConsumed
+	}
+	if err != nil {
+		return err
+	}
+	// Never remove a partially written or unsynced intent on failure. Its
+	// existence is sufficient to refuse replay, including identical bytes.
+	if _, err := f.Write(data); err != nil {
+		_ = f.Close()
+		return err
+	}
+	if err := f.Sync(); err != nil {
+		_ = f.Close()
+		return err
+	}
+	if err := f.Close(); err != nil {
+		return err
+	}
+	for _, path := range []string{dir, filepath.Join(s.Root, "work"), s.Root} {
+		f, err := os.OpenFile(path, os.O_RDONLY|unix.O_NOFOLLOW, 0)
+		if err != nil {
+			return err
+		}
+		err = f.Sync()
+		closeErr := f.Close()
+		if err != nil || closeErr != nil {
+			return errors.New("organization.review_call_sync_failed")
+		}
+	}
+	readback, err := s.ReadReviewCallIntent(binding.AttemptID)
+	if err != nil || readback != intent {
+		return errors.New("organization.review_call_readback_failed")
+	}
+	return nil
+}
+
+func (s Store) ReadReviewCallIntent(attemptID string) (ReviewCallIntent, error) {
+	var intent ReviewCallIntent
+	if err := s.readAnalysisWork("review-call-intents", attemptID, &intent); err != nil {
+		return intent, err
+	}
+	if intent.SchemaVersion != 1 || intent.Execution.validate() != nil || intent.Execution.AttemptID != attemptID {
+		return ReviewCallIntent{}, errors.New("organization.review_call_invalid")
+	}
+	if _, err := time.Parse(time.RFC3339Nano, intent.RecordedAt); err != nil {
+		return ReviewCallIntent{}, errors.New("organization.review_call_invalid")
+	}
+	return intent, nil
+}
diff --git a/internal/organization/review_call_intent_test.go b/internal/organization/review_call_intent_test.go
new file mode 100644
index 0000000..90b4cc8
--- /dev/null
+++ b/internal/organization/review_call_intent_test.go
@@ -0,0 +1,92 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+	"time"
+)
+
+func reviewCallFixture(t *testing.T) (Store, ReviewExecutionBinding) {
+	t.Helper()
+	request := reviewSourceFixture()
+	s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Time{}, &request, true)
+	claim, err := s.BeginReviewAttempt(p, ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1, SourceRequest: &request}, b.CapsuleID, 102)
+	if err != nil || claim.State != "CLAIMED" {
+		t.Fatal(claim, err)
+	}
+	digest, err := request.Digest()
+	if err != nil {
+		t.Fatal(err)
+	}
+	binding := ReviewExecutionBinding{SchemaVersion: 1, AttemptID: claim.Attempt.AttemptID, RuntimeRoot: t.TempDir(), JobID: "review-job", GrantID: "review-grant", GenerationID: "generation-one", RequestDigest: digest, ProfileDigest: "sha256:" + strings.Repeat("a", 64)}
+	if receipt, err := s.BindReviewExecution(p, binding, b.CapsuleID, 102); err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	return s, binding
+}
+
+func TestReviewCallIntentIsExclusiveAcrossStoresAndRuntimeLoss(t *testing.T) {
+	s, binding := reviewCallFixture(t)
+	changed := binding
+	changed.JobID = "other-job"
+	if err := s.RecordReviewCallIntent(changed); err == nil {
+		t.Fatal("different execution consumed call")
+	}
+	// Isolate the exclusive storage primitive. Production callers additionally
+	// owe the documented current-authority locks; this test invokes no model.
+	done := make(chan error, 6)
+	for i := 0; i < 6; i++ {
+		go func() { done <- (Store{Root: s.Root}).RecordReviewCallIntent(binding) }()
+	}
+	winners := 0
+	for i := 0; i < 6; i++ {
+		err := <-done
+		if err == nil {
+			winners++
+		} else if !errors.Is(err, ErrReviewCallConsumed) {
+			t.Fatal("unexpected intent refusal", err)
+		}
+	}
+	if winners != 1 {
+		t.Fatal("exclusive intent winners", winners)
+	}
+	intent, err := s.ReadReviewCallIntent(binding.AttemptID)
+	if err != nil || intent.Execution != binding {
+		t.Fatal("wrong retained execution", intent, err)
+	}
+	if err := os.RemoveAll(binding.RuntimeRoot); err != nil {
+		t.Fatal(err)
+	}
+	if err := (Store{Root: s.Root}).RecordReviewCallIntent(binding); !errors.Is(err, ErrReviewCallConsumed) {
+		t.Fatal("runtime file loss reopened model call", err)
+	}
+}
+
+func TestReviewCallIntentNeverRepairsPartialOrPublicIntent(t *testing.T) {
+	for _, partial := range []bool{false, true} {
+		s, binding := reviewCallFixture(t)
+		if err := s.RecordReviewCallIntent(binding); err != nil {
+			t.Fatal(err)
+		}
+		path := filepath.Join(s.Root, "work", "review-call-intents", binding.AttemptID+".json")
+		if partial {
+			if err := os.WriteFile(path, []byte("{"), 0600); err != nil {
+				t.Fatal(err)
+			}
+		} else if err := os.Chmod(path, 0644); err != nil {
+			t.Fatal(err)
+		}
+		if _, err := s.ReadReviewCallIntent(binding.AttemptID); err == nil {
+			t.Fatal("unsafe intent reported healthy")
+		}
+		if err := s.RecordReviewCallIntent(binding); !errors.Is(err, ErrReviewCallConsumed) {
+			t.Fatal("unsafe intent authorized another call", err)
+		}
+		if _, err := s.ReadReviewCallIntent(binding.AttemptID); err == nil {
+			t.Fatal("retry repaired unsafe intent")
+		}
+	}
+}
diff --git a/internal/organization/review_execution.go b/internal/organization/review_execution.go
new file mode 100644
index 0000000..99daf42
--- /dev/null
+++ b/internal/organization/review_execution.go
@@ -0,0 +1,115 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"golang.org/x/sys/unix"
+)
+
+// ReviewExecutionBinding names one execution owner for one canonical review
+// attempt. It reserves no resources and grants no right to call a model.
+type ReviewExecutionBinding struct {
+	SchemaVersion int    `json:"schema_version"`
+	AttemptID     string `json:"attempt_id"`
+	RuntimeRoot   string `json:"runtime_root"`
+	JobID         string `json:"job_id"`
+	GrantID       string `json:"grant_id"`
+	GenerationID  string `json:"generation_id"`
+	RequestDigest string `json:"request_digest"`
+	ProfileDigest string `json:"profile_digest"`
+}
+
+func (b ReviewExecutionBinding) validate() error {
+	if b.SchemaVersion != 1 || !reviewAttemptIDPattern.MatchString(b.AttemptID) || !filepath.IsAbs(b.RuntimeRoot) || filepath.Clean(b.RuntimeRoot) != b.RuntimeRoot || len(b.RuntimeRoot) > 4096 || !reviewRequestDigestPattern.MatchString(b.RequestDigest) || !reviewRequestDigestPattern.MatchString(b.ProfileDigest) {
+		return errors.New("organization.review_execution_invalid")
+	}
+	for _, id := range []string{b.JobID, b.GrantID, b.GenerationID} {
+		if validateRecordID(id) != nil {
+			return errors.New("organization.review_execution_invalid")
+		}
+	}
+	return nil
+}
+
+// BindReviewExecution is a trusted runtime operation using admitted canonical
+// work. Exact replay can reconcile an interrupted job admission; another root,
+// grant, job or generation cannot replace the retained binding. Replay is NOT
+// permission to repeat a generation, which needs a separate exclusive call intent.
+func (s Store) BindReviewExecution(project Project, binding ReviewExecutionBinding, capsule string, subject int64) (Receipt, error) {
+	if err := binding.validate(); err != nil {
+		return Receipt{}, err
+	}
+	var attempt Attempt
+	if err := s.readAnalysisWork("attempts", binding.AttemptID, &attempt); err != nil {
+		return Receipt{}, err
+	}
+	if attempt.AttemptID != binding.AttemptID || attempt.Validate() != nil || attempt.ReviewRequestDigest != binding.RequestDigest {
+		return Receipt{}, errors.New("organization.review_execution_source_changed")
+	}
+	var result Receipt
+	permission, err := s.withReviewSession(project, attempt.SessionID, capsule, subject, func(packet WorkPacket, session DeliverySession) error {
+		current, err := s.AnalysisWorkStatusFor(packet.PacketID)
+		if err != nil || current.Attempt.AttemptID != binding.AttemptID || current.Session.SessionID != session.SessionID {
+			return errors.New("organization.review_execution_work_changed")
+		}
+		request, err := s.ReadReviewRequest(binding.AttemptID)
+		if err != nil {
+			return err
+		}
+		digest, err := request.Digest()
+		if err != nil || digest != binding.RequestDigest {
+			return errors.New("organization.review_execution_source_changed")
+		}
+		for _, dir := range []string{s.Root, filepath.Join(s.Root, "work"), filepath.Join(s.Root, "work", "review-executions")} {
+			if err := os.MkdirAll(dir, 0700); err != nil || seatprofile.ValidatePrivateDirectory(dir) != nil {
+				return errors.New("organization.review_execution_storage_unsafe")
+			}
+		}
+		result, err = s.writeWork("review-executions", binding.AttemptID, binding)
+		if err != nil {
+			return err
+		}
+		retained, err := s.ReadReviewExecution(binding.AttemptID)
+		if err != nil || !reflect.DeepEqual(retained, binding) {
+			return errors.New("organization.review_execution_readback_failed")
+		}
+		// A matching replay must establish durability too: the first writer
+		// may have persisted bytes but lost its reply before file/directory sync.
+		paths := []string{filepath.Join(s.Root, "work", "review-executions", binding.AttemptID+".json"), filepath.Join(s.Root, "work", "review-executions"), filepath.Join(s.Root, "work"), s.Root}
+		for _, path := range paths {
+			f, err := os.OpenFile(path, os.O_RDONLY|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0)
+			if err != nil {
+				return err
+			}
+			err = f.Sync()
+			closeErr := f.Close()
+			if err != nil || closeErr != nil {
+				return errors.New("organization.review_execution_sync_failed")
+			}
+		}
+		return nil
+	})
+	if err != nil {
+		return Receipt{}, err
+	}
+	if permission.Decision != "AUTHORIZED" {
+		return permission, nil
+	}
+	return result, nil
+}
+
+// ReadReviewExecution is retained identity evidence, not current authority.
+func (s Store) ReadReviewExecution(attemptID string) (ReviewExecutionBinding, error) {
+	var binding ReviewExecutionBinding
+	if err := s.readAnalysisWork("review-executions", attemptID, &binding); err != nil {
+		return binding, err
+	}
+	if binding.validate() != nil || binding.AttemptID != attemptID {
+		return ReviewExecutionBinding{}, errors.New("organization.review_execution_invalid")
+	}
+	return binding, nil
+}
diff --git a/internal/organization/review_execution_test.go b/internal/organization/review_execution_test.go
new file mode 100644
index 0000000..41c8e97
--- /dev/null
+++ b/internal/organization/review_execution_test.go
@@ -0,0 +1,61 @@
+package organization
+
+import (
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+)
+
+func TestReviewExecutionBindingCannotMoveAcrossJobsGrantsOrRoots(t *testing.T) {
+	request := reviewSourceFixture()
+	s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Time{}, &request, true)
+	claim, err := s.BeginReviewAttempt(p, ReviewAttemptRequest{SessionID: session.SessionID, Input: input, Generation: 1, SourceRequest: &request}, b.CapsuleID, 102)
+	if err != nil || claim.State != "CLAIMED" {
+		t.Fatal(claim, err)
+	}
+	digest, err := request.Digest()
+	if err != nil {
+		t.Fatal(err)
+	}
+	binding := ReviewExecutionBinding{SchemaVersion: 1, AttemptID: claim.Attempt.AttemptID, RuntimeRoot: t.TempDir(), JobID: "review-job", GrantID: "review-grant", GenerationID: "generation-one", RequestDigest: digest, ProfileDigest: "sha256:" + strings.Repeat("a", 64)}
+	first, err := s.BindReviewExecution(p, binding, b.CapsuleID, 102)
+	if err != nil || first.Decision != "AUTHORIZED" {
+		t.Fatal(first, err)
+	}
+	again, err := (Store{Root: s.Root}).BindReviewExecution(p, binding, b.CapsuleID, 102)
+	if err != nil || !reflect.DeepEqual(first, again) {
+		t.Fatal("exact replay changed execution binding", again, err)
+	}
+	for _, change := range []func(*ReviewExecutionBinding){
+		func(b *ReviewExecutionBinding) { b.RuntimeRoot = t.TempDir() },
+		func(b *ReviewExecutionBinding) { b.JobID = "another-job" },
+		func(b *ReviewExecutionBinding) { b.GrantID = "another-grant" },
+		func(b *ReviewExecutionBinding) { b.GenerationID = "another-generation" },
+		func(b *ReviewExecutionBinding) { b.ProfileDigest = "sha256:" + strings.Repeat("b", 64) },
+		func(b *ReviewExecutionBinding) { b.RequestDigest = "sha256:" + strings.Repeat("c", 64) },
+	} {
+		changed := binding
+		change(&changed)
+		if receipt, err := s.BindReviewExecution(p, changed, b.CapsuleID, 102); err == nil && receipt.Decision == "AUTHORIZED" {
+			t.Fatal("replacement execution admitted", changed)
+		}
+		got, err := s.ReadReviewExecution(binding.AttemptID)
+		if err != nil || got != binding {
+			t.Fatal("replacement changed retained binding", got, err)
+		}
+	}
+	path := filepath.Join(s.Root, "work", "review-executions", binding.AttemptID+".json")
+	if err := os.Chmod(path, 0644); err != nil {
+		t.Fatal(err)
+	}
+	if receipt, err := s.BindReviewExecution(p, binding, b.CapsuleID, 102); err == nil && receipt.Decision == "AUTHORIZED" {
+		t.Fatal("unsafe retained execution reconciled")
+	}
+	info, err := os.Stat(path)
+	if err != nil || info.Mode().Perm() != 0644 {
+		t.Fatal("reconciliation repaired permissions", err)
+	}
+}
```
