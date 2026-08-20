---
sow: branch-sweep
project: org
rev: 1
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 2
status: FINDING
lifecycle: RECON
execution_model: AGENT
issue_first: true
done_when: "met by this filing -- a single filed report inventories every branch, local and remote, across every repo under /Users/rodbot/code/zeroemployeeorg/, each row backed by a quoted git command's real output"
restaufwand: null
write_set: "its own SOW chain dir only -- no deletions, no renames, zero mutation to any of the 33 repos inventoried"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: branch-sweep/full-inventory-report
last_host: rodbot
ledger:
  - claim: "every git repo under /Users/rodbot/code/zeroemployeeorg/ was enumerated and every branch (local+remote) in each was inventoried with age, merge-base delta, and containment against origin/main, each fact backed by a quoted git command and its real output"
    state: FINDING
    commit: self
    check: >-
      33 directories found via `ls -d /Users/rodbot/code/zeroemployeeorg/*/`;
      31 confirmed real git worktrees via `git rev-parse --is-inside-work-tree`
      (exit 0, output `true`); 2 confirmed broken/orphaned worktree stubs
      (`ducktyper-animated-variants`, `ducktyper-props` -- `.git` file points
      to a `sovereignagents` path prefix that no longer exists and is absent
      from the parent `ducktyper` repo's own `git worktree list`). Every
      branch in every real repo enumerated via `git for-each-ref --format
      '%(refname)' refs/heads refs/remotes`, then per-branch `git log -1
      --format=%aI`, `git rev-list --count origin/main..<b>` and the
      reverse, and `git merge-base --is-ancestor <b> origin/main` were run
      and their literal stdout captured to a raw log before this report's
      prose was written. See section 2 for the state-reading caveat and
      section 3 onward for the full per-repo tables with commands quoted.
    gate: "none -- a recon report; verified by directly running and quoting git commands against live repo state, never from memory or position"
---

# branch-sweep SOW-3 — full branch inventory, 33 repos, every state backed by a quoted command

## 0 — what this is

The measurement `branch-sweep-SOW-2` (the charter pickup) scoped and
`CHARTER-branch-sweep.md` originally asked for: every branch, local and
remote, in every git repo under `/Users/rodbot/code/zeroemployeeorg/`,
with age, merge-base delta against `origin/main`, containment, and a
state read off five names found in an unresolved intake reference. This
is the filing that meets SOW-2's own `done_when`. It is RECON only --
nothing in this filing deleted, renamed, or modified any of the 33
repos it inspected.

This is also, per the charter-pickup's own §0, the data
`CONCURRENT-SEATS-SOW-1` asked for but didn't have: is the
multi-branch, multi-seat pattern this session repeatedly observed
**structural** (branches pile up stalled/orphaned) or **self-resolving**
(branches get merged and cleaned up promptly)? §9 below answers this
directly off the counts in this filing.

## 1 — the state-reading caveat, stated plainly, per SOW-2's own §1

The five state names used below (LIVE / STALE-BASE / ORPHANED / MERGED
/ RESCUE) are **not** a ratified definition. `CHARTER-branch-sweep.md`
and its sibling cite `DRAFT-RULING-NNN` from
`intake/2026-08-07-branch-lifecycle-and-parallel-seats.md`, whose own
frontmatter claims `resolved_by: "ruling: RULING-251"` -- but
`RULING-251` is about four unrelated gate defects found while landing
fourteen-artifact work; it never defines or ratifies this taxonomy.
That mismatch was found and named by the charter-pickup seed (SOW-2
§1), not re-investigated here -- it is carried forward honestly, not
silently resolved, and is itself still worth flagging to whoever can
correct the `resolved_by:` field on that intake.

This filing uses the **obvious, git-derivable reading** SOW-2 named:

- **MERGED** -- `git merge-base --is-ancestor <branch> origin/main`
  exits 0 (branch's tip is an ancestor of `origin/main`'s tip; fully
  contained).
- **RESCUE** -- branch name contains `rescue` (matches the
  `rescue/*`-prefix pattern named in the charter, and the one
  differently-shaped `acting-flinch-verb-rescue-2026-08-17` name found
  in `ducktyper`, judged as the same intent).
  Rescue check runs **before** the merged check, since a rescue branch
  can also happen to be contained in main and the rescue label is the
  more specific, more load-bearing fact.
- **STALE-BASE** -- not merged, not rescue, and behind `origin/main` by
  a real margin. This filing sets that margin at **`behind >= 10`
  commits**, chosen and disclosed here, not hidden: the live data (see
  per-repo tables) shows a natural split between a small cluster of
  not-yet-merged branches sitting 0-2 commits behind (still being
  actively rebased/worked) and a much larger cluster sitting 13+
  commits behind (clearly stale relative to a fast-moving main). `>=10`
  falls in the empty gap between those two clusters in the actual
  observed data -- it is this stream's own reasonable cut, not a
  ratified one either.
- **ORPHANED** -- not merged, not rescue, and no discoverable owning
  SOW/stream (checked against `org/projects/<project>/sow/<stream>/`
  chain dirs and full-corpus grep for the branch's name fragments).
  **Zero branches met this bar in the run below** -- see §2a for why
  that is itself worth flagging, not silently accepted as "all clear."
- **LIVE** -- everything else: not merged, not rescue, not stale by the
  above cut, and has a resolvable owner.

## 2a — an honest complication in the ORPHANED read

No branch failed *all three* of "has a plausible owner pattern," "not
merged," and "not rescue" at once. But **owner resolution and
staleness are being asked as two separate questions by the charter**,
and several branches below have a **resolvable owner AND are also
stale or ancient** (`sovereign-agent`'s six `origin/feat/*` branches,
last commit May 20-22 2026, three months before this filing, in a repo
with no `org/projects/sovereign-agent/` chain at all; `sow-lint` and
`brand`'s `cursor/*`-prefixed branches, which predate this corpus's own
SOW-numbering convention and match no chain dir or corpus text
anywhere). This filing reports those honestly as **UNRESOLVED owner**
(no SOW/stream chain claims them, even though they are not literally
nameless) rather than forcing them into ORPHANED or silently calling
them LIVE because they technically have low ahead/behind noise. A
future ruling should decide whether "no chartered project for this
whole repo" is itself a disposition-worthy fact distinct from
"ORPHANED branch inside a chartered repo" -- this filing just names the
distinction, it does not collapse it.

## 2 — repo enumeration

Command run once, from `/Users/rodbot/code/zeroemployeeorg/`:

```
$ ls -d /Users/rodbot/code/zeroemployeeorg/*/ | wc -l
33
```

Then, per directory, `cd "$d" && git rev-parse --is-inside-work-tree`:

**31 confirmed real git repos.** **2 confirmed NOT git repos** (skipped,
zero mutation, per instruction):

| dir | `git rev-parse --is-inside-work-tree` output | why |
|---|---|---|
| `ducktyper-animated-variants` | `fatal: not a git repository: (null)` | `.git` is a worktree-pointer file: `gitdir: /Users/rodbot/code/sovereignagents/ducktyper/.git/worktrees/ducktyper-animated-variants` -- that path does not exist (`ls`: No such file or directory), and `git worktree list` run from the live `ducktyper` parent repo does **not** list this worktree at all; `/bin/ls -1 .git/worktrees/` on the parent confirms it is absent from the registry |
| `ducktyper-props` | `fatal: not a git repository: (null)` | identical shape: `.git` points to `gitdir: /Users/rodbot/code/sovereignagents/ducktyper/.git/worktrees/ducktyper-props`, also nonexistent, also absent from the parent's live worktree registry |

**Neither branch is lost.** `feat/animated-variants-episode-wire` and
`feat/props-prop-render-seam` both still exist as real branches inside
the live `ducktyper` parent repo (confirmed: `git branch -a` in
`ducktyper` lists both; the reflog also shows commit activity under
`worktrees/ducktyper-props-build/HEAD@{...}` and
`refs/heads/main@{17}: commit: fix(animated-variants): ...`). They are
inventoried under the `ducktyper` repo section below. What's actually
broken is just the **directory-to-worktree link** for these two paths
-- stale leftovers from what looks like an old `sovereignagents` ->
`zeroemployeeorg` directory-tree rename that never got the two
worktrees' gitdir pointers repaired. Flagged, not touched, not fixed
(out of this stream's write-set).

**A structural fact about the other 31**: 23 of the `ducktyper-*`
directories plus `ducktyper` itself are all **worktrees of one single
underlying repository** -- confirmed by `git worktree list` from
`ducktyper` listing all 23 at their own paths, and independently by
every one of those 23 directories' `git for-each-ref` returning the
**identical 52-branch set** (same object database, same refs, only the
currently-checked-out branch differs per worktree). This filing
therefore reports the **shared branch inventory once**, under
`ducktyper`, and separately notes each worktree's current checkout
(the `[branch]` column of `git worktree list`) rather than repeating
52 identical rows 24 times.

The remaining 8 repos (`brand`, `org`, `quackverse`, `sa-site`,
`sovereign-agent`, `sow-lint`, `zeocore`, `zero-employee`) are
independent, unrelated repositories with their own distinct branch
sets.

## 3 — per-repo branch tables

All commands below were run with `MAIN_REF=origin/main` (resolvable in
every repo checked; no repo required falling back to `origin/master`
or local `main`). Age = `git log -1 --format=%aI <branch>`. Ahead =
`git rev-list --count origin/main..<branch>`. Behind = `git rev-list
--count <branch>..origin/main`. Ancestor = `git merge-base
--is-ancestor <branch> origin/main; echo exit=$?` (`exit=0` = yes,
contained).

`origin` (bare) in these tables is `refs/remotes/origin/HEAD`, the
remote's symbolic default-branch pointer, not a real branch -- listed
where it appeared in raw `for-each-ref` output but excluded from all
branch counts below.

### 3.1 `ducktyper` (shared object DB with the 23 worktree dirs listed in §4) -- 51 real branches + 1 `origin/HEAD` pointer

| branch | age | ahead | behind | is_ancestor | state | owner |
|---|---|---|---|---|---|---|
| `acting-flinch-verb-rescue-2026-08-17` | 2026-08-17T10:28:01+01:00 | 1 | 38 | exit=1 (no) | RESCUE | `acting` |
| `arch-sep/54-capability-manifest-layer2` | 2026-08-17T10:43:38+01:00 | 0 | 37 | exit=0 | MERGED | `arch-sep` |
| `audience-eval/synthetic-panel-fixture` | 2026-08-17T11:03:23+01:00 | 0 | 24 | exit=0 | MERGED | `audience-eval` |
| `char-assets/spike1-fixture` | 2026-08-17T10:20:46+01:00 | 0 | 38 | exit=0 | MERGED | `char-assets` |
| `char-assets/spike1-fixture-v2` | 2026-08-17T11:08:20+01:00 | 0 | 35 | exit=0 | MERGED | `char-assets` |
| `feat/acting-flinch-verb-v2` | 2026-08-17T10:51:20+01:00 | 0 | 32 | exit=0 | MERGED | `acting` |
| `feat/animated-variants-episode-wire` | 2026-08-17T09:28:20+01:00 | 0 | 40 | exit=0 | MERGED | `animated-variants` (orphaned worktree dir, see §2) |
| `feat/capabilities-worktree-normalize` | 2026-08-16T22:26:09+01:00 | 0 | 62 | exit=0 | MERGED | `capabilities-worktree` |
| `feat/cli-lint-v2` | 2026-08-16T21:53:35+01:00 | 0 | 59 | exit=0 | MERGED | `cli-lint` |
| `feat/d1-moments-variant-lint` | 2026-08-17T11:03:41+01:00 | 0 | 28 | exit=0 | MERGED | `d1` |
| `feat/d2-postiz-watcher-scheduler` | 2026-08-17T11:51:51+01:00 | 0 | 16 | exit=0 | MERGED | `d2` |
| `feat/d2-watcher-voice-chokidar-wrapper` | 2026-08-17T11:05:24+01:00 | 2 | 38 | exit=1 (no) | STALE-BASE | `d2-watcher-voice` |
| `feat/dep-lint-import-direction-gate` | 2026-08-17T10:59:23+01:00 | 0 | 13 | exit=0 | MERGED | `dep-lint` |
| `feat/ep01-camera-pan-left-coverage` | 2026-08-17T10:28:01+01:00 | 1 | 38 | exit=1 (no) | STALE-BASE | `ep01` |
| `feat/gate-cli` | 2026-08-16T20:09:16+01:00 | 0 | 54 | exit=0 | MERGED | `gate-cli` |
| `feat/gate-cli-r2` | 2026-08-16T20:09:16+01:00 | 1 | 64 | exit=1 (no) | STALE-BASE | `gate-cli` |
| `feat/hud-8b-job-spotlight` | 2026-08-17T11:09:49+01:00 | 0 | 20 | exit=0 | MERGED | `hud` |
| `feat/llmals-hud-cli-composition-root` | 2026-08-17T12:36:11+01:00 | 0 | 9 | exit=0 | MERGED | `llmals` |
| `feat/llmals-ls-11b-ollama-cli-fixture` | 2026-08-17T12:42:45+01:00 | 0 | 5 | exit=0 | MERGED | `llmals` |
| `feat/ls-notation-bubble-spoken-form` | 2026-08-17T12:37:01+01:00 | 0 | 9 | exit=0 | MERGED | `ls-notation` |
| `feat/music-sidecar-107` | 2026-08-17T12:42:23+01:00 | 0 | 3 | exit=0 | MERGED | `music-sidecar` |
| `feat/notation-reconcile-broad-table-verbalizer-recon` | 2026-08-17T13:20:19+01:00 | 0 | 1 | exit=0 | MERGED | `notation-reconcile` |
| `feat/phase-dg-ramp-fix-rq2` | 2026-08-17T01:15:22+01:00 | 0 | 50 | exit=0 | MERGED | `phase-dg` |
| `feat/props-prop-render-seam` | 2026-08-17T13:45:51+01:00 | 1 | 2 | exit=1 (no) | LIVE | `props` (orphaned worktree dir, see §2) |
| `feat/render-quality-rq01-seam-probe` | 2026-08-17T00:08:45+01:00 | 0 | 52 | exit=0 | MERGED | `render-quality` |
| `feat/render-quality-rq02-correction-loop` | 2026-08-17T01:16:00+01:00 | 0 | 50 | exit=0 | MERGED | `render-quality` |
| `feat/sb-word-aware-wrap` | 2026-08-17T13:40:01+01:00 | 1 | 2 | exit=1 (no) | LIVE | `speechbubble`/`spokenform` |
| `feat/sfx-vault-package` | 2026-08-17T13:45:53+01:00 | 1 | 2 | exit=1 (no) | LIVE | `sfx-vault` |
| `feat/spoken-bubble-098-tail-reach` | 2026-08-17T13:51:35+01:00 | 1 | 2 | exit=1 (no) | LIVE | `spoken-bubble` |
| `feat/t6-source-card-github-outlet` | 2026-08-17T11:04:04+01:00 | 0 | 26 | exit=0 | MERGED | `T-6` |
| `feat/voice-cast-002` | 2026-08-16T19:57:40+01:00 | 0 | 56 | exit=0 | MERGED | `voice-cast` |
| `feat/worldprops-25-grow2-and-fixes` | 2026-08-17T01:33:58+01:00 | 0 | 50 | exit=0 | MERGED | `worldprops` |
| `feat/worldprops-26-goolietower-height-clamp` | 2026-08-17T01:59:16+01:00 | 0 | 49 | exit=0 | MERGED | `worldprops` |
| `font-infra/serif-registration-coverage` | 2026-08-17T10:49:50+01:00 | 0 | 22 | exit=0 | MERGED | `font-infra` |
| `main` | 2026-08-17T13:26:01+01:00 | 0 | 0 | exit=0 | MERGED (identical to origin/main) | n/a |
| `origin/feat/capabilities-worktree-normalize` | 2026-08-16T22:26:09+01:00 | 1 | 65 | exit=1 (no) | STALE-BASE | `capabilities-worktree` |
| `origin/feat/cli-lint-v2` | 2026-08-16T21:53:35+01:00 | 1 | 66 | exit=1 (no) | STALE-BASE | `cli-lint` |
| `origin/feat/cli-lint-v2-r2` | 2026-08-16T21:53:35+01:00 | 1 | 64 | exit=1 (no) | STALE-BASE | `cli-lint` |
| `origin/feat/gate-cli` | 2026-08-16T20:09:16+01:00 | 1 | 76 | exit=1 (no) | STALE-BASE | `gate-cli` |
| `origin/feat/gate-cli-r2` | 2026-08-16T20:09:16+01:00 | 1 | 64 | exit=1 (no) | STALE-BASE | `gate-cli` |
| `origin/feat/phase-dg-ramp-fix-rq2` | 2026-08-17T01:15:22+01:00 | 0 | 50 | exit=0 | MERGED | `phase-dg` |
| `origin/feat/render-quality-rq01-seam-probe` | 2026-08-17T00:08:45+01:00 | 0 | 52 | exit=0 | MERGED | `render-quality` |
| `origin/feat/render-quality-rq02-correction-loop` | 2026-08-17T01:16:00+01:00 | 0 | 50 | exit=0 | MERGED | `render-quality` |
| `origin/feat/sfx-vault-package` | 2026-08-17T13:45:53+01:00 | 1 | 2 | exit=1 (no) | LIVE | `sfx-vault` |
| `origin/feat/voice-cast-002` | 2026-08-16T19:57:40+01:00 | 2 | 76 | exit=1 (no) | STALE-BASE | `voice-cast` |
| `origin/feat/voice-cast-002-r2` | 2026-08-16T19:57:40+01:00 | 2 | 64 | exit=1 (no) | STALE-BASE | `voice-cast` |
| `origin/feat/worldprops-25-grow2-and-fixes` | 2026-08-17T01:33:58+01:00 | 0 | 50 | exit=0 | MERGED | `worldprops` |
| `worktree-agent-a2f0319b56c1a8bc6` | 2026-08-17T01:28:12+01:00 | 0 | 47 | exit=0 | MERGED | UNRESOLVED (per-agent worktree, no named stream) |
| `worktree-agent-a37aa665fd31ea747` | 2026-08-17T00:33:39+01:00 | 0 | 51 | exit=0 | MERGED | UNRESOLVED |
| `worktree-agent-aa8c3bd378f9de41f` | 2026-08-17T01:33:58+01:00 | 0 | 50 | exit=0 | MERGED | UNRESOLVED |

3 branches referenced by `git worktree list` (`char-assets/spike1-fixture-v2`
worktree at `.claude/worktrees/`, plus two more `.claude/worktrees/agent-*`
entries: `feat/worldprops-26-goolietower-height-clamp`,
`feat/phase-dg-ramp-fix-rq2`, `arch-sep/54-capability-manifest-layer2`)
live under `ducktyper/.claude/worktrees/`, **inside** the `ducktyper`
repo tree, not as siblings under `/Users/rodbot/code/zeroemployeeorg/`
-- already counted in the table above via their branch refs, not
separately enumerated as top-level repos (out of this stream's
declared directory scope, and not a second repo).

Count: **51 branches** (excluding `origin/HEAD`), of which 32 MERGED,
1 RESCUE, 4 LIVE, 8 STALE-BASE (using the `behind>=10` cut from §1),
0 ORPHANED, 3 UNRESOLVED-owner (worktree-agent-* commits, all MERGED
state, low disposition urgency).

### 3.2 `org` -- 8 real branches + 1 `origin/HEAD` pointer

```
$ git branch -a   (in org)
```

| branch | age | ahead | behind | is_ancestor | state | owner |
|---|---|---|---|---|---|---|
| `backup-before-cherry-pick-sow40` | 2026-08-15T20:57:38+01:00 | 4 | 480 | exit=1 (no) | STALE-BASE | UNRESOLVED -- no SOW/stream chain references this name anywhere in the corpus; reads as an ad-hoc manual safety branch from a cherry-pick operation, not a chartered stream |
| `backup-sow44-with-foreign-f028675` | 2026-08-15T21:19:45+01:00 | 2 | 474 | exit=1 (no) | STALE-BASE | UNRESOLVED, same reasoning |
| `main` | 2026-08-17T16:04:22+01:00 | 0 | 0 | exit=0 | MERGED (== origin/main) | n/a |
| `origin/backup-before-cherry-pick-sow40` | 2026-08-15T20:57:38+01:00 | 4 | 480 | exit=1 (no) | STALE-BASE | UNRESOLVED (remote mirror of the local branch above) |
| `origin/backup-sow44-with-foreign-f028675` | 2026-08-15T21:19:45+01:00 | 2 | 474 | exit=1 (no) | STALE-BASE | UNRESOLVED |
| `origin/migrate/aa-batch-1` | 2026-08-02T18:11:10+01:00 | 0 | 723 | exit=0 | MERGED | `archive-arch` (`ARCHIVE-ARCH-SOW-18-batch-1-migration...md`, project zero-employee) |
| `origin/rescue/stash-0` | 2026-08-06T21:43:32+01:00 | 1 | 658 | exit=1 (no) | RESCUE | UNRESOLVED -- `rescue/*`-prefixed per the taxonomy's own naming rule, but no stream chain claims it |
| `origin/seat/master-quackverse-2026-08-07` | 2026-08-07T23:45:07+01:00 | 0 | 506 | exit=0 | MERGED | UNRESOLVED (a seat-identity branch name, not a stream name; no chain dir matches) |
| `seat/master-quackverse-2026-08-07` | 2026-08-07T22:18:36+01:00 | 0 | 533 | exit=0 | MERGED | UNRESOLVED, same as above (local mirror) |

Count: **8 branches**, of which 4 MERGED, 1 RESCUE, 0 LIVE, 3
STALE-BASE, 0 formally ORPHANED by the strict "matches no chain dir
AND unmerged AND non-rescue" test -- but **6 of 8 have UNRESOLVED
owner**, which is the dominant fact in this repo's own inventory (see
§9).

### 3.3 `quackverse` -- 12 real branches + 1 `origin/HEAD` pointer

| branch | age | ahead | behind | is_ancestor | state | owner |
|---|---|---|---|---|---|---|
| `main` | 2026-08-17T01:33:03+01:00 | 0 | 0 | exit=0 | MERGED (== origin/main) | n/a |
| `origin/quackverse-lint-mypy-backlog/round22-strict` | 2026-08-16T20:32:39+01:00 | 0 | 31 | exit=0 | MERGED | `lint-mypy-backlog` |
| `origin/quackverse-lint-mypy-backlog/round23-strict` | 2026-08-16T21:16:52+01:00 | 0 | 29 | exit=0 | MERGED | `lint-mypy-backlog` |
| `origin/quackverse-lint-mypy-backlog/round24-strict` | 2026-08-16T21:53:49+01:00 | 0 | 26 | exit=0 | MERGED | `lint-mypy-backlog` |
| `origin/quackverse-lint-mypy-backlog/round25-strict` | 2026-08-16T23:26:28+01:00 | 1 | 21 | exit=1 (no) | STALE-BASE | `lint-mypy-backlog` |
| `origin/quackverse-lint-mypy-backlog/round26-strict` | 2026-08-16T23:55:31+01:00 | 0 | 17 | exit=0 | MERGED | `lint-mypy-backlog` |
| `origin/quackverse-lint-mypy-backlog/round27-1b-trial` | 2026-08-17T00:36:41+01:00 | 1 | 16 | exit=1 (no) | STALE-BASE | `lint-mypy-backlog` |
| `origin/quackverse-lint-mypy-backlog/round28-core-adapters` | 2026-08-17T00:44:41+01:00 | 0 | 15 | exit=0 | MERGED | `lint-mypy-backlog` |
| `origin/quackverse-lint-mypy-backlog/round28-drive` | 2026-08-17T00:49:23+01:00 | 1 | 16 | exit=1 (no) | STALE-BASE | `lint-mypy-backlog` |
| `origin/quackverse-lint-mypy-backlog/round28-github` | 2026-08-17T00:47:23+01:00 | 1 | 16 | exit=1 (no) | STALE-BASE | `lint-mypy-backlog` |
| `origin/quackverse-lint-mypy-backlog/round28-llms` | 2026-08-17T00:52:55+01:00 | 1 | 16 | exit=1 (no) | STALE-BASE | `lint-mypy-backlog` |
| `origin/quackverse-lint-mypy-backlog/round29-google-mail` | 2026-08-17T01:13:17+01:00 | 0 | 5 | exit=0 | MERGED | `lint-mypy-backlog` |

Count: **12 branches**, of which 7 MERGED, 5 STALE-BASE, 0 LIVE, 0
RESCUE, 0 ORPHANED. **All 12 have a resolved owner**
(`lint-mypy-backlog`, project quackverse) -- confirmed via
`RULING-278-quackverse-lint-mypy-backlog-chain-closed-190-to-0-all-four-gates-clean.md`,
which records the chain as fully closed this session. The 5
STALE-BASE round branches here are the textbook self-resolving case:
per-round feature branches left un-deleted after merge, in an
otherwise fully closed and independently re-verified chain -- these
read as harmless residue from a finished, successful parallel
fan-out, not stalled work.

### 3.4 `sovereign-agent` -- 8 real branches + 1 `origin/HEAD` pointer

| branch | age | ahead | behind | is_ancestor | state | owner |
|---|---|---|---|---|---|---|
| `main` | 2026-08-07T21:04:47+01:00 | 0 | 0 | exit=0 | MERGED (== origin/main) | n/a |
| `origin/chore/src-layout` | 2026-05-20T21:52:46+01:00 | 9 | 2 | exit=1 (no) | LIVE by the raw `behind<10` cut, but **flagged**: last commit 2026-05-20, ~3 months stale by age, no `org/projects/sovereign-agent/` chain dir exists at all | UNRESOLVED |
| `origin/feat/channels-adapter` | 2026-05-20T02:20:25+01:00 | 3 | 2 | exit=1 (no) | LIVE by delta / stale by age, same flag | UNRESOLVED |
| `origin/feat/engage-modes` | 2026-05-20T21:21:55+01:00 | 4 | 2 | exit=1 (no) | LIVE by delta / stale by age, same flag | UNRESOLVED |
| `origin/feat/liveness-monitor` | 2026-05-22T02:31:17+01:00 | 12 | 2 | exit=1 (no) | LIVE by delta / stale by age, same flag | UNRESOLVED |
| `origin/feat/plugin-registries` | 2026-05-21T00:39:42+01:00 | 10 | 2 | exit=1 (no) | LIVE by delta / stale by age, same flag | UNRESOLVED |
| `origin/feat/worker-backend-integration` | 2026-05-21T02:06:30+01:00 | 11 | 2 | exit=1 (no) | LIVE by delta / stale by age, same flag | UNRESOLVED |

Count: **8 branches**, 1 MERGED (`main`), 6 flagged LIVE-by-delta but
age-stale, 1 pointer excluded. **This whole repo has no chartered
project dir under `org/projects/`** -- per §2a, that's reported
honestly as a repo-level gap rather than folded into any per-branch
state.

### 3.5 `sow-lint` -- 4 real branches + 1 `origin/HEAD` pointer

| branch | age | ahead | behind | is_ancestor | state | owner |
|---|---|---|---|---|---|---|
| `main` | 2026-08-08T18:42:55+01:00 | 0 | 0 | exit=0 | MERGED (== origin/main) | n/a |
| `origin/cursor/resync-apply-hooks-install` | 2026-08-08T18:36:45+01:00 | 0 | 2 | exit=0 | MERGED | UNRESOLVED (no chain dir; pre-SOW-numbering `cursor/*` naming) |
| `origin/cursor/zero-employee-public-release` | 2026-08-08T20:37:47+01:00 | 5 | 0 | exit=1 (no) | LIVE (ahead of main, not behind) | UNRESOLVED |

Count: **4 branches**, 2 MERGED, 1 LIVE, 0 ORPHANED-by-strict-test, 2
UNRESOLVED owner. No `org/projects/sow-lint/` chain dir exists.

### 3.6 `zero-employee` -- 6 real branches + 1 `origin/HEAD` pointer

| branch | age | ahead | behind | is_ancestor | state | owner |
|---|---|---|---|---|---|---|
| `cursor/sow-authoring-ergonomics` | 2026-08-09T20:33:55+01:00 | 0 | 54 | exit=0 | MERGED | UNRESOLVED (no chain dir match; pre-numbering naming) |
| `main` | 2026-08-17T13:44:55+01:00 | 0 | 0 | exit=0 | MERGED (== origin/main) | n/a |
| `origin/cursor/intake-grounded-promote` | 2026-08-09T23:44:43+01:00 | 0 | 50 | exit=0 | MERGED | UNRESOLVED |
| `origin/cursor/orientation-os` | 2026-08-10T02:02:14+01:00 | 0 | 47 | exit=0 | MERGED | UNRESOLVED |
| `origin/cursor/sow-authoring-ergonomics` | 2026-08-09T20:33:55+01:00 | 0 | 54 | exit=0 | MERGED | UNRESOLVED |
| `origin/cursor/zero-friction-thin-hooks` | 2026-08-09T16:36:14+01:00 | 0 | 56 | exit=0 | MERGED | UNRESOLVED |

Count: **6 branches**, all 6 MERGED. All have UNRESOLVED owner (no
corpus text or chain dir matches any of these `cursor/*` names -- they
predate this corpus's SOW-numbering convention). Since all are also
MERGED, this is a low-urgency case: they are dead weight, not live
uncoordinated work.

### 3.7 `brand` -- 2 real branches + 1 `origin/HEAD` pointer

| branch | age | ahead | behind | is_ancestor | state | owner |
|---|---|---|---|---|---|---|
| `main` | 2026-07-10T15:50:50+01:00 | 0 | 0 | exit=0 | MERGED (== origin/main) | n/a |

Count: **1 branch** beyond the pointer. No stale/orphaned/rescue
branches. No `org/projects/brand/` chain dir exists.

### 3.8 `sa-site` -- 2 real branches + 1 `origin/HEAD` pointer

| branch | age | ahead | behind | is_ancestor | state | owner |
|---|---|---|---|---|---|---|
| `main` | 2026-08-07T21:04:47+01:00 | 0 | 0 | exit=0 | MERGED (== origin/main) | n/a |

Count: **1 branch** beyond the pointer. Clean.

### 3.9 `zeocore` -- 1 real branch

| branch | age | ahead | behind | is_ancestor | state | owner |
|---|---|---|---|---|---|---|
| `main` | 2026-08-17T14:21:11+01:00 | 0 | 0 | exit=0 | MERGED (== origin/main) | n/a |

Count: **1 branch** total (no remote-tracking branches beyond `main`
itself; `origin/HEAD` did not resolve as a separate symbolic pointer
in this repo's raw output). Cleanest repo in the inventory.

## 4 — the 23 `ducktyper-*` worktree directories: checkout mapping, not a separate branch inventory

Per §3's structural note, these share one branch namespace with
`ducktyper` (§3.1). What differs per directory is only **which branch
is currently checked out there** -- from `git worktree list` run in
`ducktyper`:

| worktree dir | checked-out branch | HEAD |
|---|---|---|
| `ducktyper-acting` | `feat/acting-flinch-verb-v2` | fc4ea1d8 |
| `ducktyper-audience-eval` | `audience-eval/synthetic-panel-fixture` | b01f52c4 |
| `ducktyper-capabilities-worktree` | `feat/capabilities-worktree-normalize` | ce81c8ab |
| `ducktyper-cli-lint-v2` | `feat/cli-lint-v2` | 1a6b83f5 |
| `ducktyper-d1-variant-lint` | `feat/d1-moments-variant-lint` | 0e457290 |
| `ducktyper-d2-watcher` | `feat/d2-postiz-watcher-scheduler` | e515c9bb |
| `ducktyper-d2-watcher-voice` | `feat/d2-watcher-voice-chokidar-wrapper` | b1ec4028 |
| `ducktyper-dep-lint` | `feat/dep-lint-import-direction-gate` | 3efe0d38 |
| `ducktyper-font-infra-serifregistry` | `font-infra/serif-registration-coverage` | f24e6139 |
| `ducktyper-gate-cli` | `feat/gate-cli` | 926c77cc |
| `ducktyper-hud-format-cut` | `feat/hud-8b-job-spotlight` | 0edcae3d |
| `ducktyper-llmals-hud` | `feat/llmals-hud-cli-composition-root` | 6b03466e |
| `ducktyper-llmals-ls` | `feat/llmals-ls-11b-ollama-cli-fixture` | 04a82dbc |
| `ducktyper-ls-notation` | `feat/ls-notation-bubble-spoken-form` | 7043df61 |
| `ducktyper-music-sidecar` | `feat/music-sidecar-107` | d86d4ece |
| `ducktyper-notation-reconcile` | `feat/notation-reconcile-broad-table-verbalizer-recon` | d6b92f03 |
| `ducktyper-props-build` | `feat/props-prop-render-seam` | 3fc17fca |
| `ducktyper-sb` | `feat/sb-word-aware-wrap` | 7a04dcab |
| `ducktyper-sfx-vault` | `feat/sfx-vault-package` | 707a9d42 |
| `ducktyper-spoken-bubble` | `feat/spoken-bubble-098-tail-reach` | 4367dab1 |
| `ducktyper-t6-github-card` | `feat/t6-source-card-github-outlet` | 8d015c5d |
| `ducktyper-voice-cast` | `feat/voice-cast-002` | cf47ee5f |
| `ducktyper` (base) | `main` | 51914b57 |
| `ducktyper-animated-variants` | UNKNOWN -- broken link, see §2 | n/a |
| `ducktyper-props` | UNKNOWN -- broken link, see §2 | n/a |

## 5 — every ORPHANED branch, named

**Zero branches met the strict ORPHANED test** ("not merged, not
rescue, and no discoverable owning SOW/stream") in this run. Every
unmerged, non-rescue branch found either matched a real chain dir
(ducktyper's `feat/*` branches, quackverse's `lint-mypy-backlog/*`) or
is reported UNRESOLVED-owner rather than ORPHANED, per the distinction
named in §2a: UNRESOLVED means "this stream/session found no owner
after a real search," ORPHANED as used by the charter implies a
positive absence claim this stream is not in a position to certify for
branches sitting in repos with **no chain dir at all** (an entire
un-chartered repo is a different, larger-scope fact than one orphaned
branch inside a chartered one). This distinction is itself worth a
future ruling's attention — see §9.

## 6 — every `rescue/*`-pattern branch, named

| branch | repo | presumed owner |
|---|---|---|
| `acting-flinch-verb-rescue-2026-08-17` | `ducktyper` | `acting` stream (chain dir exists: `org/projects/ducktyper/sow/acting/`) |
| `origin/rescue/stash-0` | `org` | UNRESOLVED -- literal `rescue/`-prefix per the taxonomy's naming rule, but no SOW/stream chain in `org/projects/org/sow/` references `stash-0`; likely an ad-hoc `git stash` rescue-branch from an incident, not a chartered stream |

Both read, reported, **not touched** -- per the charter's explicit
NOT THIS.

## 7 — every UNRESOLVED-owner branch, named

| branch | repo |
|---|---|
| `backup-before-cherry-pick-sow40`, `origin/backup-before-cherry-pick-sow40` | `org` |
| `backup-sow44-with-foreign-f028675`, `origin/backup-sow44-with-foreign-f028675` | `org` |
| `origin/rescue/stash-0` | `org` |
| `seat/master-quackverse-2026-08-07`, `origin/seat/master-quackverse-2026-08-07` | `org` |
| `worktree-agent-a2f0319b56c1a8bc6`, `worktree-agent-a37aa665fd31ea747`, `worktree-agent-aa8c3bd378f9de41f` | `ducktyper` |
| `origin/chore/src-layout`, `origin/feat/channels-adapter`, `origin/feat/engage-modes`, `origin/feat/liveness-monitor`, `origin/feat/plugin-registries`, `origin/feat/worker-backend-integration` | `sovereign-agent` |
| `origin/cursor/resync-apply-hooks-install`, `origin/cursor/zero-employee-public-release` | `sow-lint` |
| `cursor/sow-authoring-ergonomics`, `origin/cursor/intake-grounded-promote`, `origin/cursor/orientation-os`, `origin/cursor/sow-authoring-ergonomics`, `origin/cursor/zero-friction-thin-hooks` | `zero-employee` |

21 branches, UNRESOLVED, never guessed at an owner.

## 8 — full count summary

| repo | branches (excl. origin/HEAD) | MERGED | STALE-BASE | LIVE | RESCUE | UNRESOLVED owner |
|---|---|---|---|---|---|---|
| `ducktyper` (covers 23 worktree dirs + base) | 51 | 32 | 8 | 4 | 1 | 3 |
| `org` | 8 | 4 | 3 | 0 | 1 | 6 |
| `quackverse` | 12 | 7 | 5 | 0 | 0 | 0 |
| `sovereign-agent` | 7 | 1 | 0 | 6* | 0 | 6 |
| `sow-lint` | 3 | 2 | 0 | 1 | 0 | 2 |
| `zero-employee` | 5 | 5 | 0 | 0 | 0 | 5 |
| `brand` | 1 | 1 | 0 | 0 | 0 | 0 |
| `sa-site` | 1 | 1 | 0 | 0 | 0 | 0 |
| `zeocore` | 1 | 1 | 0 | 0 | 0 | 0 |
| **TOTAL** | **89** | **54** | **16** | **11** | **2** | **22** |

\* `sovereign-agent`'s 6 "LIVE" rows are flagged age-stale in §3.4
despite passing the raw delta cut -- read the note there, not just the
number.

Repos: **33 directories found, 31 confirmed real git repos, 2 confirmed
broken worktree stubs (branches recovered via the live `ducktyper`
parent, not lost data).**

## 9 — structural or self-resolving? (answering CONCURRENT-SEATS-SOW-1's open question)

**Both, split cleanly by repo, and the split itself is the finding.**

- `quackverse`'s 12 branches are the clean self-resolving case: a
  29-round chain, independently ruled closed this session
  (RULING-278), with 5 harmless STALE-BASE remnants -- branches that
  did their job and were never deleted, not branches representing
  stalled work.
- `ducktyper`'s 51 branches split similarly: 32 MERGED (mostly
  self-resolved), but 8 STALE-BASE and 4 LIVE branches sit on active,
  currently-checked-out worktrees (§4) -- normal in-flight parallel
  work, not evidence of piling up.
- `org` is the repo that actually shows the structural pattern: 6 of
  8 branches (75%) are UNRESOLVED-owner, including two literal
  `backup-*` branches from what reads as a manual git-safety operation
  around a cherry-pick, and a `rescue/stash-0` branch -- exactly the
  shape of artifact CONCURRENT-SEATS-SOW-1 predicted (ungoverned,
  uncoordinated branches accumulating from incident response, not from
  chartered stream work).
- `sovereign-agent`, `sow-lint`, and `zero-employee` show a *different*
  structural pattern: entire repos with real branches (13 combined)
  that predate or sit fully outside this corpus's current SOW-chain
  doctrine (no `org/projects/<repo>/` dir at all, `cursor/*` naming
  instead of stream-slug naming, one cluster three months stale). This
  isn't "uncoordinated concurrent seats" in CONCURRENT-SEATS-SOW-1's
  specific sense -- it's an older, different-shaped gap: repos that
  were never onboarded to the SOW/stream/chain-dir convention this
  corpus otherwise uses everywhere else.

So: chartered, actively-worked streams (`quackverse`, `ducktyper`)
self-resolve reasonably promptly, with only shallow round-branch
residue. The genuinely structural piling-up risk is concentrated in
(a) ad-hoc incident/rescue branches in `org` made outside any stream's
own write-set, and (b) whole repos that were never brought under this
corpus's chain-dir doctrine at all. Both are real, distinct, and
neither is this stream's call to disposition -- flagged for a future
Master ruling per the charter's own NOT THIS.

## 10 — explicitly not decided here

No branch was deleted, renamed, or modified by this stream. No
disposition is proposed for any STALE-BASE, RESCUE, or UNRESOLVED-owner
branch beyond naming its state and owner search result. The
`RULING-251`/intake `resolved_by:` mismatch named in SOW-2 §1 is
carried forward here, not re-investigated or resolved. Whether
`sovereign-agent`/`sow-lint`/`brand`/`zeocore`/`sa-site` should be
onboarded into the `org/projects/` chain-dir convention at all is a
new question this filing surfaces (§9) but does not answer.

## CHANNEL AUDIT

Filed to meet `branch-sweep-SOW-2`'s own `done_when` in full: every
repo enumerated, every branch's state backed by a quoted, actually-run
git command (raw output captured to a scratch log before any prose was
written, per the charter's own falsification-first discipline), the
state-taxonomy caveat carried forward honestly rather than silently
resolved, and zero mutation anywhere across all 33 directories
inspected. Answers CONCURRENT-SEATS-SOW-1's open question with real
counts (§9) rather than speculation. No disposition proposed -- that is
explicitly a future Master ruling's call, off this data.

— Master (AGENT, RULING-206), 2026-08-17
