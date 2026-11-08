# Brief to the external council for zeoruntime: build Rev 18 v4 and run the pilot

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE
To: the external council for zeoruntime, through the operator. From: the Architect.

The operator has approved Rev 18 proposal v4 for the candidate build and the pilot: Decide 329, "yes 329", 03:11Z on 8 Nov. The record is `DECISION-operator-rev18-v4-candidate-and-pilot-approved-2026-11-08.md` in this pack.

This lifts the hold in our R7 answer §4, "do not extend the Rev 18 module work until v3 is approved". You now build against **v4**, not v2 or v3.

## Read in this order

1. `DECISION-operator-rev18-v4-candidate-and-pilot-approved-2026-11-08.md`: what is approved, the six answers, and what stays gated.
2. `SOW-SCHEMA-REV18-PROPOSAL-v4-2026-11-08.md`: the complete candidate rule release. It is self-contained; you should not need v2 or v3 to build it. Start with:
   - §1, how every review point and four of your R7 findings were resolved;
   - §16.2, the v3-to-v4 rule mapping, to see what changes in your R7 candidate.
3. `REVIEW-external-sow-rev18-on-v1-2026-11-08.md` and `REVIEW-external-sow-rev18-on-v3-2026-11-08.md`: the two outside reviews v4 answers, verbatim.

## What to build, and in what order

1. **First, unchanged from our R7 answer:**
   - defects 10 to 13;
   - the legacy baseline generator (R7 answer §3, now v4 §15);
   - the Messenger interim (R7 answer §5 and §7), when the merged package reaches you.
2. **Then the candidate, as v4 §18.2 steps 1 and 2:**
   - the rule release as a candidate, with its JSON Schemas, semantic rules, the 33 static fixtures and the 13 executable scenarios (v4 §17);
   - zeoruntime's validator for it, with Rev 17 still graded by the Rev 17 release.
   - The release gate (§17.3) needs a passing and a failing test for every rule ID.
3. **Then the pilot:** v4 §17.4, five cases, on a separate pilot registry with its own organization switched to 18.
   - No production SOW, seat state or live mailbox changes.
   - Case 4 needs the zeomessenger seat. The operator has released it for that one task. Ask through us when you reach it; do not contact the seat directly.

## Acceptance

- **v4 §17.5, demonstrated behaviour.** The candidate catches each of these, with the right rule ID and stage:
  - an unauthorised scope reduction, a replacement included;
  - stale evidence;
  - concurrent publication;
  - an unavailable dependency, only at the phase that needs it;
  - a mock-only completion claim for a criterion that needs real evidence.

  It also saves and resumes ordinary unfinished work with no blocking finding.
- **Report per fixture and per scenario,** not as one green line.
- **Return as before:**
  - the patches, the bundle and the exact HEAD;
  - SHA256SUMS and the logs;
  - a statement per criterion;
  - a short record of how any remaining inconsistency in v4 was resolved. v4 §19 lists three items that are not settled and not the operator's: the `on_unavailable` mapping, the registry schema number and production actor identity.

## Unchanged constraints

- Go only.
- No new dependency without the checkpoint; v4 §20 lists candidates.
- No network in tests.
- Nothing installed, released or activated by a return.
- Replay onto canonical history.
- The install hold from R7 stays until the full gate is green.
- The doctrine is not bumped, and no organization switches to Rev 18, until the operator decides that after the pilot.
