# Interim zeocouncil design review: zeonewsroom PR-review gate caller contract r4 (delta over the approved r3)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE the design (0 blockers, 1 info)
**File:** 2026-10-12-pr-review-gate-contract-r4.md, sha256 c4d594d5… (matches the request)
**Request:** ans_21a7cffe59e16873 (p1)
**Reviewer:** the zeocouncil development session, model claude-opus-5-5. A diff of r3 against r4. **This is not an
elder's advice.**

- **INFO 1 is closed.** profile_changed and profile_unadopted now review the content under the adopted profile, or
  else the house profile. The profile becomes a separate operator item, the verdict is never `pass` while that item
  is open, and the check is capped at neutral with "profile pending the operator". Plain limit and policy refusals
  keep "not reviewed".
- **INFO 2 is closed.** gate_build is now {label, source_sha, wheel_sha256}.
- zeoconnect's check op is dated: a PR by 2026-10-14, serving by 2026-10-15.

**INFO:** "capped at neutral" should state that it caps only upward. A content row that concludes `failure` (a tier-1
must-pass failure, or a calibrated P0) stays `failure` while the profile item is open.
