---
sow: tmux-seat-identity-runtime
n: 7
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: Full SOW-01 restoration acceptance including authenticated activation,
  fault recovery and controlled cutover passes.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07 and issue 602 implementation review
---

# Frozen implementation review head and compact-option correction

Created 2026-09-07. Continues SOW-06, preserving its detailed implementation record,
trust boundary and open full-restoration acceptance items. Status remains HELD.

The exact implementation review target is now
**aae7fb06ce0f774e843da521619ed60a3a16caf0** in
https://github.com/rodriveracom/zero-employee/pull/85.
This supersedes 9220382 as the requested review head, not the earlier record's history.

Final self-review found that Git accepts attached or clustered commit options such
as -CHEAD, -cHEAD and -aCHEAD. Those could evade a check for separate -C/-c arguments
and reuse a commit's author. The final patch rejects unsupported short-option
forms, permitting only known message/file forms and supported standalone flags.
Regression cases cover all three compact forms, alongside author, signing, remote,
configuration, branch and worktree escape attempts. No production identity was
changed and no production Git operation was used to test this correction.

Full make verify passed on this final tree: 1156 Python tests, one existing skip,
Go vet/race tests and distribution checks. The final log is
terminal-commit-options-verify-01.log under the preserved recovery directory.
A clean binary from exactly aae7fb0 passed the real isolated console canary with
both Master and Sparring profiles. The log is terminal-console-live-aae7fb0.log.
This includes actual guarded Git authorship and a commit, identity-override refusal,
confirmed client attach/detach, terminal input, coordinator SIGKILL/restart,
repeat-launch identity preservation, no respawn after server loss, and preservation
of the existing Principal pane identity before and after each run.

The previous 9220382 head also passed all enabled GitHub checks: Python, Go,
macOS launchd and governance. CI for the new head must be read from PR 85; do not
transfer an older head's CI result by inference. Review still requires an actual
reviewer. The two comments originally reported in issue 602 were design reviews.
The implementation packet was posted at issuecomment-5572082545; the follow-up
review notice carries the new exact head and this compact-option delta.

The Operator's Claude authentication checkpoint is unchanged: auth status reported
loggedIn false and authMethod none in the execution context. The Operator was asked
to run claude auth login locally and reply done; no retry or real Claude launch has
occurred. After confirmation, resume the exact auth/context check, then continue
the remaining provider, transport, crash/rollback, workflow-parity and cutover work
listed in SOW-06. None is silently dropped. No Master/Sparring, production daemon,
legacy bridge or existing Principal was replaced. Full SOW-01 is not SHIPPED.
