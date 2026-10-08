---
sow: zeocreator
n: 1
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-08
updated: 2026-10-08
requested_by: "operator, 2026-10-08: report on every old zeocreator copy and the release worktree, check for unpushed work and release-054, propose a disposition for each, and list everything still pointing at profrodai/zeocreator with proposed fixes; change, prune, push from or delete nothing, and edit no other repo"
status: FINDING
lifecycle: RECON
issue_first: true
done_when: "the operator has chosen a disposition for each copy and each pointer group below"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: e66f5ea5
last_head_work_repo: 5f17e2fb
open_questions:
  - id: zeocreator#1#d1-old-checkout
    q: "Old checkout /Volumes/AIPEMedia1/code/profrodai/zeocreator: retire it (optionally after a git bundle into zeo-evidence), or keep it?"
    status: OPEN
  - id: zeocreator#1#d2-release-worktree
    q: "Release worktree zeocreator-principal-20260907: remove it? Nothing in it is unique."
    status: OPEN
  - id: zeocreator#1#d3-prunable
    q: "Three prunable worktree entries and their three branches at d5313c6: prune and delete them?"
    status: OPEN
  - id: zeocreator#1#d4-symlink
    q: "~/code/profrodai/zeocreator is a symlink to the old checkout, not a third copy: remove the link only?"
    status: OPEN
  - id: zeocreator#1#d5-this-repo
    q: "This repo's profrodai URLs: open one PR here that moves them to zeroemployeeorg (list in section 4.1)?"
    status: OPEN
  - id: zeocreator#1#d6-pypi
    q: "PyPI and TestPyPI trusted publishers still name owner profrodai: will the operator add owner zeroemployeeorg before the next release?"
    status: OPEN
ledger:
  - claim: old-checkout-holds-no-unique-source-commits
    state: FINDING
    commit: zeocreator@5f17e2fb
    check: "for every commit from git rev-list --branches --tags --remotes in the old checkout, git cat-file -e in the new clone and git merge-base --is-ancestor <c> origin/main: one miss, 4238c607 (an old gh-pages MkDocs deploy); fsck --unreachable lists 8 more MkDocs deploy commits absent upstream and 2 commits (5f17e2f, ec2b31e) present upstream"
  - claim: release-054-merged-tagged-released-branch-gone
    state: FINDING
    commit: zeocreator@3aed47cc
    check: "gh pr view 11: MERGED 2026-09-10T03:34:09Z, head 8334fe79, merge commit 3aed47cc; git ls-remote origin: no refs/heads/principal/zeocreator-release-054-20260910, refs/pull/11/head = 8334fe79, refs/tags/v0.5.4^{} = 3aed47cc, ancestor of main 5f17e2fb"
  - claim: release-worktree-dist-equals-published-assets
    state: FINDING
    commit: zeocreator@3aed47cc
    check: "shasum -a 256 dist/* in the release worktree equals the digests gh release view v0.5.4 reports: whl a416ee08…34a4, sdist 28c134b9…ddaf"
  - claim: home-copy-is-a-symlink
    state: FINDING
    commit: zeocreator@5f17e2fb
    check: "ls -ld ~/code/profrodai/zeocreator prints a symlink to /Volumes/AIPEMedia1/code/profrodai/zeocreator; stat device:inode of both .git is 16777241:1920951"
  - claim: profrodai-docs-urls-are-dead
    state: FINDING
    commit: zeocreator@5f17e2fb
    check: "curl https://profrodai.github.io/zeocreator/ returns 404; https://zeroemployeeorg.github.io/zeocreator/ returns 200; github.com/profrodai/zeocreator and /zeocore return 301 to zeroemployeeorg"
  - claim: pointer-inventory
    state: FINDING
    commit: zeocreator@5f17e2fb
    check: "git grep -i profrodai in zeocreator at 5f17e2fb: 52 lines in 21 files; git grep -E 'profrodai/zeocreator|profrodai.github.io/zeocreator|code/profrodai/(zeocreator|worktrees/zeocreator)' in org-zeroemployeeorg at e66f5ea5: 43 files; same in org-profrodai at b05d3c4: 0 files; same under /Volumes/ZeoWork excluding tmp and vm: hits only under archive/"
---

