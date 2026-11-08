# User registry: every account and group on the org's machines

**Doc-date:** 2026-11-07 · **Last-reviewed:** 2026-11-07 · **Review cadence:** on every account change, and weekly
**Revision:** 1, 2026-11-07, plus Decide 324 on the three company accounts. First registry, at the operator's direction of 21:15Z: "it is very important that we keep a registry of all those users to avoid end up cluttered."

This is a fixed-name index. It keeps its name, and its revisions are listed here.

## Files

- **[USER-REGISTRY.tsv](USER-REGISTRY.tsv):** one row per account or group with an ID of 400 or more, on each host. The columns are kind, host, name, id, purpose, owner, created by, since, and remove when.
- **[USER-REGISTRY-CHECK-v1.sh](USER-REGISTRY-CHECK-v1.sh):** a read-only check that compares the live machine against the registry. Every difference is printed.
  - The Mac mini: `bash USER-REGISTRY-CHECK-v1.sh`
  - ENG-UK: `bash USER-REGISTRY-CHECK-v1.sh --remote <ENG-UK address>`
  - It ends with `RESULT USER-REGISTRY OK` or `DRIFT`.

Apple's own accounts are left out: everything below 400, plus `_oahd` and `com.apple.*`.

## State on 7 Nov 2026, 21:20Z

| Host | Rows | Check |
|---|---:|---|
| Mac-mini | 10: 7 users, 3 groups | OK, all registered |
| ENG-UK-0006 | 21: 13 users, 8 groups | OK, all registered |

The step B test group `_zs_qual_3335537514` was removed at 21:14Z (Do 321). No `_zs_qual_` record is left on either host.

## Rules

1. **Register first.** Nobody creates an account or a group on any org machine without a registry row first. The row names its purpose, its owner and its removal condition. This applies to seats, services, tests and people.
2. **IDs are unique across the org, not only per host.**
   - The two macOS installer accounts already overlap (501 and 502 on both hosts) and are accepted as they are.
   - Everything new takes the next free ID from its range:
     - 460 to 499 for service users;
     - 65100 to 65999 for seat users;
     - 69000 to 69999 for disposable test accounts.
   - Step B's plan used 65010, which ENG-UK already gives to `zeo-rt-op-dev`. Later plans use the 69000 range.
3. **Disposable test accounts must be gone after their run.** Any `_zs_qual_` record left after a run is drift, and is removed with a GUID-checked script, as in Do 321.
4. **Removing an account removes its row,** in the same change. The check then shows no difference.
5. **The check runs after every account change** and at least weekly. A DRIFT result is fixed before other work goes on, either by registering the account or by removing it on the operator's word.
6. **zeoruntime will own this.** The external council is asked, in our reply to its R5 return, for three things:
   - every account zeoruntime creates or deletes writes its registry row;
   - `zeo seat users` gets a read-only audit that does what the check script does;
   - registry rows carry the GUID, so that cleanup can use them.
   Until that lands, the Architect keeps the TSV by hand and runs the check.

## Open questions

- **ENG-UK's admin accounts** `security` (501), `securityteam` (401) and `itsupport` (402) were created in 2025, before the org used the machine. Decided by the operator, 7 Nov (Decide 324): they belong to the company that provides the machine. Keep them, never change them; they stay in the registry only so that we know they exist.
- **Login shells:** `zeo-gateway` (Mac) and `zeo-rt-op-dev` and `zeo-rt-msg-dev` (ENG) have the shell `/bin/sh`. The other service users have `/usr/bin/false`. This goes to their owner, zeoruntime, for review.
- **`zeo-seats` (GID 452):** it has the same number as the user `_zs-zeomerger` (UID 452). Users and groups use separate number spaces, so this is legal, but it is confusing. It is reviewed with the separation work.
