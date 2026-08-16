---
sow: quackverse-repo-hygiene
project: quackverse
rev: 67
n: 68
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 67
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "SOW-67 (HANDOVER seed, Master), picked up fresh this session"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 126a2a66
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse && \
  git fetch --prune origin -q && \
  git branch -r | grep -qE 'feat/7-quacktools-descriptions|feat/9-make-setup-work|lane2-recon|quackverse-cli-legacy-retire/fix|quackverse-lint-mypy-backlog/round-2|quackverse-lint-mypy-backlog/round-3|quackverse-lint-mypy-backlog/round-4|quackverse-lint-mypy-backlog/ann-slice|repo-hygiene/annotate-scrub-mode|repo-hygiene/e501-six-residual-noqa|repo-hygiene/format-lint-cleanup|repo-hygiene/lifecycle-mixin-fix|repo-hygiene/prompt-registry-retire|repo-hygiene/qvllm-strip-mode-repo-wide|repo-hygiene/ruling-111-gates|repo-hygiene/s104-f821-triage|repo-hygiene/security-lint-s105-108|repo-hygiene/sow-lint-to-zeo-rename|repo-hygiene/test-tools-output-handler|repo-hygiene/tier1-lint-cleanup' \
  && echo "STILL PRESENT -- FAIL" || echo "DONE_WHEN: PASS (all 20 targeted refs gone from origin)"
