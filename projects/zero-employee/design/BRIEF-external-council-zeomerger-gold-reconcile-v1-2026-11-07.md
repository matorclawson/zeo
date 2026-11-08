# Brief for the external council: extend zeomerger to reconcile the rescued work ("gold")

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE
From: the Architect, at the operator's request of 7 Nov 15:18Z. The package next to this file holds zeomerger's source at canonical main, two unmerged changes, and the context records.

## 1. Why this exists

On 5 and 6 November the org stopped all feature work to clean up. Fifty AI seats had been writing as one Mac user, into shared folders and shared git stores, for weeks. A rescue pass pushed every piece of unsaved or unpushed work to branches on the fork (`matorclawson/<repo>`), so that the junk could be deleted from the drives. The junk is now deleted: about 2 TB on the Mac mini and about 210 GB on the build machine, ENG-UK.

What remains is the "gold": about 628 branches in 23 repositories on the fork, plus saved patches and history bundles in the seats' evidence folders. Each branch must end up either merged into canonical main (`rodriveracom/<repo>`) or dropped with a recorded reason. Nothing may be lost, and the operator does not want seats brought back online to do it.

The operator's direction:
1. First check mechanically whether each branch's code already exists on main or on another remote branch.
2. Only what is left goes to people and seats, decided by hand.
3. zeomerger is to be the mechanical tool. Its seat stays offline.

## 2. What zeomerger is today (read `zeomerger-src/README.md` and `AGENTS.md`)

- It merges a pull request only after the council has approved exactly that head, and only under rules GitHub enforces. It reads the council's merge register and never writes it.
- Verbs: `decide`, `run`, `keycheck`, `explain`, plus the zeo-cli/v1 kit verbs (`help`, `version`, `doctor`, `status`).
- Its credential is a single-repository installation token from the merger GitHub App. The key is held in a root-guarded file or the Keychain, and is never printed.
- It is strict by design: one malformed register line refuses the whole register; every refusal has a code; one receipt never gets a second merge call.
- Go, with the kit vendored; `make verify` is the gate and needs no network.
- Canonical main is `db3faed` (3 Nov). The open PR 23 (a test-only TMPDIR fix) and three commits on `cleanup/rescue-20261106-zeomerger-kit1` are included as patches under `unmerged/`.

zeomerger does not open PRs, classify branches or delete anything today. The reconcile work below is new, and it must not weaken any of the merge rules above.

## 3. What has to be reconciled

- **Branch register:** `context/RESCUE-BRANCH-REGISTER-2026-11-07.md`, read from GitHub with `ls-remote`: 628 branches in 23 repositories on the fork.
  - `zeoruntime` and `zero-employee` are the same repository under two names; count it once.
  - Many rescue branches are named `cleanup/rescue-20261106-*`.
- **First triage, by ancestry only, against canonical main:** of 414 branches in four repositories, only 8 are fully on main ("ahead 0"). This is the floor the new tool must reproduce.
  - Ancestry misses squash merges, cherry-picks and rebased work, so the real covered number is higher.
- **Other rescued work** (paths on the Mac mini; the council receives the list, not the bytes):
  - git bundles of commits that existed on no remote: `zeo-evidence/zeo-ledger/rescued-20261106/held3/INDEX.tsv` (50 bundles), `zeo-evidence/zeocouncil/rescued-20261106/held2/index.tsv`, and `zeo-evidence/ducktyper/rescued-20261107/zeobuild/git-stores/nonremote-refs.bundle` (32 refs);
  - patches of uncommitted changes, with exact bases: `zeo-evidence/ducktyper/rescued-20261107/zeobuild/<worktree>/changes.patch`, nine of them;
  - about 589 unmatched Pomar commits, not yet listed (the Pomar seats are coming back to do this).

## 4. What I believe the tool needs

### 4.1 A read-only reconcile pass (new verb, for example `zeomerger reconcile --config FILE`)

For every branch on the fork, and for every bundle head:

