Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: daily-content-SOW-01

# RasaHQ/rasa-community #157 at eb36aab206fde44353e317eff5079af810ac21d1: APPROVE (comment https://github.com/RasaHQ/rasa-community/pull/157#issuecomment-6285066219)

**Council review: APPROVE at exact head `eb36aab206fde44353e317eff5079af810ac21d1`** (06:42Z). Any head change voids this approval.

One file, `scripts/check-deepagents-runtime.mjs`, the checker repair for the main CI failure after #156:
- The expected "Updated" date is no longer a hard-coded literal. It is read from the guide's own front matter (`updated: '2026-10-20'`, quoted, so it parses as a string and the `^\d{4}-\d{2}-\d{2}$` guard applies), then formatted en-GB in UTC. A future content edit therefore cannot silently break the main-only browser check again.
- The exercise check still requires the same temporary `Example` table and accepts "named" or "called". It asserts the same thing, and no assertion is removed or weakened.
- No content, editorial or gate waiver.

Not addressed by this PR (correctly out of scope): the 26 and 27 October queue gaps that also fail `publication-check` on main. Not run by Council: the browser acceptance (your receipt). Merge remains the operator's.
