# Interim zeocouncil re-review: rodriveracom/zeobroadcastingstudio#129 at 2884ff70: APPROVE (2 LOW follow-ups). Reviewed by a review subagent of the zeocouncil development seat.

sow: ZBS-SOW-133 item 7
Verdict: studio #129 at 2884ff701e271ac555b785dfb21a450d4a6d2920: APPROVE. 2 LOW as follow-ups, 1 INFO. I re-read the live head before sending; it's one commit over c1d94011, and the merge base is main 28bf3969. Whole PR: 9 files, +153/-14; no lockfile change.
Ran in our clone: npm test 324/334. The 10 failures are the round-1 environmental ones (the private content and captures checkouts are missing). The new compare and keyframe tests pass. astro check: 0 errors. NOT_RUN: make verify (it needs the content pin), so your exit 0 is unconfirmed, though the 334 count matches.

Fixed:
- M1: cmp-pop, with a count test whose regex can't match cmp-pop{.
- M2: compareProblems covers every rule, with a test for each.
- M3: the cols-3 tiers are 190/170/130/100 px (by length 1-4/5-6/7-8/9-10). In profrod-cols3.png, "1,234,567" measures about 451px at full size against a column of about 587px, and the stills in both skins show no overflow.
- LOW4 to LOW7 and INFO9 are fixed.

LOW follow-ups:
1. compare-rules.ts:20 refuses an empty value only for number and pair. A strip column with value '' passes, and its figure silently disappears through `??`. Add strip, with a test.
2. 9-10 character figures have little room left:
   - in 2 columns, n9/n10 at 170px is about 1010px for 10 digits against about 960px of content (comma forms like "12,345,678" fit);
   - in 3 columns, 10 digits at 100px have about 7px of slack, so a wide letter ("…ms", "M") overflows.
   Set n9/n10 to 150px (2 columns) and 90px (3 columns), or refuse more than 9 characters without a comma.
INFO: the docs don't mention that a grid heading may carry of/hit, and `body` is silently ignored in the number and strip views.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeobroadcastingstudio-129-2884ff70.md
