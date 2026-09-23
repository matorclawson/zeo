---
sow: zeo-rt
rev: d
n: 4
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: c
requested_by: "operator directive 2026-09-23 (order of work item 3: one re-pin package for PRs 140-143); R-31 (sha256 afeff7e0…, execution order 1: KeepAlive true); R-29 §3"
status: HELD
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-standing-main-e0892043-20260923
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 904a0150
last_head_work_repo: e0892043
issue_first: true
next_three_acts:
  - "operator runs evidence/zeo-rt/ZEO-RT-SOW-04/OPERATOR-RUNBOOK.md (from $PKG=/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-04) and replies 're-pin done'"
  - "ZEO-RT observes the five live acceptance checks below and files them"
  - "build zeo ci supervise, self-deploy, retention (R-31a.3, b, c) as PRs through the gate"
ledger:
  - claim: qualified-binary-built-from-e0892043
    state: SHIPPED
    commit: zero-employee@e0892043
    check: "zeoci request 2ea32da9… PASSED 11:22:57Z-11:30:30Z, make verify GREEN; signed log (sha256 c0b6f316…, 76853 B) records 'e98daa88…  bin/zeo-darwin-arm64'; extracted binary shasum -> e98daa881199cd113e1b79d6a6df5647c9c4e7a6cd7b31e2fce3d2eb864e698f; go version -m -> vcs.revision=e0892043…, vcs.modified=false, GOOS=darwin GOARCH=arm64 CGO_ENABLED=0"
    gate: "make verify"
  - claim: repin-plists-differ-only-as-intended
    state: FINDING
    commit: 904a0150
    check: "for each of 4 plists vs its live original: ProgramArguments[0] = new binary, ProgramArguments[1:] identical, KeepAlive = true (was {SuccessfulExit:false}), key set identical, every other key identical except org log paths; plutil -lint OK (commands in this SOW's body)"
  - claim: package-integrity
    state: FINDING
    commit: 904a0150
    check: "cd /Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-04 && shasum -a 256 -c SHA256SUMS -> 12 OK"
---

# ZEO-RT-SOW-04: re-pin 1, one binary for the four CI jobs (PRs 140–143), ready for the operator

**Held for the operator's act.** R-31 makes this the last-but-one manual re-pin. It installs PRs 140
(deadlines, progress lines), 141 (persistent mirror), 142 (transport never holds; a hold never
ends `serve`) and 143 (worker tunnel lifetime), plus `KeepAlive: true` on every job (R-31a.1).

## The binary

| | |
|---|---|
| source | zero-employee `main` **`e0892043629e0d9c1043cea45c1e8937401306ab`** (merge of PR 143) |
| sha256 | **`e98daa881199cd113e1b79d6a6df5647c9c4e7a6cd7b31e2fce3d2eb864e698f`** |
| size | 32,887,090 bytes |
| build | `CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go build -buildvcs=true`, inside the isolated zeoci gate; `vcs.modified=false` |
| qualification | plan `ci-standing-main-e0892043-v1` (digest `7da97394…`), request `2ea32da9528b37fd57de80b00b56d90117384043a6862aba76e51b76d5f5eab0`, PASSED 11:22:57Z → 11:30:30Z, `make verify GREEN`, targeted R-27/28/29/143 tests ×5 under race; log `c0b6f316…`; retired receipt `17874f7f…` |
| where | `/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-04/zeo-darwin-arm64` (package); installs to `/Users/rodbot/.local/share/zeo/bin/zeo-standing-main-e0892043-20260923/zeo-darwin-arm64` (internal disk, versioned, overwrites nothing) |

It was extracted from the guest job directory over the pinned colima (`55278419…`) **before**
retirement, and its hash matches the signed log. Read-only smoke test: `ci local list` over the
org and DuckTyper server stores parses 21 and 7 requests.

**One binary supersedes all three in use.** Their sources are all ancestors of `e0892043`
(`merge-base --is-ancestor`): org `6f26535b` (both org jobs), DuckTyper server `f7d3a476`,
DuckTyper worker `7bde83d2`, all `vcs.modified=false`. **No policy, plan or binding pins a binary
digest**: a grep of all four runtime roots for the three current digests found none. So re-pin 1
changes binaries and plists only. No policy, publisher, App, binding, ruleset or venue changes,
which keeps it within what R-31b will later automate.

## What changes in the plists (all four verified element by element)

| job | new plist sha256 | changes |
|---|---|---|
| `org.zeroemployee.zeo.ci.controller.org.20260920` | `b916e37b0100dcc51d3dcc75a3e785470c7227159297057e74d2947b5b700c46` | binary; `KeepAlive: true`; logs → `~/Library/Logs/zeo/ci-controller-org-20260920/` |
| `org.zeroemployee.zeo.ci.worker.org.20260920.v3` | `5f6e3562b3eef3ac31ce415ff64db40ab431529e1558e2ae65b8d5206564d90e` | binary; `KeepAlive: true`; logs → `~/Library/Logs/zeo/ci-worker-org-20260920-v3/` |
| `org.zeroemployee.zeo.ci.server.ducktyper.20260919` | `635b839037da8de2b97dfb286662693135a6d1f3af49031c7f38e4c95792e749` | binary; `KeepAlive: true` |
| `org.zeroemployee.zeo.ci.worker.ducktyper.20260919` | `876ac4755207780437863af067575425ff861c3979ca64ae485b358cc5ddf72d` | binary; `KeepAlive: true` |

