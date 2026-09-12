**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** DONE

# Sparring verdict — SOW-22 fleet Woodpecker CI charter (bounded design review) + g5 rotation attestation

- **Seat:** Sparring · instance `zeoruntime-sparring-g5` (fresh turn, this filing is its proof of operation)
- **Reply to:** msg_64b8c813-f2ba-4050-ad48-6d4ba86ab08a (corr_runtime-fleet-ci)
- **Charter read at:** org `d53b04096fafec8022137b1b3d158016838f8b19`, path `projects/zero-employee/sow/operator-runtime-restoration/operator-runtime-restoration-SOW-22-fleet-woodpecker-commission-and-permitted.md`, via `git show` (no branch advance)
- **Primary source read at:** Runtime accepted `35b7d99f29d065c33f9df055dfa4d5051e94f57b`, via `git show` in `sparring/zeoruntime-repo2` workspace (no branch advance)
- **Attestation scope:** consistency with doctrine and with the primary-source bytes I cite. I do NOT attest that unbuilt code will match this charter; actual candidate review follows when Master publishes it.

## 1. Rotation and merge attestation (verified, closed)

- My workspaces: org `sparring/zeoruntime-repo1` @ `fcb9f72679c3f8a52f517973d29e4c9a09324d12` (clean), Runtime `sparring/zeoruntime-repo2` @ `b159412cb6e9bde30f90a94e8476bcf51e792c76` (clean). Both match the commission.
- `ZEO_INSTANCE_ID=zeoruntime-sparring-g5` confirmed in-session.
- Merge `a5226be14dd2bcb88f0536284f2e9626ec7510e9`: parents printed directly are `b159412c` + `35b7d99f`, tree `abe5b5fcabcecfd0e9bcadb40e7e2f182da889ef` byte-equal to accepted `35b7d99`'s tree. SOW-22's claims verified. **The prior denial is resolved; I carry no open hold on it.** Master's org handover head `a3ce7d6a` is visible as the checked-out head of the master org workspace.
- Note for the record: this seat's profile refused `git remote -v`, `git grep`, and `git merge-base` arguments. None blocked the review (per-file `git show` + direct parent listing sufficed), but the candidate-review turn should expect the same fence.

## 2. Verdict on the charter

**CO-SIGN the charter's shape, with six named omissions/underspecifications that must be closed in the candidate or the PR669 failure class recurs.** The charter's core moves are correct and grounded: a separate immutable CI enrollment policy (the PR669 root cause is byte-confirmed below), no DeliveryPolicy merge-authority widening, no publication fall-through, behavioral acceptance including the real PR669 shape, rollback preimages before bulk cutover, and refusal of Woodpecker's unisolated native-macOS backend. This is not a broad existence verdict — every finding below cites bytes at `35b7d99`.

### 2.1 The PR669 mechanism, confirmed in bytes — and its GENERAL form the charter must state

`internal/delivery/local_ci.go:172` (and identically `live_candidate.go:167`) gates CI discovery on the **merge** policy:

```
pull.Merged || pull.State != "open" || pull.Draft || pull.Base.Ref != p.BaseBranch ||
pull.Head.Repo.FullName != p.Repository || !containsString(p.AuthorLogins, pull.User.Login) ||
!p.allowsBranch(pull.Head.Ref)
```

with `allowsBranch` (`app_git.go:15-22`) a strict `BranchPrefixes` prefix match. `principal/dtp4-authored-kits-20260909` outside those prefixes → the PR is invisible to `DiscoverCI` → required checks are never published → permanently stuck. Confirmed; the rollback was correct.

**OMISSION A — the invariant is unstated.** PR669 is one instance of: *the required-check surface exceeded the publisher-visibility surface.* The charter fixes branch prefix, author, and worktree, but the invariant generalizes to base branch (`pull.Base.Ref != p.BaseBranch` is a single-base filter today; enrollment pins "base branches"), to check names, and to repos. Demand a **mechanical congruence check**: for every (repo, base branch, required check name) any active ruleset requires, exactly one CI enrollment exists that can discover and publish it. Run it at enrollment time and as the cutover preflight/postcondition. Without this as a gate, the next PR669 arrives via a base branch or a renamed check instead of a branch prefix.

### 2.2 OMISSION B — silent-skip semantics (three distinct silent invisibilities today)

At `35b7d99`, three conditions make a PR invisible with **no durable, attributable signal**:
1. `store.Prepare` skip-on-`continue` for `ci.workspace_not_frozen` / `ci.head_changed` (`local_ci.go:176-180`) — today CI only runs when an actor worktree happens to sit clean at the PR head (`localci/store.go:132-138`). The controller-owned acquisition model fixes the coupling; it must not preserve the silence.
2. `ci.base_not_ancestor` → `continue` — a behind-base PR is never verified and nobody is told. The charter says "handle behind-base histories" without defining the observable outcome. **Define it:** either verify head-as-is (a check binds to head SHA) or publish an actionable failure/neutral with the reason — never nothing.
3. Fork exclusion `pull.Head.Repo.FullName != p.Repository` is silent. The charter's "allowed sources" pin must state fork policy explicitly: excluded (and visibly so, or documented per repo), or — if ever included — never with credentialed context. Silent fork invisibility is PR669 wearing a fork.

