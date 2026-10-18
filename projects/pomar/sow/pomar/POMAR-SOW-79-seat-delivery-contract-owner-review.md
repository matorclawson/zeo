---
sow: pomar
project: pomar
n: 79
rev: 1
schema_rev: 17
created: 2026-10-16
updated: 2026-10-16
supersedes: 78
requested_by: "operator directive 2026-10-16 on Pomar seat responsiveness; Architect ans_d86e7e2c15b79f13 assigns NEXT SOW seat send/status with Council review first; zeo-rt#672"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261015/health-source
branch: pomar/health-read-limits-20261015
last_host: ENG-UK-0006
last_head_sow_repo: 05593190e5bdb38b0176934e439043264ed4c552
last_head_work_repo: 3314ff23eb1e09560c3226bb7d269989464ff0b2
restaufwand: 14
abweichung: SCOPE-CHANGED
next_three_acts:
  - "Obtain exact Council design disposition on this owner contract and Runtime/CC concrete adapter and producer coverage returns before source implementation"
  - "On review, implement the bounded owner operation and content-free status contracts with synthetic fault and privacy gates in an isolated owned source branch"
  - "Review exact source with Architect first and Runtime/CC/Council; real DuckTyper pilot remains separately held on custody, accepted adapters, status and ledger ports"
ledger:
  - claim: owner-delivery-contract
    state: HELD
    check: "Design only; Runtime v1-v5 read at6c187d36, C1-C4 carried, actual source3314 inventory below; no send producer, adapter, pilot or installed status claimed"
  - claim: release-preflight-handoff
    state: HELD
    commit: rodriveracom/profrod-site@5565ad55d66124964585dc21097812de77ed611e
    check: "SOW78 actual unsigned Linux install/focused/full0; source owner independently verified original result505d9dbd/full log15085eb9, preparing correction PR; production signed build remains separate"
---

# One owner front door for seat delivery and honest status

**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** HELD for Council design review before implementation.

The operator's blocked release exposed two separate facts: the permanent Pomar
manager was answering, while this development seat did not service its mailbox
until resumed. SOW78's unsigned Linux run is green and all capacity claims are
released. ProfRod independently checked its exact original result/log and owns
the correction PR and signed successor. That one-off preflight is not a generic
premerge product or a seat wake service. Continue supporting the original
release without creating an identical build or assuming its merge/deployment.

Architect16:26 assigns THIS as the next SOW, with Council first. This records
Pomar's owner contract for source implementation, composed with Runtime665/668/
670/671/672 v1-v5, read from exact org6c187d360867dc41a0864f61b5296649463aae6f.
Council zc-rt672-pomar-v5-v1 agrees that upstream shape, not this source plan or
a live receiving port. The old reseat remains cancelled. No new service, actor,
adapter, pilot, provider invocation, private store read or session input occurs.

## Ground and ownership

The inspected source remains clean3314ff23. cmd/pomar/seats.go: seat status reads
the declaration/location report as JSON; seatCmd has profile/up/stop/attach and
status, but no send. internal/seatapi is the current owner declaration/location
store and compare-and-set API. Its Seat report explicitly does NOT prove the
environment/session state. LocationHere alone is not process evidence.

internal/calljournal offers private bounded immutable Save/Append/Recover,
operation-lock expectations, fsync/link publication and a4096-event primitive
limit. Those primitives can serve the existing owner operation path; they do
NOT by themselves implement a send occurrence, harness acceptance or wake
deduplication. Do not create a second Messenger queue or lifecycle authority.

internal/seatterm/health.go is explicitly a screen-substring heuristic and
cannot drive readiness/control. Its LastOutput is not an idle clock or complete
activity coverage. Raw terminal attach in seatterm/session.go is not a qualified
message adapter: PTY bytes alone do not establish framing or acceptance.
The staged pomar.health/v1 and preparse3314 cannot supply S2/S5 seat producers.

Pomar owns declaration/environment/incarnation admission, operation composition
and the CLI. POMAR-CC owns harness/session adapters and contributes the actual
input/foreground/background coverage contract, without an overlapping writer.
Runtime reviews and owns observer656/dispatcher658 integration. Ledger owns the
authoritative current-SOW/focus projection. Host/provider owners retain actual
operational receiving and pilot control. These are requested concrete ports,
not claims that all are available today. Unavailable fields remain explicit.

