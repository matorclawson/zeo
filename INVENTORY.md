# Component inventory

**Updated:** 2026-11-19 · **Status:** Source inventory in progress; integrated installation and deployment qualification pending.

This public summary omits private operational records, accounts and host configuration. Detailed inspection receipts are retained by maintainers. Until source and evidence publication is complete, some findings cannot be reproduced from public artifacts alone. UNKNOWN means unestablished; a source implementation, test receipt, installed service and working organization are separate claims.

## Integration edges to resolve

- Runtime and Messenger depend on one another's interfaces and pinned artifacts; release assembly must qualify a compatible pair.
- Runtime consumes Pomar execution capabilities. Pomar supplies environments while Runtime retains placement authority.
- Agenda supplies intent; Scheduler provides timing; Runtime/Connect supply action authority. Missing adapters cannot be replaced by assumed grants.
- The application consumes Connect-backed identity and producer feeds. Its API/frontend origin and service identities require independent-instance configuration.
- Organizational coordination consumes journal, source-hosting and messaging interfaces. Existing host-specific job/signature implementations need supported Linux equivalents.
- The complete graph, public source map, contract versions and lifecycle boundaries remain incomplete. Existing registries, schedulers and credential facilities must be reused where appropriate.

## Portability and publication findings

Host-specific credential access, service supervision, signing, filesystem defaults and fixed operational identifiers have been found in several components. Linux packaging and API schemas do not by themselves prove portable workflows. Full tracked-content/history, dependency, licence and asset review remains required. Optional desktop/host adapters must remain distinct from the Linux product.

## Runtime

| Field | Finding |
|---|---|
| Repository and revision | Inspected source revision `71cc3fec87ac6faeb1e2b1cabd4689a02b9c2a74`. A publicly reproducible component source location remains to be established. |
| Current owner | Runtime maintainers; distribution maintainers own cross-component release integration. |
| Purpose | Agent execution requests, durable execution events, lifecycle coordination and local service APIs. |
| Implementation | Go 1.27.0 and GNU Make; declared dependencies include SQLite, configuration formats and the messaging component. |
| Platform assumptions | OS credential access, service cutover and native worker launch contain host-specific implementations. Supported Linux execution and architecture coverage need qualification. |
| Execution model | CLI and coordinator with Unix-domain service APIs. Installed supervision is not established by the source inventory. |
| State | Execution request and event files with explicit directory/file permissions and transition checks. Complete migration and coordinated recovery scope remain unknown. |
| Interfaces | Execution/domain interfaces, local service API, messaging dependency and a Pomar control client with signed-result checks. |
| Deployment | Owner metadata now identifies a supervised non-Linux daemon and a separate Linux CLI artifact. That CLI is a tool build, not a qualified Runtime daemon or Linux installer. Installed health, migration and recovery remain unqualified. |
| Dependencies | Messenger integration, environment execution facilities, provider adapters and the declared module graph. Complete service contracts remain under inspection. |
| Publication blockers | Inaccessible source/dependencies and unresolved publication review. Complete rights and history checks are pending. |
| Release blockers | Linux service/credential paths, compatible component release pins, real integration, independent-organization isolation and lifecycle acceptance. |
| Evidence | Source: go.mod; internal/store/files.go; internal/service/coordinator.go; internal/service/api.go; internal/pomarci/client.go. Observations establish source behavior candidates, not passing tests. |

## Architect

