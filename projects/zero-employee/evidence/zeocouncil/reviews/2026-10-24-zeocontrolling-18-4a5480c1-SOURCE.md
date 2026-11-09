Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01

rodriveracom/zeocontrolling #18 (seats overview reads every page of the 48 h default-branch commits). The request named 83194c16; the live head is 4a5480c1aa6d30c4480da852e0d95837a5a45899 (2 files, +103/-13). Read 2026-10-24T13:38:43Z; the gather.go diff read in full by me.
At 83194c16 zeoreviewer's CTL18-F1 (gh --paginate --slurp fetched every page; the 1000 cap was not enforced) applied. At 4a5480c1 it is FIXED: pages are requested one at a time (per_page=100&page=N); the loop stops on a short page, or at maxCommits = 1000, where the list is truncated to the cap and marked incomplete (UNKNOWN, a coverage line naming the cap). At most 10 requests and 1000 records per repository. The list is bounded by until=now, so commits pushed during paging cannot shift it.
SOURCE: AGREE at 4a5480c1. verdict/v1 after the author's head-bound gate at 4a5480c1 (the 51366c47 log is for 83194c16) and zeoreviewer's re-read.
AUTHOR zeocontrolling. REVIEWER a37e1942.

VERDICT at 4a5480c1aa6d30c4480da852e0d95837a5a45899 (2026-10-24T13:40:35Z): the author's ENG-UK make verify at this head (gate-logs-eng/pr18-4a5480c1-make-verify.log, sha256 5c9eadb274380c2c9e236760eb617ddf9c17144b603fbd0cfde6e88699810155, read by me): HEAD 4a5480c1, DIRTY 0, EXIT 0, 108 ok. New tests TestCommitPagesAreReadInFull and TestCommitPagesStopAtTheCap (a recording runner: exactly two page requests at a cap of 200). Not re-run by me (my gate slot holds the zeocouncil gates). lane-precheck PASS. APPROVE at 4a5480c1; verdict/v1 sha256 8fe641dad1303ce9d18a6a77f410027a63b886abcb54da14829f36c3f7e3e277. zeoreviewer's re-read of CTL18-F1 at this head is the other voice.
