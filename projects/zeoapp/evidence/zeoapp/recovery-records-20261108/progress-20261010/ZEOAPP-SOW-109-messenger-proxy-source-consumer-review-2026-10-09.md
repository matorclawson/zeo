---
sow: "zeoapp"
n: 109
rev: "ca"
supersedes: "bz"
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
last_head_sow_repo: "367e2346a960e60cac5ca1f15b2da2a4b9162a4b"
last_head_work_repo: "489e618ba61be638d50b15e0f31ee73f2c363471"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Continue isolated bounded App DTO/transfer/SQLite staging preparation, including ordinary gateway deadline fix.", "Review Messenger corrected source pin and executable fixtures for returned four defects and byte-pressure/truncation cases.", "Qualify only on authorized ENG-UK/zeobuild under fresh shared admission; connected tests still need actual host-grants and served Recorder/proxy."]
ledger: [{"claim": "messenger-pr14-static-consumer-review-findings", "state": "FINDING", "commit": "rodriveracom/zeomessenger@957afb8e8c211769b9bb1683c58cee97900f9444", "check": "Captured four exact source blobs and SHA256; reviewed record.go plus all20 record_test functions and installed Go1.27 primary-source redirect/quoting rules. Findings are static source paths and coverage omissions, not App-executed regression/native proof."}]
open_questions: [{"id": "zeoapp#109#proxy-review", "status": "OPEN", "q": "Messenger source drops C3 header, streams200 JSON, follows upstream redirects and quotes variable JSON details with Go escapes; correction plus producer regressions requested."}, {"id": "zeoapp#105#executable-fixtures", "status": "OPEN", "q": "Owner reports20PASS, App independently inspected source only; aggregate-pressure/release, truncatedblob and200JSON coverage absent. Corrected exact native/fixture receipts still required."}, {"id": "zeoapp#107#host-principal", "status": "OPEN", "q": "Actual device/principal admission plus Recorder grants gate connected trial; no borrowing."}, {"id": "zeoapp#93#records", "status": "OPEN", "q": "Existing route/C11 holds; canonical admission/publication/Recorder acceptance NOT_RUN."}]
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** HELD · **Lifecycle:** DECISION-RECORD · **Rev:** ca

# Messenger implementation reviewed before consumer qualification

Messenger's addressed handoff reports PR14, branch zeomessenger/record-proxy, exact957afb8e8c211769b9bb1683c58cee97900f9444, twenty fixtures/all-four-package go test/vet PASS. App independently read and captured record.go, record_test.go, main.go and main_test.go from that immutable commit; exact Git blob and SHA256 match each. No foreign checkout mutation, candidate execution, test run, artifact installation or live record call occurs here. Owner-reported PASS is kept separate from App static source findings and native/connected qualification. The owner says not merged or served and the Recorder socket does not exist yet; that is an owner serving report, not a new independent endpoint probe.

Evidence is evidence/messenger-proxy109-review-20261009, including source-verification.json with the20 exact test names. The existing limited consumer envelope/no-spool agreement still governs isolated preparation, not acceptance of this particular implementation. Source code now exists; future fixtures are no longer merely unwritten proposals, but its passing claims alone do not close the consumer proof obligations.

## Four static source findings returned to the owner

1. **DESIGN12 C3 grant generation is dropped.** record.go:444 writeForwarded copies Content-Type, generated Content-Length and the two proxy-owned headers only; X-Zeo-Grants-Generation does not occur anywhere in the candidate. A successful raw blob loses the Recorder's grant epoch. Return a deliberate response-header allowlist including exactly the defined C3 header, plus byte-exact forwarding and ambiguity handling tests. Current JSON-only first App slice can still be prepared, but future binary cache promotion cannot infer authorization from absent metadata.

2. **HTTP200 JSON refusal is not whole-response buffered.** record.go:413 only status!=200 chooses bufferJSON; every200 on the blob route is streamed, irrespective of Content-Type. A200 application/json refusal therefore bypasses JSON complete-before-headers, per-response/aggregate buffering policy and typed pre-header short-body failure. Test14 at record_test.go:360 covers404JSON, not the200 refusal explicitly required in the consumer matrix. Route status and Content-Type independently: JSON refusal must use bounded buffering at its actual200 status/origin, while actual binary uses required-length streaming. App likewise never installs a JSON refusal as a blob.

