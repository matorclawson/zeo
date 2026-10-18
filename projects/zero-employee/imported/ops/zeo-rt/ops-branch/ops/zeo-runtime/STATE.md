# ZEO runtime — STATE

**Updated:** 2026-09-23T10:50Z · **Stream:** `ZEO-RT` (Claude Code, mac-mini, seat `matorclawson`) · **Rules:** R-22 autonomy, R-23/R-24, R-25 ledger, R-26 disk, **R-27 CI deadlines**, **R-28 no human restart**, **R-29 held stays alive (top priority)** · **Issue:** [717](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717) (notifications only; this directory is the record)

SOW-01 is `SHIPPED` (act 9 passed 2026-09-22, STEPS-09). `zero-employee` now lives on
AIPEMedia1 behind a symlink. `org` has not moved: `zeoci-org-move.sh` is held until the elders
rule on the zeoci host-key report (STEPS-12: keys regenerate every boot and nothing pins them).

## Needs Rod

1. **Approve the transport-lifetime fix PR** once opened (a PR 140 defect; must precede the re-pin).
2. **DuckTyper source quota is full** (7 bundles, 3.38 GB of a 3 GiB admission ceiling); PRs 183 and 185 are blocked on it. Free it in DuckTyper's root (R-9, your act); STEPS-21.
3. **Rule on the hold-notification channel** (R-28a; STEPS-22): relay as matorclawson, App issue-write, or macOS notification only.
4. **Removing archived sources** (14.5 GB, STEPS-05) and the ~49 GB partial `ditto` copy on AIPEMedia1; `rm -rf` is on R-25's deny list.
5. **`git branch -D` through `tools/bin/branch-archive`** refused by the classifier (R-24).
6. **Deny list, by hand:** extend to `ducktyper-worktrees` and the DuckTyper paths on AIPEMedia1.
7. **Owners to act on unique uncommitted work** (STEPS-13).
8. **Three app runtimes** run `bypassPermissions` with `KeepAlive`: `launchctl disable` then `bootout`, never `kill`.

Cleared since the last page: act 9 marker (act passed), the idle tart VM (pid 61188 gone),
the stuck `rg` (89114) and `zsh` (9822) (both gone), org push (ledger on `origin/ops`, STEPS-11/12).

## Running

| thing | state | read |
|---|---|---|
| controller `…ci.controller.org.20260920` | running, pid 89665 (restarted ~09:58Z after 6 h 38 min down), binary `6f26535b` (pre-R-21) | 2026-09-23T09:59Z |
| latest discovery report | `09:58:20Z`, PR 141 PASSED p101, main `05db929c` PASSED p100, no hold | 2026-09-23T09:58Z |
| worker `…ci.worker.org.20260920.v3` | pid 77931 | 2026-09-23T01:18Z |
| publisher `org-runtime-publisher-20260920-v1` | expires 2026-10-20T16:18:36Z | carried |

## Open PRs

| PR | head | `ci/zeo/runtime` | next act |
|---|---|---|---|
| [138](https://github.com/rodriveracom/zero-employee/pull/138) | `5a496c06` | approved on `5a496c06`; conflicts with main (3 files) | merge main after the transport fix lands; stays draft unless the operator says |
| [140](https://github.com/rodriveracom/zero-employee/pull/140) `principal/r27-ci-deadlines-20260923` | `4e12d84b` | pending (controller down); zeoci PASSED `8e2ede3c…`; **APPROVED** | stream merges when green |

## In flight

**R-27 (top priority, 2026-09-23).** Step 1 recon done (STEPS-18): all four SSH sessions are `-N` tunnels by design,
none blocked; 14/20 zero-employee PR heads carry a Woodpecker status stuck `pending`; DuckTyper median push→posted
73.9 min, p95 795 min, most of it after the gate finishes. Step 2 (R-21) was already merged as PR 139.
Step 3 (R-27a/b) is PR 140, approved. Step 4 (mirror) is PR 141. Step 5 ruling requested (STEPS-20).
Controller outage 02:35Z on one transient provider error: PR 140 does not cover transport errors; follow-up proposed.

## Next three acts

1. Transport-lifetime fix `d354724e`: qualify, PR, approve, merge.
2. Merge main into PR 138 (resolution plan in STEPS-27), qualify, publish.
3. Single re-pin package from the resulting main, for both controllers and both workers (operator's act).

## Open ruling requests

- May the DuckTyper source-bundle retention fix ride in the R-28a PR, or follow it? (STEPS-21)
- Answered by R-28: zeoci host key (R-28c), archive (R-28d), venues (R-28e), retry proposal (R-28a).

## Deadlines

| what | when | status |
|---|---|---|
| act 9 | 2026-10-03T00:00:00Z | **PASSED** 2026-09-22 |
| publisher policy renewal | 2026-10-20T16:18:36Z | Rod's act (credentials) |

## Last five log entries

1. `log/2026-09-23T1050Z-ZEO-RT-STEPS-27-pr142-merged-transport-defect.md` — PR 142 merged; PR 140 worker-tunnel defect found pre-re-pin; PR 138 plan.
2. `log/2026-09-23T1020Z-ZEO-RT-STEPS-26-pr142-ready.md` — PR 142 ready; push reaches desktop only.
3. `log/2026-09-23T1015Z-ZEO-RT-STEPS-25-r29-hold-reason-alive-notify.md` — 03:20Z hold was integrity (covered by 142); R-29a in 142; push channel exists, was not used.
4. `log/2026-09-23T1000Z-ZEO-RT-STEPS-24-controller-back-pr141-merged.md` — controller back after 6 h 38 min; PR 141 merged `f7cd7df6`.
5. `log/2026-09-23T0345Z-ZEO-RT-STEPS-23-r28a-pr142-draft.md` — R-28a passed on second run; PR 142 draft.
