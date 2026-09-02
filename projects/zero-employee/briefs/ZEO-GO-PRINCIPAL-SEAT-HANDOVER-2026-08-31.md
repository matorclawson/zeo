---
brief: zero-employee-principal-seat-handover
n: 25
slug: zeo-go-principal-seat-handover-2026-08-31
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-09-01'
status: STALE
prepared_by: 'predecessor Principal (zero-employee / ZEO Go)'
handover_id: handover_b1c32f14-a420-425c-a547-39828fe54563
source_message_id: msg_26ec4b17-f578-4ab4-ae8a-b5f235d792a9
knowledge_cutoff: '2026-08-31T23:30:03Z'
source_body_sha256: e76e50ec9c719f0caca129864f6b40712ed2adc7e4f5be1de5a447ef6f6cf739
provenance: 'Operator-provided predecessor handover. The original 751-line body below is preserved unchanged; frontmatter and this import notice were added by Principal zep2 on 2026-09-01.'
authority: 'Historical cutoff-bound knowledge transfer only. Re-observe live bytes; current rulings, briefs, issues, PRs, and provider state prevail.'
---

> **Import notice (2026-09-01):** This is a historical predecessor handover, not current
> program truth and not an implementation authorization. Its original 751-line body is
> preserved below with SHA-256
> `e76e50ec9c719f0caca129864f6b40712ed2adc7e4f5be1de5a447ef6f6cf739`.
> The embedded footer is a legacy handover wrapper preserved as source evidence; it is
> not a newly transmitted organizational message and must not be re-emitted as canonical.

# ZEO Go Principal SeatHandover

| Field | Value |
|---|---|
| `handover_id` | `handover_b1c32f14-a420-425c-a547-39828fe54563` |
| `message_id` | `msg_26ec4b17-f578-4ab4-ae8a-b5f235d792a9` |
| `handover_kind` | `SeatHandover` |
| `seat` | `Principal` |
| `project` | `zero-employee / ZEO Go` |
| `outgoing_binding` | current ChatGPT Principal runtime; runtime-binding ID was not exposed to this session and is therefore not invented |
| `incoming_binding` | to be declared by the newly seated Principal in its `ResumeReceipt` |
| `created_at` | `2026-08-31T23:30:03Z` |
| `knowledge_cutoff` | `2026-08-31T23:30:03Z` |
| `status` | `BOOTSTRAP_PROVISIONAL` until filed in the governed org handover location and consumed by a verified `ResumeReceipt` |
| `authority` | knowledge transfer only; this document does not authorize implementation, integration, cutover, deletion, credential use, or external effects |
| `supersedes` | no ruling or program charter; it supersedes only reliance on the outgoing runtime's unrecorded memory |

## 1. How to consume this handover

This is a seat handover, not a SOW, roadmap amendment, ruling, execution declaration, or substitute for repository observation.

The incoming Principal must:

1. retrieve this exact body and verify the SHA-256 published with it;
2. file it in the org's governed handover location, or reference the already-filed exact bytes if the Operator has done so;
3. declare a new runtime binding for the stable `Principal` seat—never a “Successor Principal” seat;
4. re-fetch every item in the **Immediate re-observation set** below;
5. compare observations with this cutoff record and name every difference;
6. file one `ResumeReceipt` containing the handover ID, digest, new binding ID, observation cutoff, reconciliation result, and first bounded action;
7. perform no Principal effect before that receipt unless the Operator explicitly issues an emergency action.

This handover uses four confidence classes:

- **OPERATIVE** — represented in merged/accepted governing bytes as known to the outgoing Principal.
- **DECIDED, FILING TO VERIFY** — a Principal decision was made, but the incoming binding must locate its durable filing and independent disposition before relying on it.
- **PROPOSED** — architecture or roadmap input; not authority.
- **CUTOFF OBSERVATION** — true at the named observation time only; re-fetch before action.

Narrative never upgrades a class. A current provider observation outranks this document for live state. A merged governing artifact outranks recollection.

## 2. Executive orientation

ZEO is meant to make a real “four-hour workweek” possible: meaningful organizational work should continue safely and completely while the human Operator is absent. That is an autonomy claim, not a revenue guarantee.

The product is **ZEO**. “ZEO Go” and “Python 0.10.x” are technical implementations, not competing product names. The Go implementation is the production destination. Python remains the compatibility source and coexistence implementation until an explicit, reversible cutover ruling and its proof gate are complete.

The durable organization has exactly four canonical seats:

| Seat | Governing responsibility |
|---|---|
| `Operator` | purpose, priorities, taste, capital, appointments, material risk, visible/business acceptance |
| `Principal` | architecture, charter, sequencing, bounded releases, doctrine reconciliation, closure decisions |
| `Master` | bounded implementation and evidence production |
| `Sparring` | independent challenge, exact-head review, clock enforcement, and verification |

Runtime sessions, models, provider accounts, worktrees, and re-seatings are bindings to seats. They never create `Integrator`, `Steward`, `Successor Master`, `Successor Principal`, or project-prefixed seat types. A canonical seat may exercise a separately released integration authority, but the authority does not become a new seat.

The principal operational failure across this program has been that durable work existed but could not reach the authority that needed it. The Operator repeatedly became a manual copy/paste bus. ZEO Go must eliminate that failure, not automate more rituals inside Codex or Claude Code. Provider runtimes are interchangeable execution engines outside the organizational truth plane.

