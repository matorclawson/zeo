---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-22T2045Z-ZEO-RT-STEPS-06-code-move-checklist.md"
source_sha256: 1bdbc619225f0002c44a2a12eab10f4acaf927202dc5adadcc1c043f126384d5
source_bytes: 7030
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-06 — checklist for moving `~/code/zeroemployeeorg` to AIPEMedia1

**Block:** `ZEO-RT-STEPS-06` · **Written:** 2026-09-22T20:45Z · **Status:** read-only survey; **nothing moved** · **For:** the move planned for 2026-09-23

## 0. The one thing that must not move

**`~/code/zeroemployeeorg/zero-employee-ci-controller` is pinned inside a digest-sealed
policy.** It appears as `repository_path` in both:

- `…/zero-employee-ci-gate-20260919/server-runtime/delivery-authority/policies/org-runtime-publisher-20260920-v1.json`
- `…/server-runtime/local-ci/plans/org-runtime-server-20260920-v1.json`

The publisher policy's own SHA-256 is `645e7bca0adbdf8fa61b4870e6d25cffb44bf6a67b20bff0ec73b61d6f579603`,
and that value is the `publisher_digest` the lifecycle policy carries and the controller
asserts at startup (act 7, A-2). **Editing the path changes the file, changes its digest, and
the controller will refuse to start.** Rewriting it is therefore not a text edit; it is a new
publisher policy plus a new lifecycle policy, i.e. authority work under R-22 §3.

**Recommendation: leave `zero-employee-ci-controller` exactly where it is.** Move everything
else. If it must move later, it goes through the same path as any publisher change: new policy,
new digest, operator's act, then controller restart.

Eleven other controller plan files under `local-ci/plans/` also carry that path. They are
historical request plans, already consumed, but they are digest-covered too and should not be
rewritten.

## 1. Nothing in launchd references this directory

`grep` over `~/Library/LaunchAgents/*.plist` finds **no** reference to
`/Users/rodbot/code/zeroemployeeorg`. The org worker and controller plists point at
`~/.local/share/zeo*` roots and at qualified binaries under `zeo-independent`, not at checkouts.
So no plist needs editing for this move.

## 2. Name collisions on the destination

`/Volumes/AIPEMedia1/code/zeroemployeeorg/` **already exists** and already holds ~20 entries.
Six are same-named repos, and all six are at the identical commit, so they look like earlier
copies rather than divergent work:

| directory | local HEAD | AIPEMedia1 HEAD | |
|---|---|---|---|
| `ai-agency-os` | `a459e24` | `a459e24` | same |
| `brand` | `1b6cfdd` | `1b6cfdd` | same |
| `org-signing-zers1` | `8d587020` | `8d587020` | same |
| `quackverse` | `bafe848c` | `bafe848c` | same |
| `zeo-site` | `63ae4da` | `63ae4da` | same |
| `zeocore-examples` | `11c2920` | `11c2920` | same |

Also present on the destination and **not** in the local tree: `ducktyper-releases`,
`zeobroacastingstudio`, `zeoconnect*` (five dirs), `zeocore`, `zeocore-branch-archive-20260920`.
And `org-worktrees`, `ducktyper-worktrees`, `sovereign-agent-resources-worktrees` exist on both.

**Do not `ditto` the local tree over the destination.** A blind copy merges two trees with
overlapping names and no owner. Decide per directory: keep the destination copy, replace it, or
rename one side. The six identical repos can simply be dropped from the move.

## 3. Worktrees: 39 local directories, and the `.git` pointer problem

The local tree has 39 directories; 10 are real repos with a `.git` directory, and the rest are
worktrees or artifact dirs. **Every git worktree stores an absolute path twice:**

- the worktree's own `.git` file contains `gitdir: /absolute/path/to/repo/.git/worktrees/<name>`
- the repo's `.git/worktrees/<name>/gitdir` contains the absolute path back to the worktree

Moving either side breaks both. The fix, per repo, after the move:

```
git -C <repo> worktree repair                     # repairs all of that repo's worktrees
git -C <repo> worktree list                       # every path must exist and be correct
git -C <worktree> status                          # must not say "not a git repository"
```

Repos with worktrees to repair: `zero-employee` (the main one, with ~40 worktrees before R-24
cleanup, fewer now), `org`, `ducktyper`, `sovereign-agent`, `sovereign-agent-resources`,
`zeocore`, plus whatever `*-worktrees/` dirs belong to. **Run `worktree repair` from the repo,
not the worktree**, and repair before any session is relaunched against a moved path.

Two worktrees of the `zero-employee` repo currently live **outside** `~/code`, on AIPEMedia1
already (`/Volumes/AIPEMedia1/zeo-independent/architect-native-20260917/...`). Those keep
working only if the repo itself stays findable; they also need `worktree repair` after the repo
moves.

## 4. Per-actor relaunch paths and settings

| actor | current checkout | after the move | settings file |
|---|---|---|---|
| ZEO-RT (this stream) | `~/code/zeroemployeeorg/zero-employee` | `/Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee` | `.claude/settings.local.json` **inside the checkout**, so it travels with it |
| ZEO-RT org ledger | `~/code/zeroemployeeorg/org-zeo-rt` | same pattern | inherits from the `org` repo |
| sovereign-agent | `~/code/zeroemployeeorg/org/projects/sovereign-agent` | moves with `org` | its own |
| ZEO-LEDGER | `zero-employee-ledger`, `org-ledger` | R-26 §4 says create these **on the external volume from the start** | its own |
| R-21 carve-out | `~/code/zeroemployeeorg/zero-employee-r21-discovery-20260922` | moves with the rest | n/a |

**The permission allow-list is path-sensitive.** `.claude/settings.local.json` allows
`Bash(/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64:*)`.
That binary lives under `~/.local/share`, not under `~/code`, so this move does not break it.
But if the runtime roots move later (R-26 step 3), that rule needs updating in the same change,
or every runtime command starts being refused.

Each session must be **relaunched from the new path**; a running session keeps its old cwd and
will silently write to the old location if it still exists.

## 5. Order of operations for tomorrow

1. Stop or park every actor session. A session writing during the move corrupts the copy.
2. Decide the six identical collisions (drop) and the non-overlapping destination dirs (keep).
3. Copy with `ditto` per directory, verify file count and bytes, exactly as R-26a specifies.
4. **Leave `zero-employee-ci-controller` in place.** Verify afterwards that the controller still
   starts and its `publisher_digest` assertion passes.
5. `git worktree repair` per repo, then `git worktree list` and a `git status` in each worktree.
6. Relaunch each actor from its new path; confirm each one's `.claude/settings.local.json` is
   the one it expects.
7. Only then remove the sources, and only with verified twins.

## 6. Open question for the operator

`~/code` is 57 GB and the destination volume AIPEMedia1 has 468 GB free, so the move fits. But
R-26 names **ZeoWork** (1.8 TiB) as the workload volume and AIPEMedia1 as media. Moving code to
AIPEMedia1 puts checkouts on the media disk while ZeoWork holds the archive. Worth confirming
which volume is intended before 39 directories are copied; the checklist above applies either
way.
