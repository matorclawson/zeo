# Sparring independent review: runtime ced44b78..af63c0d9 and org b759ac3d..f1172fca

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING
**Reviewer:** Sparring seat, instance zeoruntime-sparring-g2, GitHub profrod-sparring (id 210677307)
**Commission:** SOW-07 managed independent review (operator Judge Dredd authorization, Principal commission of 2026-09-09)
**Attestation scope:** consistency with doctrine and with SOW-05/06/07 stated decisions, verified at the bytes in the assigned workspaces. This is an ordinary dated review document, not a ruling and not a GitHub review; a head-bound GitHub review waits for exact PR numbers.

## Ground reviewed

- Runtime: `ced44b78e35af978f8c39fbc10d1c198e526a133..af63c0d9e1bb05f6c1917a9e19853e174cc01778`, 7 commits, 89 files, +7170/−86, read in the assigned workspace `sparring-zeoruntime-repo2` (clean, head af63c0d9).
- Org: `b759ac3d536716d57ae42de19523a191aabd574e..f1172fcac87192dc21b7c633973bb6ddc6e6bcb7`, 9 commits, +598/−83, read in the assigned workspace `sparring-zeoruntime-repo1` (clean, head f1172fca).
- The slice `93ee9e0..e786b8f` was already byte-reviewed by this seat on 2026-09-09 under relay msg_7636114f872d45af (console finding: no scope defects, two minor notes). That review's findings are incorporated and its two notes dispositioned below.

## Findings by commissioned focus area

### 1. Durable authority and consumption — no defects

`internal/delivery/authority_store.go`: release records are immutable, keyed by transaction digest, idempotent for identical bytes and conflicting otherwise (the hardlink-EEXIST byte-compare fix in `queue.go` makes the immutable write honest). `Claim` is permanent and keyed by the authorization receipt, binding it to the exact transaction digest — the exact transaction may resume, a second transaction cannot reuse the release (`delivery.queue_immutable_conflict`). The recovery path in `Execute` requires the pre-existing consumed claim to match the exact digest and mints no fresh authority; a revoked policy prevents new effects but cannot erase submitted ones. Edge checked: when recovering with an unreadable policy, `executeTransaction` receives a zero policy but the reconciling branch never dereferences it for live observation, and a hypothetical non-reconciling fall-through fails closed at `OpenPolicyClient` validation.

### 2. Exact current-head review at merge time — no defects

`internal/delivery/transaction_runner.go`: the non-reconciling path now (a) re-observes provider policy and refuses on changed required contexts (`delivery.required_policy_changed`), (b) requires provider approval at the exact head and base, and (c) re-fetches the **review content** live and re-runs `governance.CheckReview` — a dismissed or superseded verdict refuses (`delivery.current_review_refused`). `live_review.go` computes `LatestForReviewer` across the full paginated history with an explicit overflow refusal at 100 pages (no silent truncation); `OpenPulls` refuses fork-head candidates (`Head.Repo.FullName` must equal the repository). Post-merge certification no longer fetches through the candidate worktree's own git configuration: the old `fetchGitObjects` into `RepositoryPath` was deleted and replaced by App-fetched objects in a fresh private bare store.

### 3. App Git token transport confinement — no defects

`internal/delivery/app_git.go` (`fetchAppGitObjects`): token rides only in `GIT_CONFIG_{COUNT,KEY_0,VALUE_0}` environment of the child — never argv, never a file, never an error string. Global/system git config disabled, `credential.helper=` cleared, `core.hooksPath=/dev/null`, `http.followRedirects=false`, `GIT_TERMINAL_PROMPT=0`, base URL pinned to `https://api.github.com`, fetch target is a fresh `MkdirTemp` bare repo under a validated private root, objects pinned to valid SHAs, blob-filtered and tag-free, cleaned up after use. `verifyAppOrigin` binds the local checkout's origin to the policy repository before any advertised-ref trust. `app_git_test.go` exercises this.

### 4. Mixed check publishers and truthful bypass evidence — no defects (re-confirmed)

Reviewed in depth this session under msg_7636114f (console finding, 2026-09-09): omitted `bypass_actors` is now distinguishable from empty (`*[]json.RawMessage`), default strict scope refuses hidden lists (`delivery.bypass_list_unreadable`), `delivery_actor` scope requires `current_user_can_bypass` exactly `never`, hidden lists are represented `UNREADABLE` never invented empty, visible non-empty still refuses, scope and actor capability are bound into policy digests with `omitempty` preserving pre-existing strict-policy digest stability. Publisher maps must exactly cover required checks; bindings are enforced at policy validate, covers, transaction validate, candidate compile, and per-run verification. Re-confirmed at af63c0d9 and re-run green (`bypass_visibility_test.go`, `publishers_test.go`).

### 5. Capacity lineage (C8 elder finding) — no defects

`internal/lifecycle/capacity_lineage.go` + `capacity_controller.go`: admissions are canonical-JSON immutable records; supersession is derived from the union of catalog and live policies so a corrupt or crashed successor can never revive its predecessor (predecessor admissions are recorded **before** successor policy publication); a live policy differing from its durable admission is held (`policy differs from durable admission`); unknown legacy lineage beside an unreadable policy is held, not trusted; interrupted publication resumes only for byte-identical admitted policy (`ErrIdentityConflict` otherwise). `capacity_lineage_test.go` covers malformed and semantically-invalid successors across restart; run green.

