# ZEO as Rod's operating application: portfolio, provisioning and execution

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

**Appended scope update, 2026-09-08:** The proposed default navigation and first-release sequence in sections 4 and 6 are superseded by `PRINCIPAL-RUNTIME-CLIENT-SERVER-AND-ISSUE641-CONTRACT-2026-09-08.md`. Issue 641 places the ratified shift plan in Today and preserves meeting-to-README-to-PR as the first proof; this report's source findings and terminal-independence objective remain evidence.

Principal zeo-runtime, under the Operator's continuing authority. Scope: source-grounded recon and an implementation sequence for operating development, media and education across organizations through zeo-app. This document does not claim the proposed integration is implemented or grant new actor authority. Companion stream: `operator-portfolio-provisioning` in the existing `zero-employee` corpus project, which governs both runtime and app.

The next product commission should make ZEO the place Rod opens projects, commissions and supervises work, answers decisions, inspects evidence, and handles recovery. An organization-wide board and an interactive console are both necessary. A read-only dashboard would leave execution outside the app; a terminal alone would leave Rod assembling the organization in his head.

## 1. Ground, evidence and existing work to preserve

The evidence distinguishes source presence, observed behavior, installed artifacts and product acceptance.

| Ground | Observed state |
| --- | --- |
| Freshly fetched runtime/app `origin/main` | `77f776f4801d9d6b530141609a1e80cb9faaea24`, merged PR94, including PR96 |
| Continuing runtime implementation | `24dc046489f93c73a528ae8ac5b1fca3ae33e46f`, PR97 OPEN; adds capacity and delivery operations but predates the final PR94 merge |
| App execution worktree | `785a305293800ee7cfa542b50e8708fe10dd7971`; its app tree is byte-identical to fetched main's app tree |
| Local runtime `main` checkout | `9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7`; unsuitable as the sole basis for current capability claims |
| Installed `/Applications/ZEO.app` | plist says bundle `org.zeroemployee.zeo`, version 0.2.0, build 1 |
| Separate worktree `app/build/ZEOOperator.app` | plist says `org.zeroemployee.zeo.operator-feasibility`, version 0.4.0, build 3 |
| Current filing worktree | existing `principal/zeo-runtime/recovery-20260907` org worktree; no additional branch or worktree created |

The installed app facts are metadata observations, not a claim about which app Rod launched or what its binary does. This recon did not launch an app, provider, daemon, or target project; did not modify another actor's worktree; did not inspect terminal contents or credentials; and did not rerun the previously accepted macOS canaries. Real interactive and visual acceptance remain future evidence.

Reproducible local evidence:

- `projects/zero-employee/evidence/operator-portfolio-recon-20260908-v1.json`: four selected local corpora, recorded board rows, source digests, app metadata, and an executed two-project collision probe. SHA-256 `a8b2a21e67c1d8abcc82feb6d60ee315da5a9ba46042319e7ccac27dc08002e8`. This file explicitly pins PR97's source, not the later merged app.
- `projects/zero-employee/evidence/operator-portfolio-merged-source-20260908-v1.json`: correction for remote-ref freshness, merged source digests, full inspected Swift app/renderer and console service source, and GitHub PR state. SHA-256 `c0b440f1a9895ca5cd1e055ffdb89fc7332388ad3e4f215dd3e89b6cff0a19f6`. Confirms the board functions used in the probe match fetched main exactly.
- `tools/stream-instruments/operator-portfolio-recon-v1.py`: private, read-only recon instrument with one exclusive output-file write. Source pin is deliberate; a changed source requires a new instrument revision. It verifies an empty board and reproduces the collision. It is not the provisioning implementation.

