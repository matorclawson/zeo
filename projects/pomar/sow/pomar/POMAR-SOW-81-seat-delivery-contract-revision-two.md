---
sow: pomar
project: pomar
n: 81
rev: 2
schema_rev: 17
created: 2026-10-16
updated: 2026-10-16
supersedes: 80
requested_by: "operator directive 2026-10-16 on seat responsiveness; Council zc-pomar79-403b-design-v1 and Runtime674 require owner design revision before implementation"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261015/health-source
branch: pomar/health-read-limits-20261015
last_host: ENG-UK-0006
last_head_sow_repo: b9bba3c53d491e24f50f691afca3902f22099e35
last_head_work_repo: 3314ff23eb1e09560c3226bb7d269989464ff0b2
restaufwand: 14
abweichung: REWORK
next_three_acts:
  - "Receive exact Council design disposition on this revision and concrete CC native adapter/input/activity and Architect current-SOW port returns"
  - "After design acceptance implement source-only guarded composition with synthetic durability/privacy/fencing tests under ordinary capacity and Architect-first exact source review"
  - "Keep one real DuckTyper pilot separately held on actual custody, exclusive input, native observer/status/ledger and reviewed operational bindings"
ledger:
  - claim: revision-two-owner-delivery-plan
    state: HELD
    check: "Corrects actual3314 session send/paste/attach and guestterminal omission; fences managed incarnations, requires stable ID and qualified framing; Council design review pending, no implementation"
  - claim: linux-release-support
    state: HELD
    check: "SOW78 actual unsigned Linux pass independently accepted by ProfRod; PR309 actualreview/merge/freshsigned65020producer remain owner work, no unsigned artifact promotion"
---

# Revision two fences every existing input path before claiming one front door

**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** HELD for exact Council owner-design review.

This is the requested second DESIGN revision of SOW79, appended as fresh chain
number81 after the intervening80 retention record. Frozen79/80 remain unchanged.
Council zc-pomar79-403b-filing-v1 APPROVES filing only; zc-pomar79-403b-design-v1
HOLDS design on P1-D and P2-1 through P2-4. That distinction is accepted.
Runtime674's concrete receiving amendments are adopted below. No implementation,
session input, native producer/adaptor qualification, pilot or service change.

The earlier inventory was incomplete: saying there is no seat send failed to
account for existing session input. Read actual3314 cmd/pomar/session.go,
internal/sessiond/server.go and attach.go, seatterm/route.go and AgentState.
The expanded inventory hashes are evidence, not proof of installed coverage.
Physical responsiveness and health are still distinct; no autonomous wake
coverage is claimed by a design or mailbox acknowledgement.

QUESTION:
Does this revision close the missing-input-route P1-D and P2/P3 boundaries for
source-only implementation, with real adapters and receiving still unsupported
until their explicit independent qualification?

## Route decision and authority

Choose FENCE existing external input routes for a managed incarnation, composing
only guarded internal transport primitives. Do not call the general session
send HTTP API as a wrapper and inherit its bypass flags. No second mail/body
queue, actor ledger, observer DB or wake daemon is introduced.

At3314 session send/paste share POST /v1/sessions/{name}/send. Raw bypasses
paste scanning/bracketing; AckUnknown proceeds around an acceptance_unknown
hold without resolving it. Ordinary send maxSendBytes64KiB is a LINE bound;
paste has a separate8MiB bound. awaitingReady uses adapter waiting-input, and
AgentState may report idle. These are not C3 activity/input coverage.
session attach, including -view, can later request/take control and type.
The guest POST /v1/terminal via host agent proxy is another incarnation-bound
raw attach path; host seat attach reaches it. Direct PTY/tmux/Terminal access,
Codex queued messages, Claude hooks and other wake services are also potential
inputs. C2 must enumerate actual capable clients, not merely this CLI.

A new admitted managed binding must fence send, paste, attach/view/control-take,
seat/guest terminal and every other reachable transport for THAT incarnation
at the authoritative owner boundary, including established connections, not
just hide CLI flags or gate one HTTP handler. The implementation must place
the check at the final input/control grant as well as route admission. Do not
disconnect a live foreign client to manufacture coverage. An existing capable
client makes activation NOT_PROVED until a separately authorized owner custody
transition resolves it. Unmanaged manual sessions retain their existing scope;
their routes are not globally removed or reinterpreted.

