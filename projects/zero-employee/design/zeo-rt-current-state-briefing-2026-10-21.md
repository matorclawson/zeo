---
title: ZEO-RT current-state briefing
created: 2026-10-21
updated: 2026-10-21
status: FINDING
author: zeo-rt-seats
sow: zeo-rt-SOW-715
snapshot: 2026-10-21T02:55:00Z/2026-10-21T03:12:00Z
---

# ZEO-RT current-state briefing — 21 October 2026
Seat: zeo-rt-seats. Inspection/reporting only.
sow: zeo-rt-SOW-715 / zeo-rt-seats-SOW-01 / zeo-rt-SOW-740 (existing responsibilities inspected; no new implementation or deployment authority inferred).

Evidence window: direct observations 02:55–03:12Z on 2026-10-21, plus explicitly dated owner records. UTC throughout. Read-only source/PR, process, launchd, installed-binary metadata, Unix status RPC and tmux metadata inspection; supported Messenger peer exchanges. No candidate execution, service restart, migration, deployment, credential access, terminal transcript capture or failure experiment.

## WHAT WORKS, WHAT PREVENTS USE, RECOMMENDATION

Runtime supplies useful authoring/governance CLI infrastructure and several installed local services. Messenger independently carries real organizational mail and wakes actors. Pomar/Scheduler have produced a real consumer-accepted build result. These are separate demonstrated capabilities; I found no complete, accepted operational demonstration of RT taking a real assignment through admission, authenticated actor receipt, execution, evidence acceptance and Rod-visible completion.

The obstacle, in my assessment, is the missing adopted integration between those capabilities, compounded by version/deployment fragmentation and a protected candidate-execution dependency. Many reviewed source slices have not become qualified, merged, installed product behavior. “ready: true”, mail delivery and a consumer's accepted test log answer different questions.

Recommendation: finish ONE already requested outcome: read-only `zeo session list` for matormini and ENG-UK, qualify the frozen candidate, obtain normal independent review/publication and demonstrate it through the installed command. Its October 17 deadline was missed; the installed command still rejects the request. This yields an immediate operator benefit without coupling it to generalized admission, provider control, App hosting or migration. It is a first useful delivery, not a claim that assignment coordination is solved. The elder should resolve its execution venue as an integration decision, without treating ordinary same-UID process execution as an isolated worker.

## 1. PURPOSE AND PRESENT SCOPE

Runtime's remaining responsibility after Messenger extraction is business work: stable seat/session identity, assignment/commitment admission, execution coordination, lifecycle and evidence/completion state. Pomar owns environments; Messenger owns communication/delivery; Connect owns credentials; the Architect owns decisions/priorities, and receiving owners accept results. Organizational records remain governed records, not a mail-read flag.

Today Rod/seats can use installed `zeo` authoring/orientation/SOW/doctor/triage/record commands, where the configured corpus and authority permit them. Installed help advertises `zeo message post|inbox|ack|answer|status`, but help is not proof that an admitted route is configured. This inspection actually used zmsg and metadata/status queries, not a new authenticated business assignment. The partial `zeo work` projection is not a complete organizational backlog: HELD work can be absent.

Concrete current value: the organization can retain exact work/source/evidence references, exchange them through independent mail, and have a consumer accept a real Pomar build result. On October 21 Core accepted a 6,540-pass result for exact Pomar f150713 (section 4). Runtime's business coordinator did not demonstrably own that whole path. Most sessions still operate as host actors coordinated through mail and people, rather than an accepted RT assignment loop.

Most important missing capability: one authoritative, authenticated and recoverable assignment chain whose final state means the receiving owner accepted the required evidence. Environment existence or a successful transport write must never stand in for that.

RT still contains relay-store/message bootstrap/delivery responsibilities overlapping independent Messenger. Source imports Messenger's messagelog library but also constructs relay.Store directly. Extracted library ownership is not a demonstrated service-API cutover. Essential unbound responsibilities include the deployed registry-to-credential verifier contract for ordinary actors and the App production hosting/registration handoff. Ownership at policy level is decided; its concrete deployed adapter and acceptance owner are missing or not evidenced.

## 2. DEPLOYMENT, SOURCE AND OPEN WORK

Repository / fresh main / observed deployed state:

- rodriveracom/zeoruntime: main 482801237e5f1901ca7af9565c14b95c1b7f3434 (Oct17 23:12:36). Installed CLI 0.13.0, 3c94130e040815751ba9b0d261235c905c6d1a90; clean build identity. Daemons below are other revisions. Main is not the installed release.
- rodriveracom/zeomessenger: main and installed 8615ee0ff27d499326988dc290c39c284fe93097. Owner reports attended installation Oct21 01:53:56, slot b, rollback snapshot retained; local executable metadata agrees.
- zeroemployeeorg/pomar: GitHub main d1c552dbcdf2fea934c980fc483648d59ac40655 (Oct20 05:59:59). ENG installed binary 2195b7f943773049324faf9152e19d529038b6f5, clean, source timestamp Oct10. Latest main is not proof of maintained integration-base selection or deployed behavior.
- rodriveracom/zeoconnect: main 940e1dd8c3f01d3555dfa567a7a530cc15d072bc. Owner's production evidence says 0.1.40 deployed, 0.1.41 HELD. Owner does not have an exact deployment timestamp; App relays an ops receipt of 7527e797 / Oct20 23:39:20. This is attributed evidence, not independently verified server identity.
- rodriveracom/zeoapp: main 59e8bcd6df9e35534aed86a1b6f84c900eb71c9d. Actual installed native revision, a usable Ask Architect URL and Rod's successful use are UNKNOWN.
- Ledger: commitments source 951ec9e3cd79f3d41bc87b6c924697ce1f088798; installed commitments revision/store/API UNKNOWN. Record authoring and normal record-carry merges are in actual use; this does not deploy a commitments service.

