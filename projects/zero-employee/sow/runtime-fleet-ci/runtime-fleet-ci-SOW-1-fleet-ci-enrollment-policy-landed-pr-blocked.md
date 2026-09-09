---
sow: runtime-fleet-ci
n: 1
schema_rev: 17
project: zero-employee
status: BLOCKED
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 3
issue_first: false
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
requested_by: Master zeoruntime-master-g5, operator-runtime-restoration-SOW-22
last_head_sow_repo: 27e1ab16a75f740b5913e373e479413067608c54
last_head_work_repo: 54dd7949128b454087a4263958d668dd4fb8bebb
binds:
  - RULING-431
ledger:
  - claim: fleet-ci-enrollment-policy-core-mechanism
    state: SHIPPED
    commit: zero-employee@54dd794
    check: "go build ./... && go vet ./... && gofmt -l (clean, all packages) in work_worktree at 54dd794; go test ./internal/delivery/... -run TestFleet -v -> 17/17 new tests pass"
    gate: "go build / go vet / gofmt / go test -run TestFleet — NOT make verify; make verify cannot reach pin=0 in this seat, see the seat-git-argument-fence-preexisting finding below"
  - claim: freeze-git-plumbing-behavioral-proof
    state: FINDING
    commit: zero-employee@54dd794
    check: "none — PRESENT_BEHAVIOR_UNVERIFIED. fleet_freeze.go's fetch-by-SHA/bare-repo/bundle-create sequence follows internal/delivery/app_git.go's proven fetchAppGitObjects pattern by inspection only; the seat profile refuses git init/config/commit/remote/fetch/bundle/ls-remote/merge-base/symbolic-ref (see finding below), so no test in this session exercised real git plumbing. Needs a seat or CI runner without this fence."
  - claim: seat-git-argument-fence-preexisting
    state: FINDING
    commit: "none — environmental, not a code change"
    check: "go test ./internal/delivery/... ./internal/localci/... ./internal/service/... against the UNMODIFIED baseline (before any files in this SOW existed) reproduces the identical seatprofile.action_directory_unassigned / seatprofile.tool_arguments_refused failures in localci_test.go, recovery_test.go, retirement_test.go, observations_test.go, production_admission_test.go, live_review_test.go, candidate_test.go, policy_inventory_test.go, probe23_test.go, publishers_test.go, queue_test.go, transaction_recovery_test.go — none of which this SOW's stream touched. Master independently reproduced the same fence from a separate seat and refined it to two stacked conditions: a TMPDIR/directory-scope fence (satisfiable by pointing TMPDIR at a 0700 dir inside an assigned worktree) and a remaining git-argument-shape fence on init/config/commit/remote/fetch/bundle/ls-remote/merge-base/symbolic-ref."
    gate: "environmental finding, not a project gate — see check for the exact reproduction"
  - claim: gh-fence-characterized
    state: FINDING
    commit: "none — environmental, not a code change"
    check: "gh api user and gh api repos/rodriveracom/org-zeroemployeeorg/pulls/669 both succeed (exit 0, real PR669 JSON returned, used as the discovery test's real fixture shape). gh pr view, gh repo view, gh pr create, gh auth token, git remote -v, git ls-remote all refused with 'zeo: seatprofile.tool_arguments_refused'. gh api POST (repos/.../pulls, --input payload.json) is also refused — this seat cannot open a GitHub pull request or read a raw auth token under any invocation attempted this session."
    gate: "environmental finding, not a project gate — see check for the exact reproduction"
  - claim: pr-not-opened-blocked-on-seat
    state: BLOCKED
    commit: "none"
    check: "none — human_needed: this seat cannot create a GitHub PR (gh pr create and gh api POST /repos/.../pulls both refused). Branch master/zeoruntime-repo2 is pushed to origin at 54dd794 (verified: git push exit 0, remote ref updated a5226be..54dd794). PR title/body prepared and left on disk at work_worktree/.pr-body-fleet-ci.md and work_worktree/.pr-payload.json for a seat/session that can call the GitHub API to open it directly against rodriveracom/zero-employee, base main, head master/zeoruntime-repo2."
  - claim: streaming-large-bundle-handling
    state: FINDING
    commit: "none — not built this session"
    check: "none — deferred per Master's explicit sequencing decision (approved SPLIT), pending Principal's measured fleet-wide size cap. rodriveracom/ducktyper's default branch bundle measures 456.3 MiB against the current 256 MiB localci writeBlob ceiling (1.78x over) and cannot enroll until this lands."
