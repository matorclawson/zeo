**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Source:** feedback on ZEOCONNECT-UX-REPORT-v1-2026-10-18, passed to the Architect by the operator at about 18:50 UTC, recorded as product direction for ZEOconnect WEB and its agent interfaces.

# FEEDBACK: ZEOconnect UX, product direction (v1)

The feedback, as given:

---

**ZeoConnect should feel like the control centre for access across the ZEO: connect an account once, give an application the access it needs, and always see what is working, what is waiting, and what needs you.** Agents should get the same clarity through structured interfaces.

The report identifies the central UX problem correctly: approval, connection and execution are separate events, but the interface leaves people to reconstruct what happened. Its proposed fixes are sound. However, they need a stronger product direction to become a coherent, attractive experience.

This feedback is based on the supplied source-based report. I have not seen the deployed UI, so the visual recommendations below are a proposed direction, not a judgement of its current appearance.

**1. Organise the product around the questions people actually ask**

The underlying model—organisations, connections, applications, instances and grants—is necessary. People should not need to learn it before completing a task.

The main navigation should be:

| Destination | Question it answers |
|---|---|
| **Overview** | Is my access set up, and does anything need me? |
| **Connections** | Which external accounts are connected? |
| **Applications** | What can each application use and do? |
| **Requests** | What needs approval, or is still being set up? |
| **Activity** | What happened, and did it finish? |

Put **Devices** within Applications, with an organisation-wide device view accessible from there. Put membership and workspace administration under **Settings**. Keep the organisation selector prominent and persistent.

Devices remain important, but they should not compete with applications and connected accounts as the primary way people understand the product.

An authenticated home page should become the Overview. A service catalogue belongs under **Add connection**, rather than dominating the operational home.

**2. Make the Overview useful in five seconds**

Avoid a dashboard of decorative totals. "12 connections" says less than "Your newsletter application needs its Gmail access renewed."

The Overview should contain:

- **Needs your attention:** approvals, reconnection requests and access renewal, with a direct action.
- **Setup in progress:** pairing and connection tasks, showing who acts next and the actual deadline.
- **Applications:** a compact summary of their configured access and any blockers.
- **Recent activity:** meaningful outcomes, including failures and unresolved execution.

Use names and consequences in the copy:

> **ZeoNewsroom needs Gmail access renewed**
> Its access expires tomorrow at 18:00 London time.
> **Review access**

The desired experience is: **I know whether I need to act without opening several pages.**

**3. Turn application setup into one guided journey**

The existing sequence of connection checkboxes, operation checkboxes and separate Save buttons exposes too much implementation structure.

Provide a guided **Set up application access** flow:

1. Name or select the application.
2. Choose the connected accounts it needs.
3. Review what it may do with each account.
4. Choose the access duration.
5. Pair or assign its running instance.
6. Show the completed setup and any remaining requirements.

Allow **Connect another account** inside this journey, returning to the same application afterward. Reauthentication must also return to the interrupted step.

Offer understandable permission descriptions alongside technical operation names. For example, "Read messages from the selected Gmail label" is more useful than an unexplained operation identifier. Any presets must expand into the exact permissions before saving.

The final page should explain the result:

> **ZeoNewsroom has access to read this Gmail label.**
> Access ends on [date and time].
> No successful request has been recorded yet.

That is more useful and more honest than either "Saved" or an unqualified "Ready."

**4. Give every connection an unmistakable identity and a clear impact view**

A connection should be represented by **service + account + organisation**, not just its provider logo.

Its detail page should answer:

- Which account is this?
- What access does ZeoConnect hold?
- Which applications can use it?
- What may each application do?
- When was it last successfully used?
- Does anything need repair?
- What will stop working if I disconnect it?

Separate **credential status**, **configured application access**, and **last observed success**. An active database record is not evidence that a provider is reachable now.

For Gmail, use **Gmail** as the service name while explaining Google's role in authorisation. Keep the whole-mailbox consent versus label-restricted use distinction visible in plain language.

Reconnection should normally repair the existing connection and preserve its relationships, subject to account-identity checks. It should not force users to recreate application setup or silently substitute a different account.

**5. Promote Requests from a later consideration to a core milestone**

I would change the report's priorities here. A persistent Requests area is central to an access hub.

It should make these discoverable:

| Request | What must remain visible |
|---|---|
| Device pairing | Requested → approved, awaiting device → paired, expired or failed |
| Account connection | Preparing → awaiting person/provider → connected or failed |
| Action approval | Awaiting decision → approved/refused → execution outcome, when known |
| Access request | Requested permissions → owner decision → resulting access |