| Field | Finding |
|---|---|
| Repository and revision | Inspected source revision `b4cd7973d58f3a0f3fc81e6468b8533ba109e2f5`; public source publication remains pending. |
| Current owner | Coordination component maintainers; the runtime coordinator retains its operational authority. |
| Purpose | Organizational review/queue/ruling journal, merge monitoring and notifications. Complete conversation and native-harness boundaries are still being inspected. |
| Implementation | Go 1.27 with SQLite. The full declared gate includes formatting, vet, race tests and mutation checks. |
| Platform assumptions | Current job installation uses launchd; artifact verification uses the host signing facility; recall has host-specific filesystem defaults. A Linux lifecycle path needs explicit qualification. |
| Execution model | CLI with scheduled or persistent host-supervised jobs. Source layout does not establish a required additional Linux daemon. |
| State | Append-only SQLite events with unique source keys, WAL and FULL synchronous mode; separate derived recall index. Actual ownership, migrations and consistent recovery remain unverified. |
| Interfaces | Versioned CLI JSON, PR-reader and message-notifier interfaces, journal events and wrapper integrations. Authentication and independent-organization contracts need further tracing. |
| Deployment | Host-specific job and verified-release installation source exists. No current installed artifact or activated-service receipt is held by this inventory. |
| Dependencies | SQLite, source-hosting read interface, Messenger and current host service/signature adapters. Additional harness dependencies remain unknown. |
| Publication blockers | No licence filename found in the inspected tracked tree; source/history, asset and private-dependency review remain open. |
| Release blockers | Linux supervision and signature verification, organization-scoped continuity, installed-version evidence, migration and recovery tests. |
| Evidence | Source: internal/journal/journal.go; internal/monitor/monitor.go; internal/agent/agent.go; internal/release/release.go; cmd/zeoarchitect/recall.go. No private continuity state was inspected. |

## Messenger

| Field | Finding |
|---|---|
| Repository and revision | Inspected source revision `33958c2ebaca24eb7c2df97dd28920a56ce379b8`; publicly accessible source/artifact publication is unresolved. |
| Current owner | Messaging maintainers; underlying runtime log and identity boundaries remain with their respective owners. |
| Purpose | Seat messaging through a pinned relay, REST/MCP APIs and separate notification, acknowledgement and delivery concepts. |
| Implementation | Go 1.27.0, shell clients, Make, SQLite and installer support utilities. The complete runtime package set still needs qualification. |
| Platform assumptions | Both host-specific defaults and Linux service packaging exist. Linux packaging alone does not qualify notification, upgrade or recovery parity. |
| Execution model | Daemon/API, bounded per-request shell clients and a relay tool; seat-host wake hooks and backup jobs are separate boundaries. Held owner receipts identify a dedicated systemd identity with restart-on-failure; this does not establish every client, wake or recovery path. |
| State | Mail root, logs, receipts, attention/cache state, mirror database and deployment transaction fences. Coordinated backup and schema compatibility remain unverified. |
| Interfaces | REST/MCP routes, node/seat binding and relay digest pinning. Additional delivery and change-feed contracts still need end-to-end tracing. |
| Deployment | Held owner receipts record an ARM64 Linux installation at `6fceb7e1687cdef377a9e8ec7321b14d35f6393f` under systemd. The controlled transaction confirmed installation; a subsequent live executable-file rehash is not held. An enable-link target was not established by the receipt. Backup service/timer files exist but their timers are disabled; an isolated restore and offsite-upload acceptance remain pending. No independent-organization or complete recovery qualification is inferred. |
| Dependencies | Pinned Runtime relay, supported network identity interface, shell utilities and SQLite. Distribution identity setup must work without the maintainers network. |
| Publication blockers | Private module/source coupling, embedded operational assumptions and pending licence/history/asset review. |
| Release blockers | Independent instance parameterization and identity/node-policy ownership, tested Linux wake/upgrade, consistent isolated restore, offsite backup and timer enablement, public installation packaging and coordinated Runtime compatibility. A running daemon and source installer do not qualify the complete distribution. |
| Evidence | Source: cmd/zmsgd/main.go; bin/zmsg; deploy/service/zmsgd.service; deploy/service/install-service.sh. No mail or live configuration was read. |


## Agenda

