---
sow: zeoapp
n: 12
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-25
updated: 2026-09-25
requested_by: "projects/zeoapp/briefs/zeoapp-steward-ruling-r6-sow-11-design-reset-own-screens-2026-09-25.md (steward ruling r6, pre-schema brief, no n:), projects/zeoapp/briefs/zeoapp-steward-ruling-r4-sow-09-10-follow-ups-gate-trusted-build-2026-09-25.md (steward ruling r4), projects/zeoapp/briefs/elders-ruling-r5-zeo-rt-sow-50-operator-runtime-seat-socket-2026-09-25.md (elders' r5 §2 and §4), operator 2026-09-25 'the elders have spoken'"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: c5a5b3f5
last_head_work_repo: 1fb6b162
open_questions:
  - id: zeoapp#12#o1-screen-recording
    q: "To the operator: grant Screen Recording to ZeoCapture once, at eng-uk-0006's screen (§3.2 has the steps). Without it, the contact sheet draws list selection as a black bar in light mode, so it cannot go to him as a faithful mock."
    status: OPEN
  - id: zeoapp#12#o2-steward-r5
    q: "To the operator: steward r6 says it follows a steward ruling r5 (sha256 c4f3b6ce…ee9d03), and its §7 step 6 cites r5 §4. r5 is not on #740 or any issue I can find. Please paste it, so it can be recorded verbatim."
    status: OPEN
  - id: zeoapp#12#o3-trusted-build-path
    q: "To the elders, from steward r4 §3: a trusted build path for any build that will hold the gateway key or a credential. The build comes from a clean checkout of a merged commit, on a path no seat can write, and its sha256 reaches the operator by a route that doesn't pass through a seat. Until you rule, every build is a test build that holds nothing."
    status: OPEN
  - id: zeoapp#12#o4-things-reference
    q: "To the operator: the contact sheet places Things 3 beside each screen (r2 s3, r6 §3.1), but Things 3 isn't on the build host. Either screenshots of Things 3's Today, Inbox, a project, a to-do open and Logbook at 1440 × 900 points from his Mac, or Things 3 installed for zeobuild (his purchase)."
    status: OPEN
next_three_acts:
  - "operator: the Screen Recording grant (o1), steward r5 (o2) and the Things 3 reference (o4)"
  - "ZEOAPP: the faithful contact sheet for step 2 (the shell), before and after, with its review against r6 §4; then to the operator"
  - "ZEOAPP, after his approval of step 2: step 3, the reading surfaces"
ledger:
  - claim: rulings-recorded
    state: FINDING
    commit: c5a5b3f5
    check: "projects/zeoapp/briefs/: steward r4 sha256 c312b7e1d18464a4ad5d4f15fc10ac87c3dff6aef94dbe1e3185ec14c4125135, steward r6 sha256 8b2c1ceb46003742991151e77dd459d30e05fc156d07623160e731d8119f181f, elders' r5 sha256 cb6b4f0d236fd42bedeca6f858025df71581e21019cae1908cdf778b42fb5a45, each the comment body as posted"
  - claim: make-screens-runs
    state: FINDING
    commit: c5a5b3f5
    check: "evidence ZEOAPP-SOW-12/screens/*.log: make screens' own logs on zeoapp 1fb6b162 at eng-uk-0006, 48 shots and 4 pills, every one marked with how it was drawn"
  - claim: gate-main
    state: FINDING
    commit: c5a5b3f5
    check: "evidence ZEOAPP-SOW-12/gate-runs/main-c9b4548_make-verify.result: make verify on zeoapp main c9b4548b451e2c499b3cf8e500b03c4c17930c39, eng-uk-0006, as zeobuild: exit 0 in 369 s; log sha256 591f87a5e5d31ab9987ddb5afe76039858cc7cebdace2969522d0629d7c4a51c"
    gate: "make verify, recorded per the elders' SOW-41 ruling B.1"
  - claim: gate-screens-app-test
    state: FINDING
    commit: c5a5b3f5
    check: "evidence ZEOAPP-SOW-12/gate-runs/screens-1fb6b16_make-verify.result: make verify on zeoapp 1fb6b16209d5054eb76a0ab29afa0d2d136471ec, now ci-static toolchain test app-test: exit 0 in 362 s; log sha256 66b521a2affdc9989879869718faff24d0e58988ee2306f594035d50c28bc39e; the log shows Recording companion panel tests passed and ZEO voice POC tests passed"
    gate: "make verify, now including app-test (steward r6 §6)"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on the Screen Recording grant (o1) · **Lifecycle:** HANDOVER · **Rev:** a

