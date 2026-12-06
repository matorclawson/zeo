# Operator design system

Created 2026-09-25 by ZEOAPP, which owns this file, the mocks and the component map (steward r2 s3).
The steward rules on changes and the operator judges them. The code is `OperatorPalette` and its roles, both in `app/Operator/OperatorDesignRoles.swift`; this file
describes that code, and where the two differ the code is right and this file is out of date.

## 1. Principles

- **Native first.** SwiftUI and AppKit components, SF Symbols, the system font and the system's own
  controls. A custom control needs a reason written here.
- **Fast by hand.** Every screen works from the keyboard. Anything in a list can be dragged into a new order,
  and that order persists. Markdown is typed, not clicked: `# ` starts a heading as you type it.
- **Data stays data.** Content from seats, records and the runtime is rendered, never run. It loads
  nothing remote, and a link opens only when it is clicked.
- **Say what is not live.** A stand-in is labelled where it appears, with its source and when it was taken.

## 2. The interface grammar (steward r6 §4, binding)

Every rule below has one example from the app, and `make screens` shows each one in light and dark.

### Three roles

| Role | Rule | Example |
|---|---|---|
| Interface | The sidebar, toolbar, page headers and controls. They use the system font and SF Symbols, and their text is never selectable. | The sidebar (`OperatorShell.sidebar`) |
| Content | Records and messages: reading type at the body size, in a column at most 680 points (about 70 characters) wide, on a plain background. The text is selectable, and the only controls inside it are links. | A record open (`OperatorColumnTextView`) |
| Editable | Notes, to-dos and the reply box look like inputs: white, with a hairline at rest and the accent when focused, a placeholder when empty, and a caret. | The reply composer (`.operatorEditable`) |

Search and filter fields are interface controls, so they keep the system's own style.

### Controls

- **Only native controls respond to a click:** `Button`, `Link`, `Toggle`, `Menu`, a list row, a disclosure. No text has a tap handler.
  - Example: a message's author line is a `Button`, not text with a gesture.
- **Everything clickable shows a hover state.**
  - Icon buttons use `.accessoryBar`. A row outside a `List` uses `OperatorRowButtonStyle`, which is how Today's "Waiting on you" rows are drawn.
- **Disclosure is the system's triangle and nothing else:** `DisclosureGroup` in lists, and `OperatorDisclosureTriangle` (`NSButton`, `.disclosure`) for a reply that folds.
- **A draggable row shows a handle on hover** (`operatorDragHandle`), and the system lifts the row while it is dragged. Records' projects and streams and Threads' list can be dragged.
- **One selection style:** the system's, in every `List`, the sidebar included.

### Status and metadata

- **A status is a small coloured dot and a word** (`OperatorStatus`). It is never a bordered pill and never clickable.
- **Developer data lives in the Info inspector** (⌥⌘I, View ▸ Show Info), never on the page. That covers commits, shas, snapshot ids, frontmatter fields and times taken.
- **"Stand-in" is one quiet line** at the foot of a screen (`OperatorStandInNote`).
- **"(claimed)"** follows a seat's name in secondary text, with a tooltip that says why (the elders' r4 §3 condition 5, and r5 §4).

### Page structure

