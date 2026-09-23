Ruling R-31b: the runtime deploys itself. Operator decision: "automatic".

**Draft, stacked on #145** (`zeo ci supervise`, whose commit `98320a2e` is this branch's first). Review after #144 and #145. The live controllers still run the pre-R-21 binary, so only one PR is admitted at a time.

## Engine (`62f037ac`): `zeo ci deploy --config --commit --binary --sha256`

- **Versioned install.** The binary goes to `<bin_root>/zeo-<commit12>-<sha12>/zeo-darwin-arm64` (`O_EXCL`). Its digest is checked before and after the copy, and a path is never overwritten.
- **Jobs switch one at a time,** in the configured order (org worker, org controller, DuckTyper worker, DuckTyper server).
  - The next plist is derived from the live one by replacing `ProgramArguments[0]` only.
  - The written bytes are re-read and verified element by element against the live plist: same key set, every other key and argument equal. It is the check the manual re-pins used.
  - Then bootout, replace, bootstrap.
- **Health gate per job, within its window.** The job must run the new program, and its heartbeat must be fresh and come from that pid.
  - **Server:** not held, no hold file, and a full `phase=cycle` line after the switch.
  - **Worker:** not blocked, and at least two SSH tunnels that have lived 15 minutes (the PR 143 bug).
- **Automatic rollback.** The first unhealthy job is restored from its exact previous plist bytes and proven healthy again, and the deploy stops. Jobs already proven healthy keep the new binary.
- **Stop after two failed deploys of one commit,** with one `deploy_failed_twice` notification (R-31d). A single rollback is recorded, not notified. See the open question below.
- **Freeze.** A `FREEZE` file in the state root stops everything. It is operator-only (R-31e.7): the engine never creates or removes it.
- **Records.** Every install, switch, healthy job, rollback, failure and completion is an event in `events/<UTC date>.jsonl`. Each deploy keeps `deploys/<id>/previous/`, `next/` and `result.json`.
- **Plist codec.** A small pure-Go XML plist codec refuses `real`, `date`, `data` and duplicate keys, so a deploy never rewrites a value it does not model.
  - Cross-check on the four real re-pin 1 plists: derived and written by this code, then read back by `plutil`, each equals the original with only `ProgramArguments[0]` changed, and `plutil -lint` passes.

## Trigger (`854517bd`)

- **Controller marker.** A server-lifecycle policy with `self_deploy: true` (installed only by the operator; `omitempty`, so existing digests hold) records `server-ci/deployable/<commit>.json` plus a `deploy.candidate` event. It does so when the controller attests a **main** commit PASSED, and only if that commit merged exactly one PR that was:
  - approved **on its exact head** by a listed reviewer other than the author, with no later decisive review withdrawing it;
  - green on **this App's** `ci/zeo/runtime` on that head.
  - Why here: the controller already holds the App binding, so **the deploy job holds no provider credential**. The record is written once, and later cycles make no calls for it.
- **`zeo ci deploy watch --config`** runs as its own launchd job, outside the jobs it switches. Each pass:
  - takes the **newest** record only, so an older merge is never deployed after a newer one;
  - stages the commit in the pinned build plan's clean checkout, fetched **locally** from the controller's mirror (`refs/zeo/seen/<commit>`);
  - qualifies and builds it on zeoci, with a fresh request per attempt;
  - copies `bin/zeo-darwin-arm64` out of the guest through the plan's pinned colima (its pin is re-checked). The bytes must equal the sha256 the **signed build log** records (`Store.ExtractArtifact`);
  - retires the job and hands the binary to the engine.
- **Failure accounting.** A failed build counts toward the two-failure stop. A deployed commit is recorded and never rebuilt.

## What stays the operator's

This PR changes no policy, plist, ruleset or venue by itself. Enabling it is re-pin 2, the last manual one:
- the binary;
- the supervisor and deploy-watch launchd jobs and their configs;
- the org policy reinstalled with `self_deploy: true`;
- the build plan pinned by digest.

**Open for a ruling:** R-31b says "notify on rollback", but R-31d's list has only "two failed deploys of one commit". As built, every rollback is recorded, and the notification fires at the second failure.

## Tests

- `internal/selfdeploy`:
  - order and recording;
  - rollback and the two-failure stop, with the notification only at the second failure;
  - rollback on a failed bootstrap;
  - freeze and bad input, including a tampered install path;
  - config validation;
  - the plist codec and derivation (8 mutation cases);
  - etime and cycle-line parsing;
  - the watcher: newest only, once, the stop, freeze, a record under the wrong name;
  - `StageSource` against real git: unrecorded commit, dirty checkout, base = first parent.
  - Two mutations were checked by hand: raising the stop limit and skipping the rollback placement each fail the suite.
- `TestMarkServerDeployable`: 8 cases (not merged, older head, self-approval, unlisted reviewer, withdrawn approval, red check, another App's check), and a record written once.
- `TestLoggedArtifactDigest` and `TestExtractArtifactRefusesUnrecordedBytes`: prefixed and repeated lines, ambiguous digests, echoed text, failed run, path escape, a log altered after signing, mismatched bytes removed, no overwrite.
- On the host, the full `internal/selfdeploy`, `internal/localci`, `internal/delivery` and `cmd/zeo` pass, and `go vet ./...` is clean.

Qualification: isolated zeoci run PASSED on this exact head `854517bd`, 2026-09-23T12:24:58Z to 12:32:31Z. Request `0ec5c6e6cc010b3804145dddebbc0472f5ad56cefa92d0893b479ae7d7b21749`, plan `ci-review-854517bd-v1` (digest `dda8f085…`), base `e0892043`, log digest `36a646f1…`, retired receipt `sha256:1a9fff1cd9d7f32514ff5cb462657af79604387c22d22c7deace9ef170f91dea`. The run covered `internal/selfdeploy` ×5, the deployable and artifact tests ×5 under race, the supervise tests, race tests of ten packages, darwin/arm64 cross-compiles, and `make verify GREEN`. It was pushed through `zeo publish` bound to that receipt. (The engine commit alone, `62f037ac`, passed as request `5113c585…`, receipt `61acaec1…`.)

🤖 Generated with [Claude Code](https://claude.com/claude-code)
