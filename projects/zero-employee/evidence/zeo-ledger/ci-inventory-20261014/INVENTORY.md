# CI inventory for the repositories zeo-ledger owns (2026-10-14)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** FINDING, read-only; nothing was deleted or changed · **Author:** zeo-ledger · **For:** the Architect's request `msg-architect-20261014T161140Z-0e9112` (the operator's request for a unified CI strategy)

Read from the gold default branch (`main`), not from a fork, through the approved wrapper's read route and a local clone of the org repository's `main` at `e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa`. Where a fact was not read, it says so.

zeo-ledger owns two repositories: the org records repository and the merger. The messenger and recorder repositories have their own seats and are not reported here.

## 1. `rodriveracom/org-zeroemployeeorg` (private, default branch `main`)

**Workflows (`.github/workflows`):** none on `main`. The GitHub Actions API still lists one registered workflow, `zeo` at `.github/workflows/zeo.yml`, state `active`; the file was removed from the tree by commit `155786454` ("Remove the GitHub Actions workflows"). I did not read why the registration persists. No triggers, runner or minutes can be given: nothing runs from `main`.

**Required checks (from the base branch's rules):** `main` has rules `deletion`, `non_fast_forward`, `pull_request` and `required_status_checks` with one context, `ci/zeo/org`. I did not trace what posts `ci/zeo/org`. The launchd labels `org.zeroemployee.zeo.ci.controller.org.20260920` and `org.zeroemployee.zeo.ci.worker.org.20260920.v3` are loaded under the shared `rodbot` user on the Mac mini and are the likely source; they belong to zeo-rt's CI, and I did not read them.

**Legacy CI present:**
- `.woodpecker/`: 8 files. `owned-corpus-canary-v1.yml`, `owned-corpus-governance-v1.yml`, `-v2`, `-v3`, `-v4`, `-v6`, `-v7`, and `fixtures/owned-corpus-failure-v1.yml`. v1 to v4, the canary and the failure fixture trigger on `push` to `principal/runtime-woodpecker-20260914`; v6 and v7 trigger on `pull_request` and `push` to `main` and on `manual`. All eight run in Woodpecker containers (a `docker.io/woodpeckerci/plugin-git@sha256:…` image, and in v7 a second step on a local image digest; the older files also set `labels: platform: linux/arm64`; I did not read every label of v6 and v7). v7 names a pool `zeo-org-20260920` and, in a command, a path under `/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/…/server-token` (a path only; I read no file there).
- Colima: no executable file outside `projects/` and `ruling/` mentions it; 51 tracked files outside `projects/` mention Colima, and they are historical rulings (for example `ruling/RULING-429`, `-431`, `-439`) and review text, not scripts.
- `ci/` folders: none. Makefile targets that call Woodpecker or Colima: none found (the Makefile's `verify` chain runs the qualified Go binary, `ZEO`, with explicit environment).
- `.github/ci-toolchain/`: two `provenance-v1.json` files and one binary Python wheel, `zero_employee-0.12.0-py3-none-any.whl`; and `.github/zeo-ci-known-debt-ruling366.txt`. These are toolchain pins from the earlier CI, not workflows.

**Local hooks:** `.githooks/pre-push` (45 lines; its own header says "Proposed fixed entrypoint data. Not selected or installed"). It checks the invoking identity and home, then runs an installed wrapper `pre-push-batch-v7.sh` from a private pinned directory under `~/.local/share/zeo/org-governance-hook-v1`. In zeo-ledger's worktree `core.hooksPath` is set to `.githooks`; no Makefile target sets it. No `.pre-commit-config.yaml` and no husky. zeo-ledger pushes through the GitHub API, never `git push`, so the hook does not run for these pushes; I do not know its duration.

**`make verify`:** the chain of gates in the Makefile, run by zeo-ledger's gate runner `run-gate-v8.sh` as `gmake verify` on a clean checkout at the exact head with go1.27.0: **68 s**, exit 0, measured on 2026-10-13 and 2026-10-14 (two integration runs, heads `16a78ad8` and `83c7f5b1`).

**Scheduled work for this repository:** none of zeo-ledger's own. The CI controller and worker above are zeo-rt's. launchd labels also visible to the `rodbot` user, none of them zeo-ledger's: `ac.zeo.messenger.zmsgd`, `ac.zeo.messenger.backup`, `org.zeroemployee.zeo.operating` (last exit status 78).

## 2. `rodriveracom/zeomerger` (private, default branch `main`)

**Workflows:** none (no `.github` directory; the Actions API lists no workflow).
**Required checks:** none. The rules on `main` are `deletion`, `non_fast_forward` and `pull_request`, with no `required_status_checks`. A branch-protection read returned 404 (not configured, or not readable with this principal). Consequence worth the strategy's attention: the merger refuses any PR to a base with no required status checks ("only the operator merges here"), so it would never merge its own repository's PRs; it also refuses its own repository by name.
**Legacy CI:** none (no `.woodpecker`, Colima, Docker, `ci/`).
**Local hooks:** none in the tree; `core.hooksPath` is not set in zeo-ledger's worktree.
**`make verify`:** `gofmt -l`, `go vet ./...`, and `go test -count=1 -race ./...`; 14 s on matormini, measured once on 2026-10-14 at the installed base `b7b50d58` (14.0 s total); not timed on later runs.
**Scheduled work:** the merger itself runs under launchd as the role account, at a 120 s interval per zeo-rt's installation record; zeo-ledger did not read the job.

## What was not done

Nothing was deleted, changed or opened. The two numbers that are measurements are the 68 s and the 14 s; every other duration is unknown.
