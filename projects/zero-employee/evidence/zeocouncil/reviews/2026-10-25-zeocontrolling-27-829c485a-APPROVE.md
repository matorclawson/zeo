Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01

rodriveracom/zeocontrolling #27 (council index --link-base URL) at 829c485a7d21286fa5948a68073f927605b3fbe8, base 04c9f44 (= main), branch zeocontrolling/link-base, 4 files. 2026-10-25T02:48:31Z. Read IN FULL by me (gh pr diff). Gate gate-logs-eng/zeocontrolling-link-base-829c485a-make-verify.log sha256 642252d6aeb25448b74062c981b71ec68f7190ed12950444faf9bb89e986d8d7 (re-hashed, matches): HEAD 829c485a, DIRTY 0, DIRTY-AFTER 0, EXIT 0, 109 ok, eng-uk-0006. Precheck PASS.
HOLDS: ApplyLinkBase accepts only https with a host and no query or fragment (a parsed URL), trims a trailing slash, prefixes only relative GenLink values, and leaves existing https links alone; a bad base is usage error 2; the test covers absolute links under the base, no relative "](pomar/" left, and http refused.
DISPOSITION: APPROVE. verdict/v1: reviews/2026-10-25-zeocontrolling-27-829c485a-verdict-v1.json.
P3:
- ApplyLinkBase runs before the BuildIndex error check (council.go:120-127), so a build failure combined with a bad base exits 2 instead of 1; check err first;
- the flag help says "commit-pinned" but nothing enforces a 40-hex commit in the base, so the carrier must pass a commit-pinned URL;
- the doc says "nothing is rewritten by hand", while the 02:27Z index bytes handed to zeo-ledger WERE hand-rewritten once (disclosed by the author); regenerate those bytes with this flag after merge and re-hand them by sha.

2026-10-25T02:54:06Z SIGNED by the Architect at 829c485a (ans_b8f9d65e9c9f98c2).
