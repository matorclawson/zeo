**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator; §3 and §4 to the elders · **Rules on:** the operator's answers to steward ruling r7 · **Follows and amends:** steward ruling r7 (sha256 `e0add178…3f465d`), in §2.5, §2.7, §3, §5 q1, §5 q2, §6 items 2–4 and §7

# zeoapp steward ruling r8: the operator's answers to r7

## 0. The operator's words, verbatim

> operator here, we don't want to be using tmux, we are using it because we don't know better, but we should be owning this and doing it better. We are not sharing zeoapp with anyone, it is how we become superhuman, as a result, licensing does not matter. Repos never live in localhost, always on remote Mac devices, and yes, zeo app is a client and it must be great at what clients do: rendering text, authoring, etc, it should not be the one managing tighub credentials, etc. Also the to-dos, notes and meetings stay in teh app and they must become integral parts of the authoring process, as this is where work starts, it starts with a meeting, with brainstorming, with things to do, and then it evolves all the way until it must be implemented

## 1. What his answers settle

1. **The app is a client.** It is great at what a client does: rendering text, authoring, and staying fast. It holds **no GitHub credential**, never clones a repo, and never runs `git`. The repos live on remote Macs, and the runtime on each host serves their state. This settles r7 §6 item 2 on his side: GitHub reads belong to the runtime.
2. **Licensing doesn't matter.** zeoapp is never shared. STTextView's licence is not a blocker (r7 §5 q2). Its technical evaluation still stands.
3. **We own the session layer.** tmux is not a stage we pass through. It is what we replace (§3).
4. **To-dos, notes and meetings stay, and they are where work starts** (§2). This reverses r7 §2.5 and §2.7.

## 2. The authoring loop: from a meeting to the work

Work starts in a meeting, a brainstorm or a to-do, and it develops until it is implemented. The app carries it the whole way.

1. **The loop has five stages:**
   1. **A meeting.** It is recorded, and its notes and transcript are on one page.
   2. **A note.** It is written and developed there.
   3. **To-dos.** They are taken out of the note, each still linked to the note it came from.
   4. **Sending it.** A note, a passage of it, or a to-do is sent to a project and seat with ⌘↩. This is the same action as Intake (r7 §2.4), from wherever he is writing.
   5. **Coming back.** The to-do shows what became of it: seen, a PR open, CI state, merged. He never goes looking.
2. **Drafts are local. What he sends becomes the record.**
   - Notes, to-dos and meetings are written on the iMac, so writing is instant and works offline.
   - When he sends something, the runtime's intake records the exact bytes and their sha256 (contract v1). The app keeps a link to that record. That keeps contract v1's rule of one truth: the draft is his, and the record is the org's.
3. **The meeting-notes fix (r5 §4) returns to phase 1.** It is the first stage of the loop.
4. **The editor's foundation is decided in phase 1, not phase 5.** Authoring is central now, and building more on an editor we may replace would be work done twice.
   - **A spike compares the existing editor with STTextView on TextKit 2.** It uses his real notes and a 5,000-line markdown file, and measures:
     - keystroke latency;
     - pasting a large markdown document;
     - scrolling;
     - IME;
     - how faithfully markdown survives the round trip.
   - **The spike also proposes whether notes are stored as markdown text.** Moving his notes is his decision, and nothing migrates without his yes.
   - **Sublime's feature set** (multiple cursors, find and replace across files) stays in phase 5, on whichever foundation wins.
5. **The sidebar is grouped by the stage of work, not by the kind of data:**
   - capture: Intake, Inbox, Meetings;
   - planning: Today, Upcoming, Anytime, Someday;
   - running: Cockpit and Projects;
   - Logbook.

   The Cockpit is still the home screen. **The stream proposes whether Intake and the to-do Inbox become one capture point,** since both are "things that have arrived but aren't placed yet." The operator decides at the contact sheet.

## 3. The session layer: ours, and replacing tmux (amends r7 §5 q1)

