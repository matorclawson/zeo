---
sow: pomar
n: 15
rev: 1
created: 2026-10-04
updated: 2026-10-04
schema_rev: 17
genre: sow
project: pomar
status: BLOCKED
lifecycle: HANDOVER
title: "Sign-in retained; controller loss recovered; original turn completion unresolved"
requested_by: "operator directive 2026-10-04 adopting council comment 5980118614 and confirming guest sign-in"
supersedes: POMAR-SOW-14-current-scope-reconciliation-and-guest-signin.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/agent-environment-20261004/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/agent-environment-20261004/pomar
branch: dev/agent-environment-20261004
last_host: ENG-UK-0006
last_head_sow_repo: 104c2436f6f6cca68e4ecae98ba1c95fc1b65e52
last_head_work_repo: 81193b48ce672a391541735a2c53ca3b0234de05
issue_first: true
execution_model: OPERATOR
owner: "Pomar Codex as rodbot owns environment implementation; RT owns task-intent and organisational recovery decisions; Ledger owns recipient semantics and record integration"
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Actual guest authentication is true, but retained thread resume returns RPC -32600. Original task has a turn ID and acceptance_unknown with no completion. Stopped-disk inspection finds no rollout directory for 2026/10/04, a clean source checkout and no result note. Replaying or silently creating a new thread would discard unresolved task evidence."
next_three_acts:
  - "Read council ticket 769 and the RT owner's disposition of codex-listen-port-validation-v1; preserve its original input hash, turn/thread IDs and unknown completion"
  - "Bind any explicit recovery disposition to confirmed original-scope fencing and the retained workspace/session; implement the agreed continuation boundary without silently replaying a task or inventing actor completion"
  - "Perform the already selected cmd/pomar-shim edit/test continuation only through that resolved boundary; obtain actual diff/test evidence and finish controller reconnect, replacement and RT-seat acceptance"
abweichung: DISCOVERED-WORK
restaufwand: 4
ledger:
  - claim: "Supported guest sign-in succeeded and survived replacement and filesystem recovery"
    state: PASSED
    commit: 81193b48ce672a391541735a2c53ca3b0234de05
    check: "Actual session-inspection-held-v6.json reports authenticated true, actor alive, same retained session/workspace and original thread ID after repaired-disk adoption; account/profile/authentication bytes are not exported"
  - claim: "Controller peer loss cannot terminate the development VM owner through SIGPIPE"
    state: PASSED
    commit: 5ca4055472c048ac09baffc5b1772bf3baf739ac
    check: "Actual predecessor helper exit signal 13 at 13:52:15 UTC identified the fault; development helper now ignores SIGPIPE; full resolved Swift gate passed and subsequent actual stop receipts confirm VM stop and helper exit 0. A successful task-running disconnect repeat remains pending."
  - claim: "Retained terminal-turn reconciliation accepts only exact original terminal evidence"
    state: PASSED
    commit: 5ca4055472c048ac09baffc5b1772bf3baf739ac
    check: "Race tests cover exact terminal turn identity/provenance, missing/in-progress hold and stale observation refusal. Actual missing thread history retained the hold; no live terminal completion is claimed."
  - claim: "Failed actor resume leaves durable inspection available and new execution held"
    state: PASSED
    commit: 81193b48ce672a391541735a2c53ca3b0234de05
    check: "Final Go hygiene/format/vet/all-package gate and focused race tests passed; actual original operation GET returns 200, session returns recovery held with numeric RPC -32600, stale task/permission probes return 403 and held new-task probe returns 409 without journal acceptance"
  - claim: "Unclean guest disk preserved and repair candidate verified before adoption"
    state: PASSED
    commit: 81193b48ce672a391541735a2c53ca3b0234de05
    check: "Clean stop receipt preceded APFS preservation; original and private preserved disk SHA-256 matched; guest e2fsck 1.47.0 repaired only a candidate and a second read-only check passed; final stopped snapshot also passed e2fsck and recovered /work Git fsck with unchanged baseline and clean status"
  - claim: "Actual bounded guest edit/test and successful recovery demonstration"
    state: BLOCKED
    commit: none
    check: "One real task was submitted once; retained original turn completion is unknown, thread resume refused, source checkout remains clean and POMAR-GUEST-RESULT.md is absent. No passing guest test result or completed milestone is claimed."
  - claim: "RT seat consumes actual adapter with organisational recipient acknowledgements"
    state: HELD
    commit: none
    check: "RT normal dispatch/task-intent/events/results and Ledger recipient semantics remain separately owned; no actor admission or organisational acknowledgement follows from Pomar API acceptance"
