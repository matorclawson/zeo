---
sow: tmux-seat-identity-runtime
n: 25
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-08 PR merged and issue reviews under standing
  Judge Dredd authority
---

# PR92 accepted and review correction grounded

Continues SOW24. Operator merged PR92 at 2026-09-08T00:01:47Z, merge
39284d881a7ee2a71cbc7b84e6f90e64a6ea2c93. The final head was 5fcba6cf,
which integrated PR91 through 019d998. Its ten-file cancellation unit is byte
identical to reviewed 94ee8896; merge and final head have identical trees.
All four required checks passed on the final head; deep governance was SKIPPED.
The Operator approval and merge resolve the prior PR92 merge-policy obstruction.

Issue602 comments 5577522694 and 5577525637 independently accept the bounded
pending-cancellation implementation with no blocking defect. Their full bytes and
PR92 merge/check metadata are preserved under review-packets/
issue-602-pending-cancel-acceptance-v1. The second review's attachment returned
HTTP404; no unseen content is treated as evidence. That reviewer refers to
O_EXCL append: actual code exclusively creates a temporary file and publishes the
event by an exclusive hard link. The original review remains verbatim.

The one nonblocking request is implemented at runtime 1f6589eb: the cancellation
document now says fault hooks inject error returns after successful operations,
not that tests interrupt a process or force storage syscalls to fail. This changes
no runtime behavior and does not reopen the accepted cancellation design.

Full verification uncovered an independent fixture defect in
internal/service/launchd/launchd_test.go, TestInstallRefusesUnsafeExistingBindingRoot.
Hypothesis: inherited umask077 turns requested0755 into0700, so the validator
correctly admits a safe directory. Direct observation: creation requested0755 and
stat returned0700; the unmodified test passed under022 and failed under077.
Falsifier would be admission of an actual0755 directory. The validator's
openPrivateOwnedDirectory and Revalidate reject any mode other than0700.
The fixture now creates privately, explicitly chmods0755, and asserts its actual
mode before invoking Install. It changes no process-wide umask and touches only
its temporary test directory. Full launchd race tests passed under both077 and022.
The broader full gate is rerunning; no successful full-gate claim is made yet.
The failed original log is retained as pr92-acceptance-verify-v1.log.
This necessary verification repair is within standing Operator execution authority.

Pending cancellation is accepted; full restoration remains open. The post-activation
case with no surviving child retains its reservation. Same-UID socket access permits
cross-seat pending revocation and is not seat-level effect authority. Post-activation
recovery/retirement, actual process-crash/acknowledgement coverage, real provider and
transport authentication, and controlled cutover including CANCELLED-reader/rollback
compatibility remain to be implemented or proved. No production actor/journal was
mutated. Claude login completion remains unanswered and no auth retry occurred.

Next: finish full verification, commit the fixture correction, publish the concise
correction PR and a single flat acceptance packet containing both reviews, the
previous complete packet, all source changes through this correction and real logs.
The earlier guide/builder versions in the new directory are drafting history;
publish the subsequent accurate version including this discovered fixture repair.
All decisions and findings this turn are filed in this chain.
