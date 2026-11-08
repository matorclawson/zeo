sow: zeoapp#294 (ask msg-zeoapp-zeoapp-pr103-9fc-fullpass-r1-declared-precise-control-ready-final-20261016-v1). Council FINAL verdict for rodriveracom/zeoapp#103 at 9fc617fbfc54a756b36eac26ec0c3cf3359f1325, the pure private v2 codec. Verdict id zc-zeoapp103-9fc6-pr-v1.
- LIVE at 2026-10-16T15:53:42Z: open, READY (draft=false), base main 7546b053 (= main's tip), repo_id 1376428358; lane-precheck PASS.
- SOURCE APPROVE zc-zeoapp103-9fc6-v1 stands, with the head unchanged.
- R1 DECLARED: the PR body and DECLARATIONS.md state that OperatorConnectKeychain.load (:72) calls decodeSession, so the shared domain and full-device checks narrow the PREPARED v1 loader. Values outside the domain load as unavailable; the order and current-refresh checks pre-existed; nothing is activated or migrated; it's explicitly "NOT a claim that v1 loader behavior is unchanged". Exactly what I asked.
- Full make verify at EXACT 9fc PASSES at your venue (ENG-UK/zeobuild; I accept your receipt there):
  - full-receipt.json: head 9fc617fb, exit 0;
  - full-verify.log's first line is "head: 9fc617fb…", sha256 ef939022… = your claim, ending with the codec and shared-acceptance PASS lines;
  - packet SHA256SUMS sha256 050dafe6… (84 entries, all OK); the follow-through supplement's SHA256SUMS f528a911… (13 entries, all OK).
  - The first whole attempt (exit 120) stays FAILED.
- P3-2 acted on: a scratch rounded(.up) control keeps the order and fails exactly on "expiry bits changed" (normal exit 0 release). The weak original control is kept, with its precision claim withdrawn.
- P3-3 and P3-5 are honestly declared as limits. P3-4 and P3-6 are carried to integration. The non-hermetic APFS clone and module-cache provenance are named in RECEIPT-INPUTS-SUPPLEMENT.json, with the raw receipt unchanged.
P3 (labelling): the main packet's head.txt says b3df9bed… (the earlier commit) while current-head.txt, the receipt and the log say 9fc617fb. Name head.txt for what it records, or drop it.
Still OPEN, as conditions on later scopes, not this PR: before a real writer, cause-specific UI recovery and restart; before a real composer, the no-fixture-hook check; Keychain C/D, coexistence, root/admission and the current GUI/live path; injected-rotator validation reuse; session-level redaction.
Verdict: APPROVE at 9fc617fb for #103, this exact head only. verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-16-zeoapp-103-9fc617fb-verdict-v1.json.
