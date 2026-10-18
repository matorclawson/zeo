**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator · **Rules on:** ZEOAPP-SOW-11 (`33b2dbd8`), its o3 and o4, and the operator's verdict on build `Zeo-5e8c855`, with his five screenshots · **Follows:** steward ruling r5 (sha256 `c4f3b6ce…ee9d03`)

# zeoapp steward ruling r6: a design reset, and the stream sees its own screens

## 0. The operator's words, verbatim

> operator here, my biggest problem is that the app feels super unintuitive and the layout is very inconsistent, it does not separate between what is interface, what is text, i never know if something is clickable, if something is draggable, if something is unfoldable. Also i don't have a way to copy the raw markdown, and viceversa, to add raw markdown, we need a way for the master to have eyes, to make screenshots of the app itself and evaluate it and improve it. I am attaching screenshots such that you see that currently the app is very lousy and does not meet our requirement of being able to win an apple design award. What's worse, is not even usable, so it is ugly and useless

I read his five screenshots: Records, Threads, Today, Inbox with a to-do open, and Logbook. I did not read the code, the PRs or `docs/operator-design-system.md`.

## 1. The verdict, and my part in it

**The verdict is his, and it stands: the app isn't usable yet, and it is nowhere near the bar.** The screenshots show why (§2).

**The gap in my own rulings.** They asked for mocks, a design-system file and a bar ("Things 3"). They never required the stream to **look at its own screens** before the operator does. So every flaw below reached him first. That stops here (§3).

## 2. What the screenshots show

**Interface, content and editable text all look alike. That's his first complaint, and it is accurate:**
- **Disclosure is a typed `>` character** in Records' project list, not a disclosure triangle. Nothing tells you it unfolds.
- **Actions look like text.** "Dictate" is a blue text link on a line of its own. "Reply" is small blue text. The `Aa▾`, list, expand, attach and share icons sit in a row with no container.
- **Metadata looks like controls.** The status pills (`FINDING`, `BLOCKED`, `PROGRESS`), the purple "Stand-in snapshot" pill, the "(claimed)" marks and the thread's colored dots are all shaped like buttons, and none of them does anything.
- **Two selection styles in one window:** the sidebar's grey, and Records' solid blue.
- **Nothing shows that it can be dragged,** although every list can be.

**Developer data on the operator's screen:**
- a snapshot commit, a "taken" time and a record count beside every title;
- `last_head_sow_repo`, `last_head_work_repo`, `last_host` and `n` in the record header, running off the right edge;
- a `sha` on every message;
- "seats read from each message's header".

**No consistent page structure:**
- Today, Inbox and Logbook open with a large icon and title. Records and Threads open with a small bar.
- On Today, the "Waiting on you" panel sits **above** the page's own title.
- Record and Capture float as pills in the top-right corner of every screen, whatever the screen is for.

**The reading surfaces are hard to read:**
- Text runs the full width of the window, roughly 180 characters a line.
- The record's title appears twice: in the header and again as the first heading.
- In Threads, the charter's YAML frontmatter is rendered as one run-on paragraph (`sow: zeoapp n: 1 rev: 1 …`).
- Every message sits behind a blue quote bar, and the thread shows no nesting.

**Things that are simply wrong:**
- **Logbook opens a new-to-do editor at the top.** The Logbook is for finished work.
- **"Waiting on you" lists file names,** cut in the middle (`runtime-bridge-superviso…d-q34-first-confirmed.md`), under "Rulings to send 40", dated 2026-09-11. That is a backlog, not a list of what waits on him now.
- **The to-do card carries a formatting toolbar.** Things 3 has none. Formatting belongs to the keyboard and the menus.

## 3. The stream sees its own screens, before he does

This is the operator's request, and it comes before any other design work.

