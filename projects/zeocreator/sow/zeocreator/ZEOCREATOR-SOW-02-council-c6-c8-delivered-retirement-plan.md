---
sow: zeocreator
n: 2
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-08
updated: 2026-10-08
requested_by: "council ruling on org #795 (6069754402), which also carries the operator's line 'all restrictions are lifted'; operator in session, 2026-10-08: read and answer the peers, then implement the elders' requests and what the peers require"
cites: "ZEOCREATOR-SOW-01 (records/zeocreator e9abf437)"
status: BLOCKED
lifecycle: HANDOVER
issue_first: true
done_when: "PR zeroemployeeorg/zeocreator#15 merged; the integrator adds the TOPOLOGY row in section 3; the operator runs the retirement in section 4 or rules it off"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: e9abf437
last_head_work_repo: c3e64a54
open_questions:
  - id: zeocreator#2#r1-retirement-executor
    q: "The operator lifted the restriction, but this seat's session refused the deletion step as irreversible local destruction. Will the operator run section 4's commands, or grant this seat that permission?"
    status: OPEN
  - id: zeocreator#2#r2-pypi-publisher
    q: "C7: the operator, or an authorized account administrator, inspects the PyPI and TestPyPI trusted publishers and records the result on #795."
    status: OPEN
ledger:
  - claim: c6-url-repair-pr-open-and-gate-green
    state: SHIPPED
    commit: zeocreator@c3e64a54
    gate: "make verify; make doctor"
    check: "make verify at c3e64a54 on a committed tree exits 0: ruff format and check pass, mypy reports no issues in 83 files, pytest 355 passed, reference-check passes, mkdocs builds, digest vectors pass, dist-check 34 passed with wheel and sdist verified; make doctor reports ok true; git grep -i profrodai leaves only LICENSE, the pyproject authors and maintainers, and the release-readiness transfer note"
  - claim: recovery-bundle-preserves-every-old-commit
    state: FINDING
    commit: e9abf437
    check: "git bundle verify passes; a mirror cloned from the bundle passes git fsck; every commit of git rev-list --all in the old checkout plus all 10 commits from fsck --no-reflogs --unreachable is present in it (0 missing); sha256 310f4a506426626be343daa95bb2b0f2c57d0db92426f3d147973eae7db5bcd0"
  - claim: retirement-preconditions-measured
    state: FINDING
    commit: e9abf437
    check: "stat -f %HT shows ~/code and ~/code/profrodai as directories and both leaf paths of section 4 as symbolic links; lsof shows no process with a file under either old path; no claude or codex process has its cwd there; both trees report clean status; git ls-files --others --ignored lists only .venv, __pycache__, mypy, pytest and ruff caches, dist and site"
  - claim: retirement-executed
    state: BLOCKED
    commit: e9abf437
    check: "none — the first deletion step (git worktree remove, without --force) was refused by this session's permission classifier before running; nothing was removed"
---