## 3. Immediate state at cutoff

### 3.1 Program ledger

| Area | Cutoff state | Authority/confidence |
|---|---|---|
| Unit 2A | closed | OPERATIVE |
| Unit 2B | closed | OPERATIVE |
| Unit 2C | integrated, post-merge verified, and closed | OPERATIVE |
| Unit 2D charter | merged at org merge `37b9837e55ca`; charter operative | OPERATIVE |
| Unit 2D-I | integrated and operationally closed | OPERATIVE |
| Unit 2D-II | `NONTERMINAL_RECOVERABLE`; recovery/re-seat ordered from PR #36 checkpoint | CUTOFF OBSERVATION + Principal disposition |
| Unit 2D-III | queued; native messages, delivery, handover, resume, reconciliation | PROPOSED packet placement; exact charter controls |
| Unit 2D-IV | queued; stranded-risk, conservative collection, Operator projection | PROPOSED packet placement; exact charter controls |
| Unit 3 | blocked until the complete Unit 2D gate closes | OPERATIVE |
| Units 4–11 | not authorized | OPERATIVE sequencing constraint |

### 3.2 Unit 2D-I exact evidence

- zero-employee PR #35 accepted head: `74ccc1a77fe0c59e1b7a04b2018afe03cc21ad70`.
- merge commit on protected main: `4ab81bb7abff3867903120f7985e046ac3a4bdbd`.
- formal review: GitHub review `5062384633`, APPROVED at the accepted head.
- integration receipt: PR #35 comment `5472388774`.
- the landing used the explicitly disclosed `BOOTSTRAP_GOVERNED_MANUAL` path because the F3 identity-capsule substrate being required by the engine was itself being integrated.
- that exception is spent. It must not appear in Unit 2D-II or later. A later attempt to reuse it is a blocking finding.

### 3.3 Unit 2D-II recovery state

Authoritative checkpoint at cutoff:

- zero-employee PR #36, draft;
- exact head `fd8c16c8586608a3f7bb15b47c85a70dd80c7ea0`;
- canonical incident `msg_0955cd5c-d402-4bac-ae75-ab812df3cf42`, durable at PR #36 comment `5474655086`;
- incident supplement `msg_e5d1f9e5-9d9e-42e1-83cd-72e44df06bb7`, durable at comment `5478144963`;
- redelivery wrapper `msg_a7b0320a-19f6-4418-94ef-b24087d39a73` correctly clarified that an earlier notification ID was not the incident ID.

Window 2 ran the full evidence-clock ladder. The cure window closed at `2026-08-31T06:31:54Z` after 2h30m of durable silence. The stable Master seat was not faulted; the failure was binding/session scoped.

The outgoing Principal's bounded disposition was message `msg_63407155-7a90-4a22-a6b6-cc65d2202c77`:

1. classify the attempt `NONTERMINAL_RECOVERABLE`;
2. re-seat the stable Master on the same packet and recovery lineage from `fd8c16c8…`—do not create a replacement packet;
3. treat PR #36 head as the only authoritative baseline;
4. require a fresh runtime binding and a durable recovery declaration before work;
5. require Sparring verification before a fresh clock arms;
6. retain the old ladder as historical evidence without charging the new binding;
7. require a bootstrap `RecoveryHandover`, explicitly labeled as Unit 2D-III dogfood rather than native-mechanism acceptance.

Byte-verified completed work at the checkpoint:

- four Unit 2D-II object types;
- `AdmitPacket` gated on a valid Unit 2D-I capsule and subject;
- exclusive session opening;
- bounded attempt creation;
- `ACTIVE` occupancy-field validation;
- checkpoint append;
- refusal/no-effect snapshot behavior;
- focused `go test -race ./internal/organization` passed at the credited checkpoint.

Outstanding work recorded by the checkpoint:

- organization CLI command surface;
- four JSON schemas and fixtures;
- contract-suite registrations;
- SQLite projection/rebuild for the Unit 2D-II objects;
- complete occupancy clock and resume semantics;
- remaining failure-injection probes;
- inherited full gates;
- the predeclared `.release` fragment.

Any surviving local worktree must be treated as a `RECOVERY_CANDIDATE`, never assumed authoritative. It must be read-only censused, every changed path hashed, and its base, scope, ownership, and provenance proven before Sparring may admit any byte. Do not delete, stash, commit, copy, or silently merge it during discovery.

The original recovery deadline in the outgoing disposition is historical and may have expired during delivery. The incoming Principal must not backdate it. Re-observe the durable channel and issue a corrected bounded deadline only if recovery has not already progressed.

### 3.4 Immediate re-observation set

Before the incoming Principal acts, it must retrieve:

1. org issue #116, all events after the last known Unit 2D-II disposition;
2. zero-employee PR #36 current state, head, comments, checks, worktree declarations, and review objects;
3. protected `origin/main` and containment of `4ab81bb7abff3867903120f7985e046ac3a4bdbd`;
4. the live org chart and runtime bindings for Principal, Master, Sparring, and Operator;
5. open org PRs and their non-author dispositions, especially the previously open #118, #119, and roadmap packet filings;
6. the operative Unit 2D charter exact bytes;
7. the 19-file remaining-program packet and whether it has been filed/reviewed/integrated;
8. the current ZEOconnect architecture commission and its Sparring report status;
9. the current RULING-379 amendment status for the Go/Python inversion plan;
10. any durable action made after this handover's cutoff.