# ZEOAPP-SOW-12: the design reset begins — the stream sees its own screens

## 1. What arrived

**The operator, in chat, 2026-09-25, verbatim:** "the elders have spoken".

Three rulings were on the record, and I have filed each verbatim in `briefs/`, as its comment body:

| Ruling | Where | sha256 |
|---|---|---|
| Steward r4: the follow-ups, the first green gate, and which builds may hold a key | #740, 17:55:36Z | `c312b7e1d18464a4ad5d4f15fc10ac87c3dff6aef94dbe1e3185ec14c4125135` |
| Steward r6: a design reset, and the stream sees its own screens | #740, 18:21:45Z | `8b2c1ceb46003742991151e77dd459d30e05fc156d07623160e731d8119f181f` |
| The elders' r5 on ZEO-RT-SOW-50, §2 and §4 addressed to ZEOAPP | #729, comment 5837438171 | `cb6b4f0d236fd42bedeca6f858025df71581e21019cae1908cdf778b42fb5a45` |

Steward r6 quotes the operator's verdict on build `Zeo-5e8c855` verbatim in its §0. That verdict is the reason for this SOW:
- the app isn't usable yet, and it is nowhere near the bar;
- interface, text and editable content look alike;
- nothing says whether it can be clicked, dragged or unfolded;
- there is no raw markdown, either way;
- "we need a way for the master to have eyes".

**Steward r5 is missing** (o2). r6 names it as its predecessor, with sha256 `c4f3b6ce…ee9d03`, but it isn't on #740 or any issue.

**The elders' r5 §4, verbatim:**

> ## 4. Seats shown as claimed: confirmed
>
> - **Until the runtime starts the seats itself,** a seat's name is what the seat says. That change needs its own ruling.
> - **zeoapp shows it as claimed.** Only the operator's messages, which arrive through `operator.sock`, are shown as proven.
> - **ZEOAPP has applied this.** It records this section in its next SOW.

