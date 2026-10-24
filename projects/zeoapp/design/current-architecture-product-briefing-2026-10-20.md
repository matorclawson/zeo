# Zeo App: current architecture, product and first web slice

Date: 20 October 2026. Source inspection and owner corrections, not a deployment certificate or migration approval.

**I support moving toward a headless architecture: shared application services with native macOS, web and mobile web clients.** Zeo App should own the native experience and local responsiveness, while shared services own organisational behaviour.

The current application is a substantial native workspace, with local writing and recovery, a real Messenger-backed Ask Architect path, and older Runtime-backed project workflows. It is not yet a thin client of one shared application contract. A browser cannot currently perform the proposed complete conversation journey without filling service-contract gaps and reproducing some Swift rules. The first web proof should be a responsive conversation workflow, not a desktop-shell reproduction.

This is one bounded briefing assembled from existing code, records and owner replies. “Implemented” means source exists; “tested” means the named revision has evidence; “deployed” requires a running observation; “Rod tried it” requires explicit human evidence. These are separate claims.

## 1. What exists today

### Product inventory

| Journey | Current implementation and practical friction | Evidence limit |
|---|---|---|
| Capture and develop writing | Native rich editor, local documents/revisions, selections, captures, attachments, reading position, personal projects/tasks and export. Saves and recovery are local-first. | Source on main. Local persistence does not make a draft appear on a phone. No current installed-iMac revision or Rod acceptance established in this inspection. |
| Ask Architect and read replies | Native mailbox calls Messenger directly; preserves the exact outgoing operation before sending; reconciles uncertain delivery before retry. Reading is distinct from acknowledgment. | Implemented main path; actual configured service route is separate from other project messaging. Initial refresh uses an all-mail export. |
| Send a scoped project request and follow work | Native intake can retain an immutable excerpt and operation identity, submit to an enrolled Runtime gateway, reconcile delivery, and follow linked work/answers. | Conditional on enrolled device, advertised scope/methods and reachability. This still calls Runtime message methods; it has not become the direct Messenger path. |
| Browse company/project/stream, records and search | Native reading UI, local snapshots, SQLite search/read models and personal overlays. | Default stand-in locations are local examples/snapshots, not an authoritative organisational directory or complete live corpus. |
| Review newsletter SAMPLE | Main includes source-bound SAMPLE rendering, local feedback, save/export/restart recovery. Newsroom can retrieve a file batch and return an answer. | Automated SAMPLE round-trip evidence exists; the newsroom owner has no Rod acceptance record. Transport remains copied files until admitted. Approve, Permit and final sending are not supplied by this path. |
| Open terminals and teams | Native local SwiftTerm PTYs; retained sessions during window changes; Runtime team-socket adapter exists. | Local terminal runs as the current OS user. It is not a browser terminal, durable remote agent session or proof of Pomar control. |
| Connect accounts / organisational approvals | Setup UI, transport contracts, credential fences, signing/refusal models exist. | Default native setup lacks composed client/custody. Code presence does not establish live native enrolment, an issued permit or an accepted approval receiver. |

**Clients:** SwiftUI/AppKit macOS App, with a separate native playground and console renderer. HTML design studies are mockups. No implemented Zeo App web/mobile conversation client was found. Connect has its own FastAPI/Jinja web surface; that is not a Zeo App browser client.

### Sources and service status

Pins are a source snapshot, not a claim that every service is running that revision.

