---
sow: zeoapp
n: 17
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-27
updated: 2026-09-27
requested_by: "projects/zeoapp/briefs/zeoapp-steward-ruling-r11-second-contact-sheet-2026-09-27.md (steward ruling r11, #740 comment 5851981313), projects/zeoapp/briefs/zeoapp-steward-ruling-r9-redesign-carries-into-phase1-2026-09-26.md (steward ruling r9, #740 comment 5851982542)"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 8bdd0a6e
last_head_work_repo: 26972245
open_questions:
  - id: zeoapp#17#o1-contact-sheet
    q: "To the operator: judge the third faithful contact sheet (evidence ZEOAPP-SOW-17/contact-sheet/README.md), at zeoapp 26972245."
    status: OPEN
  - id: zeoapp#17#o2-pr17
    q: "To the operator: review and merge zeoapp PR #17 (draft), gated green at 26972245."
    status: OPEN
  - id: zeoapp#17#o3-todo-notes-source
    q: "To the steward: ⌥⌘U acts on a list's notes (the rich editor) but not on a to-do's notes, which are a plain text field; there it opens nothing. Should a to-do's notes gain the rich editor, or Show Markdown Source a read-only view of them?"
    status: OPEN
  - id: zeoapp#16#o4-steward-r9
    q: "Resolved: r9 reached ZEOAPP on #740 (comment 5851982542, sha256 cd1a4a8e…f462f), and r5 with it (comment 5851985972, sha256 c4f3b6ce…ee9d03). Both are filed verbatim."
    status: RESOLVED
  - id: zeoapp#16#o3-markdown-storage
    q: "Carried: the markdown dry run. The steward says yes (r11 §6); the operator decides."
    status: OPEN
  - id: zeoapp#14#o2-authoring-mock
    q: "Carried: approve or change the authoring-loop mock before any SwiftUI for r8 §5 step 3."
    status: OPEN
  - id: zeoapp#14#o3-editor
    q: "Carried: the editor. The steward's recommendation stands: keep today's (r10 §2, r11 §8)."
    status: OPEN
  - id: zeoapp#14#o4-contract
    q: "Carried: to the elders, the read identity and the contract additions (r10 §4). ZEO-RT builds r11 §2's rule into needs.list."
    status: OPEN
next_three_acts:
  - "operator: judge the sheet (o1), merge #17 (o2), the mock, the editor and the markdown dry run"
  - "steward: the to-do notes question (o3)"
  - "ZEOAPP: step 3 once the mock is approved"