Start with the supported pairing and connection states; add the others as their authoritative data becomes available. Do not build a competing workflow engine merely to populate this screen.

**Approval pages must remain useful after approval.** They should show "Approved; waiting for the application," then the recorded execution outcome. If completion cannot be established, say so. Never encourage a blind retry of a potentially completed write.

Every task needs a stable, authorised return link. Closing a tab must not make work disappear.

**6. Make agent experience a first-class product surface**

For agents, ZeoConnect should offer a predictable loop:

**Discover permitted capabilities → check prerequisites → request access if needed → invoke → observe the outcome.**

An agent should be able to determine, within its authorised scope:

| Agent question | Required answer |
|---|---|
| Who am I acting as? | Organisation, application and instance identity |
| What can I do? | Available operations, account scope and relevant restrictions |
| What is missing? | Specific unmet prerequisites |
| Who must act? | Agent, owner, provider or service |
| How do I resume? | Stable request identifier and permitted next step |
| Did it finish? | Execution state and result, distinct from approval |

Use stable machine-readable states and reason codes, accompanied by human-readable explanations. Responses should provide appropriate retry guidance, expiry, and an owner-action URL where needed.

**Agents should never have to scrape UI text, interpret status colours, or ask Rod to paste a provider secret into their conversation.**

The zero-`.env` promise also needs to cover onboarding and recovery. Provider credentials stay inside ZeoConnect's custody; agents receive brokered capabilities. Any identity material required by the runtime must be provisioned and managed through the supported pairing/runtime mechanism, without manual secret copying.

For key-only providers, an owner may still need to enter a key once in ZeoConnect's protected intake. The promise should be precise: **connect credentials centrally; never distribute them through application configuration, repositories or agent chats.**

Prefer shared authoritative state definitions for WEB and agent responses so they cannot disagree about whether something completed.

**7. Establish a deliberately polished visual system**

The visual direction should be **calm, precise and spacious**, with strong typography and restrained colour. An access hub should feel trustworthy and easy to scan.

I recommend:

- A stable desktop sidebar and a compact header with organisation context.
- One clear page title, short explanatory subtitle and primary action.
- Provider icons as recognition aids, with account names given greater prominence.
- Consistent rows for operational lists; cards for summaries and guided setup.
- Generous spacing, restrained borders and a consistent corner radius.
- A single accent colour for primary actions; semantic colours reserved for status.
- Progressive disclosure for IDs, raw operation names and diagnostic detail.
- Mobile layouts that keep account identity, status and next action together.

Use the established brand assets and tokens. Review a small set of representative screens together before styling every route independently.

Status lights should be small, consistently placed and accompanied by text. Avoid making a whole card green because one prerequisite is satisfied.

I also recommend refining the proposed status model: **a new application with no connections is an ordinary setup state, not necessarily an error.** Within the agreed colour policy, use amber when setup is awaiting action; reserve red for verified failures or blockers requiring intervention. Lifecycle, readiness and attention should not be compressed into one badge.

**8. Make safety understandable through consequences**

Keep the named confirmation pattern, but show the actual impact:

> **Disconnect this HubSpot account?**
> These three applications will lose access: […].

Distinguish removing access from one application, revoking one device, and disconnecting an account globally. These actions need different wording.

Successful changes should remain visible. A revoked connection belongs in accessible history, not unexplained disappearance.

Role-aware navigation should eliminate avoidable dead ends. Where a member cannot make a change, show who can and provide a request or handoff route where supported.

**My recommended delivery sequence**

1. **Finish the already assigned device visibility and connection-status work.**
2. **Fix context and continuity:** organisation identity, dependent application choices, task resumption and specific outcomes.
3. **Deliver one complete application onboarding journey**, including credential-free agent setup.
4. **Introduce Requests and linked execution outcomes**, backed by authoritative state.
5. **Apply the shared visual system** across Overview, Connections, Application detail, Requests and approval.
6. **Validate human and agent recovery**, not only the happy path.

For the next council review, bring screenshots at desktop and mobile sizes, a short interaction recording, and matching agent responses for the same scenarios. Include stopped pairing, expired access, wrong-account selection, provider failure and an approved action whose execution is still unknown.

**The acceptance standard is that a person or agent can identify the current state, the next actor, the next action and the eventual outcome without reconstructing the architecture.** That is what will make ZeoConnect feel both beautiful and dependable.
