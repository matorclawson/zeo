---
sow: pomar
project: pomar
n: 62
rev: 1
schema_rev: 17
created: 2026-10-13
updated: 2026-10-13
supersedes: 61
requested_by: "operator directive 2026-10-13 through Architect msg-architect-20261013T124807Z-cd7b0a: ONE provider SOW for items1–6, order/dates/link today"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261013/provider-source
branch: records/continuation-runner-lifecycle-20261007
last_host: ENG-UK-0006
last_head_sow_repo: b2ef611345962471d5e7ddda2f60d7ac6753da64
last_head_work_repo: b7e596a76ec02c80125ae17d44308cef1a77433b
restaufwand: 6
abweichung: SCOPE-CHANGED
next_three_acts:
  - "Agree native-provider v1 fields/fences with Runtime and CC; send exact SOW/design for Council C1–C5 review today"
  - "Prepare source-only durable claim/start/abandon and capacity fixtures on a separate branch; one source PR only after the current queue and exact gate"
  - "After review, qualify isolated native runner/log/CPU and separately commission AX fixture custody; owner provisioning and actual host receiving proofs remain prerequisites"
done_when: "Exact committed make verify and native-provider acceptance receipts prove parallel resource claims, replay-safe start/abandon, isolated bounded execution, replayed logs, real CPU/wall/SOW/seat accounting and separately adopted AX runner; missing native or AX proof remains HELD"
ledger:
  - claim: six-provider-capabilities-plan
    state: HELD
    check: "Ordered source/receiving work below; actual installed implementation still lacks the new provider contract"
  - claim: native-runner-and-ax-adoption
    state: HELD
    check: "No adopted isolated native identity/sandbox or AX live runner; no account/permission/service change authorized by this source plan"
---

# Pomar provider slice 2: one plan for the six missing capabilities

2026-10-13. This is the operator-commissioned provider plan, separate from the
6e13 existing-service install in SOW61. Runtime owns placement and its built-in
job verb; Pomar supplies host runners and capacity; POMAR-CC owns sessions/CLI
and reviews our provider source; Council reviews the interface against C1–C5.
The explicit 12:48 message says Runtime slice1 effect-free gates over plain SSH
does not wait for this isolated slice2. Nothing in the earlier unsupported
isolated-provider readback withdraws that distinct slice1 scope. Runtime names
the actual slice1 interface and deployment status; a seat does not choose a host
or silently run on Mat itself.

## Current ground and exact inherited review

Runtime SOW396 at a5b669ef10db38e6a79a7f205aa2449e55dd7988 and design2 at
d3179f23a1a2d815b47d2cb5135245147feeb362 supply the protocol requirements.
Pomar's actual supported/missing matrix and proposed C1–C5 mapping are at
org-zeroemployeeorg@472b3ea796e83c8782353b8370b7140082852412,
projects/pomar/design/DRAFT-runtime-provider-interface-v1-20261013.md.
Installed Go2195/0d88 is not pending signed6e13/1bd1, and neither implements
the new general native runner. New current-fit source covers manager attempts
only, excludes retained/native claims and has no atomic external reservation API.
Code starts a helper before saving the attempt, so an absent record cannot
authorize replacement after ambiguous start. Old host-exclusive wrappers are
not the new provider. No unprivileged runner UID, sandbox or remote recipient
binding is invented from ordinary SSH or shared rodbot account access.

## Order, owners and dated deliveries

Dates are source/design targets conditional on ordinary review and source gate;
they are not forecasts of privileged host activation. Any prerequisite refusal
is reported with the named owner and next evidence instead of silently advancing.

