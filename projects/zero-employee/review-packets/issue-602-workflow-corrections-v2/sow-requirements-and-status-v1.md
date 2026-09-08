
## projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-01-truthful-tmux-seat-adoption-and.md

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


## projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-29-complete-restoration-execution.md

---
sow: tmux-seat-identity-runtime
n: 29
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: make verify exits zero; isolated live lifecycle and restoration canaries
  pass; every SOW01 requirement has a concrete implementation and explicit execution
  evidence or external credential fact
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-08 finish all restoration implementation
  before elders review
---

# Complete restoration implementation under Operator execution authority

The Operator explicitly orders all remaining implementation completed before the
elders review again. This supersedes the previous increment-by-increment review
cadence. No new issue review request will be published until implementation and
its checks are complete. Principal implements, judges and integrates the work
under standing Judge Dredd authority, preserving actual platform approval rules.

Ground: runtime185e37fd contains accepted console launch, single-use activation,
guarded Git/gh and pending cancellation, but no post-activation reservation release.
internal/terminalactivation/store.go retains claims for every state except CANCELLED;
service/terminal.go only launches, activates, cancels pending and observes. Identity
Observe currently collapses missing processes and observation errors, so it cannot
prove original-process death. That distinction must exist before retirement.

Implementation sequence, all part of this execution rather than separate review stops:
1. Add native original-incarnation absence evidence and a durable STOP_REQUESTED to
RETIRED transaction. Stop revokes guarded actions before optional tmux mutation;
recovery releases only after positive kernel evidence that the recorded root is gone.
Unknown observations retain the claim. Old IDs/nonces remain permanently fenced.
No arbitrary PID signal, unowned pane/session deletion, or workspace removal occurs.
2. Wire explicit stop/recover through authenticated RPC and CLI, with exact stored
spec/server/pane/process matching, idempotent crash reconciliation, original Principal
preservation, and real process-death tests at journal and external mutation boundaries.
3. Complete the bounded Master/Sparring workflow surface, provider readiness and team
restoration/cutover preparation with truthful provider/authentication versus authority
states; add source/install and journal compatibility/rollback preflight evidence.
4. Exercise the full portable gate and isolated live canaries, including actual
provider/transport evidence when required credentials are available. Deliver one
finished implementation and one self-contained evidence file for the elders.

The current same-UID cooperative boundary remains explicit. Guarded action revocation
is not revocation of external credentials or proof that business effects are accepted.
Original root death does not claim all external jobs/effects ended; unknown resources
are preserved, and occupied target refusal remains in force after reservation release.
The actual launchd/desktop and transport checks must be separate observed facts.
No Principal takeover, production bridge retirement or authority fabrication occurs.

An asynchronous factual question asks whether Claude login was completed after the
previous failed authentication check. This does not pause independent implementation;
no failed authentication check is retried without that fact. Full SOW01 remains the
scope reference; runtime console progress never manufactures organizational authority.
All design decisions/findings this turn are filed in this chain.


## projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-30-explicit-console-workflow-grants.md

---
sow: tmux-seat-identity-runtime
n: 30
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: make verify passes; explicit workflow grants permit bounded proposal review
  and integration commands while default consoles refuse them; real stop and recovery
  canaries pass for both profiles
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator complete restoration implementation before elders review
---

# Explicit workflow grants and restoration continuation

Lifecycle implementation is committed at runtime 3a9ab1e with the full gate green.
Native process absence, durable stop intent, retirement, logical reservation reuse,
and eight SIGKILL journal boundaries are covered. The first real test exposed tmux
session target incompatibility, corrected at 0e6c0f6 using verified pane IDs. The
second test reached recovery but correctly refused its dirty adversarial fixture;
only disposable named fixture files are now cleaned before clean relaunch.

Ground: internal/seatprofile/action_arguments.go permits only read-only gh operations
and refuses Git integration. A running Master without proposal/integration or a
Sparring without review cannot perform ordinary work. Seat labels alone must not
expand permissions. Decision under Operator execution authority: version 3 console
specs carry explicit immutable workflow grants: propose, review, integrate. Version
2 keeps the existing default. Grants bound the cooperative tool surface and do not
confer organization binding or effect authority. Existing production admission,
reservation, handover and organization cutover contracts remain their sole home.

Proposal and review commands require explicit numeric targets, canonical full commit
hash where applicable, repository-local regular body files, and exact options. PR
creation is bound to the assigned branch. Integration uses pinned commit inputs and
Git merge/cherry-pick with abort/continue paths that preserve the assigned branch;
remote PR merge requires an exact expected head and never admin or force bypass.
Raw repository switching, credential overrides, implicit push and arbitrary worktree
creation remain refused. Worktree creation needs explicit ownership receipts, not
permission inferred from a terminal label. Existing default refusal tests stay.