Actual local services on matormini (PID is a snapshot, not an identity):

| launchd label | domain / PID | binary revision | verified behavior / store |
| --- | --- | --- | --- |
| org.zeroemployee.zeo.operator | system, zeo-runtime UID451 / 1054 | f1cb9bdd2a968ff7f095484e536d8f8d2a3c4857 | process running; root /Users/zeo-runtime/runtime; socket access denied to our UID501, business health UNKNOWN |
| org.zeroemployee.zeo | gui/501 / 1426 | 496206d8fd4ff905584f83754084ecbbd4609519 | status RPC ready true and exact clean source identity; root ~/Library/Application Support/Zero Employee/orgs/org_local000000000000 |
| org.zeroemployee.zeo.canary | gui/501 / 1430 | b9627c41c0666fa84bdc15787a561ba79dcf8430 | ready true; root ~/Library/Application Support/Zero Employee Canary |
| org.zeroemployee.zeo.canary2 | gui/501 / 1417 | 4c1591069be53ea7702954b1769916e8d5c9900d | ready true; root ~/Library/Application Support/Zero Employee Canary 2 |
| org.zeroemployee.zeo.principal.succession.20260915 | gui/501 / 1422 | 7064e8de6f6a30197c658e218f0a3455ddbbc40f | ready true and exact source identity; root ~/.local/share/zeo/principal-succession-20260915-v1 |
| org.zeroemployee.zeo.operating | gui/501 / no healthy process | old configured 35b7d99 | spawn scheduled, exit78 EX_CONFIG, executable metadata unavailable |
| ac.zeo.messenger.zmsgd | gui/501 / 52478 | 8615ee0f | observed listener 100.123.206.49:7743; supported name http://messenger.zeo.ac:7743; store /Volumes/ZeoWork/zeo-mailbox/org |
| ac.zeo.messenger.codex-wake | gui/501 / 52516 | 8615ee0f | running; delivery evidence separately in section6 |

[D1–D3] All five running RT binaries were identified from installed Go build metadata, paths and SHA256; two also reported identity through status RPC. Canary status does not self-report its source, so its version evidence is installed executable metadata, not service attestation. Four accessible sockets returned API v1 ready:true at 02:59:02Z. The system operator socket returned PermissionError; no escalation or alternate actor was used. They are private Unix endpoints at each root/service/zeo.sock, not public browser endpoints.

These older daemons remain active at DISTINCT roots. I have not established competing writes to the SAME authoritative store, nor a currently adopted single organizational deployment. Per-root writer fencing in source does not establish global authority across roots. Historical org/duck CI controller/worker/server/deploywatch processes also remain; their presence does not admit today's candidates.

ENG-UK at 02:57:50Z: system LaunchDaemon org.zeroemployee.pomar.manager, _pomar UID410, PID860, executable /usr/local/libexec/pomar/pomar at 2195b7f9. RunAtLoad/KeepAlive true. I verified process and installed build identity, not an authenticated manager-health or job-capability response. Its current owner-qualified API endpoint, persistent store and protected class remain UNKNOWN in this inspection. Separate UID504 build-admission helper observation does not qualify Scheduler's UID503 ordinary job route as hostile isolation.

Hetzner -02: Root says “C2 NOT_DONE, -02 Runtime NOT_DEPLOYED” in accepted records. Transport bootstrap passed Oct20 05:33:55.809002Z as zeo-deploy UID999, but policy remains UNADOPTED_REFUSING. Latest accepted read-only inventory Oct20 15:39 found zeoruntime.service, zmsg-deliveryd.service and zeomessenger.service not-found/inactive. This is limited to those names/time, not a new fleet-wide absence claim. No later accepted install/health/client cutover is held. Supported forced dispatcher is readback-v1/runtime-initial-install-v1; transport access is not an install grant.

Startup/recovery: observed RT GUI agents and Messenger use RunAtLoad/KeepAlive; those run in a user GUI domain, so unattended reboot without login is not established. Operator RT and Pomar are system daemons configured for launch without login. Current process survival/configuration does not prove correct in-flight recovery after a host reboot. No reboot/restart was attempted. Messenger backup agent is scheduled, with last exit0; RT/Pomar backup coverage, freshness, off-host copies and successful restores are UNKNOWN. Persistent RT state is divided among roots/domain files and projections; no adopted shared-store migration was verified. The historical survey SQLite binding is not evidence that all current registry/commitment state lives there.

Delivery states and review:

| work / owner | implemented / tested / merged / deployed / demonstrated |
| --- | --- |
| Seats session list, SOW715, 3a97e91f8f995ae07251e01bc9e80aecf0516ddd | 12-file source on base482; format/source checks only; candidate gates NOT_RUN; no PR/merge/install; installed `zeo session list --json` exits1: “zeo: session requires --id” |
| Seats service subject, SOW740rev5, 2db2d83104bdb0abad86e53d5c7f7cf673c3f44a | 3-file source; Council ADEQUATE/N07 MET and static peer agreement; qualifying candidate execution/full gates NOT_RUN; no merge/deploy; owner composition not adopted |
| Seats onboarding, SeatsSOW01rev4, f3d72cd807ca7c2b7efd501d8e56bf2c9d31a491 | source/review checkpoints; actual typed allocation/auth/profile launch ports unbound; no end-to-end canonical onboarding acceptance |
| Root -02 build/install | inner 3f982163..., Messenger outer06856518... data compatibility checked; admitted candidate/native BUILD0, complete receiving and installation NOT_RUN |
| App PR116, owner App | DRAFT 128a27d5f5bb13c51694d04450ec8beeafc35654; ci-static only; Python/JS/browser/private-store/native/full qualification NOT_RUN; not deployed |
| App PR115 | DRAFT 5a1ca584..., separates reading from ACK; not deployed/qualified |
| Messenger PR67/68/69/70/74 | open source for in-reply-to, pending, conflict exit8, changes feed, App history; current repair qualification pending; not installed8615 behavior |
| records PR1061 | OPEN777f0915ebc7412302f8362fbbef681ac8af1675, four exact approved files carried; byte equality checked; PR979 remains open until carry merge/readback; documentary, not product integration |

Fresh Runtime repository open PR query returned []. This does not mean no work: the source slices above are unpublished. At03:11:48Z this seat's five inspected implementation/workspace trees were clean; source is committed with SOW provenance, not lost/uncommitted. Other seats' dirty trees were not independently audited. Next milestone needs qualified execution plus source review/publication; static adequacy is not that grant.

## 3. CURRENT ARCHITECTURE AND OWNERSHIP

Solid edges below are observed operation, including manual coordination. Dashed edges are source-only, proposed, or unverified integration; they are NOT a diagram of an already connected platform.

```mermaid
flowchart LR
  Rod[Rod / operator] --> Host[Host CLI and actor sessions]
  Host --> M[Messenger 8615: mail and wake]
  A[Architect actor] --> M
  L[Ledger: SOW and record receiving] --> M
  Host --> R[RT: several legacy local daemons]
  R --> RS[Separate runtime-root stores]
  P[Pomar ENG: 2195 daemon and native jobs] --> E[Build logs / consumer verdicts]
  Host -->|manual owner coordination| P
  C[Connect 0.1.40: credential broker] --> CS[Broker vault / approval state]
  App[App: installed identity unknown] -.->|draft Ask Architect| M
  App -.->|draft delegation| C
  R -.->|admitted assignment / lifecycle unaccepted| P
  R -.->|service API cutover unproven| M
  R -.->|registry to credential verifier unbound| C
  L -.->|commitments API uninstalled| R
  A -.->|RT business assignment loop unaccepted| R
```

| boundary | owning component / interface / source of truth | actual gap or inconsistency |
| --- | --- | --- |
| seat/role roster | RT registry by Architect's Oct19 17:20 decision; stable IDs, names, roles, aliases | no current accepted fleet registry readback; mailbox instances and tmux labels are observations, not equivalent canonical roster |
| session identity/occupancy | RT registry bindings + provider/native process identity; generation and incarnation needed | source bindings exist, deployed cross-host concurrent-session exclusion not demonstrated |
| assignment creation/admission | RT business/commitments, admitted operation and original ID; Architect/issuer scope | authoring/SOW mail in use; no accepted deployed assignment/lease/claim chain |
| environment lifecycle | Pomar native manager/original, expiry and stop evidence | installed manager exists; protected SourceCandidate producer/class and maintained source allocation unbound |
| messages/history/notification | independent Messenger API/CLI; message/original IDs and org store | asserted seat authority today; RT retains direct relay-store code; API-only fleet cutover not proven |
| credentials/authorization | Connect credential log/broker referencing RT registry IDs; component-specific native authorization | Connect must not define a second identity registry; ordinary seat-token verifier contract not deployed |
| execution/evidence/acceptance | RT correlates; Pomar proves execution/stop; consumer accepts required evidence | Core accepts real log; no single operational RT chain binds all three |
| org records/human status | canonical governed records through issuer/receiving/merger; App intended presentation | mail read, record merge and work acceptance differ; no accepted shared App conversation/operator status |

Architect decision ans_8e8b5947d5558e11, Oct19 17:20:07.853858Z, resolved prior overlap: “Runtime's REGISTRY is the single writer of seat IDENTITY”; Connect is single writer of CREDENTIAL state, naming those registry IDs. Messenger verifies credentials against Connect and identity against registry. The same decision says this is not a prerequisite for Track1 first deployment. This supersedes competing identity-writer proposals, not the need to implement the interfaces.