This is applied in zeoapp `3eb9848` (PR #10), as ZEOAPP-SOW-11 §4 records. The elders' §2 (the seat socket) changes nothing on the app's side: `operator.sock` is unchanged, and the app never talks to `seat.sock`.

## 2. Steward r4's acts, and where each one stands

1. **Recorded,** in §1 of this SOW.
2. **#6 ready for review, then merge:** overtaken. The operator merged #6 at 16:21:07Z and #7 at 16:36:49Z (ZEOAPP-SOW-11 §1).
3. **`main` passes `make verify`.** r4 §1 says `main` hadn't passed. The gate had run on #6's and #7's heads, never on `main`'s own head. It now runs on `c9b4548b` and passes: exit 0 in 369 s, log `591f87a5…`.
4. **The §4 test** (a record with a remote image, and one with a link, rendered without either being fetched): **not written yet.** r6 §7 keeps #8 to #11 as drafts, with the reading surfaces at step 3. So the test goes into step 3's PR, where the record renderer changes anyway.
5. **§3's build-path question goes to the elders:** o3.

**Also from r4 §3.1:** `Zeo-7afb3ed` and `Zeo-5e8c855` are test builds.
- Neither holds, or is given, the gateway key or any credential.
- The operator removes `~/Applications/Zeo-7afb3ed` and `~/Applications/Zeo-5e8c855` when he has finished with them.

## 3. Steward r6, step 1: `make screens`

### 3.1 What it is

`make screens` builds a separate app, `app/build/ZeoScreens.app`, with bundle id `org.zeroemployee.zeo.operator.screens`. Its binary is compiled with `-D ZEO_SCREENS`; the app the operator runs has no self-driving mode.

The screens app runs in `zeobuild`'s GUI session against a fresh fixture home, set through the app's own data-root overrides. It never touches real data. The fixtures:
- a believable week of to-dos, projects and areas, seeded through the workspace's own API, with no "New To-Do" rows;
- two finished meetings with transcripts;
- the real records snapshot (`records/zeoapp@521967ff`, 4,298 records) and the real threads snapshot (#740 and #729, 107 messages).

It walks every screen, then captures each one in light and dark:
- Today, a to-do open, Inbox, Upcoming, Anytime, Someday, Logbook, Trash and Meetings;
- a meeting open;
- Records and a record open;
- Threads and a thread open;
- the recording pill;
- then every screen again with no fixtures, for the empty states.

It writes a contact sheet with light and dark side by side. The page declares `<meta charset="utf-8">`.

**Commits** on `zeoapp/screens-2026-09-25`, which is stacked on #11:

| Commit | What |
|---|---|
| `db38aa7` | the driver |
| `4f8e6ef` | a closure fix |
| `324bf66` | the meeting and record choices, and a folder per run, so nothing is deleted |
| `4413e52` | the window-server attempt |
| `1fb6b16` | ZeoCapture, blank-frame detection, and the method recorded per shot |

### 3.2 Capture: what works without a grant, and the one act that makes it faithful

**I tried three ways:**
1. **The window drawing itself** (`cacheDisplay`, as `UnifiedWorkStudy` does). It needs no grant. **It is not faithful:** in light mode, the system's list selection comes out as a solid black bar with its text missing, and materials lose their blur.
2. **The window server's own image of the app's own window** (`CGWindowListCreateImage`, which the SDK marks obsoleted and I look up at run time). Every call returned a blank white frame. Without the grant, macOS returns an empty frame rather than an error.
3. **ScreenCaptureKit, through a helper.**

**Why a helper.**
- A grant is tied to the signature.
- An ad-hoc signature changes with every build.
- So a grant given to the screens app would be lost at the next build.
- `ZeoCapture.app` is tiny. It captures one window by number, and it is installed once in `zeobuild`'s `~/Applications`.
- `app/ZeoCapture/install-zeocapture-v1.sh` rebuilds it only when its source changes. Its installed source sha256 is `8acd5f26fffec8877384d9a621fe241873732bc9a5efc32366da9168e0cc94cc`.

**Every shot is checked, and says how it was drawn:**
- A blank frame is refused.
- A shot drawn by ZeoCapture or the window server is "(faithful)".
- A self-drawn shot is "selection and materials not faithful".
- The contact sheet counts both.

**The operator's act (o1), once, at eng-uk-0006's screen, in `zeobuild`'s session:**
1. Open System Settings → Privacy & Security → Screen & System Audio Recording.
2. Click **+**. Authenticate as an administrator if asked.
3. Press ⇧⌘G, type `/Users/zeobuild/Applications/ZeoCapture.app`, and click Open. Make sure its switch is on.
4. If macOS offers to quit and reopen it, choose **Later**. It is not running.

**The readback:** I run `make screens`, and the contact sheet reads "48 shots captured as the operator sees them; 0 drawn by the window itself".

**What the grant covers.** ZeoCapture can capture anything on eng-uk-0006's screen. It is asked only for the screens app's own windows, it writes only PNGs under the run's folder, and its source is 40 lines in the repo.

**Size.** r6 §3.1 asks for 1440 × 900 points. eng-uk-0006's screen is smaller, so macOS clamps the window to 1412 × 883. The self-drawn shots render at 1440 × 900; the faithful ones will be 1412 × 883. Changing the host's display is the operator's venue, so I haven't touched it.

### 3.3 o4 is done: `app-test` needs no `rg`, and it is part of `make verify` (r6 §6)

- **`40dea77`:** all 111 `rg` calls in `test-playground-v14.sh` now use `grep`, with every check's pattern unchanged. `rg -Fq` became `grep -Fq`, `rg -n` became `grep -En`, and the four directory searches became `grep -rIn` with `--include`/`--exclude`.
- I checked that every `grep -Fq` names a file, not a directory. A negated check given a directory would pass without checking anything.
- **`verify` is now `ci-static toolchain test app-test`.** The gate on `1fb6b16` ran it: exit 0 in 362 s, log `66b521a2…`, with the recording companion and voice POC suites in the log.

## 4. Steward r6, step 2: the shell, applied, and reviewed by me, not yet by him

**Commit `3ca0759`: "Shell grammar":**
- **The sidebar** is a native source list (`List(selection:)`, `.listStyle(.sidebar)`), with the system's selection, hover and drop highlight.
  - What is selected is derived from where the shell is, so a destination and an org screen can no longer both look selected. `make screens` caught that bug on Records and Threads.
  - It has no group labels.
  - ⌘1 and ⌘2 still open Records and Threads.
- **The toolbar:** Record and Capture are native toolbar items with SF Symbols.
- **One page title** (`OperatorPageTitle`, 26 pt bold with its symbol) on Records, Threads, Meetings and Organizations, matching Today's.
- **Statuses** are a dot and a word (`OperatorStatus`); the bordered pill is gone.
- **Draggable rows** show a handle on hover (`operatorDragHandle`).
- **Records' projects** are folder rows under the system's disclosure triangle, not grey capitals.
- **"Stand-in"** is one quiet line at the foot.
- **Snapshot commits, times and counts** moved behind ⌘I, in a native inspector.

**My review against r6 §4** (images in `screens/`, from the self-drawn run on `1fb6b16`):

| Rule | Result | Image |
|---|---|---|
| One system selection style, one selection at a time | pass | `full-dark-10-records`, `full-light-14-thread-open` |
| Disclosure uses the system triangle, and rows read as rows | pass | `full-dark-10-records` |
| The same large title on every screen | pass on Today, Records, Threads, Meetings and Organizations | `01`, `10`, `11`, `09` |
| Record and Capture are native toolbar items | pass | every image |
| Sidebar groups all labelled or none | pass: none | every image |
| A status is a dot and a word | pass in list rows | `full-dark-10-records` |
| Stand-in is one quiet line; developer data sits behind ⌘I | pass on the page bars. The record header's frontmatter and each message's sha are step 3. | `13`, `14` |
| Hover and drag handles | set in code; hover can't be captured | none |
| Selection as he would see it | **not faithful:** light-mode selection is a black bar | `full-light-01`, `full-light-14` |

The last row is a capture problem, not a design one. **Because of it, the step-2 contact sheet does not go to him until o1 is done.** The before/after sheet is built from the same fixtures and the same capture method: "before" is #11's head with only the screens commits added.

**Steps 3 and 4 wait for his approval of the step-2 sheet** (r6 §7). That covers:
- the reading surfaces, the record header, frontmatter in threads, nesting, and Copy and Show Source;
- Today's order, the to-do card's toolbar, and Logbook's editor.

## 5. Resume pointer

- **Resting status:** `HELD` on o1, the grant.
- **Then:**
  1. the faithful step-2 contact sheet, before and after, with this review redone on it;
  2. the sheet to the operator;
  3. step 3 after his approval.
- **Also waiting:** steward r5 (o2), the elders on the trusted build path (o3), and the Things 3 reference (o4).
- **Channel audit:**
  - the operator's words are in §1;
  - r6 carries his verdict verbatim;
  - pointers go on #740;
  - no decision exists only in chat.
