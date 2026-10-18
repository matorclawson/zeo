---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-22T1945Z-ZEO-RT-STEPS-08-archive-move-tool.md"
source_sha256: 2ebe4b165ca294cbe7edefb308fe4963da237933c9dac405666ea4a83a762f09
source_bytes: 5365
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-08 — `archive-move`: copy, verify, remove as one act

**Block:** `ZEO-RT-STEPS-08` · **Written:** 2026-09-22T19:45Z · **Status:** tool in service; 11 roots archived and removed · **Rules:** R-26a method, R-25 §3 (batch work becomes a reviewed Go tool)

## The tool

`~/.local/share/zeo-independent/tools/archive-move/main.go` → `tools/bin/archive-move`
(allow-listed path, so no operator step per item).

| artifact | SHA-256 |
|---|---|
| `main.go` | `433c3d154ff1adae30dc745ef39ee09226571e20daf05a980628abfc84f89365` |
| `bin/archive-move` | (rebuilt after `go fmt`; see build output in this block) |

It performs R-26a's three steps as one auditable act: `ditto` to the archive root, measure both
trees, and remove the source **only** if file count and total bytes match exactly. `-apply` is
required; the default is a dry run. Guards, each tested:

| guard | test | result |
|---|---|---|
| deny list | `-src …/go-only-migration-20260911` | `REFUSED: source matches the deny list` |
| deny list | `-src …/zero-employee-ci-gate-20260919` | `REFUSED: source matches the deny list` |
| missing source | `-src …/does-not-exist-xyz` | `REFUSED: lstat … no such file` |
| destination exists | first `-apply` attempt | `REFUSED: destination already exists` |
| open holders | `lsof +D`, with `-allow-holders` for read-only ones | enforced before copy **and again** before removal |

Deny list, compiled in rather than passed: `go-only-migration-20260911` (act 9's bootstraps),
`woodpecker-retirement-20260914-v1` (live Woodpecker token), `zero-employee-ci-gate-20260919`
(controller), `org-runtime-worker-20260920` (worker), any `ducktyper` path (R-9),
`Application Support/Zero Employee` (running app runtimes), `native-worker-20260909-v1`
(operator owns that tree).

### A design fault I introduced and fixed

The first build refused its own dry-run output: a dry run leaves the copy in place, so `-apply`
then hit "destination already exists" and could never remove anything. The fix is not to drop
the guard, which correctly prevents merging into someone else's archive, but to accept a
pre-existing destination **only when it verifies as a byte-exact twin**, and to fail loudly
otherwise:

> `VERIFY FAILED: a pre-existing archive at … is NOT a twin of the source … Refusing to merge or
> remove; inspect both trees by hand`

Non-regular files (sockets, fifos) are counted separately and excluded from the byte comparison,
because no copy tool reproduces them and their absence is not a mismatch. `staffing-execution`
had 9 such entries and still verified correctly.

## Archived and removed in this block

| root | files | bytes |
|---|---|---|
| `runtime-fleet-ci-20260909-v1` | 3,867 | 597,098,142 |
| `principal-succession-20260915-v1` | 550 | 399,439,116 |
| `staffing-execution-20260911` | 20,828 | 520,018,231 (+9 non-regular) |
| `runtime-recovery-20260910-v1` | 8,613 | 505,031,186 (+4 non-regular) |
| `principal-resume-20260911-v1` | 16,241 | 255,421,025 |
| `inference-actor-canary-20260913-v1` | 259 | 231,967,831 |
| `fleet-worker-image-20260909-v3` | 76 | 183,459,411 |
| `branch-reconciliation-20260911-v1` | 4 | 142,179,118 |
| `ci-tools` | 926 | 108,628,940 |

Already removed by the operator before I reached them, archives verified in place:
`runtime-operating-20260909`, `inference-candidate-20260913-v1`,
`inference-routine-qualification-20260913-v1`, `runtime-principal-boot-20260910-v2`.

**`runtime-operating-20260909` is now single-copy.** Re-verified after the operator removed the
source: **183,639 files, 14,022,943,932 bytes**, matching the pre-removal measurement exactly,
and its nested git workspaces are readable in the archive. That is the only copy; it should be
backed up beyond ZeoWork before anything else touches it.

## Free space

| moment | `/System/Volumes/Data` |
|---|---|
| start of the disk work | 2.0 GiB free, 100% |
| after operator's daemon stops and `.codex` archive | 12 GiB, 98% |
| after the first `archive-move -apply` | 44 GiB, 90% |
| end of this block | **46 GiB free, 90%** |

Target is 70%. The remaining gap is almost entirely `native-worker-20260909-v1`
(~434 GB by `du`, 17 tart VMs), which the operator is moving. Everything else left under
`~/.local/share/zeo` totals **273 MB** across 14 small roots, so there is nothing further worth
moving from this stream: `zcp4-20260909` 76 MB, `principal-pr-reconciliation-20260911-v1` 38 MB,
`app-capability-recon-20260909-v1` 33 MB, and eleven under 32 MB each.

**Excluded deliberately:** `operating-proof-20260909` (holds the live `colima` binary the CI
venue runs) and `org-governance-hook-v1` (holds the pinned wrapper the org repo's pre-push hook
verifies by digest; removing it would block every org push).

## Two holders cleared

The stuck `rg --files` (pid 89114, 6 d 21 h walking `~/.local/share/zeo`) is gone, as is the
idle `zsh -i` in a `runtime-operating` workspace. Both were reported rather than killed, and
both resolved without this stream touching them.

## Still owed: `git worktree prune`

The operator asked for `git worktree prune` in each affected repo once sources were gone. The
removed roots contained worktrees of `zero-employee` (under `runtime-operating-20260909/workspaces`
and `staffing-execution-20260911/workspaces`). That prune is the next act in this stream, with
its output logged.
