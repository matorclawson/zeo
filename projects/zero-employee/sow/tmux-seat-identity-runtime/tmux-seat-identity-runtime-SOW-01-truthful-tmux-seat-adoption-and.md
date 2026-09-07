---
sow: tmux-seat-identity-runtime
n: 1
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: '`go test ./internal/terminal/... ./internal/lifecycle/... ./internal/organization/...
  ./internal/service/...` → Terminal observation, immutable adoption planning, lifecycle
  non-interference, reconciliation, and recovery tests exit 0.; `python3 -m pytest
  tests -q` → Maintained seat-profile, child-environment, activation-receipt, transport,
  filesystem, secret-suppression, and compatibility tests exit 0.; `make verify` →
  The complete zero-employee repository gate exits 0.; A deterministic read-only fixture
  representing 16 projects and 64 panes produces one canonical observation and adoption
  plan with exactly four unique declared seats per project; changed server identity,
  reused pane, duplicate role, dead process, malformed output, or stale snapshot refuses
  without mutation.; Persisting or replaying an adoption plan produces no ActorEndpoint,
  EndpointRunEvent, organization binding, provider allocation, assignment completion,
  credential claim, or effect authority, and every inherited execution remains credentials
  UNKNOWN until controlled relaunch evidence exists.; A tagged but unactivated existing
  pane renders TAGGED_PENDING or UNKNOWN, while only a nonce-bound child receipt tied
  to terminal generation and process-start identity can render VERIFIED_ACTIVE; pane
  reuse or process restart invalidates it.; An authorized test repository proves GitHub
  API, SSH fetch/push, HTTPS fetch/push, review identity, and commit author/committer
  attribution separately for each applicable seat, with provider-side attribution
  and permission evidence; no test uses live production repositories or credentials
  in logs.; Wrong account, missing or locked key, inherited token/header/helper/askpass,
  credential-bearing URL, account-changing rewrite, offline provider, stale receipt,
  metadata corruption, filesystem drift, occupied name, and interruption after every
  provisioning step yield truthful bounded states and a deterministic safe recovery
  path.; A fault-injection matrix proves exact pre-state or durable RECOVERY_REQUIRED
  after process death at every mutation boundary, with idempotent resume and scoped
  rollback that never kills or deletes an unowned process or pane.; Credential storage
  mode, ownership, permissions, symlink/type constraints, executable identity, freshness
  policy, and offline behavior are verified under the actual runtime execution context
  without emitting secret or private-key material.; At an approved checkpoint, Principal,
  Master, and Sparring are each launched or resumed from their intended profile; the
  child receipt, organizational binding, provider session, actor incarnation, and
  effect authority are independently verified, and predecessor authority is reconciled
  before new effects.; The obsolete session-name hooks and standalone bridge are retired
  only after an accepted runtime parity, rollback, and recovery receipt proves there
  is no loss of terminal reconnect, profile selection, disabled-Steward behavior,
  or live work.'
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zero-employee
requested_by: intake:2026-09-07-zeo-runtime-explicit-tmux-seat-identity
---

# SOW-01: Truthful tmux seat adoption and per-seat GitHub identity

_Promoted from intake `intake/2026-09-07-zeo-runtime-explicit-tmux-seat-identity.md` (grounded proposal)._

## Problem

Zeoruntime manages authority-bearing provider endpoints but has no truthful terminal-infrastructure or credential-observation contract. The installed bridge supplies useful tmux and per-seat GitHub mechanics, yet existing pane tags can be mistaken for live process adoption, partial provisioning cannot recover, transport and filesystem drift are incompletely bounded, and the implementation has no maintained runtime source or test home.

## Desired invariant

A terminal label, observed process, or authenticated provider account never creates a seat, actor incarnation, assignment, organizational binding, or effect authority. Existing processes are preserved by default; every mutation is preceded by durable intent and reconciled after interruption; secrets never enter runtime evidence; Steward remains disabled until separately authorized.

## Approach

- Add a terminal-infrastructure package with canonical TerminalEndpointObservation and AdoptionPlan contracts. Bind every observation to tmux socket/server identity, pane identity, process identity where observable, timestamp, runtime release, and exact snapshot digest; store no credentials or live provider thread addresses.
- Implement read-only tmux discovery and deterministic adoption planning for desired project/seat coverage. Emit ADOPT, CREATE_REQUIRED, CONFLICT, or UNVERIFIABLE; record inherited credential and control state as UNKNOWN; refuse duplicate/reused/dead/stale pane observations; never signal, restart, attach, or delete in this increment.
- Persist observation and adoption intent through the runtime's immutable journal/replay patterns. Prove replay identity, changed-ground refusal, exact 64-pane snapshot handling, and that persistence creates no ActorEndpoint, EndpointRunEvent, organization binding, assignment, allocation, or authority.
- Promote the bridge into maintained, configurable runtime source with a secret-free CredentialProfile reference and typed VerificationObservation. Keep account mappings and paths in host configuration; preserve Steward as explicitly disabled.
- Harden launched child environments and action-boundary verification across GitHub API, SSH, HTTPS helpers/remotes, and commit author/committer attribution. Refuse credential-bearing URLs, unsafe rewrites, inherited prompting/fallback paths, wrong accounts, stale receipts, and filesystem/executable/profile drift; authentication observations never satisfy effect authorization.
- Issue a nonce-bound activation receipt from the launched child that binds terminal generation, pane and process-start identity, expected seat/profile digest, observed account, transport checks, freshness, and runtime release without secret material. Render TAGGED_PENDING, VERIFIED_ACTIVE, STALE, OFFLINE, MISMATCH, DISABLED, and RECOVERY_REQUIRED truthfully rather than inferring adoption from @zeo_seat.
- Implement runtime-owned project specification and crash-recoverable topology reconciliation. Journal provisioning intent before tmux mutation, bind the role before shell/agent startup, reuse compatible endpoints, preserve unknown resources, and provide deterministic resume or rollback for runtime-owned partial work without deleting unowned panes.
- Support controlled cutover as a separately reviewed transaction: checkpoint the actor, verify durable assignment state, launch or resume under the intended profile, validate child receipt and organizational binding independently, reconcile in-flight effects, and revoke the predecessor's future-effect authority.
- Port the supplied adversarial matrix into maintained deterministic tests using a temporary HOME and fake tmux, gh, ssh, git, and clock/process boundaries, followed by one Operator-controlled real-pane canary that does not touch live agents.
- Diagnose and enforce the approved credential-storage mode under the actual launchd/desktop execution context. Retire obsolete tmux/session-name hooks and the standalone bridge only after source-to-install provenance, recovery, launch, transport, attribution, cutover, and rollback parity are accepted.

## Files expected to change

- `internal/terminal/`
- `internal/lifecycle/`
- `internal/organization/`
- `internal/service/`
- `internal/api/`
- `cmd/zeo/`
- `contracts/`
- `src/zero_employee/seats.py`
- `tests/`
- `docs/actor-lifecycle.md`
- `docs/seats.md`
- `Makefile`

## Non-goals

- Treat @zeo_seat, pane titles, pane indexes, current directories, environment labels, authentication results, or model self-identification as organizational authority.
- Restart, signal, inject commands into, delete, or silently relabel existing live processes during read-only discovery and adoption planning.
- Duplicate ActorEndpoint, EndpointRunEvent, organization BindingEvent, work assignment, provider allocation, or production admission contracts.
- Embed the supplied hard-coded account mapping, host paths, device codes, tokens, private-key paths, hosts.yml contents, or credential values in product constants, fixtures, logs, receipts, prompts, or the corpus.
- Enable Steward, globally switch Git or gh identity, rewrite repository remotes, or retire the bridge before an approved parity and recovery receipt exists.
- Claim that tmux persistence survives machine restart, that authentication proves repository permissions, or that API/SSH success proves HTTPS, commit attribution, review independence, or effect authority.

## Grounded observations

- The Operator requires runtime adoption of project sessions, four-seat team windows, explicit pane labels, pre-launch profile verification, controlled adoption of live actors, and no silent credential fallback, while preserving live sessions and keeping Steward disabled. (`intake/2026-09-07-zeo-runtime-explicit-tmux-seat-identity.md:8-11`)
- The installed bridge hard-codes three enabled seat-to-account mappings and one deliberately disabled Steward, so these values are transitional host configuration rather than product constants. (`/Users/rodbot/.local/bin/zeo-tmux-seats.py:34-42`)
- The bridge verifies the configured GitHub API account and SSH greeting before activation, with GitHub's successful SSH greeting correctly expected to exit 1. (`/Users/rodbot/.local/bin/zeo-tmux-seats.py:282-299`)
- Shell activation derives the role solely from the pane property and then emits process-local API, SSH, HTTPS-helper, and diagnostic environment settings; tagging an already-running pane cannot alter that process environment. (`/Users/rodbot/.local/bin/zeo-tmux-seats.py:318-367`)
- Project creation binds the role before execing login zsh and preserves partial resources after failure, but an existing session is refused and there is no durable resume or reconciliation operation. (`/Users/rodbot/.local/bin/zeo-tmux-seats.py:370-414`)
- The runtime already models a managed ActorEndpoint with organizational binding, provider session, controller, generation, worktree, capabilities, and ownership expiry; a tmux pane is not this object. (`/Users/rodbot/code/zeroemployeeorg/zero-employee/internal/lifecycle/types.go:62-96`)
- The runtime already has an append-only process-incarnation fence for controller-owned endpoint runs, including claim, release, and verification operations. (`/Users/rodbot/code/zeroemployeeorg/zero-employee/internal/lifecycle/incarnation.go:11-94`)
- Current lifecycle documentation deliberately refuses unmanaged interactive terminals, so observing an inherited tmux process must not silently register it as a managed endpoint. (`/Users/rodbot/code/zeroemployeeorg/zero-employee/docs/actor-lifecycle.md:3-18`)
- The existing organizational binding combines seat authority, runtime/provider identity, capsule, and GitHub subject, while effect validation compares the current binding and caller-supplied subject. (`/Users/rodbot/code/zeroemployeeorg/zero-employee/internal/organization/organization.go:32-47`)
- The governing session ruling permits only reconstructible projections and forbids credentials, secrets, live thread addresses, and projection-as-authority. (`ruling/RULING-372-transactional-master-session-topology-authorized.md:44-54`)
- The existing runtime design already requires coordinator restart and process reconciliation to classify child processes as resumed, adopted, failed, or quarantined. (`projects/zero-employee/sow/zero-employee-go/zero-employee-go-SOW-01-go-outcome-runtime.md:610-610`)
- The existing runtime design requires secrets to remain in Keychain or provider-owned stores and never enter corpus, event log, prompt, receipt, or index. (`projects/zero-employee/sow/zero-employee-go/zero-employee-go-SOW-01-go-outcome-runtime.md:653-653`)

## Interpretations

- TerminalEndpoint must be a replaceable infrastructure observation and binding target, separate from the existing authority-bearing ActorEndpoint and EndpointRunEvent.
- Existing panes can first be adopted only as preserved, observed unmanaged executions with credential and control state UNKNOWN; pane labels, titles, paths, and process names cannot establish identity or authority.
- The first non-duplicative boundary is read-only discovery plus a durable adoption plan, with no pane creation, process signal, credential verification, organizational binding, or provider-session inference.
- A later controlled launch must bind the runtime seat and terminal generation before child startup, produce a nonce-bound child activation receipt, and record API, SSH, HTTPS, and commit-attribution observations independently of authority.
- Runtime-owned project provisioning needs durable intent, deterministic reconciliation, and explicit recovery because the bridge's retain-partial/refuse-retry behavior is safe but incomplete.
- The installed bridge remains required until source provenance, tests, credential-storage policy, controlled cutover, and recovery parity have all been accepted.

## Done when

- command: `go test ./internal/terminal/... ./internal/lifecycle/... ./internal/organization/... ./internal/service/...` expect Terminal observation, immutable adoption planning, lifecycle non-interference, reconciliation, and recovery tests exit 0.
- command: `python3 -m pytest tests -q` expect Maintained seat-profile, child-environment, activation-receipt, transport, filesystem, secret-suppression, and compatibility tests exit 0.
- command: `make verify` expect The complete zero-employee repository gate exits 0.
- inspection: A deterministic read-only fixture representing 16 projects and 64 panes produces one canonical observation and adoption plan with exactly four unique declared seats per project; changed server identity, reused pane, duplicate role, dead process, malformed output, or stale snapshot refuses without mutation.
- inspection: Persisting or replaying an adoption plan produces no ActorEndpoint, EndpointRunEvent, organization binding, provider allocation, assignment completion, credential claim, or effect authority, and every inherited execution remains credentials UNKNOWN until controlled relaunch evidence exists.
- inspection: A tagged but unactivated existing pane renders TAGGED_PENDING or UNKNOWN, while only a nonce-bound child receipt tied to terminal generation and process-start identity can render VERIFIED_ACTIVE; pane reuse or process restart invalidates it.
- inspection: An authorized test repository proves GitHub API, SSH fetch/push, HTTPS fetch/push, review identity, and commit author/committer attribution separately for each applicable seat, with provider-side attribution and permission evidence; no test uses live production repositories or credentials in logs.
- inspection: Wrong account, missing or locked key, inherited token/header/helper/askpass, credential-bearing URL, account-changing rewrite, offline provider, stale receipt, metadata corruption, filesystem drift, occupied name, and interruption after every provisioning step yield truthful bounded states and a deterministic safe recovery path.
- inspection: A fault-injection matrix proves exact pre-state or durable RECOVERY_REQUIRED after process death at every mutation boundary, with idempotent resume and scoped rollback that never kills or deletes an unowned process or pane.
- inspection: Credential storage mode, ownership, permissions, symlink/type constraints, executable identity, freshness policy, and offline behavior are verified under the actual runtime execution context without emitting secret or private-key material.
- inspection: At an approved checkpoint, Principal, Master, and Sparring are each launched or resumed from their intended profile; the child receipt, organizational binding, provider session, actor incarnation, and effect authority are independently verified, and predecessor authority is reconciled before new effects.
- inspection: The obsolete session-name hooks and standalone bridge are retired only after an accepted runtime parity, rollback, and recovery receipt proves there is no loss of terminal reconnect, profile selection, disabled-Steward behavior, or live work.
