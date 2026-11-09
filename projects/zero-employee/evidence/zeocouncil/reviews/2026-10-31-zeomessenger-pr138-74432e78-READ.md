# zeomessenger PR 138 at 74432e78: read

Head 74432e783a80cd72d437f43c5de46a92d0476a6b, 0 behind, precheck PASS, 3 files. AUTHOR: zeomessenger. REVIEWER: zeocouncil-maintainer, session a37e1942. Single reader.
Gate: read RECEIPT.json at this head and tree: all 14 checks true. Read: the whole diff, the wake loop, coalesce.go, failing in outage.go, and the client's RateLimitSnapshot at rust-v0.164.0.
Ran: three probes of my own at this head on ENG-UK, light run, 14:49Z, calling stalledWake and readTurnState with the PR's own test helpers. Scratch /Users/rodbot/zeo/seat-gates/zeocouncil/p138. Not part of the PR.

Result: CHANGES. The check catches the outage it was built for, but it also raises false outages on busy seats. Those are the p0s the BUSY branch exists to prevent.

## M1: a seat in a long turn counts as stalled

codex queue accepts a wake during a running turn; that is what the queue is. No task_started follows until the turn ends. stalledWake looks only for task_started after the wake, so any turn running past -stall-after with a wake queued reads as not started.
Probe: turn started a minute before the wake, token counts written 5 and 9 minutes after it, credits fine. At 11 minutes:
  STALLED: a wake queued 11m0s ago in thread th1 started no turn (queue accepted, session not running)
That text is false: the session is running. failing is called each pass, and -alert-after is 5 minutes, so with the defaults a seat in a 15-minute turn with mail waiting raises a p0 to the Architect. Long turns are ordinary here: gates alone run for half an hour. The 22 Oct comment in this file records three false p0s in one night for this class.

## M2: a delivered wake turns into a stall when the tail scrolls

last is never marked delivered, so the same wake is judged again on every pass, and the answer depends on task_started still being in the last 1 MiB. stall.go assumes "a turn that started after a wake queued minutes ago is at the end of the file". That holds only for a short turn. TestOnlyTheTailIsReadAndAHugeLineIsSkipped pins the behaviour.
Probe: turn started 5 s after the wake, then more than 1 MiB written. Same STALLED text. Here the wake was delivered, and the seat stays "not served" for as long as no new turn starts, even when it has finished and is properly idle.

## Fix for both

A session that has written to its rollout since the wake is running, not stalled. Your own finding is that a refused turn writes nothing, so that is the evidence. Either rollout mtime or size since the wake, or any event timestamp after the wake in the tail; confirm on real rollouts that queueing itself writes nothing, or the test proves nothing. And latch delivery: once a turn is seen for a wake, stop judging that wake. Add both probes as tests, plus a tail read that begins after the wake and finds no start, which is unknown and not a stall.

## SHOULD

S1, PROVIDER-OUT may be the wrong word, and that word drives decisions. It rests on has_credits=false from the newest token_count. Two problems:
- That reading can be hours old, since a refused turn writes nothing. Probe: a reading 7 hours before the wake still gives "the account has no credits".
- I have not established that has_credits=false means refused. CreditsSnapshot is separate from the primary and secondary windows, which the check does not read, and a plan can have windows left and no purchased credits. Check rollouts from a healthy day. If has_credits is false there too, this label would call a hung seat a provider outage, on the morning someone is deciding about credits.
Print the reading's age and used_percent of both windows, and reserve PROVIDER-OUT for a reached limit, spend control or a full window. The rest is STALLED, with the reading shown.
S2, the stall clock can restart. Stall is computed once at the top of the pass, and the watch then blocks. New mail arriving after the wake is due, or any p0, makes pendingWake false; if stall is still "", last.at becomes now. So a dead seat's clock restarts and the alert is late. -coalesce-max and -stall-after are both 10 minutes, so this edge is reached in ordinary use. By reading, not run. Keep the oldest wake not yet seen to start.
S3, an unreadable rollout leaves stall "" and ok() then calls served, which can close an open outage on no evidence. Not a stall is right; served is not. Hold the state as it was.

## Sound

Only the named fields are read, and no message text; a message containing "task_started" still fails the event-type check. Unknown limit text is sanitized. A stalled seat does not flap in the run-level test. -stall-after 0 turns it off. No row, no watch, so operator-app raises nothing. The stated limit on rate_limit_reached_type is honest.

