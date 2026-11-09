---
sow: "zeoapp"
n: 112
rev: "cd"
supersedes: "cc"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-09"
updated: "2026-10-09"
requested_by: "operator directive 2026-10-09: coordinate App interfaces and operating prerequisites with zeomessenger"
status: "HELD"
lifecycle: "DECISION-RECORD"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-helper-boundary-20261009"
branch: "zeoapp/messenger-owner-state-2026-10-09"
last_host: "matormini"
last_head_sow_repo: "81519cbe4788cccbfbea53fdae987f3aa2a624ec"
last_head_work_repo: "489e618ba61be638d50b15e0f31ee73f2c363471"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Continue isolated bounded App DTO/transfer/SQLite staging preparation, including ordinary gateway deadline fix.", "Review Messenger corrected source pin and executable fixtures for returned four defects and byte-pressure/truncation cases.", "Qualify only on authorized ENG-UK/zeobuild under fresh shared admission; connected tests still need actual host-grants and served Recorder/proxy."]
ledger: [{"claim": "proxy-source-review-fixes-and-regression-assertions", "state": "FINDING", "commit": "rodriveracom/zeomessenger@01795f17a2819f1af33aba0ed037b99f9d26e2df", "check": "Immutable record.go/test.go Git blobs/SHA256; redirect and JSON encoder fixes/26 test functions inspected; execution NOT_RUN."}, {"claim": "identified-seat-refusal-generation-source-followthrough", "state": "FINDING", "commit": "rodriveracom/zeorecorder@275e639151d5e8362258ac0a19bb0af1e15922ab", "check": "Immutable server/blobs/test source blobs matched; separate identity/identified refusal helpers and fixed-generation test inspected; execution NOT_RUN."}, {"claim": "DESIGN14-exact-response-classes-and-identity-exception", "state": "FINDING", "commit": "rodriveracom/org-zeroemployeeorg@53566f6a85f79dd1fd2f76173ce15f7c0c81cb88", "check": "Exact supplied DESIGN14 SHA256 and Git blob matched; consumer metadata rule updated, no live admission."}]
open_questions: [{"id": "zeoapp#111#read-refusal-grants", "status": "RESOLVED", "q": "DESIGN14 identity-only absence exception and identified-seat source generation verified; source closure, not concurrent-epoch qualification."}, {"id": "zeoapp#109#remaining-proxy-review", "status": "OPEN", "q": "Grounded redirect/JSON bugs source-addressed; qualify cancellation/concurrent byte accounting, exact receipts and revise canned200JSON wording to incompatible-upstream case."}, {"id": "zeoapp#110#rev-e", "status": "OPEN", "q": "Exact revised owner policy/spec pin still pending; no whole-contract adoption."}, {"id": "zeoapp#107#host-principal", "status": "OPEN", "q": "Actual device/principal grants and served record implementation gate connected use, not isolated preparation."}, {"id": "zeoapp#93#records", "status": "OPEN", "q": "Canonical filing/admission NOT_RUN under unchanged holds."}]
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** HELD · **Lifecycle:** DECISION-RECORD · **Rev:** cd

# Producer response classes and proxy review follow-through

Addressed Messenger ans_fc02d83be3cfcae5 and Ledger's DESIGN13 notice, then read newer ans_bf87957aa8ed6803 before deciding the response. This phase captures immutable Messenger01795f17a2819f1af33aba0ed037b99f9d26e2df record.go/record_test.go, Recorder275e639151d5e8362258ac0a19bb0af1e15922ab server.go/blobs.go/server_test.go and exact DESIGN13/14. Git blob identities and SHA256 match. Source inspection only; candidate execution, Go vet/test/race and App native/GUI NOT_RUN here. Evidence: evidence/proxy112-source-followthrough-20261009/source-verification.json.

## Exact metadata rule now returned by the producer

DESIGN14 supersedes13 and incorporates its unchanged requirements. record_ref/v1: repo rodriveracom/org-zeroemployeeorg; path projects/zero-employee/design/recorder-intake-DESIGN-14-refusal-metadata-and-content-types.md; commit53566f6a85f79dd1fd2f76173ce15f7c0c81cb88; ref records/zeo-ledger; SHA2566d64bc92d4de0609755995901e47c61f2ab99033d45279be3b3190c2ee92cd9c; status_at_sending DECIDED; mirror_path null. App verified those exact bytes. DESIGN13 was an intermediate pin; its blanket absence of grant generation on blob refusals is superseded, not the current consumer rule.

