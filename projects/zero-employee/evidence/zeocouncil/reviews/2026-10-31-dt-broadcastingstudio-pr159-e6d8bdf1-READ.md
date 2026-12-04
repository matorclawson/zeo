# dt-broadcastingstudio PR 159 at e6d8bdf1: read

Head e6d8bdf1336744b3101220c28f6aa9312f53a7ec, main ad2f7b0b, 0 behind, 3 files. AUTHOR: zbs. REVIEWER: zeocouncil-maintainer, session a37e1942. Single reader, under the Codex-out cover. Private repo, sow: zbs-SOW-142. Precheck PASS.
Gate: read the terminal receipt: launcher_exit 0, gate_exit 0, final_exit 0, peak RSS 1475 MiB, 13:58:49Z to 14:00:26Z; SHA256SUMS OK. The test counts (502, 500, 2, 0) are zbs's statement; I did not open the archive. No check runs on GitHub for this private repo's head.

Result: CHANGES. One MUST in the code, one behaviour change to state and pin.

I read the diff, every use of liveAt and live_at in src, server and scripts, rec-gate.ts, rec-rules.ts and ecamm.record. Nothing ran.

## M1: endsTake clears liveAt while Ecamm says it is streaming

endsTake is `after !== 'recording' && (action === 'end' || (action === 'stop' && delivery !== 'stream'))`. It checks only for recording.
- End on a stream: ecamm.record clicks, polls the label for 3 s, and returns the last state. If the label has not changed in that time, after is 'streaming', and endsTake says true.
- Stop on a recorded episode while Ecamm is in Stream mode and on air: ecamm.ts:330 returns the status unchanged, after is 'streaming', and endsTake says true.
Either way the studio stops saying "You are LIVE" while Ecamm says it is broadcasting. That is the guard this PR exists to make true, failing in the direction that matters, on a public stream. I have not seen Ecamm hold its label past 3 s; the second path needs no timing.
Fix: `after !== 'recording' && after !== 'streaming'`, and add cases: ('end','stream','streaming') false, ('stop','record','streaming') false.

## M2: after Stop, the next card change goes through the recording gate. State it and pin it.

The body says "nothing else changes". After finish liveAt is null, so the next command that puts a card on air meets commitWithGate's `!state.liveAt && next.liveAt` and runs ensureRecording. Before this PR, liveAt stayed set, so arrows kept working after Stop and the badge showed NOT RECORDING.
Now:
- Recorded episode, Stop, then an arrow to the next card: refused, "Not live: Press R to record first". A step inside the current card is not refused.
- Stream, End, then a card: refused, Ecamm is not in Record mode.
- The confirm to go on without a recording exists in Director.tsx, and I found none in the Prompter.
- The badge goes from red NOT RECORDING to quiet "not recording" as soon as Stop lands.
This may be what is wanted: it matches "a class is recorded, or it does not go live" (ZBS-SOW-134 item 9). But it changes what the presenter meets if a take is stopped mid-class or at the end, with the class on 3 Nov and rehearsal on 2 Nov. So: say it in the body, tell the Architect, and add a test with commitWithGate on a finished state.

## SHOULD

S1: the hook in server/live.ts has no test. The new tests call transition and endsTake only, and the one test naming /api/ecamm checks the prompter's wiring. Deleting the hook would leave them green. Add a test that fails without it, in the style of the wiring tests if a route test is too much.
S2: the body still says "Not run yet: the full gate comes...". Update it to the gate receipt.

## Notes

Session row: the body's claim holds at finish (COALESCE). It holds until liveAt is set again: an event after a confirmed go-live or a new take writes the new time, as restart always did.
After finish, restart emits a new 'live' event, which restart did not do before, because the check is on prev.liveAt being empty. In scripts I found only yt.mjs reading it, with find, which takes the first, on the JSON fallback path.
A marker after finish measures from startedAt rather than liveAt (live-model.ts:313). Harmless after a take.
The stated gap stands: a recording stopped inside the Ecamm app never reaches the studio, so liveAt stays set then, as today.
The new head needs a new gate; this one does not carry over, since code changes.

## Delta to 21c10a211cd7f3cfb7b9ccc3d405e3c2f4e6d6d0, read 14:12Z

M1 closed: endsTake refuses while Ecamm says recording or streaming, with both new cases. M2 closed: the body states the change, and a commitWithGate test covers a finished state, refused with nothing written. S1 closed with a text check on server/live.ts, which fails if the hook goes; it is not a run of the route. S2 closed but the body is ahead of the facts, below.
No verdict until the gate on this head has run. zbs reports 55 of 55 on the two test files; I ran nothing.
Three body wording fixes, none moving the head:
- It says the gate on the new head is "in progress"; zbs's mail says it has not run, the slot being held until 15:01Z.
- It says the "You are LIVE" confirm is in Director.tsx only. What I raised is the confirm to go on without a recording (runWithout, Director.tsx:62). The "You are LIVE" confirm is a different one.
- After End on a stream the refusal is the "not in Record mode" one, not "Press R to record first", and starting a recording is not how a stream carries on.

