ZEO-RT-SOW-33. **The operator's direction:** "we need something more institutional and stable than little crappy scripts with numbers that we improve over time … zeo repin or something else and internally we keep control of the version … we should be doing version releases". This PR makes those operations `zeo` commands. `repin-3.sh` was the last script.

**`zeo ci deploy repin --config … --commit SHA (--job LABEL | --plist PATH --kind watch) [--source REPO] [--preflight-only]`** switches one job to one qualified build **through the self-deploy engine**: signature check, previous bytes kept, drain, the settled swap, health, rollback, and `repin.started/completed/failed` events carrying the version.
- **What it covers:** what self-deploy cannot do on its own. That is deploy-watch's own slot (addressed by its plist, so `deploy.json`, read strictly by the running deploy-watch, doesn't change) and a commit without a deployable record.
- **Blocked workers:** a blocked worker is switched, not drained (`HostDrain.SwitchBlocked`, repin only), then reconciled with the new bytes (`HostReconcile`, which reads `--runtime-root`/`--plan` from the plist and retries while the provider shows work active).
- **Health for deploy-watch:** its new `watch` kind is a clean `phase=deploy.watch` line since the switch.
- **Preflight (read-only):** an Aqua session, the signing identity, the plist and slot, that the job is running, and the staged build's binding to its signed log. Checked live on matormini from ZEO-RT's session for deploy-watch and the org worker against `05bb71f5`: everything passed except the Aqua session, as expected.
- **Failure counting:** a repin never counts toward the two-failure stop.

**`zeo ci deploy build --config … --commit SHA [--source REPO]`** builds and stages a commit on zeoci, proved against the signed log, without signing. `HostBuilder.Build` is now `Unsigned`, which reuses or builds, plus signing. `HostBuilder.Source` and `StageSourceFrom` take the commit from a local repository when the controller's mirror lacks it.

**`zeo release cut [--version X.Y.Z] [--date] [--dry-run]` and `zeo release tag --version X.Y.Z --commit SHA`:**
- `cut` computes the next semantic version from the unreleased `.release/` fragments, starting from the newest CHANGELOG version. Breaking moves the minor below 1.0 and the major after; minor or feature moves the minor; patch moves the patch; a release with only no-user-change fragments is refused.
- `cut` writes the CHANGELOG section under `[Unreleased]` and `cmd/zeo/VERSION`, and moves the fragments to `.release/released/<version>/`. `cmd/zeo/VERSION` is now the single version source, embedded by the binary; `-ldflags -X` still overrides it.
- A dry run on main gives 223 fragments since 0.12.0, so the next version is **0.13.0**, the version the binary already reports but which was never released.
- `tag` requires the commit to be on the remote's main and to carry that VERSION and CHANGELOG section, then pushes the annotated tag `vX.Y.Z`. It never moves a tag.

**Deploys record the installed version** (`version+revision`, from the binary's `version --json`) in `Result` and in `deploy.started`.

**Runbook:** `docs/operations/deploy-and-release.md`.

**Tests:**
- **repin:** one job switched, events and version recorded; a failed repin rolls back and counts nothing; a worker is reconciled after the swap, a controller is not.
- **Plist-derived watch job** and pass detection.
- **`HostReconcile`:** clears a blocked worker through a transient refusal; leaves a starting worker alone; stops on a real refusal and on its bound.
- **Release cut:** next-version rules; the CHANGELOG, VERSION and fragment move; the same version refused twice; the next cut starting from the new version.
- **Commands:** usage, job resolution, `release` dispatch, and the embedded version.

**Qualification.** An isolated zeoci run PASSED on this exact head `38d937d7` (base `05bb71f5`), 2026-09-24T18:57:38Z to 19:10:20Z:
- request `c0100d01c03fb90c02b0e318e7a624204e07613ab398184597b45a1a16afddbc`;
- plan `ci-review-38d937d7-v1` (`2959c98b…`);
- log `e995077f…`, `make verify GREEN`;
- selfdeploy and releasecut ×5 under race.

The branch was pushed through `zeo publish`, bound to receipt `bfcb1b87…`.

**After merge:** it self-deploys; deploy-watch drains each worker. deploy-watch itself is then brought up to date with `zeo ci deploy repin --plist … --kind watch` rather than a script. The 0.13.0 release PR follows, made by `zeo release cut`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
