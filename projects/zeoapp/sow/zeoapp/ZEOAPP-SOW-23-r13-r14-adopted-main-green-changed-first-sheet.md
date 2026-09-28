---
sow: zeoapp
n: 23
rev: b
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-28
updated: 2026-09-28
requested_by: "the operator, adopting adviser notes r13 and r14 as binding: projects/zeoapp/briefs/zeoapp-adviser-note-r13-fourth-contact-sheet-2026-09-27.md (#740 comment 5859067734) and projects/zeoapp/briefs/zeoapp-adviser-note-r14-authoring-mock-1990s-design-2026-09-28.md (#740 comment 5878120242)"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: dc92dc08
last_head_work_repo: 2f8dc3b5
open_questions:
  - id: zeoapp#22#o1-pr22
    q: "Resolved: the operator merged #22; main is 37ff7078 and green (§2)."
    status: RESOLVED
  - id: zeoapp#22#o2-console
    q: "Resolved: the operator unlocked eng-uk-0006's console; the full faithful sheet of main 37ff7078 is §3."
    status: RESOLVED
  - id: zeoapp#22#o3-mock
    q: "Resolved: mock v2 is not built. The operator adopted r14, which says so (§1)."
    status: RESOLVED
  - id: zeoapp#22#o5-hover-real-pointer
    q: "Resolved: the to-do row's hover is now captured in both themes, with 1 and 2 hover events logged and the pixel check against rest (§3.2)."
    status: RESOLVED
  - id: zeoapp#22#o4-qualification
    q: "Carried to the elders: the review build's qualification receipt. r14 §6.3's view, for them to weigh: a native make verify on the exact head, with the manifest and release notes saying plainly 'qualified by the stream's native gate, not by CI'."
    status: OPEN
  - id: zeoapp#23#o1-routing
    q: "To the elders, under R-42 (r14 §5): how a request to a project is routed inside it, and which kinds of entries the project timeline shows. The prototype addresses projects, never seats, and designs against fixtures until then."
    status: OPEN
  - id: zeoapp#23#o2-prototype-verdict
    q: "To the operator, when it comes: the verdict on the r14 §4.4 prototype, captured from SwiftUI/AppKit beside the Apple and Things references (r14 §8.1–§8.2). Nothing of it merges into the product before that."
    status: OPEN
  - id: zeoapp#23#o3-pr23
    q: "To the operator: review and merge zeoapp PR #23 (r13), gated green on its exact head 2f8dc3b5."
    status: OPEN
  - id: zeoapp#23#o4-console
    q: "To the operator: unlock eng-uk-0006's console, so the r14 prototype's 22 states can be captured faithfully (a self-drawn run can't show materials, selection or the accent)."
    status: OPEN
next_three_acts:
  - "ZEOAPP: the r13 branch: the Thread title fix corrected to the frontmatter line (§4), the Cockpit request test, the hover check and launch median in the driver; gate its exact head; open its PR"
  - "ZEOAPP: r14 §8.1 reference sheet, then §8.2 prototype, then §8.3 prose inventory, each filed here as a rev"
  - "elders: o4's receipt and o1's routing; operator: the prototype verdict (o2)"
ledger:
  - claim: pr23-green
    state: FINDING
    commit: 2f8dc3b5
    check: "evidence ZEOAPP-SOW-23/gate-runs/pr23-2f8dc3b-make-verify.result: exit 0 in 416 s; log sha256 8173200e3babb99bc157bb939eff416b1b76e5193fe6f216a343f8ee99e29823; its records-store PASS line names the new title and Cockpit-request tests"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: main-37ff707-green
    state: FINDING
    commit: 37ff7078
    check: "evidence ZEOAPP-SOW-23/gate-runs/main-37ff707-make-verify.result: exit 0 in 417 s; log sha256 fa3e0d1e76747ac033cf8866570856856328ec90046d317135aace0a12e19bd4"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: todo-hover-captured
    state: FINDING
    commit: 37ff7078
    check: "evidence ZEOAPP-SOW-23/contact-sheet/hover-vs-rest.txt: hover-todo against today differs by 43873 px (light) and 45198 px (dark); full-screens.log counts to-do hover events 1 and 2"
    gate: "make screens with SCREENS_CAPTURE=1 on eng-uk-0006, compared by imgdiff.swift"
