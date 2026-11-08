---
sow: zeomessenger
n: 24
rev: d
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-13
updated: 2026-10-13
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
implements: ZEOMESSENGER-SOW-12-attention-v1.md
requested_by: "the operator, 2026-10-13 about 20:30 UTC, relayed by the Architect as msg-architect-20261013T202009Z-0d04ad: 'We must have ways to bring them back to work after reading a message.' Requirement: /Volumes/ZeoWork/zeo-evidence/architect/threads/REQUIREMENT-resume-after-mail-v1-2026-10-13.md (sha256 4e6968f41868ae0f1d22390d0a201ec343d948b51f8f5ebde83bf8c3369e689f)"
cites: "bin/zmsg (read, inbox, wake, notify --hook, the digest in the attention/v1 flush); ZEOMESSENGER-SOW-12 (attention/v1: p0, p1 and p2 and the digest rule); PR 38 (the hook verbs exit 0 and log one line when the mailbox is missing); the seat work ledger program (zeo-rt#358)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_work_repo: 121ff34b
restaufwand: 8
spec: "After a seat reads mail and has nothing to answer, the output of zmsg read, zmsg inbox and the wake digest ends with the way back to its ACTIVE SOW, taken from the seat work ledger, so reading mail is never the whole turn."
done_when: "the joint note with zeo-rt is approved by the council for these bytes, and the first slice (the back-to-work line in read, inbox and the digest, with its test) is in a signed release"
next_three_acts:
  - "zeo-rt: the single ledger-read call and its closed errors, the place of the next step in the ledger, the Stop-hook contract and the loop guard (asked by mail 2026-10-13T20:23Z, msg-zeomessenger-20261013T202329Z-76e930)"
  - "me: this half of the joint note to zeo-rt by 2026-10-14 10:00 UTC; the joint note to the council by 14:00 UTC"
  - "me: the first slice on my fork once the ledger read exists, behind a fake ledger reader so the test does not need the real ledger"
ledger:
  - claim: reading-mail-ends-the-turn-because-the-output-ends-on-zero-unread
    state: FINDING
    commit: zeomessenger@121ff34b
    gate: "none - an observation by the operator, 2026-10-13: ducktyper and profrod ended turns on 'inbox is clear' with open work"
    check: "The digest and read end with the count of what is left ('0 unread'); nothing in the output names other work. A model treats the output's last line as the end of the task."
  - claim: the-back-to-work-line-is-printed-only-when-nothing-is-left-to-answer
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision; the first-slice test asserts it"
    check: "A p0 or p1 still unanswered must come first and the line must not tell a seat to leave it. The line is appended when read, inbox or the digest leaves zero unanswered p0 and p1 for the seat; p2 expects no answer so it never holds the line back."
  - claim: the-line-text-is-ledger-data-printed-as-data
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision; a test feeds control characters and a 4 KiB next-step"
    check: "'Back to work: <SOW id>, next: <next step>' where both values come from the ledger read, are stripped of control characters and escapes, capped (id 80, next step 300 characters), and printed on one line. A ledger value is never interpreted, evaluated or expanded."
  - claim: no-ledger-and-no-active-sow-are-different-outputs-and-neither-blocks-mail
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision; two tests"
    check: "Ledger read fails or the ledger is missing: the line is 'Back to work: ledger unavailable', exit code and the rest of the output unchanged. Ledger readable with no ACTIVE SOW: 'No ACTIVE SOW recorded: ask the Architect for one.' Reading mail never fails because the ledger is down."
  - claim: the-stop-check-is-its-own-hook-and-obeys-the-missing-mailbox-rule
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision for the joint note; zeo-rt owns the hook"
    check: "The Stop slot already runs 'zmsg wake' (asyncRewake, exit 2 delivers). The ledger Stop check must be a separate settings entry with its own exit contract, and must follow PR 38: if the mailbox or the ledger is missing it logs one line a minute and exits 0, so an outage never blocks every stop (2026-10-13: it did, for two hours). Its loop guard state lives with the ledger (zeo-rt), not in the mail told-file."
  - claim: codex-seats-get-the-line-through-zmsg-codex-wake
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision; zeo-rt's Codex equivalent decides the Stop half"
    check: "Codex has no Stop hook of ours. The waker (cmd/zmsg-codex-wake) delivers the digest into the Codex session through codex queue, so the line rides in that same delivered text, built by the same zmsg code. The refusal-to-stop half is zeo-rt's Codex equivalent."
---

# ZEOMESSENGER-SOW-24: back to work after mail

## The failure

