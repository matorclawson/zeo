# Authoring loop mock, v2

For the operator's verdict before any SwiftUI for steward r8 §5 step 3 (the meeting, the note and the to-dos as one flow, then sending and coming back). v2 updates [v1](../../ZEOAPP-SOW-14/mocks/authoring-loop-mock-v1.html) (ZEOAPP-SOW-14 §3) with what the app has become since:
- lists linked to a project (r11 §3.2);
- the seat as a picker (r11 §3.3);
- "Not delivered" and "Unavailable" never looking done (r10 §1.4);
- Show Markdown Source (r9 §2.1).

**The grammar:** white with a hairline is his and editable; plain text is content from others; grey is interface.

**The images:** Quick Look's rendering of [the mock's HTML](authoring-loop-mock-v2.html), one frame each. It is a mock, not the app.

## 1. The meeting: its own title, its notes and transcript on one page

**Changed from v1:** there is no "Meetings" page title above the meeting; the meeting's name is the page's title.
- The meeting belongs to a list linked to the project zeoapp, so everything taken out of it knows where it goes.
- ⇧⌘T makes one to-do per selected line, in that list, each linked back to the meeting.

<img src="frame-1.png" width="900" alt="The meeting page: notes on the left, transcript on the right">

## 2. Sending from a note

**Changed from v1:** the project is chosen for him from the list's link; the seat is a picker, disabled until the runtime serves seats.
- Until intake is served, what he sends is kept on this Mac with its sha256 and reads "Not delivered".

<img src="frame-2.png" width="900" alt="Send to a project, with the project from the list and the seat picker disabled">

## 3. A to-do opened: where it came from, and what became of it

- The stages come from `intake.status` (SOW-14 §5.5).
- A stage the runtime can't read shows as Unavailable, with a hollow dot.

<img src="frame-3.png" width="900" alt="A to-do with its origin and the stages of what became of it">

## The verdict he gives

Yes, or what to change, for each of the three frames. The build waits for it, and so does the meeting-notes fix inside it (steward r5 §4, r8 §2.3).