Reuse the preceding app Principal's `PRINCIPAL-ZEO-APP-EMDASH-RECON-AND-ROD-OPERATING-SURFACE-2026-09-07.md`, its SOW chain through 17, and issue614's Rev9 packet. That source recon already established Emdash's launch-context resolver, workspace inventory, concrete Git plan, PTY input/output, reconnect and provider capability mechanisms. This recon updates ZEO's current ground and extends the cross-organization integration; it does not repeat Emdash research or copy its code. Preserve the implementation and review work in PRs90/91/94/95/96 and pending PR97. PR637's app corpus record is merged.

## 2. What the bytes establish

Source references below use **M** for merged runtime `77f776f`, **P** for pending runtime `24dc046`, and **A** for app `785a305` (app bytes equal M). Line references describe those revisions.

| Operator job | Existing path and ground | Missing integration |
| --- | --- | --- |
| See recorded work | M `src/zero_employee/core.py:4866` builds board rows from SOW frontmatter; `orient.py:613` builds `zeo work --json`; `cli.py:346` assembles triage using ruling/successor logic | Runtime portfolio query and app consumer across registered corpora; no screen should scrape `STATE.md` or terminal tables |
| Understand freshness | M `orient.py:670` sorts declared `updated` dates; `core.py:4899` preserves them | Separate source freshness, last meaningful work event and observed actor state; declared PROGRESS is not process activity |
| Open an existing console | A `OperatorConsole.swift:173` owns the window and one selected runtime root; catalog task invokes `console.catalog`, snapshot task invokes `console.snapshot`; M `internal/service/console_view.go` calls the console-view store | Portfolio-to-seat navigation, provisioning, input, durable stream/scrollback handling and opening the normal installed app directly into work |
| Read actual terminal output | M `internal/consoleview/view.go` validates admission and process identity around `capture-pane`; A `ConsoleScreen.swift` renders the result through SwiftTerm | Renderer `send` and `sizeChanged` are empty; snapshots reset local screen state and are not a lossless terminal stream. Typing is visibly refused |
| Preserve readable observation | A renderer uses horizontal/vertical scrolling, accessible rendered cells and cursor positioning; A window shows expiry, repairs and bounded retry | Keep these already-built behaviors when adding interaction; avoid rebuilding or regressing them |
| Start actors with owned files | M `internal/terminalactivation/allocation.go:65` persists allocation intent and receipt; `workspaces.go:14` verifies assigned workspace identities; `restoration.go:17` carries restoration plans | A project-level operation resolving org/work repositories, intended seats, worktree ownership, bootstrap context and readiness |
| Bind identity and runtime files | M `internal/seatprofile/profile.go`; `src/zero_employee/provisioning.py:1` and `cli.py:2841` integrate local bundles with guarded Python seat launch | Unified project configuration, credential readiness and app-led authentication. Python bundle provisioning and Go managed consoles are separate consumers today |
| Know seat authority | M `internal/organization/organization.go:21` has organization/project identity, declared seats and binding epochs; `cmd/zeo/organization.go:20` requires explicit declaration and journal paths | Durable links among catalog project, seat, actor incarnation, console admission and workspace. A pane name is not a binding |
| Act on work and decisions | M coordinator exposes lifecycle, attention, meeting/action, knowledge and document-change operations; native organization CLI exposes packets, sessions, attempts and checkpoints | Typed, scoped app APIs and human decisions with evidence. A general raw-method executor is not a product interaction |
| Anticipate capacity and recover work | P `internal/service/capacity.go`; `coordinator.go:430`; `operations.go:23` aggregates capacity, deliveries, execution receipts and recorded operator minutes | PR97 integration, real policy/profile setup, app attention and account ceremony. Forecasts depend on sufficient fresh observations; accepted business outcomes remain null |
| Deliver and inspect GitHub work | Existing guarded workflow submissions and delivery journal; P daemon delivery queue consumes compiled authorized candidates | In-app diff/PR/check/review views, preparation of actionable candidates, verified acting identity and result reconciliation |
| Produce and inspect business artifacts | App meeting library and transcript/summary persistence exist; runtime meeting/knowledge/document-change methods exist | Artifact-to-commission linkage and real end-to-end app calls. Local transcripts are not automatically organizational memory |

