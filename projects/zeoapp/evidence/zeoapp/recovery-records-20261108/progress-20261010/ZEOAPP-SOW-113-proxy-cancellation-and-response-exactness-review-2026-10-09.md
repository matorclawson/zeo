---
sow: "zeoapp"
n: 113
rev: "ce"
supersedes: "cd"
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
last_head_sow_repo: "ec27d4b4eb1867113e7318041975a9bc6060a7d3"
last_head_work_repo: "489e618ba61be638d50b15e0f31ee73f2c363471"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Continue isolated App DTO/transfer/SQLite staging preparation and ordinary gateway deadline fix.", "Review exact owner cancellation precondition/MIME/metadata-fixture correction and revised spec pin; keep source/owner tests distinct.", "Execute only in fresh admitted ENG-UK/zeobuild lane; connected use additionally needs actual principal/grants and served routes."]
ledger: [{"claim": "proxy-response-class-overlap-and-cancellation-source-review", "state": "FINDING", "commit": "rodriveracom/zeomessenger@f70a72f987547847d9bda445ed24876af953a25d", "check": "Exact record.go/test.go Git blob/SHA256 matched;29 function count; method/status refusal, overlapping-byte assertions and three narrow proof/validation gaps statically reviewed; candidate execution NOT_RUN."}]
open_questions: [{"id": "zeoapp#109#remaining-proxy-review", "status": "OPEN", "q": "Exact f70 source coverage returned: establish reservation before cancellation, exact MIME not prefixes, top-level generation in producer-model fixture; no production leak claim."}, {"id": "zeoapp#110#rev-e", "status": "OPEN", "q": "Owner exact revised spec pin still owed; test environment reported, no captured logs; future planned qualification capture only."}, {"id": "zeoapp#107#host-principal", "status": "OPEN", "q": "Actual device/principal grants and served routes gate connected use, not isolated preparation."}, {"id": "zeoapp#93#records", "status": "OPEN", "q": "Canonical filing/admission NOT_RUN under unchanged holds."}]
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** HELD · **Lifecycle:** DECISION-RECORD · **Rev:** ce

# Exact follow-through on cancellation, shared bytes and response classes

Read both new addressed replies ans_38bee117a8421868 and ans_7c2d56611e5e5407 before acting. Independently captured immutable Messenger PR14 source f70a72f987547847d9bda445ed24876af953a25d record.go/record_test.go and matched Git blobs/SHA256. Evidence: evidence/proxy113-cancellation-review-20261009. This is static source review, not candidate execution. No App build, GUI, service mutation, binary installation or grant/credential/account change.

## What the exact source now establishes

GET blob200 selects the binary route by method/status and rejects JSON/text instead of forwarding a contradictory reply. Non200 blob replies take bounded buffering; non-JSON declared types on other replies are refused. The fixture now explicitly identifies the canned GET200JSON as incompatible upstream and preserves our withdrawn premise in its comment. SOW111 correction stands: we had incorrectly generalized submit200JSON refusal semantics; it was not a valid-producer bug. C3 required/forwarding validation, no upstream redirects and real refusal JSON encoding remain. This removes the SOW112 outdated-comment concern; source disposition is separate from whole-contract adoption and served qualification.

There are29 TestRecord functions. New TestRecordBudgetSurvivesCancellationAndOverlap launches six overlapping reads against a256KiB aggregate ceiling while count limit8 excludes request-count pressure as the intended reason. It samples reserved bytes, requires nonzero peak, releases parked writers, checks all six status outcomes are200/503, at least one of each, then checks zero outstanding bytes. Its existing earlier sequential test checks release/reuse after ordinary success and pressure refusal. The overlapping assertions are substantive source coverage of byte pressure and final accounting; they do NOT assert peak equals the ceiling. The owner reports observing262144/262144 in four runs, retained as their report rather than a stronger source assertion. The harness now mutex-guards shared observed-request writes and reads.

## Three bounded exactness follow-throughs

