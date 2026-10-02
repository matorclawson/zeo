---
sow: zeoapp
n: 24
rev: e
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-29
updated: 2026-09-30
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
last_head_sow_repo: dfcde2b7
last_head_work_repo: 6ea42350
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
    q: "Resolved: the operator merged #25 (and #24) at 03:30Z; main is 6ea42350 and green (§7)."
    status: RESOLVED
  - id: zeoapp#24#o3-review-1
    q: "To the operator: review 1 is prepared, unsigned, on eng-uk-0006 at ~/zeoapp/review-builds/zeoapp-prepared.J4C7N5 (release input sha256 32fe86f6…, tag zeo-app-v0.5.0-review.1), with its release notes beside it (sha256 50509aa6…). Signing, notarizing and the GitHub draft are his acts: issue the signing authorization (template in evidence review-1/), run the installed sign-package.sh, then the publication authorization and publish-draft.sh."
    status: OPEN
  - id: zeoapp#24#o1-console
    q: "To the operator: a go-ahead, each time, before any run that opens windows on eng-uk-0006 (make screens, the prototype capture, make verify's window tests). Unattended runs on unlock are stopped (§8)."
    status: OPEN
next_three_acts:
  - "ZEOAPP: prototype pass two (r15 §7.1): a real NSPopover on a real selection with UI tests, the mark spanning the passage, the confirmation after Send, the source line, a review glyph, readable proportions, ducktyper, both themes"
  - "ZEOAPP: the prose pass under the amended rule 1, area by area from the three moments; delete the three dead views; one council entry on the project page as a fixture"
  - "ZEOAPP: prepare the review build from a clean main, qualified by the labelled native gate; signing and publishing stay the operator's acts"
ledger:
  - claim: pass-two-capture
    state: FINDING
    commit: 7c9b145
    check: "evidence ZEOAPP-SOW-24/pass-two/: 30 faithful shots taken; the to-do moment renders as designed; the meeting page's text view draws nothing in any state, and the ask popover's composite is wrong (light-p01-meeting.png, light-p04-ask.png)"
    gate: "make screens with SCREENS_CAPTURE=1 and SCREENS_PROTOTYPE=1 on eng-uk-0006"
  - claim: main-6ea4235-green
    state: FINDING
    commit: 6ea42350
    check: "evidence ZEOAPP-SOW-24/gate-runs/main-6ea4235-make-verify.result: exit 0 in 446 s; log sha256 0272dcc6152a433af01a5dcbe6c61136fee2c21ff8b3d50d0ce93d0d134e6d4e; the app it built reads 0.5.0 (16)"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: review-1-prepared
    state: FINDING
    commit: 6ea42350
    check: "evidence ZEOAPP-SOW-24/review-1/: prepare.sh accepted release-input.json (sha256 32fe86f6dc8700f82a2fc6820747d2698c49e2bd7441381e146dc91ce0d5169a) and qualification-receipt.json (sha256 4ab6c259…, PASSED, the stream's native gate, not by CI); app tree f7811fa9…"
    gate: "scripts/release/prepare.sh on eng-uk-0006, no credentials"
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

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `HELD`: a record of the operator's decisions; the work they start follows in revs · **Lifecycle:** DECISION-RECORD · **Rev:** e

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

## 7. Rev d: #24 and #25 merged, main green, review 1 prepared for the operator

**The conflicts on #24.** The operator reported: "pr 24 has conflicts". Both conflicts came from #23's changes to the screens driver and script. ZEOAPP merged `main` into the branch (no rebase, no force-push) and kept both sides. The prototype mode runs first, then the launch-only runs, and both variables are passed. The new head `a9029bd9` was gated: exit 0 in 430 s.

**The merges:**
- The operator merged #24 (the prototype) and then #25 (the dead views, the hover check, 0.5.0) at 03:30Z. `main` is `6ea42350`.
- #24 was titled "do not merge before the operator's verdict". Merging it was his call. The prototype is compiled only into the screens build, and `OperatorAsk` isn't wired into the app, so the app he runs doesn't change with it.

**`make verify` on `main`'s exact head `6ea42350`:** exit 0 in 446 s. The app that run built reads 0.5.0 (build 16).

**Review 1, prepared** (evidence `review-1/`). `review-build.sh` ran on that gate's clone, and `prepare.sh` accepted the result:
- tag `zeo-app-v0.5.0-review.1`;
- release input sha256 `32fe86f6dc8700f82a2fc6820747d2698c49e2bd7441381e146dc91ce0d5169a`;
- a receipt labelled "the stream's native gate, not by CI", which binds the commit, the app tree (`f7811fa9…`) and the gate log (`0272dcc6…`);
- its release notes, which state that qualification, and that the Markdown dry run only reads.

The prepared directory is on eng-uk-0006 at `~/zeoapp/review-builds/zeoapp-prepared.J4C7N5`, with the notes beside it.

**What remains is the operator's (o3):**
1. Issue the signing authorization. `review-1/signing-authorization.TEMPLATE.json` has the exact release-input digest; `qualification_receipt_verified: true` is his attestation to make.
2. Run the independently installed `sign-package.sh`, with his Developer ID and a prequalified InstallerLayout.
3. Issue a publication authorization. It binds the signed inventory, the notes and the tag, so it can only be written after signing.
4. Run `publish-draft.sh`.

ZEOAPP doesn't sign, notarize or publish.

**Still waiting on the console (o1):** the prototype's pass-two capture, and the ask test with its outside click. The watcher is armed.

## 8. Rev e: windows on the operator's MacBook, pass two's capture, and the restart

**The windows.** The operator, verbatim: "i was using the mbp and needed to kill your windows, i did not know if this is you opening or something else".
- They were ZEOAPP's. A watcher started the prototype capture and the ask test as soon as eng-uk-0006's console read unlocked, and ZEOAPP ran further captures while debugging.
- **An unlocked console is not a free machine.** There are no more unattended runs on unlock. Every run that opens windows waits for the operator's go (o1). That includes `make verify`, whose tests open windows briefly.

**A correction.** Two prototype runs stopped early, and ZEOAPP put that down to macOS automatic termination. The timing fits the operator closing those windows just as well. **The cause is not settled.**
- `make screens` now keeps the app from being terminated, and hides each prototype window rather than closing it. Commits `eafe571` and `7c9b145`, on local branch `zeoapp/prototype-capture-2026-09-29`, not yet pushed.
- The next run completed: 30 faithful shots.

**Pass two, as captured** (`pass-two/`):
- **The to-do moment renders as designed** in both themes:
  - the source line;
  - the paper-plane glyph for a sent to-do;
  - "Ready for review · ducktyper #231" with Review;
  - "In progress", "Couldn't send" with Retry;
  - the meeting's list with the sent row.
- **The meeting page is broken:**
  - its notes, a real text view, draw nothing in any state. The space is reserved, but the title and notes are blank;
  - the ask popover's composite came out as a shrunken copy of the screen, not the popover;
  - so the selection, the mark spanning the passage, and the popover on the page are **not yet shown**.

  These are bugs in the prototype, and fixing them needs runs that open windows, which wait for the operator's go. The popover's own behaviour is proven separately, by its test in `make verify`.

**The restart.** eng-uk-0006 restarted about 23 hours before this rev. POMAR posted its readiness on #740. ZEOAPP had nothing running, and review 1's prepared directory survived intact.

**Next:**
- fix the meeting page's text view and the popover composite, then capture again, on the operator's go;
- review 1 waits for him to sign (o3).
