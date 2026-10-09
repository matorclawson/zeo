# Archived Runtime ideas: preservation and implementation decisions

2026-10-09. Source comparison: Runtime main `8ab0e44ce54bc0a82c1a5eafbdd3c9040c354b85`. Ports: `f5038a42f33e54a1ed516d5b99d5cd79962908f6`; candidate after release declaration `fde3836f1e8340d8c7bd5b835a25f3b12505a915`, tree `455e72f11877535431b8f272c39073dcdee78dec`.

The earlier inventory retained too many rows as “evolved source” without a design decision. This follow-through considers all **301 commits / 251 patch families**, records the idea worth keeping, its current successor, the reason against importing old code, its owner and named regression evidence. Fifty additional commit instances duplicate stable patches; their provenance remains separate. Nothing is deleted from the fourteen exact remote archive tags; all 444 previously outside-main commits remain preserved.

The useful Runtime code has been adapted to today's request shape in a small eight-file commit. This report does not claim whole-patch semantic equivalence from function names, test presence or selected passing controls. Historical records remain evidence; an expired operation recipe never becomes fresh authority.

## Concrete decisions

| Decision | Commits | Result |
| --- | ---: | --- |
| PRESERVE_HISTORY_RETIRE_EXECUTION | 78 | Retain documentary lineage; dated grants/recipes inactive. |
| KEEP_EXACT_CURRENT_STATE | 32 | Exact final blobs/deletions already present. |
| KEEP_CURRENT_OWNER_SUCCESSOR | 4 | App installer/staging successors; no Runtime restoration. |
| KEEP_CURRENT_SUCCESSOR | 131 | Keep today's Runtime safety/tooling successor and test intentions. |
| POMAR_CONFIRMED_RETIRE_EXECUTOR_KEEP_PROTOCOL | 4 | Owner confirms old executor unnecessary; preserve protocol controls. |
| RETIRE_CONFLICTING_POLICY | 2 | Do not restore transport-induced hold or four-worker policy. |
| PORTED_WITH_REGRESSION | 2 | Shared source bound and safe stack-base refs implemented. |
| KEEP_SAFETY_CORE_RETIRE_DATED_RECIPE | 46 | Keep acquisition/resource/custody core; dated host recipes inactive. |
| CURRENT_APP_SUCCESSOR_AND_ACCEPTED_HARDENING | 2 | Keep corrupt-model successor; App accepts explicit helper hardening. |

Machine-readable complete decisions: [CSV](idea-decisions-v2.csv), [JSON](idea-decisions-v2.json). Every row retains changed paths, containing archive tags and its original subject. The JSON maps individual changed-test names to new PASS/SKIP/NOT_RUN observations. No anonymous “review later” disposal is used.

## Ports and fresh controls

**Shared native source ceiling, archived `4b9e0f84e4dc`.** Host source intake already permits the shared 1 GiB complete-source ceiling; protected native admission still rejected above 256 MiB. Receiving protocol now imports the existing constant. The regression passes framed host requests through protected validation at 256 MiB, +1, 456 MiB and 1 GiB; it rejects above the ceiling, negative/empty run requests and nonzero observation sources. No GiB fixture allocation or live capacity/installation change.

**Safe stack bases, archived `21d4087d237c`.** Host preparation and protected admission now share a conservative short-base validator. Safe slash-separated bases retain exact destination/base SHA. Controls reject arbitrary refs/revisions, HEAD, traversal, hidden/empty/.lock components, shell metacharacters and overlength; different base names have different request identities, and tampering under an old ID fails. Workflow release commands are unchanged.

In an owned disposable test checkout under ENG-UK UID504 shared lock, precisely the four implementation files were reversed while keeping the new tests: **all four regressions compiled and failed**. The implementation was restored, frozen candidate tree rechecked, and **all 56 top-level tests across nativeci/nativecontroller passed with race/count1**. Current successor controls ran serially with two-worker Go bounds and the same lock. Of 365 selected entries, **356 PASS, 2 SKIP, 6 platform/build-tag exclusions and 1 TestMain harness**. The 26-package successor invocation completed exit0; including the two full native packages there are 28 packages. Names and log SHA-256s are in [test accounting](test-accounting-v3.json) and [completion](completion.json). Native administrator-dependent skipped controls and Linux-only containment/xattr tests are not claimed passed.

