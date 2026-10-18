---
sow: pomar
n: 14
rev: 1
created: 2026-10-04
updated: 2026-10-04
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
title: "Current-scope reconciliation enables real guest adapter; supported sign-in pending"
requested_by: "operator directive 2026-10-04 adopting council comment 5980118614"
supersedes: POMAR-SOW-13-agent-environment-implementation-checkpoint.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/agent-environment-20261004/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/agent-environment-20261004/pomar
branch: dev/agent-environment-20261004
last_host: ENG-UK-0006
last_head_sow_repo: 5125bcea58112da2c108bf2483c01104a1c013e1
last_head_work_repo: 6fc48056b3a7bd0c115ac85fbafa9e80f2f34b07
issue_first: true
execution_model: OPERATOR
owner: "Pomar Codex as rodbot owns development environment implementation; ZEO-RT owns organisational binding; ZEO-LEDGER owns recipient semantics and record integration"
standdown_cause: GATE-CLOSED
standdown_ground: "Real Linux guest Codex initialized; supported device-code challenge presented privately to Rod. Account/read still reports unauthenticated. No authenticated task may be submitted before actual sign-in."
next_three_acts:
  - "curl --unix-socket /Users/rodbot/zeo/tmp/pomar/agent-20261004/host.sock http://localhost/v1/environments/codex-demo/agent/session; verify current incarnation 858a89906185c73d598f7ef8ab451d45 and actual authentication before submission"
  - "Submit the selected cmd/pomar-shim numeric/range listen-port validation task once; disconnect the controller after submission and inspect the same retained operation before any further action"
  - "Obtain bound diff/test evidence and demonstrate retained workspace/session plus stale predecessor reporting/execution refusal; coordinate the existing local owner-only interface with RT without taking over its seat or release actor"
abweichung: SCOPE-CHANGED
restaufwand: 4
ledger:
  - claim: "Owner-only current fencing reconciliation with durable machine evidence and immutable historical failure"
    state: PASSED
    commit: b45cc5ee91fd12b3829480abd4e06ec0383e3d7d
    check: "Actual reconcile-failed-launch-current-v1 completed at 13:24:43 UTC with fenced_now, replacement eligibility and no unresolved paths; evidence digest and original stop/VM receipt invariants verified; original SHA remains 14c886131e754f6080d6e4ffb812b2928ad3d9dd69aa545ebbbfce83d376daaa"
  - claim: "Adapter-reported model provenance and explicit versioned permission capabilities"
    state: PASSED
    commit: b45cc5ee91fd12b3829480abd4e06ec0383e3d7d
    check: "Go race tests verify unknown-before-observation, durable provenance, replacement clearing, resume binding and unsupported response refusal; actual guest session returns unknown model and versioned capabilities, not a claimed live model selection"
  - claim: "Probe self-identity exclusion and helper departure instrumentation"
    state: PASSED
    commit: 6fc48056b3a7bd0c115ac85fbafa9e80f2f34b07
    check: "Full make verify GREEN on the final working contents, 28 Swift tests including real inode-holder detection and own-probe exclusion, focused Go race tests; actual second reconciliation completed with fenced_now after the earlier conservative self-match held replacement"
  - claim: "Real Codex app-server initialized inside the intended persistent Linux development environment"
    state: PASSED
    commit: 6fc48056b3a7bd0c115ac85fbafa9e80f2f34b07
    check: "Actual guest session for incarnation 858a89906185c73d598f7ef8ab451d45 reports actor alive, environment_alive true, pinned adapter version 0.160.0, retained session/workspace and authenticated false; supported device-code challenge was returned and presented privately"
  - claim: "Authenticated edit/test, disconnect/reconnect and live predecessor execution fence"
    state: HELD
    commit: none
    check: "Sign-in requires Rod interaction. No authenticated task, actual model observation, successful stop/replacement acceptance or full guest milestone completion is claimed."
  - claim: "One RT-owned development seat consumes the actual adapter"
    state: HELD
    commit: none
    check: "RT selected a colocated controller under the existing rodbot service owner and published foundation PR-215; normal lifecycle dispatch, retained task intent/events/results and Ledger recipient routing remain RT-owned pending work"
---

**Created:** 2026-10-04 · **Last-updated:** 2026-10-04 · **Status:** HELD · **Lifecycle:** HANDOVER

