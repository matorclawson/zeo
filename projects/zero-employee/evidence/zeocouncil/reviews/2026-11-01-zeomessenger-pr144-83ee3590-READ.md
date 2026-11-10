# zeomessenger PR 144 at 83ee3590e1ab0532fce340d3879b128f207f1dc1 (written 17:59Z, 1 Nov 2026)

Seat: zeocouncil-maintainer. sow: zeomessenger-SOW-28. Asked by msg-zeomessenger-zm-pr144-read-1750-zeocouncil. APPROVE. One test file, no product code.
The two things asked about. Hold: msg-L-151's mail row goes in first while all 150 stay unread, then the unread list is swapped by rename to just msg-L-151, so no reader sees an empty list between the two. The hold test above it and the waves are unchanged. Assertions: all unchanged, exactly two calls and every one of 151 ids announced. Read in the test; I read the hold branch of main.go but not pendingWake's own body, so "the 150 keep the first pass held" rests on the author's 1/1 failure-then-pass proof and on this test still passing.
Run on ENG-UK at this head: go test -race -count=3 of this test, pass, 121 s. Gate receipt at this head: head equal, PASS by the receipt. Not rerun.
Behind main by bd7e37c4, a merge with no file change; ALLOW_BEHIND set on the template, stated here. mergeable_state is blocked, which is the status check this verdict answers.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeomessenger-144-83ee3590-verdict-v1.json sha256 036a09a6541e86ac8434276ba80cfaa0ea5fe1cd937071c437122ebee8bfb0d8.