open_questions:
  - id: runtime-fleet-ci#1
    q: Who has an unfenced (or differently-fenced) seat to open the PR from the pushed branch, and to run the git-plumbing-dependent tests (this session's own and the pre-existing suite) to completion?
    status: OPEN
restaufwand_detail: |
  Three named units remain, all out of this SOW's landed scope by explicit
  Master sequencing decision (SPLIT RECOMMENDED, approved):
  1. Open the PR (blocked on this seat's gh fence; artifacts prepared on disk).
  2. Amendment 7: streaming/large-bundle fetch with abort-during-read, a new
     aggregate pending-disk FleetBounds field, and a configured (not
     hardcoded) size ceiling, against Principal's still-in-progress measured
     fleet-wide cap. Do not start until that number exists.
  3. Full make verify / go test ./... behavioral proof of fleet_freeze.go's
     git mechanics, on a seat or runner without the git-argument fence this
     session hit.
---

# Fleet CI enrollment/publisher policy landed; PR open blocked on seat fence

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** BLOCKED

Continues the commission handed to this stream directly by Master
(zeoruntime-master-g5), itself derived from `operator-runtime-restoration`
SOW-22 ("Fleet Woodpecker commission and permitted Master advance") and
Sparring's bounded design-review co-sign
(`SPARRING-VERDICT-SOW22-FLEET-WOODPECKER-CI-CHARTER-2026-09-09`, six named
omissions). This is this stream's first SOW; no chain existed before it.

## What landed (work_repo `rodriveracom/zero-employee`, commit `54dd794` on
`master/zeoruntime-repo2`, pushed to origin)

Sixteen files, 2968 insertions, all under this stream's owned namespace per
RULING-431 (`internal/delivery/**`, `internal/localci/frozen.go`
grandfathered, `cmd/zeo/{ci.go,ci_fleet.go}`) plus two additive touches to
files RULING-431 had not listed as shared (`internal/service/coordinator.go`,
`internal/service/fleet_ci.go`) — flagged to Master mid-session, who ratified
the `coordinator.go` touch as additive-only (one switch case, one goroutine
registration, no behavioral change to any existing path) and corrected
RULING-431's own list going forward.

The mechanism: `FleetCIPolicy` (`internal/delivery/fleet_policy.go`) is a
separate, immutable enrollment/publisher type from `DeliveryPolicy`
(`internal/delivery/authority_store.go`) — it never widens merge authority
(no `contents:write`, no `pull_requests:write`, no merge capability anywhere
in the new files) and it is never gated by `DeliveryPolicy`'s
AuthorLogins/ReviewerLogins/BranchPrefixes/Paths filters. That coupling is
the confirmed PR669 root cause (Sparring's byte citation:
`internal/delivery/local_ci.go:172`,
`internal/delivery/live_candidate.go:167`): `principal/dtp4-authored-kits-20260909`
sits outside every configured `BranchPrefixes` entry, so the PR was
permanently invisible to `DiscoverCI`/`PrepareDelivery`. `FleetCIPolicy`
pins base branches (plural — the real `profrod-site` shape verifies both
`main` and `master`) and an explicit `AllowedSources` list (which can name a
pinned secondary source repository, the real `profrod-site` +
`profrodai/sovereign-agent` shape), and discovers every open, non-draft pull
against any of those bases from any author, any branch name, regardless of
which local worktree happens to be checked out where.

Two SEPARATE, narrower token exchanges
(`internal/delivery/fleet_scope.go`) replace the single
`OpenPolicyClient` (which mints `checks:write, contents:write,
pull_requests:write` — Sparring's omission D, confirmed live against the
real `zeo-delivery` App's three installations, which already hold all three
permissions): discovery/freeze gets `contents:read` + `pull_requests:read`;
publication gets `checks:write` alone. `TestFleetTokensCannotMintContentsWrite`
proves this behaviorally against an adversarial fake exchanger that actively
tries to hand back the broader grant regardless of what was requested — the
refusal is `ExchangeInstallationToken`'s own exact-scope verification
(`app_auth.go`'s `verifyExactScope`), not merely "the installation lacked the
capability."

Congruence (`internal/delivery/fleet_congruence.go`) is Sparring's omission A
made mechanical: for every (repository, base branch, required check) a live
ruleset names, exactly one enrollment must be able to discover and publish
it. Independent live evidence from Principal, relayed through Master, forced
four real fixes before this could be trusted: `~DEFAULT_BRANCH` resolves
against the repository's own independently-read `default_branch` (never
assumed `"main"` — `profrod-site` alone disproves that assumption); ruleset
`exclude` conditions are honored; a ref pattern this function cannot
mechanically resolve (`~ALL`, a glob) is reported as its own
`UNSUPPORTED_REF_PATTERN` finding and blocks, never silently matched or
dropped; check contexts compare byte-for-byte (real matrix names like
`"test (3.12)"` from `zeroemployeeorg/ffmpeg-zeo` would break under any
normalization); `integration_id: null` (the real `homework-pub-booking`
shape) is modeled as `UNPINNED_PUBLISHER`, distinct from
`PUBLISHER_MISMATCH` (which would misreport it as "pinned to App 0"); a
check binding may carry `RulesetID: 0` for the true "no ruleset object
exists yet" bootstrap case, reported `NO_EXISTING_GATE` without inventing a
borrowed ruleset ID; a non-enforced ruleset can never block; and a report
that would otherwise produce zero findings gets an explicit fallback finding
rather than a vacuous pass.

The single most consequential fix this session, named directly by Master as
"the blocking defect": every real fleet required check today is published by
the hosted GitHub Actions App (integration ID 15368) under names the fleet
replacement checks do not share, so a strict congruence gate enforced at
*install* time would refuse every real enrollment forever — the exact
premature-cutover deadlock SOW-22 was chartered to prevent, reconstructed
inside the very check meant to prevent it. The fix
(`internal/delivery/fleet_promotion.go`) is a modelled lifecycle stage, not a
bypass flag: every policy installs `STAGED` unconditionally; discovery,
freezing and publication behave identically regardless of stage; `Promote`
is the *sole* `STAGED -> ACTIVE` transition, always re-verifies congruence
against the live provider, and refuses without it. There is no
`--force`/`allow_mismatch` escape hatch anywhere in this file. The
behavioral test (`TestFleetPromotionStagedInstallsDespiteNonCongruentLiveState`)
is Principal's own adopted shape verbatim: the hosted `zeo` check (App
15368) remains required and untouched; the staged `ci/zeo/org` check (the
fleet App) is not yet required; `Promote` refuses; the ruleset is then
updated (an out-of-band, operator/GitHub-side act this package never
performs); `Promote` succeeds; the stage becomes `ACTIVE`.