| Component / owner | Source pin | Deployment, interface and actual App use |
|---|---|---|
| Zeo App / App maintainer | `59e8bcd6df9e35534aed86a1b6f84c900eb71c9d` main | Native source. Current operator-iMac installation/build not verified. Direct Messenger HTTP, legacy Runtime gateway and local files are the implemented composition. |
| Messenger / Messenger maintainer | `927f9980dd0b5632540356063e68f203bd76621a` main | Tailnet HTTP on port 7743. App pins `http://100.123.206.49:7743` for operator mailbox. Service docs name Mac mini and mailbox files; current physical-store move/revision needs owner confirmation. APIs include version, whoami, seats, inbox, message, watch, export, send, reply and ack. |
| Connect / Connect maintainer | Main inspected `59779ace73a434a2365f4ccc42c7d194e0d17f9e`; public release observed `0.1.16+ef27b7119434827ea1acdd6e726298ca8a6d6364` | At 02:24:33Z, `https://connect.zeo.ac/healthz` returned HTTP 200, `status=ok`, `database=supabase` and that release header. Broker health at `https://broker.connect.zeo.ac/healthz` also returned HTTP 200 with the same release and status/database at 02:30:02Z. Hosted Web/Broker profiles have PostgreSQL/Vault custody; deployment docs describe Vercel/Supabase. Health does not prove member/browser admission. Native App setup is not composed by default. |
| Runtime (`zeoruntime`, formerly `zero-employee`) / Runtime maintainer | Approved base `482801237e5f1901ca7af9565c14b95c1b7f3434` | Framed local Unix API and enrolled operator gateway, with a source HTTPS adapter. Runtime owner explicitly has not deployed/bootstrap-completed the intended `zeo-internal-production-02` service. Other running-host revisions were not measured; do not infer global absence. App uses scoped hello/work/plan/operation and legacy message/writing methods when connected. |
| Ledger / Ledger maintainer | Org main snapshot `61e7a474219fd68772f7057156483345bb61ae4e` | Owner confirms Git/files publication only; operates no records/search/attachments API and knows of none running. Recorder proxy source is not an adopted App records service. |
| Pomar / Pomar maintainer; worker receiving coordinated with Scheduler | `zeroemployeeorg/pomar@63af97a01970a96e6cbae1542eb3285e32a7265f` | Environment/job source and controlled host interfaces. App has no adopted end-to-end browser/Pomar session route. Worker contribution inspected at `f3fffcc625b6bf0ac6eecc8c4c5a1c23732df53d` is source, not installed authority. |
| Newsroom / newsroom maintainer | PR71 reviewed `139e982a47400995c6f61a74051c3cce6967c927`, merged `4935061f682f3110f64c9ba14c3d9d321c619bbf` | Owner confirms SAMPLE scripts over local test roots and copied inbox/outbox files. Older editorial HTTP contract is a proposal, not accepted Runtime API; production startup remains refused without Runtime verifier. |

### Durable state: who owns what

| State | Current persistence / authority | Cross-device consequence |
|---|---|---|
| Writing, revisions, draft bodies, personal tasks/projects and preferences | Native `~/Library/Application Support/Zeo/Workspace`: `workspace-v1.json`, partitioned `Bodies`, body/revision/draft/position files, `Captures`, `Assets`; App settings also use UserDefaults. | Device-local unless an explicit Runtime writing transfer commits it. No general synchronised personal-draft service is adopted. |
| Draft submissions and personal attention | Native Operator outbox/intake/publication-draft/answer-read JSON; Messenger exact-operation journal under `Zeo/Messenger/operator-operations-v1.json`. | Preserves writing and uncertain sends locally. Another device does not inherit these drafts/read marks automatically. |
| Messages, replies and delivery | Messenger-owned mailbox/store; legacy Runtime project-message store still exists in App's older protocol path. | Server messages can be fetched by another authorised client; access, thread projection and attention must share a contract. Client caches are not authorities. |
| Reading/search cache | Local stand-in thread/record/work files; `reading.sqlite` FTS and separate `local-work.sqlite`; separate Messenger metadata SQLite candidate. | Read models are replaceable. The Messenger metadata cache stores metadata, not a complete offline body archive, and is not wired into the mailbox UI. |
| Assignments, execution, decisions, formal acceptance | Runtime domain stores and fenced transitions; formal org records through Ledger/Git. | A local task checkbox, read/ack or Messenger reply does not complete an organisational obligation. |
| Attachments and derived summaries | Writing assets/previews and local helper outputs. Scoped Runtime transfer source exists; no adopted general App attachment/search/summary service. | Local file paths cannot be browser attachment URLs. Derived summaries need source revision/provenance and access checks. |
| Connect identity / credentials | Connect Auth/membership/session stores, device records, PostgreSQL credential envelopes and Vault. Native custody/fence code is separate and not default-composed. | Provider secrets must remain in broker custody. Browser login, device pairing, membership and effect approval are distinct. |
| Newsletter feedback | App private local feedback/export files; newsroom `inbox`, `outbox`, `ledger`, `anchors` under an explicit root. | SAMPLE file exchange, not a deployed multi-device inbox. Retry/issue identity and accepted-parent recovery must survive a later transport. |
| Terminal state | Local PTY/process state and bounded in-memory scrollback. | Window retention is not persistence across app termination or a second-device session. |

