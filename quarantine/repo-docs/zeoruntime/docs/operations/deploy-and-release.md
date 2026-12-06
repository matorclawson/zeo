# Deploy and release: the operator's commands

The only things an operator runs are released `zeo` commands. Numbered scripts
(`repin-2-v5.sh`, `deploy-watch-repin-1.sh`, `repin-3.sh`, `build-*.sh`,
`<stream>-up-vN.sh`) are retired (ZEO-RT-SOW-33, operator 2026-09-24).

## Normal path: self-deploy (nobody acts)

A PR approved on its exact head with a green `ci/zeo/runtime` is merged. The
org controller records the merge as deployable, and deploy-watch builds it on
zeoci, signs it, and switches the six jobs one at a time. Each job is gated on
health, and each worker is drained first. `touch <state>/FREEZE` stops it
(operator only).

## Manual path: a repin

For what self-deploy cannot do on its own:
- deploy-watch's own slot;
- a commit that has no deployable record, such as a merge the org CI could not
  qualify.

Run it in Terminal at matormini's screen, because signing needs the login
keychain:

```
zeo ci deploy repin --config ~/.local/share/zeo/self-deploy-20260923/deploy.json \
  --commit <sha> --job <label> [--preflight-only]
zeo ci deploy repin --config … --commit <sha> \
  --plist ~/Library/LaunchAgents/org.zeroemployee.zeo.ci.deploy.watch.20260923.plist --kind watch
```

**Preflight.** Nothing changes unless all of these pass: an Aqua session; the
signing identity listed; the plist runs the slot; the current slot verifies;
the job is running; the staged build is bound to its signed log.

**The repin itself** goes through the self-deploy engine: signature check, the
previous bytes kept, the worker drained, the swap waiting for launchd, health,
rollback, and `repin.*` events recording the version. A worker blocked on a
prior claim is switched, then reconciled with the new bytes; the reconcile
cancels a pipeline orphaned on its stopped agent. The command prints one JSON
result.

**Building ahead.** `zeo ci deploy build --config … --commit <sha> [--source
<repo>]` builds and stages a commit on zeoci without signing. A repin builds a
missing commit itself.

## Releases

1. `zeo release cut [--version X.Y.Z] [--dry-run]` turns the unreleased
   `.release/` fragments into the next version:
   - breaking moves the minor below 1.0, and the major after that;
   - minor moves the minor;
   - patch moves the patch.

   It writes the CHANGELOG section and `cmd/zeo/VERSION`, the version the
   binary reports, and moves the fragments to `.release/released/<version>/`.
   Open the result as a release PR.
2. After that PR merges and gold's merge is back in the fork,
   `zeo release tag --version X.Y.Z --commit <merge sha> --fork <fork remote>`
   tags `vX.Y.Z` **on the fork** (R-36l). No automated identity tags gold:
   `--gold` (default `origin`) is only fetched, to check the commit is on
   gold's main. The commit must also be on the fork's main and carry that
   VERSION and CHANGELOG section. A tag is never moved. The old `--remote`
   flag, which pushed to gold, is refused.
3. Every deploy and repin records the installed binary's version
   (`version+revision`).
