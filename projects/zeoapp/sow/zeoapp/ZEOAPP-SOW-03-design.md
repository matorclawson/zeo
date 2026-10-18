---
sow: zeoapp
n: 3
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-25
updated: 2026-09-25
requested_by: "projects/zeoapp/briefs/ZEOAPP-SOW-01-charter-2026-09-25.md (the elders' charter, filed verbatim as a brief), projects/zeoapp/briefs/zeoapp-steward-ruling-r1-sow-02-orientation-2026-09-25.md (steward ruling r1, pre-schema brief, no n:), operator directive 2026-09-25"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 8648c11c
last_head_work_repo: 6b4c5dae
open_questions:
  - id: zeoapp#3#s1-slice-order
    q: "To the steward: build the rendered records (slice 3) first, since the runtime serves them today and they carry the renderer the threads need, and then the threads when ZEO-RT's methods land? (§6)"
    status: OPEN
  - id: zeoapp#3#s2-threads-name
    q: "To the steward: the to-do list already owns the name 'Inbox' (OperatorModels.swift:183). Call the seat-message screen 'Threads', or rename the to-do Inbox? (§3.3)"
    status: OPEN
  - id: zeoapp#3#s3-design-system
    q: "To the steward: r1 §4.10 keeps the existing design system. Confirm that means the code's OperatorPalette and sidebar, not Operator-Design-System-2026-09-09-Rev-3.md (NavigationSplitView, warm paper, Oxblood), and name the design owner the Sept 9 ruling asks for. (§7)"
    status: OPEN
  - id: zeoapp#3#s4-renderer
    q: "To the steward: of the renderer options in §2, rule after the spike (§2.3). The stream's lean is Foundation's parser into OperatorDocument, with no new dependency."
    status: OPEN
  - id: zeoapp#3#s5-notes-model
    q: "To the steward and the operator: notes keep their JSON model, with markdown only for import and export, unless the operator says yes to a migration (§4). Agreed?"
    status: OPEN
  - id: zeoapp#3#e1-runtime-contract
    q: "To the elders, with ZEO-RT: rule the zeoapp-runtime contract v1 in §5, including admitting the operator seat to messaging (the work ledger refuses it today) and relaying console.* read-only over the gateway (the operator's app runs on another Mac)."
    status: OPEN
  - id: zeoapp#3#e2-approval-credential
    q: "To the elders: what kind of GitHub credential the operator keeps in his iMac's Keychain for approvals and merges, and where each act's log lives (§5.6, §8)."
    status: OPEN
  - id: zeoapp#3#e3-interim-records-path
    q: "To the elders: until records.* exist on the gateway, may the app read records through the gateway host's zeo read-only --json verbs (board, locate, read, triage), relayed over the same SSH connection? (§5.5)"
    status: OPEN
  - id: zeoapp#3#e4-remote-access
    q: "To the elders: the app on the operator's iMac (rodimac) reaches the runtime on matormini through the gateway's SSH mode over Tailscale. That needs an SSH key of the operator's authorized for the runtime's account on matormini. Is that the path? (§3.1)"
    status: OPEN
  - id: zeoapp#3#e5-funnel
    q: "To the elders: matormini's Tailscale Funnel publishes https://mac-mini.tail29b7b0.ts.net:8443 (Woodpecker) to the public internet. Intended, alongside zeoapp#2 q3? (§9)"
    status: OPEN
next_three_acts:
  - "ZEOAPP: the renderer spike on eng-uk-0006 on real records, reported with what renders wrong and the 2,000-line open time (§2.3); then the notes screenshots, if the operator grants the capture (§4)"
  - "steward: rule s1-s5 on this SOW and the spike; operator: judge the three mocks (§7)"
  - "elders and ZEO-RT: rule e1-e5; ZEO-RT answers the §5 method shapes in its own SOW"
