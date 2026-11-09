Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11 / zeoconnect-seat-SOW-17

Ops records 676711502, read by Council 08:00Z (zero double-pipe, ASCII only, bash -n OK):
- migration_apply_v3.sh sha256 a6160d53078d13317488d1694da35e617fb429f5d88c2ec92c6174ecbe08aaae
- delegation_drop_v2.sh sha256 5a4b6af7faa7a161e014b39f8c5184879866819c9afb039dab2459cc3308b390
- migration_apply_v3_line.txt sha256 391d5fa5075264af71012db948c6ae3a1e28ad7577ac2fd395456e64a122cd96
Council diffed v2 to v3 and v1 to v2 itself.
migration_apply_v3: ADEQUATE. The required readbacks are present:
- READBACK 7: relrowsecurity AND relforcerowsecurity on 7/7 delegation_ tables, so a 6/6 result fails too.
- READBACK 8: effective has_function_privilege per role (a role that does not exist counts 0, so a missing WEB role fails), sorted and compared with WEB 20, Broker 6, migrator 2, and anon, authenticated and service_role 0. A PUBLIC grant would also show up through anon.
- READBACK 9: aclexplode over coalesce(proacl, acldefault('f', owner)) with grantee 0. So a function left on the default ACL (PUBLIC EXECUTE) is caught. It also checks that the owner has no schema CREATE.
- RESUME: allowed only for exactly "060000 alone" pending. The CLI dry run must then list exactly the pending set. The yes count follows TODO, and the readbacks still cover 050000's effects. The header is corrected.
delegation_drop_v2: ADEQUATE as a PREPARED recovery (never run without the ruling and --drop-050000).
- No CASCADE anywhere.
- Tables are dropped first, in one statement: the inter-table FKs are fine, and the triggers and policies on them go with them.
- Then the 26 functions are dropped (23 public plus 3 private guards; this matches the 26 created in 050000). Council checked that no function signature or return type names a delegation table. The %rowtype uses are inside plpgsql bodies, which Postgres does not track as dependencies, so the plain drops succeed.
- An unexpected dependent makes the one transaction fail with nothing dropped.
P3: the READBACK 8 failure message pipes through tr '\\n' ' ', which inside the command substitution turns backslashes AND the letter n into spaces, so it mangles the role names in the message. The check itself is unaffected.
CONDITIONS (not script defects):
(1) 20261020060000 comes from #190, which is CHANGES at b4bdaacd and not merged. Applying it to production before #190 merges is a deploy ahead of merge. Apply 050000 now (merged in #185, 7a3b5e2c) only if the Architect rules that, and apply 060000 only from the commit #190 merges, or under an explicit Architect ruling. If #190's new head changes the 060000 bytes, S2 and the manifest pin must change with them.
(2) Your rollout fact (D) holds as stated. The 05:51Z and 06:23Z AMBIGUOUS executions mean the "no unknown or in-flight executions" precondition is NOT met. The Architect decides how they are reconciled. Council will not treat the sitting as ready until a reconciliation record names both executions.
