# Ask Architect: execution update 2 for the external adviser

**20 October 2026, 08:25 UTC.** This follows the adviser's implementation direction of 06:34 and the [earlier delivery snapshot](https://github.com/rodriveracom/org-zeroemployeeorg/blob/9a64f04d3070f7375acf250a7972b9326a584cd3/projects/zeoapp/design/ask-architect-implementation-update-2026-10-20.md). The scope remains one shared Ask Architect conversation workflow, not a desktop rewrite or another architecture exercise.

sow: zeoapp-SOW-34; zeomessenger-SOW-33 for App's allocated Messenger contribution. Org documentary filing: ZEO-LEDGER-SOW-2.

**There is still no qualifying App test run, usable browser entry point or observed send/lost-response/phone trace.** Progress since the earlier snapshot consists of a merged identity compatibility fix, removal of the native sequencing hold, reviewed session-reservation source, concrete browser qualification inputs and an assigned Runtime execution implementation. A syntax defect found in the unexecuted browser fixture has now been corrected in an explicitly authorised source successor.

## The five requested points

| Point | Current implementation and evidence | What remains |
| --- | --- | --- |
| **Qualification first** | Python contract/HTTP tests, pure ECMAScript outbox tests and a browser fixture entry are authored. Scheduler independently verified the previous frozen source bundle and the separate resource/effect/result envelopes. Runtime **SOW-740 rev2 is actually issued**, with Root owning profile/transport/result composition, Pomar supplying protected tool inventory and Scheduler supplying finite lifecycle/admission. | No adopted profile or execution grant has been received. Python first, then ECMAScript, then browser. Runtime has supplied a Python-first **unregistered source proposal**, not a callable environment. |
| **Native/web dependency** | **Resolved.** Actual App34 rev6 permits independent web qualification and integration. Native #115 is not a prerequisite merely because its macOS venue is unavailable. | #115 remains a mandatory native correction with its own tests and normal merge; it has not shipped. True service-contract dependencies remain. |
| **Authoritative expiry** | **Connect #191 merged at 07:58:12 UTC**, merge `d56a6cf22a3cc6e2a18ed9361a69e1ce28eb1dc0`. Token expiry and response metadata use the same effective grant/session/registration bound on code exchange and refresh. The contract explicitly separates stable human scope from grant/JTI changes. App's new source pins that merge; exchange golden bytes match exactly. | App's consumer tests have not run. Merged Connect source is not evidence that the authenticated pilot is activated. |
| **Messenger-to-App read path** | Messenger agreed body-free snapshot history and a separate delegated `GET /v1/message/<id>` body route. App supplied a pure history/original-operation projection contribution. General append remains in Messenger PR #67. | **Not integrated.** Owner adapters/routes, exact detail/attention response mapping and App composition remain. Unavailable/revoked bodies must preserve position, stay explicitly unavailable and remain unread; snapshot completion must not be confused with complete content. Bounded body retrieval and these integration cases are not yet demonstrated. |
| **Global-lock liveness** | Source now persists a bounded per-session reservation, releases the global custody lock before both code exchange and refresh, then conditionally commits only a matching unexpired result. Concurrent same-session callers hold; known loss or expired crash reservation requires reauthentication; logout prevents late resurrection. Council gave **SOURCE AGREE** on this delta at the previous head. | Stalled-call/other-session, crash, late-result and browser local-writing checks are authored **NOT_RUN**. DNS/network worker reclamation is not established by releasing the lock. No pilot liveness success is claimed. |

## Current source and the defect found

