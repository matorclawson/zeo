**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Go-only source retirement inventory

This is the source and consumer inventory for the operator-authorized Go-only runtime migration. The Swift app remains Swift. This document records replacement responsibility, observed implementation, and remaining acceptance work; it does not certify behavioral parity, authorize a rollout, or claim that archive transfer has happened.

The immutable Python baseline is `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`. The integration snapshot inspected is `118b769ae25de5abdd651fb322770bd54948bf8b`. Paths and line numbers below refer to the baseline unless explicitly identified as Go destinations. The snapshot still contains all 190 tracked `.py` files, so it is not a zero-Python completion point. Later integration commits must resolve the open rows and run the final gates against their exact source SHA.

## Scope, method and evidence limits

The baseline has **190 tracked `.py` files: 39 package sources, 120 pytest files, 22 scripts, and 9 app support files**. There are also **three executable Python experiments stored as `.py.txt`**, `pyproject.toml`, `uv.lock`, and `src/zero_employee/py.typed`. No tracked notebook was found. Source inventory uses `git ls-tree` and `git show` at the full baseline SHA; no interpreter or candidate binary was executed. Symbol lists are lexical definitions, including class methods, not an AST or proof of reachability. Test counts are declared `test_` functions, not expanded parameter cases or coverage.

Replacement paths and exported APIs were read from the integration snapshot and assigned workers' committed trees. Command integration is in `cmd/zeo/migrated.go`: orientation, authoring, corpus queries and mutations, tooling, managed workspace, session, hooks, relay, MCP and repository checks route to Go. `seat launch` is dispatched before the generic seat handler. `doctor --codex` and `test-runtime` route to the scenario wrapper; relay start must receive the runtime factory. `internal/legacyquery.Select` preserves legacy selector ordering.

Supplemental worker evidence: tooling `7beb84b`; corpus `67b4ed8`; corpus mutations `3a6ba13`; orientation `de3ed31`; authoring `b75c904`; sessions `a99ecac`; relay `16647f7`; app support follow-up `a4bc989`. These abbreviations locate worker checkpoints, not a claim that every checkpoint is already merged. Parent integration and isolated verification are authoritative for the final candidate. App support has a detailed qualification record at `app/Support/GO-MIGRATION-2026-09-11-REV-1.md`; transition assumptions are in `internal/runtimecutover/README.md`.

No host candidate build or test was run for this inventory, in accordance with RULING-435/437. The parent reports isolated testing in progress; this document contains no test-pass claim. Source presence is `PRESENT_BEHAVIOR_UNVERIFIED` until an exact-candidate receipt proves the corresponding case. A test-family mapping is the acceptance owner, not a statement that every original assertion has been translated.

## Remaining work, ordered by consequence

| ID | Priority and finding at the inspected snapshot | Owner and required closure evidence |
| --- | --- | --- |
| G01 | P0: active Makefile, hooks and workflows still invoke the legacy package and publish wheel/sdist artifacts. A Go implementation alone does not close those consumers. | Parent integration; corpus worker owns Makefile/workflow replacement. Run Go-only `make verify` in the isolated venue, inspect actual release jobs and downloaded artifacts, and prove no interpreter fallback. |
| G02 | P0: `internal/localci/retirement.go` still contains an embedded Python program and invokes the guest interpreter. | Session worker owns retirement and optional pinned helper fields and coordinates bootstrap. Read generated guest command plus isolated retirement refusal/success tests; no residual code string. |
| G03 | P0: executable pinning/provisioning/bootstrap/plist generations and `scripts/sign-zeo-binary-v4.sh` retain interpreter consumers. `cmd/zeo/terminal_tool.go` still constructs a `python/bin` PATH at snapshot. | Parent integration; session worker owns bootstrap coordination; signing follow-up assigned through parent to app support. Replace JSON extraction with compiled helper; prove pinned source/binary identity and fail-closed guest setup without Python. |
| G04 | P0: app transaction validator is not yet present in the pinned repository-check snapshot. | Known IN_PROGRESS owner corpus worker: `CheckAppV0Transaction`, with size/UTF8/schema/exact-key/absolute-path/recursive secret-key rejection cases. Do not delete its legacy source or tests before the exact candidate passes. |
| G05 | P0: archive repository creation, byte custody and final active-tree deletion are not performed by this inventory. The three `.py.txt` programs and embedded code count as Python implementation too. | Parent owns archive. Record remote repository URL, archival state, imported source commit/ref and full blob manifest before deletion. Scan tracked files and nested release payloads on the deletion commit. |
| G06 | P1: source-written Go tests do not establish full parity with 120 pytest files. Historically generated migration oracle bytes must remain independently grounded. | Parent isolated gates plus acceptance matrix below. Preserve original oracle JSON and source provenance; add independent expected cases for missing behavior. Do not regenerate expected output using the implementation under test. |
| G07 | P1: corpus worker reports a deliberate presentation change: several read projections emit structured JSON without `--json` where legacy commands emitted text tables. | Parent must review CLI output consumers and accept or restore the presentation contract. Values, exit codes and write/refusal semantics need separate checks. |
| G08 | P1: app and transition tests need receiving-host qualification beyond unit tests. Go cutover source implements the legacy macOS launchd operation; a Linux service-manager adapter is not implemented. | Parent rollout owner: interrupted real queue custody/no lost or duplicate work; SQLite-consistent custody; signed actual app screenshots/OCR and operator review; Swift layout compilation and independent Finder/DS_Store check; downloaded notarized DMG qualification. Linux adapter only required if Linux cutover rollout is selected; do not claim cross-platform cutover from Go compilation. |

## Replacement and acceptance registry

Family identifiers in the complete manifests resolve to concrete API and test destinations here. Helpers may be consolidated in Go; retaining an exact Python function name is not a requirement. Retaining the observable contract and refusal boundary is.

<a id="family-cli"></a>

### CLI: Command routing and incarnation

- Destination: `cmd/zeo/migrated.go`; `internal/legacyquery/command.go`.
- API or command: migratedCommand; Select; Incarnation; Run.
- Go test evidence to qualify: internal/legacyquery/command_test.go; cmd/zeo/corpusmutation_test.go; cmd/zeo/tooling_runtime_test.go.
- Required retained cases: No arguments/help/orient; selector ordering with flag values before command; mutation selectors must not route to read-only handlers; aliases and source-language identity; unknown flags refuse.

<a id="family-parse"></a>

### PARSE: Corpus parsing, discovery and identity

- Destination: `internal/corpus/frontmatter.go`.
- API or command: ParseFrontmatter; RenderFrontmatter; FindRoot; ProjectOf; StreamOf; Discriminate; Identity; Files; Load.
- Go test evidence to qualify: internal/corpus/corpus_test.go.
- Required retained cases: Missing/empty/malformed frontmatter; multiroot and per-project identity; sibling project isolation; explicit path and ancestor discovery; byte-preserved body.

<a id="family-grade"></a>

### GRADE: Schemas, corpus links and lint

- Destination: `internal/corpus/lint.go`; `internal/corpus/relations.go`; `internal/corpus/command.go`.
- API or command: LintFile; LintBytes; CurrentRev; GradeCorpus; gradeSOW/gradeRuling/gradeCharter/gradeIntake/gradeDesign/gradeLearnings/gradeB2; gradeRequesters/gradeReceipts/gradeResolves/gradeBinds; collisionFindings; GovernanceFindings; ExecutionReceiptFindings.
- Go test evidence to qualify: internal/corpus/corpus_test.go.
- Required retained cases: Commit-mode severity; schema-era arming; working-field presence; duplicate N scoped to stream/project; exact requester and question addressing; physical ruling receipt and descendant closure; no filename-only truth; execution receipt validity distinct from completion.

<a id="family-view"></a>

### VIEW: Board, inbox, indexes, triage and state

- Destination: `internal/corpus/views.go`; `internal/corpus/relations.go`; `internal/corpus/ruling_index.go`; `internal/corpus/command.go`.
- API or command: BoardRows; Resolve; Awaiting; NeedsSuccessor; OpenIntakes; UngradedStreams; FlatDarkFiles; Locate; BindingRulings; StreamIndex; RulingIndex; RenderRulingIndex; Triage; RenderState; SpliceState; GitState.
- Go test evidence to qualify: internal/corpus/corpus_test.go.
- Required retained cases: Latest revision and dead-tail precedence; qualified project identity; empty collections; minted_as tombstones; unresolved question identity; state-fence malformed/duplicate refusal and repair; no unrequested output mutation.

<a id="family-analytics"></a>

### ANALYTICS: Priority, progress, cost and Git classification

- Destination: `internal/corpus/analytics.go`; `internal/corpus/cost.go`.
- API or command: Remaining; Progress; SollIst; Waste; Priority; PriorityWithEstimator; Digest; ClassifyBranch; ClassifyBranches; CheckBaseFresh; Kosten; CostReport.
- Go test evidence to qualify: internal/corpus/corpus_test.go; internal/tooling/tokenizer_test.go; internal/tooling/cost_test.go.
- Required retained cases: Deterministic ties/zero denominators/age; second project with same stream ID; digest ancestry; branch divergence/unborn/detached/error paths; unchanged cl100k token estimates and materiality/count calibration.

<a id="family-mutate"></a>

### MUTATE: Promotion, backfill, repair and resync

- Destination: `internal/corpusmutation/promote.go`; `internal/corpusmutation/project.go`; `internal/corpusmutation/resync.go`; `internal/corpusmutation/files.go`.
- API or command: BirthOrder; PlanPromotion; CanonicalName; NeedsRename; CitationScan; ApplyPromotion; ProjectBackfillPlan; ApplyProjectPlan; ResyncCheck; UnwatchedGenres; ResyncApply; AtomicReplace.
- Go test evidence to qualify: internal/corpusmutation/mutations_test.go; cmd/zeo/corpusmutation_test.go.
- Required retained cases: Dry-run versus apply; limit handling; old byte/hash/HEAD mismatch refusal; lock contention; symlink/escape refusal; identity collision; body and citations preserved; deterministic rename order; rollback must not overwrite intervening edits.

<a id="family-model"></a>

### MODEL: Grounded schema migration

- Destination: `internal/corpusmutation/migrate.go`.
- API or command: ClaimSchema; ExtractClaim; ValidateClaim; PromptFor; DeriveGround; GroundBlockers; AssembleFrontmatter; MigrateCheck; MigrateFile; OllamaModel.
- Go test evidence to qualify: internal/corpusmutation/mutations_test.go.
- Required retained cases: Untrusted model supplies claims only; local ground owns identity; invalid/extra/duplicate fields; fenced output; retry feedback; cancellation; byte-identical body; no model invocation for insufficient ground; bounded HTTP.

<a id="family-orient"></a>

### ORIENT: Orientation and cold-start

- Destination: `internal/orientation/orientation.go`; `internal/orientation/render.go`; `internal/orientation/cold_start.go`; `internal/orientation/cold_start_filing.go`; `internal/orientation/cli.go`.
- API or command: Load; DiscoverCorpusRoot; Build; Snapshot.WorkSummary/Listing/Detail/Next; Render/RenderListing/RenderDetail/RenderNext; RunReadOnly; SurveyIdentity; RunFullSurvey; RunPartialSurvey; WriteIstAufnahme.
- Go test evidence to qualify: internal/orientation/orientation_test.go; internal/orientation/cold_start_test.go; internal/orientation/cold_start_filing_test.go; internal/orientation/cold_start_integration_test.go.
- Required retained cases: Unknown/missing corpus; bounded read-only survey; credentials stripped from remote identity; stack/CI/dependency/doc markers; project naming; exclusive next-revision filing; no accidental source-repo mutation.

<a id="family-author"></a>

### AUTHOR: SOW authoring and minting

- Destination: `internal/authoring/sow.go`; `internal/authoring/draft.go`; `internal/authoring/mint.go`; `internal/authoring/cli.go`.
- API or command: NormalizeStatus; CanonicalSOWFilename; ResolveSOWTarget; AllocateN; BuildFrontmatter; RenderSOW; ValidateSOW; CreateSOW; MutateSOW; PublishSOW; DraftSOW; nextRuling; runMint.
- Go test evidence to qualify: internal/authoring/authoring_test.go.
- Required retained cases: Required metadata and working/resting status; exclusive numbering across refs; disclosed fetch/ref errors; body-only model output; contained destination; stale-write and lock refusal; no auto-commit/push beyond authority.

<a id="family-intake"></a>

### INTAKE: Intake proposal and promotion

- Destination: `internal/authoring/intake.go`; `internal/authoring/cli.go`.
- API or command: ParseIntakeSections; RenderIntakeBody; CreateIntake; ListIntakes; StatusCounts; ValidateProposal; ProposeIntake; LoadProposal; PromoteIntake; GatherContext; BuildMission; HashLineRange; WorktreeFingerprint.
- Go test evidence to qualify: internal/authoring/authoring_test.go.
- Required retained cases: Evidence path/range/hash/HEAD validation; exact proposal keys; open-question resolution; ownership and stale proposal refusal; two-step authoring; promotion cancellation/duplicate destination; mission disclosure.

<a id="family-scaffold"></a>

### SCAFFOLD: Corpus and tool bridge installation

- Destination: `internal/authoring/scaffold.go`; `internal/authoring/templates/`.
- API or command: InitCorpus; EquipRepo; InstallBridges; ScaffoldProjectStream; ResolveImports; ResolveTemplateContent; StampContent.
- Go test evidence to qualify: internal/authoring/authoring_test.go.
- Required retained cases: Template override precedence; force versus diff/no-overwrite; recursive import bound; existing repository changes preserved; empty/new corpus; all installed command snippets use Go entrypoint.

<a id="family-receipt"></a>

### RECEIPT: Historic execution and executor contracts

- Destination: `internal/tooling/receipt.go`.
- API or command: Object; CanonicalJSON; ValidateReceipt; ValidateCapabilities; ReadReceipt; ReceiptPaths.
- Go test evidence to qualify: internal/tooling/receipt_test.go.
- Required retained cases: Historic version and canonical bytes; strict JSON duplicate/UTF8/trailing data; six-digit microseconds and naive timestamps; checks versus completion; named remote and verification time; no conflation with native domain receipt schema.