Only the admitted owner broker may dispatch a managed operation through an
exact-incarnation/session/generation-bound internal adapter port. Raw,
AckUnknown, take-control override and generic keystroke fallback are absent
from that typed contract and rejected if smuggled over its wire representation.
Legacy manual override cannot clear or bypass a managed UNKNOWN hold.
A caller-set flag, principal string, UID or ZMAIL_INSTANCE is not this grant.
Use the existing authenticated owner/capability receiver; if it cannot actually
distinguish the caller/native session or fence same-UID and out-of-band clients,
report input_not_adopted/input_coverage_unknown and do not activate it.
This is a required port, not a claim that3314 already supplies it. No account,
credential, profile or service installation is authorized here.

Pomar owns CLI/admission/journal composition; CC owns the actual harness/session
adapter contribution, including transport fencing and native acceptance/activity
coverage. Runtime owns656/658 consumer integration through existing pass/store.
The actual current-SOW/focus owner is Architect/dev-side zeoarchitect: Ledger's
ans_558a2ac3c0d1ffc4 explicitly supplies NO admitted projection. Until a genuine
incarnation/freshness-bound port is returned, current_sow=null/input_not_adopted.
No historical SOW path or declared focus substitutes. No overlapping writer.

## Explicit versioned surface and privacy

Propose pomar seat send --id OP --sow ID --file FILE SEAT, and read-only
pomar seat receipt --id OP SEAT. --id is REQUIRED for ALL callers, including
interactive users; no generated-ID-on-send mode that could mint an uncertain
retry. Same ID/binding returns the original occurrence. A new ID for an
unreconciled occurrence is forbidden. Scope binding includes authenticated
caller, exact incarnation, SOW and exact body bytes.

The NEW status projection is pomar.seat-delivery-status/v1 at authenticated
GET /v1/seats/{seat}/delivery-status and collection GET /v1/seats/delivery-status.
CLI pomar seat status --json [SEAT] selects ONLY that content-free projection.
For compatibility, the old no-flag single-seat declaration JSON and its route
remain explicitly legacy owner inspection; they are never fed to the new
collector/dispatcher as delivery status. Source help/docs/tests state this
difference and pin both schemas, rather than silently calling the old response
content-free. Runtime consumers use the versioned new projection only.

Both status and receipts require real authenticated owner/seat-reader scope,
checked by the receiver, not by CLI promises or UID alone. A reader sees only
its admitted seat set. Cross-seat denied reads do not reveal bodies or private
inventory. Send body SHA256 is PRIVATE to the authorized originating caller
and an explicitly admitted pilot observer; it is omitted from fleet/public
status and broadcast receipts because low-entropy bodies are guessable.
No new HMAC/signing key is invented. Public correlation uses opaque operation
identity, not an unkeyed body-confirmation oracle.

Status exposes opaque seat/host/environment/incarnation and adapter identifiers,
capabilities and content-free evidence references, observed fields and gaps.
No OS PID, socket path, root, Dir, raw argv/env, prompt, transcript/screen,
provider/auth data or mailbox body. Do NOT serialize SessionView/SessionInfo
or AgentState.Detail as this schema: today's SessionView includes private
Root/Host/User/Dir and nested native details. Dedicated allowlisted DTO only.

## Input, byte bounds and real framing

Read a stable regular no-follow file descriptor, before configuration/provider/
journal/dispatch work. Strictly validate ORIGINAL bytes as UTF-8: reject invalid,
overlong and surrogate encodings; no JSON replacement or normalization. On a
wire use bounded base64 original bytes and revalidate after strict decoding,
not encoding/json's lossy replacement of a string. Refuse unknown/duplicate/
trailing envelope fields. Preserve exact body hash/bytes.

Explicit boundaries:0bytes REFUSED(empty);1..65536bytes eligible if otherwise
valid and the specific adapter qualifies that size;65537bytes REFUSED(too_large)
before side effects.64KiB is a proposed conservative initial memory/quota cap,
aligned with the existing send line ceiling, NOT a measured native message
limit. Full-message/frame/acceptance qualification at exactly65536 is required
for each adapter; otherwise unsupported at that size, never chunk into prompts.
JSON/base64/framing overhead has a separate encoded reservation and cannot
evade the declared per-seat storage quotas.

Evaluate Unicode CODE POINTS, not raw continuation bytes. Refuse NUL/ESC/DEL,
C0 except LF/TAB, U+0080..U+009F, CR explicitly (CRLF files therefore fail),
U+2028/U+2029, U+202A..U+202E and U+2066..U+2069 bidi format controls,
U+061C/U+200E/U+200F marks, and U+FEFF BOM anywhere. Valid ordinary non-ASCII
UTF-8 remains accepted. No silent newline conversion or stripping. Tests pin
each boundary and representative non-ASCII continuation bytes.

