# Requested public-page paired producer contract — revision 2

sow: zeofetch-SOW-01 rev46 receiving / dt-library-SOW-02. Seat zeofetch, Codex actor01a14c69-b33a-7661-a976-ad7327e39167, MacUID501. Evidence cutoff30Oct04:12Z. Status: OWNER CONTRACT AGREED for the fields/namespace/policy/producer partition below; HTTP clause escalated by DT. Council design review, issued source path coverage, source qualification and operating admission are not completed by this record.

This is the current producer half of DT's ONE paired06:00Z Council packet, source target12:00Z. Zeofetch response ans_a72f88664c3ae29d and DT agreement ans_a3752c474cf02b94 converge. Supersedes the namespace suggestion and open field alternatives in [earlier proposal336dc2c](https://github.com/matorclawson/org-zeroemployeeorg/blob/336dc2ce7cfffe25a4382253d798ad67297d5e21/projects/zero-employee/council-checkpoints/zeofetch/zeofetch-requested-public-page-producer-design-20261030.md); the earlier proposed dt-fetch/public_requested_page/v1 namespace is withdrawn. No new semantic source kind or admission_evidence/runner/store migration is proposed. The exact-three patch is historical/unapplied; direct Architect03:58 hold ans_b9dde82f945d5124 and later operator04:00 no-wait report supersede the fast path. Issue1 sending is independent and not a producer send/admission claim.

## Agreed wire and identity

| Object | Exact contract |
|---|---|
| Legacy record | public.firstparty-page/v1, exact19 existing metadata fields; old per-source policy and behavior unchanged, no default owner/reason migration |
| New request | public.page-request/v1, exact5 keys: schema, requested_url, request_ref, request_owner, request_reason |
| New record | public.requested-page/v1, exact23 keys listed below; source_kind remains public_web_page |
| Namespace | Existing SHA256 of ASCII dt-fetch/public_web_page/v1, unchanged for both schemas; schema/request fields/full metadata digest discriminate provenance |
| Request hash | SHA256 of exact retained canonical request JSON bytes; immutable request_ref remains actual accountable request reference, not a URL hash |
| Canonical bytes | Existing producer convention: json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=True), encoded UTF-8 plus exactly one LF. No whitespace/Unicode normalisation outside this contract |
| Source revision | SHA256 of canonical complete record excluding source_revision; new record hashes include all four request provenance fields |
| Metadata receipt | SHA256 of canonical complete record including source_revision; unchanged guard/query semantics bind this exact metadata digest |
| Handles | Genuine producer publication emits opaque sr_; DT existing Subject/library identity composition unchanged. No IDs inferred from URL/hash/request or prototype data |

New record keys, closed set:

schema, source_kind, source_handle, source_revision, producer_revision, requested_url, final_url, fetched_at, raw_sha256, raw_length, content_type, publication_date, publication_evidence_ref, authority_ref, authority_sha256, allowed_use, retention_ref, retention_sha256, withdrawal_revision, request_ref, request_owner, request_reason, request_sha256.

The first19 retain their current type, digest, UTC, publication/evidence null-pair and source-currentness checks. request_ref and request_owner are nonempty bounded strings (proposed reference<=512 ASCII bytes with existing safe reference syntax; owner<=128 UTF-8 bytes), request_reason is nonempty<=2048 UTF-8 bytes; URL<=4096 ASCII bytes. Reject NUL/control characters, URL userinfo and fragments. Exact text and request bytes are retained and hash-bound; no silent strip/rewrite. Owner is accountable requester, never copyright ownership. Request registration occurs through the trusted actual owning route, not DT-supplied assertion or constructor defaults. Guard rechecks actual request reference/hash/association as well as policy/RAW/current state.

Inert canonical request example (not a provider request, policy, source handle or admission):

```json
{"request_owner":"test-seat","request_reason":"Synthetic contract fixture; no acquisition authority.","request_ref":"test:synthetic-contract-only","requested_url":"https://example.org/paper","schema":"public.page-request/v1"}
```

The code block content plus one LF is 226 bytes, SHA256 6541b9135930535395d2a91c1827393f03aa3a90f3976fddd5050145edd35a1c. This is author-computed protocol data only; no candidate module imported or fixture/control executed. The explicit ensure_ascii setting clarifies the existing canonical encoder rather than changing legacy receipts.

## Agreed authority and protected operating route

Policy decision copied verbatim in meaning from actual direct Architect ans_b9dde82f945d5124 at03:58:07: generic requested pages are citation_link_only, private retained RAW, no expiry until withdrawal. Both expiry fields are explicit null. Exact policy bytes/hashes and that decision reference must be explicitly provisioned by the owning route; request owner/reason do not grant rights. Existing operator-owned ProfRod entries retain their original policy and records, never a default rights upgrade for arbitrary URLs.

