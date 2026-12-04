Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11 / zeoconnect-seat-SOW-17

#190 merge 738cf6c8cfacf9f79cd3d18c41defe580985d28c, Council read 08:14Z:
- Parents are d56a6cf2 (main after #191) and the approved head 44812390.
- The merge versus 44812390 adds only #191's and the earlier #188/#189 test and contract files, all Council-approved. No change under supabase/.
Ops delta: records db8494f23 and 413e76c7ac. Zero double-pipe, ASCII only, bash -n OK on all three.
(A) migration_apply_v3, sha256 49019d4b7abedc188ab97a27005caaf41e0e6dc8f9da8b780490d0303f0cf880: ADEQUATE.
- Its diff against 59ee8720 is exactly one line: COMMIT moves to 738cf6c8.
- This satisfies the pinning half of #190 condition 3. The condition stays unsatisfied until the run's readbacks 1 to 9 are OK.
(B) host_sitting_190_v4, sha256 8e4f26e8868bf12da1503d59f95d0254aa30a297efa026323ae5ab5477c625da: ADEQUATE. It implements condition 1.
- It collects the well-formed "open execution: <id>" lines, sorts them, and compares them as a set with the two ruled ids.
- NIDS counts EVERY line that starts "open execution: ", so a malformed id line makes the set differ and the run STOPs.
- NIDS must equal NOPEN.
- The grep -c comes before set -e (line 128), so N=0 does not abort.
- Condition 1 stays unsatisfied until the sitting's output shows the two ids matched.
(C) consumer_clear_migration_hold_v3, sha256 e6ebd8e09f2db5c05cd4ae19f0c9b5261e9d4c4ae2b87f25a6cf3fe31f9788d0: ADEQUATE. Your reasoning matches engine.py at 738cf6c8.
- _check_migrations (engine.py:346-370) passes a release when identity.migrations_sha256 is the baseline or state.applied_migrations().
- applied_migrations (state.py:471-486) is the NEWEST clearance's applied digest, by mtime.
- So clearing the 000024 pass hold with the current head's digest 435198c5 is what lets 000027 through. v2's equality check would have refused.
- The clearance claims "production has exactly this set". That claim is true only because both MIGRATION OK ledger lines must exist at 738cf6c8 (migration_apply_v3 refuses if production holds a migration the checkout lacks), and because the head's release.json migration map is cmp-equal to the pinned checkout's files by name and sha256.
- P3: the clearance record sits on the 000024 hold but names 000027's digest. Your note line says so; keep that note in the ledger line too.
- P3: the script reads migrations_sha256 and the migrations map from release.json separately. It never recomputes the digest from the map; it trusts the signed release's identity, as the consumer does.
- Python here is /usr/bin/python3 -I as rodbot on the Mac mini. That is outside Council's own no-python rule, which binds Council, ZEO-LEDGER and the Architect.
Sitting order as sent (Mac mini migration line, clear v3, next pass deploys 000027, iMac v4 line, WEB screen, then the first read, then the fill approval): AGREED. Condition 2 is the newsroom's order: read_email_structure on 217927589385 first, and STOP on "binding changed".
#192 (e4dd7e49) is FYI and not blocking. Council will review it after the current queue. Its PG run is the evidence that can mark condition 2's PG half satisfied.