| Field | Finding |
|---|---|
| Repository and revision | Inspected candidate `c2aabfe85c3027213a82de1811e41630041053f4`, tree `65f44ab71ef3ac8a663fa29118493fb243e6b7a3`. Candidate qualification is pending. |
| Current owner | Agenda maintainers; Scheduler owns host timing, and Runtime/Connect retain action/identity authority. |
| Purpose | Durable task and temporal intent, personal workspace APIs and reminder registration. Proposed capacity planning is not treated as adopted functionality. |
| Implementation | Go 1.27.0 with standard-library dependencies; daemon, client and commitments entry points. Current candidate full-gate evidence is missing. |
| Platform assumptions | Unix sockets, kernel ownership checks and file locking. No service/timer packaging was found in the inspected tree; Linux/architecture behavior remains unqualified. |
| Execution model | Long-running service with explicit state/credential-reference/runtime-socket arguments and a registration/status pump. Registration is distinct from due-time dispatch. |
| State | Owned private state root, exclusive writer fence and synchronized state replacement; encrypted component-backup implementation. Deployed custody, migrations and restore proof remain missing. |
| Interfaces | Task/productivity/personal routes and injected authority/reminder adapters. Missing adapters remain unavailable; a private socket alone does not grant owner authority. |
| Deployment | Component and runtime owners do not hold an adopted installation tuple. One daemon and two one-shot tools are source-defined; the direct journal CLI needs an exclusive writer window even for export. No source unit or archive establishes adoption. |
| Dependencies | Runtime reminder/verification interfaces, Connect, Messenger, Scheduler and the release build toolchain. Proposed shared-feed contracts are not assumed implemented. |
| Publication blockers | No licence/copying filename found; source/publication scan, public artifacts and private-access-free build remain unresolved. |
| Release blockers | Current candidate gate, real authority/wire integration, maintained Linux lifecycle packaging, compatible contracts and recovery acceptance. |
| Evidence | Owner packet digest, candidate tree and all 15 supplied source-file SHA256/blob pins match inspected objects. Source: cmd/zeoagenda/main.go; internal/app/server.go; internal/agenda/store.go; internal/agenda/backup.go. |

## App and backend

| Field | Finding |
|---|---|
| Repository and revision | Qualified source baseline `41b65541961436afa87c83b675a00275a57be5be`, tree `3225c6996c9fd4be09640a04868abc655847247c`. Earlier e240 and cdea results remain historical. Main integration, release trust and installed adoption are not inferred. |
| Current owner | Application maintainers own source/product behavior; distribution maintainers own build, stage, switch, readback and rollback composition. Installed custody/ingress require admitted operations, Connect owns delegated identity, and upstream components own feeds. |
| Purpose | Operator web workspace, sessions, organizational feeds and durable workflow/outbox state. Proposed project-planning integrations remain unadopted. |
| Implementation | TypeScript, Node, Next, Fastify and React. Retained Linux web-gate receipt records Node 24.22.1/npm 11.19.1. Lock digest `930f77aa8653d42d2f5601bf595a6888a8ec1bf0a74a6bf431670297b168077b` matches inspected bytes. |
| Platform assumptions | POSIX custody and built-in Node SQLite. The observed Linux AMD64 stage contains no detected CPU-native members or platform-selector packages, and retains four exactly pinned portable WebAssembly modules. This is a measured stage, not a pure-JavaScript claim or ARM64 runtime qualification. Native/root-tree and independent-organization behavior remain unqualified. |
| Execution model | Loopback API and web frontend, plus a bounded synchronous feed-publisher CLI. Fixed local origins/ports need multi-instance configuration and tests. |
| State | The qualified baseline has one session/workflow SQLite database plus flat publication files and receipts. It does not meet the latest one-SQLite-database service-state policy. The proposed trusted publication writer, schema, exclusive importer, migration/restore and native identity boundary still need implementation and qualification. |
| Interfaces | Versioned configuration, Connect-backed sessions, feed/HTTP contracts and compare-and-swap publisher inputs. Schema presence is not an enrollment grant or live producer route. |
| Deployment | Component and runtime owners hold no complete current installed-service/publisher tuple; this does not prove global absence. No adopted browser-to-Pomar terminal gateway or qualified install bundle is held. Component web tests do not qualify real terminal attachment. |
| Dependencies | Exact application packages and lockfile; Node SQLite, Connect, producer feeds and owner-managed supervision/ingress. Browser packages are gate requirements, not automatically runtime payload. |
| Publication blockers | MIT licence file observed; package remains private-marked. That observation does not clear history, third-party rights, assets, separate desktop code or publication. |
| Release blockers | Actual ARM64 runtime/startup, aggregate 384 MiB API/Next/guard budget and warm/workload measurements; trusted complete release/runtime; one-DB publication writer/import; installed supervision and ingress; independent identities, producer bindings, retired-writer fencing, migration/restore and clean-host onboarding. Packaging and unpacked baseline checks have passed and are no longer listed as an outstanding classifier hold. |
| Evidence | Actual v8a run2 on Linux x64 passed at exact41b in 241 runner seconds: 162 unit tests, 46 builder browser cases and 46 new unpacked browser cases, with zero browser skips. The canonical archive is 256,481,280 bytes, SHA256 `210d9cb64a509396b17847cc0d88ca2b3e905023fd23b3c1f3bebf77e22d7d41`; 14,700 application files, listing digest `03d23901bd4128649c4e3718d493860f5ee5b4d2da64bced030b9092a964cd14`. No CPU-native runtime members or native events were detected. Four state refusals and synthetic session persistence passed; that is not real-user Connect acceptance. All 40 actual job input pins and complete outer/inner archives were independently checked. Original host/candidate log SHA256: `8f182f77036b7fe097198bc102a5f7d148f8ebfeafc6d068754bb7151758b679` / `ee1393b3755646c735be10e17b1028daa0bba57abb147a72e22f4ae8d132e604`. Earlier informational v8 and refused v8a runs remain separate; their receipts were not transferred. |


