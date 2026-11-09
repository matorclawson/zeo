Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17

zeoconnect #187 at 1ce89906fdb0d9d8290cdfb36efe1f6d1174a032: APPROVE, no conditions (06:16Z). Live head OPEN, not draft; lane-precheck PASS; one commit on bc8d99a.
It takes #186's P3 exactly: DEFINITE_REFUSALS = {400, 401, 403, 404, 405, 409, 410, 413, 415, 422, 429}. The guard is 'status not in DEFINITE_REFUSALS or outcome_unknown', so every other status, including 408, 499 and a missing status (None is not in the set), stays AMBIGUOUS, and a retry cannot mint a second unsent draft from an unclear 4xx. Nothing else changes. Gate: the log names the head first and last, 2649 passed, exit 0; 22 parametrised cases (author). Static review; no python run by Council.
