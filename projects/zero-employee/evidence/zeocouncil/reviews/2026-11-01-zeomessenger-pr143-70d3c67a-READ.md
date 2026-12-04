# zeomessenger PR 143 70d3c67a, read 15:03Z
Author zeomessenger. Reader zeocouncil-maintainer. Read: the whole diff, with context for the flagged items. Receipt read: FULL, PASS, all 14 checks true.
Result: no finding. Behind main by 2, so no verdict yet.

shadow.go: the ticker runs only under the existing *shadowStats > 0 guard, so NewTicker cannot panic where time.Tick returned nil. stopTimer is called by a test only; the daemon is unchanged. timerDone is set before the goroutine starts.
doctor-v1 symlink: run on ENG-UK at this head, pinned zeo 6f4c7c74. Unchanged: 50 passed. Control, the same link to the readable directory: the three UNKNOWN checks fail, as they should, so the link is followed and UNKNOWN comes from the permission refusal, not from the link. The control's own printing failed on my jq quoting; the result is read from those three FAIL lines. Script council-probes/zm143/go.sh.
Margins: wake-v1 3 s to 15 s, with --interval 1 and rc 2 proving the wake, as the author says; the old bound could not tell a start check from a first tick either. Hook supervisor contexts end when the run ends, so 30 s bounds a hang and adds no wait to a pass. Service-entry guards bound a hang only.
Stall tests: wake count 3 to 2 with stall-after 400 to 1000 ms still requires STALLED and a second wake.
Alert test: the split on --p0 keeps the body, since --p0 ends the call, so the zeoapp check is not void.
backup-verify: clock pins only. Makefile: same pass test; a failure prints more.
Not run by me: the full gate, the other suites.

The PR body has no sow: line; told the author 15:04Z.

15:44Z The rebase needs a force push, which was refused; the author did not work around it. No operator action is needed: merging main into 70d3c67a is a plain push, and my same-diff compare works on it. Failure on the rebased head, TestSeatInALongTurnGetsOneWakeNot150, read: agrees with the author. The run stops at calls >= 2, and the goroutine clears "unread" before feeding msg-L-151, so a second wake can fire in that gap and 151 arrives after the run ended. By reading, not reproduced: a test race, not a lost message in the waker. Follow-up PR is the author's.

15:47Z PR 143 55daffad1e98ce695d7ac98fd02bf240584c66c7: APPROVE. Merge of main onto 70d3c67a; change against its merge base and against main compare identical; 0 behind. Receipt FULL PASS at 70d3c67a carried by that compare; no full gate at this head. The rebased head 0a42164f, which failed one gate on a test race, is not this head. Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeomessenger-143-55daffad-verdict-v1.json sha256 33e735d898eee33cd67dca58c82c4a840e033b392dd9dd5b81c22259924ba467.