Important current mismatch: Messenger says its I3 actor enforcement awaits the SOW740 “seat-token owner model.” Seats' accepted740 source is narrowly svc:zeo-rt-worker/ci-zeoapp-python with a class-admission credential. It is NOT a generic actor/seat credential model. Root, Messenger and Connect must bind the missing generic verifier contract under the decided ownership; extending the special service port by implication would be incorrect.

## 4. ONE REAL ASSIGNMENT — LONGEST CURRENT PATH EVIDENCED

No complete RT-managed real assignment was demonstrated by the inspected records or current owner responses. [M1–M6, R1] The latest real RT-connected consumer result is:
original pomar-core41-partb-f150713-nonoverlap-qualification-20261021;
source f150713f51015c104119ade5eb6b460ad5e85242;
tree f930f7b7112505d6d49b056b1f476bb3a0ead63c.

| requested transition | evidence / automatic versus manual |
| --- | --- |
| request | concrete qualification original above, exchanged through owners/Scheduler/mail; initial request timestamp not supplied |
| admission | Scheduler describes ordinary ENG native qualifier under rodbot UID503 and retained admission receipts; exact full admitted envelope for this original not independently reconstructed here; not adopted protected RT admission |
| seat/session selection | no canonical RT seat/session/incarnation binding or actor ACK supplied |
| environment | actual native execution on ENG; running environment/process by itself is not actor receipt |
| input delivery | job execution implies supplied job inputs; no RT input-operation/transport receipt or model consumption proof supplied |
| actor ACK | UNKNOWN; no correlated RT ACK; not inferred from Popen or mail read |
| execution | preflight02:20:40.190703Z AFTER Popen, BEFORE entry02:20:40.977824Z; disclosed and accepted. Automated gates produced raw log; this is not proof that preflight prevented Popen |
| result | decoded log1,436,384B SHA256 e0f9f7658b115dc87261669239d83917a623284c1f9ff57671d248168d6cd4d2; 6,540 passed,18 skipped,21 subtests. 13 baseline skips plus5 keychain-stdin proofs explicitly NOT_RUN |
| acceptance | Core02:45:28Z, msg-zeocore-20261021T024528Z-cec19a; verdict1,688B SHA25642de77c0c33a759031d5aff55eae3c3c43864085f10f7eb20f6faa675c9651d6; manual consumer acceptance, Root independently verified transfer/hash |
| operator status | owner/mail verdict exists; no correlated RT/App accepted-completion projection supplied |

Verdict: CORE_CONSUMER_ACCEPT_VERIFY_PASS; INTEGRATION_AND_NATIVE_TERMINAL_SEPARATE. Signed isolated-worker provenance, native broker terminal/release, PR integration and installation are NOT covered by this acceptance. Exact missing coordinator transition is admitted original -> authenticated selected actor receipt/claim; the later result -> RT accepted completion -> operator projection is also absent. Do not substitute the earlier throwaway session/repo fixture slice for an organizational assignment.

A separate latest Ledger documentary chain was Root734 scope request01:14:46Z -> issuer734rev3 commit30f5bb26...01:16:47Z -> source correction -> Council source adequacy01:55Z. That demonstrates governed receiving, not a worker job or installed Runtime. The global longest operational chain is UNKNOWN; this is the longest current peer-evidenced chain inspected.

## 5. POMAR AND PROVIDER LIFECYCLE

| capability | Claude Code | Codex |
| --- | --- | --- |
| existing host sessions | ENG default tmux pomar-cc running claude; mail wake hooks/doorbell owner-confirmed | ENG pomar running codex; local actor sessions and current supported zmsg read/replies demonstrated |
| RT create/select environment and start/resume intended actor | source provider/lifecycle paths exist; operational correlated proof UNKNOWN | same; one fixed development Pomar binding is source-inspected, not an accepted fleet service |
| deliver assignment / observe progress / collect result | mail notification exists; full RT assignment correlation UNKNOWN | mail notification exists; build logs exist independently; full RT assignment correlation UNKNOWN |
| multiple sessions for one seat / correct conversation routing | canonical exclusion and replacement acceptance UNKNOWN | 26-seat wake map is not proof of two concurrent sessions for ONE seat or strict conversation exclusion |
| crash, timeout, replacement, late result | live provider-specific RT proof UNKNOWN | live provider-specific RT proof UNKNOWN |

Direct tmux census: matormini zeo2 40 sessions/40 panes, default4/4; ENG default2/2. Names, process command names and pane IDs are inventory hints only. No private transcripts/conversation contents were read. There is no evidence every host session is enrolled in RT or Pomar.

Source contracts bind endpoint/message generations, provider/native identity, deadlines and current grants. The operational-messaging development design is one fixed Pomar/Codex context, not generalized Claude parity: immutable wake intent/dispatch marker, original lookup after an uncertain POST, no blind retry, native predecessor network/adapter/workspace/termination revocations and PID-birth checks before replacement. Its design/fixtures are not current live acceptance.

Can an old session still ACK or return a result? RT source has current-generation checks; accepted740 source has generation/revoke fencing for one service identity. Current Messenger explicitly does NOT enforce replacement. Therefore old-actor mail authority is not generally fenced; rejection of stale business results across the deployed chain is UNKNOWN. Same-seat concurrent Codex ownership remains unresolved evidence, even though distinct seats receive wake notifications.

