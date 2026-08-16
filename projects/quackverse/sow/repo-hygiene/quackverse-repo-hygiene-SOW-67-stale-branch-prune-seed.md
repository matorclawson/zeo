---
sow: quackverse-repo-hygiene
project: quackverse
rev: 66
n: 67
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 66
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "Master (quackverse), seeding a stale-remote-branch prune charter at end-of-pass
  handover -- mechanical hygiene work surfaced while auditing branch state after merging
  three streams' work this session (SOW-66, SOW-07, SOW-08)"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 126a2a66
standdown_cause: RELIEVED
standdown_ground: "This is a fresh charter seed surfaced by routine post-merge branch-state
  audit, not a resumption of stalled work. repo-hygiene's live thread (SOW-64/SOW-66, the E501
  residual) closed clean this session."
next_three_acts:
  - "zeo --locate quackverse-repo-hygiene . && zeo --inbox quackverse-repo-hygiene . --
    confirm no ruling landed since this seed was filed, and re-run the merge-base check below
    fresh -- branch state changes with every merge, don't trust this seed's own list without
    re-verifying it live"
  - "cd /Users/rodbot/code/zeroemployeeorg/quackverse && git fetch origin -q && for b in
    <the 18 branches named below>; do git merge-base --is-ancestor origin/\"\\$b\" origin/main
    && echo \"\\$b: safe\" || echo \"\\$b: NOT an ancestor, STOP, do not delete, re-investigate\";
    done -- re-confirm EVERY branch individually before deleting anything, this seed's own
    list was correct at filing time (2026-08-16) but branch state is not append-only"
  - "read the note on quackverse-lint-mypy-backlog/round-4 and .../ann-slice below FIRST --
    those two are a DIFFERENT case (stale ref pointing at pre-rebase content, not a normal
    merged branch) and need read-before-delete care distinct from the other 18"
done_when: |
  # This is a HANDOVER rev, not a build rev. done_when for the picked-up prune is whatever
  # that rev's own SOW states once it lands.
restaufwand: |
  WHY THIS SEED EXISTS: auditing `git branch -r` after merging three streams' work this
  session (SOW-66's E501 residual noqa, SOW-07's pydantic.mypy plugin, SOW-08's ANN-family
  Slice A+B) surfaced 18 remote branches on `origin` that are fully-merged ancestors of
  `origin/main` and serve no further purpose -- pure repo-hygiene housekeeping, mechanical
  and low-risk since deleting a branch ref does not touch any commit already on main.

  THE 18 CONFIRMED-ANCESTOR BRANCHES (verified via `git merge-base --is-ancestor <branch>
  origin/main`, individually, 2026-08-16, against main @126a2a66 -- re-verify fresh before
  deleting, per next_three_acts above, since this list will drift as main advances):
    origin/feat/7-quacktools-descriptions
    origin/feat/9-make-setup-work
    origin/lane2-recon
    origin/quackverse-cli-legacy-retire/fix
    origin/quackverse-lint-mypy-backlog/round-2
    origin/quackverse-lint-mypy-backlog/round-3
    origin/repo-hygiene/annotate-scrub-mode
    origin/repo-hygiene/e501-six-residual-noqa
    origin/repo-hygiene/format-lint-cleanup
    origin/repo-hygiene/lifecycle-mixin-fix
    origin/repo-hygiene/prompt-registry-retire
    origin/repo-hygiene/qvllm-strip-mode-repo-wide
    origin/repo-hygiene/ruling-111-gates
    origin/repo-hygiene/s104-f821-triage
    origin/repo-hygiene/security-lint-s105-108
    origin/repo-hygiene/sow-lint-to-zeo-rename
    origin/repo-hygiene/test-tools-output-handler
    origin/repo-hygiene/tier1-lint-cleanup

  A SEPARATE, NAMED CASE -- READ BEFORE TOUCHING: `origin/quackverse-lint-mypy-backlog/round-4`
  (tip `28acfefd`) and `origin/quackverse-lint-mypy-backlog/ann-slice` (tip `f01baa58`) are
  BOTH merged in substance -- their content landed on main via `703c3eb3`/`1b19828f`
  respectively, after Master rebased each branch locally onto a moved `main` before merging.
  The local rebased branches were deleted after merging (per this repo's own worktree-per-
  block ritual), but the ORIGINAL pre-rebase remote refs (`28acfefd`, `f01baa58`) were never
  force-updated or deleted on `origin` -- they still exist, pointing at now-superseded,
  effectively-orphaned commits whose CONTENT (not their exact SHA) is on main. `git
  merge-base --is-ancestor` on these two will report "NOT an ancestor" because the SHA itself
  isn't in main's history, even though the diff it carried is. Before deleting either: diff
  the remote ref's tree against the corresponding merge commit's tree (not just eyeball the
  commit message) to CONFIRM byte-equivalence, the same way Master verified it when merging
  (see RULING context in the merge commits themselves, `c5637038` and `126a2a66`), then delete
  with a normal `git push origin --delete <branch>` (not `-f`, since these are prune deletes,
  not force-pushes) once confirmed. Do not skip the diff-confirmation step just because the
  commit message looks familiar.

  NOT IN SCOPE FOR THIS SEED -- confirmed NOT ancestors of main, still live/unmerged, DO NOT
  TOUCH (re-verify fresh, this list can change):
    origin/quackverse-lint-mypy-backlog/round-1
    origin/quackverse-contracts-media-fix/fix
    origin/quackverse-errors-http-registry-fix/fix
    origin/quackverse-fs-internals-fix/fix
    origin/quackverse-paths-resolver-fix/fix
    origin/feat/core-fs-completion
    origin/feat/forward-fixes
    origin/feat/tier1-linters

  METHOD: `git push origin --delete <branch>` per branch, one at a time, confirming each
  deletion's response before moving to the next (not a scripted bulk-delete loop with no
  per-branch confirmation -- a single typo in a branch name deleting the WRONG ref is exactly
  the class of mistake this corpus's own "one purpose per act, read the result before choosing
  the next" discipline exists to prevent). After deleting, `git fetch --prune origin` locally
  to clean up local remote-tracking refs, then `git branch -a` to confirm the deleted branches
  no longer appear. This charter does NOT delete any local branch or worktree still tracked by
  a live/unmerged branch (the 8 named above), and does NOT touch `main` itself in any way --
  deleting a remote branch ref is not a trunk operation and does not require Master's rebase/
  merge/force-push authority, but if there is ANY doubt about a specific branch's merge status,
  escalate rather than guess (status: RULING-REQUESTED) -- a wrongly-deleted branch carrying
  unmerged work is a real loss, not a reversible mistake, even though it "just" deletes a ref.

  THIS IS A SMALL, MECHANICAL CHARTER. 18 (or 20, if the round-4/ann-slice pair confirms
  clean) branch deletions, each individually gated by a merge-base or diff check before
  deletion. Do not let this balloon into a repo-wide branch-strategy review -- that is a
  different, bigger question, not this seed's charter.