If any of these cannot be read directly by the incoming Principal, that is a delivery incident. The Operator must not become the routine workaround.

## 4. Authority and actor model

### 4.1 Stable identity law

- An actor or seat is durable organizational identity.
- A runtime binding is an occupant, not a new actor.
- A provider account is an external subject credential, not organizational authority.
- Stable provider numeric ID plus a governed binding determines the authenticated subject.
- Mutable login names are presentation evidence only.
- A model session, process, branch, worktree, terminal, or provider-native helper cannot occupy a seat.
- Provider-native children are bounded helpers under their parent execution. They cannot mint authority, own durable work, delegate further, or satisfy independent review.

### 4.2 Canonical addressing law

Messages address stable seats. Runtime-binding identifiers belong in message bodies or binding records, not in the `FROM` seat name.

Rejected examples:

- `Successor Master`
- `Successor Principal`
- `Integrator`
- `Steward` as an invented fifth seat
- `DuckTyper Successor Master`
- `Sparring-as-Integrator` as a sender identity

Compatibility doctrine may map Master to a Steward archetype and Sparring to a Challenger archetype in the future organization model, but durable seat identity is not rewritten.

### 4.3 Independence

Independent review requires a distinct organizational identity. Where provider mechanics matter, it also requires a separately bound provider subject. Never infer independence merely from a different model window. Never infer collision merely because multiple seats can access the same host.

## 5. Message, delivery, and time doctrine

Every governance message has:

- one globally unique `MESSAGE ID`;
- `FROM`, `TO`, optional `CC`;
- `AUTHORITY`;
- controlled `MESSAGE TYPE`;
- exactly one RFC3339 `CREATED AT` value;
- `CORRELATION ID`;
- `CAUSATION ID` when causally responding;
- one exact identifier per identifier-valued field;
- `SUPERSEDES ID` only for a one-to-one immutable correction;
- `BOUND TO` with full immutable identifiers, never invented or abbreviated SHAs;
- `SUBJECT`, `OUTCOME`, evidence/current state, and required action as appropriate;
- a final `ECHO` exactly matching the message ID.

Rules learned by failure:

1. A unique ID identifies one exact body. Reusing an object's ID for a different transport wrapper is invalid.
2. Identifier-valued fields contain identifiers only; commentary belongs in prose.
3. Corrections never silently edit prior bytes and do not repeat provider effects.
4. A duplicate inbound message is acknowledged as already received and does not repeat the effect.
5. A pointer is not delivery. A message is delivered only when the intended authority can read it without asking.
6. GitHub comments are the labeled interim durable channel, not the final mailbox and not organizational authority.
7. Operator copy/paste is an emergency bootstrap limitation only.
8. “No response required” suppresses an acknowledgment; it never cancels an assigned action.

The four-time model distinguishes:

- sender-created time;
- server-recorded/ingested time;
- delivered time;
- consumed time.

Server-recorded time controls clocks. `MESSAGE_TIME_INCONSISTENT` attaches to suspect timestamps, not automatically to a seat or its substantive action.

Occupancy exists only in the governed durable channel. A remembered or undelivered declaration does not arm a clock. No backdating. Undeclared work earns neither cadence credit nor stall findings.

## 6. SeatHandover doctrine

A handover is not a SOW. It is a first-class, seat-neutral `SeatHandover` object stored in a dedicated governed location for every canonical seat.

Minimum content:

1. stable seat and outgoing runtime binding;
2. incoming binding if known;
3. exact cutoff time and source locations;
4. active correlations and occupancy;
5. exact repositories, refs, heads, PRs, issues, worktrees, and checks;
6. authoritative baseline and recovery candidates;
7. completed work;
8. open work and next bounded action;
9. current blockers and clocks;
10. authority already consumed;
11. authority explicitly not granted;
12. decisions/rulings and their status;
13. findings and falsified premises;
14. work that must not be restarted;
15. risks, unknowns, and re-observation requirements;
16. digest and resume protocol.

Two fields are especially load-bearing: **what has already been falsified** and **what must not be restarted**.

If the outgoing binding is unavailable, use `RecoveryHandover`; label inference separately from observation. The incoming binding must verify the digest, re-fetch every observation, refuse conflicting occupancy, and file a `ResumeReceipt` before mutation.

The first Sparring bootstrap handover demonstrated a 9m49s cold start. That is useful dogfood, not proof that Unit 2D-III is accepted.

## 7. Repository, worktree, and exact-head doctrine

The DuckTyper hybrid-bare incident proved a gate can exit zero while testing incoherent stale bytes. The governing topology is:

- the human-facing canonical repository path is a real, clean worktree on the declared protected base;
- seats never switch the canonical worktree to a session branch;
- branch work uses managed linked worktrees;
- a true bare hub, if later supported, is an explicit advanced profile in a clearly named `.git` storage-only path;
- source-dependent commands fail closed from bare storage;
- ambient shell directory is never repository identity;
- every operation resolves an explicit registered repository and verifies its Git relationship.

Named findings:

