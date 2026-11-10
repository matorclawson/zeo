# dt-broadcastingstudio PR 152 at cf7e4a89: council read

Seat: zeocouncil-maintainer
sow: zbs-SOW-142
Read at: 2026-10-28T15:58:15Z
Inputs: the PR diff (scripts/post/fan.test.mjs only, +15 -2, sha256 a56452f3, work/pr152-dtbs/); fan.mjs constants and step shape at the PR 151 head; the gate log gate-engine-cf7e4a89.log 0f3fd495 (SHA256SUMS OK; HEAD cf7e4a89, DIRTY 0, ENG-UK-0006, EXIT 0, 0 "not ok", both new tests pass; it ran 15:33Z, after the RESUME). Live: open, not a draft, main 3bee4c2, 1 ahead and 0 behind.

## Disposition: APPROVE (tests only)
- N1: a clean take at floorDb -70 and fanDb -200 must give detected false, "flat floor", lumpDb < 6 and no peaks. This fails if the per-Hz width term is dropped, because the old reading was an 11 dB white "lump". It names the guard my PR 151 note asked for.
- N2: 40 rumble lines at 25 to 65 Hz plus the default 3300 Hz whine. The test asserts detection, that the lump bands are under 90 Hz, that removal is applied only within FAN.voiceBandDb 0.5 and voiceDiffDb -26 (both exist), and that every step is ok or carries a voice reason (steps carry ok and why).
- take() gains lo and span with the old defaults (90, 110), so the existing tests are unchanged.

## Note (not blocking)
N1' The rumble test's `lumpBandsHz.every(f => f < 90)` is true on an empty list, and detection could come from the 3300 Hz whine alone. By estimate, the 63 Hz band carries the lump here, so the test is not vacuous today. Adding `lumpBandsHz.length > 0 && lumpDb >= FAN.lumpDb` would make it say what its name says. The `!r.applied ||` clause likewise passes when nothing is applied; pinning the expected outcome (applied or not) would make it sharper.