| Step | Capability / delivery | Target UTC date | Owners and acceptance |
|---|---|---|---|
| A | Agree provider v1: authenticated identity, exact immutable request, generation/freshness and C1–C5; this SOW and exact draft to Council | October13, by16:00 | POMAR authors; Runtime agrees consumer contract; CC reviews; Council assesses corrections. Persist seat/SOW/job/attempt/source/argv/toolchain/envelope at intent. |
| B | Durable fenced claim/start/abandon plus authoritative per-host resource projection | October14 | POMAR Go source; CC independent review; Runtime planner/adapter tests. Fixtures prove competing claims, late starts, expiry, abandoned tombstones, restart and lost responses without double launch. |
| C | General native unprivileged runner with immutable source/tool snapshot and enforced effect-free sandbox; isolated ENG first, Mat identical contract plus protected policy | October15 source candidate; first receiving proof October16 if owner prerequisites ready | POMAR source; Architect coordinates administrator provisioning; Runtime binds principals/provider enrollment. Missing UID/sandbox/clock policy makes host ineligible. No fallback to rodbot/zeobuild or credentials. |
| D | Bounded sequenced log replay and terminal original signed results/artifacts | October16 | POMAR stream/result source; CC CLI/session consumer; Runtime job stream. Replay/truncation/digest/transport failures explicit; no interpretation of job output as commands. |
| E | Measured wall/user/system CPU across owned reaped descendants, seat/SOW provenance and once-per-attempt result settlement | October16–17 | POMAR measurement/result; Runtime attribution/projection; Ledger settlement consumer. Unknown/escaped CPU unavailable, never0. |
| F | Isolated AX live runner for rasa-bench with separately adopted fixture/app/session/screen/action permissions and resource claims | October17 design/fixture preparation; receiving target October18 only after AX owner prerequisites | POMAR runner custody; CC session protocol; Runtime principal/placement; Rasa owns benchmark oracle/fixture. Synthetic/offline proof is not AX-LIVE admission. |

B supplies the claim authority required by C–F; D/E can be prepared against B's
fixture contract while native receiving prerequisites are pending. F never gets
implicit UI/input authority from C's effect-free builds. It requires a separately
reviewed AX class and controlled test application/session; it cannot drive the
operator's studio or read another seat's screen. Independent site signers remain
their separate SOW61 proposal and do not delay the provider source-only protocol.

## Proposed provider v1 contract to agree before adapter effects

All operations are bound to authenticated caller/principal, one provider identity
and current incarnation. Runtime alone chooses host; the request contains a SOW,
seat provenance from the caller binding, stable job/attempt identity, immutable
repo/commit/tree/base, argv array, sanitized environment digest, toolchain/profile
pins, resource class/envelope and bounded output inventory. Do not expose a generic
root-command relay. Names below are proposed methods, not currently installed APIs.

- `capacity`: observed-at/valid-until/incarnation/policy-generation, configured
  limits, reserved/free CPU millicores/memory/scratch, enrolled claim coverage and
  typed per-class deficits. Current limits include all native, VM and retained
  workloads admitted to the provider, not only one manager's legacy table. Unknown
  external demand/pressure produces an incomplete projection/refusal. Admission
  rechecks actual headroom; advertised fit never grants a lease.
- `claim`: provider-issued opaque token, claim generation and finite provider-time
  expiry bound to the complete immutable request digest. Under a short state mutex,
  reserve resources atomically across all callers. Matching retry returns the
  original claim, mismatching payload refuses. This mutex does not serialize jobs.
- `start`: verify token/generation/expiry/current policy, atomically persist STARTING
  before launching and return the exact original attempt on matching replay.
  Durable intent and crash reconciliation close the current start-before-save gap.
  Resources remain occupied by started/ambiguous custody; lease expiry alone cannot
  free them. Preserve process identity and helper/runner handshake for unknown start.
- `abandon`: atomically acknowledged durable ABANDONED/NEVER-START fence invalidates
  an exact unstarted identity and token before resource reuse. NOT_FOUND is not
  that fence. A never-seen bound identity needs a tombstone racing first start under
  the same mutex; STARTING/RUNNING/UNKNOWN cannot be falsely labelled never-start.
  Lost abandonment response reconciles its original identity before replacement.
- `get/reconcile`: original job/attempt/request/host/incarnation; explicit unknown
  custody and terminal/never-start proof. Neither a timeout nor lost host grants
  automatic alternate-host replay. Termination/quiescence/reaping must be established
  before started capacity can be released.
- `follow`: bounded job-scoped sequence and byte-offset frames with a replay cursor,
  explicit retained-window/truncation and transport outcome. Terminal result binds
  final served log and named artifacts; receiver verifies ORIGINAL signed bytes
  against independent key/tool/source/identity pins, then artifact sizes/digests.