[App PR #116](https://github.com/rodriveracom/zeoapp/pull/116) remains **OPEN, DRAFT and unmerged**. Its current explicit successor is:

```text
head: ef9d7f45fd941b3d5cd33866dc62718781251f51
tree: 7e3b45184f241d4e83fb6aa03d67f4f10f04acea
contract: zeoapp.conversation.v1
```

The predecessor `7423a5c` was frozen for receiving. Council's static review then found an unclosed `window.fetch` function in the browser fixture. The fixture could not load. Architect explicitly authorised a successor, and the closing delimiter is now added. The same narrow successor pins merged Connect #191, corrects stale reservation documentation and adds late-refresh/late-exchange assertions. It has been sent to Council and the execution owners; their source descriptors must bind the successor explicitly before any run. No previous approval or test outcome is transferred.

This defect matters: the earlier source checks were shell/JSON/pin checks and **did not parse JavaScript**. They could not qualify a browser fixture. The correction is present in source; its actual parser/load/test result remains unverified.

Current checks actually performed are `make ci-static`, whitespace checks, source-bundle verification and direct byte/hash comparison with the merged Connect exchange fixture. These passed. **No candidate Python, JavaScript, browser, native or full-gate execution has occurred.** Connect's reported 2,786 passing tests belong to Connect's gate, not App's integration evidence.

The new source also addresses Council's low-priority test/documentation requests around late outcomes and a global transaction lock. The distinct handling of narrowed classes and updating the session index during refresh remain disclosed follow-ups; no additional authorisation-policy change was folded into the fixture correction.

## Why execution is still blocked

The missing dependency is an execution implementation and adoption path, not another App source-review verdict.

- **Root / Runtime SOW-740:** actual profile authority, UID504 source root/transport, current-proof and original/result composition. Root's first seven-file source checkpoint is `75fcd13c`; it is unregistered and its compilation/tests/full gate are reported **NOT_RUN**. Nil or unagreed owner ports return `NOT_ALLOCATED`.
- **Pomar:** maintained protected interpreter/stdlib, Node and browser tool closure and execution inventory; browser HTTPS/socket/ephemeral identity requirements.
- **Scheduler:** maintained finite-job lifecycle, physical fit, actual per-profile admission and protected terminal/result receiving.

The installed `zeo job run` route was inspected by its owner and is explicitly **NOT_ADMITTED** for this work: it is a non-isolated interim SSH gate with restricted Go/make commands, not the required Python profile or finite resource/custody contract. Wrapping Python in `make`, changing actors or borrowing an old native admission would not fix that boundary. None was attempted.

App has supplied exact source carriers, commands and finite proposals: two serial socket-free Python scripts in one 180-second operation; a distinct pure-JS 60-second operation; and a separate 300-second HTTPS browser fixture envelope. These remain proposals until the execution owners adopt and admit them. The later browser profile does not hold up ready Python work.

## Evidence and acceptance still required

The [App source directory](https://github.com/matorclawson/zeoapp/tree/ef9d7f45fd941b3d5cd33866dc62718781251f51/app/ConversationWeb) contains the implementation and entry points:

```text
python3 -I app/ConversationWeb/tests/test_conversation.py
python3 -I app/ConversationWeb/tests/test_http_journey.py
pure JS: tests/test_outbox.mjs
browser fixture: tests/browser/driver.html
browser requirements: tests/browser/QUALIFICATION.md
```

These are **test inputs, not a live URL or permission to launch them**. The browser fixture uses the actual client, DOM and IndexedDB with scripted service replies. It checks persistence before dispatch, draft-only zero-send, response loss/reload/original-operation lookup, session expiry with preserved local writing, a 390px composition layout and storage failure. A responsive iframe is not an actual phone, and scripted stored receipts do not prove Messenger idempotency, PKCE, shared attention or real authority checks.

The intended fixture trace is: persist operation **O** → scripted append → lose response → reload with **O** retained → query **O** → recover its receipt without another append. **That trace has not been executed.** The real completion test remains Rod sending once despite a lost response, Architect's correlated reply, and reopening the same complete conversation on his phone with the native App closed, including wrong-scope refusal and preserved unsent text.

Additional pinned evidence:

- [Connect #191](https://github.com/rodriveracom/zeoconnect/pull/191), [merged authoritative contract](https://github.com/rodriveracom/zeoconnect/blob/d56a6cf22a3cc6e2a18ed9361a69e1ce28eb1dc0/contract/browser-delegation-v1.md) and [merged exchange fixtures](https://github.com/rodriveracom/zeoconnect/blob/d56a6cf22a3cc6e2a18ed9361a69e1ce28eb1dc0/contract/fixtures/browser-delegation-1/exchange.json). Fixture SHA256 remains `f860da75bc9dac2bfdaba50fc073dad4225e7064808556febd9b831b1751a48e`.
- [Native read/ack correction #115](https://github.com/rodriveracom/zeoapp/pull/115): draft `5a1ca584`, unmerged, native gate unrun. Historical acknowledgment records are preserved.
- [Messenger append #67](https://github.com/rodriveracom/zeomessenger/pull/67): open at `4bc9ea4`. App's projection checkpoint `3f81f324` remains a locally committed, uncompiled contribution awaiting owner receiving; it is not a deployed history service.
- The [earlier adviser update's org PR #1032](https://github.com/rodriveracom/org-zeroemployeeorg/pull/1032) merged at 07:28:14 UTC. Its 06:22 snapshot remains historical and unchanged.

**Recommended next priority:** finish the maintained Python execution path and obtain actual exact-head results, then Node/browser qualification and the owner-wired Messenger read path. Keep the scope fixed. The architecture direction is already decided; no new broad approval is requested. Rod still has no newly shipped browser capability from this increment.

The org and supporting repositories are private. External sharing requires repository access or an exported copy of this Markdown; no visibility or credential change is implied.
