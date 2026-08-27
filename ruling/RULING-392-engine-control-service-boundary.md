---
ruling: 392
title: "DuckTyper Engine Control service and interface boundary"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
landing_commit: self
binds: [ducktyper/master]
genre: ruling
created: 2026-08-27
updated: 2026-08-27
requested_by: "operator directive 2026-08-27 to convert the reviewed Engine Control service architecture into binding governance"
conformance: "Master files a resting successor SOW citing RULING-384 through RULING-392 that keeps RULING-383 closure first, places one release-pinned local-first Engine Control service between peer Studio and dt adapters and the Production Engine packages, makes typed ProductionRun events and artifact receipts authoritative over console prose and filesystem inference, preserves domain behavior in its owning packages, and forbids distributed infrastructure until measured workload requires it."
---

# RULING-392 — DuckTyper Engine Control service and interface boundary

## 0 — Disposition and attestation

**APPROVED AND BINDING: INTRODUCE ONE LOCAL-FIRST, RELEASE-PINNED ENGINE
CONTROL SERVICE; MAKE STUDIO AND `dt` PEER ADAPTERS; KEEP DOMAIN BEHAVIOR IN
ITS OWNING PACKAGES.**

DuckTyper must not choose between a Studio that duplicates the CLI and a Studio
that merely constructs CLI strings. Both are wrong boundaries. The production
logic currently behind `dt` must expose one typed application contract. The
CLI and Studio gateway adapt their respective transports and presentations to
that contract. One durable Engine Control service owns workflow state, task
execution, typed events, concurrency, recovery, caches and artifact receipts.
It orchestrates the Production Engine packages; it does not absorb or
reimplement their deterministic domain rules.

The reviewed architecture is
`/private/tmp/ducktyper-engine-control-service-architecture-2026-08-27.md`,
SHA-256
`b180724a91b514fe0d0888b5e707838ff1aa16aafdea7d440abef897aaea8e15`.
Its hard-byte parent review is
`/private/tmp/ducktyper-studio-web-hard-bytes-architecture-review-2026-08-27.md`,
SHA-256
`75c3b605112e76af1bba6d63908709d25fb16100a2614478a5fffa5f29733cef`.

This is an AGENT-mode Sparring sampled-descent review of DuckTyper Studio at
exact integrated head `5233dfd40ef01a356fdbb8092967098b18714e6c`, the
incorporated RULING-381 through RULING-391 corpus, and the current Master report
that RULING-383 remains open on candidate render-repair head `cb6d7d3a`. It
attests the architecture, sequencing, and hard-byte facts expressly named
below. It does not attest that `cb6d7d3a` passes its still-running full gate,
that Fixture 994 or E04 is accepted, that an Engine Control implementation
exists, or that the proposed latency budgets have been measured in a running
browser.

## 1 — Hard-byte ground: the service already exists accidentally

[BYTES-READ] Studio is not a thin client. `apps/studio-web` contains 118
TypeScript/TSX source files and 30,208 lines at the reviewed head. Its server
API is one 1,557-line file with 79 route declarations. The package directly
depends on engine, authoring, rendering, voice, image, agent and catalog
packages.

[BYTES-READ] `startStudioServer` constructs the library scanner, compiler,
draft store, distribution service, run registry, LLM generation service and
writers-room watcher in one Node process. It awaits full library and
writers-room startup scans before listening, then hosts Hono, WebSockets and
Vite middleware in that same process
(`apps/studio-web/src/server/server.ts:55-98,135-149`).

[BYTES-READ] Some Studio production actions correctly launch the canonical
`npx dt` commands. `server/pipeline.ts` builds compile, materialize, render,
midpoint and voice command lines (`pipeline.ts:26-104`). `RunRegistry` gives
those child processes cancellation, log persistence and event publication
(`runs.ts:151-269`). Process isolation is useful and must be retained.

[BYTES-READ] Parity is nevertheless incomplete. Studio separately declares
ratios, qualities, arguments and expected stages (`pipeline.ts:15-123`), then
infers progress by regexing human console prose (`runs.ts:74-91,271-303`). On a
zero exit it marks every unannounced queued stage done as “skipped (cached)”
without a cache receipt (`runs.ts:305-323`).

[BYTES-READ] Other Studio paths bypass `dt` and directly orchestrate packages:

- `CompileService` imports and runs `@sa/episode-compiler` inside the Studio
  server (`server/compile.ts:23-28,131-215`).
- `GenerateService` constructs LLM clients and invokes the transitional
  `@sa/narrative-author` proposal/lowering path
  (`server/generate.ts:22-46,119-165`).
- `WritersRoomWatcher` reconstructs a filesystem bridge and explicitly
  reimplements `@sa/sa-agents` escalation artifacts
  (`server/writers-room.ts:223-232`).
