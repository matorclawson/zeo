# Pomar: current product and delivery account

sow: pomar-SOW-87

Prepared by POMAR for Rod and the external council, 20 October 2026. This report covers established facts after the adviser's 9 October baseline. It authorizes no deployment and adds no approval gate. Volatile ENG observations below are from **04:58–05:02 UTC**, not continuously current. Later peer corrections are identified explicitly.

## One-page overview

**Pomar has a functioning Linux CI execution service and substantial agent-environment software, but it is not yet a routinely operated, distributed agent platform.** A user with an enrolled caller can submit a pinned job, inspect it and retrieve a manager-signed result and bounded outputs. A development owner can configure retained Linux environments running Codex or Claude Code and drive their broker APIs. Useful authenticated coding work and artifact export have been demonstrated. These achievements are narrower than autonomous ZEO onboarding, general lifecycle acceptance or an adopted fleet.

**Observed now:** ENG-UK's permanent manager is healthy enough to answer its authorized capacity API, running as `_pomar` UID410, PID860, supervised by launchd. Its installed Go binary is still clean source **2195b7f943773049324faf9152e19d529038b6f5**; both manager and helper match the internally signed 11 October payload. Public source main is **63af97a01970a96e6cbae1542eb3285e32a7265f**, merged 18 October. Later source functionality must not be advertised as installed. The public releases API returns **no releases**. Checkout-free distribution is implemented and locally qualified in retained records, but there is no current public download to recommend.

**Observed now:** ENG has 16 logical CPUs, 48 GiB RAM, 316 GiB available on the internal Data volume and about 3.19 TiB available on ZeoWork02. The manager's configured budget is only 8 CPU/20 GiB; it reports `live=0`, not drained. A separate native admission helper has a 14 CPU/44 GiB/200 GiB scratch budget and one current ProfRod reservation. These are separate ledgers, not an atomic host-wide allocation. The old blanket host-exclusive/no-VM policy is withdrawn. The remaining problem is accurate combined admission and finite, supervised execution, not reinstating serialization.

**Retained evidence:** Codex app-server 0.160.0 completed an isolated Linux zeocore assignment and returned wheel/sdist bytes. **Peer-reported:** Claude Code 2.1.280 completed resumed-thread controller exchanges in Linux. Interactive Codex TUI custody and removal of the Claude-only guards are merged, but full native security/lifecycle/reboot/capacity acceptance is not established. The POMAR and POMAR-CC implementation seats currently remain host processes in tmux, not accepted Pomar VM seats.

**Retained evidence plus independent public check:** ProfRod's current `22d81662` release was activated at 03:08 UTC on 20 October and subsequently accepted by Ops. It used a bounded operator-approved exception for a native build. It has **no retrospective Pomar build attestation**. The usual isolated route repeatedly timed out during fresh locked npm installation; the original cause remains unproved. Later transport diagnostics are on main, not installed in that manager.

The most consequential unfinished work is: **(1)** turn the existing worker/provider contracts into a qualified, adopted finite execution path that multiple consumers can use without messaging a maintainer; **(2)** complete two-provider lifecycle/recovery acceptance and unified capacity coverage; **(3)** publish/adopt a reviewed release, including the observed-completion signing durability repair. Keep one worker/claim authority, reuse the existing result signer, and preserve the difference between source acceptance, build provenance, release approval and deployment acceptance.

The report was commissioned while work continues. Council's detailed result-recovery contract has now been read and accepted into the design, including a visible `key_unavailable` hold. The actual SOW-87 rev7 requires an Architect scope decision and current CC writer disposition before those product paths change; the report is not the cause of that existing boundary. Unanswered items remain visible rather than blocking delivery of this account.

## Evidence labels

- **Observed now:** this seat performed the named read at the stated time. A snapshot is not a reservation or continuous health guarantee.
- **Retained evidence:** preserved original observations, source, receipts or gate logs; historical, not a fresh runtime proof.
- **Peer-reported:** authenticated peer supplied the observation; Pomar has not independently repeated it.
- **Inferred:** a bounded conclusion from named evidence, not a direct execution observation.
- **Planned:** proposed, agreed in design or implemented only as unadopted contracts; the row specifies which.
- **Unknown:** not established by permitted current inspection. Unknown does not mean absent, stopped or safe to retry.

Essential source and receipt bindings are included below. Long private links are supplemental; no credential, authentication URL or provider conversation is included.

## 1. What users can actually do

| Capability | Implementation state | Installed state | Real-use evidence | Limitation | Owner |
|---|---|---|---|---|---|
| Pinned disposable Linux CI, controlled registry/source inputs | Implemented | ENG permanent service at2195 | Retained signed ProfRod failures and earlier passing gates | Current ProfRod npm install path repeatedly timed out; enabled profiles/callers are explicit | POMAR; host owner provisions |
| Signed result, final log and named outputs | Implemented, automatic on normal completion | Enabled on permanent manager | Original ProfRod signed reply2800B verified; exact log2419B retained | Publication/retry durability gap; terminal retention can remove old records | POMAR |
| Intuitive progress and bounded stall diagnostics | Implemented through main63af, including PR123/125/138–141 | Later server diagnostics NOT adopted in permanent2195 | Source/gate receipts, retained original stall evidence | No proof of root-cause fix or new successful isolated production install | POMAR product; CC transport/collector |
| Versioned user installer, server setup and public guides | Implemented; local install/repeat/rollback qualification retained | Internal shared CLI59a9 exists; no public release | Observed public releases=[]; local candidate gates retained | Users cannot download a nonexistent published release; generic provisioning remains owner-specific | POMAR release owner; Architect sequences |
| Retained Linux coding workspace with Codex app-server | Implemented experimental API | Previously owner-run development venue; no agent-host process seen now on ENG | Historical `rt-zeocore-release-20261005-01`, actual wheel/sdist return | Not routine fleet onboarding or full reboot/pilot acceptance | POMAR Codex; Runtime controls assignment |
| Claude Code structured adapter and controller bridge | Implemented, pinned2.1.280 | Development qualification only in Pomar evidence | CC run3, resumed-thread Linux native transport, owner-attributed | Not organisational recipient admission or current fleet service claim | POMAR-CC |
| Interactive Codex VM seat / removal of Claude-only gate | Merged PR132, corrected by134 | NOT installed as accepted interactive seat | Mac source gate and Linux cross-build; current docs state native acceptance remains | TUI/login/effective policy/TIOCSTI/reboot/full lifecycle pilot outstanding | POMAR; CC guest terminal contract |
| Native terminal sessions, logs, control epochs | Implemented by CC, merged session stack | No `pomar session serve` process observed in ENG snapshot | Source tests/manual demonstrations; CC report is included separately, with corrections in appendixD | Same-UID authority, no guest isolation; sessions explicitly not restart-surviving, logs are | POMAR-CC |
| Resource-fit parallel local CI | Existing per-manager reservation plus newer diagnostic fields |2195 local budget active; newer `current` fields absent | Actual local capacity read; historical concurrent gates | Separate managers/native jobs/retained environments not one ledger | POMAR admission; Runtime fairness/placement |
| Ordinary native build admission | Separate adopted helper26d | ENG native helper running under build account504 | Current claim; peer-reported Site01 typecheck PASS04:31 | Soft reservations/shared UID, not VM isolation; runtime deadline is not `--wait` | Maintained host helper owner; POMAR steward; Scheduler contributor |
| Persistent worker/native adapter and signed release feed | Source/design in progress under87 | NOT established adopted | Scheduler exact sourcef3fffcc; capacity/serve only | Finite job/profile composition, qualification, trust domain and consumer receiving unbound | Scheduler sole contributor; POMAR steward; Runtime integration |
| Multi-host host-independent placement, fairness and visible queue | Approved product direction; partial source primitives | NOT established operational fleet | Local admission and native queue observations only | Tailscale reachability is not enrolment; no atomic all-manager/native ledger | Runtime scheduler; Pomar host executor |
| Native provider idempotency fence | Merged library `internal/providerfence` | Not wired to launcher/API/scheduler | Exact source concurrency/replay tests retained | Library is not a native executor, UID sandbox or complete launch receipt | POMAR |
| macOS guest / Ubuntu-systemd execution | No adopted supported profile established | Unknown/no qualified instance in this report | Ubuntu manifest/source review only, venue held | A macOS host running a native process is not a macOS guest | Guest/profile owner with POMAR receiving |
| Automatic result recovery after signing/storage failure | Detailed design accepted by Council; product NOT_STARTED | NOT installed | Source gap inspected; F01–F22 specification plus requiredF23 | Architect scope decision/CC overlap, implementation/gate/adoption remain | POMAR |

