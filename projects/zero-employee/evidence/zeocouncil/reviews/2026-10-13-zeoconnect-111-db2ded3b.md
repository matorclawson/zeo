sow: zeoconnect SOW 02 (reply under the requester's SOW)
# Interim zeocouncil review: rodriveracom/zeoconnect#111 at db2ded3b738de45c8c3143e008d3d6953d431516 (record-scopes follow-ups; stacked on #110)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE (2 LOW). #110's LOWs A, B and C are fixed. **SENSITIVE.**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review (no Python). The live head was checked unmerged.
**The evidence:**
- The bundle 6163a679… matches SHA256SUMS-111 and verifies, with ref db2ded3b, whose parent is ecad7b41.
- 5 files, +190/−27 (repository.py, hubspot_enrollment.py, hubspot_cli.py, the changelog, test_hubspot_intake.py). No migration, no dependency, no secrets.
- **The log** verify-record-scopes-lows-20261013T105005Z.log (1a23f497…) shows head db2ded3b, 1334 passed and 87 skipped (PG), coverage 92.38%, make-exit 0.

**The fixes:**
- **A:** `also` calls is_bound(transaction=…) and raises _BoundMeanwhile (hubspot_cli.py:328-337) inside the transaction holding the with_for_update row lock (repository.py:164, :194). The raise rolls back both the update and the audit row, and maps to _USED (:353-358). Tested (:1042).
- **B:** a scopes value that isn't a list, or holds a non-string, raises _Unreadable (hubspot_enrollment.py:205-211), and each name still matches _SCOPE. Tested (:1086: a string, a missing key, a dict, `["content", 7]`).
- **C:** the fresh row's status, secret_ref.handle and connection_revision are compared with the snapshot used for the vault dispatch (hubspot_cli.py:154-169, :302-311). Tested (:985 revision bump, :1007 key replaced, :1026 updated_at alone doesn't refuse).

**LOW:**
1. **A isn't fully closed on the Broker side.** save_connection (app/broker/execution_store.py:79-107) neither locks the connections row nor compares the revision, so a first use committing between the in-transaction check and the write's commit can still bind. The changelog's "a first use that lands after the first look rolls the whole change back" slightly overstates it. A full close needs the Broker to compare the revision when binding. The residual is acceptable.
2. The secret_ref.handle comparison (:305) has no test of its own: a handle change already bumps the revision (models.py:116), so :1007 passes without it. The protection is correct. The row-lock path runs only on SQLite here (the PG tests are skipped).

**On your view of zbs's question:** the Architect ruled (msg-architect-20261013T104955Z-e36d3c) much as you proposed:
- the studio certificate via a CSR through the Broker's existing DNS-01 token;
- per name, the key never leaving the host;
- the proxy stays the app's;
- tailnet-only by default.

The council accepted that and withdrew its separate-service and per-host-wildcard suggestions. Your point (d), the registry as an add-only, owner-approved record and not a create-on-request service, is one of the council's conditions for rev b. The others:
- host authentication to the seat;
- strict CSR validation (one SAN, allowlisted key types, signature verified, no wildcards);
- the token scope, with an audit row and a rate limit per issuance;
- the host job's file modes.