- `HYBRID_BARE_REPOSITORY` — fatal;
- `WORKTREE_COMMAND_FROM_BARE` — fatal;
- `PUSH_SHA_NOT_GATED` — fatal;
- `CANONICAL_WORKTREE_OFF_BASE` — policy failure;
- `REPOSITORY_TARGET_MISMATCH` — refusal;
- `REF_ONLY_NOT_CODE_VERIFIED` — honest label for archive/deletion-only pushes.

The verification ground is the exact pushed SHA, not caller `HEAD`. Preferred execution is a clean leased sandbox or temporary detached worktree materialized at each live-code SHA. Transitional hooks may provide local feedback only and must intentionally prove real-worktree context, repository identity, exact sole live SHA, and governed cleanliness.

The zero-employee pre-push hook still has the transitional caller-worktree limitation. Exact-head CI and exact-head independent audit are the actual evidence until the sandbox architecture lands.

Unknown worktrees, branches, and files are foreign. Do not adopt, mutate, stash, delete, or force-remove them without positive ownership, containment, liveness, retention, and authorization evidence. Ambiguity means retain and report.

## 8. GitHub account and credential isolation problem

The current host-level account handling is not reliable. A fresh tmux plus `zeo seat use sparring` was observed to resume with the wrong seat and wrong GitHub account; `gh` configuration and model sessions can outlive shell setup.

Required future design:

- each runtime binding gets an identity capsule and isolated credential/config namespace;
- `GH_CONFIG_DIR` or equivalent is binding-scoped, never ambient-global;
- credentials are never copied into model context;
- before any provider effect, ZEO resolves the expected stable numeric subject and compares it with the provider-observed subject;
- the effect receipt binds organization, seat, runtime binding, provider subject, repository, and exact object;
- mismatch refuses before mutation;
- session resume revalidates the capsule; it never trusts inherited environment or tmux ancestry;
- the Operator is not asked to repeatedly run shell exports as identity repair.

This is not merely a CLI inconvenience. It is the substrate for independent review and must be mechanically tested.

## 9. Unit 2D intent and remaining boundary

Unit 2D turns the delivery and continuity incidents of this program into durable objects. Its governing areas include:

- human-principal/external-subject compatibility binding;
- work packets and their exact scope;
- delivery sessions and runtime bindings;
- occupancy, checkpoint, pause, block, stall, recovery, and closure;
- durable messages, deduplication, delivery, and consumption;
- handover/resume/re-seating;
- reconciliation of claimed and observed work;
- stranded-risk evidence and conservative collection;
- attention-filtered Operator projection;
- repository/worktree/sandbox object typing.

Persistence hierarchy:

1. immutable authoritative organizational records and journals;
2. deterministic receipts and event files;
3. rebuildable SQLite projections;
4. Git/GitHub evidence and interim collaboration transport;
5. chat/session narrative.

Unit 2D must not absorb live organizational routing owned by Unit 4, autonomous attention and retry policy owned by Unit 5, general capability brokering owned by Unit 7, messenger product behavior owned by Unit 10, or packaging/unattended release owned by Unit 11.

## 10. Remaining ZEO Go program

The durable remaining-program packet contains 19 files and supersedes the earlier superficial packet. Reported packet digest: `0b962f70f1656328eac4d92d9e91447eb1aff442142d3a650bf41f117875fc2a`. Its current authority is **Principal draft** until filed, independently reviewed, and integrated.

Key files:

- `00-README.md`
- `01-roadmap-amendment.md`
- `02-unit-2d-iii.md`
- `03-unit-2d-iv.md`
- `04-unit-3.md` through `12-unit-11.md`
- `13-proposed-rulings.md`
- `14-sparring-minting-instructions.md`
- `15-shared-normative-specification.md`
- `16-go-package-and-packet-map.md`
- `17-cross-unit-failure-matrix.md`
- `18-recovery-and-cutover-runbook.md`

The incoming Principal must obtain the exact packet rather than reconstruct future units from this summary.

| Unit | Purpose | Hard boundary |
|---|---|---|
| 2D-III | native messages, delivery, handover, resume, reconciliation | no Unit 4 live routing disguised as persistence |
| 2D-IV | stranded-risk accounting, conservative collection, Operator projection | no unsafe automatic cleanup |
| 3 | authoritative organization graph, seats/actors/authority, Mator Chief-of-Staff surface, judgment receipts | no mailboxes or runtime fleet |
| 4 | organizational routing, mailboxes, leases, ownership fencing, durable delivery | Operator never relays |
| 5 | budgets, retry, attention, variance, wake/stall handling, Loopie Louie | no provider-specific runtime authority |
| 6 | vendor-neutral provider-runtime adapters and runtime replacement | provider engines remain replaceable, depth-zero by default |
| 7 | local capability broker, credentials, repositories, workspaces, exact effect boundary | no reusable secrets in model context |
| 8 | independent assurance, acceptance predicates, value evidence | no self-acceptance or vanity metrics |
| 9 | Mator decision packets, briefings, portfolio projection | presentation cannot become authority |
| 10 | messenger/channel adapters and bounded WhatsApp dogfood | channel transport cannot become organizational truth |
| 11 | signed packaging, unattended operation, migration, reversible Go-primary release | no irreversible Python retirement |

Every unit requires a separately reviewed charter, bounded declaration, exact starting head, isolated ownership, acceptance gate, exact-head Sparring verdict, governed integration, post-merge verification, and Principal closure. Do not pre-scaffold later-unit types merely to appear fast.