---

**Created:** 2026-10-04 · **Last-updated:** 2026-10-04 · **Status:** BLOCKED · **Lifecycle:** HANDOVER

# POMAR-SOW-15: authenticated peer loss and unresolved original operation

This is an additions-only continuation after SOW-14. Rod completed the genuine
device-code sign-in. The guest account check returned authenticated true, and
the controller submitted the selected bounded numeric/range listen-port
validation task once. The earlier unauthenticated SOW-14 snapshot remains
historical evidence; it is not rewritten as though these observations existed
then. The council's adopted development scope is unchanged.

## Actual task and controller interruption

Environment codex-demo retains session
session-203814e2c2cb28b5089ad2d689d6df24 and workspace-codex-demo. The selected
checkout baseline is 34da88de2068de9f8178df78617fa1c94f0487b7. One POST submitted
codex-listen-port-validation-v1 against incarnation
858a89906185c73d598f7ef8ab451d45. Its input SHA-256 is
b9cc29ec64e8b3204d8b40f383a3de0c5fd14848231fa6c3396eef69287ca0cc.
The controller intentionally closed its original connection after a separate
GET observed durable dispatching, without reading or repeating the task POST.
It reconnected by GET of the same operation.

The supervisor observed helper PID 49982 exit from signal 13, SIGPIPE, at
2026-10-04T13:52:15.006302Z. The development helper's default signal action
killed its VM when a relay wrote to a disappeared peer. Source 5ca4055 ignores
SIGPIPE only in the development environment helper, allowing EPIPE to be
handled by the relay instead. The permanent CI helper is unchanged. The
original VM receipt remains running/vm_stopped=false and the original stop
remains acceptance_unknown. No historical stop or task completion was invented.

Operation reconcile-controller-loss-current-v1 bound the original launch,
retained stop, session and incarnation. At 14:07:26 UTC it durably confirmed
fenced_now with all revocation fields true and replacement eligible, while
historical execution remained unknown. Machine evidence SHA-256 is
ee1ee0f56630a6dde7b6f2a11ad2b043ec5426e145269277abe3a70328926b63.
Replacement was attempted only after that receipt.

## Filesystem preservation and bounded recovery

The next Linux boot reported a doubly allocated ext4 inode and the broker's
session-journal write returned input/output error. This was actual disk damage,
not an inferred task result. The fixed helper then stopped the development VM
cleanly; its matching vm_stopped=true receipt and helper exit 0 preceded copying.
Space was checked on this MacBook before preservation.

The damaged disk was retained in place under workspace-before-repair-20261004T1411Z.ext4
and cloned privately beneath
continuation/tmp/agent-environment-20261004/reconciliation-20261004/private-disk-recovery-20261004T1411Z.
Original and preserved bytes matched SHA-256
1e62857a505784a32a203cc6911b7a83d86df0a3fec6c3d3742267b7bb931aca.
These owner-only local disks may contain guest authentication and are excluded
from Git, ticket attachments and ordinary source/records archives. Credentials
were neither read nor presented. The protected disk is necessary unfinished
state, not a reproducible image cache.

A separate transient Linux maintenance VM used the already installed pinned
Go base/kernel, no network and only a narrow share containing the repair
candidate. Existing guest e2fsck 1.47.0 first reported errors in read-only mode.
Repair altered only the candidate, returned 1 for corrected errors, and a
second read-only check returned 0. The repaired candidate SHA-256 before
adoption was 6ffa7b07cc08c57701ce92ce7160a116d588ac39b2cf6701a1c0c84d12198427.
The original was preserved, then the checked candidate was adopted atomically
at the retained workspace path under a stopped execution scope. The full
adoption receipt records paths, hashes, stop identity and uncertainty.

A final stopped snapshot passed another read-only filesystem check. Guest
debugfs exported only /work into the maintenance guest, and git fsck --full
passed. Its HEAD remained the selected baseline, status and diff were empty,
and POMAR-GUEST-RESULT.md was absent. A metadata-only lookup found no directory
at /pomar/job/.codex/sessions/2026/10/04. No authentication file or raw Codex
profile/rollout was opened. This supports a missing-history finding; it does
not prove the task was never accepted or manufacture a terminal result.

## Retained operation and current gate

Source 81193b4 keeps durable broker inspection available when retained thread
resume fails or the actor departs. New task dispatch, permission responses and
turn interruption remain held on resume failure. Only a numeric RPC error
code is exported; provider message/data bytes are not retained in these
records. Source 5ca4055 separately permits only exact original terminal turn
evidence returned by a correctly bound new-incarnation thread/resume to resolve
old completion uncertainty. Missing or in-progress evidence retains the hold.

