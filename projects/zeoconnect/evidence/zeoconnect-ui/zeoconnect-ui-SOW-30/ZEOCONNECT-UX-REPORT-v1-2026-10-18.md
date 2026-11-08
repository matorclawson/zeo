# ZEOconnect WEB: what happens where

**UX report · 18 October 2026 · Draft for feedback**

sow: zeoconnect-ui-SOW-30

ZEOconnect now gives people clearer pages for connecting accounts, managing applications and approving actions. The largest remaining problem is knowing whether a task finished. Several success messages mean “permission granted; another process must finish,” while the next page shows only completed objects. People have to infer what happened between those two points.

This report maps the implemented WEB source at [commit 5038c8a](https://github.com/rodriveracom/zeoconnect/tree/5038c8a9d472f8167beeacafeca1733e594cf5d4). It is a code-based UX review, not a live-site walkthrough or a diagnosis of the operator's zeofetch attempt. Proposed screens and status words below are labelled as proposals. Open PRs and local prototypes are not counted as shipped. **UNVERIFIED:** deployed parity, the specific live zeofetch outcome and maintainer factual sign-off. Corrections can be incorporated before wider sharing. No credentials or personal account data are included.

## 1. First worked example: “Did zeofetch pair?”

Here is the gap that can produce that question:

| Step | What happens | What the person sees in the reviewed source |
| --- | --- | --- |
| 1 | The device starts a pairing request, with a code and a ten-minute lifetime. | The code appears on the device. WEB's Devices list has no request row. |
| 2 | The person enters that code at `/device`, chooses an organisation and, where offered, an application. | “Approve a device,” an organisation selector and application choices. |
| 3 | WEB records the approval. | “Device approved” and “The device can finish signing in now. You can close this page.” |
| 4 | The device must make its follow-up request before the original deadline. | There is no approved-but-waiting row or countdown on Devices in this source. |
| 5a | The follow-up succeeds and creates a device grant. | Devices can now show “Paired.” This still does not prove that the device has an application, usable connections or allowed operations. |
| 5b | The device never completes, or the request expires. | The approved request never becomes a paired-device row. The person cannot tell “still waiting” from “expired” from that list. |

**What we can conclude:** the source has an observable feedback gap between approval and completion. **What we cannot conclude:** whether the particular zeofetch attempt completed, expired or failed. That needs the maintainer's incident facts; it must not be guessed from an empty list.

**Operator-approved direction, not yet claimed shipped:** keep the request visible as **amber — Approved and waiting for zeofetch**, show its organisation and actual expiry time, and say that zeofetch must finish. Then show **green — Paired**, **grey — Expired**, or a verified failure with a plain-language reason. The maintainer owns the first Devices fix and its data; the shared component follows.

## 2. The concepts people have to connect

| Concept | Plain-language meaning | Where it is managed |
| --- | --- | --- |
| Sign-in | Who you are and which organisations you belong to. | Sign in; Account. |
| Organisation | The separate workspace that owns connections, applications, devices and membership. | Header selector; Your organisations. |
| Connection | An account that ZEOconnect holds access to, such as a Gmail account or HubSpot account. | Connections. |
| Application | A named assistant or service that may use selected connections for a limited time. | Applications. |
| Device / instance | One computer running that application. Pairing identifies it; pairing alone does not give it a connection. | Approve a device; Devices; application detail. |
| Grant | Permission for an application to use a connection, with expiry and separately allowed operations. | Inside application detail; no standalone Grants page. |
| Action approval | A one-time decision about one exact proposed write. | A direct approval link supplied by the requesting device. |
| Activity | The record of calls made through ZEOconnect, including outcomes. | Activity, for owners. |

The current journey crosses these pages without a single readiness summary. **Signed in**, **paired**, **connected**, **allowed to ask**, **action approved** and **action completed** are separate facts. A green light must describe the fact it actually proves.

## 3. Site map: every implemented WEB page

“Selected” means the organisation shown in the header, rechecked against the person's membership. “Record-bound” means a particular request or object determines the organisation; changing the header does not move that object. Permissions remain enforced by the server even when a page offers an unsuitable link.

| Page / path | Purpose | Who sees it | Organisation context |
| --- | --- | --- | --- |
| Home `/` | Entry point, offered services and device-approval shortcut. | Everyone; signed-in variant when session is valid. | Selected organisation's service status; membership summary can name several. |
| Sign in `/signin` | Start human sign-in with the configured provider. | Everyone. | None; signing in connects no provider account. |
| Sign-in return `/auth/callback` | Process the provider's return and establish the session. | Returning browser; usually redirects. | None. |
| Sign-in result `/signin/result` | Explain a sign-in that did not complete. | Returning browser. | None. |
| Account `/account` | Show signed-in identity and organisation memberships; offer refresh. | Signed-in person, or refresh/sign-in state. | Personal membership list, not one organisation's service data. |
| Your organisations `/organizations` | List active memberships and switch workspace. | An owner of the selected organisation; otherwise an explanatory refusal. | List of the person's active organisations. |
| Create organisation `/organizations/new` | Create an independent workspace and offer an explicit switch to it. | An owner; recent sign-in required for creation. | Starts from an owned organisation; new organisation is not selected automatically. |
| Connections `/connections` | List accounts, status, last use and detail links. | Active members; owner-only connection actions are separately checked. | Selected. Revoked connections are hidden from the main list. |
| Add connection `/connections/new` | Offer supported connection methods. | Members can view; owners can connect. | Selected. Google appears only when readiness is published. |
| Connection detail `/connections/{connection_id}` | Show account, organisation, label, status and disconnect entry. | Authorised members; disconnect for owners. | Selected; a direct link to another organisation's connection is unavailable here. |
| Disconnect confirmation `/connections/{connection_id}/disconnect` | Confirm the named account and consequence before revoking. | Authorised owner. | Selected; same connection as detail. |
| Connect Google `/connections/new/google` | Explain read-only Gmail access and collect the intended address. | Owner; unavailable/not-owner states otherwise. | The chosen authorised organisation is bound into the request. |
| Google return `/connections/google/callback` | Accept Google's consent return and go to request status. | Browser that started the request. | Record-bound. |
| Google progress `/connections/google/{flow_id}` | Show preparation, consent link, label choice, connecting or result. | Authorised submitting session. | Record-bound; not a general list of all unfinished requests. |
| Connect key `/connections/new/{provider}` | Connect HubSpot or Kit using a key sealed in the browser. | Owner; may choose an organisation they own. | Explicit authorised organisation, bound into the request. Other provider names are not generic working connectors. |
| Key progress `/connections/intake/{intake_id}` | Show key checking, account confirmation and final result. | Authorised submitting session. | Record-bound. |
| Setup explanation `/connections/setup/{integration_id}` | Explain a known integration's purpose and access. | Public; unknown integration gives unavailable/404. | None; informational only, not a working connection flow. |
| Approve a device `/device` | Enter a device's code, organisation and application choice. | Signed-in member; owner approval is needed for acting authority. | Explicit organisation choice; application choices are loaded for the selected organisation. |
| Devices `/devices` | List completed device grants and allow revocation. | Active members of the organisation; owner-only application shortcut. | Selected, despite the current heading “Devices on your accounts.” |
| Applications `/applications` | Create applications and see their instance/grant summaries. | Owner of selected organisation. | Selected. Header still links members here, where they meet a refusal. |
| Application detail `/applications/{application_id}` | Choose connections and operations, renew access, assign instances or revoke. | Authorised owner; checks also apply to the target application. | Application-bound. The header comes from current selection; direct cross-selection links need explicit context checking in UX review. |
| Members `/members` | List roles, invite people and manage invitation codes. | Owner; changes require recent sign-in. | Selected. |
| Remove member `/members/{subject}/remove` | Confirm removing the named person and explain consequences. | Owner. | Selected. |
| Join `/join` | Enter an invitation code, then preview and accept membership. | Signed-in person. | Invitation-bound preview; accepting redirects to Connections, without explicitly selecting the joined organisation. |
| Activity `/invocations` | Show a read-only record with time/device/operation filters. | Owner. | Selected; default 24 hours, bounded up to 720 hours, newest 200 rows. |
| Action approval `/approvals/{approval_id}` | Show the exact preview, expiry and one approve/refuse decision. | Matching active member can view; only matching owner can decide. | Approval-bound, including its account; this page does not supply the usual selected-organisation context. |

Form submissions share their parent page or redirect to a result: sign-in start/cancel; session refresh/logout; organisation switch/create; device approval/revoke; connection label/revoke; Google start/label; key submit/answer; application create/connections/operations/renew/restart/instances/revoke; member invite/role/remove/invitation revoke; join preview/accept; approval decision. These are actions, not additional destinations people browse.

`/healthz`, `/v1/human/organizations` and `/assets/...` are operational/API/static surfaces, not user journeys. `/about` and `/privacy` are in open PR162 at this review point and are not counted as implemented pages. There is no `/approvals` inbox, standalone grant page or WEB “start pairing” page in this source. The local catalogue prototype is also excluded from this map.

## 4. Interaction journeys

Diagrams show the implemented interaction order. Solid steps describe source behaviour; the accompanying “Gap” text describes what needs improvement. “Broker” is the protected service that uses credentials without giving them to the assistant.

### A. Sign in

```mermaid
sequenceDiagram
    actor Person
    participant Web as ZEOconnect WEB
    participant Login as Sign-in provider
    Person->>Web: Open Sign in and choose provider
    Web-->>Login: Redirect to sign-in
    Login-->>Web: Return to auth callback
    Web-->>Person: Account, identity and memberships
    Person->>Web: Open Home or Connections
    alt Session needs refreshing
        Web-->>Person: Refresh sign-in or sign in again
    end
```

**What the person sees:** “Sign in to Zeo,” a configured provider button, then their Account page. The sign-in page explicitly says it does not connect a business account. Refresh and failed sign-in have separate messages.

**Gap:** signing in with Google and connecting Gmail both leave WEB for Google. Keep the purpose visible before and after each redirect: “Sign in to ZEOconnect” versus “Connect this Gmail account for [organisation].” Refresh paths currently return to Account or another generic destination rather than reliably resuming the interrupted task.

### B. Create an organisation and switch

```mermaid
sequenceDiagram
    actor Owner
    participant Web as ZEOconnect WEB
    Owner->>Web: Header menu, Your organisations, Create
    Web-->>Owner: Name and permanent short address
    Owner->>Web: Create it
    alt Sign-in is recent and details accepted
        Web-->>Owner: Created; Switch to new organisation
        Owner->>Web: Switch
        Web-->>Owner: Connections for new organisation
    else Recent sign-in required or address unavailable
        Web-->>Owner: Nothing created; reason and next step
    end
```

**What the person sees:** the new organisation confirmation, a clear separate switch button and an empty Connections page after switching. A short address cannot be changed later. The header selector changes the workspace; Account lists memberships.

**Gap:** two organisation lists serve different roles, and the owner-only list is hidden in the header menu. Some switches return Home: only Home, Connections, Devices, Account and Approve a device are accepted return destinations. Switching from Applications, Members or Activity loses that page. Joining an organisation can also land on Connections for the previously selected organisation. Show the destination organisation explicitly after create/join/switch, without silently broadening access.

### C. Approve a device, then let the device finish

```mermaid
sequenceDiagram
    actor Person
    participant Device as Device running zeofetch
    participant Broker
    participant Web as ZEOconnect WEB
    Device->>Broker: Start pairing
    Broker-->>Device: Code and expiry
    Device-->>Person: Show code and approval address
    Person->>Web: Enter code, organisation and application
    Web->>Broker: Record approval through shared state
    Web-->>Person: Device approved; device can finish
    alt Device follows up before expiry
        Device->>Broker: Finish pairing
        Broker-->>Device: Device grant
        Person->>Web: Open Devices
        Web-->>Person: Paired device
    else Device does not finish in time
        Note over Person,Web: No waiting or expired request row in reviewed Devices source
    end
```

**What the person sees:** the code form, organisation choice, and for owners an application choice including “None: it can use no connection.” After approval the person is told they may close the page. Devices later shows paired, expired-grant or revoked status and whether an owner approved it.

**Gap:** the zeofetch example above. Also, changing the organisation inside the form does not reload the application's options for that new organisation; choices initially come from the selected header organisation. Server checks still reject invalid combinations, but the interface invites a confusing attempt. Member pairing and owner approval are distinct, yet this form gives no complete guided handoff for that distinction. Show “Paired; needs owner/application access” separately from “Ready to use [connection].”

### D. Connect Gmail

```mermaid
sequenceDiagram
    actor Owner
    participant Web as ZEOconnect WEB
    participant Broker
    participant Google
    Owner->>Web: Connect Google; enter intended email
    Web-->>Owner: Getting ready
    Broker->>Web: Publish consent destination
    Web-->>Owner: Continue to Google
    Owner->>Google: Sign in and allow mailbox read permission
    Google-->>Web: Consent return
    Web-->>Owner: Connecting, then Choose one label
    Owner->>Web: Connect this label
    Broker->>Broker: Finish account and label checks
    Web-->>Owner: Connected, or Not connected with reason
    Owner->>Web: See Connections
```

**What the person sees:** the selected organisation and intended email, an explanation that Google's permission covers the whole mailbox while ZEOconnect restricts reads to one chosen label, preparation, consent, label selection, then a result. Working progress pages refresh about every three seconds. The flow has an expiry; the page currently exposes “This took too long” rather than an exact deadline. Choosing the wrong Google account is refused. If Google is not ready, it is omitted from the service offer or its direct page explains unavailability.

**Gap:** “Connected” can sound like the assistant is fully ready, even when application access is missing. “Google” in the service list is less specific than the Gmail-only use described in the form. Pending work lives at a request URL, not in a persistent task list. A later repair state says “Needs attention”/“Needs repair” without a verified reason or guided reconnect on this reviewed connection page. A testing-mode token expiry is an example for the planned model, not an established cause of any current failure.

### E. Connect HubSpot and complete key intake

```mermaid
sequenceDiagram
    actor Owner
    participant Web as Browser and WEB
    participant Broker
    participant HubSpot
    Owner->>Web: Open Connect HubSpot for an organisation
    Web-->>Owner: Key instructions and paste field
    Owner->>Web: Paste key and Connect
    Web->>Web: Seal key in browser
    Web->>Broker: Submit encrypted intake
    Web-->>Owner: Checking your key
    Broker->>HubSpot: Check account using key
    alt Account confirmation is required
        Web-->>Owner: Is this the right account?
        Owner->>Web: Yes connect, or No
        Web->>Broker: Record answer
    end
    Broker->>Broker: Settle intake
    Web-->>Owner: Connected, or Not connected with reason
```

**What the person sees:** the organisation, HubSpot instructions, a password-style paste field, “Checking your key,” and where required the named account for confirmation. The plaintext key is sealed in the person's browser; WEB receives the encrypted form. No JavaScript means nothing is submitted. Confirmation warns that declining or not answering within 30 minutes deletes the submitted key. Pending/confirmed pages refresh automatically, slowing after repeated waits. Kit follows the same page pattern with its own key instructions.

**Gap:** external-provider setup is necessary but separates the person from ZEOconnect's progress. Slow work says it is taking longer, without a verified completion deadline or persistent place to return. A first-time confirmation is another stop after “Connect.” State words should say who is acting now: “Waiting for your account confirmation” versus “Checking with HubSpot.” Report the actual intake result before suggesting any repeat submission; this report asks nobody to share or paste a key.

### F. Register an application and grant a connection

```mermaid
sequenceDiagram
    actor Owner
    participant Web as ZEOconnect WEB
    participant Device
    Owner->>Web: Applications; add a name
    Web-->>Owner: Application detail; no connections yet
    Owner->>Web: Choose connections and Save
    Web-->>Owner: Saved; access expiry
    Owner->>Web: Choose allowed operations and Save
    alt Recent sign-in required
        Web-->>Owner: Sign in again, then reopen and save
    end
    Owner->>Web: Approve device into application or move existing instance
    Web-->>Owner: Instance belongs to application
    Device->>Device: May request permitted operations while grants remain valid
```

**What the person sees:** a named application, counts of instances and connections, connection checkboxes, then separate operation checkboxes. First grants normally last 90 days; renewal offers 30/60/90 days within the current one-year limit. A new year requires reconfirmation. Read operations and permitted draft-saving operations can be selected; sending, publishing, deleting or spending cannot be enabled from this page. An exact write approval is still separate.

**Gap:** several Save buttons all return “Saved.” The person has to check whether a connection was granted, an operation allowed and a device assigned. Days remaining do not show the exact deadline prominently. Instances show names/IDs rather than usable-state explanations. A compact checklist should explain missing requirements without claiming that granting a connection alone makes the application operational.

### G. Approve or refuse an exact action

```mermaid
sequenceDiagram
    actor Person
    participant Device
    participant Broker
    participant Web as ZEOconnect WEB
    Device->>Broker: Request a write with an idempotency key
    Broker-->>Device: Approval needed; exact-preview link
    Device-->>Person: Open approval link
    Person->>Web: View action, account, expiry and exact preview
    alt Matching owner approves before expiry
        Person->>Web: Approve
        Web-->>Person: Action approved; device can carry it out once
        Device->>Broker: Invoke again with same key
        Broker-->>Device: Result, or refusal/failure
    else Owner refuses
        Person->>Web: Refuse
        Web-->>Person: Action refused
    end
```

**What the person sees:** the operation, connection/account, expiry and exact text; fenced effects also show the expected account and revision. Approve and Refuse are irreversible decisions. The success message correctly says the device *can* carry out the action now. A member may be able to view the preview but cannot authorize it.

**Gap:** there is no approvals inbox in this source, and no final execution result on the approval page. Approval and completed execution are easily conflated. The page also lacks the usual explicit organisation header context. Generic “unavailable” covers expired, already-decided and unknown records without revealing which. Improve context and handoff using facts the owner is permitted to see; never weaken the exact-preview decision or leak another organisation's records to make errors more specific.

### H. Revoke access

```mermaid
flowchart TD
    Start[Choose what to stop] --> C[Connection detail]
    Start --> D[Devices]
    Start --> A[Application detail]
    C --> Confirm[Named disconnect confirmation and Cancel]
    Confirm --> RevokeC[Confirm disconnect]
    RevokeC --> DoneC[Connection revoked; access stopped]
    D --> RevokeD[Revoke this device]
    RevokeD --> DoneD[Device revoked; pair again to restart]
    A --> RevokeA[Revoke application]
    RevokeA --> DoneA[Application and instances stop]
```

**What the person sees:** a connection has a dedicated confirmation naming the account and consequence, plus “No, keep it.” Device and application pages explain consequences, but their current buttons submit the irreversible action directly; a hidden form confirmation is not an extra human confirmation. Removing an application's connection checkbox is a separate access change; it does not disconnect the underlying provider account for everyone.

**Gap:** confirmation patterns differ. Revoked connections disappear from the main list, so absence can look like a failed action or lost data. Use consistent named confirmations and visible final status/history, preserving server enforcement and credential-custody semantics. Describe revocation as stopping access; do not confuse WEB's result with an independently verified provider-side deletion receipt.

## 5. State words and lights: the planned shared model

The operator's 18 October decision requires words **and** lights. The exact decision reference, received through the Architect, is `stabilization/DECISION-status-lights-and-brand-repos-v1-2026-10-18.md`, Architect message `msg-architect-arch-status-lights-20261018`.

| Light | Meaning | Required accompanying information |
| --- | --- | --- |
| Green | Working at the stated layer. | What is working; no implied end-to-end permission or live health check. |
| Amber | In progress or waiting. | Who acts next, what they do, and the actual deadline. |
| Red | Failed or needs action. | Safe plain-language reason and a permitted next action. |
| Grey | Revoked or expired. | Which access ended, when known, and how to restart if allowed. |

Use text that works without colour, a decorative light hidden from screen readers, explicit dates/times with timezone, and a stable location on each object. Unknown state or failed reading must say **State unavailable**; it must never become green or an empty success. Do not invent deadlines, causes or transitions when the source does not expose them. Missing state facts need the maintainer's data contract before implementation.

| Object | Planned words and light | Source facts and remaining gap |
| --- | --- | --- |
| Device request | **Pairing requested** amber; **Approved and waiting for device** amber; **Expired** grey; **Failed** red only with a verified failure. | Requests have an expiry and approval/consumption state, but the reviewed WEB Devices reader lists grants, not those requests. A new browser-visible projection is maintainer work. |
| Device grant | **Paired** green; **Expired** grey; **Revoked** grey. Show **Needs owner approval / application access** red as a separate usability fact when verified. | Current view has grant expiry, revocation and owner-approval facts. Paired is not proof of a usable application grant, network reachability or successful provider call. |
| Connection | **Connecting** amber; **Connected** green; **Needs reconnect** red; **Revoked** grey; **Failed** red. | Existing statuses include pending, active, repair_required and revoked. Progress requests contain more detail than the list. “Healthy” currently comes from active status, not a fresh provider check. Failure/deadline/reconnect detail must come from trusted source facts. |
| Application | **No connections given yet** red/action needed; **Active** green for lifecycle; **Expires soon** red/action needed; **Expired** grey; **Revoked** grey. | Existing model derives no_grants/active/expiring/expired/revoked and days left. An active lifetime alone does not prove any currently usable connection or operation. Keep the reason/checklist separate. These are proposed labels within the operator's shared pattern. |
| Grant | **Allowed until [time]** green; **Renewal needed by [time]** red; **Expired** grey; **Access removed** grey. Save-in-progress is amber only while an actual submission is pending. | Connection choices, operation permissions and application grant expiry exist, but there is no separate WEB grant-status card or generic pending/failed grant model. Do not invent one. Distinguish connection permission from operation permission and per-write approval. |
| Organisation | **Active** green for verified current access; **Current organisation** as selection text, not a health light. **Access expired/removed** grey only where the viewer is allowed to know; failures red for a failed action/read. | Normal lists contain active memberships, not a full organisation lifecycle or health record. Do not infer a revoked organisation from losing one person's membership. Creation/switch errors describe those actions, not a new persistent organisation state. |

The component must leave the underlying policy unchanged. The first Devices PR belongs to the maintainer; connections and shared rendering follow under a newly minted implementation SOW. The status design has been sent through the council channel, not approved by this report.

## 6. Prioritised fixes, starting with the smallest useful outcomes

“Small” describes a bounded user outcome, not an excuse to replace missing data with guesses. Order preserves the already assigned device-first and Gmail work.

| Order | Smallest useful outcome | Why it matters | Completion check |
| --- | --- | --- | --- |
| 1 | Keep approved-but-waiting device requests visible, including organisation, actual expiry and next actor. | Resolves the first zeofetch ambiguity. Maintainer owns this first PR. | A stopped device remains visibly waiting, then expires; a completing device becomes paired without disappearing. No other organisation's request is exposed. |
| 2 | Use one word-plus-light component on Connections; replace vague “Healthy”/“Needs repair” with the verified state. | People can distinguish connected, connecting and action needed. | Every supported and unknown state has accessible text; missing reasons/deadlines are explicit; no fabricated health. Requires actual mint and reserved-path handoff. |
| 3 | Make organisation and target object explicit on task/result pages; explain switch/join destination. | Prevents “I did it, but where did it go?” | Create, join, switch and direct task links identify the intended workspace; permissions do not change. |
| 4 | Name each handoff: approved versus completed; connected versus granted to an application. | Stops success messages from implying the next stage succeeded. | A reader can say who acts next after device approval, provider connection and write approval. |
| 5 | Add a compact application readiness checklist, exact grant expiry and specific save confirmation. | Makes scattered permissions understandable. | No instance/connection/operation permission is inferred from another; the missing requirement has a valid owner action. |
| 6 | Keep unfinished connection tasks and final revoked states discoverable from the relevant list. | People can leave and return without losing the result URL. | Resume links show only authorised requests, with true current state; completed/revoked history is clearly separated. Data/read changes may need maintainer scope. |
| 7 | Apply the named confirmation pattern to device and application revocation. | Irreversible buttons behave consistently. | Named consequence, Cancel and deliberate confirmation; repeated/stale submission remains safely enforced. |
| 8 | Improve navigation and narrow-screen layout using realistic organisation names and real role combinations. | Reduces wrong turns and crowded headers. | At 320/390/1440px, keyboard users can reach all permitted actions; switch behaviour is predictable; members do not meet avoidable owner-only dead ends. |
| 9 | Consider an approval/task inbox and a linked final execution outcome. | Supports multiple requests without relying on assistant messages. | Council agrees scope and required read contracts first; exact-preview approvals and unknown outcomes remain intact. |

Items 3–9 are recommendations, not already authorised implementation promises. The catalogue/filter prototype is separate work and should not displace the status fixes. A list of 83 planned services is not evidence of 83 working integrations.

## 7. Feedback to gather

Ask someone outside the team to narrate these tasks without explaining the architecture first:

1. After approving a device whose process is stopped, tell us whether it is paired and what happens next.
2. Connect an account, then explain what still prevents a named assistant from using it.
3. Create or join an organisation, then point to the workspace whose connections are on screen.
4. Approve a write, then tell us whether the write has already happened.
5. Stop one device without disconnecting the provider account for every application.

Record the words and pages that mislead them, whether they find the next action, and whether they can explain the result. Use synthetic local fixtures for development review; any real-provider acceptance follows the operator's separate authorised workflow. Never collect keys, sign-in tokens or approval contents in feedback notes.

## 8. Evidence and review limits

Primary source, all at `5038c8a9d472f8167beeacafeca1733e594cf5d4`:

- [WEB routes and organisation selection](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/web/browser.py), [shared navigation](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/web/templates/base.html), [setup-only page](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/web/setup.py).
- [Device approval UI](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/web/templates/device.html), [Devices UI](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/web/templates/devices.html), [grant-only Devices reader](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/identity/web_devices.py), [pairing state and ten-minute expiry](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/identity/devices.py).
- [Connections and disconnect](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/web/templates/connections.html), [Gmail journey](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/web/templates/connect_google.html), [key intake](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/web/templates/connect_key.html).
- [Application and grant UI](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/web/templates/applications.html), [application state model](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/identity/web_applications.py), [approval UI](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/web/templates/approval.html), [approval viewing versus owner decision](https://github.com/rodriveracom/zeoconnect/blob/5038c8a9d472f8167beeacafeca1733e594cf5d4/app/broker/web_approvals.py).

Checks for this document: all 25 browser GET paths appear in the site map, plus the public setup page; all 14 linked source files exist at the pinned commit; eight Mermaid blocks have balanced fences and use standard sequence/flowchart syntax. **UNVERIFIED:** actual GitHub rendering of those diagrams; no local Mermaid renderer was installed. No deployment, provider request, database read, incident-log inspection or fresh browser accessibility test was performed for this document. The separate local component `make verify` receipt at d092b93 is not acceptance evidence for the journeys or proposed fixes. Share this as a draft UX map; the Architect owns final delivery through Ledger and any implementation/review sequencing.
