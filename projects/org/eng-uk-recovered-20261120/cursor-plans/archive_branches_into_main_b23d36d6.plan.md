---
name: Archive branches into main
overview: Commit the dirty course-genres work, fast-forward it into main, add the two missing archive tags, push tags/branches/main, then delete the local cursor/* branches (leave the vite-pre-astro worktree).
todos:
  - id: commit-dirty
    content: Commit all dirty/untracked files on cursor/course-genres-and-cutaway-school
    status: completed
  - id: ff-main
    content: Push the branch, FF-merge into main, push origin/main
    status: completed
  - id: archive-tags
    content: Create and push the two missing annotated archive tags
    status: completed
  - id: prune-local
    content: git branch -d the six local cursor/* branches; leave vite-pre-astro
    status: completed
isProject: false
---

# Merge local cursor branches into main and archive

## What is actually left to merge

Five of the six `cursor/*` branches are **already fully contained in `main`** (0 unique commits, ancestors of `main`). Four of those already have matching annotated tags on origin:

- `archive/cursor-classroom-homepage-redesign` → `cursor/classroom-homepage-redesign`
- `archive/cursor-in-universe-about-page` → `cursor/in-universe-about-page`
- `archive/cursor-in-universe-content-redesign` → `cursor/in-universe-content-redesign`
- `archive/cursor-sow-29-media-asset-completion` → `cursor/sow-29-media-asset-completion`

The only branch that still needs a merge is **`cursor/course-genres-and-cutaway-school`**: 7 commits ahead of `main`, 0 behind, so a **fast-forward** is possible after we commit the working tree. `main` is already an ancestor of that branch.

Also missing an archive tag: **`cursor/sow-28-shareability-discovery`** (already in `main`).

Leave **`vite-pre-astro`** alone. It is checked out in a second worktree (`profrod-site-vite`) and was not in the branch list you pasted.

```mermaid
flowchart LR
  dirty[Dirty working tree]
  commit[Commit on course-genres]
  ff["FF-merge into main"]
  tags[Annotate missing archive tags]
  push[Push main, branch tip, tags]
  prune[Delete local cursor branches]
  dirty --> commit --> ff --> tags --> push --> prune
```

## 1. Commit the working tree on the current branch

You chose: commit on `cursor/course-genres-and-cutaway-school` first, then merge.

Do **not** stash (stash is blocked in this repo). Stage the 52 modified + 8 untracked files (course filters, cohort page, registration API/migration, auth/callback, durability stamps, etc.) and commit in the repo’s imperative style, e.g.:

> Land remaining course-genre, cohort, and registration work on the school cutaway branch.

No `--no-verify`. If a hook rewrites files, follow the existing amend rules.

## 2. Fast-forward into `main` (no merge commit)

```bash
git push origin cursor/course-genres-and-cutaway-school
git checkout main
git pull --ff-only origin main
git merge --ff-only cursor/course-genres-and-cutaway-school
git push origin main
```

`--ff-only` aborts instead of creating a merge commit or rewriting history. If `origin/main` moved, stop and report; do not rebase unless you ask for it.

## 3. Archive tags (match existing convention)

Annotated tags, hyphenated names (not nested `archive/cursor/...`), message form already used today:

> Archived branch cursor/NAME, merged into main as of 2026-08-20, tagged before deletion per operator direction

Create and push only the **missing** ones (do not retag the four that already match):

- `archive/cursor-course-genres-and-cutaway-school` at the **post-commit** tip
- `archive/cursor-sow-28-shareability-discovery` at `06d8ade`

```bash
git push origin archive/cursor-course-genres-and-cutaway-school archive/cursor-sow-28-shareability-discovery
```

Remote `cursor/*` branches stay on origin as the live copies. We do **not** delete remote branches.

## 4. Keep only `main` locally (plus the worktree)

Safe-delete after tags exist:

```bash
git branch -d \
  cursor/classroom-homepage-redesign \
  cursor/course-genres-and-cutaway-school \
  cursor/in-universe-about-page \
  cursor/in-universe-content-redesign \
  cursor/sow-28-shareability-discovery \
  cursor/sow-29-media-asset-completion
```

`-d` (not `-D`) refuses if git does not consider them merged. Expected leftover local branches: `main` and `vite-pre-astro` (worktree).

## Out of scope

- No force-push, no deleting `origin/cursor/*`
- No moving or deleting the `vite-pre-astro` worktree
- No extra PRs; this lands on `main` directly as requested
