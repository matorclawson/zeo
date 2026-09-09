**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** HELD

# Automatic tag publication correction

PR 87 was merged by the Operator at 2026-09-07T17:39:19Z, merge
4d11daae14a32a70159f57fe452b18e1ca01dae6, reviewed implementation head
20855f1dfeb6067c12ec9e5e3f787679414a07dd. The subsequent external review on issue
602 requires one focused correction before accepting that follow-up:
https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5574789900.
Only one new external comment was present when checked; PR 87 had the Operator's
approval and the previous publication comment, with no inline review comments.

An explicit branch-to-branch refspec alone still allows push.followTags=true to
publish reachable annotated tags. The correction injects --no-follow-tags in
BoundPushArguments before execution. The externally accepted input grammar is
unchanged: the caller cannot enable tag following. Existing branch binding,
explicit source/destination, allowed flags and foreign-upstream protection remain.

The disposable bare-repository regression now enables push.followTags, creates a
reachable annotated v9 tag and retains the ambiguous lightweight seat/test tag.
It asserts the COMPLETE remote ref set is exactly refs/heads/main and
refs/heads/seat/test, as well as unchanged main and the correct assigned commit.
The strengthened fixture failed against the old implementation because v9 was
published, then passed with the correction. The red test used the old argv
normalization expectation; the green test also updates that expectation for the
new internal flag. The behavioral remote assertion carries the proof.

The packet includes the complete current implementation source carried forward
from the prior 84-file packet, every newly changed file, the exact three-file
correction patch, the complete reviewer comment, actual failing/passing focused
logs, full local gate output and the final CI snapshot. Each embedded source is
compared byte for byte with the stated Git object; offsets and hashes are in the
manifest. No source excerpt or repository access is required to review this fix.

No new live terminal canary is claimed for this narrow argv correction. Prior
20855f1 canaries remain historical evidence for unchanged lifecycle behavior.
This local bare-repository test directly exercises Git tag publication; it does
not establish hosted authentication, production credential isolation, full crash
recovery or restoration readiness. Persistent timeout exhaustion, safe reservation
release, actual coding provider operation and production cutover remain held by
SOW-01. No real provider, production daemon or seat was changed.

Review request: confirm that automatic annotated-tag publication is closed by the
constructed argv and that the complete-ref-set regression is discriminating.
The external reviewer explicitly requires no broader architecture review for this
correction. Full restoration retains its existing gates.