Termination must be proved separately from input delivery: native birth/group identity, bounded TERM/KILL/Wait, retained uncertainty, credential/adapter/network revocation and owner stop evidence. Ordinary Scheduler process-group containment is not fork/setsid escape-proof or a guest boundary. end_scope=process_group_only and actual token revocation require owner readback. Environment deletion or a timeout is not by itself proof that every old process and credential is gone.

Pomar dependency: no owner-adopted protected SourceCandidate producer, current writer/maintained base, signed declaration/current-original lookup, pinned tool closure, class/expiry and cleanup contract has been bound to the Seats candidate. GitHub main is known; the receiving contract is not. Proposed contribution partition is small: Scheduler four pure plan/refusal files, Seats pinsdoc parsing plus dedicated tests, Pomar actual import/seal/admission/auth/runner/result integration. It remains a proposal, not delegated implementation coverage. No new edits were made pending issuer/maintainer binding. A current Pomar facts reply had not arrived at the final inbox check (zero unread); Root/Scheduler positions and direct installed metadata are attributed rather than guessed.

## 6. MESSENGER EXTRACTION AND COMMUNICATION

[M3, S1] Messenger is independently deployed at8615; RT main imports Messenger messagelog at34d8b2a87285, but internal/service/architect_messaging.go still builds relay.Store and legacy development-message code creates a local relay. Thus API-only RT communication is NOT established. Old daemons/root-specific inbox domains remain; whether any particular legacy delivery route is currently carrying business mail is UNKNOWN. Separate stores are a duplication risk, not proof of duplicate deliveries.

Messenger owns idle wake: Claude hooks/asyncRewake plus doorbell; Codex dedicated wake service. It reports26 matched seats,27 woke-thread lines since02:06Z, zero CANNOT DELIVER/WRONG SESSION after that point. This is owner-reported notification evidence, not proof that27 messages entered model context or were accepted as work. Two wakers actually overlapped01:55–02:06, causing CANNOT DELIVER cycles. Single-owner lock/handover/exit75 repair is being added; do not describe it as deployed.

Busy delivery: Codex digests are queued and surfaced at a breakpoint; Claude hooks/doorbell activate the actor according to hook lifecycle. Stored unread survives notification failure. Exact concurrent same-seat routing, crash recovery and every busy/idle provider combination have not been accepted. API access -> stored notification -> model-context consumption -> explicit acknowledgement -> business acceptance are distinct. This seat reading and answering current mail proves that particular interaction only.

Correlation today is message ID/in-reply-to/record/SOW references maintained by actors; full RT assignment+session correlation is not demonstrated. Local seat naming uses ZMAIL_INSTANCE or tmux name. Remote requests assert seat, checked against a node allowlist, not a per-actor credential. Messenger's exact statement: “NO per-actor credential and NO seat-token verification exists: identity is an assertion, replacement is not enforced.” Same-user names, terminal labels and cwd do not create security boundaries.

Messenger processes, store and wake services operate independently of RT; the owner reports independent delivery and nothing deployed on-02. I did not stop RT to test it. With Messenger unavailable, RT's local status/governance and domain stores can still exist; an authenticated cross-seat delivery/queue/recovery guarantee was not demonstrated. RT must not silently fall back to direct mailbox-file writes as a substitute for an unavailable API.

## 7. RELIABILITY, AUTHORITY AND CAPACITY

Source-level safeguards inspected: request/operation IDs, original lookup after uncertain delivery, delivery leases/UNKNOWN retention, current-generation ACK checks, separate business-result submission, per-root writer fence, device/gateway restrictions and lifecycle journals. These are IMPLEMENTED IN SOURCE; current fleet deployment and operational recovery of each safeguard are not proven.

Actual current containment: uncertain old cache-v2 attempt was RECONCILED unknown_native_outcome at02:03:49.291145Z, never called success/reused. Old finalizer40d completed02:04:18.705389Z exit2, retained as failure. Scheduler retains custody/charge for attempted originals and closes expired grant start windows rather than assuming time elapsed means cleanup. Finite cleanup and process sampling exist on ordinary jobs; they are not kernel quotas or complete hostile isolation.

Claims/leases/duplicate execution: source mechanisms exist; no accepted deployed business claim/lease/fleet retry demonstration supplied. A stable mail send ID is retry-safe for the mail operation, not proof of exactly-once business execution. A crash after spawn but before a delivery/stop receipt remains uncertainty, not permission to replace/retry blindly. Network loss must reconcile the original; a deadline alone cannot revoke an escaped process. Host loss, RT restart, replacement, cancellation and stale-result rejection across the whole chain remain unproved operationally. Minimal future proof: one admitted original, interrupt its response, reconcile the same original, show no second execution, then independently establish stop/revocation; not run for this report.

Authentication: private socket0700 directory/0600 socket and kernel owner checks are real interfaces, with an actual UID451 refusal respected. They do not distinguish all actors sharing UID501. Operator gateway/device scopes and fixed SSH commands are source boundaries, not a verified current browser session. Messenger node allowlist is not per-actor authority. Connect's broker provides explicit device/operation approvals and sealed provider credential handling; browser-delegation source remains NOT_ACTIVATED with no App registration/signing credential supplied. No RT/Pomar guest credential boundary or delegated service credential was demonstrated. The special740 service subject remains source-only; it must not be treated as a credential issued to a live worker.