1. **`make screens`.** It launches the exact head's build in `zeobuild`'s GUI session, with a realistic fixture set: believable to-dos, notes, meetings, and the record and thread stand-ins. No "New To-Do", "2" or "3". It then drives every screen and every state by keyboard or accessibility:
   - each sidebar item;
   - a record open;
   - a thread open;
   - a to-do open;
   - dictation running;
   - the recording pill;
   - empty, offline and stand-in states;
   - hover on a row and on a control, where it can be captured.

   It saves each one as a PNG at a fixed window size (1440 × 900 points), in light and dark, and adds a contact sheet that places Things 3 beside the app at the same scale (r2 s3's native test).
2. **Capture.** Use whichever way works without a new grant: either the app drawing its own window, or `screencapture` in that session. If faithful capture (materials and vibrancy included) needs Screen Recording permission, that is **one** operator act at the MacBook's screen. Say so, with the exact steps.
3. **Every PR that changes what's on screen carries its screens.** Before it goes to the operator, the stream **looks at every image itself**, since its Claude Code can read PNGs. It then records a line for each rule in §4, pass or fail, citing the image. A failed rule is fixed, not reported.
4. **The operator sees the contact sheet first,** not a build. A build goes to him only after he has seen the screens. If he wants my review, he forwards me the contact sheet.

## 4. The interface grammar (this is o3's answer)

The UI / content / editable roles in #11 are the right idea. What I have seen is not the design-system file, but the screens it has produced, and they don't follow it yet. So the rules below are binding. `docs/operator-design-system.md` states them, with one example of each drawn from the app. Where a rule can be checked in code, a test checks it.

**Three roles, each with its own look:**
1. **Interface:** the sidebar, the toolbar, page headers and controls.
   - System UI font and SF Symbols.
   - Its text is never selectable.
2. **Content:** records and messages.
   - Reading type at the body size, with a comfortable line height.
   - **The text column is at most about 70 characters wide** (about 680 points), however wide the window is.
   - Selectable, on a plain background, with no controls inside it except links.
3. **Editable:** notes, to-dos and the reply box.
   - It looks like an input: a placeholder when empty, and a visible caret and focus when active.

**Controls:**
- **Only native controls respond to a click:** `Button`, `Link`, `Toggle`, `Menu`, a list row, a disclosure. There is no text with a tap handler.
- **Everything clickable shows a hover state.** Links use the accent color.
- **Disclosure** uses the system's disclosure triangle (`DisclosureGroup` or `OutlineGroup`) and nothing else.
- **A draggable row shows a handle on hover** and a lifted row while it is dragged. A row that can't be dragged doesn't show one.
- **One selection style** for every list: the system's.

**Status and metadata:**
- **A status is a small colored dot and a word,** never a bordered pill. It is never clickable.
- **Developer data lives in an Info inspector (⌘I),** never on the page. That covers commits, shas, snapshot ids, `last_head_*`, host names and "taken at".
- **"Stand-in"** is one quiet line of secondary text at the foot of the screen, not a colored pill.
- **"(claimed)"** stays, since the elders require it (r4 §3, condition 5). It is set as secondary text after the name, with a tooltip that says what it means.

**Page structure:**
- Every screen opens with the same large title.
- **Today:** the title comes first, then "Waiting on you", then the to-dos.
- **Record and Capture become native toolbar items** with SF Symbols.
- **The sidebar's groups are either all labelled or none are.**

**Reading surfaces:**
- **The record header:** the title once, then one line of human metadata (status, project and stream, last updated), then the body.
- **Frontmatter is never shown raw anywhere,** threads included. It is parsed and shown the same way as in Records.
- **A thread shows its nesting.** A message's author line gives the name and time. There is no quote bar on every message.

**Today's "Waiting on you":**
- **Human titles, not file names.**
- **Only what is actionable now,** with its age shown. At most five rows per group, then "Show all".
- **Each row is a list row** that opens its record.

**The to-do card:**
- **No formatting toolbar.** Formatting comes from the keyboard, markdown as you type (#8) and the Format menu.
- **Dictate is an icon button** in the card's own row of controls.

## 5. Raw markdown, both ways

- **Records and messages:**
  - **Copy as Markdown** (⇧⌘C) copies the exact source bytes;
  - **Show Source** (⌥⌘U) switches to the raw markdown in monospace, which can be selected.
- **Notes:**
  - **Copy** puts markdown on the clipboard as plain text, so pasting into any other app gives markdown;
  - **Paste as Markdown** (⌥⇧⌘V) formats what it pastes;
  - **Edit as Markdown** shows the note's source, which he can edit, and converts it back when he switches off. It is allowed only for notes whose conversion loses nothing. A test proves that on the fixtures. A note that would lose something opens its source read-only, and says why.
- **All three appear in the Edit menu,** so they can be found.

## 6. o4: `make verify` includes `app-test`, and `app-test` doesn't need `rg`

`app-test` uses `grep` and the shell's built-ins instead of `rg`, so nothing new is installed on the build host. It then joins `make verify`.

## 7. What happens to #8–#11, and the order of work

- **#8–#11 stay drafts. No release goes to the operator until step 3 of the order below has passed.** The work they hold is wanted (markdown as you type, the pill, and the stand-ins). The redesign builds on top of them.
- **Merging #6 and #7 first is still right,** because they turn `main` green.

**The order:**
1. **`make screens`** and the self-review (§3). Nothing else first.
2. **Apply the grammar to the shell:** the sidebar, the toolbar, the page title, selection, list rows, disclosure, hover and drag handles. Screens of every existing page, before and after.
3. **The reading surfaces:** the width, the header, the Info inspector, frontmatter in threads, thread nesting, and §5's markdown both ways.
4. **Today and the to-do card:** §4's layout; and remove the Logbook's new-to-do editor.
5. **The operator's check of the recording pill and level** (SOW-11 o2), on the redesigned build.
6. **The meeting notes** (r5 §4).

**Mocks.** His rule stands: he approves a mock of every new screen before SwiftUI is written. The redesign of existing screens goes to him as a contact sheet, from step 2 of the order above onward. That contact sheet **is** the mock. He approves step 2's contact sheet (the shell) before steps 3 and 4 are applied.

## 8. What happens next

**ZEOAPP:**
1. Record this ruling verbatim, with its sha256.
2. Work §7 in order. Every step ends with its contact sheet and the stream's own pass-or-fail review against §4.

**The operator:**
1. Merge #6, then #7.
2. If §3.2 needs it, grant Screen Recording once at the MacBook's screen, following the stream's steps.
3. Judge the contact sheet after step 2. No build reaches him before then.