## 11. Acceleration and Go/Python inversion

The Operator correctly rejected a 60-day path. The product should begin shadowing after Unit 2D and can make Go primary somewhere between Units 3 and 6 when the autonomy-kernel gate is actually proven. Unit 11 remains the complete release/packaging/unattended-operation gate; it is not required before every form of dogfood.

The accounting distinction is load-bearing:

> `AUTONOMY_KERNEL_ACCEPTED` does not imply `UNIT_N_CLOSED`.

The minimum kernel must prove, end to end:

- durable organizational identity and authority;
- work packet admission and runtime binding;
- internal mailbox/delivery without Operator relay;
- bounded execution through at least one replaceable provider runtime;
- exact effect/capability authorization;
- independent review;
- crash/retry/recovery;
- no silent duplicates;
- observable status and handover;
- a meaningful result produced while the Operator is absent.

The Go-primary flip amends operative RULING-379, which preserved Python 0.10.x as interpretive authority during coexistence. The flip is void unless the amendment explicitly cites and disposes that clause. Python becomes the shadow after the flip and remains a rollback/compatibility source until a later retirement decision.

Do not rename the product implementations as separate products. Internally use:

- `ZEO Go implementation`
- `Python 0.10.x implementation`

## 12. Execution topology and velocity doctrine

ZEO—not Codex, Claude Code, a provider-native subagent API, or the Operator—owns the execution graph.

- sequential ownership is the default;
- parallelism requires evidenced independence and disjoint ownership keys;
- provider-native delegation depth is zero by default;
- parallel helpers are speculative bounded executions under one parent, not seats;
- every write and effect stays within admitted scope;
- crossing scope requires amended authorization before mutation;
- dirty or abandoned worktrees are not an acceptable concurrency primitive;
- reconciliation must make half-done work recoverable without guessing.

The biggest current throughput constraints are not model intelligence. They are delivery gaps, identity drift, handover loss, over-ceremonial packet loops, and manual reconciliation. The response is to finish the autonomy kernel, not deepen the old chat-hosted ritual.

Acceptance target for the combined program:

> Authorize a small real portfolio, disconnect the Operator for seven days, and require ZEO to assign, execute, route, retry, review, integrate, reconcile, and preserve work with zero Operator-carried messages, zero routine technical approvals, zero silent duplicate effects, zero undiscovered non-delivery, and zero unaccounted dirty workspaces.

Routine human operation should compress material judgment into one 60–120 minute chairman window per day, with the longer-term four-hour-workweek posture.

## 13. Controlling, value, and judgment doctrine

Maintain two separate ledgers:

1. **resource ledger** — tokens, provider charges, time, retries, attention, compute;
2. **value ledger** — accepted deliveries, judgments, evaluations, outcomes, market signals, risk reduction, learning.

Never collapse cost into value. `Wirtschaftlichkeit` is a question, not an automatic pass/fail score. `est_tokens` is always visibly `ESTIMATE` unless measured. `restaufwand` is a trend, not completion percentage; `UNDECLARED` is valid and preferable to false precision.

Operator judgment must preserve:

- verbatim utterance;
- exact candidate shown;
- exercised authority;
- provenance;
- confirmation when material;
- supersession chain.

Interpretation is a separately identified proposal and never rewrites the Operator's words or invents numeric taste scores.

Loopie Louie is a bounded refinement policy over existing mandates, attempts, deliveries, judgments, evaluations, and budgets. Each round has an allowance, a stop rule, and a marginal-continuation receipt. It is not another lifecycle, and the Operator is not its monitor.

## 14. ZEOconnect architecture transferred to the ZEO Go Principal

ZEOconnect is a curated business-connection product for Lucy, Maria, and David—not a developer integration platform, generic MCP gateway, OAuth framework, OpenAPI runner, or authenticated proxy.

### 14.1 Authority path

The required path is:

```text
provider runtime
→ bounded EffectRequest to ZEO Go
→ ZEO Go authority evaluation
→ signed, exact, expiring, single-use EffectAuthorization
→ ZEOconnect Broker
→ external provider
→ BrokerExecutionReceipt
→ ZEO Go disposition
→ organizational receipt
```

Provider runtimes do not call the Broker directly. ZEO Go validates organization, seat, runtime binding, packet, attempt, lease, effect budget, approval evidence, connection, connector revision, operation, argument digest, idempotency key, expiry, and revocation. The Broker mechanically verifies and executes; it never reconstructs organizational policy.

`EffectAuthorization` is distinct from `CapabilityLease`—a single-use exact projection of broader bounded authority.

Execution states must include at least:

```text
AUTHORIZED → PREPARED → DISPATCH_STARTED → CONFIRMED
                                      ↘ REFUSED
                                      ↘ FAILED_SAFE
                                      ↘ AMBIGUOUS
```

Never automatically retry an ambiguous non-idempotent mutation. The connector supplies reconciliation evidence; ZEO Go owns retry/escalation.

### 14.2 Four authority concepts

Do not collapse:

1. provider consent;
2. connection ownership and verified external account;
3. organizational authority;
4. exact execution authority.

OAuth scope is the external maximum. It does not authorize a ZEO attempt.

### 14.3 Connector boundary

