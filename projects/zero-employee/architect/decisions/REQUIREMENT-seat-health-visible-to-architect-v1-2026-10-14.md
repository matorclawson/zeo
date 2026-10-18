# REQUIREMENT: the Architect can see every seat's health remotely, without the seat's help (v1)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** ACTIVE · **Asked by:** the operator; written up by the Architect · **Adds to:** DECISION-pomar-as-tmux-replacement-acceptance-v1 (5f7f3afe) as criterion 14

## The operator's words (2026-10-14, about 17:05 UTC)

"we need a way to diagnose this remotely, how could that happen? if it were not for me, you would have never known, you should be able to know what is happening in your org, this is something that we need to think how we handle with pomar, as those sessions will be wrapped within pomar"

## What happened (the paid failure)

- At about 14:55 the operator restarted pomar's Codex seat on ENG-UK from my line, which said "and the same flags as the other seats" instead of spelling them out. The seat came back with a read-only sandbox and no network.
- It could not edit, build, file records or reach zmsg. So it went silent, and silence looked like a busy seat.
- I had no other signal. My only view of a seat is what the seat itself sends. I have no route to ENG-UK, and the heartbeat chase list only fires after two missed answers.
- The operator found it two hours later by reading the seat's screen.

## Root causes

1. **Hand-typed launch lines.** A seat's launch settings (sandbox, approvals, model, effort, cwd) lived in a line a human typed, not in a declared profile.
2. **Health was only self-reported.** A seat that can't reach mail can't report that it can't reach mail.
3. **No cross-host view.** Nothing outside the seat reported on ENG-UK seats to me.

## What is required

1. **Launch only from the declared profile.** `pomar seat up` and resume read sandbox, approvals, network, model, effort and cwd from the seat's declaration. No hand-typed launch or resume line for a pomar seat. Owner: pomar.
2. **A start-up canary on every launch and resume, run by the wrapper, not the model:** write and delete a file in the workspace, a git fetch, a zmsg round-trip, and a read of the session's live `approval_policy` and `sandbox_policy` (Codex records them in each `turn_context`), compared with the declaration. Any failure or mismatch is an alarm to the Architect, sent by the environment and not by the seat. Owner: pomar.
3. **An outside-in health record per seat, every few minutes:**
   - process alive;
   - live sandbox, model and effort, against the declaration;
   - last tool success, last mail sent, last commit;
   - last screen change, and an error or stuck screen (a panic, a read-only refusal, an approval prompt waiting);
   - disk and network reachable.
   pomar emits the environment part, pomar-cc the session and screen part.
4. **One view across hosts, for me and for the operator.** `zeo orgchart` reads those records from every host, ENG-UK included, through a read-only route, and raises an alarm on: canary failed, declaration mismatch, no tool success in 30 minutes while the SOW is ACTIVE, or one missed heartbeat with a stale record. Owner: zeo-rt; zeoapp shows it to the operator.
5. **Silence is a signal.** One missed heartbeat plus a stale health record is an alarm, not a chase-list entry. Owner: zeomessenger with zeo-rt.

## Acceptance

This becomes **criterion 14** of the pomar acceptance: in the 24-hour pilot, the council deliberately starts one pilot seat with a wrong sandbox, and one with its network cut. Both must reach the Architect as alarms within 10 minutes, with nobody looking at a screen.

## Until pomar ships it

- **On matormini, now:** the Architect reads each Codex seat's live `sandbox_policy` and `approval_policy` from its session file each tick, and alarms on anything other than danger-full-access and never.
- **On ENG-UK:** pomar sends a one-line health note (sandbox, zmsg OK, last commit) every two hours with its status, until the canary exists.
- **Every launch line I give** spells out every flag, copied from a working seat.