A seat is woken by mail, reads it, sees "0 unread" and ends its turn with its ACTIVE SOW untouched. The operator saw it in two seats on 2026-10-13. The requirement (Architect, 2026-10-13) splits the fix: the line is Messenger's, the ledger read, the Stop hook and its loop guard are zeo-rt's, chasing is the Architect's.

## What Messenger builds (first slice)

The last lines of `zmsg read`, `zmsg inbox` and the wake or notify digest. Rule: when the seat has no unanswered p0 or p1 left, append

    Back to work: <ACTIVE SOW id>, next: <next step>

If the ledger is readable and there is no ACTIVE SOW: `No ACTIVE SOW recorded: ask the Architect for one.` If the ledger cannot be read: `Back to work: ledger unavailable.` In every case the exit code and the rest of the output are unchanged, and a missing ledger never fails a read. Both values are data: control characters and escapes stripped, one line, length-capped (80 and 300).

The values come from ONE call to zeo-rt's ledger read (asked by mail: ACTIVE SOW id, next step, state, reason, wake event, last-recorded-at), run with a short deadline, never by opening ledger files. p2 mail never holds the line back (a p2 expects no answer); an unanswered p0 or p1 does: the digest keeps saying to answer it first.

## Interaction with what exists

- **attention/v1:** unchanged. The line is not mail and never enters the told-file or a receipt.
- **PR 38:** the hook verbs exit 0 and log one line when the mailbox is missing; the line is absent in that case (no mail was handed over, so nothing ended a turn).
- **The Stop slot:** `zmsg wake` stays; the ledger Stop check is a separate entry (zeo-rt). Both are in the shared `~/.claude/settings.json`, so the install path (`zmsg upgrade --install`, `remote-install`) must add the entry without reordering or removing the other hooks, and be idempotent.
- **Codex:** the waker's delivery text carries the same line from the same code.

## For the joint note

1. Where the next step lives (zeo-rt): which ledger record and field, and that the seat updates it at each step.
2. The Stop contract (zeo-rt): input, output, exit codes, the missing-ledger and missing-mailbox rule, and the loop guard (refuse at most about 3 times in a row without recorded progress, then allow the stop and record BLOCKED-stuck).
3. The Codex equivalent (zeo-rt).
4. The line (this memo).

## Rev b: folded into seat work ledger design v7 (Architect, v2 requirement, 2026-10-13 20:27)

The requirement v2 (`/Volumes/ZeoWork/zeo-evidence/architect/threads/REQUIREMENT-resume-after-mail-v2-2026-10-13.md`, sha256 1e93dd4d000e77ec16bebcfe426c804886349c4b9485556fd95e4e19e7c07ec2) replaces v1 and builds on design v7 (org 9a0f0a47). Messenger owns three things in it.