The ordinary app entry point opens first-run/meeting work. The latest operator build uses a separate conditional `@main` at A `ZEOPlaygroundApp.swift:3`, which avoids initializing meeting storage merely to view consoles. Preserve that correction when composing one application. `app/README.md` still says there is no runtime adapter, although the operator build has a real console socket adapter: this is documentation drift, not evidence that the console work is absent.

`projects/registry.toml` and `scripts/check_project_registry.py:85` describe the monorepo's runtime/app path ownership and verify targets. That registry is **not** Rod's cross-organization project catalog. Likewise, `organization.Project` is an authority declaration, not a discovery catalog. Do not overload either silently.

## 3. Live corpus observations and a reproduced projection defect

The following are current **recorded-work projections from selected local checkouts**. They are not a count of running actors or a complete inventory of Rod's organizations. Checked-out branches and older main snapshots are retained in the evidence; unmerged work elsewhere can change the answer.

| Local corpus | Streams reported | Recorded active | Recorded paused | Recorded blocked | Open intakes |
| --- | ---: | ---: | ---: | ---: | ---: |
| zeroemployeeorg/org at `c7080853` | 365 | 18 | 94 | 3 | 0 |
| ducktyper-ai/org at `3276dad` | 18 | 5 | 1 | 0 | 0 |
| profrodai/org at `31eaa1c` | 74 | 2 | 20 | 0 | 1 |
| org-rasahq at `166af81` | 23 | 15 | 2 | 0 | 17 |

Zeroemployeeorg reports three dark/pre-schema items; profrodai reports two. Unknown items must remain visible as incomplete coverage. Directory enumeration also finds `profrodai/org/projects/projects`; a directory name alone is insufficient enrollment evidence.

QuackTutorial's only projected row is `quacktutorial-cold-start`, FINDING, dated 2026-08-17. The document explicitly completed five of ten survey items. Present “Last recorded assessment: 17 August; current activity unknown,” with its source, rather than guessing “abandoned,” “healthy,” or “running.” Its implementation checkout is clean main at `9c6e07e`; that does not establish project delivery or actor presence.

**Observed defect:** `board_rows` groups with `streams.setdefault(sid, ...)` at M `core.py:4890`; the key excludes project. The executed probe supplies one `shared` stream in project alpha and one in beta, and receives **one row**, selecting alpha. Both inputs are individually valid SOW shapes. The empty-input probe returns `[]` as expected.

Actual collisions include `master` across ducktyper/quackverse, `session-handover-2026-08-21` across ducktyper/zeocore, and `build` across profrod-site/zeo. The final instrument filters to SOW genre; an earlier exploratory grouping included non-SOW artifacts and is not the counted evidence. An unresolved legacy `arch-sep` project is a separate data-quality case, not permission to guess its owner.

Consequently the table above reports existing tool output, not a certified count of distinct project streams. Concatenating all corpus files into one `board_rows` call would amplify the defect. The implementation must use `(organization_id, project_id, stream_id)` and keep the source corpus/revision. Audit ruling resolution and successor joins too; fixing only the visible row key is insufficient. `orient.py:654,666` additionally emits `project: '-'` for some waiting items, so the current JSON is not an adequate cross-organization identity contract unchanged.

## 4. Product shape for Rod

Use a stable native shell with three connected destinations, keeping the operator's selected project and work context across navigation:

1. **Portfolio.** All organizations, searchable projects, and filters for Needs attention, In progress, Paused and Needs an update. Show project purpose/current outcome, last meaningful event with its source age, accountable seat, next concrete action, and source connection state. Do not make worktrees or terminal panes the primary navigation. Empty projects, paused work and unavailable organizations remain discoverable.
2. **Project workspace.** A project header, continuing seats and current commissions; the live seat console beside the selected brief, diff, transcript or deliverable. Open project, Resume principal, Inspect work and Resolve decision are ordinary actions. The UI supplies its current context; Rod does not paste paths or bootstrap doctrine. A project can have several repositories, and a commission can require no writable checkout.
3. **Attention inbox.** Decisions, blocked work, lost connections, handovers, quota/authentication requests, delivery failures and preservation problems. Every item has affected organization/project/seat, evidence, timing, owner, and an action or an explicit unavailable reason. Group one shared-account problem across its affected projects without duplicating quota percentages or hiding scope.

