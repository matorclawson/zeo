# SOW — Phase BR — Rev AB · WORKTREE escalation (the layer beneath the branch fix) + the shared-log ruling

**Owner:** Phase FX · **Branch:** `feat/br-bubble-redesign` · **Supersedes:** Rev AA (immutable).
**Status:** ESCALATION (cross-track workflow). The operator diagnosed the root cause BENEATH the per-branch
fix: three Claude tabs share ONE checkout, and git's current branch is a property of the checkout
(`.git/HEAD`), NOT the tab — so any tab's `git checkout` flips the branch under the others. This is why the
branch flipped to `feat/ls-notation` under FX mid-session (the LS tab checked out its branch; FX's tab,
running in the same directory, inherited it). Per-branch isolated HISTORY; it did NOT isolate the WORKING
DIRECTORY. **git worktrees** are the structural completion (§2): separate working directories from one object
store, each permanently on its own branch, so a checkout in one worktree can't touch another — the
branch-flip class disappears by construction. Escalated with the load-bearing `.sa-applied-tarballs.log`
ruling worktrees force (§3) and the interim defenses (§4). (V-a) builds in parallel (§5) — render-work, only
the commit touches git, FX confirmed on BR this turn.

---

## 0. LINEAGE
… → Z (per-branch ratified; BR → `feat/br-bubble-redesign`) → AA ((V-0) committed; (V-a) specified) →
**AB (worktree fix escalated — the layer beneath the branch fix; shared-log ruling forced)**. Rev D–AA immutable.

---

## 1. THE ROOT CAUSE BENEATH THE BRANCH FIX (operator's diagnosis)

Per-track branches (Rev Z) isolated commit HISTORY — and it worked: (V-0) landed on `feat/br-bubble-redesign`
and `feat/54-arxiv` stayed at `d1e7c224`. But the branch FLIPPED under FX this turn (`git branch
--show-current` returned `feat/ls-notation`, not BR), caught by the standing re-confirm discipline before any
build. Cause: **`.git/HEAD` (the current branch) is a property of the CHECKOUT, not the terminal tab.** Three
Claude tabs (BR/LS/WP) share ONE checkout/working directory, so:
- The LS tab runs `git checkout feat/ls-notation` → switches the branch for the ENTIRE checkout.
- FX's tab, running in the same directory, inherits `feat/ls-notation` without having switched.
- Three tabs each `checkout`-ing their own branch in one checkout means the current branch flips whenever any
  tab moves. The COMMITS are isolated (per-branch); the CURRENT BRANCH is single shared state all three fight
  over.

Per-branch gave isolated history; it did NOT give isolated working directories. The shared mutable
current-branch is the residual disease.

## 2. THE FIX — git worktrees (structural completion of the per-branch fix)

`git worktree` provides multiple working directories from ONE object store, each permanently on its own
branch. Setup (one-time, from the main checkout):
```
cd .../sovereignagents-platform                                  # main: feat/54-arxiv (integration)
git worktree add ../sovereignagents-br feat/br-bubble-redesign   # BR's own dir, permanently on BR
git worktree add ../sovereignagents-ls feat/ls-notation          # LS's own dir
git worktree add ../sovereignagents-wp feat/wp-...               # WP's own dir
```
Each Claude's tab `cd`s into its OWN directory and stays. Checking out a branch in one worktree CANNOT touch
another's — the branch-flip class is gone by construction, the same way per-branch killed the sweep class.
Per-branch isolated history; per-worktree isolates the working directory. They share the object store (commits
/merges work normally); each has its own working tree and its own HEAD.

**Trade-off (bounded, non-blocking):** each worktree needs its own `node_modules` — mostly solved by the
monorepo workspace setup (hoisted shared `node_modules`, or one install per worktree). Small one-time
disk/setup cost against unbounded branch-flip incidents. Note, don't block.

## 3. THE LOAD-BEARING `.sa-applied-tarballs.log` RULING (worktrees FORCE this)

`.sa-applied-tarballs.log` is a TRACKED, shared-content file. Worktrees share the object store but each has its
OWN working copy of tracked files — so the log becomes a per-worktree working copy of a logically-shared
ledger. Consequence: BR's log and WP's log DIVERGE (each appends on its own branch), and at merge-to-integration
they CONFLICT (both branches modified the same shared-ledger file). Worktrees don't fix the log problem — they
CHANGE it from "tracks collide on one working copy" (today) to "tracks diverge and conflict at merge". The
single checkout was MASKING this (everyone hit one file); worktrees EXPOSE it.