LF/TAB and multiline text are accepted ONLY by an independently qualified native
message API or verified bracketed-paste adapter that frames the ENTIRE body and
performs exactly ONE submit after the frame. Never TYPE body LFs as Enter.
Initial supported body grammar conservatively refuses /, ! or # as the first
non-whitespace character of any line (including leading tabs/spaces); this also
rejects Markdown headings and slash paths at line start and must be documented
as unsupported input, not silently escaped. Expanded prefix support needs a
new reviewed adapter qualification proving inert handling, not a raw fallback.
Test leading prefixes, prompt-like text, LF, TAB, embedded framing terminators,
trailing newline, full-boundary Unicode, partial write and lost acceptance in
EACH real harness. Mere PTY write/echo is not qualified message acceptance.

## One durable occurrence, unknown and terminal states

Reuse owner journal primitives and the actual same-identity Messenger operation;
coalescing means WAKES ONLY. Distinct bodies/operation IDs are never merged,
deduplicated by text, dropped or concatenated to save a wake.

Seal caller/incarnation/SOW/body binding before DURABLY_STORED. Publish and
fsync a SUBMISSION_MAY_START fence BEFORE the first external effect. Lost ACK,
partial frame, crash after that fence, SUBMITTED_TO_HARNESS or unverified
native receipt becomes UNKNOWN; no resend or fresh ID, even after restart.
OBSERVED_HARNESS_ACCEPTANCE requires the actual adapter's input-ID receipt,
never a screen echo. None of the stages means read/agreed/completed.

A same-ID dispatch is permitted ONLY from a durably PROVEN pre-submission
state: fence never published, zero native write/submit, and adapter-proven
non-delivery. Do not replay a SUBMITTED operation on a late negative guess.
Anything that might have reached the harness stays UNKNOWN indefinitely unless
a trusted exact original receipt later resolves it without another send.
Read-only receipt lookup never dispatches or generates another operation.

Terminal results are OBSERVED_HARNESS_ACCEPTANCE, REFUSED_PROVEN_NOT_SUBMITTED
and UNKNOWN. On incarnation exit, a queued original becomes REFUSED only with
that pre-submission proof, otherwise UNKNOWN. Nothing queued is silently
retargeted to its successor. Busy/unknown foreground, background or self-wake
cannot interrupt a tool; wait only through admitted safe points with bounded
owner wake identity. No current native safe-point port is invented.

Proposed independent maxima remain128retained operations,8MiB body storage,
16MiB metadata and32events/operation, each encoded event<=4KiB INCLUDING its
envelope. Account encoded body/base64/headers, on-disk staging and crash remnants
before publication, reserving worst-case staging space within the same caps.
The128limit and byte quotas are independent: they do not promise128full-size
bodies plus double staging. Refuse before an allocation would exceed any cap.
No unbounded retry/poll event growth; unchanged observations do not append.
Reserve event32 and its encoded quota at operation creation for a final
REFUSED/UNKNOWN/accepted disposition. At event31 a still-unresolved operation
closes UNKNOWN without another dispatch; retain any ambiguous partial staging.

All-UNKNOWN quota exhaustion deliberately refuses more sends. Operator path:
read/export the exact originals and external evidence; reconcile a proven
outcome without dispatch; release only eligible terminal storage through
existing controlled reference/retention rules, keeping durable no-replay
identity. If no outcome can be proven, the owner must use a separately reviewed
preserve/quiesce/retire-incarnation transition and retain UNKNOWN/tombstone
bindings before a new journal/incarnation can be admitted. No AckUnknown,
force-reset, blind GC or invented live admin verb. Until that retirement/
retention port is actually adopted, report its concrete owner setup gap;
do not solve a full journal by weakening safety or replacing an active actor.

## Coherent source coverage and C1-C4

A status collection has one per-seat observation generation, expected incarnation,
host/boot/monotonic clock context and before/after identity/version checks.
Proposed collection deadline2seconds. Any changed incarnation/source generation/
clock context, partial collection or deadline yields UNKNOWN, not a mixed view.
Proposed per-field max-age: native identity/alive5seconds; foreground/background/
self-wake/input-client coverage1second; admitted focus30seconds. These are
reviewed limits to implement, not current measured producer capability.
Store individual observed_at, age, source and complete/partial/unsupported gap.
C3 additionally needs continuous60second history with no unobserved interval;
one fresh idle sample or AgentState idle/waiting-input is insufficient.
No collector/dispatcher activation on missing required coverage.

C1: fresh CRYPTOGRAPHICALLY generated128bit nonce, NEVER REUSED. Select one
bounded reversible tool action before the separately approved pilot, whose
observable EFFECT contains that nonce. Independent observer records actual
durable effect, operation/body hash, exact incarnation/SOW and nonce. Mere
STORED/SUBMITTED, quoted text, screen echo or actor assertion never qualifies.

