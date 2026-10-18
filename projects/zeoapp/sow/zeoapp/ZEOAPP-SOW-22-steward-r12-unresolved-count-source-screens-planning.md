---
sow: zeoapp
n: 22
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-27
updated: 2026-09-27
requested_by: "projects/zeoapp/briefs/zeoapp-steward-ruling-r12-unresolved-count-half-done-review-build-2026-09-27.md (steward ruling r12, #740 comment 5859075816)"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: c5cb718b
last_head_work_repo: 0697cb94
open_questions:
  - id: zeoapp#22#o1-pr22
    q: "To the operator: review and merge zeoapp PR #22 (r12 §2–§5), gated green at 0697cb94."
    status: OPEN
  - id: zeoapp#22#o2-console
    q: "To the operator: unlock eng-uk-0006's console, so the full faithful contact sheet of #22 can be taken (rev b of this SOW). It is the one action that capture waits on."
    status: OPEN
  - id: zeoapp#22#o3-mock
    q: "To the operator: the mock v2 verdict, from evidence ZEOAPP-SOW-22/mock-v2/README.md (the three frames and the source sheet, in light and dark, per r12 §7). Phase 1 step 3 waits on it."
    status: OPEN
  - id: zeoapp#22#o4-qualification
    q: "To the elders: r12 §9's review build goes through make release-prepare, which requires a qualification receipt from the trusted admission boundary. That receipt came from the native CI controller on matormini's Woodpecker, which R-41c retired. Until Pomar's CI (R-41b) issues one, the elders say whether a pre-release that holds no credential may be qualified by the stream's native make verify record, or waits for Pomar's CI."
    status: OPEN
  - id: zeoapp#22#o5-hover-real-pointer
    q: "To the operator: the to-do row's hover is written, but synthetic pointer moves never reach its AppKit tracking area (0 events logged), so it can't be shown in a capture. It is his to see with a real pointer in the review build, or with the Accessibility grant r9 §2.2 described, which lets the screens driver post real pointer events."
    status: OPEN
  - id: zeoapp#17#o3-todo-notes-source
    q: "Resolved: a to-do's notes already use the rich editor; ⌥⌘U works on them (faithful capture, evidence mock-v2/source-sheet-todo-*.png). SOW-17 o3's premise was wrong."
    status: RESOLVED
next_three_acts:
  - "operator: unlock the console (o2), then merge #22 (o1); the mock verdict (o3)"
  - "ZEOAPP: the full faithful contact sheet of #22 as this SOW's rev b; make verify on main after #22 merges"
  - "elders: the qualification receipt for the review build (o4)"
