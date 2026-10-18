**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# api-push-zeomerger-v3.sh: what it is, how to use it, and the fork-network lesson

sow: ZEO-LEDGER-SOW-2. Written on the Architect's order (ans_e8be6bbf473c02d4: "put it in the push script's README"). The script is filed beside this file (sha256 `e21af2e81261e5e17a77bfad158543ba666f4ad76e2b2b9b4e1ce7f16ec6aa30`); the council cleared it as `zc-ldg-push-zm-v3-e21a-v1`.

**What it does:** pushes commits to a branch `zeo-ledger/<slug>` (lowercase letters, digits and dashes, at most 40 characters after the slash) on the fork `matorclawson/zeomerger` through the git data API, with `gh-ledger-v15.sh` pinned by sha256 (`4b0dc82a2c0d5899519982a7fef50075d796fbd795f52b7d0a4a1b6b87f16c5a`) and a private copy re-checked. It refuses a wrong wrapper, a branch off the route, a deletion without a manifest, a signed commit, a mode other than 100644 or 100755, and any tree or commit sha that GitHub builds differently from the local one. A new ref is created only for `zeo-ledger/<slug>`; an existing one is only fast-forwarded; the ref is read back at the end.

**Usage:** `api-push-zeomerger-v3.sh <worktree> <branch> <commit>...` with the commits parents first. It makes a call every 3 seconds, so a long chain takes minutes: run it in the background and read its log.

**The fork-network lesson (2026-10-18, step 1 of the zeomerger kit adoption):**
1. The fork's `main` is stale (`639a24c`, gold was `766937ce`), so a branch built on gold main lacks 36 commits on the fork.
2. A full-history push FAILED, correctly: four of gold's merge commits (`8a891962`, `80c2e074`, `b7b50d58`, `766937ce`, GitHub's "Merge pull request #1" to "#4") carry GitHub's signature, and this script refuses a signed commit, because the API cannot recreate a signature and the new commit would have a different sha. Nothing was published: the ref is written only at the end, so only unreferenced commit objects remained.
3. **What works:** a fork shares its object store with the repository it was forked from, so the fork's API can see gold's commits. `GET repos/matorclawson/zeomerger/git/commits/<gold sha>` returns the commit although it is on no fork ref. The script's parent rule ("every parent is either pushed in this run or already on the fork") is checked with exactly that call, so a branch whose first parent is the gold main commit by sha can be pushed with ONLY its own commits. That is how PR 5 went up (two commits, parent `766937ce`).
4. **What to do:** push only the new commits and let the first parent be gold's sha; never pass gold's own history to the script. The pull request then shows only the new commits, because the base is gold main by sha.
5. **What it does NOT fix:** the fork's `main` stays stale. That does not matter for PRs from `zeo-ledger/<slug>` branches, but a plain `git fetch` of the fork's main is out of date.

**Not covered:** records branches for the org repo (that is `api-push-records-v17.sh` and `-v20.sh`) and any repository other than `matorclawson/zeomerger`.