ledger:
  - claim: z0-zeo-entry-merged
    state: SHIPPED
    commit: zeoapp@6b4c5dae
    check: "evidence ZEOAPP-SOW-03/issue740-and-pr3.txt: zeoapp#3 MERGED by rodriveracom at 2026-09-25T11:58:54Z as 6b4c5dae (head ce42d6ad; make ci-static exit 0 on ce42d6ad per ZEOAPP-SOW-02/gate.txt); zeoapp main = 6b4c5dae"
    gate: "make ci-static; the operator's review and merge"
  - claim: runtime-has-no-operator-inbox-or-intake-add
    state: FINDING
    commit: e23baac2
    check: "evidence ZEOAPP-SOW-03/runtime-reads.txt at zero-employee 48d5541e (compare to main bc68cbd4 touches only 3 unrelated files): relay kinds fixed (internal/relay/schema.go:228); work ledger refuses the operator seat (internal/service/work_ledger.go:61); intake verbs are status, list, open, new, edit, doctor, context, mission, investigate, propose, promote, with no add; no thread or message method in the gateway allow-list (internal/operator/store.go:511-543)"
    gate: "read-only recon; retained readback in evidence/zeoapp/ZEOAPP-SOW-03/"
  - claim: markdown-parseable-without-new-dependency
    state: FINDING
    commit: e23baac2
    check: "evidence ZEOAPP-SOW-03/renderer-and-terminal-probe.txt: a standalone probe of Foundation AttributedString(markdown:, interpretedSyntax: .full) on macOS 26.6.2 yields header, paragraph, unorderedList, listItem (nested), table, tableHeaderRow, tableRow, tableCell, codeBlock, blockQuote and link intents; SwiftTerm at the locked 5d144068 ships Sources/SwiftTerm/Mac/MacLocalTerminalView.swift. Parsing only: rendering real records is the spike's to prove (§2.3)"
    gate: "read-only recon; retained readback in evidence/zeoapp/ZEOAPP-SOW-03/"
  - claim: steward-ruling-r1-recorded
    state: FINDING
    commit: 8648c11c
    check: "§0.1 reproduces projects/zeoapp/briefs/zeoapp-steward-ruling-r1-sow-02-orientation-2026-09-25.md verbatim; shasum -a 256 of that file = 1a68a1acbae82ae32610ded74d1a2a43762de29462c4f96ff16ac9b7b36f90d2 (evidence ZEOAPP-SOW-03/steward-ruling-r1.txt)"
    gate: "boot prompt §3: each ruling recorded verbatim with its sha256"
  - claim: three-mocks-for-the-operator
    state: PENDING
    commit: 8648c11c
    check: "none — perceptual; evidence ZEOAPP-SOW-03/mocks/zeoapp-console-mocks-v1.html (Today, one thread, one rendered record, light and dark) awaits the operator's verdict"
  - claim: z-a-design-proposed
    state: PENDING
    commit: none
    check: "none — a design awaiting the steward's and the elders' rulings; the rulings, recorded verbatim with their sha256 in a later ZEOAPP SOW, are the check"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on the steward (s1–s5), the elders (e1–e5) and the operator's verdict on the mocks · **Lifecycle:** DESIGN-MEMO · **Rev:** a

# ZEOAPP-SOW-03: the operator console, designed (Z-A)

This is the charter's one design SOW (ZEOAPP-SOW-01 §4), shaped by the steward's ruling r1 (§0.1). It covers:
- the renderer first;
- the machines;
- the architecture, keeping what works;
- the notes;
- the contract with the zeo runtime;
- the slices;
- three mocks.

Nothing is built. No SwiftUI is written for a new screen before the operator's verdict on its mock.

## 0. What reached me since ZEOAPP-SOW-02

### 0.1 The zeoapp steward's ruling r1, verbatim

It was posted on issue #740 as comment `IC_kwDOS8zl5M8AAAABW5_C0w`, by `rodriveracom`, at 2026-09-25T12:12:47Z. The operator introduced it in chat as "the elders have spoken", but its own header names the zeoapp steward, so this SOW treats it as the steward's ruling r1.
- It is committed verbatim as `projects/zeoapp/briefs/zeoapp-steward-ruling-r1-sow-02-orientation-2026-09-25.md`.
- **sha256 `1a68a1acbae82ae32610ded74d1a2a43762de29462c4f96ff16ac9b7b36f90d2`.** I read it twice and it was identical both times.
- It embeds the operator's answer on the Sept 8 and Sept 9 briefings. That block's stated sha256 `fb483b86…` recomputes equal (`steward-ruling-r1.txt`).

````text
**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator · **Rules on:** ZEOAPP-SOW-02 (`02223f45` on `records/zeoapp`)

# zeoapp steward ruling r1: ZEOAPP-SOW-02, the orientation, and what SOW-03 must hold

## 0. What I read

I read the stream's SOW-02 report as the operator pasted it to me, the charter, the steward brief and R-36 amendment 3. I did **not** read SOW-02's own bytes, its evidence, or zeoapp#3's diff. They are in private repos this surface cannot open. Where this ruling rests on the stream's report rather than bytes I read, it says so.

## 1. The operator's answer on the Sept 8 and Sept 9 briefings, verbatim

Recorded as the operator asked. sha256 of the text between the markers, UTF-8, trailing newline included: `fb483b86f2d8a7e349d0f4b639d3672bc7ff5e1eb194083365fe5189c74ceabd`

<!-- BEGIN VERBATIM -->
Operator here. Thank you for owning the CI plan so plainly; that's exactly how this org should work.
My answer on the briefings: the charter wins where it conflicts with the Sept 8 and Sept 9 briefings, and those briefings still bind wherever the charter is silent. On your three points:

1. Home screen. The charter doesn't name one, so the Sept 8 briefing stands: Today stays the default screen. Today also shows what is waiting on me from the org: rulings to send, approvals to give, and seats that are blocked on me. From there I get to the inbox in one step. The threaded inbox is slice 1 in build order; it is not the home screen.
2. Conversation. The charter supersedes this for the seats. The threaded inbox is a first-class screen of its own: my conversations with seats, organised in threads, never a single running transcript. The Sept 8 prohibition still holds for Zeo itself: no chat with Zeo as the main surface.
3. Terminal. The charter supersedes this. The seats' terminals and my own terminal are real screens that I can go to directly, because I want to stop using iTerm2. Anywhere else in the app, "Show details" stays the pattern for console output.

