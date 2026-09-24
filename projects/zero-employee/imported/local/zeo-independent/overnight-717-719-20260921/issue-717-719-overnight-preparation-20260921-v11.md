# Issues 717 and 719 — overnight preparation checkpoint 11

Status: PREPARED / UNQUALIFIED. No completion, activation or SHIPPED claim.
Repository: rodriveracom/zero-employee
Local branch: codex/ci-review-reliability-20260921 (not pushed)
Source head: fd81191ba7f92fd7e84e8aba94e95457f4cffcd7
Exact patch baseline: ae10befc191eb26210bbcca534e0221dcf5dc127 (checkpoint 10)

717 C1 preparation: strict private owner decoding; immutable v2 custody generation
pinned across backend restart and preserved across profile changes; lost/replaced
custody refuses admission/release. Legacy observation never upgrades ownership.
A one-way HoldScheduling primitive retains and synchronizes an exact-generation
pause intent before provider access. Only a new intent permits a pause PATCH;
retained intents permit observation only. Unknown replies never permit replay.
401/403 retain an auth marker and an in-memory latch before marker persistence.
Storage repair cannot clear the running backend's authorization refusal. Failed
marker persistence does NOT prove durable auth hold after a process restart.

Prepared fixtures cover restart, unknown/rejected mutation, auth refusal, unsafe
or partial storage, missing reservation/owner, changed identity, symlink intent,
and marker persistence failure. ALL behavioral fixtures remain UNEXECUTED.
The hold and drain primitives are NOT connected to Serve. Its existing cleanup
still stops transport and guest service after observation failure. Independent
custody supervisor, observer/transport lifetime separation, durable recovery,
explicit transitions/resume, and actual workflow survival proof remain required.
This is not a C1 completion claim or a live owner migration.

Added required minor release fragment. Previously qualified installed checker
54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1
ran release-fragment and no-python checks successfully at 3f3a8b7 plus fragment;
test-host-safety exited successfully WITH 68 advisories. Those results predate
later custody/hold changes and do not qualify this head. Current edits received
gofmt, whitespace checks and static commit hooks only. No candidate compilation,
behavioral/race/process/crash test, model invocation or live-provider mutation.

No new binary/profile/venue installed, source push, activation or deployment.
Named qualification venue delegation remains outstanding under ruling5754861521.
The ed1e4b96 registered request and ae10befc draft do not qualify this source head.
Latest paginated717 readback found no comments after checkpoint10 (5757115227).
Full717/719 scope remains active: C1, act9, PR132 current-head App attestation,
reserved operational acts, GitHub review-publication bridge, full orchestration,
resource/usage accounting, and accepted work-ledger program are not complete.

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

## Exact source delta from checkpoint 10

