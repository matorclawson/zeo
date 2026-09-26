---
sow: zeoapp
n: 16
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-26
updated: 2026-09-26
requested_by: "projects/zeoapp/briefs/zeoapp-steward-ruling-r10-phase1-on-screen-editor-read-identity-2026-09-26.md (steward ruling r10, #740 comment 5849110070), operator 2026-09-26 'remember to update the elders, and eng-uk is unlocked, go ahead'"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 0dd03e7a
last_head_work_repo: cb0db91e
open_questions:
  - id: zeoapp#16#o1-contact-sheet
    q: "To the operator: judge the second faithful contact sheet (evidence ZEOAPP-SOW-16/contact-sheet/README.md), at zeoapp cb0db91e. It replaces SOW-15's for judging (zeoapp#15#o1)."
    status: OPEN
  - id: zeoapp#16#o2-pr16
    q: "To the operator: review and merge zeoapp PR #16 (draft), gated green at cb0db91e. Approving and merging are his acts."
    status: OPEN
  - id: zeoapp#16#o3-markdown-storage
    q: "To the operator: the markdown-storage proposal (§4). Nothing moves without his yes; the first step would be a read-only dry run on his iMac."
    status: OPEN
  - id: zeoapp#16#o4-steward-r9
    q: "To the operator: steward ruling r9 (sha256 cd1a4a8e…f462f), which r10 follows, has never reached ZEOAPP. It isn't on #740 or in the inbox. §2 answers r9's items as r10 names them."
    status: OPEN
  - id: zeoapp#15#o2-console-lock
    q: "Carried: eng-uk-0006's console lock is the operator's call. The steward's view (r10 §5): unlocked is acceptable while the MacBook stays in a room he controls."
    status: OPEN
  - id: zeoapp#14#o2-authoring-mock
    q: "Carried: approve or change the authoring-loop mock before any SwiftUI for r8 §5 step 3."
    status: OPEN
  - id: zeoapp#14#o3-editor
    q: "Carried: the editor decision. The steward recommends keeping today's editor through phase 4 (r10 §2)."
    status: OPEN
  - id: zeoapp#14#o4-contract
    q: "Carried: to the elders, the contract additions and the read identity, which r10 §4 puts on the critical path (R-36 rollout step 1)."
    status: OPEN
  - id: zeoapp#14#o5-steward-r5
    q: "Carried: steward r5's text is still not on #740."
    status: OPEN
next_three_acts:
  - "operator: judge the sheet (o1), merge #16 (o2), the mock and the editor"
  - "elders: the read identity and the contract additions (r10 §4)"
  - "ZEOAPP: step 3 once the mock is approved; the markdown dry run once he says yes"
