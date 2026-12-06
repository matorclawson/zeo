---
name: Branch consolidation merge
overview: Land all three stream branches on main via conflict-free --no-ff merges, complete the 982 fixture's missing compiled artifacts, then archive-tag the branch tips and reduce the local checkout to main only.
todos:
  - id: sync-tag
    content: Fetch, fast-forward local main to origin/main, and create the three archive/integrated/* tags at the pre-merge branch tips
    status: completed
  - id: merge-three
    content: "Merge dt-cli-coverage, hud-shorts-v2-shell, then chiptune-procedural-bed into main with --no-ff and merge: subjects"
    status: completed
  - id: reconcile
    content: Run npm install and dt content-gen; commit any tracked-file drift as a chore commit
    status: completed
  - id: fixture-982
    content: Compile and materialize episode 982 and commit its .episode-cache and packages/assets/public/episodes artifacts
    status: completed
  - id: verify-push
    content: Run dt verify, then push main and the three archive tags, leaving remote branches in place
    status: completed
  - id: local-cleanup
    content: Remove the two sibling worktrees and delete the three local branches so only main remains locally
    status: completed
isProject: false
---

# Consolidate three stream branches onto main

## Finding that shapes the plan

The branches are already clean. The cross-contamination the three agents described was resolved before this session: each branch is in sync with its remote, both sibling worktrees have empty `git status`, and no stray commits remain. I simulated the full three-way merge with `git merge-tree` (no writes to refs or working tree) and **all three merge into `origin/main` with zero conflicts**, so no rebase is required.

- `cursor/dt-cli-coverage` — `a6347136`, 1 commit
- `cursor/hud-shorts-v2-shell` — `53502fb1`, 2 commits
- `cursor/chiptune-procedural-bed` — `44071cbd`, 5 commits

All three branch from `f1967644`; `origin/main` is `e8228c2c` (15 ahead). Local `main` has no commits of its own, so it fast-forwards.

The two files that could have collided both resolve correctly in the simulated tree: [`content-collections.ts`](content-collections.ts) ends up with chiptune's five new `MusicMoodEnum` entries *and* dt-cli's `dt sfx-enum` comment; the [`Makefile`](Makefile) combines main's 4 added lines with dt-cli's 17/32 rewrite. The `package-lock.json` leak self-corrects: chiptune's lockfile commit carries hud's `@sa/core`/`@sa/motion` entries, which are correct once hud's [`packages/hud-sm-shorts/package.json`](packages/hud-sm-shorts/package.json) also lands.

## Merge order

```mermaid
graph LR
  originMain["origin/main e8228c2c"] --> m1["merge dt-cli-coverage"]
  m1 --> m2["merge hud-shorts-v2-shell"]
  m2 --> m3["merge chiptune-procedural-bed"]
  m3 --> fixture["982 compiled artifacts"]
  fixture --> gate["dt verify + push"]
```

dt-cli goes first because it rewrites the `Makefile` and the pre-push hook that the later gates run under; chiptune goes last because it owns the lockfile and the 982 fixture. This is the exact order I verified conflict-free.

## Steps

**1. Sync and tag before touching anything**

```bash
git fetch origin --prune --tags
git checkout main && git merge --ff-only origin/main
```

Then lightweight `archive/integrated/*` tags at the pre-merge tips, matching the repo's existing 94-tag convention (which drops the `cursor/` prefix, e.g. `archive/integrated/multi-brand-studio-separation`):

- `archive/integrated/dt-cli-coverage` -> `a6347136`
- `archive/integrated/hud-shorts-v2-shell` -> `53502fb1`
- `archive/integrated/chiptune-procedural-bed` -> `44071cbd`

**2. Three `--no-ff` merges** with `merge: ...` subjects matching main's history:

- `merge: dt CLI everyday coverage gaps + worktree provision (cursor/dt-cli-coverage)`
- `merge: HUD social shorts v2 shell -- loudness, beat grid, byline portrait, 4:5 (cursor/hud-shorts-v2-shell)`
- `merge: procedural 2A03 chiptune beds + materializer wiring (cursor/chiptune-procedural-bed)`

**3. Reconcile the workspace** — `npm install` (new `@sa/chiptune` workspace needs linking) and `dt content-gen`. If either rewrites tracked files, commit as a single `chore:` follow-up rather than amending a merge.

**4. Complete the 982 fixture.** `.gitignore:179` and `:181` carry operator directives that compiled episode artifacts are TRACKED (269 such files on main); siblings 970/980/981 each ship `.md` + `.episode-cache/*.{ir,actions}.json` + `packages/assets/public/episodes/*.{ir,actions}.json`. Episode 982 landed with only the `.md`.

```bash
dt episode-compile --episode=982-fixture-chiptune-bed-end-to-end
dt episode-materialize --episode=982-fixture-chiptune-bed-end-to-end
```

Commit the resulting artifacts as `content: compile 982 chiptune fixture artifacts`. If materialize needs vault media it can't resolve, I'll commit whatever compile produced and report the gap rather than fabricating files.

**5. Gate and push.** Run `dt verify` (content-lint, hygiene, strict lint, typecheck, all tests) before pushing, so the pre-push hook is a formality. Push `main` and the three tags; **remote branches stay untouched**.

**6. Local reduction to main only.** Remove both sibling worktrees (`../ducktyper-dt-cli`, `../worktrees/hud-shorts-v2-render` — both verified clean; `--force` may be needed for their `node_modules`), then delete the three local branches. This deletes those directories including their installed dependencies.

## Not doing

Per your selection, the `dt hud-still` breakage stays as-is: [`packages/hud-sm-shorts/src/registry.ts`](packages/hud-sm-shorts/src/registry.ts) imports `./brand/coverTiming` without a file extension, which plain Node's ESM loader rejects. Video rendering is unaffected; that one command will keep failing on main.

## If the gate fails

Fix forward on `main` with a new commit. I will not use `--no-verify`, and I will not amend or rewrite any merge commit after pushing.