**Without ZEO:** the local job manager, declared profiles, Unix-socket APIs, result verification, installer/server commands and development agent broker do not require organisational seat names or Messenger. Public source is Apache-2.0. Users still need approved host access, images, source bindings and provider authentication for inference. Organisational identity, distributed transport, fairness, release policy and protected deployment are not supplied by the local API. Private account-specific caller scripts are one deployment arrangement, not a universal prerequisite or public product interface.

**Execution profiles:** disposable Linux micro-VMs are the established isolated CI profile. Retained Linux VMs have private workspace/home and a root broker versus coding UID1000; host owner and guest-root broker remain trusted. HTTPS is mediated by explicit allowlists, with no inherited host credential store. Native macOS sessions/builds run as their OS user: no VM boundary, no hostile same-UID protection, and current reservations are not kernel-enforced aggregate RAM/CPU containment. No general supported macOS guest, x86 executor, arbitrary remote SSH executor or retrospective native-build importer is claimed.

**Changes since9 October:** product CLI/distribution and operating guides were added; service upgrades became an explicit guarded verb; local resource accounting and diagnostics replaced idle-only explanations; host-exclusive/no-VM ordinary admission was withdrawn; Runtime became the placement/fairness owner; session/agent transport and Codex custody source expanded; full credentials/signature/ownership claims were narrowed after review; development storage moved to ZeoWork02; native build exceptions were explicitly separated from Pomar-observed build provenance. None of those decisions silently upgrades a host.

## 2. Ownership, active work and unfinished commitments

| Responsibility | Accountable owner | Boundary |
|---|---|---|
| CI manager, classes, result/signing machinery, host execution, capacity, lifecycle/retirement, releases/docs | POMAR | Maintains source and supported operations; should not personally operate every job |
| Claude adapter, terminal/session/protocol layer, interactive CLI contributions | POMAR-CC | Supplies actual adapter qualification; does not self-certify shared contracts or production adoption |
| Persistent worker/native adapter/sampler contribution | zeo-rt-sched, in Pomar repository | Sole current contributor; POMAR receives; no second queue/controller |
| Placement/fair-share policy, durable organisational assignment and current bindings | ZEO Runtime/Scheduler | Host admission is separate; feed/journal is not execution completion |
| Seat onboarding/provider composition | zeo-rt-seats with Runtime receiving owner | Source substantial; live owner composition and initiator binding not established |
| Mail transport and eventual supported wake integration | ZEO Messenger | A message being stored is not execution or read/acceptance; no automatic wake assumed |
| Credential issuance/revocation and approved identity gateway | ZEO Connect | No borrowing unrestricted build SSH, host provider caches or invented recipient credential |
| SOW issuer/projections, records integration | Runtime Ledger / ZEO Ledger | Documentary carry is not source or operational approval |
| Independent source/safety review | Architect FIRST, then Council | Exact head; neither a merged PR nor a filing verdict is installation |
| Host accounts, signing custody, permanent service adoption | Designated host administrator/owner | Routine job APIs should need no attended admin; privileged adoption remains separate |
| Release authorization, exceptions, deployment/acceptance | Consumer policy/deployer; Rod approves exceptions | Pomar attests observed execution, not a live website or policy exception |

**POMAR current work:** public product `zeroemployeeorg/pomar`; private records in `org-pomar`, not public source. Main inspected63af/tree68695013. Active implementation branch prepared at `pomar/automatic-result-recovery-20261020`, exact63af, clean and no product changes. Physical root is the adopted ZeoWork02 heavy workspace; logical continuation paths remain recorded. Health PR136 branch `pomar/health-read-limits-20261015` remains clean94d80e6, frozen draft. Cross-project zeocore keychain contribution branch `pomar/core41-keychain-portability-20261019` is clean02799988: focused pure tests/mutants retained, full gate and PR still outstanding under zeocore-SOW-41. Core2197 Run2 preparation remains clean and unstarted after an expired grant. Private records branch `records/continuation-runner-lifecycle-20261007` was clean342bb188 before this report.

A bounded inventory inspected118 Git-bearing locations, including disposable pytest repositories, restored checkpoints and nonrepository cache markers. Active product/health/keychain sources were clean. Eight historical nonfixture-filtered locations had untracked/staged test/export-reproduction material: four restored `codex_review_repro_test.go` copies and four producer/receiver export fixtures. They are preserved, not blindly committed or represented as eight unfinished product patches. Test-created repositories and unborn fixture HEADs are separately labelled in the inventory. This is not a census of other seats' private work.

**Delivered source groups since9 October:** CLI installation/distribution and shared caller recovery; service upgrade/check/rollback safeguards (including119); resource-fit/current-deficit and host-independent boundary documentation120/121; progress/health123/125 and catalogue135; contributor charter129; native identity-fence library130; uncertain-stop refusal131; Codex launcher/custody132/134; CC native sessions and transport/collector changes122/124/126–128/133/137–141. Public history independently confirms merges; source tests are retained/owner-attributed as specified, not rerun for this report.

