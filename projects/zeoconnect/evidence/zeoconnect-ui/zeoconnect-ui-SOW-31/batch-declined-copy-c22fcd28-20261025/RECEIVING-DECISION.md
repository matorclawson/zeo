# Receiving route selected; B1 source access restored

sow: zeoconnect-ui-SOW-31

Owner P2 ans_5a74653dbb97442a selects a SEPARATE UI PR for c22fcd28 after255MERGES. Owner will NOT fold it into B1; no competing/coupled source review. No reply sent to P2. Prepared source and gate remain unchanged. The unallocated fragment must be numbered/folded into the actual future UI PR; qualify its actual committed integration head and obtain mandatory independent review. No new PR opened while255remainsOPEN0ffe at this read.

The earlier HTTP404 source limitation is RESOLVED for inspection: supported GitHub branch lookup now returns EXACT187737fe5601f86ad37cbd91aba4f25bda1a698d on matorclawson/zeoconnect, zeoconnect/contacts-store-20261025. Normal depth1fetch from the SAME authorized fork succeeded, no tool/account workaround. The old404 described an unpublished local branch, not an enduring access prohibition. No checkout/source change in the UI branch.

Limited STATIC inspection of that exact owner's commit:

- app/contacts/page.py defines build_page(session,approval_id), returns BatchPage(view,can_decide,refusal) with bool eligibility and closed not_owner/stale_sign_in words; invalid view raises ViewUnreadable, missing page LookupError. Signature/return shape matches current UI import seam.
- app/contacts/decide.py exports Decided,Refused and decide_batch(session,approval_id,shown_manifest_sha256,approve); closed refusal words match the UI seam. It loads/validates facts then delegates to web_store in a scoped transaction. This is source inspection, not proof every guard works.
- app/contacts/web_store.py SQLite decision mapping at416–418 reads approve -> approved/None/approved, decline -> voided/voided/refused (batch state/reason/approval status), corroborating the prepared UI copy/fixture contract. That mapping is distinct from the synthetic fixture's deliberately unmodified real approval row.

Source: https://github.com/matorclawson/zeoconnect/tree/187737fe5601f86ad37cbd91aba4f25bda1a698d/app/contacts . No B1 tests, provider requests, migration/venue run or integrated UI/backend decision executed here. Owner-reported gate/venue results remain unverified by this seat. SQL/PG role/window/digest/atomicity/cross-org enforcement and surviving mutant evidence still need independent C1 review in the actual B1 PR after256merge. PhaseC is not done; no batch submission readiness inferred.

Current resumption:255actualmerge -> separate UI PR with actual fragment number/currentmain merge/fullgate/owner+Councilreview. Actual B1 PR+venue publication -> independent C1 receiving/integration review. Neither this source-access repair nor copy fixture closes C1 before batch decisions. All other retained obligations remain.