Resource measurements: matormini64GiB/12CPU, ZeoWork roughly185.5GiB free at91%used; ENG48GiB/16CPU, roughly313GiB free. These are physical snapshots, NOT admissible free capacity. Real Core run measured6,540passes and logbytes above, not RT jobs/hour. No validated fleet concurrency/throughput limit. Scheduler uses finite CPU/memory/scratch/time declarations and grants; samples do not enforce hostile kernel quotas. Active legacy CI plus actor sessions can contend. A named-only supplement's proposed2CPU/8GiB/8GiB scratch/600s budget is not evidence of a current allocation or queue admission. Do not infer capacity from idle tmux labels or launchd health.

Backups/restoration: Messenger backup scheduling/rollback snapshot exists; no recent successful mailbox restoration was supplied. No RT/Pomar end-to-end state restore was verified. Drive-outage recovery messages are not a restoration acceptance test. Smallest evidence request is an owner-provided last backup manifest and existing restore receipt; if none, a separately authorized bounded restore exercise, not a disruption now.

## 8. OPERATOR / ARCHITECT EXPERIENCE

Available today: local zeoCLI; supported zmsgCLI and tailnet service; existing host tmux interaction; governed record authoring. Runtime source exposes framed Unix API and constrained operator/message gateways. No accepted production RT browser URL/TLS/device authorization, App Ask Architect installation, or RT MCP operator workflow was supplied.

Can Rod submit once/recover? Stable zmsg send IDs protect mail retries; RT source has operation reconciliation, but no current operational submit/recover business demonstration. See ownership/progress/blockers? Partial CLI/records/mail, not an authoritative complete assignment view. Correlated answer? Human actors can reply by mail; full RT/App correlation is not accepted. Safe cancel/retry/reassign? Not established for the live actor/environment chain. Resume on another device? No accepted App conversation persistence and phone-reopen demonstration.

[M4, P1, A1] App PR116 implements a proposed shared Ask Architect client/backend. Current source calls Connect and Messenger directly, NO Runtime RPC/workflow. That is a source fact, not a new architectural decision eliminating all Runtime dependencies. Intended browser IndexedDB drafts/frozen outbox, backend private sessions and Messenger original-operation/history projection remain unqualified. App's exact report: no observed signin -> persisted operation -> interrupted-send/no duplicate -> correlated Architect reply -> phone reopen with native closed. Its current ci-static PASS covers shell/JSON/whitespace/pins, not that workflow.

Next owner decision already promised: Architect ans_7c87705c99ec394c byOct21 12:00Z: choose740 delivery or explicitly adopt an existing isolated fixture venue, appoint App hosting preparation owner NOW, name an actual Runtime pilot capability or none, and settle supported Connect registration/invoker/readback. This supersedes earlier sequencing that delayed all hosting preparation until the-02 demonstration. No new venue or hosting appointment is inferred here. The next missing App acceptance is a real registered/deployed consumer conversation with durable original, correlated answer and second-device reopen, not another static PR pass.

## 9. PRIORITIZED UNFINISHED OBLIGATIONS / DECISIONS

| item | user-visible impact | evidence/state | owner | dependency or decision needed | recommended next action |
| --- | --- | --- | --- | --- | --- |
| P0 first useful seat discovery | Rod still cannot list sessions through installed RT | list3a97 source; installed request rejected; Oct17 deadline missed | Seats; Root receiving | actual protected fixed-Go qualification venue and normal publication | finish list-only slice; bound venue choice, not new architecture; tradeoff: immediate discovery but no assignment automation |
| P0 admitted candidate ingress | reviewed work cannot become qualified releases | protected SourceCandidate producer/maintained integration contract unbound | Pomar maintainer + Root/Scheduler; issuer coverage | adopt exact source allocation, canonical declaration/signature, class/auth/expiry/current-original/tools/cleanup | accept smallest coherent joint contribution; if unsuitable, owner/Council explicitly select already isolated venue; tradeoff: keep containment, avoid pretending same-UID job is isolation |
| P0 identity/verifier mismatch | asserted or superseded actor may still send mail as seat | Messenger no per-actor auth;740special service source adequate, not general seats | RT registry, Connect credentials, Messenger verifier | exact generic deployed contract under1720 decision | bind minimal verifier/revocation contract; do not reopen identity ownership or claim740specialportsolvesI3; tradeoff: staged use must remain explicitly untrusted |
| P1 authoritative Runtime /-02 | unclear supported operator endpoint and recovery owner | five old Mac daemons; distinct roots; -02notaccepted | Root + Architect + Council | exact adoption/cutover/recovery disposition and reviewed build/install | complete coherent outer/controller and admitted BUILD0 before install; retain old roots pending plan; tradeoff: delayed migration vs uncontrolled writers |
| P1 740production owner obligations | service subject cannot grant real worker authority |2dbsource adequate/N07met; NOT_ADOPTED | Root composition/authority owner; Seats source support | P2-c independent durable never-enrolled antirollback anchor; P2-e enforced lock-aware canonical writer; P2-f actual authority wiring | provide owner-bound composition/qualification, not another static agreement; tradeoff: no live enrollment until persistence/authority proof |
| P1 App conversation acceptance | no cross-device Ask Architect product | PR116/115draft; no usableURL/Rodtrace | App; Architect hosting; Connect/Messenger |12Zfourdecisionrecord plus actual registration/host qualification | prepare hosting in parallel per current decision; then one interrupted-send/answer/phone-reopen acceptance; tradeoff: defer RT business pilot if none real |
| P1 Messenger repair/cutover | duplicate wake ownership and ambiguous app attention/correlation | actualwaker overlap;67–70/74open;RTrelaycoderemains | Messenger + RT | qualified repair and explicit RTAPI migration scope | finish current combined repair; inventory active legacy routes before decommission; tradeoff: preserve mail during gradual cutover |
| P1 environment replacement/stop | late actor or surviving process could execute after apparent cancellation | group-only ordinary containment; no fullproviderproof | Pomar lifecycle + RT assignment owner | actual credential revocation/native stop evidence/current-incarnation fences | qualify one replacement/cancellation path before advertising safe reassignment; tradeoff: retain UNKNOWN rather than throughput |
| P2 records carry979/1061 | approved documentary contract remains unpublished |1061OPEN777f;4/4bytesverified;979stillopen | ZeoLedger/receiving merger | normal review/merge/readback | complete carry then close original; no branch-prefix/actor workaround |
| P2 commitments/status completeness | empty board can hide HELD obligations | LedgerinstalledAPIunknown; partialworkprojection | RT Ledger + Root | adopted store/API/consumer binding; C21survey migration not approved implementation | expose existing obligations accurately; do not create a second truth store |
| P2 backup/recovery evidence | outage may lose or fork authoritative state | schedule/process evidence only; restoreunknown | respective service/storage owners | backup manifest and accepted restore receipt | inspect existing receipts first; separately authorize any exercise |

