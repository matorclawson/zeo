---
sow: zeoapp
n: 24
rev: c
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-29
updated: 2026-09-29
requested_by: "the operator, adopting adviser note r15 whole: projects/zeoapp/briefs/zeoapp-adviser-note-r15-prototype-direction-states-need-words-2026-09-29.md (#740 comment 5882309024)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 1d43620d
last_head_work_repo: c66be8c5
open_questions:
  - id: zeoapp#23#o2-prototype-verdict
    q: "Resolved: the operator adopted r15 whole, whose §1 verdict is to keep the prototype's direction, the passage in the popover and the to-do's status line."
    status: RESOLVED
  - id: zeoapp#22#o4-qualification
    q: "Resolved by the operator (r15 §5 names it his): the first review build is qualified by the stream's native make verify on its exact head, with the log sha256 in the manifest, and the manifest and release notes say 'qualified by the stream's native gate, not by CI'."
    status: RESOLVED
  - id: zeoapp#23#o1-routing
    q: "To ZEO-RT and the architect, under R-42, for the operator to adopt (r15 §5): how a request to a project is routed inside it, and which kinds of entries the project timeline shows. ZEOAPP designs against fixtures until then."
    status: OPEN
  - id: zeoapp#24#o2-pr25
    q: "To the operator: review and merge zeoapp PR #25 (r15: the dead views, a like-for-like hover check, 0.5.0 build 16), gated green on its exact head 1ef4fa77. The review build is prepared from main after it."
    status: OPEN
  - id: zeoapp#24#o1-console
    q: "To the operator: unlock eng-uk-0006's console for the prototype's pass-two capture (a real popover needs the window server unlocked), and so the ask test's outside click can be exercised."
    status: OPEN
next_three_acts:
  - "ZEOAPP: prototype pass two (r15 §7.1): a real NSPopover on a real selection with UI tests, the mark spanning the passage, the confirmation after Send, the source line, a review glyph, readable proportions, ducktyper, both themes"
  - "ZEOAPP: the prose pass under the amended rule 1, area by area from the three moments; delete the three dead views; one council entry on the project page as a fixture"
  - "ZEOAPP: prepare the review build from a clean main, qualified by the labelled native gate; signing and publishing stay the operator's acts"
ledger:
  - claim: pr25-green
    state: FINDING
    commit: 1ef4fa77
    check: "evidence ZEOAPP-SOW-24/gate-runs/pr25-1ef4fa7-make-verify.result: exit 0 in 440 s; log sha256 0eec55dbb62acfc97adcd13f626ebf69318c1f8724f3e8aa57a23bb73a4ee1ae; its build of app/build/Zeo.app reads org.zeroemployee.zeo.operator 0.5.0 (16)"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: pr24-green
    state: FINDING
    commit: 17e32b88
    check: "evidence ZEOAPP-SOW-24/gate-runs/pr24-17e32b8-make-verify.result: exit 0 in 428 s; log sha256 a56f3e85ba88deec13187d74add30bb14a340acff329d14149ec5b99d22dc076; the log carries the ask test's PASS line, with the outside click not exercised"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: review-build-dry-run
    state: FINDING
    commit: 1ef4fa77
    check: "evidence ZEOAPP-SOW-24/review-build/: review-build.sh ran on the PR gate's clone and scripts/release/prepare.sh accepted its release input and receipt (Prepared only); tag zeo-app-v0.5.0-review.dryrun marks it a dry run, not the build"
    gate: "scripts/release/prepare.sh on eng-uk-0006, no credentials"
  - claim: sheet-main-c66be8c
    state: FINDING
    commit: c66be8c5
    check: "evidence ZEOAPP-SOW-24/contact-sheet/README.md: 102 faithful shots; changed.txt compares each with SOW-23's sheet (30 identical, 64 differ); launch-median.txt: 471 ms over five fresh launches"
    gate: "make screens with SCREENS_CAPTURE=1 on eng-uk-0006"
  - claim: ask-popover-behaviour
    state: FINDING
    commit: 17e32b8
    check: "build/operator-client/ask-tests on eng-uk-0006, console locked: PASS focus in the field; Esc closes it and keeps the draft; a close keeps the draft (a click outside NOT exercised: the app could not be active, console locked); the field grows to a limit; ⌘↩ sends the passage, project and request; an empty request can't be sent"
    gate: "the ask test, which make verify runs on the prototype branch"
---

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `HELD`: a record of the operator's decisions; the work they start follows in revs · **Lifecycle:** DECISION-RECORD · **Rev:** c

# ZEOAPP-SOW-24: the operator adopts r15, asking creates a sent to-do, and the review build is qualified by the labelled native gate

## 1. What arrived

**Adviser note r15**, filed verbatim in `briefs/` at `3e9de3e2`, sha256 `499c7d9d5ab756df58d530022fd3747507da9830382b63d6b9945adcb97ab5e6`. It is marked `ADVICE`, binding only if the operator adopts it.

The operator's words: "the elders have spoken". He then answered ZEOAPP's four questions. His answers, verbatim:

| Question | The operator's answer |
|---|---|
| Do you adopt r15, the adviser's verdict on the prototype and its amendment to r14's rule 1? | "Adopt r15 whole (Recommended)" |
| What should 'Ask <project>' create (r15 §4.1)? | "A sent to-do (Recommended)" |
| How should the first review build be qualified (r15 §5 says this is your decision)? | "The native gate, labelled (Recommended)" |
| What should the command say, with ducktyper as the fixture's project (r15 §4.2)? | "Ask ducktyper… (Recommended)" |

## 2. What is now binding

1. **The prototype's direction is kept** (r15 §1). The passage stays in the ask popover, larger, readable, and expandable when long. The to-do's status line stays.
2. **Rule 1, amended** (r15 §2). **Never** explain the interface or the machinery. **Always** say in plain, visible words any state the operator must know to trust his work:
   - not sent;
   - stale;
   - offline;
   - not saved;
   - example data.

   Where a failure could make him fear for his data, the words say what failed **and** what is safe. A glyph may go with the words, never replace them, and every glyph has an accessibility label.
3. **One vocabulary for a request's life,** everywhere:

   | State | Words |
   |---|---|
   | kept on the Mac, not yet accepted | Waiting to send |
   | accepted by the project | Sent |
   | being worked on | In progress |
   | result ready for him | Ready for review, with Review |
   | he accepted it | the checkbox |
   | couldn't be sent | Couldn't send, with Retry |

   **"Sent" appears only after the project acknowledges the request.**
4. **Asking creates a sent to-do** in the meeting's linked list. It carries:
   - the request's state;
   - its source line;
   - its result.

   It shows in Today or the Cockpit only when it needs him: ready for review, or couldn't send. Make To-Dos creates his own to-dos, which go nowhere. One glyph tells a sent to-do from his own.
5. **The command names the project:** "Ask ducktyper…" and "What should ducktyper do?". The fixture's project is `ducktyper`.
6. **The prose pass goes area by area,** starting with the three moments. The three views that are never shown (`OperatorWaitingBand`, `OperatorHistory`, `OperatorCalendar`) are deleted, not reworded.
7. **The review build** is qualified by the stream's native `make verify` on its exact head, with the log's sha256 in the manifest. Its manifest and release notes say "qualified by the stream's native gate, not by CI". Signing, notarizing and publishing stay the operator's acts.
8. **Who decides** (r15 §5): advice is not authority.
   - Routing inside a project, and the timeline's entry kinds, are ZEO-RT's and the architect's to propose under R-42, for the operator to adopt.
   - SOW-23's "to the elders" wording on those two questions is corrected here.

## 3. The work, in order

1. **Prototype pass two** (r15 §3, §7.1):
   - a real `NSPopover` anchored to a real text selection, whose behaviour is proven by UI tests: focus lands in the field, Esc closes it, ⌘↩ sends, and the draft survives a click outside;
   - the field grows to a few lines;
   - the margin mark spans the whole passage, and opens the request;
   - a brief confirmation after Send, in the vocabulary above;
   - the to-do's source line, "From Design review with the steward";
   - a review glyph in the accent colour, not a checkmark;
   - readable proportions, with a readable transcript and card summary;
   - the recording card's absence while the transcript is open, stated;
   - `ducktyper`;
   - both themes.
2. **The prose pass** under amended rule 1, starting with the meeting page, the to-do and Intake's send path.
3. **The dead views deleted,** in a small PR of their own.
4. **One council entry on the project page,** as a fixture: an adviser's observation relayed by the architect, with its author, marked as advice, and the responsible seat's answer.
5. **The review build,** prepared from a clean `main`.
6. **r15 §6's hover oddities,** explained in the next sheet.

## 4. Resting status

`HELD`: this SOW records the decisions. The work follows as revs.

**Channel audit:**
- r15 is filed verbatim;
- the operator's answers are quoted in §1;
- the pointer goes on #740.

## 5. Rev b: the sixth sheet, the hover oddities explained, and pass two under way

### 5.1 The sixth contact sheet, `main` at `c66be8c`

[`contact-sheet/README.md`](../../evidence/zeoapp/ZEOAPP-SOW-24/contact-sheet/README.md), rendered on GitHub. Every one of its 102 shots is faithful. Changed shots come first: 30 screens are identical to SOW-23's sheet and 64 differ.

**What #23 changed:**
- the Thread title shows once;
- the Records folder pane is narrower in both themes.

**What changed incidentally:**
- the window wasn't key in several light shots;
- fixture dates moved on a day;
- one Quick Entry shot was captured at 1434 × 897 points.

**The launch median** is the first measured by `make screens` itself: 471 ms over five fresh launches (447–510).

### 5.2 r15 §6: the two hover oddities, explained

Both come from the instrument, not the app:
1. **The light Record-button pair differs across the whole window.** Its rest shot is the run's first frame, taken before any thread was opened, so the Cockpit's "new" counts differ (93 against 82). And the window wasn't key in the hover shot.
2. **The light Cockpit row shows no hover,** because the window wasn't key when the pointer arrived. The only change against rest is the sidebar selection, grey where it had been accent.

