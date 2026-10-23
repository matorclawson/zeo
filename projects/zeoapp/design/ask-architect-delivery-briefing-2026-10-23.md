# Zeo App: delivery briefing for the external council

**Evidence checkpoint: 23 October 2026, 12:49 UTC.**  
**sow: zeoapp-SOW-34** — documentary update, not a new architecture proposal or deployment permission.

## What Rod can use

**There is still no usable Ask Architect browser URL or newly qualified native App entry point.** The installed native version and Rod's present experience have not been established by this session. None of the new App PRs below is merged, installed or human-observed.

The acceptance goal is unchanged:

> Rod sends once despite an interrupted response, receives Architect's correlated reply, and reopens the same conversation on his phone with the native Mac App closed.

Progress is source implementation, owner receiving and selected service-package checks. It is not an executed App journey. The shortest remaining path is admitted App qualification, working delegated Messenger routes, and an admitted dedicated-service deployment with Connect registration and phone reachability.

## Mandate, inherited state and session work

Seat: **zeoapp-maintainer**, mailbox `zeoapp`. App owns end-to-end integration, native presentation and the shared backend/web client. Messenger owns messaging and shared attention; Connect owns identity/delegation/registration; Runtime owns its hosting pipeline and canonical seat/actor capability; Ledger owns formal records. Architect resolves cross-seat dependencies.

The resumed conversation contains work from 20–22 October. **The exact Codex process-start time is not retained.** The recoverable starting checkpoint for this return is 22 October around 18:13 UTC. It inherited App34 source `354174a4`, unexecuted qualification, open native/web drafts and no pilot. Commit dates establish source chronology, not process uptime.

Governing coverage is **App34 revision 7**, issued at `66bec3f23462c7a42a0e1bafc55599856a8649be`: routine scoped implementation/test corrections may proceed without another architecture decision. App31/32 are parked; App33's newsletter remains owed; App35 Controlling is queued after the first usable conversation. Current issuer transports supplement org main, whose SOW directory does not contain every later amendment; no unified live backlog board was available.

Decisions that supersede earlier guidance:

- Native #115 does **not** block independent web qualification/integration; the earlier exclusive sequence was removed.
- The [Architect's four-decisions v2](https://github.com/rodriveracom/org-zeroemployeeorg/blob/af58dd6a7846e41210f89a3c0716ba05bc5d06e4/projects/zero-employee/decisions/DECISION-architect-2026-10-21-zeoapp-app34-four-decisions-v2.md) selects an existing Pomar route for fixed App Python fixtures, **not SOW-740 adoption**. It appoints App to prepare hosting data and Runtime/Root to receive it. It removes a Runtime organisational-workflow prerequisite, but retains the explicit -02 activation hold. It also withdraws the proposed independent 90-day registration expiry.
- Dedicated backend identity/private credential custody is required for a real pilot. Shared-user fixture development grants no human authority. Each action still requires owning-service current authority; no permission cache exception was adopted.
- Council corrected its earlier session-index finding: the real PrivateStore already uses one global flock, so the alleged production lost-update race did not exist. Nesting the suggested lock would self-deadlock. `354174a4` makes the shared lock name explicit for per-name-lock stores and received draft **SOURCE AGREE**; this is not an executed recovery result.

**Directly verified or changed in this recovered window:** read the Council/owner receipts; verified Newsroom's four cited source blobs; recorded Council acceptance of #113's source-statement item; brought corrected parent `354174a4` into #118 by normal merge at `53e3eec4`, preserving history and leaving only four data files in the parent-relative diff; implemented the isolated body decoder/tests in #119 (`f82fe201`, documentation successors through `7404be18`); ran source-static/whitespace and bundle checks successfully; confirmed current PR metadata, including Connect #218's merge. **No candidate Python, JavaScript, browser, native or live-service tests were executed by App.**

Earlier App backend, refresh and native fixes, and the original Messenger/Connect contributions were inherited source work, not newly executed successes. No App release was shipped in this window. App may continue its scoped source/fixtures and submit normal drafts independently. Execution admission, service authority, protected hosting/account/credential operations, merge, registration approval and activation require their respective owners; App cannot grant them itself.

## Delivery state

Short revisions below link to the relevant review; they are snapshots, not installed-version claims.

| Work | Current source and implementation | Executed verification | Deployment and next action |
|---|---|---|---|
| Shared backend / responsive client | [#116](https://github.com/rodriveracom/zeoapp/pull/116) `354174a4`, draft. Backend, local outbox and session recovery authored. [#117](https://github.com/rodriveracom/zeoapp/pull/117) `b91cd3bd` separately fixes stale attention-failure display; not integrated into #116. | App source-static PASS; Python/HTTP/concurrency tests **NOT_RUN**. Council source agreement is separate. | Not deployed. Qualify the actual bound source, integrate owner routes and the attention-navigation fix. |
| Native read/ack | [#115](https://github.com/rodriveracom/zeoapp/pull/115) `5a1ca584`, draft; reading no longer invokes organisational ack in this source; temporary indicator is device-local. | Source agreement; native gate/install **NOT_RUN**. | Not merged/installed. Independent native qualification remains required; web can proceed. |
| Python / Runtime740 | Existing Pomar fixed recipe `7e84a4098` names historical `128a27d5`. [#118](https://github.com/rodriveracom/zeoapp/pull/118) `53e3eec4` supplies regenerated data for `354174a4`. | Data/static receiving only. **Neither App script ran.** No SOW-740 usability/adoption result. | Pomar must bind Source mirror/ref, immutable Python/stdlib, class/caller and lifecycle; Scheduler must establish current fit/admission. No silent retarget or new original. |
| JavaScript / browser | Parser/outbox and IndexedDB/reload/lost-response fixtures authored in #116/#117. | Parser, Node and browser fixtures **NOT_RUN**. Source-static does not parse or execute the JS. | Separate Node/browser profiles remain unadmitted; Python allocation cannot qualify them. |
| Messenger | [Append #67](https://github.com/rodriveracom/zeomessenger/pull/67) `9167e7d4`; [projection #74](https://github.com/rodriveracom/zeomessenger/pull/74) `c67eecbd`; [CLI paging/body #83](https://github.com/rodriveracom/zeomessenger/pull/83) `52327860`: all open. App contribution `3f81f324` received with attribution. [App body consumer #119](https://github.com/rodriveracom/zeoapp/pull/119) `7404be18` is a dependent, unwired draft. | Owner PRs report append 11/11 and 3 guard mutants; projection vet/race count=3 PASS. These are owner reports, not App runs; full gates for #67/#74 remain unrun on their current heads. #83 reports full `make verify` exit 0 at `52327860`. App119 source-static PASS, tests **NOT_RUN**. | Latest owner reply says **no delegated conversation HTTP route exists**. History/body/original-operation/attention are not a connected App path. CLI parts are not delegated routes. |
| Connect | Delegation/expiry fix [#191](https://github.com/rodriveracom/zeoconnect/pull/191) merged `d56a6cf2`. Registration model [#214](https://github.com/rodriveracom/zeoconnect/pull/214) merged `70e67aed`; owner WEB [#215](https://github.com/rodriveracom/zeoconnect/pull/215) merged `74de5fda`. App fixture contribution [#218](https://github.com/rodriveracom/zeoconnect/pull/218), head `0d88b74b`, **merged 23 October 00:31:53 UTC**, metadata verified now. | Owner reported 3293 PASS for #218; App previously verified attributed receiving and byte-identical five JSON scenarios. This does not exercise App's browser/backend or every scenario end to end. | Ops' latest retained deployment evidence is 0.1.40 / `7527e797` on 20 October, including delegation/expiry source. Registration deployment/activation and App exercise are **not established**. |
| Hosting / phone | App prepared dedicated UID/store, private HTTPS/proxy, callback and exact-egress data. Root accepted preparation choices; actual values remain unbound. | No App install/proxy/HTTPS/phone/custody acceptance run. | No URL, account, credential or active App registration established. Root needs a supported App install/config/proxy transaction; activation remains separately held. |

## Cross-seat decisions: outcomes and remaining actions

1. **21 October 12:00 UTC test-route checkpoint — decision made, delivery incomplete.** Architect selected the existing isolated Pomar route before the deadline; not Runtime740. Scheduler prepared the finite two-script recipe. Latest Scheduler replies on 22 October (`ans_1b3e2f4b4bbc66d0`, `ans_a82f88c161855daf`) explicitly say `354174a4` is **not bound/admitted** and inherits no PASS. **Accountable owner: Pomar** for execution adoption; Scheduler supplies fit/recipe. Finish the configured Source mapping, immutable interpreter/stdlib and class/caller/isolation/lifecycle bindings, including required ENG/SSD availability, then expose authenticated submission/reconnect/result retrieval for the same original. Completion is full per-command exits/logs and terminal custody, not another inventory. App can continue source integration independently.
2. **Hosting owner appointed, protected preparation unfinished.** App prepares data; **accountable receiving owner: Runtime/Root**. Latest retained Root reply, 21 October `ans_07d55a050be704e8`, accepts dedicated custody/proxy choices but finds only Runtime readback/install transactions: **no App install/config/proxy transaction**. Root must implement/qualify/admit that bounded transaction with valid coverage and bind actual origin/custody/readback. Later adoption is unknown; this is an aged receipt, not a fresh assertion of current implementation absence. App's data/code work is independent.
3. **Runtime requirement is narrower than the hold.** No Runtime RPC or organisational workflow is needed to open an already-authorised conversation. Genuine dependencies are hosting and canonical seat/actor authority used by Messenger. The recorded decision nevertheless retains activation until Messenger **and Runtime** are installed/demonstrated on -02 plus the App's required review. **Accountable decision owner: Architect.** Only an explicit later decision can change that hold; none is verified here.
4. **Supported Connect registration now exists in merged source.** **Accountable owner: Connect.** A human organisation owner approves the exact preview in Connect WEB and activates separately; neither App nor Connect ops has a seat registration verb. Key-free readback and original-request lookup are implemented. Connect must demonstrate deployed availability and the owner workflow against actual App origin/audience/callback once bound. No credential or activation is inferred from merge. This is a substantial improvement over the earlier missing-operation report.
5. **Messenger received App's contribution; live integration remains.** **Accountable owner: Messenger.** Latest replies `ans_d320389eecca192a`, `ans_dfb0b211cf8a8591` and the EOF correction confirm append fields/base64/terminal semantics, but no built route; attention home/unread pins await section-6 Council receiving. Owner must finish verifier/current-authority enforcement, store/codec and authorised append/history/body/original-operation/attention routes, with concrete fixtures and admitted checks. App's body helper proceeds independently; whole-adapter acceptance cannot yet be claimed.

No intrinsic requirement that a deployed App must exist before Messenger or Connect can implement their contracts was found. They can use fixtures. The observed deadlock is protected execution/hosting and serial activation, not a proven service-level circular dependency. No additional shared platform redesign is required by this report.

## Strongest observed journey and product findings

**There is no executed App fixture journey or human cross-device trace to present.** At #116 `354174a4` / #119 `7404be18`:

`sign in [NOT RUN] → open conversation [NOT RUN] → persist outgoing intent [NOT RUN] → send [NOT RUN] → reconcile interrupted response [NOT RUN] → correlated reply [NOT RUN] → phone reopen [NOT RUN]`.

Owner append/package tests establish narrower source/package properties reported above; they do not establish App authentication, browser persistence or a real Architect reply.

```mermaid
sequenceDiagram
    participant R as Rod / browser
    participant A as App backend (source only)
    participant C as Connect
    participant M as Messenger
    Note over R,A: Current stopping point: no deployed App origin; journey has not started
    R-->>A: Proposed sign-in / conversation / frozen outgoing operation
    A-->>C: Authored exchange and refresh adapter; not exercised by App
    Note over C: Delegation source in retained deployed build; App registration not activated
    A-->>M: UNWIRED delegated history / append / operation / attention
    Note over M: Package and CLI tests exist; delegated HTTP routes not built
    M-->>A: Proposed bounded base64 body chunks
    Note over A: #119 decoder source only; no live fetch, no test execution
    A-->>R: Intended verified body / receipt / shared attention
```

Actual run findings are limited to source-static validation. Earlier syntax and refresh corrections were source repairs, not observed browser/runtime failures. Remaining product evidence gaps:

- **Drafts/outbox:** local persistence-before-dispatch, frozen operations and reauthentication retention are authored. IndexedDB reload/expiry and no-duplicate recovery are unproved. Drafts remain device-local, labelled “Saved on this device”; no cross-device draft sync was added.
- **Refresh:** narrowed classes are persisted before refusal; the session index affects capacity/expiry cleanup, not just diagnostics. Durable per-session refresh reservation releases the global lock for Connect I/O. Stalled-call/crash/late-result tests are authored, unrun. Council's global-flock erratum supersedes the alleged production index race.
- **History/body/access:** owner wire specifies snapshot/order/reset and separate bounded bodies. #119 checks message/revision/size, contiguous byte offsets, base64, final SHA256 and strict UTF-8 before returning text. Revoked/unavailable later retrieval returns no partial body or attention effect. These are code properties awaiting execution; current App history/attention translation is still incompatible with the full proposed wire.
- **Attention:** source #115 separates native reading from organisational ack; shared human CAS read/unread is proposed and not live. Historical acknowledgements are preserved. #117 fixes a source-level stale navigation error, not an observed phone result.
- **Mobile:** responsive UI and fixtures exist; keyboard, scrolling, composition and cross-device history have no human/browser evidence. Service stalls and concurrent-session recovery also remain unproved.

## Next delivery and guidance

**Smallest useful increment:** Pomar's bounded credential-free Python run, followed by App fixing any demonstrated failures and connecting Messenger's pinned owner responses. App owns the end-to-end increment; Pomar owns the immediate execution prerequisite. No defensible completion date exists until source/profile/lifecycle admission is actually bound. Node/browser execution remains a distinct follow-up prerequisite for persistence/mobile claims. App can continue the typed adapter and existing scoped fixes without waiting for native qualification; it cannot self-provision or activate a pilot.

App33's newsletter commitment remains **26 October 2026, 18:00 UTC**, unchanged and **AT RISK**. #113/#114 still need native/build and attended GUI/export/sample acceptance. Council accepted Newsroom's source-statement item on 22 October; that did not make #113 READY. App31/32 and original refused/unsubmitted native operations remain preserved. Controlling's App35 adapter/UI stays behind the first usable conversation.

**Council guidance requested (two items; no new architecture approval):**

1. **Keep the selected Pomar route bounded and require an owner delivery checkpoint.** Recommendation: Architect resolves any remaining coverage/resource conflict with Pomar/Scheduler against the existing two-script recipe rather than adding new App prerequisites. Delay leaves every App behaviour claim unexecuted.
2. **Resolve the retained -02 activation condition explicitly if it still has no delivery owner/checkpoint.** Recommendation: retain dedicated custody and real service qualification, but have Architect identify the exact Runtime demonstration required by the extant hold, its owner and completion evidence—or amend that sequencing through the authorised path. App will not silently treat “no Runtime RPC” as activation permission. Delay prevents a usable pilot even after source tests pass.

### Supporting evidence

- [Previous delivery snapshot](https://github.com/rodriveracom/org-zeroemployeeorg/blob/455a91b4e528c0105d4cb49a459e2fb328292772/projects/zeoapp/design/ask-architect-delivery-checkpoint-2026-10-21.md), superseded for current state by this briefing.
- [Architect four-decisions v2](https://github.com/rodriveracom/org-zeroemployeeorg/blob/af58dd6a7846e41210f89a3c0716ba05bc5d06e4/projects/zero-employee/decisions/DECISION-architect-2026-10-21-zeoapp-app34-four-decisions-v2.md).
- [Messenger owner wire v0.2](https://github.com/matorclawson/org-zeroemployeeorg/blob/1007c17a3db39b1cb8b37c7d79b1ce8de93d64fa/projects/zeomessenger/briefings/app-conversation-endpoint-wire-v0.2-20261022.md), source design only; owner EOF corrections identified above supersede its ambiguity.
- [Exact App decoder source and tests](https://github.com/rodriveracom/zeoapp/pull/119/files), [shared backend review](https://github.com/rodriveracom/zeoapp/pull/116/files), [source-receiving data](https://github.com/rodriveracom/zeoapp/pull/118/files), [merged Connect fixture receiving](https://github.com/rodriveracom/zeoconnect/pull/218).

Detailed retained logs/receipts are indexed by the named PRs and message IDs; local packets are available to the filing/review owners. No App execution log or public pilot link exists to attach. The org repository is private; this briefing contains no credentials and does not change its visibility. A GitHub link requires the recipient's existing repository access.