3. **The upstream client follows redirects.** record.go:360 creates http.Client with Transport and Timeout but no CheckRedirect. Installed Go1.27 client.go:65–79 documents and implements default following, up to10requests. A Recorder302/307 can therefore cause another socket request and return the later status/body rather than the first Recorder answer. This differs from the public ServeMux path-cleaning307 erratum: it is an extra upstream request inside the proxy, potentially to an undeclared route. Disable redirect following (return original response using ErrUseLastResponse or a pinned explicit refusal) and add a real stub-socket redirect/count fixture proving one request only. No live redirect/replay is executed here. Public App transfer remains no-redirect.

4. **Proxy-authored JSON uses Go string quoting for request-derived details.** record.go:117 uses fmt %q, whose contract is Go literal escaping, not JSON; the comment says strings contain no input, but record.go:236 embeds the decoded duplicate-query key. /v1/record/list?%00=a&%00=b is a concrete static path to a NUL-bearing detail; strconv/quote.go uses a \x00 escape for NUL, which is invalid JSON. Use encoding/json for the typed envelope or otherwise prove strict JSON escaping, and actually parse refusal bodies in tests. refusal() at record_test.go:78 checks substrings, not JSON validity, so it can accept such a malformed payload. Include control/invalid-UTF8 decoded key/detail fixtures without letting request metadata enter logs unchecked. This is a code/stdlib-grounded finding, not an executed candidate reproducer.

These are implementation/coverage returns to Messenger's existing lane, not permission to patch its checkout, merge/install or redesign Recorder. Preserve status/origin/body distinctions and fail closed on incompatible responses. Do not promote a response-too-large, malformed transport or incompatible envelope to an authorized empty page, corruption verdict or grant loss.

## Additional executable coverage remains

The20functions include mapping, identity/scope refusals, headers, byte-verbatim bodies, exact JSON cap, short JSON, blob declared length/cap,404JSON/binary, request bounds, count pressure and mocked snapshot success/expiry. They do not exercise maxRecordBytes/recordBytes aggregate-pressure refusal or recovery to zero after success/failure/cancellation, nor a truncated blob after headers. They do not include the200JSON blob refusal, upstream redirect no-second-request, C3 grant header, or a declared411 unknown-length POST test. Request these regressions with the corrected source pin and exact producer-host/toolchain receipts. The proxy's stubbed content-update/410 tests prove forwarding only; real Recorder generation/snapshot/grant semantics and DESIGN12 maximal wrapper/forced-short-page totality remain Recorder-owned qualification.

## The reported errata and App follow-through

Public ServeMux path cleaning can answer307 before authorization/proxy typed refusal; independently inspected installed Go1.27 server.go supports that boundary. App builds only declared canonical paths, rejects redirects without following, and cannot require a typed JSON envelope from an unserved/invalid-route mux response. Explicit411 for a POST lacking declared length and the request-header allowlist Content-Type/Idempotency-Key/Accept concern excluded App writes; no submit/upload is added. They do not remove whole-response buffering, no hidden second upstream request, exact origin or binary-grant obligations. Await owner rev-e exact pin rather than calling the implementation errata an already verified spec.

Current Recorder semantics remain DESIGN12 metadata re-pin deb881d4/SHA7f50e7a1, equivalent existing contract bytes to b7e9eb0a. Page<=1MiB actual serialization, cursor<=512encoded, readableorg/snapshots<=32, body<=8MiB, coherent fixed snapshot>=1hour, per-request grants, short continuation and C3 stand. Messenger readiness packet is delivered; actual host/principal/grants and installed proxy/Recorder are still connected prerequisites. Conversation pagination/typed mailbox/TLS/watch/human effects do not hold isolated preparation. Existing App gateway30s ordinary deadline still needs >server60s in its next source change.

Own SOW109 is additive local provenance, explicit-path commit/whitespace/identity checks, own-blob independent restoration and retained delta bundle. Canonical governance/publication, records push and Recorder acceptance NOT_RUN under effective route/C11 holds. Prior immutable seals and source489 unchanged, historical exact5b native691.821959s not relabeled. No native/candidate/GUI execution, foreign service stop, database/corpus copies, Redis, spooling, account/grant/TCC/key/sign/venue/deploy/merge or original Runtime operation replay. Continue without windows; actual App tests require fresh ENG-UK-0006/zeobuild load admission. Resume with this review evidence and continuation-state.json, continuing own isolated implementation preparation while Messenger corrects its source.
