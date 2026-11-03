**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE` · For dt-broadcastingstudio (zbs), after tonight's Rasa agency recording.

# Operator direction: start and stop the recording from the prompter with a hotkey

At about 22:50Z on 27 Oct, during the Rasa agency recording, the operator wrote:

> "ecamm is stopped, and in our dt-broadcastingstudio, we need for the future a hot key to start and stop the recording, it is not a good idea that it stars recording immediately after opening the window, and also, we should not need to switch between ecamm and the prompter or the director for this, we should be able to from the prompter browser window use a hot key and get started with recording or stopping"

## Binding points

1. **No automatic recording.** Opening the prompter or the director, or advancing to the first card, never starts Ecamm's recording by itself.
2. **One hotkey in the prompter window** starts the recording (with the existing 3-2-1-GO countdown) and the same or a second hotkey stops it. It works without switching to Ecamm or the director. The prompter shows the real recording state from Ecamm (recording, paused, stopped), not a guess from the button wording; the misread of "End Recording" as streaming is fixed in the same change, with a test.
3. **Advancing cards stays separate** from recording: arrows move the text only.
4. The key choice is zbs's proposal, shown on screen next to the Freeze (Z) button, and must not clash with existing keys.
5. **Not on tonight's live studio.** It ships as a normal PR with its gate and council read, then the next studio restart.

## Owner and time

- **zbs:** the PR ready for review by Wed 28 Oct 16:00 UTC, so it is on the studio for the next recording; the time is zbs's to confirm or correct with a reason.