restaufwand: |
  - The 8 explicitly out-of-scope branches (round-1, the four *-fix/fix branches, and the
    three feat/* branches) were re-verified fresh as still-not-ancestors and left untouched,
    exactly as SOW-67 charters. Nobody owes further action on them from this rev.
  - Two remote branches exist that SOW-67's seed never named at all:
    origin/chore/repo-hygiene and origin/repo-hygiene/test-tools-sibling-fix. Both checked
    fresh (git merge-base --is-ancestor): neither is an ancestor of origin/main. Since they
    were never part of this charter's confirmed-safe list and this rev's mandate was to
    re-verify SOW-67's own lists, not to expand scope by auditing every remote branch that
    happens to exist, both are left alone. Flagging them here as a possible future
    repo-hygiene item (or simply live work belonging to whoever owns them) -- not this
    charter's call to dispose of.
  - Several local branches (not remote refs) with matching names remain in this worktree --
    quackverse-lint-mypy-backlog/{ann-slice,github-cluster,round-2,round-4},
    repo-hygiene/{annotate-scrub-mode,e501-six-residual-noqa} -- three of them tied to live
    .claude/worktrees/ directories. These are local branch pointers, not `origin` refs, and
    per SOW-67's own restaufwand this charter "does NOT delete any local branch or worktree."
    Several appear to belong to the concurrently-running sibling stream
    (quackverse-lint-mypy-backlog, the github-test-cluster charter) -- correctly untouched,
    both by charter scope and to avoid stepping on concurrent work. Two of them
    (round-2, e501-six-residual-noqa) now show `[origin/...: gone]` in `git branch -vv`,
    which is the expected, harmless side effect of this rev deleting their origin refs --
    not a problem, not something this rev needs to clean up further.
  - No ruling escalation was needed. All three category checks (18 confirmed ancestors, 2
    special-case content-equivalent branches, 8 out-of-scope non-ancestors) came back exactly
    as SOW-67's seed predicted, with zero drift against origin/main (still @126a2a66, same SHA
    as the seed's snapshot) and zero surprises requiring a stop-and-investigate.
ledger:
  - claim: eighteen-branches-reverified-fresh-all-still-ancestors
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "git fetch origin -q; git merge-base --is-ancestor origin/<branch> origin/main, run
      individually per branch, against origin/main @126a2a66 (unchanged from SOW-67's own
      snapshot -- zero drift)"
    check: "All 18 branches named in SOW-67's restaufwand re-confirmed as true ancestors,
      individually, fresh: feat/7-quacktools-descriptions, feat/9-make-setup-work,
      lane2-recon, quackverse-cli-legacy-retire/fix, quackverse-lint-mypy-backlog/{round-2,
      round-3}, repo-hygiene/{annotate-scrub-mode, e501-six-residual-noqa,
      format-lint-cleanup, lifecycle-mixin-fix, prompt-registry-retire,
      qvllm-strip-mode-repo-wide, ruling-111-gates, s104-f821-triage, security-lint-s105-108,
      sow-lint-to-zeo-rename, test-tools-output-handler, tier1-lint-cleanup}. No drift from
      the seed's own list -- origin/main was still at the exact same SHA (126a2a66) the seed
      recorded, so no re-investigation was triggered."
  - claim: two-special-case-branches-confirmed-content-equivalent-via-tree-diff
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "git diff <branch-tip> <merge-commit> --stat and full diff, for both
      quackverse-lint-mypy-backlog/round-4 (tip 28acfefd) vs merge commit 703c3eb3, and
      quackverse-lint-mypy-backlog/ann-slice (tip f01baa58) vs merge commit 1b19828f"
    check: "Both branch tips matched SOW-67's recorded SHAs exactly (28acfefd, f01baa58), and
      both plain merge-base ancestor checks failed as predicted (pre-rebase SHAs, not
      literal ancestors). Tree diffs confirmed byte-equivalent content modulo expected churn:
      round-4 vs its merge commit showed exactly 6 QV-LLM `# path:` header-banner
      `# noqa: E501` additions (the same pattern RULING-231/SOW-66 landed on main after
      round-4 was branched) and zero other changes. ann-slice vs its merge commit showed the
      same 6 header-banner lines plus one additional line in pyproject.toml
      (`plugins = [\"pydantic.mypy\"]`) -- exactly round-4's own change, landed on main via an
      intervening merge between when ann-slice was branched and when it was merged. No
      content beyond expected intervening-merge accumulation and header-banner churn in
      either diff -- both confirmed safe, no escalation needed."
  - claim: eight-out-of-scope-branches-reverified-still-not-ancestors
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "git merge-base --is-ancestor origin/<branch> origin/main, individually, for all 8
      branches SOW-67 named as explicitly out of scope"
    check: "All 8 re-confirmed still NOT ancestors of origin/main, unchanged since the seed:
      quackverse-lint-mypy-backlog/round-1, quackverse-{contracts-media,
      errors-http-registry, fs-internals, paths-resolver}-fix/fix, feat/{core-fs-completion,
      forward-fixes, tier1-linters}. None were merged since the seed was filed. Left
      untouched, exactly as charter requires."
  - claim: twenty-branches-deleted-one-at-a-time-confirmed-individually
    state: SHIPPED
    commit: DERIVE-AT-COMMIT
    gate: "git push origin --delete <branch>, one branch per command, output inspected before
      issuing the next delete -- no scripted bulk-delete loop"
    check: "20 `git push origin --delete` commands issued individually (18 confirmed
      ancestors + round-4 + ann-slice), each showing ` - [deleted] <branch>` in its own
      output before the next command ran. Zero typos, zero wrong-ref deletions -- every
      command's branch name was read back from its own confirmed-safe list immediately
      before issuing it. Post-delete: `git fetch --prune origin` run once, `git branch -a`
      confirms none of the 20 deleted branches appear under `remotes/origin/` any longer, and
      all previously-out-of-scope + previously-unnamed remote branches (the 8 live ones plus
      chore/repo-hygiene and repo-hygiene/test-tools-sibling-fix) are still present,
      unaffected. `main` itself untouched throughout -- no rebase, merge, or force-push
      authority exercised or needed."
genre: sow
---

# SOW — Repo Hygiene — Rev 67 (n:68) — SHIPPED: 20 stale, fully-merged remote branches pruned

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 66 (n:67, `quackverse-repo-hygiene-SOW-67-stale-branch-prune-seed.md`)

## Disposition

SOW-67 seeded a small, mechanical charter: delete stale, fully-merged remote branches from
`origin`, across three named categories, each re-verified fresh (not trusted from the seed's
own 2026-08-16 snapshot) before acting. `origin/main` had not moved since the seed was filed
(still `126a2a66`), so re-verification found zero drift from the seed's own lists.

**18 confirmed-ancestor branches**: each re-checked individually via `git merge-base
--is-ancestor`, all still true ancestors of `origin/main`. Deleted one at a time via `git push
origin --delete <branch>`, each command's `[deleted]` confirmation read before issuing the
next.

**2 special-case branches** (`quackverse-lint-mypy-backlog/round-4`,
`.../ann-slice`): plain ancestor check failed as expected (pre-rebase SHAs). Tree-diffed each
branch tip against its corresponding merge commit on main. Both diffs showed only expected
churn — QV-LLM header-banner `noqa` additions from intervening merges, plus (for ann-slice) one
line reflecting round-4's own `pyproject.toml` change landing on main between when ann-slice was
branched and merged. No unexplained content in either diff. Both deleted the same way, once
confirmed.

**8 out-of-scope branches**: re-verified still genuinely not-ancestors (not merged since the
seed). Left untouched.

**2 unnamed branches** (`origin/chore/repo-hygiene`, `origin/repo-hygiene/test-tools-sibling-fix`):
not part of SOW-67's charter at all — never named in its lists. Checked anyway out of caution
(neither is an ancestor of main), left alone as out of this rev's mandate to dispose of.

No escalation needed anywhere — every check came back exactly as the seed predicted, zero
surprises. `git fetch --prune origin` + `git branch -a` post-delete confirms all 20 targeted
refs gone from `origin` and nothing else affected. `main` itself was never touched — deleting a
remote branch ref is not a trunk operation.

## Self-lint

Run before filing: `PYTHONPATH=/Users/rodbot/code/zeroemployeeorg/sow-lint/src /Users/rodbot/code/zeroemployeeorg/sow-lint/.venv/bin/python -m sow_lint.cli /Users/rodbot/code/zeroemployeeorg/org/projects/quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-68-stale-branch-prune-shipped.md`

— quackverse-repo-hygiene, 2026-08-16
