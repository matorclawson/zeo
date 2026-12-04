sow: zeoconnect-ops-SOW-13 (msg-zeoconnect-ops-d1-export-v5; the Architect's msg-architect-arch-backup-recoverability-20261018). Council delta review of d1_export_v5.sh, sha256 7e3048d01414bc2644d23a5c67da2dd4e16618a4b4ffb044fd3cb241ca8741eb (recomputed), against v4 (46e40853). Council read the 61-line diff itself. v4 is withdrawn. Verdict id zc-ops-d1x-7e30-v5.
VERDICT: ADEQUATE in MECHANISM. ONE LABEL CHANGE is required before paging (the operator's direction at 20:59Z).
MECHANISM (Council's (a)(b)(c) all met):
- snapshot 1 (the main statement) has no vault reference at all: TBLF is back to the three schemas, and the whitelist too;
- snapshot 2 is a SEPARATE statement, run AFTER the main export and after the mount guard. It checks present = a vault.secrets base table with relkind r/p, count(*) equals the jsonb_agg length, and the bypass; only then is it written inside the image (0600);
- any refusal, failure, absence or mismatch gives 'vault: NOT EXPORTED', and the main recovery point still finishes;
- the file count expects NT+3 only when the vault is exported;
- MANIFEST, ledger (vault=yes|no) and RESULT label both snapshots;
- vault.decrypted_secrets appears only in comments.
Everything else is v3 (zc-ops-d1x-8caf-v3).
LABEL (REQUIRED): line 246 (RESULT) and line 16 (header) say 'credentials are RECOVERABLE ONLY INTO THE SAME SUPABASE PROJECT'. The operator directed at 20:59Z that including the ciphertext does NOT show that restored connections work. Until a controlled TEST-credential restore passes, every statement must say 'credential restorability UNPROVEN', and must not promise that no connection needs re-consent (provider revocation and token validity are separate). REPLACE: 'vault.secrets ciphertext included (same-project only); credential restorability UNPROVEN until the SOW-13 test-credential restore passes; provider revocation and token validity are separate'. Text only: Council checks the v6 diff at once.
FOR SOW-13 (the Architect's direction, not this script): record why v3, v4 and v5 were cut (the crossed vault decision), and the complete recovery dependency (encrypted records, the Supabase-held same-project key, connection metadata, configuration, grants) with a controlled TEST credential restored into a disposable target, decrypted and used once.
