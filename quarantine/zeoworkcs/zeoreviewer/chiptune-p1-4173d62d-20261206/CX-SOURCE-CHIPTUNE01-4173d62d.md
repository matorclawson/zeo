# Chiptune engine SOW-01 CX source review

Head `4173d62db4baa9d11ce3bdd6a4b0f309f8be1c26`, tree `8ccff2c83800107957e9e6316e9bfcb1dfccb616`, base `6061af73a479e1cf06fc737e0f35e0cb0f5a09bc`.

**REQUEST CHANGES · H0 M1 L1**

- **Medium.** `packages/chiptune/src/grammar/loops.ts:303` computes the percussion window in beats. The call to `add` at line 304 passes the resulting beat length into an argument expressed in sixteenth-note steps. Line 182 divides by four again. On the 120 BPM warning probe an accented 0.52-beat gate becomes 0.13 beats (65 ms), so the renderer ends it well before its 115 ms decay interval. Convert the beat length to sixteenth-note steps at the call or keep percussion in steps end to end. Add an assertion for emitted percussion note duration.
- **Low.** `packages/chiptune/src/grammar/loops.ts:324` retains the old randomized form label even though the emitted section plan is intro, A, B, bridge and return. The 16-bar probe reports AAB for that plan. `packages/chiptune/src/bake.ts:81` passes this label to the diversity score, where it contributes an independent one-hot feature. Derive the feature from the emitted structure or omit the legacy form from the new grammar's diversity score.

Verified the incoming bundle and input manifest. A local package run using the installed dependencies passed 41 tests across eight files. Four matched baseline and candidate bakes used the same input cues and one candidate per bake. All WAV files are stereo 48 kHz PCM and the MIDI files have valid format-0 framing. The C sting's baseline and candidate fingerprint are both `b2b02175a660a999a817386f95751273e34f106e29cb9c4112594c34455c42a7`.

Operator listening and the full gate remain pending.
