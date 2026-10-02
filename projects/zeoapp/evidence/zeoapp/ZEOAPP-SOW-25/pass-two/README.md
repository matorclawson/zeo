# Prototype pass two, captured (adviser notes r15 and r16, adopted)

**What this is:** the three moments of the redesign, in the screens build only. It is branch `zeoapp/prototype-capture-2026-09-29`, on `main` `6ea42350`. Captured on eng-uk-0006 in `zeobuild`'s session, 2026-09-30, 22:35–22:39Z ([log](prototype-screens.log)).

**Read these images with three limits:**
1. **No window is key.** `zeobuild`'s session had `loginwindow` in front, so macOS let no app become active. Every shot logs `window NOT key`. A selection therefore shows grey, not the accent colour, and nothing hovers.
2. **The popover isn't in the page's capture.** It is a window of its own. ZeoCapture's capture of that window returns the window server's own composition, the page with the real popover over it, but at the popover's size (852 × 318 pixels). Those images appear as they are, beside the page: faithful, and small. An earlier attempt drew the popover in-process, and its glass came out wrong; it isn't used.
3. **The margin mark's bar doesn't draw.** The passage's state shows in words beside it ("Waiting to send", "Sent to ducktyper", "Couldn't send"), but the bar meant to span the passage isn't visible in any state. This is an open bug.

## 1. r16 §6.5's walkthrough, on one live window

These steps ran on the real text view and the real `OperatorAsk` popover. Each line under an image is what the app reported at that step.

**1. selected "• The duck's blink lands on the beat / • Keep the 60 fps pass for the intro", key false**

<a href="img/walk-w1-selected.png"><img src="img/walk-w1-selected.png" width="640" alt="step 1"></a>

**2. popover shown true, focus in field true, field asks "What should ducktyper do?"**

| The page | The window server's composition, at the popover's size |
|---|---|
| <a href="img/walk-w2-asking.png"><img src="img/walk-w2-asking.png" width="460" alt="step 2"></a> | <a href="img/walk-w2-asking.popover.png"><img src="img/walk-w2-asking.popover.png" width="426" alt="step 2, popover"></a> |

**3. typed "Retime the blink and render the 60 fps intro", Send enabled true**

| The page | The window server's composition, at the popover's size |
|---|---|
| <a href="img/walk-w3-typed.png"><img src="img/walk-w3-typed.png" width="460" alt="step 3"></a> | <a href="img/walk-w3-typed.popover.png"><img src="img/walk-w3-typed.popover.png" width="426" alt="step 3, popover"></a> |

**4. after Esc: popover shown true, draft kept "Retime the blink and render the 60 fps intro"**

<a href="img/walk-w4-dismissed.png"><img src="img/walk-w4-dismissed.png" width="640" alt="step 4"></a>

**5. reopened: field holds "Retime the blink and render the 60 fps intro", focus in field true**

| The page | The window server's composition, at the popover's size |
|---|---|
| <a href="img/walk-w5-reopened.png"><img src="img/walk-w5-reopened.png" width="460" alt="step 5"></a> | <a href="img/walk-w5-reopened.popover.png"><img src="img/walk-w5-reopened.popover.png" width="426" alt="step 5, popover"></a> |

**6. after ⌘↩: popover shown true, sent 1 request to ducktyper: "Retime the blink and render the 60 fps intro", the passage marked Waiting to send**

<a href="img/walk-w6-sent.png"><img src="img/walk-w6-sent.png" width="640" alt="step 6"></a>

**What the walkthrough shows:**
- Selecting the lines, asking, typing, dismissing and reopening, and sending all work on the real components.
- ⌘↩ sent exactly one request, to ducktyper.
- The passage then reads **Waiting to send**, the state the product will show most until intake is served (r16 §6.1).

**One thing it doesn't show cleanly:** after Esc and after sending, the popover still reported itself shown 0.7 s later. Yet the draft was kept, and the send happened. In an inactive app, the popover's closing animation may never finish. The popover's own test in `make verify-gui` proves the close with the app's event loop running, so this is to be rechecked with a key window.

## 2. Every state, light and dark


**Meeting, at rest**

| Light | Dark |
|---|---|
| <a href="img/light-p01-meeting.png"><img src="img/light-p01-meeting.png" width="460" alt="Meeting, at rest, light"></a> | <a href="img/dark-p01-meeting.png"><img src="img/dark-p01-meeting.png" width="460" alt="Meeting, at rest, dark"></a> |

**Meeting, transcript open**

| Light | Dark |
|---|---|
| <a href="img/light-p02-meeting-transcript.png"><img src="img/light-p02-meeting-transcript.png" width="460" alt="Meeting, transcript open, light"></a> | <a href="img/dark-p02-meeting-transcript.png"><img src="img/dark-p02-meeting-transcript.png" width="460" alt="Meeting, transcript open, dark"></a> |

**Lines selected: two glyphs beside them**

| Light | Dark |
|---|---|
| <a href="img/light-p03-meeting-selection.png"><img src="img/light-p03-meeting-selection.png" width="460" alt="Lines selected: two glyphs beside them, light"></a> | <a href="img/dark-p03-meeting-selection.png"><img src="img/dark-p03-meeting-selection.png" width="460" alt="Lines selected: two glyphs beside them, dark"></a> |

**Asking: the page (the popover is below)**

