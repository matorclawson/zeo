# Master byte review — runtime `c0dd435..4bacf1a` (narrow advance grant)

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE
**Reviewer:** Master seat, GitHub identity `matorclawson` (guarded `gh api user`, g3 shim)
**Work repo:** `rodriveracom/zero-employee` · **Head reviewed:** `4bacf1a95acc52967dcedd02d7e52a7ae2c64df4`
**Base:** accepted runtime main `c0dd435` · **Scope:** 1 commit, 11 files, +303/−17
**Charter:** implements SOW-10, org `31bdfa67f0be44df831f0dc9c97f646814f65a51`
("Narrow continuing seat integration to additive branch advance"), which records this
seat's own readiness recon.

## Disposition

**No blockers.** The grant is exactly as scoped, the lineage is tamper-evident, and the
behavioral coverage is real Git rather than mocks. One non-blocking observation (O1) below.

No approval, no PR, no merge, no push performed by this seat.

## Method

Behavioral. Changed-surface suites run at the reviewed head under `umask 022`:
`internal/seatprofile`, `internal/terminalactivation`, `cmd/zeo` — all `ok`. Worktree clean
at start and end, HEAD unchanged at `4bacf1a`.

Three A/A controls, each removing one guard in a `tar --exclude=.git` scratch copy so no
scratch git operation could reach the real gitdir:

1. Advance clause reverted to `integrate`-only → all three `advance_test` arms fail
   `seatprofile.tool_arguments_refused`.
2. Lineage replay of `withMasterAdvance` removed → a legitimately upgraded generation can no
   longer be reopened (`project.generation_lineage_invalid`).
3. Declaration requirement dropped (replay applied unconditionally) → the tamper case
   `unrecorded_upgrade` is **accepted**, and non-upgrade rotations break.

Control 3 is the important one: it proves the `master_advance` declaration is precisely what
prevents an undeclared grant change from replaying as legitimate.

## The grant is exactly what was scoped

`workflow.go:18` adds `advance` to the vocabulary. `:85-94` splits the merge clause out of
`integrate` and gates it on `has("integrate") || has("advance")`, admitting exactly two
forms: `git merge --abort`, and `git merge --no-ff --no-edit <40hex>`. `rebase`,
`cherry-pick` and `gh pr merge` remain `integrate`-only. `project_prepare.go:79` gives new
Master seats `propose, advance`; Sparring stays `review`.

`advance_test.go` proves containment by negative control, not assertion. Under
`propose, advance` it refuses: `rebase <sha>`, `cherry-pick`, `merge --squash`,
`merge --no-ff --no-edit main` (a symbolic ref — only a full SHA is accepted),
`push origin main`, `push origin <branch> --force-with-lease`, `gh pr merge`, and
`gh pr review`. The same merge under `propose` alone is refused.

## Why additive merge is the right mechanism, confirmed

The test asserts the three properties that make this work without widening anything:

- `merge-base(HEAD, upstream) == upstream` — the exact condition `candidateMergeBaseMatchesTarget`
  (`candidate.go:418-419`) requires, so an advanced branch is no longer
  `candidate.merge_base_stale` and becomes deliverable.
- First-parent order preserved: `HEAD^1 == before`, `HEAD^2 == upstream`.
- A **non-force** push succeeds afterward, and the bare remote's `refs/heads/main` is
  unchanged at the end.

That last pair is the point: because the branch only gains commits, nothing in the push path
needed to change, and no force option was introduced. Rebase would have required one and the
seat's push path has none.

Conflict handling is exercised for real: a genuine conflicting fixture with three arms —
clean, abort (HEAD returns to the pre-merge commit), and resolve (edit, `add`, `commit`
through the guard). All via a real `git init --bare` remote and real commits.

## Rotation and lineage are tamper-evident