- `accounting`: monotonic wall duration and measured user/system process-tree CPU,
  original/governing policy and claim generations, exit/signal/containment status,
  SOW/seat/source/tool/result/artifact identities. Reservation vCPU×wall remains
  a labelled estimate only. Descendants or unknown measurement prevent a green
  quiescence/settlement result; absent CPU is null with reason.

Persist bounded tombstones and journals with strict nofollow regular-file rules,
owned private roots, atomic durable writes and restart incarnation checks. Expiring
an unstarted claim and consuming its first launch transition must be one atomic
decision. Do not delete unresolved custody to make storage or resource usage look
free. Retention bounds require a protocol-safe tombstone lifetime/replay rejection
rule, agreed with Runtime rather than an arbitrary cache TTL.

## Native isolation and protected Mat fallback

`_zs-zeojob` is a proposed dedicated execution account on each host; its real UID,
groups, account owner, profile digest and receiving denial tests are unfilled owner
bindings. A configuration label is not isolation. It has no admin/root, interactive
login, production keychain, SSH agent, GitHub/mail/Broker/Merger custody or host-service
control. Its sanitized environment and home/scratch do not borrow another account.
Provider acquisition separately reads authorized source/pinned dependencies; jobs
receive immutable source/tool snapshots, private scratch and bounded output writes.
Execution denies network, credentials/other-account roots/control/service sockets,
publication/mail/deployment/account/service actions and writes beyond the attempt.
Repository scripts run inside this enforced policy; argv allowlisting alone fails.

Architect's owner-authenticated protected-window policy contains independent owner,
monotonic generation, issue/expiry times, window list and digest. The executing host
must prove clock quality before fallback; proposed5s skew bound is not yet measured.
Missing/stale/rollback/unknown-clock policy refuses Mat. Runner enforces hard-stop at
min(admitted timeout,next expanded protected boundary), tightens active deadlines
on a new generation, reaps owned descendants and records POLICY-TERMINATED in the
signed result. Today's12:45–14:45UTC no-heavy interval remains; no production job
is stopped or Mat workload admitted by this development plan. ENG is preferred
when eligible; unreachable-before-start placement follows Runtime's alternative
policy or named refusal, never silent Mat fallback.

AX fixture execution needs a separate session/target/permission/observation contract.
Rasa should supply exact oracle source, test app/version, permitted actions/screens,
cleanup/quiescence and failure proof. Native build sandbox does not automatically
grant Accessibility, Screen Recording or GUI login/session authority. Prepare the
runner adapter with synthetic fixtures first, then owner-adopted controlled GUI
venue receiving proofs. A missing permission is AX-LIVE-RUNNER-MISSING, not a cue
to widen permissions or drive an operator session.

## Receiving proofs and source/release queue

Unit fixtures cover lease expiry/delayed start, matching and mismatching retries,
atomic abandonment/late-start races, lost replies/restart, changed incarnation,
two fitting jobs in parallel, atomic oversubscription/disk pressure, unknown/stale
capacity and native/retained enrolment. Receiver tests add actual isolated account
and filesystem/network/credential/service refusals, immutable source/toolchain,
clock-policy tightening and process reaping, live replay/truncation, original-byte
signature/artifact rejection and real CPU/SOW/seat accounting. AX gates add the
controlled live target/session/oracle and explicit cleanup, independently.

No more than one Pomar product PR is active. Current127 remains open; CC audit
follows, then our catalogue/guides slice, then agreed provider increments in the
shared queue alongside CC session work. Agree exact sequencing with CC/Architect
rather than opening competing or unqualified PRs. Every source PR gets independent
Architect/CC feedback and Council review at its exact committed native gate head.
No source branch changes installed bindings. Host installation/provisioning and
actual remote runner admission remain concrete attended owner actions after review.

All decisions/ruling-requests in this phase are filed in the SOW chain: yes.
Carry SOW61's distinct post-class6e13 bootstrap track and original npm incident;
neither scheduler design nor this source plan supplies a ProfRod artifact.