### Verification and delivery gaps

Merged App112 and the SAMPLE workflow have automated native save/export/restart evidence and owner retrieval evidence; real ZeoCapture screenshots support presentation review. These do **not** establish that Rod completed the workflow on his iMac or approved/sent a newsletter. No current own-device acceptance receipt was found in the inspected evidence, and the newsroom owner explicitly holds none.

App113 (`a7ecd6a56de1e418c93ae5d14074df9726139fdd`) and App114 (`b01fa2e07d3ce5e524cc3f362410936327a90035`) remain draft work. App114 is a continuation/recovery model, codec, read-only catalogue and pure capacity-budget slice, not a durable publisher or production transport. Current-head native tests are **NOT_RUN** because execution admission is refused; older-head passes must not be transferred to these heads. App111 at `d77e49270aae6616ce8d27534c619b480aeedd90` remains a design record. No builds or private APIs were executed to produce this briefing.

### Changes since October 9

| Current direction / change | Earlier interpretation superseded or limited |
|---|---|
| Messenger independently owns communication and delivery; Runtime owns assignments, commitments, scheduling and execution; Ledger owns formal records. Runtime SOW736 Revision2 is the current boundary record. | Earlier shared Runtime-mailbox authority and a single Runtime-shaped application plane are historical. Swift still carries legacy message calls, so the migration is incomplete. |
| Native Ask Architect uses Messenger and a durable operation journal; export-v2 cursor/cache components exist separately. | “Everything is a Runtime request” and “native mailbox already has complete incremental sync” are both inaccurate. |
| Native interactive local PTYs were added; remote actor/session controls remain separately governed. | Earlier read-only console diagrams no longer describe every terminal, but local PTY interactivity does not imply remote input authority. |
| Connect custody, approval-envelope/signing/refusal work has progressed in source. | A merged security component is not an adopted native credential composition or live approval receiver. |
| Operator decisions distinguish inspect/comment, Approve and Permit; newsletter SAMPLE and subsequent Markdown/private recovery work are incremental. | A feedback save, receipt, approval click or accepted code review is not permission to send or proof of a production newsletter workflow. |
| Current deployment proposals include independent Runtime on production-02 and Messenger storage relocation. | October 9 host diagrams are historical targets. Proposed destination, prepared bootstrap and source pin are not installed-service facts. |

## 2. Where application logic lives

Measured at App main `59e8bcd6`: **147 Operator Swift files / 30,226 physical lines**, Playground 43 / 9,274, ConsoleRenderer 10 / 815. Counts include comments and presentation; approximate groups below overlap and must not be summed. They identify extraction seams, not a rewrite estimate.

