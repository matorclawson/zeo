---
sow: tmux-seat-identity-runtime
n: 40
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
requested_by: Operator finish all elder implementation findings
---

# All workflow corrections complete at the final reviewed candidate

Created: 2026-09-08. Status: HANDOVER. Supersedes SOW39; replaces SOW38's candidate
head and pending-CI statement. Runtime final head:
0a26c7d3157b40c1057306ccb0f82026bed3fa70, pushed to PR96:
https://github.com/rodriveracom/zero-employee/pull/96
All four required CI checks are SUCCESS at this head. Deep governance is explicitly
SKIPPED; separate review remains required. No self-approval or protection bypass.

SOW38's implemented workflow fixes remain. The one-line Make target correction now
supplies the actual checkout source revision to the strict launchd smoke test. The
exact canonical make go-unit1-gate-macos passes locally and on GitHub macOS arm64.
The final full gate passes with 1156 Python tests/1 existing skip and complete Go
vet/race. Both live seat-profile tests pass with Principal unchanged. Targeted ref,
body replacement, real exec, fetched-commit, replacement-birth and partial allocation
tests pass. All final logs are attributed to the clean final head:
workflow-final-full-gate-v2.log; workflow-final-launchd-v2.log;
workflow-final-live-master-v2.log; workflow-final-live-sparring-v2.log;
workflow-final-boundary-tests-v2.log. They live under recovery/20260907-runtime-outage.
Preserved final executable: zeo-workflow-corrections-v2, SHA256
2fa3990cec995b04ad264c37689e0edc4124a94c594c5c7c902bc4395f83da87.

The replacement single-file packet lives in
projects/zero-employee/review-packets/issue-602-workflow-corrections-v2. It includes
current complete runtime source roots, baseline bytes, diff, requirements/SOWs,
verbatim elder feedback, full raw attributed execution logs, exact CI receipt,
validator and offline source attribution/corruption tests. The v1 preparation folder
preserves the first candidate and CI wiring failure; it is not the final deliverable.
Packet publication records will carry immutable commit URL, byte count, SHA256 and
binary-safe remote download verification. The earlier complete-restoration packet is
superseded for code review by this candidate; accepted lifecycle findings remain closed.

Implementation has finished before requesting elder review. No production actor is
launched or admitted here. Actual Claude authentication/model execution, authorized
remote write/review attribution and controlled cutover remain separate execution
proofs. Same-UID stop access includes physical effects and is documented; no per-seat
OS sandbox or independent approval is inferred. Do not label local possession of a
fetched PR commit as cognitive review. Preserve Principal, unknown resources and the
bridge through the separately accepted deployment process.