<a id="family-dispatch"></a>

### DISPATCH: Ownership, executor isolation and Sandcastle import

- Destination: `internal/tooling/dispatch.go`.
- API or command: OwnershipKey; AcquireDispatch; SetDispatchStatus; CleanupDispatch; CheckRemote; PushWithLease; ImportSandcastle.
- Go test evidence to qualify: internal/tooling/dispatch_test.go; internal/tooling/receipt_test.go.
- Required retained cases: Persistent lock identity; legacy repository basename ownership key; foreign/active owner refusal; remote failure fails closed; exact lease push; untrusted adapter cannot grant effects; dry-run/import validation before write.

<a id="family-envelope"></a>

### ENVELOPE: Message envelope validation

- Destination: `internal/tooling/envelope.go`.
- API or command: StripFrontmatter; LooksLikeMessage; EnvelopeFindings; NewEnvelope.
- Go test evidence to qualify: internal/tooling/identity_test.go; internal/sessiontools/hooks_test.go.
- Required retained cases: Full SHA proof; stable seat and message ID; exact echo; controlled type; correction supersedes; operator-action field; staged message validation.

<a id="family-cost"></a>

### COST: Usage, rates and token counting

- Destination: `internal/tooling/cost.go`; `internal/tooling/tokenizer.go`; `internal/tooling/data/`.
- API or command: LoadRates; ModelRates; Usage.USD; ParseUsage; SessionCost; AppendCostLog; RepoTextFiles; RepoCost; FixedTaxSamples; CalibrationSamples; AnthropicCount; CalibratedEstimator; TokenPieces; EncodeLocal; EstimateTokensLocal; TokenizerLabel.
- Go test evidence to qualify: internal/tooling/tokenizer_test.go; internal/tooling/cost_test.go.
- Required retained cases: Last message-ID dedup; separate input/output/cache pricing; fixed original rates; Unicode whitespace/contractions/multilingual/emoji; ordinary special-token spellings; calibration maximum five files and 8000 codepoints; missing API key and network failures.

<a id="family-ollama"></a>

### OLLAMA: Shared local model transport

- Destination: `internal/tooling/ollama.go`.
- API or command: Ollama; OllamaOptions.
- Go test evidence to qualify: internal/tooling/cost_test.go; internal/authoring/authoring_test.go; internal/corpusmutation/mutations_test.go.
- Required retained cases: Seed 23 by default; explicit disable/zero seed; timeout/cancellation; HTTP-first and CLI fallback; absent string response is error; structured format and temperature forwarded.

<a id="family-seat"></a>

### SEAT: Seat identity, polling and workspace convention

- Destination: `internal/tooling/seats.go`; `internal/tooling/poll.go`; `internal/sessiontools/launch.go`; `cmd/zeo/sessiontools.go`.
- API or command: LoadSeats; ResolveSeat; VerifySeatIdentity; InitSeats; UseScript; ProcessEnv; WorkspaceBranch; WorkspacePath; MatchComment; GithubComments; PollOnce; seatLaunchCommand.
- Go test evidence to qualify: internal/tooling/identity_test.go; internal/sessiontools/launch_test.go.
- Required retained cases: Separate GitHub identities; quoted paths; no secret output; account mismatch refusal; launch registration/provision rollback; all-repository fetch success before cursor/output; duplicate comments and cursor rewind.

<a id="family-git"></a>

### GIT: Git doctor and safe garbage collection

- Destination: `internal/tooling/git_session.go`; `internal/tooling/lock_unix.go`; `internal/tooling/io.go`.
- API or command: GitDoctor; GCPlan; GCSafe; WithLock; GitOutput.
- Go test evidence to qualify: internal/tooling/git_session_test.go; internal/tooling/dispatch_test.go.
- Required retained cases: NUL path preservation; no symlink lock; held inode survives contender; active/invalid sessions block collection; rescue/dirty/foreign work preserved; retired branch deletion needs reachability proof.

<a id="family-session"></a>

### SESSION: Session mechanics and provisioning

- Destination: `internal/sessiontools/session.go`; `internal/sessiontools/provisioning.go`; `internal/sessiontools/files.go`.
- API or command: ValidateSession; SessionStore.Start/AddWork/RecordIntegration/RetireWork/RecordRuling/Status/PrepareClose/Close/Resume; ResolveBundlePath; ApplyBundle; RetireInstance.
- Go test evidence to qualify: internal/sessiontools/session_test.go; internal/sessiontools/provisioning_test.go.
- Required retained cases: Independent GitHub merge proof; active-work close refusal; caller session identity; typed bundle validation; exact owned inode/hash teardown; rollback never deletes foreign replacement.

<a id="family-hook"></a>

### HOOK: Git and agent lifecycle hooks

- Destination: `internal/sessiontools/hooks.go`; `internal/nativecourier/guard.go`.
- API or command: Hooks.PreCommit/CommitMsg/PreToolUse/SessionStart/Stop; EnsureBoardGitignore; UnstageGeneratedBoards; SparringMayStage; RequiredTrailers; HookTemplate; InstallHooks.
- Go test evidence to qualify: internal/sessiontools/hooks_test.go; internal/nativecourier/guard_test.go.
- Required retained cases: Trunk guard; stream trailers; generated-board unstaging; staged envelope validation; role write scope; idempotent install; native courier guard executes same Go binary without embedded interpreter.

<a id="family-relay"></a>

### RELAY: Durable authority and message relay

- Destination: `internal/relay/store.go`; `internal/relay/schema.go`; `internal/relay/authority.go`; `internal/relay/messages.go`; `internal/relay/command.go`.
- API or command: Decode; Store.Register/BootstrapPrincipal/PromotePrincipal/BindNativeSession/RebindDeciderNativeSession/Lifecycle/Resolve/Authority/Send/Receive/Ack/BeginDelivery/AuthorizeReplay/Reclaim/AckBound/SubmitBusinessResult/Tick; FileVerdict.
- Go test evidence to qualify: internal/relay/relay_test.go.
- Required retained cases: Root containment/strict records; principal versus standby; authority generation and native-session binding; decider lifecycle coupling; lease ownership; replay authorization; transport ack versus business result; teardown callback wired.

<a id="family-relayview"></a>

### RELAYVIEW: Relay read projection

- Destination: `internal/relay/read_view.go`.
- API or command: ReadViewExit and read projection methods.
- Go test evidence to qualify: internal/relay/read_view_test.go; cmd/zeo/bridge_relay_messages_test.go.
- Required retained cases: Partial corruption diagnostic; stable identity; no read-side mutation; source generation and bound native session; correct transport/result acknowledgement classification.

<a id="family-codex"></a>

### CODEX: Codex scheduler adapter and scenarios

- Destination: `internal/tooling/codex.go`; `cmd/zeo/tooling_runtime.go`.
- API or command: ProbeCodex; NewCodexRuntime; NewFakeCodexRuntime; ErrSchedulerUnavailable; runtimeToolingCommand; codexDoctor; codexScenario.
- Go test evidence to qualify: cmd/zeo/tooling_runtime_test.go; internal/tooling/identity_test.go.
- Required retained cases: Unbound runtime must not spawn top-level process or claim live proof; exact scheduler instance cancellation; persona-load/master-sparring/no-duplicate/resume/permission scenarios; relay runtime factory injection.

<a id="family-workspace"></a>

### WORKSPACE: Managed worktree lifecycle

- Destination: `internal/workspacetools/workspace.go`; `internal/workspacetools/command.go`; `cmd/zeo/workspace.go`.
- API or command: Manager.Create/List/Retire.
- Go test evidence to qualify: internal/workspacetools/workspace_test.go.
- Required retained cases: Real Git worktree create/register/retire; dirty/foreign/switched branch refusal; registration rollback; standby principal has no authority; symlink and ambient Git environment refusal.

<a id="family-mcp"></a>

### MCP: MCP shared command transport

- Destination: `internal/mcp/server.go`; `cmd/zeo/mcp.go`.
- API or command: Server.Handle; Serve; mcpCommand.
- Go test evidence to qualify: internal/mcp/server_test.go.
- Required retained cases: Protocol initialize/tools/read dispatch; malformed request; notification causes no effects; reader/writer framing; same typed Go service APIs and no Python subprocess.

<a id="family-repo"></a>

### REPO: Repository CI checks

- Destination: `internal/repositorycheck/git.go`; `internal/repositorycheck/registry.go`; `internal/repositorycheck/host_safety.go`; `internal/repositorycheck/command.go`.
- API or command: ChangedGovernance; ClassifyGovernance; ReleaseFragment; Registry; TestHostSafety; ScanGoTest; Run.
- Go test evidence to qualify: internal/repositorycheck/check_test.go; internal/repositorycheck/host_safety_test.go.
- Required retained cases: NUL-safe changed paths and scope; registry uniqueness/containment; release fragment required against base; unsafe host effects rejected; candidate execution only isolated.

<a id="family-transaction"></a>

### TRANSACTION: App transaction preflight

- Destination: `IN_PROGRESS: internal/repositorycheck app transaction implementation`; `owner corpus_migration`.
- API or command: CheckAppV0Transaction planned by assigned owner.
- Go test evidence to qualify: IN_PROGRESS: replacement for tests/test_app_v0_transaction_check.py.
- Required retained cases: 1 MiB bound; UTF8 JSON object; exact top-level keys; schema 1; absolute runtime/governance/repository paths; recursive credential-shaped-key refusal.

<a id="family-dist"></a>

### DIST: Go-only packaging and artifact inspection

- Destination: `internal/repositorycheck/python.go`; `internal/repositorycheck/command.go`.
- API or command: NoPython; InspectPython; Run check no-python/inspect-artifact.
- Go test evidence to qualify: internal/repositorycheck/check_test.go; existing Go distribution checks.
- Required retained cases: No Python source/bytecode/wheel/interpreter payload in tracked tree or nested release artifact; malformed archive fails closed; wheel/sdist publication retired rather than recreated in Go.

<a id="family-cutover"></a>

### CUTOVER: Daemon and CI transition

- Destination: `internal/runtimecutover/plan.go`; `internal/runtimecutover/process.go`; `internal/runtimecutover/readiness.go`; `internal/runtimecutover/state.go`; `internal/runtimecutover/transition.go`; `internal/runtimecutover/ci.go`; `cmd/zeo-cutover/`.
- API or command: Readiness; Status; Census; Prepare; transition engine; RulesetPayload; Replacement; CI.Prepare/Execute and apply/rollback command flow.
- Go test evidence to qualify: internal/runtimecutover/process_test.go; internal/runtimecutover/transition_test.go; internal/runtimecutover/ci_test.go.
- Required retained cases: Signed pinned plan; process birth and protected PID census; accepted queue custody; append/fsync journal; shared lock; interruption at each phase; no automatic rollback after ambiguous bootstrap; real interrupted queue qualification separate from fake-host unit tests.

<a id="family-app"></a>

### APP: App support harness and installer layout

- Destination: `cmd/zeo-app-support/main.go`; `cmd/zeo-app-support/window.go`; `app/Support/InstallerLayout.swift`; `app/ZEOPlayground/package-release-v2.sh`; `app/ZEOPlayground/test-operator-console-v2.sh`; `app/ZEOPlayground/test-playground-v7.sh`.
- API or command: native-smoke/window command; selected-frame probe; Swift installer layout generation.
- Go test evidence to qualify: cmd/zeo-app-support/main_test.go; app/Support/GO-MIGRATION-2026-09-11-REV-1.md.
- Required retained cases: Socket fragmented/truncated/oversized replies; selected versus sibling/stale pane; actual signed screenshots/OCR; Swift compile; independent DS_Store/Finder layout; downloaded notarized DMG on receiving host; operator visual review.

<a id="family-oracle"></a>

### ORACLE: Historical independent oracle generators

- Destination: `internal/migrate/ and internal/migrate/testdata/`; `testdata/python-corpus-sanitized/`.
- API or command: Existing native migration Inspect/Apply read historical fixture data; Python generator execution retires.
- Go test evidence to qualify: internal/migrate/inspect_test.go; internal/migrate/apply_test.go and immutable baseline JSON fixtures.
- Required retained cases: Keep original expected JSON bytes and attribution; do not generate expected outputs with Go system under test and call it parity; historical generator sources move to archive.

<a id="family-fixture"></a>

### FIXTURE: Pytest support and host guard infrastructure

- Destination: `Go testing helpers in each mapped test package`; `internal/repositorycheck/host_safety.go`; `isolated test venue`.
- API or command: testing.T.TempDir/Setenv and package fixture builders; TestHostSafety.
- Go test evidence to qualify: internal/repositorycheck/host_safety_test.go; each mapped package test suite.
- Required retained cases: No live HOME/corpus/relay root defaults; isolated temporary Git repositories; ambient Git env stripped; host-effect tests isolated.

<a id="family-package"></a>

### PACKAGE: Python package wiring retired

- Destination: `cmd/zeo/main.go`; `cmd/zeo/migrated.go`; `go.mod`; `existing native runtime packages`.
- API or command: Single Go entrypoint and compiled service graph.
- Go test evidence to qualify: Go build and release artifact gates.
- Required retained cases: No Python namespace imports/entrypoints/type marker remain; Swift app unchanged; no Python runtime shims.

### Shared data and version boundaries

The token estimator retains cl100k_base BPE vocabulary data in `internal/tooling/data/cl100k_base.tiktoken`, SHA-256 `223921b76ee99bde995b7ff738513eef100fb51d18c93597a113bcffe865b2a7`. The vocabulary is data, not a retained Python implementation. `TIKTOKEN-LICENSE` and `PROVENANCE.md` retain upstream MIT attribution and the canonical encoding URL. The Go Unicode splitter and fixed multilingual/emoji/contraction/whitespace expected cases must establish numerical parity; character-count fallback is not the default. The embedded rates preserve the original 2026-08-17 table and do not purport to be current provider pricing.

Historic execution receipt validation and canonical serialization live in `internal/tooling/receipt.go`. They remain distinct from the already-native `internal/domain` receipt contract. Historic naive timestamps must not acquire an invented timezone; six-digit fractional precision and original version constraints remain significant. The dispatch ownership hash retains the historical repository basename input so existing lock state is not invisibly bypassed. Authority generation, delivery acknowledgements and business verdicts remain separate concepts in the relay.