```diff
diff --git a/.release/ci-review-reliability-717-719.md b/.release/ci-review-reliability-717-719.md
new file mode 100644
index 0000000..7d51675
--- /dev/null
+++ b/.release/ci-review-reliability-717-719.md
@@ -0,0 +1,17 @@
+kind: minor
+
+Add source-bound informational review admission, execution ownership, one-call
+intent retention, findings selection and organization-journal delivery to the
+existing runtime and resource ledger. Architect can inspect retained findings,
+attributed dispositions and pending/held deliveries. Review findings and delivery
+receipts do not confer approval, merge authority or CI success.
+
+Prepare durable review-comment publication reconciliation without automatic
+reposting after an unknown response. Harden CI discovery/publication readbacks,
+authority JSON, worker startup custody and bounded changed-host-key recovery;
+add read-only worker inventory and nondestructive drain observation.
+
+These changes are prepared source, not a deployment or qualification claim.
+The review publication bridge and C1's durable custody supervisor, pause
+reconciliation and integrated drain remain incomplete. Exact-commit behavioral,
+concurrency, containment and venue qualification are required before activation.
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index 08d42aa..cd80836 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -1032,3 +1032,55 @@ Existing Quiescent shares the extracted provider inventory logic. Serve is not y
 connected: durable pause reconciliation and an independent custody lifetime remain
 prerequisites. Prepared fake-SSH/provider/pipe cases include active work, pause loss,
 foreign custody and unchanged live service/transport/claim; all remain unexecuted.
+
+Worker ownership reads now use strict authority decoding across reservation,
+startup, release, ownership certainty and interrupted transition checks. Prepared
+fixtures place duplicate/case-alias roots before the expected root and add unknown
+fields; no capacity/transition/release may follow, and bytes remain unchanged.
+They are unexecuted. Source tracing also established that v1's root/policy owner
+tuple cannot distinguish execution generations, so a durable pause protocol needs
+an admitted custody generation rather than a caller-chosen per-call intent key.
+That supervisor/owner-format integration remains outstanding; no live owner changed.
+
+## Required static gate preparation
+
+Added the missing current-diff release fragment; the repository gate requires one
+for cmd/internal changes. Its text describes prepared behavior and incomplete
+qualification rather than claiming deployment. With candidate source at 3f3a8b7
+plus this fragment, the separately qualified 54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1
+checker passed release-fragment (base 9ed71c3), no-python and test-host-safety.
+Full-tree gofmt listing and git diff --check were clean. The candidate binary was
+not compiled or executed by these read-only source checks.
+
+The host-safety scan returned advisory findings, not zero findings. New review
+launch/recovery/selection signal sites use the exact exec.Cmd process handles
+created by their fixtures and paired with Wait; the qualified venue must still
+validate runtime behavior. The retained scan includes pre-existing advisories,
+including the separately gated real launchd fixture. Static success grants no
+host execution or platform capability and is not full make verify success.
+
+## Persisted worker custody generations
+
+New worker claims now use v2 ownership records with a random 256-bit custody ID.
+Restart observation pins the exact retained tuple; later replacement/disappearance
+cannot silently become another admission. Reservations compare the pinned owner,
+profile transitions preserve generation, and successful explicit release allows a
+later claim to mint a new ID. Legacy v1 bytes remain unchanged and observation
+never upgrades them; known custody refuses another Claim operation.
+
+Prepared fixtures cover restart, replacement/release/reservation refusal, missing
+retained custody, new generation after release, legacy reconciliation without
+upgrade, and generation preservation across profile swap. They remain unexecuted.
+Only gofmt and whitespace/static checks passed. No live owner was changed.
+The custody supervisor and pause transition/intent protocol are still required;
+this identity change alone does not make C1 shutdown nondestructive.
+
+HoldScheduling is now prepared as a one-way, v2-custody-bound pause protocol. It
+persists/syncs/reads back intent before provider access; only the first invocation
+may issue one pause PATCH. Later invocations observe only, reconciling a lost reply
+without replay. 401/403 retains a marker that blocks further provider calls for
+that held generation. Existing or malformed intent never grants another mutation.
+The primitive preserves service/transport/ownership and does not enable scheduling.
+It is not wired into Serve/Fence; independent supervisor lifetime, explicit resume
+and integrated drain remain outstanding. Prepared restart/TLS/reservation fixtures
+are unrun; source formatting/whitespace checks only, no live provider action.
diff --git a/docs/worker-custody-recovery-717.md b/docs/worker-custody-recovery-717.md
index 93fc185..dc7ad6f 100644
--- a/docs/worker-custody-recovery-717.md
+++ b/docs/worker-custody-recovery-717.md
@@ -134,3 +134,82 @@ required before replacing destructive shutdown. Prepared fake-provider/SSH and
 pipe fixtures check idle/active work, pause loss, missing reservation/foreign owner,
 retained service/transport/claim and no provider mutation. They have not run and
 do not prove real workflow survival or cross-process custody.
+
+## Pause identity prerequisite found during storage tracing
+
+The current v1 owner tuple is only schema/runtime-root/policy-digest. Releasing and
+later claiming the same policy reproduces the same tuple. It cannot safely key a
+one-shot pause intent: a permanent key would conflate later execution cycles, while
+an arbitrary per-call key would allow an unknown PATCH to be retried under a new ID.
+File timestamps or a caller-created operation ID are not a substitute for admitted
+custody generation. The merge/review delivery effect journal is scoped to different
+authority identities; it cannot be reused by inventing a repository/head for a worker.
+
+The next custody format needs a durable generation admitted once with the claim and
+owned supervisor identity. Scheduling operations must derive their identity from
+that generation and a monotonic, explicitly admitted transition. A new supervisor
+must reconcile the retained generation, not mint a replacement because observation
+failed. Legacy owner records remain reconciliation-only evidence for this protocol;
+they must not silently acquire generation or pause-retry authority. Updating this
+format requires coordinated reservation, transition, release and restart handling.
+
+Prepared owner readers now use strict authority decoding at reservation, startup,
+release, certainty and interrupted-transition checks. Duplicate/aliased keys and
+unknown fields cannot establish ownership, and refused bytes remain untouched.
+These checks alone do not activate a custody supervisor.
+
+## Prepared claim generation format
+
+New claims now write a v2 owner with a random 256-bit custody ID. A backend pins
+the first exact observed owner and refuses a later generation replacement or
+disappearance; reservation checks use that pinned tuple. Profile replacement
+preserves the custody ID, including restart reconciliation under the incoming
+policy. Successful explicit release clears the in-memory pin so a subsequent
+new claim receives a fresh ID. Observation never upgrades a legacy v1 owner,
+and Claim refuses to mint another generation over known custody.
+
+This is unqualified source integration, not a live owner migration. It provides
+the generation component only. An owned independent supervisor, explicit
+scheduling transition identity and durable pause intent/readback protocol remain
+unimplemented. The current process/context still owns the transport lifetime.
+
+## Prepared one-way scheduling hold
+
+HoldScheduling now binds a private durable pause intent to an already owned v2
+custody generation. It requires the reservation, exact owner and safe runtime
+storage; synchronizes the intent and directory chain, then independently reads it
+back before provider access. It observes pause first. Only a newly created intent
+may issue one no_schedule=true PATCH. Any prior intent permits readback only;
+missing or unpaused provider evidence remains spent-or-unknown, never permission
+for another PATCH. Successful reconciliation still checks current custody.
+
+401/403 attempts to write a durable hold marker; when retained, another invocation
+refuses before provider access. The running backend also latches the refusal
+before attempting persistence, so repairing storage cannot silently retry refused
+credentials. Observing an existing marker sets the same latch. Automatic
+reconciliation never clears it. A failed marker write does not establish durable
+authorization hold across restart. The supervisor must treat storage failure as
+unresolved and must not automatically retry it. HTTP failures use typed status
+internally while preserving fixed public error strings. Storage failures refuse
+progress and require investigation; no failure removes an intent. A recorded
+PAUSED fact alone is not reused as current
+provider state. This primitive cannot enable scheduling or release custody.
+
+The operation is intentionally one-way per generation. An already-held generation
+cannot acquire a fresh pause identity after profile changes. Explicit transition
+and resume handling still need supervisor integration. Serve/Fence continue using
+the old pause path until that integration exists; this preparation does not fix
+active-work shutdown. Prepared TLS fixtures recreate the backend under the retained
+claim and reservation, exercising lost/rejected PATCH replies and auth holds.
+They remain unexecuted and do not establish live provider or workflow behavior.
+
+Additional prepared refusal fixtures cover legacy ownership, released reservation,
+cancelled context, missing retained owner, partial intent, changed agent/provider/
+generation, unsafe generation directory, symlink intent and partial auth marker.
+They invoke the hold twice and require no provider access, no ownership rewrite
+and no replacement of retained intent. These fixtures also remain unexecuted.
+Prepared 401/403 storage-failure fixtures make the scratch generation directory
+unsafe during the provider response, verify that marker persistence fails, then
+restore permissions and require that the same backend makes no further provider
+call while preserving owner and pause intent. This proves neither restart safety
+after marker loss nor a running supervisor; the fixtures are unexecuted.
diff --git a/internal/localci/external_storage.go b/internal/localci/external_storage.go
index 53fd270..85f7449 100644
--- a/internal/localci/external_storage.go
+++ b/internal/localci/external_storage.go
@@ -189,7 +189,7 @@ func reserveExternalStorageChecked(s *ExternalStorage, owner *workerOwner, valid
 	claim := filepath.Join(s.ColimaHome, workerOwnerName)
 	if _, err := os.Lstat(claim); !os.IsNotExist(err) {
 		var actual workerOwner
-		if err != nil || owner == nil || read(claim, &actual) != nil || actual != *owner {
+		if err != nil || owner == nil || readAuthority(claim, &actual) != nil || actual != *owner {
 			release()
 			return nil, errors.New("ci.storage_worker_ownership_unreconciled")
 		}
diff --git a/internal/localci/worker_admission_host.go b/internal/localci/worker_admission_host.go
index c4aef2e..6500872 100644
--- a/internal/localci/worker_admission_host.go
+++ b/internal/localci/worker_admission_host.go
@@ -3,6 +3,8 @@ package localci
 import (
 	"bytes"
 	"context"
+	"crypto/rand"
+	"encoding/hex"
 	"encoding/json"
 	"errors"
 	"fmt"
@@ -217,6 +219,7 @@ func (s Store) WorkerPolicy(id string) (WorkerPolicy, error) {
 }
 
 type workerOwner struct {
+	CustodyID    string `json:"custody_id,omitempty"`
 	Schema       string `json:"schema"`
 	Root         string `json:"root"`
 	PolicyDigest string `json:"policy_digest"`
@@ -230,6 +233,7 @@ type hostWorker struct {
 	client          *http.Client
 	token           string
 	mu              sync.Mutex
+	schedulingMu    sync.Mutex
 	listener        net.Listener
 	connections     map[net.Conn]bool
 	tunnel          *exec.Cmd
@@ -237,6 +241,7 @@ type hostWorker struct {
 	controlTunnel   *exec.Cmd
 	controlDone     chan error
 	reserved        bool
+	knownOwner      *workerOwner
 	transportOpened time.Time
 	// next is set ONLY by Store.TransitionWorker: the already-installed
 	// incoming policy a bounded profile transition replaces p with.
@@ -246,6 +251,9 @@ type hostWorker struct {
 	migrateLabels    bool
 	// Used only by explicit reconciliation, never a Serve or transition.
 	reconcileTrust *WorkerPolicy
+	// Protected by schedulingMu; never cleared by automatic reconciliation.
+	// Retains an auth refusal even if its durable marker cannot be written.
+	schedulingAuthHeld bool
 }
 
 func (s Store) workerBackend(id string) (*hostWorker, error) {
@@ -305,7 +313,7 @@ func (b *hostWorker) api(ctx context.Context, method, path string, body any, tar
 	}
 	defer r.Body.Close()
 	if r.StatusCode != http.StatusOK {
-		return fmt.Errorf("ci.worker_provider_http_%d", r.StatusCode)
+		return &workerProviderHTTPError{status: r.StatusCode}
 	}
 	raw, err := io.ReadAll(io.LimitReader(r.Body, 1<<20))
 	if err != nil || len(raw) >= 1<<20 {
@@ -406,7 +414,12 @@ func (b *hostWorker) stopTunnels(ctx context.Context) error {
 }
 
 func (b *hostWorker) owner() workerOwner {
-	return workerOwner{"zeo.worker-admission-owner/v1", b.s.Root, Digest(b.p)}
+	b.mu.Lock()
+	defer b.mu.Unlock()
+	if b.knownOwner != nil {
+		return *b.knownOwner
+	}
+	return workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(b.p)}
 }
 func (b *hostWorker) ownerPath() string {
 	return filepath.Join(b.p.Storage.ColimaHome, workerOwnerName)
@@ -414,16 +427,22 @@ func (b *hostWorker) ownerPath() string {
 func (b *hostWorker) PriorOwnership(context.Context) (bool, error) {
 	_, err := os.Lstat(b.ownerPath())
 	if os.IsNotExist(err) {
+		b.mu.Lock()
+		known := b.knownOwner != nil
+		b.mu.Unlock()
+		if known {
+			return true, errors.New("ci.worker_retained_custody_missing")
+		}
 		return false, nil
 	}
 	if err != nil {
 		return true, err
 	}
 	var old workerOwner
-	if err = read(b.ownerPath(), &old); err != nil {
+	if err = readAuthority(b.ownerPath(), &old); err != nil {
 		return true, errors.New("ci.worker_owner_unreadable")
 	}
-	if old != b.owner() {
+	if err := b.rememberOwner(old); err != nil {
 		return true, errors.New("ci.worker_foreign_ownership")
 	}
 	return true, nil
@@ -433,7 +452,8 @@ func (b *hostWorker) Reserve(context.Context) (func(), error) {
 }
 
 func (b *hostWorker) reserve(validateStorage func() error) (func(), error) {
-	release, err := reserveExternalStorageChecked(&b.p.Storage, &workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(b.p)}, validateStorage)
+	expected := b.owner()
+	release, err := reserveExternalStorageChecked(&b.p.Storage, &expected, validateStorage)
 	if err != nil {
 		return nil, err
 	}
@@ -443,7 +463,21 @@ func (b *hostWorker) reserve(validateStorage func() error) (func(), error) {
 	return func() { b.mu.Lock(); b.reserved = false; b.mu.Unlock(); release() }, nil
 }
 func (b *hostWorker) Claim(context.Context) error {
-	return writeBlob(b.ownerPath(), mustWorkerJSON(b.owner()))
+	b.mu.Lock()
+	defer b.mu.Unlock()
+	if b.knownOwner != nil {
+		return errors.New("ci.worker_prior_execution_requires_reconciliation")
+	}
+	var nonce [32]byte
+	if _, err := rand.Read(nonce[:]); err != nil {
+		return err
+	}
+	owner := workerOwner{Schema: "zeo.worker-admission-owner/v2", Root: b.s.Root, PolicyDigest: Digest(b.p), CustodyID: hex.EncodeToString(nonce[:])}
+	if err := writeBlob(b.ownerPath(), mustWorkerJSON(owner)); err != nil {
+		return err
+	}
+	b.knownOwner = &owner
+	return nil
 }
 
 // Runtime owns repair logic; independently installed policy supplies only
@@ -492,7 +526,7 @@ func (b *hostWorker) verifyWorkerInputs(ctx context.Context) error {
 func mustWorkerJSON(v any) []byte { raw, _ := json.Marshal(v); return raw }
 func (b *hostWorker) ReleaseOwnership(context.Context) error {
 	var old workerOwner
-	if err := read(b.ownerPath(), &old); err != nil {
+	if err := readAuthority(b.ownerPath(), &old); err != nil {
 		return err
 	}
 	if old != b.owner() {
@@ -506,7 +540,13 @@ func (b *hostWorker) ReleaseOwnership(context.Context) error {
 		return err
 	}
 	defer d.Close()
-	return d.Sync()
+	if err := d.Sync(); err != nil {
+		return err
+	}
+	b.mu.Lock()
+	b.knownOwner = nil
+	b.mu.Unlock()
+	return nil
 }
 func (b *hostWorker) Record(_ context.Context, state WorkerAdmissionState) error {
 	if b.reconcileTrust != nil {
diff --git a/internal/localci/worker_custody_identity.go b/internal/localci/worker_custody_identity.go
new file mode 100644
index 0000000..1f431fb
--- /dev/null
+++ b/internal/localci/worker_custody_identity.go
@@ -0,0 +1,30 @@
+package localci
+
+import "errors"
+
+func (o workerOwner) matchesPolicy(root, policyDigest string) bool {
+	if o.Root != root || o.PolicyDigest != policyDigest {
+		return false
+	}
+	switch o.Schema {
+	case "zeo.worker-admission-owner/v1":
+		return o.CustodyID == ""
+	case "zeo.worker-admission-owner/v2":
+		return digestPattern.MatchString(o.CustodyID)
+	default:
+		return false
+	}
+}
+
+// Pin the first observed exact generation for this backend. A later read cannot
+// silently adopt replacement custody even when root and policy still match.
+// Legacy claims remain legacy; observation never upgrades or mints a generation.
+func (b *hostWorker) rememberOwner(owner workerOwner) error {
+	b.mu.Lock()
+	defer b.mu.Unlock()
+	if !owner.matchesPolicy(b.s.Root, Digest(b.p)) || (b.knownOwner != nil && *b.knownOwner != owner) {
+		return errors.New("ci.worker_foreign_ownership")
+	}
+	b.knownOwner = &owner
+	return nil
+}
diff --git a/internal/localci/worker_custody_identity_test.go b/internal/localci/worker_custody_identity_test.go
new file mode 100644
index 0000000..fcf5660
--- /dev/null
+++ b/internal/localci/worker_custody_identity_test.go
@@ -0,0 +1,99 @@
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
+func TestWorkerCustodyGenerationSurvivesRestartAndRefusesReplacement(t *testing.T) {
+	s, policy, _ := transitionFixture(t, t.TempDir())
+	b := &hostWorker{s: s, p: policy}
+	ctx := context.Background()
+	if err := b.Claim(ctx); err != nil {
+		t.Fatal(err)
+	}
+	first := b.owner()
+	if first.Schema != "zeo.worker-admission-owner/v2" || !digestPattern.MatchString(first.CustodyID) {
+		t.Fatal("claim did not retain a generation")
+	}
+	before, err := os.ReadFile(b.ownerPath())
+	if err != nil {
+		t.Fatal(err)
+	}
+	restarted := &hostWorker{s: s, p: policy}
+	if prior, err := restarted.PriorOwnership(ctx); err != nil || !prior || restarted.owner() != first {
+		t.Fatal("restart did not pin retained generation", prior, err)
+	}
+	if err := restarted.Claim(ctx); err == nil {
+		t.Fatal("restart minted another generation over custody")
+	}
+	if after, err := os.ReadFile(b.ownerPath()); err != nil || !bytes.Equal(before, after) {
+		t.Fatal("observation or refused claim changed owner", err)
+	}
+	replacement := first
+	replacement.CustodyID = strings.Repeat("a", 64)
+	if replacement.CustodyID == first.CustodyID {
+		replacement.CustodyID = strings.Repeat("b", 64)
+	}
+	if err := os.WriteFile(b.ownerPath(), mustWorkerJSON(replacement), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := restarted.PriorOwnership(ctx); err == nil {
+		t.Fatal("backend silently adopted replacement generation")
+	}
+	if err := restarted.ReleaseOwnership(ctx); err == nil {
+		t.Fatal("backend released another generation")
+	}
+	checked := false
+	if release, err := restarted.reserve(func() error { checked = true; return nil }); err == nil {
+		release()
+		t.Fatal("backend reserved another generation")
+	}
+	if checked {
+		t.Fatal("replacement crossed reservation custody check")
+	}
+	if err := os.Remove(b.ownerPath()); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := restarted.PriorOwnership(ctx); err == nil {
+		t.Fatal("lost retained custody became a fresh admission")
+	}
+	// Restore this scratch claim to exercise explicit successful release.
+	if err := os.WriteFile(b.ownerPath(), before, 0600); err != nil {
+		t.Fatal(err)
+	}
+	if err := b.ReleaseOwnership(ctx); err != nil {
+		t.Fatal(err)
+	}
+	if err := b.Claim(ctx); err != nil {
+		t.Fatal(err)
+	}
+	if b.owner().CustodyID == first.CustodyID {
+		t.Fatal("a later claim reused an earlier execution generation")
+	}
+}
+
+func TestWorkerLegacyOwnerRemainsLegacyDuringReconciliation(t *testing.T) {
+	s, policy, _ := transitionFixture(t, t.TempDir())
+	b := &hostWorker{s: s, p: policy}
+	legacy := b.owner()
+	raw := mustWorkerJSON(legacy)
+	if legacy.Schema != "zeo.worker-admission-owner/v1" || legacy.CustodyID != "" || bytes.Contains(raw, []byte("custody_id")) {
+		t.Fatal("legacy representation changed")
+	}
+	if err := os.WriteFile(b.ownerPath(), raw, 0600); err != nil {
+		t.Fatal(err)
+	}
+	if owned, err := b.PriorOwnership(context.Background()); err != nil || !owned || b.owner() != legacy {
+		t.Fatal("legacy reconciliation refused", err)
+	}
+	if err := b.Claim(context.Background()); err == nil {
+		t.Fatal("legacy claim upgraded without a new admission")
+	}
+	if after, err := os.ReadFile(b.ownerPath()); err != nil || !bytes.Equal(raw, after) {
+		t.Fatal("legacy observation changed owner", err)
+	}
+}
diff --git a/internal/localci/worker_owner_ambiguity_test.go b/internal/localci/worker_owner_ambiguity_test.go
new file mode 100644
index 0000000..b0825b2
--- /dev/null
+++ b/internal/localci/worker_owner_ambiguity_test.go
@@ -0,0 +1,48 @@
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
+func TestWorkerOwnerAmbiguityCannotReserveReleaseOrAuthorizeTransition(t *testing.T) {
+	for _, suffix := range []string{`,"root":"/foreign"`, `,"ROOT":"/foreign"`, `,"unexpected":true`} {
+		s, policy, _ := transitionFixture(t, t.TempDir())
+		b := &hostWorker{s: s, p: policy}
+		owner := b.owner()
+		canonical := mustWorkerJSON(owner)
+		// Put a conflicting root FIRST so permissive last-key-wins decoding
+		// would otherwise recover the expected owner and falsely authorize it.
+		raw := []byte("{" + strings.TrimPrefix(suffix, ",") + "," + string(canonical[1:]))
+		if err := os.WriteFile(b.ownerPath(), raw, 0600); err != nil {
+			t.Fatal(err)
+		}
+		if prior, err := b.PriorOwnership(context.Background()); !prior || err == nil {
+			t.Fatal("ambiguous owner treated as certain", prior, err)
+		}
+		if certain, err := b.OwnershipCertain(context.Background()); err != nil || certain {
+			t.Fatal("ambiguous owner authorized transition", certain, err)
+		}
+		if transitionAlreadySwapped(b.ownerPath(), s.Root, policy) {
+			t.Fatal("ambiguous owner reconciled profile swap")
+		}
+		checkedStorage := false
+		if release, err := reserveExternalStorageChecked(&policy.Storage, &owner, func() error { checkedStorage = true; return nil }); err == nil {
+			release()
+			t.Fatal("ambiguous owner acquired capacity")
+		}
+		if checkedStorage {
+			t.Fatal("ambiguous custody crossed storage validation boundary")
+		}
+		if err := b.ReleaseOwnership(context.Background()); err == nil {
+			t.Fatal("ambiguous owner released")
+		}
+		retained, err := os.ReadFile(b.ownerPath())
+		if err != nil || !bytes.Equal(retained, raw) {
+			t.Fatal("ambiguous owner was repaired or removed", err)
+		}
+	}
+}
diff --git a/internal/localci/worker_scheduling_hold.go b/internal/localci/worker_scheduling_hold.go
new file mode 100644
index 0000000..e8fec51
--- /dev/null
+++ b/internal/localci/worker_scheduling_hold.go
@@ -0,0 +1,167 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"fmt"
+	"net/http"
+	"os"
+	"path/filepath"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+type workerProviderHTTPError struct{ status int }
+
+func (e *workerProviderHTTPError) Error() string {
+	return fmt.Sprintf("ci.worker_provider_http_%d", e.status)
+}
+
+type workerPauseIntent struct {
+	Schema      string      `json:"schema"`
+	Owner       workerOwner `json:"owner"`
+	AgentID     int64       `json:"agent_id"`
+	ProviderURL string      `json:"provider_url"`
+	RequestedAt time.Time   `json:"requested_at"`
+}
+
+type WorkerSchedulingHold struct {
+	State     string `json:"state"`
+	CustodyID string `json:"custody_id"`
+}
+
+var errWorkerPauseUnknown = errors.New("ci.worker_pause_spent_or_unknown")
+var errWorkerPauseRetry = errors.New("ci.worker_pause_requires_explicit_retry")
+
+// HoldScheduling is a one-way hold for an already owned v2 custody generation.
+// It never enables scheduling, stops a service/transport, or releases ownership.
+// The caller must retain the host reservation throughout. Repeated calls only
+// observe: an unknown PATCH cannot obtain a new identity or another mutation.
+// Serve does not yet use this primitive; supervisor lifetime remains separate.
+func (b *hostWorker) HoldScheduling(ctx context.Context) (WorkerSchedulingHold, error) {
+	b.schedulingMu.Lock()
+	defer b.schedulingMu.Unlock()
+	out := WorkerSchedulingHold{State: "HELD_UNKNOWN"}
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return out, err
+	}
+	owner := b.owner()
+	if owner.Schema != "zeo.worker-admission-owner/v2" || !owner.matchesPolicy(b.s.Root, Digest(b.p)) || b.p.AgentID < 1 || b.p.URL == "" {
+		return out, errors.New("ci.worker_pause_generation_required")
+	}
+	out.CustodyID = owner.CustodyID
+	if b.schedulingAuthHeld {
+		out.State = "HELD"
+		return out, errWorkerPauseRetry
+	}
+	if seatprofile.ValidatePrivateDirectory(b.s.Root) != nil {
+		return out, errors.New("ci.worker_pause_storage_unsafe")
+	}
+	dir := b.s.dir("worker-custody", owner.CustodyID)
+	for _, path := range []string{b.s.Root, b.s.dir(), b.s.dir("worker-custody"), dir} {
+		if err := os.MkdirAll(path, 0700); err != nil || seatprofile.ValidatePrivateDirectory(path) != nil {
+			return out, errors.New("ci.worker_pause_storage_unsafe")
+		}
+	}
+	intentPath, holdPath := filepath.Join(dir, "pause-intent.json"), filepath.Join(dir, "pause-auth-held.json")
+	if _, err := os.Lstat(holdPath); err == nil {
+		b.schedulingAuthHeld = true
+		out.State = "HELD"
+		return out, errWorkerPauseRetry
+	} else if !errors.Is(err, os.ErrNotExist) {
+		return out, err
+	}
+	intent := workerPauseIntent{Schema: "zeo.worker-pause-intent/v1", Owner: owner, AgentID: b.p.AgentID, ProviderURL: b.p.URL}
+	prior := false
+	if _, err := os.Lstat(intentPath); err == nil {
+		prior = true
+		var retained workerPauseIntent
+		if readAuthority(intentPath, &retained) != nil || retained.Schema != intent.Schema || retained.Owner != owner || retained.AgentID != intent.AgentID || retained.ProviderURL != intent.ProviderURL || retained.RequestedAt.IsZero() {
+			return out, errors.New("ci.worker_pause_identity_conflict")
+		}
+		intent = retained
+	} else if !errors.Is(err, os.ErrNotExist) {
+		return out, err
+	} else {
+		intent.RequestedAt = time.Now().UTC()
+		if err := writeBlob(intentPath, mustWorkerJSON(intent)); err != nil {
+			return out, err
+		}
+	}
+	// Persist directory entries above the generation directory too, before
+	// any provider call. Existing intents are never removed on failure.
+	for _, path := range []string{dir, b.s.dir("worker-custody"), b.s.dir(), b.s.Root} {
+		f, err := os.Open(path)
+		if err != nil {
+			return out, err
+		}
+		err = f.Sync()
+		closeErr := f.Close()
+		if err != nil || closeErr != nil {
+			return out, errors.New("ci.worker_pause_sync_failed")
+		}
+	}
+	var retained workerPauseIntent
+	if readAuthority(intentPath, &retained) != nil || Digest(retained) != Digest(intent) {
+		return out, errors.New("ci.worker_pause_readback_invalid")
+	}
+	fail := func(err error) (WorkerSchedulingHold, error) {
+		var status *workerProviderHTTPError
+		if errors.As(err, &status) && (status.status == http.StatusUnauthorized || status.status == http.StatusForbidden) {
+			b.schedulingAuthHeld = true
+			out.State = "HELD"
+			if err := writeBlob(holdPath, mustWorkerJSON(map[string]string{"intent_digest": Digest(intent), "reason": status.Error()})); err != nil {
+				return out, err
+			}
+			return out, errWorkerPauseRetry
+		}
+		return out, errWorkerPauseUnknown
+	}
+	readPaused := func() (bool, error) {
+		var agent struct {
+			ID     int64 `json:"id"`
+			Paused *bool `json:"no_schedule"`
+		}
+		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &agent); err != nil {
+			return false, err
+		}
+		if agent.ID != b.p.AgentID || agent.Paused == nil {
+			return false, errors.New("ci.worker_pause_readback_invalid")
+		}
+		return *agent.Paused, nil
+	}
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return out, err
+	}
+	paused, err := readPaused()
+	if err != nil {
+		return fail(err)
+	}
+	if !paused {
+		if prior {
+			return out, errWorkerPauseUnknown
+		}
+		if err := b.requireDrainCustody(ctx); err != nil {
+			return out, err
+		}
+		if err := b.api(ctx, http.MethodPatch, fmt.Sprintf("/api/agents/%d", b.p.AgentID), map[string]bool{"no_schedule": true}, nil); err != nil {
+			return fail(err)
+		}
+		paused, err = readPaused()
+		if err != nil {
+			return fail(err)
+		}
+		if !paused {
+			return out, errWorkerPauseUnknown
+		}
+	}
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return out, err
+	}
+	if err := writeBlob(filepath.Join(dir, "pause-observed.json"), mustWorkerJSON(map[string]string{"intent_digest": Digest(intent), "state": "PAUSED"})); err != nil {
+		return out, err
+	}
+	out.State = "PAUSED"
+	return out, nil
+}
diff --git a/internal/localci/worker_scheduling_hold_test.go b/internal/localci/worker_scheduling_hold_test.go
new file mode 100644
index 0000000..5af3105
--- /dev/null
+++ b/internal/localci/worker_scheduling_hold_test.go
@@ -0,0 +1,304 @@
+package localci
+
+import (
+	"bytes"
+	"context"
+	"encoding/json"
+	"errors"
+	"net/http"
+	"net/http/httptest"
+	"os"
+	"path/filepath"
+	"sync"
+	"testing"
+	"time"
+)
+
+func TestWorkerSchedulingHoldRefusesBeforeProviderAccess(t *testing.T) {
+	for _, mode := range []string{"legacy", "unreserved", "cancelled", "missing-owner", "partial-intent", "changed-agent", "changed-provider", "changed-generation", "unsafe-directory", "symlink-intent", "auth-marker"} {
+		t.Run(mode, func(t *testing.T) {
+			s, policy, _ := transitionFixture(t, t.TempDir())
+			server := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+				t.Error("refused hold reached provider", r.Method)
+				w.WriteHeader(http.StatusInternalServerError)
+			}))
+			defer server.Close()
+			policy.URL = server.URL
+			b := &hostWorker{s: s, p: policy, client: server.Client(), token: "fixture"}
+			release, err := b.reserve(func() error { return nil })
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer func() {
+				if release != nil {
+					release()
+				}
+			}()
+			ctx, cancel := context.WithCancel(context.Background())
+			defer cancel()
+			if mode == "legacy" {
+				if err := os.WriteFile(b.ownerPath(), mustWorkerJSON(b.owner()), 0600); err != nil {
+					t.Fatal(err)
+				}
+			} else if err := b.Claim(ctx); err != nil {
+				t.Fatal(err)
+			}
+			ownerBytes, err := os.ReadFile(b.ownerPath())
+			if err != nil {
+				t.Fatal(err)
+			}
+			dir := s.dir("worker-custody", b.owner().CustodyID)
+			if err := os.MkdirAll(dir, 0700); err != nil {
+				t.Fatal(err)
+			}
+			intentPath := filepath.Join(dir, "pause-intent.json")
+			var retained []byte
+			switch mode {
+			case "unreserved":
+				release()
+				release = nil
+			case "cancelled":
+				cancel()
+			case "missing-owner":
+				err = os.Remove(b.ownerPath())
+			case "partial-intent":
+				retained = []byte(`{"schema":`)
+			case "changed-agent", "changed-provider", "changed-generation":
+				intent := workerPauseIntent{Schema: "zeo.worker-pause-intent/v1", Owner: b.owner(), AgentID: policy.AgentID, ProviderURL: policy.URL, RequestedAt: time.Now().UTC()}
+				switch mode {
+				case "changed-agent":
+					intent.AgentID++
+				case "changed-provider":
+					intent.ProviderURL += "/different"
+				case "changed-generation":
+					intent.Owner.CustodyID = "different"
+				}
+				retained = mustWorkerJSON(intent)
+			case "unsafe-directory":
+				err = os.Chmod(dir, 0755)
+			case "symlink-intent":
+				err = os.Symlink(b.ownerPath(), intentPath)
+			case "auth-marker":
+				// Even a partial hold marker must suppress credential retries.
+				err = os.WriteFile(filepath.Join(dir, "pause-auth-held.json"), []byte("{"), 0600)
+			}
+			if err != nil {
+				t.Fatal(err)
+			}
+			if retained != nil {
+				if err := os.WriteFile(intentPath, retained, 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			for attempt := 0; attempt < 2; attempt++ {
+				out, err := b.HoldScheduling(ctx)
+				if err == nil || out.State == "PAUSED" {
+					t.Fatal("unsafe hold accepted", out, err)
+				}
+				if mode == "auth-marker" && (!errors.Is(err, errWorkerPauseRetry) || out.State != "HELD") {
+					t.Fatal("partial auth hold was not retained", out, err)
+				}
+			}
+			if retained != nil {
+				if after, err := os.ReadFile(intentPath); err != nil || !bytes.Equal(after, retained) {
+					t.Fatal("refusal replaced retained intent", err)
+				}
+			}
+			if mode == "missing-owner" {
+				if _, err := os.Lstat(b.ownerPath()); !errors.Is(err, os.ErrNotExist) {
+					t.Fatal("hold recreated lost custody", err)
+				}
+			} else if after, err := os.ReadFile(b.ownerPath()); err != nil || !bytes.Equal(after, ownerBytes) {
+				t.Fatal("refusal changed custody", err)
+			}
+		})
+	}
+}
+
+func TestWorkerSchedulingHoldNeverReplaysMutationAfterRestart(t *testing.T) {
+	for _, mode := range []string{"success", "already-paused", "lost-patch-reply", "rejected-patch", "auth-read", "scope-patch"} {
+		t.Run(mode, func(t *testing.T) {
+			s, policy, _ := transitionFixture(t, t.TempDir())
+			var mu sync.Mutex
+			paused := mode == "already-paused"
+			gets, patches := 0, 0
+			var intentPath string
+			server := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+				mu.Lock()
+				defer mu.Unlock()
+				if _, err := os.Stat(intentPath); err != nil {
+					t.Error("provider reached before durable intent", err)
+				}
+				if r.URL.Path != "/api/agents/1" {
+					t.Error("hold changed agent identity")
+				}
+				if r.Method == http.MethodPatch {
+					patches++
+					var body map[string]bool
+					if json.NewDecoder(r.Body).Decode(&body) != nil || len(body) != 1 || !body["no_schedule"] {
+						t.Error("hold attempted something other than pause")
+					}
+					if mode == "scope-patch" {
+						w.WriteHeader(http.StatusForbidden)
+						return
+					}
+					if mode == "rejected-patch" {
+						w.WriteHeader(http.StatusServiceUnavailable)
+						return
+					}
+					paused = true
+					if mode == "lost-patch-reply" {
+						conn, _, err := w.(http.Hijacker).Hijack()
+						if err != nil {
+							t.Error(err)
+							return
+						}
+						_ = conn.Close()
+						return
+					}
+				} else if r.Method == http.MethodGet {
+					gets++
+					if mode == "auth-read" {
+						w.WriteHeader(http.StatusUnauthorized)
+						return
+					}
+				} else {
+					t.Error("unexpected provider method", r.Method)
+				}
+				_ = json.NewEncoder(w).Encode(map[string]any{"id": 1, "no_schedule": paused})
+			}))
+			defer server.Close()
+			policy.URL = server.URL
+			b := &hostWorker{s: s, p: policy, client: server.Client(), token: "fixture"}
+			release, err := b.reserve(func() error { return nil })
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer func() {
+				if release != nil {
+					release()
+				}
+			}()
+			if err := b.Claim(context.Background()); err != nil {
+				t.Fatal(err)
+			}
+			owner := b.owner()
+			intentPath = s.dir("worker-custody", owner.CustodyID, "pause-intent.json")
+			first, err := b.HoldScheduling(context.Background())
+			if mode == "success" || mode == "already-paused" {
+				if err != nil || first.State != "PAUSED" {
+					t.Fatal(first, err)
+				}
+			} else if mode == "auth-read" || mode == "scope-patch" {
+				if !errors.Is(err, errWorkerPauseRetry) {
+					t.Fatal("authorization refusal not held", err)
+				}
+			} else if !errors.Is(err, errWorkerPauseUnknown) {
+				t.Fatal("unknown mutation not retained", err)
+			}
+			mu.Lock()
+			priorGets, priorPatches := gets, patches
+			mu.Unlock()
+			// Recreate the backend while retaining the exact durable owner. The
+			// fixture hands off the real reservation; no new claim is created.
+			release()
+			release = nil
+			b = &hostWorker{s: s, p: policy, client: server.Client(), token: "fixture"}
+			if owned, err := b.PriorOwnership(context.Background()); err != nil || !owned || b.owner() != owner {
+				t.Fatal("lost custody after restart", err)
+			}
+			release, err = b.reserve(func() error { return nil })
+			if err != nil {
+				t.Fatal(err)
+			}
+			second, err := b.HoldScheduling(context.Background())
+			switch mode {
+			case "auth-read", "scope-patch":
+				if !errors.Is(err, errWorkerPauseRetry) || second.State != "HELD" {
+					t.Fatal(second, err)
+				}
+			case "rejected-patch":
+				if !errors.Is(err, errWorkerPauseUnknown) {
+					t.Fatal("unpaused unknown mutation retried", err)
+				}
+			default:
+				if err != nil || second.State != "PAUSED" {
+					t.Fatal("readback failed to reconcile pause", second, err)
+				}
+			}
+			mu.Lock()
+			if patches != priorPatches || ((mode == "auth-read" || mode == "scope-patch") && gets != priorGets) {
+				t.Error("restart retried mutation or polled refused credentials", gets, patches)
+			}
+			mu.Unlock()
+			if ownerOf(t, b.ownerPath()) != owner {
+				t.Fatal("hold changed owner")
+			}
+			if _, err := os.Stat(filepath.Join(filepath.Dir(intentPath), "pause-intent.json")); err != nil {
+				t.Fatal(err)
+			}
+		})
+	}
+}
+
+func TestWorkerSchedulingHoldRetainsAuthFailureWhenStorageFails(t *testing.T) {
+	for _, status := range []int{http.StatusUnauthorized, http.StatusForbidden} {
+		t.Run(http.StatusText(status), func(t *testing.T) {
+			s, policy, _ := transitionFixture(t, t.TempDir())
+			var dir string
+			var mu sync.Mutex
+			calls := 0
+			server := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+				mu.Lock()
+				calls++
+				mu.Unlock()
+				// The intent is already retained. Make only the scratch marker
+				// directory unsafe before returning the authorization refusal.
+				if err := os.Chmod(dir, 0755); err != nil {
+					t.Error(err)
+				}
+				w.WriteHeader(status)
+			}))
+			defer server.Close()
+			policy.URL = server.URL
+			b := &hostWorker{s: s, p: policy, client: server.Client(), token: "fixture"}
+			release, err := b.reserve(func() error { return nil })
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer release()
+			if err := b.Claim(context.Background()); err != nil {
+				t.Fatal(err)
+			}
+			owner := b.owner()
+			dir = s.dir("worker-custody", owner.CustodyID)
+			out, err := b.HoldScheduling(context.Background())
+			if err == nil || errors.Is(err, errWorkerPauseRetry) || out.State != "HELD" {
+				t.Fatal("marker storage failure not surfaced", out, err)
+			}
+			if _, err := os.Lstat(filepath.Join(dir, "pause-auth-held.json")); !errors.Is(err, os.ErrNotExist) {
+				t.Fatal("fixture did not prevent marker persistence", err)
+			}
+			// Repairing storage is not permission to retry refused credentials.
+			if err := os.Chmod(dir, 0700); err != nil {
+				t.Fatal(err)
+			}
+			out, err = b.HoldScheduling(context.Background())
+			if !errors.Is(err, errWorkerPauseRetry) || out.State != "HELD" {
+				t.Fatal("auth refusal was forgotten after storage repair", out, err)
+			}
+			mu.Lock()
+			if calls != 1 {
+				t.Error("refused credentials retried", calls)
+			}
+			mu.Unlock()
+			if ownerOf(t, b.ownerPath()) != owner {
+				t.Fatal("auth failure changed custody")
+			}
+			var intent workerPauseIntent
+			if readAuthority(filepath.Join(dir, "pause-intent.json"), &intent) != nil || intent.Owner != owner {
+				t.Fatal("auth failure lost pause intent")
+			}
+		})
+	}
+}
diff --git a/internal/localci/worker_transition_host.go b/internal/localci/worker_transition_host.go
index 5378d02..05ffe62 100644
--- a/internal/localci/worker_transition_host.go
+++ b/internal/localci/worker_transition_host.go
@@ -52,12 +52,12 @@ func replaceOwnerBlob(path string, b []byte) error {
 // OwnershipCertain reports whether the durable owner record is EXACTLY this
 // worker's own claim. An unreadable or mismatching record is UNCERTAIN or
 // FOREIGN — never an error to be retried into, and never touched.
-func (b *hostWorker) OwnershipCertain(context.Context) (bool, error) {
-	var old workerOwner
-	if err := read(b.ownerPath(), &old); err != nil {
+func (b *hostWorker) OwnershipCertain(ctx context.Context) (bool, error) {
+	owned, err := b.PriorOwnership(ctx)
+	if err != nil {
 		return false, nil
 	}
-	return old == b.owner(), nil
+	return owned, nil
 }
 
 // TransitionPreflight proves the installed guest inputs before any fence. A
@@ -103,7 +103,8 @@ func (b *hostWorker) ReplaceProfile(ctx context.Context) error {
 		return errors.New("ci.worker_transition_unbounded")
 	}
 	certain, err := b.OwnershipCertain(ctx)
-	incoming := workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(n)}
+	incoming := b.owner()
+	incoming.PolicyDigest = Digest(n)
 	if err != nil || !certain {
 		return errors.New("ci.worker_foreign_ownership")
 	}
@@ -117,7 +118,7 @@ func (b *hostWorker) ReplaceProfile(ctx context.Context) error {
 	}
 	raw := mustWorkerJSON(incoming)
 	var current workerOwner
-	if err := read(b.ownerPath(), &current); err != nil {
+	if err := readAuthority(b.ownerPath(), &current); err != nil {
 		return errors.New("ci.worker_owner_unreadable")
 	}
 	if current != b.owner() && current != incoming {
@@ -138,6 +139,9 @@ func (b *hostWorker) ReplaceProfile(ctx context.Context) error {
 	// From here the incoming policy IS the profile: the exact incoming
 	// revalidation (Check) that Transition runs next grades v(N+1).
 	b.p = n
+	b.mu.Lock()
+	b.knownOwner = &incoming
+	b.mu.Unlock()
 	return nil
 }
 
@@ -147,7 +151,7 @@ func (b *hostWorker) ReplaceProfile(ctx context.Context) error {
 // continue UNDER the incoming policy rather than refuse it as foreign.
 func transitionAlreadySwapped(ownerPath, root string, next WorkerPolicy) bool {
 	var old workerOwner
-	return read(ownerPath, &old) == nil && old == workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: root, PolicyDigest: Digest(next)}
+	return readAuthority(ownerPath, &old) == nil && old.matchesPolicy(root, Digest(next))
 }
 
 // TransitionWorker replaces worker plan `id` with already-installed plan
diff --git a/internal/localci/worker_transition_host_test.go b/internal/localci/worker_transition_host_test.go
index ae6a2cb..6096347 100644
--- a/internal/localci/worker_transition_host_test.go
+++ b/internal/localci/worker_transition_host_test.go
@@ -68,13 +68,14 @@ func TestHostReplaceProfileSwapsOwnerAtomically(t *testing.T) {
 	if err := b.Claim(context.Background()); err != nil {
 		t.Fatal(err)
 	}
+	custody := b.owner().CustodyID
 	if certain, err := b.OwnershipCertain(context.Background()); err != nil || !certain {
 		t.Fatalf("own claim not certain: %v %v", certain, err)
 	}
 	if err := b.ReplaceProfile(context.Background()); err != nil {
 		t.Fatalf("replace failed: %v", err)
 	}
-	if got := ownerOf(t, b.ownerPath()); got.PolicyDigest != Digest(next) {
+	if got := ownerOf(t, b.ownerPath()); got.PolicyDigest != Digest(next) || got.CustodyID != custody || custody == "" {
 		t.Fatalf("owner digest %s, want incoming", got.PolicyDigest)
 	}
 	var installed WorkerPolicy
```