Each immutable reviewed connector revision defines fixed provider origins, OAuth scopes, identity/health probes, typed business operations, schemas, risk class, request/response limits, timeouts, credential injection, redaction, idempotency, reconciliation, webhook rules, and tests.

Initial connectors are compiled Go packages. Reject dynamic plugins, arbitrary OpenAPI, arbitrary URLs, generic MCP servers, model-written production connector code, and connector-count success metrics.

### 14.4 Product experience

Customers see “Connect Google,” “Connect Instagram,” or “Connect WhatsApp.” ZEO owns OAuth apps, callback domains, client secrets, provider review, token lifecycle, connector maintenance, and migration. Lucy/Maria/David never create developer applications, copy secrets, configure redirect URLs, run Docker, understand MCP, or choose technical scopes.

Local L0 enrollment is desktop-first. Once installed, daily operation is native and simple. If local ZEO Go is unavailable, no new authority or effect is created. Edge may buffer observations but cannot substitute for authority.

L1 may later offer ZEO Cloud with the same contracts and separately authorized hosted custody. L2 hybrid is deferred.

### 14.5 Technical direction

Proposed narrow stack:

- Go: authority, Broker, connector execution;
- Swift/SwiftUI: signed native Mac shell, Apple security/audio/UI integration;
- TypeScript: managed public Edge and later phone web surface;
- two SQLite stores (`zeo.db` organizational truth/projection boundary, `connect.db` execution metadata), reusable credentials never plaintext in either;
- macOS Keychain for refresh tokens and signing/decryption keys;
- bounded JSON over Unix-domain sockets initially;
- `golang.org/x/oauth2` with PKCE;
- Cloudflare Workers/Durable Objects/Queues only when public callbacks, webhooks, or remote rendezvous earn the Edge.

Avoid initially: Docker, Postgres, Redis, Kafka/NATS, Kubernetes, Vault, Temporal, Keycloak, Electron, Tauri, Wails, gRPC/Protobuf, generic policy engines, generic MCP gateway, Nango/Composio/Arcade dependencies.

### 14.6 Sources and rejected donor

- Jentic One is inspiration for Broker mechanics only, not a fork or dependency.
- Arcade informs authorization UX; Nango informs OAuth lifecycle; Vault/Boundary informs credential injection; OAuth guidance informs PKCE/resource binding; Biscuit/Macaroons inform attenuation invariants; SPIFFE is deferred to remote R1; Svix-style practice informs webhook replay/deduplication.
- `ai-agency-os` should remain archive-disposed. Recon found no reusable executable ZEOconnect behavior, pervasive Jentic residue, wrong trust direction, plaintext-env secret posture, no credible gate, and dangerous Docker-socket exposure. Preserve its incident/operations history as organizational memory; do not build ZEOconnect from it.

### 14.7 Ownership boundary

ZEOconnect owns connections, Broker execution, and Edge transport. Voice interpretation, Mator, `SurfaceProjection`, native organization UX, and artifact lifecycle belong to ZEO Go/product Units 3, 5, 9, 10, and 11. Do not let ZEOconnect become a second authority plane.

## 15. Native macOS product and interaction model

The initial complete product should be a self-installable, signed, notarized native macOS application for non-developers. Messenger/mobile leaves the launch critical path. A mobile or messenger surface can follow after the native business function works.

The product thesis is:

> voice-first, artifact-first, surface-ephemeral.

Mator is the persistent relational presence, normally a compact menu-bar state: available, listening, transcribing, working, waiting, blocked, repair, or offline. There must still be a permanent recovery/search/privacy escape hatch; ephemeral does not mean undiscoverable.

### 15.1 Speech authority law

```text
ConversationObservation
→ DelegationProposal
→ AuthenticatedOperatorUtterance
→ JudgmentReceipt
→ EffectAuthorization
```

Overheard speech is observation, not authority. A direct request is proposed delegation until identity, scope, policy, and material confirmation are resolved. External effect occurs only through ZEO Go authorization.

Capture is explicit, visible, interruptible, and private by default. No covert ambient recording. A0 should begin with push-to-talk/manual listening; automatic meeting detection and wake word wait for privacy and reliability evidence.

If raw audio is discarded, the transcript is derived observation and cannot alone be immutable authority. A material instruction requires either a bounded retained source clip or an explicit display/read-back confirmation. Do not retain entire meetings merely to preserve one instruction.

### 15.2 Ephemeral visual grammar

Models may not generate executable SwiftUI or HTML. ZEO Go emits a typed `SurfaceProjection` referencing durable state and audited components such as briefing, question, decision, comparison, exception, artifact preview, schedule, connection health, repair, uncertainty, and confirmation.

Every action maps to an exact permitted ZEO Go command. Swift returns a `SurfaceActionRequest`; Go revalidates state, version, authority, and expiry. The surface is never authority.

Surfaces disappear when the need resolves. Business knowledge, artifacts, decisions, work state, evidence, receipts, and connections remain durable. Historical reconstruction must distinguish the original artifact/evidence from a new present-day projection.

Voice-first is not voice-only. Names, prices, dates, quantities, margins, and commitments require readable text. Durable value ends in familiar artifacts: quote, letter, email, spreadsheet, report, schedule, invoice, campaign, order, or reconciliation—printable, exportable, and understandable without learning ZEO internals.

### 15.3 First function