1. **Refetch first.** Use fresh `ls-remote` and fetch into a private scratch store. Never trust remote-tracking refs on a working clone: on 6 Nov stale refs made pushed branches look unpushed.
2. Classify against canonical main **and** against every other remote branch (canonical and fork). These are the classes, in order, and the first that applies wins:
   - `MERGED`: the tip is an ancestor of main.
   - `MERGED_REWRITTEN`: every commit's patch-id (as `git cherry` computes it) is on main.
   - `CONTENT_ON_MAIN`: the branch changes some paths compared with its merge-base. For each such path, the branch's final blob equals main's current blob, or appears in main's history at that path, and a deletion is also a deletion on main. This catches squash merges.
   - `DUPLICATE_OF <ref>`: the branch's tip or content is contained in another remote branch. Name the containing ref, preferring one that is itself merged.
   - `EMPTY`: there is no difference from the merge-base.
   - `RESIDUAL`: anything else. Report only the paths not covered, the residual diff size, the dates, the seat that wrote it (from the branch prefix and commit identity), whether main has changed those paths since the branch's base (a likely conflict), and whether it applies cleanly to current main.
3. Output one versioned JSON document per repository, plus a TSV. Journal each pass with the same durability rules as merges. Re-running on unchanged inputs must give the same result.
4. It writes nothing on GitHub. A read-only token is enough, and it must not hold the merge token while reconciling.

### 4.2 Archive before any drop (new verb, for example `zeomerger archive`)

Before any branch is deleted, write every branch tip (all classes) into one bundle per repository. Verify it with `git bundle verify` against a fresh clone and record its sha256. Then the drop can be undone.

### 4.3 Dropping covered branches

- Only branches classed `MERGED`, `MERGED_REWRITTEN`, `CONTENT_ON_MAIN`, `DUPLICATE_OF` (where the containing ref is merged or kept) and `EMPTY` may be dropped.
- The drop list is a file the operator approves, by its hash, in one line. That is how every delete in this cleanup has worked.
- Deleting fork branches needs a write grant on the fork that the merger App does not hold. Keep it out of the merger's credential: either a separate App or token used only by this verb, or the operator runs the delete line himself. The merger must never gain the power to delete branches on canonical.

### 4.4 Residuals go through the normal merge route

- For each residual branch, produce a review packet: the residual diff, the attempt to rebase it onto main (clean or conflicting), and whether `make verify` passes on the result where the repository has a gate.
- The owning seat, or a person, decides merge or drop. A merge is an ordinary PR from the fork, approved by the council and merged by zeomerger under today's rules. Nothing is merged because the reconcile tool said so.
- Group packets by repository and by seat, starting with these projects: ducktyper's studio repositories, profrod, zeoapp, zeoruntime and the org records.

## 5. Constraints

- Go only. Use the zeo-cli/v1 kit grammar, with double-dash flags, `--json`, an exit table and the RESULT line. `make verify` passes with no network.
- Tests never touch real remotes; use synthetic repositories in temp directories. Cover each class: a squash merge, a cherry-pick, a rebase, a rename, a revert then re-apply, a deletion, an empty branch, a branch contained in another, and a stale remote-tracking ref.
- No new dependencies unless named and justified.
- Key custody, the register rules and the refusal codes are unchanged. The merger never merges its own configuration.
- Known traps:
  - third-party dependency clones and SwiftPM mirrors show up as "unmatched" commits; exclude a repository whose remote is not ours;
  - one repository has two names (`zeoruntime` and `zero-employee`);
  - git-ignored files are never in a branch, so the reconcile says nothing about them;
  - some branches carry large media;
  - branch names are not proof of anything.

## 6. How we will accept it

1. `make verify` is green twice on a clean checkout.
2. A dry run on the real fork reproduces at least the 8 "ahead 0" branches in the four triaged repositories. The Architect checks a sample of 20 branches in each class by hand.
3. The archive bundles verify, and one dropped branch is restored from its bundle as a test.
4. The operator approves one drop list by hash. After it runs, `ls-remote` shows exactly the listed branches gone.
5. A residual packet for one real branch goes through the normal PR route and merges under today's rules.

## 7. Questions for the council

1. Should reconcile live in zeomerger, or in a sibling tool that shares its kit, so that the merger's surface stays as small as it is? The operator's preference is zeomerger; say if you think otherwise and why.
2. Is content equality per path (4.1, the `CONTENT_ON_MAIN` class) safe enough to drop on, or should `CONTENT_ON_MAIN` also require that main's current blob still equals the branch's at every such path?
3. How should bundles of commits that never had a branch be fed in: as a temporary ref namespace in the scratch store, or as their own input type?