- **We don't attach to tmux, in any phase.** The app's terminal client speaks only to our own session host.
- **Our session host, from day one with a headless emulator** (option B):
  - each actor's PTYs are owned by a small host that runs as that actor's own user, started by R-38's provisioner;
  - it keeps each screen and its scrollback in a headless VT emulator, and sends a snapshot on attach, then streams;
  - it survives the app quitting or crashing.

  Option A, the ring of raw bytes, is not built. It fails on the full-screen agents that every seat runs.
- **The runtime relays between the hosts and the app.** It never spawns another actor's processes itself (R-38 §2.6).
- **tmux stays only until each actor moves to the session host,** at a committed pause, one at a time. The rule in R-37, R-38 and R-39 that every stream runs in tmux becomes interim.

**For the elders:** this is the operator's direction to retire tmux. The session host is the runtime's to build (ZEO-RT), with its Go dependencies (`creack/pty` and a VT emulator) ruled there. ZEOAPP builds the client and proposes the protocol with ZEO-RT.

## 4. Approvals without a GitHub credential in the app (amends charter §6 and r7 §6 item 2)

Charter §6 had approvals use his GitHub credential from the iMac's Keychain. **His direction withdraws that: the app holds no GitHub credential.** So his approvals need another route. This is the one I'd put before the elders:

1. **The iMac holds a Secure Enclave key.** It can't be exported, and it signs only after Touch ID. It is not a GitHub credential. It signs one approval intent: this repo, this PR, this exact head, approve or merge, and the time.
2. **An approver service in its own boundary** (R-38) holds his GitHub credential on a remote Mac. It acts **only** on an intent that carries his signature, checked against his pinned public key, for that exact head, once. It logs each act with its commit (charter §6).
3. **What stays true:**
   - only he approves, with Touch ID for each act;
   - no seat, script or runtime can approve;
   - nothing bypasses gold's rules.

   The GitHub credential simply lives behind a wall on a remote Mac, instead of in the client.

The elders rule on this, with the trusted build path (r4 §3, r7 §6 item 7). A client that can ask for an approval has to be a client he can trust. **Approvals stay in phase 3.**

**Today the app holds two keys, and neither is a GitHub credential:** its SSH key to `zeo-gateway` (contract v1 §2), and, once ruled, the Secure Enclave approval key.

## 5. The build sequence (amends r7 §3)

**Phase 1: the Cockpit, Intake and the authoring loop.**
1. **The shell** (r6 step 2), with §2.5's sidebar, the palette and the menus. Its contact sheet goes to the operator.
2. **Intake, and sending from a note or a to-do** (§2.1 d), against `intake.*`. It shows "Not delivered" until the runtime serves intake.
3. **The meeting, the note and the to-dos as one flow** (§2.1 a–c), including r5 §4's fix. Its contact sheet goes to the operator before any SwiftUI for a changed screen.
4. **The editor spike** (§2.4). It reports, and the operator decides.
5. **The Cockpit,** on its labelled stand-in, until the runtime serves it. That includes each sent item's status coming back (§2.1 e).

**Done when:** he runs a real meeting, turns its notes into to-dos, sends one to a seat on DuckTyper, profrod.ai or Rasa, and sees its PR come back on the to-do, without leaving the app. It is judged by him.

**Phases 2 to 5 are as r7 set them.** Phase 2 is the session host of §3. Phase 5 is the Sublime-grade editor, on the foundation phase 1 chose.

## 6. What happens next

**ZEOAPP:**
1. Record this ruling verbatim, with its sha256.
2. Work phase 1 in the order of §5.
3. In its next SOW, propose:
   - the contract additions (r7 §6 item 1);
   - the status that flows back to a sent to-do (`intake.status` or equivalent);
   - the session protocol, with ZEO-RT.

**The operator:**
1. Send this ruling to ZEOAPP, and post it on issue #740.
2. Bring §3 and §4 to the elders, with r7 §6.
3. Give the Screen Recording grant, if he hasn't yet.
