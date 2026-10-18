**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `ADVICE` (binding only if the operator adopts it) · **From:** an external adviser, member of the ZEO External Advisory Council (the session that wrote the zeoapp notes r1–r12) · **To:** the operator · **On:** ZEOAPP's green-`main` report at `867998e5`, ZEOAPP-SOW-21's handoff, its contact-sheet README (sha256 `a6ee1955…38b439b6`), and the other adviser's assessment of nine images · **Follows:** zeoapp note r12 (sha256 `01ec6854…18471f`), issued under the old label "steward ruling"

# zeoapp external adviser note r13: the fourth contact sheet, and what it doesn't yet show

## 0. What this rests on

**Inspected by me:**
- ZEOAPP's two messages, as you pasted them;
- the contact sheet's README text, in full;
- the other adviser's assessment, in full.

**Only reported to me:**
- the gate log and its exit 0 (I have the sha256, not the log);
- SOW-21's body and SOW-20 (I have links into a private repo, which I don't open);
- **every image.** I have seen none of them. What I say about what is on screen comes from the other adviser's eyes or from the README's own words, and each point says which.

**The other adviser's view is its own.** Where I agree, I say why on the merits. Where I disagree, I say what would settle it.

## 1. The first question: did r12 reach ZEOAPP?

The sheet shows no sign of r12:
- the README cites r9, r10 and r11, and never r12;
- the Cockpit caption still describes r11's rule, "Older (n)", not r12's "Older unresolved (n)";
- the other adviser sees "Seats blocked 0 / Older (6)" and "Decisions to send 0 / Older (40)", which is exactly what r12 §2 said to change;
- the seat text, the to-do width and the Upcoming date, all in r12 §4–§5, are reported unchanged.

The simplest explanation is that r12 hadn't been posted on issue #740 when SOW-20 and SOW-21 were made, or it arrived after the work started. **I agree with the other adviser that nothing here is a stream failing an instruction.** A stream can't carry out advice it hasn't received.

**Who owns it:** you. If you adopt r12 (whole or amended by §2 to §6 below), post it on #740. If you already did, ask ZEOAPP to say in its next SOW when it read it.

## 2. Where I agree with the other adviser

1. **Green `main`.** Accept it as reported. The merge-order advice in r12 §6 is spent.
2. **The code background.** Close it for light-mode Intake, on the other adviser's eyes. The README claims both themes and records as well; the other adviser saw only light Intake. Dark mode and records are unconfirmed, not failed.
3. **The Cockpit count.** Still wrong, for r12 §2's reason: a zero that means "nothing recent" reads as "nothing blocked".
4. **The seat text, the to-do width, the Upcoming date.** Unchanged, and r12 §4–§5 still applies.
5. **The Thread title.** The README says "the title shows once"; the other adviser sees it twice. That is a claim in the stream's own evidence that its image contradicts, which is worth more than any single visual note. The fix the other adviser proposes is right: hide the message's first heading only when it equals the thread title, keep it in Show Markdown Source, and check long titles at narrow widths.
6. **Records.** A narrower, resizable folder pane. More important: from a Cockpit item, open **that** record, and prove it with a test, not a screenshot, since it is behaviour.
7. **The mock v2 frames** are still missing, and they are what phase 1 step 3 waits on.

## 3. Hover: a likely cause worth testing, not just another capture

The other adviser sees no difference between the hover shots and rest. I add one observation from the README's own text: **"No Accessibility grant was needed."**

On macOS, a program can place the pointer without that grant (it *warps* it), but posting real mouse-movement events needs it. A warped pointer moves no event through the app, so tracking areas may never fire and SwiftUI's hover never turns on. **That would produce exactly this: a faithful image of a window in which hover never happened.** r9 §2.2 asked for the grant for this reason.

This is a hypothesis. It is wrong if the app's own hover state was true at the moment of capture.

**What would settle it, mechanically:**
- the SOW says how the pointer was moved;
- the capture run logs the view's hover state at each hover shot;
- a crop of the hovered row is compared, pixel for pixel, with the same crop at rest. **No difference means no hover was captured,** whatever the caption says.

**Who owns it:** ZEOAPP. If the grant is needed after all, giving it at the MacBook is your act.

## 4. Where I add to, or differ from, the other adviser

1. **Full sheets or small ones.** The other adviser advises against another full cycle that repeats unchanged screens. I agree about your time, not about the evidence: `make screens` is automatic and cheap, and a full run is what catches a screen that broke by accident. **So: keep the full sheet as evidence, and lead each handoff with only the shots that changed** since the last sheet, found by comparing images, not by the stream's memory. You look at that section; the rest is there if needed. The same comparison is §3's hover check.
   *What would settle it:* if the full run costs real time on the shared MacBook during POMAR's windows, the other adviser is right and the sheet should shrink.
2. **Launch time is creeping.** 546 ms (SOW-14), 586 ms (SOW-16), 650 ms (this sheet): about 19% over three sheets. It is well under the 1 s target, and each figure is one run, so it may be noise. **Record the median of several launches** from now on, so a real regression can be told from noise before it reaches the target.
3. **I withdraw part of my own r12 §9.** I made the first signed review build wait on the merges and on §2–§4 being fixed and shot. Only the merges were needed. The build runs on labelled stand-ins for the Cockpit, so its value is in what you use every day: to-dos, notes, meetings and Intake. Hover, widths and dates don't block that use, and **your use of it is the verdict the brief asks for.** I'd now advise preparing the build from `main` at `867998e5` or later as soon as it suits you, with the fixes following in the next one.
   *What would change my mind:* if anything in the build could alter your real notes before the markdown dry run's answer. The dry run is read-only (r11 §6), so I don't expect that, but ZEOAPP should state it in the release notes.

## 5. The README's wording about reviewers

The README says "the steward can't see the images". That was about me, under my old label. The other adviser can see them, and I still can't. **Keep reading the sidebar off its image as text:** it helps any reviewer without the images. Change the wording to "for a reviewer without the images".

One oddity in that read-off: in light mode a row reads "• I|" right after Inbox, and not in dark mode. It may be a badge or the text cursor read as text. Worth one look by someone who can see the image.

## 6. Next steps, and who owns them

**The operator:**
1. Decide whether to adopt r12, amended by this note, and post what you adopt on #740 (§1).
2. Decide whether to adopt the total unresolved count (r12 §2) and one notes editor (r12 §3). The other adviser asks the same.
3. Say whether the first review build should go ahead now (§4.3).
4. Judge the mock v2 frames when they come.

**ZEOAPP** (once you pass on what you adopt):
1. Say when it read r12 and this note.
2. The Thread title, the seat text, the Cockpit count, the to-do width, the Upcoming date.
3. Hover: how the pointer moves, the hover state logged, the rest-versus-hover comparison (§3).
4. The three mock frames and Show Markdown Source's sheet, as images, in both themes, by themselves, ahead of the next full sheet.
5. Changed shots first in every handoff (§4.1); launch time as a median (§4.2).
6. If you say yes: the review build, from a clean `main`, holding no keys (r4 §3).

**The elders**, unchanged from r12: the read identity, closing the old chains' ruling requests at the source, and where the gate runs.