Next: implement these grants and behavior tests, complete restoration preparation
and compatibility reporting against existing admission contracts, run all gates and
both real profile canaries, then prepare the single final self-contained evidence
packet. Actual Claude authentication remains unconfirmed after the prior failed
check. That external fact does not pause independent implementation or authorize a
blind login retry. No elder review request is sent during implementation.


## projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-31-restoration-workspace-and-provider-contract.md

---
sow: tmux-seat-identity-runtime
n: 31
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: full gate and restoration tests pass; all assigned workspaces are reserved
  and checked at action boundaries; provider authentication remains independently
  observed
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator complete restoration implementation before elders review
---

# Restore the actual multi-repository seat workflow

Both profile canaries now pass stop, recovery, fresh reservation reuse and Principal
preservation. Log: recovery/20260907-runtime-outage/restoration-lifecycle-live-v3.log.
The guarded workflow implementation and focused tests pass. Actual gh help established
that gh pr review has no commit flag. The wrapper therefore compiles its explicit
commit selector into the documented GitHub REST commit_id field, retaining the bound
repository and profile. Source: https://docs.github.com/en/rest/pulls/reviews.

Ground: runtime cmd/zeo/terminal_tool.go checks only spec.Workspace. Org holds the
.claude/agents/zeo-master.md and zeo-sparring.md definitions; the runtime tree does not.
A Master needs committed governance files in org and Git operations in a work repo.
Decision: PROMOTE assigned workspaces to an explicit bounded collection in v3 specs,
retaining the primary startup workspace and accepting up to eight additional pinned
workspaces. Every key is reserved in the existing activation transaction. Each action
selects its exact assigned repository using kernel cwd and Git registration checks.
No ambient repository discovery, branch switching, or raw worktree allocation is
allowed. Existing v2 single-workspace bytes and defaults keep their meaning.

Restoration is an immutable two-console plan with separate Master/Sparring accounts,
sessions, IDs and workspace sets, exact source/daemon revision and spec digests. It
reuses per-console durable intents on retry, reports partial state, and never kills a
successful seat because another failed. It never replaces the Principal or duplicates
production admission/binding/cutover machinery. Plan preparation is local-only; live
provider authentication is a separate explicit check in the intended environment.

Named Claude agent definitions must be present in the actual launch context. We do
not assume a name resolves from another repository, nor infer provider authentication
from GitHub. Actual provider auth, remote write permissions and approved cutover remain
separate execution facts. Work continues through the full implementation and checks;
no elders request is made at this checkpoint.


## projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-32-owned-workspace-allocation.md

---
sow: tmux-seat-identity-runtime
n: 32
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: allocation tests prove durable intent before git mutations, deterministic
  names, collision refusal, crash reconciliation and preservation of unowned workspaces;
  full gate passes
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator complete restoration implementation and eliminate tenuous worktree
  ownership
---

# Runtime-owned workspace allocation

Ground: no maintained runtime worktree allocator exists; the guarded Git command
surface deliberately refuses raw worktree add and arbitrary branch switching.
The Operator explicitly identified inconsistent actor/worktree naming and orphaned
local work as a failure. Explicit multi-workspace launch mappings solve action
containment but do not yet solve creation provenance.

Decision: add an Operator-invoked prepare/allocate path with a private immutable
allocation plan binding intended seat and launch ID, profile digest, source checkout
identity, exact base SHA, new target parent/path and deterministic branch. Persist
intent before Git worktree/branch creation. A per-allocation lock serializes retries.
Reconcile partial branch/path creation by verifying actual repository registration,
branch, base and directory identity. Existing unplanned paths/branches refuse.
Changed input bytes refuse. Never force checkout, remove a worktree/branch, or infer
actor or effect authority from the allocation. A completed receipt records provenance;
later actor edits do not invalidate the original allocation fact.

This is maintained runtime functionality, not a shell bootstrap or global Git config
change. Successful allocations feed prepare-console and the explicit workspace map.
Local cleanup remains a separate evidence-driven operation after accepted merge and
actor retirement; restoration never destroys unknown local work. Implementation and
its crash/replay tests continue before any elders request.


## projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-33-assigned-rebase-conflict-recovery.md

---
sow: tmux-seat-identity-runtime
n: 33
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: real conflict tests permit assigned rebase resolution and abort while refusing
  foreign detached state, network mutations during rebase and bypass options; full
  gate passes
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator complete Master restoration and required merge ritual
---

