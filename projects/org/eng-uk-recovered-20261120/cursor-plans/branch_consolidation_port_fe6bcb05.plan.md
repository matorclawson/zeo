---
name: Branch consolidation port
overview: "Port every unique leftover into main without overwriting collision surfaces: additive merges land as-is; high-conflict behavior (especially WP RNG) lands as a parallel alternative with dedicated fixture episodes; archive tags + an orientation doc let another AI finish evaluation and cleanup."
todos:
  - id: phase-0-tags
    content: Create and push archive/* tags for every non-main tip before any deletion
    status: completed
  - id: phase-1-direct
    content: Port props, animated-variants, 951 episode, missing actions.json, PatchPanel additively
    status: completed
  - id: phase-2-dual-rng
    content: Land partitioned RNG as rngStrategy alternative beside legacy-single buildScene
    status: completed
  - id: phase-3-rescue-actions
    content: Park colliding stash-1 actions under _rescue/dt-stash-1 without overwriting main
    status: completed
  - id: phase-4-fixtures
    content: Add fixture episodes 940/941/942 for RNG A/B and PatchPanel coverage
    status: completed
  - id: phase-5-docs
    content: Write BRANCH_CONSOLIDATION doc + ADR 0004; link from AGENTS.md
    status: completed
  - id: phase-6-verify-cleanup
    content: Run agent-smoke/verify, prune worktrees, delete orphan dirs and local/remote branches
    status: completed
isProject: false
---

# Branch consolidation: port everything, dual variants for collisions

## Goal end state

- Primary checkout: [`ducktyper`](apps/studio-web) on **`main` only**
- All unique branch value is either **on main** or **tag-archived** with pointers in docs
- Collision-prone behavior is **not overwritten**; both implementations coexist and are comparable via fixture episodes
- Sibling orphan worktree dirs under `zeroemployeeorg/sovereignagents-*` are removed
- Orientation doc exists so another AI can continue evaluation without re-discovering history

## Inventory (verified)

```mermaid
flowchart TD
  subgraph alreadyInMain [Already in main - delete only]
    F1[13 listed feat branches]
    Hls[held/ls-notation content]
    Hdg[held/dg-951-attention core]
  end
  subgraph directPort [Direct additive port]
    Props[origin/feat/props]
    Anim[origin/feat/animated-variants]
    Ep951[rescue/dt-final-0: 951 episode]
    MissingAct[rescue/dt-stash-1: missing actions.json only]
    Patch[held/wp: PatchPanel prop + type]
  end
  subgraph dualVariant [Dual variant - do not overwrite]
    Rng[held/wp + rescue/dt-stash-2: partitioned RNG buildScene]
    StashAct[rescue/dt-stash-1: actions that differ from main]
  end
  subgraph discard [No code port]
    Block[rescue/dt-blocker eslint-only]
  end
```

| Source | Unique value | Port mode |
|--------|--------------|-----------|
| All listed `feat/*` | None (ancestors of main) | Delete after worktree prune |
| `origin/feat/props` | New `content/definitions/props/` + `PropsRegistry` | **Direct merge** |
| `origin/feat/animated-variants` | Real `AnimatedVariant` / rope-jump cels + resolve fixes | **Direct merge** (main still stubs rope-jump) |
| `held/wp-rng-partition` ≡ `rescue/dt-stash-2` | Per-layer RNG + `PatchPanel` | **PatchPanel additive**; **RNG as alternative** |
| `rescue/dt-final-0` | `content/episodes/951-figure-attention-head.md` (+ actions) | **Direct add** (DG primitives already on main) |
| `rescue/dt-stash-1` | Missing vs modified `.actions.json` | **Add missing**; **park modified as rescue copies** |
| `held/ls-notation`, `held/dg-951-attention` | Already on main by content | Tag + delete |
| `rescue/dt-blocker` | 3 eslint-disable lines | Skip |

Remote backups already exist: `origin/backup/stash-dg-951-attention`, `origin/backup/stash-wp-rng-partition` (same tips as held).

## Collision policy (hard rule)

1. **New files / new symbols** → land on main as the canonical addition.
2. **Same path, different behavior** → keep main’s current behavior as default; land the branch version as a **named alternative** (new export / option / sidecar path). Never silent overwrite.
3. **Evaluation** → dedicated fixture episodes exercise each variant so humans/other models can compare renders.
4. **Traceability** → every port records source branch, tip SHA, and destination path in the consolidation doc.

## Implementation approach

### Phase 0 — Safety net (before any delete)

From [`ducktyper`](/Users/riverar/repos/rodriveracom/zeroemployeeorg/ducktyper) on clean `main`:

- Create annotated tags for every non-main tip, e.g. `archive/feat-sfx-vault-2`, `archive/held-wp-rng-partition`, `archive/rescue-dt-stash-1`, `archive/feat-animated-variants`, `archive/feat-props`.
- Push tags to origin so tips survive branch deletion.
- Do **not** rebase ancient held/rescue tips onto main (would explode conflicts). Port by **checkout of specific paths / cherry-pick of purposeful commits / manual dual-variant extraction**.

### Phase 1 — Direct additive ports (merge order)

Work on a short-lived local branch `chore/branch-consolidation-port` then fast-forward/merge to `main` (or commit series on main — prefer a branch for reviewability).

1. **`origin/feat/props`** — merge (empty-by-construction props infra). Low risk.
2. **`origin/feat/animated-variants`** — merge. Touches [`ProfRodRegistry.ts`](packages/assets/src/characters/ProfRodRegistry.ts), [`RemotionProfRod.tsx`](packages/render-remotion/src/RemotionProfRod.tsx), resolve stage, fixture `926`. Resolve conflicts by preferring **union types + animated path** from the branch while keeping main’s newer surrounding code. If a conflict cannot be safely unioned, keep both call sites behind an explicit variant (document in consolidation note).
3. **951 attention figure** — copy from `rescue/dt-final-0`:
   - `content/episodes/951-figure-attention-head.md`
   - `packages/assets/public/episodes/951-figure-attention-head.actions.json` (if present)
   - Skip re-adding PointCloud/Matrix files already on main.
4. **Missing actions from `rescue/dt-stash-1`** — add only files main lacks (e.g. `901`, `903`, `904`, `906`, `907`, `911`, `914` `.actions.json`).
5. **`PatchPanel`** — additive extract from `held/wp-rng-partition` into:
   - prop kind union in brand/core types
   - component + dispatcher case in [`worldProps.tsx`](packages/render-remotion/src/worldProps.tsx)
   - include in partitioned-RNG placement tables (see Phase 2)

### Phase 2 — Dual RNG variant (high conflict)

Do **not** replace main’s current [`buildScene`](packages/core/src/sceneEngine.ts) single-stream behavior.

Concrete shape:

- Keep current `buildScene(...)` as **default** (`rngStrategy: "legacy-single"`, implicit).
- Extend `BuildSceneOptions` with:
  - `rngStrategy?: "legacy-single" | "partitioned-layers"`
- Extract the held per-layer algorithm (`FIXED_SALT` / `ANCHORED_SALT` / `SUSPENDED_SALT` / `ORBITAL_SALT` + four `makeRng(hashSeed(...))` streams) into a clearly named internal path, e.g. `buildAlgorithmicScenePartitioned(...)`, selected when `rngStrategy === "partitioned-layers"`.
- Export a thin helper `buildScenePartitionedLayers(...)` for fixtures/tests.
- Port/adapt determinism tests from held into a **new** test file (e.g. `sceneEngine.partitioned-rng.test.ts`) so both strategies have coverage; do not weaken existing golden tests.
- Wire render/preview only through the option (default unchanged) so production episodes stay byte-stable until an explicit switch.

### Phase 3 — Dual artifact parking for colliding actions

For `rescue/dt-stash-1` files that **modify** existing main actions (`001`, `902`, `905`, `908`–`910`, `912`, `913`, `916`, `920`, `923`, …):

- Leave main’s current `.actions.json` untouched.
- Park rescued copies under:
  - `packages/assets/public/episodes/_rescue/dt-stash-1/<same-filename>`
- Add a short manifest JSON/MD listing source SHA + original path + note that these are evaluation inputs, not live sidecars.

### Phase 4 — Evaluation fixture episodes

Add new fixture episodes in a free 9xx band (prefer **940–942** to avoid colliding with 930 weather / 950 diagram):

| Episode | Purpose |
|---------|---------|
| `940-fixture-rng-legacy-single` | Same seed/variant matrix under default `buildScene` |
| `941-fixture-rng-partitioned-layers` | Identical authored content, forces `partitioned-layers` |
| `942-fixture-patch-panel-coverage` | Ensures `PatchPanel` renders in server-room / relevant variants |

Author moments markdown + compile path so another AI can `make episode-preview episode=940` / `941` and compare. Document expected comparison criteria: draw-neutrality of fixed props, density jitter independence across layers, no character/prop overlap regressions.

Optional: one tiny fixture referencing parked `_rescue/dt-stash-1` actions if the preview pipeline can load an override path; otherwise the rescue tree is inspection-only and called out as such.

### Phase 5 — Documentation (required for AI handoff)

Create **[`docs/BRANCH_CONSOLIDATION_2026-08-16.md`](docs/BRANCH_CONSOLIDATION_2026-08-16.md)** containing:

1. **Executive map** — what was already on main vs ported vs dual-variant vs discarded
2. **Tag catalog** — `archive/*` name → SHA → original branch
3. **Code map** — where alternatives live (`rngStrategy`, `buildScenePartitionedLayers`, `_rescue/dt-stash-1/`, PatchPanel)
4. **How to evaluate** — commands for fixtures 940/941/942; what to look for; how to promote `partitioned-layers` to default later (explicit follow-up, not this task)
5. **Worktree/branch cleanup checklist** — exact paths removed
6. **Open questions for the next model** — e.g. whether partitioned RNG should become default after visual sign-off; whether rescued actions should regenerate via compiler instead of parked copies

Add ADR **[`docs/decisions/0004-dual-scene-rng-strategies.md`](docs/decisions/0004-dual-scene-rng-strategies.md)** (Accepted / Provisional): keep both strategies; default remains legacy-single until fixture review.

Link both from [`AGENTS.md`](AGENTS.md) in a one-line “Recent consolidation” pointer (minimal).

### Phase 6 — Verify then cleanup

Verify (from Makefile, not ad-hoc):

- Targeted typecheck / unit tests for `@sa/core` sceneEngine + partitioned tests
- `make agent-smoke` at minimum; prefer `make verify` before declaring done

Cleanup (only after ports + docs committed):

1. `git worktree remove --force` for each prunable entry (or `git worktree prune` after deleting dead checkouts)
2. Delete orphan dirs:
   - `/Users/riverar/repos/rodriveracom/zeroemployeeorg/sovereignagents-*` (broken gitfiles → vanished `profrodai` paths)
   - `/Users/riverar/repos/rodriveracom/zeroemployeeorg/worktrees/assets` (ducktyper assets worktree; leave `archive-arch-census` alone — it belongs to **org** repo)
3. Delete local branches listed in the inventory
4. Delete matching `origin/feat/*`, `origin/held/*`, `origin/rescue/*`, and the two `origin/backup/stash-*` **after** archive tags are pushed
5. Confirm `git branch` shows only `main` (plus consolidation branch if not yet merged) and `git worktree list` shows only the primary ducktyper path

## Explicit non-goals

- No history rewrite of ancient held/rescue branches onto main
- No force-push of `main`
- No deleting `archive/*` tags
- No promoting partitioned RNG to default in this pass
- No committing media under `$SA_MEDIA_ROOT`

## Risk notes

- `animated-variants` merge may touch files main has evolved; resolve toward **additive union**, not revert.
- Held `buildScene` lacked main’s newer `BuildSceneOptions` (pins etc.); partitioned path must accept the **current** options object and apply partition only to algorithmic placement RNG.
- Orphan worktree dirs are **not** registered correctly to this repo’s live paths; removing them is filesystem cleanup after `git worktree` prune, not `rm -rf` of the main ducktyper checkout.
