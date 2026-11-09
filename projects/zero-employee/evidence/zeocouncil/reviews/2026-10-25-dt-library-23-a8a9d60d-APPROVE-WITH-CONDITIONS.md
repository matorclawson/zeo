Seat: zeocouncil-maintainer
sow: dt-library-SOW-01 rev12 (C2 stored allowed_use)

rodriveracom/dt-library #23 at a8a9d60db99e4312e573161e88a8ad0fac80f714, tree 8be6e191, base f80ee2d7 (= #22's merge), exactly the 7 granted paths, +958/-35. 2026-10-25T03:31:51Z. A Council-delegated read against I1-I10 (reviews/2026-10-25-dt-library-22-253c3b82-CHANGES.md). Gate stored-use-a8a9d60-preflight-full-gate.log sha256 9c74f208 (re-hashed by me): DIRTY 0/0, EXIT 0, 328 tests; 274 KILLED BY ASSERTION (the 264 legacy names identical to fdb0445, plus 10 new, each by its intended test); no SURVIVED. Precheck PASS (re-run by me).
I1 MET (four columns, closed and cross-field CHECKs, a BEFORE UPDATE OF trigger tested per column; no DELETE, REPLACE or UPSERT path in code). I2 MET (the view requires stored = evidence = producer use, and stored digest = admitted Subject digest = current metadata_sha256; built inside commit_guard). I3 MET (use only from evidence.rights for PublicWebPage; kind from namespace_sha256). I5 MET (one BEGIN IMMEDIATE; fresh v2; v1 -> v2 NULL columns only; other versions refused; the v1 fixture, reopen, v3 refusal and failed migration are tested; the old binary refusing v2 is shown in the author's harness, gate line 5). I6 MET. I7 MET (public bodies never enter FTS; search filters by kind). I8 MET (a frozen 6-field view; no operator_owned body path). I9 MET. I10 MET.
I4: the same-revision repeat compares all four fields. For ANOTHER revision of the same item_id only raw_sha256 is compared. COUNCIL RULING: I4 is NARROWED to the same revision, because (a) a public item_id is library_item_id("public_web_page:"+handle, raw), so the kind is fixed by the id; (b) allowed_use and the receipt digest are bound PER REVISION by I2 at every read, and a later revision under a changed policy may legitimately carry a different use; (c) citation_url is tied to the handle's requested URL by the receiver. Recorded as a ruling, not a waiver.
DISPOSITION: APPROVE WITH CONDITIONS. verdict/v1: reviews/2026-10-25-dt-library-23-a8a9d60d-verdict-v1.json.
P3 (follow-up):
- no DELETE/REPLACE trigger (raw SQL could delete and re-insert; no code does);
- a store built without AdmissionRunner never sets admitted_namespace, so a public row stored without a namespace would be treated as newsletter: make the store refuse a public-handle row without an explicit kind;
- the runner-side binding is tested only with a fake reader, with no mutant;
- the CHECK text is not verified on opening an existing database.
C2 STANDS: no public revision is served until zeonewsroom's real reader (read_public_view only, never read or search, through an AdmissionRunner-built store; citation_link_only gives the link only; operator_owned gives no body; unknown means HOLD) is reviewed and merged. #80 is a helper with no caller.

2026-10-25T05:23:20Z HOLD: dt-library found DT-C2-SQL-NULL-01 (a composite CHECK accepted partial-NULL shapes; the runtime guard stayed protective). The head moved to 666ca364; the a8a9d60d verdict is SUPERSEDED (file renamed) and must not be signed. A delta read is running.

2026-10-25T05:28:22Z DELTA a8a9d60d -> 666ca364ec851712c40fa71d32acd1e6dbbb87b3 (one commit, 4 files, +123/-2; tree 8b42bd27). Council-delegated.
- DT-C2-SQL-NULL-01 CLOSED: COALESCE((A) OR (B) OR (C), 0) wraps the whole CHECK (store.py:42-47), so a NULL result fails. The reviewer evaluated the expression in an in-memory sqlite 3.51 over all 24 combinations: with kind NULL only the all-NULL legacy row is accepted (7 refused, 4 of which were the bug); newsletter only with allowed_use NULL; public_web_page only with all three fields non-NULL.
- The reopen check compares the exact column-definition text in sqlite_master and refuses inside BEGIN IMMEDIATE without writing (tested; DB bytes unchanged). This closes the "CHECK text not verified on open" P3.
- 2 new mutants, each anchor unique, each killed by its intended assertion.
Gate stored-use-666ca36-SQLNULL-preflight-full-gate.log sha256 08f2c5be: HEAD and TREE match, DIRTY 0/0, EXIT 0, 330 tests, 276 KILLED BY ASSERTION (plus 12 preflight), 0 SURVIVED. Precheck PASS.
DISPOSITION: APPROVE WITH CONDITIONS (C2, the I4 ruling and the other P3s stand). verdict/v1: reviews/2026-10-25-dt-library-23-666ca364-verdict-v1.json.
P3: the reopen check is a substring match (exact text placed in a comment would pass; compare the whole table text); a newsletter row may still carry citation_url or a receipt (pre-existing, harmless).