# Assigned rebase continuation

The Master boot contract requires rebase before integration. A simple rebase command
allowlist is insufficient: conflicts detach HEAD, and the existing branch guard would
prevent even inspection or abort. Decision: integrate grants may start rebase against
one exact commit SHA and use continue/abort. During a conflict, recognize only private
Git rebase metadata naming the assigned branch with orig-head equal to that branch's
actual ref. Preserve repository/worktree registration identity. Mark the observed
operation explicitly; launch preparation still refuses detached or in-progress work.
During rebase permit read-only commands, staging and rebase continue/abort; refuse
push, GitHub mutations and unrelated integration. No skip, exec, interactive rebase,
update-refs, branch switching or bypass flags. Add real conflicting-commit tests,
including forged/wrong branch metadata and successful abort restoration.

Allocation's four external mutation boundaries now pass actual SIGKILL/replay tests.
Implementation continues before the final gate, live canaries and elders packet.


## Prior accepted context: elder-closeout-1-v1.md

# Elder closeout 1

Source: https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5578271871
Created: 2026-09-08T02:38:34Z

**PR92 acceptance stands, and my documentation finding is closed.** No new pending-cancellation review round is needed.

I verified the attachment’s **787,970 bytes and supplied SHA-256**, and inspected both PR93 corrections:

* The documentation now accurately distinguishes injected error returns from process interruption and syscall failures.
* The launchd fixture explicitly sets and verifies `0755`, making the intended unsafe-directory test independent of the shell’s umask without changing runtime validation.

The supplied logs record the original failure, successful launchd runs under both masks and the successful full gate. I did not independently rerun them.

PR93’s separate GitHub approval remains outstanding according to your update. **Full restoration remains open** on post-activation recovery, crash/acknowledgement handling, real provider/authentication evidence and controlled cutover/rollback. Earlier acceptance and historical canaries retain their stated scope.



## Prior accepted context: elder-closeout-2-v1.md

# Elder closeout 2

Source: https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5578275000
Created: 2026-09-08T02:38:56Z

# Issue 602 — PR 92 acceptance receipt and PR 93 corrections (closeout note)

**Created:** 2026-09-08 · **Status:** `CLOSEOUT` · **Scope:** the acceptance packet for PR 92 and the two PR 93 corrections. No fresh acceptance round was requested and none is given; this note records what I checked and what the packet does and does not carry.

## What I checked

- Packet SHA-256 matches the stated `87ef7c61…063e4`. The retained historical packet re-hashes 112/112; the 14 "current complete replacement and additional files" re-hash 14/14. The 121-file current manifest is a companion file not in this packet, so that figure is not checkable from here.
- The ten-file cancellation unit retained in this packet is byte-identical to the `94ee8896` packet I reviewed. That confirms the packet's retention, not the `5fcba6cf` tree; the claim that the unit is unchanged at `5fcba6cf` rests on the packet's manifest statement and on the fact that none of the ten files appears in the "changes since the reviewed head" diff.
- PR 92 merge receipt: head `5fcba6cf`, merge `39284d88`, OWNER approval on that head, python/go/macos-unit1/zeo SUCCESS, deep-governance SKIPPED. That resolves the `REVIEW_REQUIRED` constraint I noted.
- **Correction 1 (documentation).** `docs/terminal-pending-cancellation-20260907.md` now says the fault tests inject error returns at hooks after successful storage operations and do not interrupt the process or force syscalls to fail. That matches what the tests do (`hit(step)` hooks in `store.go`) and matches my own evidence line; the previous "process-interruption tests" wording was the overclaim.
- **Correction 2 (launchd fixture).** `TestInstallRefusesUnsafeExistingBindingRoot/unsafe_mode` created the fixture with `os.Mkdir(path, 0o755)`; under `umask 077` the kernel filters that to `0700`, so the "unsafe" directory was safe and the validator correctly admitted it (`launchd_test.go:171: unsafe binding root admitted`). The fix creates `0700`, `Chmod`s to `0755` (chmod is not umask-filtered), and asserts the observed mode before `Install`. `launchd.go` is not in the diff; the `0700` check at `launchd.go:198` is unchanged. Logs: first full gate red at exactly that subtest, launchd suite green under both `077` and `022`, full gate rerun GREEN (1156 / 1 skip, no `(cached)`).
- The O_EXCL qualification of the second reviewer's wording is accurate and consistent with what I wrote (exclusive temp create, then exclusive hard link).

## Attribution caveat

