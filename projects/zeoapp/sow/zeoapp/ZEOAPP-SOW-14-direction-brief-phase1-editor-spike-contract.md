---
sow: zeoapp
n: 14
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-26
updated: 2026-09-26
requested_by: "projects/zeoapp/briefs/zeoapp-operator-direction-brief-2026-09-26.md (the operator's direction brief), projects/zeoapp/briefs/zeoapp-steward-ruling-r7-direction-brief-2026-09-26.md (steward ruling r7), projects/zeoapp/briefs/zeoapp-steward-ruling-r8-operator-answers-r7-2026-09-26.md (steward ruling r8), operator 2026-09-26 'the elders have spoken and have more orders and guidelines for you'"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: f2b80202
last_head_work_repo: 78b42304
open_questions:
  - id: zeoapp#14#o1-capture
    q: "To the operator: faithful capture is refused on eng-uk-0006. ZeoCapture reports 'The user declined TCCs', and the newest screens build has lost its own grant. At that Mac's screen: Screen & System Audio Recording, remove every ZeoCapture and Zeo Screens entry, add /Users/zeobuild/Applications/ZeoCapture.app (now the only one there) and switch it on. Phase 1's contact sheet waits on this (r6 §3.4)."
    status: OPEN
  - id: zeoapp#14#o2-authoring-mock
    q: "To the operator: approve, or change, the authoring-loop mock (§3, evidence mocks/authoring-loop-mock-v1.html) before any SwiftUI for r8 §5 step 3."
    status: OPEN
  - id: zeoapp#14#o3-editor
    q: "To the operator, from the editor spike (§4): keep today's editor foundation (NSTextView, TextKit 1) through phase 4 and test STTextView again at phase 5, on multiple cursors? And may notes that round-trip losslessly be stored as markdown text (§4.3), with nothing migrated before he says yes?"
    status: OPEN
  - id: zeoapp#14#o4-contract
    q: "To ZEO-RT and the elders: the contract additions in §5 (projects.*, work.*, seats.*, needs.*, intake.status and origin, and the session protocol)."
    status: OPEN
  - id: zeoapp#14#o5-steward-r5
    q: "To the operator: steward r5 (sha256 c4f3b6ce…ee9d03) is still not on the issue. r8 §2.3 brings its §4, the meeting-notes fix, back into phase 1."
    status: OPEN
next_three_acts:
  - "operator: the capture grant (o1), the mock (o2) and the editor decision (o3)"
  - "ZEOAPP: phase 1's faithful contact sheet, reviewed image by image against r6 §4 and r7 §2.8, then to the operator; then step 3 once the mock is approved"
  - "ZEO-RT and the elders: the contract additions (o4)"