C2: entire60second pre-window through the independent receipt; enumerate and
fence all capable clients/wakers above, including quiet attached operator
clients. The tested adapter is the only client ABLE to reach that incarnation.
Otherwise NOT_PROVED(input_coverage_unknown or other_input_observed). No mail
except the pilot message in that window. Live wake disable/coalescing and
client fencing need their own operational owner qualification; not this grant.

C3: prove exact-incarnation ALIVE and IDLE for the preceding60seconds, complete
foreground AND background AND self-wake coverage, none pending/open. Busy,
stale, partial or unknown is NOT_IDLE_CASE, excluded from idle timing.

C4: owner DURABLY_STORED to independent actual effect, on one named monotonic
host/boot clock; cross-host independently bound clocks skew<=1second. Record
BOTH endpoints, latency interval, clock evidence and all prior operation/body/
incarnation/SOW/nonce bindings. Upper bound including uncertainty<=120seconds
passes; proven lower>120 is NOT_PROVED(timeout); straddling or unknown is
NOT_PROVED(clock_unknown). Wall timestamps alone cannot establish elapsed time.

Retain all v5 reasons nonce_missing_or_wrong, other_input_observed,
input_coverage_unknown, identity_or_incarnation_mismatch, timeout,
clock_unknown, plus separate NOT_IDLE_CASE. Lost send keeps original nonce/
operation. A later run is separately approved, preserving the prior outcome.
Testable goal: an admitted idle DuckTyper acts on the message in a real
independently observed nonce-bearing tool effect within120seconds, with NO
keystroke or capable competing client from another seat. Success proves this
one controlled case only, not fleet wake, busy handling or read/completion.

## Gates, sequencing and limits of this revision

Meaningful source tests must cover direct legacy send/PasteRaw/AckUnknown/attach/
view-to-take/guestterminal bypass attempts against managed incarnations, connected
client transitions and the final guarded Input/Control boundary; manual
unmanaged scope still works. No flag-only fence counts. Add source-structural
import/call-site checks: delivery/status logic cannot import or call screen
Health/LastOutput or serialize SessionView. The dedicated adapter transport
boundary may use input primitives but cannot promote screen heuristics into
activity. These gates complement review; no complete information-flow proof
is claimed from a syntactic check.

Include originalID/lost-output/restart, every write-fence crash, concurrent
duplicates/changed binding, no resend after UNKNOWN, non-delivery proof,
quota+encoded staging/finalslot, malformed UTF-8/size/prefix/framing, private
reader rejection, coherent-generation/freshness and exact120s/straddle negatives.
Run required source gates under ordinary CPU/memory/disk admission and preserve
stop/resume/reboot/service/capacity behavior. Architect reviews FIRST exact
source PR; Runtime/CC and Council review their actual scopes afterward.
No generic premerge product is introduced: that design remains AFTER ProfRod
release. Product source is still3314clean, no implementation yet.

Council review of THIS revision is requested before any source implementation.
Actual CC native adapter/fencing/acceptance/coverage and Architect focus ports
are still missing until returned; pure composition/fault tests after design
acceptance do not qualify them. The one real DuckTyper pilot additionally
requires actual preservation, stop/resume custody, declared profile/one writer,
independent observer and all native receiving bindings; no pilot activation.

SOW78's backup is an independent COPY on the SAME HOST, not an independent
failure domain. Verified recoverability does not imply host-loss protection.
Filing approvals78/79 and actual Ledger tools do not approve source, install,
paid invocation, deployment or live coverage. Restaufwand14 remains provisional
until concrete adapter/coverage returns. All historical records and unknown
results stay unchanged; peer communication is zmsg only.

Additive filing precision: Council80 zc-pomar80-7ab8-v1 FILING APPROVES7ab88dc6
including28d42a2c, closing78P2 with owner-assertion labels; no design/source
approval. SOW80's permanent-PID-unchanged sentence is also OWNER_ASSERTED.
The old relative-root venue-query refusal explanation is OWNER_ASSERTED from
that tool observation, not an independently filed original stderr. The fresh
ps lstart is HOST-LOCAL time (UK timezone, BST on11Oct); its bracketing interval
is UTC. These are different clocks/representations, not a claimed UTC lstart.
Ledger79 actual D2/schema26PASS/corpus/brief/doctrinePASS and carry403b under
exact78/79 filing verdicts9de1108a are recorded; design79 is still HOLD.
Later80/labels tools D2PASS/schema27PASS/corpus/brief/doctrinePASS; its actual
carry remains pending a direct Ledger return at this observation.
