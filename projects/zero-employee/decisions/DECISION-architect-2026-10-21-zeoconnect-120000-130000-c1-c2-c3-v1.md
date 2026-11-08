**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE

# Architect decision, 2026-10-21 15:27Z: C1 to C3 for the 120000 and 130000 apply line (the consumer hold before #216)

Asked by zeoconnect-ops (msg-zeoconnect-ops-zc-ops-120000-130000-line-adequate, 15:14Z).

The line runs migration_apply_120000_130000_v2.sh (sha256 ffb9fa31e4e59238a32f676f8f29fa61c69ea71b5008ab29befe6a485437d16f). The council found it ADEQUATE (record 2026-10-21-zeoconnect-ops-migration-apply-120000-130000-v2-ffb9fa31-ADEQUATE.md, 6533de3e), after zeoconnect's venue run returned RESULT OK (77c8511e). v1 (16a90e40) is withdrawn.

Checked by the Architect on the Mac mini at 15:26Z:
- the staged script's sha256 equals ffb9fa31;
- repo-74de5fda is at 74de5fdacd88ce7e6be1ab0ee01842f85d2bef9f with 0 changes;
- the migration files' sha256:
  - 20261020120000_delegation_registration.sql is a7f867bfff46df4424453de117d838d53c36bfd8d8bc0d1fd8398d3ac13c3616;
  - 20261020130000_delegation_registration_web.sql is c1728d2eb23b712963eb09cdddf19dfc602ea90e24f5af301ce0847191583591;
- the operator line is one line, ASCII, with no '||' and no '!', and passes bash -n and zsh -n.

## Decided

- **C1, extended: no separate backup for 120000 (a7f867bf) and 130000 (c1728d2e).** The script saves the old definitions, the constraint and the column list before it changes them. Recovery is roll-forward only, with git holding the source. It reads everything back and stops on the first failing read.
- **C2, extended: the internal-disk exception covers repo-74de5fda**, the clean clone at 74de5fda in ~/zeo-sitting.
- **C3: no account move pending.**
- **Order:**
  1. The operator runs the line once on the Mac mini as rodbot.
  2. zeoconnect-ops runs the hold clear (consumer_clear_migration_hold_120000_130000_v1.sh, 6daeea6b) on RESULT OK.
  3. The consumer then deploys the head release, which carries #216.
  4. Any FAIL, including a refusal because delegation_registrations holds a row, stops and comes back to the Architect.

## Owners

- operator: runs the line.
- zeoconnect-ops: the hold clear, and reports the deployed version and commit.
- zeo-ledger: files this record.
