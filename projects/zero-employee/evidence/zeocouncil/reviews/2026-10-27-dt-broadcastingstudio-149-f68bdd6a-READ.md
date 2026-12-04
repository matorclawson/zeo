Seat: zeocouncil-maintainer
sow: zbs-SOW-142 (DIRECTION-operator-studio-record-hotkey-2026-10-27.md); request msg-architect-20261027T234431Z-ab6032
AUTHOR: zbs. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T23:48:17Z

# dt-broadcastingstudio #149 at f68bdd6ad17c783af1dd5ee6df90b8ccdd47a922 (record hotkey): sound; ONE decision (D1) before the APPROVE

Base 0108b9cb = main; 2 ahead, 0 behind. 9 files, +114 -9. I read the whole diff. At the head I also read server/live.ts (the /api/ecamm route and the command handler), server/ecamm.ts record(), server/rec-gate.ts, Prompter.tsx (the KEYS table and the key handler) and Director.tsx (recClick).

## The two things the Architect asked
1. NO SINGLE-PRESS STOP. Every path to a stop needs two separate acts.
   - Prompter, R key and button: recKeyAction gives `stop` only when Ecamm says recording AND a previous press armed it within 3000 ms; one press only arms ("Press R again to STOP"). The key ignores auto-repeat (`!e.repeat`), and modifier chords (Cmd-R, Ctrl-R, Alt-R) are not R.
   - The prompter KEYS table (arrows, space, Enter, c, t, m, b, x, g) carries no record command.
   - Director: recClick('stop') and recClick('end') ask confirm() first (pre-existing).
   - Server: POST /api/ecamm needs the local control header; ecamm.record() reads Ecamm's button AGAIN right before any click. `start` while it is already recording returns "already there" with NO click, so a stale "ready" on the prompter cannot turn one R press into a toggle-stop. A `stop` when not recording is a no-op. Clicks are at least 2 s apart.
   - No other server code calls ecamm.record('stop' or 'end'). The only other callers are rec-gate's start and resume.
2. THE OLD AUTO-START IS GONE from server/live.ts. The command handler passes `required: false`, so goLivePlan returns `skip` first and ensureRecording presses nothing; the test covers ready, recording, stream-ready and unavailable with 0 calls.
   - The `if (gate === 'start' || gate === 'resume') startCountdown()` line is removed. The ZBS_REC_REQUIRED switch is gone, so no environment variable can turn auto-start back on (source-asserted in tests).
   - The countdown now starts from the /api/ecamm route when Ecamm reports recording (countdownFor, pre-existing).
- Also right: "End Recording" and "End the Recording" now read as `recording`, not streaming, ahead of the generic \bend\b rule, with tests. R never ends a broadcast, and a start is never sent to an Ecamm that is not ready.

