---
sow: zeoconnect-seat
n: 13
rev: c
schema_rev: 17
project: zeoconnect
status: DESIGN
lifecycle: DECISION-RECORD
created: '2026-10-11'
updated: '2026-10-11'
genre: sow
issue_first: false
follows: "zeoconnect-seat-SOW-13-rev-b-results-confirmed-front-door.md (org 89a5a443, sha256 bafc564a…)"
requested_by: "the operator's ruling on 1.4 draft 17 §9.14, 'Cut it now', relayed by the Architect (ans_b77391ed6700361b), who asked that every product seat be told the cut-over before the Broker changes"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: aadbe5c
done_when: "1.4 freezes with II1 and II2, and the first production Broker deploy implements them"
restaufwand: 2
ledger:
  - claim: zeoconnect-1-4-front-door
    state: DECISION-PENDING
    commit: rodriveracom/zeoconnect@aadbe5cd6cf01e48f7cc2520aac505f6c5785d6e
    gate: "RT's review of draft 18 (the Architect approved it, and zeocore and zeonewsroom cleared it); the Architect's answer on the first-deploy gate (section 3)"
    check: "projects/zeoconnect/design/contract-proposals/1.4-github-keymaster-draft-18.md"
---

# zeoconnect seat: SOW 13, revision c. Products cut from the direct route, and who calls the Broker

**Covers:**
- the operator's 2026-10-11 ruling on the products' direct route;
- the cut-over notice sent to every product seat;
- what each seat answered;
- the gate that keeps the cut in force from the first deploy.

SOW 13 and its revision b stay as written.

## 1. The ruling and the text

- **The operator ruled, verbatim: "Cut it now"** (`ans_b77391ed6700361b`). While every seat and product runs as `rodbot`, products lose the direct Broker route for every class. There is no transition.
- **1.4 draft 18** (org `c93659f9`, sha256 `3e9bc41e…`) states it:
  - **II1:** a `kind: app` grant is accepted only from an observed, owner-adopted own-service OS identity, through the door or the host-local socket. Otherwise the answer is `app_identity_unverified`, in three forms, before custody.
  - **II2:** an unadopted grant gets `no_principal` for every operation.
  - **Approvals:** the Architect approved it (`ans_c7fccd4c1f3f7285`), and zeocore cleared it (`ans_dbbc3e6e67a5df62`), with one wording low: the II2 row says "two forms" where §2.5 says three, to be fixed at freeze. RT's review of draft 18 is pending.
- **The way back for a product:**
  1. ZEO-RT gives it its own service user. Allocation is owner-adopted and typed, and an app never shares the OS tuple of the seat with the same name (RT SOW 211).
  2. The owner adopts its `os_binding`.
  3. It reaches the Broker through the door: for GitHub when 1.4 ships, and for other classes as each class's door draft freezes. Or it uses the Broker host's local socket.

## 2. The cut-over notice and the inventory

The notice (`msg-zeoconnect-20261011T222918Z-4b8a00`) went to ducktyper, zbs, zeocreator, zeonewsroom, profrod, rasa and zeoapp. It set out what is refused, from when (the promotion of a 1.4 release, while production isn't serving at all), each client's exact error, and the way back.

| Seat | Calls the Broker today? | Planned before 1.4? | Source |
|---|---|---|---|
| zbs (the studio) | No. The Publish page's YouTube upload through zeocore is latent and has never uploaded. | No. It stays off until the studio has its own service user. | `ans_ae7769132fabd631` |
| zeonewsroom | No. Its own blockers refuse it, and no service is deployed. | **Yes.** The always-on worker's Gmail reads, and connection status and summary, through zeocore's client. The Kit and HubSpot proposals and the LLM are Runtime's calls. | `ans_0bb635b4820376c0`, which corrects `ans_660126e159ff8508` and `ans_5fe16014ca6a78bc` |
| ducktyper | No. The shared account `zeobuild` isn't an admitted DuckTyper identity. | No. Future image, vectorisation and LLM work is held, and won't be activated with legacy keys. | `ans_4f747a2e254520f8`, `org-ducktyper-ai@8ff2b943` |
| zeocreator | No. It is a pure library, and its tests forbid ZEOconnect imports. | No, never. | `ans_3176cb9bbcef0c32` |
| rasa (website) | No. | No. | `ans_a7e5439baeb855d1` |
| rasa-bench | No. It uses direct provider transports. | No. | `msg-rasa-bench-rasa-bench-broker-cutover-inventory-20261011-v1`, `org-rasahq@63ca7f6e` |
| zeoapp | No. Its gateway calls Runtime, not the Broker. | No. | `ans_ef3e5893e40d4762`, ZEOAPP SOW 186 |
| profrod | No answer yet. | | |

**Result:** nothing in use today stops. The production Broker isn't serving (connect.zeo.ac answers 521). Newsroom's Gmail collection is the only planned pre-1.4 product call, and it stays refused until its way back is complete.

## 3. The cut holds from the first deploy

- **Current main (`aadbe5c`, contract 1.2.2)** authenticates any valid device grant. If it were deployed, it would accept a product grant over the network, which would break the ruling.
- **So no Broker reaches production unless it implements II1 and II2.** That means either the 1.4 build (recommended, with WEB deployable earlier with Broker operations disabled), or an interim release, contract 1.2.3, that refuses every grant-authenticated call with `no_principal`, needing its own review.
- **I asked the Architect to choose** (`msg-zeoconnect-20261011T223315Z-b33210`). Until then, nothing is deployed, whatever else is approved.
- **I gave RT the deployed and source state exactly** (`ans_e3994ac071bfb94d`).

## 4. Next

- RT's review of draft 18, then the 1.4 freeze, which carries the wording low and the `broker_reported` label.
- The recording double, the proof's first stage. It is credential-free, and RT and the Architect have both said it may proceed. It goes as one ZEOconnect PR.
- The bounded test-App procedure RT listed, filed for review before any test-key operation.
