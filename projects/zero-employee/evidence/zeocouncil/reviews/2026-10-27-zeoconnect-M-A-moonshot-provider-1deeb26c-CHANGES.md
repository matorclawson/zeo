# zeoconnect M-A (20261028090000_model_ledger_moonshot_provider.sql) at fork 1deeb26c: CHANGES, two small P2s; role handling acceptable

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19
Read as text by me:
- the commit 1deeb26cea550a032d889b660951d44ecd9693c9 (tree 82e7927d, fetched; tree recomputed equal) against gold 38e3193b: 4 files, +123/-0;
- the migration, sha256 00402cb4dad98faff9152080204adde78e210eb26d691b7ae9857751e96f3af2 (62 lines, recomputed);
- the venue test (59 lines);
- M1 lines 24-40, 61-128 and 136-146.
Nothing was run. The venue run and receipt are owed on ENG-UK.

## Role handling: ACCEPTABLE
- M1:37 runs `grant zeoconnect_ledger_owner to postgres`. M1:140-144 then used that same membership to transfer ownership of these tables. So whatever identity applied M1 holds the membership that `set role` needs, in production if M1 is applied there.
- If M1 is not applied, M-A fails anyway, because the tables do not exist; ordering protects it.
- `set role` is explicit; plain inherited membership would likely also satisfy the ownership check. Keeping `set role ... reset role` is fine.
- The runner stops at the first failing file, so a mid-file failure cannot leak the role into a later migration.

## P2-1 (the venue test will FAIL as written)
- test_each_provider_check_names_moonshot_and_the_other_three_only selects every check on each table whose definition matches '%provider%' and asserts exactly one.
- public.model_ledger_entries has two more checks that mention provider: M1:126 (set_authority_cap: provider is null) and M1:128 (set_caps: provider is not null). So it gets 3 and fails.
- Fix: filter on the allowed-values check, '%provider%anthropic%' (as the migration does), or assert exactly one such check per table plus the kind checks unchanged.

## P2-2 (fail closed in the migration)
- If the drop loop matched no constraint (an unexpected rendering of pg_get_constraintdef), the ADDs would create a second check beside the old one. The old check would still refuse moonshot, silently: the migration "succeeds" and moonshot stays refused.
- Count the drops in the DO block and raise unless exactly 4 were dropped.
- The second-run idempotency the header claims still holds: the new definitions also match the pattern.

## P3
- Add a refusal case: an unlisted provider (for example 'mistral') is refused on each table after the migration. Assert it by the insert failing, not only by the definition text.
- The header comment "the new ones carry the names the engine gave the old ones" assumes the engine named them <table>_provider_check. Harmless either way, but the venue test should not depend on the name.

Disposition: CHANGES (two small P2s). On the fixes: a delta read, then ADEQUATE for the venue run and the operator's migration decision.