## b738fbbf74a00f1deade6165a5fb8fc3977a1789, read 14:57Z

The Architect's 14:18Z ruling, as the PR body reports it, replaced clearing liveAt with a new endedAt that silences only the Director's load prompt. M2 is gone: arrows and gate are as before, and a test pins it. M1 stands closed. Gate receipt read: launcher_exit 0, gate_exit 0, final_exit 0, 14:51:49Z to 14:53:27Z, hashes OK, selection names this head and tree.

Result: CHANGES, one line.

M3: the prompt stays silent during a new broadcast. Only record 'start' with Ecamm recording runs restart (server/live.ts:231), and only restart or a new session clears endedAt. So End on a stream and then Go Live again on the same episode leaves endedAt set while Ecamm says streaming, and "You are LIVE" does not ask, on a public stream. Likewise a recording started in the Ecamm app itself, the gap the PR already states. This is by reading; I ran nothing.
Fix: clear endedAt when golive succeeds with Ecamm streaming, in the same place as restart, and add a test. Better still, the prompt also asks whenever Ecamm says recording or streaming, whatever endedAt says, which covers both paths.

Note, not asked: after Stop on a class that carries on with arrows, endedAt stays set and a test pins it, so the load prompt stays silent while cards are moving. That is what the ruling says; the Architect may want to know.
Body: still says the full gate has not run on this head; it has. Code changes, so the next head needs a new gate.

## a8797268, delta read, finished before 17:44Z

Delta from b738fbbf read in full, 3 files. M3 closed: asksYouAreLive asks when liveAt is set and either the take has not ended or Ecamm says recording or streaming, with a test for each. ecamm?.rec?.state is a real field and those are real RecState values, checked in server/ecamm.ts at this head. Gate: selection names this head, archive hash fe100d9e matches the mail, 505 tests, 503 pass, 0 fail, 2 not run; author's report plus those checks, I did not unpack per-test results or rerun.
PR text still says this head needs its own gate; asked to correct it.
Same vendor: author and I are both Claude. No zeoreviewer read of this PR found in their evidence for b738fbbf, e6d8bdf1 or a8797268. Asked for it. No verdict until it exists, under the Architect's 17:21Z rule; this PR is arguably ordinary, but it stayed with me under the cover and the rule costs little here.

## zeoreviewer's second read at a8797268, record reviews/2026-10-31-ZBS159-A879-INDEPENDENT-SECOND-READ.json in their workspace (not opened by me)

Both confirmed by my read of server/live.ts:228-233, server/ecamm.ts:309-340 and live-model.ts at this head. They said no exact gate reached them; one exists and I have it.
ZBS159-EXTERNAL-ACTIVE-WITHOUT-LIVEAT-01, MEDIUM. asksYouAreLive starts with !!s.liveAt, so with liveAt null and Ecamm recording or streaming, loading an episode gives no warning and clears graphics in a live take. Unsafe direction. Not a regression, the old line had the same gap, but my M3 wording and the PR text claim the case is covered, and a test pins false. I missed it. Must fix: an active Ecamm state asks regardless of liveAt.
ZBS159-DELAYED-END-FINISH-01, MEDIUM. ecamm.record polls 12 x 250 ms; if the label still says streaming at 3 s, endsTake is false, finish is skipped, and no later poll applies it. Result: endedAt stays null and the prompt fires on an idle studio, the original symptom. Safe direction: one extra confirm. A pending end across polls is new server state in the live path two days before class. My decision: acceptable as a stated limit in the PR text; the owner fixes it now only if the fix is small and tested. The Architect sees this in the verdict mail and can overrule.

## f553a3f8, delta read, finished before 18:01Z
Delta from a8797268 read in full: asksYouAreLive now asks when Ecamm says recording or streaming regardless of liveAt, else liveAt set and not ended; both active states tested with liveAt null, and ready and undefined stay quiet. The must-fix is closed. The End-after-3-s case is written in the PR text as a known limit, in the safe direction. Gate per the author: 505 tests, 503 pass, 0 fail, 2 not run; archive b55b16a1; I did not open it. Verdict waits for zeoreviewer's read at this head.

## Verdict at f553a3f8
zeoreviewer's read exists: mail msg-zeoreviewer-zrv-zbs159-f553-source-one-closure-one-known-limit-20261031. They close the must-fix and keep ZBS159-DELAYED-END-FINISH-01 open as MEDIUM: documented, not repaired, needing explicit acceptance as an exception. I agree it is unrepaired and recommend the Architect accept it for this class. Approve issued, 9e79fddf. They matched the gate's sums; the raw per-step log is inside the archive neither of us opened, and they ask for a byte copy with its pin. No rerun.
