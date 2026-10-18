# Zeo phase 1 contact sheet, fifth round

- **Head:** every screen of the operator's Mac app at zeoapp `37ff7078`.
- **Capture:** faithful, by ZeoCapture on eng-uk-0006, at 1440 × 900 points, downscaled to 1440 px wide. Each image opens full size.
- **Fixtures:** labelled stand-ins for GitHub, the records and the threads, until the runtime serves them.
- **What this round shows** is in [ZEOAPP-SOW-23](../../../../sow/zeoapp/ZEOAPP-SOW-23-r13-r14-adopted-main-green-changed-first-sheet.md).

| | |
|---|---|
| Gate | `make verify` on eng-uk-0006, natively: exit 0 in 417 s, log sha256 `fa3e0d1e…` ([result](../gate-runs/main-37ff707-make-verify.result)) |
| Faithful | 102 shots ([full](full-screens.log), [empty](empty-screens.log), [no read identity](unread-screens.log)) |
| Measured | launch to usable Cockpit: 615 ms (target under 1 s, r7 §2.9) |
| Measured | Intake keystroke on the main thread, through display, with a 400-line draft: p50 0.84 ms, p95 1.31 ms, max 6.93 ms |


## Changed since the last sheet (r13 §4.1)

Found by comparing each image, pixel by pixel, with the same screen in [ZEOAPP-SOW-21's sheet](../../ZEOAPP-SOW-21/contact-sheet/README.md) (main `867998e5`), not from memory. A pixel counts as changed when any channel differs by more than 8 of 255. Each image is 1,296,000 pixels. Every comparison is in [changed.txt](changed.txt), and the tool is [imgdiff.swift](imgdiff.swift). The full sheet follows as evidence.

**Changed on purpose, by #22 (r12):**

### Cockpit

The count and the fold (r12 §2). Changed pixels: 25344 light, 27430 dark.

| Light | Dark |
|---|---|
| <a href="img/full-light-01-cockpit.png"><img src="img/full-light-01-cockpit.png" width="460" alt="Cockpit, light"></a> | <a href="img/full-dark-01-cockpit.png"><img src="img/full-dark-01-cockpit.png" width="460" alt="Cockpit, dark"></a> |

### To-do (open)

Notes and controls at a reading width (r12 §4.3). Changed pixels: 31582 light, 31681 dark.

| Light | Dark |
|---|---|
| <a href="img/full-light-02-todo-open.png"><img src="img/full-light-02-todo-open.png" width="460" alt="To-do (open), light"></a> | <a href="img/full-dark-02-todo-open.png"><img src="img/full-dark-02-todo-open.png" width="460" alt="To-do (open), dark"></a> |

### Today, pointer on a to-do

The row's hover fill now shows (see the hover check below). Changed pixels: 42901 light, 43316 dark.

| Light | Dark |
|---|---|
| <a href="img/full-light-28-hover-todo.png"><img src="img/full-light-28-hover-todo.png" width="460" alt="Today, pointer on a to-do, light"></a> | <a href="img/full-dark-28-hover-todo.png"><img src="img/full-dark-28-hover-todo.png" width="460" alt="Today, pointer on a to-do, dark"></a> |

### Anytime

r12's rule for Anytime (r12 §5.2). Changed pixels: 128452 light, 123986 dark.

| Light | Dark |
|---|---|
| <a href="img/full-light-09-anytime.png"><img src="img/full-light-09-anytime.png" width="460" alt="Anytime, light"></a> | <a href="img/full-dark-09-anytime.png"><img src="img/full-dark-09-anytime.png" width="460" alt="Anytime, dark"></a> |

### Upcoming

Deadlines read Due with a flag (r12 §5.1). Changed pixels: 12409 light, 5646 dark.

| Light | Dark |
|---|---|
| <a href="img/full-light-08-upcoming.png"><img src="img/full-light-08-upcoming.png" width="460" alt="Upcoming, light"></a> | <a href="img/full-dark-08-upcoming.png"><img src="img/full-dark-08-upcoming.png" width="460" alt="Upcoming, dark"></a> |

### Send to project

The seat picker reads None yet (r12 §4.2). Changed pixels: 44493 light, 52895 dark.

| Light | Dark |
|---|---|
| <a href="img/full-light-27-send-sheet.png"><img src="img/full-light-27-send-sheet.png" width="460" alt="Send to project, light"></a> | <a href="img/full-dark-27-send-sheet.png"><img src="img/full-dark-27-send-sheet.png" width="460" alt="Send to project, dark"></a> |

### Intake

The seat picker reads None yet (r12 §4.2). Changed pixels: 11655 light, 12454 dark.

| Light | Dark |
|---|---|
| <a href="img/full-light-04-intake.png"><img src="img/full-light-04-intake.png" width="460" alt="Intake, light"></a> | <a href="img/full-dark-04-intake.png"><img src="img/full-dark-04-intake.png" width="460" alt="Intake, dark"></a> |

**Changed incidentally:**

- **The Records folder pane, light only.** It came out wider than in the last sheet, and no commit touched it, so the split view's width isn't fixed from one run to the next. r13 §2.6 asks for a narrower, resizable pane; that goes with the r13 branch. Changed pixels: 222656 (record), 207217 (Info), 219390 (Source).
- **The sidebar selection** is now the accent colour, because the window is key when captured (#22). Inbox 6905, Someday 6901, Meetings 9397 pixels.
- **Dates in the fixtures moved on a day:** relative times on the project page (4099 pixels) and the meeting times.
- **The Cockpit behind a sheet** changed with the Cockpit itself: the palette, the switcher and the toolbar hover.
- **Under 1,000 pixels, all text or a caret:** the deadline on Today and on the list's notes, the meeting page's date, the text caret in Quick Entry and the empty switcher, and the toolbar's title in dark Records.

<a href="img/full-light-22-record-open.png"><img src="img/full-light-22-record-open.png" width="460" alt="Records, light, wider folder pane"></a>

**New shots:** Show Markdown Source on a to-do's notes (32), in both themes, below.

## The hover check (r13 §3)

Each hover shot is compared with its rest shot from the same run. **No changed pixels means no hover was captured,** whatever the caption says. The pointer is moved by a synthetic event posted to the app (`trusted false` in the log), and the log names the view under it.

| Shot | Against | Light | Dark | What the log says |
|---|---|---|---|---|
| Cockpit row | Cockpit | 6899 px, 10,518-220,550 | 34167 px, 260,161-1179,202 | over a SwiftUI container |
| To-do row | Today | 43873 px, 230,52-1439,208 | 45198 px, 231,0-1439,208 | over `OperatorTaskPointerView`; to-do hover events: 1 in light, 2 in dark |
| Record button | Cockpit | 7666 px, 10,13-1391,619 | 458 px, 1362,13-1390,39 | over the toolbar item |
| Show all link | Project | **no change** | **no change** | over a SwiftUI button |

**What that shows:**
- **The to-do row's hover is now captured in both themes.** SOW-22 o5 said it couldn't be: the row's tracking area now takes pointer moves inside it (#22), and the log counts the events.
- **The Cockpit row: dark only.** In light, the only change is in the sidebar, the Cockpit row's selection; the row itself shows no fill. It is the first hover of the run, so it may be taken before the window is active.
- **The Record button: dark shows exactly the button** (1362,13–1390,39). In light, the whole window differs, so the button's own change can't be told apart.
- **The Show all link: no hover in either theme.** Captures don't include the pointer, so a link whose only hover is the pointing-hand cursor shows nothing here. Whether it needs a hover of its own is a design question for the prototype.

## The sidebar, as read off its own image (r10 §3.1)

For a reviewer without the images, the sidebar's rows are read off the capture with Vision's text recognition. A row that scrolled out of the window isn't read; the empty run shows the whole list. In light mode a stray "• I|" after Inbox is Intake's badge "1", which the reader places by height, not by row.

- light, as read from its image: Capture | Intake | Inbox | • I| Meetings | Planning | Today | Upcoming | Anytime | Someday | Zeroemployee | Zeo app: the design reset | Pomar build host | Home | Autumn garden | Running | Cockpit | org-profrodai | org-zeroemployeeorg | zeoapp | ducktyper | ducktyper-visuals | zeobroadcastingstudio | profrod-site | zero-employee | zeonewsroom | Offline | + New List v
- dark, as read from its image: Capture | Intake | Inbox | Meetings | Planning | Today | Upcoming | Anytime | Someday | Zeroemployee | Zeo app: the design reset | Pomar build host | Home | Autumn garden | Running | Cockpit | org-profrodai | org-zeroemployeeorg | zeoapp | ducktyper | ducktyper-visuals | zeobroadcastingstudio | profrod-site | zero-employee | zeonewsroom | • Offline | New List v
- light, as read from its image: Capture | Intake | Inbox | • I| Meetings | Planning | Today | Upcoming | Anytime | Someday | Running | Cockpit | Done | Logbook | Trash | • Offline | + New List ~
- dark, as read from its image: Capture | Intake | Inbox | Meetings | Planning | Today | Upcoming | Anytime | Someday | Running | Cockpit | Done | Logbook | Trash | • Offline | + New List

## Seeded screens, light and dark

### 01 Cockpit

Home. A heading counts every unresolved item; a group with nothing recent says so, and its items fold under Older unresolved (n) (r12 §2). A STUB or closeout is never blocked or waiting.

| Light | Dark |
|---|---|
| <a href="img/full-light-01-cockpit.png"><img src="img/full-light-01-cockpit.png" width="460" alt="Cockpit, light"></a> | <a href="img/full-dark-01-cockpit.png"><img src="img/full-dark-01-cockpit.png" width="460" alt="Cockpit, dark"></a> |

### 02 To-do (open)

Today with one to-do open. Its notes and controls keep a reading width (r12 §4.3).

| Light | Dark |
|---|---|
| <a href="img/full-light-02-todo-open.png"><img src="img/full-light-02-todo-open.png" width="460" alt="To-do (open), light"></a> | <a href="img/full-dark-02-todo-open.png"><img src="img/full-dark-02-todo-open.png" width="460" alt="To-do (open), dark"></a> |

### 03 Cockpit, pointer on a row

The pointer on the first Cockpit row. The hover check above says whether its fill showed.

| Light | Dark |
|---|---|
| <a href="img/full-light-03-cockpit-hover.png"><img src="img/full-light-03-cockpit-hover.png" width="460" alt="Cockpit, pointer on a row, light"></a> | <a href="img/full-dark-03-cockpit-hover.png"><img src="img/full-dark-03-cockpit-hover.png" width="460" alt="Cockpit, pointer on a row, dark"></a> |

### 04 Intake

Paste on the left, its preview on the right, the outbox below. The seat picker reads None yet until the runtime serves seats (r12 §4.2).

| Light | Dark |
|---|---|
| <a href="img/full-light-04-intake.png"><img src="img/full-light-04-intake.png" width="460" alt="Intake, light"></a> | <a href="img/full-dark-04-intake.png"><img src="img/full-dark-04-intake.png" width="460" alt="Intake, dark"></a> |

### 05 Project (open)

A project: its health, PRs with their checks, seats (not served yet), then its records with open work first, newest first; finished streams wait behind Show all (r11 §2.4).

| Light | Dark |
|---|---|
| <a href="img/full-light-05-project-open.png"><img src="img/full-light-05-project-open.png" width="460" alt="Project (open), light"></a> | <a href="img/full-dark-05-project-open.png"><img src="img/full-dark-05-project-open.png" width="460" alt="Project (open), dark"></a> |

### 06 Today

Planning only.

| Light | Dark |
|---|---|
| <a href="img/full-light-06-today.png"><img src="img/full-light-06-today.png" width="460" alt="Today, light"></a> | <a href="img/full-dark-06-today.png"><img src="img/full-dark-06-today.png" width="460" alt="Today, dark"></a> |

### 07 Inbox

The to-do Inbox.

| Light | Dark |
|---|---|
| <a href="img/full-light-07-inbox.png"><img src="img/full-light-07-inbox.png" width="460" alt="Inbox, light"></a> | <a href="img/full-dark-07-inbox.png"><img src="img/full-dark-07-inbox.png" width="460" alt="Inbox, dark"></a> |

### 08 Upcoming

To-dos by day. A deadline reads Due with a flag (r12 §5.1).

| Light | Dark |
|---|---|
| <a href="img/full-light-08-upcoming.png"><img src="img/full-light-08-upcoming.png" width="460" alt="Upcoming, light"></a> | <a href="img/full-dark-08-upcoming.png"><img src="img/full-dark-08-upcoming.png" width="460" alt="Upcoming, dark"></a> |

### 09 Anytime

Anytime: to-dos in a project that are not Someday and not scheduled after today (r12 §5.2).

| Light | Dark |
|---|---|
| <a href="img/full-light-09-anytime.png"><img src="img/full-light-09-anytime.png" width="460" alt="Anytime, light"></a> | <a href="img/full-dark-09-anytime.png"><img src="img/full-dark-09-anytime.png" width="460" alt="Anytime, dark"></a> |

### 10 Someday

Someday.

| Light | Dark |
|---|---|
| <a href="img/full-light-10-someday.png"><img src="img/full-light-10-someday.png" width="460" alt="Someday, light"></a> | <a href="img/full-dark-10-someday.png"><img src="img/full-dark-10-someday.png" width="460" alt="Someday, dark"></a> |

### 11 Logbook

Finished to-dos. A finished list has no add button.

| Light | Dark |
|---|---|
| <a href="img/full-light-11-logbook.png"><img src="img/full-light-11-logbook.png" width="460" alt="Logbook, light"></a> | <a href="img/full-dark-11-logbook.png"><img src="img/full-dark-11-logbook.png" width="460" alt="Logbook, dark"></a> |

### 12 Trash

Deleted to-dos. A finished list has no add button.

| Light | Dark |
|---|---|
| <a href="img/full-light-12-trash.png"><img src="img/full-light-12-trash.png" width="460" alt="Trash, light"></a> | <a href="img/full-dark-12-trash.png"><img src="img/full-dark-12-trash.png" width="460" alt="Trash, dark"></a> |

### 13 Meetings

One ruled list. Each row shows its date, and a length only when there is audio.

| Light | Dark |
|---|---|
| <a href="img/full-light-13-meetings.png"><img src="img/full-light-13-meetings.png" width="460" alt="Meetings, light"></a> | <a href="img/full-dark-13-meetings.png"><img src="img/full-dark-13-meetings.png" width="460" alt="Meetings, dark"></a> |

### 14 Records

Reached with ⌥⌘R, the Cockpit, a project or ⌘P. Not a sidebar row.

| Light | Dark |
|---|---|
| <a href="img/full-light-14-records.png"><img src="img/full-light-14-records.png" width="460" alt="Records, light"></a> | <a href="img/full-dark-14-records.png"><img src="img/full-dark-14-records.png" width="460" alt="Records, dark"></a> |

### 15 Threads

Reached with ⌥⌘T, the Cockpit, a project or ⌘P. Not a sidebar row.

| Light | Dark |
|---|---|
| <a href="img/full-light-15-threads.png"><img src="img/full-light-15-threads.png" width="460" alt="Threads, light"></a> | <a href="img/full-dark-15-threads.png"><img src="img/full-dark-15-threads.png" width="460" alt="Threads, dark"></a> |

### 16 Sidebar

The sidebar on its own. Things-style groups are lists, never projects (r11 §3.2); every dot says on hover what it means (r11 §3.5). Its rows, as read off this image, are in the text above.

| Light | Dark |
|---|---|
| <a href="img/full-light-16-sidebar.png"><img src="img/full-light-16-sidebar.png" width="460" alt="Sidebar, light"></a> | <a href="img/full-dark-16-sidebar.png"><img src="img/full-dark-16-sidebar.png" width="460" alt="Sidebar, dark"></a> |

### 17 Palette

⌘⇧P, the command palette, as a sheet within the window.

| Light | Dark |
|---|---|
| <a href="img/full-light-17-palette.png"><img src="img/full-light-17-palette.png" width="460" alt="Palette, light"></a> | <a href="img/full-dark-17-palette.png"><img src="img/full-dark-17-palette.png" width="460" alt="Palette, dark"></a> |

### 18 Switcher

⌘P, the switcher: projects, threads and records.

| Light | Dark |
|---|---|
| <a href="img/full-light-18-switcher.png"><img src="img/full-light-18-switcher.png" width="460" alt="Switcher, light"></a> | <a href="img/full-dark-18-switcher.png"><img src="img/full-dark-18-switcher.png" width="460" alt="Switcher, dark"></a> |

### 19 Settings

Settings is its own window (⌘,), with its tabs as the toolbar.

| Light | Dark |
|---|---|
| <a href="img/full-light-19-settings.png"><img src="img/full-light-19-settings.png" width="460" alt="Settings, light"></a> | <a href="img/full-dark-19-settings.png"><img src="img/full-dark-19-settings.png" width="460" alt="Settings, dark"></a> |

### 20 Quick entry

Quick Entry, as a sheet over the Inbox.

| Light | Dark |
|---|---|
| <a href="img/full-light-20-quick-entry.png"><img src="img/full-light-20-quick-entry.png" width="460" alt="Quick entry, light"></a> | <a href="img/full-dark-20-quick-entry.png"><img src="img/full-dark-20-quick-entry.png" width="460" alt="Quick entry, dark"></a> |

### 21 Meeting (open)

Unchanged. r14 replaces this page; its prototype is a separate sheet.

| Light | Dark |
|---|---|
| <a href="img/full-light-21-meeting-open.png"><img src="img/full-light-21-meeting-open.png" width="460" alt="Meeting (open), light"></a> | <a href="img/full-dark-21-meeting-open.png"><img src="img/full-dark-21-meeting-open.png" width="460" alt="Meeting (open), dark"></a> |

### 22 Record (open)

One title, then status, place and last update. The text sits in a reading column.

| Light | Dark |
|---|---|
| <a href="img/full-light-22-record-open.png"><img src="img/full-light-22-record-open.png" width="460" alt="Record (open), light"></a> | <a href="img/full-dark-22-record-open.png"><img src="img/full-dark-22-record-open.png" width="460" alt="Record (open), dark"></a> |

### 23 Record (Info)

Info: identifiers in monospace, prose in the system font, and a long value under its label.

| Light | Dark |
|---|---|
| <a href="img/full-light-23-record-info.png"><img src="img/full-light-23-record-info.png" width="460" alt="Record (Info), light"></a> | <a href="img/full-dark-23-record-info.png"><img src="img/full-dark-23-record-info.png" width="460" alt="Record (Info), dark"></a> |

### 24 Record (Source)

Show Markdown Source (⌥⌘U): the record's exact markdown, checked against its sha256.

| Light | Dark |
|---|---|
| <a href="img/full-light-24-record-source.png"><img src="img/full-light-24-record-source.png" width="460" alt="Record (Source), light"></a> | <a href="img/full-dark-24-record-source.png"><img src="img/full-dark-24-record-source.png" width="460" alt="Record (Source), dark"></a> |

### 25 Thread (open)

A message: its author (claimed), its frontmatter line and its text. The thread title shows twice here, in the header and again in the frontmatter line. The fix is on the r13 branch, not at this head.

| Light | Dark |
|---|---|
| <a href="img/full-light-25-thread-open.png"><img src="img/full-light-25-thread-open.png" width="460" alt="Thread (open), light"></a> | <a href="img/full-dark-25-thread-open.png"><img src="img/full-dark-25-thread-open.png" width="460" alt="Thread (open), dark"></a> |

### 26 Thread (Info)

Info for one message: seat, account, time, sha256 and frontmatter.

| Light | Dark |
|---|---|
| <a href="img/full-light-26-thread-info.png"><img src="img/full-light-26-thread-info.png" width="460" alt="Thread (Info), light"></a> | <a href="img/full-dark-26-thread-info.png"><img src="img/full-dark-26-thread-info.png" width="460" alt="Thread (Info), dark"></a> |

### 27 Send to project

Send to Project (⇧⌘↩) from a to-do: the exact bytes, a project, and a seat picker that reads None yet. Not delivered until the runtime serves intake. r14 replaces this sheet with a popover and no seat.

| Light | Dark |
|---|---|
| <a href="img/full-light-27-send-sheet.png"><img src="img/full-light-27-send-sheet.png" width="460" alt="Send to project, light"></a> | <a href="img/full-dark-27-send-sheet.png"><img src="img/full-dark-27-send-sheet.png" width="460" alt="Send to project, dark"></a> |

### 28 Today, pointer on a to-do

The pointer on the first to-do row. Its fill shows, and the log counts the hover events the row received.

| Light | Dark |
|---|---|
| <a href="img/full-light-28-hover-todo.png"><img src="img/full-light-28-hover-todo.png" width="460" alt="Today, pointer on a to-do, light"></a> | <a href="img/full-dark-28-hover-todo.png"><img src="img/full-dark-28-hover-todo.png" width="460" alt="Today, pointer on a to-do, dark"></a> |

### 29 Toolbar, pointer on Record

Hover on an icon button in the toolbar, Record (r9 §2.2).

| Light | Dark |
|---|---|
| <a href="img/full-light-29-hover-button.png"><img src="img/full-light-29-hover-button.png" width="460" alt="Toolbar, pointer on Record, light"></a> | <a href="img/full-dark-29-hover-button.png"><img src="img/full-dark-29-hover-button.png" width="460" alt="Toolbar, pointer on Record, dark"></a> |

### 30 Project, pointer on Show all

Hover on a link, Show all on a project page (r9 §2.2).

| Light | Dark |
|---|---|
| <a href="img/full-light-30-hover-link.png"><img src="img/full-light-30-hover-link.png" width="460" alt="Project, pointer on Show all, light"></a> | <a href="img/full-dark-30-hover-link.png"><img src="img/full-dark-30-hover-link.png" width="460" alt="Project, pointer on Show all, dark"></a> |

### 31 Show Markdown Source on the notes of a list

Show Markdown Source (⌥⌘U) on a list's notes: editable, because the round trip loses nothing (r9 §2.1).

| Light | Dark |
|---|---|
| <a href="img/full-light-31-markdown-source.png"><img src="img/full-light-31-markdown-source.png" width="460" alt="Show Markdown Source on the notes of a list, light"></a> | <a href="img/full-dark-31-markdown-source.png"><img src="img/full-dark-31-markdown-source.png" width="460" alt="Show Markdown Source on the notes of a list, dark"></a> |

### 32 Show Markdown Source on the notes of a to-do

Show Markdown Source (⌥⌘U) on a to-do's notes: the same rich editor, the same command (r12 §3).

| Light | Dark |
|---|---|
| <a href="img/full-light-32-markdown-source-todo.png"><img src="img/full-light-32-markdown-source-todo.png" width="460" alt="Show Markdown Source on the notes of a to-do, light"></a> | <a href="img/full-dark-32-markdown-source-todo.png"><img src="img/full-dark-32-markdown-source-todo.png" width="460" alt="Show Markdown Source on the notes of a to-do, dark"></a> |

## Without a GitHub read identity (r10 §1.4)

The same app on a stand-in that marks pull requests and CI unavailable, as ZEO-RT will serve them until the elders name a read identity. "Can't tell" never looks like "none": each shows *Unavailable* with a hollow dot, and the reason is on hover.

| Light | Dark |
|---|---|
| <a href="img/unread-light-01-cockpit.png"><img src="img/unread-light-01-cockpit.png" width="460" alt="Cockpit, light, no read identity"></a> | <a href="img/unread-dark-01-cockpit.png"><img src="img/unread-dark-01-cockpit.png" width="460" alt="Cockpit, dark, no read identity"></a> |
| <a href="img/unread-light-02-cockpit-hover.png"><img src="img/unread-light-02-cockpit-hover.png" width="460" alt="Cockpit, pointer on a row, light, no read identity"></a> | <a href="img/unread-dark-02-cockpit-hover.png"><img src="img/unread-dark-02-cockpit-hover.png" width="460" alt="Cockpit, pointer on a row, dark, no read identity"></a> |
| <a href="img/unread-light-03-project-open.png"><img src="img/unread-light-03-project-open.png" width="460" alt="Project (open), light, no read identity"></a> | <a href="img/unread-dark-03-project-open.png"><img src="img/unread-dark-03-project-open.png" width="460" alt="Project (open), dark, no read identity"></a> |
| <a href="img/unread-light-04-sidebar.png"><img src="img/unread-light-04-sidebar.png" width="460" alt="Sidebar, light, no read identity"></a> | <a href="img/unread-dark-04-sidebar.png"><img src="img/unread-dark-04-sidebar.png" width="460" alt="Sidebar, dark, no read identity"></a> |

## Beside Things 3 (r9 §2.5)

Cultured Code's own published Mac screenshots (from 2017, 1000 px crops, filed in ZEOAPP-SOW-14's evidence), beside the matching Zeo screen.

| Things 3 | Zeo |
|---|---|
| <a href="img/things-2-today-mac.png"><img src="img/things-2-today-mac.png" width="460" alt="Things 3: Today"></a><br>Today | <a href="img/full-light-06-today.png"><img src="img/full-light-06-today.png" width="460" alt="Zeo: Today"></a><br>Today |
| <a href="img/things-4-headings-mac.png"><img src="img/things-4-headings-mac.png" width="460" alt="Things 3: Headings"></a><br>Headings | <a href="img/full-light-02-todo-open.png"><img src="img/full-light-02-todo-open.png" width="460" alt="Zeo: Today, with its headings and one to-do open"></a><br>Today, with its headings and one to-do open |
| <a href="img/things-5-checklists-mac-2.png"><img src="img/things-5-checklists-mac-2.png" width="460" alt="Things 3: A checklist in a to-do"></a><br>A checklist in a to-do | <a href="img/full-light-02-todo-open.png"><img src="img/full-light-02-todo-open.png" width="460" alt="Zeo: A to-do's checklist"></a><br>A to-do's checklist |
| <a href="img/things-7-quickfind-mac.png"><img src="img/things-7-quickfind-mac.png" width="460" alt="Things 3: Quick Find"></a><br>Quick Find | <a href="img/full-light-18-switcher.png"><img src="img/full-light-18-switcher.png" width="460" alt="Zeo: ⌘P, the switcher"></a><br>⌘P, the switcher |

## Empty: a first launch with nothing in it

A list (Today, Meetings) shows its glyph alone. A screen the runtime fills (Cockpit, Threads, Records) says what will fill it.

| | |
|---|---|
| <a href="img/empty-light-01-cockpit.png"><img src="img/empty-light-01-cockpit.png" width="460" alt="01-cockpit, empty"></a><br>01 cockpit | <a href="img/empty-light-02-cockpit-hover.png"><img src="img/empty-light-02-cockpit-hover.png" width="460" alt="02-cockpit-hover, empty"></a><br>02 cockpit hover |
| <a href="img/empty-light-03-intake.png"><img src="img/empty-light-03-intake.png" width="460" alt="03-intake, empty"></a><br>03 intake | <a href="img/empty-light-04-project-open.png"><img src="img/empty-light-04-project-open.png" width="460" alt="04-project-open, empty"></a><br>04 project open |
| <a href="img/empty-light-05-today.png"><img src="img/empty-light-05-today.png" width="460" alt="05-today, empty"></a><br>05 today | <a href="img/empty-light-06-inbox.png"><img src="img/empty-light-06-inbox.png" width="460" alt="06-inbox, empty"></a><br>06 inbox |
| <a href="img/empty-light-07-upcoming.png"><img src="img/empty-light-07-upcoming.png" width="460" alt="07-upcoming, empty"></a><br>07 upcoming | <a href="img/empty-light-08-anytime.png"><img src="img/empty-light-08-anytime.png" width="460" alt="08-anytime, empty"></a><br>08 anytime |
| <a href="img/empty-light-09-someday.png"><img src="img/empty-light-09-someday.png" width="460" alt="09-someday, empty"></a><br>09 someday | <a href="img/empty-light-10-logbook.png"><img src="img/empty-light-10-logbook.png" width="460" alt="10-logbook, empty"></a><br>10 logbook |
| <a href="img/empty-light-11-trash.png"><img src="img/empty-light-11-trash.png" width="460" alt="11-trash, empty"></a><br>11 trash | <a href="img/empty-light-12-meetings.png"><img src="img/empty-light-12-meetings.png" width="460" alt="12-meetings, empty"></a><br>12 meetings |
| <a href="img/empty-light-13-records.png"><img src="img/empty-light-13-records.png" width="460" alt="13-records, empty"></a><br>13 records | <a href="img/empty-light-14-threads.png"><img src="img/empty-light-14-threads.png" width="460" alt="14-threads, empty"></a><br>14 threads |
| <a href="img/empty-light-15-sidebar.png"><img src="img/empty-light-15-sidebar.png" width="460" alt="15-sidebar, empty"></a><br>15 sidebar | <a href="img/empty-light-16-palette.png"><img src="img/empty-light-16-palette.png" width="460" alt="16-palette, empty"></a><br>16 palette |
| <a href="img/empty-light-17-switcher.png"><img src="img/empty-light-17-switcher.png" width="460" alt="17-switcher, empty"></a><br>17 switcher | <a href="img/empty-light-18-settings.png"><img src="img/empty-light-18-settings.png" width="460" alt="18-settings, empty"></a><br>18 settings |
| <a href="img/empty-light-19-quick-entry.png"><img src="img/empty-light-19-quick-entry.png" width="460" alt="19-quick-entry, empty"></a><br>19 quick entry |  |

## The recording pill

| Seeded, light | Seeded, dark | Empty, light |
|---|---|---|
| <img src="img/full-light-pill.png" height="240" alt="pill, light"> | <img src="img/full-dark-pill.png" height="240" alt="pill, dark"> | <img src="img/empty-light-pill.png" height="240" alt="pill, empty"> |