A compact native table, restrained status text, consistent selection and progressive detail are the starting design recommendation. Specific layout, contrast, typography, keyboard navigation, VoiceOver and 13-inch readability require rendered acceptance by Rod; this document supplies no aesthetic PASS. Terminal snapshots, protocol names and receipt hashes belong in inspection details rather than the main user journey.

The ephemeral-software layer composes the work-specific center/detail surface from supported native components and admitted actions: a development diff, lesson preview, article approval or recording transcript. Organization identity, navigation, meaning of status and authorization remain stable. Existing synthetic Windsor quote and model-generated meeting summaries do not prove arbitrary surface composition is wired.

## 5. Integration contracts to implement

### Project catalog and projections

Add a first-class operator catalog of stable organization/project IDs, display names, corpus locations, repository bindings, runtime locations, configured seats and bootstrap references. Keep public/governed declarations separate from private host paths and credential references. Discover candidate roots from explicit enrollment and known mappings; do not crawl every home directory or enroll every GitHub repository automatically. A renamed organization or duplicated project slug must retain identity; selection by short name must reject ambiguity and offer scoped resolution.

Serve one versioned portfolio projection through the runtime for the app and CLI. Reuse the canonical parser/classifiers through a narrow structured adapter initially, with parity tests, rather than reimplementing doctrine in Swift or scraping CLI prose. This adapter must be read-only; `zeo board` writes a local STATE file and is not a query API. Later replacing the Python projection engine requires explicit migration/parity evidence.

Each result needs stable identity, source references and revision, observed time, source updated time, coverage/errors and typed status facets. Keep declared work state, observed actor state, evidence freshness, preservation/delivery and accepted outcome distinct. Derive “Needs an update” from an explicit project/commission cadence and expected next checkpoint; missing policy yields unknown timing, not an invented universal staleness deadline. Deliberately paused work must not be flagged stalled solely by age.

A last-good cache stays readable during failures with an obvious timestamp and connection warning; stale evidence cannot authorize an action. Isolate failures per organization/project. Duplicate enrollment of one Git common directory must not double-count branches as projects. Canonical committed trunk is the default recorded-work source, but active registered worktrees/branches must be represented separately as pending records so a Principal's committed unmerged brief is not invisible. Never mutate foreign checkouts to refresh the board. Fetching and reading remote refs is a distinct observed source with its own freshness.

### Provisioning and opening a project

`zeo project quacktutorial` and the app's Open project action should resolve the same runtime operation. Opening an already-ready project attaches to existing owned resources. First setup compiles a durable plan from the configured project and records each effect before progressing: resolve configuration, check prerequisites, allocate required workspaces, bind permitted identities, resolve runtime files/secrets, prepare doctrine/handover context, launch or adopt the intended actor, verify its binding, and open the console. Suggested operation names are a design proposal, not currently shipped CLI syntax.

The project default can start Principal and prepare the other seat views. Do not require all agents or all credentials for the one seat being used. The legacy Python script verifies three GitHub profiles and always makes four panes. The native authority declaration currently requires exactly operator/principal/master/sparring, whereas the legacy layout is master/sparring/principal/steward. Resolve display seats versus authority seats explicitly before making that roster configurable; adding Steward to the authority schema is not implied by creating an idle pane.

Reuse allocation receipts, exact Git/common-directory identities, immutable launch intent, process incarnation checks and existing admission/rotation control. Use an operation identity scoped to project/seat/attempt so retries after a crash reconcile rather than spawn duplicates. Similar session names on different orgs or sockets must not collide. Adoption of existing terminals needs verified mapping and a supported interaction path; it cannot silently take over, rename or kill another actor.

