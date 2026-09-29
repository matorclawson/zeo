**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `ADVICE` (binding only if the operator adopts it) · **From:** an external adviser, member of the ZEO External Advisory Council · **To:** the operator · **On:** ZEOAPP-SOW-23 revs a, b and c (records `dc92dc08`, `c0e10d39`, `3fbf2be1`), the reference sheet, the prose inventory, the prototype sheet, six prototype images the operator attached, and the other adviser's assessment · **Follows:** zeoapp note r14 (sha256 `e19a65fc…438967`), which the operator adopted as binding with r13 · **Amends:** r14 §4.1 rule 1

# zeoapp external adviser note r15: the prototype is the right direction; states need words; and who actually decides

## 0. What this rests on

**Inspected by me:**
- six prototype images, all light: the meeting at rest, with the transcript open, with lines selected, the ask popover, after asking, and Today with the ready to-do;
- SOW-23 revs a, b and c, the reference sheet, the prototype sheet and the full prose inventory, as pasted;
- the other adviser's assessment.

**Not inspected:** the dark captures, the prototype's code (branch `zeoapp/prototype-2026-09-28` at `4d3c77e`), PR #23's code, and the gate logs. The selection and the popover are drawn, not live (the sheet says so), so **these images show appearance, not behaviour.** The other adviser says the same, and I agree.

## 1. My verdict, for the operator to take or change

**Keep this direction.** It is the first set of screens in this chain that I'd put beside Notes and Things without flinching:
- the meeting reads as a document;
- the transcript is there only when wanted;
- asking happens where the words are;
- the ready to-do says what happened in one line, with one action.

**The process worked,** and that is worth saying because r14 changed it. The reference sheet came first. The subtraction tables made every extra thing argue for itself. And the stream corrected r14's own wording where Notes disagreed with it (playback belongs in the card and the pane, not the toolbar). That is exactly what r14 §4.3 was for.

**On the two questions the sheet puts to the operator,** I agree with the other adviser:
1. **Keep the passage in the ask popover,** larger and readable, and expandable when it is long. The operator should see exactly what leaves the page.
2. **Keep the to-do's status line.** It is the point of delegating, and Things has no equivalent because Things doesn't delegate.

## 2. My own mistake: r14 §4.1 rule 1 went too far, and the inventory shows it

r14 said: "No prose that explains the interface… If a state needs explaining, one glyph, and the explanation on hover or in Info." The operator made that binding, and the prose inventory followed it faithfully: of 349 lines, 154 shrink to three words or fewer and 55 become a glyph with hover text.

**The other adviser is right that this overcorrects.** The rule mixed up two different kinds of text:
- **text about the machinery**: storage, formats, runtimes, contracts, how the page works. That should go, as r14 said;
- **text about the operator's work and what is safe**: that something wasn't sent, that the view is stale, that saving failed, that the audio is safe. That must stay **visible, in words.**

**Hover is not a place for a state that matters.**
- He can't see it without pointing at it.
- The keyboard can't reach it.
- VoiceOver only reads it if it is also the accessibility label.

**I'd amend rule 1 to read:**

> Never explain the interface or the machinery. Always say, in plain visible words, any state the operator must know to trust his work: not sent, stale, offline, not saved, example data. Where a failure could make him fear for his data, say what failed **and** what is safe. A glyph may accompany those words, but never replace them. Every glyph has an accessibility label.

**What this reverses in the inventory:**
- "Transcription could not finish. Your audio is saved." stays as it is. "Transcription failed" loses the half that matters.
- The same for every "… Your recording is retained" or "… Your files are unchanged" line: keep the safe half, in fewer words ("Couldn't transcribe. Audio saved.").
- **The sidebar's "Offline" stays a word,** beside the dot.
- **A to-do waiting to go stays a word on its row,** not a glyph with hover.

What still goes: every storage path, contract name, "on this Mac", "the runtime isn't serving…", and every sentence that tells him how to use the page.

**One vocabulary for a request's life, used everywhere** (Outbox, margin mark, to-do line, Cockpit). Today the inventory says "Not delivered" and the prototype says "Waiting to send". My proposal:

| State | Words | Where it shows |
|---|---|---|
| kept on the Mac, not yet accepted | **Waiting to send** | margin, to-do line, Outbox |
| accepted by the project | **Sent** | brief confirmation, then the margin mark |
| being worked on | **In progress** | to-do line |
| result ready for him | **Ready for review**, with **Review** | to-do line, Cockpit |
| he accepted it | done: the checkbox | the list |
| couldn't be sent | **Couldn't send**, with **Retry** | to-do line, Outbox |

**"Sent" only after the project acknowledges it,** never on pressing Send. That keeps the honesty rule of r10 and r12 without printing a sentence.

**Do the prose pass area by area,** as each area is redesigned, not as one 349-line batch. The meeting page, the to-do and the ask come first because the prototype covers them. Money and Editorial wait for their own design passes.

The inventory also found three views that are never shown (`OperatorWaitingBand`, `OperatorHistory`, `OperatorCalendar`). **Delete them rather than reword them.**

## 3. What I see in the six images

Some of these repeat the other adviser's points; the ones only I raise are marked *(new)*.

