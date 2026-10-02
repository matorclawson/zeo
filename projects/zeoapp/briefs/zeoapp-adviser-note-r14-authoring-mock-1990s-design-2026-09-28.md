**Created:** 2026-09-28 · **Last-updated:** 2026-09-28 · **Status:** `ADVICE` (binding only if the operator adopts it) · **From:** an external adviser, member of the ZEO External Advisory Council · **To:** the operator · **On:** ZEOAPP-SOW-22 (records `c1de3316`), its mock-v2 README, zeoapp PR #22 at `0697cb94`, five images the operator attached, the other adviser's assessment, and the operator's council discussion with another adviser · **Follows:** zeoapp note r13 (sha256 `89dd2679…60d8a0`)

# zeoapp external adviser note r14: the authoring mock, why it looks like the 1990s, and how to get to a design worth an award

## 0. What this rests on

**The operator's words, verbatim:**

> Looking at those screenshots attached, i find them very ugly and loaded with buttons and things, it looks like software from the 90s. I am sure we can do much better, prettier, modern, more contextual, more apple native. This will never win an apple design awards

**Inspected by me, for the first time in this chain:**
- five images: the mock's three frames, light only (HTML rendered by Quick Look, not the app), and two Show Markdown Source sheets (the app itself, light only);
- SOW-22 and the mock-v2 README, as pasted;
- the other adviser's assessment, and the council discussion, as pasted.

**Not inspected:** the dark frames, PR #22's code, the gate log, and every other screen in SOW-22's evidence.

## 1. My view in one paragraph

**I agree with the operator and with the other adviser: mock v2 should not be built.** The requirements behind it are right, and the engineering under it (byte-exact capture, project from the list, stages read from `intake.status`, one Show Markdown Source) should be kept. The problem isn't polish. **The screens show the machinery instead of the work,** and they do that because of how they were specified, including by me. Fixing that means changing the process and the medium, not just asking for a prettier mock (§4).

## 2. What I see in the frames

**Frame 1, the meeting:**
- The notes sit in a boxed field with a thick blue focus ring. That reads as a web form, not a document.
- Labels describe the interface to its only user: "markdown as you type · ⌥⌘U shows the source", "content · selectable".
- Three bordered buttons wrap onto two rows, with shortcut glyphs inside their labels. On the Mac, shortcuts belong in menus, not on buttons.
- The transcript takes half the page permanently.
- A paragraph under everything explains how the page works.
- The sidebar doesn't match the app's own sidebar (no icons, different size), so the mock isn't judging the real design either.

**Frame 2, sending:**
- A sheet is drawn as a card inside a page, under a page title.
- The passage appears twice: quoted in a label, then again in a box.
- The project picker has a wrapped explanation beside it. The seat picker is disabled and explains itself.
- A footer paragraph talks about sha256.

**Frame 3, the to-do:**
- The notes box is about 430 points tall for one line of text.
- "What became of it" is a five-stage pipeline with coloured dots, then two buttons, then a footnote citing "SOW-14 §5.5" and "r10 §1.4".
- **Our own record references are printed in the product.** That one detail explains the whole problem: these screens were written for reviewers, not for the person using them.

**The two Markdown Source sheets (the app itself):** acceptable for a specialist utility. They also show the app behind them, and that app (sidebar icons, Today, headings, "Due Sep 28" with its flag) is much closer to the operator's bar than the mock. **The problem is concentrated in the new authoring surfaces, not the whole app.** It still costs something, though: wherever the app explains itself in prose (Intake's footer, "Seats come from the runtime"), the same rule in §3.1 applies.

## 3. Why it happened, including my part

1. **Honesty requirements turned into on-screen prose.** My r10 §1.4 ("unavailable, with the reason"), r11 §3.3 ("Seats come from the runtime") and the "Not delivered… never looks sent" line all set a real rule: *never claim what isn't true.* The stream met each one the only visible way, by printing a sentence. **Those are must-NOT rules, and they belong in tests, not in the text.** "It never looks sent" is an assertion in the test suite, and the screen just shows a waiting state with a quiet glyph. Asking for the sentence was my mistake.
2. **Every ruling added a visible thing, and nothing ever took one away.** Twelve rounds of "show X" produce a screen covered in Xs. A design process needs someone whose job is subtraction.
3. **The mock medium was wrong.** r6 and r8 said "no SwiftUI for a new screen before the operator approves its mock". That pushed mocks into HTML, and HTML renders web controls: bordered boxes, web buttons, web focus rings. **A mock that can't look native can't be judged for nativeness.** That rule was mine too, and I'd now reverse it (§4.2).
4. **The stream's self-review checks compliance, not taste.** It asks "is every requirement visible?", which is exactly the wrong question for this.

## 4. What I'd advise instead

### 4.1 Three rules for every screen, starting with the authoring loop

1. **No prose that explains the interface.** No instructions, no statements about storage or bytes, and never a record or ruling reference. If a state needs explaining, one glyph, and the explanation on hover or in Info.
2. **At most one prominent control per view.** Anything else lives in the menu bar, the context menu, the toolbar, or appears on selection or hover. Shortcuts live in menus.
3. **A document is not a field.** Notes, meeting notes and to-do notes are borderless text in a reading column, and they grow with their content. Show Markdown Source is the only place a bordered text box belongs.

### 4.2 Prototype in the app's own frameworks, not in HTML

- A throwaway SwiftUI/AppKit prototype target on fixtures, captured with `make screens`, replaces HTML mocks. It uses real system controls, so what the operator judges is what he would get.
- The operator's approval still comes before anything merges into the product. Only the medium changes.
- **The operator should adopt this explicitly, since it reverses r6/r8's rule.**

