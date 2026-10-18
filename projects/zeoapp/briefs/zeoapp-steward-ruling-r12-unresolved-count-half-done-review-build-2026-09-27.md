**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `ACTIVE` · **From:** the zeoapp steward, with the second steward's review folded in · **To:** ZEOAPP, through the operator, who sends the final version · **Rules on:** ZEOAPP-SOW-17 (`b497044c`), SOW-18 (`12fdefa8`), SOW-19 (`2d795dde`), SOW-17's contact sheet, and the second steward's review of nine screenshots · **Follows:** steward ruling r11 (sha256 `e64464fa…9f9b60`), and amends its §2.2

# zeoapp steward ruling r12: counting what is unresolved, finishing what is half-done, and the first signed review build

## 0. How this ruling was made, and what it rests on

**The operator's words, verbatim:**

> operator here, there are two stewards, you get the input from the other steward and the other steward is there to help you see new things and strengthten what you have, i then send the final version

So this ruling folds in the second steward's review.

**What it rests on:**
- I read SOW-17, SOW-18 and SOW-19, and SOW-17's contact sheet README.
- I saw the Cockpit at SOW-17's head.
- The second steward saw nine screenshots, and its observations of them are used here as evidence. Where a point rests only on its eyes, the ruling says so.
- **Neither steward has seen the mock v2 frames.**

## 1. Accepted

1. **r11, carried out:**
   - the 14-day rule;
   - finished records never shown as waiting;
   - rows without their stream's name;
   - lists that aren't projects;
   - the seat as a picker;
   - dots that explain themselves;
   - no window title;
   - the push helper, with its refusal on record.