ledger:
  - claim: gate-26972245
    state: FINDING
    commit: 26972245
    check: "evidence ZEOAPP-SOW-17/gate-runs/2697224-make-verify.result: exit 0 in 450 s; log sha256 5416df853e344f7d28a53496c5acdf2e66d841a7f60990385ed83c6b23cbeba8"
    gate: "make verify, recorded per the elders' SOW-41 ruling B.1"
  - claim: gate-failed-0db0e92
    state: FINDING
    commit: 0db0e92d
    check: "evidence ZEOAPP-SOW-17/gate-runs/0db0e92-make-verify.result: exit 2, 'Fatal error: Index out of range' in workspace-tests; fixed in 8427442 (exit 0 in 447 s)"
    gate: "make verify, recorded per the elders' SOW-41 ruling B.1"
  - claim: push-helper-refuses
    state: FINDING
    commit: 491795b
    check: "evidence ZEOAPP-SOW-17/push-helper/refusal-zeoapp-phase1-2026-09-26.log: 'REFUSED: zeoapp/phase1-2026-09-26 belongs to #16 MERGED, #15 MERGED, #14 MERGED, #13 MERGED', exit 2"
    gate: "scripts/push-pr-branch.sh run on matormini; make ci-static exit 0 (push-helper/ci-static-491795b.log)"
  - claim: faithful-capture
    state: FINDING
    commit: 758a928
    check: "evidence ZEOAPP-SOW-17/contact-sheet/full-screens.log, empty-screens.log, unread-screens.log and markdown-source-screens.log: every window shot's line ends '(faithful)'"
    gate: "make screens with SCREENS_CAPTURE=1 on eng-uk-0006"
  - claim: release-path
    state: FINDING
    commit: 26972245
    check: "evidence ZEOAPP-SOW-17/release-path/readback-review12.txt: zeoapp has 0 releases; zero-employee's newest, zeo-app-v0.4.0-operator-review.12, is signed Developer ID Application: Rodrigo Rivera (4CY8NU24K8), notarization ticket stapled to app and image, spctl accepted as Notarized Developer ID"
    gate: "read-only: gh api, shasum, codesign -dv, spctl, xcrun stapler validate on matormini"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` on the operator: the sheet, #17, the mock, the editor and the markdown dry run · **Lifecycle:** HANDOVER · **Rev:** a

# ZEOAPP-SOW-17: steward r11 answered: a Cockpit of what is current, lists that are not projects, a seat that is picked, and a push helper

## 1. What arrived

**Rulings, each filed verbatim in `briefs/`:**

| Ruling | Where | sha256 |
|---|---|---|
| Steward **r11**, the second contact sheet | #740, 5851981313 | `e64464facd8757f1b4d5d69b1f80947b181b76c1a0bbfc3e86096faa6c9f9b60` |
| Steward **r9**, the redesign and what carries into phase 1 | #740, 5851982542 | `cd1a4a8e93084e755555de38d766f1be516676e0f209a67c0f2f028d727f462f`, the hash r10 cites |
| Steward **r5**, the operator's verdict, releases, what comes next | #740, 5851985972 | `c4f3b6cece7fd8bed2c4bf8036e69ff46cbb01d2961d25596aed22572aee9d03`, the hash SOW-14 cites |
| The elders' **r30** on POMAR's B2, install, reboot and CI class, also to ZEOAPP (§3) | #728, 5852159826 | `ad57a89b19f17797bdf2db5692c22320abd46b0ee3b3b1c3ea4247ece403a902` |

**Also read, and cited here only:** these mention ZEOAPP's readiness and ask nothing of it.
- the elders' note r31, clearing the reboot (#728, 5852276357, sha256 `66659c05…55d8ef`);
- the note that the reboot test passed (#728, 5852478292, sha256 `6fd204a3…eb5a9a`).

**The operator, in chat, verbatim, since SOW-16:**
1. "the elders have spoken" (twice)
2. "the elders have spoken in 728"
3. "the elders have spoken in 740"
4. He pasted r11 and r9. They match the copies filed from #740.
5. "console is unlocked in eng-uk"

**The restart of eng-uk-0006 (r11 §7):**
- ZEOAPP replied "zeoapp ready" (#740, 5851997812) with both repos pushed and nothing running.
- It held every build until POMAR posted that the window was over (#740, 5852450664, 03:57Z).
- The operator merged #16 at 22:09:39Z (`71bc99c`). r11's work is a new branch from that `main`.

## 2. r11, item by item (PR #17)

| r11 | What was done | Commit |
|---|---|---|
| §2.1–2.2 each Cockpit group shows the last 14 days, newest first, older under "Older (n)" | Each need carries when it last changed. An undated need stays in view, because the Cockpit never hides what it can't date. | `565fce6` |
| §2.2 a STUB or CLOSEOUT is never blocked or waiting | The same for SHIPPED, SUPERSEDED, RESOLVED, ANSWERED, DONE and a STUB title. On the stand-in, "Seats blocked" drops from 8 to 6. None of the 6, and none of the 40 ruling requests, changed in 14 days, so both groups read 0 with an Older line. | `565fce6` |
| §2.3 a row doesn't repeat its stream | The name is dropped only when a space or colon follows it, never inside a longer hyphenated name. | `565fce6`, `842ef6c` |
| §2.4 a project page opens on open work | HELD, BLOCKED, RULING-REQUESTED and FINDING first, newest first; the rest behind Show all. | `565fce6` |
| §3.1 no window title | The title is empty, not hidden: hiding it moved the toolbar's trailing items. The main window is found by its scene id (`operator`), which the screens log confirms. | `9f75f58` |
| §3.2 a list is not a project | "New List", "Complete List" and the writing promotion say list. A list can be linked to a project from its menu, shows the project's name on its row, and Send to Project picks it for that list's to-dos. | `795b827`, `0db0e92` |
| §3.3 a seat is picked, never typed | A disabled picker, "Seats come from the runtime", until `seats.list` is served. | `2fed9f4`, `5ff6696` |
| §3.4 code blocks on a quiet background | In records, messages and Intake's preview, as one text block per code block. The editor keeps its current layout, because a text block would carry on as he types. | `872f185` |
| §3.5 the dots say what they mean | The sidebar's project dots and the Cockpit's group dots, on hover. | `2fed9f4` |
| §5 the push helper | `scripts/push-pr-branch.sh`. It refused the old branch, naming #13–#16, all merged, and this branch was pushed through it. | `491795b` |

**Tests:**
- `OperatorRecordsStoreTests` checks:
  - the finished rule;
  - the shortened title, including a hyphenated look-alike;
  - the 14-day line, including an undated item;
  - a project page's order.
- `OperatorWorkspaceTests` checks that a list keeps its link, and that a list saved before links existed still loads.
- Both PASS lines are in the gate log.

## 3. r9's remaining items

1. **Hover (§2.2), seen on screen, with no Accessibility grant.** The move goes only to the app's own process, and the log records `trusted false`. Shots cover:
   - a Cockpit row;
   - a to-do row, which is draggable;
   - an icon button (Record);
   - a link (Show all).

   A link's hover on macOS is the pointing-hand cursor, and window captures don't include the cursor. So the link shot shows the link at rest, which is what the operator sees too, apart from the cursor.
2. **Show Markdown Source's sheet (§2.3), captured faithfully** on a list's notes, editable because the round trip loses nothing.
   - Its heading now reads "Markdown Source", the one name for the one command (§2.1).
   - The sheet opens only for the key window's editor. A screens run isn't always the active app, so the driver posts the same request to the focused notes, and logs whether the run had a key window.
3. **A gap found (o3):** a to-do's notes are a plain text field, not the rich editor, so ⌥⌘U opens nothing there. That's for the steward.
4. **ZeoCapture (§2.4)** stays. r9 dropped it on the belief that the app's own capture was faithful; it isn't (SOW-15 §2), and r10 §1.5 and r11 §4 accepted ZeoCapture.

## 4. r5, recorded late, and what of it is still owed

r5 predates most of the work since. Its order (§6) is done or overtaken, apart from one item:
- **#6's cause and the pill:** fixed (`f1d5d45`, accepted in r9 §1.4).
- **The records slice and screen:** built in phase 1.
- **Markdown as you type:** in the editor today.
- **The meeting notes (§4):** r8 §2.3 made them phase 1 step 3, which waits on the mock.
- **The release path (§2.1)** had never been reported. The read-only readback is `release-path/readback-review12.txt`:
  - **zeoapp has no releases.** They are all on `rodriveracom/zero-employee`, from before the extraction.
  - **The newest is the pre-release `zeo-app-v0.4.0-operator-review.12`** (2026-09-10 14:10Z, source `9fba2da9`). Its image matches its own `SHA256SUMS`.
  - **Its app** (`org.zeroemployee.zeo.operator`) is signed **Developer ID Application: Rodrigo Rivera (4CY8NU24K8)**. The notarization ticket is stapled to the app and to the image, and `spctl` accepts it as "Notarized Developer ID".
  - **zeoapp's tooling** is `scripts/release/` (prepare, sign-package, publish-draft) and `make release-prepare`.
  - **The next step:** the first zeoapp release through that path, signed and published by the operator (r5 §2.3), and built wherever the elders rule builds are made (r4 §3.2, r5 §2.5).

## 5. What the screens found on the way

1. **The restart left `make screens` unable to sign.** A copied Finder info attribute made `codesign` refuse the bundle. The build script now clears extended attributes first (`e60c072`).
2. **The seat picker, at full width, pushed Intake's row** out of its column and took Send's label. It now has a width limit (`5ff6696`).
3. **The first gate failed** (`0db0e92`, exit 2): the new `linkedProject` field had landed on the to-do, not the list, and a new test reopened the same folder twice, which meets the stale-writer refusal. Both were fixed, and the gate is green at `8427442` and `26972245`.

## 6. The gate and the measurements

| Head | Exit | Time | Log sha256 |
|---|---|---|---|
| `0db0e92` | **2** | 290 s | `bf4868b4…c5039cdd` |
| `8427442` | 0 | 447 s | `7d202351…ab8240f` |
| **`2697224`** (#17) | **0** | **450 s** | `5416df85…cbeba8` |

**At `758a928`, the contact sheet's run:**
- launch to a usable Cockpit: 695 ms;
- Intake keystroke: p50 1.42 ms, p95 2.15 ms.

## 7. Evidence

`evidence/zeoapp/ZEOAPP-SOW-17/`, every file under 1 MB, listed with its hash in `SHA256SUMS`:
- **`contact-sheet/README.md`,** which GitHub renders:
  - the sidebar's rows as text;
  - the seeded screens in light and dark, with the hover and Markdown Source shots;
  - the views without a read identity;
  - Things 3 beside Zeo;
  - the empty screens and the pill;
  - the four `screens.log` files;
- **`gate-runs/`:** three logs and their results;
- **`push-helper/`:** the refusal and the static gate;
- **`release-path/`:** the readback.

## 8. Resume pointer

- **Resting status:** `HELD` on the operator:
  - the sheet (o1);
  - #17 (o2);
  - the mock;
  - the editor;
  - the markdown dry run.

  Also held on the steward: the to-do notes question (o3).
- **Then:** step 3 after the mock; the first zeoapp release through the existing path, when the operator and the elders say so.
- **Channel audit:**
  - the operator's words are quoted in §1;
  - every ruling is filed verbatim with its sha256;
  - the pointer, with exact commit links, goes on #740;
  - no decision exists only in chat.