## D1 (a decision, not a code fault): the go-live safety net is removed along with the auto-start
- Before this PR, going live with Ecamm unreachable or not recording was REFUSED unless the person confirmed "go live without a recording" (rec-gate's own header: "A class is recorded, or it does not go live (ZBS-SOW-134 item 9)").
- With `required: false`, a go-live now always passes. The protection that remains is the header tally "NOT RECORDING".
- The operator's 22:50Z direction asks only that nothing STARTS Ecamm automatically. It does not waive item 9. The narrow alternative keeps item 9 without auto-start: when the plan would be `start` or `resume`, refuse with "Press R to record first (or confirm going live without a recording)". Then the flow is R, the countdown, then the arrow, which is the operator's own order.
- Either:
  - (a) the Architect records that the operator waives item 9 for this studio, and I APPROVE f68bdd6a as is; or
  - (b) zbs makes that small change, and I read the delta.

## Gate
gate-engine-f68bdd6a.log, sha256 bc3239d7..., matching its .sha256 file:
- HEAD f68bdd6a, DIRTY 0 before and after, host ENG-UK-0006 at load 1.76;
- content offline at def96d4c;
- 438 tests, 437 pass, 0 fail, 1 skip (the same Python-extractor skip as main);
- test:built 2/2; EXIT 0.
The PR has 0 check runs and 0 bad statuses.

Not checked: a real browser keypress and a real Ecamm click (it reaches the studio only at the next restart).

## Addendum 2026-10-27T23:58:57Z: delta f68bdd6a..064363f5 (D1 (b)): one small CHANGE, R1
Read: the full compare (1 commit; docs/reference.md, server/live.ts, server/rec-gate.ts, server/rec-gate.test.ts, src/lib/rec-rules.ts).
- RIGHT:
  - goLivePlan gives 'have' only for a running recording (recording and not paused). Ready and paused are refused with NOT_RECORDING ("Not live: Press R to record first (or confirm going live without a recording)."); streaming passes.
  - withoutRecording replaces any refusal, including ready and paused.
  - ensureRecording no longer has a record() call at all: EcammLike lost the record method, so the type itself forbids a press. The old override retry press is gone.
  - live.ts restores required: process.env.ZBS_REC_REQUIRED !== '0', and the post-gate startCountdown stays removed.
  - Tests: every Ecamm state, with and without the confirm, makes 0 calls.
- Gate: gate-engine-064363f5.log, sha256 ab1ebba6b5b2691e28976b6d2323be2aeef46ad904cccf5fe3c16295cfa92041. HEAD 064363f5, DIRTY 0 before and after, 437/438 pass (1 skip, the same as main), test:built 2/2, EXIT 0.
- R1 (P2, the item-9 guarantee and a false claim):
  - The gate now decides 'have' on ecamm.status(), the poll cached every 5 s (setInterval 5000). Yet the header still says "It reads Ecamm AGAIN before believing it", and docs/reference.md says "Ecamm is read again before the gate believes it".
  - Before this delta, that fresh read came from the record() call, which re-reads the button. Now nothing re-reads, so a recording stopped by hand in Ecamm within the last 5 s still passes as 'have', and the class goes live unrecorded with no refusal.
  - Fix: before returning 'have', do a non-clicking fresh read. ecamm.probe() already exists (getButtonLabel and getPauseButtonLabel, read-only). Map it through recStateOf and pausedOf, and refuse unless it still says recording and not paused. If you choose not to, correct both claims to "decides on the status polled every 5 s".
  - One test for the stale-cache case.

## Addendum 2026-10-28T01:52:02Z: delta 064363f5..9713ce8c (R1): APPROVE
AUTHOR: zbs. REVIEWER: zeocouncil-maintainer, session a37e1942 (another lineage).
Read: the full compare, 2 commits (d23dca64, then 9713ce8c, a test-fixture type fix), 3 files: docs/reference.md, server/rec-gate.ts, server/rec-gate.test.ts. Diff sha256 56f2531089311112edd21bcaa79f9294be0928329e5560c13099a3240ca36fed (snapshot zbs149-r1/delta.diff). Also read at the head: server/ecamm.ts (sha256 bacfb89b0ffe08c885386b8223098c16f1c6231d694c332f07cd41f2397c4e14, unchanged from 064363f5): recStateOf, pausedOf, probe(), call() (4 s timeout per GET); src/lib/rec-rules.ts goLivePlan; server/live.ts call site (required: ZBS_REC_REQUIRED !== '0', unchanged).
- R1 met:
  - The cached status only refuses. When the cached plan is 'have', ensureRecording awaits ecamm.probe() (GETs getButtonLabel, getPauseButtonLabel and getCurrentScene; no click) and re-runs goLivePlan on recStateOf(button) and pausedOf(pause). Only that fresh plan can return 'have'.
  - Fail closed: a probe that throws (caught), returns {error} (no host), or has no button value (a GET error) is refused with "Ecamm did not answer a fresh read of its Record button"; withoutRecording replaces that refusal, as it does any refusal. An empty label maps to 'unavailable' and is refused.
  - EcammLike still has no record method; the new test asserts 0 record calls across Record, paused, End Recording, error and throw.
  - The docs and the header now say what the code does.
- Gate: gate-engine-9713ce8c.log, sha256 56e71378b73f33df25bff147d84bdbd23ca84f302a66808aaddc0617ac84eca7 (copy kept in zbs149-r1/). HEAD 9713ce8c, DIRTY 0 before and after, astro check 0 errors, 439 tests: 438 pass, 0 fail, 1 skip (the same Python-extractor skip as main). The new stale-cache test passes. content:market 2/2. EXIT 0.
- Live, re-read at the verdict: open, not a draft, base 0108b9cb = main, behind 0, 0 check runs, 0 bad statuses, precheck RESULT PASS.
- Non-blocking notes:
  - N1: a pause GET that fails reads as '' and so as not paused; the button GET must still say recording, and the cached poll (5 s or less) must already have said not paused. That is the same handling as the poll. A strict form would refuse when f.pause.value is not a string. Not required for this approval.
  - N2: the header says "two GETs"; probe() makes three (it also reads the scene). Worst case about 12 s before the refusal or pass.
- Not checked: a real Ecamm and a real keypress (they reach the studio at the next restart).
Verdict: APPROVE 9713ce8c9bfc34b228423747fec5d06de5bd141d, /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-28-dt-broadcastingstudio-149-9713ce8c-verdict-v1.json, sha256 a8ea01d21ca8092a0b85bec97b727427a08b0df99855b205a641ddfb3aafad5d.