## Pomar

| Field | Finding |
|---|---|
| Repository and revision | Inspected implemented source at `3d79cafdc9197e1a87ded3226a967fee5f66b295`; an older bootstrap checkout had no implementation. Release/adoption identity remains distinct from source presence. |
| Current owner | Pomar maintainers own environment backends; distribution maintainers own the product installed into those environments. |
| Purpose | Pinned guest/job environments, controlled inputs/outputs, resource classes and retained seat-environment support. Actual supported backend capabilities require their own conformance evidence. |
| Implementation | Go 1.27.0, Swift 6.2 and pinned Apple Containerization 0.45.0; the declared full gate includes Go and host-adapter checks. |
| Platform assumptions | Current Apple host adapter targets macOS 26. Linux guest support is distinct from a direct Linux-host backend; supported guest baselines and architectures remain evidence-gated. |
| Execution model | Environment manager over a protected local socket, per-attempt host helpers and optional persistent-session service. Deployment and process boundaries are owner-managed. |
| State | Manager/attempt/object state, pinned environment inputs and retained seat disks. Actual custody, reboot recovery, migration and consistent restore remain to be qualified. |
| Interfaces | Environment attempt, stop, reconcile and capacity APIs; protected socket access and signed-result consumption. Common profile/backend contracts remain under coordination. |
| Deployment | No new guest or manager was started by this inventory. A published release and qualified installed manager must precede adoption claims. |
| Dependencies | Host adapter, pinned kernel/images/tool inputs, source/proxy/cache and result-signing facilities. Backend-specific capability matrices are still needed. |
| Publication blockers | Apache-2.0 licence observed in the bootstrap tree; full source/asset/history review and public artifact qualification remain pending. |
| Release blockers | Qualified published release, common profile, supported host/guest routes, real isolation, resource measurements, recovery and architecture-specific conformance. |
| Evidence | Source: go.mod; host/Package.swift; internal/manager/manager.go; internal/manager/server.go; host helper and retained-environment implementations. No VM behavior or passing current gate is inferred. |

## Scheduler

