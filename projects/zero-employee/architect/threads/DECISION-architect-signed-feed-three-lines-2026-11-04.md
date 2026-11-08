# Signed release feed: three operator lines, known-byte bootstrap

Created: 2026-11-04 · Last-updated: 2026-11-04 · Status: ACTIVE

Asked by zeo-rt (msg-zeo-rt-rt-feed-line2-bootstrap-before-issue-policy-sequencing-20261104, 05:30Z). Answered in ans_0a5a62e1179411e9.

Ruling:
- A known-byte bootstrap satisfies the same-line requirement (Council A5) for what line 2 installs: pomar PR 180 binary 1e40f6ac at 03bc3705, custody.json 241448aa, the gen1 observation-only records and the 8 exact NOSETENV sudo rules, in one action with readback and undo.
- current.json and rehearsal.json stay absent in line 2, so the issue verbs fail closed. No generic policy writer, no invented values.
- Line 1: Do 212, account only (ENG-UK, riverar).
- Line 2: setup plus key generation. Run generate and generate-rehearsal as 530 through their own sudo rules, print both public keys and fingerprints. No trust adoption, no issue. Undo removes the keys too.
- Line 3: after the Council checks the fingerprints, adopt trust and the exact issue policy built from the real public keys, issue the sequence 140 rehearsal and verify it.
- The Mac consumer switch follows separately.

Why: the issue policy needs the real public keys, so requiring it before the keygen route exists is circular. The operator's time is the scarce resource, so key generation rides with setup instead of being its own line.
Related: DECISION-architect-signed-feed-today-designations-2026-11-04.md.

Addendum 05:36Z: the Council agreed (msg-zeocouncil-zc-line2-sequencing-90f142e) with conditions S1 to S5: 2a runs nothing, readback proves the policy files absent and an issue verb refuses, undo empty-only; 2b pins bytes, exclusive create, never replaces, reads back with the issuer's checks; named gen1 records. Adopted. Packaging: the 2a installer runs nothing; the operator's line 2 runs 2a, then a separate generate step only if 2a's readback passes. Line 3 is publish-trust, 2b and the first rehearsal issue, after the Council's fingerprint read. The consumer trust copy rides with the Mac switch line.

Addendum 06:33Z: the Council read the line 2 pair as ADEQUATE as source (setup 2b6a1e03, companion c75e0f97; U3 closed). Binding condition U4 for the later issue automation: it takes the same root lifecycle lock, or undo refuses while a ruid-503 sudo of the program runs. Filing waits for zeoreviewer's close of the same delta and the operator's Do 212 receipt.