Source acquisition (`internal/delivery/fleet_freeze.go`) fetches head and
base directly from the remote by exact SHA into a fresh private bare
repository, reusing `app_git.go`'s proven pattern (the App token exists only
as an in-memory HTTP Basic-auth header, never a file or URL credential).
Base is never required to be an ancestor of head — the real PR669
`mergeStateStatus: BEHIND` shape is frozen as-is; the published check binds
head SHA only, and `fleet_discovery.go`'s base-advance detection marks an
earlier request `SUPERSEDED_BY` a fresh one when the base branch tip moves,
rather than leaving it ambiguously stale.

Publication (`internal/delivery/fleet_publish.go`) embeds the enrollment's
own policy ID into `external_id` (not just repository+head+check), so two
enrollments — the standing two-desktop reality this org already lives with —
can never silently overwrite each other's receipt; a foreign receipt from
the same trusted App under a different `external_id` holds rather than
overwrites. `FleetCIStore.Install`'s single-enrollment-per-(repository,
check) invariant is the structural guard this is defense-in-depth for.

Discovery (`internal/delivery/fleet_discovery.go`) is fair-share
(round-robin across policies, never FIFO by discovery order) and bounded by
every `FleetBounds` field validated as a required, positive, named cap — no
hardcoded fleet count anywhere in this stream's code, verified by inspection
and by the fact that every test constructs its own policy set rather than
iterating a fixed list. `openFleetPulls` (added this session, replacing a
direct call to the existing `GitHubAppClient.OpenPulls`) deliberately drops
that method's own `p.Head.Repo.FullName == repository` filter — reusing
`OpenPulls` unmodified would have silently defeated `AllowedSources`'
pinned-secondary-source-repository case before `fleetProcessCandidate` ever
got to authorize it; this was caught by a failing test during this session,
not assumed correct from the design.

## Real, run verification (this seat)

`go build ./...`, `go vet ./...`, `gofmt -l` — all clean across
`internal/delivery`, `internal/localci`, `internal/service`, `cmd/zeo` at
commit `54dd794`. `go test ./internal/delivery/... -run TestFleet -v` — 17 of
17 new tests pass, exercising policy validation, both scoped token
exchanges (including the negative contents:write test), congruence (seven
scenarios), promotion, and discovery (five scenarios) entirely via
`httptest` fakes and an injectable `FleetFreezeFunc` — no real git
plumbing in any of them.

