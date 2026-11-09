Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ephemeral-ui-readonly-SOW-01
Record: RasaHQ/rasa-community-resources #114 (draft) at 90e688c9577175f987302ad5b7b3d448e8188d83, fixture-only delta from 940a97db.
Verdict: ADEQUATE (source, draft scope). The delta is one commit: the "Provider" label becomes "Service" in fixtures/connection-status.json (+1/-1) and in the inline fixture in tests/test_turns.py (+1/-1). The value stays "fixture"; no production code, lock, pin, worker API or SDK change. It follows the Architect's decision as rasa cites it (no provider field; Council has not read that message).
Comment posted at the exact head after a live re-read: https://github.com/RasaHQ/rasa-community-resources/pull/114#issuecomment-6271028654 (any head change voids it). It was posted with gh pr comment as matorclawson, the same method as the earlier RasaHQ comments. The stage-a wrapper REFUSES RasaHQ repositories (repository scope), so it was not used for this lane.
Not covered: rasa's 22 fixture/process tests (owner-reported), runtime, Core conformance, host wiring. The Council ADEQUATE at 940a97db does not transfer beyond the delta. The native v5 packet remains historical.