ledger:
  - claim: gate-cb0db91
    state: FINDING
    commit: cb0db91e
    check: "evidence ZEOAPP-SOW-16/gate-runs/cb0db91-make-verify.result: exit 0 in 417 s; log sha256 796174afa3e7e14081293e6805a30191ca4539c36b6a420dd25a60540fee6f1b; the log carries the work-store test's PASS line, including 'a source that cannot be read shows as unavailable, never quiet'"
    gate: "make verify, recorded per the elders' SOW-41 ruling B.1"
  - claim: faithful-capture
    state: FINDING
    commit: cb0db91e
    check: "evidence ZEOAPP-SOW-16/contact-sheet/full-screens.log, empty-screens.log and unread-screens.log: every window shot's line ends '(faithful)'; only the pill, a self-drawn panel, is not"
    gate: "make screens with SCREENS_CAPTURE=1 on eng-uk-0006"
  - claim: sidebar-rows
    state: FINDING
    commit: cb0db91e
    check: "evidence ZEOAPP-SOW-16/contact-sheet/full-screens.log and empty-screens.log, lines starting SIDEBAR: the rows read off the sidebar's own image; none reads Organizations, Records or Threads"
    gate: "make screens: Vision text recognition on the cropped sidebar capture"
  - claim: measures
    state: FINDING
    commit: cb0db91e
    check: "evidence ZEOAPP-SOW-16/contact-sheet/full-screens.log: launch to a usable Cockpit 586 ms; Intake keystroke p50 0.88 ms, p95 1.32 ms"
    gate: "make screens MEASURE lines"
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` on the operator: the contact sheet, PR #16, the markdown proposal and r9's text · **Lifecycle:** HANDOVER · **Rev:** a

# ZEOAPP-SOW-16: steward r10 answered: the sidebar, unavailable never looks like none, Settings as a window, and eyes on hover and sheets

## 1. What arrived

**Steward ruling r10**, "phase 1 on screen, the editor, and the read identity" ([#740 comment 5849110070](https://github.com/rodriveracom/org-zeroemployeeorg/issues/740#issuecomment-5849110070), 19:18:42Z). It is filed verbatim in `briefs/zeoapp-steward-ruling-r10-phase1-on-screen-editor-read-identity-2026-09-26.md`, sha256 `1d35277d9e08c8a1cbbba69c0f8e63954d0219fb8024363e73bb5121483076bd`.

**It follows steward r9** (sha256 `cd1a4a8e…f462f`), **which has never reached ZEOAPP** (o4). §2 answers r9's items as r10 names them.

**The operator, in chat, 2026-09-26, verbatim, in order since SOW-15:**
1. "operator here, i need a url to see this, also as it must be shared with the elders"
2. "operator here, path not found, the contact sheet must be available as part of the org with your sow and you must link to the exact file that is available in the org in the github issue, we don't allow for external uploads"
3. "the elders have spoken" (twice)
4. "remember to update the elders, and eng-uk is unlocked, go ahead"

**What came of the first two:**
- To his first message, I published the contact sheet as a private page on claude.ai.
- His second message states the rule: no external uploads. I moved the sheet into the org, as a README that GitHub renders (SOW-15 evidence, `0dd03e7a`), and posted the exact commit link on #740 ([comment 5848586801](https://github.com/rodriveracom/org-zeroemployeeorg/issues/740#issuecomment-5848586801)).
- I offered to delete the external page, and he declined the deletion. It still exists, private to him. What happens to it is his call.
- From now on, nothing of the org's goes outside the org.

**On "the elders have spoken":** I found nothing new addressed to ZEOAPP after r10. The elders' newest notes on #729 (r12, r13) are about the Funnel, for ZEO-RT.

**The operator merged #15** at 17:17:01Z, as `e416e883` (head `046737ec`).
- I then pushed four commits to its branch, which recreated the branch he had deleted. That is the same slip as after #13 and #14: I checked the PR's state, but chained the push without testing the answer.
- The work continues on that branch as **PR #16**, on top of the merged head.

## 2. r10, item by item

| r10 | What was done | Where |
|---|---|---|
| §3.1 Records, Threads and Organizations out of the sidebar | Organizations removed: connecting one is onboarding, and a connected organization still shows with its Money. Records and Threads were never sidebar rows: they open with ⌥⌘R, ⌥⌘T, the Cockpit, a project or ⌘P. | `827d656` |
| §3.1 the sidebar on its own | A sidebar shot, cropped from the window. Its rows are read off the image with Vision and written as text, so they can be checked without seeing the image. | `827d656`, `44a9a05`; the sheet's first section |
| §1.4 unavailable, never empty or zero | A source the stand-in marks unavailable (`"unavailable": {"pulls": …, "ci": …}`, as ZEO-RT will serve it) shows as "Unavailable": hollow dot, reason on hover. It is never shown as none or quiet. | `44a9a05`, `6ff5ae2`; tested |
| §1.4 "(claimed)" on a seat's reported state | Nothing to show yet: seats aren't served. The rule is the one threads already follow. | — |
| §3.2 the hover row (r9 §2.2) | The pointer rests on a Cockpit row, and its hover fill and Review action show. **No Accessibility grant was needed:** the move goes only to the app's own process, and the log records `trusted false`. | `827d656` |
| §3.2 sheets and windows (r9 §2.3) | The palette, the switcher, Quick Entry and the send sheet, each within its window; Settings as its own window. | `ccdfeff` |
| §3.2 Things 3 beside the app (r9 §2.5) | Four pairs: Today, headings, a checklist, and Quick Find beside ⌘P. | the sheet's "Beside Things 3" section |
| §3.2 one Show Markdown Source on ⌥⌘U (r9 §2.1) | Only one command is bound to ⌥⌘U. It is now named "Show Markdown Source" in the menu, the palette, the Records button and its tooltip. | `827d656` |
| §3.3 the open meeting stays until the mock | Unchanged. | — |
| §2 the markdown-storage proposal | §4 below. | — |

**§1.4 in the Cockpit:** Failing and Review say "Unavailable" in place of a count. "Nothing is waiting on you" is said only when everything that decides it could be read.

**§1.4 on the project page:**
- its health reads "Unavailable";
- CI reads "CI unavailable";
- its pull requests state the reason in words.

**§1.4 in the store:** health uses only what could be read. A known failure stays failing, and anything unread makes it unknown, never quiet. `OperatorWorkStoreTests` covers the unread cases, and its PASS line is in the gate log.

## 3. What the faithful screens showed, and fixed

1. **Settings was a sheet whose tab bar had collapsed** into one garbled control, above a form floating in empty space.
   - It is now a `Settings` scene: its own window, on ⌘, from the app menu, with grouped forms and its five tabs as the toolbar (`ccdfeff`, `cb0db91`).
   - The workspace moved up to the app, so Settings and the main window share it.
2. **⌘P could show ⌘⇧P's commands.** Switching from one to the other kept the sheet and its list. The palette now rebuilds on each switch (`cb0db91`).
3. **The project pickers** in Intake and the send sheet were centred in a wider frame, so they sat indented. They now sit on the left edge (`bc3b773`).
4. **A capture of a sheet's own window** comes back as the whole parent, scaled down, with transparent edges. macOS composes a sheet into its parent, so make screens now captures the main window once the sheet is up.
5. **A run could hang** when a closing sheet deferred `terminate`. It now exits on its own a few seconds later (`44a9a05`).

## 4. Notes as markdown text: the proposal r8 §2.4 and r10 §2 ask for

This proposes and changes nothing. The operator decides, and no note moves without his yes.

### 4.1 What is stored today

- A note is an `OperatorDocument`: blocks (style, list, depth, check state, table cell) and runs (text, marks, link, attached file, to-do link, source reference), saved as JSON.
- Markdown exists only at the edges: Copy as Markdown, Paste as Markdown, and Show Markdown Source (⌥⌘U).

### 4.2 The proposal

1. **A note is stored as markdown text** (a `.md` file) when its round trip loses nothing.
   - "Loses nothing" is the check that already guards Show Markdown Source (`OperatorMarkdownSource`, tested in `OperatorMarkdownSourceTests`): the markdown is written, read back, and must equal the note.
2. **A note that would lose something stays in today's format.** The check names each loss, one of:
   - underline;
   - highlight;
   - attached files;
   - links to to-dos;
   - source references;
   - tables;
   - line breaks inside a paragraph;
   - empty paragraphs;
   - spaces at the start or end of a line.
3. **Each loss gets a markdown form before its notes can move:**
   - attached files become relative links to files kept beside the note;
   - to-do links become `zeo-task://<id>` links;
   - tables become GitHub tables;
   - underline and highlight have no markdown form, so notes that use them stay in today's format until he says whether to drop them.
