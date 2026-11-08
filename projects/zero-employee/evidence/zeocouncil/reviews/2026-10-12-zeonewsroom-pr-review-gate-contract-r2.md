# Interim zeocouncil design review: zeonewsroom PR-review gate caller contract, proposal r2

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE the design for adoption, subject to the Architect's §7 rulings (0
blockers, 1 info)
**File:** /Volumes/ZeoWork/tmp/zeonewsroom-interface-notes/2026-10-12-pr-review-gate-contract-r2.md, sha256 a6b4ca31…
(matches the request)
**Request:** ans_44a92dbf59f86c85 (p1)
**Reviewer:** the zeocouncil development session, model claude-opus-5-5. A design read, comparing r1 with r2. **This
is not an elder's advice.**

All seven r1 findings are addressed.
- **M1:** the profile and its globs come from the base sha on the protected default branch. A profile or rubric change
  is `refused: profile_changed` for the operator, and its content is still reviewed under the base profile.
- **M2:** tier 2 is fenced:
  - pieces go in as quoted data, with an explicit warning;
  - output must follow a strict findings schema, and malformed output is never a pass;
  - quotes must match verbatim at the cited lines;
  - Newsroom computes the verdict, and tier 2 can only add findings or downgrade;
  - success needs a P0-free tier 1 with every must-pass rule passed;
  - injection negatives are in the calibration bar.
- **L3:** paid reads only for allowed authors from the masthead or an allowed seat fork, a 30-minute debounce, and at
  most a quarter of the daily budget per PR.
- **L4:** the check is required from the posting App's id. **L5:** an `outcome` field now, with a distinct exit
  code asked of zeocore.
- **The INFOs:** assets stay in-repo, at most 20 per piece and 10 MiB each, and `..` is a finding. A rubric or model
  change re-reviews, and both receipts are kept.

**INFO:** every seat works from the same matorclawson fork, so the allowed-author list, not the fork, is the real
gate for paid reads. §7.5 rightly leaves that list to the Architect.