# ZEOCREATOR-SOW-01: the old zeocreator copies and what still points at profrodai

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `FINDING` (recon; all dispositions are the operator's)

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-01 rev a` · **DoD:** the operator picks a disposition for each copy and each pointer group.

## 0. Method and what I did not do

I read everything in place, and I ran git in the old copies with `--no-optional-locks`. I did not run `fetch`, `prune`, `worktree` changes, branch deletes or pushes in any old copy. I used `git ls-remote` and `gh` for the remote state. I read the two org repos from fresh shallow clones of their `main` (`org-zeroemployeeorg` e66f5ea5, `org-profrodai` b05d3c4), not from the stale local clones. I edited no other repo, and this SOW is the only file I wrote.

**The GitHub repo was transferred, not copied.** `profrodai/zeocreator` now 301-redirects to `zeroemployeeorg/zeocreator`, and `git ls-remote` returns identical refs from both URLs. The transfer happened between 2026-09-10 (PR #11 merge message still says `profrodai/`) and 2026-09-26 (PR #14 merge message says `zeroemployeeorg/`).

## 1. The copies

| Copy | HEAD | Dirty | Commits not in zeroemployeeorg/zeocreator |
|---|---|---|---|
| **New clone** `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator` | `main` 5f17e2fb (PR #14 merge, 2026-09-26) | clean, even with origin | — (this is the reference) |
| **Old checkout** `/Volumes/AIPEMedia1/code/profrodai/zeocreator` | `main` 3aed47cc = tag **v0.5.4** (PR #11 merge, 2026-09-10) | clean; ignored files only: `.venv/` and `__pycache__/` | **None of source.** Only 9 generated gh-pages MkDocs deploy commits (4238c607 on `origin/gh-pages`, plus 8 unreachable), all superseded by upstream gh-pages 1f53e096. |
| **Release worktree** `/Volumes/AIPEMedia1/code/profrodai/worktrees/zeocreator-principal-20260907` | `principal/zeocreator-release-054-20260910` 8334fe79 | clean; ignored: `.venv/`, `dist/`, `site/` and caches | None. 8334fe79 is the head of PR #11 and an ancestor of upstream `main`. |
| **"Third copy"** `~/code/profrodai/zeocreator` | — | — | **It is not a copy.** It is a symlink (created 2026-09-14) to the old checkout: same `.git` inode, same HEAD, same worktrees. |

**Local branches in the old checkout, all already upstream:**

| Branch | Tip | Upstream status |
|---|---|---|
| `main` | 3aed47c | on upstream `main` |
| `principal/zeocreator-email-20260907` | d5313c6 | on upstream `main` (v0.5.3) |
| `principal/zeocreator-runtime-host-20260910` | 08d6eae | on upstream `main` (PR #10) |
| `principal/zeocreator-release-054-20260910` | 8334fe7 | on upstream `main` (PR #11) |
| `master/zeocreator-repo2` | d5313c6 | on upstream `main` |
| `sparring/zeocreator-repo2` | d5313c6 | on upstream `main` |
| `recovery/runtime/zeocreator-1a555c79-20260910` | d5313c6 | on upstream `main` |

Both tags are identical in both repos (v0.5.3 ae3b958e→d5313c6e, v0.5.4 669b7685→3aed47cc). There are no stashes.

**The three prunable worktree entries** are registered in the old checkout's `.git/worktrees/`. Each points to a directory that no longer exists:

| Entry | Pointed-to directory (gone) | Branch |
|---|---|---|
| `master-zeocreator-repo2` | `~/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeocreator-repo2` | `master/zeocreator-repo2` |
| `sparring-zeocreator-repo2` | `~/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeocreator-repo2` | `sparring/zeocreator-repo2` |
| `zeocreator-1a555c79` | `~/.local/share/zeo/runtime-recovery-20260910-v1/source-pools/zeocreator-1a555c79` | `recovery/runtime/zeocreator-1a555c79-20260910` |

All three branches sit at d5313c6, which upstream already has.

**Release-054:**

- **The branch is not on the remote.** `principal/zeocreator-release-054-20260910` is gone from `zeroemployeeorg/zeocreator`. Only the old checkout's stale remote-tracking ref still names it. GitHub keeps the head as `refs/pull/11/head` = 8334fe79.
- **Its work reached `main`.** PR #11 was MERGED 2026-09-10T03:34:09Z as 3aed47cc. Tag v0.5.4 points there, and 3aed47cc is an ancestor of `main` 5f17e2fb.
- **It was released.** GitHub Release "zeocreator 0.5.4" (Latest) exists, and PyPI's latest version is 0.5.4.
- **The release worktree's `dist/` is byte-identical to the published assets.** The wheel is sha256 a416ee08…34a4 and the sdist 28c134b9…ddaf, matching the digests on the GitHub release.

**Two observations for the operator:**

- **Someone fetched into the old checkout today.** At 2026-10-08 22:09:48, a fetch of `zeroemployeeorg/zeocreator main` wrote objects 5f17e2f and ec2b31e into its object store and set `FETCH_HEAD`, about a minute before the new clone was made. No ref moved, and it was not this session.
- **The old checkout is not inert.** Its `origin` (`git@github.com:profrodai/zeocreator.git`) still resolves through the redirect, so a `git push` from it would land in the live `zeroemployeeorg/zeocreator`.

## 2. Proposed dispositions (the decision is the operator's)

- **D0 — the new clone: keep.** It is the canonical working copy.
- **D1 — the old checkout: retire.** It holds nothing upstream lacks except superseded MkDocs deploys.
  - If you want a record first, `git -C /Volumes/AIPEMedia1/code/profrodai/zeocreator bundle create /Volumes/<vol>/zeo-evidence/zeocreator/old-checkout-20261008.bundle --all` keeps every ref, including the gh-pages deploy, (the object store is 4.5 MB).
  - Then delete the directory.
  - If you keep it for a while instead, consider setting its push URL to something invalid so it cannot write to the live repo through the redirect.
- **D2 — the release worktree: remove.** `git -C /Volumes/AIPEMedia1/code/profrodai/zeocreator worktree remove /Volumes/AIPEMedia1/code/profrodai/worktrees/zeocreator-principal-20260907` would do it.
  - Because the tree is clean, `remove` succeeds without `--force`. It deletes the ignored `.venv/`, `dist/` and `site/` with it.
  - Nothing is lost: `dist/` equals the release assets, and the commit is on `main`.
  - Do this before or together with D1. Deleting the old checkout alone would orphan this directory's `.git` file.
- **D3 — the three prunable entries: prune them and delete their branches.** That is `git worktree prune`, then `git branch -D master/zeocreator-repo2 sparring/zeocreator-repo2 recovery/runtime/zeocreator-1a555c79-20260910`. D1 makes this moot.
- **D4 — `~/code/profrodai/zeocreator`: remove only the symlink.** Use `rm ~/code/profrodai/zeocreator`, with no trailing slash and no `-r`.
  - **Warning:** `rm -rf ~/code/profrodai/zeocreator/`, with the trailing slash, follows the link and deletes the old checkout itself.
  - Remove the link before or with D1, or it dangles.

## 3. What still points at profrodai/zeocreator

**One thing not to do: do not create a new repo named `profrodai/zeocreator`.** That would break GitHub's redirect, which every old clone URL, `git+https://github.com/profrodai/zeocreator.git@<sha>` pin and blob link currently relies on.

### 3.1 This repo (zeroemployeeorg/zeocreator @ 5f17e2fb): 52 lines in 21 files

| Group | Files | Effect today |
|---|---|---|
| Docs site URL `profrodai.github.io/zeocreator` | `mkdocs.yml:3` (`site_url`), `README.md` (12 links), `RELEASE_NOTES.md:61-65`, `docs/releases/0.5.3.md:52-54` (and its packaged mirror) | **Broken.** It returns 404, because GitHub Pages does not redirect after a transfer. The live site is `zeroemployeeorg.github.io/zeocreator/`, but it is built with the old `site_url`. |
| Repo URL `github.com/profrodai/zeocreator` | `mkdocs.yml:4-5`, `pyproject.toml:31-34` (Homepage, Repository, Documentation, Issues), README badge and links, `docs/contributing.md:9`, `docs/getting-started/installation.md:62`, `docs/reference/contracts.md:4`, `docs/tutorials/content-portfolio.md:85` | Works via the 301. The CI badge URL needs checking after the fix. |
| Packaged mirror `src/zeo_creator/reference_artifacts/docs/**` | 7 files mirroring `docs/` | Same as `docs/`. It is generated by `scripts.export_reference_artifacts_v9`, and `make verify` diff-checks it, so it must be regenerated, never hand-edited. |
| `profrodai/zeocore` links | `docs/guides/runtime-host.md:86`, `docs/release-readiness.md:37` (and mirror) | Works via the 301; zeocore was transferred too. |
| PyPI trusted publisher | `docs/release-readiness.md:43`, `.github/workflows/publish.yml:5` (comment) | **Will break the next release.** OIDC claims now carry owner `zeroemployeeorg`, so a publisher configured for owner `profrodai` will reject the upload. I could not see PyPI's configuration; I am relying on the repo's own statement of it. |
| Test pin | `tests/test_documentation.py:19` asserts the README contains `https://github.com/profrodai/zeocreator` | It blocks any URL fix that does not update the test in the same change. |
| Published metadata | the PyPI 0.5.4 project URLs; the body of GitHub Release v0.5.4 | The Documentation link 404s. These are fixed only by the next release, or by the operator editing the release body. |
| Identity, not a pointer | `LICENSE:3` "ProfRodAI", `pyproject.toml:12-13` authors and maintainers | This is a copyright and attribution question for the operator, not a URL fix. |

### 3.2 org-zeroemployeeorg (rodriveracom @ e66f5ea5): 43 files, all historical records

- **Where the hits are:**
  - `projects/zero-employee/` has 32 files: recon from 2026-09-09/10, imported runtime logs, the code-move inventory of 2026-09-23, and `ZEO-RT-SOW-53` evidence.
  - `projects/zeocore/` has 9 files: reviews, handover and evidence with `git+https://github.com/profrodai/zeocreator.git@4d807f68` pins.
  - `projects/sovereign-agent/briefs/` has 2 files.
  - The one SOW body is `operator-runtime-restoration-SOW-24` (a table row).
- **None is live configuration.** The two `tools/stream-instruments/runtime-app-capability-behavior-v*.py` headers cite `zeocreator@d5313c6` by sha, which remains valid.
- **There is a gap instead.** `TOPOLOGY.md` has no zeocreator row, and there is no `projects/zeocreator/` tree. TOPOLOGY's own rule (RULING-027 s4) is that every transfer amends the table.

### 3.3 org-profrodai (rodriveracom/org-profrodai @ b05d3c4): no pointers

- **No hits.** Nothing references `profrodai/zeocreator`, its Pages URL or the old checkout paths.
- **Only incidental mentions.** Three `profrod-site` records mention "zeocreator" in passing, one of them "the zeocreator org worktree" in `PRINCIPAL-SEATING-02.md:15`.
- **Nothing to remove.** Its `TOPOLOGY.md` never listed zeocreator.

### 3.4 Launch scripts under /Volumes/ZeoWork

- **The live launchers are clean.** `bin/zclaude`, `bin/zclaude-matormini-v2.sh` (identical to `zclaude`) and `bin/zclaude-v1` contain no path or repo reference; the directory is an argument. `runtime/` has no hits either.
- **The only hits are under `archive/`, all historical:**
  - `archive/.local/share/zeo/runtime-operating-20260909/terminal-activation/zeocreator-master.spec` and `zeocreator-sparring.spec` bind `/Users/rodbot/code/profrodai/zeocreator/.git` and the `master-`/`sparring-zeocreator-repo2` worktrees. These are the same registrations that are now prunable (D3).
  - Archived codex session logs and copies of old doctrine scripts.
- **Nothing outside ZeoWork either.** `~/Library/LaunchAgents` and `~/.local/share/zeo/bin` have no hits.

## 4. Proposed fixes (none applied)

1. **This repo — one PR, after the operator says go.**
   - Rewrite `profrodai.github.io/zeocreator` → `zeroemployeeorg.github.io/zeocreator`, `github.com/profrodai/zeocreator` → `github.com/zeroemployeeorg/zeocreator` and `github.com/profrodai/zeocore` → `github.com/zeroemployeeorg/zeocore`, in `mkdocs.yml`, `pyproject.toml`, `README.md`, `RELEASE_NOTES.md` and `docs/**`.
   - Keep tag-pinned paths (`blob/v0.5.4`, `tree/v0.5.4`) as they are, with only the owner changed.
   - Regenerate `reference_artifacts` with the repo's export script, update `tests/test_documentation.py:19` in the same commit, and run `make verify` and `make doctor`.
   - Leave `docs/release-readiness.md:43` and the `publish.yml` comment until the operator has changed the PyPI publisher, so the text never claims a configuration that is not true.
   - The PyPI project URLs then correct themselves at the next release (0.5.5); no release or external write from this repo.
2. **Operator acts:**
   - Add a trusted publisher for owner `zeroemployeeorg`, repo `zeocreator` and workflow `publish.yml` on both PyPI and TestPyPI, then remove the `profrodai` one.
   - Optionally edit the GitHub Release v0.5.4 body's docs links.
3. **org-zeroemployeeorg** (for its Master or the integrator; I did not edit it):
   - Leave the 43 historical files alone. They are append-only records, and the 301 keeps their pins resolvable.
   - Add a TOPOLOGY row for zeocreator, for example: `| zeocreator | zeroemployeeorg/zeocreator (né profrodai/zeocreator, transferred 2026-09-10..26) · /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator | records: projects/zeocreator/sow/zeocreator/ on records/zeocreator |`.
4. **org-profrodai** (for its Master; optional): add one line to its TOPOLOGY recording that zeocreator was transferred out to zeroemployeeorg, so nobody looks for it there.
5. **ZeoWork:** no change. The archived specs are retired records. If anyone reactivates them, they must be rewritten against the new path, not pointed at the old checkout.

## 5. Also seen (out of scope, for the record)

`zeroemployeeorg/zeocreator` still carries two unmerged remote branches, `principal/public-actions-fix-20260925` and `principal/remove-github-actions-20260925`; their PRs #13 and #12 are CLOSED. It also carries two merged ones, `principal/zeocore-0.9-compat-20260906` and `principal/zeocreator-email-20260907`.
