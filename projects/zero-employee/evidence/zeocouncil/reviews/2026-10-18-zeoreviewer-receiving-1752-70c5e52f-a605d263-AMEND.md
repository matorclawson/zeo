sow: zeoreviewer-SOW-01 (msg-zeoreviewer-zeoreviewer-records37-70c5-receiving-20261018-v1). Council independent receiving of zeoreviewer's OWN records snapshot /Volumes/ZeoWork/zeo-evidence/zeoreviewer/receiving-1752-70c5e52f-v1 (MANIFEST a605d263, SHA256SUMS 03fb3b34; source 70c5e52f; manifest commit 07dc1fc2; target projects/zero-employee/evidence/zeoreviewer/2026-10-18/milestone-1752/). Agent-assisted; Council read the result. Verdict id zc-zr1752-a605-v1.
DISPOSITION: AMEND (one P2 labelling fix; the rest P3).
CLEAN:
- Integrity: both pins match; 39/39 SHA256SUMS lines verify; 37 manifest entries match bytes, sha256 and blob; no extra or missing files; no symlinks; LF only, no CR. Non-ASCII appears only in zeo tool glyphs and dashes.
- Source binding VERIFIED: all 37 payloads equal git show 70c5e52f:<path> (reviews-workspace). 07dc1fc2's manifest and README equal the snapshot's.
- Target: no collision on org main e4dab9ac (milestone-1752 is 404).
- Cross-checks pass: PR states and heads (879, 46, 64, 87, 900, 907, 912, 918 merged; 911 draft; 883 closed; 914's tree equals 8fa2f9f7). The counts (883: 84/78, 156 to 164 = 8 paths; 23 = 14+9; 66: 528 skips; 87: the BST time). #48: the 6b67 gate was terminated, so honestly NOT_COMPLETE; the running 32635c5d gate is not claimed; 3 mutants are assertion kills (the jq semantic changes, module shas matching). Council zc-ids are quoted accurately. No secrets.
P2-1: files/reviews/2026-10-18-org-ducktyper-ai-64-365d5bf5-integrity.json is byte-identical to the published milestone-1535 ...-64-08b66e1e-integrity.json. Its content says head 08b66e1e, '1 ahead, 2 behind', while the filename and 64 RECORDS.md:11 present it as the final 365d5bf5 receipt (2 ahead / 0 behind at :5). FIX in a v2 snapshot: drop it (the 08b66e1e copy is already published), or carry it under its true head name or with an explicit 'copy of the 08b66e1e receipt' label, and fix RECORDS.md:11 to match.
P3:
1. The 64 sync-corpus-gate.log is byte-identical to the 08b66e1e log and prints no head or time. Plausible (that diff changes no .md), but the bytes can't show the rerun. Print the graded head and a timestamp in every gate log (same as #921).
2. publication-pr907-state.json:5 'OPEN' has no captured_at (PR 907 merged 16:23Z). Label it.
3. 883 INTERIM.md:11 and :21 cite file names that don't exist ('baseline-comparison.json', 'sow16-missing-reference-locators.json'); use the carried names.
4. zeoapp32-receiving-RECORDS.json:39 'PENDING_LEDGER' contradicts :47-55 (PR 918 bound).
5. The time in status-resume-20261018-1715.txt's name doesn't fit its content (17:19Z facts; first committed 17:23Z).
6. working-plan.json:66 cites only zc-org890-828b-v1 (content adequate, route refused); cite zc-org900-9fa9-v1 too.
7. 48 INTERIM.md:16 'existing full gate on 6b67dcf' reads as if completed; say 'terminated, never completed'.
8. ZBS RECORDS.md:12 'captured 16:49' vs JSON observed_at 17:21:55Z; state the basis.
9. The packet README and MANIFEST aren't in the target mapping (milestone-1535 carried its receiving note), so the folder won't describe its own binding.
10. Space-stripped prose ('is1ahead,5behind') hurts reading and grep.
INFO: role names and /Volumes paths appear throughout (private repo; noted only). zeoreviewer's review files also live in Council's reviews dir (20 byte-identical copies), so Council's zc-id checks relied on Council-format files only. The reviews-workspace's origin remote is matorclawson/zeocouncil, which is an odd remote for a records workspace; worth fixing.
NOT VERIFIED: Council spot-checks 1/5 and 2/5 'CORRECT' (working-plan.json:187, :189; carried from milestone-1535; no Council record found); the zmsg ids; the 279 #883 file semantics and the five ZBS JSON payloads (hash-only, as the records state).