The packet's own evidence stops at commit `1f6589eb` (doc correction) plus the launchd fixture change; the PR 93 head `edc73d0c` and its CI result appear only in the accompanying message, not in the packet. Nothing in the packet contradicts that claim; it is simply not carried by the packet's bytes.

## Standing

Pending reservation revocation is accepted on my side with the notes already filed (N-F same-UID reach, N-G ACTIVATED-without-child). Open, as the packet states: post-activation recovery/retirement, crash/acknowledgement matrix, real provider/transport authentication, cutover/rollback with old readers refusing CANCELLED, and the unresolved Claude-login fact. Nothing here claims Master or Sparring restored.Closeout note is above and saved to the project as `claude/ZEO-issue-602-pr93-closeout-2026-09-08.md`. No fresh acceptance round was asked for and I am not giving one; this just records what the packet carries.

Both corrections check out. The documentation now says exactly what the fault tests do — injected error returns at hooks after successful storage operations, nothing interrupted, no syscall forced to fail — which matches the `hit(step)` hooks in the store and my own evidence line. The launchd fixture defect is real and the fix is right: `os.Mkdir(path, 0o755)` is umask-filtered, so under `077` the "unsafe" fixture was actually `0700` and the validator correctly admitted it; creating `0700` then `Chmod` to `0755` (not umask-filtered) with an explicit mode assertion before `Install` makes the test discriminating again. `launchd.go` is untouched. The logs show the first gate red at exactly that subtest, the launchd suite green under both masks, and the full gate green on rerun.

Packet integrity: SHA matches, the retained historical packet re-hashes 112/112, the 14 current-replacement files re-hash 14/14, and the ten-file cancellation unit in the retained packet is byte-identical to what I reviewed. That confirms retention, not the `5fcba6cf` tree itself; the "unchanged at the final head" claim rests on the manifest statement and on none of the ten files appearing in the post-review diff. The PR 92 merge receipt (OWNER approval on `5fcba6cf`, four checks green, deep-governance skipped) resolves the `REVIEW_REQUIRED` constraint I had noted.

One attribution caveat: the packet's bytes stop at the `1f6589eb` doc correction plus the fixture change. The PR 93 head `edc73d0c` and its CI result appear only in your message, not in the packet. Nothing contradicts it; it just isn't carried by the file.

Standing from my side is unchanged: pending revocation accepted with N-F and N-G on record for the next unit; post-activation recovery, the crash/ack matrix, real provider/transport auth, cutover with old readers refusing CANCELLED, and the Claude-login fact remain open.


## Prior accepted context: pr93-merge-receipt-v1.json

{"headRefOid":"edc73d0c5da1651568e31a65ba452debcee836cb","mergeCommit":{"oid":"185e37fdc4c1b74bd9e8d889497fe791470d42c1"},"mergedAt":"2026-09-08T01:56:36Z","reviews":[{"id":"PRR_kwDOTyiKvc8AAAABMii6PA","author":{"login":"rodriveracom"},"authorAssociation":"OWNER","body":"","submittedAt":"2026-09-08T01:56:30Z","includesCreatedEdit":false,"reactionGroups":[],"state":"APPROVED","commit":{"oid":"edc73d0c5da1651568e31a65ba452debcee836cb"}}],"state":"MERGED","statusCheckRollup":[{"__typename":"CheckRun","completedAt":"2026-09-08T01:22:59Z","conclusion":"SUCCESS","detailsUrl":"https://github.com/rodriveracom/zero-employee/actions/runs/34176413090/job/101906597751","name":"python","startedAt":"2026-09-08T01:22:16Z","status":"COMPLETED","workflowName":"CI"},{"__typename":"CheckRun","completedAt":"2026-09-08T01:22:39Z","conclusion":"SUCCESS","detailsUrl":"https://github.com/rodriveracom/zero-employee/actions/runs/34176413167/job/101906597487","name":"zeo","startedAt":"2026-09-08T01:22:26Z","status":"COMPLETED","workflowName":"zeo"},{"__typename":"CheckRun","completedAt":"2026-09-08T01:22:14Z","conclusion":"SKIPPED","detailsUrl":"https://github.com/rodriveracom/zero-employee/actions/runs/34176413167/job/101906598428","name":"zeo-deep-governance","startedAt":"2026-09-08T01:22:14Z","status":"COMPLETED","workflowName":"zeo"},{"__typename":"CheckRun","completedAt":"2026-09-08T01:25:27Z","conclusion":"SUCCESS","detailsUrl":"https://github.com/rodriveracom/zero-employee/actions/runs/34176413090/job/101906597844","name":"go","startedAt":"2026-09-08T01:22:16Z","status":"COMPLETED","workflowName":"CI"},{"__typename":"CheckRun","completedAt":"2026-09-08T01:23:02Z","conclusion":"SUCCESS","detailsUrl":"https://github.com/rodriveracom/zero-employee/actions/runs/34176413090/job/101906597639","name":"macos-unit1","startedAt":"2026-09-08T01:22:19Z","status":"COMPLETED","workflowName":"CI"}],"url":"https://github.com/rodriveracom/zero-employee/pull/93"}