- DailyWorkspace mirrors production field caps and serializes product
  frontmatter inside the UI application
  (`app/routes/DailyWorkspace.tsx:47-58,148-228`).
- Ops synchronously spawns Node/tsx to rediscover the `dt` command catalog on
  an API request (`server/ops.ts:57-109`).

[INFERRED] DuckTyper therefore already pays for a stateful intermediary, but
that intermediary is embedded in Studio, owns competing application behavior,
and treats CLI text and the filesystem as protocols. Formal Engine Control is
a consolidation and correction of existing responsibility, not the invention
of an unrelated platform.

## 2 — Hard-byte ground: current coupling produces operator cost

[BYTES-READ] Every Studio route is statically imported. The Vite configuration
aliases sixteen production packages directly to workspace source. The root
imports tldraw CSS even when Compose is never opened. `PlayerPane` imports the
real production `EpisodeComposition` and Remotion Player. The fidelity intent
is correct; its eager placement is not.

[BYTES-READ] The exact-head production build transformed 3,856 modules and
emitted one 4,266.49 kB minified JavaScript entry chunk, 1,297.09 kB gzip. The
output tree was 59 MB and contained hundreds of cast SVGs, including individual
assets above 1 MB. Vite emitted its over-500-kB dynamic-import warning.

[BYTES-READ] `LibraryIndex` watches both content and the render root. Any add,
change or unlink schedules the same unconditional full rescan after 180 ms
(`server/library.ts:98-149`). A rescan reparses all content families, performs
artifact discovery, deletes the full SQLite library table and reinserts every
row (`server/library.ts:170-229`). The global App then invalidates the complete
library and doctor queries (`app/App.tsx:69-75`).

[BYTES-READ] Compile-as-you-type sends the complete source after a 400 ms
debounce and discards stale responses only after they return; there is no
server cancellation (`app/hooks/useLiveCompile.ts:20,44-70`). The compile cache
is selected by source hash alone, without EngineRelease or catalog identity
(`server/compile.ts:100-107`).

[BYTES-READ] Remotion frame updates write playhead time into EpisodeWorkspace
parent state on every frame (`PlayerPane.tsx:99-107`,
`EpisodeWorkspace.tsx:90-96,169-180`), creating a direct path for playback to
rerender the large editing workspace at frame rate.

[INFERRED] A lightweight UI refactor alone cannot close these costs while
Studio remains the runtime owner of compiler, renderer, indexing, workflow and
transitional authoring behavior. The application boundary and the interaction
design must change together.

## 3 — Ruled ownership boundary

The binding dependency direction is:

```text
Studio Web ─┐
            ├── Engine Control API ── Production Engine application handlers
dt CLI ─────┘          │
                       ├── durable ProductionRun and ProductionBundle state
                       ├── workflow tasks, cancellation and resource locks
                       ├── typed events and recovery
                       ├── EngineRelease-aware caches
                       └── immutable artifact and evidence receipts
                                      │
       screenwriter · episode · comic · HUD · composition · voice · SFX
                music · renderer · evidence · distribution owners
```

### 3.1 Engine Control owns operational truth

Engine Control is the sole durable owner of:

1. ProductionBundle and ProductionRun identity and state;
2. task dependencies, scheduling, retries and terminal status;
3. child/worker execution, cancellation and bounded concurrency;
4. resource locks and duplicate-work exclusion;
5. selected EngineRelease and contract compatibility;
6. typed run, task, review and failure events;
7. artifact manifests, hashes, provenance and evidence receipts;
8. cache lookup and explicit cache-reuse receipts;
9. writers-room session progress, decisions and resumability; and
10. recovery after Studio, CLI, a worker or the machine restarts.

### 3.2 Domain packages own behavior

Engine Control must not become a second Production Engine. The ruled owners
retain their behavior:

- `@sa/screenwriter` owns the StoryCoreCandidate, bounded LLMaLS room,
  StoryPackageV1 and SurfacePlans under RULING-385/386/389;
- episode, comic and HUD adapters own their deterministic lowering;
- composition packages own geometry and visual-plan resolution;
- voice, music and `@sa/sfx` own their respective semantic compilation and
  production behavior under RULING-387;
- renderers own rendering; and
- evidence/readiness packages own artifact validation under RULING-383.

Engine Control invokes these capabilities through typed application handlers.
It may supervise them out of process. It may not copy their rules into a
workflow definition, Studio router or CLI command.

### 3.3 Studio and CLI are peer adapters

`dt` owns terminal argument parsing, terminal/JSON presentation, waiting and
exit-code projection. Studio owns navigation, forms, interactive review and
visual progress presentation. Both submit the same typed commands, query the
same state and subscribe to the same typed events.