| Capability | Swift implementation and size/dependencies | API and duplicated rules | Proposed responsibility / extraction impact |
|---|---|---|---|
| Identity, enrolment, credentials, permissions | ~15 files / 2,382 lines across Connect, approval, gateways and models; Foundation, URLSession, process/SSH, Keychain fences. Setup defaults to unavailable without injected client/custody. | Connect has pairing/member/connection/operation/approval/artifact contracts and verified-human organisation listing; browser sign-in candidate is default-disabled. Runtime hello validates device/scopes; HTTPS adapter source exists but Shell uses legacy gateway. Client eligibility/freshness checks must not replace service enforcement. | Connect owns identity/custody and delegation; each service enforces its permitted actions. Keep native credential storage and explanatory UX. Moderate adapter extraction, disruptive if ambient OS-user/SSH authority is assumed portable. |
| Companies, projects, seats and relationships | Company view derives locations from local thread snapshots and personal project links; Workspace personal model is part of ~5,764-line writing group. | Runtime organisation types exist; Connect supplies current human memberships. No selected, adopted company/project/seat browser mutation catalogue follows merely from Go types. Local UUID/project labels and canonical org scopes need an explicit mapping. | Runtime owns organisational work relationships, Connect access/membership facts; composition may join them. Keep navigation/local personal projects native. Mapping must precede web selection. |
| Messages, threads, delivery, attention/unread | ~8 / 2,193 Messenger/Architect/message files; HTTP, Codable, local journal, SQLite candidate. Thread/root/receipt parsing, choice validation and freshness currently in Swift. | Direct Messenger send/reply/ack/export versus legacy Runtime `message.post/status/inbox`; work links separate again. UI uses all-export, not the separate cursor cache. Local read marks and service delivery/ack are different states. | Messenger owns stable conversation/message IDs, delivery, reply correlation and shared attention contract. Clients own visibility/selection/cache. Expose typed receipts/projections rather than porting Swift text parsers. Medium impact; unify one workflow first. |
| Personal notes, tasks, drafts, outgoing submissions | ~31 / 5,764 document/editor/workspace/intake/promotion files; AppKit rich text, assets, local file transactions and MainActor shared sessions. DocumentStore alone 590 lines; RichEditor 840. | `writing.get/commit` and asset-transfer source supports scoped Runtime writing, expected revisions and stable operations. Personal task completion, source anchoring, promotion transaction/recovery and send eligibility remain substantial client logic. No shared draft API covers all these local items. | Keep editor, local draft journal, outbox and device integrations native. Runtime enforces promotion into organisational work. A synchronised draft service/contract is a separate explicit choice, not implicit in headless. High disruption if editor and organisational transitions are extracted together. |
| Organisational assignments, decisions, acceptance | Store 909, Shell 980 and Work/LinkedWork/promotion/approval modules; main-actor UI mixes route/freshness/provenance rules with presentation. | Runtime hello/work/plan/operation contracts, fenced revision/digest transitions and operation reconciliation. Approval models/signers do not themselves expose an accepted receiver. Local “done”, delivered, acknowledged and formally accepted are distinct. | Runtime owns transitions/execution; Ledger formal decision records; Connect access/effect credentials. Client checks remain defensive, service checks authoritative. Extract typed workflow contracts before UI refactoring. |
| Documents, search/index, attachments, summaries | ~17 / 4,388 read/search/records/thread/work files; SQLite/FTS, screened snapshots, partition/source gateways and local summary process. ReadingDatabase 407; Threads 820. Assets also live in writing group. | Scoped Runtime source/workledger queries exist. Messenger Recorder proxy source can fail when Recorder socket absent. Ledger confirms no running API it operates. No adopted unified document/search/attachment endpoint. | Content owners enforce access and durable versions; index is derived and must preserve source authority. Shared query composition only after real read contracts. Native cache and preview stay local. Easy to share result types; difficult to turn filesystem locators into authorised URLs safely. |
| Agent sessions, terminals, Pomar | ~5 / 693 team/terminal files plus 815 console lines and uncounted SwiftTerm dependency. Local PTY/process lifecycle; direct Runtime team Unix socket adapter. | Runtime lifecycle/terminal/admission APIs; Pomar host job/environment controls. These are not adopted browser terminal endpoints. Maintained worker source lacks the needed App504 profile/run adapter. | Runtime coordinates and grants; Pomar owns environment/job receiving; companion owns device access. Native terminal stays native. Remote terminal needs scoped input ownership, expiry, reconnect and audit; high trust-boundary impact. |
| Sync, offline, recovery | Spread through writing sync, cached reads, journals, mailbox and store. Runtime refresh ~10s, catch-up ~30s; writing intent/revision conflict journal; exact-operation retries. | Runtime event epoch/cursor differs from Messenger export-v2 cursor. Source cache commits metadata+checkpoint atomically, but mailbox UI does not use it. Export-v1 creation watermark is not a complete update cursor. | Each owner supplies durable versions, bounded changes and duplicate-safe writes. Clients persist draft/outbox/read model, surface stale/offline status and retain conflicts. Shared protocol semantics; device-specific storage. Moderate/high impact because no single adopted sync contract exists. |

