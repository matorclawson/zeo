sow: zeo-rt-SOW-715 (msg-zeo-ledger-zl-pr944-head). Council exact-head records review of rodriveracom/org-zeroemployeeorg#944 at bf4a46f4637221c5f2b3ec7897fa985105206b4c, carrying zc-zl-issuer-ev-v1 under the shape zc-zl-issuer-ev-shape-v1. Verdict id zc-org944-bf4a-v1.
CHECKED by Council itself:
- OPEN, not a draft; base main; parent = gold main ec335568 (#940 merged); 1 commit carrying 'sow: zeo-rt-SOW-715'; 78 files = 77 ADDED + 1 MODIFIED.
- The 77 added (path, blob) pairs equal git hash-object of Council's own extraction of the INDEX-v2 (0e8bcc2e) archives, for every ISSUER_EVIDENCE_COUNCIL member except the cast85 packet (77/77). No SOW_RECORD path is included, and none of cast85's 4 evidence paths.
- PATH-NAMED MODIFICATION, projects/zero-employee/evidence/zeo-rt-ledger/delegation-20261018/SHA256SUMS:
  - the base bytes are the merged-940 file (sha256 f38e9c38..., 26 lines);
  - the head file has 103 lines;
  - the diff has 0 removed or changed lines and 77 added;
  - every line matches '^[0-9a-f]{64}  <relative path>$'; no CR; one final LF; no duplicate paths;
  - the 77 added lines, sorted, equal the INDEX-v2 digests and relative paths of the same 77 members.
- The body names zc-zl-issuer-ev-v1 and lists the 6 originals absent from gold (zeoconnect-seat-17, zeomessenger-28, zeroemployee-179, pomar-87, zeoapp-33, profrod-341).
- Lane precheck RESULT PASS.
VERDICT: RECORDS-APPROVE: the 77 added evidence paths, plus the SHA256SUMS modification limited to the 77 appended lines. cast85 stays HELD (C5). C3 (zeoapp-32 is flagged to zeoreviewer) is unaffected.
