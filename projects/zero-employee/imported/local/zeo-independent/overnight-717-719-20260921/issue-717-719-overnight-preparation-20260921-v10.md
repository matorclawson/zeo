# Issues 717 and 719 — overnight preparation checkpoint 10

Status: PREPARED / UNQUALIFIED. No completion, activation or SHIPPED claim.
Repository: rodriveracom/zero-employee
Local branch: codex/ci-review-reliability-20260921 (not pushed)
Source head: ae10befc191eb26210bbcca534e0221dcf5dc127
Exact patch baseline: 8251771601cb04bdb5ad42e281eb336820c1f3a6 (checkpoint 9)

719: read-only review delivery inspection and Architect facts distinguish
RECORDED, PENDING and HELD. Inspection cannot enter the writer or confer retry,
approval or publication authority. Fixed reason codes omit arbitrary errors;
foreign organizations are excluded, missing endpoint generations become evidence
gaps and projection is bounded. Expected and retained destination IDs differ.

717: startup now checks ownership before reservation and again under reservation
before destructive fencing. Existing/foreign/unreadable custody cannot justify
stopping a venue. Provider scheduling readback requires explicit no_schedule;
missing/null fields cannot confirm unpause. Provider projections allow extra
fields but reject duplicate aliases, malformed UTF-8, trailing JSON and excess
nesting, including ignored fields. Installed policy decoding remains closed.

A separate ObserveDrained primitive requires exact held custody, reads provider
pause, inventories every admitted repository plus containers, then rechecks pause
and custody without stopping service/transport or releasing ownership. It is NOT
connected to Serve. C1 remains incomplete: normal shutdown/observation failure
still enters destructive cleanup. Durable pause intent, unknown-response/auth
holds, independent transport custody and supervised drain remain required.

Validation: gofmt/whitespace/static commit checks only. Compilation, behavioral,
race/process/crash and real workflow/model qualification remain UNRUN. Fixtures
use synthetic provider/SSH/process/pipe boundaries and do not prove real workflow
survival. No new binary/profile/venue installed, model invocation, live admission,
source push, activation or deployment. Latest full issue readback contained no
new elder ruling; named venue delegation remains required under ruling 5754861521.

Both prior ed1e4b96 request and 82517716 draft are obsolete for this exact head.
Remaining scope includes C1, act9, current-head PR132 App attestation, reserved
operational acts, publication bridge, full resource/usage accounting and the
complete accepted 717/719 orchestration/work-ledger program. This packet does not
narrow completion to the prepared changes.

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

## Exact source patch since checkpoint 9