## Not checked

Real rollouts; a live waker; whether Claude seats need anything like this. Code changes, so the new head needs a new gate.

## Round 2, 5d989ed415329fb4a2fbca5290364d52ff4eebbd, read 15:02Z. Ungated, as the author says; no verdict.

Delta read in full. M1, M2 and S1-S3 closed by read: delivery is now the file's modification time after the wake; PROVIDER-OUT requires a reached limit, a spend control, or no credits with no window left; the oldest unanswered wake keeps its clock; an unreadable rollout holds state. The author's disclosure that the hold flag alone is untested stands. I did not run this head.

Independent checks on real rollouts, this Mac, timestamps and event type names only, no message text:
- Does queueing write? Asked by the author. 16 of the largest rollouts active in the last two days, window 08:40Z to 13:30Z today: 12 have no line at all, 4 have one or two short task_started to task_complete blocks. I have no per-seat wake counts, but mail reached many of these seats in that window, so queueing does not appear to write per wake. Supports the rule.
- My own worry, a running turn that stays silent for over 10 minutes, so mtime calls it stalled. 10 of those rollouts since 27 Oct: 15 silences over 10 minutes inside an open turn, longest 2393 s. All but one fall on 28 Oct between about 15:18Z and 15:53Z, across seats together, which looks like one shared stall, not long tool calls. So this is rare, and a seat silent that long with mail waiting is worth an alert. I do not raise it as a finding. It does mean "session not running" can overstate.

SHOULD, cheap now, before the queued gate:
S4: "(queue accepted, session not running)" states what mtime cannot show. Say "no write seen since the wake".
S5: Secondary is parsed and never read. A window full in secondary with primary below 100 reads as STALLED. Either count it or drop the field.

## Round 3, d3cbe106, delta read, finished at the time in the records log

Delta from 5d989ed read in full: stall.go +3 -2, stall_test.go +5. S4 closed, the text now says "no write seen since the wake". S5 closed, a full secondary window with no credits now counts as out, and a test covers it. Cause text still prints only the primary window's percent, so a secondary-full line reads "primary window 9%" beside "no plan window left". Cosmetic, no change asked. Gate receipt read, all checks true at this head, not rerun; its statement that the mutants die is the author's. Rounds 1 and 2 stand for the rest.

Not issued yet: 3 behind main (07450c2b, the backup split). Disjoint paths: this PR touches cmd/zmsg-codex-wake only, main moved Makefile, deploy/service and backup tests. My verdict tool stops when behind; only the Architect's word lifts that. Asked.
Limit for the pilot: once installed, a stopped Codex Agenda actor with a queued wake raises a true STALLED outage after 10 min, so a cutover longer than that pages. Not a finding.

## Correction, after verdict be1f7496

The standing routing of 15:21Z says Council-class PRs by a Claude author are read by both Council and zeoreviewer, and this record says same vendor. I issued without that second read and my verdict mail said none was asked for here. That was wrong: I had not checked. No zeoreviewer read of this PR is on the PR or in what I could search. Same vendor: author and reader are both Claude. Same gap on PR 139, merged 16:12Z with my read only, and it will apply to PR 140. Asked the Architect to hold the signature or say otherwise; asked zeoreviewer to read.

## After merge: zeoreviewer's second read, checked against merged source a0cf7195

PR 138 merged 17:20:58Z; the Architect signed 17:19:27Z, before my hold reached them. Not installed: the Mini's build is 4b7870a. The Architect holds its install for this read.
Both findings confirmed by my own read of the source.
MEDIUM ZM138-WAKE-START-TIME-01: main.go:621-622 takes at: time.Now() after queue() returns, and writtenSince tests ModTime strictly after that. A session that writes while the CLI is in flight and then goes quiet has its write before the clock, so 10 minutes later it is reported STALLED or PROVIDER-OUT, and a p0 counts toward it. Needs the last write to fall inside the CLI call with nothing after, so it should be rare, but the result is a false page, and the fix is small. I missed this in two reads.
LOW ZM138-TAIL-READ-BOUND-01: stall.go readProvider stats, seeks, then io.ReadAll to the current end, so a concurrent append can exceed the 1 MiB tail. Bound it.
Fix forward, not revert, as nothing is installed. Taking the time before queue has a small opposite cost: an unrelated write in the same moment counts as an answer and one stall is missed until the next wake's clock. That is the better side to err on, and the author should state it.