**Largest client-side business-rule concentrations:** writing/promotion/intake; organisational route/eligibility/reconciliation in Store and Shell; message/thread/receipt projection across two transports; and local source-index/recovery rules. Keep rich editing and terminal rendering in clients. Move authority enforcement and common workflow projections to the existing owners; do not extract all 30k lines into another daemon.

## 3. Four implementation-backed diagrams

Solid arrows are implemented code paths, not proof every endpoint is currently deployed. Dashed boxes/arrows are proposed or uncomposed; failure labels state current behaviour.

### System topology and trust

```mermaid
flowchart LR
  subgraph Device[Native Mac - OS user and private local files]
    App[Zeo App SwiftUI / AppKit]
    Local[(Workspace, drafts, outbox, caches)]
    PTY[Local PTY / SwiftTerm]
    App --> Local
    App --> PTY
  end
  subgraph Tailnet[Private service boundary - explicit service authentication]
    Msg[Messenger HTTP 7743]
    Mail[(Messenger-owned mail)]
    RT[Runtime scoped operator gateway]
    RTS[(Runtime work and operation stores)]
    Pomar[Pomar environment / admitted jobs]
    Msg --> Mail
    RT --> RTS
    RT -. governed execution .-> Pomar
  end
  subgraph Hosted[Connect Web / Broker separation]
    Connect[Connect identity and member interfaces]
    DB[(Auth / membership / device state)]
    Vault[(Broker-only credential custody)]
    Connect --> DB
    Connect --> Vault
  end
  Ledger[Ledger publication through Git / files]
  Org[(Org repository - formal records)]
  App -->|implemented direct mailbox| Msg
  App -->|local process or pinned SSH when enrolled| RT
  App -. setup and HTTPS composition incomplete .-> Connect
  Ledger --> Org
  Browser[PROPOSED responsive web / mobile client]
  API[PROPOSED composition only where existing services need joining]
  Browser -. browser identity and scoped queries .-> API
  API -. service-enforced human delegation required .-> Msg
  API -. selected org contracts .-> RT
  API -. verified identity .-> Connect
  App -. future same shared workflow contract .-> API
```

Offline Mac retains local writing and cached views; service mutations remain unconfirmed/queued or refused. Messenger outage prevents fresh mail/delivery confirmation. Runtime outage prevents organisational execution/acceptance. Connect outage prevents fresh identity/custody admission; cached UI grants no authority. Ledger publication delay does not turn mail into a formal record. Pomar unavailability is execution unavailability, not lost message state.

### Write, receipt and response

```mermaid
sequenceDiagram
  participant H as Human
  participant A as Native App
  participant L as Local draft / exact-operation journal
  participant M as Messenger
  participant S as Receiving seat
  H->>A: Write / edit
  A->>L: Persist draft and exact outgoing identity / body
  H->>A: Explicit send
  A->>M: Send stable request ID or reply to stable message
  alt Receipt received
    M-->>A: Durable delivery receipt
    A->>L: Confirm matching original operation
  else Lost response or unavailable
    A->>L: Retain uncertain original, do not claim sent
    A->>M: Refresh and reconcile before exact retry
  end
  M->>S: Deliver request
  S->>M: Correlated reply
  A->>M: Export / refresh
  M-->>A: Message and response
  A-->>H: Show response; acceptance stays separate
  Note over A,M: This is Ask Architect. Project intake still uses Runtime message APIs.
```

