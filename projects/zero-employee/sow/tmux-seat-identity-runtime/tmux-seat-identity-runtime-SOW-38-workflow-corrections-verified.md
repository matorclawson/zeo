---
sow: tmux-seat-identity-runtime
n: 38
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator implement all elder corrections under Judge Dredd authority
---

# Elder workflow corrections implemented and locally verified

Created: 2026-09-08. Status: HANDOVER. Supersedes SOW37's working state.
Implementation ffa5379159171a134d5409417370093d363110cb is pushed on the owned
runtime session branch. PR95 merged as a8e772213519b003a9c618257992c402e130e074;
its tree matches reviewed 75135463. The owned branch fast-forwarded to that base
before committing these changes. Follow-up PR96 is now ready, with CI running:
https://github.com/rodriveracom/zero-employee/pull/96

Both required workflow defects are closed at the implementation: rebase options and
local/worktree config cannot widen ref updates, and continuation checks the saved
sequencer before allowing it to run. Committed bodies are retained as bytes, written
to an unlinked owned descriptor, and supplied on stdin across exec. The original
pathname is absent from the executed body's input arguments. The exec boundary also
handles initially closed stdin, empty input and input larger than pipe capacity.

R1 requires a local commit exactly equal to the explicit guarded PR fetch cache,
with generated refmap/tag/recursion restrictions. Equality proves fetched-head
agreement and possession, not cognitive inspection or independent acceptance.
R3 reports OBSERVED_UNSPECIFIED_LOGIN with launch UNVERIFIED and authority NONE.
R4 runbook revision 3 uses the actual built absolute binary path and preserves Python
zeo; v1/v2 carry header supersession notices. R5 same-UID physical stop reachability
is documented as the accepted cooperative boundary, not presented as isolation.
R6 directly tests a live PID with another birth as REPLACED. R7 reads both worktree
commit identities and doctrine executable path/digest, logs observed absence, checks
launchd source/binary and changed restart PID/birth, and accurately describes revision
comparison. R8 distinguishes allocation_target_partial and preserves its evidence
across retries. Manual partial-allocation recovery, held STOP_REQUESTED reservations,
compatibility reporting and matched-reader rollback are explicit in the runbook.

Final clean-source execution logs under recovery/20260907-runtime-outage all carry
VALIDATION_START/END source/tree, clean state, exit and optional binary hash:
workflow-final-full-gate-v1.log is make verify green, 1156 Python passes/1 prior skip
and complete Go vet/race. workflow-final-live-master-v1.log and
workflow-final-live-sparring-v1.log pass with Principal unchanged and real primary/
additional commit identity readback. workflow-final-launchd-v1.log passes with
observed daemon incarnation change. workflow-final-boundary-tests-v1.log passes
all ref-containment, paused body replacement, actual exec, fetched target, live PID
replacement and partial-allocation checks. Native binary SHA256:
7ee090efe3ac27c64db319c414be98bcdf79c70dbd209eac7b0ad7980ee77085.
The new attribution instrument has its canonical home in tools/stream-instruments.

The one-file packet is being finalized in review-packets/issue-602-workflow-corrections-v1;
publication records will preserve the final file digest, exact-head CI and download
readback. Existing elder reviews are archived verbatim there. No elders were asked
to finish implementation. After CI and packet verification, publish the replacement
file, final PR description and issue602 correction receipt. Do not leave this handover
as evidence that CI already passed: it is still running at this filing.

Actual provider authentication/model execution, authorized remote transport/review
attribution and production cutover remain separate execution evidence. These canaries
use a deterministic provider probe. No auth retry, production replacement, bridge
retirement or cleanup of another actor's worktree occurred. The Principal is preserved.
