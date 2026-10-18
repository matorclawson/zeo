# Re-pin runbook: one binary for four CI jobs (zero-employee main `e0892043`)

Run these in order, one command at a time, reading each readback before the next.
`e98daa881199cd113e1b79d6a6df5647c9c4e7a6cd7b31e2fce3d2eb864e698f` is the qualified binary's sha256 (ZEO-RT-SOW-04). `$PKG` is the package directory:

```
PKG=/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-04
BIN=/Users/rodbot/.local/share/zeo/bin/zeo-standing-main-e0892043-20260923/zeo-darwin-arm64
```

What changes in each plist, and nothing else (verified element by element):

- `ProgramArguments[0]` becomes `$BIN`;
- `KeepAlive` changes from `{SuccessfulExit: false}` to `true` (R-31a.1: any exit is restarted,
  with the existing `ThrottleInterval`);
- for the two org jobs only, the log paths move to `~/Library/Logs/zeo/<job>/` (R-27e).

The org plists are also installed into `~/Library/LaunchAgents/`, so they now start at login after
a reboot. Until now they were loaded from files elsewhere and did not.

The four jobs:

- `org.zeroemployee.zeo.ci.controller.org.20260920` (org controller)
- `org.zeroemployee.zeo.ci.worker.org.20260920.v3` (org worker)
- `org.zeroemployee.zeo.ci.server.ducktyper.20260919` (DuckTyper server)
- `org.zeroemployee.zeo.ci.worker.ducktyper.20260919` (DuckTyper worker)

## 0. Preconditions (read only)

1. Package integrity:
   `cd "$PKG" && shasum -a 256 -c SHA256SUMS`
   → every line `OK`.
2. No gate is executing on either venue. A worker stopped mid-job keeps its claim, and then needs
   reconciliation. Check for zero running containers in each guest:
   ```
   LIMA_HOME=/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima limactl shell colima-wp-linux-org -- docker ps -q | wc -l
   LIMA_HOME=/Volumes/ZeoCI20260914/runtime-ci/colima/_lima limactl shell colima-wp-linux-canary -- docker ps -q | wc -l
   ```
   → `0` from both. If either is non-zero, wait and repeat.