```diff
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index b0cc7d4..08d42aa 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -966,3 +966,69 @@ unexecuted seeded-postselection fixture, not full worker/model qualification.
 Detailed per-delivery hold projection and the GitHub bridge remain outstanding.
 Only gofmt/whitespace checks were performed. These source changes are unqualified,
 unpushed and unactivated; older staging-refusal notes describe earlier checkpoints.
+
+## Read-only review delivery visibility
+
+InspectReviewDelivery now projects RECORDED for exact retained informational
+findings, PENDING for a missing destination with currently readable source authority,
+and HELD with fixed reason classes when evidence or authority is unavailable.
+PENDING does not authorize a future write. Inspection cannot enter the journal
+writer; it creates no status ledger or retry permission and includes no arbitrary
+error text. Actual delivery still reacquires and revalidates its authority locks.
+
+Architect now includes up to 256 scoped REVIEW_DELIVERY facts from this projection.
+Foreign organizations are excluded; unavailable endpoint generations and overflow
+produce evidence gaps instead of misattribution. Expected destination IDs are
+labeled separately from retained work records. These facts represent organization
+journal delivery, never GitHub publication, approval or model success.
+
+Expanded prepared fixtures check pending inspection creates no findings, repeated
+coordinator delivery projects RECORDED, and revoked/missing destination projects
+HELD without rewriting evidence. Tests remain unexecuted. Only formatting and
+whitespace/static checks passed; no source execution, activation or deployment.
+
+## Worker startup custody prerequisite (#717 C1)
+
+Serve now checks prior ownership before reservation and rechecks absence after
+acquiring the reservation, before any destructive Fence call. Existing, foreign
+or unreadable claims refuse startup without fencing or releasing that claim.
+Reservation failure also cannot fence the venue. A claim appearing during the
+reservation wait leaves custody intact and records BLOCKED after unlocking.
+
+Prepared sequencing fixtures cover the changed normal order, persisted prior
+claim refusal, ownership appearing during reservation, second-read failure and
+reservation failure with no live effect. These are source/probe fixtures, not
+real-process contention qualification, and remain unexecuted. Static formatting
+and whitespace checks passed; no live worker or owner was touched.
+
+C1 remains incomplete: periodic observation failure and normal shutdown still
+enter destructive cleanup. This prerequisite does not implement durable custody,
+provider pause reconciliation, active-work drain, HELD_UNKNOWN or HELD_IDLE.
+
+Provider pause/unpause readback now requires an explicit no_schedule boolean.
+Previously a response with the correct agent ID but an omitted/null no_schedule
+field decoded as false and could falsely confirm enablement. Matching false/true
+values remain accepted; absent, null, wrong-type, wrong-agent and mismatched values
+refuse confirmation. Prepared HTTP fixtures require exactly one PATCH and one GET
+per invocation, with no mutation retry on invalid readback. They have not run.
+This does not implement durable mutation intent, lost-response reconciliation or
+authentication holds across invocations; those C1 custody requirements remain open.
+
+Worker provider projections now reject ambiguous JSON before typed decoding,
+including duplicate/case-fold alias fields, invalid UTF-8, trailing values and
+excessive nesting in ignored provider fields. DecodeProjection permits ordinary
+extra provider fields and object/list responses; installed authority Decode
+continues requiring a closed-schema object. This covers scheduling readback,
+registration metadata and repository/pipeline observations made through the worker
+API reader. It does not change the provider's scheduling policy or retry behavior.
+Prepared decoder and HTTP readback fixtures remain unexecuted. Static formatting
+and whitespace checks passed; C1 custody/pause reconciliation is still incomplete.
+
+C1 now has a prepared read-only ObserveDrained primitive, separate from destructive
+Fence and stopped-service Quiescent. It requires reservation/exact owner, brackets
+full admitted-repository plus guest-container inventory with pause observations,
+and rechecks custody. It neither stops service/transport nor releases ownership.
+Existing Quiescent shares the extracted provider inventory logic. Serve is not yet
+connected: durable pause reconciliation and an independent custody lifetime remain
+prerequisites. Prepared fake-SSH/provider/pipe cases include active work, pause loss,
+foreign custody and unchanged live service/transport/claim; all remain unexecuted.
diff --git a/docs/worker-custody-recovery-717.md b/docs/worker-custody-recovery-717.md
index 7475937..93fc185 100644
--- a/docs/worker-custody-recovery-717.md
+++ b/docs/worker-custody-recovery-717.md
@@ -85,11 +85,12 @@ not manufacture a new claim after the old one has been removed.
    the existing stopped-service plus provider `Quiescent` checks. A requested
    hold retains ownership; explicit reconciliation may release it.
 
-The startup path also needs this distinction. Today it calls destructive Fence
-before examining a prior claim. Recovery must first identify certain self-owned
-custody under the host reservation lock. Foreign/unreadable ownership cannot
-justify stopping an arbitrary guest. A previous HELD_UNKNOWN state must resume
-observation of the same custody, never create a second executor.
+The prepared startup path now reads prior ownership before reservation, then
+rechecks absence under the reservation lock before destructive Fence. Existing,
+foreign or unreadable ownership refuses startup without fencing or releasing that
+claim. This change is unqualified. Recovery still needs to identify certain
+self-owned custody under the host reservation lock. A previous HELD_UNKNOWN state
+must resume observation of the same custody, never create a second executor.
 
 ## Required qualification cases
 
@@ -117,3 +118,19 @@ This needs a new qualified binary and a separately reviewed operational cutover.
 The active worker, controller and operator-owned files have not been changed by
 writing this design. F21 diagnostics and F22 scheduling settings are useful
 independent slices; neither is a substitute for custody-safe recovery.
+
+## Prepared drain observation primitive
+
+ObserveDrained now provides a separate read-only host boundary: require an owned
+reservation and exact durable claim, confirm provider pause, inspect all admitted
+repositories across interrupted transition sides, inspect running containers while
+leaving the service alive, then recheck pause and custody. Existing stopped-service
+Quiescent reuses the same provider inventory. Success is only a point-in-time
+observation and cannot release ownership or enable scheduling.
+
+Serve does not call ObserveDrained yet. Durable pause intent, custody lifetime
+separation, authentication holds and the supervised drain state machine are still
+required before replacing destructive shutdown. Prepared fake-provider/SSH and
+pipe fixtures check idle/active work, pause loss, missing reservation/foreign owner,
+retained service/transport/claim and no provider mutation. They have not run and
+do not prove real workflow survival or cross-process custody.
diff --git a/internal/authorityjson/decode.go b/internal/authorityjson/decode.go
index d89740b..5cbc334 100644
--- a/internal/authorityjson/decode.go
+++ b/internal/authorityjson/decode.go
@@ -35,8 +35,23 @@ func ReadFile(path string, target any) error {
 // source text in an error. Case-distinct map keys are deliberately refused in
 // authority documents too: review and execution must have one interpretation.
 func Decode(b []byte, target any) error {
+	return decode(b, target, false)
+}
+
+// DecodeProjection reads a bounded provider object or list while allowing fields
+// outside the caller's typed projection. Ambiguous keys, invalid UTF-8, trailing
+// values and excessive nesting remain refused, including in ignored fields.
+// It must not replace Decode for installed policy or other closed schemas.
+func DecodeProjection(b []byte, target any) error {
+	return decode(b, target, true)
+}
+
+func decode(b []byte, target any, projection bool) error {
 	trimmed := bytes.TrimSpace(b)
-	if len(b) > MaxBytes || len(trimmed) == 0 || trimmed[0] != '{' || !utf8.Valid(b) {
+	if len(b) > MaxBytes || len(trimmed) == 0 || !utf8.Valid(b) {
+		return ErrInvalid
+	}
+	if trimmed[0] != '{' && (!projection || trimmed[0] != '[') {
 		return ErrInvalid
 	}
 	scan := json.NewDecoder(bytes.NewReader(b))
@@ -48,7 +63,9 @@ func Decode(b []byte, target any) error {
 		return ErrInvalid
 	}
 	d := json.NewDecoder(bytes.NewReader(b))
-	d.DisallowUnknownFields()
+	if !projection {
+		d.DisallowUnknownFields()
+	}
 	if d.Decode(target) != nil {
 		return ErrInvalid
 	}
diff --git a/internal/authorityjson/decode_test.go b/internal/authorityjson/decode_test.go
index c7335fd..899bc15 100644
--- a/internal/authorityjson/decode_test.go
+++ b/internal/authorityjson/decode_test.go
@@ -42,3 +42,32 @@ func TestAuthorityDecoderAcceptsOneUnambiguousTypedObject(t *testing.T) {
 		t.Fatal("lost policy value")
 	}
 }
+
+func TestProviderProjectionAllowsExtraFieldsWithoutAmbiguity(t *testing.T) {
+	var object fixture
+	raw := []byte(`{"id":"agent","scope":"ci","extra":{"version":"1"}}`)
+	if err := DecodeProjection(raw, &object); err != nil || object.ID != "agent" {
+		t.Fatal("provider extra field refused", err)
+	}
+	if err := Decode(raw, &object); err != ErrInvalid {
+		t.Fatal("projection weakened installed policy decoder", err)
+	}
+	var list []fixture
+	if err := DecodeProjection([]byte(`[{"id":"one","extra":1},{"id":"two","extra":2}]`), &list); err != nil || len(list) != 2 || list[1].ID != "two" {
+		t.Fatal("provider list refused", err)
+	}
+	for _, raw := range []string{
+		`[{"id":"one","ID":"two"}]`,
+		`{"id":"one","extra":{"key":1,"key":2}}`,
+		`{"extra":{"scope":1,"ſcope":2}}`,
+		`[] {}`, `null`, `true`, `"text"`,
+		"{\"extra\":\"\xff\"}",
+		strings.Repeat(" ", MaxBytes) + `[]`,
+		strings.Repeat("[", 70) + `0` + strings.Repeat("]", 70),
+	} {
+		var out any
+		if err := DecodeProjection([]byte(raw), &out); err != ErrInvalid {
+			t.Fatal("ambiguous provider evidence accepted", err)
+		}
+	}
+}
diff --git a/internal/lifecycle/review_delivery.go b/internal/lifecycle/review_delivery.go
index 5d922ec..977a032 100644
--- a/internal/lifecycle/review_delivery.go
+++ b/internal/lifecycle/review_delivery.go
@@ -17,12 +17,46 @@ type ReviewDeliveryReadback struct {
 	ResultSHA256 string `json:"result_sha256"`
 	WorkRecordID string `json:"work_record_id"`
 	State        string `json:"state"`
+	Reason       string `json:"reason,omitempty"`
 }
 
 // DeliverReviewFindings consumes an already selected outbox, never generates
 // findings. It is a trusted runtime boundary, not an actor socket command.
 // The durable coordinator routes review outbox entries here, not to actor commands.
 func (s *Store) DeliverReviewFindings(jobID, principal string) (ReviewDeliveryReadback, error) {
+	return s.deliverReviewFindings(jobID, principal, false)
+}
+
+// InspectReviewDelivery is a trusted read-only projection. PENDING means no
+// retained destination was found, not that a future write is authorized.
+// HELD reports only fixed classes; underlying paths and error bodies stay private.
+func (s *Store) InspectReviewDelivery(jobID string) (ReviewDeliveryReadback, error) {
+	state, err := s.readEvidenceState()
+	if err != nil {
+		return ReviewDeliveryReadback{}, err
+	}
+	j, ok := state.Jobs[jobID]
+	if !ok || j.Capability != ReviewFindingsCapability || j.Ownership == nil || !validEvidenceDigest(j.ResultSHA256) {
+		return ReviewDeliveryReadback{}, ErrEvidenceAuthority
+	}
+	held := ReviewDeliveryReadback{JobID: jobID, ResultSHA256: j.ResultSHA256, State: "HELD", Reason: "lifecycle.review_delivery_unavailable"}
+	g, err := s.readEvidenceGrant(j.Ownership.GrantID)
+	if err == nil {
+		var readback ReviewDeliveryReadback
+		readback, err = s.deliverReviewFindings(jobID, g.WorkerID, true)
+		if err == nil {
+			return readback, nil
+		}
+	}
+	if errors.Is(err, ErrEvidenceAuthority) {
+		held.Reason = "lifecycle.review_delivery_authority_unavailable"
+	} else if errors.Is(err, ErrEvidenceInvalid) {
+		held.Reason = "lifecycle.review_delivery_evidence_invalid"
+	}
+	return held, nil
+}
+
+func (s *Store) deliverReviewFindings(jobID, principal string, inspectOnly bool) (ReviewDeliveryReadback, error) {
 	var zero ReviewDeliveryReadback
 	state, err := s.readEvidenceState()
 	if err != nil {
@@ -79,6 +113,13 @@ func (s *Store) DeliverReviewFindings(jobID, principal string) (ReviewDeliveryRe
 	} else if !errors.Is(err, os.ErrNotExist) {
 		return zero, ErrEvidenceInvalid
 	}
+	if inspectOnly {
+		if _, err := s.ReviewInput(j); err != nil {
+			return zero, ErrEvidenceAuthority
+		}
+		readback.State = "PENDING"
+		return readback, nil
+	}
 	endpoint, err := s.Endpoint(j.EndpointID)
 	if err != nil {
 		return zero, ErrEvidenceAuthority
diff --git a/internal/lifecycle/review_delivery_test.go b/internal/lifecycle/review_delivery_test.go
index 36e5d12..8f4551c 100644
--- a/internal/lifecycle/review_delivery_test.go
+++ b/internal/lifecycle/review_delivery_test.go
@@ -58,6 +58,12 @@ func TestReviewDeliveryReconcilesRecordedEvidenceButCannotWriteAfterRevocation(t
 	}
 	recordSum := sha256.Sum256(recordData)
 	recordID := "review-" + hex.EncodeToString(recordSum[:])
+	if status, err := s.InspectReviewDelivery(j.ID); err != nil || status.State != "PENDING" || status.WorkRecordID != recordID {
+		t.Fatal("missing destination not projected pending", status, err)
+	}
+	if _, err := journal.ReadReviewFindings(recordID); !os.IsNotExist(err) {
+		t.Fatal("read-only inspection wrote pending findings", err)
+	}
 	c := &Controller{Store: s}
 	for i := 0; i < 2; i++ {
 		if err := c.QueueEvidenceDeliveries(); err != nil {
@@ -69,6 +75,9 @@ func TestReviewDeliveryReconcilesRecordedEvidenceButCannotWriteAfterRevocation(t
 		if ids, err := s.CommandIDs(); err != nil || len(ids) != 0 {
 			t.Fatal("review delivery became an actor command", ids, err)
 		}
+		if status, err := s.InspectReviewDelivery(j.ID); err != nil || status.State != "RECORDED" || status.Reason != "" {
+			t.Fatal("retained destination not projected", status, err)
+		}
 	}
 	first, err := s.DeliverReviewFindings(j.ID, g.WorkerID)
 	if err != nil || first.State != "RECORDED" || first.ResultSHA256 != digest {
@@ -89,6 +98,9 @@ func TestReviewDeliveryReconcilesRecordedEvidenceButCannotWriteAfterRevocation(t
 	if err := os.Remove(path); err != nil {
 		t.Fatal(err)
 	}
+	if status, err := s.InspectReviewDelivery(j.ID); err != nil || status.State != "HELD" || status.Reason != "lifecycle.review_delivery_authority_unavailable" {
+		t.Fatal("revoked pending delivery not visibly held", status, err)
+	}
 	if err := c.QueueEvidenceDeliveries(); err != nil {
 		t.Fatal("unavailable review blocked coordinator", err)
 	}
diff --git a/internal/localci/worker_admission.go b/internal/localci/worker_admission.go
index 9ed3a1a..a06e68a 100644
--- a/internal/localci/worker_admission.go
+++ b/internal/localci/worker_admission.go
@@ -69,11 +69,8 @@ func (a WorkerAdmission) Serve(ctx context.Context) (result error) {
 		return errors.New("ci.worker_admission_options_invalid")
 	}
 	b := a.Backend
-	// This operation is deliberately first, even for an unreadable old claim.
-	if err := b.Fence(ctx); err != nil {
-		_ = a.record(ctx, "BLOCKED", err)
-		return err
-	}
+	// Existing or uncertain custody requires explicit reconciliation. Reading
+	// it must precede any destructive fence, including before a reservation wait.
 	prior, err := b.PriorOwnership(ctx)
 	if err != nil || prior {
 		if err == nil {
@@ -87,6 +84,22 @@ func (a WorkerAdmission) Serve(ctx context.Context) (result error) {
 		_ = a.record(ctx, "BLOCKED", err)
 		return err
 	}
+	// Ownership may have appeared while waiting for the reservation. No live
+	// effect or general cleanup is safe until this second read proves absence.
+	prior, err = b.PriorOwnership(ctx)
+	if err != nil || prior {
+		if err == nil {
+			err = errors.New("ci.worker_prior_execution_requires_reconciliation")
+		}
+		release()
+		_ = a.record(ctx, "BLOCKED", err)
+		return err
+	}
+	if err := b.Fence(ctx); err != nil {
+		release()
+		_ = a.record(ctx, "BLOCKED", err)
+		return err
+	}
 	claimed := false
 	var gate sync.Mutex
 	closed := false
diff --git a/internal/localci/worker_admission_host.go b/internal/localci/worker_admission_host.go
index 0aef9d0..c4aef2e 100644
--- a/internal/localci/worker_admission_host.go
+++ b/internal/localci/worker_admission_host.go
@@ -18,6 +18,7 @@ import (
 	"sync"
 	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
 )
 
@@ -313,7 +314,7 @@ func (b *hostWorker) api(ctx context.Context, method, path string, body any, tar
 		}
 		return errors.New("ci.worker_provider_response_invalid")
 	}
-	if target != nil && json.Unmarshal(raw, target) != nil {
+	if target != nil && authorityjson.DecodeProjection(raw, target) != nil {
 		return errors.New("ci.worker_provider_response_invalid")
 	}
 	return nil
@@ -326,12 +327,12 @@ func (b *hostWorker) pause(ctx context.Context, value bool) error {
 	}
 	var actual struct {
 		ID     int64 `json:"id"`
-		Paused bool  `json:"no_schedule"`
+		Paused *bool `json:"no_schedule"`
 	}
 	if err := b.api(ctx, http.MethodGet, path, nil, &actual); err != nil {
 		return err
 	}
-	if actual.ID != b.p.AgentID || actual.Paused != value {
+	if actual.ID != b.p.AgentID || actual.Paused == nil || *actual.Paused != value {
 		return errors.New("ci.worker_pause_not_converged")
 	}
 	return nil
@@ -907,6 +908,10 @@ func (b *hostWorker) Quiescent(ctx context.Context) error {
 	if out != "" {
 		return errors.New("ci.worker_guest_execution_unresolved")
 	}
+	return b.providerQuiescent(ctx)
+}
+
+func (b *hostWorker) providerQuiescent(ctx context.Context) error {
 	// Inventory covers EVERY admitted repository: quiescence of one member
 	// never proves quiescence of the set.
 	repositories := append([]WorkerRepository(nil), b.p.admittedRepositories()...)
diff --git a/internal/localci/worker_admission_host_test.go b/internal/localci/worker_admission_host_test.go
index 41d004d..0b6121d 100644
--- a/internal/localci/worker_admission_host_test.go
+++ b/internal/localci/worker_admission_host_test.go
@@ -7,6 +7,7 @@ import (
 	"net/http"
 	"net/http/httptest"
 	"strings"
+	"sync"
 	"testing"
 	"time"
 
@@ -41,6 +42,56 @@ func TestWorkerAuthenticationRequiresFreshPausedServerHeartbeat(t *testing.T) {
 	}
 }
 
+func TestWorkerPauseReadbackRequiresExplicitMatchingState(t *testing.T) {
+	for _, tc := range []struct {
+		name  string
+		body  string
+		pause bool
+		want  bool
+	}{
+		{"paused", `{"id":1,"no_schedule":true}`, true, true},
+		{"enabled", `{"id":1,"no_schedule":false,"name":"fixture"}`, false, true},
+		{"omitted-enabled", `{"id":1}`, false, false},
+		{"null-enabled", `{"id":1,"no_schedule":null}`, false, false},
+		{"omitted-paused", `{"id":1}`, true, false},
+		{"wrong-agent", `{"id":2,"no_schedule":false}`, false, false},
+		{"wrong-state", `{"id":1,"no_schedule":false}`, true, false},
+		{"wrong-type", `{"id":1,"no_schedule":"false"}`, false, false},
+		{"duplicate-state", `{"id":1,"no_schedule":true,"no_schedule":false}`, false, false},
+		{"duplicate-agent", `{"id":2,"id":1,"no_schedule":false}`, false, false},
+		{"aliased-state", `{"id":1,"no_schedule":true,"NO_SCHEDULE":false}`, false, false},
+		{"trailing-state", `{"id":1,"no_schedule":false}{}`, false, false},
+	} {
+		t.Run(tc.name, func(t *testing.T) {
+			var calls []string
+			var mu sync.Mutex
+			server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+				mu.Lock()
+				calls = append(calls, r.Method)
+				mu.Unlock()
+				if r.URL.Path != "/api/agents/1" {
+					t.Error("readback changed agent identity")
+				}
+				if r.Method == http.MethodPatch {
+					_, _ = w.Write([]byte(`{}`))
+					return
+				}
+				_, _ = w.Write([]byte(tc.body))
+			}))
+			defer server.Close()
+			b := &hostWorker{p: WorkerPolicy{URL: server.URL, AgentID: 1}, client: server.Client(), token: "fixture"}
+			if err := b.pause(context.Background(), tc.pause); (err == nil) != tc.want {
+				t.Fatal("readback accepted absent or mismatched scheduling state", err)
+			}
+			mu.Lock()
+			defer mu.Unlock()
+			if strings.Join(calls, ",") != "PATCH,GET" {
+				t.Fatal("readback failure repeated mutation", calls)
+			}
+		})
+	}
+}
+
 func TestWorkerPendingDoesNotHideAnAssignedExecution(t *testing.T) {
 	queued := func() ServerPipeline {
 		return ServerPipeline{Status: "pending", Workflows: []ServerWorkflow{{State: "pending"}}}
diff --git a/internal/localci/worker_admission_test.go b/internal/localci/worker_admission_test.go
index 2fb3bed..dd05599 100644
--- a/internal/localci/worker_admission_test.go
+++ b/internal/localci/worker_admission_test.go
@@ -86,7 +86,7 @@ func TestWorkerAdmissionEnableRequiresOrderedProof(t *testing.T) {
 	if e := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(ctx); e != nil {
 		t.Fatal(e)
 	}
-	want := []string{"fence", "prior", "reserve", "quiescent", "claim", "record", "prepare", "check", "transport", "check", "check", "enable", "record", "fence", "quiescent", "release-owner", "unlock", "record"}
+	want := []string{"prior", "reserve", "prior", "fence", "quiescent", "claim", "record", "prepare", "check", "transport", "check", "check", "enable", "record", "fence", "quiescent", "release-owner", "unlock", "record"}
 	if !reflect.DeepEqual(p.calls, want) {
 		t.Fatalf("ordering %v", p.calls)
 	}
@@ -115,11 +115,56 @@ func TestWorkerAdmissionCrashClaimPreventsAutomaticRetry(t *testing.T) {
 	if e := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(context.Background()); e == nil || !strings.Contains(e.Error(), "requires_reconciliation") {
 		t.Fatal(e)
 	}
-	if !reflect.DeepEqual(p.calls, []string{"fence", "prior", "record"}) || !p.claimed {
+	if !reflect.DeepEqual(p.calls, []string{"prior", "record"}) || !p.claimed {
 		t.Fatal(p.calls, p.claimed)
 	}
 }
 
+type admissionOwnershipRaceProbe struct {
+	*admissionProbe
+	foreign bool
+}
+
+func (p *admissionOwnershipRaceProbe) Reserve(ctx context.Context) (func(), error) {
+	release, err := p.admissionProbe.Reserve(ctx)
+	if err != nil {
+		return nil, err
+	}
+	// Another owner appeared during the reservation wait. This models the
+	// observation boundary; it does not claim real-process lock qualification.
+	p.prior, p.claimed = true, true
+	if p.foreign {
+		p.fail = "prior"
+	}
+	return release, nil
+}
+
+func TestWorkerStartupRechecksOwnershipBeforeAnyFence(t *testing.T) {
+	for _, foreign := range []bool{false, true} {
+		p := &admissionOwnershipRaceProbe{admissionProbe: &admissionProbe{}, foreign: foreign}
+		if err := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(context.Background()); err == nil {
+			t.Fatal("startup ignored ownership appearing during reservation")
+		}
+		if !reflect.DeepEqual(p.calls, []string{"prior", "reserve", "prior", "unlock", "record"}) || !p.claimed {
+			t.Fatal("startup fenced/released prior custody", p.calls, p.claimed)
+		}
+		if len(p.states) != 1 || p.states[0].State != "BLOCKED" {
+			t.Fatal("missing blocked observation", p.states)
+		}
+	}
+	for _, failure := range []string{"prior", "reserve"} {
+		p := &admissionProbe{fail: failure}
+		if err := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(context.Background()); err == nil {
+			t.Fatal("startup accepted unavailable ownership/reservation")
+		}
+		for _, call := range p.calls {
+			if call == "fence" || call == "claim" || call == "release-owner" {
+				t.Fatal("unproved custody caused live effect", failure, p.calls)
+			}
+		}
+	}
+}
+
 func TestWorkerAdmissionReconciliationRetainsUncertainOwnership(t *testing.T) {
 	p := &admissionProbe{prior: true, claimed: true, active: true}
 	a := WorkerAdmission{Backend: p, Interval: time.Second}
diff --git a/internal/localci/worker_drain_observation.go b/internal/localci/worker_drain_observation.go
new file mode 100644
index 0000000..02a97a2
--- /dev/null
+++ b/internal/localci/worker_drain_observation.go
@@ -0,0 +1,56 @@
+package localci
+
+import (
+	"context"
+	"errors"
+)
+
+// ObserveDrained observes an already paused worker without closing transport or
+// stopping its service. The custody owner must retain its reservation for the
+// entire call. Success is a point-in-time observation, never authority to release
+// ownership or restart scheduling. Serve does not yet use this primitive: durable
+// custody and pause-intent reconciliation must precede the drain transition.
+func (b *hostWorker) ObserveDrained(ctx context.Context) error {
+	if err := b.requireDrainCustody(ctx); err != nil {
+		return err
+	}
+	if err := b.requirePausedForReconciliation(ctx); err != nil {
+		return err
+	}
+	// Include assigned pending workflows which have not created a container.
+	// The repository set includes both sides of an interrupted transition.
+	if err := b.providerQuiescent(ctx); err != nil {
+		return err
+	}
+	out, err := b.ssh(ctx, "docker ps -q")
+	if err != nil {
+		return err
+	}
+	if out != "" {
+		return errors.New("ci.worker_guest_execution_unresolved")
+	}
+	if err := b.requirePausedForReconciliation(ctx); err != nil {
+		return err
+	}
+	return b.requireDrainCustody(ctx)
+}
+
+func (b *hostWorker) requireDrainCustody(ctx context.Context) error {
+	if err := ctx.Err(); err != nil {
+		return err
+	}
+	b.mu.Lock()
+	reserved := b.reserved
+	b.mu.Unlock()
+	if !reserved {
+		return errors.New("ci.worker_drain_reservation_required")
+	}
+	owned, err := b.PriorOwnership(ctx)
+	if err != nil {
+		return err
+	}
+	if !owned {
+		return errors.New("ci.worker_no_prior_ownership")
+	}
+	return nil
+}
diff --git a/internal/localci/worker_drain_observation_test.go b/internal/localci/worker_drain_observation_test.go
new file mode 100644
index 0000000..ab3dd27
--- /dev/null
+++ b/internal/localci/worker_drain_observation_test.go
@@ -0,0 +1,107 @@
+package localci
+
+import (
+	"bytes"
+	"context"
+	"net"
+	"net/http"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+	"time"
+)
+
+type drainReadOnlyTransport struct {
+	t              *testing.T
+	base           http.RoundTripper
+	afterAgentRead func()
+}
+
+func (d drainReadOnlyTransport) RoundTrip(r *http.Request) (*http.Response, error) {
+	if r.Method != http.MethodGet {
+		d.t.Errorf("drain observation attempted provider mutation: %s", r.Method)
+	}
+	response, err := d.base.RoundTrip(r)
+	if err == nil && r.URL.Path == "/api/agents/1" && d.afterAgentRead != nil {
+		d.afterAgentRead()
+	}
+	return response, err
+}
+
+func TestWorkerDrainObservationPreservesServiceTransportAndClaim(t *testing.T) {
+	for _, mode := range []string{"idle", "provider-active", "guest-active", "unpaused", "pause-lost", "unreserved", "foreign-owner"} {
+		t.Run(mode, func(t *testing.T) {
+			b := newMigrationHostFixture(t)
+			b.client.Transport = drainReadOnlyTransport{t: t, base: b.client.Transport, afterAgentRead: func() {
+				if mode == "pause-lost" {
+					b.mu.Lock()
+					b.paused = false
+					b.mu.Unlock()
+				}
+			}}
+			b.mu.Lock()
+			b.paused = mode != "unpaused"
+			b.activePipeline = mode == "provider-active"
+			b.mu.Unlock()
+			b.hostWorker.mu.Lock()
+			b.reserved = mode != "unreserved"
+			b.hostWorker.mu.Unlock()
+			active := filepath.Join(b.guest, "active")
+			if err := os.WriteFile(active, []byte("running-service"), 0600); err != nil {
+				t.Fatal(err)
+			}
+			if mode == "guest-active" {
+				if err := os.WriteFile(filepath.Join(b.guest, "drain-container"), []byte("active"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if mode == "foreign-owner" {
+				if err := os.WriteFile(b.ownerPath(), []byte(`{"schema":"foreign"}`), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			owner, err := os.ReadFile(b.ownerPath())
+			if err != nil {
+				t.Fatal(err)
+			}
+			local, peer := net.Pipe()
+			defer local.Close()
+			defer peer.Close()
+			b.connections = map[net.Conn]bool{local: true}
+			err = b.ObserveDrained(context.Background())
+			if (err == nil) != (mode == "idle") {
+				t.Fatal("incorrect drain observation", mode, err)
+			}
+			retained, err := os.ReadFile(b.ownerPath())
+			if err != nil || !bytes.Equal(owner, retained) {
+				t.Fatal("drain changed durable custody", err)
+			}
+			if data, err := os.ReadFile(active); err != nil || string(data) != "running-service" {
+				t.Fatal("drain stopped service", err)
+			}
+			if calls, err := os.ReadFile(filepath.Join(b.guest, "calls")); err == nil && (strings.Contains(string(calls), "systemctl") || strings.Contains(string(calls), " -O exit")) {
+				t.Fatal("drain used destructive guest control", string(calls))
+			}
+			_ = local.SetDeadline(time.Now().Add(time.Second))
+			_ = peer.SetDeadline(time.Now().Add(time.Second))
+			written := make(chan error, 1)
+			go func() { _, err := peer.Write([]byte{1}); written <- err }()
+			var one [1]byte
+			if _, err := local.Read(one[:]); err != nil || one[0] != 1 {
+				t.Fatal("drain closed existing transport", err)
+			}
+			if err := <-written; err != nil {
+				t.Fatal(err)
+			}
+			if mode == "idle" {
+				b.mu.Lock()
+				all := b.reposSeen[1] && b.reposSeen[2]
+				b.mu.Unlock()
+				if !all {
+					t.Fatal("drain omitted a transition repository")
+				}
+			}
+		})
+	}
+}
diff --git a/internal/localci/worker_migration_host_test.go b/internal/localci/worker_migration_host_test.go
index b7906ba..0b2ae6d 100644
--- a/internal/localci/worker_migration_host_test.go
+++ b/internal/localci/worker_migration_host_test.go
@@ -263,6 +263,10 @@ func TestWorkerMigrationSSHHelper(t *testing.T) {
 			os.Exit(9)
 		}
 		fmt.Println(agent + "  process")
+	case script == "docker ps -q":
+		if exists(filepath.Join(guest, "drain-container")) {
+			fmt.Println("fixture-container")
+		}
 	case strings.Contains(script, "docker ps -q"):
 		if exists(active) {
 			os.Exit(10)
diff --git a/internal/service/architect_visibility.go b/internal/service/architect_visibility.go
index 635b507..2e8aa60 100644
--- a/internal/service/architect_visibility.go
+++ b/internal/service/architect_visibility.go
@@ -21,6 +21,7 @@ func (c *Coordinator) architectFacts(r *lifecycle.OperatorObservation) {
 		r.EvidenceGaps = append(r.EvidenceGaps, "work ownership unavailable")
 		return
 	}
+	c.reviewDeliveryFacts(r, endpoints)
 	// An on-disk execution journal is evidence, never reconstructed signal
 	// authority. Legacy provider tools have no entries and remain unknown.
 	toolRoot := filepath.Join(c.RuntimeRoot, "lifecycle", "tool-executions")
@@ -176,3 +177,58 @@ func reviewDispositionFact(project string, retained organization.RetainedReviewD
 		Evidence:     []string{"claimed_fixed=" + strconv.Itoa(counts["fixed"]), "accepted=" + strconv.Itoa(counts["accepted"]), "not_applicable=" + strconv.Itoa(counts["not_applicable"]), "deferred=" + strconv.Itoa(counts["deferred"])},
 	}
 }
+
+func (c *Coordinator) reviewDeliveryFacts(r *lifecycle.OperatorObservation, endpoints []lifecycle.ActorEndpoint) {
+	jobs, err := c.lifecycle.Store.EvidenceJobs()
+	if err != nil {
+		r.EvidenceGaps = append(r.EvidenceGaps, "review delivery journal unavailable")
+		return
+	}
+	byEndpoint := map[string]lifecycle.ActorEndpoint{}
+	for _, endpoint := range endpoints {
+		if endpoint.OrganizationID == r.Organization {
+			byEndpoint[endpoint.EndpointID] = endpoint
+		}
+	}
+	var ids []string
+	missingEndpoint := false
+	for id, job := range jobs {
+		if job.Capability != lifecycle.ReviewFindingsCapability || job.OrganizationID != r.Organization || job.ResultSHA256 == "" {
+			continue
+		}
+		endpoint, present := byEndpoint[job.EndpointID]
+		if !present || endpoint.Generation != job.Generation {
+			missingEndpoint = true
+			continue
+		}
+		ids = append(ids, id)
+	}
+	if missingEndpoint {
+		r.EvidenceGaps = append(r.EvidenceGaps, "review delivery endpoint generation unavailable")
+	}
+	if len(ids) > 256 {
+		r.EvidenceGaps = append(r.EvidenceGaps, "review delivery projection limit exceeded")
+		return
+	}
+	sort.Strings(ids)
+	for _, id := range ids {
+		job := jobs[id]
+		status, err := c.lifecycle.Store.InspectReviewDelivery(id)
+		if err != nil {
+			r.EvidenceGaps = append(r.EvidenceGaps, "review delivery evidence unavailable")
+			continue
+		}
+		evidence := []string{"result_sha256=" + status.ResultSHA256}
+		if status.WorkRecordID != "" {
+			label := "expected_work_record="
+			if status.State == "RECORDED" {
+				label = "work_record="
+			}
+			evidence = append(evidence, label+status.WorkRecordID)
+		}
+		if status.Reason != "" {
+			evidence = append(evidence, status.Reason)
+		}
+		r.Facts = append(r.Facts, lifecycle.OperatorFact{Kind: "REVIEW_DELIVERY", Source: "runtime-review-outbox-readback", Project: byEndpoint[job.EndpointID].ProjectID, Reference: id, Owner: job.EndpointID, State: status.State, Evidence: evidence})
+	}
+}
```