2. **Red `main`, found and fixed on the same day** (#18), and the gap that let it through closed at the gate (#20). #20 is proven by a negative test in a throwaway clone. Checking committed files against the empty tree is right. It stays scoped to the repo's source policy.
3. **The markdown dry run (#19):** in Settings, read-only, and tested byte for byte and date for date.
4. **The release path, read back:**
   - zeoapp has no releases yet;
   - the last one in zero-employee is signed Developer ID Application: Rodrigo Rivera (4CY8NU24K8), notarized and stapled.

   That is **precedent for how to ship, not proof this build works** (§9).
5. **The restart, and POMAR's windows:** "zeoapp ready", builds held, and resumed only on POMAR's word.

## 2. The Cockpit's count (amends r11 §2.2)

**r11 said older items fold into "Older (n)", and never said what the heading counts.** The result is "Seats blocked 0" above six unresolved items. A zero that means "nothing recent" reads as "nothing blocked". **Age changes how an item is shown, never whether it is outstanding.**

1. **The heading counts every unresolved item in its group:** "Seats blocked · 6".
2. **When none changed in 14 days,** one quiet line says "No changes in the last 14 days".
3. **The fold reads "Older unresolved (n)".**
4. **Finished records stay excluded, as r11 set it.**

`needs.list` serves the same rule (ZEO-RT).

**The true size of "Decisions to send · 40."** Those are ruling requests from about 2026-09-11, in chains such as runtime-principal-definition and runtime-bridge-supervisor. Many are probably answered or superseded, but their chains never filed the resting status that says so (CLAUDE.md §5, the terminal-state rule, which sow-lint's OPEN-TAIL check finds).
- **The app shows what the records say.** It never hides an item to make a number look better.
- **Closing those chains at the source** belongs to their owners, or to a governance sweep the elders order. The operator takes it to them (§10).

## 3. To-do notes, and Show Markdown Source (SOW-17 o3)

- **A to-do's notes use the existing rich editor,** kept compact and inline. There is one notes experience, not two.
- **Show Markdown Source (⌥⌘U) acts on whichever note has focus,** with the same protection that the round trip loses nothing.
- **Until that lands:** in a field it can't act on, the command is disabled, and its menu item says why. **A shortcut that does nothing, silently, is unfinished work.**
- **This authorizes no storage migration and no new editor.** The editor decision stays with the operator (r10 §2: keep today's).

## 4. Four things on screen that don't yet show what was claimed

These come from the second steward's view of the images. I accepted the first and the last from the stream's report, without seeing them (r11 §4). That acceptance is withdrawn until they are seen.

1. **Hover.** In the Cockpit hover shot, the row's fill and its action can't be told apart from rest.
   - Capture again with the app frontmost and the pointer on a named row, with its action showing.
   - **If the fill is too faint to see in a capture, it is too faint for the operator.** Raise it to the system's own list hover.
2. **Intake's seat text.** "Seats come from…" is cut off inside a disabled picker. The full sentence goes beside or under the control, never inside it.
3. **The open to-do is nearly as wide as the window.**
   - Its notes and controls keep the same reading width as a record, about 680 points.
   - The row's selection background still runs the full width.
4. **The code background in Intake** can't be seen in the image. Check it in light and dark. If it can't be seen, raise its contrast.

## 5. What the planning views mean

This is a new point from the second steward, and it holds.

1. **Upcoming shows a to-do under Sunday with "Sep 28" at its right.** That is correct only if Sunday is its scheduled day and the 28th its deadline, and the screen doesn't say which.
   - **A deadline carries a flag glyph and reads "Due Sep 28".** A bare date never means a deadline.
   - A scheduled day is the heading it sits under.
2. **Anytime shows Inbox items and future-scheduled items. Its rules are written down:**
   - Anytime holds to-dos that are in a list or area, not in the Inbox, not in Someday, and not scheduled for a later day. Today's to-dos are in it too.
   - Every planning view's rule goes into `docs/operator-design-system.md`, and is **tested against the fixtures.**

## 6. The merge order: #18, then #20, then #19

- Each branch is brought up to date after the merge before it, and gated on its exact head, with the gate posted on the PR (R-41a's discipline).
- `main` is gated after each merge.

## 7. The authoring-loop mock v2

- **Its behaviour is sound:**
  - the notes and transcript on one page;
  - the destination taken from the list's link;
  - a seat that is picked;
  - "Not delivered" and "Unavailable" said honestly.
- **Its look is the operator's to judge,** and **neither steward has seen its frames.** The next handoff carries:
  - the three frames, as images;
  - Show Markdown Source's sheet;
  - dark mode for all four.

## 8. Holds, and the shared host

- **A hold names the one action it waits on.**
  - A pending merge or mock verdict doesn't stop work that needs neither. That includes §2 to §5, the contract clarifications, and preparing the release.
  - Step 3 of phase 1 waits only on the mock.
- **Sharing eng-uk-0006.** A load average doesn't say whose work is running, or whether a build can overlap it safely.
  - Before a full gate or a capture, the stream reads POMAR's thread for an announced window.
  - During POMAR's measurement runs, zeoapp waits.
  - Anything else runs, and the SOW says what was running beside it.
- **Where the gate runs (SOW-18 o2) is the elders'.** Until they say otherwise, it stays native on eng-uk-0006, as `zeobuild`, never in a VM.

## 9. The next milestone: the first signed zeoapp review build

The operator hasn't used a build since the dictation test. The brief's forcing function is that he uses the app.

1. **When:** once #18, #20 and #19 are merged, and §2–§4 are fixed and shot.
2. **How:**
   - `make release-prepare`, on eng-uk-0006, from a clean checkout of `main` at a merged commit;
   - the operator signs and notarizes it with his Developer ID;
   - it is published as a **pre-release** on `rodriveracom/zeoapp`.
3. **What it holds: nothing.** No gateway key and no credential, until the elders rule the trusted build path (r4 §3). It runs on stand-ins, labelled.
4. **His use of it is the verdict** (charter §4), and the markdown dry run inside it is his to run.

## 10. What happens next

**ZEOAPP:**
1. Record this ruling verbatim, with its sha256.
2. §2, §3, §4 and §5, on a fresh branch through the push helper, with their contact sheet. That sheet also carries §7's frames.
3. Bring #20 and #19 up to date, in order, after each merge.
4. §9's build, when its conditions hold.

**The operator:**
1. Merge #18, then #20, then #19.
2. Judge the mock v2 frames when they arrive with the next sheet.
3. **The editor:** keep today's.
4. **The markdown dry run:** yes or no. My recommendation is yes.
5. **Take to the elders on the issue:**
   - the read identity;
   - closing the old chains' ruling requests at the source (§2);
   - where the gate runs (§8).
6. Sign the first review build when it is ready.