3. The current programs are the ones the rollback expects:
   `shasum -a 256 /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64 /Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/qualified-ci-integration/zeo-darwin-arm64 /Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/qualified-worker-unit/zeo-darwin-arm64`
   → `54800dd4…`, `c1894690…`, `d54127ea…` (the full values are in SOW-04's rollback table).

## 1. Install the binary and log directories

```
mkdir -p -m 0700 /Users/rodbot/.local/share/zeo/bin/zeo-standing-main-e0892043-20260923
cp -c "$PKG/zeo-darwin-arm64" "$BIN"
chmod 0700 "$BIN"
shasum -a 256 "$BIN"
```
→ `e98daa881199cd113e1b79d6a6df5647c9c4e7a6cd7b31e2fce3d2eb864e698f`

```
mkdir -p -m 0700 /Users/rodbot/Library/Logs/zeo/ci-controller-org-20260920 /Users/rodbot/Library/Logs/zeo/ci-worker-org-20260920-v3
```

## 2. Keep rollback copies of DuckTyper's current plists

The org plists are loaded from files that stay where they are, so they need no copy.

```
mkdir -p -m 0700 "$PKG/rollback-live"
cp -p ~/Library/LaunchAgents/org.zeroemployee.zeo.ci.server.ducktyper.20260919.plist ~/Library/LaunchAgents/org.zeroemployee.zeo.ci.worker.ducktyper.20260919.plist "$PKG/rollback-live/"
shasum -a 256 "$PKG/rollback-live/"*.plist
```
→ `9a61f7a5…` (server) and `b7902872…` (worker).

## 3. Org: stop the controller, then the worker; start the worker, then the controller

Stopping the controller first means nothing new is dispatched while the worker restarts.

```
launchctl bootout gui/501/org.zeroemployee.zeo.ci.controller.org.20260920
launchctl print gui/501/org.zeroemployee.zeo.ci.controller.org.20260920 2>&1 | head -1
```
→ `Could not find service …`

```
launchctl bootout gui/501/org.zeroemployee.zeo.ci.worker.org.20260920.v3
launchctl print gui/501/org.zeroemployee.zeo.ci.worker.org.20260920.v3 2>&1 | head -1
ls -t ~/.local/share/zeo/org-runtime-worker-20260920/local-ci/workers/org-runtime-worker-20260920-v3/observations | head -1
```
→ `Could not find service …`, and the newest observation is `…-STOPPED.json`. If it is
`…-BLOCKED.json`, stop here and hand ZEO-RT the file's reason. Do not continue.

```
cp "$PKG/plists/org.zeroemployee.zeo.ci.worker.org.20260920.v3.plist" ~/Library/LaunchAgents/
launchctl bootstrap gui/501 ~/Library/LaunchAgents/org.zeroemployee.zeo.ci.worker.org.20260920.v3.plist
launchctl print gui/501/org.zeroemployee.zeo.ci.worker.org.20260920.v3 | grep -E '^\s+(state|pid|program) ='
```
→ `state = running` and `program = $BIN`. Within about a minute, the worker's log shows its
startup phases ending in `phase=worker.enable outcome=ok`:
`grep 'phase=worker.' /Users/rodbot/Library/Logs/zeo/ci-worker-org-20260920-v3/worker.stdout | tail -3`

```
cp "$PKG/plists/org.zeroemployee.zeo.ci.controller.org.20260920.plist" ~/Library/LaunchAgents/
launchctl bootstrap gui/501 ~/Library/LaunchAgents/org.zeroemployee.zeo.ci.controller.org.20260920.plist
launchctl print gui/501/org.zeroemployee.zeo.ci.controller.org.20260920 | grep -E '^\s+(state|pid|program) ='
```
→ `state = running`, `program = $BIN`. After about 60 s:
`grep 'phase=cycle' /Users/rodbot/Library/Logs/zeo/ci-controller-org-20260920/controller.stdout | tail -1`
→ a line with `outcome=ok`.

## 4. DuckTyper: the same order

```
launchctl bootout gui/501/org.zeroemployee.zeo.ci.server.ducktyper.20260919
launchctl bootout gui/501/org.zeroemployee.zeo.ci.worker.ducktyper.20260919
ls -t ~/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/ducktyper-worker-20260919-v2/observations | head -1
```
→ the newest observation is `…-STOPPED.json` (if `BLOCKED`, stop and hand ZEO-RT the reason).

```
cp "$PKG/plists/org.zeroemployee.zeo.ci.worker.ducktyper.20260919.plist" "$PKG/plists/org.zeroemployee.zeo.ci.server.ducktyper.20260919.plist" ~/Library/LaunchAgents/
launchctl bootstrap gui/501 ~/Library/LaunchAgents/org.zeroemployee.zeo.ci.worker.ducktyper.20260919.plist
launchctl print gui/501/org.zeroemployee.zeo.ci.worker.ducktyper.20260919 | grep -E '^\s+(state|pid|program) ='
launchctl bootstrap gui/501 ~/Library/LaunchAgents/org.zeroemployee.zeo.ci.server.ducktyper.20260919.plist
launchctl print gui/501/org.zeroemployee.zeo.ci.server.ducktyper.20260919 | grep -E '^\s+(state|pid|program) ='
```
→ both `state = running`, `program = $BIN`. DuckTyper's logs stay at
`/Users/rodbot/Library/Logs/zeo/ducktyper-ci-migration-20260919/`.

## 5. Tell ZEO-RT

Reply "re-pin done". ZEO-RT then observes the live acceptance checks (SOW-04 §Acceptance) and
files them.

## Rollback (any job, any time)

```
launchctl bootout gui/501/<label>
```
Then bootstrap the old plist, by its sha256:

| job | bootstrap this plist | sha256 |
|---|---|---|
| org controller | `/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller.plist` | `123bac25…` |
| org worker v3 | `/Users/rodbot/.local/share/zeo-independent/pr131-reconcile-20260921/worker-priority-fix/worker.plist` | `7ff73bfe…` |
| DuckTyper server | `"$PKG/rollback-live/org.zeroemployee.zeo.ci.server.ducktyper.20260919.plist"` (copy it back to `~/Library/LaunchAgents/` first) | `9a61f7a5…` |
| DuckTyper worker | `"$PKG/rollback-live/org.zeroemployee.zeo.ci.worker.ducktyper.20260919.plist"` (copy it back first) | `b7902872…` |

For the org jobs, also remove the new plist from `~/Library/LaunchAgents/` so a login does not
load it: `rm ~/Library/LaunchAgents/<label>.plist`. Old binaries are untouched by this re-pin, so
rollback needs no binary copy. The same order applies: controller or server out first, worker
back first.