**Ruling needed:** the log must LEAVE the shared-tracked-file position. Two options:
- **(a) Out of version control** — it's install-state tooling, the same category as the `.sa-bak` backups
  already gitignored (Rev W). The applied-log is arguably the same thing: tooling state, not source. Gitignore
  it. FX recommendation: this — it's the cleanest, and it matches the precedent (the backups were tooling
  state and left version control; the applied-log is tooling state too).
- **(b) Per-track logs** — each track logs its own tarballs in its own file (`.sa-applied-br.log`, etc.), no
  shared file to conflict.
Either removes the merge-conflict generator. FX recommends (a) (gitignore, like the backups) unless master
sees a reason the applied-log must be tracked.

## 4. INTERIM DEFENSES (until worktrees are set up) — master-ratified

Under the shared checkout, two defenses hold the line, both ratified:
- **The hardened installer's `--commit` gate ABORTS on wrong-branch, not just wrong-staging-set.** The flip
  happens between git actions, so a branch confirmed at turn-start can be flipped before the commit fires.
  Extending the gate to also require the current branch == the cut's intended branch makes
  committing-BR-work-to-the-wrong-branch STRUCTURALLY impossible — the gate refuses, exactly as it refuses a
  wrong staging set. (Stays useful even after worktrees: "I'm committing BR work to the BR branch" is correct
  regardless of how the branch got set.) **FX builds this into the installer now (§5).**
- **Confirm the branch before the build's FILE operations, not just before the commit.** Under one shared
  checkout, the working tree's contents ARE the current branch's contents — so a flip changes which branch's
  files FX reads and writes. (V-a) reads the committed generator (must be BR's) and writes the cut (must land
  on BR's tree). If the checkout flipped, FX could root-cause against the wrong branch's bytes or write the cut
  onto the wrong branch's tree. So FX confirms the branch before reading the generator AND before writing the
  cut, not only before committing. (This is the strongest argument FOR worktrees: the flip silently changes
  what the build operates on, not just where it commits.)

## 5. (V-a) BUILDS IN PARALLEL — with the branch-gated installer
(V-a) is render-work (build + render; only the final gated commit touches git). FX is confirmed on
`feat/br-bubble-redesign` this turn. Build proceeds with: branch re-confirmed before file reads and before the
cut is written; the hardened installer extended so `--commit` aborts unless on `feat/br-bubble-redesign`;
render the committed-primitive's actual output as the verdict; gated-commit on the confirmed branch. (V-a) spec
unchanged from Rev AA (smooth body, prototype-to-primitive gap resolved by measuring the real `bezier.ts`
[DONE — control points are `[anchor, abs-handle, abs-handle, anchor, ...]`, standard absolute cubic handles,
exactly what the Catmull conversion emits; the gap is CLOSED by measurement], enclosure re-proven, `3k+1`
preserved, edgeStyle in the seed, no tail).

---

**For master:** the operator found the layer beneath the per-branch fix — three Claude tabs share ONE checkout,
and the current branch is checkout-global (`.git/HEAD`) not per-tab, so any tab's `git checkout` flips the
branch under the others (this is why BR's branch flipped to `feat/ls-notation` mid-session); per-branch
isolated history but not the working directory, and **git worktrees** are the structural completion (separate
working dir per track, each permanently on its branch, flip-class gone by construction). The escalation
includes the load-bearing ruling worktrees FORCE: `.sa-applied-tarballs.log` is a shared-tracked file each
worktree gets a diverging copy of → a merge-conflict generator the single checkout was masking → it must leave
the shared-tracked position (FX recommends gitignore, same as the `.sa-bak` backups — it's tooling state, not
source). Interim until worktrees: the hardened installer's commit gate now aborts on wrong-BRANCH (not just
wrong-staging-set), and FX confirms the branch before file reads/writes (not just commits, because under one
checkout the working tree IS the current branch's contents). (V-a) builds in parallel — render-work, branch
re-confirmed before every file op, branch-gated commit — the prototype-to-primitive gap already closed by
measuring `bezier.ts`.
