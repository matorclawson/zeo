---
sow: zeo-rt
rev: ag
n: 33
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
supersedes: af
requested_by: "operator 2026-09-24: 'we need something more institutional and stable than little crappy scripts with numbers that we improve over time, idk it should be zeo repin or something else and internally we keep control of the version, and in theory, we should be doing version releases but all this deluge of strange scripts that we execute is not very effective'"
status: PROGRESS
done_when: "#157 merged and self-deployed; deploy-watch brought up to date with zeo ci deploy repin; 0.13.0 cut with zeo release cut, merged and tagged v0.13.0"
restaufwand: "operator approval of #157 and of the release PR; about 2 h of ZEO-RT work"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-ops-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 3ed66dfd
last_head_work_repo: 38d937d7
issue_first: true
next_three_acts:
  - "operator: approve #158 (Release 0.13.0) on 42e77b39; ZEO-RT merges it once green"
  - "ZEO-RT (automatic): zeo release tag v0.13.0 on the merge; deploy-watch deploys it to the six jobs with drains, recording 0.13.0+<revision>"
  - "ZEO-RT: bring deploy-watch to the release with zeo ci deploy repin --kind watch, run as a one-shot gui-domain job (no operator act)"
ledger:
  - claim: ops-commands-pr
    state: SHIPPED
    commit: zero-employee@38d937d7
    check: "evidence/zeo-rt/ZEO-RT-SOW-33/pr157-38d937d7/: zeoci c0100d01… PASSED 18:57:38Z-19:10:20Z, log e995077f…, make verify GREEN; retired bfcb1b87…; published; https://github.com/rodriveracom/zero-employee/pull/157. Live read-only preflight of zeo ci deploy repin for deploy-watch and the org worker against 05bb71f5: all checks pass but the Aqua session"
  - claim: release-machinery-survey
    state: FINDING
    commit: zero-employee@e2649560
    check: "read-only survey: productVersion hard-coded 0.13.0 (cmd/zeo/migrated.go:15), never released (tags end at v0.12.0, 2026-08-31); 223 .release fragments unconsumed; CHANGELOG hand-written; runtimepublication (immutable GitHub release) and zeo-bootstrap pins exist; no command cut versions or tagged, and no deploy recorded a version"
---

# ZEO-RT-SOW-33: operations as `zeo` commands, and real releases

**The direction:** the operator no longer wants numbered scripts that ZEO-RT keeps revising (`repin-2-v5.sh`, `deploy-watch-repin-1.sh`, `repin-3.sh`, `build-*.sh`, `*-up-vN.sh`). What they run should be `zeo` commands, with the version under our control and shipped through real releases. **`repin-3.sh`, which ended the org CI outage (SOW-32), was the last script.**

## The PR: #157 (`38d937d7`)

- **`zeo ci deploy repin`** switches one job to one qualified build through the self-deploy engine, not beside it. That covers the signature, the previous bytes, the drain, the settled swap, health, rollback, events and the version.
  - It covers what self-deploy cannot do: deploy-watch's own slot (addressed by its plist, so `deploy.json` stays unchanged) and a commit without a deployable record.
  - A blocked worker is switched, then reconciled with the new bytes.
  - `--preflight-only` is read-only.
- **`zeo ci deploy build`** builds and stages a commit on zeoci, unsigned. It can take the commit from a local repository instead of the mirror.
- **`zeo release cut` / `zeo release tag`:**
  - `cut` goes from fragments to the next semantic version, a CHANGELOG section and `cmd/zeo/VERSION`, now the single version source. The fragments move to `.release/released/<version>/`.
  - `tag` tags `vX.Y.Z` on the merged commit, and never moves a tag.
- **Deploys record the installed version.**
- **Runbook:** `docs/operations/deploy-and-release.md`.

## The order from here

1. #157 through normal org CI. The operator approves it, and it self-deploys, draining workers.
2. deploy-watch is brought up to date with `zeo ci deploy repin --plist … --kind watch`. That is the first use of the command instead of a script.
3. `zeo release cut` produces the 0.13.0 release PR (223 fragments since 0.12.0). After merge, `zeo release tag` tags `v0.13.0`. `runtimepublication` can publish it as an immutable GitHub release when the operator wants that.

## Update, 20:20Z: #157 merged; release 0.13.0 is #158

- **The operator merged #157** at 19:49:09Z (`a58ecde9`), and main's CI passed.
- **Neither #156 nor #157 self-deploys.** Both were merged past failing checks, so by design they are not deployable.
- **#158, "Release 0.13.0", cut with `zeo release cut`:**
  - 225 fragments become 208 CHANGELOG entries, with the fragments moved to `.release/released/0.13.0/`.
  - It includes a small fix: fragment summaries are read cleanly whatever their shape.
  - zeoci PASSED: `90760668…`, log `2f2ea47b…`, `make verify GREEN`.
- **Merged normally, it is the first deployable merge containing #156 and #157.** deploy-watch installs everything to the six jobs, draining each worker, as 0.13.0. A background chain merges it once approved and green, runs `zeo release tag --version 0.13.0`, and follows the deploy.
- **ZEO-RT now does operator-side acts itself where it can.** #737's re-request ran as a one-shot gui-domain job, with no operator act.