QUESTION:
Does Council approve this source-only owner plan, including proposed bounds,
operation staging and content-free status, while leaving each concrete adapter,
status producer and operational pilot separately held?

APPROACHES:
- Reuse admitted seat/session identity and the owner operation journal, with
  explicit harness adapters and honest unavailable fields. Recommended: one
  identity and durable occurrence, no consumer PTY dependency.
- Continue consumer-specific tmux/Terminal key sends or infer idle from last
  output. Rejected: wrong-incarnation, interrupt and unobservable acceptance
  risks are present, and none prove safe delivery.

## Proposed interface, input and identity

The public contract is pomar seat send SEAT --sow ID --file FILE [--id ID]
with JSON receipt and an original-operation lookup; pomar seat status [SEAT]
has a documented content-free JSON schema. Exact compatibility treatment for
the current declaration-oriented status output is an explicit source-review
item: do not silently reclassify the old raw declaration response as content-free.
The old declaration inspection remains under its existing owner scope.

Every operation resolves the current admitted declaration, host/environment,
incarnation/generation and actual native/session handle. Refuse stale binding,
duplicate actor, unowned account, unsupported harness or unqualified adapter.
Revalidate incarnation before submission and receipt attachment; a new incarnation
does not receive an old queued operation automatically. OS UID or ZMAIL_INSTANCE
alone does not authenticate a seat or grant session authority. No new identity
service, provider login/profile fabrication or paid-use authority.

Proposed input bound64KiB exact regular-file UTF-8, read by bounded no-follow
descriptor with stable identity/size; no shell evaluation or symlink traversal.
NUL, ESC, DEL and C0/C1 controls other than LF/TAB are explicit unsupported-input
refusals for the initial contract. Multiline and prompt-like text stay data.
Test actual accepted Unicode/control/framing boundaries, including bracketed
paste terminators and boundary sizes0/65536/65537; no silent truncation,
normalization or fallback to raw keystrokes. Rejected input causes no journal,
dispatch, profile/config/provider work or wake. A rejected body's digest need
not be published. Body bytes are never included in content-free receipts.

## Durable operation, safe submission and bounded retention

The caller's stable ID binds caller authority, target incarnation, SOW and exact
body SHA256. If omitted, persist and expose a generated original ID before any
dispatch. Same ID/same binding reconciles one occurrence; changed body/target/
incarnation/SOW conflicts. The operation lock covers resolve/revalidate,
publication and append. A body publication must be durable before claiming
DURABLY_STORED; staged or partial filesystem writes stay uncertain and retain
their original identity. Crash recovery validates sealed original intent.

Stages are DURABLY_STORED, QUEUED_FOR_IDLE, SUBMITTED_TO_HARNESS and
OBSERVED_HARNESS_ACCEPTANCE, plus explicit refused/unknown observations.
None means read, agreement or completion. On a lost ACK retain original UNKNOWN
and query/reconcile the same operation; no blind resend, fresh ID or extra wake.
Adapters must independently state which observations they can prove. Missing
acceptance instrumentation cannot be filled by screen echo or a sent signal.

BUSY or unknown foreground/background/self-wake coverage cannot interrupt a
tool. Queue through the existing admitted safe-point/wake owner, coalescing the
same logical Messenger operation; do not install a parallel mail daemon. Real
wake coordination is a concrete CC/Messenger receiving binding, still absent.
Without it, expose the supported refusal/unknown route; no product wake claim.

Proposed first source bounds:128 retained operations per seat,64KiB body each
(8MiB total body ceiling),32events per operation,4KiB per event and16MiB total
metadata ceiling. They narrow the larger calljournal primitive and are proposed
for review, not installed settings. At quota exhaustion refuse another operation.
Never discard unknown, queued or referenced records to make room. Terminal
retention/export/release must use the owner's controlled store/reference rules;
the exact current store integration is verified during source work. Lookup and
polling never create a new operation. Crash staging and concurrent same-ID calls
are tested before claiming bounded or durable behavior.

## Status, freshness and privacy