1. **Cancellation setup can pass without a partial reservation.** In the cancellation half, the stub closes started after its Write/Flush; the test cancels immediately after receiving that signal. That establishes producer emission, not that recordFetch has returned or readBounded reserved bytes. Transport scheduling can cancel before any budget acquisition and still finish with zero. Require a bounded wait/assertion for positive reservation, preferably the blocked partial-read reservation, before cancelling; then assert terminal completion, zero reservation and a subsequent successful reuse. This is a fixture proof gap, not a demonstrated production leak. The overlap half does observe budget state; that does not strengthen the preceding cancellation half.

2. **MIME prefix checks are not type validation.** streamBlob uses strings.HasPrefix(ct,"application/octet-stream"); bufferJSON uses a nonempty HasPrefix(ct,"application/json") check. Thus application/octet-stream-junk and application/jsonjunk pass, though DESIGN14 names concrete types. A known producer uses exact declarations, but the proxy expressly refuses incompatible producers and these checks don't establish that promise. Parse media types and compare the exact permitted type, or enforce the pinned exact declaration, with a stated parameter policy; add prefix-lookalike cases. Keep the App's independent strict validation before install. No request to reinterpret body JSON or widen authority.

3. **The canned identified-seat refusal uses the wrong field shape.** TestRecordDesign14RefusalMetadataAndContentTypes builds {refused:{reasons:["blob-not-found"],grants_generation:7}}. Recorder275e server.go actually emits {refused:{reasons:[...]},grants_generation:7}, and DESIGN14 requires that producer metadata. Verbatim forwarding of any canned bytes is still a proxy transport test, but this fixture's claim to model the actual E1 reply is inaccurate. Move the field to top level, retain byte equality and parse/assert that exact field in the fixture. Proxy_refused is a separate origin/envelope and legitimately supplies no invented Recorder epoch, including transport failure after a proxy caller was known; do not confuse it with a generation-bearing Recorder refusal or assume every proxy refusal occurred before identity.

These are returned together in the existing consumer review slot; no duplicate council question and no foreign edits. Recorder snapshot/envelope/grant-mutation/expiry qualification remains its own obligation. This review does not claim a new production runtime failure or demand a valid GET200JSON refusal.

## Exact test provenance and continuation

Owner reports matormini/macOS26.6.2/arm64/go1.27.0, go vet ./..., go test -count=1 ./..., go test -count=1 -race ./..., and go test -count=1 -race -run 'TestRecord|TestMailbox' ./cmd/zmsgd/. They report all four packages PASS, race clean, overlap four runs; explicitly no captured log/digest exists. Store that limitation rather than retrofitting a receipt or presenting App-independent execution. Any next planned owner qualification should capture immutable source/toolchain/commands/results and a log digest; no immediate repeat of expensive testing just for a retroactive digest is requested. Exact rev-e spec pin still owed by owner. No merged/installed/live claim follows from pushed source or owner tests.

Own App source489 remains unchanged; next own step is isolated typed GET decoder/bounded transfer/SQLite staging with full source/principal/org/snapshot/grants keys and atomic install, preserving human drafts/positions and original outcome-unknown outbox independently. Body/page actual bounds, absent-cursor completion and visibly stale offline reading without a lease stay enforced. No Redis or corpus/WAL copies per experiment. Actual host/principal grants and served record routes gate connected use, not isolated preparation. Native execution only fresh admitted ENG-UK/zeobuild two-worker lane; continue without windows. Historical exact5b691.821959s native receipt stays historical. Original Runtime requestA41738D5/operationop_mac_ca2ed8d4c5de4f6f88c046f582de6aba is not replayed or adjudicated by these reads.

Own additive local commit/explicit-file identity/whitespace checks, independent empty-index own-blob restore and retained incremental bundle establish recoverability. Canonical governance/publication/push/Recorder acceptance NOT_RUN under route93/C11; no generated corpus/predecessor fields or invented canonical record_ref. Previous records/seals immutable. Resume continuation-state.json phase113 and this exact source evidence.