ledger:
  - claim: rulings-recorded
    state: FINDING
    commit: 69eba3e9
    check: "projects/zeoapp/briefs/: the direction brief sha256 8679f2e6660825be8d6383faa884486ffb15875216902a90a59f928e4553368c (the hash r7 §0 names), r7 e0add178a34d9c127fef629e9af088b50529ee3971ff4a02a7a8944e983f465d, r8 093559929d6bb0bef7fcd776f24bb4a010cecc28f278d522a281bbf2f3a87063, R-38 40733c4d3f30f6ee1a40849c599c1d52785ffee1585e036a721b26a17c0e7953, R-37 amendment 1 a5599b0face145dc1b3a434d55542fdde275b6f0c55eac5fa776f7ccd166b028"
  - claim: phase1-gate
    state: FINDING
    commit: f2b80202
    check: "evidence ZEOAPP-SOW-14/gate-runs/gate-78b4230.result: make verify with app-test on zeoapp PR #13 head 78b42304f9b06a2aabe9412134844836d80faa14: exit 0 in 441 s; log sha256 cc54b8a5b5e823332db30ec5145dec1df3ba3fb7721e4f05cfbfd6ef3ca970de"
    gate: "make verify, recorded per the elders' SOW-41 ruling B.1"
  - claim: launch-to-cockpit
    state: FINDING
    commit: f2b80202
    check: "evidence ZEOAPP-SOW-14/screens/measure-and-diagnosis.log: 571 ms and 774 ms from launch to a usable Cockpit, on two fresh launches on eng-uk-0006 (target under 1 s, r7 §2.9)"
  - claim: editor-spike
    state: FINDING
    commit: f2b80202
    check: "evidence ZEOAPP-SOW-14/editor-spike/numbers.json, from zeoapp branch zeoapp/editor-spike-2026-09-26 at 079b87c4, run on eng-uk-0006; inputs.txt names the corpus"
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` on the capture grant, the mock and the editor decision · **Lifecycle:** HANDOVER · **Rev:** a

# ZEOAPP-SOW-14: the direction brief, phase 1 underway, the editor spike and the contract proposal

## 1. What arrived

**The operator, in chat, 2026-09-26:** "… once you finish, the elders have spoken and have more orders and guidelines for you". I finished SOW-13 first, then read these. Each is filed verbatim in `briefs/` (`69eba3e9`):

| Document | sha256 |
|---|---|
| The operator's **ZEO App Direction Brief** (#740, posted twice with the same bytes) | `8679f2e6…53368c`, the hash r7 names |
| Steward ruling **r7**: the operator's direction, and what it changes | `e0add178…3f465d` |
| Steward ruling **r8**: the operator's answers to r7, quoting his words verbatim in its §0 | `093559929d…87063` |
| The elders' **R-38**: every actor in its own boundary, made by tooling | `40733c4d…17c0e7953` |
| The elders' **R-37 amendment 1**: eng-uk-0006 as a development host, `zeodev` | `a5599b0f…ccd166b028` |

**What it comes to:**
- zeoapp is **for Rod, and it is a client.** It holds no GitHub credential and never runs `git`.
- **The Cockpit is home.**
- **Intake is phase 1.**
- **To-dos, notes and meetings stay,** as the start of the authoring loop.
- **tmux is replaced** by our own session host (r8 §3).
- **The design grammar now requires semantic colours and type only** (r7 §2.8).

From R-37 amendment 1: `zeobuild` stays zeoapp's build account, and Pomar comes first on that host. Its windows and restarts take priority.

**The operator merged #12** (the design reset) at 04:53:55Z, as `0ecc8762`.

## 2. Phase 1: where each step stands (r8 §5)

| Step | State | Where |
|---|---|---|
| 1. The shell | **built** | #13 |
| 2. Intake, and sending from a note or a to-do | **built** | #13 |
| 3. The meeting, the note and the to-dos as one flow | **its mock is waiting for the operator** | §3 |
| 4. The editor spike | **done, and reported** | §4 |
| 5. The Cockpit, on a labelled stand-in | **built** | #13 |

**Step 1, the shell:**
- The Cockpit is the home screen.
- The sidebar is grouped by stage of work: Capture, Planning, Running, Done.
- Records and Threads leave the sidebar; they open from the Cockpit, a project page, ⌘P, or ⌥⌘R and ⌥⌘T.
- ⌘⇧P opens the command palette, and ⌘P the switcher.
- A Go menu holds every place with its shortcut, all from one table.
- The window uses `NavigationSplitView`.
- The palette is semantic, with no hex, and titles use text styles instead of point sizes.

**Step 2, Intake and sending:**
- Paste, see it rendered, choose a project (⌘K) and seat, and send with ⌘↩.
- Send to Project… (⇧⌘↩) does the same from a note, a passage or a to-do.
- Everything is kept byte for byte, with its sha256 and origin, in the local outbox, marked "Not delivered — the runtime isn't serving intake yet". A to-do shows that status.

**Step 5, the Cockpit:**
- It shows everything that needs him, by kind of need, never by source. Each item has its project, its age and one next action.
- Project pages show PRs with their checks, the default branch's CI, and the project's records and threads. Seats read "not served yet".
- The data comes from `scripts/work-standin-snapshot.sh` (`gh`, read-only, on the seat host): 15 projects and 6 open PRs at the time of writing.

**Where the brief meets its test:** the forcing functions (DuckTyper, profrod.ai, Rasa autopilot) are the Cockpit's own first projects, and the Cockpit orders them by what needs him.

## 3. Step 3's mock: the authoring loop

`mocks/authoring-loop-mock-v1.html` is a UTF-8 page in r6's grammar, in three frames:
1. **A meeting,** with its notes (editable) and transcript (content) on one page. Make To-Dos from Selection (⇧⌘T) and Send to Project (⇧⌘↩) are on the page.
2. **To-dos taken from the note,** each with a link back (↳) and a dot and word for what became of it.
3. **A to-do opened,** with where it came from and what became of it: sent, delivered, seen, PR open, merged. The stages come from `intake.status` (§5.5). Until intake is served, it shows "Not delivered" only.

**No SwiftUI is written for this step before the operator approves it (o2).** The meeting-notes fix r8 §2.3 brings back is steward r5 §4, whose text I still don't have (o5). The fix already in `main` (one click, saved notes, markdown copy) is the starting point.

## 4. The editor spike (r8 §2.4)

The spike is `spikes/editor-2026-09-26` on branch `zeoapp/editor-spike-2026-09-26`. It is not linked into the app, and STTextView is pinned to exactly 2.4.1.

**The setup:**
- each editor in a real window at 1000 × 800 points, on eng-uk-0006;
- the same work on the same text: a real record of 236 lines, typed into, then a 5,000-line corpus of real org records pasted, scrolled and composed into with an IME;
- every timing includes layout and display.

**The numbers** (`editor-spike/numbers.json`):

| | NSTextView (TextKit 1, today's foundation) | STTextView 2.4.1 (TextKit 2) |
|---|---|---|
| keystroke, p50 / p95 / max | 0.10 / 0.13 / 6.2 ms | 0.34 / 0.36 / 0.41 ms |
| 5,000-line paste | 38 ms | 0.7 ms (layout deferred to what's visible) |
| scroll step, p50 | 0.02 ms | 2.1 ms (layout paid while scrolling) |
| IME: a Spanish dead-key accent (´ then e) and Japanese | ok | ok |

### 4.1 A correction in my own harness

The first IME runs reported STTextView **failed**. My harness had put marked text at an explicit position, which is not what an input method does. Run the way an input method runs (the caret placed first, marked text at the selection with `NSNotFound`), it passes. The failure was the harness, not STTextView.

### 4.2 What the numbers say

- Both are far below what a person perceives. A 120 Hz frame is 8.3 ms.
- Today's foundation is faster per keystroke and per scroll step. TextKit 2 trades layout on paste for layout while scrolling.
- **Not measured:**
  - the time from input event to photons;
  - multiple cursors;
  - TextKit 2's known problems with very large documents beyond 5,000 lines.

**My recommendation, and the decision is the operator's (o3):**
- keep today's foundation through phase 4, with no new dependency;
- test STTextView again at phase 5, on what it would add (multiple cursors, and TextKit 2 for huge files).

The licence is GPL-3.0, with a commercial one available. It doesn't matter here: r8 §1 says zeoapp is never shared.

### 4.3 Notes as markdown text (the proposal r8 §2.4 asks for)

- **A note becomes markdown text** when its round trip loses nothing. That is `OperatorMarkdownSource`'s check, already used by Edit as Markdown.
- **A note that would lose something keeps today's document format** until markdown can carry it:
  - attachments as links to files;
  - to-do links as `zeo-task://` links;
  - tables as GitHub tables.