**The fix, on branch `zeoapp/dead-views-2026-09-29`:**
- every hover shot gets a rest twin taken at the same moment;
- the log records whether the window was key for both;
- the driver asks for activation again until the window is key;
- every shot taken without key status is marked.

### 5.3 Pass two of the prototype (branch `zeoapp/prototype-2026-09-28`, local `17e32b8`)

**The ask popover is now a real component, `OperatorAsk`:**
- an `NSPopover` with a text-view field that grows to five lines;
- the passage, shown once, readable, and expandable;
- a project token;
- Send on ⌘↩;
- Esc closes it;
- the draft survives any close that isn't a send.

**Its behaviour is proven by `OperatorAskTests`, which `make verify` runs on that branch.** It passed on eng-uk-0006. The console was locked, so the app couldn't be active, and macOS doesn't close a transient popover on an outside click in an inactive app. So the test logs that the outside click was **not exercised,** and checks the draft through the same close path. It runs again with the console unlocked.

**The prototype itself:**
- the notes are a real `NSTextView` with a real selection, holding the title and its quiet line, as in Notes;
- the popover is placed on the selection;
- the margin mark spans the whole passage, with the state beside it in r15's words: Sent to ducktyper, Waiting to send, or Couldn't send with Retry;
- the to-do carries "From Intro shot review", a paper-plane glyph marking it as sent, and the vocabulary;
- ready for review uses an accent eye glyph, not a checkmark;
- the fixture is `ducktyper`;
- a narrow window with a long meeting is added.

**Capture:** the popover is captured faithfully as its own window and composited at its real offset. Its drop shadow isn't in a window capture. The capture waits on the console (o1).

### 5.4 The dead views, and the review build's version

**Branch `zeoapp/dead-views-2026-09-29`:**
- `OperatorWaitingBand`, `OperatorHistory` and `OperatorCalendar` are deleted. Their shared age helper moves to `OperatorAge.since`, and the design system's row for the band goes too;
- the two instrument changes above;
- **the app becomes 0.5.0 (build 16).** It follows zero-employee's last pre-release, 0.4.0 (build 15), so that the first review build from this repository installs as newer.

**The branch's gate is running.** Its PR opens on a green, exact head.

**The review build's path, as the operator decided:**
1. Once that PR merges, `make verify` on `main`'s exact head both qualifies the source and builds `app/build/Zeo.app`.
2. ZEOAPP writes a receipt that binds that commit, the app tree's sha256 and the gate log's sha256, and labels it "qualified by the stream's native gate, not by CI".
3. `make release-prepare` then produces the unsigned, prepared artifact.
4. **Signing, notarizing and publishing stay the operator's acts:** `sign-package.sh` requires his signing authorization for that exact release input.

## 6. Rev c: two PRs gated, and the review build's path rehearsed

**PR #24 is the prototype, as a draft marked "do not merge before the operator's verdict".**
- ZEOAPP opened it because the push helper refuses a second push to a branch with no PR. A draft also makes the prototype reviewable and gated.
- Its gate on the exact head `17e32b88`: exit 0 in 428 s.
- **The ask test ran inside it.** The outside click was again not exercised, because the app couldn't become active. The test says so.

**PR #25, from branch `zeoapp/dead-views-2026-09-29`:**
- the three dead views are deleted;
- the hover check compares like with like, and key state is logged and retried;
- the app becomes 0.5.0 (build 16).

**Its gate on the exact head `1ef4fa77`:** exit 0 in 440 s. The app that gate built reads `org.zeroemployee.zeo.operator`, 0.5.0, build 16.

**Two corrections to ZEOAPP's own work, stated:**
- **Gate script:** a hand-edited gate script ran `make` in the wrong directory after a failed clone. It printed a bogus "exit=2" line and wrote two stray files one level up. It never touched a gate directory. The stray files were removed, and the script was rewritten to refuse an existing directory and to stop on the first failure.
- **Typecheck:** one local commit went in before its typecheck had passed, because the quick-check wrapper exits 0 on a failed typecheck. It was undone in ZEOAPP's own worktree before any push. A strict wrapper now stops the commit on a failure.

**The review build, rehearsed.** `review-build.sh` (in `review-build/`) was run on PR #25's gate clone. It:
- refuses anything but a pass of the exact head, whose log matches its sha256, in a clean checkout;
- writes a qualification receipt, labelled "the stream's native gate, not by CI", that binds the commit, the app tree's sha256 and the gate's log;
- writes a release input naming 0.5.0 (16), the tag, and the pinned runtime interface (`contracts/runtime-interface-v1.json`, sha256 `7b2164dd…`);
- runs the repository's own `prepare.sh`, which accepted both.

**It was a dry run:** tag `zeo-app-v0.5.0-review.dryrun`, from a PR head. The real one runs on `main`'s exact head after #25 merges, as review 1.

**Next:**
- the operator merges #25 (o2);
- ZEOAPP gates `main`, prepares review 1, and hands the operator the prepared directory, the release notes and the two authorizations to sign.
- On the console unlock (o1): the prototype's pass-two capture, and the ask test with the outside click exercised. A watcher starts both as soon as the console reads unlocked.