`withMasterAdvance` refuses unless the plan is exactly `[master, sparring]` and Master's
grants are exactly `["propose"]` or already `["propose","advance"]` (idempotent). It rewrites
only `Seats[0].WorkflowGrants`.

The replay at `project_generation.go:65-70` recomputes `withMasterAdvance(before)` when a
record declares `MasterAdvance`, then requires `projectDigest(before) == projectDigest(next)`.
A record therefore cannot change anything other than exactly Master's grants. The three
tamper shapes are all rejected: `unrecorded_upgrade` (grants changed, flag false),
`broader_master` (declared, but `propose,integrate`), `changed_sparring` (declared, but
Sparring widened) — with a restore-and-reopen control proving the valid record still passes.

All pre-existing rotation gates still run **before** the upgrade: both consoles `Retired`
(`:130`), spec binding digest unchanged (`:134`), every workspace clean and identity-matched
(`:143-146`). `--master-advance` is refused outside `rotate` (`project.go:36-38`), and is a
host CLI act, not a seat capability. `MasterAdvance` carries `omitempty`, so existing
generation records stay canonical.

`.release/managed-master-branch-advance.md` carries `kind: minor` — the gate16 miss, fixed
rather than bypassed, confirmed present.

## O1 — non-blocking: the merge source is not bound to the target tip

