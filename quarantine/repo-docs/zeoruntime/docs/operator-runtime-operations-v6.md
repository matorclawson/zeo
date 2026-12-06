# Continuing Master branches with App-owned protected delivery

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

Continues operator-runtime-operations-v5.md. New project preparation gives Master
`propose,advance`; Sparring receives `review`. `advance` permits only
`git merge --no-ff --no-edit FULLSHA` and `git merge --abort` in the assigned
workspace. It grants no rebase, cherry-pick, force push, branch creation, GitHub
review or GitHub merge. Existing `integrate` grants remain compatible.

After a prior App merge or another main advance, fetch the assigned origin:
`git fetch origin main`, inspect `git rev-parse origin/main`, then merge that exact
40-character commit into the continuing seat branch. This adds history, so the
existing non-force assigned-branch push works. Preserve and resolve conflicts in
the same owned worktree, or use the guarded abort; do not create scratch worktrees.
A resolved Git merge commits its complete merge index with `git commit --no-edit`
after inspecting `git diff --cached --name-only` and verifying the resolved work.
Partial pathspec commits cannot conclude a Git merge. Exclusive seat ownership is
required, and ordinary non-merge commits retain explicit pathspec discipline.

Existing project plans do not gain rights implicitly. Commit handovers, retire both
previous launches, then the host explicitly runs:

```sh
zeo-runtime project rotate --runtime-root "$ZEO_OPERATING_ROOT" --id PROJECT --master-advance
```

The generation record binds the one permitted Master grant upgrade, new runtime
pin and prior digest. All identities, allocations, Sparring rights and unrelated
configuration remain byte-bound. Live/partially retired pairs and dirty handovers
refuse. Reopening an altered or unrecorded grant transition refuses. Plain rotation
keeps existing grants unchanged. The remote operator gateway cannot set this host flag.

For review, from the assigned target repository, use
`git fetch origin refs/pull/NUMBER/head` before submitting the exact reviewed SHA.
The wrapper generates its own private destination; caller refspecs and `--repo`
are refused. A committed org review can serve as the body for the assigned runtime
repository. The guarded GitHub command submits the exact-head independent review;
the standing App remains responsible for protected merge and certification.