---

**Created:** 2026-09-28 · **Last-updated:** 2026-09-28 · **Status:** `FINDING`: verified observations; the work goes on with r13's fixes and r14 §8 in order · **Lifecycle:** RECON · **Rev:** b

# ZEOAPP-SOW-23: r13 and r14 adopted, main green at 37ff707, and the first sheet that leads with what changed

## 1. What arrived

- **Adviser notes r13 and r14,** filed verbatim in `briefs/` at `cb757b7b` (r13 sha256 `89dd2679…60d8a0`, r14 `e19a65fc…438967`). Both are marked `ADVICE`, binding only if the operator adopts them.
- **The operator adopted them,** verbatim: "operator here, the advice there is binding, not optional".
- **When ZEOAPP read them** (r13 §6, ZEOAPP item 1): r12 on 2026-09-27, when the operator pasted it (SOW-22 §1); r13 and r14 on 2026-09-28, when they were filed.

**What that changes:**
- mock v2 is not built (r14 §1);
- prototypes are SwiftUI/AppKit on fixtures, captured with `make screens`, not HTML. This reverses r6 and r8's mock rule (r14 §4.2). The operator's approval still comes before anything merges;
- every screen follows r14 §4.1: no prose explaining the interface, at most one prominent control, and a document is not a field;
- the app addresses projects, never seats (r14 §5);
- the review build may go ahead from a clean `main` holding no keys, with release notes saying the markdown dry run is read-only (r13 §4.3). Its receipt is still the elders' (o4).

## 2. `main` after #22

The operator merged #22. `make verify` on `main`'s exact head `37ff7078`, natively on eng-uk-0006: **exit 0 in 417 s** (evidence `gate-runs/`). Before the run, POMAR's thread (#728) announced no window.

## 3. The fifth contact sheet, changed shots first

[`contact-sheet/README.md`](../../evidence/zeoapp/ZEOAPP-SOW-23/contact-sheet/README.md), rendered on GitHub.

### 3.1 What changed, found by comparison

**Method:** every image is compared, pixel by pixel, with the same screen in SOW-21's sheet, using `imgdiff.swift`, which runs on eng-uk-0006. The comparison is not done from memory (r13 §4.1).

- **38 shots are identical** and 54 differ; every figure is in `changed.txt`.
- **The sheet leads with the seven changes #22 made on purpose,** in both themes.
- **Then the incidental ones, each named:**
  - **Records' folder pane came out wider, in light only.** No commit touched it, so its width isn't fixed between runs. r13 §2.6 wants it narrower and resizable, which goes on the r13 branch;
  - the sidebar selection now shows the accent colour;
  - fixture dates moved on by a day;
  - a text caret.

### 3.2 The hover check

Each hover shot is compared with its rest shot from the same run (r13 §3):

| Hover | Light | Dark |
|---|---|---|
| Cockpit row | no fill; only the sidebar differs | the row, 34,167 px |
| To-do row | the row, 43,873 px | the row, 45,198 px |
| Record button | the whole window differs | exactly the button, 458 px |
| Show all link | no change | no change |

- **The to-do row's hover is now captured.** The log counts 1 and 2 hover events. SOW-22 o5 is resolved.
- **The Cockpit row in light shows no hover.** This sheet doesn't claim it.
- **The link shows nothing in either theme.**
- **How the pointer moves:** a synthetic event posted to the app. The log marks it `trusted false` and names the view under it.

### 3.3 Other r13 items in this sheet

- The README says "for a reviewer without the images" (r13 §5).
- Launch was 615 ms in one run. The median of five comes with the r13 branch's driver change.

## 4. A correction to the r13 branch before it ships

The Thread title appears twice on this sheet (`thread-open`), but not where r13 §2.5 assumed:
- **the header shows the thread's subject;**
- **the message's frontmatter line repeats it:** "ZEOAPP charter: bring zeoapp under zeo, …";
- the message's first heading is "ZEOAPP charter", which does not equal the subject.

**So the branch's fix, which hides a first heading equal to the subject, would change nothing here.** The branch (`zeoapp/r13-2026-09-28`, local, not yet pushed) will instead drop the repeated subject from the frontmatter line, keep it in Show Markdown Source, and test it.