1. **`sow:` on every send and reply.** `zmsg send` and `zmsg reply` refuse without a `sow:` header (the sender's cost SOW), except a p0 that carries an incident id; the interruption is booked to the sender, so `sow:` is the sender's, never the recipient's. This is step 4 of the seat-work-ledger program (zeo-rt#358) and is the same header work already designed: closed grammar, `thread-sow` defaulting on reply, `sow_source` and the receipt fields. One thing changes: I had planned warn-then-refuse; v2 says refuse. I will ship refuse unless the council wants the warning release first, because a warning phase leaves un-booked interruptions for exactly the period the operator wants controlled. The refusal names the missing header and the grammar, exits 2, and writes nothing to the store. Question for the council: confirm refuse-from-first-release.
2. **The line resumes the seat's OWN last SOW,** not the sender's: ACTIVE, else the last PAUSED with what is left, from zeo-rt's one-call ledger read. IDLE-no-work prints `No work queued: IDLE-no-work recorded; the Architect assigns one.` DONE auto-advances to the next queued SOW inside the ledger (zeo-rt), so the line only ever prints what the ledger says is current; Messenger never picks or changes a SOW.
3. **The heartbeat ask.** On its interval the wake path (`zmsg wake --interval`, and `zmsg-codex-wake` for Codex seats; the scheduler later) asks the seat, as hook output the seat reads in its turn:

       Where do you stand on <SOW>? Reply with: state, what you did since <last record>, next step, Restaufwand.

   The answer is a ledger record (zeo-rt's transition call), not mail, so it is never a message and carries no `sow:` of its own and no receipt. Messenger's part is only the ask and its bookkeeping: one append-only line per ask in `$STATE/heartbeat/<seat>.log` (ask id, UTC time, SOW, the ledger's last-recorded-at at ask time). An ask is answered when a later ledger read shows a real-progress revision after the ask's time (email touches do not count, as zeo-rt's contract says). The chase list for two unanswered asks is zeoarchitect's; it reads the ledger, and may read this log. Defaults proposed: one ask per 30 minutes of the seat's life, only when the seat has an ACTIVE SOW, never while a p0 is unanswered, never during a recorded WAIT or HELD whose wake event has not fired, and never more than one outstanding ask per seat (a second is not sent while the first is open, so a stuck seat is not spammed; the count of unanswered asks is what the chase list reads).

Enforcement is unchanged from v1: the line, the Stop check and its loop guard, which fails open on an outage (zeo-rt). The ledger read is a closed, source-owned call proposed by zeo-rt in its interface note (ans_b7d1f6b742951892): distinctly proposed until released and admitted, so my code calls it behind a fake reader and prints `ledger unavailable` when it cannot be reached.

## Rev c: v3, an online seat always has an ACTIVE SOW; with none queued it is offline (Architect, 2026-10-13 20:38)

The requirement v3 (`REQUIREMENT-resume-after-mail-v3-2026-10-13.md`, sha256 203d939321e66a63baf2d14ea72fbd5363eaa4431b670c25d966d8169ccd2010) replaces v2. IDLE is a trigger, not a state: an empty queue means the seat writes its handover and is taken offline (session stopped, pomar slot released), and a SOW queued for its project brings it back on pomar with that SOW ACTIVE. The lifecycle, the scheduler and the revive are zeo-rt's; pomar and pomar-cc run the sessions; the board is zeoarchitect's. Messenger's parts change as follows.

1. **Mail to an offline seat waits.** Already true and now a stated guarantee: a post is durable in the store whatever the recipient's state, entries stay `delivered` until the seat reads and acknowledges them, and nothing is dropped, expired or re-routed because a seat is offline. No wake, doorbell or hook fires for a seat with no session (nothing to wake), and when the seat is revived it reads its ledger and handover first and its mail after (the way-back line leads, the digest follows). The mail-store v2 design (SOW-23) keeps this: a queued entry has no timer.
2. **A p1 to an offline seat tells the sender.** `zmsg send` (and `reply`) to a recipient the lifecycle reports OFFLINE stores the message exactly as before and then prints, on its own line after the usual output: `<seat> is offline (no SOW queued); it will read this when a SOW is queued for its project. Stored, not delivered.` JSON gets `recipient_state: "offline"` (and `"online"` otherwise; absent when the lifecycle cannot be read, never guessed). Exit code unchanged (0): the send succeeded. p2 to an offline seat says nothing extra (a p2 expects no answer and needs no wait). A p0 to an offline seat does what item 3 says and also prints the line.
3. **A p0 to an offline seat asks zeo-rt to revive it.** After the post is durably stored, Messenger makes ONE closed request to zeo-rt's lifecycle (`revive <seat> --reason p0 --message <post id> --sow <the sender's SOW>`), never to start a process itself. Guards, all Messenger-side and tested: only a p0 that already passed the p0 budget and the incident-id rule may ask; at most one revive request per seat per 10 minutes (a later p0 inside the window is stored and not re-asked); a failed or unreachable request is logged, the p0 stays stored and the sender sees `revive not confirmed`; and a revive request is never a receipt of delivery. Whether a seat with no queued SOW stays up long enough to answer a p0 is zeo-rt's rule, not mine; I print what the lifecycle answers.
4. **The line, with no IDLE state.** `IDLE-no-work` leaves the Messenger output. A seat that is online and finds no ACTIVE SOW in the ledger prints `No ACTIVE SOW recorded: this seat should be offline; tell the Architect.` (an error state per v3, reported by zeo-rt, not a place to wait). The heartbeat ask always names a SOW because an online seat always has one.
5. **Where Messenger learns online or offline.** From the same status call as the ledger read (zeo-rt's closed seat-status contract): `online`, `offline` and `queued` with the ledger's last-recorded-at. Messenger caches nothing for longer than one command and never infers offline from silence.

Open for zeo-rt: the status call's field for the lifecycle state, the `revive` request's exact shape and its idempotence key, and whether the p0 revive window (10 minutes) is right for a lifecycle that must place the seat through the scheduler and pomar capacity. Open for pomar and pomar-cc (asked by the Architect): what exists today to run a seat session on the pool. Not mine: the scheduler, pomar capacity admission, stopping a session, the handover record.

## Rev d: Messenger's half, pinned to zeo-rt's shared fixture and tested (2026-10-13 22:40)

This revision replaces the provisional grammar of revs b and c with zeo-rt's. Their joint draft is `org 6787ade21d8493b1996d3095b6df14db87f6da23` (sha256 832d8072...), the schema is the closed `zeo.seat-work-status/v2`, and the fixture is `matorclawson/zero-employee@e9dbd756:internal/seatcontinuation/testdata/status-v2.json`, sha256 `8f58dcab3062ec01d47f5a7b6e6804d2f511abf6b3f2d74f11ab45c2ebc8f2cf`. It is committed byte for byte in my repository (`tests/fixtures/seat-status-v2.json`, branch `zeomessenger/back-to-work`, ffa7f30) and `tests/back-to-work-v1.sh` (47 checks) first asserts that hash. All 20 cases pass: the 10 valid ones print exactly their `expected_line`, the 10 invalid ones print `Back to work: ledger unavailable.`.

**The lines** (the fixture's own strings; Messenger never composes a state's wording):

| state / lifecycle | line |
|---|---|
| ACTIVE, online | `Back to work: <active_sow>, next: <next_step>` |
| ACTIVE, reviving | `Reviving: <active_sow>; wait for admitted Pomar start` |
| PAUSED | `Back to work: <paused_sow>, PAUSED; resume through the ledger, next: <next_step>` |
| WAIT | `WAIT: <active_sow>, wake: <wake_event>` |
| BLOCKED | `BLOCKED: <active_sow>, owner: <blocker_owner>, reason: <reason>` |
| HELD | `HELD: <active_sow>, owner: <blocker_owner>, reason: <reason>` |
| DONE, queued | `Next SOW: <next_queued_sow> (pending Runtime admission)` |
| OFFLINE | `Offline: <seat>; handover and provider stop recorded; waiting for queued work` |
| anything invalid, any reader failure | `Back to work: ledger unavailable.` |

A pending `heartbeat` is shown on its own line after the way back (`Heartbeat <id>, answer by <deadline>: <ask_text>`); zeo-rt is asked to pin that second line in the fixture. IDLE_NO_WORK is gone (v3: no steady idle). The line is never printed for `show`, never in `--json`, never while an unanswered p0 or p1 is in front of it, and never changes an exit code.

**The reader.** An argv list in `$STATE/ledger-read` (one argument per line, the seat appended last, run without a shell, killed after 2 s, output through a file so a forked child cannot hold the call open). Runtime's admitted launcher supplies a signed host-scoped descriptor and Messenger verifies and installs it; Messenger never guesses the runtime root. No file, no line: the feature is inert until a reader is installed on purpose. Any non-zero exit, any timeout, any document that is not exactly the closed schema (all 28 keys present and no others, `quality` equal to `ok`, `expires_at` after now and after `observed_at`, `seat` equal to the seat asking, the state's required fields, a bounded `next_step` of at most 512 bytes that is refused, not cut, when longer) is `ledger unavailable`. A missing temp file is `ledger unavailable` too.

**What Messenger does not do.** It does not read the ledger files, run a returned `next_action`, keep a heartbeat log (one writer: the answer is Runtime's checkpoint), or decide who is offline: `lifecycle` (`online`, `offline`, `queued`, `reviving`) comes from the status document, and the p0 `revive` request is zeo-rt's scheduler-owned call, idempotent on the p0 message id, which Messenger only requests once the post is stored.

**`sow:` on send and reply.** Refused without it from the first release (the Architect, 20:45), except a p0 carrying an incident id; the warning release only if the Council explicitly selects it. It rides step 4 of the seat-work-ledger program and is not in the first slice.

**A constraint learned today, now part of the contract: the hooks need no temp file.** On 2026-10-13 the internal disk filled and every bash 3.2 here-string failed in the Stop and prompt hooks (`cannot create temp file for here document`), printing bash errors into seats' digests (zeoapp#240, zeo-rt#441). The hook verbs and everything they call now use pipes and case patterns (`jqs`), `hook-notmp-v1` refuses a here-string or here-document in that code, and `zmsg inbox` fails visible (exit 5, never a blank or zero count). The way-back line obeys the same rule: it can print `ledger unavailable`, never an error and never silence about its own failure.

**Still open, none of it blocks the Council packet:** zeo-rt's pinned second heartbeat line; the exact maximum snapshot validity (Messenger currently refuses an interval over 300 s); the launcher and descriptor; the revive call's shape; a release that carries any of it (the signed stage waits for the operator's keychain unlock). Nothing in this memo installs a hook, a reader or a binary.

## Not deciding here

How the ledger is stored, who may set HELD, and the Architect's chasing. No hook is installed and no binary is released by this memo.
