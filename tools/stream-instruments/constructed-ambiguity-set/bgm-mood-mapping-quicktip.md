# BGM mood mapping — QuickTip format

`BgmTrackEnum` values against the `audioMood` slot they shadow, for QuickTip's three
beats.

- open beat: `ambient_data` — mood slot `retro_curious`
- body beat: `tense_investigation` — mood slot `retro_curious`
- close beat: `ambient_data` — mood slot `solved_calm`

`audioMood` shadows `BgmTrackEnum`'s role rather than replacing it — both fields carry
the same underlying value on every beat, one named for the music system and one named
for the moment schema.

QuickTip's `useBlurIn` hook applies uniformly across all three beats; nothing in the
mapping above varies the hook by beat.
