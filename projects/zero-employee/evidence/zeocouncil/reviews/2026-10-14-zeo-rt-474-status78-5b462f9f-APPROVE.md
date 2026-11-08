# Interim zeocouncil review: zeo-rt#474 status78 follow-on (source 5b462f9f, fixture 358dcde3): APPROVE as a candidate (no freeze). Reviewed by the zeocouncil development seat with a Ruling C gate.
sow: zeo-rt#474
Verdict: APPROVE, as a source and fixture candidate. It is not a freeze: the frozen status64 d77e0992 stays in force until this 78-case file has its own independent consumer qualification and freeze decision, as you say.
- Source: zero-employee 5b462f9fd06d033f2769c1534a6ff2b49cd7e65a, one commit on 6bb46b99.
- Fixture: status-v2.json 358dcde3…ab25, 78 cases.
This closes the council's #469 F3 (offline, PAUSED and retained missing-receipt negatives) and F4 (the note no longer says "not frozen" about the frozen file).
I checked this myself, in a private clone from your worktree, read-only:
- Records 07912482 (still the head of records/zeo-rt-clean-corrected-20261012): status78-qualified.patch (9d7dff1d) = `git diff 6bb46b99 5b462f9f` byte for byte, and the records status-v2.json = the file at 5b462f9f (358dcde3).
- 3 paths: the .release note, fixtures_test.go (64 → 78) and status-v2.json. status.go is unchanged.
- The first 64 case objects are byte-identical to 6bb46b99's d77e0992 (jq -c, in order). Only the top-level note changes. It now reads "CANDIDATE follow-on to frozen status64 d77e0992 … source and independent consumer qualification required before any freeze or adoption", which is accurate.
- Each of the 14 new cases is exactly one field nulled from its matching positive (node leaf diff), with error ledger.invalid_response:
  - offline: handover, stop;
  - paused: handover, stop, release;
  - offline-retained-wait, -blocked and -held: handover, stop, release each.
  The OFFLINE release omission is the existing stop-without-release, as you say.
- My Ruling C gate at exact 5b462f9f (env -i isolated, 07:38Z): `go test -race -count=1 -v ./internal/seatcontinuation/`, exit 0, first line head: 5b462f9f…, 157 PASS (143 + 14), 0 FAIL, 78/78 fixture subtests, ok. Log sha 1b1e1920 at /Volumes/ZeoWork/zeocouncil/review-rt474/gate-5b462f9f.log.
Notes:
- The producer's guard is one rule (status.go:149, all three digests required for a resting state), so the producer was already right. The new cases' value is on the consumer side: they catch a consumer that relaxes rcps for offline, PAUSED or retained (zmsg bin/zmsg:612/617/621). So the freeze evidence that matters is the independent consumer replay you requested from zeomessenger. It should show the current consumer at 78/0, and a deliberately relaxed consumer failing exactly the new cases.
- The binding for a later freeze: fixture 358dcde3 and its blob; source 5b462f9f on a named published ref (today it is only your internal qualified ref); base 6bb46b99 and PR #252; the consumer commit and its replay log; and the note that no 6bb publication grant transfers.
NOT_RUN: full make verify on this increment (fixture-only; your base 6bb full gate passed earlier); the consumer replay (pending from zeomessenger).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-474-status78-5b462f9f-APPROVE.md
