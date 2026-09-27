# Zeo phase 1 contact sheet, third round

- **Head:** zeoapp `26972245`, [PR #17](https://github.com/rodriveracom/zeoapp/pull/17). Every screen was taken at `758a928`, except the two Show Markdown Source shots. Those were re-taken at `26972245` ([their log](markdown-source-screens.log)) after its heading was renamed; that rename, with some comments, is the only change between the two heads.
- **Capture:** faithful, by ZeoCapture on eng-uk-0006, at 1440 × 900 points, downscaled to 1440 px wide. Each image opens full size.
- **Fixtures:** labelled stand-ins for GitHub, the records and the threads, until the runtime serves them.
- **What this round answers** is in [ZEOAPP-SOW-17](../../../../sow/zeoapp/ZEOAPP-SOW-17-steward-r11-current-cockpit-lists-seats-push-helper.md).

| | |
|---|---|
| Gate | `make verify` exit 0 in 450 s, log sha256 `5416df853e344f7d28a53496c5acdf2e66d841a7f60990385ed83c6b23cbeba8` |
| Faithful | 100 shots ([full](full-screens.log), [empty](empty-screens.log), [no read identity](unread-screens.log)) |
| Measured | launch to usable Cockpit: 695 ms (target under 1 s, r7 §2.9) |
| Measured | Intake keystroke on the main thread, through display, with a 400-line draft: p50 1.42 ms, p95 2.15 ms, max 7.68 ms |

## The sidebar, as read off its own image (r10 §3.1)

The steward can't see the images, so the sidebar's rows are read off the capture with Vision's text recognition. A row that scrolled out of the window isn't read. The empty run shows the whole list.

- light, as read from its image: Capture | Intake | Inbox | • I| Meetings | Planning | Today | Upcoming | Anytime | Someday | Zeroemployee | Zeo app: the design reset | Pomar build host | Home | Autumn garden | Running | Cockpit | org-profrodai | org-zeroemployeeorg | zeoapp | ducktyper | ducktyper-visuals | zeobroadcastingstudio | profrod-site | zero-employee | zeonewsroom | Offline | + New List v
- dark, as read from its image: Capture | Intake | Inbox | Meetings | Planning | Today | Upcoming | Anytime | Someday | Zeroemployee | Zeo app: the design reset | Pomar build host | Home | Autumn garden | Running | Cockpit | org-profrodai | org-zeroemployeeorg | zeoapp | ducktyper | ducktyper-visuals | zeobroadcastingstudio | profrod-site | zero-employee | zeonewsroom | • Offline | New List v
- light, as read from its image: Capture | Intake | Inbox | • I| Meetings | Planning | Today | Upcoming | Anytime | Someday | Running | Cockpit | Done | Logbook | Trash | • Offline | + New List ~
- dark, as read from its image: Capture | Intake | Inbox | Meetings | Planning | Today | Upcoming | Anytime | Someday | Running | Cockpit | Done | Logbook | Trash | • Offline | + New List

## Seeded screens, light and dark

### 01 Cockpit

Home. Each group shows what changed in the last 14 days, newest first; anything older folds into Older (n). A STUB or closeout is never blocked or waiting, and a row does not repeat its stream (r11 §2).

| Light | Dark |
|---|---|
| <a href="img/full-light-01-cockpit.png"><img src="img/full-light-01-cockpit.png" width="460" alt="Cockpit, light"></a> | <a href="img/full-dark-01-cockpit.png"><img src="img/full-dark-01-cockpit.png" width="460" alt="Cockpit, dark"></a> |

### 02 To do (open)

Today with one to-do open: its notes, checklist, tag and date.

| Light | Dark |
|---|---|
| <a href="img/full-light-02-todo-open.png"><img src="img/full-light-02-todo-open.png" width="460" alt="To do (open), light"></a> | <a href="img/full-dark-02-todo-open.png"><img src="img/full-dark-02-todo-open.png" width="460" alt="To do (open), dark"></a> |

### 03 Cockpit, pointer on a row

Hover on a Cockpit row: its fill and its one action (r9 §2.2). No Accessibility grant was needed.

| Light | Dark |
|---|---|
| <a href="img/full-light-03-cockpit-hover.png"><img src="img/full-light-03-cockpit-hover.png" width="460" alt="Cockpit, pointer on a row, light"></a> | <a href="img/full-dark-03-cockpit-hover.png"><img src="img/full-dark-03-cockpit-hover.png" width="460" alt="Cockpit, pointer on a row, dark"></a> |

### 04 Intake

Paste on the left, its preview on the right, the outbox below. The seat is a disabled picker until the runtime serves seats (r11 §3.3); code in the preview sits on a quiet background (r11 §3.4).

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

To-dos by day.

| Light | Dark |
|---|---|
| <a href="img/full-light-08-upcoming.png"><img src="img/full-light-08-upcoming.png" width="460" alt="Upcoming, light"></a> | <a href="img/full-dark-08-upcoming.png"><img src="img/full-dark-08-upcoming.png" width="460" alt="Upcoming, dark"></a> |

### 09 Anytime

Anytime.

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

Unchanged until the operator approves the authoring-loop mock: the notes and the transcript are not one page yet.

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

A message: its author (claimed), its frontmatter line and its text. The title shows once.

| Light | Dark |
|---|---|
| <a href="img/full-light-25-thread-open.png"><img src="img/full-light-25-thread-open.png" width="460" alt="Thread (open), light"></a> | <a href="img/full-dark-25-thread-open.png"><img src="img/full-dark-25-thread-open.png" width="460" alt="Thread (open), dark"></a> |

### 26 Thread (Info)

Info for one message: seat, account, time, sha256 and frontmatter.

| Light | Dark |
|---|---|
| <a href="img/full-light-26-thread-info.png"><img src="img/full-light-26-thread-info.png" width="460" alt="Thread (Info), light"></a> | <a href="img/full-dark-26-thread-info.png"><img src="img/full-dark-26-thread-info.png" width="460" alt="Thread (Info), dark"></a> |

### 27 Send to project

Send to Project (⇧⌘↩) from a to-do: the exact bytes, a project and a seat. "Not delivered" until the runtime serves intake.

| Light | Dark |
|---|---|
| <a href="img/full-light-27-send-sheet.png"><img src="img/full-light-27-send-sheet.png" width="460" alt="Send to project, light"></a> | <a href="img/full-dark-27-send-sheet.png"><img src="img/full-dark-27-send-sheet.png" width="460" alt="Send to project, dark"></a> |

### 28 Today, pointer on a to do

Hover on a to-do row, which can be dragged (r9 §2.2).

| Light | Dark |
|---|---|
| <a href="img/full-light-28-hover-todo.png"><img src="img/full-light-28-hover-todo.png" width="460" alt="Today, pointer on a to do, light"></a> | <a href="img/full-dark-28-hover-todo.png"><img src="img/full-dark-28-hover-todo.png" width="460" alt="Today, pointer on a to do, dark"></a> |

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

### 31 Markdown (Source)

Show Markdown Source (⌥⌘U) on a list's notes: editable, because the round trip loses nothing (r9 §2.1).

| Light | Dark |
|---|---|
| <a href="img/full-light-31-markdown-source.png"><img src="img/full-light-31-markdown-source.png" width="460" alt="Markdown (Source), light"></a> | <a href="img/full-dark-31-markdown-source.png"><img src="img/full-dark-31-markdown-source.png" width="460" alt="Markdown (Source), dark"></a> |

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
