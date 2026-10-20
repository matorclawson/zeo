# Ask Architect: implementation update for the external adviser

**As of 20 October 2026, 06:22 UTC.** Prepared by Zeo App against the adviser's implementation recommendation, operator transport `pasted20261020-044956`. This is a delivery update, not a new architecture proposal.

sow: zeoapp-SOW-34; zeomessenger-SOW-33 for App's separately allocated Messenger contribution. Documentary org filing: ZEO-LEDGER-SOW-2.

**The direction is being implemented. Rod cannot yet use the new browser workflow.** There is no deployed web entry point and no observed send/lost-response/phone acceptance trace. App's backend and responsive client exist in draft source; its independent native read/ack correction is also a draft. Connect's delegation implementation has now merged. No further approval of the product direction is requested.

## 1. What has changed

| Deliverable | Current evidence | Actual boundary |
| --- | --- | --- |
| Executable assignments | App `zeoapp-SOW-34` rev5, Messenger `zeomessenger-SOW-33` rev3 and Connect `zeoconnect-seat-SOW-18` rev2 have actually been issued. | The earlier “implementation coverage unissued” blocker is resolved. These assignments do not themselves grant execution, production credentials or deployment. |
| Independent native read/ack fix | [App PR #115](https://github.com/rodriveracom/zeoapp/pull/115), frozen at `5a1ca5842d937b9a5edb7e371dcce31776873170`. Opening or explicitly marking a displayed Architect-mailbox message read no longer sends organisational acknowledgment in this source. The indicator is labelled local/session-only. Historical acknowledgment records remain unchanged. | Open **draft**, unmerged. Council source agreement exists; native compilation, full gate and GUI verification are **NOT_RUN**. This is not a shipped correction. |
| Shared App contract, backend and web client | [App PR #116](https://github.com/rodriveracom/zeoapp/pull/116), `ffb301a96890aa28e6d8b9afce516eddf7ddd417`, contract `zeoapp.conversation.v1`. Same-origin backend, typed adapters, responsive conversation interface and device-local writing/outbox are implemented in source. | Open **draft**, unmerged and undeployed. Source checks pass. Council agrees with the reviewed source delta, subject to final Connect contract parity. All candidate Python, JavaScript and browser execution is **NOT_RUN**. |
| Connect browser delegation | [Connect PR #185](https://github.com/rodriveracom/zeoconnect/pull/185), reviewed head `053b0959ac760406a5618f11160343ed3ae2582f`, **merged at 06:19:40 UTC**, merge commit `7a3b5e2c675e8782c6adbe79c929d41207076723`. Supplies authoritative principal/effective-expiry metadata on code exchange and refresh. | **Merged; activation and authenticated pilot not established by this update.** Connect reports its own tests; these are not App integration results. |
| Messenger general append | [Messenger PR #67](https://github.com/rodriveracom/zeomessenger/pull/67), `4bc9ea417c2f2adbd68e34919e40163034478cbf`. Adds `send --in-reply-to` using the existing post transaction and server-derived conversation/recipient restrictions. | Open, unmerged at the checked time. Owner-reported append/replay/conflict checks are not evidence that browser-authorised endpoints are deployed. |
| App contribution to Messenger | Maintainer confirmed a disjoint pure `internal/humanhistory` package over the PR #67 base. First local source checkpoint `3f81f324aa2ba1c6a5f6f71b6ca5af3671498503`: bounded history projection, original-operation lookup and synthetic tests. | Committed locally, **not pushed or in a PR**. Owner has the patch and bundle for receiving. Formatting, compilation, tests and mutants are **NOT_RUN**. It adds no routes, live-store writer or identity authority. |

App's source-concurrency restriction has also been resolved: the issued ruling permits separate backend/client source work while native #115 awaits qualification. **#115 must still merge before dependent integration.** The original refused native job remains refused and unsubmitted; none of this work reuses its identity or bypasses its admission issue.

## 2. Implemented App behaviour

The [current source directory](https://github.com/matorclawson/zeoapp/tree/ffb301a96890aa28e6d8b9afce516eddf7ddd417/app/ConversationWeb) and its [README/API table](https://github.com/matorclawson/zeoapp/blob/ffb301a96890aa28e6d8b9afce516eddf7ddd417/app/ConversationWeb/README.md) are the compact implementation reference.

- **Sign-in/session composition:** backend-held PKCE/state, Connect code exchange, Secure/HttpOnly browser session and fixed-origin/CSRF checks. App takes identity from Connect's authenticated response, not unsigned token parsing or a browser identity header. The browser receives no delegation or refresh credential.
- **Scope and reading:** a known authorised conversation can open without a complete company/project directory. Optional classification can remain null. Typed responses carry explicit conversation/message/parent identifiers, page cursor and completion state. The first client implements manual bounded snapshot reload, not incremental sync.
- **Writing:** drafts and exact outgoing intent are stored locally on the device. IndexedDB transaction completion is required before dispatch. Saving a draft never schedules delivery. Drafts, scroll position and preferences are not cross-device editing features.
- **Uncertain sends:** the client retains the original operation ID, body and selected parent; reconciliation asks for that original operation. Network/auth uncertainty does not allocate a replacement ID. Terminal refusal has an explicit abandonment action that archives the original intent; stale tabs cannot abandon another operation or silently reuse its ID.
- **Refresh:** the backend serialises refresh across requests/processes. It persists an uncertain-refresh state before spending a rotating credential; an uncertain result requires reauthentication while preserving the outgoing operation. Connect unavailability blocks fresh service actions while local writing remains available in the client.
- **Attention:** App's API/client uses revisioned shared human attention and the exact displayed message/content revisions. Hidden/background arrivals are not automatically read. Explicit mark-unread is separate from acknowledgment and acceptance. **Owning-service attention integration remains a dependency; this source is not proof of working shared unread state.**
- **Phone presentation:** responsive conversation/composition source exists. There has been no browser, accessibility, IndexedDB or phone usability run. Phone access independent of the native App remains an acceptance requirement, not a demonstrated result.

The backend refuses the observed shared agent user for authenticated custody. A real pilot requires a dedicated service identity, inaccessible private session/credential store, registered Connect application/callback, owner-adopted bindings and admitted HTTPS deployment. Shared-user fixtures do not satisfy this requirement.

## 3. Cross-service integration and remaining concrete dependencies

| Dependency | Resolution underway and owner | Completion criterion |
| --- | --- | --- |
| Final Connect contract parity | Connect merged #185. App still pins the earlier exact `23af895a` fixture/source. A direct byte comparison against the merged commit found the exchange fixture unchanged: SHA256 `f860da75bc9dac2bfdaba50fc073dad4225e7064808556febd9b831b1751a48e`. | Re-pin App provenance to final merged Connect source, then execute the consumer golden checks in the admitted venue. Byte equality alone is not a runtime pass. |
| Delegation effective expiry | App refuses a token extending beyond the effective grant/session/application-registration bound. The inspected Connect issuer still caps token lifetime by grant expiry without also capping it by earlier registration expiry. App has reported the short-registration integration case to Connect. | Connect aligns issued token lifetime with effective authority, or supplies an explicit compatible owner contract. App will not relax its expiry check to hide the mismatch. |
| Authorised Messenger history, bodies and original operations | Messenger agreed stable human scope `(issuer, subject, app, org)`, snapshot identity/upper pair/count and chronological `(created_at, post_id)` ordering. App is contributing the pure projection. Messenger retains live-v1 adapters, verifier, current checks, routes and attention. History is body-free; full text uses a separate delegated `GET /v1/message/<id>` route. | Owner-received projection and authenticated cursor implementation, authorised live-store adapter and routes; real tests of page races/reset, current-scope refusal and original-operation lookup after reauthentication. |
| App adapter integration | The App adapter intentionally has no privileged operator/legacy reply/ack fallback. Owner routes and response schemas still require final adoption; body-free history/detail composition must be connected. | App reads complete owner-authorised pages and bodies and consumes authoritative receipts/attention on the actual wire. Fixtures alone cannot close this. |
| Execution resources | Scheduler has received current App source metadata for the same bounded Python-only fixture intake. Immutable Python/stdlib, dedicated build-user transport and finite-run profile remain unbound. JavaScript/browser execution is a separate requirement, outside that Python intake. | Actual supported admission, exact-head logs and meaningful passing checks. No local execution, account substitution, new tool installation or repeated refused job is being used as a workaround. |
| Native first merge and deployment | Native #115 remains frozen for qualification. Dedicated pilot custody, proxy rate limiting and application/service registrations remain owner deployment work. | Native gate and normal first merge; independent service/App receiving; admitted private deployment with real human credentials kept outside ordinary seats. |

One acknowledged pilot liveness limitation remains in App source: the global private-store lock spans Connect calls, and the socket timeout does not provide a complete DNS wall-clock bound. Council accepted this as a disclosed limitation for the bounded pilot. It still needs measurement during admitted integration; no cached-authority policy is being substituted.

## 4. Test entry points and the missing real trace

There is **no deployment URL to give Rod yet**. The available entry points are source and authored contract tests:

```text
python3 -I app/ConversationWeb/tests/test_conversation.py
python3 -I app/ConversationWeb/tests/test_http_journey.py
```

These commands are for the admitted qualification venue; **neither has run for this candidate**. The separate pure ECMAScript outbox tests also remain unrun and require their own supported runtime admission. Native `make verify`, GUI/browser/mobile runs and live owner-service integration remain unrun.

The [authored HTTP journey tests](https://github.com/matorclawson/zeoapp/blob/ffb301a96890aa28e6d8b9afce516eddf7ddd417/app/ConversationWeb/tests/test_http_journey.py) contain the following intended interaction trace. **This is a fixture scenario, not an observed successful interaction:**

```text
Success: persist operation O and frozen text/parent → append O
         → receive Messenger's stored receipt for message M.
Lost response: append O → response unavailable → retain O
               → query original operation O → recover receipt for M
               → no second append and no replacement operation ID.
```

Authored checks also cover stale-principal/CSRF refusal, session expiry, wrong scope, Connect unavailability, snapshot reset and displayed-content attention. No synthetic fixture is being counted as the practical completion test.

**The outstanding real acceptance trace remains:** Rod signs in, sends once; an interrupted response creates no duplicate; Architect replies with an explicit relationship; Rod reopens the same complete conversation and shared attention state on his phone with the native App closed. Wrong-scope refusal, session expiry and preservation of unsent text must also be demonstrated.

## 5. Next return to the adviser

The three delivery increments remain unchanged:

1. **Qualified shared contract:** owner-integrated Messenger history/detail/original-operation/attention; App adopts final merged Connect; exact-head contract and recovery checks actually run.
2. **Admitted responsive web pilot:** dedicated custody and real sign-in/read/send/reconcile/phone journey, with honest reload semantics and measured Connect dependency.
3. **Native adoption:** move the equivalent Architect conversation onto that shared contract, retire its redundant parsing/transport, and connect incremental sync after the first working reload-based workflow.

The immediate work is owner receiving and qualification of the implemented source, plus the missing live Messenger adapter/routes. No additional broad design report, whole desktop rewrite, complete organisational directory, store-v2 migration or cross-device draft editor is being made a prerequisite.

**What Rod can now do differently:** no newly shipped capability from this increment yet. The meaningful progress is concrete reviewed App source, a merged Connect dependency and a contributed Messenger package. The next update should replace this source-only boundary with an actual usable entry point and the measured acceptance trace.

### Evidence and access

- [App native read correction, PR #115](https://github.com/rodriveracom/zeoapp/pull/115).
- [App backend/client and contract, PR #116](https://github.com/rodriveracom/zeoapp/pull/116).
- [Typed App contract source](https://github.com/matorclawson/zeoapp/blob/ffb301a96890aa28e6d8b9afce516eddf7ddd417/app/ConversationWeb/contract.py), [service adapters](https://github.com/matorclawson/zeoapp/blob/ffb301a96890aa28e6d8b9afce516eddf7ddd417/app/ConversationWeb/services.py), [outbox transitions](https://github.com/matorclawson/zeoapp/blob/ffb301a96890aa28e6d8b9afce516eddf7ddd417/app/ConversationWeb/web/outbox.mjs).
- [Merged Connect delegation implementation, PR #185](https://github.com/rodriveracom/zeoconnect/pull/185), [merged contract](https://github.com/rodriveracom/zeoconnect/blob/7a3b5e2c675e8782c6adbe79c929d41207076723/contract/browser-delegation-v1.md), [merged exchange fixtures](https://github.com/rodriveracom/zeoconnect/blob/7a3b5e2c675e8782c6adbe79c929d41207076723/contract/fixtures/browser-delegation-1/exchange.json).
- [Messenger append source, PR #67](https://github.com/rodriveracom/zeomessenger/pull/67).
- Council App source-delta agreement: Messenger record `ans_f82d1e49ca7ff905`; it is explicitly static and conditional, not final executable approval. Scheduler current-source receiving: `ans_378152020db288b7`, explicitly no allocation/run. Messenger contribution/interface confirmation: `ans_715a96e1c2bf169e`.

The org and supporting repositories are private. Sharing this URL does not grant repository access. An adviser without access needs an exported copy of this Markdown; no repository visibility or credential changes are authorised or implied.