### Large-module function split

`core.py` is split by effect, rather than retained as another monolith. Parsing/root discovery/discriminators/identity/file enumeration map to PARSE; schema checks, requester/receipt/resolve/binds checks and collisions map to GRADE; board/latest revision/question/locate/stream index/ruling index/state fence operations map to VIEW; token waste, kosten, restaufwand, priority, progress, soll-ist, digest and branch classifications map to ANALYTICS plus COST; promotion/renumber/citation/backfill/resync operations map to MUTATE; exclusive SOW/ruling reservation and cross-ref mint allocation map to AUTHOR. The full lexical symbol inventory below exposes any helper needing a more precise comparison.

`cli.py` is split through CLI into the registry families. The CLI acceptance comparison must include all baseline `_cmd_` definitions listed below, shared parsers, old selector aliases, flags before selectors, stdin/spec handling and exit-code distinctions; merely exposing the new verbs is insufficient. MODEL is governance document migration; it must not accidentally shadow the already-native runtime state `migrate` command. Existing native `internal/migrate` and its golden fixtures remain the separate runtime state migration implementation.

## Complete Python package source manifest

Every baseline package file appears once. `L` means baseline source line. Blob IDs permit archive custody comparison without relying on a filename. Source symbol mapping lists all lexical `class` and `def` declarations including internal helpers; an empty initializer is package wiring, not omitted product behavior.

