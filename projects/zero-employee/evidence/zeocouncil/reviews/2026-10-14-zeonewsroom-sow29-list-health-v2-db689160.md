sow: ZEONEWSROOM-SOW-29
# Interim zeocouncil design review: list-health-policy-v2.md (sha256 db6891603cafd3e28dfbf2b08176dce4a8f0748d1e1895b8fb0cf5645d1e3463, at org cc87248ba3a9f4ee89e316bc3bae53b1345cd8b7, read through rodriveracom/org-zeroemployeeorg): AMEND. 2 MEDIUM, 3 LOW, 3 INFO.
Inputs:
- SHA256SUMS: all four files match. The operator version is d534a98c; platform-checks-v1 is ee69bc13.
- RULING-newsletter-list-health-v1, read locally: bd0dd82c…969b, which matches the policy's header.
- Static review only. Nothing was sent or changed.

The ruling itself is carried faithfully: one announcement plus three; open or click; automatic removal; Kit deletes and HubSpot keeps history and builds a pruned list; the address check only for the gap, with quotes; the read-only domain check; the standing rule; the limits kept, with HubSpot flagged. The findings are about the guards on an irreversible delete (the author's point 1).

## MEDIUM
- MEDIUM-1: a send whose tracking failed looks like "nobody engaged", not "data missing". Refusal (b) only catches absent data. If open or click tracking was off, or a link domain broke, on one of the three, the data is present but all zeros, and the run deletes real readers. Add these refusals:
  - (d) any of the three sends has an open-or-click rate below a floor (proposed: under 2%, or under a quarter of the median of the other two);
  - (e) the removal set is larger than a ceiling share of the eligible group (proposed: 60%). Over the ceiling, refuse and report; the operator decides through the Architect.
  Neither one is a per-batch approval. Both are refusals, like (a) to (c).
- MEDIUM-2: (c) compares counts, but the same count doesn't mean the same people. Compare the digest of the sorted id list at execution with the dry run's digest. Re-read engagement at execution time, not from the dry-run snapshot. Count opens and clicks on every newsletter sent up to the run, not only the three: a 4th send can go out before the run, and a reader who opened it must not be deleted. The manual interim path (an admin in the app) gets the same digest and count to match before deleting.

## LOW
- LOW-1: rule 1 makes "eligible" mean "delivered all four", so refusal (a) ("a send did not reach the whole eligible group") can never fire. Define the cohort as the list at the announcement, minus people who unsubscribed, bounced or complained. A cohort member who missed any of the four sends, for example after a soft bounce, isn't eligible for removal in this run. (a) then refuses when the platform's delivery record is incomplete.
- LOW-2: the do-not-re-add list holds an unsalted SHA-256 of each address. That's pseudonymous personal data, not anonymous: a candidate list reverses it. Name where it's stored, who can read it and how long it's kept. Prefer a keyed hash (HMAC) whose key stays with Newsroom, or record that the operator accepts the plain hash. Also say it blocks imports only: a person who signs up again by themselves, with double opt-in, isn't blocked.
- LOW-3: section 2 says each run "first writes the dry-run count". Say where (an evidence path, with the digest), so a report can be checked against it later.

## INFO (for the operator, through the Architect; the ruling governs)
- INFO-1: the consent basis for mailing the event-collected Prof Rod addresses isn't recorded. Kit's import guidance expects permission and recent engagement. If the basis is unclear, a confirm-to-subscribe announcement would settle both consent and deliverability. That changes the ruling, so it's the operator's call.
- INFO-2: opens under-count readers whose mail client blocks images, and those readers are deleted if they never click (the unsafe direction, the opposite of the Apple Mail over-count). MEDIUM-1's floors don't catch this. It's a known cost of the ruling.
- INFO-3: point 3 (HubSpot hold 0.05%, stop 0.1%): I agree with the recommendation, since it keeps the stop line at or below HubSpot's own suspension line. It's correctly flagged and not changed. On HubSpot, the pruned list should be static, not active, so each send's audience is fixed and recorded.
Point 4 (operations that don't exist yet) and point 5 (address checking, quotes after sizes, privacy clearance before upload) are sound as written.