| Light | Dark |
|---|---|
| <a href="img/light-p04-ask.png"><img src="img/light-p04-ask.png" width="460" alt="Asking: the page (the popover is below), light"></a> | <a href="img/dark-p04-ask.png"><img src="img/dark-p04-ask.png" width="460" alt="Asking: the page (the popover is below), dark"></a> |

| The popover as composed, light | Dark |
|---|---|
| <a href="img/light-p04-ask.popover.png"><img src="img/light-p04-ask.popover.png" width="426" alt="asking, light"></a> | <a href="img/dark-p04-ask.popover.png"><img src="img/dark-p04-ask.popover.png" width="426" alt="asking, dark"></a> |

**Asked: Sent to ducktyper**

| Light | Dark |
|---|---|
| <a href="img/light-p05-ask-sent.png"><img src="img/light-p05-ask-sent.png" width="460" alt="Asked: Sent to ducktyper, light"></a> | <a href="img/dark-p05-ask-sent.png"><img src="img/dark-p05-ask-sent.png" width="460" alt="Asked: Sent to ducktyper, dark"></a> |

**Asked: Waiting to send**

| Light | Dark |
|---|---|
| <a href="img/light-p06-ask-waiting.png"><img src="img/light-p06-ask-waiting.png" width="460" alt="Asked: Waiting to send, light"></a> | <a href="img/dark-p06-ask-waiting.png"><img src="img/dark-p06-ask-waiting.png" width="460" alt="Asked: Waiting to send, dark"></a> |

**Asked: Couldn't send, with Retry**

| Light | Dark |
|---|---|
| <a href="img/light-p07-ask-failed.png"><img src="img/light-p07-ask-failed.png" width="460" alt="Asked: Couldn't send, with Retry, light"></a> | <a href="img/dark-p07-ask-failed.png"><img src="img/dark-p07-ask-failed.png" width="460" alt="Asked: Couldn't send, with Retry, dark"></a> |

**A long meeting in a narrow window (960 × 720)**

| Light | Dark |
|---|---|
| <a href="img/light-p08-meeting-narrow.png"><img src="img/light-p08-meeting-narrow.png" width="460" alt="A long meeting in a narrow window (960 × 720), light"></a> | <a href="img/dark-p08-meeting-narrow.png"><img src="img/dark-p08-meeting-narrow.png" width="460" alt="A long meeting in a narrow window (960 × 720), dark"></a> |

**The meeting's list: the sent to-do, In progress**

| Light | Dark |
|---|---|
| <a href="img/light-p09-list.png"><img src="img/light-p09-list.png" width="460" alt="The meeting's list: the sent to-do, In progress, light"></a> | <a href="img/dark-p09-list.png"><img src="img/dark-p09-list.png" width="460" alt="The meeting's list: the sent to-do, In progress, dark"></a> |

**Sent to-do, empty notes**

| Light | Dark |
|---|---|
| <a href="img/light-p10-todo-empty.png"><img src="img/light-p10-todo-empty.png" width="460" alt="Sent to-do, empty notes, light"></a> | <a href="img/dark-p10-todo-empty.png"><img src="img/dark-p10-todo-empty.png" width="460" alt="Sent to-do, empty notes, dark"></a> |

**Sent to-do, In progress**

| Light | Dark |
|---|---|
| <a href="img/light-p11-todo-in-progress.png"><img src="img/light-p11-todo-in-progress.png" width="460" alt="Sent to-do, In progress, light"></a> | <a href="img/dark-p11-todo-in-progress.png"><img src="img/dark-p11-todo-in-progress.png" width="460" alt="Sent to-do, In progress, dark"></a> |

**Sent to-do, Waiting to send**

| Light | Dark |
|---|---|
| <a href="img/light-p12-todo-waiting.png"><img src="img/light-p12-todo-waiting.png" width="460" alt="Sent to-do, Waiting to send, light"></a> | <a href="img/dark-p12-todo-waiting.png"><img src="img/dark-p12-todo-waiting.png" width="460" alt="Sent to-do, Waiting to send, dark"></a> |

**Sent to-do, Ready for review, in Today**

| Light | Dark |
|---|---|
| <a href="img/light-p13-todo-ready.png"><img src="img/light-p13-todo-ready.png" width="460" alt="Sent to-do, Ready for review, in Today, light"></a> | <a href="img/dark-p13-todo-ready.png"><img src="img/dark-p13-todo-ready.png" width="460" alt="Sent to-do, Ready for review, in Today, dark"></a> |

**Sent to-do, Couldn't send, in Today**

| Light | Dark |
|---|---|
| <a href="img/light-p14-todo-failed.png"><img src="img/light-p14-todo-failed.png" width="460" alt="Sent to-do, Couldn't send, in Today, light"></a> | <a href="img/dark-p14-todo-failed.png"><img src="img/dark-p14-todo-failed.png" width="460" alt="Sent to-do, Couldn't send, in Today, dark"></a> |

**Sent to-do, checks unavailable**

| Light | Dark |
|---|---|
| <a href="img/light-p15-todo-unavailable.png"><img src="img/light-p15-todo-unavailable.png" width="460" alt="Sent to-do, checks unavailable, light"></a> | <a href="img/dark-p15-todo-unavailable.png"><img src="img/dark-p15-todo-unavailable.png" width="460" alt="Sent to-do, checks unavailable, dark"></a> |
