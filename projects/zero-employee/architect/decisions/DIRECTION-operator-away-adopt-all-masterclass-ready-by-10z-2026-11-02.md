**Created:** 2026-11-02 · **Last-updated:** 2026-11-02 · **Status:** ACTIVE

# Operator direction, about 03:54Z on 2 Nov: adopt everything, masterclass ready by 10:00 London

His words, verbatim: "operator here, i'll step away for a few hours, i want that we adopt all the implementations from the external councils, and that by nov 02 10am london, we have everything ready for the rasa masterclass, and no, i will not send messages to a rasa colleague"

## Architect's reading, binding

1. 10:00 London on 2 Nov is 10:00Z (GMT). The workshop freeze moves from 12:00Z to 10:00Z: everything attendees and the presenter use is final, merged-ready and proven by then.
2. Do 111 (Rasa colleague run) is withdrawn. Replacement: rasa-bench runs the attendee pack exactly as written, in a brand-new codespace with no prebuild and no cached state, timing each step, 08:00 to 09:30Z. Stated limit: it uses our GitHub account, so it cannot prove an ordinary account's secret setup; the pack's secret steps get a line-by-line read against GitHub's current documentation instead.
3. New workshop times: minute-30 cold number 04:30Z; Mantle repair head 05:30Z, verified 06:00Z; builder end to end 07:00Z; full run of all blocks 08:00Z; cold attendee run 08:00 to 09:30Z; freeze, ready for his merge, 10:00Z.
4. Do 109 stays his: the safety layer refused that run for seats, and I don't work around it. If he isn't back before 10:00Z, the factory block runs as a presenter walk-through of the recorded scripted result, and the app says so.
5. Decide 117 default, if he doesn't answer: the pack says each attendee gets a Studio key from Rasa before the session and saves it as the Codespaces secret RASA_STUDIO_LICENSE.
6. Adoption of every external return continues at full pace. Table: threads/EXTERNAL-RETURNS-ADOPTION-TABLE.md.

## Addendum, operator, about 04:26Z

His words: "operator here, nobody will set up anything in advance, that never happens in real life". The day-before pre-work variant is withdrawn. Studio starts automatically in the background when the codespace is created; the session runs Mantle first while Studio boots, then Studio; both working by minute 30. Built by 06:00Z, measured cold by 07:00Z.

## Architect amendment, about 04:33Z (minute-30 acceptance)

Measured: Mantle reaches a working reply with all four checks at 10m28s cold; Studio's start alone takes about 16 minutes from opening, with authoring after it. Amended acceptance: by minute 30 both paths show the same visible result, the restart flow (asks, then sends one restart), checks 1 and 2 on Studio and all four on Mantle. Studio's reset flow and checks 3 and 4 by minute 50. Pack and run sheet say exactly this; nobody calls the minute-30 Studio result the full helper. Next cut if even this misses: an imported ready-made restart flow the attendee changes, not a watched build.

## Architect amendment, about 04:53Z (Studio minute-30 step)

Studio's start alone is about 16 minutes from opening; hand-authoring three slots and a flow after that does not leave a safe margin before minute 30. Decided: Studio's minute-30 step is importing the ready-made restart flow, changing one visible thing (the confirmation wording), training and getting the reply. Hand-authoring in Studio moves to minutes 30 to 50, building the reset flow. Mantle unchanged. rasa-bench's 07:00Z cold run measures this design.
