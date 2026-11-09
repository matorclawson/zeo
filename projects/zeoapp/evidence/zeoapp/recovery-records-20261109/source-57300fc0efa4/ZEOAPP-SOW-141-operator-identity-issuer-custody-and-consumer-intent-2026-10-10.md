---
sow: "zeoapp"
n: 141
rev: "dg"
supersedes: "df"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-10"
updated: "2026-10-10"
requested_by: "operator direction relayed by Messenger 2026-10-10: App operator identity issuance; msg-zeomessenger-operator-token-minting-consequences"
status: "HELD"
lifecycle: "DECISION-RECORD"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-terminal-authority-review-20261010"
branch: "zeoapp/actor-terminal-authority-review-2026-10-10"
last_host: "matormini"
last_head_sow_repo: "62184e721f8f673731d37f041e125ae996982db4"
last_head_work_repo: "760effbf10775450354b994b1d1409e843e00b4b"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Answer Messenger custody/token/principal/export questions with current facts and bounded design preferences.", "Route exact operator issuer and isolated principal allocation through Architect before implementation or provisioning.", "Continue supported records preparation and terminal/actor prerequisites; consume owner pins when available."]
ledger: [{"claim": "Operator-facing identity goal recorded; issuer custody and wire not adopted", "state": "HELD", "check": "Messenger direction preserved; no Messenger key or isolated UID allocated; existing Runtime opaque-grant adapter separate; no minting, node change or live operator act."}]
open_questions: [{"id": "zeoapp#141#issuer-owner", "status": "OPEN", "q": "Operator issuer owner and actual isolated principal host/UID enrollment must be allocated; no shared rodbot/zeobuild key."}, {"id": "zeoapp#141#token-contract", "status": "OPEN", "q": "Joint exact token/node contract, schema/expiry/revocation/key ownership/replay and fixtures/source qualification pending."}, {"id": "zeoapp#140#export-pin", "status": "OPEN", "q": "Exact bounded export contract/source/fixtures/serving pending."}, {"id": "zeoapp#138#hook-owner", "status": "OPEN", "q": "Records preparation implementation/qualification/selection pending; RTack is not PASS."}, {"id": "zeoapp#126#GUI", "status": "OPEN", "q": "Current attended terminal/Metal check pending."}, {"id": "zeoapp#123#actor-contract", "status": "OPEN", "q": "Council item10 actor authority owner and adopted contract pending."}]
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** HELD · **Lifecycle:** DECISION-RECORD · **Rev:** dg

# Operator identity through App: consumer intent and unresolved issuer custody

Messenger msg-zeomessenger-operator-token-minting-consequences relays Rod's exact direction “zeoapp must mint the token for the id of the operator, the operator should interface through zeoapp”. This is a new owner report of operator intent after SOW140, not an already adopted identity contract or permission to edit nodes, provision keys, migrate accounts or act as operator from the development seat. Preserve SOW140 as history and advance the design here.

App accepts the product goal: Rod interfaces through App as the operator, rather than a zeoapp development seat carrying his instruction as a claimed body. Existing authenticated authority must distinguish those paths. A UI-triggered issuance workflow must not let every copy of App self-assert a trusted operator identity. Who grants issuer authority, how it is enrolled/revoked and who verifies it are explicit owner duties, with Messenger enforcing its own boundary. A minted identifier by itself is not authentication or an actor input grant.

There is currently no Messenger operator minting key held by this seat and no approved isolated holder/UID identified. Development rodbot on matormini is shared by seats; zeobuild on ENG-UK is also a shared build account. Neither is an acceptable assumed operator issuer. Intended custody is the operator's independently enrolled human principal or an approved isolated issuer service/guest, with the App controlling its UX. Exact host, UID, hardware/key custody, enrollment and issuer owner remain decisions requiring actual allocation, not invented account migration. No secrets or credential stores were read, generated, copied or printed.

Fresh inspection of docs/operator-https-adapter-v1.md in accepted PR78 source760 distinguishes the existing Runtime adapter: a credential owner supplies an opaque grant in memory bound to four verified identities; the adapter does not decode it as JWT, acquire or persist it. That is not a Messenger issuer/token path and will not be reused by assumption. Messenger reports zmsgd currently authenticates by whois plus nodes only, refuses client-supplied identity, and has no verifier. Its token+node proposal, fail-closed behavior and isolated principal prerequisite are owner-reported design, not installed source qualification. The local CLI/store custody limitations remain even if the HTTP door gains token verification.

Consumer preference, not an adopted wire: a versioned short-lived signed access assertion that Messenger verifies locally against configured trusted issuer keys, alongside its node gate. Proposed maximum access lifetime is five minutes, subject to owner agreement. Required semantics include explicit issuer/audience, operator subject distinct from client/device, enrollment/revocation generation, narrow capabilities/scopes, issued/not-before/expiry, key identity and replay/token binding policy. Exact encoding, algorithm, renewal, issuer/verifier ownership and token possession protections remain joint contract work. No universal bearer or self-supplied verification key; failed/expired/revoked/mismatched tokens refuse without node-only fallback. The App should not persist tokens in SQLite/cache/logs/messages or pass them through shell arguments. Request fresh authority through the adopted owner workflow, not automatic repair or a silently minted replacement operation.

Existing pending App operation/outbox authority is not rebound or replayed by an operator identity upgrade. Messenger operator tokens do not confer Runtime actor-terminal attach/input/resize/output grants or merge/sign/deploy authority. Issuer work cannot absorb council item10's separate actor contract without an explicit owner decision.

The already answered export choice remains response content in JSON and Markdown, as SOW140 and ans_238b5e8c9b70bd5d. Do not treat the crossed message as a new export format decision. Return the four concrete answers to Messenger and route one custody/issuer ownership question through Architect; no new account or token is created. Before implementation require an exact adopted contract/source/fixtures and actual principal allocation; window-free client validation can proceed once a concrete schema exists.

ZEO-RT ans_d3ed623ae4d0d95a acknowledges exact cd6 patch/provenance and ten-versus-nine correction. It retains selected4c/current-scanner distinction and actual refusal, no inspection/qualification/selection result; own fixture-driven navigation work is separate. No new ask is attached, so no echo reply. Record this owner report without promoting it to governance PASS. Records PR remains held; source PR78 ready and interactive terminal assessment pending attendance. All new identity decisions are filed in this local add-only SOW, independently restored; no canonical governance/publication or Recorder admission claimed.
