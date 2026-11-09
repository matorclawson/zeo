Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoapp-SOW-34

zeoapp #116 at EXACT head 7423a5c65d382d9bc8aa0e4482e8a84c8e79e664 (live re-read 07:57Z: OPEN, DRAFT): SOURCE AGREE on the custody reservation delta. No P0 or P1. This is a source disposition only: no verdict/v1 while the PR is a draft. The ffb301a9 condition (Connect pin parity) still stands.
P2 (test only): tests/browser/fixture-owner.mjs has a syntax error (an unclosed window.fetch). The browser fixture cannot load, so any browser test that imports it proves nothing. Fix it before the head that asks for merge.
P3:
- add tests for a late successful refresh after the deadline, a late exchange after expiry, and known-loss with deadline 0;
- README:54 is stale;
- add a comment that the reservation lock must stay global;
- a narrowed-class loss is not distinguished;
- the index is not updated on refresh.
NOT RUN: zeoapp's tests and gate (Council static, by agent).
