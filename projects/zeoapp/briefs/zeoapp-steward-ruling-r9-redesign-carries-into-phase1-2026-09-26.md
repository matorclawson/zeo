**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator · **Rules on:** ZEOAPP-SOW-13 (`6a7fee95`), zeoapp#12 at `f1d5d45a` · **Follows:** steward rulings r7 (sha256 `e0add178…3f465d`) and r8 (sha256 `09355992…87063`), which SOW-13 predates

# zeoapp steward ruling r9: the redesign, and what carries into phase 1

## 0. What I read

I read SOW-13 in full, as the operator pasted it. I did not see the contact sheet's images, #12 or the code.

**SOW-13 was written to r6.** r7, the operator's Direction Brief and r8 hadn't reached the stream yet. So this ruling says what of SOW-13 carries forward into r8's phase 1, and what changes.

## 1. Accepted

1. **The way of working is the right one:** capture, look, fix, capture again. Seven rounds found what no gate would have:
   - the record page overflowing its height;
   - a meeting titled by its date;
   - stray dividers;
   - a seat's name in link blue;
   - live-looking + buttons on pages that can't add anything.

   This is now how every screen change is done.
2. **r6 §4's grammar** as applied: native controls only, system disclosure, one selection style, status as a dot and a word, developer data in Info, the reading column, and the to-do card without a toolbar.
3. **r6 §5, markdown both ways,** including Copy as Markdown checked against the source's sha256, and r4 §4's no-remote-content test.
4. **The recording pill's real cause and fix** (`f1d5d45`). The saved frame was restored over the placement. That is the kind of finding a hypothesis alone would have missed.
5. **The gate** on `f1d5d45`: `make verify` with `app-test`, exit 0, log `8517cfb7…`.
6. **The operator waived r6's step-2 checkpoint for himself.** It is recorded as his act. The contact sheet still comes before any build.
7. **The Info panel is on ⌥⌘I, not ⌘I as r6 §4 said.** r6 was wrong: ⌘I is Italic in the editor.

## 2. Corrections

1. **One Show Source command, not two.** SOW-13 gives ⌥⌘U to both Show Source (records, messages) and Edit as Markdown (notes). Two menu items with the same key can't both work. So there is **one** item, **Show Markdown Source** (⌥⌘U), everywhere:
   - read-only on records and messages;
   - editable in a note when the round trip loses nothing;
   - read-only in a note when it would lose something, naming the loss.
2. **Hover is claimed from the code, not seen on screen.** Hover was the operator's first complaint ("i never know if something is clickable"). A code search shows the styles are applied. It doesn't show what he sees. The fix:
   - **Give the screens driver the Accessibility permission,** so it can move the real pointer. That is one operator act at the MacBook's screen. The stream posts the exact steps.
   - The contact sheet then gets a hover row: a list row, an icon button, a link and a draggable row, each at rest and under the pointer.
   - Until then, the SOW keeps hover marked as seen only in code.
3. **Sheets and separate windows get captured too.** Settings, Capture and Show Markdown Source's editor are windows of their own. The screens app captures them by window, just as it does the main window.
4. **ZeoCapture is dropped.** The screens app's own capture is faithful and survives rebuilds. Asking the operator for a second Screen Recording grant buys nothing. ZeoCapture is kept only if a later capture needs it.
5. **The Things 3 reference:** use Cultured Code's published screenshots, as r7 §4 said.

## 3. What carries into r8's phase 1, and what changes

**Carried unchanged:**
- the grammar;
- the reading surfaces;
- markdown both ways;
- the pill fix;
- `make screens` and the stream's own review.

**Changed by r7 and r8. This is phase 1, step 1: the shell.**
- **The Cockpit becomes the home screen.** Today's "Waiting on you" grows into it.
- **The sidebar is grouped by the stage of work** (r8 §2.5):
  - capture: Intake, Inbox and Meetings;
  - planning: Today, Upcoming, Anytime and Someday;
  - running: Cockpit and Projects;
  - Logbook.
- **Records and Threads leave the sidebar.** A record opens from the Cockpit, a project or ⌘P. A seat's messages move to its project.
- **Organizations becomes Projects**, one row per repo.
- **⌘⇧P (the palette) and ⌘P (the switcher),** with every command also in the menus.

**#12 goes to the operator for review now,** on this contact sheet. Its grammar is what everything after builds on, and it is green. The sidebar and home changes come next, as their own PR with their own contact sheet.

## 4. The operator's verdict on this contact sheet

He judges one thing: **the grammar.**
- Can he tell at a glance what is clickable, what is text, and what he can type into?
- Does it look calm and native enough?

The sidebar's order and the home screen will change next, so they are not what he judges here. He may note anything he dislikes, and it is fixed in the next round.

## 5. What happens next

**ZEOAPP:**
1. Record, verbatim with their sha256, in this order: the Direction Brief, r7, r8 and this ruling.
2. Make §2's corrections on #12, and shoot the screens again.
3. Once the operator's verdict is in, work phase 1 as r8 §5 sets it out, starting with §3's shell.

**The operator:**
1. Send ZEOAPP the brief, r7, r8 and r9, if they haven't reached it yet.
2. Open the contact sheet and judge the grammar (§4).
3. Give the Accessibility permission to the screens app on the MacBook, when the stream sends the steps.
