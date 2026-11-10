# zeoconnect-ops xrun3 v1 — PRs 323 + 325 + 330 in one transaction — READ

Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Ask: msg-zeoconnect-ops-council-xrun3-v1-20261104 (Architect order ans_5f7c7f939a1c36ec). Read at 04:23Z.
Snapshot work/xrun3/SNAP.sha256: apply 5d1d343d, restore 52764052, clear df5d5be2, wrapper 67fc98aa (all equal to
the request).

## Result: ADEQUATE as a draft (pins final after the merges)
I diffed each file myself against the versions I passed: apply v3 c987fdf8, restore v3 8763ac54, clear v2
246bd7fd and wrapper v2 4ca698a0 (in xrun-v1-draft-20261104). The diffs equal the supplied ones in content; the only
changes are below.
- Apply: F3 = 20261104050000_broker_device_facts.sql, pinned sha256 ab0791ee (equal to PR 330's receipt and to my
  read at f948f0de). The pending set must be exactly T1, T2 and T3, and the newest checkout migration must be T3.
  The CLI split of F3 is pinned at 3 statements (create function, revoke, grant), as the file holds.
- In the statement: F3 has its own quote tag $zco$, and the tag check covers all three files. A byte-region cmp
  proves F3 is unchanged, and `execute f3` must appear exactly once. Order is T1, T2, T3, then three
  schema_migrations rows. It stays one DO statement, one transaction, with a transaction-local lock_timeout read
  back.
- New readbacks:
  - B-1: owner = the migration identity.
  - B-2: execute grantees = exactly zeoconnect_broker plus the owner.
  - B-3: invoker, volatile, search_path "". These are the migration's stated properties.
  - Calibration: before the apply the function must be absent (true/0/0).
- Undo and restore: `drop function if exists private.broker_device_facts(text)` is added and checked once; three
  version rows; presence and absence read as false/1/1 and true/0/0. The restore still refuses once
  public.x_oauth_starts holds a row. After an undo, a Broker carrying PR 330 falls back on 42883 (read in PR 330).
- Clear and wrapper: only T3, the names, hashes, commit and checkout change.
- python3 -I on the Mac mini inside this operator line is the existing v3 split helper; it is allowed for operator
  lines (ruling ans_ee22659e).
- Scratch outputs in tests/: c1 to c4 FAIL as designed; a1, a1b and a2 OK with the broker readback named; restore
  q1, q2 and q4 refuse and q3 OK. Author-run on ENG-UK, not rerun by me.

## Owed / notes
- COMMIT dac5847d is a LOCAL trial merge. Before the line runs, COMMIT must be the real main commit that carries
  all three PRs, with MANIFEST re-derived from that checkout (equal to 2378974d only if the 94 files are
  identical) and MINSEQ set to the release that carries them. I check the final constants.
- B-2 expects no default-privilege grantee besides the owner. The ENG-UK venue reported no difference from
  production; if production has a default EXECUTE grant in schema private, B-2 fails AFTER the commit (applied,
  flagged). The undo covers that.
- Nit: the wrapper's final RESULT OK line still says "the two migrations are applied".