## 5. r14 §8, in the order it sets

1. **The reference sheet:** Apple's own published images of Notes with a recording and its transcript, and of Writing Tools on a selection, are fetched. Things 3's are already filed in SOW-14. The sheet comes before anything is built.
2. **The prototype:** begun on its own branch (`zeoapp/prototype-2026-09-28`), compiled only into the screens build, on fixtures. The three moments are drawn with system controls, in every state r14 §4.4 lists and both themes.
3. **The prose inventory:** every line of explanatory text in the shipped app, each with a proposed glyph, hover text or removal. It is in progress.

## 6. Evidence

`evidence/zeoapp/ZEOAPP-SOW-23/`, listed with hashes in `SHA256SUMS`:
- `gate-runs/`: main's log and result;
- `contact-sheet/`: the README, 98 images, the three screens logs, `changed.txt`, `hover-vs-rest.txt` and `imgdiff.swift`.

## 7. Resting status

`FINDING`. The work continues: the r13 branch, then r14 §8 in order, each filed as a rev of this SOW.

**Channel audit:**
- the operator's adoption is quoted in §1;
- the pointer goes on #740;
- no decision exists only in chat.

## 8. Rev b: #23 opened, the reference sheet, the prose inventory, and the prototype waits on the console

**PR #23 (r13):**
- It carries the corrected Thread-title fix (§4): the frontmatter line drops a title that the thread's header already shows, whether alone or after a prefix.
- It adds the tested Cockpit request, and the Records folder pane at 240–320 pt, down from 260–420.
- It adds the pixel hover check and the launch median to `make screens`.
- Its exact head `2f8dc3b5` is up to date with `main`. Its gate ran natively: exit 0 in 416 s (`gate-runs/pr23-*`). The gate is also posted in the PR (R-41a).
- Its screens come once it merges, in the next sheet.

**r14 §8.1, the reference sheet:** [`reference/README.md`](../../evidence/zeoapp/ZEOAPP-SOW-23/reference/README.md). It shows Notes with a recording and its transcript, Writing Tools on a selection, and Things' open to-do, each with what it shows, what it leaves out, and the rules the prototype takes from it. Two places where the reference differs from r14's wording are named there, for §4.3 to settle:
- Notes keeps playback in the transcript pane, not the toolbar;
- Writing Tools doesn't repeat the passage.

**r14 §8.3, the prose inventory:** [`prose/README.md`](../../evidence/zeoapp/ZEOAPP-SOW-23/prose/README.md). It covers 349 lines of on-screen prose in `app/Operator` at `37ff7078`, each with its kind and a proposal: remove 85, glyph and hover 55, shorten 154, move to Info 7, keep 48.
- **How it was made:** a subagent wrote it, and it checked each row against `origin/main` at its line. ZEOAPP re-checked six rows by hand against the source, and all matched.
- **Only two rows cite a record** ("contract v1 §5" and "§3", both in Info panels).
- **Found along the way:**
  - three views that are never shown;
  - prose outside `app/Operator` that the inventory doesn't cover;
  - three places where notes are drawn in a bordered field, which breaks r14 §4.1.3.
- **The removals are not applied yet.** They go through r14 §4.1 with the prototype's verdict, so the product doesn't change twice.

**r14 §8.2, the prototype:** branch `zeoapp/prototype-2026-09-28` at `4d3c77e`, local, one commit on `main` `37ff7078`.
- It is compiled only into the screens build. `make screens` with `SCREENS_PROTOTYPE=1` captures it.
- It has 11 states in each theme:
  - the meeting at rest, with its transcript, and with a selection;
  - asking, asked, and asked while waiting;
  - the to-do empty, working, ready for review, waiting, and unavailable.
- **It typechecks in both configurations, and all 22 states render.** They are self-drawn so far: layout only, because the sidebar's material, the selection and the accent need the faithful capture.
- **Two things are drawn rather than live:** the text selection, and the popover, which macOS puts in a window of its own.
- **Holding on the console (zeoapp#23#o4).**

**Next act:** on the unlock, the faithful capture of the prototype beside the references, filed here as rev c.