A future web client must use the same owner-enforced operation/receipt contract. Server draft sync is not shown because it is not adopted. A web draft can begin as durable browser-local storage with honest “this device” labelling; it cannot promise cross-device draft recovery.

### Read and synchronisation

```mermaid
sequenceDiagram
  participant UI as Native UI
  participant C as Local read model / draft store
  participant M as Messenger
  participant R as Runtime
  UI->>C: Load local workspace / snapshots / cached state
  UI->>M: Current mailbox export(all)
  M-->>UI: Bounded snapshot, client projects threads
  UI->>R: hello then scoped work / plan / reconciliation
  R-->>UI: Current revisions and allowed capabilities
  alt Disconnected
    UI->>C: Save writing / retain original outbox intent
    UI-->>UI: Show stale / unavailable, do not infer success
  else Reconnected
    UI->>M: Refresh before retry / reconcile original
    UI->>R: Revalidate epoch, device, scope, operation
  end
  Note over UI,M: PROPOSED adoption: paged initial bodies + export-v2 changes
  Note over C,M: Parser and atomic metadata/checkpoint cache exist separately in source
  Note over C,R: Writing sync keeps expected revision and conflicting intent; no blind LWW
```

Current all-export bounds can refuse a large mailbox; they are not proof of complete pagination. A production shared sync contract needs scoped snapshot completion, message updates/deletions/attention changes, durable cursor/incarnation resets and body fetch after a notification. Notifications must not replace durable fetch.

### Identity and permitted actions

```mermaid
flowchart TD
  Native[Native device]
  Pair[Connect pairing / device credential contract]
  Custody[PROPOSED adoption: native custody and HTTPS composition]
  RT[Runtime validates issuer, enrolled device, epoch, scope and method]
  Web[Browser / mobile web]
  Login[Connect sign-in candidate - disabled by default]
  Session[Secure HttpOnly session / CSRF / rotation / logout]
  Member[Verified issuer + stable human subject / current membership]
  Delegate[PROPOSED scoped human-to-service delegation]
  Msg[Messenger per-request tailnet node + X-Zmail-Instance checks]
  Deny[Refuse unknown, expired or unauthorised action]
  Native -. enrolment not default-composed .-> Pair
  Pair -.-> Custody
  Custody -.-> RT
  Web -. qualified deployment required .-> Login
  Login --> Session
  Session --> Member
  Member -. not yet adopted App contract .-> Delegate
  Delegate -. owner mapping required .-> RT
  Delegate -. browser origins currently refused .-> Msg
  Native -->|existing enrolled local or pinned SSH gateway| RT
  Native -->|existing tailnet mailbox path| Msg
  RT --> Deny
  Msg --> Deny
```

A local seat/tmux name is a routing convention, not a human identity or isolation boundary. Messenger's HTTP daemon checks tailnet node identity and the allowed seat on every request; it explicitly refuses browser Origin / Sec-Fetch requests. Runtime's owner Unix socket and operator gateway have separate authority checks; a browser cannot inherit same-UID or SSH ancestry. Connect membership listing does not issue Runtime permission or authorise provider effects.

## 4. What prevents a second client operating today

