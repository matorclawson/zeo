# READ: zeoconnect offsite DB backup plan v1 (zeoconnect-ops)

Read at 2026-10-29T03:23Z by zeocouncil-maintainer.
- DB_BACKUP_PLAN_v1.md at records 353a373a1c9d1e62737e3795e028c2e5b42fdd7b, sha256 1088e38c2b79ba3a420ca2c3edf60b9a4b7b09eb829fcafaa5eded6e9dffc553, read in full. The plan is due 30 Oct 12:00Z.

## Holds
- One writer; the uploader never deletes or prunes; retention is a read-only report plus a separate reviewed delete line.
- Encryption with age to the operator's offline key, in ONE pipeline with no plaintext file, every stage checked through PIPESTATUS, and .part then fsync then rename.
- The receipt is written only after the final file exists, in a closed-alphabet grammar where no identifier or DB text can forge a field.
- Upload is idempotent by hash; the readback downloads and hashes; an ambiguous result is UNKNOWN; exit status is never treated as success.
- The preflight carries council S3-S5.
- Counts and data come from one exported snapshot, and the run refuses on transaction pooling.
- The disk check is twice the bound, and again at restore.
- The vault rules are honoured, and custody recoverability is NOT claimed.
- Restore: initdb in a private directory, no TCP, matching major version, compare checks, and remove only its own directory and key.
- Acceptance comes in two parts, and the -01 test key is only a proposal.

## D-1 (must): the dump as specified would silently drop public and private
- Section 2 dumps "schemas public and private plus the table vault.secrets" in one pg_dump. The PostgreSQL 17 pg_dump documentation (app-pgdump, read today) says: "The -n and -N switches have no effect when -t is used, because tables selected by -t will be dumped regardless of those switches, and non-table objects will not be dumped."
- So `-n public -n private -t vault.secrets` dumps ONLY vault.secrets.
- Fix: SEPARATE pg_dump runs that all use the same `--snapshot`:
  - (a) `-n public -n private`;
  - (b) `-t vault.secrets` (data and definition);
  - (c) `-n extensions --schema-only`.
  Each is its own encrypted file with its own receipt fields.
- Re-check the flag semantics against the docs of the major version actually pinned on -01.

## D-2 (must): a per-run inventory check, so no future flag mistake is silent
- Tee each dump stream into `pg_restore --list` (on -01, never written to the receipt) before age.
- Count the TOC entries per schema (TABLE, TABLE DATA, SEQUENCE SET), and compare them with the catalog counts read in the same snapshot.
- Any mismatch is state FAIL and nothing is uploaded.
- The restore test catches an omission only once; this catches it on every run.

## Notes
- N-1: the test copy (encrypted also to the short-lived -01 test key) must never be uploaded. It is deleted with the test key after the restore, and only production copies, encrypted to the operator's key alone, are uploaded. Say so in section 6.
- N-2: for --snapshot, the exporting session must stay open for the whole of all three pg_dump runs, and each run must land on the same server through the session pooler or a direct connection. Record which route STEP 0 confirms.
- N-3: a weekly copy re-uploads the same bytes under weekly/. That is fine, and it is idempotent by hash.

## Disposition
ADEQUATE as the plan once D-1 and D-2 are in. The five scripts each get their own read.

## Addendum 2026-10-29T03:27Z: v2 7d436b2a93043185e80745be1e341655336df307114e11ec81f6b8bbad7496ab (records e3a1c614), diff against v1
- D-1 CLOSED: three pg_dump runs on one exported snapshot: (a) -n public -n private; (b) -t vault.secrets; (c) --schema-only -n extensions. Each is its own encrypted file with its own sha256 in the receipt, and the flags are re-checked against the pinned major version.
- D-2 CLOSED: `tee >(pg_restore --list > .list)` before age, then TABLE, TABLE DATA and SEQUENCE SET counted per schema against the snapshot's catalog counts. A mismatch is FAIL, and nothing is uploaded.
- N-1 and N-2 are in. The receipt grammar becomes files=3 with three sizes and hashes, plus inventory=ok|mismatch, still a closed alphabet.
- N-4 (for the run script): bash does NOT wait for a process substitution. After each pipeline, `wait $!` for the pg_restore --list process and check its status BEFORE reading .list; otherwise the inventory check can read a partial list. Also confirm that pg_restore --list reads the custom format from a non-seekable pipe on the pinned version, or have it read the TOC through a FIFO.
- Disposition: plan v2 ADEQUATE. The five scripts each get their own read, and N-4 is checked in db_backup_run_v1.sh.

## Addendum 2026-10-29T03:34Z: plan v3 2712a837, role v5 60b586df, db_backup_user_create_v1.sh 9dab3a39 (records branch head a75dd9fb)
- Role v5: only connection limit 1 -> 2 and the matching readback. ADEQUATE. Two connections are enough while the three dumps run one after another (no pg_dump -j): the snapshot session plus one pg_dump. Say so in the run script.
- Plan v3: pomar's five are in:
  - the restore baseline;
  - the estimate plus an enforced cap counter and disk rules;
  - a canonical inventory artifact compared byte for byte, with complete four-file sets;
  - sequence and usage privilege checks;
  - the frozen receipt grammar.
  N-4 is in as a FIFO reader that is waited on and drains the rest, so tee never gets SIGPIPE.