Provision references to approved credential stores and runtime bundles; never serialize raw secrets into project manifests, SOWs, prompts or issues. Show actual account verification separately from profile names, provider quota and GitHub transport authorization. Missing login should produce an in-app action opening the provider's supported authorization interface, then resume the same operation after verification. Provider-required browser/system authorization is compatible with eliminating routine terminal use. An account change affects every actor sharing its credential context and requires coordinated handover/reverification, not global logout from a project button.

Bootstrap should resolve the project Principal's role, current charter, handover chain, inbox and filing destination mechanically. QuackTutorial currently lacks local Principal boot documents; the provisioning bundle must provide a versioned, explicit doctrine reference or governed distribution, rather than making Rod paste another org's paths indefinitely. Record readiness stages separately; a shell, running model and admitted organizational actor are different achievements.

### Interactive consoles and safe control

Add a real bidirectional terminal transport through the runtime. SwiftTerm already exists; retain the native renderer and validated snapshot fallback. Trace key/paste/interrupt and resize from app through the socket to the exact bound process, with output returning to the same view generation. Define reconnect acknowledgement and ambiguous-input behavior; do not promise exactly-once shell execution or blindly replay input after losing an acknowledgement. Preserve scrollback, alternate screen, Unicode, selection/copy and interactive provider prompts.

Closing a window detaches its view. Stopping an actor, retiring a seat, archiving work and retiring a worktree are separate actions with fresh ownership checks. Input is an action with the attached actor's powers; it is not approval of a governed business outcome. Capability advertisement should distinguish view, interact, launch, recover, review and publish. Retain unavailable or expired resources in the project inventory with reasons even when they cannot appear in the admitted-console list.

### Business controls, evidence and continuity

Connect the existing attention, lifecycle, knowledge, document-change, capacity and delivery operations to scoped app clients. Each decision should bind the displayed evidence/revision, acting identity and allowed effect, and show its resulting receipt. Preserve independent review and protected branch requirements; the app should guide and reconcile them, not silently bypass them.

Expose committed/local, remotely preserved, integrated, delivered and accepted states distinctly. Include briefs/SOWs in the artifact viewer early: their poor visibility and fragile filing are already an observed departure from ZEO. Worktree cleanup requires current ownership, unique-byte preservation and integration evidence; an old branch date is never deletion permission.

PR97 supplies useful capacity and operating measurements but no complete automatic account-selection or accepted-outcome system. Integrate it with the later app main before deployment and rerun the combined gates. Show forecast range/confidence/source age where supported, handover readiness, affected projects, required operator action and post-auth resumption. General long commissions need durable goals, acceptance criteria, checkpoints, pending-effect reconciliation and successor continuation. A completed turn or certified merge is not accepted business work.

## 6. Implementation sequence and observable acceptance

These are slices of the complete app-only operation objective, not a proposal to declare success after a dashboard.

| Slice | Runtime and app deliverable | Required proof |
| --- | --- | --- |
| 0. Establish one current product baseline | Preserve merged console work, reconcile PR97 against current main, identify installed app/runtime source versions, adopt one release/update path | Installed normal app and daemon report compatible source versions; existing observation, meeting and recovery checks stay green |
| 1. Portfolio visibility | Namespaced board/ruling joins, enrolled org/project catalog, read-only projection API, native portfolio/project navigation | Two orgs with the same project slug and two projects with the same stream remain distinct; four real selected corpora visible; unavailable/empty/unknown states explicit; unmerged active filings identified |
| 2. Open project and operate Principal | Idempotent project provisioning plus app action, required-seat credential setup, bootstrap packet, interactive terminal | Rod opens QuackTutorial, starts or reconnects its Principal, answers an interactive prompt, inspects its committed brief and switches projects without terminal setup |
| 3. Supervise and accept work | Attention inbox, evidence viewers, scoped decisions/GitHub actions, preservation and cleanup controls | A real development commission and a real media/education commission progress through evidence and acceptance in the app; stale decisions refuse; remote results are read back |
| 4. Sustain operation | Capacity warnings, credential ceremony, actor rotation/continuation, restart/sleep/offline recovery, operating report | A long-running commission survives actor rotation and app/runtime restart with no duplicated external effect; account changes preserve pending work; unknown quota is not presented as a deadline |