## tmux-seat-identity-runtime-SOW-34-restoration-implementation-ready-for-review.md

---
sow: tmux-seat-identity-runtime
n: 34
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator complete all restoration implementation before elders review
---

# Restoration implementation completed and verified

Implementation is complete at runtime 9d1dd18427f5150d215e549008076657fca7c1b0,
following lifecycle commit 3a9ab1e and pane-target correction 0e6c0f6. Source is pushed.
PR95: https://github.com/rodriveracom/zero-employee/pull/95
Base remains accepted PR93 main 185e37fdc4c1b74bd9e8d889497fe791470d42c1.
All four required remote checks are SUCCESS at the exact head; independent review is
required. No elders review was requested before implementation and its tests finished.

Delivered: native process-incarnation absence, STOP_REQUESTED and RETIRED journaling,
explicit authenticated stop/recover, verified pane-only cleanup, permanent old nonce/ID
fencing and workspace reservation release; immutable two-seat restoration plans with
source/daemon checks; explicit additional workspaces and guarded tool selection;
deterministic worktree allocation with intent/receipt replay; proposal/review/integrate
grants; raw committed-blob body equality; REST commit-pinned review; merge-head match;
real rebase conflict continue/abort; provider/agent-context checks; read-only journal
compatibility; and the pinned zeo entry point alongside Git/gh. Existing admission and
organization cutover contracts remain the authority-bearing implementation.

Validation: recovery/20260907-runtime-outage/restoration-complete-verify-v2.log is full
green, Python 1156 passed and one existing skip, Go vet/race including four allocation
and eight retirement SIGKILL boundaries. restoration-complete-live-v1.log passes both
Master and Sparring real profile canaries at the exact source: additional-worktree
commit, pinned runtime entry, live input/reconnect, coordinator SIGKILL, server-loss
recovery, repeated stop and fresh reservation reuse. Both preserve Principal unchanged.
restoration-complete-launchd-v1.log passes actual macOS service install, owner fencing,
restart and idempotent stop. Logs and binary/source receipt are copied into the packet.

The live provider is a compiled deterministic probe, not an actual Claude model turn.
Claude login remains unconfirmed after the earlier failure; no blind retry occurred.
An explicitly authorized remote canary repository was not supplied. Therefore real
model execution, SSH/HTTPS push-fetch and review attribution/permissions, credential
access in the final desktop/launchd context, and accepted production cutover remain
external execution evidence. They are not mislabeled as green implementation tests.
The current Principal, unknown processes/worktrees and production bridge are preserved.

The full code/contract/testdata trees, changed baseline sources, diff, raw evidence,
requirements and decisions are packaged in projects/zero-employee/review-packets/
issue-602-restoration-complete-v1. New private instruments bind packet bytes to Git
commit/tree objects and prove source coverage offline. The final issue publication
will point to one flat downloadable Markdown file and its hash. Next actor reads this
SOW and the packet, handles elder defects if any, and performs credential/canary/cutover
checks at the approved checkpoint; do not repeat the accepted PR93 work or bootstrap
new Principal authority from console labels.


## tmux-seat-identity-runtime-SOW-35-doctrine-cli-compatibility-correction.md

---
sow: tmux-seat-identity-runtime
n: 35
schema_rev: 17
project: zero-employee
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: native runtime alias no longer shadows Python doctrine CLI; live canaries
  execute doctrine help and native runtime; full gate passes and review packet is
  superseded with corrected source
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator finish all implementation before elders review
---

# Correct native runtime and doctrine CLI name collision

SOW34 implementation-ready statement needs this correction before seat deployment.
Final boot-path descent found cmd/zeo/main.go dispatches native commands but has no
orient or other Python doctrine commands. Makefile build-go explicitly preserves the
Python zeo installation. The generated zeo alias added in 9d1dd18 would shadow that
CLI. The previous live runtime_entrypoint test proved executable selection only,
not compatibility with the required boot commands. This is a real implementation gap.

