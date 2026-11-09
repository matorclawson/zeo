Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01

rodriveracom/zeocontrolling #29 DELTA 53547dde -> 9e953e8e0949e34d52628aa6cfd7f2342023c12e (base fbbbee2). 2026-10-25T04:47:26Z. Council-delegated. Gate zeocontrolling-wip-council-v3c-9e953e8e-make-verify.log sha256 ce847ec0 (matched): DIRTY 0/0, EXIT 0. Precheck PASS.
CLOSED: P1-1 (missing or unreadable requests and answers, and malformed, wrong-project or wrong-slot answers are named unknowns; no escalation from them; tested); P1-2 (a failed read bars ON TRACK and ACTIVE, naming the first failure; tested at Verdict only); last merge by mergedAt (newest of the 30 most recently created); receipts (40-hex, 64-hex, full-head, escaped); escalation id per hour; evidence walk named with base names only.
DISPOSITION: CHANGES (narrow, two items):
- P2-A injection, new sinks: the publication blocker goes raw into VerdictReason (v3.go:671), rendered inside the "**Verdict:**" line (render3.go:97), so a seat can forge a verdict; LargestObstacle, BlockerOwner, NextCheckpoint (render3.go:236), CanDoToday (:180) and LocalWorkAlarm are raw; cell() strips | and \n but not \r; SOW.Updated skips oneLine. Route EVERY seat-supplied string through oneLine plus cell, with one test per sink.
- P2-B escalate.go:30 skips a project on ANY "slot history" failed read, so one malformed or wrong-slot answer file suppresses every escalation for that project, SILENT included. Escalate SILENT or OFF TRACK from the trusted signals (no answer, no activity) and label the history unknown.
CONDITIONS (may follow in the stacked PR):
- statedDate takes the first ISO date anywhere, infers 23:59 and the year (K4): accept only an explicit labelled "due:" form;
- SOW unparseable listing, sub-directory errors and caps are still silent;
- the 48h/7d literals (4 places);
- Coverage claims reviews and requests read unchecked;
- ApplyVerdicts shows unsigned drafts as "approve";
- seathealth undercounts;
- the page should state the 30-PR window for last merge.

2026-10-25T06:35:18Z DELTA 9e953e8e -> 1f4ebd5ccb629c4e75e4d7972a31f9bc8ccab1ca (via 6122d3f9). Council-delegated. Gate zeocontrolling-wip-council-v3d-1f4ebd5c-make-verify.log sha256 7dfd3707 (matched): DIRTY 0/0, EXIT 0. Precheck PASS.
- P2-A CLOSED: sanitize() runs oneLine over all 14 seat strings in markdownV3, Verdict (VerdictReason) and LocalWorkAlarm; SOW.Updated goes through oneLine; cell() replaces \r, U+2028 and U+2029; a test forges a Verdict line and a heading in every field.
- P2-B PARTLY: escalate now holds back only miss-based escalations and SILENT still escalates, BUT when the whole history is unreadable, RequestedSlots=0 makes silentByAnswers false, so a dead seat reads AT RISK and never SILENT or escalated; the test sets Verdict=Silent by hand.
- SOW pin OK (one SHA resolved first, every read at it). The zeoerp project row is OK. The closed P1s show no regression.
DISPOSITION: APPROVE WITH CONDITIONS (to let the 08:00Z run proceed; it fails toward AT RISK, never ON TRACK). verdict/v1: reviews/2026-10-25-zeocontrolling-29-1f4ebd5c-verdict-v1.json.
CONDITIONS (the stacked PR, before the next scheduled run after it):
- Z1: with the history unreadable and no other activity read, the verdict must be SILENT (or UNKNOWN) and escalate; test the path from Verdict() to Escalations.
- Z2: anchor the acceptances ref to ^[\w.-]+/[\w.-]+#\d+$ (acceptances.go:111 prints it raw; \r can forge a heading).
- Z3: a missing --acceptances file is a named gap, not "none".
P3: the V3 page has no Accepted column while line 282 says "accepted: unknown, not supplied" (the docs claim the cell shows it); Section1.Lines() strips only \n (dead path today); plus the earlier conditions (statedDate K4, silent SOW caps, literals, Coverage claims, unsigned drafts, seathealth).