The first contract family must cover at least:

- create a ProductionBundle from an accepted brief;
- start and inspect the writers room;
- approve or return a StoryPackage;
- produce or cancel a bundle;
- compile a preview;
- query/subscribe to ProductionRun state and events;
- retrieve the complete review packet;
- record operator verdicts;
- query EngineRelease identity and capabilities; and
- query approved catalog projections.

Names may change during design. Their single ownership may not.

Human-readable CLI logs are projections from typed events. They are not an API
that Studio parses back into state.

## 4 — EngineRelease and cache contract

RULING-384's released-engine/content-lane split is binding on Engine Control.
Every stateful command records an immutable EngineRelease identity. Daily
Production Desk runs use the last operator-accepted release and do not follow a
mutable worktree. Engine Lab may select a candidate release explicitly; its
outputs remain candidate evidence until promotion.

An EngineRelease manifest must identify at minimum:

- engine version and exact source commit;
- compatible StoryPackage, episode, comic, HUD, sound, run-event and preview
  contract versions;
- compiler, adapter and renderer versions;
- brand, cast, prop, music and SFX catalog hashes;
- capability/command descriptors;
- Preview Runtime location and integrity hash; and
- the release-gate evidence that admitted it.

A production cache key includes every result-affecting input: EngineRelease,
source or StoryPackage hash, adapter and contract versions, brand/catalog
hashes, cast/prop/music/SFX identities, ratio, quality, deterministic seeds and
relevant provider/model configuration.

A cache hit is valid only when it emits a typed receipt naming the full input
fingerprint, reused artifact and hash, producing EngineRelease and
ProductionRun, compatibility reason and current integrity/readiness result.
Absence of a stage banner is not a cache hit. Exit zero is not artifact
readiness. RULING-383 remains authoritative.

## 5 — Preview Runtime boundary

Studio must preserve the existing exact-production preview ambition without
placing the entire renderer and asset graph in the default shell.

Each EngineRelease supplies a separately built, integrity-identified Preview
Runtime containing the exact production composition for that release. Studio
loads it only when a preview surface opens, initially through a same-origin
iframe or equivalent isolated host with a versioned message contract. The
shell sends an IR/PreviewSpec or immutable handle and receives ready, error,
duration, playback and selection events.

Remotion, tldraw and the cast asset graph must not load on Production Desk
startup. The Preview Runtime remains an instrument; final MP4, still, contact
sheet and audio artifacts remain the perceptual ground ruled by RULING-383.

## 6 — Product boundary: Production Desk and Engine Lab

RULING-392 adopts the Studio review's two-mode boundary:

1. **Production Desk is the default operator product.** It organizes work by
   Today, Productions, Review and approved Library. One resumable Bundle
   Workspace carries brief, room discussion, StoryPackage decision, episode,
   comic and HUD outputs, progress, evidence, verdict and publication. Runs,
   Renders and Writers' room are aspects of that production, not peer
   destinations.
2. **Engine Lab is explicit and secondary.** Raw episode/IR editing, Compose,
   fixtures, Vault, voice audition, catalog curation, Ops, doctor, raw logs and
   candidate-release diagnostics live here. Engine Lab cannot mutate the
   accepted Production Desk release in place.

Both modes use Engine Control. They differ in interaction, allowed commands and
release policy, not in domain implementation.

## 7 — Engine Control v1 is a local modular monolith

The first implementation must be deliberately small:

- one supervised local `ducktyperd` or `dt-engine` process;
- SQLite for runs, tasks, events, decisions, locks and artifact manifests;
- existing media/filesystem storage for large immutable artifacts;
- child processes or bounded workers for compilation, rendering, model calls
  and external integrations;
- one versioned local HTTP/WebSocket API or Unix-socket equivalent;
- one `dt studio` launcher that starts/locates the service and serves a built,
  lightweight Studio shell; and
- one release-pinned Preview Runtime.

One launch command does not mean one event loop. The gateway, compile worker
and renderer may be supervised processes while remaining one local product.

The following are prohibited in v1 absent new measured ground and a ruling:

- Kubernetes or a container-orchestration platform;
- Redis;
- Kafka or another generic event bus;
- one network service per package;
- a general-purpose workflow language;
- a render-farm scheduler;
- cloud-only operation; or
- a separate database per subsystem.

The typed protocol may later admit remote workers without changing CLI or
Studio contracts. It does not pre-authorize them.

## 8 — Reconciliation with RULING-383 through RULING-391

1. **RULING-383 remains first.** Candidate `cb6d7d3a` must complete its full
   gate, then fresh Fixture 994 and E04 packets must receive operator
   acceptance. RULING-392 neither admits that head nor changes PR #83.
