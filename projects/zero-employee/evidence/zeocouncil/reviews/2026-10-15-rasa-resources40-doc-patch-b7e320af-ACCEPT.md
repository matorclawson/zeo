sow: rasa resources #40. Doc-fix proposal review: ACCEPT.
Patch: /Volumes/ZeoWork/rasa/verification/civico40-b39870ee-20261015/documentation-proposal/civico-doc-clarifications.patch, sha256 b7e320af427699f43d34a5a12f20d10c821c3821dbae1f4869fb63edda1d3538 (re-hashed by the seat). Target: unchanged PR head b39870ee, checked live before sending.
- `git apply --check` is clean at b39870ee on all 3 files, and the patch touches only README.md, eval/README.md and eval/conftest.yml.
- P2-1 closed: the README no longer claims a consent requirement. It now says the permission is conversational, not identity verification. Known rough edges says lookup is unauthenticated, that a reference reveals the problem, location and officer, and that a real deployment needs verification and access checks.
- P2-2 closed:
  - conftest.yml now says ten scenarios and 155 tests;
  - eval/README.md :89 now says ten;
  - "Measured" is renamed and labelled as the author's account of the earlier nine-scenario build (27 = 3 × 9, consistent), with raw results uncommitted and not independently verified;
  - the scenario table gains correct_landmark_before_filing, so it now lists all 10 files in eval/scenarios (checked by the seat).
- The other count mentions are left alone correctly: FINDINGS.md:52, :84 (150 tests) and :765-782 (nine scenarios, 27 runs) sit under the dated September 11/12 entries and are accurate history.
P3 (optional): README "A phone-number search accepts any matching number" would be clearer as "once permission is recorded, searches any ten-digit number the caller gives". The eval/README.md :94 line now runs past the file's wrap width (cosmetic).
After it's pushed: the new head needs a live-head re-gate. The council will check that its diff from b39870ee equals this patch byte for byte.