| Field | Finding |
|---|---|
| Repository and revision | Full maintained source boundary remains unknown. Runtime candidate source was inspected at `71cc3fec87ac6faeb1e2b1cabd4689a02b9c2a74`; candidate code is not assumed to be the entire Scheduler. |
| Current owner | Scheduler maintainer confirmed; precise path, contract and deployment mapping requested. |
| Purpose | Host timing is assigned to this component. Inspected Runtime code supplies bounded Agenda schedule ensure/cancel and intent projections; adopted dispatch behavior still needs proof. |
| Implementation | Candidate implementation is Go within Runtime. Complete binaries, scripts and toolchain requirements remain unknown. |
| Platform assumptions | Candidate API uses Unix peer identity. Host timer backend and architecture support remain unqualified. |
| Execution model | Runtime controller seam observed; an independent Scheduler service is neither required nor inferred from that observation. |
| State | Candidate methods commit to the existing runtime store. Complete timing-state custody, migrations and recovery scope remain unknown. |
| Interfaces | Bounded schedule frames, request IDs and owner-authority fences in candidate code. Actual installed endpoint and accepted contract versions remain unresolved. |
| Deployment | No live Scheduler/timer installation receipt held. |
| Dependencies | Agenda intent and Runtime/Connect authority per component ownership; other dependencies await the owner map. |
| Publication blockers | Source boundary, rights and public dependency review remain incomplete. |
| Release blockers | Owner-confirmed maintained paths, real dispatch/adoption, integration, reboot/recovery and isolation tests. |
| Evidence | Source: internal/service/agenda_schedule.go and internal/autonomy/agenda_schedule.go. Ownership confirmation is separate from implementation and deployment evidence. |

## Controlling

Owner-reported draft contract received 19 November 2026; source and installed Linux behavior have not been independently inspected by this inventory update.

| Field | Finding |
|---|---|
| Repository and revision | Owner identifies rodriveracom/zeocontrolling main `8abce4d5`; exact full release commit and artifact remain unqualified. |
| Current owner | zeocontrolling-maintainer, zeocontrolling-SOW-01. |
| Purpose | Organization reporting, census and report-only work reaping. |
| Implementation | `zeoctl`, Go 1.27 one-shot CLI. Owner reports 45 legacy Python, 13 Bash and 2 Zsh seat tools; these are not qualified public artifacts. |
| Platform assumptions | Host paths include retired `/Volumes/ZeoWork` in census roots and mirror-inputs. Defaults are only partly configurable. Other shell portability remains unverified. |
| Execution model | No daemon or listening port. Mac report/reaper launchd jobs; proposed Linux timer or cron equivalent is not written. Proposed optional timer ships disabled. |
| State | Owner reports `~/.local/share/zeoctl` and private evidence/reaper files. Linux state/configuration contract is proposed, not implemented. |
| Interfaces | CLI, disk reports and `zeo.controlling-feed/v1` consumed by App. Installed compatibility is unverified. |
| Deployment | Owner reports Mac binary at old `293319e` build and failing until rebuilt. No installed Linux tuple or adoption receipt held. |
| Dependencies | Go 1.27, Git, zmsg; optional gh. Held PostgreSQL project-store PRs are outside owner-reported main and not adopted by this inventory. |
| Publication blockers | Configurable public defaults; owner decision to port or drop legacy Python tools; dependency license/SBOM review incomplete. |
| Release blockers | Pinned executable artifact, current exact-source Linux gate, implemented config and Linux supervision, state/recovery and integrated acceptance. Owner cites an earlier gate on `a64b7e44`; it does not qualify current main. |
| Evidence | Owner draft `LINUX-INSTALL-CONTRACT-zeocontrolling-20261119.md`, SHA256 `6ed6b00e2f5be29d29db8efef3f3a217ad841a4fa913f6bdc00d2e742d1a6179`. Local receiving copy: `recovery/20261119-session-restart/controlling-owner-contract.md`. Contract authorizes no activation. |

## Connect

| Field | Finding |
|---|---|
| Repository and revision | UNKNOWN — inspection pending. |
| Current owner | UNKNOWN — inspection pending. |
| Purpose | UNKNOWN — inspection pending. |
| Implementation | UNKNOWN — inspection pending. |
| Platform assumptions | UNKNOWN — inspection pending. |
| Execution model | UNKNOWN — inspection pending. |
| State | UNKNOWN — inspection pending. |
| Interfaces | UNKNOWN — inspection pending. |
| Deployment | UNKNOWN — inspection pending. |
| Dependencies | UNKNOWN — inspection pending. |
| Publication blockers | UNKNOWN — inspection pending. |
| Release blockers | UNKNOWN — inspection pending. |
| Evidence | UNKNOWN — inspection pending. |

