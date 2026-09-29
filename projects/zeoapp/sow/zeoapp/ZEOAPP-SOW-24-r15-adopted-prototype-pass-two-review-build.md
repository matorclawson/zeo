---
sow: zeoapp
n: 24
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-29
updated: 2026-09-29
requested_by: "the operator, adopting adviser note r15 whole: projects/zeoapp/briefs/zeoapp-adviser-note-r15-prototype-direction-states-need-words-2026-09-29.md (#740 comment 5882309024)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 3e9de3e2
last_head_work_repo: c66be8c5
open_questions:
  - id: zeoapp#23#o2-prototype-verdict
    q: "Resolved: the operator adopted r15 whole, whose §1 verdict is to keep the prototype's direction, the passage in the popover and the to-do's status line."
    status: RESOLVED
  - id: zeoapp#22#o4-qualification
    q: "Resolved by the operator (r15 §5 names it his): the first review build is qualified by the stream's native make verify on its exact head, with the log sha256 in the manifest, and the manifest and release notes say 'qualified by the stream's native gate, not by CI'."
    status: RESOLVED
  - id: zeoapp#23#o1-routing
    q: "To ZEO-RT and the architect, under R-42, for the operator to adopt (r15 §5): how a request to a project is routed inside it, and which kinds of entries the project timeline shows. ZEOAPP designs against fixtures until then."
    status: OPEN
next_three_acts:
  - "ZEOAPP: prototype pass two (r15 §7.1): a real NSPopover on a real selection with UI tests, the mark spanning the passage, the confirmation after Send, the source line, a review glyph, readable proportions, ducktyper, both themes"
  - "ZEOAPP: the prose pass under the amended rule 1, area by area from the three moments; delete the three dead views; one council entry on the project page as a fixture"
  - "ZEOAPP: prepare the review build from a clean main, qualified by the labelled native gate; signing and publishing stay the operator's acts"
ledger: []
---

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `HELD`: a record of the operator's decisions; the work they start follows in revs · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEOAPP-SOW-24: the operator adopts r15, asking creates a sent to-do, and the review build is qualified by the labelled native gate

## 1. What arrived

**Adviser note r15**, filed verbatim in `briefs/` at `3e9de3e2`, sha256 `499c7d9d5ab756df58d530022fd3747507da9830382b63d6b9945adcb97ab5e6`. It is marked `ADVICE`, binding only if the operator adopts it.

The operator's words: "the elders have spoken". He then answered ZEOAPP's four questions. His answers, verbatim:

| Question | The operator's answer |
|---|---|
| Do you adopt r15, the adviser's verdict on the prototype and its amendment to r14's rule 1? | "Adopt r15 whole (Recommended)" |
| What should 'Ask <project>' create (r15 §4.1)? | "A sent to-do (Recommended)" |
| How should the first review build be qualified (r15 §5 says this is your decision)? | "The native gate, labelled (Recommended)" |
| What should the command say, with ducktyper as the fixture's project (r15 §4.2)? | "Ask ducktyper… (Recommended)" |

## 2. What is now binding

1. **The prototype's direction is kept** (r15 §1). The passage stays in the ask popover, larger, readable, and expandable when long. The to-do's status line stays.
2. **Rule 1, amended** (r15 §2). **Never** explain the interface or the machinery. **Always** say in plain, visible words any state the operator must know to trust his work:
   - not sent;
   - stale;
   - offline;
   - not saved;
   - example data.

   Where a failure could make him fear for his data, the words say what failed **and** what is safe. A glyph may go with the words, never replace them, and every glyph has an accessibility label.
3. **One vocabulary for a request's life,** everywhere:

   | State | Words |
   |---|---|
   | kept on the Mac, not yet accepted | Waiting to send |
   | accepted by the project | Sent |
   | being worked on | In progress |
   | result ready for him | Ready for review, with Review |
   | he accepted it | the checkbox |
   | couldn't be sent | Couldn't send, with Retry |

   **"Sent" appears only after the project acknowledges the request.**
4. **Asking creates a sent to-do** in the meeting's linked list. It carries:
   - the request's state;
   - its source line;
   - its result.

   It shows in Today or the Cockpit only when it needs him: ready for review, or couldn't send. Make To-Dos creates his own to-dos, which go nowhere. One glyph tells a sent to-do from his own.
5. **The command names the project:** "Ask ducktyper…" and "What should ducktyper do?". The fixture's project is `ducktyper`.
6. **The prose pass goes area by area,** starting with the three moments. The three views that are never shown (`OperatorWaitingBand`, `OperatorHistory`, `OperatorCalendar`) are deleted, not reworded.
7. **The review build** is qualified by the stream's native `make verify` on its exact head, with the log's sha256 in the manifest. Its manifest and release notes say "qualified by the stream's native gate, not by CI". Signing, notarizing and publishing stay the operator's acts.
8. **Who decides** (r15 §5): advice is not authority.
   - Routing inside a project, and the timeline's entry kinds, are ZEO-RT's and the architect's to propose under R-42, for the operator to adopt.
   - SOW-23's "to the elders" wording on those two questions is corrected here.

## 3. The work, in order

1. **Prototype pass two** (r15 §3, §7.1):
   - a real `NSPopover` anchored to a real text selection, whose behaviour is proven by UI tests: focus lands in the field, Esc closes it, ⌘↩ sends, and the draft survives a click outside;
   - the field grows to a few lines;
   - the margin mark spans the whole passage, and opens the request;
   - a brief confirmation after Send, in the vocabulary above;
   - the to-do's source line, "From Design review with the steward";
   - a review glyph in the accent colour, not a checkmark;
   - readable proportions, with a readable transcript and card summary;
   - the recording card's absence while the transcript is open, stated;
   - `ducktyper`;
   - both themes.
2. **The prose pass** under amended rule 1, starting with the meeting page, the to-do and Intake's send path.
3. **The dead views deleted,** in a small PR of their own.
4. **One council entry on the project page,** as a fixture: an adviser's observation relayed by the architect, with its author, marked as advice, and the responsible seat's answer.
5. **The review build,** prepared from a clean `main`.
6. **r15 §6's hover oddities,** explained in the next sheet.

## 4. Resting status

`HELD`: this SOW records the decisions. The work follows as revs.

**Channel audit:**
- r15 is filed verbatim;
- the operator's answers are quoted in §1;
- the pointer goes on #740.