Initial exact-head gate for f5038a42 FAILED2 at release-fragment admission before tests: the fragment lacked `kind: patch`. The ordinary follow-up fde3836f adds only that declaration; every Go blob is identical ([source continuity](source-continuity-v1.json)). Fresh unchanged fixed gate and trusted publication are recorded separately in qualification-v2. Neither the staged-tree run nor the failed v1 receipt qualifies the corrected head. A preparatory SSH option typo also refused before any CI attempt; its NOT_RUN evidence is retained. Prior receipts remain historical.

## Exact-head release result and review

[Runtime PR239](https://github.com/rodriveracom/zero-employee/pull/239) is OPEN at **fde3836f1e8340d8c7bd5b835a25f3b12505a915**. Fresh signed unchanged `make verify-publish RELEASE_BASE=origin/main` passed against **8ab0e44ce54bc0a82c1a5eafbdd3c9040c354b85**; request `fa458d1b222424a12d0ad0ddac69d16f57ae55af138ed2932b429de44e55f7cd`, plan `ea73a90e5bc20e1910cc521c9996669beeca967bbdf09c68e7ac7b44c45d051b`, source `939bb34dfbf1def88060c624762477d23491178644a223416832b4ac48e96f10`, log `42579c9728f669dd8f57157ba72c0bf9bbcb2b6afdca40b617f2458ba28475a8`. Content/format/build/vet, Darwin build/vet and both changed packages' race checks passed. This is the prescribed publication gate, not a full-project/runtime/installer verdict.

Five additional recovered team/API/CLI regressions passed under the same admitted owner lock: exact successor routing, preserving surviving actors, peer/selector refusal, fresh coordinator replay, retired replacement/replay and explicit provider selection. [Receipt](recovered-team-api-completion.json). Source continuity binds that checked implementation to the release-only corrected head.

Trusted publisher first refused `codex/` branch naming (`ci.publish_ref_denied`), then published the same qualified commit through the existing `principal/` convention. This is source ref naming, not runtime role/admission. No force, hook/policy bypass or head change. Shared holder41168 released normally after terminal results, verified local copies and an owned-scope cwd/executable census with no remaining candidate/test process. [Release proof](lock-release-proof.json).

## Owner decisions and boundaries

**Pomar:** `ans_f9b4d3b0fb774ccd` confirms that no historical server-candidate executor restoration is needed for the current native delegate contract. Keep same-attempt resume, signed result/log and non-verdict uncertain-start/refusal requirements. Current signed control-socket client and fresh selected tests survive; existence of a client does not imply the retired route executes. Any future narrow adapter needs current explicit caller/class/host bindings. RT answered `ans_44c231f68d4dfaac`. No owner socket/job/login was touched.

**App:** independent source read of main `087411c373da0c06c5839c7bf1c23622d6415ddd` confirms wrong-length/exact-length corrupt-model refusal before the loader, actual AliasRecord path/device/inode controls and owned venue scripts. Five relevant source files have the same blobs as owner-qualified `abe5f531cb2d2f200ba00ad1dcecf1c879c606ae`; this is file continuity, not a fresh gate on merged main. Owner-reported gate log `da1a7780…` remains owner evidence. No App inference, installer/APFS venue, mount, signing or GUI qualification was performed by RT. [Source continuity](app-source-continuity-v1.json).

App replies `ans_86445f4c9aa38cfa` / `ans_cfc2fbcbd01bd05d` adopt owned Process separation, with a concrete App-only hardening follow-up: tiny helper abnormal exit, cancellation, ignored TERM and output overflow; finite terminal result, own-child reap, private scratch cleanup, unrelated sentinel preservation and explicit environment/descendant assumptions. Current runner has no wall deadline/TERM escalation/hard output containment; it is not an OS sandbox or fully bounded boundary. App SOW90bh/SOW91bi are **PREPARED-UNFILED**, not integrated or PASS. RT answered `ans_84333ad0039649e5` / `ans_039242f88b1b1b4c`. No old App source or staging is returned to Runtime.

**LEDGER/Messenger:** exact archive/records remain add-only; SOW75 publication f0143a5f was queued by LEDGER, not yet independently observed integrated. The separately owner-reported Codex queue wake is a Messenger mechanism, not Runtime admission. RT acknowledged its expected working directory and will coordinate exact thread/generation bindings before any Runtime wake-adapter replacement. Communication store/transaction ownership stays Messenger; execution state, reseating, heartbeat, custody and resource authority stay Runtime.

## Design decisions by area

### Architect observations and explicit Operator intent

Owner: Runtime. 15 commit instances / 12 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep redacted native custody, actionable observations, resource references, UTF-8 intent preservation, and exact canonical receipt reconciliation. An observation never dispatches a turn or creates approval. Keep offline approval production separately bound to reviewed payload and signer, not candidate self-approval.

**Against the old bulk port:** Retire dated proof prerequisites and historical rendered output as execution instructions. Do not revive old command routing or infer a useful answer from an empty accepted receipt.

Current Runtime anchors: `cmd/zeo/architect.go`, `cmd/zeo/architect_recovery.go`, `internal/operatorinteraction/reconcile.go`, `internal/custodianrecovery/offline_approval.go`.

Full per-commit provenance and current test evidence: JSON group(s) `cmd/zeo`.

### Acquisition custody, resource accounting and bounded observation

Owner: Runtime. 46 commit instances / 34 patch families. Decision: `KEEP_SAFETY_CORE_RETIRE_DATED_RECIPE`.

**Keep/adapt:** Keep exclusive descriptor/inode backing identity; original executable and namespace binding; whole-disk identity; durable pre-permit intent; supervisor on the control filesystem; directly owned-child cancellation and drainage; bounded external absence observation; explicit uncertainty. Preserve cumulative net-loss and growth high-water accounting, sample-gap/clock holds, quota without double reservation and independent-project progress.

**Against the old bulk port:** Retire dated host/volume/window/SSH diagnostic recipes from new execution. Capacity measurements and expiry are not permission or termination. No fallback to credentials, guessed path, PID-only kill, budget reset, renewed allocation or repeat of possibly dispatched work.

Current Runtime anchors: `internal/bootstraptools/native_window_monitor.go`, `internal/bootstraptools/native_acquire_supervision.go`, `internal/bootstraptools/native_acquire.go`, `internal/bootstraptools/native_acquire_observe.go`.

Full per-commit provenance and current test evidence: JSON group(s) `cmd/zeo-bootstrap`, `internal/bootstraptools`.

### Execution ownership independent of provider-process exit

Owner: Runtime. 2 commit instances / 2 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep the restricted Linux single-process helper, executable digest pin, exclusive durable execution identity, pidfd ownership fence, append-only evidence, bounded cancellation, and stop proof before separately admitted new execution. Keep independent-project/expiry adversarial controls.

**Against the old bulk port:** Do not equate provider exit, deadline or caller cancellation with descendant containment or external effect success. Darwin explicitly refuses this containment capability. Linux-only tests remain NOT_RUN in this Darwin qualification, not silently passed.

Current Runtime anchors: `internal/boundedtool/runner_linux.go`, `internal/boundedtool/containment_linux.go`, `internal/boundedtool/containment_other.go`, `internal/boundedtool/lifecycle_linux_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/boundedtool`.

### Exceptional recovery with explicit scoped approval

Owner: Runtime. 11 commit instances / 8 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep durable intent and canonical production reservation, exact predecessor expiry and successor binding, relay authority, private independent fixture roots, late-successor refusal and foreign-key refusal. Offline producer pins reviewed payload/key; executor remains distinct from approval and registration.

**Against the old bulk port:** Do not restore an old approval/qualification packet or grant authority from a fixture. No recovery over unresolved custody, invented successor or replay after a lost reply.

Current Runtime anchors: `internal/custodianrecovery/recovery.go`, `internal/custodianrecovery/canonical.go`, `internal/custodianrecovery/offline_approval.go`, `internal/custodianrecovery/recovery_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/custodianrecovery`.

### Refuse CI dispatch when the frozen head lacks its base

Owner: Runtime. 1 commit instances / 1 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep head/base ancestry check in the source mirror and a specific behind-main diagnostic before dispatch. Freeze binds the exact head/base; an unknown ancestry result remains a refusal.

**Against the old bulk port:** Do not restore redispatch of a stale manual server range or hardcode a base name. A manual worker cannot pass a range it did not receive.

Current Runtime anchors: `internal/delivery/server_behind.go`, `internal/delivery/server_lifecycle.go`, `internal/delivery/server_retention_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/delivery`.

### Durable command/process incarnation and evidence fences

Owner: Runtime. 25 commit instances / 19 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep exact endpoint-run/incarnation checks across controllers; serialize readiness persistence; capture stop target before I/O; move stalled provider operations off shared transactions; isolate transitions; retain unknown process/tool custody and late-start ownership. Keep fresh post-recovery commands and unrelated-seat controls. Preserve the single-writer evidence aggregate: frozen jobs, postings, outbox and receipts with authority checked within the commit fence.

**Against the old bulk port:** Do not restore older partial transaction shapes, same-conversation independent fixtures, PID-only stop, timeout-as-exit or late outcomes retargeted to a successor. An outbox row is not an actor receipt.

Current Runtime anchors: `internal/lifecycle/provider_custody.go`, `internal/lifecycle/incarnation.go`, `internal/lifecycle/evidence_transaction.go`, `internal/lifecycle/supervision.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/lifecycle`.

### Canonical review intent separate from forge outcome

Owner: Runtime. 1 commit instances / 1 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep bounded inspection of proposals and authorisations, reconstructing and comparing the exact explicit confirmation binding; no provider call or renewal during observation.

**Against the old bulk port:** Do not describe submission intent as approval or observed merge. Do not alter canonical review data during inspection.

Current Runtime anchors: `internal/meetings/inspect_reviews.go`, `internal/meetings/inspect_reviews_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/meetings`.

### Proof dispatch uncertainty and observation after execution expiry

Owner: Runtime. 4 commit instances / 4 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep exclusive fsynced dispatch intent, bounded caller return without losing transport custody, exact-request authenticated observation even after execution expiry, protected inherited-input deadlines, and signed result/log binding. Proof collection is not accepted qualification.

**Against the old bulk port:** Do not redispatch after timeout/lost reply, accept late completion as fresh authority, discard a live transport, renew an expired packet or install candidate tooling as part of source review.

Current Runtime anchors: `internal/nativeci/bootstrap_proof.go`, `internal/nativeci/bootstrap_proof_test.go`, `internal/nativecontroller/controller.go`, `internal/nativecontroller/controller_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/nativeci`, `internal/nativecontroller`.

### Scoped policy admission, revocation and canonical read-only inspection

Owner: Runtime. 3 commit instances / 3 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep existing authenticated Operator policy acts, exact proposal/approval scope and revocation. Inspection preserves CURRENT/RECONSTRUCTING/AMBIGUOUS outcome states and bounded cycle handling, observes work/reviews without model turns or repair.

**Against the old bulk port:** Do not convert an observation, old approval or model interpretation into work/admission authority. Do not truncate long/corrupt outcome chains to invent a healthy result.

Current Runtime anchors: `internal/operator/recovery.go`, `internal/operator/inspect.go`, `internal/service/recovery_admission.go`, `internal/outcomes/inspect.go`, `internal/outcomes/store.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/operator`.

### Durable private Operator intent and exact Architect response

Owner: Runtime. 3 commit instances / 2 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep durable send fence and exact canonical command/injection/receipt identity reconciliation. An accepted empty receipt stays SENT with response unavailable; later text may attach only to that identical receipt. Read/reconnect never dispatches again.

**Against the old bulk port:** Do not manufacture an answer, resend an uncertain operation, or use a viewing locator as an authority binding. Operator engages Architect, not an actor role.

Current Runtime anchors: `internal/operatorinteraction/store.go`, `internal/operatorinteraction/reconcile.go`, `internal/operatorinteraction/reconcile_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/operatorinteraction`.

### Independent supervision, startup recovery and custody-preserving shutdown

Owner: Runtime. 22 commit instances / 20 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep durable start reservation before native launch, claim of exact incarnation, authority recheck after I/O, independent supervisor lanes, recurring checkpoint/escalation duties and inspection availability. Shutdown fences ingress, drains owned callbacks/providers, retains unresolved owners after caller deadline and reconciles late starts before releasing custody. Keep authenticated message session/ack/answer adapter over Messenger, not a second communication store.

**Against the old bulk port:** Do not restore early global blocking, restart over unknown predecessor, release daemon/run fences on timeout, treat stop acknowledgement as termination, or move messaging transaction ownership back into Runtime. Recovered work extends current state-machine boundaries.

Current Runtime anchors: `internal/service/shutdown.go`, `internal/service/native_recovery_adapter.go`, `internal/service/supervisor_isolation.go`, `internal/service/standing_recovery.go`, `internal/service/message_gateway.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/service`.

### Atomic broker effects, heartbeat fairness and bounded recovery

Owner: Runtime. 9 commit instances / 9 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep policy-guarded durable enrollment before initial lease; bind budgets to admitted root; refuse missing/changed journals; persist uncertainty before effects; one atomic fenced snapshot for idempotent result/effect; dependency and same-resource unknown holds; compaction preserves deduplication. Keep sequenced heartbeat observations, fair independent schedules, crash/lost-ack/clock-rollback/revocation adversarial controls.

**Against the old bulk port:** Do not restore arbitrary effect callbacks inside the broker snapshot, reset budgets by moving roots or re-enrolling, release custody on detach, or turn uncertain effects into retries. Heartbeat failure is suspicion, not predecessor departure proof.

Current Runtime anchors: `internal/standingrecovery/recovery.go`, `internal/standingrecovery/canonical.go`, `internal/standingrecovery/supervisor.go`, `internal/standingrecovery/canonical_test.go`, `internal/standingrecovery/protocol_model_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/standingrecovery`.

### Recovered team API: explicit provider selection and successor routing

Owner: Runtime. 1 commit instances / 1 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep exact provider choice/source-spec digest, role-specific catalogue selection, retained replacement plan, generation fencing and effective successor spec. Current startProjectSeats routes only replacement, and current repeated-start test preserves surviving actor identities and starts one successor.

**Against the old bulk port:** Do not bulk restore the dirty snapshot, launch the original retired spec or replace surviving seats. Provider vendor/model observations remain metadata, not seat authority.

Current Runtime anchors: `internal/terminalactivation/seat_provider_replacement.go`, `internal/terminalactivation/seat_replacement_provision.go`, `internal/terminalactivation/provider_selection_test.go`, `internal/service/project.go`, `internal/service/project_start_replacement_test.go`, `cmd/zeo/terminal_provider_selection_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/terminalactivation`.

### One physical path resolver for org checks

Owner: Runtime. 4 commit instances / 2 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep shared physicalpath resolution through missing components, physical symlink prefixes, dot-dot, repeated links and cycle refusal. Both doctrine and brief validation use the same core with independent caller controls.

**Against the old bulk port:** Do not restore the duplicate doctrine-local resolver or replace physical identity with lexical cleaning.

Current Runtime anchors: `internal/physicalpath/resolve.go`, `internal/physicalpath/resolve_test.go`, `internal/doctrinecheck/check.go`, `internal/orgbriefcheck/command_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/doctrinecheck`, `physical-path`.

### Independent Go brief checking for CLI and worktree callers

Owner: Runtime. 2 commit instances / 1 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep the Go checker and caller integration, canonical project references and physical roots even when a later path component is absent.

**Against the old bulk port:** Do not return Python-era implementation or legacy absolute checkout assumptions to the active tree.

Current Runtime anchors: `internal/orgbriefcheck/command.go`, `internal/orgbriefcheck/command_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/orgbriefcheck`.

### Exact legacy registry projections with current Go implementation

Owner: Runtime. 8 commit instances / 4 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep case-sensitive snapshot row lookup, occupied-baseline alias control, exact-key presence decoding, tuple/map distinction, physical identity and independent epoch/clock handling. Retain synthetic stale/retired fixtures and expected results.

**Against the old bulk port:** Do not normalise distinct identifiers, substitute old live org fixture data or use presence alone as current health/admission.

Current Runtime anchors: `internal/orgseatregistry/registry.go`, `internal/orgseatregistry/registry_test.go`, `internal/orgseatregistry/presence.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/orgseatregistry`.

### Typed fixture evidence with absent-versus-empty clock semantics

Owner: Runtime. 10 commit instances / 5 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep exact typed/key validation, absent/null/empty distinctions, legacy clock defaults only where explicitly supported, independent deadline/presence/epoch effects and deterministic Go parity fixtures.

**Against the old bulk port:** Do not restore permissive coercion, case-insensitive lookup, stale predecessor health or Python implementation. Synthetic fixtures remain fixtures, never liveness evidence.

Current Runtime anchors: `internal/orgwatchdog/watchdog.go`, `internal/orgwatchdog/watchdog_test.go`, `internal/orgwatchdog/watchdog.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/orgwatchdog`.

### Explicit bounded SOW convenience mirror

Owner: Runtime. 2 commit instances / 1 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep opt-in mirror, private bounded destination custody and legacy UTF-8 replacement-group parity. Mirror SOW convenience text only.

**Against the old bulk port:** Do not mirror governing rulings/charters/intake as convenient authority, rewrite integrated records or silently turn lossy parsing into canonical data.

Current Runtime anchors: `internal/sowmirror/mirror.go`, `internal/sowmirror/utf8_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/sowmirror`.

### Strict composed communication envelopes and installed poll diagnostics

Owner: Runtime. 3 commit instances / 2 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep Go envelope generation/lint split, composed non-hollow outcome/subject requirement, draft allowance only in generation, literal seven-case self-test and honest installed poll version/refusal feedback. Preserve these requirements for Messenger extraction.

**Against the old bulk port:** Do not reinstate retired Python implementation, pass a generator placeholder as a sent message, or treat old timings as current benchmarks.

Current Runtime anchors: `internal/tooling/envelope.go`, `internal/tooling/envelope_content_test.go`, `internal/tooling/envelope_selftest_test.go`, `internal/tooling/poll.go`.

Full per-commit provenance and current test evidence: JSON group(s) `internal/tooling`, `envelope-successor`.

### Batch checks with per-target parity and preflight

Owner: Runtime. 2 commit instances / 2 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep Go multi-path commit-check, per-target verdict parity, duplicate-target and resolved-alias deduplication and missing-target preflight. Retain independent fixture coverage and one invocation for the batch.

**Against the old bulk port:** Do not restore old Python batch machinery or advertise its historical 154s/8s numbers as measured current performance.

Current Runtime anchors: `internal/corpus/command.go`, `internal/corpus/lint_batch_parity_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `batch-successor`.

### Canonical checkpoint opt-in and runtime request fields

Owner: Runtime. 1 commit instances / 1 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep recovery_root opt-in, canonical execution/delegation/supervisor fences, runtime request schema and 36-schema contract control. Current contract index includes contracts, avoiding the first audit false absence.

**Against the old bulk port:** Do not relax schema or reconstruct missing authority from an archived checkpoint. Do not infer test absence from the old incomplete function index.

Current Runtime anchors: `contracts/contracts_test.go`, `internal/organization/checkpoint_fence.go`, `internal/standingrecovery/canonical_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `checkpoint-contract`.

### Provider responsiveness, process custody and tool termination are separate

Owner: Runtime. 1 commit instances / 1 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep exported Custody projections: pending transition, unowned, fence mismatch, start/stop reconciliation, provider-process-owned and provider-exit/tool-stop-unknown. KernelRoot remains exact owned process identity.

**Against the old bulk port:** Do not reintroduce duplicate private projections or equate observed provider exit with stopped descendants.

Current Runtime anchors: `internal/lifecycle/provider_custody.go`.

Full per-commit provenance and current test evidence: JSON group(s) `provider-custody`.

### Retry only provably pre-supervision acquisition refusal

Owner: Runtime. 1 commit instances / 1 patch families. Decision: `KEEP_CURRENT_SUCCESSOR`.

**Keep/adapt:** Keep the split local custody/externally bounded absence checks. Continuation requires the exact recorded pre-supervision privacy refusal and verified absence, with retained original operation binding.

**Against the old bulk port:** Do not restore a broad acquisition retry for lost replies, different failures, possible dispatch or supervised/unknown custody.

Current Runtime anchors: `internal/bootstraptools/native_window_acquisition_resume.go`, `internal/bootstraptools/native_window_acquisition_resume_test.go`, `internal/bootstraptools/native_window_acquisition_guard_resume.go`.

Full per-commit provenance and current test evidence: JSON group(s) `pre-injection-absence`.

### One shared complete-source limit at host and protected controller

Owner: Runtime. 1 commit instances / 1 patch families. Decision: `PORTED_WITH_REGRESSION`.

**Keep/adapt:** Port shared cibounds.MaxSourceBytes into receiving Request.Validate/file admission. New framed request controls cover 256MiB, +1, representative 456MiB, 1GiB, above ceiling, empty run and zero-only observation without allocating a GiB.

**Against the old bulk port:** Retire the independent 256MiB controller constant. Do not loosen digest/ownership/log/resource/live job limits.

Current Runtime anchors: `internal/cibounds/source.go`, `internal/nativecontroller/protocol.go`, `internal/nativeci/archive_source_bound_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `native-source-bound`.

### Safe short slash-containing base refs with exact request identity

Owner: Runtime. 1 commit instances / 1 patch families. Decision: `PORTED_WITH_REGRESSION`.

**Keep/adapt:** Port a shared conservative validator into host prepare/request and protected request validation. Preserve quoted exact remote destination and base SHA. New controls reject HEAD, refs/, revisions, traversal, hidden/empty/.lock components, non-ASCII/metacharacters and overlength; changed bases have distinct request identities.

**Against the old bulk port:** Retire conflicting local regexes. Do not rename all bases main, accept arbitrary refs or alter release policy commands.

Current Runtime anchors: `internal/nativecontroller/protocol.go`, `internal/nativecontroller/controller.go`, `internal/nativeci/model.go`, `internal/nativeci/store.go`, `internal/nativeci/archive_base_ref_test.go`, `internal/nativecontroller/archive_base_ref_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `native-stack-base`.

### Transport notification/backoff without transport-induced hold

Owner: Runtime. 1 commit instances / 1 patch families. Decision: `RETIRE_CONFLICTING_POLICY`.

**Keep/adapt:** Keep current R-28a/R-29a policy and TestServerTransportNeverHolds.

**Against the old bulk port:** Retire the older second-transient-failure hold: it conflicts with current policy. Archive remains intact.

Current Runtime anchors: `internal/delivery/server_lifecycle.go`, `internal/delivery/server_failure_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `server-retry`.

### Shared-host capacity is a current grant, not archived configuration

Owner: Runtime. 1 commit instances / 1 patch families. Decision: `RETIRE_CONFLICTING_POLICY`.

**Keep/adapt:** Keep current two-worker admission under verified shared host lock, load limit and sampled memory/disk controls.

**Against the old bulk port:** Retire four-worker CI experiment from this route. No historic setting renews current capacity authority.

Current Runtime anchors: `Makefile`, `docs/ci-gate.md`.

Full per-commit provenance and current test evidence: JSON group(s) `four-workers`.

### Pomar executor design and signed result protocol

Owner: Pomar + Runtime. 4 commit instances / 4 patch families. Decision: `POMAR_CONFIRMED_RETIRE_EXECUTOR_KEEP_PROTOCOL`.

**Keep/adapt:** Retain four archived commits and explicit requirements: exact source reach/refusal, one attempt identity across restart/lost acknowledgement, signed result/log binding and non-verdict capacity refusal. Current signed control-socket client/tests remain. Pomar response ans_f9b4d3b0fb774ccd confirms that no restored server-candidate route is needed for the current native delegate contract. Retire executor wiring from current use; preserve protocol/test intentions in the client and owner records. A future adapter requires explicit caller/class/host bindings.

**Against the old bulk port:** Old candidate-to-Pomar server/localci wiring is absent. Client existence does not mean that route is invoked. Current authorised R41 gate is not proof of compatibility with old Pomar receipts. No owner API call, live retry or old socket/credential path restoration.

Current Runtime anchors: `internal/pomarci/client.go`, `internal/pomarci/client_test.go`.

Full per-commit provenance and current test evidence: JSON group(s) `pomar-ci-executor`.

### Corrupt-model refusal and honest helper isolation boundary

Owner: App. 2 commit instances / 2 patch families. Decision: `CURRENT_APP_SUCCESSOR_AND_ACCEPTED_HARDENING`.

**Keep/adapt:** Retain both prototype provenance commits; current App087411c3 has an actual wrong-length/exact-length corrupt-model sentinel regression and verifies bytes before helper invocation. Preserve that successor. App replies ans_86445f4c9aa38cfa and ans_cfc2fbcbd01bd05d adopt owned Process separation, not an OS sandbox/XPC boundary. App owns a concrete hardening follow-up: tiny helper abnormal exit/cancellation/SIGTERM refusal/output overflow; finite terminal outcome, own-child reap/private scratch cleanup/unrelated sentinel; explicit environment/descendant assumptions. Current polling can overshoot output limits and has no wall deadline or TERM escalation; this is not fully bounded containment. App records SOW90/91 are PREPARED-UNFILED, not integrated.

**Against the old bulk port:** Do not restore unfinished model/helper prototypes into Runtime or claim absent weights/signing were an inference release. RT did not run App inference or qualify App.

Full per-commit provenance and current test evidence: JSON group(s) `inference-prototype`.

### Native AliasRecord device/inode/path controls and owned venues

Owner: App. 3 commit instances / 2 patch families. Decision: `KEEP_CURRENT_OWNER_SUCCESSOR`.

**Keep/adapt:** Keep current App installer writer/tests and v1/v2 owned venue scripts. Source confirms actual AliasRecord retained, bookmark verification copy only, canonical path/device/inode matching, native Alias Manager readback and no UI/mount during alias resolution. Preserve old venue evidence as historical only.

**Against the old bulk port:** Do not return installer/App release files to Runtime, substitute bookmark bytes, infer Finder-render acceptance from byte tests or reuse prior mounted-venue receipts as current gates.

Full per-commit provenance and current test evidence: JSON group(s) `installer-apfs`.

### Release staging outside tracked Runtime source

Owner: App + Runtime. 1 commit instances / 1 patch families. Decision: `KEEP_CURRENT_OWNER_SUCCESSOR`.

**Keep/adapt:** Keep extracted App ownership and active source retirement/staging boundaries. The associated634abc75 deletion has complete after-state identity in main.

**Against the old bulk port:** Do not restore tracked release artifacts or duplicate App staging under Runtime.

Current Runtime anchors: `.gitignore`.

Full per-commit provenance and current test evidence: JSON group(s) `staging-hygiene`.

### Exact final-state source already present, including recovered configuration

Owner: Runtime. 32 commit instances / 24 patch families. Decision: `KEEP_EXACT_CURRENT_STATE`.

**Keep/adapt:** Keep identical final blobs/deletions in current main. This includes the recovered team-config snapshot, provider-exit descendant-unknown control, independent escalation, bounded/cyclic outcome inspection, shared physical path and UTF-8 mirror controls. No second source port is needed.

**Against the old bulk port:** Do not bulk merge duplicate ancestry or restore intermediate failures. Documentary after-state identity does not renew historical operation authority.

Full per-commit provenance and current test evidence: JSON group(s) `exact-after-state`.

### Exact documentary lineage without reactivating obsolete operations

Owner: LEDGER + Runtime. 78 commit instances / 78 patch families. Decision: `PRESERVE_HISTORY_RETIRE_EXECUTION`.

**Keep/adapt:** Keep every exact archival commit/ref and metadata lineage: decisions, briefs, failed/successful/uncertain observations, operation windows, custody and installation evidence. Preserve original backup and independent restoration proof. No contents need copying to new public records.

**Against the old bulk port:** Retire all expired grants and dated operation/installation scripts from current authority. Any canonical successor requires bounded sanitised filing; records are add-only. Historical evidence is deliberately retained, not abandoned executable work.

Full per-commit provenance and current test evidence: JSON group(s) `historical-evidence`.

## Verification limits and remaining work

These are explicit design/preservation decisions, not deletion authority or full equivalence proofs for 301 historical hunks. No original recovery backup, worktree, transcript or protected historical packet content was modified/re-read/copied for this review. Original authority, credential-store restrictions and no-merge/no-deployment/no-runtime-admission boundaries remain. The concrete remaining external salvage is App's accepted helper hardening; Linux-only controls require a later approved Linux venue if that capability is changed or claimed. Runtime communication extraction and a fenced wake adapter remain separate implementation work, rather than being inferred complete by this archive exercise.

All decisions/owner exchanges in this follow-through are recorded: yes.