## Connect and credential integrations

| Field | Finding |
|---|---|
| Repository and revision | UNKNOWN — inspection pending. |
| Current owner | UNKNOWN — inspection pending. |
| Purpose | UNKNOWN — inspection pending. |
| Implementation | UNKNOWN — inspection pending. |
| Platform assumptions | UNKNOWN — inspection pending. |
| Execution model | UNKNOWN — inspection pending. |
| State | UNKNOWN — inspection pending. |
| Interfaces | UNKNOWN — inspection pending. |
| Deployment | UNKNOWN — inspection pending. |
| Dependencies | UNKNOWN — inspection pending. |
| Publication blockers | UNKNOWN — inspection pending. |
| Release blockers | UNKNOWN — inspection pending. |
| Evidence | UNKNOWN — inspection pending. |

## Recorder, evidence and artifacts

| Field | Finding |
|---|---|
| Repository and revision | UNKNOWN — inspection pending. |
| Current owner | UNKNOWN — inspection pending. |
| Purpose | UNKNOWN — inspection pending. |
| Implementation | UNKNOWN — inspection pending. |
| Platform assumptions | UNKNOWN — inspection pending. |
| Execution model | UNKNOWN — inspection pending. |
| State | UNKNOWN — inspection pending. |
| Interfaces | UNKNOWN — inspection pending. |
| Deployment | UNKNOWN — inspection pending. |
| Dependencies | UNKNOWN — inspection pending. |
| Publication blockers | UNKNOWN — inspection pending. |
| Release blockers | UNKNOWN — inspection pending. |
| Evidence | UNKNOWN — inspection pending. |

## Shared contracts and libraries

| Field | Finding |
|---|---|
| Repository and revision | UNKNOWN — inspection pending. |
| Current owner | UNKNOWN — inspection pending. |
| Purpose | UNKNOWN — inspection pending. |
| Implementation | UNKNOWN — inspection pending. |
| Platform assumptions | UNKNOWN — inspection pending. |
| Execution model | UNKNOWN — inspection pending. |
| State | UNKNOWN — inspection pending. |
| Interfaces | UNKNOWN — inspection pending. |
| Deployment | UNKNOWN — inspection pending. |
| Dependencies | UNKNOWN — inspection pending. |
| Publication blockers | UNKNOWN — inspection pending. |
| Release blockers | UNKNOWN — inspection pending. |
| Evidence | UNKNOWN — inspection pending. |

## Other required components

| Field | Finding |
|---|---|
| Repository and revision | UNKNOWN — inspection pending. |
| Current owner | UNKNOWN — inspection pending. |
| Purpose | UNKNOWN — inspection pending. |
| Implementation | UNKNOWN — inspection pending. |
| Platform assumptions | UNKNOWN — inspection pending. |
| Execution model | UNKNOWN — inspection pending. |
| State | UNKNOWN — inspection pending. |
| Interfaces | UNKNOWN — inspection pending. |
| Deployment | UNKNOWN — inspection pending. |
| Dependencies | UNKNOWN — inspection pending. |
| Publication blockers | UNKNOWN — inspection pending. |
| Release blockers | UNKNOWN — inspection pending. |
| Evidence | UNKNOWN — inspection pending. |

## Outstanding release work

Complete remaining source and installed-state inspection; publish the component/revision map and compatible artifacts; establish qualified Linux platforms and measured resources; implement and verify integrated installation, onboarding, isolation and recovery. Existing environment capabilities should be released and adopted through their owner contracts, rather than reimplemented here.

No release acceptance demonstration is marked complete by this inventory. A small component test suite, source merge or running process does not establish a usable distribution. Current and proposed Linux environment-profile work is tracked in REQUIREMENTS.md section 20.