- **Nothing migrates without his yes.** The migration would run once, locally, keeping the original documents.

## 5. Proposed contract additions: `projects`, `seats`, `work`, `needs`, `intake.status` and the session protocol

This is for ZEO-RT and the elders (steward r7 §6 item 1, r8 §6). It extends contract v1 (the elders' r3). Every method below:
- is served only on `operator.sock`;
- is read-only unless it says otherwise;
- advertises itself in `hello` (`projects.v1`, `seats.v1`, `work.v1`, `needs.v1`, `session.v1`).

**The app is a client** (r8 §1). It holds no GitHub credential, never clones a repo and never runs `git`. The runtime on each host derives this state and reads GitHub under contract v1 §4, never with the operator's token.

The labelled stand-in in zeoapp (`scripts/work-standin-snapshot.sh`, which feeds the Cockpit and Project pages) has this shape already, so switching to the runtime means changing only where the data comes from.

### 5.1 `projects.list {org?}` → `{projects: [Project], taken_at}`

```
Project = { project, repo: "owner/name", url, hosts: [host], default_branch, pushed_at,
            health: "failing" | "waiting" | "quiet",
            counts: { open_prs, awaiting_review, failing },
            default_ci: { workflow, conclusion, url, created_at } | null }
```

- One row per repo in the org, whichever host its seats run on (r7 §2.2). `hosts` is shown only in Info.
- **`health` is computed by the runtime,** so the Cockpit agrees with itself while the app is closed.

### 5.2 `work.get {project}` → `{project, worktrees: [Worktree], pulls: [Pull], taken_at}`

```
Worktree = { host, branch, ahead, behind, dirty: bool, seat: SeatRef | null }
Pull     = { number, title, url, author, draft, created_at, updated_at, head_sha,
             review_decision: "" | "REVIEW_REQUIRED" | "APPROVED" | "CHANGES_REQUESTED",
             checks: "SUCCESS" | "FAILURE" | "PENDING" | "NONE" }
```

- **Worktrees** come from `git worktree list --porcelain` and `git status --porcelain=v2 --branch`, run by the runtime on the host that holds them (brief §7.5, r7 §6 item 1). Paths stay on the host; the app gets the branch and the counts.
- **Pulls:**
  - The runtime reads GitHub under r7 §5 q5. Each cycle it sends a conditional REST request per repo (`If-None-Match`; a 304 costs nothing), then one GraphQL query for the repos that changed.
  - ZEO-RT records the real cost per cycle.
  - **`head_sha` is there so an approval intent can name the exact head** (r8 §4).

### 5.3 `seats.list {project?}` → `{seats: [Seat]}`

```
Seat = { seat, actor, host, project, branch,
         state: "running" | "idle" | "stuck" | "errored" | "stopped",
         since, last_output_at, pending: { kind: "decision" | "question", record_path } | null,
         claimed: bool, console_id | null }
```

- **`claimed: true`** until the runtime launches the seat itself (the elders' r4 §3 condition 5, and r5 §4). The app shows "(claimed)" for it.
- **`stuck`** is set by the runtime: no output for longer than the seat's declared quiet window while it has open work. The app computes nothing.

### 5.4 `needs.list {}` → `{needs: [Need], cursor}`, and `events.list` gains `need.changed`

```
Need = { id, kind: "failing" | "review" | "blocked" | "decision" | "unrouted" | "message",
         project, title, since, action: { kind: "open_url" | "open_record" | "open_thread" | "open_intake", target } }
```

- **This is the Cockpit, served whole, sorted by kind and then by age.** The runtime keeps it current while the app is closed, which is the brief's second test: "the app has to work while the operator is away".
- The app renders it. It doesn't re-sort it or invent any of it.

### 5.5 `intake.add` gains `origin` and `client_intake_id`; `intake.status {intake_id}` and `intake.list {origin?}`

```
intake.add {…v1…, origin?: "task/<id>" | "note/<owner>" | null, client_intake_id}
IntakeStatus = { intake_id, sha256, origin,
                 state: "received" | "delivered" | "seen" | "working" | "pr_open" | "merged" | "closed",
                 delivered_to: [seat], message_id | null,
                 pr: { repo, number, url, checks, merged_at | null } | null,
                 updated_at }
```

- **`client_intake_id` makes a retry idempotent.** The app's outbox sends each kept item once, when intake is served. Until then it shows "Not delivered" (r7 §2.4).
- **`origin` is opaque to the runtime.** It lets a to-do show what became of what was sent from it: seen, a PR open, CI, merged (r8 §2.1 e).
- **The runtime links a PR to an intake** only when the seat names the intake in its PR (`Intake: <intake_id>` in the body). A link is never guessed.
- `events.list` gains `intake.updated`.

### 5.6 The session protocol, for the session host (r8 §3), to design with ZEO-RT

- **Hosts and relay:**
  - one session host per actor, running as that actor, started by R-38's provisioner;
  - it keeps each screen and its scrollback in a headless VT emulator (option B, from day one);
  - the runtime relays to the app over `operator.sock`, and never spawns another actor's processes (R-38 §2.6).
- **`session.list {actor?, project?}`** → `{sessions: [{session_id, actor, seat, project, title, cols, rows, alive, started_at}]}`.
- **`session.attach {session_id, cols, rows}`:**
  1. a **snapshot** first: `{cells or an ANSI repaint, cursor, alternate_screen: bool, scrollback_lines}`;
  2. then **frames** of output bytes, each with a sequence number;
  3. and `session.resize` or `session.detach` as needed.
- **Framing** is length-prefixed:
  - type 0: control, JSON;
  - type 1: output bytes;
  - type 2: snapshot.

  Frames are dropped, never queued without bound; a client that falls behind gets a fresh snapshot.
- **No input method in this version.** Typing into a seat's terminal needs its own ruling (contract v1 §6). The operator's own terminal on his iMac needs none (r7 §6 item 4); it is phase 4.
- **Nothing in a session is written to disk or to a log** on either machine (contract v1 §6).

## 6. The gate and the measurements

| Head | Exit | Time | Log sha256 |
|---|---|---|---|
| `f84f317` | 0 | 426 s | `db1fc4cf…07f8ce` |
| **`78b4230`** (#13) | **0** | **441 s** | `cc54b8a5…ca970de` |

- **Launch to a usable Cockpit (r7 §2.9):** 571 ms and 774 ms, measured as an `os_signpost` interval on two fresh launches of the screens build on eng-uk-0006. `make screens` records it every run.
- **The main-thread work per keystroke in Intake** is not measured yet. It comes with the Intake editor's next change.

## 7. Capture, and a diagnosis instead of a guess

**Faithful capture is refused again (o1):**
- ZeoCapture reports "The user declined TCCs", even after the operator re-added it.
- The newest screens build has lost the grant its predecessors had.
- I moved the older ZeoCapture build out of `~/Applications` (kept, not deleted), so there is only one to choose.

**The self-drawn capture can't draw the new sidebar's glass,** so the sidebar looks blank. Rather than guess, `make screens` now describes the list itself. `measure-and-diagnosis.log` shows `SwiftUIOutlineListView rows 35 … hidden false alpha 1.0`: the list is there. So the blank is the capture, not the app. It still can't go to the operator unfaithful (r6 §3.4), so phase 1's contact sheet waits on o1.

## 8. The Things 3 reference (r7 §4)

`things-reference/` holds Cultured Code's own published Mac screenshots: Today, headings, checklists and Quick Find, from `static.culturedcode.com`. It has no install, no purchase and no sign-in.

They are from 2017, and they are crops 1000 px wide, not at the app's 1440 × 900 scale. The contact sheet will show them beside the matching screens, and say so.

## 9. Resume pointer

- **Resting status:** `HELD` on the operator: the capture grant (o1), the mock (o2) and the editor decision (o3).
- **Then:**
  1. phase 1's faithful contact sheet, reviewed, then to him;
  2. step 3 after the mock;
  3. the contract with ZEO-RT (o4).
- **Channel audit:**
  - the operator's words are quoted in §1, and r8 carries his answer to r7 verbatim;
  - the pointer goes on #740;
  - no decision exists only in chat.
