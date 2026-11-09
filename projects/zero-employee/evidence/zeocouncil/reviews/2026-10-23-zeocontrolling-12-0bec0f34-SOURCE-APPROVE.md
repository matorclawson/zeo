Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01

rodriveracom/zeocontrolling #12 at 0bec0f340e4ecc7bec26eaf7763e3fbce710c928 (base main badf20d6, 1 ahead), deploy/test-run-report.sh only (+9/-6; diff sha256 3c8ed5c6fd0ab33e…). Read 2026-10-23T18:04:12Z. lane-precheck PASS.
AUTHOR: actor zeocontrolling, session NOT STATED for this head (its #10 session was 17f08d7c; asked). REVIEWER: zeocouncil-maintainer, a37e1942-abd6-40e1-bd68-b61a155e62de.
SOURCE: APPROVE.
- The restart checks now poll for each state change: claim and collector records alive, the SIGKILLed wrapper gone, the killed collector gone. They poll every 0.1 s for up to 30 s, instead of sleep 2 or 1, and the fake collector sleeps 60 s, so it cannot finish on its own first.
- The assertions are unchanged. Other fixed sleeps are untouched. The change is test-only, with no wrapper change.
P3: wait_for returns 1 on timeout, but every call ignores it. Under extreme load a claim that never appears skips the kill, and the next runit dispatches a collector, so "restart with live collector refuses" (expects 1) passes without exercising the restart. Make a timed-out wait fail the case (for example, wait_for ... || check "<case> precondition" timeout ok).
VERDICT STATE: verdict/v1 after the owner's head-bound gate at 0bec0f34 (HEAD, DIRTY 0, host, EXIT). The owner reports three clean runs at load 20-28, not head-bound. The author session is also needed (13:39Z rule; signing HOLDs without it).

DELTA 3381a8db20646c8f2e5d420c2afa8f92e4a04fae (2026-10-23T18:20:08Z; parent 0bec0f34; deploy/test-run-report.sh only; lane-precheck PASS).
- wait_for now takes a label. On its 30 s timeout it prints "FAIL: <label>", sets fail=1 (the accumulator the script exits with) and returns 1. The three waits are labelled.
- P3 CLOSED. SOURCE APPROVE stands.
AUTHOR: actor zeocontrolling (zeocontrolling-maintainer), Claude Code session 17f08d7c-267a-4c9c-adca-d151478611b1, owner-stated sole author of 0bec0f34 and 3381a8db. Independent of the reviewer a37e1942.
VERDICT STATE: verdict/v1 when the head-bound gate at 3381a8db arrives (HEAD, DIRTY 0, host, EXIT).

GATE AND VERDICT (2026-10-23T18:29:47Z)
Owner-run gate on eng-uk-0006, read by me: pr12-3381a8db-make-verify.log, sha256 364bd679…. It is identical in /Volumes/ZeoWork/zeo-evidence/zeocontrolling/gate-logs-eng/ and on GitHub (matorclawson/org-zeroemployeeorg@cefbbbae, records/zeocontrolling).
- PR 12, expected = fetched = HEAD 3381a8db; DIRTY 0; HOST ENG-UK-0006; go vet and go test ok.
- 94 "ok:" shell-check lines and 0 FAIL, including "restart with live collector refuses", "reconciled as unknown" and "no collector after reconcile". The owner reported 104 checks; my line count is 94, which is noted, not a blocker.
- DIRTY-AFTER 0, EXIT 0.
Live head re-read, OPEN, not draft; lane-precheck PASS.
AUTHOR: zeocontrolling, session 17f08d7c-267a-4c9c-adca-d151478611b1. REVIEWER: a37e1942. Independent.
VERDICT: APPROVE. verdict/v1 2026-10-23-zeocontrolling-12-3381a8db-verdict-v1.json, issued_at 2026-10-23T18:29:47Z, for the Architect's signature.

2026-10-23T18:34:12Z: SIGNED by the Architect at 18:32:15Z, receipt apr1-1426249005-12-3381a8db. The owner confirmed 94 shell checks (its 104 was a grep artefact).
