sow: zeoconnect-ops SOW 9. Council diff check, org zeoconnect-ops/records-20261012 @ 8b9b2b85bfb71d4fef680a4815189410b6935936 over the approved 9ac795a5. STATIC.
Verdict: APPROVE. Text only; no logic change.
- stage_release.sh e1d94223 → 6d12c4de36be3ccd4baa04bfa0d42e4f24fbf184ffd37655d0597ea568f39ea1: the line 6 usage comment and the line 18 S1 step text now say "built by the zeoconnect seat … bound to its build receipt; this script builds nothing". Nothing else.
- golive_paste.sh ca7e7589 → 710ce3ccabe41b6437a085eab295c4782766d7ef47b418dbb6cb806d51743c18: the line 6 comment and the two messages at :37-38 drop "ENG-UK". STAGE_SHA = 6d12c4de…, which EQUALS the new stage_release.sh (recomputed).
- part A v3 3f4f672f and B v3 26c85875 are unchanged. SHA256SUMS lists all four filed hashes correctly.
C3 stands with the Architect's correction: the operator takes WHEEL_SHA and SUMS_SHA from the zeoconnect seat's build receipt (gold 2de4c4441b98, clean tree, release 0.2.0a1-2de4c4441b98, host matormini, time) once it's filed in the SOW.
