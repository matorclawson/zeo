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