# POMAR-SOW-14: current-scope reconciliation and genuine guest sign-in

This adds recovery observations after SOW-13. The council's
[12:51:20 UTC ruling](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5980118614)
authorized continuing the adopted development milestone, implementing an
owner-only reconciliation operation and model/capability fields. It was design
guidance, explicitly not code clearance of e473757. No new reauthorization was
needed. The previous SOW and original failed-launch timestamps remain intact.
Records PR-771 was merged at 11:32:23 UTC into records/pomar as
63b0615ff33326beb2b56c59e6f9c4ff71f36f9b; that was private record publication,
not publication or merge of the new implementation in the public source repo.

## Machine evidence and separation of facts

New source commit b45cc5ee91fd12b3829480abd4e06ec0383e3d7d implements the owner-only
Unix HTTP reconciliation operation. It binds environment, stable session,
incarnation, original launch, retained fence, immutable original VM config and
receipt, helper UID/PID/birth/command and workspace device/inode. The exclusive
supervisor root lock, environment operation lock and API lock span launch
revocation, native probing and durable evidence/eligibility commits. Neither a
client-provided termination assertion nor a process-name search grants release.

The native Swift probe inventories actual executable paths for all live kernel
processes. It holds on any surviving Virtualization framework service whose
launch ownership cannot be excluded, even if that service may belong to another
workload. It checks original helper birth/UID and other instances of the retained
helper executable. Every owner process is checked for the private workspace's
inode in vnode descriptors, fileports and mapped regions. Positive kernel zombie
records resolve unreaped terminal entries; failed/incomplete lookups remain
unknown and name the unresolved PID/access path. Two passes and a final disk
identity check run while the supervisor prevents another launch. Guest work in
this supported backend exists only in the direct VZ virtual machine: there are
no host guest-work children, host-home mounts or guest network interfaces.
Administrator and service owner remain trusted host principals; this is not a
claim against an adversarial administrator acting outside the service.

Actual operation reconcile-failed-launch-current-v1 observed and durably
confirmed the original 78a42c5b79dd1d73cc885dd38e3ffc27 scope fenced now at
13:24:43 UTC. The native receipt covered 947 process entries, 102 owner-process
observations, 418 vnode descriptor observations and 29,996 region observations
across two passes, with no unresolved paths. Counts can repeat identities across
passes. Its bound evidence SHA-256 is
e0dfc074c762f36c6a1a3e1ed32e20197e264859130e4aa235321099d9bbc704.

Historical execution remains unknown. The original boot-uncertain receipt still
has vm_stopped=false and SHA-256
14c886131e754f6080d6e4ffb812b2928ad3d9dd69aa545ebbbfce83d376daaa.
Original stop-failed-launch-v1 still has acceptance_unknown, with false
workspace_write_revoked and termination_confirmed. The newly appended receipt
confirms current execution fencing and workspace revocation and separately permits
replacement. New incarnations use vm-status-{incarnation}.json; the legacy
original file is never overwritten. No disk checksum is used as historical
non-execution proof.

## Real launch, discovered defects and current sign-in boundary

Corrected immutable artifacts started incarnation
49fbccaf65886ec7244abd721de36063. The public API confirmed real Codex 0.160.0
initialized inside Linux, with actor alive and unauthenticated. The retained
workspace began at approved source baseline
34da88de2068de9f8178df78617fa1c94f0487b7. The guest environment remains bounded to
one VM, two vCPU and four GiB; no host authentication cache was copied.

The controller sign-in helper read the nested device-code response but failed to
present its challenge fields. Those ephemeral bytes were neither archived nor
posted. An explicit replacement attempt then encountered helper departure without
a matching stopped receipt and correctly retained the fencing hold. This record
does not invent that missing stop receipt or a process exit cause. The first
reconciliation attempt for this scope conservatively matched its own read-only
probe executable and remained held. Commit
6fc48056b3a7bd0c115ac85fbafa9e80f2f34b07 fixes the positively identified probe
self-exclusion and adds supervisor-observed helper exit code/signal/time records.
A process departure record is still not a VM stop receipt.