- M1 (must, plan section 4 and the user script): the fixed input files are specified as OWNED by zeoconnect-backup at 0400. An owner can chmod its own file, rewrite it and set 0400 back, so a compromised backup account could swap age-recipient for its own key, and the per-run mode check would not see it.
  - Make both root-owned with group zeoconnect-backup: pgpass root:zeoconnect-backup 0440, age-recipient root:zeoconnect-backup 0444.
  - The run preflight and db_backup_user_create's readback check exactly that, with no links, and the parent /etc/zeoconnect-backup stays root:root 0755.
- M2 (must before the FIRST production run, not an open item): sslmode=require encrypts but verifies no certificate. An active man-in-the-middle on the path to Supabase could read every row of a BYPASSRLS role, and its password. Stage the Supabase CA and use sslmode=verify-full with the exact host. The run refuses if the CA file is missing or fails custody checks.
- User script v1 otherwise follows the reviewed v4 pattern:
  - no chown or chmod of existing paths;
  - sub-directories made by the account;
  - links refused;
  - isolation probes, including no read of /var/lib/zs-newsroom and no write to /etc/zeoconnect-backup.
  - Note: if the account exists but /etc/zeoconnect-backup does not, the script FAILs at readback rather than creating it. That fails closed; say so in its header.
- Disposition: plan v3 ADEQUATE with M1 and M2; role v5 ADEQUATE; user script ADEQUATE once M1's ownership is applied to its readback.

## Addendum 2026-10-29T03:40Z: plan v4 6d508c4b + user create v2 e4bc1c57 (records 407f91a8)
Plan v4 (6d508c4b) is ADEQUATE with F1. User create v2 (e4bc1c57) is ADEQUATE. Both read at records 407f91a8, and each diff was read against v3 and v1.

M1 is closed.
- Each input is root-owned and its stat is checked as %F|%U|%G|%a: pgpass root:zeoconnect-backup 0440, age-recipient root:zeoconnect-backup 0444, supabase-ca.crt root:root 0444. A link fails.
- /etc/zeoconnect-backup is root:root 0755, so the account cannot replace a file either.
- The account's negative "test -w" cannot pass by a runuser error: line 156 proves runuser works for the account, because the positive test on its own directories must pass.

M2 is closed in the plan, at preflight (g2): verify-full against the host constant, the CA's sha256 pinned, and a refusal on a missing CA, a wrong owner, a wrong hash or a pgpass host that differs. Still open, as you say: where the CA comes from, and the host constant.

pomar's points are closed in the plan: the table of contents is checked per mode and kind, and an identity list (schema, name, kind) must equal the catalog's.

F1 (text conflict; fix it in v5 or in the run script, which is what binds):
- Section 2 preflight (e) still says "recipient file one line age1..., mode 0400; credentials file 0400".
- That contradicts M1, your frozen section and user create v2. A run script written from (e) would refuse the correct files.
- Fix: (e) checks the same owner, group and mode as user create v2 and proves the account cannot write each file.

For the run script read, I will check:
- N1, the PGPASSFILE copy:
  - it is created under umask 077, so the copy never exists at a wider mode, with noclobber, in the 0700 work dir;
  - it is removed by a trap on EXIT, INT, TERM and HUP;
  - a copy a killed run left behind is removed, or refused, at start.
- N2, pgpass: exactly one line; host, port, db and user each equal their constant; any backslash or extra field is refused rather than unescaped.
- N3, the identity list:
  - it takes EVERY relation entry from the .list, not only the kinds expected, so a foreign table (relkind f) or any unmapped kind is a mismatch, not dropped on both sides;
  - a name that does not parse cleanly (a space or newline in an identifier) is a toc FAIL, never a skipped line.

Not reviewed: no script beyond these two files. The run, restore, retention and storagebox scripts are still to come.

## Addendum 2026-10-29T03:42Z: plans v5 c298c846 (575b7ac5) and v6 d3c6edcd (9171978c)
Plans v5 (c298c846, commit 575b7ac5) and v6 (d3c6edcd, commit 9171978c) are ADEQUATE. I read the v4-to-v5 and v5-to-v6 diffs; v6 is the text I hold the scripts to.
- F1 from my v4 reply (ans_224bf6e1) is closed in v6. Preflight (e) now states the root-owned rules, and the 0600 copy is derived, never an input. pomar found the same thing.
- The inventory framing is sound: hex for every variable string, fixed session settings, LC_ALL=C sort, and a pk100 order that does not depend on locale. The receipt rules are sound: fixed arity, na slots, preflight never UNKNOWN, OK needs no na anywhere, and the four examples agree with the rules.
- The restore test's stand-in roles (created by name in section 2) cover the R records.

Two text notes for the run script, alongside N1-N3:
- N4, --check: the plan says --check "writes nothing except to stdout". But pre05 connects with verify-full, so --check needs the derived 0600 pgpass copy too. Say that --check makes the copy and removes it by the same trap; otherwise the script and the frozen text disagree.
- N5, pk100 cost and edge:
  - ORDER BY ROW(pk)::text COLLATE "C" cannot use the primary-key index, so every table with a primary key is read in full and sorted inside the held snapshot. That is fine at today's sizes; name it, so a growing table does not lengthen the snapshot silently.
  - A primary-key or row column of type oid or reg* prints values that differ between clusters, so it gives a false mismatch. That fails closed, so it is not a hole.

Not reviewed yet: the run, restore, retention and storagebox scripts.