Decision: name the pinned native entry zeo-runtime, preserve ordinary zeo lookup, and
exercise actual zeo --help in the live provider environment with an orient-command
assertion. Update native-command runbook examples. Re-run the full gate and both live
profiles, push the correction to PR95, then replace the issue602 review packet with a
new complete file. Tell the feedback issue to hold the old packet while this finishes;
no reviewer is asked to solve the gap. Principal implements the correction itself.

Packaging note: the prior apparent remote-byte mismatch was an instrument issue.
GitHub's blob bytes match the original packet exactly; gh api raw text renders its
39 ESC bytes as caret notation. Base64 blob readback verified the immutable commit
and SHA256. The actual source correction here is separate from that packaging fact.


## tmux-seat-identity-runtime-SOW-36-corrected-restoration-implementation-handover.md

---
sow: tmux-seat-identity-runtime
n: 36
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator complete all implementation before elders review
---

# Corrected restoration implementation completed

Created: 2026-09-08. Status: HANDOVER. Supersedes SOW35 and corrects the CLI
entry claim in SOW34. Runtime implementation is complete at
75135463172c7b161e2a97fdbc06caea818746a0, pushed to PR95:
https://github.com/rodriveracom/zero-employee/pull/95
Base is accepted PR93 main 185e37fdc4c1b74bd9e8d889497fe791470d42c1.
All four required CI checks passed at this exact head. Review remains required.

The generated native entry is zeo-runtime; ordinary zeo remains the Python doctrine
CLI. The new unit test executes the doctrine entry and verifies repeated setup. Both
live profile tests execute zeo orient --help and verify pinned zeo-runtime lookup.
This resolves the actual shadowing defect found after SOW34. No unverified CLI alias
claim remains in the current runbook docs/operator-seat-restoration-v2.md.

All lifecycle, allocation, multi-workspace, workflow, conflict recovery, provider
preflight and restoration functionality recorded in SOW34 remains implemented.
The final full gate is restoration-doctrine-cli-verify-v2.log: 1156 Python passes,
one existing skip, full Go vet/race. restoration-complete-live-v2.log passes both
Master and Sparring profile tests at the exact SHA, including doctrine_entrypoint,
additional workspace commit, reconnect, coordinator crash, tmux server loss,
retirement, reservation reuse and repeated stop. Both preserve Principal unchanged.
restoration-complete-launchd-v2.log passes the actual macOS launchd service test.
These logs live under recovery/20260907-runtime-outage and are copied into the new
review packet with a source/binary receipt.

The old issue602 packet at 9d1dd18 is superseded; its review hold stays until the new
complete file is verified and published. New packet directory:
projects/zero-employee/review-packets/issue-602-restoration-corrected-v1.
It embeds the entire cmd/internal/contracts trees, both runbook revisions, changed
baseline bytes, diff, raw tests, exact CI receipt, requirements, SOW35/36 and offline
source attribution verification. Publication records will carry the final file hash
and immutable download URL. No elder review is needed to finish this implementation.

Live tests use a deterministic provider probe, not a Claude model. Actual Claude
login is unconfirmed after the earlier failed check; there was no blind auth retry.
No authorized remote canary repository was supplied. Model execution, remote
SSH/HTTPS write/readback and review attribution, credential availability in the final
launch context, and controlled production admission remain execution evidence.
This handover does not claim production Master/Sparring replacement, organization
authority, accepted work, descendant termination, or bridge retirement. Principal and
other actors/worktrees are preserved. Follow-up is independent implementation review
and the explicit provider/remote/cutover checkpoints, not reimplementation of PR93.


## tmux-seat-identity-runtime-SOW-37-workflow-review-corrections.md

---
sow: tmux-seat-identity-runtime
n: 37
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: Both elder workflow defects and R1 through R8 dispositions implemented
  and behaviorally verified; exact head evidence and one-file review packet published
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator continue Judge Dredd implementation without stopping
---

# Complete workflow review corrections

Created: 2026-09-08. Status: DESIGN. Continues SOW36 under explicit Operator
execution authority. Reviews 5589568475 and 5589579282 of runtime 75135463 are
preserved in review-packets/issue-602-workflow-corrections-v1. Earlier lifecycle
acceptance is not reopened. Owned runtime and org worktrees are clean; unrelated
active worktrees are preserved.

Confirmed in source: rebase argv carries no configuration overrides; assignedRebase
checks only head-name and orig-head, not saved update-ref operations. Body verification
discards checked bytes and passes the original path to gh. SHA pins are syntactic;
provider auth reports login without identity; operator zeo-runtime name is not built.

