---
sow: tmux-seat-identity-runtime
n: 18
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07 on merged PR 88 and external issue 602
  reviews
---

# PR88 accepted; submodule recursion and late activation findings

Continues SOW-17, created 2026-09-07. PR88 merged as eaa3238e50a5e7bef6ed1661d98567f9fa37d3a8.
Both reviewers accept the tag correction at 88adecff. New comments 5575385138 and
5575439748 are preserved in review-packets/issue-602-recursion-deadline-v1/.
The second comment adds M-D and L-C and carries forward M-C. This receipt corrects
any inference that all PR87 follow-ups were accepted: only the bounded tag finding
is closed by both reviewers. Full restoration remains HELD.

I reproduced M-D: both push.recurseSubmodules=on-demand and submodule.recurse=true
mutate a separate submodule remote despite assigned-branch push normalization.
L-C: default and configured fetch recurse and acquire a new submodule object.
M-C: the existing retry helper invokes activation with only 250 ms left and issues
a second call after an acknowledged refusal leaves a similarly depleted deadline.
Actual failed log: recursion-deadline-red-v1.log in the preserved recovery directory.

Applied correction: --no-recurse-submodules in push and a new fetch normalizer,
wired before exec; a pre-call remaining-budget check on every activation attempt.
Shared existing handler/call/dial budgets give a 12-second preflight. No timeout
is increased. The revised regressions pass, including positive controls for full
finite activation time and for actual recursive Git fetching. Tests preserve
superproject success and check submodule remote refs and object IDs. Full gate is
running at this filing; code is not yet committed or called accepted.

Next: finish full gate, commit and run both exact-head isolated console canaries;
checked push and correction PR; final CI then full single-file packet publication.
The packet guide describes the concrete test boundaries, full open restoration
requirements and next review questions. No new package, provider restoration,
production actor/daemon replacement or authentication retry is authorized by this
review receipt. All findings and decisions this session are in this chain: yes.
