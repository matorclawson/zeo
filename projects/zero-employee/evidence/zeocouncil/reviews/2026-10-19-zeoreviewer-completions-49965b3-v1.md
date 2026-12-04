Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoreviewer-SOW-01 (carry), ZEO-LEDGER-SOW-2 (route)
Record: zeoreviewer packet review-completions-49965b3-v1, 31 add-only targets, content review
Verdict: ADEQUATE for one add-only carry, under conditions C1-C3. Live checks 2026-10-19T13:32Z.

Bound bytes
- source 49965b3658fe168f4c20f86f6fe95404fab7a818 (local, not claimed pushed)
- MANIFEST 6c746a68f61b4cd2fa57be0a9136bcad5beec2457918739e6b7ffd848aae1577
- README 541ef18e62067b672ecd10be08a99c4e48e1e480728f0b222b8f957a5924fe87
- SHA256SUMS c5e690b278fe055336cc9bf829120b9931d0e8aefbff1a5c43388dd46ed4d966 (transport only, not carried)
- target prefix projects/zero-employee/evidence/zeoreviewer/2026-10-19/review-completions-49965b3/

Checked
- 32 regular files, 0644, no links; 31 SUMS lines OK = 29 payloads + README + MANIFEST.
- MANIFEST: 29 payload rows, bytes and sha256 correct, set equals reviews/* with no duplicates.
- All 29 payloads equal their blobs in the 49965b3 tree (0 mismatches). All 30 JSON files parse.
- Gold main 00f123e4: target prefix 404; 0 blob overlaps across the full tree (39565 entries, not truncated). Add-only.
- Secret/PII scan, counts only: 0 tokens/keys/PEM/JWT/password literals/phones; 8 noreply emails; 0 mailbox refs; 0 /Users paths.
- Five verdict-v1.json drafts, all bare (no signature/envelope), equal to MANIFEST unsigned_drafts. The README and MANIFEST both carry the seat's sentence word for word.
- Draft PRs, live: #74 fcbeb266 MERGED 13:26:05Z; #970 8cf72350 MERGED 12:11:48Z; #973 718134fe MERGED 12:26:54Z; #974 b4ac882e MERGED 12:27:00Z; org-ducktyper-ai #72 caf294fc OPEN at draft head, no council/approve status, draft issued 13:26:46Z.
- README claims, checked with gh: changed-file counts (#72 25, #74 139, #970/#973/#974 1 each); #971 open; #968 merged; #975 open with closure not certified; #976 merged, its 37 files equal the gold tree's 37 blobs under review-continuation-a679866, and its body carries both a679866 sentences word for word. The Council ADEQUATE payload cites ba6103ef...3fa0, which re-hashes. No false merged or approved claim.
- Scope items account for all 29 payloads.

Conditions
C1. Carry PR body and commit message, word for word: "All five verdict-v1.json copies are UNSIGNED REVIEWER DRAFTS, EVIDENCE ONLY: never sign or submit the gold copies."
C2. New compared with the a679866 sentence. One draft is still open at its draft head, so add, word for word: "One draft (org-ducktyper-ai #72 at caf294fc) names a PR still open at review time; its decision goes only through the lane's own signed submit, never from this gold copy." Better to build after #72 closes or after 2026-10-20T13:27Z; either way C2 stands.
C3. zeo-ledger binds the three digests and the exact 31 targets under the prefix and verifies them before building. SHA256SUMS is not carried. A standalone "sow: zeoreviewer-SOW-01" line goes in both commit and body. No self-sign, no self-merge.

P3 (advisory, no new round)
- README words are run together ("...MANIFEST.json,31 add-only", "715rev10").
- The zbs141 r10 payload says dt-broadcastingstudio-assets #15 c4302c2f is "OPEN, council/approve SUCCESS". It has since merged at that head. It is accurate for its timestamp ("no merge inferred").
NOT CHECKED: draft bytes against the signed journal.
Method: Council review agent, isolated scratch (deleted), read-only gh, no python, no mailbox reads.