Decision: fence rebase configuration and generated execution flags; refuse unsafe
saved continuation metadata, preserving manual abort/recovery. Assert the entire ref
set across normal/conflict cases with local and worktree config. Retain committed body
bytes and supply them through owned stdin, including REST reviews, with a real paused
transport test proving later replacement cannot change submitted bytes. Review/merge
pins must be commit objects held locally at the explicitly fetched PR head; no local
object claim will be labeled proof of cognitive inspection or independent acceptance.
GitHub branch protection remains the merge approval authority.

Also correct the provider state to observed unspecified login, make operator runbook
commands executable from the built native path without masking Python zeo, add the
live-PID mismatched-birth test, record observed canary values and doctrine path/digest,
and attribute final full/launchd logs to exact clean source and executable. Distinguish
partial worktree allocation and document manual recovery, held stop reservations,
cooperative same-UID destructive stop reachability, compatibility reporting and
source revision observation limits. No new per-seat isolation claim is introduced.

Falsification: any unassigned ref moves, transport receives replacement body bytes,
unknown/unfetched SHA reaches review/merge, or the documented binary entry fails.
These are executable tests, not grep presence. Run the full gate, actual macOS smoke
and both profile canaries at the final clean committed head, then publish the complete
source/evidence file. No request for elders to finish implementation. Actual provider
login/model execution and authorized remote canary/admission evidence remain separate;
no production Principal or unknown actor is replaced during these repairs.


## tmux-seat-identity-runtime-SOW-38-workflow-corrections-verified.md

---
sow: tmux-seat-identity-runtime
n: 38
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator implement all elder corrections under Judge Dredd authority
---

# Elder workflow corrections implemented and locally verified

Created: 2026-09-08. Status: HANDOVER. Supersedes SOW37's working state.
Implementation ffa5379159171a134d5409417370093d363110cb is pushed on the owned
runtime session branch. PR95 merged as a8e772213519b003a9c618257992c402e130e074;
its tree matches reviewed 75135463. The owned branch fast-forwarded to that base
before committing these changes. Follow-up PR96 is now ready, with CI running:
https://github.com/rodriveracom/zero-employee/pull/96

Both required workflow defects are closed at the implementation: rebase options and
local/worktree config cannot widen ref updates, and continuation checks the saved
sequencer before allowing it to run. Committed bodies are retained as bytes, written
to an unlinked owned descriptor, and supplied on stdin across exec. The original
pathname is absent from the executed body's input arguments. The exec boundary also
handles initially closed stdin, empty input and input larger than pipe capacity.

R1 requires a local commit exactly equal to the explicit guarded PR fetch cache,
with generated refmap/tag/recursion restrictions. Equality proves fetched-head
agreement and possession, not cognitive inspection or independent acceptance.
R3 reports OBSERVED_UNSPECIFIED_LOGIN with launch UNVERIFIED and authority NONE.
R4 runbook revision 3 uses the actual built absolute binary path and preserves Python
zeo; v1/v2 carry header supersession notices. R5 same-UID physical stop reachability
is documented as the accepted cooperative boundary, not presented as isolation.
R6 directly tests a live PID with another birth as REPLACED. R7 reads both worktree
commit identities and doctrine executable path/digest, logs observed absence, checks
launchd source/binary and changed restart PID/birth, and accurately describes revision
comparison. R8 distinguishes allocation_target_partial and preserves its evidence
across retries. Manual partial-allocation recovery, held STOP_REQUESTED reservations,
compatibility reporting and matched-reader rollback are explicit in the runbook.

Final clean-source execution logs under recovery/20260907-runtime-outage all carry
VALIDATION_START/END source/tree, clean state, exit and optional binary hash:
workflow-final-full-gate-v1.log is make verify green, 1156 Python passes/1 prior skip
and complete Go vet/race. workflow-final-live-master-v1.log and
workflow-final-live-sparring-v1.log pass with Principal unchanged and real primary/
additional commit identity readback. workflow-final-launchd-v1.log passes with
observed daemon incarnation change. workflow-final-boundary-tests-v1.log passes
all ref-containment, paused body replacement, actual exec, fetched target, live PID
replacement and partial-allocation checks. Native binary SHA256:
7ee090efe3ac27c64db319c414be98bcdf79c70dbd209eac7b0ad7980ee77085.
The new attribution instrument has its canonical home in tools/stream-instruments.

The one-file packet is being finalized in review-packets/issue-602-workflow-corrections-v1;
publication records will preserve the final file digest, exact-head CI and download
readback. Existing elder reviews are archived verbatim there. No elders were asked
to finish implementation. After CI and packet verification, publish the replacement
file, final PR description and issue602 correction receipt. Do not leave this handover
as evidence that CI already passed: it is still running at this filing.

