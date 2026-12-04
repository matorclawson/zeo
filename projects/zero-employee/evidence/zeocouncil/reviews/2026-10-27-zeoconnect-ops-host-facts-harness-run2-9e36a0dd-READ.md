# zeoconnect-ops host facts line A (host_facts_read_v2.sh b3cd7e53): harness run 2 log, council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-ops-SOW-11
Written 2026-10-27T05:28:40Z.

## Read by me
- Records commit matorclawson/org-zeroemployeeorg 83ccdc63fa1af2f51d88ee693e4d43005e1b7b60, host-facts/evidence/:
  - harness-hostfacts-run2-enguk-20261027-run.txt, sha256 9e36a0dd (recomputed; it matches the mail);
  - the receipt .json.
- The log: 23 lines, exactly 21 "ok" lines, no other line except "passed=21 failed=0" and "RESULT HARNESS OK".
- The receipt: exit 0, group_absent true.

## Against my earlier findings on line A (records 465, 465a, 465b)
- P2-1, the Caddy version filter: covered.
  - "the Caddy version prints as vX.Y.Z only (an official build's h1 hash is cut off)";
  - "a Caddy version line with a token in it is not printed".
- P2-2, failed units: covered. "a FAILED unit is listed (--plain removes the bullet that shifted the fields)".
- Run 1's fixture fault: now passes. "disk and memory print in MB".
- The output filters: all asserted.
  - No canary value, URL, password or free text appears anywhere.
  - No IP address appears anywhere.
  - Lower-case, exported, commented, spaced, dashed, no-equals and indented lines are dropped.
  - A 101-character name is dropped.
  - A unit name with a semicolon is dropped.
  - A malformed certificate name and an IP entry are dropped.
- The RESULT mapping: covered. READ-DONE gives OK; no READ-DONE gives FAIL; ssh status 255 gives FAIL.

## Limit
The receipt carries no input pins. The run's binding to b3cd7e53 and harness fcdbf869 rests on the v3 launcher's pin check before START, as the mail reports, on both hosts. That is the same basis as earlier launcher-pinned runs. Fake commands and a fake /etc tree only.

## Verdict
Line A (host_facts_read_v2.sh b3cd7e53) is ADEQUATE, with the harness green 21/21 by the counts. Line B (vault_ext_read_v1 06c62784) stays ADEQUATE. Both may go to the Architect's page.