The check: `ProgramArguments[0]` is the new binary; `ProgramArguments[1:]` is identical to the live
plist; `KeepAlive` is `true` (was `{SuccessfulExit: false}`); the key set is identical; every other
key is identical (`EnvironmentVariables`, `ThrottleInterval`, `ExitTimeOut`, `ProcessType`,
`LowPriorityIO`, `RunAtLoad`, `Label`), apart from the org log paths. `plutil -lint` passes.
**Behavior change to note:** the org plists install into `~/Library/LaunchAgents/`, so they start
at login after a reboot. Until now they were loaded from files elsewhere and did not.

## Operator commands

`evidence/zeo-rt/ZEO-RT-SOW-04/OPERATOR-RUNBOOK.md` (sha256 `935b280d…`) lists every command in
order, each with its readback:

- preconditions: package `shasum -c`, zero running containers in both guests, current program
  digests as in the rollback table;
- install the binary with `cp -c` and check its sha256; create the log directories;
- keep rollback copies of DuckTyper's live plists;
- org: controller out, worker out (newest observation must be `STOPPED`, otherwise stop), worker
  in, controller in, each with a `launchctl print` readback and its first progress line;
- DuckTyper: the same order.

## Rollback, by digest

Old binaries are not touched by this re-pin, so rollback is plist-only:
`launchctl bootout gui/501/<label>`, then bootstrap the old plist.

| job | old plist | plist sha256 | old program sha256 |
|---|---|---|---|
| org controller | `/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller.plist` | `123bac255a088806f8abdfd6306622bb7ce1a510f778868b86639a933882e9ae` | `54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1` |
| org worker v3 | `/Users/rodbot/.local/share/zeo-independent/pr131-reconcile-20260921/worker-priority-fix/worker.plist` | `7ff73bfe7370777a13e8d7557c6bc00138b0eaec6e28eddef64e1ca04f5b2a13` | `54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1` |
| DuckTyper server | `$PKG/rollback-live/…server…plist` (copied in runbook step 2) | `9a61f7a571f46d1ac91c1c8b80e7a2e2b459730a67dc7461fe1df1ae15340bcf` | `c189469061cde55d53c2418f30313ec670a5f8a7b8f07e7777dd14437fd82dd1` |
| DuckTyper worker | `$PKG/rollback-live/…worker…plist` | `b79028726247747732bafbafbe1343da0e6890962fbb79fd196ee8eaa9565c32` | `d54127ea5652c9483e64a91870ac93e289f378855e611276304858243decf9f6` |

## Live acceptance (ZEO-RT observes each one after "re-pin done")

1. **Both controllers print per-phase progress lines.**
   `grep -c 'zeo-ci at=.* phase=cycle ' ~/Library/Logs/zeo/ci-controller-org-20260920/controller.stdout`
   and the same over `~/Library/Logs/zeo/ducktyper-ci-migration-20260919/server-launchd.stdout`: ≥ 1 each,
   plus `phase=discover` lines with durations.
2. **One PR is attested end to end on the new binary.** A non-draft PR, or a main push, gets a
   `ci/zeo/runtime` (or `ci/zeo/ducktyper`) check posted **after** the re-pin time, by App 4796237,
   with the report row `PASSED` and progress lines for its phases. For DuckTyper, PR 183 or 185 once
   the eviction has run. For zero-employee, the next main push or a non-draft PR (PR 138 stays a
   draft and does not count).
3. **The workers' SSH tunnels are still up 15 minutes after start (the PR 143 bug).** For each
   worker pid, `pgrep -P <pid> ssh` lists two tunnels whose `ps -o etime` is ≥ 15:00, and
   `lsof -nP -a -p <tunnel> -i` shows `ESTABLISHED`. The worker's log has no `worker.checks`
   failure.
4. **DuckTyper's second fetch transfers only new objects (the mirror).**
   `git -C /Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-runtime/fleet-ci-mirror/*.git count-objects -v`
   after the first freeze (the full history) and after the second: the second adds only that
   commit's objects. The `phase=fetch` line's duration drops accordingly.
5. **No hold file is written on the first cycles.** `server-ci/held/` stays empty in both server
   roots for the first ten cycles (about 10 min), and neither worker records `BLOCKED`.

## DuckTyper quota, run separately and once (R-31c)

`evidence/zeo-rt/ZEO-RT-SOW-04/DUCKTYPER-EVICTION.md` (sha256 `e1924c58…`) moves the three oldest
stored requests that no live candidate references (PR 181 ×2, PR 182: 1.447 GB of bundles) to
`/Volumes/AIPEMedia1/zeo-archive/ducktyper-evicted-requests-20260923/`. Each is copied, compared,
then removed from the store, so it can be undone. It moves whole request directories, because
`Store.SourceSize` fails admission if any stored request's bundle is missing. Afterwards stored
bundles are 1,929,687,937 bytes, which admits 183, 185 and one more. It is independent of the
re-pin and can run first.

## Discipline

- **A shell-quoting slip ran a host build.** A jq program embedded in single quotes broke out, and
  the shell ran its tail on the host: a `go build` into the main checkout's `bin/` at that
  checkout's HEAD `df65a6c7`, plus `sha256sum`/`go version -m`. No test, no network, no git write.
  The one created file (`bin/zeo-darwin-arm64`, `b168e1e1…`) was removed; the pre-existing
  `bin/zeo` (Aug 27) was untouched. jq programs now go in files.
- **`plutil -replace ProgramArguments.0` inserts; it does not replace.** The first generated plists
  would have run `newbinary oldbinary ci …`. The element-by-element check caught it before
  anything used them, and the plists are now built by replacing the whole array.
- R-31 was not at the stated path when read; the pasted text hashed to `afeff7e0…` exactly
  (scratch `/Volumes/ZeoWork/tmp/zeo-rt/R-31-as-pasted.md`).

## Resume pointer

Held until the operator replies "re-pin done". Then observe acceptance 1–5 and file them. In
parallel, the R-31a.3, R-31b and R-31c PRs are ZEO-RT's next code.
