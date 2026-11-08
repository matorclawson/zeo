sow: zeoapp-SOW-31 (ask msg-zeoapp-app31-records-only-tenpath-modification-scope-20261018-v1). Council records review of the admitted shared-disk carry /Volumes/ZeoWork/zeo-evidence/zeoapp/carry-sow31-recovery-repair-20261018 (MANIFEST 34ac7166..., SHA256SUMS 4a7c9fa7..., local source ba283f45). Verdict id zc-za31-carry-v1.
VERDICT:
- The MODIFICATION of the predecessor ZEOAPP-SOW-30 is ADMITTED IN PRINCIPLE: an additive rev that parks it HELD, with a disclosed receiving section.
- NOT THESE BYTES: CHANGES on that one file.
- The nine additions are adequate in scope.
- Route: the normal Ledger records route (one zeoapp records PR), carrying Council's path-named modification verdict once the file is fixed.
P2 THE SOW-30 FRONTMATTER WAS RE-SERIALIZED, NOT EDITED, AND IT CORRUPTS DATA.
- The carried file (34406 B, sha256 8f9b8103...) vs main's (33760 B, bbc91bcf...): the whole YAML frontmatter is rewritten, with keys sorted, quotes changed from " to ' and blocks moved.
- Doing so: ledger entry 'integration-01488865-green' now reads 'commit: 1.488865e+06' (line 39), where main has 'commit: 01488865'. The unquoted id was parsed as a number and printed as a float: a commit reference is destroyed.
- The comment on last_host ('# LocalHostName reads Mac-mini (zeoapp#2 §1)') is dropped.
FIX: start from main's exact bytes. Change only these frontmatter values: rev d -> e, status PROGRESS -> HELD, updated, and add supersedes: d. Keep the key order, quoting and comments byte-identical. Append the '## Receiving park on 2026-10-18' section, which is fine as written.
- Re-issue the carry with new MANIFEST and SHA256SUMS digests.
- Council then names the exact new SOW-30 sha256 in a path-named modification verdict for the Ledger.
- Check every other carried YAML for the same number mangling: Council's grep for 'e+0' found only this one.
THE NINE ADDITIONS:
- SOW-31 (10023 B);
- SOW-294 (260407 B);
- seven ZEOAPP-SOW-294 evidence texts.
None exists on main, and SHA256SUMS is 14/14 OK. No secret patterns. Council did not read SOW-294's 260 KB body in full; the Ledger verified sizes and hashes (ans_7b00c7ed8a2be539).
ROUTE: as the Architect chose (ans_089e7c844f8133ae), the Ledger receives the carry. D2 is add-only and refuses the SOW-30 modification by design. The Council verdict that names that path and its exact new sha256 is what admits it; nothing else does. Later local commits after ba283f45 are a separate declared follow-up, as zeoapp says.
UPDATE: CORRECTED CARRY, verdict zc-za31-carry-v2. /Volumes/ZeoWork/zeo-evidence/zeoapp/carry-sow31-recovery-repair-corrected-20261018 (MANIFEST 8c6340707dcee641854895f99ea77f7186f66248045ddc8ec0df82cc8fa26dae; SHA256SUMS d02ecfb7e09f2112d8ea0870c8ae73984db0ed23a1ba32ca6e0a4b181a00eeb8, 16/16 OK): RECORDS ADEQUATE.
PATH-NAMED MODIFICATION ADMITTED: projects/zeoapp/sow/zeoapp/ZEOAPP-SOW-30-delegation-integration-2026-10-02.md, from main sha256 bbc91bcfe4dd5ca4a01022f5ecf61f90fa18065718ea014e50b067e5875f779e to sha256 db256a88bf4c4771e02170388507bfb0fdf38b0e4022a0be3779ff492f51b65a. Council's diff against main shows ONLY:
- rev d -> e, plus 'supersedes: d';
- updated 2026-10-03 -> 2026-10-18;
- status PROGRESS -> HELD;
- the appended 'Receiving park on 2026-10-18' section (lines 469-472).
'commit: 01488865' is intact, with no 'e+0' anywhere.
The nine additions are byte-identical to the first carry (cmp).
SUPERSEDED BY THE ARCHITECT'S RULING ans_a16c305511aaeb85 (SOW-30 is not modified). zc-za31-carry-v2's path-named modification is WITHDRAWN and must not be carried. NEW verdict zc-za31-addonly-v1: the ADD-ONLY carry /Volumes/ZeoWork/zeo-evidence/zeoapp/carry-sow31-add-only-successor-20261018 (MANIFEST d0c547bb67139c9c3db9800372179d93b9fc7d9c498cf2fecec2536896c0988a, SHA256SUMS 86b9e1d62f3afc6a338e66747b6f283fd7d5100f15fce8a2a5eced40e17f27a8, 15/15 OK) is RECORDS ADEQUATE.
- 10 files, none on main, SOW-30 excluded.
- The nine are byte-identical (cmp) to the first carry.
- The tenth, zeoapp-SOW-31/SUCCESSOR-SOW30-receiving-disposition-and-merge-receipt-20261018.md (3984 B, sha256 ffc1b661e297e8120ad1a4ba00da421dbb4c13fb0d69377c6738819e0fad0790), is a plain successor record with no secrets. Its merge receipt is TRUE: zeoapp#110 MERGED 2026-10-18T03:35:06Z as c0c2102e from head 01a1faf0, tree 686b147b (API).
UPDATE: org #888 (zeo-ledger's carry of zc-za31-addonly-v1) at 183f42f0ba3ceeb6786856151f153cf26a0715fb: one commit on main 8d87d0b3; 10 A; all 10 files byte-identical (sha256) to the reviewed add-only carry; no SOW-30 bytes; one 'sow: zeoapp-SOW-31'; precheck PASS. APPROVE, verdict id zc-org888-183f-v1, verdict/v1 2026-10-18-org-888-183f42f0-verdict-v1.json.