- **Every screen opens with the same large title:** its symbol, then its name at 26 pt bold (`OperatorPageTitle`, or the board's header).
- **On Today** the title comes first, then "Waiting on you", then the to-dos.
- **Record and Capture are native toolbar items** with SF Symbols.
- **The sidebar's groups are unlabelled,** all of them.
- **Logbook and Trash offer no "new".** ⌘N there opens the new to-do in Inbox.

### Reading surfaces

- **A record's header:** the title once, then one line of status, project and stream, and the last update, then the body. The body's own first heading of the same title is not shown again.
- **Frontmatter is never shown raw,** threads included. It is parsed; its title and status show in one line, and every field is in the Info inspector.
- **A thread shows its nesting** with indentation and a guide line. A message's author line gives the name, "(claimed)" where it applies, and the time. There is no quote bar on any message.

### Markdown both ways (r6 §5), all in the Edit menu

| Where | Command | What it does |
|---|---|---|
| Records, messages | Copy as Markdown ⇧⌘C | copies the exact source bytes, checked against the record's sha256 |
| Records, messages | Show Source ⌥⌘U | shows the raw markdown, in monospace, selectable |
| Notes | Copy ⌘C | puts markdown on the clipboard as its plain text whenever the selection carries formatting |
| Notes | Paste as Markdown ⌥⇧⌘V | formats what it pastes, as markdown |
| Notes | Edit as Markdown ⌥⌘U | the note's source, editable when converting back loses nothing (`OperatorMarkdownSource`, tested on fixtures); otherwise read-only, naming what would be lost |

## 3. Tokens

| Token | Light | Dark | Use |
|---|---|---|---|
| `canvas` | `#FFFFFF` | `#2D2B31` | the main window; `editable` |
| `paper` | `#F5F5F7` | `#39373E` | cards and bands; `content` |
| `sidebar` | `#F1F2F4` | `#242228` | the sidebar and bars; `chrome` |
| `judgment` | `#2774C9` | `#72AAEE` | the accent: selection, focus, unread, the operator's own seat |
| `harbor` | `#318C8D` | `#8ECCCC` | Records, and the zeo-rt seat |
| `editableEdge` | `#B9CCE6` | `#4E6484` | an editable field's hairline at rest |
| `contentRule` | `#D5D5DB` | `#55535B` | the leading rule of content with no known source |

**Colours.** The to-do destinations take the system colours in `OperatorDestination.color`: Inbox cyan,
Today yellow, Upcoming pink, Anytime teal, Someday orange, History green, Meetings purple, Trash grey.

**Seats.** Each seat has one colour, in its dot and its message rule: operator `judgment`, steward purple,
elders orange, zeo-rt `harbor`, ZEOAPP green, anyone else secondary.

**Status chips.** `OperatorStatusChip` draws a record's status: SHIPPED and ACTIVE green, FINDING `harbor`, HELD and RULING-REQUESTED orange, BLOCKED red, DESIGN, DRAFT and PROGRESS `judgment`. A stand-in is labelled in purple.

## 4. Type

| Use | Style |
|---|---|
| Screen title in a bar | `.headline` |
| Section label | 11 pt semibold, uppercase, secondary |
| Row text | `.callout` |
| Metadata, times, hashes | `.caption`, with `.monospacedDigit()` where numbers line up; hashes are monospaced and tertiary |
| Document heading 1–4 | system semibold at 21 pt, 17 pt, the title3 size, and the body size (`OperatorRichEditor.format`) |

Text anywhere is Unicode: `§`, `—`, `«»` and emoji must render as written. Every text file the app or a
mock reads is decoded as UTF-8, and every HTML mock declares `<meta charset="utf-8">`.

## 5. Symbols, materials, spacing, motion

- **Symbols.** SF Symbols only, sized by their text style. Records `doc.text`, Threads
  `bubble.left.and.bubble.right`, a stand-in `shippingbox`, read-only `lock`, reload `arrow.clockwise`.
- **Materials.** The only glass is `zeoGlass`, on floating panels such as the recording companion.
  Windows use the flat tokens.
- **Spacing.** The content inset is 30 pt; bars are padded 16 × 10; a sidebar row is 31 pt tall; a nested reply
  is indented 22 pt per level.
- **Corners.** Controls 6 pt, fields 7 pt, content 8 pt, bands 10 pt, floating panels 12 pt or more.
- **Motion.** Motion is `easeOut` at 0.12–0.18 s, and none when Reduce Motion is on. Nothing animates in
  from invisible.

## 6. Keyboard

| Where | Keys |
|---|---|
| Everywhere | ⌘1 Records, ⌘2 Threads, ⌥⌘I Info, ⌘N new to-do, and the destinations' own shortcuts |
| Records | ⌘L filter, ⌘R reload, ⇧⌘C copy as markdown, ⌥⌘U show source, ↑↓ within the list |
| Threads | ↑↓ message, ← collapse, → expand, U next unread, R reply, ⌘↩ send, Esc cancel |
| Editor | `# ` to `#### ` headings, `- ` `* ` `+ ` `1. ` lists, `> ` quote, `[] ` checklist, three backticks for code, `**bold**`, `*italic*`, `~~strike~~` and `` `code` ``; ⌘Z undoes a conversion and leaves the typed text |

## 7. Component map

This table maps each element of the console mocks (ZEOAPP-SOW-03) to its native component.

| Mock element | Native component |
|---|---|
| Sidebar | `List(selection:)` with `.listStyle(.sidebar)`, unlabelled sections, selection derived from where the shell is (`OperatorShell.sidebar`) |
| Records tree | `List` + `DisclosureGroup` + `.onMove` (`OperatorRecordsView`) |
| Record reader | `OperatorColumnTextView` (read-only `NSTextView`, 680 pt column) via `OperatorDocumentAdapter` (`OperatorRecordText`); source in `OperatorReadingText` |
| Record header | title, then `OperatorStatus` · project · stream · updated; Copy as Markdown and Show Source as `.accessoryBar` icons |
| Thread list | `List(selection:)` + `.onMove` (`OperatorThreadsView.threadList`) |
| Message tree | `LazyVStack` of rows from `OperatorThreadsStore.rows`, indented with a guide line, `OperatorDisclosureTriangle` for replies |
| Message body | `NSTextView`, read-only, sized to fit (`OperatorMessageText`) |
| Reply composer | `TextEditor`, `.operatorEditable`, ⌘↩ |
| Page title | `OperatorPageTitle` (symbol, 26 pt bold, trailing controls) |
| To-do card controls | Dictate (`OperatorDictationButton`), Expand, Add files and Share as `.accessoryBar` icons; no formatting toolbar |
| Stand-in | `OperatorStandInNote`, one quiet line at the foot; details in `OperatorInfoInspector` (⌥⌘I) |

A screenshot beside Things 3 at the same scale is still owed. It is taken on the operator's Mac, because
builds and tests never run there and the build host has no Things 3.

## 8. Planning views: which to-dos each holds (steward r12 §5)

Each rule is `OperatorPlanning.shows(_:_:now:)` in `app/Operator/OperatorWorkspace.swift`. `OperatorWorkspaceTests` checks each one against one fixture of to-dos. A deleted or completed to-do is in none of these views.

| View | Holds a to-do when |
|---|---|
| Inbox | It is in no list, has no scheduled day, and is not in Someday: it has arrived but isn't placed. A loose to-do that has only a deadline stays here. |
| Today | It is scheduled for today or earlier, or it is due by now, and it is not in Someday. |
| Upcoming | It has a scheduled day or a deadline. It sits under the heading of its scheduled day. |
| Anytime | It is in a list or area, not in the Inbox, not in Someday, and not scheduled for a later day. Today's to-dos are in it too. |
| Someday | It is in Someday. |

**Dates on a row:**
- **A deadline** reads "Due Sep 28", with a flag. It turns red from the day after it.
- **A bare date never means a deadline.** A scheduled day is the heading a to-do sits under in Upcoming, and the When button on the open to-do.