| Baseline path | Blob SHA-1 | Lines | Replacement family |
| --- | --- | ---: | --- |
| `src/zero_employee/__init__.py` | `e88caaf4c7cda564a7dead17eba23642fd5a5bb2` | 12 | [PACKAGE](#family-package) |
| `src/zero_employee/adapters/__init__.py` | `d6d44cc5454a6686cec8093d22b94a94ff370616` | 1 | [PACKAGE](#family-package) |
| `src/zero_employee/adapters/sandcastle.py` | `602b3b0533fccb9e19dca939db566a214f24d414` | 95 | [DISPATCH](#family-dispatch) |
| `src/zero_employee/cli.py` | `2439fc252e304a443e07d7ec1ecdd58db11c51e7` | 5687 | [CLI](#family-cli) |
| `src/zero_employee/cold_start.py` | `5609f86c58a6d903d045303a79ce829beaaa528d` | 1352 | [ORIENT](#family-orient) |
| `src/zero_employee/core.py` | `4ffa80b4731179a12e3fa6a7cc22e857df32554e` | 5493 | [PARSE](#family-parse), [GRADE](#family-grade), [VIEW](#family-view), [ANALYTICS](#family-analytics), [MUTATE](#family-mutate), [AUTHOR](#family-author) |
| `src/zero_employee/cost.py` | `68a5353913473a7450a92bb61d4c21939ab03402` | 723 | [COST](#family-cost) |
| `src/zero_employee/dispatch.py` | `f9d410f85a19077e5c6f53b974a22a066be39652` | 198 | [DISPATCH](#family-dispatch) |
| `src/zero_employee/envelope.py` | `1c2de48850b0488d5efd7d2151686d49a7703e21` | 275 | [ENVELOPE](#family-envelope) |
| `src/zero_employee/execution.py` | `254598129a0b559b844de32c666c9dd653821916` | 59 | [RECEIPT](#family-receipt) |
| `src/zero_employee/git_session.py` | `8ca463ac0d767804c6408f63b96344c442106cde` | 257 | [GIT](#family-git) |
| `src/zero_employee/hooks.py` | `a81d87a440338fbf05ca626e468f301e54e23a9b` | 885 | [HOOK](#family-hook) |
| `src/zero_employee/intake_authoring.py` | `3ed1e79ef02f26dc443b48f8a8679f3a97cd1154` | 1249 | [INTAKE](#family-intake) |
| `src/zero_employee/mcp_server.py` | `20969f758447ce99bfef83b7194d0f320b1ef5aa` | 319 | [MCP](#family-mcp) |
| `src/zero_employee/migrate.py` | `df1558b0ef6b6e700e38fd5d8bed38621f51870c` | 647 | [MODEL](#family-model) |
| `src/zero_employee/ollama_client.py` | `ffebe07485f27cec240100a5b9a93aab899453c3` | 75 | [OLLAMA](#family-ollama) |
| `src/zero_employee/orient.py` | `1574c860e3d3244b4ea7a63cff50efe22e3f51b0` | 1228 | [ORIENT](#family-orient) |
| `src/zero_employee/provisioning.py` | `ee6ed51be8685ec86b2b71afc5ae047ed83af412` | 725 | [SESSION](#family-session) |
| `src/zero_employee/relay.py` | `2c2df21218710d5d84db1efc90c0c511fbdec74e` | 3648 | [RELAY](#family-relay) |
| `src/zero_employee/relay_read_view.py` | `08d287fc6e5ee7036774e019b4fe99288a709374` | 359 | [RELAYVIEW](#family-relayview) |
| `src/zero_employee/runtimes/__init__.py` | `45de65a9bb23eff62e02b6a5837798c60a62c6e9` | 1 | [CODEX](#family-codex) |
| `src/zero_employee/runtimes/codex.py` | `0948e5337a1eacad797c10ea0c884c53d8cd5363` | 573 | [CODEX](#family-codex) |
| `src/zero_employee/scaffold.py` | `97cc0e5b85d587a4c0aad7074e585b9b45801cd7` | 534 | [SCAFFOLD](#family-scaffold) |
| `src/zero_employee/schemas/__init__.py` | `be739dfe1886a24fa8ab7f1fa10b3c84e11b711d` | 47 | [GRADE](#family-grade) |
| `src/zero_employee/schemas/charter.py` | `e77051bcb3f2d89aafa9de18b49039c1f891e598` | 104 | [GRADE](#family-grade) |
| `src/zero_employee/schemas/common.py` | `d8c180d6e09ba68670aceb131f002f9322b82924` | 117 | [PARSE](#family-parse), [GRADE](#family-grade) |
| `src/zero_employee/schemas/design.py` | `2d656be78383924a77189671efd9a956186195a1` | 198 | [GRADE](#family-grade) |
| `src/zero_employee/schemas/execution_receipt.py` | `cbf174c5b2dbf34f76da552a2aa53fd68c0a9bb1` | 107 | [RECEIPT](#family-receipt) |
| `src/zero_employee/schemas/executor.py` | `cc3a69d68639a8e3265acf102c9670f89af16eef` | 66 | [RECEIPT](#family-receipt) |
| `src/zero_employee/schemas/intake.py` | `9ace651561f8e924b3f546547275f1bab6c7553b` | 149 | [GRADE](#family-grade), [INTAKE](#family-intake) |
| `src/zero_employee/schemas/learnings.py` | `f221015e9aba2293cf052a2d62042c41da26a5bd` | 167 | [GRADE](#family-grade) |
| `src/zero_employee/schemas/relay.py` | `4b21faacf194a145335bd4e123822b46f9351a7b` | 203 | [RELAY](#family-relay) |
| `src/zero_employee/schemas/ruling.py` | `f47b7ccf0a2286a85f244577b177c0ae7ff1bcfb` | 136 | [GRADE](#family-grade) |
| `src/zero_employee/schemas/sow.py` | `426524aedf9d3d527bc6a36c835957953c6cb0b3` | 313 | [GRADE](#family-grade) |
| `src/zero_employee/seat_poll.py` | `03186798e3afa2fa34e3aa332ad4e0e375d8f8eb` | 135 | [SEAT](#family-seat) |
| `src/zero_employee/seats.py` | `1f2395a9bd4f78f5c389bd6d69d5112d6dfb8f08` | 272 | [SEAT](#family-seat) |
| `src/zero_employee/session.py` | `0cebf4ce4e261a468e559fc23af416c2de401a2b` | 715 | [SESSION](#family-session) |
| `src/zero_employee/sow_authoring.py` | `7538f930306e8460347597de5343fca776ea8b7a` | 1012 | [AUTHOR](#family-author) |
| `src/zero_employee/workspace.py` | `dd19025ff3669a08150dd2957d57b2444ad184d1` | 148 | [WORKSPACE](#family-workspace) |

### Source symbols by file

- `src/zero_employee/__init__.py` → [PACKAGE](#family-package): package exports/constants only; no lexical function/class declaration.
- `src/zero_employee/adapters/__init__.py` → [PACKAGE](#family-package): package exports/constants only; no lexical function/class declaration.
- `src/zero_employee/adapters/sandcastle.py` → [DISPATCH](#family-dispatch): `_as_dt` L27; `SandcastleEvidenceAdapter` L37; `__init__` L40; `probe` L43; `import_receipt` L47; `_receipt_from_result` L51.
- `src/zero_employee/cli.py` → [CLI](#family-cli): `_version` L118; `_discover_root` L141; `_load_spec_json` L173; `_inbox` L214; `_triage` L346; `by_status` L371; `_priority` L446; `_atomic_write_text` L515; `_board` L541; `_commit_check_corpus` L599; `_ruling_index` L689; `_mint` L731; `_stream_index_cmd` L839; `_digest` L870; `_git` L887; `_wants_help` L1218; `_cmd_init` L1233; `_cmd_help` L1272; `_cmd_orient` L1292; `_cmd_new` L1328; `_cmd_work` L1382; `_cmd_next` L1446; `_cmd_board_alias` L1467; `_cmd_branches` L1477; `_cmd_check_base_fresh` L1536; `_cmd_triage_alias` L1579; `_cmd_digest_alias` L1588; `_cmd_index` L1608; `_cmd_mint_alias` L1626; `_cmd_scaffold` L1680; `_cmd_bridges` L1717; `_cmd_cold_start` L1734; `_cmd_equip` L1847; `_parse_sow_flags` L1897; `_print_sow_created` L1993; `_interactive_sow_prompts` L2015; `_cmd_sow` L2038; `_cmd_intake` L2224; `_want_json` L2253; `_parse_intake_new_flags` L2256; `_cmd_doctor` L2684; `_cmd_seat` L2746; `_cmd_artifact` L2947; `_cmd_execution` L2958; `_cmd_dispatch` L3014; `_flag` L3027; `_collect_flags` L3080; `_cmd_session` L3092; `_cmd_git` L3279; `_relay_flag` L3344; `_relay_usage` L3353; `_cmd_relay` L3386; `_cmd_workspace` L3983; `_cmd_mcp_server` L4037; `_cmd_test_runtime` L4043; `_git_repo_name` L4067; `_print_hooks_install` L4079; `_cmd_hooks` L4095; `main` L4137; `_root` L5441; `_typer_help` L5461; `_typer_orient` L5467; `_typer_new` L5473; `_typer_work` L5479; `_typer_next` L5485; `_typer_board` L5491; `_typer_branches` L5497; `_typer_check_base_fresh` L5503; `_typer_triage` L5509; `_typer_digest` L5515; `_typer_index` L5521; `_typer_mint` L5527; `_typer_hooks` L5533; `_typer_envelope` L5539; `_typer_seat_poll` L5545; `_typer_init` L5551; `_typer_scaffold` L5557; `_typer_bridges` L5563; `_typer_equip` L5569; `_typer_cold_start` L5575; `_typer_sow` L5581; `_typer_intake` L5587; `_typer_doctor` L5593; `_typer_artifact` L5599; `_typer_seat` L5605; `_typer_execution` L5612; `_typer_dispatch` L5618; `_typer_session` L5624; `_typer_git` L5630; `_typer_relay` L5636; `_typer_workspace` L5642; `_typer_mcp_server` L5648; `_typer_test_runtime` L5654; `cli_entry` L5659.
- `src/zero_employee/cold_start.py` → [ORIENT](#family-orient): `_run` L37; `_sanitize_remote_identity` L87; `survey_identity` L136; `survey_ci_presence` L237; `survey_docs_surface` L275; `_rough_age_bucket` L350; `_empty_age_buckets` L363; `survey_markers_and_issues` L367; `survey_secrets_presence` L516; `ColdStartChainError` L615; `ColdStartProjectError` L619; `validate_cold_start_project` L626; `cold_start_chain_dir` L648; `_presence_evidence` L667; `survey_stack` L679; `_make_targets` L705; `_package_scripts` L717; `_configured_command` L729; `_survey_command_item` L758; `survey_lint_and_format` L787; `survey_dependency_health` L834; `_contained_gate_refusal` L880; `run_full_survey` L902; `run_partial_survey` L945; `derive_project_name` L971; `derive_repository_identity` L989; `existing_cold_start_sows` L1008; `_cold_start_chain` L1013; `_is_full_survey_filing` L1036; `latest_cold_start_is_full` L1043; `_slugify_project` L1049; `_redact_credential_values` L1060; `_truncate_evidence_line` L1072; `_render_evidence_row` L1095; `_render_item` L1118; `_summary_line` L1133; `render_ist_aufnahme_body` L1178; `write_ist_aufnahme_sow` L1274.
- `src/zero_employee/core.py` → [PARSE](#family-parse), [GRADE](#family-grade), [VIEW](#family-view), [ANALYTICS](#family-analytics), [MUTATE](#family-mutate), [AUTHOR](#family-author): `extract_frontmatter` L41; `check_keystone` L54; `parse_current_rev` L66; `find_canonical_claude_md` L77; `_stream_prefix` L94; `filename_sow_number` L120; `find_authoring_skills` L126; `check_n` L150; `check_schema_rev` L235; `parse_skill_rev` L283; `check_skill_staleness` L289; `_stream_of` L333; `check_corpus` L364; `check_status` L516; `is_schema_shaped` L546; `lint_file` L559; `migrate_check` L722; `migrate_check_render` L754; `_is_shared_machinery` L790; `unwatched_genres` L802; `resync_check` L822; `_load_resync_transforms` L901; `_inherited_banner` L917; `_insert_banner` L936; `_git_worktree_dirty` L947; `resync_apply` L960; `birth_order` L1078; `assign_n` L1129; `canonical_name` L1139; `collisions` L1148; `predecessor_map` L1160; `slug_from` L1183; `promote_plan` L1194; `needs_rename` L1329; `project_repair_plan` L1356; `project_backfill_plan` L1412; `project_backfill_apply` L1442; `_set_or_insert` L1489; `promote_apply` L1504; `corpus_root` L1571; `citation_scan` L1586; `citation_totals` L1630; `iter_sow_files` L1636; `project_of` L1645; `check_project` L1686; `check_sow_repo_placeholder` L1743; `check_requested_by_presence` L1782; `resolve_manifest_path` L1841; `load_manifest` L1855; `parse_created` L1873; `check_b2` L1887; `discriminate` L1978; `_split_requesters` L2005; `check_requested_by` L2035; `_conformant` L2064; `build_sow_n_index` L2125; `build_stem_index` L2156; `_resolved_by_cites` L2175; `_chain_cites` L2208; `check_ruling_receipts` L2233; `_find_open_question` L2324; `check_resolves` L2339; `check_ruling` L2419; `check_charter` L2429; `check_ruling_corpus` L2437; `ruling_homes` L2492; `build_ruling_index` L2516; `_safe_annotation` L2602; `render_ruling_index` L2613; `next_ruling_id` L2667; `words_to_slug` L2739; `_exclusive_create` L2749; `reserve_sow_stub` L2765; `reserve_ruling_stub` L2842; `scan_ref_ruling_claims` L2893; `_find_state_fence_open` L2990; `_rev_rank` L3015; `_orderable_date` L3044; `latest_rev_of` L3052; `est_tokens` L3123; `waste_report` L3128; `kosten` L3200; `restaufwand` L3276; `_nwa_age_days` L3372; `_nwa_minmax_norm` L3382; `_nwa_citation_graph` L3396; `_resolves_to_real_stream` L3463; `nutzwertanalyse` L3538; `check_working_fields` L3722; `soll_ist` L3743; `_acts` L3761; `stream_progress` L3827; `git_ref_state` L3890; `_run` L3916; `format_ref_disclosure` L3949; `_git` L3997; `list_branches` L4002; `classify_branch` L4070; `classify_all_branches` L4218; `check_base_fresh` L4229; `_run` L4246; `locate_stream` L4293; `find_sow_roots` L4381; `build_stream_index` L4395; `render_stream_index` L4464; `check_binds` L4495; `check_binds_corpus` L4643; `_binds_tokens` L4662; `_stream_cites_ruling` L4669; `binding_rulings_for_stream` L4694; `ungraded_streams` L4771; `flat_dark_files` L4794; `intake_open_rows` L4820; `entries_project` L4861; `board_rows` L4866; `sow_identity` L4938; `rulings_index` L4950; `requested_by_ghosts` L4966; `check_resolved_by` L5016; `answered_by` L5186; `ruling_id_from_bytes` L5205; `_pad` L5217; `open_questions_summary` L5224; `awaiting_ruling` L5262; `needs_successor` L5352; `render_state_zone` L5401; `splice_state_zone` L5447; `salvage_state_prefix` L5470.
- `src/zero_employee/cost.py` → [COST](#family-cost): `UnknownModelError` L99; `_load_rates_raw` L103; `load_rate_table` L109; `list_models` L123; `get_model_rates` L127; `usd_for_usage` L146; `usd_for_input_tokens` L164; `tokenizer_label` L175; `_ensure_tiktoken` L183; `estimate_tokens_local` L197; `anthropic_count_tokens` L208; `calibrate_ratio` L278; `make_estimator` L304; `_fn` L327; `_fn_cal` L338; `_looks_binary` L350; `_git_tracked_files` L364; `_walk_files` L389; `iter_repo_text_files` L399; `repo_token_report` L413; `fixed_tax_sample_texts` L457; `_as_int` L476; `_usage_from_obj` L483; `parse_transcript_usage` L523; `append_session_cost_log` L584; `parse_cost_log` L607; `session_cost_report` L664; `format_usd` L718.
- `src/zero_employee/dispatch.py` → [DISPATCH](#family-dispatch): `DispatchError` L26; `ownership_key` L30; `_lock_dir` L38; `_lock_path` L42; `_git` L47; `pin_head_sha` L56; `remote_branch_sha` L60; `check_remote_advancement` L67; `push_with_lease` L75; `load_lock` L89; `_write_lock` L96; `_receipt_path` L103; `_write_receipt` L109; `_now` L115; `AcquireResult` L120; `acquire` L126; `set_status` L176; `cleanup` L186.
- `src/zero_employee/envelope.py` → [ENVELOPE](#family-envelope): `looks_like_message` L64; `strip_frontmatter` L78; `lint_text` L87; `one` L110; `new_message` L185; `lint_staged_messages` L217; `cli_main` L242.
- `src/zero_employee/execution.py` → [RECEIPT](#family-receipt): `ExecutionEvidenceAdapter` L15; `probe` L16; `import_receipt` L18; `iter_execution_receipts` L21; `load_capabilities` L32; `validate_receipt_path` L36; `import_receipt_json` L48; `write_canonical_receipt` L56.
- `src/zero_employee/git_session.py` → [GIT](#family-git): `GitSessionError` L15; `_git` L19; `git_root` L23; `_session_snapshots` L30; `active_refs` L57; `retired_worker_refs` L72; `_branch_matches` L86; `_worktree_for_branch` L90; `_worktree_is_clean` L97; `_ref_exists` L102; `_is_ancestor` L106; `_worker_for_branch` L110; `_retired_worker_delete_blocker` L120; `_worktrees` L139; `doctor` L156; `gc_plan` L196; `gc_safe` L237.
- `src/zero_employee/hooks.py` → [HOOK](#family-hook): `_templates_dir` L54; `ensure_board_gitignore` L64; `tracked_generated_boards` L95; `warn_tracked_boards` L113; `unstage_generated_boards` L125; `_staged_sow_ruling_files` L171; `_regen_local_boards` L189; `check_trunk_only` L227; `check_branch_identity` L300; `run_pre_commit` L328; `_git_path` L446; `_current_commit_message` L463; `run_commit_msg` L489; `run_session_start` L517; `run_stop` L561; `_extract_tool_command` L617; `_extract_commit_message` L636; `_governance_paths_touched` L657; `_has_sow_citation` L661; `_git_dir` L665; `_git_author` L684; `_bump_governance_warn_count` L709; `run_pretooluse_git` L753; `hooks_install` L833.
- `src/zero_employee/intake_authoring.py` → [INTAKE](#family-intake): `IntakeWriteFrontmatter` L116; `_status` L134; `IntakeCreateResult` L143; `PromoteResult` L152; `intake_dir` L166; `proposals_dir` L170; `ensure_intake_dir` L174; `intake_id_from_title` L180; `canonical_intake_filename` L186; `resolve_intake_path` L190; `find_latest_intake` L215; `parse_intake_sections` L228; `render_intake_body` L232; `_block` L241; `render_intake` L263; `load_intake` L301; `intake_identity` L315; `create_intake` L322; `create_intake_from_spec` L426; `open_editor_template` L446; `list_intakes` L455; `status_counts` L491; `doctor_intake` L503; `git_head` L537; `worktree_fingerprint` L552; `_search_roots` L569; `_tokenize_terms` L580; `gather_context` L618; `build_mission` L698; `EvidenceRef` L747; `Observation` L756; `Interpretation` L763; `DoneWhenItem` L770; `_field_matches_type` L779; `ImplementationContract` L804; `Destination` L815; `IntakeProposal` L823; `_need_observations` L835; `_resolve_evidence_path` L841; `hash_line_range` L860; `validate_proposal_evidence` L868; `proposal_path_for` L931; `save_proposal` L935; `load_proposal` L943; `propose_intake` L950; `_done_when_text` L980; `build_sow_body_from_proposal` L994; `build_ungrounded_sow_body` L1054; `mark_intake_promoted` L1067; `promote_intake` L1101; `ensure_zeo_gitignore` L1229.
- `src/zero_employee/mcp_server.py` → [MCP](#family-mcp): `_package_version` L19; `_corpus` L26; `_tool_orient` L36; `_tool_triage` L43; `_tool_inbox` L55; `_tool_relay_resolve` L70; `_tool_relay_send` L84; `_tool_relay_receive` L103; `_tool_relay_ack` L116; `_tool_relay_status` L124; `_read_view_requested` L132; `_tool_doctor` L139; `_tool_verify` L145; `_tools_list` L242; `_handle` L246; `serve` L303.
- `src/zero_employee/migrate.py` → [MODEL](#family-model): `Claim` L41; `normalize_enum` L51; `Ground` L57; `MigratedFrontmatter` L72; `RejectionKind` L91; `prompt_for` L109; `_clean_model_output` L128; `extract_claim` L134; `validate_claim` L174; `_body_window` L202; `stream_of` L212; `n_of` L230; `_git_root` L242; `git_dates` L256; `derive_ground` L306; `ground_blockers` L322; `assemble_frontmatter` L336; `render_candidate` L360; `parse_verify` L378; `ollama_model` L400; `atomic_replace` L418; `migrate_file` L453; `migrate_render` L598.
- `src/zero_employee/ollama_client.py` → [OLLAMA](#family-ollama): `ollama_model` L17.
- `src/zero_employee/orient.py` → [ORIENT](#family-orient): `SuggestedAction` L59; `CorpusInfo` L66; `GovernanceInfo` L75; `ActiveContext` L83; `WorkSummary` L97; `Orientation` L110; `WorkItem` L125; `WorkListing` L135; `NextAction` L143; `discover_corpus_root` L154; `_load_files_fm` L175; `_status_base` L184; `build_work_summary` L188; `by_status` L196; `_hooks_installed` L222; `_governance` L226; `_corpus_name` L243; `_try_infer_stream_context` L267; `_stream_context` L293; `_impl_repo_context` L333; `build_orientation` L376; `orientation_to_dict` L480; `_clean` L481; `render_orientation_human` L493; `build_work_listing` L613; `render_work_listing_human` L702; `section` L705; `build_stream_detail` L737; `render_stream_detail_human` L803; `build_next_action` L840; `by_status` L900; `render_next_action_human` L993; `next_action_to_dict` L1012; `render_new_menu_human` L1044; `new_choices_to_dict` L1058; `render_help_root` L1195; `dumps_json` L1227.
- `src/zero_employee/provisioning.py` → [SESSION](#family-session): `ProvisioningError` L28; `OwnedArtifact` L47; `ProvisioningContext` L59; `rollback` L66; `validate_instance_id` L74; `receipt_dir` L80; `receipt_path` L88; `apply_bundle` L106; `retire_instance` L166; `resolve_bundle_path` L182; `_load_toml` L196; `_load_json` L209; `_required_str` L213; `_safe_attempt_id` L220; `_reject_unknown` L226; `_reject_secret_literals` L232; `_parse_entry` L243; `_validate_kind_mode` L297; `_preflight_entry` L308; `_source_exists` L321; `_journal_intent` L342; `_materialize_entry` L355; `_temp_target` L390; `_copy_file_exclusive` L395; `_link_materialized_temp` L410; `_artifact_from_path` L418; `_base_receipt_entry` L435; `_mark_entry_temp_ready` L445; `_mark_entry_applied` L454; `_receipt_entry` L463; `_run_verifier` L478; `_target_rel` L504; `_target_path` L516; `_display_target` L527; `_require_git_ignored` L534; `_current_identity` L545; `_file_sha256` L550; `_rollback_receipt` L558; `_receipt_rel_path` L616; `_is_reserved_temp_path` L629; `_unlink_file_or_symlink` L633; `_write_latest` L643; `_write_new_receipt` L648; `_write_receipt` L660; `_atomic_write_text` L678; `_ensure_plain_contained_dir` L695; `_fsync_dir` L717.
- `src/zero_employee/relay.py` → [RELAY](#family-relay): `_principal_authority_lock` L65; `_message_lock` L94; `_process_identity` L130; `_owner_presumed_dead` L145; `RelayError` L172; `utcnow` L176; `normalize_seat_type` L180; `new_message_id` L187; `relay_root` L191; `instances_dir` L211; `messages_dir` L215; `dead_letter_dir` L219; `_atomic_write` L223; `_load_json` L239; `instance_path` L243; `message_path` L247; `_load_instance_raw` L252; `load_instance` L272; `save_instance` L323; `_principal_authority_record_path` L329; `_detect_legacy_principal_evidence` L343; `_atomic_write_durable` L377; `_empty_principal_authority_record` L468; `_validate_principal_authority_record` L517; `_load_principal_authority_record` L661; `_save_principal_authority_record` L691; `_project_principal_authority_snapshot` L705; `_project_principal_authority` L807; `_rebuild_decider_instance_from_record` L819; `_reconstructed_decider_or_none` L908; `load_message` L923; `save_message` L933; `_list_instances_raw` L943; `list_instances` L955; `list_messages` L982; `validate_reconcile_bounds` L994; `register` L1015; `bind_native_session` L1459; `bootstrap_principal_authority` L1570; `promote_principal_authority` L1768; `_decider_authority_generation` L2032; `rebind_decider_native_session` L2106; `_rebind_decider_native_session_core` L2140; `heartbeat` L2316; `_commit_decider_lifecycle_if_current` L2344; `retire` L2392; `mark_faulted` L2433; `resolve` L2457; `should_spawn` L2548; `whoami` L2570; `send` L2584; `receive` L2626; `pending_outbound` L2635; `ack` L2639; `begin_delivery_attempt` L2676; `authorize_replay_of_ambiguous` L2833; `reclaim_expired_delivery_attempt` L2889; `ack_bound` L2969; `submit_business_result` L3135; `acknowledgement_kind` L3332; `mark_delivered` L3376; `mark_delivery_failed` L3445; `message_status_payload` L3543; `status_payload` L3609; `file_verdict` L3638.
- `src/zero_employee/relay_read_view.py` → [RELAYVIEW](#family-relayview): `_Invalid` L28; `__init__` L29; `_identifier` L34; `_object` L40; `_invalid_constant` L49; `_text` L53; `_time` L62; `_envelope` L73; `exit_code` L82; `_View` L86; `__init__` L87; `diagnostic` L97; `invalid` L108; `additions` L111; `_directory` L117; `_root` L126; `_read` L147; `_records` L165; `_canonical_identity` L189; `_instance` L211; `_instances` L239; `_messages` L258; `read_view` L308.
- `src/zero_employee/runtimes/__init__.py` → [CODEX](#family-codex): package exports/constants only; no lexical function/class declaration.
- `src/zero_employee/runtimes/codex.py` → [CODEX](#family-codex): `CodexRuntime` L42; `attach_or_start` L43; `deliver` L45; `probe` L47; `thread_ids_for` L49; `CodexCapabilities` L53; `as_dict` L64; `_run` L78; `detect_install_method` L82; `probe_codex` L92; `FakeCodexRuntime` L133; `__init__` L136; `attach_or_start` L143; `deliver` L153; `probe` L161; `thread_ids_for` L174; `kill` L177; `LiveCodexRuntime` L181; `__init__` L188; `probe` L193; `attach_or_start` L198; `deliver` L211; `thread_ids_for` L223; `tick` L227; `run_scenario` L314; `doctor_codex` L425; `ScheduledTask` L478; `as_dict` L485; `SchedulerUnavailable` L495; `SchedulerBackend` L502; `list_tasks` L503; `cancel` L505; `FakeSchedulerBackend` L508; `__init__` L514; `seed` L519; `list_tasks` L522; `cancel` L527; `enumerate_scheduled_tasks` L560; `cancel_scheduled_task` L569.
- `src/zero_employee/scaffold.py` → [SCAFFOLD](#family-scaffold): `_templates_dir` L54; `_read_template` L62; `_per_user_templates_dir` L74; `resolve_template_content` L78; `_stamp_content` L106; `normalize_tools` L168; `parse_tool_flags` L176; `resolve_imports` L194; `read_doctrine` L237; `_symlink_or_fallback` L242; `_write_if_absent` L254; `install_bridges` L262; `equip_repo` L338; `init_corpus` L411; `scaffold_project_stream` L467.
- `src/zero_employee/schemas/__init__.py` → [GRADE](#family-grade): package exports/constants only; no lexical function/class declaration.
- `src/zero_employee/schemas/charter.py` → [GRADE](#family-grade): `CharterFrontmatter` L12; `_status_ok` L26; `grade_charter` L38.
- `src/zero_employee/schemas/common.py` → [PARSE](#family-parse), [GRADE](#family-grade): `normalize_status` L72; `findings_from_validation_error` L77; `presence_check_smell` L104; `sentence_count` L111; `as_mapping` L116.
- `src/zero_employee/schemas/design.py` → [GRADE](#family-grade): `DesignFrontmatter` L19; `_status_ok` L35; `grade_design` L47; `_parse_design_sections` L143.
- `src/zero_employee/schemas/execution_receipt.py` → [RECEIPT](#family-receipt): `ReceiptCommit` L36; `_delivery_evidence` L45; `ReceiptUsage` L54; `ExecutionReceipt` L62; `_completion_independent_of_payload` L92; `dump_canonical` L100; `load_receipt` L106.
- `src/zero_employee/schemas/executor.py` → [RECEIPT](#family-receipt): `ExecutorCapabilities` L20; `_honesty` L52.
- `src/zero_employee/schemas/intake.py` → [GRADE](#family-grade), [INTAKE](#family-intake): `normalize_intake_status` L19; `IntakeFrontmatter` L26; `_status_ok` L44; `grade_intake` L57; `_parse_sections` L106.
- `src/zero_employee/schemas/learnings.py` → [GRADE](#family-grade): `LearningsEntry` L14; `_kind_ok` L27; `_body_entries` L41; `_addressable_ground` L65; `grade_learnings` L82.
- `src/zero_employee/schemas/relay.py` → [RELAY](#family-relay): `SeatInstance` L24; `RelayMessage` L73.
- `src/zero_employee/schemas/ruling.py` → [GRADE](#family-grade): `RulingFrontmatter` L10; `grade_ruling` L29.
- `src/zero_employee/schemas/sow.py` → [GRADE](#family-grade): `LedgerEntry` L19; `OpenQuestionEntry` L29; `SowFrontmatter` L46; `_status_ok` L69; `_lifecycle_ok` L82; `keystone_messages` L94; `open_questions_messages` L135; `grade_sow` L180.
- `src/zero_employee/seat_poll.py` → [SEAT](#family-seat): `_now_iso` L29; `_fetch_comments` L33; `_headline` L59; `match_comment` L65; `poll_once` L74; `cli_main` L92.
- `src/zero_employee/seats.py` → [SEAT](#family-seat): `SeatAccount` L32; `env_exports` L40; `SeatsConfigError` L48; `seats_file_path` L52; `load_seats` L66; `resolve_seat` L115; `current_seat_name` L145; `write_seats_template` L184; `render_seat_use_script` L196; `process_env_for_seat` L208; `github_login_for_env` L229; `verify_github_login_for_seat` L254.
- `src/zero_employee/session.py` → [SESSION](#family-session): `SessionError` L37; `WorkerRecord` L41; `_integrated_has_evidence` L56; `RulingRecord` L62; `_incorporated_has_evidence` L74; `SessionSnapshot` L80; `ReviewReceipt` L101; `_now` L114; `_git` L118; `current_head` L122; `_ref_commit` L127; `_current_branch` L134; `_is_ancestor` L139; `_require_ancestor` L144; `_worktrees` L151; `_worktree_for_branch` L168; `_worktree_is_clean` L178; `_branch_has_worktree` L183; `_require_committed_file` L187; `_committed_path_head` L206; `_changed_paths_since` L214; `_gh_api` L219; `_parse_github_pr_url` L236; `_sparring_github_login` L250; `_verify_independent_review` L262; `_require_active` L300; `session_root` L305; `session_path` L311; `events_path` L315; `review_receipt_path` L319; `_write_snapshot` L323; `_load_raw` L330; `load` L341; `load_review_receipt` L351; `_derived_snapshot` L362; `status_snapshot` L384; `append_event` L388; `_scope_overlaps` L402; `start` L414; `add_work` L452; `record_integration` L487; `retire_work` L532; `record_ruling` L561; `close` L623; `prepare_close` L690; `resume_payload` L700.
- `src/zero_employee/sow_authoring.py` → [AUTHOR](#family-author): `SowWriteFrontmatter` L58; `_status` L83; `_lifecycle` L93; `_n_int` L103; `_working_fields` L111; `slugify_title` L121; `canonical_sow_filename` L125; `split_frontmatter_body` L137; `render_sow` L156; `default_body` L208; `resolve_sow_target` L222; `_infer_project_from_chain` L285; `allocate_n` L289; `build_frontmatter` L298; `validate_candidate_bytes` L342; `transactional_create` L404; `transactional_replace` L420; `CreateResult` L440; `create_sow` L453; `create_sow_from_spec` L540; `_coerce_scalar` L562; `set_field` L573; `add_list_value` L602; `remove_list_value` L627; `_root_of` L650; `doctor_file` L660; `git_changed_markdown` L742; `clean_body_output` L775; `body_contains_frontmatter` L790; `draft_body_prompt` L805; `draft_sow` L834; `emit` L871; `read_peer` L888.
- `src/zero_employee/workspace.py` → [WORKSPACE](#family-workspace): `WorkspaceError` L13; `_git` L17; `branch_name` L26; `worktree_path` L30; `_head_sha` L34; `create` L38; `list_workspaces` L85; `retire` L101; `trailer_lines` L112; `commit_message_has_required_trailers` L119; `sparring_may_stage` L136.

## Complete pytest-family manifest

All 120 files are listed, including fixture infrastructure. Each destination family supplies the API, Go test paths and mandatory acceptance cases above. Declaration counts do not expand parameterization and are not a parity score. Individual test helpers and Python-only patching mechanics retire; their product invariants and host-isolation guarantees do not.

| Baseline path | Blob SHA-1 | Declared test functions | Replacement family |
| --- | --- | ---: | --- |
| `tests/conftest.py` | `c3f1d62cd7653c96b0d237d230183eefd395c963` | 0 | [FIXTURE](#family-fixture) |
| `tests/test_adapter_isolation.py` | `8e6338fc369fb56b7a6cf745a8bc6fc53237ac9d` | 1 | [DISPATCH](#family-dispatch) |
| `tests/test_app_v0_transaction_check.py` | `c9252c82b0b8151a3785cb43e830de574ee04623` | 3 | [TRANSACTION](#family-transaction) |
| `tests/test_backfill_apply.py` | `6604a0809dfd32f850fc3e2461fdb7c49a6b8b56` | 5 | [MUTATE](#family-mutate) |
| `tests/test_bind_native_session.py` | `9d8d5aff75ff0a8beae9bef4390216d55fd2e02d` | 9 | [RELAY](#family-relay) |
| `tests/test_binding_rulings_inbox.py` | `1c20fa6a321c56b1462596c782d03edf658f6f9b` | 6 | [VIEW](#family-view), [GRADE](#family-grade) |
| `tests/test_board.py` | `2337e9cae38efdc7ccb030b01763b635bd667784` | 28 | [VIEW](#family-view), [GRADE](#family-grade) |
| `tests/test_branch_gates.py` | `67d6b537f273f72a5fe2738983e877b20123c086` | 20 | [GIT](#family-git), [ANALYTICS](#family-analytics) |
| `tests/test_changed_governance.py` | `de6d8ec3546d01a549506dbd65a8f15915490e08` | 10 | [REPO](#family-repo) |
| `tests/test_charter_and_working_fields.py` | `859316f85511af2c93f27186cc17f8f061d7c250` | 15 | [GRADE](#family-grade) |
| `tests/test_check_test_host_safety.py` | `884493c3c9d909263ace50a54e58cf022ae73261` | 26 | [REPO](#family-repo) |
| `tests/test_ci_cutover.py` | `60682aa1ea134c07ee408f0161552209f5bca028` | 3 | [CUTOVER](#family-cutover) |
| `tests/test_citation_scan.py` | `e054dc918fb83788719ce086106cc55ff8d7e977` | 6 | [MUTATE](#family-mutate) |
| `tests/test_claude_import.py` | `d6530ae6f9a51a2a2f377b86e49efd0bcdb8bc69` | 6 | [SCAFFOLD](#family-scaffold) |
| `tests/test_cli_ordering.py` | `c252ce35ce46b5b6d3fcd0f7e87a95c2fe1e5cc5` | 2 | [CLI](#family-cli) |
| `tests/test_cli_promote_resync.py` | `2ed1d7e5cae88743393287d5dcfcf03ce204544e` | 4 | [MUTATE](#family-mutate) |
| `tests/test_cli_scaffold.py` | `cd2f9ee88059f5990d3a5c37583b4ce308e5b4bb` | 8 | [SCAFFOLD](#family-scaffold) |
| `tests/test_cli_stream_index_and_receipts.py` | `8c25a1e65420644914c25199de116f1c38af0111` | 9 | [VIEW](#family-view), [GRADE](#family-grade) |
| `tests/test_codex_runtime.py` | `73c9dc8ff2088ebf83189cd91b56fdbe369ddc0f` | 16 | [CODEX](#family-codex) |
| `tests/test_cold_start.py` | `2c72a3f9414043d71f4726fbe290dea5488ca09e` | 53 | [ORIENT](#family-orient) |
| `tests/test_collision_stream_scope.py` | `103a5691db5b3b2c83137804c11f2e40d189957c` | 5 | [GRADE](#family-grade) |
| `tests/test_commit_check_batch.py` | `6194b5d1e4f1d131c8287ea884c3faadb71c5538` | 15 | [GRADE](#family-grade) |
| `tests/test_conftest_git_location_guard.py` | `26cb473f95e620e05d882f118ebe0982b2ea49ed` | 2 | [FIXTURE](#family-fixture) |
| `tests/test_conftest_relay_root_guard.py` | `271e5fde3cb025f36ee0ba7bcaa19d6e0112ed4f` | 2 | [FIXTURE](#family-fixture) |
| `tests/test_context_glossary.py` | `915e999325464154f3c9c690305e476b70df313b` | 3 | [ORIENT](#family-orient) |
| `tests/test_corpus_perproject.py` | `566ea5ca63ad5a11a120f6d61b9ff3eaf7aeec6c` | 8 | [PARSE](#family-parse), [GRADE](#family-grade) |
| `tests/test_cost.py` | `d8ab9b827b4f88281c37dd5989acdbb262c2cc3c` | 16 | [COST](#family-cost) |
| `tests/test_decider_native_session_lifecycle_coupling.py` | `a25202477f6073e7736ba207b91ab8ee25cea244` | 16 | [RELAY](#family-relay) |
| `tests/test_design_genre.py` | `2f555ade79e56a594b1e8f455aedd9e49c9b9280` | 19 | [GRADE](#family-grade) |
| `tests/test_design_genre_does_not_poison_dark.py` | `3817848269e1fe67f8069d2063e605953e13a971` | 3 | [GRADE](#family-grade) |
| `tests/test_digest_identity_isolation.py` | `890ea24291c40dc5a7740cb24ed5024b30629b92` | 1 | [ANALYTICS](#family-analytics) |
| `tests/test_digest_item4.py` | `6cc63ec4ee3b01a33f3643ea0a4274f81e092ca3` | 8 | [ANALYTICS](#family-analytics) |
| `tests/test_dispatch_safety.py` | `fcd6bc990f5e702658fe77caca8df71f85caf244` | 5 | [DISPATCH](#family-dispatch) |
| `tests/test_doctor_error_names_field.py` | `4e5ce80688446fd5efda1b5b1866b0d214620743` | 2 | [GRADE](#family-grade) |
| `tests/test_envelope_gate.py` | `c1c33f467585e32666bb9c7c5a67bfda9280234e` | 10 | [ENVELOPE](#family-envelope) |
| `tests/test_execution_receipts.py` | `2bb4601b61498143a105844bd7ab19a28663d113` | 9 | [RECEIPT](#family-receipt) |
| `tests/test_executor_capabilities.py` | `09765532d53e6b8403b05004d195473f06630b65` | 8 | [RECEIPT](#family-receipt) |
| `tests/test_ghosts.py` | `b6cc58d98cca85339f3a19abf93fb48b04bdd207` | 5 | [VIEW](#family-view), [GRADE](#family-grade) |
| `tests/test_git_session.py` | `6405845b56f9f2b6fe171d03589adfeb4d46b44f` | 10 | [GIT](#family-git), [ANALYTICS](#family-analytics) |
| `tests/test_governance.py` | `faa5d594c3d83ccb04ddf55f54697e6543e85f2a` | 6 | [GRADE](#family-grade) |
| `tests/test_hooks_install.py` | `93d270a3d3672b8c57e66c881a848922bb7d1ced` | 32 | [HOOK](#family-hook) |
| `tests/test_identity.py` | `97f40f9c1c9c6fdbecb47f035b218a9d800392da` | 19 | [PARSE](#family-parse), [GRADE](#family-grade) |
| `tests/test_intake_authoring.py` | `967779f27b6a12ca33781a75f475b37bdecc7f3e` | 25 | [INTAKE](#family-intake) |
| `tests/test_keystone.py` | `7f36d6a0ef7d456933397e86e409a03f62fe68c2` | 6 | [GRADE](#family-grade) |
| `tests/test_locate.py` | `1509c848ec802b5b557f23f6d0d1f6dc0df93f60` | 5 | [VIEW](#family-view), [GRADE](#family-grade) |
| `tests/test_locate_declared.py` | `f5262bba225c66f39b541bba949c529b16acabf4` | 4 | [VIEW](#family-view), [GRADE](#family-grade) |
| `tests/test_managed_relay.py` | `36b6d68e0e23dbe686e306ee867daafb6ee5ba75` | 3 | [RELAY](#family-relay) |
| `tests/test_mcp_server.py` | `46c518050df99e23b59e0e05f86959ed698e8b8c` | 2 | [MCP](#family-mcp) |
| `tests/test_migrate.py` | `c7290c7f094925f9d9bf0fb8956b04d3d6e81c96` | 45 | [MODEL](#family-model) |
| `tests/test_migrate_multipath.py` | `6a6df295af00f5ebad5695084b6292424b1b71af` | 5 | [MODEL](#family-model) |
| `tests/test_n_collision_reassign.py` | `35ff2cefe1c6bdab130f90e3227011554f1c147d` | 4 | [GRADE](#family-grade) |
| `tests/test_ncollision_arming.py` | `a7936e71c35fb4e7975221e2e3905754a49b92fd` | 9 | [GRADE](#family-grade) |
| `tests/test_needs_rename.py` | `a75266b57ec4e216946619cab88d7be0af61c700` | 5 | [MUTATE](#family-mutate) |
| `tests/test_no_corpus_dod.py` | `772d73df9b6ea3037b877b0809d6d0bed50195cb` | 2 | [ORIENT](#family-orient) |
| `tests/test_npattern_arming.py` | `e6e2af3e666b97266ae46a9a919ad0e3fc0c8b6b` | 2 | [GRADE](#family-grade) |
| `tests/test_nutzwertanalyse.py` | `e4f122370bd060f81bcd75c4bf9100a3be058f94` | 19 | [ANALYTICS](#family-analytics) |
| `tests/test_open_questions_byte_identical.py` | `43977f726f0153b5957e3416bd512c063f4c5f7d` | 6 | [GRADE](#family-grade) |
| `tests/test_open_questions_inbox.py` | `1daa6e16b0e5ae5faef2f0f3761d43e30886fef8` | 8 | [VIEW](#family-view), [GRADE](#family-grade) |
| `tests/test_open_questions_schema.py` | `9e4b1ff9343e8faa508a8c2c5f2886e37b6736ed` | 10 | [GRADE](#family-grade) |
| `tests/test_open_questions_sow25_chain_fixture.py` | `aea388fb4bc1bb655c9137afdf8b689960de10eb` | 3 | [GRADE](#family-grade) |
| `tests/test_orient.py` | `101d6285e4b33d15e712d90cfa2d3b7bfd8b0896` | 19 | [ORIENT](#family-orient) |
| `tests/test_packaging.py` | `b83f1bf096987a3844fb4aca7fde3b8aba93a67c` | 8 | [DIST](#family-dist) |
| `tests/test_plan_inputs.py` | `c604e33200d9f33f98a3cb5cdacdd7802a338883` | 3 | [MUTATE](#family-mutate) |
| `tests/test_predecessor_target.py` | `f521e9851e472f9162635de659a86d0985884327` | 4 | [MUTATE](#family-mutate) |
| `tests/test_priority_cli.py` | `2b9eaf54c000bca9018c68e19c84b311d974cb77` | 4 | [ANALYTICS](#family-analytics) |
| `tests/test_project.py` | `bad7f60d37cdc2c9dfb5a938539819a1ac6ed558` | 9 | [PARSE](#family-parse), [GRADE](#family-grade) |
| `tests/test_project_b1.py` | `f600db6418e32b494ede01ef8efae0634d3dc134` | 7 | [PARSE](#family-parse), [GRADE](#family-grade) |
| `tests/test_project_backfill.py` | `a9b7c476e9d881c029e2d44adb1fdd37f9403660` | 5 | [MUTATE](#family-mutate) |
| `tests/test_project_registry.py` | `ad772a291d195f5d0dccfdf9e2abbdb31d0f8589` | 2 | [REPO](#family-repo) |
| `tests/test_project_repair.py` | `80cf41d8474705a8ad813452fc55015bff2ddb19` | 5 | [MUTATE](#family-mutate) |
| `tests/test_projects_container.py` | `2c666f2ebbdc9c19e9b18b15fd48bed67b0bbad4` | 6 | [PARSE](#family-parse), [GRADE](#family-grade) |
| `tests/test_promote_apply.py` | `f878f2224d37f4ff4e423857644d5594c1ce99ba` | 5 | [MUTATE](#family-mutate) |
| `tests/test_promote_engine.py` | `d0e7946cbdb39a991cac11d14cfad31bc92c9342` | 12 | [MUTATE](#family-mutate) |
| `tests/test_promote_era_key.py` | `437a5506c7bab816eb699b6bd1e48d62c013891b` | 3 | [MUTATE](#family-mutate) |
| `tests/test_promote_plan.py` | `5f9a81ce21f34ba46e62264a085c70b8db6431ad` | 6 | [MUTATE](#family-mutate) |
| `tests/test_promote_preserve.py` | `0e880aad6cd4efaa1795587dd90d0c7d4742f8cf` | 6 | [MUTATE](#family-mutate) |
| `tests/test_rebind_decider_native_session.py` | `55d2404f4f6aba07222dd903cf9119497cf3e12c` | 13 | [RELAY](#family-relay) |
| `tests/test_relative_paths.py` | `a0e3062e39d9c0bd85f0f42adb9e55d2c4b136c8` | 4 | [PARSE](#family-parse), [GRADE](#family-grade) |
| `tests/test_relay.py` | `57001875ece8b05bf794d457d2a22e4c649614e9` | 76 | [RELAY](#family-relay) |
| `tests/test_relay_read_view.py` | `a749949868be91514d13fc6d7d304dbdfb8bbeb4` | 20 | [RELAYVIEW](#family-relayview) |
| `tests/test_release_fragment.py` | `546576fbd814e3bee09eacf62e9f057985edfe6b` | 8 | [REPO](#family-repo) |
| `tests/test_requested_by.py` | `6a24b081095af29f12583137533ba02b9d0c9968` | 12 | [GRADE](#family-grade) |
| `tests/test_requested_by_presence.py` | `20dbdcc362fa0a8e19255c1ea8fb8c01c08de877` | 8 | [GRADE](#family-grade) |
| `tests/test_resolvedby_paths.py` | `c9cfc3402c75e40363e501f365e3a246fbdc12cd` | 17 | [GRADE](#family-grade) |
| `tests/test_resolves_addressing.py` | `90a2c49cc7e967cdf41f2d0f24bb16f40f0a9e3b` | 7 | [GRADE](#family-grade) |
| `tests/test_restaufwand.py` | `ccd69e152f053f96b4c2520788dcbb1e1481cfb0` | 10 | [ANALYTICS](#family-analytics) |
| `tests/test_resync_apply.py` | `cace29a9f9034034e3ea8bcd7bb73e3ce330b41e` | 6 | [MUTATE](#family-mutate) |
| `tests/test_resync_check.py` | `75069072ef654eb06379fec098ca82034bb5c2b0` | 16 | [MUTATE](#family-mutate) |
| `tests/test_revsuffix_fa.py` | `f18af469f18526fba01810197e5211fd9412acd1` | 3 | [GRADE](#family-grade) |
| `tests/test_ruling210_intake_row.py` | `c446b56043e220863ddf105ff15a0b7221ff742c` | 9 | [VIEW](#family-view), [GRADE](#family-grade) |
| `tests/test_ruling210_skip_causes.py` | `44d09193c926be3e4394fae036831f114706d2fe` | 12 | [VIEW](#family-view), [GRADE](#family-grade) |
| `tests/test_ruling216_detect.py` | `fbf3135f5fa835021ebb7d41460630ea6f840f42` | 6 | [GRADE](#family-grade) |
| `tests/test_ruling216_root_discovery.py` | `6af25ace85fdbaf9cc2e06376e4744fe7712b30d` | 7 | [PARSE](#family-parse), [GRADE](#family-grade) |
| `tests/test_ruling216_survive_mint.py` | `84edb4a42a9009e1cb38947ffdb7d0f069cb4205` | 21 | [AUTHOR](#family-author) |
| `tests/test_ruling218_airgap.py` | `c3377221d30c9f969f7a23e37b7242ee4ec2ae38` | 7 | [GRADE](#family-grade) |
| `tests/test_ruling220_a1_mint_value_honesty.py` | `4cbfad2545d7dfb260b4340a4a962d36fdcd97cd` | 3 | [AUTHOR](#family-author) |
| `tests/test_ruling220_ref_disclosure.py` | `a92e669eef2a4f13aa3b5032d919d654d725a9e8` | 16 | [AUTHOR](#family-author) |
| `tests/test_ruling_receipts.py` | `33a6a6a374764650246bbc921069fa6d9b8c3d41` | 15 | [GRADE](#family-grade) |
| `tests/test_sandcastle_adapter.py` | `a18f2314fbd3c7ca9dd405d59678c2ccf9c883d7` | 4 | [DISPATCH](#family-dispatch) |
| `tests/test_scaffold_bridges.py` | `0f3eb918208da7082fe78c124cd3798a09d64cad` | 12 | [SCAFFOLD](#family-scaffold) |
| `tests/test_scaffold_equip.py` | `be92192921b25830d6c5d494db0e72036dfd1af8` | 8 | [SCAFFOLD](#family-scaffold) |
| `tests/test_scaffold_equip_override.py` | `5cf16b41a5e261d81323a03f2b3db6e9faeaeee4` | 8 | [SCAFFOLD](#family-scaffold) |
| `tests/test_scaffold_init.py` | `682dab617a7fb0cb42b77a8dac5f0f8493e78f80` | 3 | [SCAFFOLD](#family-scaffold) |
| `tests/test_scaffold_stream.py` | `516e705daf0b0e85e6ef0e3b8f900061930617f5` | 4 | [SCAFFOLD](#family-scaffold) |
| `tests/test_scan_root.py` | `fcda4e1f0670b039d61c0dd44b6564d79d13dc17` | 5 | [PARSE](#family-parse), [GRADE](#family-grade) |
| `tests/test_schema_shaped.py` | `7acb62b4d78696b90f3c3fe17e47b21d57e60dea` | 6 | [PARSE](#family-parse), [GRADE](#family-grade) |
| `tests/test_schemas_hint_mint.py` | `f82a917b26a4c4b74c210a3c84e91fb5e7b87cd7` | 9 | [AUTHOR](#family-author) |
| `tests/test_seat_poll.py` | `dd486dfc62a052c46c88125d48c0863ed5786697` | 9 | [SEAT](#family-seat) |
| `tests/test_seats.py` | `8d3e052c247eea64050c0e5a7d68f1514c5f8603` | 57 | [SEAT](#family-seat) |
| `tests/test_session.py` | `9d9657b6abf6b335b0f499bd10ebe737152614c2` | 17 | [SESSION](#family-session) |
| `tests/test_sollist.py` | `1ac12cb58e321a5ae13ecd0ab875990a7637ad41` | 7 | [ANALYTICS](#family-analytics) |
| `tests/test_sow_authoring.py` | `39d4daadb66c08508416cfe252f2e1026ba706bd` | 12 | [AUTHOR](#family-author) |
| `tests/test_sow_repo_placeholder.py` | `d2247f9f2daf94f751c97ba1fbfa685abce79e16` | 5 | [GRADE](#family-grade) |
| `tests/test_sowroots_container.py` | `86511ae5d98685719439f4181dcb30ec8534992d` | 6 | [PARSE](#family-parse), [GRADE](#family-grade) |
| `tests/test_state_fence_hardening.py` | `8f1d760f504fe797366bac829832056ba0629776` | 17 | [VIEW](#family-view), [GRADE](#family-grade) |
| `tests/test_stream_index.py` | `4f751fd8aaf6bf84400da53759f94646ce43477b` | 25 | [VIEW](#family-view), [GRADE](#family-grade) |
| `tests/test_triage.py` | `9a6b0e1d4126b351007687d44f2c29dd787df624` | 18 | [VIEW](#family-view), [GRADE](#family-grade) |
| `tests/test_trunk_guard_hook.py` | `1e73742579236a0eb87e770f937d22814bbb3f6c` | 23 | [HOOK](#family-hook) |
| `tests/test_v2_genre_ruling.py` | `cdad6d4a5697d5e86d60cb9031965c32e0af244e` | 18 | [GRADE](#family-grade) |
| `tests/test_workspace.py` | `17f1192867d1a0940081ef7c985381c974a96313` | 2 | [WORKSPACE](#family-workspace) |

## Complete script and app support manifest

Historic predecessors are archive candidates once the newest retained behavior is qualified. They are not additional runtime architectures. The v12 transition and v4 transition harness are the latest baseline revisions; app window v12 is the latest baseline harness. One-time oracle generators archive with preserved independent output fixtures. Python wheel/sdist packaging retires as a distribution format.

| Baseline path | Blob SHA-1 | Replacement family | Disposition |
| --- | --- | --- | --- |
| `app/ZEOPlayground/Assets/ZEOInstallerDMG.py` | `1c2297fd7778498225f104c88f79be57a42959fb` | [APP](#family-app) | Swift layout plus package-release-v2; receiving-host layout proof required |
| `app/ZEOPlayground/test-operator-window-v11.py` | `80eda67705a2c78cdc186d289e29fab78f4e199a` | [APP](#family-app) | Historical harness predecessor -> archive after latest Go qualification |
| `app/ZEOPlayground/test-operator-window-v12.py` | `de003c4c87f2e6b8f864c0e64e0b583226e345d3` | [APP](#family-app) | Retained latest harness -> Go window command |
| `app/ZEOPlayground/test-operator-window-v4.py` | `b1e137754c2fec469f95227889ab119759c07346` | [APP](#family-app) | Historical harness predecessor -> archive after latest Go qualification |
| `app/ZEOPlayground/test-operator-window-v5.py` | `a56125e9e92a8e0167b3d85a13ac64e3a147ca3b` | [APP](#family-app) | Historical harness predecessor -> archive after latest Go qualification |
| `app/ZEOPlayground/test-operator-window-v6.py` | `a75ae37173649af5bdffa1f69e731e4ec1177a3e` | [APP](#family-app) | Historical harness predecessor -> archive after latest Go qualification |
| `app/ZEOPlayground/test-operator-window-v7.py` | `cb44658d45bf86475d257511d89503aa85f2fd29` | [APP](#family-app) | Historical harness predecessor -> archive after latest Go qualification |
| `app/ZEOPlayground/test-operator-window-v8.py` | `fc5865b5e26e2a2b851148d63b94efbc3b1830f2` | [APP](#family-app) | Historical harness predecessor -> archive after latest Go qualification |
| `app/ZEOPlayground/test-operator-window-v9.py` | `3c37e347749e2e56b090743bcf53ed903372b727` | [APP](#family-app) | Historical harness predecessor -> archive after latest Go qualification |
| `scripts/changed_governance.py` | `970e9db0f8dbb49def5e314676599cebbe64eeaa` | [REPO](#family-repo) | Retain behavior in indicated Go check/command |
| `scripts/check_app_v0_transaction.py` | `add9b7d004d94bb672cb7650def51b6d595b43af` | [TRANSACTION](#family-transaction) | IN_PROGRESS assigned replacement; deletion gated |
| `scripts/check_project_registry.py` | `35b7dfcd89a17bba647a8e00708e96be7efd8397` | [REPO](#family-repo) | Retain behavior in indicated Go check/command |
| `scripts/check_python_distribution.py` | `713db9615cda6e3454b735f67e24fb56090ea5dd` | [DIST](#family-dist) | Retire wheel/sdist implementation; replace with Go artifact inspection |
| `scripts/check_release_fragment.py` | `2494da2391d53a9fe07b16a971d077843b19667e` | [REPO](#family-repo) | Retain behavior in indicated Go check/command |
| `scripts/check_test_host_safety.py` | `33b0ff41c47d04f13a388d47f0275b40aab196df` | [REPO](#family-repo) | Retain behavior in indicated Go check/command |
| `scripts/ci-cutover-v1.py` | `0262f2e270eacff847c992f204abe99c0c599635` | [CUTOVER](#family-cutover) | Retain behavior in indicated Go check/command |
| `scripts/generate_unit2a_datetime_oracle.py` | `770a69e2025276ceea24677965c5b601c0385555` | [ORACLE](#family-oracle) | Archive generator; preserve independently generated oracle JSON |
| `scripts/generate_unit2a_golden.py` | `b2d78fa899d6feeabee61e19ec227a31141236b7` | [ORACLE](#family-oracle) | Archive generator; preserve independently generated oracle JSON |
| `scripts/phased-daemon-transition-v12-harness-test-v2.py` | `fc4151f238d8d73e2c00e889707a9131520b8b9c` | [CUTOVER](#family-cutover) | Historical transition/harness predecessor -> archive with chain |
| `scripts/phased-daemon-transition-v12-harness-test-v3.py` | `784c81293d67f02a311889a152c4d1a3210fb32c` | [CUTOVER](#family-cutover) | Historical transition/harness predecessor -> archive with chain |
| `scripts/phased-daemon-transition-v12-harness-test-v4.py` | `9240235925bbbebac25f618ad848e1c1745cb8ed` | [CUTOVER](#family-cutover) | Retained latest transition/harness -> Go transition engine and tests |
| `scripts/phased-daemon-transition-v12-harness-test.py` | `f01188367ae7c569a83e138e9fa27ae8360edee7` | [CUTOVER](#family-cutover) | Historical transition/harness predecessor -> archive with chain |
| `scripts/phased-daemon-transition-v12.py` | `67b4de577ec5b06b4023020e9ccc2276cbdafdfb` | [CUTOVER](#family-cutover) | Retained latest transition/harness -> Go transition engine and tests |
| `scripts/phased-daemon-transition-v6-harness-test.py` | `353e3cc1aa1c29256860a3fc2c9e994cca9347d2` | [CUTOVER](#family-cutover) | Historical transition/harness predecessor -> archive with chain |
| `scripts/phased-daemon-transition-v6.py` | `60b7a4549d658a239fb5c0cf3b2836bd13f634fc` | [CUTOVER](#family-cutover) | Historical transition/harness predecessor -> archive with chain |
| `scripts/phased-daemon-transition-v7-harness-test.py` | `5a646a6ad37aa180c78ed779410ab20579f2a4eb` | [CUTOVER](#family-cutover) | Historical transition/harness predecessor -> archive with chain |
| `scripts/phased-daemon-transition-v7.py` | `021565c983d0606381bf5c142afe24966caad14e` | [CUTOVER](#family-cutover) | Historical transition/harness predecessor -> archive with chain |
| `scripts/phased-daemon-transition-v8-harness-test.py` | `e31928425265c62edb8dfa284adf7e31862ae00f` | [CUTOVER](#family-cutover) | Historical transition/harness predecessor -> archive with chain |
| `scripts/phased-daemon-transition-v8.py` | `af04cb17593c8d91bcc0ff5edf57be5f93dd46df` | [CUTOVER](#family-cutover) | Historical transition/harness predecessor -> archive with chain |
| `scripts/phased-daemon-transition-v9-harness-test.py` | `10f5c24b30c74c08b6ec82388414e8265a722926` | [CUTOVER](#family-cutover) | Historical transition/harness predecessor -> archive with chain |
| `scripts/phased-daemon-transition-v9.py` | `c956f134b39b666ae922df8a07fefcefbfec5309` | [CUTOVER](#family-cutover) | Historical transition/harness predecessor -> archive with chain |

### Disguised sources and Python package metadata

| Baseline path | Blob SHA-1 | Disposition |
| --- | --- | --- |
| `docs/console-window-experiments/test-operator-window-v1.py.txt` | `5df988eb81b150743e1bc98746fba3069cb1c0fd` | Historical executable window experiment: archive source, no active copy |
| `docs/console-window-experiments/test-operator-window-v2.py.txt` | `7eb62c4e0f73f22329cceaf6712a7a6d7f0de16a` | Historical executable window experiment: archive source, no active copy |
| `docs/console-window-experiments/test-operator-window-v3.py.txt` | `14f42d8a0cd8452ee8e21edab326361704c03c0f` | Historical executable window experiment: archive source, no active copy |
| `pyproject.toml` | `8f7a547d098ef2bfb04b1a3f6aaaa71228720415` | Archive Python package/build/type metadata; preserve transferable project metadata in Go release configuration |
| `uv.lock` | `08fa6eef7e9bb7fd9fb1a2c21d0589c2e4248915` | Archive Python package/build/type metadata; preserve transferable project metadata in Go release configuration |
| `src/zero_employee/py.typed` | `e69de29bb2d1d6434b8b29ae775ad8c2e48c5391` | Archive Python package/build/type metadata; preserve transferable project metadata in Go release configuration |

## Interpreter, build-tool and embedded-code consumers

This appendix enumerates the union of three baseline tracked-text searches: interpreter/Python/build-tool names (`python`, `Python`, `uv run/sync/tool/pip`, `pipx`, `pytest`, `ruff`, `mypy`, `tiktoken`, `dmgbuild`); indirect virtualenv/pinned-bin paths in scripts/templates/hooks; and lexical embedded imports/definitions/shebangs outside `.py` files. Lines are deduplicated per path. This is a reproducible candidate inventory, not a proof that every English occurrence is executable or that arbitrary obfuscated code is impossible. The final Go no-Python/artifact scanner and manual consumer review must both run after cleanup. The actual baseline executable Python bodies are intentionally not copied into this active document.

A file named `internal/repositorycheck/python.go` is Go source implementing the retirement scanner. Historical JSON field names such as Python-owned provenance, original corpus fixtures, package names in dated rulings and a discussion of Python are not Python implementations. Conversely, a shell heredoc, Go string literal or `.py.txt` program is implementation even without a `.py` suffix.

| Baseline path | Matching baseline lines | Required consumer disposition |
| --- | --- | --- |
| `.githooks/pre-commit` | 6, 27, 33, 34, 35, 51, 52, 54, 55 | ACTIVE command/build consumer: replace invocation and gate; G01 |
| `.githooks/pre-push` | 7, 35, 36, 72, 73, 74, 76 | ACTIVE command/build consumer: replace invocation and gate; G01 |
| `.github/workflows/ci.yml` | 15, 22, 26, 31, 32 | ACTIVE command/build consumer: replace invocation and gate; G01 |
| `.github/workflows/publish.yml` | 27, 32, 33, 40, 44, 48, 65, 87 | ACTIVE command/build consumer: replace invocation and gate; G01 |
| `.github/workflows/zeo.yml` | 32, 33, 38, 41, 67, 84, 103, 104, 109, 114, 143, 159 | ACTIVE command/build consumer: replace invocation and gate; G01 |
| `.gitignore` | 6, 13, 14, 15 | PYTHON build/install metadata: archive/clean active configuration; extension or word alone is not implementation |
| `.release/go-unit1-substrate.md` | 7, 8 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `.release/go-unit2a-golden-compatibility.md` | 6, 8 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `.release/go-unit2b-transactional-apply.md` | 8 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `.release/go-unit2c-governance-gates.md` | 7 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `.release/provisioning-bundles-seat-launch.md` | 7 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `.release/session-mechanics-0.9.0.md` | 8 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `CHANGELOG.md` | 89, 395, 486, 606, 660, 665, 680, 760 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `CONTRIBUTING.md` | 25, 33, 42, 43, 45, 50, 51 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `Makefile` | 16, 45, 47, 53, 55, 56, 57, 61, 96, 97, 130, 133, 170, 171, 172, 181, 186, 187, 192, 195, 244, 296, 297, 298, 302, 303, 306, 307, 308, 311, 312, 313, 316, 317, 318, 330, 331, 333, 336, 338, 368, 407, 411, 413, 419 | ACTIVE command/build consumer: replace invocation and gate; G01 |
| `README.md` | 13, 26, 51, 77, 84, 85, 91, 95, 105 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `app/ZEOPlayground/CHANGELOG.md` | 41, 103 | Historical app release prose: preserve provenance; no executable implementation at these references |
| `app/ZEOPlayground/package-release.sh` | 22, 99, 101 | APP executable predecessor: replace caller with Go harness or package-release-v2; archive old generation |
| `app/ZEOPlayground/test-operator-console-v1.sh` | 15, 26 | APP executable predecessor: replace caller with Go harness or package-release-v2; archive old generation |
| `app/ZEOPlayground/test-playground-v2.sh` | 356 | APP executable predecessor: replace caller with Go harness or package-release-v2; archive old generation |
| `app/ZEOPlayground/test-playground-v3.sh` | 357 | APP executable predecessor: replace caller with Go harness or package-release-v2; archive old generation |
| `app/ZEOPlayground/test-playground-v4.sh` | 357 | APP executable predecessor: replace caller with Go harness or package-release-v2; archive old generation |
| `app/ZEOPlayground/test-playground-v5.sh` | 358 | APP executable predecessor: replace caller with Go harness or package-release-v2; archive old generation |
| `app/ZEOPlayground/test-playground-v6.sh` | 358 | APP executable predecessor: replace caller with Go harness or package-release-v2; archive old generation |
| `app/ZEOPlayground/test-playground.sh` | 356 | APP executable predecessor: replace caller with Go harness or package-release-v2; archive old generation |
| `cmd/zeo/bridge_read_view_test.go` | 13, 20 | GO test/fixture reference: inspect literals; replace interpreter process fakes, retain historical input data where non-executable |
| `cmd/zeo/bridge_relay_authority.go` | 5, 132, 172 | Pinned relay command adapter: same Go executable must replace Python entrypoint; preserve explicit roots and authority refusal |
| `cmd/zeo/bridge_relay_messages.go` | 5, 105, 160, 162, 208 | Pinned relay message adapter: same Go executable must replace Python entrypoint; preserve managed-root and receipt semantics |
| `cmd/zeo/bridge_relay_messages_test.go` | 1, 22 | GO test/fixture reference: inspect literals; replace interpreter process fakes, retain historical input data where non-executable |
| `cmd/zeo/bridge_watcher.go` | 291, 403, 541, 640, 700 | RUNTIME entrypoint/PATH/help consumer: prove same-binary wiring and no fallback; G03 |
| `cmd/zeo/main.go` | 403, 430, 455 | RUNTIME entrypoint/PATH/help consumer: prove same-binary wiring and no fallback; G03 |
| `cmd/zeo/migrate_test.go` | 15, 23, 59, 79, 111, 151 | GO test/fixture reference: inspect literals; replace interpreter process fakes, retain historical input data where non-executable |
| `cmd/zeo/terminal_tool.go` | 174 | RUNTIME entrypoint/PATH/help consumer: prove same-binary wiring and no fallback; G03 |
| `docs/codex-swap.md` | 92 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `docs/console-window-experiments/test-operator-window-v1.py.txt` | 1, 7, 8, 9, 11, 31, 34, 37, 46, 58 | EXECUTABLE historical source despite .txt suffix: archive; G05 |
| `docs/console-window-experiments/test-operator-window-v2.py.txt` | 1, 7, 8, 9, 11, 31, 34, 37, 46, 58 | EXECUTABLE historical source despite .txt suffix: archive; G05 |
| `docs/console-window-experiments/test-operator-window-v3.py.txt` | 1, 7, 8, 9, 11, 31, 34, 37, 46, 58, 80, 81, 84, 85 | EXECUTABLE historical source despite .txt suffix: archive; G05 |
| `docs/continuous-capacity-operations.md` | 13 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `docs/decisions/go-unit1-substrate.md` | 9, 10, 34, 41, 43 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `docs/decisions/go-unit2a-golden-compatibility.md` | 3, 9, 14 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `docs/decisions/go-unit2b-transactional-apply.md` | 6, 13, 15, 16, 28, 38, 117, 160, 161, 163, 167, 173, 182, 205, 207 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `docs/decisions/go-unit2c-governance-gates-rev2.md` | 83 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `docs/decisions/go-unit2c-governance-gates.md` | 65 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `docs/evidence/unit2c-evidence-pack.md` | 76, 78 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `docs/getting-started.md` | 3, 14, 21, 22, 28, 233 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `docs/non-goals/R1-no-embedded-harness.md` | 13 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `docs/non-goals/R6-no-typescript-stack-copy.md` | 9 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `docs/operator-console-window-proof-20260908-v2.md` | 13 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `docs/operator-runtime-operations-v1.md` | 84 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `docs/operator-runtime-operations-v2.md` | 36, 37, 145, 149, 152, 153, 166, 167 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `docs/operator-seat-restoration-v1.md` | 194 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `docs/operator-seat-restoration-v2.md` | 5, 194 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `docs/operator-seat-restoration-v3.md` | 17, 237 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `docs/releasing.md` | 14, 17, 60, 75, 76, 92, 121, 122, 139, 140 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `docs/rulings/go-organizational-coordinator.md` | 13, 14, 15, 28 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `docs/tutorial.md` | 147, 213 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `internal/delivery/live_review_test.go` | 77 | GO test/fixture reference: inspect literals; replace interpreter process fakes, retain historical input data where non-executable |
| `internal/governance/receipt.go` | 2 | GO source reference: inspect command/data distinction; update active executable consumers, retain required historic data schema |
| `internal/localci/retirement.go` | 68, 77, 122 | EMBEDDED executable guest code: assigned session follow-up; G02 |
| `internal/migrate/apply.go` | 60, 106, 173, 898, 899, 914, 1013, 1062 | HISTORICAL state compatibility fields/data: retain native reader semantics; no Python runtime execution |
| `internal/migrate/apply_test.go` | 18, 33, 36, 398, 536, 539, 646, 667, 670 | GO test/fixture reference: inspect literals; replace interpreter process fakes, retain historical input data where non-executable |
| `internal/migrate/inspect.go` | 30, 41, 310, 311, 388, 392, 424, 483, 484, 508, 955, 970, 971, 975, 976, 988, 994, 995, 1008, 1085, 1091, 1097, 1099, 1100, 1103, 1104, 1156, 1159, 1167, 1171 | HISTORICAL state compatibility fields/data: retain native reader semantics; no Python runtime execution |
| `internal/migrate/inspect_test.go` | 40, 42, 43, 45, 92, 105, 236, 239, 749, 765, 782, 802, 808, 828, 834, 849, 887, 1100, 1124, 1164 | GO test/fixture reference: inspect literals; replace interpreter process fakes, retain historical input data where non-executable |
| `internal/nativeci/retirement.go` | 76 | GO source reference: inspect command/data distinction; update active executable consumers, retain required historic data schema |
| `internal/nativecourier/classify_test.go` | 651 | GO test/fixture reference: inspect literals; replace interpreter process fakes, retain historical input data where non-executable |
| `internal/nativecourier/guard.go` | 28, 29, 33, 40, 50, 52, 53, 54, 62, 67, 92, 151, 168, 172, 176, 186, 189, 190, 264, 265, 270 | EMBEDDED executable guard/fixtures: Go nativecourier port and fixture qualification |
| `internal/nativecourier/guard_test.go` | 12, 37, 47, 174, 178, 201, 211 | EMBEDDED executable guard/fixtures: Go nativecourier port and fixture qualification |
| `internal/publish/publish.go` | 8 | GO source reference: inspect command/data distinction; update active executable consumers, retain required historic data schema |
| `internal/service/project_relay.go` | 17, 37 | GO source reference: inspect command/data distinction; update active executable consumers, retain required historic data schema |
| `internal/service/terminal_live_fleet_test.go` | 41, 48, 108, 118 | GO test/fixture reference: inspect literals; replace interpreter process fakes, retain historical input data where non-executable |
| `internal/service/terminal_live_replacement_test.go` | 31, 33, 80, 93, 95, 96, 489, 558, 562, 565, 566, 567, 577, 578, 581, 589, 594, 595, 597, 598 | EMBEDDED executable test fake: replace fake and preserve lifecycle assertions; isolated venue |
| `internal/terminalactivation/provider_check_principal_test.go` | 15 | GO test/fixture reference: inspect literals; replace interpreter process fakes, retain historical input data where non-executable |
| `internal/unattendedbridge/bound_terminal_driver.go` | 309, 372, 635, 651 | GO source reference: inspect command/data distinction; update active executable consumers, retain required historic data schema |
| `internal/unattendedbridge/bridge.go` | 39, 79 | GO source reference: inspect command/data distinction; update active executable consumers, retain required historic data schema |
| `ops/bridge-watch-supervisor/bridgewatch-install-v2.sh` | 14, 59, 139 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `ops/bridge-watch-supervisor/bridgewatch-uninstall-v3-guest-harness-test-v2.sh` | 32 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `ops/bridge-watch-supervisor/bridgewatch-uninstall-v3-guest-harness-test.sh` | 20 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `ops/bridge-watch-supervisor/link-pinned-python-bindir-v1.sh` | 2, 7, 13, 22, 23, 66, 80, 89, 95, 96 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v1.plist` | 50, 51, 52, 89 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v4.plist` | 42, 44, 49, 50, 53 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v5.plist` | 5, 25, 28, 34, 112 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `ops/bridge-watch-supervisor/pin-zeo-executables-v1.sh` | 10, 11, 12, 34, 50, 51, 105, 106, 135, 148 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `ops/bridge-watch-supervisor/pin-zeo-executables-v2.sh` | 21, 28, 60, 103, 105, 163, 164, 169, 170, 221, 231, 232, 233, 245, 246 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `ops/bridge-watch-supervisor/pin-zeo-executables-v3.sh` | 13, 20, 21, 54, 55, 97, 110, 111, 139, 142, 143, 182, 183, 186, 187, 190, 191, 213, 245, 246, 256, 264, 267, 276 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `ops/bridge-watch-supervisor/pin-zeo-executables-v4.sh` | 12, 51, 68, 71, 74, 93, 94, 104, 105, 108, 109, 144, 147, 148, 151, 152, 163, 167, 170, 187, 195, 206, 218, 239, 254, 276 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `ops/bridge-watch-supervisor/provision-dedicated-source-v1.sh` | 5, 11, 24, 25, 29, 33, 66, 88, 89, 90, 95, 96, 114, 115, 116, 122, 123, 129, 130 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `ops/bridge-watch-supervisor/provision-dedicated-source-v2.sh` | 8, 38, 43, 76, 100, 101, 102, 107, 108, 126, 127, 128, 134, 135, 141, 142 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `ops/bridge-watch-supervisor/provision-dedicated-source-v3.sh` | 6, 7, 14, 26, 29, 45, 78, 85, 89, 119, 120, 121, 126, 163, 164, 165, 175, 176, 182, 185 | OPS generation: newest supported pin/provision/plist/install must become Go-only; predecessors archive; G03 |
| `projects/README.md` | 8 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `projects/zeo-runtime.toml` | 7 | OPERATOR documentation: replace executable Python/uv installation or command snippets; preserve dated historical statements as history |
| `pyproject.toml` | 6, 30, 31, 32, 33, 34, 35, 45, 112, 113, 114, 118, 123, 129, 132, 139, 142 | PYTHON build/install metadata: archive/clean active configuration; extension or word alone is not implementation |
| `scripts/bootstrap-isolated-ci-v1.sh` | 7, 10, 11, 47, 49, 50, 51, 56 | BOOTSTRAP/SIGNING executable consumer: assigned follow-up; G03 |
| `scripts/bootstrap-isolated-ci-v2.sh` | 2, 8, 11, 12, 48, 50, 51, 52, 57 | BOOTSTRAP/SIGNING executable consumer: assigned follow-up; G03 |
| `scripts/bootstrap-isolated-ci-v3.sh` | 16, 19, 20, 115 | BOOTSTRAP/SIGNING executable consumer: assigned follow-up; G03 |
| `scripts/bootstrap-native-worker-v1.sh` | 31, 37, 38, 96, 97 | BOOTSTRAP/SIGNING executable consumer: assigned follow-up; G03 |
| `scripts/bootstrap-native-worker-v2.sh` | 56, 62, 63, 136, 137 | BOOTSTRAP/SIGNING executable consumer: assigned follow-up; G03 |
| `scripts/check_python_distribution.py` | 38, 47, 49 | Python distribution self-check source: archive; DIST replaces artifact policy |
| `scripts/check_test_host_safety.py` | 188 | Host-safety scanner source: archive; REPO retains Go test-host scan |
| `scripts/sign-zeo-binary-v4.sh` | 257, 265 | BOOTSTRAP/SIGNING executable consumer: assigned follow-up; G03 |
| `src/zero_employee/hooks_templates/cc-pretooluse-git.sh` | 8, 9 | INSTALLED template consumer: Go authoring/session hook template must replace fallback |
| `src/zero_employee/hooks_templates/cc-session-start.sh` | 8, 9 | INSTALLED template consumer: Go authoring/session hook template must replace fallback |
| `src/zero_employee/hooks_templates/cc-stop.sh` | 8, 9 | INSTALLED template consumer: Go authoring/session hook template must replace fallback |
| `src/zero_employee/hooks_templates/commit-msg` | 8, 9 | INSTALLED template consumer: Go authoring/session hook template must replace fallback |
| `src/zero_employee/hooks_templates/install.sh` | 7, 8 | INSTALLED template consumer: Go authoring/session hook template must replace fallback |
| `src/zero_employee/hooks_templates/pre-commit` | 8, 9 | INSTALLED template consumer: Go authoring/session hook template must replace fallback |
| `src/zero_employee/scaffold_templates/claude-settings.json` | 15, 45 | INSTALLED template consumer: Go authoring/session hook template must replace fallback |
| `testdata/python-corpus-sanitized/claude-md/CLAUDE.md` | 354, 518, 522, 523, 524, 614 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |
| `testdata/python-corpus-sanitized/ruling/RULING-379-go-successor-runtime-compatibility-boundary.md` | 13, 26, 27, 31, 41, 42, 46, 48, 52, 67, 68, 69, 71, 81, 90, 95, 102, 111, 113, 115, 123, 131, 142, 149, 155, 157, 169, 171, 172, 177, 179, 188, 197, 210, 213, 215, 218, 222, 234, 237, 239, 244 | HISTORICAL prose/fixture: retain provenance and golden data; archive any executable block rather than treating prose as a runtime dependency |

### Specific active consumer checks

- Git hooks `.githooks/pre-commit` and `pre-push` must invoke Go repository/governance checks. Replacing checked-in hooks alone does not update previously installed copies; installation and user-facing setup instructions must point to the new executable.
- `.github/workflows/publish.yml` currently builds Python distribution artifacts; the replacement release flow must publish qualified Go binaries plus the existing Swift app artifacts. `.github/workflows/ci.yml`, `zeo.yml` and `Makefile` must not transitively invoke the retired package.
- `src/zero_employee/hooks_templates/` and scaffold settings contain uv/virtualenv fallbacks installed into other repositories. Their Go embedded-template replacements need installation tests, and active docs must teach the replacement command.
- Ops pinning and provisioning revisions, bridgewatch installation/plists, isolated CI/native worker bootstrap and binary signing contain interpreter calls or expected Python bin directories. Preserve identity pinning, no-overwrite behavior, launchd service authority and refusal semantics while replacing execution; do not just remove the lines.
- App `test-operator-console-v1.sh` embeds orchestration replaced by `test-operator-console-v2.sh` and the Go support binary. Playground test revisions before v7 and window revisions before v12 are history after the latest caller is switched. `package-release.sh` and the DMG Python settings move together; `package-release-v2.sh` consumes the Swift layout.
- `internal/localci/retirement.go` embeds guest code and launches the interpreter; `internal/nativecourier/guard.go` historically embeds guard code; `internal/service/terminal_live_replacement_test.go` embeds a process fake. These require source-level code retirement, not only suffix checks. Other Go test references can be fixture text and need line review rather than blanket string deletion.
- Current getting-started, tutorial, contributing, releasing, runtime operations and seat-restoration instructions must use supported binaries. Superseded operational runbooks should be archived or explicitly point to the current Go-only replacement; an executable Python snippet remaining in a historical document is still source under this directive and belongs in the archive.

## Archive and final acceptance record required from integration

Archive the original source, tests, historical script chains, disguised sources, embedded original programs and Python packaging metadata in a separate repository with an explicit archival marker and read-only GitHub archived state. Preserve the baseline commit and blob identities above, license/history and an inventory linking each original path to its archive location. Prefer importing Git history or an immutable source snapshot with a verifiable source ref; a prose claim that files were moved is insufficient. This worker has created no archive repository and deleted no source.

Keep non-executable golden JSON and corpus data needed by native migration tests in the active repo with provenance. A historic generator can live in the archive without keeping Python installed or runnable in active CI. Retain original expected bytes; independent fixtures must not be rewritten merely to make the new implementation pass.

Completion evidence must bind one final candidate SHA to: (1) the complete Go verification gate in the approved isolated venue, (2) the family acceptance cases and explicitly accepted presentation changes, (3) the installed CLI/MCP/hook/CI path reaching the same Go implementations, (4) zero tracked Python source including disguised/embedded implementation and no interpreter execution consumers, (5) nested binary/app/release payload inspection, and (6) archive custody verification. Receiving-host and visual qualification remain explicit additional gates where the change affects those operations. A separate review record should attach those receipts; this inventory remains the immutable baseline manifest.