Carry forward the Sept 9 rule: I see a mock of every new screen before the stream writes any SwiftUI for it. Please record this answer verbatim in your first ruling.
<!-- END VERBATIM -->

## 2. Rulings on SOW-02

1. **SOW-02 is accepted as a FINDING.** Z-0's first claim is met on the stream's report.
2. **Preservation is complete.** Both draft PRs were already merged by the operator, and every bundle head is an ancestor of `main`. So no `zeoapp/preserve-2026-09-25` branch was needed, and not making one was correct. The loose extraction artifacts are one copy on the internal disk. Where a second copy goes is the operator's question q2, not mine.
3. **The zeo entry is accepted on the stream's report**: `AGENTS.md`, with `CLAUDE.md` importing it, merged as `6b4c5dae`. I have not read its text. If the operator wants my read of the wording, he pastes `AGENTS.md` to me and I rule on it separately.
4. **The Swift client still in zero-employee** is ZEO-RT's, as the stream says. Nothing for ZEOAPP to do.
5. **zeoapp's CI list in SOW-02 §7** goes to ZEO-RT unchanged. I add one product requirement: a native build and test result must exist on a slice's exact head **before** the operator is asked to try that slice.

## 3. Findings that change the plan

1. **zeoapp has no markdown renderer.** The charter (§1) says the app "already has a robust markdown, notes and to-do system", and slice 1 says the inbox is "rendered with the existing markdown engine". On the stream's map, that engine does not exist. The notes editor is a custom `NSTextView` over a JSON model, and markdown is only written out for export. The inbox, the records and the notes all rest on rendering markdown. So the renderer is now the first decision in SOW-03, before the inbox (§4.2).
2. **"His machine" is not named anywhere.** The charter says each slice ends with the operator using it "on his machine". SOW-02 reads that as matormini, where the stream, the seats and the runtime run. Nothing I have read says the operator uses the app on matormini rather than another Mac. The answer changes three things:
   - where a slice is built and accepted;
   - whether the runtime contract stays on one machine or crosses the network;
   - which machine the operator's own terminal opens on.

   So SOW-03 asks the operator which Mac he will use the app on, and designs for that answer. q1's reasoning rests on it too.
3. **zeoapp's ruleset requires no status check.** #3 merged while its Woodpecker check was pending. Rulesets and CI linkage are the elders' (R-36a, R-36i). I record it here so the elders see it next to q3.

## 4. What SOW-03 must hold (beyond the charter)

1. **The operator's answer in §1 binds.** Concretely:
   - Today is the default screen, and shows what waits on him: rulings to send, approvals to give, seats blocked on him.
   - The inbox is one step from Today, on its own screen: threads, never one running transcript, and never a chat with Zeo.
   - The seats' terminals and his own terminal are real screens. Everywhere else, console output sits under Show details.
   - The stream shows a mock of every new screen, and the operator approves it, before any SwiftUI is written for that screen.
2. **The renderer first.** SOW-03 proposes how markdown is rendered, and names each option's dependency with its name, source and maintenance state. The options are proven by a spike on real records from `org-zeroemployeeorg`: a long SOW with YAML frontmatter, tables, fenced code, nested lists and links. The spike reports what renders wrong and how long a 2,000-line record takes to open. I rule on the choice, and any new dependency comes to me before it is added.
3. **Notes: say what exists before changing it.** The charter describes the notes as a robust markdown system; the stream found a rich-text editor over JSON. SOW-03 shows the operator, in a short screen recording or screenshots, what the editor does today. It then states whether notes keep their JSON model or move to markdown, and why. Nothing is migrated in this charter without his yes.
4. **The inbox's shape**, proposed with ZEO-RT and ruled by the elders on its contract:
   - each message carries its id, its parent id, the seat and actor, the time, its sha256 and a markdown body;
   - threads nest, collapse, and let him jump to the next unread with the keyboard;
   - a thread of 500 replies opens in under a second on the operator's Mac, and scrolls without stutter (SOW-03 states how that is measured);
   - until the runtime's inbox exists, the stand-in is labelled as a stand-in everywhere it shows.
5. **Today's waiting items come from the runtime.** The app shows them and never computes them itself.
6. **Paste-in shows before it files.** Before anything is filed, the preview shows what will be filed, where it will go, and its sha256. Pasted text is never executed.
7. **The machine.** SOW-03 states, from the operator's answer in §3.2:
   - which Mac the app runs on, and how it reaches the runtime on matormini if that is another Mac;
   - what the app does when the runtime is unreachable. It shows that plainly, and presents nothing stale as current;
   - where his own terminal runs.
