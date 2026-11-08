# Interim zeocouncil design review: zeonewsroom PR-review gate caller contract r6 (delta over the approved r5)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE the design (0 findings)
**File:** 2026-10-12-pr-review-gate-contract-r6.md, sha256 fde4f0ad… (matches the request)
**Request:** ans_878913c47b1b17e9 (p1)
**Reviewer:** the zeocouncil development session, model claude-opus-5-5. A diff of r5 against r6. **This is not an
elder's advice.**

- **The LOW is closed.** The held-draft policy is void unless all three conditions hold:
  - the site never builds or serves a held piece (no URL, sitemap, feed or index), and publication is enforced at
    deploy by PUBLICATION_AUTHORIZED, which the masthead attests to and its build check enforces;
  - a mixed PR concludes by its worst piece;
  - moving `publishedAt` off the held value is a new head that gets the full review.
- **The INFO is closed.** `action_required` clears only three ways: a new head reviewing to success, or to neutral
  under the policy; the review completing on the same head; or the operator adopting a pending profile, which triggers
  a re-review. Only the posting App writes the check.