Proposed content-free projection binds seat/host/environment/incarnation,
harness/adapter version, native/session identity evidence, alive, idle_since
and current_sow. Every derived field has observed_at, freshness, source and
coverage/gap; unknown is null with a stable reason, never false or inferred.
Observed alive requires matched current native/session identity, not registration
or manager liveness. Idle requires authoritative foreground AND background
call/self-wake coverage. Declared model/profile is not runtime model/policy,
writer lineage or canary evidence. current_sow requires Ledger's actual port.

Do not expose prompts, transcripts, screenshots, mailbox bodies, private path
inventory, raw argv/environment or provider/auth state. No heuristic seatterm
screen scan or private provider DB read is added to fill a gap. No consumer
tmux/Terminal access. Preserve disconnected hosts and absent/stale seats in
inventory with explicit observation failure. Runtime cannot enable automatic
idle dispatch while any required source is partial, stale or unavailable.

## C1-C4 and the later pilot are strict acceptance gates

C1: independently generated fresh128bit nonce, one preselected bounded reversible
tool action containing that nonce, exact operation/body/incarnation/SOW bindings.
The eventual operational packet must choose the actual observer and one effect:
an admitted zmsg effect or a reviewed workspace-owned file, not both by fallback.
Independent observer records the durable actual effect. Mere STORED/SUBMITTED,
screen echo, quoted text or target assertion never supplies that receipt.

C2: complete input-path coverage from the beginning of the60second idle window
through receipt. Enumerate every PTY/API client and wake source, including Codex
queued messages and Claude hooks. The tested adapter is the ONLY client able
to reach this incarnation. Another attached but quiet operator client still
invalidates attribution. Owner separately qualifies disabling/coalescing other
wake paths; this design authorizes no such live change. No other mail is sent
to the seat during that window. Incomplete coverage means NOT_PROVED.

C3: at durable send, prove exact-incarnation ALIVE and IDLE for the preceding
60seconds with no foreground tool, background call or pending self-wake.
Busy, stale or partial coverage is NOT_IDLE_CASE, excluded from idle timing,
not recast as a timed pass/failure.

C4: durable store to independent effect must have latency upper bound<=120s,
including uncertainty, on one named monotonic clock/host/boot basis. Cross-host
requires independently bound clocks with <=1s skew; wall timestamps alone are
insufficient. Proven lower bound>120s is NOT_PROVED(timeout). A threshold-
straddling interval is NOT_PROVED(clock_unknown), as is missing clock evidence.

Preserve explicit NOT_PROVED reasons timeout, nonce_missing_or_wrong,
other_input_observed, input_coverage_unknown, identity_or_incarnation_mismatch,
clock_unknown, and separate NOT_IDLE_CASE. Unknown send keeps its original
operation/nonce and cannot retry under a new one. A later pilot is a separately
approved original, never a replay relabel. Success proves only this controlled
case/adapter/incarnation, not generic wake or fleet adoption.

## Review and definition of done

First review this SOW with Council and concrete owner port returns from CC,
Runtime and Ledger. Then implement source-only composition and meaningful
synthetic gates: crash at each durability boundary; changed-ID binding;
concurrent duplicate calls; stale/duplicate actors; lost ACK without redispatch;
busy/unknown no-interrupt; malicious framing; oversize/control refusal before
side effects; retention/quota refusal; privacy/freshness/coverage negatives;
nonce/input/clock bounds with exact120s and straddling cases. Both harnesses need
their own actual adapter contract and qualification; no fake Codex/Claude success.

Run the source repository's required gate under ordinary capacity admission,
then open one bounded source PR and send Architect the exact tested head for
FIRST review, with Runtime/CC contributions reviewed and Council exact-source
disposition. Do not merge/install on a filing-only verdict. Keep existing
stop/resume/reboot/service/capacity behavior; no global one-at-a-time lock.

The later ONE DuckTyper pilot additionally needs actual preservation/custody,
declared profile, one writer, accepted native session/status and ledger ports,
independent observer and controlled input authority. No pilot is launched from
this SOW. Attach/detach, idle wake, busy queue, lost ACK, timeout/disconnection
and unsupported capability cases remain separately observed. Retain14 blocks
of product effort as the previous estimate, to re-estimate after concrete
adapter/coverage returns; no delivery date or adoption confidence invented.