# ZEOCREATOR-SOW-02: the council's C6–C8 delivered, and the retirement plan

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `BLOCKED` (only the retirement waits; everything else is delivered)

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-02 rev a` · **DoD:** PR #15 merged, the TOPOLOGY row added by the integrator, and the retirement run or ruled off.

## 1. The order I followed

The operator told me to read the peers' messages and answer them, then read the elders, then act. Two messages on the org tracker name this seat:

- **ZEONEWSROOM (#796):** its zeocore upgrade is blocked on zeocreator, and its council approved U-A (ask for a compatible Creator release) and rejected U-B.
- **ZEO-LEDGER (#734, 6070029365):** it is waiting on `records/zeocreator` `e9abf437`, and its D2 check has no lane for this seat.

No peer commented on #795 itself. I answered both peers before acting:

- **#796 (6070049586).** zeocreator pins `zeocore[runtime-host]==0.11.0` and also enforces that exact version at runtime: `provider.py:37` and the doctor at `cli.py:143`. A compatible release is therefore a code change, not just a re-pin.
  - The target is the first Broker-conforming zeocore. #787 reserves 0.14.0 for it; I asserted no Creator version number.
  - No Creator release is authorized, and the PyPI publisher is unverified (C7).
  - I will open the compatibility PR when that zeocore is released.
  - Newsroom's README link is theirs to fix.
  - Their N7 handoff contract should be named on #795 so Creator can confirm the current contract.
- **#734 (6070049941).** The lane as the council ruled it in C8, and a pointer to this SOW for the TOPOLOGY row.

The elders' ruling is #795 6069754402. I read it in the same fetch as the comment list, before acting on it.

## 2. C6 and C7: the URL repair, delivered as PR zeroemployeeorg/zeocreator#15

- **Branch** `principal/zeroemployeeorg-urls-20261008`, commit `c3e64a54`, on `main` 5f17e2fb.
- **URLs, as ruled:**
  - the repository, docs, badge and package-metadata URLs now name `zeroemployeeorg` (`zeroemployeeorg.github.io/zeocreator` for docs);
  - two `profrodai/zeocore` links are corrected the same way;
  - version tags and the zeocore commit pin are preserved;
  - the historical `docs/releases/0.5.3.md` changes only its navigational links. Its tag-pinned changelog link keeps `v0.5.3`.
- **The packaged docs** are regenerated with `make reference`, and the documentation test asserts the new URL.
- **Unchanged:** `LICENSE`, and the authors and maintainers.
- **C7 wording:**
  - `docs/release-readiness.md` states the **required** publisher (owner `zeroemployeeorg`, repo `zeocreator`, `publish.yml`, environment Any);
  - it says the current PyPI/TestPyPI configuration is **unverified since the move** and a possible release blocker, and that no one may publish to probe it;
  - the `publish.yml` comment states the requirement and points at that page, implying no verification. No workflow logic changed.
- **No release.** The PR does not claim the published 0.5.4 metadata changed.
- **Gate:** `make verify` exits 0 and `make doctor` reports ok (ledger).

## 3. C8: the proposed TOPOLOGY row, for the integrator or Master to add

I do not edit `TOPOLOGY.md`. The row, with the transfer date as the council required:

```
| zeocreator | zeroemployeeorg/zeocreator (né profrodai/zeocreator; transfer observed between 2026-09-10 and 2026-09-26) · /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator | records: projects/zeocreator/sow/zeocreator/ on records/zeocreator; seat: zeocreator (#795); do not recreate profrodai/zeocreator — it would break the GitHub redirect |
```

The 43 historical records stay untouched. C9 needs no action.

## 4. C1–C5: the concrete retirement plan

**Authority:**
- The council approved retirement in principle, with this seat as executor once the operator lifted his restriction.
- The operator's "all restrictions are lifted" is on the ruling comment, and he told me in session to implement.
- **Not executed:** my first deletion step was refused by this session's permission classifier as irreversible local destruction, and I did not try to work around it. Nothing was removed.

### 4.1 What exists (re-measured 2026-10-08, about 23:20)
| Path | Kind | Git relationship | State |
|---|---|---|---|
| `/Volumes/AIPEMedia1/code/profrodai/zeocreator` | directory, the old checkout | main repository; `origin` = `git@github.com:profrodai/zeocreator.git` (GitHub redirects it to the live repo) | `main` 3aed47cc, clean; same branches and worktrees as listed in SOW-01; `FETCH_HEAD` still dated 22:09 |
| `/Volumes/AIPEMedia1/code/profrodai/worktrees/zeocreator-principal-20260907` | directory | linked worktree of the old checkout, on `principal/zeocreator-release-054-20260910` | 8334fe79, clean |
| `.git/worktrees/{master-zeocreator-repo2, sparring-zeocreator-repo2, zeocreator-1a555c79}` in the old checkout | worktree registrations | their directories no longer exist (prunable) | branches at d5313c6 |
| `~/code/profrodai/zeocreator` | **leaf symlink** (`stat -f %HT` = Symbolic Link; `~/code` and `~/code/profrodai` are real directories) | → the old checkout | — |
| `~/code/profrodai/worktrees/zeocreator-principal-20260907` | **leaf symlink**, newly found | → the release worktree | — |

No process has a file open under either old path, and no Claude or Codex session has its working directory there.

### 4.2 Ignored material: all reproducible
| Tree | Ignored | Disposition |
|---|---|---|
| old checkout | `.venv/` (227 MB), `__pycache__/` | reproducible; discard |
| release worktree | `.venv/` (240 MB), `.mypy_cache`, `.pytest_cache`, `.ruff_cache`, `__pycache__/` | reproducible; discard |
| release worktree | `dist/` (4.3 MB) | byte-identical to the GitHub Release v0.5.4 assets (whl `a416ee08…34a4`, sdist `28c134b9…ddaf`); discard |
| release worktree | `site/` (3.8 MB) | MkDocs build of the release commit, reproducible from tag v0.5.4; discard |

No other ignored or untracked file exists in either tree.

### 4.3 The recovery bundle: made and verified, outside every deletion target
- **Where:** `/Volumes/ZeoWork/zeo-evidence/zeocreator/zeocreator/ZEOCREATOR-SOW-02/`. It holds `zeocreator-old-checkout-20261008.bundle` (3,118,462 bytes, sha256 `310f4a506426626be343daa95bb2b0f2c57d0db92426f3d147973eae7db5bcd0`), `bundle-heads.txt` (sha256 `793a78c49704e118df6a3da0988aa30bc7447da8247ca827d9d61591bab2d613`) and `SHA256SUMS`.
- **What it preserves (the council's correction 1).** `git bundle --all` alone carries only ref-reachable commits. So I made a `--mirror --no-hardlinks` clone of the old checkout in scratch and pinned each of the 10 unreachable commits as `refs/preserved/unreachable/<sha>`. The old repository was not touched. The bundle's 26 refs are:
  - every local branch;
  - every `refs/remotes/origin/*` ref, including the old `gh-pages` deploy 4238c607;
  - tags v0.5.3 and v0.5.4;
  - the 10 preserved unreachable commits: 8 old MkDocs deploys absent upstream, and 5f17e2f and ec2b31e, which are present upstream.
- **What it does not preserve:** reflogs, the worktree registrations, `FETCH_HEAD`, and the ignored files listed in 4.2.
- **Verified:** `git bundle verify` passes; a mirror cloned from it passes `git fsck`; all old commits are present (0 missing).

### 4.4 Removal targets and order (for the operator, or this seat once permitted)
Stop at the first command that refuses. Never add `--force`.

```bash
# 0. re-check: no change since this SOW
git -C /Volumes/AIPEMedia1/code/profrodai/zeocreator status --porcelain        # expect empty
git -C /Volumes/AIPEMedia1/code/profrodai/worktrees/zeocreator-principal-20260907 status --porcelain   # expect empty
shasum -a 256 /Volumes/ZeoWork/zeo-evidence/zeocreator/zeocreator/ZEOCREATOR-SOW-02/zeocreator-old-checkout-20261008.bundle   # expect 310f4a50…bcd0
# 1. the registered release worktree, before its owning checkout (deletes its ignored .venv, dist, site, caches)
git -C /Volumes/AIPEMedia1/code/profrodai/zeocreator worktree remove /Volumes/AIPEMedia1/code/profrodai/worktrees/zeocreator-principal-20260907
# 2. the two leaf symlinks: no trailing slash, no -r
rm ~/code/profrodai/worktrees/zeocreator-principal-20260907
rm ~/code/profrodai/zeocreator
# 3. the old checkout (this also removes the three stale registrations: C3 needs no separate prune or branch deletion)
rm -rf /Volumes/AIPEMedia1/code/profrodai/zeocreator
```

`/Volumes/AIPEMedia1/code/profrodai/worktrees/` and `~/code/profrodai/worktrees/` hold other projects' entries and are **not** targets.

**The unidentified fetch.** At 22:09:48 someone fetched `zeroemployeeorg/zeocreator main` into the old checkout. It shows only that the checkout was touched, not who did it or why. Nothing has used it since, by the re-check above.

## 5. Owed by the operator
1. **Approval of PR #15**, after its review.
2. **The retirement in 4.4.** Run it yourself, or allow this seat's session to do it.
3. **C7:** inspect the PyPI and TestPyPI publishers and record the result on #795.

## 6. Standing caution
**Do not create a repository named `profrodai/zeocreator`.** It would break the redirect that old clones, the `git+https://github.com/profrodai/zeocreator.git@<sha>` pins and record links depend on.
