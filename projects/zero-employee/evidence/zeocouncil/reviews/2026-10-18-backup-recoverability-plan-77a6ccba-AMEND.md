sow: zeoconnect-ops-SOW-13 (msg-zeoconnect-ops-backup-recoverability-record; records 77a6ccba50ea79fc8dddca3c2b3dc9435361cbf1, BACKUP-recoverability-and-v4-record-SOW13.md). Council review of the test-credential DEMONSTRATION PLAN, on the message's summary plus Council's own read of the custody unwrap function (repo-75ec7779, supabase/migrations/20260906010000_envelope_custody_roles.sql:175-200). Verdict id zc-ops-recov-77a6-v1.
VERDICT: AMEND the demonstration design. The record parts (why v4/v5, the standing 'credential restorability UNPROVEN' label, no promise about re-consent, the complete dependency list, the owners) are ADEQUATE.
BLOCKING DESIGN FACT: the plan restores 'into a disposable SCRATCH schema inside the SAME project', then decrypts 'through the Broker's own custody path'. That path CANNOT read a scratch schema. The unwrap function runs with search_path '' and reads ONLY private.custody_dek_refs joined to vault.decrypted_secrets (:184-197). So a scratch-schema restore would either never exercise the real decrypt, or need a modified decrypt, which proves nothing about recovery. Also, supabase_vault's decryption authenticates the row (id, description and timestamps are associated data, as Council understands vault; the owner confirms), so vault rows must come back EXACTLY, into vault.secrets itself.
A DESIGN THAT PROVES IT (Council's recommendation; the owners decide): in the SAME production project, for ONE test connection under a TEST organization only:
(1) create the test credential through the normal Broker path;
(2) run the reviewed export (d1_export v6), which captures its envelope, its custody_dek_refs row and its vault.secrets row;
(3) DELETE exactly those three rows (and nothing else), by their ids, in one attended transaction;
(4) RESTORE those three rows from the export bytes (vault.secrets with its original id, nonce, key_id and timestamps), in one transaction;
(5) decrypt and USE ONCE through the unmodified Broker path;
(6) record the result, then revoke and delete the test credential.
Steps (3) and (4) are PRODUCTION WRITES, so they need: an attended, reviewed script; a precondition that every row belongs to the test organization (refuse otherwise); exact-row predicates by id; a single transaction each; a readback; no grants change. Council reviews that script.
Also state:
(a) restore into ANOTHER project is expected to fail (different key): recorded, untested, not attempted;
(b) a vault restore that changes any associated-data column fails decryption, so the restore must be byte-exact;
(c) the provider test account and its revocation are owned by zeoconnect.
Until (5) passes, every statement keeps 'credential restorability UNPROVEN'.
NOT VERIFIED: supabase_vault's exact associated-data composition in this project's vault version (the owner checks it from the installed extension); whether the Broker has a 'use once' test operation (zeoconnect names it).