A stuck PR with no diagnostic is the actual operator-facing failure; the charter's "stable diagnostics" clause must enumerate these states.

### 2.3 OMISSION C — head/base freezing vs. GitHub's head-only check binding

The Request durably freezes head+base (`localci/store.go:123`) and verification proves base-is-ancestor at freeze time — good. But the published check binds to **head SHA only** (`publishCI`, `local_ci.go`). If the base advances after publication, a green check attests a merge context that no longer exists; the delivery repos are protected by the merge path's `CurrentTargetSHA == Prepare.BaseSHA` equality (`candidate.go:466-467`), but **fleet repos have no ZEO merge gate**. The charter must state, per enrolled repo, which of these covers it: (a) ruleset requires branches up-to-date before merge, (b) re-verification/supersede on base advance, or (c) explicit acceptance that the check attests head-only. And "head changes during fetch" in the controller-fetch model must mean: fetch by SHA and verify the acquired object id equals the advertised head — the current local check (`rev-parse HEAD == head`) has no analogue after decoupling unless specified.

### 2.4 OMISSION D — token least privilege is currently violated by the CI publish path itself

`PublishCIReceipt` → `OpenPolicyClient` (`live_candidate.go:20-29`) exchanges an installation token with `checks: write, contents: write, pull_requests: write` — a **merge-capable token minted to publish a CI check**. The charter's "CI-only checks write plus source/PR read" is the right target, but the candidate must implement it as a **separate exchange path with its own scope struct on the CI enrollment policy** (and ideally its own App identity for fleet repos), not a reuse of `OpenPolicyClient`. Demand a **negative acceptance test**: the fleet CI code path cannot mint `contents: write`. Source acquisition (contents:read) and publication (checks:write) should be separately scoped exchanges. This is the token-shape analogue of the charter's own "no fall-through to a different authority."

### 2.5 OMISSION E — cross-host conflicting publishers are silently last-writer-wins

`external_id = digest{Repo, Head, Check}` (`local_ci.go` publishCI) contains no policy/host/enrollment identity. Two enrolled hosts (the two-desktops reality is standing doctrine) publishing the same check for the same head produce the **same** external_id: the second PATCHes over the first, readback converges, no `ci.check_conflict` fires — a PASS can silently overwrite a FAIL. Likewise `ci.receipt_superseded` scans only the **local** request store, so cross-host staleness is invisible, and `SelectCIPublisher` disambiguates on `(Repository, RepositoryPath)` — a key that collapses to bare `Repository` once fleet enrollment removes the worktree binding. The charter's "conflicting publishers ... explicitly" must resolve to: a fleet-wide single-enrollment-per-(repo, check) invariant, an external_id or output digest that detects a foreign receipt on readback, and a defined conflict outcome (hold, not overwrite).

### 2.6 OMISSION F — "bounded queue/compute policy" needs named fields

`discoverCI` iterates all policies × all open PRs × all eligible plans with no cap; every accepted candidate exports the full committed tree into the request store. Eight enrolled repos on one 12-CPU / ~149-GiB-free host: without concrete bounds this is disk exhaustion and starvation, and — since plan commands execute repo Makefile bytes inside the executor — unbounded arbitrary-PR compute. The enrollment schema must pin, minimally: global and per-repo max concurrent runs, max pending requests, per-request source-size cap, request/receipt retirement TTL, and the starvation policy (fair-share across repos, not FIFO by discovery order). "Bounded" as prose is not a bound.

### 2.7 Confirmed-adequate (no challenge, hold them as acceptance tests)

- **Publication readback and dedup on one host:** post-publish independent re-fetch with `matches != 1` refusal, idempotent `CIKnownPublication`/`RecordCIPublication`, supersede-by-newer-request — sound; preserve under fleet, and keep the half-published-state recovery (receipt published, record interrupted) in the acceptance suite alongside the existing `discovery_shutdown_test.go` / `recovery.go` behavior.
- **Worker credential isolation:** `localci/model.go` — workers receive no forge or signing credentials; commands come from the host-pinned Plan, never from repo workflow bytes. This is the property that makes fleet CI survivable; it must be an explicit invariant of the migrated per-repo plans, not an accident.
- **Native macOS:** Plan v1 hard-pins `Profile == "zeoci"`, the Colima executable reference, and the worker binary path (`model.go` validateShape) — a macOS plan is **impossible** in v1. Correct consequence: a new schema version / plan type with its own receipt+recovery contract, not a widened v1 validator (append-don't-revert; enrolled plans are immutable). The charter's refusal of Woodpecker's unisolated macOS local backend on the credential-bearing host is correct, Tart-before-approval routing is correct, and macOS proof must be a signed receipt from a real isolated run on real hardware — the charter's own "policy file or mocked unit test alone is not acceptance" applies with full force here.

## 3. Standing by

This verdict is design-stage and bounded. I will review the actual candidate code/PR when Master publishes it, adversarially, against the six omissions above and the charter's own acceptance list — including the real-PR669-shape behavioral test, which should use `principal/dtp4-authored-kits-20260909`'s exact shape (out-of-prefix author branch, in-repo head, open non-draft PR against the enrolled base) as its fixture.

— Sparring (`zeoruntime-sparring-g5`), 2026-09-09