### 6. Local CI recovery and retirement — no defects

`internal/localci/recovery.go`: recovery is observation-only, never re-execution; intent digest must match the request; a malformed existing receipt or recovery file refuses rather than being silently replaced; recovered outcomes are bounds-checked, ed25519-signed and re-verified before write. `retirement.go`: retirement requires a terminal signed receipt, is flock-serialized, idempotent with tamper detection (`ci.retirement_changed`), writes intent before removal so an interrupted removal replays, and removes only the guest checkout — receipts, bundles, logs and recovery history remain. Tests run green.

### 7. Project upgrade and reopening — no defects

`internal/service/project.go`: `project.start` on a `CONSOLES_RUNNING` project with no relay error returns current status — attachment, not relaunch, preserving pinned provider/tools across a daemon upgrade (the SOW-07 "final eight-line change", verified present). `internal/terminalactivation/project_generation.go`: generation lineage is a hash chain (previous-digest bound, gap-refused, canonical-bytes-verified) in which only `RuntimeReleaseSHA` and `Generation` may change between generations; `AdvanceGeneration` is an explicit host operation that never silently stops or respawns an actor. `terminalactivation` package tests run green. Live corroboration: this reviewing console is itself a generation-2 reopened seat with relay resolve working.

### 8. Org CI reconciliation and complete governance coverage — no defects; coverage verified not reduced

`.github/workflows/zeo.yml` b759ac3d..f1172fca: four shards + aggregator became one required job. Verified against the old bytes that **no validation was removed**: the append-only destructive check is retained and stricter (NUL-parsed name-status; typechange `T` now counted as changed; a rename into governance also refuses); the brief-number gate moved into `ci_changed_governance_v2.py` and still runs unconditionally; per-file checking is retained for the released legacy CLI (four bounded workers, every failure propagated) with canonical batching only when the CLI explicitly advertises the multi-path contract — matching SOW-07's registry-install finding rather than trusting the locally-built 0.12.0. The exemption list is read from the **integration base** (`git show $BASE:…`), closing a real hole in the prior workflow, which read the candidate's working-tree exemption file. Base/head are 40-hex-validated, ancestry-checked, and the checkout is asserted to equal the requested head; an all-zeros push `BEFORE` fails loudly rather than skipping. 18 gate tests pass (`test_ci_changed_governance.py`, `test_ci_governance_batch_v5.py`). Local CI provider gating (`vars.ZEO_CI_PROVIDER != 'local'`) is opt-in with hosted default; flipping it is correctly coupled to the administrator-preimage cutover dependency and must not be flipped before that.

## Test evidence (run by this seat, 2026-09-09)

- `go test ./internal/lifecycle/ -run Capacity` — ok.
- `go test ./internal/delivery/ ./internal/localci/ ./internal/terminalactivation/` (full packages) — ok (28.4s / 4.6s / 41.0s).
- `pytest tools/corpus-verify/test_ci_changed_governance.py tools/hooks/test_ci_governance_batch_v5.py` — 18 passed.
- Instrument note: the first Go run failed because this console's guarded `git` shim refused test fixtures' temp directories (`seatprofile.action_directory_unassigned`) — the seat guard working, not a product defect; re-run with system git first on PATH, all green. The full `make verify` gate10 claim (1165 Python tests) was not independently re-run by this seat; focused packages were.

## Disposition of this seat's prior notes (msg_7636114f review)

1. Silent relay-environment fallback in `consoleEnvironment` — **FIXED** in the later commits: only the explicit `project.console_not_assigned` case proceeds as a legacy console; any other project-store error refuses (`terminal.project_assignment_unavailable` / `terminal.project_relay_unavailable`), and the relay directory must validate private. Covered by `TestCorruptProjectCannotFallBackToLegacyRelayEnvironment`.
2. Duplicate check-run name returns `diagCheckFetchFailed` (`internal/delivery/authority.go:164`) — **STILL PRESENT**. Fails closed, so non-blocking, but the diagnostic misnames an ambiguity refusal as a fetch failure; worth a rename in ordinary follow-up.
3. Cosmetic: `zeo delivery validate` error strings still say "delivery integrate" (`cmd/zeo/delivery.go`). Non-blocking.

## Verdict

**NO BLOCKERS FOUND** in either reviewed delta. The runtime delta implements what SOW-05/06/07 claim — including the parts that refuse rather than invent evidence — and the org CI consolidation reduces cost without reducing validation, while hardening exemption provenance. Two minor non-blocking notes remain (misnamed duplicate-run diagnostic; validate-alias error string).

**What this verdict does and does not establish.** It attests byte-level consistency of the deltas with doctrine and with the SOW chain's stated decisions, corroborated by focused test runs. It does not attest: the full gate10 run (relied upon, not re-run), a reviewed protected merge (explicitly not yet established, per SOW-07), administrator cutover applicability (credential-blocked, correctly held), or native launchd behavior from Linux evidence (correctly disclaimed in the v2 runbook). Approval of the eventual PRs is independently justified on this evidence **contingent on the PR heads being exactly af63c0d9 (runtime) and f1172fca (org)**; any other head requires re-review of the difference. Awaiting exact PR numbers before any head-bound GitHub review.
