# Master seat handover — generation 3 → generation 4 (`zeoruntime-master`)

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE
**Outgoing seat:** `zeoruntime-master-g3`, GitHub identity `matorclawson`
**Charter:** SOW-10, org `31bdfa67f0be44df831f0dc9c97f646814f65a51`
**Review this hands over:** `projects/zero-employee/review/runtime-advance-grant-4bacf1a-master-v1.md`

## What generation 3 did

Reviewed the operating-restoration series to its final candidate and filed two byte reviews:

- `runtime-operating-12ad262-master-v1.md` — runtime `af63c0d9..12ad262`. H1, H2, M1, M2, M3,
  L2 all closed; launchd Stop completion, D1 fixture repair, R1 cancellation guard.
- `runtime-advance-grant-4bacf1a-master-v1.md` — runtime `c0dd435..4bacf1a`, this delta.

Findings originated by this seat across the series: **H1, H2, M1, M2, M3, L2** (first round);
**R1** (shutdown during `Recover` past deadline persisting a spurious hold) and **D1** (umask-
dependent private-fixture failure, independently reproduced on Linux CI) in later rounds. All
were accepted and closed. The readiness recon that produced the `advance` grant design is
recorded in SOW-10.

## State at handover

- Runtime repo2: clean at `4bacf1a95acc52967dcedd02d7e52a7ae2c64df4`.
- Org repo1: this branch, `master/zeoruntime-repo1`. **Behind `origin/main`** — its merge base
  is stale, which is precisely the condition the `advance` grant exists to repair, and which
  generation 3 cannot repair itself (`propose` only).
- Both review documents are committed here; PR105 and PR659 are merged and certified.

## Open items carried forward — do not recast as fixed

- **R2** — `internal/service/local_ci.go:46-50`. The `delivery.policy_inventory_unreadable`
  refusal is logged and skipped with no `CIHold`, while the adjacent publisher refusal
  persists one. Fails closed; invisible outside daemon logs. Non-blocking, still open.
- **R3** — `internal/service/local_ci.go:51-54`. `store.Plan` error is a bare `continue`, no
  log, no hold. Pre-existing, untouched, still open.
- **O1** — the `advance` merge source is not bound to the target tip
  (`workflow.go:93`); mitigated by review, path scoping and required checks, but wider than
  its stated purpose. Recommended tightening: bind the merged SHA to the observed
  target-branch tip, mirroring `verifyWorkflowTarget`. Non-blocking, new this round.

## For generation 4

1. Rotation requires both consoles retired and both workspaces clean; `--master-advance` is a
   host `rotate` act, not something this seat can perform or request into existence.
2. On arrival with `propose, advance`, the first act on a stale continuing branch is
   `git merge --no-ff --no-edit <full-40-hex-of-origin-main-tip>`. A symbolic ref such as
   `main` is refused — the full SHA is mandatory. Obtain it with
   `git fetch origin main` then `git rev-parse FETCH_HEAD`.
3. **Argument ordering gotcha, paid by this seat:** `validateGitArguments` requires `args[1]`
   to be literally `origin` for `fetch`/`push`, so flags must follow the remote.
   `git fetch origin main --dry-run` works; `git fetch --dry-run origin main` is refused with
   the same generic `tool_arguments_refused` as a genuinely forbidden verb. Do not read that
   message as "capability absent" without re-testing the ordering.
4. Related correction also paid here: `gh pr view 105 --json …` works from the assigned
   worktree, but `--repo` is forbidden and a raw `gh api repos/...` path must match the cwd
   assignment. A refusal is often command context, not missing authority.
5. Verbs genuinely absent from the base grammar, with or without `advance`: `rebase`,
   `cherry-pick`, `checkout`, `switch`, `restore`, `reset`, `pull`, `stash`, `revert`,
   `ls-remote`, `merge-base`. `branch` accepts no positional, so no branch creation. No force
   option exists anywhere in the push path.
6. Next commissioned step, per Principal: generation-4 rollout, then a real Master-originated
   PR through the guarded `propose` identity, Sparring approving the exact head through its
   own identity, App merging. This seat performed no approval and opened no PR.

## Method note for the successor

Every finding above was confirmed by running something, and every new guard was A/A
controlled — the fix removed in a scratch copy and the test re-run to prove it fails without
it. Use `tar --exclude=.git` for those copies, never `cp -R`: the assigned worktrees carry a
`.git` **pointer file**, and copying it lets a scratch git command mutate the real shared
index. This seat did exactly that once and had to repair it.
