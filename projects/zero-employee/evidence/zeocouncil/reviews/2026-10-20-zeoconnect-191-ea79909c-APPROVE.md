Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-18

zeoconnect #191 at EXACT head ea79909c6f41449ca171021b3f7d5fe4ef632390, base 7a3b5e2c (live re-read 07:54Z: OPEN, not draft; lane-precheck RESULT PASS): APPROVE.
Council read the whole diff itself: 4 files, +83/-12.
- service.py confirm: the grant's expires_at is min(now + grant_seconds, the session's end, the registration's end when one is set).
- service.py _issue: effective = min(grant, session, registration). It raises InvalidGrant when effective <= now, and lifetime = min(delegation_seconds, effective - now). The principal's effective_expires_at now reuses the same value, so the token and the principal cannot disagree.
- The refresh after the registration's end stays ApplicationRefused, via the existing registration check at service.py:367.
- Tests:
  - a short registration on code issuance (token, principal and grant all capped);
  - a short registration on refresh, which is then refused at its end;
  - a short session.
- Contract: the cap sentence; the normative gid sentence (gid is per grant; hiss, sub, app and org are the stable principal; reconciliation uses the CURRENT authorization and never an old gid or jti); a real pilot needs the dedicated OS user, and a shared UID is for fixtures only. All of these are consistent with Council's delegation ruling (per-action current check, shared-UID pilot label).
- The delta bf416a92 to ea79909c is that one contract sentence only.
Gate: zeoconnect's head-bound log gate-191-ea79909c... (head on the first and last lines, dirty 0, exit 0, 2786 passed, 566 skipped). Council's own run is NOT RUN (python; static review under Ruling C for zeoconnect).
P3 (no condition): the effective <= now branch has no direct test (a session that ends between confirm and exchange). Worth one test.
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-191-ea79909c-verdict-v1.json sha256 68c9d993a53c287dcbb8397fe3a19c5a4c582050bacb5fcab8de07ac93db8fbb. No conditions sidecar.