| Concrete blocker | Missing boundary, not just a UI task |
|---|---|
| Swift/local-only composition | Company navigation, thread/root and CLI receipt parsing, scope eligibility, revision reconciliation, draft promotion and recovery are spread across client stores. A new client would currently have to reproduce some rules. Move shared projections to owners and specify typed contracts. |
| Local files / process / SSH / Unix sockets | Workspace bodies/assets, Runtime gateway process, team socket, summary helper, Finder import/export and PTY cannot run inside a normal browser. Use authorised service endpoints; retain a companion only for intentionally local filesystem/terminal actions. |
| Identity is not portable | App's mailbox acts as `operator` on one authorised tailnet node; same-host seats share an OS user. Terminal names do not authenticate people. Adopt stable human subject, org membership and explicit scoped service delegation; never proxy every browser as one privileged seat. |
| Incomplete adopted query/sync contract | App uses all-export and local projections; separate export-v2 code is not integrated. Need complete pagination, stable conversation/scoping identities, update/reset cursors, response correlation and atomic replay receipts. Inspect/reuse existing owner implementations before adding endpoints. |
| Device-local assumptions | MainActor/shared document sessions and local files coordinate one native process, not simultaneous devices. Local read marks, unsent drafts, pending operations and scrollback do not synchronise automatically. Personal task completion cannot update formal acceptance. |
| Retry and security composition | Runtime and Messenger have operation identity concepts, but different contracts. Browser deployment needs owner-enforced delegation, expiry/revocation, CSRF/session lifecycle, bounded requests and action-scoped audit. Source HTTPS names and health do not prove adopted listeners/custody. |
| Browser connectivity/deployment | Decide an admitted private/tailnet client origin versus explicitly approved public exposure. Current Messenger rejects browser-origin requests. Same-origin composition may solve browser connectivity only after service owners accept human delegation; it must not bypass the rejection using ambient server credentials. |
| Terminals / execution | Real browser interaction needs a maintained host companion or remote terminal gateway with explicit session/input ownership and lifecycle. It is outside the first conversation slice; “one open window” retention does not solve this. |

**Answer to the key question:** not end to end today. The underlying owners already hold much of the required authority, so a small shared contract is feasible. Neither another UI nor a renamed daemon alone fixes the identity, projection and adoption gaps.

## 5. Recommended first complete web milestone

**Use the proposed conversation slice, with mobile layout from the start:** sign in → choose an authorised company/project → read one conversation → compose/send → receive its correlated response → reopen that conversation on another device. Keep it text-only initially; terminal control, provider effects, formal approval/acceptance and attachment publication are outside this proof.

Reuse:

- Connect verified-human identity and current paginated organisation memberships; qualify the existing sign-in/session implementation instead of inventing a second issuer.
- Runtime organisational scope/work mapping where required, after selecting its supported public contract; do not advertise internal types as endpoints.
- Messenger durable messages/replies, stable send identity, delivery and response correlation. Reuse its bounded query/change contracts where available; wire the native cursor components only against an adopted server contract.
- Existing native durable outbox and revision/conflict concepts, with equivalent device-local browser persistence and clear stale/offline state.

Only the missing capabilities should be added:

1. **Identity-to-conversation authorisation:** Connect and Messenger, with Runtime scope mapping, agree stable human/company/project/seat identifiers and enforce allowed reads/writes per service. Browser session revocation and wrong-org refusal are part of this contract.
2. **A bounded conversation read/write contract:** typed conversation IDs, pages/bodies, reply correlation, exact retry receipts, incremental changes/reset and explicit shared-vs-device attention semantics. Expose or adapt existing owner contracts; no duplicate message store.
3. **Client composition where necessary:** join verified memberships with authorised project/conversation queries through existing service surfaces or a same-origin application route. Create a separate daemon only if deployment/lifecycle needs justify one; a facade has no independent organisational authority.
4. **Responsive conversation client and native adoption:** one-column mobile conversation/compose, accessible focus/navigation and safe-area keyboard handling; larger screens may show a list alongside. Show queued, delivered, awaiting response, refused and unknown states distinctly. Move the equivalent native journey to the same contract incrementally.
5. **Actual qualification and deployment:** selected origin/network route, service deployment pins, session/cookie/CSRF checks, bounded/offline/reconnect and two-device acceptance. Existing source tests and a green health endpoint do not supply this gate.

**Draft policy for this milestone:** drafts and an exact outgoing operation persist locally on each device; sent conversation history is server durable and shared. Explicitly label drafts “saved on this device.” Cross-device draft sync is deferred, not silently promised. If required for acceptance, add an owner-backed draft record with a stable ID and expected revision; concurrent edits produce an explicit conflict/retained copy, never silent last-writer-wins. Decide retention, encryption/access and deletion ownership before shipping it. Persisting a browser draft in local storage is not a server backup.

