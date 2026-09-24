---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T1015Z-ZEO-RT-STEPS-25-r29-hold-reason-alive-notify.md"
source_sha256: 826a937e8050e0404c0e872ba077f2b34911e3501959a1e4ecadf0f5fa3fe7be
source_bytes: 4018
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-25 — R-29: the 03:20Z hold's reason; R-29a in PR 142; push channel

**Block:** `ZEO-RT-STEPS-25` · **Written:** 2026-09-23T10:15Z · **Rules:** R-29 (committed `b5b796c4`, SHA-256 `f4a4604e…` verified as received), R-28a

## R-29b: the 03:20Z hold, recorded

Evidence (both retained):

- The controller's own stdout, `…/standing-main-6f26535b-20260920/venue-finalization-v1/controller.stdout`,
  lines 486–487:
  ```
  {"policy_id":"org-runtime-production-20260920-v1","at":"2026-09-23T03:19:26.149816Z","candidates":[{"pull_request":141,"head":"3a158506…", "base":"0f8b6827…", …"state":"WAITING"…
  {"policy_id":"org-runtime-production-20260920-v1","reason":"ci.github_source_observation_changed","state":"BLOCKED"}
  ```
- My readback at 03:20:51Z, `r29/hold-0320-readback.txt` (SHA-256 `2e597bff…`):
  `server-ci/held/org-runtime-production-20260920-v1.json` =
  `{"reason":"ci.github_source_observation_changed","state":"BLOCKED"}`.

**Cause:** PR 140 merged at 03:20:15Z, so main moved to `05db929c` while PR 141 (base snapshot
`0f8b6827`) was open. The pre-R-21 predicate treats `pull.Base.SHA != target` as the whole pass's
source having changed (R-21 §1). This hold came from my merge (STEPS-21).

**R-28a class: integrity.** It is neither transport nor credentials. Under PR 142 an integrity
failure aborts the pass **without a hold**, and the next cycle reads fresh, so PR 142 covers this
case. Under a post-R-21 binary (PR 139, in the pending re-pin) it would not even be a pass-level
failure: the stale snapshot is recorded per candidate. For completeness, the 02:35Z hold
(`github_app.provider_unavailable`, stdout line 485) is **transport**, also covered by PR 142.

## R-29a: in PR 142 (small enough to join)

Commit `5afaab84a59d93d27944690856993e5b0a55ece8` on `principal/r28a-transport-never-holds-20260923`
(on top of `d100af31`, which merged main `f7cd7df6`; its own gate PASSED, receipt `ee6ed1d3…`,
now superseded).

- **Controller (and the DuckTyper server, same `ci server serve`):** `TickServerLifecycle`
  reads an existing hold's recorded reason and class and returns them (`ServerHold{Reason,
  Class}`); an unreadable hold file counts as held (`ci.server_hold_unreadable`). `serve` **never
  exits on a hold**. Each cycle it does no CI work and prints
  `zeo-ci HELD policy=… class=… reason=… clear="zeo ci server retry --runtime-root … --policy …"`,
  then waits the interval and re-reads the hold. The first cycle after `ci server retry` resumes.
  A new hold also prints `zeo-ci NOTIFY kind=hold …` and writes its notification record.
- **Worker (org and DuckTyper, `ci worker serve --resting-exit`):** it no longer exits. Each blocked
  attempt prints `zeo-ci HELD worker plan=… reason=… retry_in=… clear="zeo ci worker reconcile …"`
  and tries again after 1, 2, 4, then 5 minutes; an attempt that served for 10+ minutes starts a
  fresh run. Admission is unchanged: a retained claim refuses every attempt until reconciled, so
  "clearing is the only act" holds for the worker too.
- Tests: `TestServerExistingHoldReportsReasonEachCycle` and `TestWorkerServeStaysAliveWhileBlocked`,
  plus the R-28a set. Host checks exit 0.
- zeoci: plan `ci-review-5afaab84-v1` (`16a7bffc…`, `RELEASE_BASE=f7cd7df6`, new tests ×5),
  request `bfff13d0…`, running.

Still one re-pin for PRs 140, 141 and 142 (with R-29a), the operator's act (R-29 §3).

## R-29c: push channel, and a self-correction

This session **has** a push channel: Claude Code's `PushNotification` tool, which sends a desktop
notification and, with Remote Control connected, a phone push. **I did not use it during the
03:31Z → 09:58Z wait.** I printed "when you're back" and stopped re-arming monitors. That is the
defect R-29c names, and it was mine. From now on, every time this seat is blocked on the operator
(an approval, a start, a credential), it sends one push with the exact act needed, and says so in
the ledger. It sends nothing for routine progress.
