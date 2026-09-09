---
sow: tmux-seat-identity-runtime
n: 10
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
requested_by: operator direction to act on both implementation reviews in issue 602
---

# Implementation review correction intake

Created 2026-09-07. Continues SOW-09. Both implementation reviewers require changes
at aae7fb06. Their complete reviews are archived in
projects/zero-employee/review-packets/issue-602-aae7fb0-review-response-v2/.
Source comments: issue 602, 5573253206 and 5573257252.

Byte inspection confirms the shared nested-repository mismatch, permissive long
options, configured push semantics, unbounded gh arguments and activation network
work inside the connection deadline. Hypothesis: these violate this increment's
own action and receipt guarantees. Falsification: discriminating actual-wrapper
regressions must refuse each counterexample before a repository or transport
mutation, while ordinary assigned-workspace operations still succeed. Blind spots:
private-host transport and full external crash recovery remain unproved.

Correction plan: explicit per-command option grammar; bind actual cwd repository
and descriptor; reject implicit/configured force and deletion push routes; bound
read-only gh operations to the assigned origin; reuse fresh launch authentication
with cheap peer/nonce checks before local activation verification; compare runtime
revision before challenge delivery; support linked worktree configuration correctly.
Strengthen exact-head canary identity, author/committer readback, refusal regressions
and uncached Go verification. Preserve ordinary subdirectory use. Record every
remaining reviewer finding, including ones outside the bounded acceptance request,
in the next review packet. Do not infer approval of activation from positive review
of the core or label full restoration complete.

Existing non-completed reservation release, complete external crash matrix,
real providers and production transport/admission/cutover remain open SOW-01 work.
The next submitted packet must remain one downloadable Markdown file so the
Operator can forward it without assembling comments. No auth retry, real-seat
replacement or production cutover is part of this review-correction step.