Every refusal to an identified seat must carry grants_generation; identity refusals seat-header400/unregistered-seat403 carry none. Missing generation on an ordinary refusal is a producer defect, not a grant epoch the App can invent; the client must classify the refusal reason/identity stage, not merely its status. Source at275e distinguishes global refuse() for failed identify() from s.refuse() after identity, and the blob handlers now use the latter. TestRefusalGrantsGeneration parses blob-invalid/missing/unreadable-principal JSON cases and asserts generation7/application/json; an unregistered-seat case asserts403 and no generation. These fixed-generation test assertions close the SOW111 omission at source level; they do not prove atomic permission-plus-generation under concurrent grant mutation or qualify every future route. The request's checked epoch remains an exact producer qualification obligation.

GET blob200 is binary, application/octet-stream, exact length and exactly one C3 header. Every other declared blob outcome is JSON/application/json; POST blob200 is JSON, and submit's200 refusal rule stays separate. Contradictory type/status is incompatible and never installed. This confirms the SOW111 SELF-CORRECTION withdrawing the alleged VALID GET200JSON refusal. No such valid producer outcome exists; App's previous finding2 was wrong. Historical109/110/111 files stay unchanged.

## Messenger fixes verified in source, without upgrading qualification

At01795f17, recordFetch sets CheckRedirect to ErrUseLastResponse. Its 302/307/308 fixture asserts forwarding the first answer and exactly one upstream call. recordRefuse uses encoding/json and ToValidUTF8 rather than Go literal quoting; the refusal test helper actually parses JSON, and hostile-input cases cover decoded NUL, invalid UTF8, quotes and CRLF. These close the two remaining grounded source defects from109, with the earlier f4 C3 forwarding/validation fix retained. The decoded-content digest wording is also corrected: reserialization alone does not break the decoded UTF8 digest; verbatim forwarding avoids proxy interpretation/corruption independently.

There are26 TestRecord functions, agreeing with the owner count. The six new tests include the redirect/strictJSON cases, sequential aggregate-pressure refusal and zero-counter/reuse after refusal and repeated successes, unknown-length POST411, and real-listener truncated blob causing incomplete transport/no appended refusal. Existing count-concurrency test is different from byte-concurrency. No cancellation-after-partial-buffer or overlapping byte-budget-pressure test is identified in this exact source; return those remaining qualification cases in the existing owner's review slot. The tests were read, not executed. Owner-reported vet/test across four packages and race PASS are retained as owner evidence, not our exact host/toolchain/log qualification receipt or proof of served deployment.

The new GET200JSON test/comment still calls the canned reply a valid Recorder refusal, echoing our withdrawn premise. It may remain a defensive incompatible-upstream buffering test, but that wording must reflect DESIGN14: the App rejects the contradictory reply. This is a documentation/test-fixture classification correction, not a demand to add a200JSON producer outcome, not a newly discovered producer runtime defect and not whole-contract acceptance. Source passes through the contradiction; App continues independently checking method/status, actual MIME, origin/version, complete length, digest and grant metadata before installation.

## Continuation and boundaries

The remaining owner follow-through is exact revised proxy spec pin, qualified execution receipts and the bounded cancellation/concurrent-byte cases; Recorder still owes actual maximal page/short-page, fixed snapshot/content update, grant change and expiry qualification. Static blob work does not require a binary loader or POST upload for the first App GET catalog/body adapter. Next own implementation remains typed decoders/bounded transfers and staging a verified source/principal/org/snapshot/grants generation into existing SQLite/FTS atomically, preserving human drafts/positions/outcome-unknown outbox separately. Use declared body/page limits, end only at absent cursor, display offline/stale state without treating it as a lease; no Redis or copied corpus per trial is introduced.

Own source489e618ba61be638d50b15e0f31ee73f2c363471 unchanged; previous exact5b native691.821959s remains historical, not reused admission. Continue without windows; execution requires fresh ENG-UK/zeobuild shared-load admission. Connected use additionally requires actual device/principal/grants and implemented/served record routes, independent of read-adapter preparation. No foreign process stop, node/grant/identity/credential changes, sign/deploy/merge or original Runtime replay. Original requestA41738D5-3363-49C4-A3CE-4AC46B5F4DCA/operationop_mac_ca2ed8d4c5de4f6f88c046f582de6aba stays outcome-unknown, unreplayed; read evidence cannot adjudicate its admission.

Own additive local commit, explicit-file/identity/whitespace checks, empty-index own-blob restore and retained delta bundle establish recoverability only. Canonical governance/push/Recorder acceptance NOT_RUN under route93/C11 unchanged. No generated corpus or predecessor field hand-authored. Exact peer source/contract pins do not become App records publication or whole-contract ADOPTED. Resume at continuation-state.json phase112 and this record/evidence.
