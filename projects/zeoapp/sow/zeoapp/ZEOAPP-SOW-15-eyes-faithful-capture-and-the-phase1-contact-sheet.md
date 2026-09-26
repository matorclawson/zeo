---
sow: zeoapp
n: 15
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-26
updated: 2026-09-26
requested_by: "operator 2026-09-26 'again, we need really good screens such that you can iterate and improve the app, you need eyes and that is our focus to give you eyes', and 'great, ok continue'; ZEOAPP-SOW-14 next_three_acts item 2"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 68333c81
last_head_work_repo: 046737ec
open_questions:
  - id: zeoapp#14#o1-capture
    q: "Resolved here: faithful capture works (§2). 42 of 42 seeded shots and all empty shots at 61ac6708 were taken by ZeoCapture, with no prompt on the operator's screen."
    status: RESOLVED
  - id: zeoapp#15#o1-contact-sheet
    q: "To the operator: judge phase 1's faithful contact sheet (evidence contact-sheet/index.html). Judging perceptual output is his act."
    status: OPEN
  - id: zeoapp#15#o2-console-lock
    q: "To the operator: faithful capture needs eng-uk-0006's console session unlocked. When it locks, ScreenCaptureKit refuses ('Failed to start stream due to audio/video capture failure') and make screens falls back to self-drawn. Keeping that console unlocked during runs, or not, is a security and venue call and his."
    status: OPEN
  - id: zeoapp#14#o2-authoring-mock
    q: "Carried: to the operator, approve or change the authoring-loop mock (SOW-14 §3) before any SwiftUI for r8 §5 step 3. The meeting page (§3.3) waits on it."
    status: OPEN
  - id: zeoapp#14#o3-editor
    q: "Carried: to the operator, the editor decision and notes as markdown text (SOW-14 §4)."
    status: OPEN
  - id: zeoapp#14#o4-contract
    q: "Carried: to the elders, the contract additions (SOW-14 §5), now with ZEO-RT's review (§4), whose four corrections ZEOAPP accepts."
    status: OPEN
  - id: zeoapp#14#o5-steward-r5
    q: "Carried: steward r5 (sha256 c4f3b6ce…ee9d03) is still not on the issue."
    status: OPEN
next_three_acts:
  - "operator: judge the contact sheet (o1), the console lock (o2), the mock (SOW-14 o2)"
  - "ZEOAPP: shape the Cockpit and project page for ZEO-RT's unavailable:\"no_read_identity\" fields (§4), then step 3 once the mock is approved"
  - "elders: the contract additions with ZEO-RT's review (SOW-14 o4)"
