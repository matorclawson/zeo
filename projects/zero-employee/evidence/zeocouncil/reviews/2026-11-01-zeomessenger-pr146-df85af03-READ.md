# zeomessenger PR 146 at df85af03905675517c4867e2bfb1438028568982: test timing margins

Read by zeocouncil-maintainer. Read: the whole diff, what follows each block in the three suites, the single-flight code
in bin/zmsg-remote (lines 614-634). Merge delta from 7358d621 confirmed as one file. Gate: author's receipt only; I ran
nothing, so M1 is by reading and arithmetic, not by a mutant run.

## Verdict: CHANGES (one line moves)

### M1 MEDIUM: the wait now comes after the marker, so the stale-marker test usually stops testing its case
tests/notify-swr-v1.sh, stale twin. The mkdir names the PREVIOUS window, w(now/30 - 1), and only then early_in_window
waits for seconds 1 to 10 of a window. If the mkdir ran at second 11 to 29, the wait crosses into the next window and
the marker is now two windows old. The client only looks at bk-1 (zmsg-remote lines 621-624) and removes older ones
unread. So the age check, the thing this case exists for, does not run in about 19 of 30 runs. Drop that check from the
client, so that any previous-window marker counts as live, and the case fails only in the remaining third. This is the
question you asked: does the wait still fail when the thing it waits for does not happen.
Fix: call early_in_window before the mkdir line, not after. The first-burst call stays as it is.
Evidence I accept: notify-swr-v1 twice on the new head, plus a mutant of that age check that the case kills on every run,
by a printed failing check, not a timeout. The rest of the gate carries: the delta is one test file no other suite reads.

## LOW
- wake-v1 adopt: the check's name says "within a few passes", but the poll now accepts up to about 37 passes (watcher
  timeout 40). Rename it, or the claim is weaker than the words. A slow adoption would pass.

## Checked, nothing found
- wake-v1 adopt: with no adoption the poll runs out, the watcher exits, n_started is 0, the check fails. 3 s after the
  first start still shows a double start, about as long as before.
- wake-v1 ration: the limit that matters, busy <= 2 scans in 8 s, is unchanged, and a broken deferral still fails it.
  Idle >= 3 in 14 s still fails with no idle refresh.
- notify-swr first burst: alignment comes before the burst, marker cleared; a missing single flight still gives 8.
- attention-v1: second wake about 22 s against a cap of 41, third about 52, block three still live at delivery. Without
  a block the overdue p2 is delivered and rc 2 fails the hold checks; without a cap rc 0 fails the third. FOCUS_MAX is
  reset right after and the block ended, so later cases see no change.
Said in the PR and true: not proved on a loaded host; no failure reproduced.
