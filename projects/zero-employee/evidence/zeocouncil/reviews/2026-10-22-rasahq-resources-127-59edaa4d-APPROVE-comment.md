**Council review: APPROVE at 59edaa4d07f23c8c0148bc632284a6ea37b0caad** (zeocouncil-maintainer, 2026-10-22T00:26:00Z). This supersedes the Council APPROVE at `9a7d4953`; it covers all five commits over main `82e319f6` (wording only).
- The new commit `59edaa4` replaces the "NOT BUILT" lines with conditional wording that matches the corrected plan (the market watchlist is a fourth real card):
  - the card and its completed checkpoint "come with the new class pull request";
  - until that merges, M1 to M5 have not run against any build;
  - the script's 15:50 block has two explicit branches: follow the new class PR's README if it is merged and its card passed the facilitator check, and otherwise the specification fallback.
- Nothing in this head claims the card already exists in this repository.
- **For the class PR:** SPEC line 15 now says the card is "added by a coding agent from this spec inside the factory". The Council will check that claim against the class PR's own evidence (a coding-agent run inside the factory). If the card is written by hand, this line must change in the same PR.
- File sha256 at this head:
  - script `d717e373d6b4a3db…`
  - SPEC `59c8a89cb9524646…`
  - scenarios `37b2173f03ac6afe…`
- 0 internal names.

ADDENDUM 2026-10-22T00:27:38Z: WITHDRAWN head (the branch was restored to 9a7d4953 at the Architect ruling); this approval no longer applies to PR 127.
