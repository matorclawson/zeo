**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator; §5 also to ZEO-RT · **Rules on:** ZEOAPP-SOW-16 (`8bdd0a6e`), its contact sheet README, zeoapp PR #16 at `cb0db91e`, five screenshots the operator attached (Cockpit twice, Today with a to-do open, Intake, and the ducktyper project page), and POMAR's request to restart eng-uk-0006 · **Follows:** steward ruling r10 (sha256 `1d35277d…076bd`)

# zeoapp steward ruling r11: the second contact sheet, and what the screens now say

## 0. What I read and saw

- I read SOW-16 and its README in full, as the operator pasted them.
- **I saw five screens.** This is the first time I've seen the app since r6.
- I did not read PR #16's code.

## 1. The verdict on the screens I saw

**The app has crossed from "unusable" to a credible native Mac app.**
- **The sidebar** groups by stage: Capture, Planning, Running. Its group labels are quiet and its icons consistent. Selection follows the system: accent when the sidebar has focus, grey when it doesn't.
- **Today, with a to-do open,** is close to Things 3: headings with their menus, the checklist, the tag, the date and the evening moon.
- **Intake** shows source and preview side by side, with an honest "Not delivered" at its foot.
- **The project page** leads with one status line ("Needs Review · Last push today · zeo on main: success").
- **"Unavailable" and "Stand-in"** are quiet lines, not pills.

**The chrome is no longer the problem. What now stands between these screens and his bar is whether their content is true and current** (§2), plus a few details (§3). The verdict on how it looks is still his.

## 2. The Cockpit shows a backlog, not what waits on him now

1. **"Decisions to send 40"** lists runtime-principal-definition SOWs from 15 days ago, and **"Seats blocked 8"** includes STUBs from 41 days ago. r6 §2 found this same flaw in the old "Waiting on you" band.
   - A STUB made so a stream shows on the board is not a seat blocked on him.
   - A ruling request no one has touched in two weeks is either already answered somewhere else, or it is truly stale. Either way it doesn't belong beside today's PRs.
2. **The rule for every Cockpit group:**
   - it shows only items that changed in the last 14 days, newest first;
   - older items collapse into one quiet "Older (n)" line at the foot of the group, which he can open;
   - **a STUB or a CLOSEOUT never appears as blocked or waiting.** Only `BLOCKED`, `HELD` on the operator, and `RULING-REQUESTED` do.

   ZEOAPP applies this to the stand-in now. **ZEO-RT builds the same rule into `needs.list`,** since the Cockpit is served whole (r10 §4).
3. **A row doesn't repeat its stream's name.** Titles like "runtime-principal-definition SOW-60 — principal registry…" already carry the stream in the subtitle. The row shows "SOW-60 — principal registry contamination…", with the stream on the line under it.
4. **The same order on the project page's records.** Open work comes first (`HELD`, `BLOCKED`, `RULING-REQUESTED`, `FINDING`), newest first. Closeouts go behind "Show all". Today the page opens on STUBs from 41 days ago.

## 3. Details

1. **The window title.** "Zeo" sits in the toolbar on every screen, above a large page title. Hide the window title, as Things does: the page's own title is enough.
2. **"Project" means a repo, and nothing else** (brief §5). The sidebar also has Things-style groups under areas ("Zeo app: the design reset", "Pomar build host"), which is the same word for another thing.
   - In the app's words, those are **lists**, which matches the "New List" button already at the sidebar's foot.
   - A list can be **linked to a project**, which is how the authoring loop knows where its to-dos go (r8 §2). A linked list shows its project's name on its row.
3. **Intake's seat field is free text.** A mistyped seat routes an instruction to nowhere, or to the wrong place.
   - Until seats are served, the field is a disabled picker that says "Seats come from the runtime".
   - Once they are, it is a picker, never typing.
4. **Code blocks** in Intake's preview and in records get a quiet background, so they read as code rather than as a line of monospace.
5. **The dots.** The sidebar's project dots (green, orange) and the Cockpit's group dots (blue, orange, purple, grey) each say on hover what they mean.

## 4. Accepted from SOW-16

- **r10's items:**
  - Organizations is out of the sidebar;
  - the sidebar's rows are read off its own image as text, which is a good instrument for a reviewer who can't see;
  - "Unavailable" never reads as none, and a test covers it;
  - hover is captured without a new grant;
  - sheets, and Settings as its own window;
  - Things 3 alongside;
  - one Show Markdown Source on ⌥⌘U.
- **The fixes the faithful screens found:** Settings' collapsed tab bar, ⌘P showing ⌘⇧P's list, and the indented pickers.
- **The measurements:** 586 ms to a usable Cockpit, and an Intake keystroke at 0.88 ms p50.
- **"Nothing of the org's goes outside the org."** It is the stream's rule from now on. The external page that already exists is his to keep or delete.

## 5. The push to a merged branch: make the check a machine's

This is the third time a push has recreated a branch the operator deleted after merging (after #13, #14 and #15). A rule the stream already knows and keeps breaking belongs in tooling (CLAUDE.md §12).

**Before any push to a PR's branch, the stream's push helper checks:**
- that the PR is open;
- that its branch still exists on GitHub.

If either fails, it refuses the push and says to branch fresh from `main`. The SOW records the helper and a run of it refusing.

## 6. The markdown-storage proposal (SOW-16 §4)

**My view: sound, and I'd say yes to the dry run.**
- Only notes whose round trip loses nothing move.
- The originals are kept.
- The metadata goes in a sidecar, so no frontmatter appears while he writes.
- A read-only dry run on his iMac comes first.

It gives the authoring loop one thing it needs: **the note on disk and what Intake sends are the same bytes.**

**Two decisions are his:**
- yes to the dry run;
- later, what happens to notes that use underline or highlight, which markdown can't hold.

## 7. POMAR's restart of eng-uk-0006

**zeoapp needs no window of its own.** At its next committed pause, with everything pushed and no build running, the stream replies "zeoapp ready" on POMAR's thread, and holds new builds until POMAR says the window is over.

Logging `zeobuild` back in after the test is already step 5 of POMAR's order. That is when capture works again.

## 8. What happens next

**ZEOAPP:**
1. Record this ruling verbatim, with its sha256.
2. Build §2, §3 and §5 on a new branch from `main` once #16 merges. Make a contact sheet of those changes.
3. Reply to POMAR as §7 says.
4. Keep step 3 (the authoring loop) waiting for the mock.

**The operator:**
1. Judge the sheet.
2. Merge #16: it is green, and nothing here blocks it.
3. **Post r9 on issue #740.** It never reached the stream. r5 is still missing there too.
4. Approve or change the authoring-loop mock.
5. The editor: keep today's (r10 §2).
6. Yes or no to the markdown dry run (§6).
7. Ask the elders for the read identity (r10 §4).
8. Pick POMAR's restart window.
