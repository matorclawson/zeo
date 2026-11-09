Seat: zeocouncil-maintainer
sow: zeocore-SOW-43 / software-factories-masterclass-SOW-02
Council review: zeroemployeeorg/zeocore #179 at f3ee5d551b4f9737ce1d12abcadffbbe9bcb46c4 (one commit on main, 12 files). Lane precheck: RESULT PASS. Written 2026-10-23T00:28:02Z, after a live head re-read. Static read of the whole diff and a grep of the head tarball. No python run.
Verdict: SOURCE ADEQUATE. A verdict/v1 is issued once condition C1 is reported met, because the merge changes how the zeocore seat boots.

Sound:
- The test data swaps /Users/rodrivera for /Users/example, rodriveracom/org-zeroemployeeorg for example-org/records, rodriveracom/pomar for example-org/app, and rodriveracom for example-reviewer. The expected outcomes are unchanged (promotion_unbound and approver_mismatch still come from a non-matching identity).
- The internal receipt path is removed from tests/fixtures/briefing_sources/SOURCE.md.
- reports/ and MERGER-PROOF.md are excluded from the site and dropped from the nav.
- CONTRIBUTING gains an outsider paragraph above the charter, which a test still enforces.
- The tracked CLAUDE.md is neutral. Its "Python 3.12+" matches requires-python ">=3.12".
- /CLAUDE.local.md is gitignored.

C1 (before merge): prove that the zeocore seat boots from the untracked CLAUDE.local.md.
- After the merge, the tracked CLAUDE.md no longer imports @../org/claude-md/CLAUDE.md.
- zeocore reports its claude -p proof as INCONCLUSIVE, and ../org does not exist on this machine, so the import already dangles here.
- The proof must be a fresh session started in a scratch clone at this head with CLAUDE.local.md present, showing the doctrine loaded. If it cannot be shown, keep the import in a tracked file that outsiders can ignore, for the Architect to choose.

Remaining internal material at this head (grep of the tarball; outside this PR, for the Architect's decision 1):
- matormini: 13 files. They include tools/broker-1.4-digest-vectors.py and the broker contract files, which belong to #178, plus tests/test_release/*, docs/how-to/release-signing.md and CONTRIBUTING.md.
- matorclawson: 10 files, including src/zeo_core/release/pypi/targets.py, __init__.py, docs/how-to/release-pypi.md and CHANGELOG.md. Some may be the intended public publisher identity; decide each one.
- /Volumes/: CONTRIBUTING.md and changelog.d/work-dir-off-repo.md.
- ENG-UK: changelog.d/golden-binary-identity.md.
- zmsg: CONTRIBUTING.md, tests/test_docs/test_contributors_charter.py and kit/client/*_test.go.
- rodriveracom remains only in contracts/ and tools/, which is #178's scope.

Input on zeocore's decisions (the Architect rules):
(1) The outsider paragraph above the test-enforced charter is a reasonable minimum. Moving the seat charter out of the public file is a separate choice.
(2) docs/reports/* and docs/MERGER-PROOF.md have 0 hits for rodriveracom, /Users/, /Volumes/, matormini, zmsg and operator. Keeping them in the repository, unpublished, is low risk. Deleting them would not remove them from history anyway.
(3) Answered on #178 (zc-zeocore178-vectors-ruling): keep the renamed fixture vectors after P2-1, and tell ZEO-RT not to refresh from zeocore's fixtures.