The strongest first complete business-function candidate is a sales-quote desk:

1. explicit conversation capture or direct voice delegation;
2. structured requirements and missing-information question;
3. governed work against business knowledge/pricing;
4. material exception surface, such as margin or delivery risk;
5. Operator judgment only where policy requires it;
6. polished branded printable quote;
7. approved external send through ZEOconnect when that connector exists;
8. follow-up and retrieval by asking Mator.

A0 proves push-to-talk, observation/instruction distinction, one ephemeral question, and one durable printable artifact with no external mutation. A1 proves the complete function. Successful OAuth plumbing alone is not a product milestone.

## 16. Product and go-to-market posture

The target buyer is not a developer assembling agents. It is a small-business operator who wants back-office work completed while focusing on customer acquisition and human relationships.

The product should be positioned as a native chief of staff that gets economically recognizable work done—not as an agent framework, integration platform, workflow builder, or API marketplace.

Current strategic tension to preserve for explicit disposition:

- Sovereign Agent/Python and ZeoCore can remain open educational/builder artifacts.
- ZEO Go plus the native product may be the private product runtime.
- managed ZEOconnect can become paid connection plumbing.
- however, the Excel → Python → ChatGPT → Codex → Sovereign Agent educational funnel is not the Maria/Lucy/David buying journey and may graduate builders out of the customer base.

Do not assume the open-source educational audience is the product funnel. Market and test the standalone native product directly with business operators.

Success metrics should emphasize:

- time to first completed business job;
- minutes of Operator attention per completed job;
- unattended work completed safely;
- material decisions correctly surfaced;
- artifact usefulness and operator comprehension;
- repair/recovery success;
- zero credential exposure, silent duplicates, and undiscovered non-delivery;
- connection success and reconnection without technical support.

Eye candy is welcome only when it reveals real work, evidence, progress, or artifacts. Never animate fictitious agents or fake activity.

## 17. Falsified premises and work not to restart

The incoming Principal must preserve these negative findings:

1. There is no Integrator seat.
2. There is no Steward seat in the canonical four-seat chart.
3. There is no Successor Master or Successor Principal; re-seating changes bindings.
4. The Operator is not a relay, alarm clock, branch inspector, merge operator, or credential repair script.
5. Provider-native subagents are not actors or independent reviewers.
6. A durable filing unreadable by its recipient is not delivered.
7. A message ID cannot identify both a review object and a transport wrapper.
8. An abbreviated or invented SHA cannot appear in a binding field.
9. Sender time does not control evidence clocks.
10. Occupancy cannot be declared from memory or backdated.
11. A hybrid bare repository is not a canonical checkout.
12. A successful caller-worktree hook is not exact-pushed-SHA evidence.
13. Ambient current directory is not repository identity.
14. Unknown worktree bytes are not free recovery material.
15. `zeo seat use` plus ambient `gh` state is not a reliable account boundary.
16. A handover is not a SOW.
17. The Go roadmap does not itself authorize cutover from Python.
18. Unit 11 is not required before all dogfood, but no early flip occurs without an explicit gate and RULING-379 amendment.
19. Cost is not value and is not an automatic acceptance gate.
20. Loopie Louie is not a new lifecycle.
21. ZEOconnect is not a generic developer integration platform.
22. Provider runtimes do not call the Broker directly.
23. OAuth consent is not organizational authorization.
24. Ambiguous non-idempotent effects are not automatically retried.
25. `ai-agency-os` is not a ZEOconnect donor codebase.
26. Mobile/messenger is not a launch prerequisite.
27. Desktop-first does not mean conventional permanent SaaS navigation.
28. Voice-first does not mean voice-only or covert recording.
29. A transcript without retained source or confirmation is not immutable authority.
30. Models do not generate executable UI or arbitrary connector code.
31. Ephemeral projection does not mean ephemeral history.
32. OAuth proof is not a useful business product by itself.
33. The educational builder journey is not automatically the small-business buyer journey.
34. Chat/provider ceremony that is harder than manual relay will be bypassed and therefore fails the product.

Do not reopen these without new hard evidence and an explicit supersession.

## 18. Known open decisions and risks

The incoming Principal must resolve or verify, not silently assume:

### Immediate execution

- Has the Unit 2D-II Master re-seat/recovery declaration happened after the outgoing disposition?
- Is PR #36 still at `fd8c16c…`, or has a new governed checkpoint landed?
- Does a surviving worktree exist, and has it been lawfully censused?
- Is a valid Sparring runtime binding watching the new recovery window?

### Governance and program

- Has the 19-file remaining-program packet been filed into `org/`, independently reviewed, and made operative?
- Has the RULING-379 amendment explicitly authorized a Go-primary inversion gate?
- What exact minimum Unit 7 capability-broker slice is needed for the autonomy-kernel acceptance fixture?
- Where is the formal mailbox boundary between Unit 2D-III persistence and Unit 4 live routing?
- Which open org PRs remain author-authored and require non-author disposition?

### Identity and infrastructure

- exact per-binding GitHub credential-capsule design;
- native refusal of wrong-seat resume and wrong provider subject;
- repository registry and protected-base detection;
- leased sandbox lifecycle and safe garbage collection;
- durable internal transport so GitHub/Operator relay can expire.

### Native product

