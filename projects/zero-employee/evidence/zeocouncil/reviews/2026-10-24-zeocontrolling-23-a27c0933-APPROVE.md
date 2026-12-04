Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01

rodriveracom/zeocontrolling #23 at a27c09331be0de032d9b9ee3eb36f79debf2c52d, base main 7f9aa770, +50/-5 over 3 files. I read the full diff myself, 2026-10-24T19:55:03Z. Gate log zeocontrolling-wip-register-label-a27c0933-make-verify.log, sha256 2c613e49, re-hashed: HEAD a27c0933, DIRTY 0/0, EXIT 0, 109 ok.
WHAT: on operator steering (19:09Z item 3), a "LIMITATION, read first" banner appears before At a glance whenever any source is not OK, any check is not evaluable, or any outcome has no current forecast; it counts each. With 0 findings and limited coverage, the exceptions bullet now says "This is NOT 'no problems'". Every register Freshness note carries NOT AUTHORITATIVE (the Architect's 19:34Z ruling). One test asserts the banner, its position, the wording and the forecast count.
FINDINGS: P3 only. The no-forecast count compares the display string forecastCell(o) == "Current delivery forecast unknown", so a future wording change silently drops the count. Count from the underlying state, not the rendered text.
Lane precheck: RESULT PASS. DISPOSITION: APPROVE (2026-10-24-zeocontrolling-23-a27c0933-verdict-v1.json).
