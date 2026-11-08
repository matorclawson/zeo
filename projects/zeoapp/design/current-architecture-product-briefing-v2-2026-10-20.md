# Zeo App architecture and product briefing v2

20 October 2026 · Prepared for Rod and external technical review · Facts checked through 04:33 UTC

**Zeo is moving toward shared application services with native macOS, web and mobile web clients.** Zeo App owns the client-facing application backend and web client as well as macOS. The backend will compose existing services; it will not become another message store, identity issuer or organisational authority.

The first delivery is a responsive **Ask Architect conversation**: sign in, open a known authorised conversation, read and send, receive the correlated response, and reopen the same conversation on a phone while the Mac App is closed. Company and project selection is added where canonical mappings exist; missing classification must not prevent an otherwise authorised conversation from opening.

**That browser journey is not implemented or deployed yet.** Today’s product is a substantial native workspace with local writing and recovery, a direct Messenger mailbox and older Runtime-backed project workflows. Since v1, the main progress has been agreement on service boundaries, identity and conversation behaviour, plus qualification of an existing storage transaction that avoids waiting for a new message store. The service adapters, browser interface and native adoption remain delivery work.

This is a self-contained successor to [v1](https://github.com/rodriveracom/org-zeroemployeeorg/blob/aff0c4f1514299455926b311e6ad702e342c81b6/projects/zeoapp/design/current-architecture-product-briefing-2026-10-20.md). It corrects v1’s treatment of native read/acknowledgment, generic reply idempotency and the organisational directory as a prerequisite. Source references describe implementation; owner-reported tests, deployment observations and Rod’s acceptance are identified separately. The org repository and linked source repositories are private; external reviewers need access or an exported copy.

## What changed since v1

| Topic | Current decision or finding | Delivery state |
|---|---|---|
| Application layer | App owns one same-origin backend, the responsive web client and native experience, within the existing App project. It composes identity and authorised conversation views and returns typed failures. | Operator direction approved; backend and browser client not built. |
| First workflow | Use direct Messenger Ask Architect. Open a known authorised conversation without waiting for a complete directory. | Scope agreed; portable human access is missing. |
| Browser identity | Connect authorization-code flow with PKCE, backend-only tokens, a stable grant and reusable delegation tokens. Messenger checks current authority for every action. | Council and owners agree the design; exact wire fixtures, registry, keys and endpoints are not yet delivered. |
| General replies | The installed legacy reply command ignores the caller’s `--id`, uses a fixed parent/seat answer operation and permits one answer per message. It is not general conversation append. | Exact source inspected; Messenger independently confirmed behaviour on a throwaway store. |
| Small append extension | Messenger will extend its existing send path with an authorised parent lookup, derive the parent’s conversation server-side, and pass both fields to its existing retry-safe post transaction. | Owner agreed; underlying installed transaction qualified by the owner; extension not implemented. The alternating-only fallback was withdrawn. |
| Attention | Shared per-human read/unread with conditional revisions; only displayed messages become read. Acknowledgment and work acceptance remain separate. | Contract agreed; human attention store/API missing. Native mark-read currently invokes legacy acknowledgment and must change. |
| Local writing | Sent history and human read state shared; drafts, exact outgoing intent, preferences and scroll position remain local to each device. | Product policy adopted; web persistence not implemented. |
| Other App work | Newsletter recovery now includes an immutable private publisher and specific failure diagnostics, beyond the model/catalogue described in v1. | Draft PR114 at `0f1c718b` has source agreement; native/APFS checks remain unrun and production use is held. It is outside the conversation milestone. |

## What exists and works today

### User journeys and clients

| Journey | Current capability | Friction or limit |
|---|---|---|
| Capture and develop writing | Native rich editor, local documents and revisions, personal tasks/projects, captures, attachments, export and recovery. | Device-local writing is not phone sync. A current installed-iMac revision and completed Rod acceptance were not established here. |
| Ask Architect | Native direct Messenger send/read/answer path; exact outgoing intent saved before dispatch; uncertain sends retained for reconciliation. | Refresh uses an all-mail export. Thread and receipt interpretation lives in Swift. Legacy answer-once and mark-read/ack behaviour differ from the shared contract. |
| Submit a scoped project request | Native excerpt/intake and operation reconciliation through an enrolled Runtime gateway. | A separate older messaging path; it is not the basis for the new web workflow. Requires the right enrollment, scope and reachable service. |
| Browse organisations, projects, records and search | Native navigation, local reading snapshots, SQLite search and personal overlays. | Local snapshots and labels are not a complete canonical organisational directory. No adopted unified records/search/attachments API. |
| Review a newsletter SAMPLE | Source-bound rendering, local feedback, save/export/restart recovery and a demonstrated owner file round trip. | Automated evidence is not Rod’s approval or acceptance. File transport remains; Approve, Permit and production sending are separate. |
| Use terminals and teams | Native SwiftTerm local terminals and source adapters for Runtime team sessions. | Local process/OS-user behaviour is not a browser terminal or adopted remote Pomar control. |
| Enrol devices and approve effects | Native setup, gateway, custody and approval components exist in source. | They are not composed into a generally usable native enrollment/approval workflow by default. Device identity is not human browser identity. |

The implemented App clients are SwiftUI/AppKit macOS interfaces, a native playground and console renderer. HTML design studies are mockups. Connect has its own server-rendered sign-in/account website; it is not the Zeo App web client.

### Services, revisions and actual use

| Component and owner | Current source or deployment evidence | App use and boundary |
|---|---|---|
| Zeo App — App maintainer | Main `59e8bcd6df9e35534aed86a1b6f84c900eb71c9d`; unchanged since v1. | Native direct Messenger, older Runtime gateway and local files. No shared backend or browser deployment. |
| Messenger — Messenger maintainer | Main `02345fe098fea16720a3db764728835ad9ada77d`. Owner names installed release `8a206f7360418423ca1776e3b3397e8809c1a8e9`; intervening main changes concern wake identity. | Private HTTP service, live v1 text store. App uses inbox/export/message/send/reply/ack/watch. Store-v2 is a separate shadow implementation, not the live App data source. |
| Connect — Connect maintainer | Main `8d97e05b01419a26c5c4a0b18d67e42adb7e92e1`. At 04:33 UTC Broker health returned HTTP 200, status ok, Supabase, release `0.1.19+dcea076efc50ad900509b0f3ff39e4c8855932ec`. | Connect Web/Broker profiles separate human sessions from device/provider custody. Hosting docs describe Vercel/Supabase and PostgreSQL/Vault custody. New delegation is absent; native setup remains uncomposed. |
| Runtime — Runtime maintainer | Main `482801237e5f1901ca7af9565c14b95c1b7f3434`. | Organisational work, transitions, operations and execution coordination; local Unix/enrolled gateway interfaces and source HTTPS adapter. Intended independent production deployment was not confirmed complete by the owner. |
| Ledger — Ledger maintainer | Org main snapshot `61e7a474219fd68772f7057156483345bb61ae4e`. | Formal record publication through Git/files; no operated App records/search/attachment API. |
| Pomar — Pomar maintainer | Source baseline `63af97a01970a96e6cbae1542eb3285e32a7265f`; later worker source inspected separately. | Environment and job receiving/admission. No adopted App browser terminal/session route. Source worker presence does not establish App native execution admission. |
| Newsroom — Newsroom maintainer | SAMPLE receiver reviewed at `139e982a47400995c6f61a74051c3cce6967c927`, merged at `4935061f682f3110f64c9ba14c3d9d321c619bbf`. | Copied file inbox/outbox/ledger workflow. No adopted production editorial HTTP receiver or permission to send follows from the SAMPLE. |

The public Connect Web health route returned HTTP 403 from this check at 04:33 UTC, without a release header. That observation does not establish that sign-in is down or that admission succeeds; no login was attempted. The Broker health result is not a test of the proposed delegation. Physical host/storage placement beyond the named owner evidence remains unverified; the target design does not assume a particular Mac is always running.

### Durable state and authority

| State | Current home | First shared-workflow policy |
|---|---|---|
| Writing, notes, personal tasks, draft bodies, revisions and assets | Native private workspace files and device settings. | Keep device-local reliability. Browser writing says **“Saved on this device.”** No cross-device draft editing in this release. |
| Exact outgoing intent | Native private operation journal/outbox. | Persist immutable operation, parent and text before dispatch. Browser equivalent is device-local and partitioned by verified human and conversation. Saving a draft never schedules delivery. |
| Sent messages, relationships and receipts | Messenger-owned durable store; older Runtime project messages remain a separate legacy path. | Shared across authorised clients. App backend has no writable message copy or alternative message authority. |
| Read/unread | Existing mailbox mixes seat delivery/ack state with native UI interpretation; some personal read state is local. | New Messenger-owned per-human attention, explicit mark-unread and conditional revisions. Read is not acknowledgment or acceptance. |
| Search, reading and sync caches | Local SQLite/read models and snapshots; separate Messenger metadata cache in source. | Derived, replaceable and scoped. Cache reset must not delete drafts or frozen outgoing intent. |
| Assignments, organisational decisions and acceptance | Runtime stores/transitions; formal records through Ledger/Git. | Enforced by those owners. A chat reply or checked personal task never completes organisational work automatically. |
| Identity and credentials | Connect human/session/membership and application/device stores; Broker credential custody. | Connect issues and revokes identity grants; services enforce access. Browser JavaScript never receives delegation or refresh credentials. |
| Newsletter recovery and terminal state | Private App/newsroom files; local PTY/process and bounded memory state. | Separate deliverables. Neither becomes shared merely because an App backend is added. |

## Where application logic lives

At the unchanged App main revision, Operator has **147 Swift files and 30,226 physical lines**, Playground 43 files/9,274 lines, and ConsoleRenderer 10 files/815 lines. These include presentation and comments. The overlapping groups below describe change impact, not a total migration estimate.

| Capability | Current client implementation and dependencies | Existing service logic and duplication | Intended owner and extraction impact |
|---|---|---|---|
| Identity, enrollment, credentials and permissions | Roughly 15 files/2,382 lines across Connect, approval and gateway components; Foundation/URLSession, process/SSH and Keychain fences. | Connect has human login/membership and paired-device/provider operations. Runtime validates device/epoch/scope. Native eligibility checks are not portable permission authority. | Connect owns identity/credentials; each service enforces actions. App owns session composition and native credential UX. Moderate adapter work; assuming OS-user/SSH authority transfers would be disruptive. |
| Companies, projects, seats and relationships | Navigation from local snapshots and personal project links, within the writing/workspace group. | Connect membership and Runtime organisational types exist; canonical project/conversation classification is incomplete. | Runtime owns organisational relationships, Connect access facts, App their useful presentation/composition. Known authorised conversation access must not wait for a complete directory. |
| Messaging, threads, delivery and attention | Roughly 8 files/2,193 lines; mailbox store 206, mailbox models 255, journal 89, Messenger gateway 394. HTTP, parsing, local files and SQLite. | Direct Messenger and old Runtime transports coexist. Swift follows parents, parses CLI receipts, derives legacy IDs and maps delivery state to unread. Generic answer semantics differ from append. | Messenger owns typed relationships/receipts/history/attention; App owns display and local intent. Move this one workflow first. Moderate and well bounded once service contracts exist. |
| Notes, personal tasks, drafts and submissions | Roughly 31 files/5,764 lines; DocumentStore 590, RichEditor 840; AppKit rich text, assets, local transactions and shared UI sessions. | Scoped Runtime writing source has expected revisions and operations; source anchoring, promotion/recovery and eligibility remain substantial Swift logic. | Keep editing/local recovery in clients. Runtime enforces promotion into work. Cross-device draft storage is a separate decision. Extracting editor and organisational transitions together would be highly disruptive. |
| Assignments, decisions and acceptance | Store 909 and Shell 980 lines, plus work, promotion and approval modules. Presentation and eligibility/freshness rules mix. | Runtime work/plan/operation and fenced transitions exist. Local done/read/ack/approval models cannot substitute for a service receiver. | Runtime owns transitions/execution, Ledger formal records, Connect credentials/access. Share authoritative workflows before restructuring screens. |
| Documents, search, attachments and summaries | Roughly 17 files/4,388 lines; ReadingDatabase 407, Threads 820; SQLite/FTS, local files, preview/summary processes. | Scoped source queries exist, but no adopted unified App document/search/attachment service. Local filesystem locators are not authorised browser URLs. | Content owners retain authority; indexes/summaries are derived and access-filtered. Shared result types are easier than safe attachment publication. |
| Agent sessions, terminals and Pomar controls | Roughly 5 files/693 lines plus console code and SwiftTerm; local PTYs/process lifetime and Runtime team socket. | Runtime lifecycle/admission and Pomar environment/job interfaces exist; browser input/session receiving is not adopted. | Keep native terminal rendering. Runtime coordinates, Pomar receives jobs; a local companion is needed only for deliberately local features. High trust-boundary impact, outside this slice. |
| Sync, offline use and recovery | Messenger changes parser 219 and metadata cache 420 lines, plus writing sync/journals. | Metadata/checkpoint commits and reset/CAS exist separately. The mailbox still uses all-export; Runtime and Messenger cursors are different contracts. | Owners supply durable versions/change semantics; clients own local drafts/outbox/cache. Connect the existing components to one real workflow before adding another cache. |

The largest sources of client-side business behaviour are writing/promotion/intake, route eligibility and reconciliation in Store/Shell, message projection across two transports, and local source/recovery rules. Swift line count is not the main target. The native editor, accessibility, local recovery and terminal rendering remain useful client responsibilities.

## Shared conversation contract

### Ownership and authority

App’s backend owns browser sessions through Connect, joins authorised conversation and optional organisation/project views, returns consistent types and translates owner failures into actionable product states. It carries verified identity and scope; it cannot grant access itself. It runs independently of the native App.

Messenger owns message storage, relationships, recipient visibility, receipts and shared attention. Runtime continues to own organisational work/execution, and only joins this workflow where canonical scope mapping requires it. Ledger remains the formal-record owner. No new repository, seat, message daemon or competing store is required to begin.

### Conversation operations

The following are agreed behaviours. The `/v1/human/…` names are proposed owner mappings, not endpoints available to clients today.

| Operation | Required behaviour | Current gap |
|---|---|---|
| Read conversation | Stable conversation/message IDs, explicit parent, author/body revision, pages of at most 50 messages, next cursor, snapshot identity and explicit history completion. Optional company/project classification may be null. | Full scoped projection/API missing; unread summaries are not full history. |
| Send or append | Stable caller operation; explicit conversation and optional parent; exact text up to 32 KiB. Same scoped operation/payload returns the original outcome; changed payload/parent conflicts. IDs are derived once by Messenger. | Existing core transaction supports it; human route and small CLI append extension missing. |
| Query original operation | Read-only, authorised lookup; return original message/conversation and stored/pending/refused/unknown/not-found state without posting anything. | No adopted general human original-operation API. A timeout or opaque 404 never licenses a replacement operation. |
| Changes and recovery | Bounded changes with owner cursor; explicit reset-required/cannot-calculate; never advance beyond received data. | Live v1 has no connected human incremental feed. Honest fallback is bounded history reload; it is not delivered incremental sync. Existing cursor/cache adoption remains work. |
| Attention | Shared per human; displayed message IDs/content revisions only, at most 50 per mutation and bounded reads. Conditional revision prevents stale automatic reads undoing explicit mark-unread. | Human attention store/API absent. Native ack-as-read must be replaced for this workflow. |
| Failure states | Expired authentication, access refusal, unavailable service, missing setup, unknown operation, conflict and history reset are explicit. Unknown/foreign conversation uses one opaque refusal. | Exact field/error fixtures still to freeze with owners. No fallback to ambient operator credentials. |

Receipts distinguish **stored** (Messenger durable message/operation), **available** (recipient can query it), **fetched** (client actually fetched it), and **acknowledged** (explicit acknowledgment). Missing facts remain unknown, rather than inferred from a network connection or notification. Formal work acceptance is a separate Runtime action.

### Existing append transaction and the necessary extension

The installed legacy `reply` command uses a fixed answer operation for a parent/seat, ignores the parsed `--id`, and acknowledges a delivered parent before answering. The relay also refuses a second answer under a different operation. Wrapping that command would not provide the approved general conversation semantics.

Messenger’s owner then qualified its installed **message-post** transaction on a throwaway store: two posts to one parent succeed; exact replay stores no duplicate; changed bytes under the same message ID conflict. Both parent and conversation fields are supported. Parent alone does not inherit the conversation, so merely forwarding the parent would split the thread.

The agreed small extension is in Messenger’s existing send path: read the parent through the sender’s authorised view, derive its stored conversation, refuse an unknown or unclassified parent, and pass **both** fields into the existing transaction. It preserves the stable scoped operation and existing conflict handling. App never invokes the relay directly, writes message files or accepts a browser-invented conversation. Root conversation identity stays Messenger-assigned.

Messenger owns this coherent CLI/handler patch and its tests. It has not been delivered. No Runtime source change is needed for the selected legacy-store route; sender fencing and any actual bound-sender restrictions still apply. General conversation behaviour is not being postponed to the store-v2 cutover or reduced to strict alternation.

### Identity and session rules

Connect’s existing human login uses Supabase PKCE, host-only HttpOnly cookies and CSRF-protected same-origin forms. A paired-device token is not human identity, and Connect’s cookies cannot be fetched from the App origin as a shortcut. Existing application rows can be extended rather than creating a second registry.

The agreed new route is:

1. App backend starts a bounded authorization attempt and redirects to Connect with registered application/redirect, S256 challenge, state and requested action classes. Initial top-level navigation is allowed; Connect-origin/CSRF protection applies to its confirming POST.
2. Connect authenticates the human, verifies current membership and application/grant permissions, confirms the requested classes and returns a single-use code to the exact registered HTTPS redirect. App validates and consumes state once.
3. Backend exchanges the code and verifier. JavaScript receives only an App session, never the delegation or refresh credential.
4. Delegation binds issuer/subject, application, canonical organisation, stable grant, session, exact Messenger deployment audience, permitted action classes and expiry. A unique token identifier is reusable during the session and recorded for audit; it is not message replay protection. Refresh changes that identifier while preserving the stable grant.
5. For **every** read, send, attention change and operation lookup, Messenger first verifies the pinned Connect signature, then checks current session, membership, application/action permissions and grant validity with Connect. Revocation takes effect on the next action. There is no offline authorization window; the proposed 15-minute expiry is only an outer bound.
6. Definite invalid authority produces a generic refusal. Infrastructure failure produces a typed unavailable hold. Neither reveals whether an inaccessible conversation exists. Messenger additionally enforces the human-to-mailbox/conversation/counterpart binding; organisation membership alone is not conversation permission.
7. Backend-only refresh credentials rotate on use. Reuse revokes the family; logout or membership/application/grant revocation ends it. An uncertain refresh must not blindly replay a consumed credential. Reauthentication preserves local unsent text and the original outgoing operation for authorised reconciliation.

Exact claim names, key publication, service-check authentication, redirect registration and fixture bytes are still pending. Messenger owns the verified delegation-to-canonical-mailbox/recipient binding. Reusing a permitted mailbox is acceptable only under that explicit checked binding and human audit context, never as an ambient privileged `operator` proxy.

For a private pilot under a shared OS user, backend status and documentation must state: **“pilot: same-UID processes can obtain the human session; private deployment, the operator is the sole human”.** An application ID and 0600 file under a shared user do not create isolation. Real isolation requires a dedicated backend OS user and private token store unreadable by the seats. No such deployment has been admitted yet.

## Four architecture diagrams

In the topology, solid edges show existing paths; dashed edges show agreed components or integrations that are not built. Existing source does not certify a currently installed native revision. The other three diagrams describe the agreed shared workflow, not a running browser system.

### System topology and trust boundaries

```mermaid
flowchart LR
  subgraph Device[Device boundary]
    Native[Native App existing]
    Local[(Local writing journal and caches)]
    Terminal[Local native terminal]
    Web[Browser and mobile web NOT BUILT]
    BrowserLocal[(Device local draft and outbox NOT BUILT)]
    Native --> Local
    Native --> Terminal
    Web -.-> BrowserLocal
  end
  subgraph AppService[App service boundary NOT BUILT]
    Backend[Same origin composition and session backend]
    Sessions[(Private session credentials only)]
    Backend -.-> Sessions
  end
  subgraph Owners[Owning service boundaries]
    Connect[Connect existing login and membership]
    Identity[(Connect identity and grant state)]
    Messenger[Messenger live v1]
    Mail[(Messenger durable messages)]
    Attention[(Human attention NOT BUILT)]
    Runtime[Runtime work and execution]
    Work[(Runtime domain state)]
    Pomar[Pomar admitted jobs]
    Ledger[Ledger publication]
    Records[(Org formal records)]
    Connect --> Identity
    Messenger --> Mail
    Messenger -.-> Attention
    Runtime --> Work
    Runtime --> Pomar
    Ledger --> Records
  end
  Native -->|current seat mailbox| Messenger
  Native -->|older scoped project workflows| Runtime
  Web -. session and typed workflow .-> Backend
  Native -. later same conversation contract .-> Backend
  Backend -. Connect code exchange .-> Connect
  Backend -. verified human delegation .-> Messenger
  Messenger -. current authority check on every action .-> Connect
  Backend -. optional canonical scope composition .-> Runtime
```

Connect unavailability holds every new delegated action; Messenger unavailability leaves delivery unknown and local writing intact. Runtime unavailability blocks organisational actions, without making it a prerequisite for every already-authorised conversation read. Ledger delay does not erase mail or turn a chat decision into a formal record. The backend may hold session credentials but no authoritative message replica. Phone access depends on admitted backend/services, not the native App process.

### Writing submission receipt and response

```mermaid
sequenceDiagram
  participant H as Human
  participant C as Web or native client
  participant L as Device local draft and outbox
  participant A as App backend
  participant M as Messenger
  participant X as Connect
  participant S as Receiving seat
  H->>C: Write or edit
  C->>L: Save draft on this device only
  H->>C: Explicit Send
  C->>L: Freeze and persist operation parent and exact text
  alt Local persistence fails
    C-->>H: Keep writing and do not dispatch
  else Exact intent durable
    C->>A: Submit saved operation
    A->>M: Delegated request with original operation
    M->>X: Current session app grant membership and action check
    alt Check unavailable or refused
      M-->>A: Typed hold or refusal no message effect
      A-->>C: Preserve draft and original intent
    else Authorised
      M->>M: Authorised parent lookup and existing atomic post
      alt Receipt arrives
        M-->>A: Original stored message and receipt
        A-->>C: Typed outcome
        C->>L: Confirm original operation
      else Response is lost
        C->>L: Retain original as uncertain
        C->>A: Query same operation after authorisation returns
        A->>M: Read only original operation lookup
        M-->>A: Original outcome or unknown
        A-->>C: Preserve original ID and exact intent
      end
      M-->>S: Message available and notification
      S->>M: Correlated response
      C->>A: Fetch authorised conversation
      A->>M: Read history
      M-->>A: Explicit message parent and conversation
      A-->>C: Typed conversation
      C-->>H: Show response with precise receipt state
    end
  end
```

The core post transaction exists; the human adapter and backend arrows do not. Duplicate clicks/restarts must use the persisted operation. A draft save never creates dispatch authority, and a missing receipt is never displayed as confirmed delivery.

### Reading synchronisation and reconnecting

```mermaid
sequenceDiagram
  participant C as Client interface
  participant L as Device local state
  participant A as App backend
  participant M as Messenger
  C->>L: Restore this principal draft and local view
  C->>A: Open known conversation with bounded page
  A->>M: Authorised history request
  M-->>A: Messages snapshot cursor and completion flag
  A-->>C: Typed history page
  C->>L: Commit received view and actual checkpoint
  C->>C: Present visible messages
  C->>A: Conditional read mark for displayed IDs only
  A->>M: Update human attention at expected revision
  alt Another device marked unread meanwhile
    M-->>A: Stale revision
    A-->>C: Do not overwrite later mark unread
  end
  C->>A: Request changes from received cursor
  A->>M: Changes query
  alt Real change feed available
    M-->>A: Bounded changes and next cursor
    A-->>C: Received change page
    C->>L: Atomically install received changes and cursor
  else Cannot calculate or snapshot changed
    M-->>A: Explicit reset or cannot calculate
    A-->>C: History reload required
    C->>A: Reload bounded history snapshot
    Note over C,L: Preserve draft and outbox no unseen arrival marked read
  end
  alt Disconnected
    C->>L: Keep writing and immutable uncertain intent
    C-->>C: Show stale or offline state
  else Reconnected
    C->>A: Restore current authorised session
    C->>A: Reconcile original outgoing operations
    C->>A: Resume valid cursor or reload on reset
  end
```

Live v1 cannot supply the proposed human change feed today. Bounded reload is the honest interim recovery path; a preview using it must not be called completed incremental sync. The existing native metadata cache/checkpoint code is a reuse opportunity, not an already connected mailbox. Notifications trigger fetches and never mark messages read.

### Identity and permitted actions

```mermaid
sequenceDiagram
  participant C as Browser or future native client
  participant A as App backend
  participant X as Connect
  participant M as Messenger
  C->>A: Start sign in
  A-->>C: Redirect with state and S256 challenge
  C->>X: Top level authorisation navigation
  X->>X: Human session and confirming POST with CSRF
  X-->>C: Single use code to registered callback
  C->>A: Code and matching state
  A->>X: Backend code and verifier exchange
  X-->>A: Delegation stable grant and private refresh credential
  A-->>C: Opaque App session only
  C->>A: Read or send in a conversation
  A->>M: Delegation plus exact operation when mutating
  M->>M: Verify pinned signature audience expiry and classes
  M->>X: Current session human app organisation and grant check
  alt Valid and conversation binding permits action
    M->>M: Scoped read or existing durable transaction
    M-->>A: Typed result
    A-->>C: Authorised result
  else Definite invalid authority
    M-->>A: Generic refusal
    A-->>C: Access refused
  else Check unavailable
    M-->>A: Service unavailable
    A-->>C: Typed hold
  end
  Note over A,X: Refresh rotates credential new token ID same grant
  Note over C,A: No delegation or refresh token in JavaScript
```

A native session can later adopt the same verified-human workflow using an appropriate registered client handoff. Existing node/seat or device enrollment remains a separate contract until explicitly migrated; a terminal/tmux name never authenticates a human.

## What still prevents a browser operating today

| Blocker | Concrete work and owner |
|---|---|
| Portable human authority | Connect issuer/exchange/refresh/current-check, application redirect/action registry, key publication and exact fixtures; Messenger verifier and canonical human/conversation/counterpart binding. |
| Typed full conversation and retry state | Messenger scoped history, original-operation query, attention and append extension. The existing CLI reply is not a substitute. |
| Client composition | App backend/session handling and typed adapters; no organisational directory prerequisite and no independent permission grant. |
| Browser writing and recovery | App responsive reader/compose, device-local draft and immutable outbox persistence, principal partitioning, expiry/reconnect/conflict UX. No cross-device draft promise. |
| Connected sync | Owner cursor/reset contract and actual mailbox adoption. Unread pages, all-export and a disconnected metadata cache are not equivalent. |
| Independent deployment | Registered HTTPS App origin/callback, network reachability from desktop and phone, private admission, server lifecycle/custody and the chosen shared-user pilot or dedicated-user isolation. The Mac App may be closed. |
| Existing native assumptions | One local workspace/process, local paths, SSH/Unix sockets, rich editor/terminal components and device settings remain intentionally local. Shared organisational rules must not be copied into JavaScript. |
| Delivery governance | Actual covering implementation assignments and sequencing remain unissued in evidence received by App. Existing newsletter execution refusals remain refused; they do not prohibit independent covered web/source work. |

**Could a second client complete the task without reimplementing its business rules today? No.** The shared protocol is now much more concrete, and an existing append transaction reduces the required change, but agreement is not an implemented portable workflow.

## Three increments and acceptance

| Increment | Deliverable and receiving owners | Completion test |
|---|---|---|
| 1 Shared conversation contract | App typed adapters/fixtures; Connect issuer and current-check; Messenger verifier/binding, history/operations/attention and append extension. Owners co-design; independent sensitive review for identity/permission changes. | Contract checks exercise wrong subject/app/org/action, revoked/expired sessions and grants, original-operation replay/conflict, page reset, explicit parent/recipient scope and attention races. Exact deployed capability is separate from fixtures. |
| 2 Responsive web conversation | App backend and browser client through admitted independent services. Mobile one-column history/compose, usable keyboard/safe areas, accessible focus and status; wider screens may add a conversation list. | Rod sends once despite an intentionally lost response, receives the correlated reply and reopens the same authorised conversation on his phone with the Mac App closed. Wrong scope, session expiry, unavailable service and local unsent-text preservation are exercised. |
| 3 Native adoption | Move equivalent native conversation to the same contract, retaining journal/editor/recovery. Connect the real cursor/read model; remove redundant receipt/root/ID parsing and legacy ack-as-read for this workflow after parity. | Repeat the same operation/reconnect/attention tests through native and web; no loss of writing or change to unrelated project/newsletter/terminal workflows. Native gate still requires actual admission. |

Sent history and per-human unread state are shared. Drafts, scroll position and preferences are local. Cross-device draft editing, full workspace reproduction, attachments, terminals and newsletter approval remain separate. Incremental sync remains an explicit deliverable even if a bounded-refetch preview precedes it.

### Decisions and dependencies still open

- **Actual implementation coverage and sequencing:** Architect/Runtime must issue the covering App assignment; Messenger is seeking confirmation of its append scope. Documentary filing of this briefing does not authorise code or deployment.
- **Exact interoperable contract:** registered deployment audience, keys, callback, grant/session claims, service-check credentials, typed author/revision/errors and fixture bytes must freeze jointly. The behaviour above is agreed; wire names are not all final.
- **Canonical pilot scope:** select the verified human-to-mailbox/conversation/counterpart binding and any existing organisation/project mappings. Missing classification stays visibly unset; access never becomes implicit.
- **Deployment and isolation:** admit one independent App backend/origin and choose the explicitly labelled private single-human pilot or dedicated-user isolation. No public exposure or shared-user isolation is assumed.
- **Sync sequencing:** deliver a real change feed and native interface adoption; preserve the honest reset/refetch behaviour until then. Store-v2 cutover is an owner rollout, not a prerequisite to implementing the small live-store append path.
- **Human acceptance:** record the actual installed revisions and Rod’s two-device completion. Existing source approvals and automated SAMPLE tests do not provide it.

## Implementation references

- App main: [native mailbox store](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorArchitectMailboxStore.swift), [mailbox models and operations](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorArchitectMailboxModels.swift), [durable journal](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorArchitectJournal.swift), [Messenger gateway](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorMessengerGateway.swift), [changes parser](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorMessengerChanges.swift), [metadata cache](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorMessengerCache.swift).
- Other client logic: [Store](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorStore.swift), [Shell](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorShell.swift), [document persistence](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorDocumentStore.swift), [writing sync](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorWritingSync.swift), [reading database](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorReadingDatabase.swift), [terminals](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorTerminals.swift).
- Messenger: [installed CLI source](https://github.com/rodriveracom/zeomessenger/blob/8a206f7360418423ca1776e3b3397e8809c1a8e9/bin/zmsg#L1066), [HTTP handler and authority](https://github.com/rodriveracom/zeomessenger/blob/8a206f7360418423ca1776e3b3397e8809c1a8e9/cmd/zmsgd/main.go), [shadow store](https://github.com/rodriveracom/zeomessenger/tree/02345fe098fea16720a3db764728835ad9ada77d/internal/deliverystore), [shadow service](https://github.com/rodriveracom/zeomessenger/tree/02345fe098fea16720a3db764728835ad9ada77d/internal/deliverysvc).
- Existing post transaction: [Runtime relay command mapping](https://github.com/rodriveracom/zeoruntime/blob/482801237e5f1901ca7af9565c14b95c1b7f3434/internal/relay/command.go#L406), [Post and exact replay](https://github.com/rodriveracom/zeoruntime/blob/482801237e5f1901ca7af9565c14b95c1b7f3434/internal/relay/log.go#L128). This is the legacy Messenger store’s existing writer, not a decision to rebuild web messaging on Runtime’s old project-message workflow.
- Connect: [browser session routes](https://github.com/rodriveracom/zeoconnect/blob/8d97e05b01419a26c5c4a0b18d67e42adb7e92e1/app/web/browser.py), [human PKCE](https://github.com/rodriveracom/zeoconnect/blob/8d97e05b01419a26c5c4a0b18d67e42adb7e92e1/app/identity/browser_auth.py), [verified human](https://github.com/rodriveracom/zeoconnect/blob/8d97e05b01419a26c5c4a0b18d67e42adb7e92e1/app/identity/human.py), [application schema](https://github.com/rodriveracom/zeoconnect/blob/8d97e05b01419a26c5c4a0b18d67e42adb7e92e1/app/identity/schema.py). These are existing foundations, not source for the unimplemented delegated route.
- Preserved newsletter checkpoint: [App PR113](https://github.com/rodriveracom/zeoapp/pull/113) and [PR114](https://github.com/rodriveracom/zeoapp/pull/114). PR114 publication at `0f1c718b3111cff84290536ebac5e725701bde4d` has Council source agreement; compile, fixtures and APFS behaviour remain unrun. No production caller before qualified safe deletion or separately agreed own-temporary cleanup.

Service-owner and Council decisions received on 20 October are incorporated as agreed design and owner-reported qualification, without reproducing private mail or intermediate receipts. No provider credentials, private network addresses, personal account identifiers or machine filesystem paths are required to understand or share this briefing.