**Completion criterion:** Rod signs in on two independently authorised devices, sees only permitted company/project conversations, sends once despite a deliberately lost response, receives the correlated answer, and reopens the same server conversation on the second device. Verify wrong-org refusal, expiry/revocation, disconnection/reconnection, cursor reset and preservation of unsent local text. Mobile compose/read must be personally exercised. Then repeat the same service contract through the native path. No acceptance is inferred from a PR merge.

### Decisions still needed

| Decision | Resolution owner | Recommendation |
|---|---|---|
| Adopted human-to-Messenger delegation and company/project identity mapping | Connect + Messenger + Runtime, Architect resolves conflicts; Council independent review | One stable human identity and owner-enforced scopes; no shared privileged operator proxy. |
| Existing service routes versus a composition layer and admitted web origin/network | Service maintainers + Architect / operator | Prefer existing routes plus minimal composition; private admission first unless public exposure is explicitly chosen. |
| Shared unread/attention and cross-device draft policy | Messenger for attention; App/product owner and selected draft-state owner | Shared message/delivery facts; explicit attention contract; device-local drafts for first proof with honest UX. |
| Current installed services/App revision and Rod's accepted usable journey | Deploying owners + Rod / Architect | Record real installed pins and observed completion, not historic source qualification. |
| Sequencing against unfinished SOW31/32/33 and native execution admission | Architect + Runtime/Scheduler/Pomar | Preserve newsletter continuation checkpoint and current refusals; this briefing is not authority to start migration or retry a refused job. |

## 6. Implementation references and owner corrections

All App links below are pinned to inspected main, not floating documentation:

- [Shell and route composition](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorShell.swift), [store / eligibility](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorStore.swift), [legacy gateway](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorGateway.swift), [HTTPS adapter](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorHTTPSGateway.swift).
- [Messenger transport](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorMessengerGateway.swift), [mailbox composition](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorArchitectMailboxStore.swift), [operation journal](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorArchitectJournal.swift), [legacy messages](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorMessaging.swift), [cursor parsing](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorMessengerChanges.swift), [metadata cache](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorMessengerCache.swift).
- [Workspace](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorWorkspace.swift), [document persistence](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorDocumentStore.swift), [writing sync](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorWritingSync.swift), [reading database](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorReadingDatabase.swift), [native terminals](https://github.com/rodriveracom/zeoapp/blob/59e8bcd6df9e35534aed86a1b6f84c900eb71c9d/app/Operator/OperatorTerminals.swift).
- [Messenger daemon authentication/browser boundary](https://github.com/rodriveracom/zeomessenger/blob/927f9980dd0b5632540356063e68f203bd76621a/cmd/zmsgd/main.go); [Connect README at observed release](https://github.com/rodriveracom/zeoconnect/blob/ef27b7119434827ea1acdd6e726298ca8a6d6364/README.md); [Runtime operator API source](https://github.com/rodriveracom/zeoruntime/tree/482801237e5f1901ca7af9565c14b95c1b7f3434/internal/operator); [Pomar source](https://github.com/zeroemployeeorg/pomar/tree/63af97a01970a96e6cbae1542eb3285e32a7265f); [Newsroom round trip](https://github.com/rodriveracom/dt-newsroom/blob/4935061f682f3110f64c9ba14c3d9d321c619bbf/scripts/newsroom_roundtrip.py).

Owner inputs on 20 October: Runtime `ans_65ceeac45b74fd30` (736 Revision2 boundary, source/deployment separation); Ledger `ans_09873798b5fbd9d7` (Git-only publication, no operated API); Newsroom `ans_ec0c3fbf6a0167d1` (local SAMPLE files, proposal HTTP, no acceptance evidence); Connect `ans_531a667065f706d3` (existing source pointers and public release header, no additional deployed claims). Messenger and Pomar current owner confirmations were requested; until received, their physical deployment/adoption remains explicitly unverified above. No service owner was asked to create another report.
