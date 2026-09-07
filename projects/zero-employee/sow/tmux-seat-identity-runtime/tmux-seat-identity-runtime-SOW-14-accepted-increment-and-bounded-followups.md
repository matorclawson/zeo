---
sow: tmux-seat-identity-runtime
n: 14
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
requested_by: operator direction to read the two PR 86 implementation reviews
---

# Accepted console increment and bounded follow-ups

Created 2026-09-07. Continues SOW-13. Both external reviews accept the console
increment at 296e92a; full SOW-01 restoration remains HELD. The two messages are
actually on issue 602, comments 5573689849 and 5573694067. The latter repeats the
first verdict before adding the second review; the duplicated text is not counted
as a third review. Both full messages are archived under
projects/zero-employee/review-packets/issue-602-accepted-followups-v1/.
PR 86 was merged by the Operator at 16:39:56Z, merge c950b572.

The new M-A finding is confirmed: a syntactically valid push ref is not compared
to the assigned branch. Fix by permitting only that branch or HEAD and normalizing
the outgoing source and destination to the fully qualified assigned branch, so
same-name tags and upstream configuration cannot redirect HEAD. Fetch stays separate.

M-B is confirmed: a child exits after a pre-redemption budget refusal despite still
holding the delivered challenge. Retry only explicit non-consuming coordinator
refusals while the exact journal binding/nonce/intent remains retryable and the
child deadline remains live. Never retry a transport failure or ambiguous receipt.
Map local verification timeouts before redemption to a distinct retryable code;
retain terminal refusals for identity drift. Remove redundant cleanliness scans
while preserving the bracketed pair, and measure local verification in the canary.

Also replace the constant aggregate evidence line with individually observed
regression markers, and obtain actual kernel cwd instead of inherited PWD.
Falsification: unassigned pushes must refuse before transport; assigned HEAD must
normalize to the assigned branch; pre-redemption refusal then success must use the
same nonce and succeed exactly once; transport ambiguity, stale binding and expired
deadlines must never retry. Existing canaries and full uncached gate must pass.
No real provider/auth retry, production push or seat cutover is part of this step.