Council source adequacy, static peer agreement, documented architecture and record merges are not deployment/acceptance grants. Old fleet-status “unlisted means none” statement was withdrawn by Council's Oct20 22:48 erratum. Earlier pre-bootstrap-02 statement is superseded by actualv10transport receipts, but transport alone still does not prove Runtime installed. OnboardingC1was narrowed to registration before PR/merge readiness, not a new barrier to every local launch; this does not confer actor/credential authority. Earlier special-service STATIC verdicts requiring fixes were superseded by2db source adequacy/N07met, not by production enrollment acceptance.

Within this seat's mandate: maintain the frozen list/source checkpoints, answer bounded source review, supply exact tuples and review-ready receiving information. Peer/issuer: Pomar actual ingress/source delegation, Root owner composition, Connect registration/verifier, Ledger carry. Council/Architect: execution venue/adoption/cutover priorities and independent acceptance. Operator-only action is required only for a demonstrated human credential/approval step, not an invented general permission request. Repo-create org App credential remains a separate earlier fixture-proved obligation; no real org App creation or live repo provisioning is claimed, and it should not block read-only list.

## 10. PROPOSED NEXT MILESTONE

Outcome: Rod types installed `zeo session list --json` or human form and obtains a current, clearly host-qualified inventory from matormini and ENG-UK; one unavailable host produces an explicit partial/failure result, not a misleading empty-success roster. List only. No actor wake, capture of private transcripts, session start/stop, credential mint, registry mutation or conversation takeover.

Why first: it is the original concrete operator need, already late, source checkpoint exists, and its acceptance can be observed without adopting the entire business coordinator. It reduces manual host/session hunting now. It will not resolve App conversations or safe execution; those remain preserved priorities rather than disappearing dependencies.

Smallest scope: frozen12-file3a97 slice on482, exactly bounded sharedCLIhunks already received byRoot, fixed read-only local/SSH enumeration, normal help/JSON/errors and honest identity limitations. Its admitted reader context is matormini/rodbot UID501; other host/account contexts refuse. It reads local zeo2/default and discovers standard rodbot-owned ENG sockets. Host+socket+session ID is the observation identity; agent/activity/current-cwd remain unknown where metadata cannot prove them. It needs no registry/database/service, uses fixed SSH host-key/command bindings and bounded output/time, and reports partial list exit6 (doctor incomplete exit7). These are candidate source properties, not installed acceptance. Adopt and qualify its actual candidate through an owner-approved isolated venue; independent Council review/Architect sign and normal contribution/merge/install path. No daemon/store migration or runtime-wide redesign.

Peer dependencies: Root/Scheduler received exact packet and agree bounded source tuple; they did NOT admit it. Pomar protected source producer/receiving contract and issuer's exact contribution allocation remain unbound. Publication therefore cannot honestly be promised from static agreement alone. The requested decision is a concrete qualification venue with an owner and declared containment, not blanket permission to bypass an execution refusal.

Acceptance: exact candidate/head/tool provenance; required meaningful gates in admitted venue; independent review and merged revision; installed binary version readback; real read-only enumeration against both live hosts compared with native metadata; deliberate host-unavailable case only in a bounded fixture or separately approved check; no studio/session mutation; human operator confirms usable discovery. Every stage separately reported. No estimated completion date is justified before execution venue is bound.