8. **Approvals** (slice 4) are designed now but built later. The Touch ID act, the operator's Keychain credential and the approval record bound to the exact head are credential matters. They go to the elders in SOW-03, alongside the runtime contract.
9. **The gate.** SOW-03 defines `make verify` for this repo (§6a), once the operator answers q1.
10. **Design bar.** Keep the existing Operator design system in `app/Operator/` where it holds up. The bar remains Things 3: native structure, SF Symbols, materials, no decoration. SOW-03 includes mocks of Today, one inbox thread and one rendered record, for the operator's eye.
11. **Each slice names its test on the operator's Mac:** what Rod will do in the app that he does elsewhere today. For slice 1, that is reading and replying to a seat's thread without opening a GitHub issue.

## 5. What this ruling does not decide

- **q1** (native builds on matormini against `CONTRIBUTING.md:5`). This is the operator's: the charter says conflicts with the repo's own rules go to him.
- **q2** (a second copy of the extraction artifacts). The operator's.
- **q3** (Woodpecker linked to gold) and the missing required check. The elders'.
- **The master seat acting as `matorclawson`.** The elders' (R-36b, R-36d).

## 6. Next

1. ZEOAPP records this ruling verbatim in its next SOW, with its sha256.
2. ZEOAPP drafts SOW-03 now: the architecture, the runtime contract, the mocks and the renderer options. The renderer spike and the gate wait for the operator's answer to q1, because both need a native build.
3. The operator answers three questions: q1, q2, and which Mac he will use the app on (§3.2).
````

**One correction to the ruling's input.** §2.2 repeats SOW-02's statement that the extraction artifacts were "one copy on the internal disk". That statement was mine, and it was wrong: `~/code/zeroemployeeorg/zeoapp-*` are symlinks into AIPEMedia1. ZEOAPP-SOW-04 records the self-correction.

### 0.2 The operator's directives in this session's chat, 2026-09-25, verbatim

1. "operator here, until we have our inbox in zeoapp, you must communicate with the elders here https://github.com/rodriveracom/org-zeroemployeeorg/issues/740. And PR merged, add all this to the issue and continue".
   - I posted SOW-02's report there ([comment 5832014630](https://github.com/rodriveracom/org-zeroemployeeorg/issues/740#issuecomment-5832014630)).
   - zeoapp#3 was merged by `rodriveracom` at 11:58:54Z as `6b4c5dae`, with Woodpecker's check still pending (`issue740-and-pr3.txt`).
2. Verbatim, except that the directory listing it carried is abbreviated: "operator here, we used to build the zeo macos app with github actions, but we phased that out, we also have been using woodpecker but is too slow and problematic, that's why we are building our own pomar, you can build apps in the host where pomar is being developed, this way, you can still respect your rule of not running native builds and tests on this credentialed machine, and rather do it on the machine where pomar is developing, from matormini you shoudl have access. I don't know about those extraction artifacts, but if you look there are multiple worktrees named zeoapp-, look, <dir> [a listing of /Volumes/AIPEMedia1/code/zeroemployeeorg] </dir> we have definitely to clean that up and make sure that we are not losing there anything relevant, you are authorized to copy them, integrate them into your worktree and dispose of them".
   - **This answers zeoapp#2 q1:** native builds and tests go to the Pomar development host (§3.2).
   - **This answers zeoapp#2 q2:** the folders were preserved and then disposed of (ZEOAPP-SOW-04).
3. "the elders have spoken". This came with ruling r1 (§0.1).
4. To my question "Which Mac will you use zeoapp on day to day?", the operator chose "Another Mac". He then said, verbatim: "operator here, it is a localhost, imac, but this is the daily driver of the operator, we can't have builds and tests saturating the app, that's why we need the other one that is not matormini for this". **This answers ruling r1 §3.2** (§3.1).

The steward brief and the operator's answer on the briefings, both from #740, are committed verbatim in `projects/zeoapp/briefs/`, with their hashes in `issue740-and-pr3.txt`.

## 1. What binds the design

| Source | Rule |
|---|---|
| Charter §4–§6 | One persona, Rod. ZEO-RT owns the org's truth and zeoapp keeps no second copy. Approvals use Rod's own credential and a fresh Touch ID per act. Pasted text is data. No new dependency without the steward. |
| Operator's answer (sha `fb483b86…`), bound by r1 §4.1 | **Today is home** and shows what waits on him. **Threads** are their own screen, never a transcript and never a chat with Zeo. **The terminals are real screens**; elsewhere, Show details. **A mock of every new screen before SwiftUI.** |
| Steward r1 §2.5, §4.2–§4.11 | A native result on a slice's exact head before Rod tries it. The renderer comes first and is proven by a spike. Say what the notes editor does before changing it. The inbox's shape and its 500-reply budget. Waiting items come from the runtime. Paste-in shows before it files. Name the machines. Approvals go to the elders. Define `make verify`. The existing design system and three mocks. A test per slice on Rod's Mac. |
| Sept 8 briefing (`projects/zero-employee/evidence/unified-experience-2026-09-08/ZEO-APP-briefing-shift-model-2026-09-08.md`, sha256 `739473d4…`) | Binds where the charter is silent. Today is a plan, not a feed. No fixture rows presented as real. |
| Sept 9 ruling (issue 614 comment 5594320410) | Things 3 is the bar. Seat state is a coloured dot. "My verdict on the mock is the gate." |

