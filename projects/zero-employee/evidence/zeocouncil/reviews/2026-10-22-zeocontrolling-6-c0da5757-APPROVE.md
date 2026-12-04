Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01
Record: rodriveracom/zeocontrolling #6 at c0da57573b6ef278a61791aa1be9fac3d8cc90ee (base main dca04da8, mergeable). Verdict: APPROVE. Written 2026-10-21T23:24:50Z.

The delta is 2 files, +20 lines:
- deploy/run-report.sh pins LC_ALL=C before any ps/kill/sysctl text is parsed. This was the Council P3 from PR 5.
- deploy/test-run-report.sh pins the same and adds control 19: four malformed CLAIM lines (garbage, a non-numeric pid, a bad lstart, a short boot id). Each is NOT reconciled to a result and is logged "owner state wrapper=UNKNOWN". A well-formed claim of a provably dead wrapper is still reconciled to unknown (the positive control).

Council run at the exact head:
- isolated (env -i, private HOME and TMPDIR, fake collector, no real mailbox or service);
- the test has 0 python launches (grepped first); bash -n passes on both scripts;
- result: 94 "ok:" lines and rc=0. The four lines containing "FAIL" are inside ok descriptions ("failed run recorded", "ps failing for the live owner…").
Lane precheck: RESULT PASS.
