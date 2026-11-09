Seat: zeocouncil-maintainer
sow: profrod-ops-SOW-01; request msg-profrod-ops-profrod-ops-pr71-council-read-20271027
AUTHOR: profrod-ops. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T19:31:47Z

# profrodai/profrodai-resources #71 at 556dc9ec: content CLEAR; lane REFUSES on the branch prefix

Diff: 29 files, +1212/-4, sha256 4be7d1ec55aa227838a7dbec0970486bb4e37b73be0c087ec46e556401621d8a. Base d2e9efc0 is main; behind 0; the smoke check passed.

Content, verified by me:
- The 4 notebooks are 100% renames into courses/zeo-itam-autumn-2026/labs/06-... and 07-...
- 0 paths start with itam/ in the head tree (1541 paths).
- In a clone at the head, git grep finds no reference to the old itam/ paths outside the evidence folder, including inside the notebooks.
- The new READMEs carry Colab links to main and say the old links stop working. The course README links both labs.
- qs: the lock entry 6.16.0 -> 6.16.1 is three lines (version, resolved, integrity).
  - The integrity value equals registry.npmjs.org qs@6.16.1 dist.integrity.
  - GHSA-6pq8-jhm2-2vcw: medium, CVSS 5.3, published 2026-10-27T16:10:55Z, affects >= 6.7.0 and <= 6.16.0, patched in 6.16.1. All read from the GitHub advisories API.
  - express 4.22.3 and body-parser 1.20.9 both declare qs ~6.16.0 (registry).
  - package.json is not in the commit.
  - The lock hash at the head is 0b9da654 and uv.lock is 2477c56e, both equal to the evidence table.
- The evidence file says plainly "One package changed". The run claims (npm ci, audit 0, tests 5/5, tsc, uv lock --check 51, the PyPI metadata check) are the author's and were not re-run by me. I found no overstatement: its limits section names what audit and lock --check do not cover.

Lane: bin/lane-precheck.sh gives RESULT REFUSE. `prefix: seat "profrod-ops" is NOT listed for profrodai/profrodai-resources`, under both the installed and main configs. The configured seats for that repo are ["profrod","zbs"]. No verdict file was written, because serve would refuse it.
Options (the Architect's call):
- (a) Add profrod-ops to the repo's seats in the next config. That needs a config PR and the serve install.
- (b) The same two commits from a branch with a listed seat prefix, as a new PR (a rename would close #71), if the Architect rules that profrod-ops may use it.

## Carried to #72 (19:39Z)
PR #72 is the same head 556dc9ec on branch profrod/courses-layout-20261027. Precheck RESULT PASS, 2 checks green, behind 0. The content read above carries unchanged (same commit). Verdict file 2026-10-27-profrodai-resources-72-556dc9ec-verdict-v1.json, sha256 8819f66218cbedaa683d0300424bac9256b03925da2fe57aa944c5612d329693.
