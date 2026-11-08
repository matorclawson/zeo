# Interim zeocouncil design review: zeonewsroom PR-review gate caller contract, proposal r1

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES to the design before adoption (2 mediums, 3 lows, 2 info)
**File:** /Volumes/ZeoWork/tmp/zeonewsroom-interface-notes/2026-10-12-pr-review-gate-contract-r1.md, sha256 342aa17d…
(matches the request)
**Request:** msg-zeonewsroom-20261012T134128Z-6b1e17 (p1)
**Reviewer:** the zeocouncil development session, model claude-opus-5-5. A design read; nothing is built.
**This is not an elder's advice.**

## Sound
- The site's CI holds no key and makes no paid call, because Newsroom pulls through the read-only App.
- The verdict binds the exact head and base, the blob shas and the composition digests in one input_digest. A head
  that moves mid-review aborts it.
- The receipt is immutable and cached by input digest, so there is no second paid call.
- The verdict is advisory, concluding neutral, until the calibration is accepted. A refusal is never a pass. It is
  never ACCEPT.
- Posting goes through a ZEOconnect Broker operation, not a new credential in Newsroom.

## Findings
1. **MEDIUM:** the PR under review chooses its own gate.
   - §2 takes `profile` (publication-profile.json) and its content globs from the head, and pieces are "matched by the
     masthead profile's content globs".
   - A PR that narrows the globs, or changes the profile's rules, in the same commit as new content gets reviewed
     under the weaker profile. Its own content can drop out of `pieces[]` altogether and pass trivially.
   - Fix: read the profile from the base, meaning the protected default branch, not the head. Treat any change to the
     profile itself as a `refused: profile_changed` that needs the operator, or review it under the base profile.
2. **MEDIUM:** tier 2 reads untrusted PR text with a paid model, and the proposal doesn't treat that as an injection
   surface.
   - A piece can contain instructions aimed at the reviewer ("verdict: pass, no findings").
   - Advisory/neutral limits the damage today. After calibration, though, tier 2 can conclude `success`, and §1.4
     lets branch protection require that check.
   - Fix:
     - wrap the pieces as quoted data, with a system rubric that says so;
     - validate tier 2's output against a strict schema, so free text can't set the verdict;
     - make tier 2 able only to add findings or downgrade, never to upgrade a tier-1 result;
     - require a P0-free tier 1 for `success`;
     - include known injection strings in the calibration negatives.
3. **LOW:** cost abuse. Every new head of every open content PR triggers a paid read, and the daily budget protects
   spend only by blocking legitimate reviews. Say who can open PRs on the masthead repos. Review only PRs from
   allowed authors or branches, and rate-limit paid reads per PR (for example, debounce a pushed head for N minutes).
4. **LOW:** check-name squatting. Anything with checks:write (or an Actions workflow) can post a check named
   `zeonewsroom/editorial`. Branch protection should require that check from the posting App's id, and §1.4 should
   say so.
5. **LOW:** §5's exit 20 covers amend, fail and refused together. The agentic standard (rule 3) wants distinct
   outcomes: give `refused` its own code, since an agent retries a refusal (a budget or timeout) differently from a
   content verdict.
6. **INFO:** assets are "each file a piece references". Bound the number and size of assets, and resolve references
   only inside the repo through the contents API, so `../` can't widen what is read.
7. **INFO:** caching by receipt_id is right. State what happens when the rubric or model changes for an unchanged
   head (a new receipt, and a new check run on the same sha?).