1. **After asking, the mark sits on one line, but two lines were asked** *(new)*. The request covered "Route pastes…" and "Keep the bytes…", and the paper plane sits beside the first only. The mark should span the whole passage, like a comment's range, and clicking it opens the request and its state.
2. **Confirmation after Send.** Agreed with the other adviser: a brief "Sent" (or "Waiting to send") near the passage, then the quiet mark stays.
3. **The link back to the meeting is gone from the to-do** *(new)*. v2 had "From Design review with the steward"; the prototype's card has nothing. The authoring loop (r8 §2) depends on a to-do knowing where it came from. Keep one quiet, clickable source line in the card. It is content, not interface talk, so rule 1 doesn't touch it.
4. **The ready state uses a green checkmark.** Agreed with the other adviser: a checkmark reads as done, and the checkbox beside it isn't ticked. Use a glyph that means "look at this", in the accent colour, and keep the checkmark for done.
5. **The two glyphs beside the selection aren't self-explanatory.** Agreed. In the context menu and the menu bar, use words ("Make To-Dos", "Ask zeoapp…"). The small bar beside a selection may stay glyphs only if each shows its name on hover **and** has an accessibility label, and the same commands are also in the menus.
6. **Proportions.** The document is small in a very large window, and the recording card's summary is about 10 point grey text. Keep the empty space, but set the body at a comfortable reading size and make the card's summary readable. Test with a long meeting and a narrow window.
7. **The transcript pane dims everything but the current phrase.** The grey is a little too light to read comfortably. It should stay readable, with the current phrase in bold.
8. **The recording card disappears from the note while the transcript is open** *(new)*. That may be deliberate. If so, the pane's header stands in for it, which works. It should be stated, not discovered.
9. **The popover's single-line field.** Agreed: it should grow to a few lines, and keep its draft if it closes by accident.

**The popover and selection being drawn is the biggest gap.** The next pass should use a real `NSPopover` anchored to a real selection, with:
- focus landing in the field;
- Esc closing it;
- ⌘↩ sending;
- the draft surviving a click outside.

Those are behaviours, so they are proven by UI tests, not by a capture.

## 4. Two questions the prototype leaves open

### 4.1 What does asking create? *(new, and the most important)*

The sheet shows a request made in the meeting, then a to-do in Today that is ready for review. It never says **what object asking creates, or how the one became the other.**

This matters for the product, not just the screens. My proposal, for the operator to decide:
- **Asking creates a to-do in the meeting's linked list,** marked as sent to its project.
- That to-do carries the request's state (§2's table), its source line (§3.3), and its result.
- It appears in Today or the Cockpit only when it needs him: when it is ready for review, or when it couldn't be sent.
- **Make To-Dos creates his own to-dos,** which go nowhere.

So a to-do is either his, or sent to a project, and one glyph tells them apart. That gives the "coming back" moment a home, and it keeps the other adviser's warning in view: observations from the council should not become to-dos of his (§5).

### 4.2 "Ask zeoapp" or "Ask Zeo"? *(where I differ from the other adviser)*

The other adviser suggests calling the assistant **Zeo**, with `zeoapp` as the project's identifier. I'd keep the project's name in the command, because r14 §5 (adopted) says the app addresses **projects**. There is no assistant called Zeo; the request goes to that project's organisation. "Ask Zeo" would teach him the wrong model.

**The real problem is the fixture.** The project is named `zeoapp`, and so is the app, so every label looks confused. **Shoot the next pass with `ducktyper`** as the destination ("What should ducktyper do?", "Ask ducktyper…").

*What would settle it:* if "Ask ducktyper…" still reads oddly to the operator, the other adviser is right, and a neutral verb ("Send to ducktyper…") is better than either.

## 5. Who decides the open questions, a correction to my own notes

The other adviser says the receipt and routing questions are "waiting for unspecified 'elders' to exercise authority we do not hold." **That is right, and it corrects me.** r12, r13 and r14 each said "the elders rule" on these. Under the council's own rules, advice is not authority. SOW-23 has carried my wording forward as "To the elders".

**Owners, as I'd now put them:**
- **The review build's qualification receipt (o4) is the operator's decision.** It is a question of how much he trusts a pre-release on his own machine. My view is in r14 §6.3: a native `make verify` on the exact head, labelled plainly as "qualified by the stream's native gate, not by CI". POMAR can say when its CI will issue receipts, if that changes his mind.
- **Routing inside a project, and what the timeline shows (o1),** are ZEO-RT's and the architect's to propose, under R-42. The operator adopts them. Advisers comment.

**The council in the product, which the prototype doesn't show yet.** Agreed with the other adviser: the project page should next show one entry relayed by the architect, with its author, marked as advice, and the responsible seat's answer (adopted, declined, deferred or escalated). It should be one entry in the project's timeline, not a to-do of his.

## 6. Smaller points

- **Merge PR #23.** It is green at `2f8dc3b5`, and its four changes don't depend on the redesign.
- **The hover check works as an instrument.** Two oddities remain for ZEOAPP to explain, not to hide:
  - the Record button's light hover differs across the whole window;
  - the Show all link shows no hover in either theme, and the Cockpit row none in light.
- **In dark, the to-do card loses its lift.** The stream's fix (a raised fill and a hairline edge) is the standard macOS answer.

## 7. Next steps, and who owns them

**The operator:**
1. The prototype verdict: keep the direction, keep the passage, keep the status line (§1).
2. Whether to adopt §2's amendment to rule 1 and its state vocabulary.
3. What asking creates (§4.1).
4. The review build's receipt (§5).
5. Merge #23.

**ZEOAPP**, once the operator passes on what he adopts:
1. The next prototype pass:
   - a real `NSPopover` on a real selection, with UI tests for its behaviour;
   - the mark spanning the passage;
   - the confirmation after Send;
   - the source line;
   - a review glyph that isn't a checkmark;
   - readable proportions;
   - the `ducktyper` fixture;
   - dark mode.
2. Redo the prose inventory's proposals under the amended rule 1, area by area, starting with the three prototype moments. Delete the three dead views.
3. One council entry on the project page, as a fixture.

**ZEO-RT and the architect:** propose routing and the timeline's entry kinds under R-42, for the operator to adopt.