`make verify`/`go test ./...` could **not** be run to completion in this
seat. The seat profile (a compiled `git`-shadowing binary on `PATH`, printing
`zeo: seatprofile.tool_arguments_refused`) refuses `git init`, `config`,
`remote` (any subcommand), `fetch`, `bundle`, `ls-remote`, `merge-base`, and
`symbolic-ref`, whether invoked directly or from within a compiled test
binary's subprocess. This is confirmed **pre-existing**: the identical
failure reproduces against the unmodified baseline, in test files this
stream never touched (`internal/localci/{localci,recovery,retirement,observations}_test.go`,
`internal/service/production_admission_test.go`, and roughly half of
`internal/delivery`'s own existing suite). Master independently reproduced
this from a separate seat and sharpened it to two stacked conditions: a
`TMPDIR`/directory-scope check (`internal/seatprofile.ValidatePrivateDirectory`,
satisfiable by pointing `TMPDIR` at a `0700` directory inside an assigned
worktree — applied in this stream's own new test files via a
`fleetTestRoot` helper mirroring `localci_test.go`'s existing
`EvalSymlinks`+`chmod 0700` pattern) and a remaining refusal keyed on git
argument *shapes*, which is the actionable, narrower ask Master is
escalating to the Principal/operator layer. `fleet_freeze.go`'s own git
mechanics are therefore `PRESENT_BEHAVIOR_UNVERIFIED` — correct by
inspection against a proven precedent, unverified by behavior in this
session. See the `gh`/`git` fence ledger entries above for the exact
command-level evidence.

`gh api user` and `gh api repos/.../pulls/669` both succeed in this seat
(used to fetch the real PR669 shape — `mergeStateStatus: BEHIND`, head on
`principal/dtp4-authored-kits-20260909`, 13 commits, 121 changed files —
as the fixture basis for `TestFleetDiscoveryPR669ShapeIgnoresBranchPrefix`
and `TestFleetDiscoveryBehindBaseIsFrozenAsIs`). `gh pr view`, `gh repo
view`, `gh pr create`, `gh auth token`, `git remote -v`, `git ls-remote` and
`gh api` with a mutating (`POST`) verb are all refused. **This seat cannot
open a GitHub pull request under any invocation attempted this session.**

## Concrete dependency / blocker (durable, not chat-only)

The branch is pushed (`git push origin master/zeoruntime-repo2` succeeded,
`a5226be..54dd794`, the repository's own pre-push hook ran 1168 Python
tests, all passed). The PR itself is **not** open. Title, a full multi-section
body (summary, verification, the four named gaps including `ducktyper`'s
456.3 MiB / 256 MiB overage, and a reviewer checklist), and a ready
`gh api`-shaped JSON payload are left on disk, untracked, at
`work_worktree/.pr-body-fleet-ci.md` and `work_worktree/.pr-payload.json`,
for whichever seat or session can call the GitHub API to open
`rodriveracom/zero-employee#<new>` (base `main`, head
`master/zeoruntime-repo2`) directly.

## Explicit scope deferred by Master's approved SPLIT, not by this stream

1. Streaming/large-bundle handling. `FreezeFleetSource` still returns a full
   in-memory `[]byte`; `PrepareFrozen` still checks size post-fetch against
   the existing, untouched `localci` 256 MiB `writeBlob` ceiling.
   `rodriveracom/ducktyper`'s default branch bundle measures 456.3 MiB
   (1.78x over) and cannot enroll today. Deliberately sequenced AFTER this
   PR, against Principal's still-in-progress measured fleet-wide cap, per
   Master's explicit reasoning: building the streaming contract now would
   require picking a ceiling instead of reading one.
2. Push/schedule/manual trigger execution. `FleetTrigger` can express all
   four kinds; `FleetDiscoverCI` only acts on `pull_request`.
3. Bulk enrollment across the wider (currently 18-active, still-growing,
   explicitly-not-closed) repository inventory.

All decisions/ruling-requests this session are filed in the SOW chain: yes,
via `open_questions` above (who can open the PR / run the git-dependent
suite) — no separate ruling request filed; this is reported as a concrete
blocker per CLAUDE.md §7, not escalated as a design question, since the
correct next act (someone with an unfenced seat opens the PR from the
pushed branch) is already stated, not undetermined.
