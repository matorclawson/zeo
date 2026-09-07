---
sow: tmux-seat-identity-runtime
n: 15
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
requested_by: operator direction on accepted PR 86 reviews and their followups
---

# Accepted-increment follow-up implementation

Created 2026-09-07. Continues SOW-14. Acceptance of 296e92a stands; full restoration
remains HELD. New follow-up commit: 20855f1dfeb6067c12ec9e5e3f787679414a07dd.
PR: https://github.com/rodriveracom/zero-employee/pull/87.
The session branch first fast-forwarded to merged trunk c950b572, with no source
delta, then committed these follow-ups. All code is committed and pushed.

M-A: pushes accept only the assigned branch, its full branch ref, or HEAD, and
execute a fully qualified branch-to-same-branch refspec. Other shared branches and
tags refuse before transport. The actual local bare-repository test proves foreign
upstream configuration and a same-name tag do not redirect the push.

M-B: child retries only acknowledged pre-redemption budget/query refusals while
the exact journal intent, CHILD_STARTED process binding, nonce hash and expiry
remain valid. No transport ambiguity, identity drift, already-consumed activation
or expired deadline is retried. Coordinator classifies timeout before redemption;
the same delivered nonce is reused, with no new challenge. Persistent slowness can
still exhaust the existing deadline; reservation release remains open, not solved.
CaptureWorkspace retains two bracketed status walks and removes the redundant third.

L-A and N-A: canary results are individually observed/asserted, not a literal
per-item summary, and the actual entry point uses kernel cwd. A symlinked PWD
same-inode fixture succeeds. The canary now has 512 tracked files and logs measured
VerifyLocal duration with cache state explicitly uncontrolled.

Full make verify passed: 1156 Python tests and one existing skip, Go vet and
uncached race tests. Both clean exact-build canaries at 20855f1 passed, including
all ten individually asserted wrapper outcomes, exact author/committer readback,
nonce-hash absence, coordinator loss/reconnect, server-loss no-respawn and logged
Principal root preservation. Local verification measured 259.668 ms with the Master
profile and 258.183 ms with Sparring on the 512-file fixture. No universal budget
adequacy is inferred from these samples.

Actual logs: accepted-followups-verify-v1.log and
accepted-followups-canary-20855f1.log in the preserved recovery directory. The
single downloadable packet is generated under
projects/zero-employee/review-packets/issue-602-accepted-followups-v1/ from exact Git
objects, including both received reviews, current source, patch, actual logs and
final exact-head CI snapshot. Publication must verify the remote file bytes and
use an immutable revision link in issue 602 and PR 87.

No real provider/auth retry, hosted push, production actor or daemon replacement,
or bridge cutover occurred. Full SOW-01 release, crash, provider, transport and
parity gates retain the prior open dispositions. The old console increment is
independently accepted; acceptance is not silently extended to this new code.