| Open public PR, observed now | State / exact head | Next action |
|---|---|---|
| [143](https://github.com/zeroemployeeorg/pomar/pull/143), CC terminal lifetime race | Ready PR, `0ec302ebcb357f9c93bc3aa23317209582ebf4eb` | Council says CHANGES: targeted seatterm regression required; fix itself sound. CC owns successor; renewed exact-head review |
| [142](https://github.com/zeroemployeeorg/pomar/pull/142), Track3 read-only preflight | Ready PR, `2397f83662ee020074a6e8b057bfc6c378155cd0` | Obtain current CC review disposition; historical7624 review cannot approve2397 |
| [136](https://github.com/zeroemployeeorg/pomar/pull/136), health read guards | Draft, `94d80e610ede5238e5c898157274bdece4163957` | POMAR current-main reconciliation and fresh qualification after existing priority work; no inherited gate |

No new automatic-result-recovery PR exists: there is no implementation to present as review-ready. No open GitHub reviews were returned by the reviews endpoints for these three PRs; substantive zmsg reviews still exist and must be carried with exact heads. Absence of GitHub review entries is not absence of peer review.

**POMAR next three deliverables, recommended priority within actual coverage:**

1. Finish the bounded observed-completion finalizer: durable trusted intent, immutable verified publication, startup/backoff recovery, visible pending/corrupt/key-unavailable states and retention. Complete when exact-head fault/gate/source reviews pass, then separately receive adoption and a new real consuming result. Current87rev7 is DESIGN, not invented ACTIVE execution coverage.
2. Receive the existing Scheduler finite worker/profile/outcome composition rather than design another runner. Bind deadlines, native/VM resource joins, original-ID reconciliation, logs/artifact custody and an independently accepted useful consumer. Complete when an ordinary authenticated request finishes without either maintainer acting as operator. If contract/code missing, coordinate the smallest contribution under actual SOW coverage.
3. Publish a versioned usable release and qualify both-agent lifecycle on one current workspace/assignment. Complete when another project installs actual published bytes and drives authenticated create/assign/reconnect/collect/stop without maintainer mediation; replacement, revocation and eventual reboot legs have actual receipts. No existing seat move before its acceptance conditions.

Core Run2, PartB, PR136 and the runner/feed deadline remain obligations when switching priority; none is closed by this report. The older feed commitment names26October; no delivery confidence follows from its historical estimate.

**Unanswered now:** Architect final detailed87 implementation disposition; CC explicit shared result-path writer status; operational zeomerger enrolment/current extra-repository release facts; actual worker descriptor/outcome and HUD/frozen-render bindings. CC supplied its report at05:02; it is included, with substantive challenged claims in appendixD. Runtime is now named by Scheduler as maintainer of the existing native helper; Scheduler keeps the worker/native-adapter contribution. Scheduler confirms no own overlap with result paths, but that cannot certify all implementers. No ownership dispute has been established; the practical gap is missing adopted integration and explicit receiving, not permission for a second worker.

## 3. Source versus installed reality

| Service / host | Identity, source and manager | Interface / authentication | Survival and current evidence |
|---|---|---|---|
| ENG permanent Linux CI | `_pomar`410, PID860, source2195; macOS27.0.1/26A434; launchd `org.zeroemployee.pomar.manager` | Declared Unix control socket `/private/var/pomar/run/ctl.sock`; OS peer UID/class policy. Owner data/socket separate | Observed running04:58. RunAtLoad/KeepAlive plist; boot Oct19 12:05Z. Independent of coding seat; no new restart proof performed |
| ENG fixed ProfRod caller | Root-installed executable/policy; dedicated caller65020 | No-argument fixed command, exact root-owned UID policy, narrow delegation | Retained attended installation/readbacks; this report does not read private grant/signing seed or re-run a job |
| ENG shared user CLI | Source59a9d186; SHA9e7e88a6…, observed05:02 | Local executable, explicit manager socket | CLI installation does not change daemon; `version` still0.0.0-dev/source stamp |
| ENG native admission helper | Existing helper26d, daemon PID6313 UID504; actual service-manager/version beyond pin not freshly established | Local control socket and kernel caller identity in maintained helper; soft resource ledger | Observed process/status; current ProfRod native claim. Persistent startup/reboot guarantee UNKNOWN here |
| ENG POMAR / CC implementation seats | rodbot503, Codex and Claude host processes, tmux `pomar` and `pomar-cc` | Existing attended host login/tmux, not organisational managed-provider authority | Observed04:58; not Pomar VM seats; no restart/reseat performed |
| ENG development agent-host / earlier integration daemons | Temporary owner-run venues in retained evidence | Private owner sockets, not permanent CI socket | No `pomar-agent-host` or Virtualization command found in snapshot. This is not a complete native custody fence or deletion clearance |
| Earlier development CI manager85286 | rodbot503, old explicit development data | Owner-specific root | Retained verified idle drain/TERM on17Oct16:50; not restarted; permanent service untouched |
| Mac-mini Runtime/Messenger/seats | Peer-reported installed zeo0.13.0/build3c94130e; local current shells Codex0.162.1/Claude2.1.304 | Runtime bindings/Messenger routes; actual mutation composition not demonstrated by help | Seats report observed current services/processes; no independent remote process census or restart proof by POMAR |
| Mac-mini Pomar worker/CI manager | Candidate fleet host; active Scheduler source worktreef3fffcc | No adopted Pomar pooled provider binding established | UNKNOWN installed Pomar service/account/capacity; do not promote source or tailnet reachability to enrolment |

Installed manager SHA256 **0d88e3a8c446d8d98d425f2b6eb5c9a6508510b639a35b2366f55780326729e7**; helper **dc4197addc5f068bf7fbf5d5146dc29d3484b2870b26db9be571297a4a5ba774**. Code-signing metadata names `ac.zeo.pomar.pomar` / `ac.zeo.pomar.pomar-host`, authority ZEO Runtime Code Signing. This report reads signature metadata and exact bytes, not a fresh root install-check or certificate-policy execution. Linux shim SHA246bd85f… is an ELF and not a signed Mach-O; its codesign refusal is not itself a defect. Exact values are in the shareable inventory.

**Environment/resource inventory:** known managed CI live count0 at04:58; no running agent host identified by command snapshot. Native claim `profrod334-normal-push-owner-successor-20261020-v2` RUNNING as503, PID32113, 2CPU/8GiB/8GiB scratch, original birth04:53:14. Resource claims are requested budgets, not measured RSS. No process was stopped. Retained cc-1/cc-2/cc-3/cc-4 and old coding disks are not inventoried by opening another owner's provider store; their last established holds and requested owner refresh appear below. Total retained-environment count and per-disk current allocation are UNKNOWN, not zero.

**Relationship:** source main63af ≠ reviewed feature head ≠ released downloadable version ≠ installed manager2195 ≠ demonstrated guest/runtime profile. A fresh CLI can display old daemon fields honestly but cannot create missing server evidence. No public release exists at this observation, despite implemented publishing/install machinery and internal signed binaries. Routine release-on-merge was directed earlier; it is not established operating automatically today.

## 4. Current architecture and user workflows

Solid arrows below are existing component interfaces; dashed arrows are unadopted or incomplete composition. A component appearing here does not mean it is installed on both hosts.

```mermaid
flowchart TD
 U[User / agent / CI client] --> LC[Pomar CLI / fixed CI caller]
 LC --> CM[Installed CI manager\nENG2195 / role owner]
 CM --> VM[Disposable Linux VM\npinned source / controlled egress]
 VM --> CM
 CM --> SR[Protected manager result signer\nimmutable result / logs / outputs]
 SR --> D[Consumer verifier]
 D --> RA[Consumer release policy\nRod only for scoped exceptions]
 RA --> DEP[Deployment service / receipt]
 U --> AO[Experimental agent-owner API\nprivate local socket]
 AO --> AG[Retained Linux workspace\nroot broker / coding UID1000]
 AG --> CX[Codex app-server / Claude adapter]
 ZR[ZEO Runtime\nidentity / assignment / scheduling] -. receiving incomplete .-> PW[Persistent Pomar worker\nScheduler contribution]
 PW -. finite job/profile composition missing .-> CM
 PW -. native adapter not adopted .-> NA[Existing native admission helper\nsoft native claims]
 ZM[ZEO Messenger] -. supported wake/dispatch integration incomplete .-> ZR
 ZC[ZEO Connect\ncredentials / recipient binding] -. enrolled transport required .-> ZR
 ZR -. complete managed-seat adoption missing .-> AO
```

### A. Create/resume an agent workspace, assign, collect

```mermaid
sequenceDiagram
 participant C as Owner/controller
 participant H as Pomar agent host
 participant B as Root guest broker
 participant A as Pinned Codex/Claude
 C->>H: POST /v1/environments {id, operation_id, profile}
 C->>H: POST /v1/environments/ID/start (original binding)
 H->>B: Start original retained disk, pinned owner config
 C->>B: Through host prefix: POST /v1/tasks (operation_id, expected_incarnation)
 B->>B: Sync task intent before dispatch
 B->>A: Provider-native task, retained thread/turn
 A-->>B: Structured events, approvals, completion
 C->>B: GET original operation / events / result
 Note over C,A: Reconnect inspects same original; uncertainty never creates another task
```

Host-prefix routes are `/v1/environments/{id}/agent/…`; the documented guest paths are `/v1/session`, `/v1/tasks`, `/v1/operations/{id}`, `/v1/events`, `/v1/permissions/{id}`, `/v1/interrupt`, `/v1/result`. These are experimental local-owner APIs. `pomar-agent-owner` provides custody-checked `inspect`, `session`, `operation`, `agent-operation`, `start`, `stop`, `login`, `login-complete`; it is not a generic task-submit/retire/delegation front door. Source `pomar seat profile/up/status/stop/attach` is separate from the installed2195 CLI. `pomar seat send` is still a design, not a command users can rely on.

Owner preparation still selects a pinned image/source/tool profile, private root, resource/network policy, real provider account and approved remote transport. Authentication interaction may require a person; routine assignment and evidence retrieval should not require messaging Pomar. Artifact export has explicit bounds:4MiB diff plus32untracked regular files/4MiB total, with a documented base64 wheel/sdist carrier and independently supplied original binding. Export is not a signed build or proof a test ran merely because its name appears in text.

### B. CI build, artifacts and attestation

```mermaid
sequenceDiagram
 participant C as Enrolled client
 participant M as CI manager
 participant V as Linux VM/helper
 participant S as Role-held signer
 participant R as Release consumer
 C->>M: attempt start / run with original ID, source SHA, inputs
 M->>M: Authorize class; reserve own budget
 M->>V: Execute pinned permitted command
 V-->>M: Actual terminal outcome, bounded logs/outputs
 M->>M: Save terminal entry
 M->>S: Generate/sign canonical result automatically
 Note over M,S: Existing durability gap: terminal-save to result publication; repair pending
 C->>M: attempt result / log / output
 C->>C: result verify with independently retained public key
 C->>R: Exact verified source/input/artifact bindings
 R->>R: Apply release policy; deploy; issue separate receipt
```

Actual CLI shapes: `pomar run -id ID -class CLASS … -- COMMAND`, `pomar wait -id ID`, `pomar attempt get -id ID`, `pomar attempt result -id ID`, `pomar logs -id ID -public-key KEY`, `pomar attempt output -id ID -name NAME -o FILE`, `pomar result verify -reply FILE -public-key KEY`. A repository job names owner mirror/ref/commit; local source checkout is not required. Fixed ProfRod caller supports only its enrolled command/source/input/output policy. These examples describe available interfaces, not permission to submit a job from this report.

### C. Interrupt, reconnect or replace an actor

```mermaid
sequenceDiagram
 participant C as Current controller
 participant H as Host lifecycle owner
 participant B as Guest broker
 C->>B: Read original operation and current incarnation
 C->>B: POST /v1/interrupt (current bound turn)
 C->>B: Reconnect/read events and same thread
 Note over C,B: Disconnect is not cancellation; interrupted external effects can remain unknown
 C->>H: replace only when actually required, original lifecycle ID
 H->>H: Revoke old network/reporting; confirm old VM execution departure
 alt Confirmed fences and quiescence
 H->>B: New incarnation, retained workspace and explicit thread resume
 else Unknown custody
 H-->>C: Hold original; no successor sharing writable disk
 end
```

Revoking a reporting endpoint or changing an incarnation does not kill an old process. Actual local execution fencing requires confirmed VM/helper departure; guest TUI additionally observes coding-UID processes and root custody. Provider account/session revocation is separately owned. Native session control epochs revoke input rights but are not a credential revocation or VM fence. Full controller+host reboot guarantees remain unqualified; generic terminal sessions explicitly report unrecovered survivors rather than pretending they ended.

### D. Retire without losing required work

```mermaid
sequenceDiagram
 participant C as Environment owner
 participant H as Lifecycle service
 participant P as Native custody probe
 C->>H: Confirm stop/fence; preserve work and retention decision
 C->>H: POST /v1/environments/ID/retire with original fence/binding
 H->>P: Fresh exact inode/helper/process-resource coverage
 alt Complete custody proof
 H->>H: Persist terminal launch tombstone
 H->>H: Retain disk OR explicitly delete workspace+auth disk
 H-->>C: Immutable receipt; metadata remains inspectable
 else Incomplete ownership/EPERM/race
 H-->>C: Unknown/hold; retain disk and original operation
 end
```

`retain` and `delete-workspace-and-auth` are separate explicit modes. A retention reference is the owner's decision, not proof the service verified a backup. `resume_cleanup:true` continues the same tombstoned operation; absence alone never proves an uncertain VM stopped. Shared bases, caches and other environments are not deleted. No general suspend/checkpoint-memory API is established; stopped filesystem persistence must not be described as suspended VM memory.

**Still requiring a particular seat today:** unusual profile/bootstrap binding, owner-mediated development venue creation, interpreting lifecycle holds and some cross-host dispatch/evidence transfers. **Should become ordinary authenticated operations:** select eligible executor, prepare a workspace from approved profile, submit one assignment, inspect original/approvals/progress, collect bytes, reconnect/stop/retire and retrieve signed completion evidence. Permanent service installation, credential enrolment and exceptional release approval are distinct, infrequent owner actions.

## 5. Codex and Claude Code parity

This compares Pomar's pinned adapters, not the newer binaries in the maintainers' host shells.

| Dimension | Codex: POMAR | Claude Code: POMAR-CC | Evidence / remaining boundary |
|---|---|---|---|
| Versions/mechanism | app-server0.160.0, stdio JSON-RPC; separate interactive TUI seat launcher | Claude Code2.1.280, structured stream/MCP controller bridge | Main63af executable qualification policy contains Linux+Darwin pins for both; version string alone insufficient |
| Current host shell | ENG Codex process0.162.1 path observed | ENG Claude process observed; exact running version awaits CC | Mac-mini Seats independently reports local shells0.162.1/2.1.304; not Pomar adapter qualification |
| Auth/account selection | Guest device login, owner-selected account, private per-environment home | Guest/provider-specific authentication; current complete renewal procedure awaits CC | No host/other-seat credential copy; real account entitlement is required, fixture credentials are synthetic only |
| Renewal/revocation | Owner/provider action; no automatic fleet renewal proof | Owner/provider action; independent CC detail requested | File presence is not authenticated usability; deleting a credential is not universal token revocation |
| Conversation/workspace | Explicit non-ephemeral thread and original workspace; startup binding for TUI | Native conversation/thread resume and retained workspace | Historical Linux Codex useful work and CC resumed-thread exchanges; generic current full lifecycle not established |
| Submission identity/events | Original op/input/session/incarnation/thread/turn; durable pre-dispatch journal | Same Pomar operation binding mapped to native tool-use/turn | ACK/accepted/written/completed are distinct; lost response stays original |
| Tool request/reply | Qualified `pomar_controller_request` dynamic tool | Qualified MCP request mapped to actual emitted tool-use call |32KiB text, complete binding, once-only reply; local write is not native consumption or organisational ack |
| Approval/delegation | Current per-request command/file accept/decline/cancel; unsupported response kinds501 | Restricted settings, named guest tools/BashRules; remote Git asks, network rules do not replace egress | Actor cannot grant its own host authority; no blanket approval inferred from adapter success |
| Interrupt/resume/reconnect | Current turn interrupt; explicit retained-thread resume; held resume failure inspectable | CC narrower actual resumed-thread native exchange | New incarnation needs execution fence; unknown external effects not automatically replayed |
| Export/test evidence | Bounded diff/untracked JSON and qualified binary carrier | Shared workspace/result contract; own adapter evidence | Hash-checked export proves received bytes; test acceptance and publication separate |
| Resource/network/credential boundary | Linux VM codingUID1000/rootbroker; explicit HTTPS allowlist | Same environment boundary for guest adapter; native session is host user | Current development MaxLive is not global budget. Credential provisioning/account revocation remain separate |

Main's `adapter_selection.go` contains Codex Linux SHA50b06603… / Darwin112fae7a… and Claude Linux92f2b4fd… / Darwin387a5c5d…. A descriptor cannot self-enrol a different executable. Source `docs/agent-environments.md` has a stale early paragraph saying Claude controller is unqualified, contradicted by its later section and the actual Linux+Darwin qualification map. **The code and exact platform receipt must govern; the document needs correction**, not inference that every later Claude version is compatible.

**Previously reported recovery defects:** current source has explicit regression coverage in `internal/ownerclient/recovery_test.go` for uncertain retained states and fresh reconciliation, one-time login response retention, response-persistence failure, and recovery after consuming a completion input. `-consume-request` only removes the private request after the successful original response is durable; later response recovery can omit it and use the sealed original digest. `-reconcile` appends a fresh original-state inspection even when a prior response exists, while separate `retained_response_available`/event ID preserves that earlier reply. A current-state snapshot cannot recreate a missing one-time response or prove the old operation completed. These are **source/read-test-evidence findings**, not a newly executed installed client qualification. Native provider tool reply retention and controller reconnect remain separate from this owner-client fix.

**Duplicate prevention:** caller-stable IDs and payload digests, durable intent before dispatch, immutable original observations, session/incarnation/thread/turn fences and explicit uncertainty. Do not globally claim exactly-once external effects: the legacy CI launch path can start a helper before durable table publication; source provider-fence library is not wired into that path. A timeout, 409, stale lease or missing lookup is not a licence to issue a new original or move it to another host. Full host/controller crash acceptance remains outstanding.

## 6. Builds, signatures and release authorization

**Existing machinery:** installed CI manager automatically generates canonical `pomar.result/v1` on normal terminal completion, signs using its role-held Ed25519 result signer and stores document plus signature. It is not operated by Codex or Claude and normally does not require either development seat to be alive. No new signing microservice is necessary to describe that behavior.

The statement binds manager-recorded attempt, command, state/code/reason/host condition, timestamps, class, pinned kernel/image/init/rootfs/helper/Pomar/command identifiers, source/ref/SHA/materialization, submitted UID, lock metadata, admitted input sizes/digests and collected final log/output digests. The schema identifies its manager key as host; the existing VM execution profile is implicit in this contract and class/pins, **not a separately qualified native executor claim**. Source mirror URL and current signer identity are presently consulted at completion; durable recovery must freeze trusted original bytes/policy rather than rebuild them from changed configuration.

The agent may legitimately influence its command result, output bytes and task/source inputs within enrolled policy. It cannot thereby authorize another profile or dictate arbitrary signed provenance. The manager must measure/control the fields it claims. Guest code cannot access the host signing key under the intended VM/account boundary. Same-UID host principals and the manager role are not mutually isolated merely because they have different seat names. No key was read for this report.

**Known failure window:** `finish()` saves terminal state before `writeResult()`. A publication failure only logs an event. Startup reconciliation skips terminal entries; normal polling does not retry them. `result.Write()` creates document then signature separately, without fsyncing those files/directories. A completed attempt can therefore be stranded without a complete signed result. A document without its required signature must not become unsigned production success. This is an inspected source defect, not a newly reproduced power-loss experiment.

**Current correction:** durable protected intent in the terminal-table transaction; freeze exact bytes/digest and admission-pinned key/public binding/purpose/policy; stage/fsync/no-overwrite publication and verify existing result; startup plus bounded1,2,4,8,16,32,60-second retries; visible503pending or409corrupt/unknown; retained incomplete evidence; no job re-execution. Council actual03:31/03:44 accepts these choices. A retired/rotated key requires visible `key_unavailable` and explicit owner reconciliation, never automatic re-pin. F01–F22 plus requiredF23 must assert final durable state and reader response; process-kill versus power-loss modelling is labelled. Product implementation is not complete and cannot be installed from a specification. Architect scope decision/current writer coordination and subsequent qualification/adoption remain as actual rev7 requires.

**Retrieval/verifier:** existing APIs return original signed bytes, logs and named outputs while retained. `pomar result verify` verifies Ed25519 against an independently supplied public key; it is not by itself a release-policy evaluator, source-derivation proof, executor-policy verifier or approval check. Consumers must compare expected source, command, class/profile, inputs, pins, result and artifact digest against independently retained intent. `logs -public-key` additionally checks actual log bytes against the verified document. Current terminal attempt cache is4GiB oldest-eligible allocated-byte retention, not permanent evidence storage or a twelve-record guarantee. Old absent rows need retained external receipts, not invented reconstruction.

**Native-host builds:** ordinary native jobs and logs exist, but no adopted trusted native-completion-to-Pomar-attestation path is established. Future supervised native builds can attest their actual weaker execution profile if observed by an admitted executor. Arbitrary actor JSON, imported native artifacts and previously completed host builds cannot be signed as observed Pomar isolated builds. The withdrawn `attest-native` idea is not an approved command. SOW87's proposed runner/feed trust domain does not silently inherit the current CI product key.

### ProfRod release: exact disposition

- **Retained verified failure:** isolated original `profrod-f32d1c07-1792169199`, sourcef32d1c07, ended16Oct17:02:35Z exit2; fresh locked npm install supervisor124 at900seconds, no later gates/artifact. Signed reply2800B SHA`f2b12ee268515888e50c0af0ea2cea30d990557fa098b3e8f76bd74db0fe8ca9`; complete log2419B SHA`2cc3fc281da1613ce5f729f419914b6b7b082fa7462e370195f35c6daf45488c`.
- **Why outside:** normal route failed repeatedly before quality gates; newer diagnostics/relay corrections were not installed. Native host build completed with its own retained job/log evidence. A proposed shared cause or idle relay blockage is not proved; one idle-blocking theory was explicitly refuted by source inspection. Do not claim removing lifecycle scripts or broadening egress fixed production.
- **Native candidate:** source`22d81662aba88809ff5b2421094e3479d9d89c7d`; package31215141B SHA`1e699939a97b1dc08a9233bc5e60fe8ec68c6b27986450e4a246e03e91ecae4e`; full native log2547485B SHA`cf185eeecd07ddbbdbc7c6f5f2281a3b1c86fe0dc108da3d05e88dff64c8e09b`. POMAR independently checked retained file/source/terminal bindings; that is not cryptographic derivation proof.
- **Exception:** exact8530B record SHA`4f0a6d16adb99532721f1800f1a8eea86b24eba566dbd40ea699e641cf205c49`, specific destination/policy/artifacts/expiry. ProfRod reports Rod's contextual direct approval at03:06:38; not independently witnessed by POMAR. Approval does not authorize another artifact/rebuild. Expiry04:00 is now historical, not a reusable current grant.
- **Deployment:** owner receipt records activation03:08:42, actual archive300605442B SHA`baa69e62fe2f2339e6fbf8b947d2a7745c1b457c89aadcffb84d018f9d728715`, previous8eb28242 retained. POMAR independently observed HTTP200/release22d at03:21 on/start,/courses,/opportunities. Ops subsequently reports independent20/20 rendered states and accepted public identity. Its message's approximate03:25 rerun timestamp is later than transport timestamp03:21:59; retain both, do not manufacture clock agreement.

**Smallest durable correction:** qualify and adopt enough producer/transport observability to diagnose and correct the actual fresh-install failure, then run one justified fresh isolated build with exact original pins and automatic durable completion. If native builds become an intended permanent profile, implement the trusted supervised native completion handoff once; do not keep granting host-build exceptions or summon a development seat to sign outputs. ProfRod owns deterministic release policy and deployer verification; Rod approves exceptional risk; deployment receipt remains separate. Hetzner setup is not a prerequisite to reviewing that policy distinction.

## 7. Real workloads and adoption

| Consumer | Intended workflow / latest established original | Inside Pomar? / actual result | Consumed or deployed? | Current blocker, owner and next step |
|---|---|---|---|---|
| ProfRod production | Signed isolated static build, fixed consumer verification/deploy; failedf32d original16Oct, successful native22d20Oct | Failed original Linux CI; successful successor native, no Pomar provenance |22d deployed/accepted under exact exception | POMAR+CC producer/npm diagnosis and qualified adoption; ProfRod owns policy/activation. No duplicate failed build |
| ProfRod design/Site01 | Native source typecheck `profrod-site01-typecheck-073894b-20261020` | Peer-reported native normalrelease/exit0,04:30:44–04:31:31,969Astrofiles0errors/warnings/hints | Qualification consumed, not full gate/release | Separate tests original expired UNSTARTED while334 publication took priority; retain SAME original for any new finite window, no reroll. Current334 normal push occupies native lane. Use actual next allocation, not obsolete runtime-gap refusal |
| zeocore coding task | Historical `rt-zeocore-release-20261005-01`, source7124cae6 | Codex inside Linux VM, completed task; wheel769382B/sdist1631768B returned | Actual candidate bytes consumed; publication not inferred | New managed lifecycle milestone needs current profile/task/acceptance; do not replay historical original |
| zeocore PR153 comparison | Run1 `pomar-core153-track3-v8-comparison-20261019`, source155d | Native supervised comparison, exit2;6501pass/2fail/5errors/13skip | Accepted environment-comparison evidence only, not verifyPASS | Core owns remaining assertions/golden issue; Pomar PartB portability contribution; Run2 exact2197 grant expired UNSTARTED, same original requires fresh finite window |
| ZeoConnect | Historical synthetic gate/guest work; current isolated runner and signed-feed receiving | Retained experiments; current automated trusted runner/feed NOT adopted | No new deployment acceptance claimed | Runtime+Pomar provider/feed/trust/reader bindings. Earlier optional Vault/DB venue request withdrawn after owner local migration success; don't revive it |
| ZBS | Locked engine/content pair and source-exported build | Historical request paire05c64b5/70008c26; no current Pomar attempt established | Unknown current consumption | Prior exact Architect mirror/export disposition not freshly closed; ask owner to confirm relevance before scheduling, not silently retain old hold as current fact |
| DuckTyper Walking85 | Engine-produced walking outcome | Scheduler reports old originalDONE/exit0, but source-overlay fixture is not accepted full walking product | Product custody now animated-comics maintainer; full requested outcome not proven | Native source-overlay adapter/receiving missing; preserve same request and original, no substitute renderer |
| HUD | Enginee787 pinned bootstrap then `dt hud-render` | Source/runtime input contracts supplied; NOT_ALLOCATED in latest peer return | No accepted new output | Existing worker finite setup/profile/tools/media/output/no-provider enforcement. Source pin churn is no substitute for executable composition |
| Comic slides | Own workspace provisioning and engine authoring | Seats reports local bootstrap resolved, doctor16/16; native local exception, not Pomar guest | Bootstrap consumed only; authoring EEXIST original/render separate | Do NOT repeat install; preserve authoring original. Owner handles content outcome |
| Animated Comics frozen rigs |15 approved native-vector scene windows,1328frames, sourcee787 | Scheduler verified input manifests/blobs; NOT_ALLOCATED, not Walking85 replay | No new frame/output acceptance yet | Bind actual Node/Chrome/FFmpeg/offline dependency/temp/output and finite existing admission; product accepts motion/sequence |
| ZeoApp / Rasa / ZeroEmployee / Newsroom | Native qualification or isolated source/build/DB contracts | Some ordinary native gates historical; no transferable profile acceptance for all consumers | Per-consumer outcomes, not umbrella Pomar adoption | App current qualification route, Rasa exact original rebinding and Zero native isolation/network controls; no invented shared credential or full database qualification |

Scheduler's05:02 update names **ZEO Runtime** as maintainer of helper `internal/buildadmission` / `cmd/zeo-build-admission`; Scheduler contributes deadline/cancel/retained-Wait within the existing Pomar worker/native adapter. No26d replacement or second state writer is granted by that partition.

Newer consumer source is often ready before the execution adapter. The migration unit should be **an assignment bound to a project workspace, profile and current actor incarnation**, with retained data and finite compute; a seat is an identity, not a permanently running VM requirement. Stop idle compute under the supported fence while retaining work and required provider home. Do not move an already-running actor by copying its credential store or guessing conversation ownership.

**Recommended next migrations:** (1) a new current zeocore release-preparation assignment, because actual Linux Codex/artifact history already establishes a useful baseline; complete the missing accepted lifecycle/reconnect leg. (2) one bounded ProfRod premerge assignment with both provider options and consumer gate/artifact acceptance, while separately repairing its production CI path. The native Site01 success is useful input, not an excuse to label native work isolated. HUD's frozen source is a good subsequent finite-render consumer of the same worker; do not require a permanently awake coding VM to render it.

Known naked sessions include the current ENG POMAR/CC seats and Mac-mini product-maintainer sessions identified by Seats. Complete fleet inventory is unknown. Missing supported onboarding/authenticated initiator, adopted owner/worker/provider composition, qualified lifecycle and normal published install—not absence of raw CPUs—prevents a credible bulk move.

## 8. Capacity, scheduling and lifecycle

**Observed physical host04:58:**16logicalCPU,51539607552B RAM, kernel memory-status92, load4.40/3.00/2.49. Kernel memory-status is an observation, not a byte-accurate free-RAM promise. Internal Data614063308KiB used/331482016KiB available (65%); external ZeoWork02 476821924KiB used/3429485220KiB available (13%). These values are volatile and not another job's allocation.

**Local CI admission:** every known nonterminal attempt, across classes, is charged under that manager's mutex; starting/stopping still consume claims. Class concurrency is a ceiling, not exclusive host ownership. Installed budget8CPU20GiB, default4CPU6GiB+300MiB overhead, class ceiling3. `fits_idle=2` is idle arithmetic, not current free room. Later main has additive reserved/free/typed-deficit/current-fit fields; the installed response does not. Capacity polling does not reserve anything.

**Native admission:** helper26d has separate budget14CPU44GiB200GiB scratch,20GiB free disk floor, memory guard10 and load5ceiling32. Observed native record counts492DONE,7RECONCILED,1CANCELLED,1RUNNING; reconciled is terminal, not a success claim. Source/report says atomic native claim decisions within that store. Native requests are soft shared-UID reservations, not hard workload isolation. `--wait` bounds queue wait, not runtime. Running cancellation/cleanup/Wait and finite return must use the actual maintained supervision contract; queue cancellation before durable start is different.

**Current integration limitation:** separate native and VM ledgers, agent hosts and unregistered external workloads do not share an adopted transaction. A native reservation plus a pre-start `live=0` observation narrows risk but races a later VM admission. Summing configured budgets14+8 is not safe host capacity. No current universally fresh worker heartbeat or fleet-level reservation/placement is established. Scheduler reports dominant-resource/arrival queue semantics but did not re-prove every installed26d policy during this report. Fairness/ageing/no-incumbent-preemption are product policy, not evidence of a deployed distributed scheduler.

**Site01 correction from Scheduler:** specific owner-side TERM900/KILL930, cleanup990/return1020 was authorised for that native original; it then completed typecheck normally. The missing helper-side general runtime deadline is a backlog item, not a new reason to block that completed run. Unknown survivors retain custody; a deadline or vanished process group cannot release an uncertain claim by itself. No current job was stopped for this report.

**P1–P4 disposition:** P1 local-manager resource-fit is implemented, richer explanation source-only. P2 host-independent multi-host placement is planned/unadopted. P3 native/local fairness components exist but cross-host/seat policy and accounting acceptance incomplete. P4 local typed refusals/progress exist in newer source; pooled waits with host identity/coverage in the organisational chart are not demonstrated. Withdrawn one-at-a-time/no-live-VM rules must not return as a shortcut.

**Lifecycle:** supported source stop retains filesystem; start/resume requires unchanged profile/source binding and confirmed old departure. Replace uses new incarnation after fencing, not automatic replay. Retire keeps metadata/tombstone, optionally deletes the explicitly bound workspace+auth disk. No supported general in-memory suspend is established. Cache release is scoped/controlled, not a license to delete a retained provider home. Startup/resume cost is workload/image/auth dependent; no current qualified p50/p95 or reliable simultaneous-seat limit is available. Historical source verification360–419seconds is a build cost, not VM resume latency.

**Storage and cleanup:** 17October evidence records13,841,096,704B reproducible caches removed and20duplicate checkpoints retired (7,297,298,432B allocated); metadata archives288,000,989B plus self-contained Git vault590,381,056B retained, with independent restore/fsck/mode/link checks. Historical own recovery total103.63GiB at that snapshot is not today's size. New heavy scratch/caches and private records moved to owner-bound ZeoWork02; original backups, unique workspace/auth state and referenced evidence preserved. Logical sparse ext4 sizes and APFS clone accounting must not be summed as unique physical use. Current per-owner cache/data-root totals were not re-audited to manufacture this report; service/private/other-account data remains outside rodbot inspection.

**cc-1/cc-2/cc-3/P6:** source retirement semantics now exist. That does not retrospectively clear the old cc-3 custody/reservation: main documentation explicitly preserves it. macOS27 ordinary-user foreign-process identity/FD/fileport/mmap EPERM leaves target custody unknown; missing executable path is not proof of no holder. A reviewed root metadata diagnostic exists as a separate attended observation, not an automatically adopted deletion fence. CC's current report could locate no closure for cc-3/P6 and did not supply cc-1/2 retirement receipts. Current physical custody and P6 disposition therefore remain **unknown/last hold retained**, not closed, recreated or a reason to stop another owner's process.

## 9. Verification, releases and operational weaknesses

| Practical consequence | Evidence / present disposition | Action owner |
|---|---|---|
| A useful build still cannot rely on the normal isolated npm path | Retained900s failures, no artifact; true cause unresolved; later diagnostics not installed | POMAR producer + CC transport; release consumer keeps exceptions narrow |
| A trusted finished job may lack retrievable signed completion after interruption | Inspected terminal-save/publication/retry gap | POMAR finalizer repair under actual87 receiving |
| Work must be manually routed despite available machines | Worker finite execution/profile and authenticated Runtime composition missing | Scheduler implements one worker; Pomar receives; Runtime/Connect integrate |
| Capacity snapshots can overstate combined host availability | Independent ledgers/external coverage; no joint reservation | POMAR + Scheduler/resource owner |
| Host reboot/replacement can leave uncertain actor/data custody | Some source fences, no combined two-provider lifecycle/pilot acceptance | POMAR + CC + actual host owner |
| Source improvements do not reach users | Public releases empty; installed2195 far behind63af | POMAR release/adoption owner and Architect sequencing |
| Retained data/unknown outcomes accumulate | EPERM custody limits, pending operations, terminal cache not durable archive | Each data/host owner; preserve unique work, controlled retention |
| Race fix lacks sufficiently sensitive regression | PR143 Council F1: sessiond test passed pre-fix140/140; targeted seatterm case required | CC; independent Council re-review |

**Automatically tested in source gates:** pinned version/tool checks, no Docker socket, private hygiene, gofmt/vet/all Go race tests, static Linux ARM64 shim, locked Swift build/tests and required Virtualization entitlement. Gate runs on committed source head, bounded approved resources. Feature-specific tests include duplicate/reply binding, journals, corrupt state/path custody and lifecycle refusals. This report did not launch a gate, native provider call, reboot or process-kill proof. Full tests are not equivalent to real guest, control-plane integration or production load acceptance.

**Manual/limited demonstrations:** actual Linux coding task/artifact return; provider/controller exchanges; attended service/caller adoption; particular native job receipts; signature interoperability; public deployment checks. Complete autonomous onboarding, pooled cross-host placement, combined reboot/recovery, effective TUI security policy and current-state fleet observations still lack end-to-end acceptance. Synthetic process/filesystem faults must not be called physical power-loss proof.

**Review/merge:** current source charter requires `sow:` and DCO on commits, proposal/interface receiving, exact committed native gate, Architect FIRST, Council, then zeomerger where actually live; otherwise Architect sequences. No self-approval or operator merge chore. Source publications and approvals bind an exact head; later head needs new review/gate as applicable. This report has not established operational zeomerger enrolment for Pomar; the Architect was asked for the current fact. Earlier exact-head workflow problems are therefore not declared solved merely because its name exists in the charter. Zmsg is peer coordination; GitHub still stores code/PRs and organisational records.

**Findings merged with residuals:** PR120's test took the admission mutex itself and did not prove Start acquired it; five overflow mutations survived. Documentation was corrected121, while untyped invalid-claim400/unauthorized zero-field ambiguity/legacy hostless503 remained future work in retained56. Source131 fixed uncertain stop but did not itself close helper watching/reboot/shared UID issues. PR132 merged before newly found root-terminal parser risk was corrected by134; corrected source is main but no installed VM-seat acceptance is inferred. PR117's unsafe socket chmod and codesign requirement form were corrected119 before recommending an upgrade CLI. Drain remains in memory; persistent reboot-safe upgrade fencing and crash-temp cleanup are explicitly not supplied by that verb. These are separate residuals, not excuses to mark all source unsafe or all holds obsolete.

**Installation/upgrade/recovery:** user-prefix `pomar install` verifies a complete version manifest into staging and atomically selects retained versions; rollback selects old tools, not running services. `pomar server prepare/kernel/start` is foreground development setup. Permanent already-provisioned service uses separately reviewed `pomar upgrade stage/check/apply`, exact manifest hashes, root-owned verified CLI/payload, installed baseline, signing identifiers/certificate policy, drain, idle-owner check, preserved binaries/history/public-key binding and actual caller readbacks. Failures retain stage/archive/journal for original operation inspection; rollback refuses unknown/mismatched bytes or active work. New host/account provisioning is not implemented by upgrade. Existing attended scripts and internal signed packets remain the real deployment route; public release/download automation and newer service adoption lag the documented product path. No new signing/keychain access is authorised by this report.

## 10. Decisions and proposed direction

**Three most important problems:**

1. **Complete the execution-service seam.** The persistent worker must actually execute an approved finite profile, reconcile its original and return validated outcome/artifact evidence, with a trusted completion handoff. Capacity/serve, journals and design packets are useful intermediate work, not that deliverable.
2. **Qualify and adopt honest lifecycle/capacity.** Both providers need the same real assignment/reconnect/stop/replace acceptance contract; combine all managed/native claims without a global lock, and retain unknown custody. Fleet placement must enrol hosts/capabilities/transport, not assume Tailscale is authority.
3. **Ship the product users can install and trust.** Close signing durability and npm diagnosis, publish reviewed versioned tools/docs, then adopt the needed service/profile changes. Merged main is currently not users' installed system.

**Proposed division:** POMAR owns result finalization, CI producer/image/host receiving, release/installed drift and lifecycle/resource contracts; POMAR-CC owns Claude and terminal/session/protocol/recovery fixes with exact platform qualification; Scheduler keeps the one worker/native adapter and resource observation contribution; Runtime/Seats implement authenticated assignment/onboarding composition against it; Connect supplies credential/recipient bindings; Ledger integrates records; consumer owns usable-output acceptance and deployment. Each seat can contribute in another repository under valid SOW/maintainer coordination; no duplicate implementation or self-approval.

**Stop/defer/consolidate:** stop recreating completed proofs and duplicate originals; stop presenting design records as executor delivery; consolidate HUD/frozen-render/App/Core finite needs into the existing worker rather than per-consumer scripts. Do not repeat Comics' resolved bootstrap or ask Rod to approve the already deployed22d exception again. Defer broad Ubuntu/macOS guest claims, bulk reseats, new signing microservice and unrelated product expansion until the short usable path works. Retain every parked original and its resume condition. Continue independently authorised fixes/reviews while an actual receiving decision is pending.

**Exact decisions for Rod:** no new password, login code, account grant, service restart or deployment approval is needed merely to receive this report. Confirm product priority if it differs from the proposed service-delivery order, and approve exceptional risk only when a concrete exact-byte release/provisioning record actually requires it. Clarify whether first public/general release or organisation-only supported distribution is the immediate audience; recommended organisation-supported release first, with the same version/source/upgrade contract. Do not turn every ordinary job into another human sign-off. Architect should resolve routine scope/partition/adoption sequencing within existing authority.

**Council questions and recommendations:**

- Should one assignment/workspace/profile be the initial product unit, with retained data and finite compute, rather than one permanent VM per seat? **Recommend yes**; alternative permanent VMs simplify continuity but waste idle resources and multiply credential/custody liabilities.
- Should the existing completed-execution result machinery be extended, with explicit native-vs-Linux profile statements, instead of a seat-operated arbitrary-manifest signer? **Recommend existing protected signer/finalizer**, no imported retrospective provenance. A separate signer service only if a demonstrated custody/availability requirement justifies it.
- Should all named consumer finite work converge on the existing Scheduler worker descriptor/outcome and Runtime owner composition? **Recommend yes**; alternative one-off local routes may unblock exceptional work but must not become parallel authorities.
- What minimum acceptance must block bulk managed-seat adoption? **Recommend one useful task per pinned provider, original-ID lost-response recovery, actual controller reconnect, artifact/test acceptance, predecessor execution+credential disposition, supported stop/resume and one separately attended reboot leg**, with explicit hold tests; then a bounded multi-project pilot. Source gates alone are insufficient.
- How should release/signature policy treat a service-observed native executor? **Recommend truthful weaker-isolation profile and independent release policy**, not permanent exceptions pretending native equals isolated Linux.
- Which residual upgrade/capacity findings can remain documented limitations for the first release, and which must be fixed before adoption? Recommend prioritising durable no-duplicate execution/completion, safe custody and combined admission; diagnostic cosmetics may follow when unknowns remain explicit.

**Seat disagreements:** CC's05:02 report says no build-attestation mechanism exists anywhere in Pomar. POMAR rejects that claim based on the actual existing Ed25519 result signer, its automatic call path and independently verified installed signed job result. This is substantive: treating the signer as absent would create duplicate architecture/work. CC received the precise counterexample and was asked to correct its account; its report remains attributed, not silently endorsed. See appendixD. No disagreement is established about preserving the distinct release/deployment acts. There is a concrete documentation contradiction about Claude qualification; code/platform receipt wins pending correction. Runtime/Scheduler explicitly challenge claims that worker journals imply completion, source onboarding implies installed lifecycle, or local capacity implies global freedom. This report adopts those corrections. Conflicting historical source/SOW revisions are retained as dated evidence, with actual issuer rev7 governing current finalizer mutation—not selected by largest revision number in a filename.

**Shortest credible path:** finish the already scoped worker/finalizer pieces; freeze one versioned release and two executable provider profiles; enrol ENG and then another actually qualified host through authenticated bindings; run a new zeocore assignment and bounded ProfRod assignment through Runtime, with same-original reconnect/evidence and real consumer acceptance; complete stop/replacement/reboot fences and the small multi-project pilot; publish supported ordinary create/assign/inspect/collect/stop/retire interfaces with machine-readable waits and diagnostics. Keep provisioning, account consent and exceptional release policy as owner actions. **Pomar services and Runtime controllers must run this path after both development sessions end.** No extra coding-agent seat should be summoned to attest a completed job.

## Evidence appendix

<details>
<summary>A. Essential source and installed bindings</summary>

- Public main observed20Oct:63af97a01970a96e6cbae1542eb3285e32a7265f; tree68695013a6620d0929adf15c61066839549162f5. Source reference: https://github.com/zeroemployeeorg/pomar/tree/63af97a01970a96e6cbae1542eb3285e32a7265f .
- Installed manager2195b7f943773049324faf9152e19d529038b6f5; clean Go build metadata. Current hashes and safe source/signature/capacity/OS facts in `host-inventory.json` beside this report. Raw process/launchctl/environment dumps are intentionally excluded.
- Source contracts inspected: AGENTS.md, CONTRIBUTING.md; docs/{agent-environments,agent-controller,codex-seats,sessions,capacity-admission,native-provider-fences,retirement-resource-coverage,normal-clients,health-and-diagnostics,job-failure-diagnostics,releases,install,service-upgrade}.md at63af. Result paths: internal/manager/{manager,result,table,caches}.go; internal/result/result.go. Recovery: internal/ownerclient/{client,recovery_test}.go; adapter qualification: internal/agentenv/adapter_selection.go.
- Public releases response was empty; current open PR list and source bindings are preserved in `source-pr-release-inventory.json`. These API observations do not assert an unavailable private publisher's state.
- Actual87rev7 issuer e550d091477d1ea5b63a537390eb6258c53ee87e;51013B/SHA7f008a0af844f6d48bdbc2259266a82e7e572479afca73ecf499081ab788ba04. Embedded older rev6 is not erased. Council source/storage disposition ans_661eec61855de30c and reader/fault disposition ans_f5dae84c8d375af5 actually read during this report; key-unavailableF23 carried. No false product commit or execution proof from their acceptance.

</details>

<details>
<summary>B. Retained proofs and practical limits</summary>

Historical Codex task session347e8f/incarnationdcaadffb, native thread01a10d28-cadc, turn01a10d28-cae7: actor acknowledgment and finished/completed record; reported Linux verify-full4211passed/20skipped/90.98%. Actual returned wheel769382B SHAb3002dc05da15dd2e60d9e99084b6cecfd051271773078b42ec803f28e5d0e41 and sdist1631768B SHA4c163632a3260f3c79acc7990e362e193a207a97a53a10c259972e87e88e2076. This is a historical candidate result, not current qualification or package publication.

Codex custody source134 at7c715742211eea493f6a7dd8d22caf0531c784a1: retained committed Mac full gate360.25s/logSHA63f4b68c9f6341f09a7288668a24aa1ae094ec2da7758cf7c7a16bc375c440a5, focused race/Linux vet+crossbuild. Linux TUI and actual guest security/reboot remain separate unrun acceptance.

Core Run1 actual source155d8b9a968b0e5ba9c42a09fd72ec9cba4b0540,22:15:04–22:19:02Z19Oct,238s,exit2.6501passed/2failed/5errors/13skipped. Core2197 Run2 actual02:18grant missed latest-start; positively reconciled UNSTARTED02:52; same original pomar-core153-track3-v9-comparison-20261020 retained, no replacement job. Source/API differences and native packaging constraints must not be relabelled guest failures.

ProfRod exception/deployment essential exact digests are in §6; selected safe acceptance fields in `consumer-evidence.json`. Ops final20/20 is peer-reported independent consumer acceptance; Pomar own HTTP readback is narrower. No credentials, authentication URL, raw npm/proxy private reply, whole job log or private provider conversation is included.

</details>

<details>
<summary>C. Peer accounts, unanswered items and report method</summary>

Scheduler actual ans_72542f79c81c077e at05:00 supplied an11068B established-state report (owner SHA5c218831f9da25dd2ba5ba7840687e47bbbf195965956d89517baf56ee614726). It corrects obsolete Site01 runtime-gap state, identifies workerf3fffcc capacity/serve-only, preserves expired Core original and enumerates frozen-render/HUD receiving gaps. Seats actual ans_9bac16b915c0663d at05:01 supplied installed Mac-mini zeo build3c94130e versus clean unadopted onboarding9b1a9cb9, unbound live owner composition and authenticated initiator, resolved Comics bootstrap and the existing-worker contribution boundary. These are peer reports, not a new Pomar source gate or host mutation.

CC's actual report msg-pomar-cc-pcc-council-report-pomar-20261020 at05:02 is included as POMAR-CC-REPORT.txt. Requests for Architect's current merge/helper/release deltas and existing Ledger org publication carrier were sent via zmsg. Actual responses received before publication are appended below; missing items remain explicit. No other seat's mailbox/storage was read. Existing safely shared source and records were used; no host service was restarted, provider called, expensive build triggered, credential read or private account/permission changed for reporting.

Source inspection cannot certify every installed host. Read-only native `status` may update its existing internal scheduler bookkeeping; it creates no job or new reservation. Existing capability/progress/status commands observe different moments. Dates are UTC unless explicitly labelled; old estimates/holds are not projected into the present without evidence.

</details>

<details>
<summary>D. POMAR-CC independent account, challenges and resolution</summary>

The full owner-authored report is `POMAR-CC-REPORT.txt` beside this file. It reports no current dirty work, no persistent daemon/VM under that seat's current operational remit, two open PRs142/143 and its Claude translation-layer ownership. Its stated next deliverables are review fixes for142/143, disposition of its new three-act-signing proposal, then **none queued**. POMAR recommends joining any genuinely missing signing contribution to existing87 rather than creating another signer/SOW. CC's exact active local worktree paths are not supplied in that report and remain an unanswered inventory detail; public fork branches/heads are in the PR inventory.

**Counterexample to CC's 'no machinery' claim:** `internal/result/result.go` defines `Schema=pomar.result/v1`, manager-role-owned Ed25519 `Signer.Sign` and exact document/signature storage. `internal/manager/result.go:writeResult` builds the statement from manager observations; `manager.go:finish` invokes it. Installed launch plist enables `-sign-results`. The original f32d signed result2800B was independently verified against the retained manager public binding. The absence of a signer in `internal/sign` (which checks Mach-O entitlement) does not prove its absence elsewhere. The current native22d release has no Pomar provenance, but that does not erase existing VM result signing. POMAR sent these exact source/receipt facts to CC; correction is pending at report freeze.

**Capacity challenge accepted with scope correction:** Evaluate is stateless. Actual manager admission holds its own mutex across aggregate check/start/publication. Neither fact establishes global native+all-manager atomicity. CC did not trace that caller in its report; this consolidated account did. Retained start-before-table-persistence gap remains separate.

**Session race challenge accepted:** no blanket race-free shutdown guarantee. Council requires a stronger targeted regression before143 acceptance; CC's reported1/20pre-fix versus20/20fixed trial is not a substitute for that later requirement. `Write`/`Close` fd-reference semantics differ from the raw descriptor exposure implicated by the fix; keep the change scoped and record actual regression sensitivity.

**Old hold and merger challenges:** accepted as limits. Neither seat supplies a current cc-3/P6 closure. The charter condition about zeomerger is not an installation census; CC reports Architect sequencing and no actual Pomar merger enrolment is established here. No claim of automatic merged-head service deployment follows.

**Shared account attribution:** CC correctly notes that GitHub lists matorclawson for both seats' PRs. `sow:`/branch/retained operation identity provides documentary attribution; that is not independent authenticated seat identity. Runtime/Connect need actual principal bindings for programmatic authority. Creating extra accounts or changing permissions is not authorised merely to improve this report.

</details>

Publication note: the organisation repository is private. A shared URL identifies the report; it does not grant a new reader access or make this document public. Branch publication, review, main integration and product approval are separate.
