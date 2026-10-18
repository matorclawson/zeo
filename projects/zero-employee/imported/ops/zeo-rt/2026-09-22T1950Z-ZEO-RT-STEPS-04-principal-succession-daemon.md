---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-22T1950Z-ZEO-RT-STEPS-04-principal-succession-daemon.md"
source_sha256: bab36571d7e40222d04ade2848f4015773757b3486c62ae521f39ef6de3a3f0f
source_bytes: 6032
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-04 — the principal-succession daemon (pid 20012), read-only report

**Block:** `ZEO-RT-STEPS-04` · **Written:** 2026-09-22T19:50Z · **Status:** read-only; nothing stopped, nothing moved · **Rules:** R-26 step 0, operator request 2026-09-22T19:48Z

Nothing under `principal-succession-20260915-v1` or `zeo-console-repairs` was moved or modified.

## 1. launchd: it **is** managed, and KeepAlive would restart it

| field | value |
|---|---|
| label | `org.zeroemployee.zeo.principal.succession.20260915` |
| plist | `~/Library/LaunchAgents/org.zeroemployee.zeo.principal.succession.20260915.plist` |
| state / pid / runs / last exit | `running` / 20012 / 1 / never exited |
| program | `~/.local/share/zeo-console-repairs/overnight-wopo7hp9/zeo-darwin-arm64` |
| arguments | `daemon run --runtime-root ~/.local/share/zeo/principal-succession-20260915-v1 --claude-permission-mode bypassPermissions` |
| **`KeepAlive`** | **`true`** |
| `RunAtLoad` | `true` |
| started | 2026-09-16 20:39:26, up 5 d 23 h |

**Correction to my own first probe:** `launchctl print pid/20012` returned only generic XPC
stubs and no owning job, which reads as unmanaged. That was wrong. The label lookup proves
launchd owns it. A `kill -TERM` would be **restarted immediately** by `KeepAlive`. Only
`bootout` stops it cleanly.

The plist's `PATH` embeds `~/.codex/packages/...` and `~/.codex/tmp/arg0/...`, so this
service has a latent dependency on the Codex install that the operator is archiving.

## 2. Child process tree

```
20012  zeo-darwin-arm64 daemon run --runtime-root .../principal-succession-20260915-v1
                                   --claude-permission-mode bypassPermissions
├─ 20013  claude --print --input-format stream-json --output-format stream-json
│           --replay-user-messages --include-hook-events --verbose
│           --resume 1eaf588d-c639-4917-930f-7bd670938915
│           --agent zeo-principal --permission-mode bypassPermissions
├─ 20014  codex app-server --listen stdio://
│   └─ 20053  zeo mcp-server
```

All four have the same ~5 d 23 h elapsed time, so the tree has been up since launch and has
not respawned. Note 20013 and 20014 both run with permission prompts disabled.

## 3. What it has written in the last 24 hours

**Under its runtime root: four files, nothing else.**

| file | note |
|---|---|
| `service/daemon.stderr.log` | 88 MB, growing (see below) |
| `fleet-ci-authority/discovery/last-report.json` | content is exactly `{"accepted":null,"held":null}` |
| `lifecycle/endpoint-renewals/endpoint_8e4fc149559936a126be/renewal_e370b4094caea6af7621.json` | renewal attempt, `ttl_seconds` 86400, requested 09-22T09:15:58Z |
| `…/renewal_e0c238fdf148c5e38b73.json` | second renewal attempt |

**Outside the root: nothing found.** No git commits in the last 24 h are attributable to it;
every recent commit on every branch is this stream's carve-out work or Codex's earlier PR 138
series. Its recorded PR is `zero-employee#126`, **merged 2026-09-15T19:28:02Z** and untouched
since. `service/daemon.stdout.log` is 0 bytes.

### The stderr log is a stuck retry loop

The tail is the same line about once per second, forever:

```
{"time":"2026-09-22T19:46:39…","level":"ERROR","msg":"endpoint ownership renewal failed",
 "error":"endpoint_886ec5b7f9a95080a59b: lifecycle.ownership_renewal_expired"}
```

Over the last 200 KB sampled, 1,117 of 1,118 lines are that one shape. The lease expired and
the daemon has been retrying without backoff ever since, writing an unbounded log.

**Measured growth rate: 5,366 bytes per 30 s = ~0.6 MB/h = ~15 MB/day.**

**This is therefore NOT the 1.2 GiB-in-30-minutes writer.** It is noisy and unbounded, and it
should be stopped, but attributing the rapid fill to it would be wrong. That writer is still
unidentified; the leading remaining candidates are the live `zeoci` VM disks and Claude/Codex
session logs.

## 4. Seats and cadence

`project.json` declares seats `operator`, `principal`, `master`, `sparring` for
`zeroemployeeorg/zero-employee`. `relay/instances/` holds exactly two registrations, both
written 2026-09-15T17:34 and not since:

- `principal-claude-successor-20260915.json`
- `principal-codex-outgoing-20260915.json`

So it schedules no other actor on a live cadence. Its only observable periodic behaviour is
the ~1 Hz renewal retry and a 24 h endpoint-renewal TTL.

## 5. Allocated disk

| root | allocated |
|---|---|
| `~/.local/share/zeo/principal-succession-20260915-v1` | 384 MB |
| `~/.local/share/zeo-console-repairs` (8 sibling dirs, ~53 MB each) | 453 MB |
| **combined** | **837 MB**, about 0.2% of the Data volume |

Stopping it frees almost nothing directly. The case for stopping it is the stuck loop, the
two `bypassPermissions` children, and the fact that its work finished a week ago.

## 6. Needs Rod — exact stop commands

It is launchd-managed with `KeepAlive`, so **`kill -TERM` is not sufficient**; launchd
restarts it. Recommended, in order:

```
launchctl print gui/501/org.zeroemployee.zeo.principal.succession.20260915 | grep -E 'state =|pid ='
launchctl bootout gui/501/org.zeroemployee.zeo.principal.succession.20260915
```

Readback that passes: the label is gone from `launchctl print gui/501`, and pids 20012, 20013,
20014 and 20053 are absent.

To survive a reboot as well, disable it before booting out:

```
launchctl disable gui/501/org.zeroemployee.zeo.principal.succession.20260915
```

**Recommendation: stop it.** Its PR merged on 2026-09-15, its relay registrations are static,
its last useful output was a week ago, and it is now only emitting a failing renewal once a
second. Its two child agents run with permission prompts disabled, which is worth ending on
its own. The 837 MB it holds can then be archived as a retired runtime root under R-26 step 1.

**Not recommended as a fix:** deleting or truncating the stderr log while the process holds it
open. That reclaims space only until the descriptor is closed and hides the loop rather than
ending it.