### 4.3 A taste check beside Apple's own apps

For each moment, the capture sits beside the closest Apple (or Things) screen doing the same job: Notes for the meeting page, Mail's compose or Writing Tools for asking, Things for the opened to-do. **Any control or line of text that ours has and theirs doesn't must earn its place in writing.** This is the subtraction step that §3.2 says is missing.

### 4.4 The three moments, redesigned in words

These are directions for ZEOAPP to prototype, not specs to copy.

**1. The meeting page.**
- A large title, then one quiet line: "Sep 26 · 32 min · zeoapp".
- The notes are the page: borderless, in a reading column, like Notes.
- The transcript isn't a permanent half. A toolbar button opens it in a trailing pane when he wants to compare, and playback is a compact control in the toolbar.
- No button bank. Selecting lines offers actions next to the selection (the pattern Writing Tools uses on macOS) and in the context menu and the menu bar.
- "Make To-Dos" turns the selected lines into checklist items in place, in the note, and they also appear in the linked list. He sees the result where he was writing.

**2. Asking Zeo to act.**
- A compact popover anchored to the selection, not a page.
- The passage shows once, quietly. One field: "What should zeoapp do?"
- The destination is a small token, "zeoapp", which he can click to change. **No seat.** The project decides who picks it up (§5).
- ⌘↩ sends and closes it. The passage gets a small margin mark, like a comment, showing it was asked.
- When the runtime isn't serving, the mark shows as waiting (a clock glyph), and hover says why. Nothing else changes, and no paragraph appears.

**3. Coming back to it.**
- The to-do shows one status line and one action: "Ready for review · PR #219" with a **Review** button, or "Working on it", or "Waiting to send".
- Sent, delivered and seen go under a collapsed "Activity" disclosure.
- "Send Again" only appears when a retry makes sense.
- An empty notes field is one line with a "Notes" placeholder, not a box.

Each moment is shown at rest, editing, submitting, and ready for review, plus the unavailable case, in both themes.

## 5. The council model, and what it means for the app

The operator's model from his discussion: **the architect relays; the council advises; seats act within their delegated authority; he decides reserved matters.** I agree, and I agree with the other adviser that the project timeline, not a council pane, is where he meets it.

What that means for the app:
- **The app addresses projects, never seats.** A request goes to a project, and the project's own organisation routes it. Seats appear as the authors of what comes back. This removes the seat picker from ordinary use for good, which is a stronger form of the other adviser's point.
- **Advice looks like advice.** An elder's observation shows its author, marked as advisory, with the responsible seat's answer beside it: adopted, declined, deferred or escalated, with its reason. A relayed recommendation must never look like an operator ruling.
- **The timeline is curated, not a log:** things ready for his decision, results ready to inspect, and decisions with their consequences. The rest is under Activity.

**Two dependencies the app can't settle alone:**
- how a request to a project is routed inside it, which belongs to ZEO-RT and the architect under R-42;
- the kinds of messages the timeline shows, which must match R-42's messaging contract. The app can design against fixtures now, but the entry kinds come from that contract, not from the app.

## 6. On SOW-22's other points

1. **r12 reached ZEOAPP, and was carried out** (#22, green at `0697cb94`). My r13 §1 guess was half right: it arrived after SOW-21 was made. #22 doesn't depend on the redesign, so I'd merge it.
2. **Hover.** SOW-22 confirms the cause r13 §3 suggested, more precisely: synthetic pointer moves reach SwiftUI's hover (the Cockpit row now shows it) but not AppKit's tracking areas (0 events on the to-do row). **Its honesty is right: it doesn't claim what it can't show.** I wouldn't give a powerful Accessibility grant to `zeobuild` only for this. The operator sees it with his own pointer in the review build.
3. **The review build's missing receipt (o4) is the elders'.** My view, for them to weigh: for a pre-release that holds nothing, a native `make verify` on the exact head, with its log sha256 in the manifest, is proportionate, **provided the manifest and the release notes say plainly "qualified by the stream's native gate, not by CI"**, so no later reader mistakes it for the admission boundary's receipt. Waiting for Pomar's CI is also defensible. It is a question of how much a pre-release is trusted, which is not mine to decide.
4. **The review build still matters.** The authoring loop isn't built yet, so the redesign doesn't touch what the build contains. His daily use of to-dos, notes and meetings is the best evidence the redesign can have.

## 7. Where I differ from the other adviser, and what would settle it

- **The other adviser asks ZEOAPP for one convincing interaction prototype.** I agree with the target. I doubt the same process will produce a different result: the same stream, the same medium and the same self-review made mock v2. So I'd change the medium (§4.2) and add the subtraction check (§4.3) before asking for the prototype.
- *What would settle it:* if ZEOAPP's next prototype passes §4.3 against Notes and Things without these changes, the other adviser was right that asking was enough.

## 8. Next steps, and who owns them

**The operator:**
1. Give the mock v2 verdict on #740, with your own words from §0.
2. Decide whether to adopt §4.1's three rules, §4.2's change of medium (reversing r6/r8), and §4.3's check.
3. Decide whether the app addresses projects, never seats (§5), and take the routing question to the elders with R-42.
4. Merge #22, and unlock eng-uk-0006's console for its contact sheet.

**ZEOAPP**, once the operator passes on what he adopts:
1. A reference sheet: the Apple and Things screens for the three moments, before building anything.
2. The prototype of §4.4 in SwiftUI/AppKit on fixtures, in every state and both themes, with the side-by-side check.
3. A list of every line of explanatory prose in the shipped app, with a proposed glyph, hover or removal for each.

**The elders:** o4's receipt, and how a request to a project is routed and what the timeline's entry kinds are, under R-42.
