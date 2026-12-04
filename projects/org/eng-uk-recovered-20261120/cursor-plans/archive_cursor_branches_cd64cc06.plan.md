---
name: Archive cursor branches
overview: The four `cursor/*` branches are already fully contained in `main`. Create `archive/*` tags at each tip, push those tags, then delete the local and remote branches so only `main` remains locally.
todos:
  - id: tag-archive
    content: Create annotated archive/cursor/* tags at the four branch tips
    status: completed
  - id: push-tags
    content: Push archive tags to origin
    status: completed
  - id: delete-local
    content: Delete the four local cursor/* branches from main
    status: completed
  - id: delete-remote
    content: Delete the four origin/cursor/* branches and prune
    status: completed
isProject: false
---

# Archive cursor branches; keep only main locally

No merge is required. Each tip is an ancestor of current `main` (`29d1718`):

- `cursor/intake-grounded-promote` → `6b2f299`
- `cursor/orientation-os` → `b891a2e`
- `cursor/sow-authoring-ergonomics` → `d220328`
- `cursor/zero-friction-thin-hooks` → `6e049d3`

Working tree is clean; `main` matches `origin/main`.

## 1. Create annotated archive tags

At each branch tip:

- `archive/cursor/intake-grounded-promote`
- `archive/cursor/orientation-os`
- `archive/cursor/sow-authoring-ergonomics`
- `archive/cursor/zero-friction-thin-hooks`

Annotated tags with a short message (e.g. `Archive cursor/orientation-os`) so the reason is in the tag object.

## 2. Push tags to origin

```bash
git push origin \
  archive/cursor/intake-grounded-promote \
  archive/cursor/orientation-os \
  archive/cursor/sow-authoring-ergonomics \
  archive/cursor/zero-friction-thin-hooks
```

## 3. Delete local branches

Stay on `main`, then:

```bash
git branch -d cursor/intake-grounded-promote \
  cursor/orientation-os \
  cursor/sow-authoring-ergonomics \
  cursor/zero-friction-thin-hooks
```

`-d` (not `-D`) is safe because tips are already in `main`.

## 4. Delete remote branches

```bash
git push origin --delete \
  cursor/intake-grounded-promote \
  cursor/orientation-os \
  cursor/sow-authoring-ergonomics \
  cursor/zero-friction-thin-hooks
```

Then prune stale remotes (`git fetch --prune`).

## 5. Verify

- Local branches: only `main`
- Remote: no `origin/cursor/{those four}`; tags `archive/cursor/...` exist
- Commits remain reachable via `main` and the archive tags

Out of scope: other remotes (`ci-zeo-workflow`, `fix-releasing-docs-branch-protection`, `ruling-359-scaffold-templates`) are left alone.