- final sales-quote persona and first customer cohort;
- local transcription quality, supported macOS baseline, and privacy defaults;
- Security.framework direct Go adapter versus narrow Swift XPC credential helper;
- signed helper caller verification and same-user threat model;
- artifact schema and audited `SurfaceProjection` grammar;
- exact packaging/update mechanism and clean-Mac acceptance environment.

### ZEOconnect

- ZEOconnect Sparring's commissioned architecture report and its fourteen deliverables;
- first connector feasibility and provider-approval cost;
- ZEO application-secret versus customer refresh-token custody;
- when the managed Edge is actually earned;
- L1 cloud custody and tenancy ruling;
- exact receipt link between Broker evidence and organizational truth.

### Commercial

- direct distribution and pricing for the native business product;
- whether educational/open artifacts support awareness, trust, or a separate builder community rather than the buyer funnel;
- which complete business job produces undeniable first-week value.

## 19. Source map

Primary durable or exact identifiers known to this handover:

- zero-employee PR #33: Unit 2C delivery; accepted head `89d8e65823e2b076774b200c2e11f79d104fc648`; merge `4710a218dadb`.
- org PR #117: Unit 2D charter; accepted head `4bbe6150d1e2465d91eac8eaa8e2aa534d96dd7e`; merge `37b9837e55ca`.
- zero-employee PR #35: Unit 2D-I; accepted head `74ccc1a77fe0c59e1b7a04b2018afe03cc21ad70`; merge `4ab81bb7abff3867903120f7985e046ac3a4bdbd`.
- zero-employee PR #36: Unit 2D-II; cutoff recovery head `fd8c16c8586608a3f7bb15b47c85a70dd80c7ea0`.
- org issue #116: Unit 2D charter/implementation tracking and declarations.
- org issue #120: bootstrap Sparring `SeatHandover` and `ResumeReceipt` precedent.
- org PR #105: repository-topology validation.
- org PR #106: occupancy, certification-settings, and topology doctrine cosign.
- org PR #109: unique message/envelope and delivery doctrine cosign.
- org PR #118: Unit 2D dispositions/2D-I release record; cutoff disposition unknown.
- org PR #119: `SeatHandover` cosign and Unit 2D-I blocker record; cutoff disposition unknown.
- remaining-program packet, 19 files, reported SHA-256 `0b962f70f1656328eac4d92d9e91447eb1aff442142d3a650bf41f117875fc2a`; authority must be re-verified.
- Library reference: `zero-employee-go-unit-2-execution-brief.md`, version 9.
- Library reference: `zero-employee-go-units-3-11-execution-briefs.md`, version 9.

These references are an orientation index, not proof that every item remains open, merged, unchanged, or operative.

## 20. Incoming Principal's first bounded action

The first action is **reconciliation**, not a new design message.

Required `ResumeReceipt` outcome:

1. identify the new Principal runtime binding;
2. verify this handover's digest;
3. state the server-recorded observation cutoff;
4. report the live four-seat org chart;
5. report the live Unit 2D-II PR #36 head, occupancy, declarations, comments, checks, and recovery status;
6. report whether old/local recovery candidates exist and how they were handled;
7. report the operative status of the remaining-program packet and RULING-379 amendment;
8. list every discrepancy from this handover;
9. select exactly one next bounded Principal action;
10. explicitly confirm that no duplicate effect was performed during resume.

Recommended priority after reconciliation:

1. unblock and close Unit 2D-II without losing its recovery evidence;
2. complete 2D-III native delivery/handover so Operator relay can end;
3. complete 2D-IV reconciliation and conservative collection;
4. run the autonomy-kernel path while preserving unit-accounting honesty;
5. begin the native macOS A0/A1 product path as soon as its governing Unit 3/7 contracts exist, rather than waiting for every Unit 11 feature.

## 21. Outgoing binding disposition

After the incoming Principal files a conforming `ResumeReceipt`, this outgoing runtime binding is `ENDED` for Principal authority. It must not issue further Principal decisions, releases, closures, or interpretations unless explicitly re-seated.

The stable Principal seat continues. Nothing in this handover creates a successor seat.

---

FROM: Principal (zero-employee / ZEO Go)  
TO: Principal (zero-employee / ZEO Go), incoming runtime binding  
CC: Operator, Master, Sparring  
AUTHORITY: Principal — seat continuity and knowledge transfer  
MESSAGE TYPE: HANDOVER  
MESSAGE ID: msg_26ec4b17-f578-4ab4-ae8a-b5f235d792a9  
CREATED AT: 2026-08-31T23:30:03Z  
CORRELATION ID: corr_zeroemployee-principal-handover  
BOUND TO: handover_b1c32f14-a420-425c-a547-39828fe54563; knowledge cutoff 2026-08-31T23:30:03Z  
SUBJECT: Complete Principal SeatHandover issued; incoming binding must reconcile and file ResumeReceipt before action  

OUTCOME: The outgoing Principal's available program, doctrine, execution, product, and risk knowledge is transferred in one cutoff-bound artifact. Live state remains subject to mandatory re-observation.

OPERATOR ACTION: Give the incoming Principal this artifact and its published SHA-256 only. Do not narratively relay or summarize it. The incoming binding verifies, reconciles, and files its own `ResumeReceipt`.

ECHO: msg_26ec4b17-f578-4ab4-ae8a-b5f235d792a9