2. **RULING-384 remains the production operating model.** Engine Control is
   the concrete application/runtime boundary for its released engine,
   ProductionRun and `dt produce-bundle` requirements.
3. **RULING-385 and RULING-386 remain the creative architecture.** Engine
   Control persists and orchestrates their StoryPackage/writers-room lifecycle;
   it does not become another author or screenwriter.
4. **RULING-387 remains sound-design ownership.** Engine Control schedules and
   receipts sound tasks; `@sa/sfx`, music and voice owners retain semantic and
   deterministic sound behavior.
5. **RULING-388 and RULING-389 remain retirement boundaries.** Engine Control
   must not preserve `@sa/narrative-author` or the `@sa/sa-agents` filesystem
   bridge as permanent compatibility architectures. Their proven kernels are
   harvested into ruled owners before callers retire.
6. **RULING-390 remains the comic flagship boundary.** The static comic deck is
   a product adapter/output inside the shared ProductionBundle, never an
   Engine Control implementation detail or a comic MP4.
7. **RULING-391 is orthogonal.** Engine Control's durable run records do not
   prove Git branch remote reachability, and the branch durability tripwire
   does not prove production artifact persistence. Both facts remain explicit.

## 9 — Ordered implementation and acceptance

After RULING-383 closes, Master must preserve this order:

1. cut and identify the accepted Production Engine v1 release;
2. define EngineReleaseManifestV1, EngineControl API v1,
   ProductionRunEventV1 and artifact/cache receipts;
3. put typed application handlers behind the existing `dt` entry points;
4. prove one operation launched from CLI and Studio yields the same run id,
   event sequence and final receipt;
5. establish incremental content projections and manifest-driven artifact
   truth, removing broad render-root rescans;
6. build the isolated Preview Runtime and remove renderer/tldraw/cast bytes
   from the default shell;
7. implement the Production Desk Bundle Workspace over the RULING-385/386
   StoryPackage and the three surface adapters;
8. move raw engine, catalog and operations surfaces into Engine Lab;
9. remove alternate Studio orchestration paths only after behavioral parity
   and fresh zero-caller traces; and
10. complete RULING-382's six-output proof and RULING-384's ten-real-bundle
    cadence qualification through the released service.

Before product acceptance, mechanical tests must prove:

- CLI and Studio command parity;
- restart recovery and client-disconnect survival;
- cancellation and bounded concurrency;
- duplicate-command/resource-lock behavior;
- explicit cached/skipped receipts and corrupted-cache rejection;
- EngineRelease incompatibility failure;
- typed event ordering and terminal-state validity;
- no broad render-tree scan during artifact production;
- no default-shell dependency on Remotion, tldraw or cast assets; and
- no stateful production mutation outside Engine Control.

Operator acceptance must then establish that Production Desk is actually used
for real bundles, reduces manual minutes and interventions, remains responsive
during production, and is preferable to assembling CLI commands. Unit tests
and screenshots cannot make that verdict.

## 10 — Must-NOTs

The implementation must never:

- duplicate compiler, writers-room, lowering, composition, renderer, sound or
  evidence behavior in Studio or workflow definitions;
- expose console prose or mutable filesystem layout as the authoritative run
  protocol;
- treat exit zero, file presence or a missing banner as readiness;
- key a production cache by source text alone;
- allow daily production to follow an unaccepted development checkout;
- load the renderer/Compose graph before the operator requests it;
- expose unrestricted Ops execution in the default Production Desk;
- replace exact production preview with a browser approximation;
- let Engine Control become a new creative author; or
- stop daily content production while a candidate EngineRelease is being
  repaired.

## 11 — Filing-path defect disclosed

`zeo mint ruling --words "engine control service boundary"` reserved this
canonical RULING-392 stub after a live disk/ref scan found RULING-391 highest.
The installed ZEO build exposes no ruling-specific set verb: `zeo sow set` was
attempted and correctly rejected the ruling as the wrong genre. Following the
exact recorded fallback in RULING-369 §4, only the minted stub's frontmatter
and body were filled in this unlanded file, and the ruling is subjected to the
normal file, corpus and commit gates. This disclosure prevents a tool gap from
being represented as a clean setter path.

## 12 — Disposition to Master

Master must incorporate this ruling through a resting successor SOW in the
existing DuckTyper production-engine chain. That SOW must retain RULING-383 as
the current first gate, identify the Engine Control stream's position after the
accepted Production Engine v1 cut, and charter bounded contracts before code.

**RULING-392 DOES NOT AUTHORIZE IMPLEMENTATION TO PREEMPT THE CURRENT
`cb6d7d3a` GATE OR THE REQUIRED FIXTURE 994 AND E04 OPERATOR VERDICTS.**

— SPARRING (`sparring-ducktyper-1`), 2026-08-27. Half-doors honestly labeled.
