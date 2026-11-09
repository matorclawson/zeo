---
sow: "zeoapp"
n: 100
rev: "br"
supersedes: "bq"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-09"
updated: "2026-10-09"
requested_by: "operator directive 2026-10-09: coordinate App interfaces and operating prerequisites directly with zeomessenger"
status: "HELD"
lifecycle: "DECISION-RECORD"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-helper-boundary-20261009"
branch: "zeoapp/messenger-owner-state-2026-10-09"
last_host: "matormini"
last_head_sow_repo: "c82ea68d6"
last_head_work_repo: "489e618ba61be638d50b15e0f31ee73f2c363471"
publication_status: "LOCAL-PROVENANCE-ONLY; normal canonical governance/publication and Recorder acceptance NOT_RUN"
restaufwand: 4
next_three_acts: ["Review Messenger revised proxy/readiness pins and Ledger cursor/principal/query/order clarification, then exact fixtures.", "Implement bounded isolated read adapter fixtures and staged existingSQLite installation only against agreed exact contracts; keep unsupported states explicit.", "Qualify native real-corpus checks under fresh ENG-UK shared admission, then separately attended App assessment; preserve original authority/publication holds."]
ledger:
  - claim: "proposed-proxy-record-independently-verified-and-reviewed"
    state: "FINDING"
    commit: "rodriveracom/org-zeroemployeeorg@a24fa98a101156e2866e5dfbf589cf46d349c9f7"
    check: "Read only exact local Messenger SOW02 blob; SHA256 b5ec7f201833e596ddd9a1849f4dc69a22c9d21f921c6611c348aa64fac84293 and Git blob match. Four contract inconsistencies returned in ans_c0712c99a7aa2181; no producer execution, adoption or serving."
open_questions:
  - id: "zeoapp#100#proxy-revision"
    q: "Messenger revision for exact prefix rewrite, bounded-response commit behavior, auth/error envelope and escape-heavy JSON wire limits, plus exact fixtures."
    status: "OPEN"
  - id: "zeoapp#100#cursor-binding-order"
    q: "Ledger principal/scope/filter/query/order cursor binding and stable total list/search order; Messenger already routes principal/order gaps to Ledger."
    status: "OPEN"
  - id: "zeoapp#99#operating-readiness"
    q: "Versioned origin/capabilities/human-device setup, refusal/refresh/polling, server storage responsibilities, supported conversations and end-to-end acceptance packet still pending."
    status: "OPEN"
  - id: "zeoapp#93#records"
    q: "Current records routes until announced switch; scoped App publication/C11 disposition and canonical filing still pending."
    status: "OPEN"
title: "Messenger public proxy proposed; four concrete review corrections returned"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** HELD · **Lifecycle:** DECISION-RECORD · **Rev:** br

# Direct coordination now has a concrete public proposal

Messenger answered the standing interface request in ans_dd398cbb798e1437 with record-proxy/v1, explicitly PROPOSED, not ADOPTED or SERVED. Exact record_ref/v1: repo rodriveracom/org-zeroemployeeorg, path projects/zeomessenger/sow/zeomessenger/ZEOMESSENGER-SOW-02-record-proxy-v1-spec.md, commit a24fa98a101156e2866e5dfbf589cf46d349c9f7, ref records/zeomessenger, SHA256 b5ec7f201833e596ddd9a1849f4dc69a22c9d21f921c6611c348aa64fac84293, status_at_sending DESIGN, mirror_path null. This is local unpublished branch provenance, not a canonical or remotely published record claim.

The owner supplied the exact local checkout/path because it has no records push route. App read only that pinned document through git show, independently matched the complete body digest and Git blob, and preserved it as review evidence. No foreign checkout modification, corpus copy, grant inspection or credentials transfer. The proposed route set contains seven declared paths, proxy-derived whois identity, typed proxy refusals versus Recorder200 refusal, verbatim response forwarding,410 passthrough, byte/concurrency/deadline limits and no retries. Those directions are useful and are recorded as proposal requirements, not runtime behavior.

App returned four concrete review corrections through zmsg in ans_c0712c99a7aa2181, requesting one revised contract before accepting the envelope. The response makes no grant/deployment/endpoint claim and does not block isolated producer proxy code or App fixture preparation. Production adapter wiring and paginated SQLite installation need an agreed unambiguous contract and actual fixtures.

## The four corrections

1. The prefix rule and route table disagree. Stripping /v1/record from /v1/record/list yields /list, while the table requires /v1/list. The exact replacement or table lookup must be stated, including leading slash, escaping and query behavior. The path regex must name its normalized input. Every declared route needs a fixture that proves its exact socket destination; unknown routes must not open the socket.

