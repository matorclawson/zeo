# The r14 prototype beside Apple and Things (adviser note r14 §4.2–§4.4)

**What this is:** the three moments, drawn in SwiftUI/AppKit on fixtures. It is a throwaway compiled only into the screens build (`make screens` with `SCREENS_PROTOTYPE=1`), on branch `zeoapp/prototype-2026-09-28` at `4d3c77e`, and it is not in the product.

**How it was captured:** all 22 shots are faithful, taken by ZeoCapture on eng-uk-0006 at 1440 × 900 points ([log](prototype-screens.log)). **Nothing here merges into the product before the operator's verdict.**

**Two things are drawn rather than live:**
- the text selection;
- the popover, which macOS would open in a window of its own that a capture of the main window can't include.

The references and their sources are in [the reference sheet](../reference/README.md).

## 1. The meeting page, beside Notes

| Notes | zeoapp prototype |
|---|---|
| <img src="../reference/apple-notes-recording-transcript.png" width="460" alt="Notes, recording and transcript"> | <a href="img/light-p02-meeting-transcript.png"><img src="img/light-p02-meeting-transcript.png" width="460" alt="Prototype, transcript open"></a> |
| <img src="../reference/apple-notes-highlights.png" width="460" alt="Notes, a note"> | <a href="img/light-p01-meeting.png"><img src="img/light-p01-meeting.png" width="460" alt="Prototype, meeting at rest"></a> |

**At rest**

| Light | Dark |
|---|---|
| <a href="img/light-p01-meeting.png"><img src="img/light-p01-meeting.png" width="460" alt="At rest, light"></a> | <a href="img/dark-p01-meeting.png"><img src="img/dark-p01-meeting.png" width="460" alt="At rest, dark"></a> |

**Transcript open**

| Light | Dark |
|---|---|
| <a href="img/light-p02-meeting-transcript.png"><img src="img/light-p02-meeting-transcript.png" width="460" alt="Transcript open, light"></a> | <a href="img/dark-p02-meeting-transcript.png"><img src="img/dark-p02-meeting-transcript.png" width="460" alt="Transcript open, dark"></a> |

**Lines selected: two glyphs beside them (Make To-Dos, Ask zeoapp)**

| Light | Dark |
|---|---|
| <a href="img/light-p03-meeting-selection.png"><img src="img/light-p03-meeting-selection.png" width="460" alt="Lines selected, light"></a> | <a href="img/dark-p03-meeting-selection.png"><img src="img/dark-p03-meeting-selection.png" width="460" alt="Lines selected, dark"></a> |

**Subtraction check against Notes (r14 §4.3):**