Actual provider authentication/model execution, authorized remote transport/review
attribution and production cutover remain separate execution evidence. These canaries
use a deterministic provider probe. No auth retry, production replacement, bridge
retirement or cleanup of another actor's worktree occurred. The Principal is preserved.


## tmux-seat-identity-runtime-SOW-39-launchd-ci-attribution-wiring.md

---
sow: tmux-seat-identity-runtime
n: 39
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: Canonical macOS Make target supplies expected clean checkout SHA; exact
  target and CI pass and final packet is regenerated at corrected head
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator finish every required implementation
---

# Wire source attribution into the canonical macOS gate

Created: 2026-09-08. Status: DESIGN. Corrects SOW38 implementation-complete state.
PR96 job102189603529 failed at real_darwin_test.go source attribution assertion.
The test now requires ZEO_TEST_EXPECTED_SHA, but Makefile go-unit1-gate-macos still
passes only ZEO_RUN_LAUNCHD_TEST and ZEO_TEST_BINARY. Local explicit tests passed
because the attribution runner supplied the missing variable. This is a confirmed
integration gap, not a flaky CI runner or grounds to bypass the new assertion.

RETRY with correction: pass git rev-parse HEAD from the checkout into the canonical
Make target, then run that exact target on the final clean commit. GitHub checks out
a PR merge commit, so use the actual checkout HEAD rather than inventing a PR-head
expectation for the binary built there. Falsification: a failure remains when the
canonical target supplies the correct clean build SHA. Preserve strict attribution.

Push the one-line Make correction to PR96; rerun clean-source full/live/service tests
and regenerate the final evidence under a new packet directory/version. CI must pass
before publication. The previous ffa5379 evidence remains valid for what it ran and
is retained; it is not relabeled as the new head. No elder review request or production
seat replacement is made while completing this fix.


## tmux-seat-identity-runtime-SOW-40-workflow-corrections-final-handover.md

---
sow: tmux-seat-identity-runtime
n: 40
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator finish all elder implementation findings
---

# All workflow corrections complete at the final reviewed candidate

Created: 2026-09-08. Status: HANDOVER. Supersedes SOW39; replaces SOW38's candidate
head and pending-CI statement. Runtime final head:
0a26c7d3157b40c1057306ccb0f82026bed3fa70, pushed to PR96:
https://github.com/rodriveracom/zero-employee/pull/96
All four required CI checks are SUCCESS at this head. Deep governance is explicitly
SKIPPED; separate review remains required. No self-approval or protection bypass.

SOW38's implemented workflow fixes remain. The one-line Make target correction now
supplies the actual checkout source revision to the strict launchd smoke test. The
exact canonical make go-unit1-gate-macos passes locally and on GitHub macOS arm64.
The final full gate passes with 1156 Python tests/1 existing skip and complete Go
vet/race. Both live seat-profile tests pass with Principal unchanged. Targeted ref,
body replacement, real exec, fetched-commit, replacement-birth and partial allocation
tests pass. All final logs are attributed to the clean final head:
workflow-final-full-gate-v2.log; workflow-final-launchd-v2.log;
workflow-final-live-master-v2.log; workflow-final-live-sparring-v2.log;
workflow-final-boundary-tests-v2.log. They live under recovery/20260907-runtime-outage.
Preserved final executable: zeo-workflow-corrections-v2, SHA256
2fa3990cec995b04ad264c37689e0edc4124a94c594c5c7c902bc4395f83da87.

The replacement single-file packet lives in
projects/zero-employee/review-packets/issue-602-workflow-corrections-v2. It includes
current complete runtime source roots, baseline bytes, diff, requirements/SOWs,
verbatim elder feedback, full raw attributed execution logs, exact CI receipt,
validator and offline source attribution/corruption tests. The v1 preparation folder
preserves the first candidate and CI wiring failure; it is not the final deliverable.
Packet publication records will carry immutable commit URL, byte count, SHA256 and
binary-safe remote download verification. The earlier complete-restoration packet is
superseded for code review by this candidate; accepted lifecycle findings remain closed.

Implementation has finished before requesting elder review. No production actor is
launched or admitted here. Actual Claude authentication/model execution, authorized
remote write/review attribution and controlled cutover remain separate execution
proofs. Same-UID stop access includes physical effects and is documented; no per-seat
OS sandbox or independent approval is inferred. Do not label local possession of a
fetched PR commit as cognitive review. Preserve Principal, unknown resources and the
bridge through the separately accepted deployment process.