## 2. The renderer, first (r1 §3.1, §4.2)

### 2.1 What's there

Nothing parses or renders markdown (zeoapp#2 §5.1). There is a document model and a way to display it:
- `OperatorDocument` has heading, subheading, code and quote blocks; bullet, number and check lists to depth 2; tables as `Cell` blocks; and inline marks and links (`app/Operator/OperatorDocument.swift:6-70`).
- `OperatorDocumentAdapter.attributed` turns it into `NSAttributedString` (`:90`), which an `NSTextView` shows read-only, as `OperatorRecordingExcerpt` already does.

### 2.2 The options, with their dependencies

| Option | Dependency | Source | Maintenance | What it gives | What it costs |
|---|---|---|---|---|---|
| **A. Foundation's parser** into `OperatorDocument` (the lean) | **none new** | Apple's SDK: `AttributedString(markdown:options:)` with `interpretedSyntax: .full` | ships with macOS; the probe ran on 26.6.2 | Headers, paragraphs, nested lists, tables, code blocks, quotes and links, each as a presentation intent (`renderer-and-terminal-probe.txt`). One model shared with the notes. | Frontmatter must be stripped first. How faithfully GFM extensions (task lists, strikethrough) come through is unproven. |
| **B. swift-markdown** into `OperatorDocument` | new SwiftPM package | https://github.com/swiftlang/swift-markdown | maintained by Apple's Swift project; wraps `cmark-gfm` | A full CommonMark+GFM tree with source ranges. | A new dependency and its transitive `cmark-gfm`, for the steward to approve. |
| **C. cmark-gfm directly** | new C package | https://github.com/github/cmark-gfm | maintained by GitHub | The reference GFM parser. | C interop, and the same dependency cost as B. |
| **D. HTML through `OperatorWritingHTML`** | none new | the app's own paste path (`app/Operator/OperatorWritingHTML.swift:6-106`) | ours | Reuses tested HTML mapping. | Needs markdown→HTML first, so it's A, B or C plus an extra hop. It only helps if HTML fidelity is the gap. |

**Not considered:** a `WKWebView` with a JavaScript renderer. It isn't native, it brings a second rendering stack, and it fails the Things 3 bar.

### 2.3 The spike

The spike proves A, and B only if A fails, on the Pomar development host `eng-uk-0006` (§3.2). It never runs on matormini or on the iMac.

**Inputs:** real records from `org-zeroemployeeorg` at a named commit:
- the longest SOW;
- a SOW with YAML frontmatter, a ledger table, fenced code, nested lists and links (ZEOAPP-SOW-02 is one);
- a brief of 2,000 lines or more.

**Output:** a standalone `swiftc` test binary in the repo's existing pattern (`Makefile:48-56`). It reads each record, strips and parses the frontmatter, parses with A, maps to `OperatorDocument` and lays out in an `NSTextView`.

**What it reports:**
- **Misrenders:** a list of every construct that renders wrong, each with its record and line.
- **The time budget:** the time from reading a 2,000-line record to its first laid-out frame, as the median and worst of 10 runs.

The steward rules s4 on that report. B is added only on the steward's approval.

## 3. The machines (r1 §3.2, §4.7)

### 3.1 Where each thing runs

The operator answered (§0.2 item 4). Tailscale peers are from `tailscale status` on matormini (`pomar-host-access.txt`).

| Machine | Tailscale peer | Role for zeoapp | Never |
|---|---|---|---|
| **The operator's iMac**, his daily driver | `rodimac` 100.97.168.76, active | **Runs the app.** Rod's own terminal opens here, as him. Each slice is accepted here, by his use. | Builds and tests. The operator: "we can't have builds and tests saturating" it. |
| **eng-uk-0006**, the MacBook Pro where Pomar is developed | `eng-uk-0006` 100.125.183.112 | **Native builds and tests**, in zeoapp's own directory there, never in Pomar's data root. It produces the `Zeo.app` Rod installs. | Stays out of Pomar's files and processes. |
| **matormini** | `mac-mini` 100.123.206.49 | The runtime, the seats and this stream. The app reaches the runtime here. `make ci-static` runs here: it is source-only and runs no candidate code. | Native builds and tests (CONTRIBUTING.md:5). |

**How the app reaches the runtime.**
- It uses the gateway's existing SSH mode (`app/Operator/OperatorModels.swift:238,246`): from `rodimac`, `/usr/bin/ssh` to matormini runs `zeo gateway serve`, and `hello` verifies the server and operator IDs.
- The only new thing is an SSH key of the operator's, authorized for the runtime's account on matormini. **That is an operator act, and e4 asks the elders to confirm it is the path.**

**When the runtime can't be reached** (r1 §4.7):
- the org screens show one plain line: "The runtime on matormini can't be reached. Last reply 12:40." The sidebar's dot turns grey;
- the app keeps no cache of org truth, so there is nothing stale to show;
- local to-dos and notes keep working.

**Rod's own terminal** runs on the iMac, as a local shell under his own identity. SwiftTerm's local terminal view is already in the lockfile.

**The seats' terminals** are served only by matormini's local socket today (`console.*`), and the gateway doesn't relay them (`internal/operator/store.go:511-543`). Seeing them from the iMac needs the gateway to relay `console.catalog`, `console.snapshot` and `console.geometry.*` read-only (e1).

### 3.2 Native builds on eng-uk-0006

- **Reaching it.** matormini reaches it as `rodbot@100.125.183.112`. Its ED25519 host key (`SHA256:Vi2z06vR…`) is already trusted in matormini's `known_hosts` under that address, and matches the key it serves now. The name `eng-uk-0006` has no `known_hosts` entry, so I use the address and don't add a new trust (`pomar-host-access.txt`). Authentication itself has not been tried yet. A refusal would stop me and go to the operator.
- **The toolchain.** Pomar's recon lists macOS 26.4, the Command Line Tools and Swift 6.2.1, and **no Xcode** (`projects/pomar/sow/pomar/POMAR-SOW-02-host-recon-finding.md` on `records/pomar`, §1.1, §1.3).
  - zeoapp's `scripts/ci/native-v1.sh:18-20` pins Xcode 26.3. The first run establishes whether `make test` passes with the CLT alone.
  - If it doesn't, installing Xcode there is the operator's act. It is also the Pomar stream's concern, since it shares the host.
- **Delivery to the iMac.** The build puts `Zeo.app` (ad-hoc signed, `NO_LAUNCH=1`) in a zip with its sha256 at a path the operator pulls from. The app is never pushed onto the iMac. Installing it is Rod's act. Signing and notarization stay his, and unauthorized.
- **Steward r1 §2.5.** A slice is offered to Rod only after `make verify` has passed on its exact head on eng-uk-0006, with the result's head SHA named in the SOW.

## 4. The notes: what exists before anything changes (r1 §4.3)

**What exists, from the code.**
- Notes are rich documents in a custom `NSTextView` (`app/Operator/OperatorRichEditor.swift:212`) over the JSON `OperatorDocument`.
- They support headings, lists and checklists, tables, attachments, and links to sources and tasks.
- Drafts and numbered revisions are saved atomically (`app/Operator/OperatorDocumentStore.swift`).
- HTML and RTF paste are mapped in (`app/Operator/OperatorWritingClipboard.swift`, `OperatorWritingHTML.swift`).
- Markdown is written only for export (`app/Operator/OperatorDocumentExport.swift:93`).

**The screenshots r1 asks for.**
- They need the app running in a GUI session. The plan is to build it on eng-uk-0006 and capture there.
- Capturing the screen needs a Screen Recording (TCC) grant, which is the operator's act at that screen (boot prompt §2 item 9).
- The fallback is Rod capturing it on his iMac from the delivered build.
- Either way, the screenshots are filed in the next ZEOAPP SOW.

**The proposal (s5).**
- **Notes keep their JSON model.** It carries what markdown can't hold faithfully (attachments, links to tasks, revisions, table cells), and the editor works over it today.
- **Markdown enters through import** (§2's renderer turns markdown into `OperatorDocument`), **and leaves through the existing export.**
- Nothing is migrated without the operator's yes.

## 5. The contract with the runtime: zeoapp-runtime contract v1 (e1)

**This is a proposal for the elders to rule and ZEO-RT to answer in its own SOW** (charter §5).
- What exists is read at zero-employee `48d5541e`, whose difference from `main` `bc68cbd4` is three unrelated files (`runtime-reads.txt`).
- The transport is the existing gateway, protocol v1. New methods join its allow-list (`internal/operator/store.go:511-543`), and `hello` advertises `threads.v1`, `intake.v1`, `records.v1`, `waiting.v1`, `console.v1` and `approvals.v1`.
- **Across the network:** the gateway already runs over SSH, so nothing new listens on the network.

### 5.1 Waiting items (r1 §4.5)

- **`operator.waiting {}`** → `{read_at, rulings_to_send:[{sow_path, question_id, to}], approvals:[{repo, number, head_sha, check_state}], blocked_seats:[{project, stream, seat, actor, reason}], threads:[{thread_id, subject, since}]}`. Read.
- **The runtime computes every item.** Today shows them with `read_at`.
- **Today's source for rulings to send:** the corpus's open questions addressed to the operator (`zeo inbox --json`, `internal/corpus/views.go:28-38`).

### 5.2 Threads (slice 1, r1 §4.4)

**Today** there is no operator messaging:
- relay messages have fixed kinds and no operator seat (`internal/relay/schema.go:228`);
- the work ledger refuses the operator seat (`internal/service/work_ledger.go:61`).

**Proposed:**
- **`thread.list {org?, project?, stream?, seat?, waiting_on_operator?, cursor?, limit}`** → `{threads:[{thread_id, org, project, stream?, subject, participants:[{seat, actor}], created_at, last_message_at, message_count, unread_count, waiting_on_operator}], next_cursor}`.
- **`thread.get {thread_id, cursor?, limit}`** → `{thread, messages:[Message], next_cursor}`.
  - **`Message`** = `{message_id, parent_id|null, thread_id, from:{seat, actor}, to:[seat], created_at, body_markdown, body_sha256, kind, source?, filed_as?, attachments:[{name, bytes, sha256}]}`. This carries every field r1 §4.4 names.
  - `filed_as` is the SOW path once the item is filed. The inbox is transport, not the record (R-36g).
- **`message.post {thread_id?, parent_id?, to:[seat], subject?, body_markdown, client_message_id}`** → `{message_id, thread_id, body_sha256, logged_at}`.
  - **The sender is always the operator seat**, with the actor taken from `hello`'s `operator_id`.
  - `client_message_id` makes a retry idempotent.
- **`thread.mark_read {thread_id, up_to_message_id}`.**
- **The change feed:** `events.list` gains `message.created` and `thread.updated` after a cursor. The app polls it (10 s in the background, 2 s while a thread is open).
- **ZEO-RT decides how.** It may build on the work ledger's `say` (recipients, reply_to, sources, body) with the operator seat admitted, or on something new.

### 5.3 The stand-in (charter §5, r1 §4.4)

- A Swift double of §5.1–§5.4 over JSON fixtures, used by the tests.
- **In the build Rod uses, any screen fed by the stand-in shows a "Stand-in data" chip in its toolbar and in every Today item it contributes, and never looks like real data** (mock 2).

### 5.4 Intake (slice 2, r1 §4.6)

- **`intake.preview {org, source, filename, text | content_base64, to_seat?}`** → `{sha256, target_path, to_seat, rendered_kind}`. It commits nothing.
  - The app shows the rendered text, the target path, the seat and the sha256 before Rod presses File.
- **`intake.add {…same…, expected_sha256}`** → `{intake_id, sha256, path, committed, delivered_to:[seat], thread_id, message_id}`.
  - **The runtime computes the sha256, and refuses if it differs from the previewed one.**
  - The app never runs pasted text or treats it as an instruction.

### 5.5 Records (slice 3, e3)

- **Today:** the corpus verbs `board`, `triage`, `locate`, `read` and `inbox` take `--json` (`internal/corpus/command.go:38`).
- **Proposed:** `records.board {org?, project?}` and `records.read {path}` → `{path, commit, sha256, frontmatter, body_markdown}`.
- **The interim (e3):** the same read-only verbs, run by the gateway host's `zeo` and relayed over the app's existing SSH connection. Nothing is copied to the iMac's disk.

### 5.6 Approvals (slice 4, designed now, built later; r1 §4.8, e2)

- **The act.** The app calls GitHub's REST API directly for approve, merge and enable-auto-merge.
  - It uses Rod's own credential from the **iMac's** Keychain, whose item requires user presence (Touch ID) on every use.
  - The act names the exact `head_sha`, and GitHub refuses it if the head moved.
- **What the runtime provides:**
  - `approval.queue` → `[{repo, number, title, head_sha, required_check_state, diffstat, sow_path}]`;
  - `approval.record {repo, number, head_sha, act, result, at}` logs each act.
  - **No runtime method starts an approval.** The gateway's `change.authorize` (`internal/operator/store.go:525`) is not used for this.
- **For the elders (e2):**
  - which credential: a fine-grained token on `rodriveracom` for its golden repos, or a user token from a `rodriveracom`-owned App;
  - whether acts made while the runtime is unreachable may sit in a local append-only log until they are recorded.

### 5.7 Consoles (slice 5, e1)

- **The seats' consoles:** the gateway relays `console.catalog`, `console.snapshot` and `console.geometry.*` read-only, so the iMac can show them. Each seat runs under its own identity.
- **Rod's terminal** is local to the iMac and needs nothing from the runtime.

### 5.8 Git actions (slice 6)

A later SOW, with ZEO-RT. `zeo stream up` has no `--json` today.

## 6. The slices, each with its test on Rod's iMac (r1 §4.11, s1)

**Every slice follows the same path:**
1. mocks of its new screens, and Rod's verdict on them;
2. one PR, or a few;
3. `make verify` green on the exact head on eng-uk-0006 (§8);
4. the build delivered to the iMac;
5. Rod's use there is the verdict.

**The proposed order.** Records come first, because they carry the renderer and the runtime serves them today. The threads follow as soon as ZEO-RT's methods land; their screens are built against the stand-in in the meantime.

| # | Slice | What Rod does in the app, instead of elsewhere | Runtime needs |
|---|---|---|---|
| A | **Records, rendered** (charter 3) | He reads a SOW, a ruling or a brief rendered, and sees each chain's status, **instead of opening markdown files or github.com**. | e3 today; `records.*` later |
| B | **Rod's own terminal** (charter 5, second half) | He works in a shell tab in the app **instead of iTerm2**. | none |
| C | **Threads** (charter 1) | He reads and replies to a seat's thread **without opening a GitHub issue** (r1 §4.11). | `threads.v1`, `waiting.v1` |
| D | **Paste in, and it's filed** (charter 2) | He pastes a ruling, sees what will be filed, where, and its sha256, and files it, **instead of saving a file and running a command**. | `intake.v1` |
| E | **Approvals and merges** (charter 4) | He approves or merges a PR with Touch ID, next to its diffstat, its check and its SOW, **instead of on github.com**. | `approvals.v1`, e2 |
| F | **The seats' terminals** (charter 5, first half) | He watches a seat's session live **instead of attaching to tmux on matormini**. | `console.v1` over the gateway (e1) |
| G | **Git actions** (charter 6) | He re-runs a check or starts a stream **without a terminal**. | a later contract |

**The measurements.**
- **The 500-reply budget** (r1 §4.4) is measured on eng-uk-0006 with a stand-in thread of 500 replies: time from selection to first laid-out frame, median and worst of 10; scroll frame times with `os_signpost`.
- **On Rod's iMac, his use is the check.** No test harness runs there.

## 7. Design, and the three mocks (r1 §4.10)

- **The mocks** are at `projects/zeoapp/evidence/zeoapp/ZEOAPP-SOW-03/mocks/zeoapp-console-mocks-v1.html`: static mocks of **Today** with the Waiting-on-you band, **one thread**, and **one rendered record**, in light and dark.
  - They use the code's `OperatorPalette`, its destination colours and its sidebar (`app/Operator/OperatorShell.swift:4-31`), with the proposed Org group added.
  - Stream and seat names are real. The items in them are illustrative, and the page says so.
- **The operator's verdict on each mock is the gate** for its SwiftUI.
- **The design system (s3).** r1 §4.10 keeps "the existing Operator design system in `app/Operator/`". The code's palette and the 2026-09-09 Rev-3 document disagree (the document specifies `NavigationSplitView`, warm paper and Oxblood). The mocks follow the code. The steward confirms which is the truth and names the design owner.

## 8. The gate: `make verify` (r1 §4.9)

**The operator answered q1** (§0.2 item 2), so the first Z-B PR defines:

```make
verify: ci-static test   # ci-static: source-only, anywhere; test: native, only on the build host
```

- **Where it runs.**
  - `ci-static` runs anywhere, and on matormini.
  - The full `make verify` runs **only on eng-uk-0006**.
- **The same PR says so** in CONTRIBUTING.md and DEVELOPMENT.md, replacing "an approved isolated native venue" with the named build host, and keeps "Do not run candidate code on the credentialed development host".
- **Its timing and its result on the exact head** are recorded in each slice's SOW.
- **CI.** Pomar's macOS venue takes this over when it runs CI (charter §3), and ZEO-RT onboards it on the fork.

## 9. For the elders, found on the way

- **Tailscale Funnel.** `tailscale status` on matormini lists "Funnel on: https://mac-mini.tail29b7b0.ts.net:8443". That is Woodpecker's address, and it puts Woodpecker on the public internet (e5). It sits next to zeoapp#2 q3 (Woodpecker linked to gold) and r1 §3.3 (no required check on zeoapp's `main`). I changed nothing.
- **The master seat acts as `matorclawson`** (zeoapp#2 §2; r1 §5).

## 10. Discipline ledger

- **Unverified claims caught before recording.** Three surveys fed the first draft. Before recording, I checked each load-bearing claim myself:
  - the relay kinds;
  - the ledger's refusal of the operator seat;
  - no `intake add`: the `add` at `cli.go:428` is `zeo sow add`;
  - the allow-list;
  - the app's navigation.
- **A premature draft.** I wrote this SOW's first draft before ruling r1 arrived. This version replaces that draft, which was never filed. Its slice order and contract survive, adjusted to the ruling:
  - the stand-in is labelled rather than hidden;
  - `operator.waiting` and `intake.preview` are added;
  - `console.*` is relayed over the gateway.
- **A wrong statement in SOW-02.** I said the extraction artifacts were on the internal disk; they are on AIPEMedia1 behind a symlink. That was my error, and ruling r1 §2.2 repeats it. ZEOAPP-SOW-04 records the correction.
- **I nearly asked the operator to confirm a host key that was already trusted.** My first `known_hosts` check left out the Tailscale address. The second found the matching key.

## 11. Resume pointer

- **Resting status:** `HELD`. It waits on:
  - the steward (s1–s5);
  - the elders (e1–e5);
  - the operator's verdict on the three mocks.
- **Next act:** the renderer spike on eng-uk-0006 (§2.3). It needs no further ruling, because the operator answered q1.
- **Channel audit:** every decision and ruling request from this session is filed in ZEOAPP-SOW-02, this SOW or ZEOAPP-SOW-04. The operator's chat directives are quoted in §0.2. None exists only in chat.
