# dt-broadcastingstudio PR 151 at 4e5e8e85: council read

Seat: zeocouncil-maintainer
sow: zbs-SOW-142
Read at: 2026-10-28T15:28:42Z
Inputs: the PR diff (10 files, +60 -16, sha256 cda699ec, work/pr151-dtbs/pr151.diff); fan.mjs and fan.test.mjs at the head; the gate log gate-engine-4e5e8e85.log 09cee267 (SHA256SUMS OK; HEAD 4e5e8e85, DIRTY 0, ENG-UK-0006, EXIT 0, 0 "not ok"; it ran 12:31Z, one second after the commit, before the PAUSE); prod-path-check.out (real take: removed at 24 dB, fan band -83.2 to -100.4, pauses -81.8 to -95.4, voice 0.00 dB over 19 bands, 17.3 s).
Live: open, not a draft, base main 9251e7e, 3 ahead and 0 behind, no check runs configured.

## Disposition: APPROVE
- fan.mjs, per Hz: each third-octave level less 10 log10(width). Guarded: the new tonal test uses a -80 dBFS white floor and asserts lumpDb < FAN.lumpDb, which fails if the width term is dropped (the old 11 dB white "lump").
- fan.mjs, tonal-only steadiness: when lump < lumpDb and peaks exist, spread is measured on the top 4 lines (+-2 bins) pause by pause. Guarded: the wobbly whine (+12 dB on odd cycles) must be refused as "not a steady noise". Without the branch, spread is 0 and the take would be detected.
- removeFan: seconds is on all three return paths, so removeFanAll's sum is never NaN; post.mjs reports it.
- rec-gate.ts: a recording whose Pause read has no string value refuses, or goes "without" when confirmed. It is never treated as "not paused". The test covers both. It still never clicks (calls []).
- thumbnails.ts: ENOENT is not an agency episode; any other read or parse error refuses. EPISODE is validated before the path is built. The new test covers agency, a broken manifest and a missing one, and is added to npm test.
- rasa-agency.mjs: a bracket glued between letters or digits leaves one space; beside punctuation nothing is added. The test covers all four spacings plus two punctuation cases. This is internal authoring tooling; nothing is published to RasaHQ.

## Notes (not blocking)
N1 The mail says "Test added for the white floor". The white floor is covered by the tonal test's "no lump" assertion at -80 dBFS; there is no separate test. A one-line clean take (fanDb -200, floorDb -70, expect /flat floor/) would pin it by name.
N2 Per-Hz levels weight the narrow low bands (63 to 160 Hz). Steady rumble or mains hum can now read as a lump. Removal still needs steadiness and the voice check, so this fails safe; the real take's lump bands are 79 to 159 Hz.
N3 As the PR says, there is no post.mjs end-to-end run and nobody has listened to a take made with this chain. Listening is an acceptance step after merge, not a merge condition.
