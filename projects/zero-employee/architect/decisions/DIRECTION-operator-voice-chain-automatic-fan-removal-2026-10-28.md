**Created:** 2026-10-28 · **Last-updated:** 2026-10-28 · **Status:** `ACTIVE` · For zbs's voice chain (scripts/post voice stages), every recording from now on.

# Operator direction: detect and remove the light's fan noise automatically

On 28 Oct, after listening to the voice pass of the Rasa agency take (rasa-agency_agent-frameworks-compared-mantle_take-2026-10-27T23-03-49_voice-pass.mov, 81bb4380), the operator wrote:

> "listening to the soundtrack of the video, there is in the background what is the sound of a fan and is quite annoying, i wonder how we can have it removed programmatically"

> "that fan noise comes from our main light, and it will always be there, thus, we need to have this as part of our audio processing programmatically to always check if there is a background fan noise to be removed"

> "and no, i don't want to be picking samples manually by ear, this must be detected programmatically"

## What went wrong

The chain applies noise reduction only when the noise floor is above -60 dBFS. The take measured -81.9 dBFS, so it was skipped, and the +8.8 dB loudness gain then made the steady fan audible.

## Binding points

1. **Always check** every recording for steady background noise (fan, hum), from the non-speech segments (pauses), not from a fixed loudness threshold alone.
2. **Remove it automatically** when found: build the noise profile from those segments and subtract it with a filter already available in our tools (no new download without the Architect's word). No manual sample choice by the operator.
3. **Self-verify:** measure the noise in the pauses before and after, and a voice-quality check on speech segments; if the reduction would harm the voice, step down the strength automatically and record it. The result must show the fan clearly reduced.
4. **Order:** noise removal runs before the loudness gain, so the gain no longer lifts the fan.
5. **Report** in the note beside each output: detected yes or no, the measured noise before and after, the strength used, and why.
6. **Tonight's take is the first case:** re-run on a copy of the original (a2dcd0a7), output beside the first pass with a new name; the first pass stays.
7. Ships as a normal PR with tests and its gate; the re-run of tonight's take may run from the branch before merge, on a copy only.

## Owner and time

- **zbs:** the re-run of tonight's take, with its note, as soon as possible after mail returns; the PR ready for review by Wed 28 Oct 12:00 UTC.