Slices 1 and 2 form the first usable release. Do not defer interaction behind completion of every governance screen. The UI and runtime must be exercised together at every slice; a socket endpoint without a consumer and a view backed by fixtures both fail the acceptance path.

Failure and edge matrix: zero organizations; project without a repository; same slug in two organizations; repeated stream IDs; duplicate enrollment; malformed SOW; ambiguous ruling linkage; unreadable corpus; dirty/unmerged work; renamed or missing worktree; existing unowned tmux session; different sockets; expired/replaced process; double-click/retry provisioning; crash after allocation before receipt; missing credential for an unused seat; stale account telemetry; scope change while a decision is displayed; long terminal output; bracketed/multiline paste; lost input acknowledgement; app quit/reopen; daemon crash; host sleep; machine restart. Machine restart recovery is not tmux process persistence.

No runtime schema or user-facing command is implemented by this recon. The next implementation starts by reproducing the identity collision as a failing regression and specifying the catalog/projection contract, while retaining a single path to the QuackTutorial interactive acceptance test.

## 7. Controlling and product acceptance

The controlling view should connect planned outcomes and checkpoints to observed work, accepted results, variance reasons and corrective decisions. Do not use commit count, green CI count or terminal activity as business performance. Reuse existing remaining-work trends, plan/actual reporting and attention records, but state their coverage.

Track routine jobs completed in app; manual relay count; time spent resolving decisions and login; forecast lead time versus actual exhaustion; lost or duplicated effects; unpreserved artifacts; unclaimed workspaces; failed reconnects; age of unresolved attention; and acceptance latency. Operator time contains only recorded interventions until more measurement is deliberately introduced. Shared-account quota is one resource; API spend, subscription quota, context capacity and CI minutes remain separate measures.

Add a lightweight “I had to leave ZEO” record: attempted job, org/project/work item, missing capability or recovery reason, destination, time lost and follow-up. Do not infer every other application use is a failure. The target here is no routine dependency on iTerm or direct tmux commands, including installation, project boot, handovers and recovery. Provider browser authorization may remain an explicit external step returning to the same app flow.

Run a complete operating day across real projects, then the prior three-day routine-operation trial and a long-running recovery trial. The prior 80% routine-operation milestone is intermediate evidence, not satisfaction of Rod's exclusive-app objective. Final acceptance requires every agreed routine job in the app, zero routine terminal departures for that set, and successful interruption/recovery without lost work. Rod judges readability and usability; automated checks establish behavior and integrity.

## 8. Recon limits and continuation

This is bounded local source/projection evidence, not a production fleet-health audit. Four known corpora were sampled; more organizations and hosts need explicit enrollment. Existing checkout selection and projection collisions limit the counts. Remote PR state was refreshed; project issue/backlog status, live provider authentication and account privileges were not comprehensively audited. Previously supplied app screenshot/canary verdicts are preserved as prior evidence, not rerun or self-accepted here.

Read-only command corrections during recon: several guessed documentation/module filenames did not exist; narrower `rg --files` discovery replaced those guesses. `zeo sow --help` is unsupported; the authoring implementation supplied the actual API. Initial origin/main was stale and was fetched before final app conclusions. None of these failed probes is credited as evidence of missing behavior.

All decisions and findings from this recon are filed in this record and its companion SOW. Continue in the existing Principal integration lane; do not discard another seat's branches, recreate the console or capacity implementations, or treat this report as a completed app-only workflow.
