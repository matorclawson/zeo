---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-22T2015Z-ZEO-RT-STEPS-05-cold-archive.md"
source_sha256: 1e249d23960306d91e36f1f90d97e2e03c67eb6becc115bd1240ebd747d1d334
source_bytes: 4582
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-05 — cold archive to ZeoWork, R-26a method

**Block:** `ZEO-RT-STEPS-05` · **Written:** 2026-09-22T20:15Z · **Status:** copies verified; **source removal blocked** · **Rules:** R-26, R-26a, R-25 deny list

## The blocker: copies succeed, sources cannot be removed

R-26a's method is copy, verify count and bytes, then remove the source. **The removal step is
refused**: `rm -rf` is on R-25's deny list, and every archived root is a directory tree. So
each item below is copied and byte-verified but still occupies its original space. **No space
has been reclaimed by this stream.**

Two ways forward, operator's choice:
1. The operator removes the verified sources (list and exact byte counts below).
2. R-25's deny list gains a narrow exception, e.g. `rm -rf` limited to paths under
   `/Volumes/ZeoWork/archive/` having a verified twin, or a reviewed Go tool that refuses
   unless it has just verified a matching copy. The second is the safer shape and matches how
   `branch-archive` was built for R-24.

## Archived and verified (ditto, exact file count and byte match)

| source | files | bytes | destination |
|---|---|---|---|
| `~/.local/share/zeo/principal-succession-20260915-v1` | 550 | 399,439,116 | `/Volumes/ZeoWork/archive/.local/share/zeo/principal-succession-20260915-v1` |
| `~/.local/share/zeo/staffing-execution-20260911` | 20,828 | 520,018,231 | `…/archive/.local/share/zeo/staffing-execution-20260911` |
| `~/.local/share/zeo-console-repairs` | 21,117 | 425,214,617 | `…/archive/.local/share/zeo-console-repairs` |
| `/private/tmp/zeo-*` (24 items) | 24 | 156,927,403 | `/Volumes/ZeoWork/archive/private-tmp/` |
| `~/.local/share/zeo/runtime-operating-20260909` | in progress | ~13 GB | `…/archive/.local/share/zeo/runtime-operating-20260909` |

Total once the last completes: about 14.5 GB reclaimable on removal.

## Coldness checks (R-26a definition)

`principal-succession-20260915-v1` and `staffing-execution-20260911`: `lsof +D` zero.

Two roots had open handles, **none of them a zeo process**, so they were copied anyway and the
holders reported rather than killed:

- `zeo-console-repairs`: held only by `tccd` (macOS privacy daemon, pid 89230) with a read
  handle on one `zeo-darwin-arm64` binary.
- `runtime-operating-20260909`: held by `rg --files` (pid 89114) and an interactive
  `/bin/zsh -i` (pid 9822) sitting in `workspaces/principal-profrod-site-claude-opus-org`.

**Worth a decision:** that `rg --files` has been walking `~/.local/share/zeo` for
**6 days 21 hours**. It is a stuck search, it keeps the whole tree warm in the page cache, and
it will keep re-reading anything left in place. The `zsh -i` is an idle shell left in a
workspace that is about to be archived; removing that directory under a live shell is avoidable
by closing it first.

## Method correction to R-26a: `ditto` vs sparse files, resolved

STEPS-04 reported that `ditto` inflates sparse VM images (25 GB source becoming 80 GB) and
concluded the VMs could not fit. **Partly wrong, and corrected here:**

- `ditto` does inflate: it writes every hole as real zeros.
- `rsync` is not a fix on this host. macOS ships **openrsync**, which rejects
  `--info=progress2` (it printed usage and copied nothing) and silently produced no output
  file at all on the 80 GB image. An `echo exit=$?` after a pipe captured `tail`'s status, not
  rsync's, which made a total failure look like success. Both traps are now avoided.
- **`cp -c` is the correct tool.** It completed the 80 GB image to ZeoWork at **28 GB
  allocated, 80,000,000,000 bytes apparent**, matching the source exactly. Sparseness preserved.

So `cp -c` for sparse images, `ditto` for ordinary trees (it preserves APFS metadata and
resource forks), and never openrsync for large files on this host.

## Free space

| moment | `/System/Volumes/Data` |
|---|---|
| block start, before operator stops | 2.0 GiB free, 100% |
| after operator stopped 8 daemons and archived `~/.codex` | **12 GiB free, 98%** |
| after this block's copies | unchanged; nothing removed yet |

Target is 70% or lower. That needs the source removals above plus the `native-worker` VMs,
which are the only items large enough to move the figure materially.

## Not touched, as instructed

`woodpecker-retirement-20260914-v1` (holds the live Woodpecker token),
`zero-employee-ci-gate-20260919` (controller), `org-runtime-worker-20260920` (worker),
anything DuckTyper (R-9), `~/Library/Application Support/Zero Employee*` (three app daemons
still running), and `native-worker-20260909-v1` (its tart VM is still up).