ledger:
  - claim: pr22-green
    state: FINDING
    commit: 0697cb94
    check: "evidence ZEOAPP-SOW-22/gate-runs/pr22-0697cb9-make-verify.result: exit 0 in 423 s; log sha256 cc2681b6753e73265b9d95b12be7b48edfa0bb864139a56372e0ef1de7d509bf; the log carries the new planning-view test's PASS line"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: hover-events
    state: FINDING
    commit: 0697cb94
    check: "evidence ZEOAPP-SOW-22/hover/hover-todo-events-screens.log: 'pointer at 450,189 … over OperatorTaskPointerView, to-do hover events so far 0, after capture step 0'; the Cockpit row, a SwiftUI view, shows its hover (hover/cockpit-hover-*.png)"
    gate: "make screens with SCREENS_CAPTURE=1 on eng-uk-0006"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` on the operator: the console unlock for the capture, then #22, then the mock verdict · **Lifecycle:** HANDOVER · **Rev:** a

# ZEOAPP-SOW-22: steward r12: the Cockpit counts what is unresolved, Show Markdown Source never silent, the screens show what was claimed, and the planning views' written rules

## 1. What arrived

- **Steward r12** (#740 comment 5859075816), with the second steward's review folded in. It is filed verbatim in `briefs/`, sha256 `01ec68546bec12790fe7fd43d04cb283301efbfa92175aecfdd4dceeae18471f`, at `c5cb718b`.
- **The operator,** verbatim: "the elders have spoken, and here is r12". The pasted text matches the issue's.
- **The session moved to another Claude account,** by the operator's word: "the previous Claude account hit its weekly limit … Nothing else changed". Checked on resuming:
  - nothing was cut off;
  - `gh api user` is `matorclawson`, and `git fetch` exits 0;
  - PR #22 is open at `0697cb94`;
  - the records are pushed at `c5cb718b`;
  - eng-uk-0006 is idle.

**r12 §6's merge order was already done** before r12 arrived: #18, #19, #20 and #21 are merged, and `main` is green at `867998e5` (SOW-21).

## 2. r12, item by item (PR #22)

| r12 | What was done |
|---|---|
| §2 the count | A heading counts every unresolved item ("Seats blocked 6", "Decisions to send 40"). A group with nothing recent says "No changes in the last 14 days", and the fold reads "Older unresolved (n)". Finished records stay excluded. |
| §3 to-do notes | **They already use the rich editor** (`OperatorRichBody`, owner `task/<id>`). SOW-17 o3's premise was wrong: its test shot failed because the run had no key window, not because the field was plain. ⌥⌘U works on a to-do's notes, captured faithfully (o5 of SOW-17 resolved). |
| §3 never silent | Where no note, record or message has focus, Show Markdown Source is disabled, and its menu item says so. |
| §4.1 hover | Hover and press use the system's semantic fills. The Cockpit row's hover and its action now show in a faithful capture. The to-do row: see §3. |
| §4.2 seat | The picker reads "None yet", with "Seats come from the runtime" on one line under it. |
| §4.3 open to-do | Its notes and controls keep a record's reading width; the card still runs the full width. Its move control says list. |
| §4.4 code | Seen in both themes since #21 (SOW-21). |
| §5.1 deadlines | A deadline reads "Due Sep 28" with a flag. It is overdue from the day after. |
| §5.2 the views | Each rule is one function, `OperatorPlanning.shows`, written in `docs/operator-design-system.md` §8 and tested against one fixture. Anytime follows r12's rule. |
| §7 the mock | The three frames and the source sheet, in light and dark, in `mock-v2/README.md`, rendered on GitHub. |

**The gate on #22's exact head** (`0697cb94`, up to date with `main`): exit 0 in 423 s. It is posted in the PR's body as R-41a asks.

## 3. A hover that can't be captured

- The to-do row is covered by an AppKit view, `OperatorTaskPointerView`, which takes its clicks, keys and drags. That view now tracks the pointer and tells the row to show the hover fill.
- **Neither a capture nor the log shows it.** The screens driver moves the pointer with a synthetic event to the app's own process. The log names the view under the pointer, and counts **0 hover events** at it (`hover/hover-todo-events-screens.log`).
- SwiftUI's own hover does see those moves, so the Cockpit row shows its hover. AppKit tracking areas don't.
- **So the to-do row's hover is unverified, and this SOW doesn't claim it** (o5).

## 4. r12 §9: the first signed review build, and its missing receipt

**The path the repo already has** (`scripts/release/`):
1. **`make release-prepare`** runs on the build host. It takes a clean checkout at the release's exact commit, the built app, and a release-input manifest: version, build, tag, the app tree's sha256, the qualification receipt's sha256, and the runtime interface.
2. **`sign-package.sh`** signs and notarizes with the operator's Developer ID. It is a trusted stage that requires his explicit signing authorization for that exact manifest, including `qualification_receipt_verified: true`.
3. **`publish-draft.sh`** publishes a GitHub draft, on his explicit publication authorization.

**The gap (o4):**
- The qualification receipt came from the native CI controller on matormini's Woodpecker (`ci/README.md`).
- R-41c retired it, and Pomar's CI (R-41b) doesn't issue receipts yet.
- So step 1 has no receipt to name.

**This is the elders' to rule:** whether a pre-release that holds no credential (r12 §9.3) may be qualified by the stream's native `make verify` record, or waits for Pomar's CI. Until then, ZEOAPP prepares everything except the receipt.

## 5. Holds, each naming its one action (r12 §8)

| What waits | On |
|---|---|
| The full faithful contact sheet of #22, as this SOW's rev b | the console unlock (o2) |
| `make verify` on `main` after #22 | #22's merge (o1) |
| Phase 1 step 3 | the mock verdict (o3) |
| The review build | #22 merged and shot, and the receipt ruling (o4) |

**The shared host:**
- Before each full gate and capture, ZEOAPP read POMAR's thread (#728). No window was announced, and POMAR posted scripts for review only, with no run lines.
- Nothing heavy ran beside ZEOAPP's work: loads were 1.6–2.6.

## 6. Evidence

`evidence/zeoapp/ZEOAPP-SOW-22/`, listed with hashes in `SHA256SUMS`:
- `mock-v2/`: the README, three frames in each theme, and four source-sheet captures;
- `hover/`: the event log and the Cockpit hover in both themes;
- `gate-runs/`: #22's log and result.

## 7. Resting status

`HELD` on the operator: **the console unlock first,** then #22, then the mock verdict. And on the elders: the receipt (o4).

**Channel audit:**
- r12 is filed verbatim;
- the operator's words are quoted in §1;
- the pointer goes on #740;
- no decision exists only in chat.