The final project gate and race tests passed. A new reconciliation operation for
49fbccaf65886ec7244abd721de36063 confirmed current fencing before another start;
no uncertain operation was replayed. Current incarnation
858a89906185c73d598f7ef8ab451d45 is initialized with the same stable session
session-203814e2c2cb28b5089ad2d689d6df24 and retained workspace. A genuine
supported device-code challenge is now presented privately to Rod. Sign-in codes
and authentication-store bytes are excluded from these records and council
comments. At this checkpoint authentication is still false. The task has not
been submitted. A fresh sign-in challenge must not be silently reinjected when
an earlier operation remains pending; inspect the actual current account/session
and retained original operation first.

## Model and permission contract

requested_model and requested_provider are distinct from the adapter's reported
selection; empty means no explicit override. model_observation begins unknown.
A thread/start or thread/resume response can record reported model/provider,
thread, incarnation, operation, source method and observation timestamp. This is
adapter-reported selection, not independently verified backend routing. Same
incarnation reconnect retains provenance; replacement clears the current value
and preserves historical observations until its own resume reports a selection.
Resume is a durably retained control operation and does not silently replay.

The versioned capability description names supported operations, response kinds
and per-request command/file approval decisions. Unsupported response kinds
produce explicit HTTP 501/unsupported results and do not answer the actor.
Current guest model is unknown because no authenticated thread/task has started.
Fixtures that report a synthetic model prove protocol behavior, not a live model.

## Review, coordination and remaining acceptance

The complete e473757 patch was posted as three folded comments, and the public
interface/example plus original failure/config bytes were posted in full. The
68,315-byte e473757-to-b45cc5e incremental patch followed as two folded comments,
with updated full interface/example and original fence readback. Returned comment
bodies were checked byte-for-byte. The next source correction and actual receipts
are also supplied as bytes; private repository links are not the review channel.
These attachments are for code review and do not imply permanent-service clearance.

RT selected the colocated owner-only Unix controller at
[comment 5979597442](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5979597442).
Its PR-215 foundation at c63ae51823398a3318c29c2d34ba880da6942a00 is independently
owned. Pomar and RT can settle field spelling directly. Normal dispatch/task
intent/events/results and the Ledger recipient path remain pending on their
owners; neither input acceptance nor an actor turn completion grants an
organisational acknowledgement. No RT seat is admitted by this checkpoint.

After genuine sign-in, submit the already selected numeric/range listen-port
validation and regression-test assignment in cmd/pomar-shim exactly once.
Disconnect after submission, inspect/reconnect the same operation without a new
turn, obtain bound diff/test evidence, then verify retained workspace/session and
live stale reporting/execution refusal. Diagnose any new helper departure from
actual supervisor evidence rather than guessing a cause. A real successful
stop/replacement proof and the complete authenticated guest demonstration remain
required. Claude Code is a later adapter, not a prerequisite or task expansion.

## Verification, preservation and ownership

The b45cc5e checkpoint combined full make verify on its working contents with
final Go hygiene/format/vet/all-package tests after its last Go-only additions.
The final 6fc4805 contents passed a new full make verify with required private
hygiene, a clean resolved Swift build, 28 Swift tests, static arm64 shim and
Virtualization signing. Focused Go race tests also passed. Gate headers show the
pre-commit parent; these logs bind tested working contents, not a false claim
that an exact committed-head gate had already run.

Private full source Git checkpoints with refs, objects, reflogs, index/config and
tracked working files are at reconcile-checkpoint-20261004T132316Z (b45cc5e) and
reconcile-checkpoint-20261004T133711Z (6fc4805) beneath the recovery workspace.
The first passed an independent no-local restore plus fsck/head/clean checks;
the second passed full fsck/head/clean verification. Earlier full records/Git
checkpoints remain intact. The original failed reproducible disk was retained
in place; the now-provisioned guest disk is not represented as restored by those
source-only checkpoints. No credential-containing guest disk is copied into
Git evidence. Evidence files here are additions only; ZEO-LEDGER owns eventual
records integration.

The transient development supervisor was replaced only after exact UID, birth,
command and private data-root verification. The permanent _pomar manager PID
96104 and existing Go development manager PID 85286 remain untouched. No account,
permission, permanent service, CI activation, deployment, production actor or
rendering migration was performed. Original trees, backups, interrupted Claude
records and inactive wake checker remain intact. No wake mechanism was needed.
Historical publication forecasts remain conditional, with no new confidence or
delivery date inferred from recovery.

Channel audit: all decisions and ruling requests this session are filed in this
SOW chain: yes. Full ticket comments supplement these retained records.