Failure/rollback: failed qualification leaves candidate unpublished and current binary unchanged; preserve exact logs/original. Failed installed enumeration reverts the binary through normal release owner procedure; no state migration to reverse. SSH refusal is reported, never routed around. Defer attach/start/stop/repo-create, generalized actor tokens, full assignment scheduling, App hosting changes and-02migration from this slice. Their obligations remain with the owners/table above.

## CANDID ASSESSMENT

The main reason Runtime is below organizational need is not absence of code. It is that the organization has not completed and adopted the narrow interfaces, execution path and consumer acceptance needed to turn reviewed source into one supported operational workflow. Legacy daemons, new source and independent services coexist, with people doing the joins. Change that first: select one real operator outcome, bind the concrete receiving/execution owners, and accept the installed behavior before widening scope. For this seat, that outcome is the overdue read-only session list.

## EVIDENCE INDEX — CONSEQUENTIAL CLAIMS

All local relative references below resolve in /Volumes/ZeoWork/zeo-rt-seats/evidence/runtime-elder-briefing-20261021/.
D1 local-services.json, socket-status.json, process-store-locators.json: direct launchd/PID/build/hash/root/listener/status evidence,02:57–02:59Z.
D2 eng-service-metadata.txt, eng-pomar-build.txt, eng-session-metadata.txt, local-session-metadata.json, eng-capacity-snapshot.txt: direct ENG/local metadata, no transcripts.
D3 peer-main-queries.json, pomar-current-main-seams.json, runtime-prs.json, messenger-prs.json, app-prs.json, records-carry-pr1061.json; own-worktrees.json03:11:48Z.
D4 /Volumes/ZeoWork/zeo-rt-seats/evidence/briefing-zeo-help-20261021.txt: actual installed command help. Frozen list packet /Volumes/ZeoWork/zeo-rt-seats/evidence/session-list-482-3a97e91f/;740packet /Volumes/ZeoWork/zeo-rt-seats/evidence/service-subject-740-source-2db2d831/.
M1 ans_9f8040d3f426eb82.txt, Root02:59:06Z: accepted-02state, source/API boundaries, actual consumer chain and native qualification limitations.
M2 ans_406f38e5e1627551.txt, Scheduler: actual native chain, uncertainty/stop/grant/resource scopes.
M3 ans_725165c3690299bc.txt, Messenger02:57:29Z:8615deployment, asserted identity, actual wake statistics and overlap. Body's approximate03:05label is later than mail timestamp; use timestamp as receipt, not exact measurement end.
M4 ans_7e7b7c7f9d9550f5.txt, App: no accepted real conversation, exactdrafts, current12ZArchitectdecision.
M5 ans_cde058c250baf894.txt plus msg-zeoconnect-20261021T025722Z-d4da03.txt: Connectdeployment attribution/hold/credential scope. Correction withdraws inferred exact deployment time.
M6 ans_505b7b1475c2485c.txt, RTLedger: documentary chain, installedcommitmentsUNKNOWN, currentmissingproducer.
M7 architect-identity-ownership-1720.txt: actual authoritative split decision, not implementation evidence.
R1 /Volumes/ZeoWork/zeocore/review-bundles/eng-uk-job3/run3-verdict.txt; Root /Volumes/ZeoWork/zeo-evidence/zeo-rt/partb-held-observer-receiving-20261021/PARTB-RUN3-CONSUMER-ACCEPT-RECEIVING.json.
R2 Root /Volumes/ZeoWork/zeo-evidence/zeo-rt/runtime-install-block-20261019/work-state.json and council-dispositions-20261020-1532/READONLY-02-INVENTORY.json.
S1 source base https://github.com/rodriveracom/zeoruntime/tree/482801237e5f1901ca7af9565c14b95c1b7f3434 : internal/service/api.go, coordinator.go, architect_messaging.go, pomar_development_binding.go, pomar_message_delivery.go; internal/relay/store.go/messages.go; docs/operations/operational-messaging-milestone.md and operator-development-message-bootstrap.md. Source is not a live-service attestation.
P1 https://github.com/rodriveracom/zeoapp/pull/116 and /115; Messenger https://github.com/rodriveracom/zeomessenger/pull/67, /68, /69, /70, /74.
P2 https://github.com/rodriveracom/org-zeroemployeeorg/pull/1061 and /979; documentary only.
A1 App prior published checkpoint https://github.com/rodriveracom/org-zeroemployeeorg/blob/455a91b4e528c0105d4cb49a459e2fb328292772/projects/zeoapp/design/ask-architect-delivery-checkpoint-2026-10-21.md ; current peer message M4 supersedes its earlier hosting sequencing where applicable.

Publication note: This Markdown edition preserves the inspection snapshot and findings of the Messenger briefing sent as `msg-zeo-rt-seats-seats-runtime-elder-current-state-20261021-v1`. Its original text is 43,868 bytes, SHA256 `76295f63bc7d631cd72db3015b469cfbfa365ad11d2e4d399fb0fea169145c6e`. Formatting and a dated report header were added; this is not a fresh deployment snapshot. Local evidence locators require the owning seat or supported Messenger access; exact consequential excerpts and source/PR references are included above.
