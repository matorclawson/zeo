# Issue717 qualification preflight stopped

Attempt attempt.UW5t4P stopped at operator-qualify.sh:42 (gh api user).
Exact error: gh: Requires authentication (HTTP 401)
Only clock-preflight.txt, identity.json and transcript.log exist in the attempt.
No dispatch-claim or capacity-result.json exists. Capacity retirement, plan install,
request preparation and gate execution were not reached by this script.

The previous successful PR135 operator command explicitly unlocked the login
Keychain. The migration command omitted that prerequisite. A locked Keychain is
a possible cause; token validity is UNKNOWN. No auth retry, login or token read
was performed during reconciliation. Operator should restore the Keychain unlock
before the unchanged script. If401 persists, stop for credential reconciliation.
GitHub issue update remains pending authenticated access; this file is local only.

Original checkout:
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145
git status --short
(no output)