4. **Metadata stays out of the text:** a note's id, dates and links to meetings and to-dos go in a small sidecar file, not in frontmatter he would see while writing.

### 4.3 How a move would run, only after his yes

1. **A dry run first, read-only, on his iMac.** It lists every note: lossless, or which losses it has. It changes nothing, and he reads the list.
2. **Then the move,** one note at a time:
   - it writes the `.md` file;
   - it reads the file back and checks it against the note;
   - only then does the note switch over.
3. **The original documents are kept,** untouched, so the move can be undone by switching back.

### 4.4 Why it matters to the authoring loop

- What he sends through Intake is already markdown bytes with a sha256.
- A note stored as markdown sends exactly what is on disk, so the draft and the record are the same bytes. Nothing is converted on the way.

## 5. The gate and the measurements

| Head | Gate | Exit | Time | Log sha256 |
|---|---|---|---|---|
| **`cb0db91`** (#16) | **`make verify`** | **0** | **417 s** | `796174af…fee6f1b` |

**At `cb0db91`, full run:**
- launch to a usable Cockpit: 586 ms;
- Intake keystroke: p50 0.88 ms, p95 1.32 ms.

The keystroke is about half SOW-15's 2.08 ms. That is the host's own variation between runs; no editor code changed.

## 6. Evidence

`evidence/zeoapp/ZEOAPP-SOW-16/`, every file under 1 MB, listed with its hash in `SHA256SUMS`:
- `contact-sheet/README.md`, which GitHub renders:
  - 27 seeded screens in light and dark;
  - the views without a read identity;
  - the sidebar's rows as text;
  - Things 3 beside Zeo;
  - the empty screens and the pill;
  - the three `screens.log` files;
- `gate-runs/`: the log and its result.

## 7. Resume pointer

- **Resting status:** `HELD` on the operator:
  - the sheet (o1);
  - #16 (o2);
  - the markdown proposal (o3);
  - r9's text (o4);
  - the mock and the editor.
- **Then:**
  1. step 3, after the mock;
  2. the markdown dry run, after his yes;
  3. the Cockpit on real data, once the elders name the read identity.
- **Channel audit:**
  - the operator's words are quoted in §1;
  - r10 is filed verbatim with its sha256;
  - the pointer, with the exact commit link, goes on #740;
  - no decision exists only in chat.
