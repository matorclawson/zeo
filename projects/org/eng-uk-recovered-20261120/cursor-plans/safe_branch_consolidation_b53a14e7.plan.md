---
name: Safe branch consolidation
overview: Treat origin/main as the already-integrated history. Fast-forward local main onto it, try to land only the one genuinely unique unfinished stack (the Aug 22 Codex session) if it rebases and verifies cleanly, then archive-tag every other branch and leave only main locally.
todos:
  - id: ff-main
    content: Reset local main to origin/main (discard superseded TLDRAW_API_KEY checkpoint)
    status: completed
  - id: rebase-codex
    content: Rebase origin/codex/2026-08-22-session onto origin/main; land only if conflicts are mechanical and make verify is green
    status: completed
  - id: archive-tags
    content: Create missing archive/integrated and archive/unmerged tags for all non-main local/remote tips
    status: completed
  - id: push-and-local-prune
    content: Push archive tags (and main if a land happened); delete all local branches except main
    status: completed
isProject: false
---

# Safe linear consolidation onto main

## What the graph actually is

Local `main` (`a209c7fc2`) is **1 ahead / 111 behind** `origin/main` (`46507b36b`). That one local commit is a stale checkpoint that appends `TLDRAW_API_KEY=` at the bottom of [`.env.example`](.env.example). `origin/main` already has the same key in the documented Compose section (line 84). **Do not keep the local checkpoint.**

`git merge-base --is-ancestor` is a bad signal here. About **39 remotes are true ancestors** of `origin/main`. Another ~40 look “unmerged” only because they were **rebased/PR-landed** (same work, new SHAs). Those already have `archive/integrated/<slug>` tags from the recent fetch.

Blind-merging the “unmerged” set would rewind later work. Example: merging `origin/ruling-359-installed-seats` onto current `origin/main` **deletes** RULING-361/362 seat updates that landed later via [PR #66](https://github.com/sovereignagents/ducktyper) / #68 / #70.

```mermaid
flowchart TD
  originMain["origin/main 46507b36b"]
  localMain["local main checkpoint a209c7fc2"]
  integrated["~80 remotes already landed via PR or rebase"]
  unique["origin/codex/2026-08-22-session ~21 unique commits"]
  staleWip["stale unique SHAs already superseded on main"]
  originMain --> integrated
  localMain -->|"discard: TLDRAW_API_KEY already on origin/main"| originMain
  unique -->|"rebase + verify; land only if green"| originMain
  staleWip -->|"archive tag only; do not merge"| originMain
```

## Unique leftovers (Aug 21–22 vs older)

**Already on `origin/main` — archive only, do not merge**

- All local compose phases 3–9 (tldraw is on `origin/main` as `0d93c7510`, not local `96b1a5c23`)
- Local `main` checkpoint
- `hud/alive-pass` (parked WIP; later HUD work is on main)
- `ops/sfx-enum-drift` (already tagged `archive/integrated/ops-sfx-enum-drift`)
- `origin/ci-zeo-workflow` — [`.github/workflows/zeo.yml`](.github/workflows/zeo.yml) on main already skips corpus when `claude-md/CLAUDE.md` is absent
- `origin/codex-agents-bridge` and `origin/ruling-359-installed-seats` — superseded by later installed-seat copies on main
- Older unique-looking tips whose trees already exist on main: `feat/sfx-vault-package`, `fix/hud-thumbnail-wiring`, `repo-split/leak-inventory-refresh-and-office-hours-scenes`, `cursor/dt-cli-absorb-scripts`, `cursor/compose-phase-3-authoring`

**The only large unfinished unique stack**

- [`origin/codex/2026-08-22-session`](https://github.com/sovereignagents/ducktyper/tree/codex/2026-08-22-session): tip `a4ad81efc` (22 Aug 17:12), **~21 commits / 79 files / +4163/−493** vs `origin/main`. Topics: cast-art style locks, episode overlay chrome, HUD belt/footer, covers trade dress, media-path bridges. This is the work someone would otherwise restart from scratch.

## Proposed procedure (no force-push of main)

1. **Sync local `main` to `origin/main` (fast-forward / hard reset).** Working tree is clean. The discarded checkpoint is recoverable from `a209c7fc2` until we tag it. Do not `git pull` (that would create a pointless merge of the stale `.env.example` commit).
2. **Try to land the Codex session linearly**, without merging stale history:
   - `git checkout -B tmp/codex-2026-08-22-session origin/codex/2026-08-22-session`
   - `git rebase origin/main` (drop the two “Merge remote-tracking branch” commits; replay the real patches)
   - If conflicts are small and mechanical, resolve them. If they are semantic (HUD/episode/cast-art already changed on main after 17:12), **stop the rebase**, abort, and **do not land**.
   - If rebase succeeds: run `make verify` (or `dt verify`). Land with fast-forward onto `main` **only if verify is green**. If verify fails, abort the land; keep the rebased tip only as an archive tag.
3. **Archive-tag every non-main ref** at its current tip (idempotent: skip tags that already exist):
   - Landed/superseded: `archive/integrated/<slug>` (existing convention)
   - Not landed (Codex session if verify fails; `hud/alive-pass`): `archive/unmerged/<slug>` so later agents can find unfinished work instead of rediscovering it
   - Local-only `cursor/compose-phase-8-tldraw` has **no origin branch** — still tag `archive/integrated/cursor-compose-phase-8-tldraw` at `96b1a5c23`
4. **Push tags** (`git push origin 'refs/tags/archive/*'`). Do **not** force-push `main`. If the Codex session landed, push `main` with a normal fast-forward (`git push origin main`).
5. **Local cleanup only:** delete every local branch except `main`. One worktree today: this repo on `main`. Leave `origin/*` feature branches in place this pass (tags are the recovery path). Remote branch deletion can be a follow-up prune.
6. Note `stash@{0}: autostash` exists; do not drop it as part of this cleanup.

## What we will not do

- Merge all 86 remotes onto main
- Rebase/merge the superseded Aug 22 seat/CI branches (they would delete newer doctrine)
- `git pull` on the diverged local `main`
- Force-push or rewrite `origin/main`

## Success criteria

- Local repo has a single branch: `main`, matching `origin/main` (plus the Codex session **only if** rebase + `make verify` passed)
- Every former local branch tip is an `archive/integrated/*` or `archive/unmerged/*` tag, pushed
- Unfinished Aug 22 work is either on `main` or explicitly tagged `archive/unmerged/codex-2026-08-22-session` so it is not invisible