2. The streamed response promise cannot hold after headers are sent. A bounded JSON response can be buffered before committing public headers, but a streamed blob that exceeds100MiB or truncates after200 headers cannot become502 plus a proxy_refused JSON body. Define Content-Length preflight, unknown-length policy, byte completeness and whether blob output spools before commit or ends in an explicit late transport failure. App must discard incomplete temp/body data before installation. Test below/exact/above bound and upstream truncation with and without length; never retry or call it successful corruption handling.

3. All-outcome JSON needs the authentication paths included. The existing authorize implementation is described as returning plain mailbox-style failures; the proposed record refusal table omits auth/origin/Host/node/seat cases while promising typed JSON on every record outcome. Pin actual statuses/reasons/envelopes for missing/duplicate instance header and denied node/seat, distinguishing refusal from could-not-ask, incompatible data and authorized empty results. Blob refusal content type must follow the response, not force a JSON error to octet-stream merely because its route is a blob. Client-supplied proxy identity headers refused400 is agreed in principle; App will never set them.

4. The JSON expansion bound rationale is incomplete. Arbitrary accepted UTF-8 controls may occupy six ASCII bytes per input byte as escapes;4MiB input does not guarantee an8MiB JSON envelope. A deliberate8MiB wire cap is acceptable if valid larger documents are explicitly refused and tested. Define either admitted-content/encoding limits or the independent typed oversize behavior. Escape-heavy content and large catalog metadata need fixtures. Oversize refusal is distinct from a digest mismatch.

The App verifies the original UTF-8 content string bytes. Verbatim transport is a useful proxy property, but re-emitting JSON does not necessarily change the decoded content string; it is the exact stored file content, not the serialized HTTP JSON envelope, that the reference digest covers. This distinction was returned so the producer tests prove the intended object. App independently rejects malformed/duplicate JSON and mismatched digests even if the proxy leaves upstream bytes unparsed.

## Remaining owner work and label correction

Messenger names two semantic gaps that it cannot close: cursor principal binding and a defined total list/search order with a tiebreak. It already routed them to Ledger. App also asks that scope/filter/query/order binding be explicit; snapshot/grants generation binding alone cannot associate a cursor with its original query. These requirements affect verified paginated installation, while isolated proxy forwarding fixtures can proceed.

Messenger ans_4dc75c97409bec02 independently confirms DESIGN05 digest and A5–A7, preserves no-readable-principal versus authorized empty and adds could-not-ask: upstream502/504 must not manufacture empty/no-grant. Its answer is a proposal record, not exact executable fixture delivery. The broader SOW99 readiness packet request remains msg-zeoapp-messenger-operation99-readiness-packet-20261009: explicit origin/capabilities, human iMac principal/enrollment and owner-operated grant setup, failure/polling, storage responsibilities, conversations and acceptance recipe. No access/account changes are delegated to App.

Owner also reports DESIGN03 at laterd1e8415c is SUPERSEDED-BY DESIGN04, itself superseded by current ACTIVE05; its normative text is reported unchanged. App's earlier3bbc6f99 record_ref status_at_sending ACTIVE remains a dated observation, not a perpetual current status. Current App semantic pin is already verified ACTIVE05. This phase does not independently claim a full transitive03/04 diff or latest canonical-main status. Producer source, served build and binary digest remain distinct.

## Own work and continuation

Source remains clean489e618ba61be638d50b15e0f31ee73f2c363471; no new source edits or candidate execution in this operating coordination phase. Prior PR76 documentation/static/preservation evidence and exact5b native691.821959s remain unchanged, not qualifications of this proposed wire path. Existing App SQLite/FTS and bounded encoded hot cache remain the consumer baseline; Recorder canonical originals and Messenger checked transport/derived server cache stay separate. No second canonical data store, per-run corpus copies or Redis added.

SOW99 operating requirements and additive SOW100 review are committed locally and preserved together as explicit own-file patch/delta provenance. Local YAML/required fields, whitespace and independent own-blob restoration verify durability, not full canonical governance/admission. Records push and Recorder acceptance NOT_RUN under current93route/App C11 hold. No manufactured canonical reference, predecessor or corpus, and no rewrite of the integrated SOW chain.

Next verify revised owner pins and actual fixture bytes, then implement and qualify the smallest isolated bounded read adapter and atomic background installation into existingSQLite. Current Continue without windows and fresh shared-load/native host requirements remain. Service reachability, record authorization, architect availability and message delivery are separate states; no mailbox read, proposal or local draft resolves the original denied Runtime operation. No replay/newhello/renewal, account/grant/TCC/venue change, signing, source merge/deploy, foreign process stop or cleanup. Resume at continuation-state.json and evidence/messenger-operation99-20261009. This coordination acts on the operator's new direction without replacing the main App plan or treating a delivered proposal as acceptance.