Raw/source/state publication remains durable and ordered before any returned sr_ handle. Request metadata is immutable and source-revision/receipt-bound. Withdrawal remains terminal for the URL across new requests/handles. Missing, partial, inconsistent, changed, withdrawn or unguarded request/policy/RAW/current state refuses; query does not repair or mint authority. Producer guard holds the existing writer fence through consumer current revalidation/commit; post-commit UNKNOWN/withdrawn state requires normal DT exclusion. Privacy/hidden/Unicode controls and normal scrub/Pandoc/native admission/readback remain unchanged. Rasa print-control removal is only for its exact adopted URL+label projection; generic HTML receives no new deletion transform.

Actual bootstrap still must pin producer revision, real root/device/inode/UID/modes, exact request/policy pins, receiver transaction binding and executor. Historical six-source bootstrap and CS custody copies are not activation. No current source handle/target-page RAW/admission for the three issue1 items was created by this design. Their inspected-custody absence is documented in the previous producer checkpoint; it is not a global-provider absence claim.

## Transport boundary retained pending one issuer clause

Actual direct03:58 instruction retains HTTPS only,25s isolated request,1,000,000-byte UTF-8 HTML maximum, no redirects, cookies, retries, subresources, login or proxy. Requested URL equals fetched/final URL exactly. No differing final URL is accepted even with redirect provenance. Failed status/type/encoding/length/TLS/publicness/timeout checks refuse normally, not via a fixed host/path list or fallback collection.

Earlier wording says any public http(s) request. Both owners retain the later explicit HTTPS-only control while DT escalates only this clause: HTTP-only syntax produces truthful unsupported_scheme before network, with no silent upgrade/redirect or claim of HTTP fetch support. If actual HTTP fetching is required, issuer must explicitly amend this transport control. This is the one unresolved policy-language cell, not another general Council/F8 waiting system.

Agreed public-network boundary requires resolution/public-address checks within the25s isolated attempt and a validated address pinned to the actual TLS socket with original-host SNI/certificate verification. Private/loopback/link-local/reserved/mixed or rebound destinations fail; no implicit second DNS lookup or address retry. Exact parsing/address/port/IDNA implementation and negative controls remain source design details to fix under the agreed scope, not a claimed installed protection. No broad import exemption or general crawler is allowed.

## Author partition and meaningful controls

Zeofetch sole proposed four producer paths: zeofetch/public_pages.py; tests/test_public_pages.py; docs/public-page-source-v1.md; tools/check_no_network.py only the existing public_pages module's narrow socket import exception needed for public-address-pinned TLS. DT agrees this partition and owns its generic receiver/tests/docs and narrow existing print-mutant adaptation; DT supplies its exact path/registry preimages for normal issuance. No cross-owner edits, Gmail/research27 changes or entered-job mutation.

Source controls must cover unseen public HTTPS requests with real request/policy association; missing/changed owner/reason/ref/hash; legacy19 compatibility and exact23 schema discrimination; unchanged namespace with wrong metadata/version refusal; no external operator_owned elevation; modified RAW/policy/current generation/withdrawal; request changes under guard; HTTP refusal, redirect/private/mixed/rebound peer/TLS identity, oversize/partial/compressed/nonHTML/nonUTF8 bodies and the common25s transport bound. Tests are synthetic controls, never proof of real policy installation or native admission. No test has run for this design yet.

## Execution checkpoint

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Generic producer/receiver contract | Exact wire/policy/namespace/producer partition agreed | DT ans_a3752c474cf02b94 +ZF ans_a72f88664c3ae29d | One HTTP clause, existing Council06:00 design and path issuance; source12:00 | DT combined packet / Architect / owning issuers |
| Producer source | No edits/imports/tests/GET | Preserved b8746e8c source and unapplied finite prototype | Implement isolated general delta only within frozen/issued path coverage; admitted independent gates | Zeofetch/Runtime/Scheduler/reviewer |
| Issue1 item admissions | No new producer receipt or DT admission | Existing custody evidence only | Installed actual request/policy/producer/consumer route, genuine collection and guarded native readback | Runtime/Zeofetch/DT |
| Prior full27 and PWC | Preserved full27 remains unselected; PWC study accepted/integrated | [Prior integrated execution checkpoint](https://github.com/rodriveracom/org-zeroemployeeorg/blob/f59002748490935b0b95dd3da14e7323d13e8486/projects/zero-employee/council-checkpoints/zeofetch/zeofetch-checkpoint-20261029-0749z-expiry-and-terminal-commit-reseal.md) and accepted note | No stale gate reuse or code reuse before actual operator reading | Existing owners |

Action this cycle: consumed actual DT agreement without replying to finalP2; converged existing namespace and explicit request fields; froze this owner contract section for the same paired packet and computed one inert request vector using only standard authoring tools. No source edits, live fetches, policy/store/bootstrap writes or execution controls. Continuation is native Messenger for the outstanding issuer clause and existing combined design/path receiving; no active gate/job or registered wake. Council source controls and original full27 operational finding remain preserved; no new vote or competing protocol campaign.