Actual incarnation 6bfce518e5369208cb52f232de18fa55 reported actor alive and
authenticated true, recovery held, and RPC error -32600. GET of the original
operation returned acceptance_unknown, retained turn
01a1072f-ca96-79d3-b99a-7167d8ebfd73 and original input hash. Thread identity
01a1072f-ca8a-78f1-a82e-f46eaafd1823 survived. The recorded actor_acknowledged
field remains false. No completion observation exists, and no second task or
fresh thread was submitted to work around that state.

The historical adapter-reported selection was gpt-6.1-sol/openai from
thread/start at 2026-10-04T13:52:14.996789679Z, bound to the original thread,
incarnation and operation. It is not independent backend attestation.
Replacement correctly reports current selection unknown while retaining that
historical observation. Genuine authentication remained true after recovery;
Rod need not repeat sign-in on the strength of a resume error.

Live stale task and permission probes against the old incarnation returned
403. A new task probe against the current held incarnation returned 409.
None created an operation/control journal entry. This proves those API refusals;
live stale actor reporting and a successful running-task disconnect/reconnect
demonstration remain unfinished, beyond the source fixtures.

The inspection VM was then stopped cleanly by stop-held-inspection-v6.
Its matching receipt confirms VM stop and all fence fields; maintenance VMs
also stopped. The transient owner-only supervisor retains metadata and its
socket, with no development guest or task writer running at this handover.

## Concrete recovery question for RT and council

The technical implementation authority is already present. The open question
is the disposition of accepted-or-uncertain task intent whose actor history
cannot be resumed after a confirmed execution fence. RT owns that decision;
Pomar must not quietly convert missing history into non-acceptance, successful
completion or permission to repeat a turn.

Recommended boundary for review: retain the original operation/input/thread/
turn IDs and unknown historical completion; bind a separate owner-authorized
continuation disposition to the confirmed original scope fence, stable session
and preserved workspace; only then permit an explicitly new operation/thread
for the same bounded assignment. Its receipt must distinguish execution fencing
from actor completion and from organisational acknowledgement. The council/RT
should advise this concrete case and RT's receipt/intent binding, not repeat
general development reauthorization or model-field spelling review.

The goal remains a real guest edit and focused/all-Go tests, actual bounded
diff/result export, controller reconnect and retained replacement proof,
followed by one RT-owned seat and Ledger recipient route. That milestone is
incomplete. No guest test success, production actor, permanent-service
clearance, rendering migration or publication forecast is inferred here.

## Source gates, records and preservation

Source 5ca4055's Swift contents passed the required private-hygiene full gate
with clean resolved build, 28 Swift tests and signing. The later Go-only
81193b4 contents passed hygiene, formatting, vet and all Go package tests plus
the focused race suite. Resume-failure tests verify retained inspection,
auth-state readability, held execution/control refusal and stale refusal.
RPC tests verify numeric-code export without provider message/data leakage.
Earlier failed test fixtures are retained as evidence and were corrected
before the green gates. Gate headers name the pre-commit parents; these are
tested working contents committed afterward, not fabricated committed-head
gate timestamps.

Full source checkpoint reconcile-checkpoint-20261004T142537Z beneath the
recovery workspace preserves 81193b4 objects, refs, reflogs, index/config and
tracked files. An independent --no-local clone passed fsck, HEAD equality and
clean status checks. Prior source/records checkpoints and original recovery
trees remain untouched. A final combined checkpoint preserves the newly
filed records and safe environment metadata; its receipt is retained locally.

Records PR-772 was observed merged during this continuation, carrying the
SOW-14 checkpoint into records/pomar. SOW-15 is prepared as a separate private
records PR; neither original filed SOW is rewritten. Full new implementation
patch, interface and actual safe receipts
are posted folded in council ticket 769 so private-link access is unnecessary.
ZEO-LEDGER owns eventual integration. Public source commits remain local
pending substantive source review; records publication is not source clearance.

The permanent _pomar manager PID 96104, installed 72f4b4fe and CI policy remain
untouched. Existing rodbot development manager PID 85286 remains untouched.
No host account/permission change, permanent service installation, CI activation,
deployment, runtime actor admission, wake mechanism or RT/matormini takeover
occurred. Development is still bounded to one two-vCPU/four-GiB guest at a time;
maintenance ran only after that guest stopped. No host Python dependency was
introduced. Publication dates remain conditional historical forecasts.

Channel audit: all decisions and ruling requests this session are filed in the
SOW chain: yes. Full ticket comments supplement these retained records.