| What ours has | Does Notes have it? | Why it stays, or what happens to it |
|---|---|---|
| The meta line "Sep 26 · 32 min · zeoapp" | Notes has a date line | It stays. It is r14 §4.4.1's one quiet line, and the project it names is where requests go. |
| The recording card's one-line summary | Notes' card has a preview | It stays, as in Notes. |
| Three toolbar glyphs (Make To-Dos, Ask zeoapp, Transcript) | Notes' toolbar is glyphs only | It stays. The first two are dimmed until there is a selection. |
| Two glyphs beside a selection | Writing Tools offers its own | It stays. Their names and shortcuts are on hover and in the menus. |
| Playback in the toolbar (r14 §4.4.1's wording) | No: Notes keeps it in the card and the pane | **Removed:** playback lives in the card and at the pane's foot, as in Notes. |

## 2. Asking zeoapp to act, beside Writing Tools

| Writing Tools | zeoapp prototype |
|---|---|
| <img src="../reference/apple-writing-tools-on-selection.png" width="460" alt="Writing Tools on a selection"> | <a href="img/light-p04-ask.png"><img src="img/light-p04-ask.png" width="460" alt="Prototype, asking"></a> |

**Asking: a popover at the selection, opening on its field**

| Light | Dark |
|---|---|
| <a href="img/light-p04-ask.png"><img src="img/light-p04-ask.png" width="460" alt="Asking, light"></a> | <a href="img/dark-p04-ask.png"><img src="img/dark-p04-ask.png" width="460" alt="Asking, dark"></a> |

**Asked: a quiet mark in the margin; hover gives when**

| Light | Dark |
|---|---|
| <a href="img/light-p05-ask-sent.png"><img src="img/light-p05-ask-sent.png" width="460" alt="Asked, light"></a> | <a href="img/dark-p05-ask-sent.png"><img src="img/dark-p05-ask-sent.png" width="460" alt="Asked, dark"></a> |

**Asked while zeoapp takes no requests: the mark is a clock; hover says it is waiting to send**

| Light | Dark |
|---|---|
| <a href="img/light-p06-ask-waiting.png"><img src="img/light-p06-ask-waiting.png" width="460" alt="Asked while zeoapp takes no requests, light"></a> | <a href="img/dark-p06-ask-waiting.png"><img src="img/dark-p06-ask-waiting.png" width="460" alt="Asked while zeoapp takes no requests, dark"></a> |

**Subtraction check against Writing Tools:**

| What ours has | Does Writing Tools have it? | Why it stays, or what happens to it |
|---|---|---|
| The field "What should zeoapp do?" | Yes: "Describe your change" | It stays. |
| The passage, once, on one quiet line | No | **It has to earn its place.** r14 §4.4.2 asks for it because the passage leaves the page, where Writing Tools edits it in place. For the operator to decide: keep the line, or rely on the highlight behind the popover. |
| The project token, "zeoapp" | No | It stays. The request goes somewhere, and the token says where. No seat (r14 §5). |
| One prominent action, Send (⌘↩) | Writing Tools has two, Proofread and Rewrite | It stays. |
| A margin mark after asking | No | It stays. It is how he finds what he asked, like a comment mark, and it is quiet. |

**A flaw the capture shows:** the popover's arrow barely shows, so the popover looks detached from the selection. In the product this is a real `NSPopover`, which draws its own arrow, so the fault belongs to the prototype, not the design.

## 3. Coming back to the to-do, beside Things 3

| Things 3 | zeoapp prototype |
|---|---|
| <img src="../../ZEOAPP-SOW-14/things-reference/5-checklists-mac-2.png" width="460" alt="Things 3, an open to-do"> | <a href="img/light-p09-todo-ready.png"><img src="img/light-p09-todo-ready.png" width="460" alt="Prototype, ready for review"></a> |

**Empty notes: one quiet line, no box**

| Light | Dark |
|---|---|
| <a href="img/light-p07-todo-empty.png"><img src="img/light-p07-todo-empty.png" width="460" alt="Empty notes, light"></a> | <a href="img/dark-p07-todo-empty.png"><img src="img/dark-p07-todo-empty.png" width="460" alt="Empty notes, dark"></a> |

**Working on it**

| Light | Dark |
|---|---|
| <a href="img/light-p08-todo-working.png"><img src="img/light-p08-todo-working.png" width="460" alt="Working on it, light"></a> | <a href="img/dark-p08-todo-working.png"><img src="img/dark-p08-todo-working.png" width="460" alt="Working on it, dark"></a> |

**Ready for review: one line, one action**

| Light | Dark |
|---|---|
| <a href="img/light-p09-todo-ready.png"><img src="img/light-p09-todo-ready.png" width="460" alt="Ready for review, light"></a> | <a href="img/dark-p09-todo-ready.png"><img src="img/dark-p09-todo-ready.png" width="460" alt="Ready for review, dark"></a> |

**Waiting to send: a clock; hover says why**

| Light | Dark |
|---|---|
| <a href="img/light-p10-todo-waiting.png"><img src="img/light-p10-todo-waiting.png" width="460" alt="Waiting to send, light"></a> | <a href="img/dark-p10-todo-waiting.png"><img src="img/dark-p10-todo-waiting.png" width="460" alt="Waiting to send, dark"></a> |

**Checks unavailable: a hollow glyph with its reason on hover**

| Light | Dark |
|---|---|
| <a href="img/light-p11-todo-unavailable.png"><img src="img/light-p11-todo-unavailable.png" width="460" alt="Checks unavailable, light"></a> | <a href="img/dark-p11-todo-unavailable.png"><img src="img/dark-p11-todo-unavailable.png" width="460" alt="Checks unavailable, dark"></a> |

**Subtraction check against Things:**

| What ours has | Does Things have it? | Why it stays, or what happens to it |
|---|---|---|
| A lifted card, plain notes, three glyphs at its foot | Yes | It stays. |
| One status line with at most one action | No | **It has to earn its place:** a to-do that zeoapp is acting on has a state he needs at a glance. Its one action (Review, Open) is the only prominent control. |
| Activity, folded | No | It stays folded. It holds sent, picked up and PR opened, which r14 §4.4.3 moves out of sight. |

**A flaw the capture shows:** in dark, the card's lift nearly disappears, because the shadow doesn't show on a dark background. Things' published screenshots are light only, so there is no reference for dark. The next pass gives the card a slightly raised dark fill and a hairline edge, which is what macOS does for cards in dark.

## 4. Against r14 §4.1

- **No prose explaining the interface:** none on any of the 22 screens. The explanations are on hover:
  - the waiting clock;
  - the hollow checks glyph;
  - the glyphs' names and shortcuts.
- **At most one prominent control per view:**
  - the meeting page has none;
  - the popover has Send;
  - the to-do has Review, when it is ready.
- **A document is not a field:**
  - the meeting notes and the to-do notes are borderless;
  - the only bordered text box is the popover's one field, where he types the request.
