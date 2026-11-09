# zeomessenger in-use packet 0cb531e5: Council's section 4 line (written 05:23Z, 3 Nov 2026)
Read: /Volumes/ZeoWorkCS/zeomessenger/inuse-packet-0cb531e5.md sha256 4139ecf3a2b0003244513a5df60453174af50c629603180985e6fa74cbfb8a98 (29 lines; snapshot kept). Ask: msg-zeomessenger-zm-inuse-packet-council-20261103. REVIEWER: zeocouncil-maintainer, session a37e1942.
Checked live: PR 152 merged at 05:12:56Z as 0cb531e5, and council/approve on 19fe8d3d is success.

**Sections 1-3 and 5: agreed.** Section 3 makes no claim, and serve mode stays off until the server owner supplies observations. A packet can't lift anything there.

**Section 4: what the Council needs before each hold is lifted** (on top of the packet's own items):

a) PATH wrapper 9e6552e0 -> 2f0ef20d
- A1. Show that 2f0ef20d is the client built from the merge 0cb531e5 (or from ef2a1dc8, if unchanged), with the build line and its sha. A hash alone doesn't say what it is.
- A2. Drop "send --id dry?" from the comparison. There is no dry send, so a send through both wrappers writes twice. Compare only reads: whoami, inbox --limit 1, inbox --all --json, pending --json, show <id>. Run them back to back. If a byte diff appears, explain it by mail that arrived between the runs; never wave it through.
- A3. **Cross-owner wire test.** The waker runs the wrapper as -zmsg and parses `inbox --all --json` (zeomessenger.inbox/v1). Run the waker's own parser (parseUnread, from the INSTALLED waker's source, not the stage's) on the new client's real output for one seat, and show it gets the same unread ids as from the old client.
- A4. The swap is atomic. Write the new wrapper beside the old one in the same directory, then mv it over. Read back the sha after the move. The rollback is the kept copy, moved back the same way and checked by sha, never an in-place cp over a file seats are executing.
- A5. Runs: zeo-rt on the Mini, after the Architect's word. If the move needs an account other than rodbot, it is an operator step: one pinned line plus a hash-pinned script that the Council reads first.

b) Waker binary swap (patch 0005)
- B1. Baseline first. Before the swap, count CANNOT DELIVER and STALLED lines per class in the 15 minutes before it, from the live log. "No new class beyond the old rate" needs that number, written down before the swap.
- B2. Order (the 30 Oct precedent): bootout -> the old pid is gone (check the recorded pid, never a pattern) -> swap the binary -> bootstrap -> the new pid's executable path and sha equal the staged binary. No step proceeds on a missing or unknown result.
- B3. A restart drops the waker's in-memory announced/coalescing state. Show what happens to mail already announced and still unread, in the rehearsal or from the source: one re-announce per seat, no flood and no lost wake. The packet doesn't cover it yet.
- B4. Positive control for the fix itself, after the swap: at least one wake that the session answers produces no STALLED, and the log shows the progress was judged on growth. If no such wake happens within the window, record "not observed", not "fixed".
- B5. The rollback line is tested on the copy AND states what it expects (binary sha, plist sha), stopping otherwise. It is kept with the rollback directory.
- B6. Runs: the script and rehearsal by zeomessenger; the Council reads the script by hash before it runs. launchctl runs as whichever account owns the agent. If that is the Mini admin, it goes as a pinned operator line through the Architect (no '||', if/then/else only, a RESULT line).

c) Plists: agreed. No change unless the B rehearsal diff is non-empty, and then it is a separate read and a separate lift.

Order: a) before b). The waker calls the wrapper, so swap one thing at a time and watch the waker log for 15 minutes between them.
Build the swap script and rehearsal when the Architect says go. The Council reads them then; this note is not approval to install.