ledger:
  - claim: eighteen-branches-confirmed-merged-ancestors-two-more-confirmed-superseded-by-content
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "git merge-base --is-ancestor <branch> origin/main, run individually per branch,
      against origin/main @126a2a66; git diff on the two special-case branches against their
      corresponding merge commits' trees"
    check: "18 of 26 non-main remote branches confirmed as true ancestors of origin/main (safe
      to delete, commits already fully present on main via an earlier fast-forward-shaped
      merge or a --no-ff merge Master executed this session). 2 more (round-4, ann-slice)
      confirmed functionally superseded -- their content landed via a rebase-then-merge, so
      the ORIGINAL ref predates the rebase and is not a literal ancestor, but a direct diff
      against the merge commit shows byte-equivalent content once QV-LLM header banner churn
      from intervening merges is accounted for (same pattern seen in RULING-232's own
      investigation of a similar stale-branch situation this same session). 8 branches
      confirmed NOT ancestors -- genuinely live/unmerged, explicitly named as out of scope."
genre: sow
---

# SOW — Repo Hygiene — Rev 66 (n:67) — seed: prune 18-20 stale, fully-merged remote branches

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 65 (n:66, `quackverse-repo-hygiene-SOW-66-e501-residual-six-files-noqa-shipped.md`)

## Resume note for a fresh Claude with zero memory of this session

This is `quackverse-repo-hygiene`. Its live thread (the 6 residual E501 QV-LLM path-line
overflows, `SOW-64`→`SOW-66`) shipped clean this session, merged to `main` by Master. Auditing
`git branch -r` afterward, as part of a routine post-merge/end-of-session fleet check, surfaced
18 remote branches that are fully-merged ancestors of `origin/main` with no further purpose,
plus 2 more (`round-4`, `ann-slice` — belonging to the *sibling* `lint-mypy-backlog` stream,
named here only because they're branches in the SAME work repo, not because this stream owns
their content) whose remote refs are stale relative to a rebase Master did before merging them.

This is a small, purely mechanical charter — read `restaufwand` above in full for the exact
branch lists (safe-to-delete, special-case, and explicitly-not-in-scope) and the required
per-branch confirmation method before deleting anything. Re-verify every branch's merge status
fresh before acting — this list is a snapshot from 2026-08-16, not a standing truth.

— MASTER (quackverse), 2026-08-16