`workflow.go:93` accepts any `args[3]` matching `workflowSHA`, i.e. any 40-hex string
naming a commit git can resolve locally. `verifyWorkflowTarget` (`workflow.go:259-261`)
early-returns for everything that is not `gh pr review` / `gh pr merge`, so no equivalent
binding applies here. The grammar is therefore wider than its stated purpose ("advance onto
the accepted base"): a seat could merge any commit object present in its repository,
including one fetched from an unrelated branch.

**Checked the obvious consequence, and it is substantially mitigated.** This is not a path to
landing unreviewed code: a seat can already author arbitrary content with an editor and
commit it, and every downstream control still applies — Sparring reviews the exact head bound
to `refs/zeo/pulls/N/head`, the delivery policy's `Paths` scoping and `ChangedPathsDigest`
still gate, required checks still run, and the App still performs the protected merge.
Nor does it enable dishonestly clearing the staleness check: merging an ancestor of the tip
leaves the merge base short of the tip, so it still reads stale.

The residual is precision, not authority. A tightening exists with a precedent already in
this file: bind the merged SHA to the observed target-branch tip, the way
`verifyWorkflowTarget` binds a review to a guarded-fetched ref. Recommended for a later
change, not a blocker on this one.

## Limits

1. Scope was `c0dd435..4bacf1a` only; earlier ranges were reviewed in prior rounds and are
   not re-certified here.
2. `make verify` gate17 was not re-run whole by this seat; three changed-surface package
   suites were run instead. The gate17 pass, the Python count and the Go race run are
   Principal-reported.
3. No live generation-4 rotation was exercised. Rotation is verified at the unit/lineage
   level, not against a running daemon.


# Sparring independent review v5: advance-grant delta c0dd435..4bacf1a + generation-4 handover

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER
**Reviewer:** Sparring seat, generation-3, GitHub profrod-sparring (id 210677307), identity verified via guarded `gh api user` this session series.
**Commission:** Principal, 2026-09-09 — byte review of the next-work candidate ONLY; NO GitHub approval or PR this round. Execution model: AGENT.
**Charter reviewed against:** SOW-10 at org `31bdfa67` (narrow advance grant for continuing seats; supersedes SOW-09's integrate-local vocabulary), read whole before the code.
**Chain:** follows v1–v4 (all preserved; v4 at org e330525a closed the restoration series — both PRs since MERGED and App-certified: PR659 merge `ff45545f`, PR105 merge `c0dd4354`, verified via this seat's own granted reads).

## Ground reviewed

- Runtime: `c0dd4354acb975e72ded1ea6e4135b1df2dd7572..4bacf1a95acc52967dcedd02d7e52a7ae2c64df4` — exactly ONE commit, 11 files, +303/−17, read whole in the assigned workspace `sparring-zeoruntime-repo2`, verified clean at head `4bacf1a95acc52967dcedd02d7e52a7ae2c64df4`. Base is the accepted post-merge main.
- Method: the five-point checklist this seat pre-committed to the record BEFORE this delta existed (grammar narrowness · additive-only · rotate lineage · conflict/abort behavior · whole-surface enumeration), so the review plan could not be shaped by the diff.

## 1. Grammar narrowness — VERIFIED at the bytes

`workflow.go`: the merge shapes were MOVED, not copied, into a shared `(integrate || advance) && args[0]=="merge"` block admitting exactly `merge --abort` and `merge --no-ff --no-edit <40-hex>` — byte-identical shapes to what `integrate` had, so `integrate` is behavior-preserved by construction. With `advance` alone, `rebase`/`cherry-pick` fall past the merge block into the `has("integrate")`-gated block and land on the terminal refuse. GitHub `pr merge` remains behind `has("integrate")`; `pr review` behind `has("review")`. A branch NAME cannot be merged — only a full SHA matches; `--squash`, `--continue`-as-merge-verb, force-with-lease push, and main-push are all outside the grammar. Behaviorally proven, not just read: `TestAdvanceIntegratesPublishedBranchWithoutProtectedMergeAuthority` enumerates every one of these refusals against a REAL git fixture with a real bare remote, and asserts after the whole flow that the remote's `main` ref is UNCHANGED and the seat is still on its assigned branch.

## 2. Additive-only — VERIFIED

`ValidateWorkflowGrants` adds only the name `advance`. `consoleProviderArguments` compiles `advance` to exactly `Bash(git merge *)` — a harness door to the seat-guard lock, no gh rule, no push widening; `propose`/`review` compilation byte-unchanged; `integrate` still deliberately uncompiled (tested). `project_prepare` gives new Masters `{propose, advance}` and Sparring stays `{review}` (SOW-10: "Sparring stays review-only" — held).

## 3. Rotate `--master-advance` lineage — VERIFIED

- `withMasterAdvance` (`project_master_advance.go`) accepts exactly two input states — Master grants `{propose}` or already `{propose, advance}` (idempotent) — refuses any other plan shape or grant set (an `integrate`-holding or nonstandard plan cannot be "upgraded"), mutates a COPIED seats slice, sets exactly `{propose, advance}`, touches nothing else.
- The generation record carries `MasterAdvance: bool`, and `latestProjectGeneration` REPLAYS the transition during verification: the only fields that may change between generations remain `RuntimeReleaseSHA` + `Generation`, plus this ONE flagged, replayable grant transition. Tamper-proven three ways in `TestProjectRotationReusesWorkspacesOnlyAfterBothActorsRetire/explicit_master_advance`: flag stripped (unrecorded upgrade), `integrate` smuggled into Master, Sparring grants widened — each refuses on reopen; the restored valid record loads (no false red). Loss-of-generation detection retained.
- The retirement discipline is unchanged and re-proven under BOTH rotation variants (subtests `same_grants` / `explicit_master_advance`): live pair refuses, partially-retired refuses, dirty handover refuses, handover file survives, double-rotate refuses, no extra worktrees.
- `cmd/zeo/project.go`: `--master-advance` is valid only with `rotate`, host-explicit; docs state the remote operator gateway cannot set it.

## 4. Conflict/abort behavior — VERIFIED behaviorally

Three-armed real-git test: clean merge (parent order asserted: first parent = seat's prior head, second = upstream; merge-base becomes the upstream SHA — the candidate-freshness property SOW-10 exists for); conflicted-abort (guarded `merge --abort` admitted, prior head restored); conflicted-resolve (resolution concludes through ordinary `add`/`commit --no-edit` — no new grammar needed, and docs v6 correctly states a merge conclusion is a whole-index commit, reconciling this with the explicit-pathspec discipline for ordinary commits). Post-merge, the existing non-force assigned-branch push carries the advance — no new push authority.

## 5. Whole-surface enumeration — done

Every touched authority surface walked: grant vocabulary, argument grammar, harness compilation, prepare defaults, rotation entry points (`AdvanceGeneration` unchanged path + explicit variant), lineage verifier, CLI flag gating. The release fragment (`kind: minor`) is present — and its initial ABSENCE is on the record as gate16's failure, fixed before gate17, not bypassed: a gate refusing a real omission is the system working.

## Test evidence (run by this seat, 2026-09-09, workspace at 4bacf1a, umask 022, system git first on PATH for fixtures)

- All three new/extended tests run verbosely BY NAME, all arms PASS: advance integration (clean/abort/resolve), rotation (same_grants/explicit_master_advance incl. 3 tamper arms), provider arguments (6 cases incl. advance).
- `go test -count=1 ./internal/seatprofile/ ./internal/terminalactivation/ ./cmd/zeo/ ./internal/service/` — all ok (42.7s / 43.0s / 3.4s / 22.5s).
- Relied upon, not re-run: full gate17 (Principal-reported: umask 022, 1165 Python + 1 pre-existing skip, Go race).

## Verdict

**NO BLOCKERS FOUND** in `c0dd435..4bacf1a`. The delta implements SOW-10's narrowed decision exactly: additive local merge authority with no protected-action leakage, an idempotent, tamper-evident, host-only grant upgrade for existing projects, and honest documentation including its own gate16 failure. No non-blocking findings beyond what is already carried (R2/R3 residuals, unaffected by this range).

## Generation-4 handover (for the next Sparring seat)

- **Decided state you inherit:** restoration series CLOSED — PR659/PR105 merged and App-certified at `ff45545f`/`c0dd4354`; runtime accepted main is `c0dd435`; this delta (`4bacf1a`) reviewed no-blockers and awaits rollout + its own PR through the standing App. SOW chain to read: SOW-08 (findings/repairs), SOW-10 at org `31bdfa67` (advance-grant charter, supersedes SOW-09's vocabulary). Review chain: v1–v5 in `projects/zero-employee/review/`, each self-contained with its range.
- **Your grants and their locks:** you hold `review` only. The harness allow rule is a DOOR; the seat guard is the LOCK — `pr review` requires one verdict flag + committed `--body-file` + 40-hex `--commit`, and a possession fetch first: `git fetch origin refs/pull/N/head` (SOURCE-ONLY — the wrapper creates `refs/zeo/pulls/N/head` itself; a colon refspec is refused, an operator once suggested one in error and the guard rightly bounced it). `gh pr view N --json ... --jq ...` is IN your grant; `--repo` is not — a refusal there is command-shape, not a missing surface (this seat got that wrong once; corrected in v3).
- **Method that caught what mattered, twice missed without it:** enumerate the WHOLE surface (every accessor, every hold-writer path, every grant compilation), never only the paths a summary claims — v1 missed H1 and v3 missed R1 by claim-first reading; v4/v5 walked surfaces exhaustively and pre-committed the checklist before the diff existed. Run the exposing condition, not just the suite (D1 was proven closed under umask 022 on the machine that found it). A/A-diagnose instrument failures before believing either direction (console git shim vs. system git for fixtures; umask). Refusals: read the refusing gate's bytes first — three different layers refuse here (seat guard, harness classifier, workflow target checks) and each refusal so far has been the system working.
- **Immediately next:** generation-4 rollout via explicit `project rotate --master-advance` (host act, not yours); then a REAL Master-originated proposal through its guarded `propose` identity; you review and, if independently clean, approve at the exact PR head through your own identity; the App merges. Approval remains ALWAYS head-bound and grounded in a committed review file — a co-sign in chat is not a co-sign.