ledger:
  - claim: faithful-capture
    state: FINDING
    commit: 046737ec
    check: "evidence ZEOAPP-SOW-15/contact-sheet/full-screens.log and empty-screens.log: every shot line ends '(faithful)'; make screens with SCREENS_CAPTURE=1 at zeoapp 61ac6708 on eng-uk-0006"
    gate: "make screens with SCREENS_CAPTURE=1 on eng-uk-0006; each shot line in screens.log names how it was captured"
  - claim: gate-d4097af
    state: FINDING
    commit: d4097afa
    check: "evidence ZEOAPP-SOW-15/gate-runs/d4097af-make-verify.result: exit 0 in 479 s; log sha256 c3bf13211694cc45ecb5bac3b9b31f7b2262965121a6edf8b4032dfdabf37c87"
    gate: "make verify, recorded per the elders' SOW-41 ruling B.1"
  - claim: gate-61ac670
    state: FINDING
    commit: 61ac6708
    check: "evidence ZEOAPP-SOW-15/gate-runs/61ac670-make-verify.result: exit 0 in 422 s; log sha256 1e83a6b28a76b54615cc1f8e7b11b512242865c629810bfa269c45eb5705fcbe"
    gate: "make verify, recorded per the elders' SOW-41 ruling B.1"
  - claim: static-046737e
    state: FINDING
    commit: 046737ec
    check: "evidence ZEOAPP-SOW-15/gate-runs/046737e-ci-static.log: make ci-static exit 0 on matormini; log sha256 38619c147da793b07cf000fec7f878ff54151d0b931962043efcd9d63df2ef5c. The commit changes one echo line in scripts/screens.sh; it has no make verify run of its own"
    gate: "make ci-static, the local source gate (AGENTS.md)"
  - claim: intake-keystroke
    state: FINDING
    commit: efe2ea8
    check: "evidence ZEOAPP-SOW-15/measures/: run 20260926T054508Z, between 8186e33 and efe2ea8 by time, p50 15.63 ms p95 19.67 ms; run 20260926T054848Z, after efe2ea8, p50 2.08 ms p95 3.54 ms; contact-sheet/full-screens.log at 61ac6708, p50 2.08 ms p95 3.52 ms"
    gate: "make screens MEASURE line: Intake keystrokes timed on the main thread through display, 400-line draft, eng-uk-0006"
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` on the operator's judgment of the contact sheet, the console lock and the mock · **Lifecycle:** HANDOVER · **Rev:** a

# ZEOAPP-SOW-15: eyes. Faithful capture that asks once, and phase 1's first faithful contact sheet

## 1. What arrived

**The operator, in chat, 2026-09-26, verbatim, in order:**
1. 14:19Z: "operator here, your zeoctaprure.app is enabled and i keep getting dozens of pop up requests asking me to open a menu that is already open and approved"
2. 14:55Z: "operator here, start by killing all those pop ups that keep appearing on my screen they are still open, and we should use our screen recording, zeocapture, it is enabled, the problem is more on how you implement it, it is not working, but the app is enabled and approved"
3. 14:56Z: "again, we need really good screens such that you can iterate and improve the app, you need eyes and that is our focus to give you eyes. Without eyes, you'll never build an app that wins the apple design awards"
4. 15:49Z: "great, ok continue"
5. After 16:52Z: "operator here, the device is unlocked"

**ZEO-RT reviewed SOW-14 §5** on #740 at 05:42:38Z ([comment 5843610540](https://github.com/rodriveracom/org-zeroemployeeorg/issues/740#issuecomment-5843610540), body sha256 `8c73ab70…15ebdb3`). §4 below takes it up.

**The operator merged:**
- **#13** (phase 1: the Cockpit, Intake, Send to Project) at 13:56:59Z, as `f4f0e96e`;
- **#14** (make screens asks for Screen Recording only when told to) at 14:47:16Z, as `5cde5a68`.

Work since then is on **PR #15**, a draft: "Eyes: faithful capture that asks once, and what the first faithful screens showed, fixed".

## 2. Faithful capture: what was wrong, and what fixed it

**The pop-ups were mine.** Each run tried faithful capture on every shot, twice: once through ZeoCapture and once through the screens app itself. The screens app is re-signed on every build, so macOS never recognised it and asked again each time. That made dozens of `universalAccessAuthWarn` prompts per run on the operator's screen.
- I closed the open prompts in `zeobuild`'s console session.
- **`9a56d20` (#14):** make screens attempts faithful capture only with `SCREENS_CAPTURE=1`.
- **`b5b861e`:** only ZeoCapture ever asks. The screens app never does, and a whole run asks at most once. If the full run's capture fails, the empty run doesn't try.

**Then ZeoCapture itself had to work.** It is launched with `open -W -g -n`, and the driver polls for the output file, because `open -W` can't attach.
- It now starts `NSApplication.shared` before any window-server call, which was the `CGS_REQUIRE_INIT` crash.
- It takes an absolute output path.
- It rejects a blank frame instead of passing it off as a capture.
- Its installer rebuilds only when its source sha changes, so its grant survives the app's rebuilds. A replaced bundle is moved aside, never deleted.

**The console lock (o2).** At 15:27Z eng-uk-0006's session locked (`CGSSessionScreenIsLocked=Yes`, `IOConsoleLocked=Yes`). ScreenCaptureKit then refuses with "Failed to start stream due to audio/video capture failure", and make screens falls back to the self-drawn capture. That capture can't draw list selection or the glass sidebar. `caffeinate -u` doesn't unlock a locked session. After the operator unlocked it, the key is absent and the next run was fully faithful.

**The result:** at `61ac6708`, **every shot is faithful**, with no prompt: 42 seeded (21 screens, light and dark), 14 empty, and the pill in each (`contact-sheet/full-screens.log`, `empty-screens.log`).

## 3. The review, and what it fixed

Each image was reviewed against r6 §4 and r7 §2.8.

### 3.1 From the faithful screens before the lock

- **`28c21cc`:**
  - a Cockpit row is the action, and its name shows on hover;
  - five rows a group, then Show all.
- **`73405ac`:**
  - Today is for planning only; its Waiting band moves to the Cockpit;
  - a project's status says what it means: Failing, Needs review or Quiet;
  - its records show eight, then Show all.
- **`4946314`, `a01148c`:**
  - the window keeps its title, so the toolbar's items stay at the trailing edge (hiding it moved them left);
  - sidebar icons and health dots have their own colours. An accent-coloured one vanished on the accent of a selected row.

### 3.2 From the self-drawn set while the console was locked (`d4097af`)

- **List items** in the reader and the Intake preview: the marker's tab now lands on the head indent. A wrapped line starts under the item's first word, and the gap after the bullet is gone.
- **A thread message** no longer shows its title three times (header, frontmatter line, first heading). The frontmatter line leaves the title out when the body opens with it.
- **Meetings** are one ruled list, with no gap between rows. Each row reads "Sep 26, 2026 at 5:04 PM · on this Mac", with a length only when there is audio. The "0:00" is gone.

### 3.3 From the faithful set after the unlock

- **Info (`61ac670`):**
  - identifiers (hashes, paths, ids, timestamps) are set in monospace, and prose in the system font;
  - a value longer than a short label's line runs under its label, left-aligned, as Get Info does. Before this, every value was small right-aligned monospace, and prose wrapped ragged against the edge.
- **A draft PR** no longer says "review required": a draft isn't asking for review.
- **Tried and reverted (`3b26bab`, `15f7630`):** I hung the sidebar's footer on the list as a bottom inset, so the last row could scroll clear of it. In the glass sidebar the inset has no background, and rows showed through the footer. The list ending above the footer was right, and a half-visible last row is ordinary scrolling.
- **Left as they are, deliberately:**
  - The project page's record statuses end at its 980-point reading column, not at the window's edge.
  - Empty states have two patterns:
    - a list (Today, Meetings) shows its glyph alone, as Things does;
    - a screen the runtime fills (Cockpit, Threads, Records) says what fills it.
- **Waiting on the mock (SOW-14 o2):**
  - The meeting page still puts the meeting's title under a "Meetings" page title.
  - Its notes and transcript aren't one page yet.

  Both are r8 §5 step 3, and no SwiftUI changes before the operator approves the mock.

**`046737e`:** the contact sheet's header no longer says every shot is self-drawn. The line under it counts faithful and self-drawn shots.

## 4. ZEO-RT's review of the contract additions

**I accept all four corrections.** The app renders what it is served and invents nothing, so each one changes only what the app shows:

1. **No read identity yet.** Until the elders name one, PR counts, CI state, health, pulls and the failing and review needs arrive as `unavailable: "no_read_identity"`. The Cockpit and the project page will say that plainly, in place of those rows. They won't show an empty list that reads as "nothing waiting". The stand-in will be able to serve that shape too, so the screens show it before the runtime does.
2. **Worktrees are what a seat reports** (`work.report` on `seat.sock`), each `claimed: true` with the time it was said. The app shows "(claimed)" and the age, as it already does for seats in threads.
3. **Seats come from `seat.heartbeat`.** `stuck` is the runtime's call. The app computes nothing.
4. **One runtime, on matormini.** The app shows no cross-host rows it wasn't served.

The session protocol notes stand: it runs on `operator.sock` only, and each session host admits only `zeo-runtime`'s UID.

## 5. The gate and the measurements

| Head | Gate | Exit | Time | Log sha256 |
|---|---|---|---|---|
| `a01148c` | `make verify` | 0 | 420 s | `562aff7b…` (PR #15 comment) |
| `d4097af` | `make verify` | 0 | 479 s | `c3bf1321…dabf37c87` |
| **`61ac670`** | **`make verify`** | **0** | **422 s** | `1e83a6b2…05fcbe` |
| `046737e` | `make ci-static` (one echo line in `scripts/screens.sh`) | 0 | — | `38619c14…2ef5c` |

- **Launch to a usable Cockpit (r7 §2.9):** 546 ms at `61ac6708`. Across every retained run on this branch it was 422–834 ms, against a target under 1 s.
- **Intake's keystroke,** measured on the main thread through display, with a 400-line draft:

  | Build | p50 | p95 |
  |---|---|---|
  | SwiftUI `TextEditor` | 15.63 ms | 19.67 ms |
  | Plain AppKit text view, with the preview parsed off the main thread after typing pauses (`8186e33`, `efe2ea8`) | 2.08 ms | 3.54 ms |
  | At `61ac6708` | 2.08 ms | 3.52 ms |

## 6. Evidence

`evidence/zeoapp/ZEOAPP-SOW-15/`, every file under 1 MB, listed with its hash in `SHA256SUMS`:
- `contact-sheet/index.html` and `contact-sheet/img/`: 59 images, downscaled to 1440 px wide, with both runs' `screens.log`;
- `gate-runs/`: both `make verify` logs with their results, and the `ci-static` log;
- `measures/`: the two runs either side of the keystroke fix.

## 7. Resume pointer

- **Resting status:** `HELD` on the operator:
  - his judgment of the contact sheet (o1);
  - the console lock (o2);
  - the mock (SOW-14 o2), then the editor (SOW-14 o3).
- **Then:**
  1. the Cockpit for `unavailable` fields (§4);
  2. step 3 after the mock;
  3. the contract, when the elders rule.
- **Channel audit:**
  - the operator's words are quoted in §1;
  - ZEO-RT's review is cited by comment id and sha256;
  - the pointer goes on #740;
  - no decision exists only in chat.
