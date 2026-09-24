# CI reliability ledger (read-only), 2026-09-19 to 2026-09-23

- **Window:** 2026-09-19T00:00Z to 2026-09-23T17:59Z.
- **Controllers:**
  - zero-employee org controller: `org.zeroemployee.zeo.ci.controller.org.20260920`, policy `org-runtime-production-20260920-v1`;
  - DuckTyper CI server: `org.zeroemployee.zeo.ci.server.ducktyper.20260919`, policy `ducktyper-production-20260919-v2`.
- **How it was made:** by reading files only. Nothing was restarted, cleared or edited. Every time below is UTC, taken from a file named in "Sources". Anything I could not confirm is marked *unverified*, together with the source that would settle it.
- **How times are read:** a stop starts at the last cycle `at` before the `BLOCKED` line, and ends at the next cycle `at` (a cycle's `at` is its start time). Durations use those two times.

## State at the time of writing (17:57Z)

- **Org controller:**
  - runs the new binary `zeo-standing-main-e0892043-20260923` (pid 51051), started 17:18:41Z (`ps` lstart), `KeepAlive: true`;
  - every cycle since then reports `outcome=ok`, and `server-ci/held/` is empty.
- **DuckTyper server: the state changed after the brief was written.**
  - Retry run `repin-1/runs/20260923T175045Z` bootstrapped the new binary at 17:50:47Z (pid 75751) and logged `RESULT … PASS` at 17:52:48Z.
  - The on-disk plist (sha256 `635b8390…`) has `KeepAlive: true`, and `launchctl print` shows `properties = keepalive | runatload`.
  - There was no prompt this time, because the 17:39:50 TCC grant covers this exact cdhash.
  - `held/` is empty.
- **Consequence:** every fix marked "NOT LIVE on DuckTyper" in the brief is now **LIVE on DuckTyper since 2026-09-23T17:50:47Z**. The tables below use the updated status.

## Org controller: stops

| # | start (UTC) | end (UTC) | duration | what happened (reason) | cause class | what brought it back | fix that removes it | fix status |
|---|---|---|---|---|---|---|---|---|
| O1 | 09-20 21:19:37 (first write to controller.stdout, i.e. first launch) | 09-21 02:13:35 | 4h53m58s | First activation held at once: `ci.github_source_observation_changed`. PR 131's base `df65a6c7` was behind main `6f26535b`, and the pre-R-21 predicate aborts the whole pass (r16a …/controller-discovery-failure-v1/RESULT.md, held.json 21:21Z). | stale-base | `ci server retry` + restart. The actor is recorded as the operator in RESULT.md ("operator restarts the controller"); the exact time and actor are *unverified* (would be settled by #717 comments around 09-21 02:13Z). | PR 139 (R-21) | LIVE on org since 2026-09-23T17:18:41Z |
| O2 | 09-21 03:02:29 | 09-22 16:54:07 | **37h51m38s** | `ci.github_source_observation_changed` after PR 131 merged at 03:03:13Z, which left PR 132's base `6f26535b` stale. The hold file is dated 03:03Z. A later restart logged `ci.server_lifecycle_requires_retry`, because the hold was still present. | stale-base (+ process-supervision) | Operator: `kill -TERM 16432`, `ci server retry`, then `launchctl kickstart -k` at 16:53Z (STEPS-02) | PR 139 + KeepAlive:true | LIVE on org since 17:18:41Z |
| O3 | 09-22 17:59:34 | 09-22 19:19:43 | 1h20m09s | `open …/server-ci/reports/.queue-…: no space left on device` (the held write failed too). The job exited 0 with `held/` empty (STEPS-07). The host disk had 2.0 GiB free, 100% used (STEPS-05). | other: host disk full (+ process-supervision) | `launchctl kickstart` logged in STEPS-07 "under R-22 §2.4" (pid 24059, runs 5). The actor is not named: *unverified* whether ZEO-RT or the operator ran it. | KeepAlive:true restarts it once space exists. Nothing in the runtime prevents host-disk exhaustion. | KeepAlive LIVE on org since 17:18:41Z; host disk: no fix |
| O4 | 09-23 02:34:10 | 09-23 03:19:26 | 45m16s | `github_app.provider_unavailable` (no HTTP response). Held at 02:35Z; exit 0. | transport | ZEO-RT `ci server retry`, between 03:14Z and 03:18Z (STEPS-20; exact time *unverified*), then an operator kickstart. ZEO-RT's own kickstart was refused by the classifier. | PR 142 + R-29a (PR 142) + KeepAlive:true | LIVE on org since 17:18:41Z |
| O5 | 09-23 03:19:26 | 09-23 09:58:20 | **6h38m54s** | `ci.github_source_observation_changed` after PR 140 merged at 03:20:14Z while PR 141 was open. The live binary was the pre-R-21 `6f26535b` (STEPS-21). | stale-base (R-31 calls it integrity) | ZEO-RT retry at 03:31Z (STEPS-24; to the minute only), then an operator start; the job was running at 09:58:59Z (pid 89665) | PR 139 + PR 142 + KeepAlive:true | LIVE on org since 17:18:41Z |
| O6 | 09-23 13:01:13 | 09-23 17:18:41 | 4h17m28s | `app_auth.installation_token_transport_failed`. Hold 13:02:39Z; exit 0, not restarted (runs = 7). | transport (+ process-supervision) | ZEO-RT hold clear (`held/` emptied at 13:09:53Z). Re-pin 1 v1 at 13:07:55Z refused safely. Re-pin 1 v2 (operator, 17:17:58Z) bootstrapped the controller at 17:18:41Z; first cycle 17:18:54Z. | PR 142 + R-29a + KeepAlive:true | LIVE on org since 17:18:41Z |

**Not counted, flagged:**

- **No org controller log exists for 09-19T00:00Z–09-20T21:19:37Z.** The previous org server, `org.zeroemployee.zeo.ci.server.org.20260914`, has a log (`woodpecker-retirement-20260914-v1/server-production-launchd-v7.stdout`) that ends with its last cycle at 2026-09-16T14:14:54Z, followed by `github_app.provider_unavailable`. Its held file (09-16 14:16Z) is still present. It was never restarted.
- **That label is still loaded.** `launchctl print` shows it not running, runs 1, last exit 0. Its plist has `RunAtLoad true` and still sits in `~/Library/LaunchAgents`.
- **Impact:** 45h19m37s of the window had no automatic org CI before the new controller was activated. How the org gated merges in that period (PRs 133–137 merged on 09-19/20) is *unverified*.
- **New binary:** the org controller has had no stops since 17:18:41Z.

## DuckTyper CI server: stops

| # | start (UTC) | end (UTC) | duration | what happened (reason) | cause class | what brought it back | fix that removes it | fix status |
|---|---|---|---|---|---|---|---|---|
| D1 | 09-21 16:51:48 | 09-21 17:13:08 | 21m20s | `ci.github_source_observation_changed`: DuckTyper #169 merged at 16:53:07Z during the pass. A restart then logged `ci.server_lifecycle_requires_retry`. | integrity | retry + restart; actor and time *unverified* (would be settled by the DuckTyper session logs or #717 around 17:00Z) | PR 142 (abort the pass, no hold) | LIVE on DuckTyper since 17:50:47Z |
| D2a | 09-22 09:22:07 | 09-23 ~00:56 (move-run log mtime 00:59:08) | 15h37m01s (to 00:59:08) | `github_app.provider_unavailable` (#184 merged at 09:23:59Z), then three `ci.server_lifecycle_requires_retry` restarts | transport (+ process-supervision) | The CI move script `ci-move-run-20260923T005413Z`, step 5: `ci server retry` + `kickstart -k`. The operator ran it (inferred from ci-move-20260922.md "the operator's act"; *unverified*). | PR 142 + R-29a + KeepAlive:true | LIVE on DuckTyper since 17:50:47Z |
| D2b | 09-23 00:59:08 | 09-23 02:13:27 | 1h14m19s | The job could not spawn: launchd cannot open a `StandardOutPath` on an external volume (`posix_spawn … Operation not permitted`, R-27 §1). The move script's "STEP 5: PASS" was false: it checked only that no hold file existed, not that a cycle had run. | access-permission (launchd log path) | `ci-logpaths-run-20260923T021327Z` moved the logs to `~/Library/Logs/zeo/…` (R-27e) | R-27e: logs on the internal disk | DONE (plist change 02:13:27Z) |
| D2c | 09-23 02:13:27 | 09-23 02:25:47 | 12m20s | The server was running (pid 18647) but wrote nothing for 150 s or longer (logpaths run log). The TCC.db Removable Volumes grant for `qualified-ci-integration/zeo-darwin-arm64` is dated 02:25:47. The first cycle `at` is 02:25:47.736Z. | access-permission (TCC) | Someone at the Mac mini's screen allowed the prompt (inferred: the grant time equals the first cycle) | **NO FIX YET** (candidate: a stable code-signing identity) | NO FIX YET |
| D3 | 09-23 04:30:42 | 09-23 11:17:32 | **6h46m50s** | `app_auth.installation_token_transport_failed`. Hold 04:32Z; exit 0 (SOW-02). | transport (+ process-supervision) | ZEO-RT hold clear at about 10:58Z (SOW-03), then an operator kickstart at about 11:17Z (pid 12283, runs 2) | PR 142 + R-29a + KeepAlive:true | LIVE on DuckTyper since 17:50:47Z |
| D4 | 09-23 11:44:55 | 09-23 12:38:21 | 53m26s | `ci.github_source_observation_changed`: #183 merged at 11:45:08Z during the pass | integrity (+ process-supervision) | a restart; actor *unverified*. The server wrote nothing between 11:44:55Z and 12:38:21Z in either stdout or `local-ci/plans` (first write 12:38:24Z). **This contradicts the "down until ~11:53Z" in the brief.** | PR 142 | LIVE on DuckTyper since 17:50:47Z |
| D5 | 09-23 13:40:04 | 09-23 17:19:42 | 3h39m38s | `ci.github_source_observation_changed`: #187 merged at 13:40:55Z. Hold 13:41:20Z; exit 0 (SOW-08). | integrity (+ process-supervision) | ZEO-RT hold clear (`held/` emptied at 13:50:30Z). The job was left stopped on purpose during DuckTyper's archival. Re-pin 1 v2 (operator) bootstrapped it at 17:19:42Z. | PR 142 + KeepAlive:true | LIVE on DuckTyper since 17:50:47Z |
| D6 | 09-23 17:19:42 | 09-23 17:39:51 | 20m09s | The new binary (pid 51507) blocked in `open()` on /Volumes/ZeoWork on a Removable Volumes prompt, which is pinned to the build's cdhash. It printed `phase=cycle … duration=1207.806s outcome=context_canceled` (SOW-09). | access-permission (TCC) / deadline-hang | The re-pin script rolled back automatically (ROLLBACK 17:39:49Z). The old binary pid 63415 started at 17:39:51Z (`ps` lstart), with its first cycle `at` 17:39:51Z. The script logged "restored" at 17:41:01Z, which is its confirmation, not the restart. The operator allowed the prompt (grant 17:39:50). | **NO FIX YET.** PR 140 deadlines cannot bound a blocking `open()`. The PR 145 supervisor would restart the job but cannot answer a prompt. Candidate: a stable signing identity (ZEO-RT item 3) with re-pin 2. | NO FIX YET. The 17:50:47Z retry passed only because the grant now covers this one cdhash. |

**Not stops:**

- The planned switch at 17:50:46–47Z had no gap: the next cycle `at` was 17:50:47Z.
- The DuckTyper server started for the first time at 09-19T01:18:14Z; before that there was no server to be down.
- Worth noting: #188 merged at 17:42:18Z while the old binary was running, and it did not hold. That was timing.

## DuckTyper capacity refusals (`ci.server_source_capacity_refused`), per PR

Server logs: the ZeoWork copy of the old `server-launchd.stdout` (09-19 01:18Z → 09-22 09:22Z) and `~/Library/Logs/…/server-launchd.stdout` (from 09-23 02:25Z). "Cycles" is the number of reports showing the refusal. The org controller had **no** capacity refusals.

| PR | first refused | last refused | cycles | span to next state | ended by |
|---|---|---|---|---|---|
| main | 09-19 15:10:13 | 09-19 16:01:01 | 49 | 51m | PASSED 16:02:05; release not recorded (*unverified*) |
| main | 09-19 22:21:46 | 09-20 01:40:15 | 187 | **3h19m** | PASSED 01:41:21 (with #161); *unverified* |
| 161 | 09-20 01:31:21 | 09-20 01:40:15 | 9 | 10m | PASSED 01:41:21 |
| main | 09-20 01:49:39 | 09-20 01:51:46 | 3 | 3m | WAITING 01:52:50 |
| 163 | 09-20 12:09:20 | 12:10:27 | 2 | 2m | WAITING |
| main | 09-20 13:45:33 | 13:50:51 | 6 | 6m | WAITING |
| main | 09-20 15:15:28 | 15:26:05 | 11 | 12m | WAITING |
| 166 | 09-20 16:56:27 | 16:57:35 | 2 | 2m | WAITING |
| main | 09-20 17:03:52 | 17:03:52 | 1 | 1m | WAITING |
| 167 | 09-21 01:10:22 | 01:11:28 | 2 | 2m | PASSED |
| 168, 169, 170, 171 | 09-21 03:11:44 / 03:37:45 / 03:47:45 / 04:02:44 | +1 cycle each | 2 each | 2m each | WAITING |
| 175 | 09-21 04:40:21 | 05:03:13 | 16 | 24m | WAITING |
| 176 | 09-21 05:08:48 | 05:20:59 | 9 | 14m | WAITING |
| 173 | 09-21 05:13:28 | 05:20:59 | 6 | 9m | WAITING |
| 177, 175 | 09-21 05:31:10 / 05:35:48 | 05:37:20 | 5 / 2 | 7m / 3m | BLOCKED 05:38:49 (#177: `no space left on device`) |
| 175 | 09-21 05:52:07 | 06:11:57 | 11 | 21m | PASSED 06:13:29 |
| 173 | 09-21 06:13:29 | 13:43:24 | 280 | **7h31m** | PASSED 13:45:03; *unverified* |
| 177 | 09-21 13:21:19 | 13:21:19 | 1 | 2m | WAITING |
| 177 | 09-21 13:45:03 | 16:51:48 | 114 | **3h07m** or more | server stop D1; absent after the restart |
| 178 | 09-21 16:41:45 | 16:51:48 | 7 | 10m or more | server stop D1; absent after the restart |
| 181 | 09-21 20:22:37 | 20:29:30 | 7 | 8m | `terminal-archive-pr181-20260921-2031` (dir 20:30:19Z), then WAITING 20:30:38 |
| main | 09-22 01:46:39 | 02:30:18 | 40 | 45m | `terminal-archive-pr183-20260922-0230` (02:30:51Z), then `fleetci.fetch_timeout` 02:31:33 |
| 183 | 09-22 02:29:02 | 02:30:18 | 2 | 2m | same as above |
| 183 | 09-23 02:41:02 | 11:33:02 | 108 | **8h53m** | operator-authorized archival `archival-20260923` (11:33:09–11:34:19Z, 7 bundles / 3.38 GB down to 1), then PASSED 11:34:13 |
| 185 | 09-23 02:41:02 | 11:34:13 | 109 | **8h56m** | same archival, then PASSED 11:37:03 |
| 188 | 09-23 13:27:47 | 13:40:04 | 11 | 12m, then the server was down | `archival2-20260923` (13:43:47–13:44:44Z) during stop D5; PASSED 17:39:51 |

**Totals:**

- 30 refusal periods across 18 PRs (counting main).
- 5 periods lasted 3 h or longer, about 31.8 PR-hours between them.
- 6 periods were ended by a recorded manual archival or terminal archive. For the other long ones, the release is not recorded (*unverified*).

## Stalls and single-candidate faults that did not stop a controller

- **`fleetci.fetch_timeout` (deadline class; per candidate, as designed).** DuckTyper cycles ran long at:
  - 09-21 20:47:38 (365 s);
  - 09-22 02:31:33 (1,273 s);
  - 09-23 02:25:47 (915 s).
- **Single-candidate transport and credential codes that did not hold:**
  - DuckTyper: `github_app.provider_refused` 09-21 15:12:51, `app_auth.installation_token_http_500` 09-21 16:27:19, `github_app.provider_unavailable` 09-21 23:39:56;
  - org: `github_app.provider_unavailable` on main, 09-23 10:26:18.
- **PR 143 defect (tunnel killed at its establishment deadline):** no live event. It was caught before any pin (STEPS-27).

## Totals

| controller | stops | downtime | by cause class (hours) | recovery waited on an operator command |
|---|---|---|---|---|
| Org (from activation 09-20 21:19:37Z) | 6 | **55.79 h** (200,843 s) | stale-base 49.41 · transport 5.04 · other (disk) 1.34 | 5 of 6 stops, 196,034 s = **97.6%**. Counting only operator acts confirmed in the records, 88.8% (O1's actor is inferred). O3 (2.4%) was a kickstart by an unnamed actor. Automatic: **0%**. |
| Org, including the pre-activation gap | 7 | 101.12 h | (+45.33 h with no controller) | not applicable |
| DuckTyper server | 6 (8 rows) | **29.08 h** (104,703 s) | transport 22.40 · integrity 4.91 · access-permission 1.78 | D2, D3, D5 = 99,008 s = **94.6%**. D6 (1.2%) ended by the script's automatic rollback, in a script the operator had launched. D1 + D4 (4.3%): actor *unverified*. Recovered by the runtime itself: **0%**. |
| Both | 12 | **84.87 h** | | **at least 96.6%** |

**Down with the cause already cleared, 09-23 only:**

| stop | from | to | length |
|---|---|---|---|
| O5 | about 03:31 | 09:58 | 6h27m |
| O6 | 13:09:53 | 17:18:41 | 4h09m |
| D3 | about 10:58 | 11:17 | about 20m |
| D5 | 13:50:30 | 17:19:42 | 3h29m |

That is about **14.4 h** of downtime that was only waiting for a restart. These are the hours `KeepAlive: true` plus R-29a remove.

## Fix map: status as verified at 17:57Z

| failure | fix | status (brief wording, then the update) |
|---|---|---|
| transport hold | PR 142 (transport never holds), R-29a held `serve` stays alive (PR 142), KeepAlive:true (re-pin 1) | LIVE on org controller since 2026-09-23T17:18:41Z; ~~NOT LIVE on DuckTyper~~ **LIVE on DuckTyper server since 2026-09-23T17:50:47Z** (retry PASS 17:52:48Z) |
| integrity hold (source changed mid-pass) | PR 142 aborts the pass without holding | same as above |
| clean exit never restarted | KeepAlive:true in the re-pin 1 plists | same as above. DuckTyper no longer has `{SuccessfulExit:false}`: the plist is sha256 `635b8390…`, KeepAlive true. |
| stale-base global hold | PR 139 (R-21) | same as above |
| no-deadline hangs | PR 140 (R-27a deadlines) | same as above. A blocking `open()` ignores Go deadlines, so there is **no fix yet**. PR 145 (re-pin 2) restarts a stale job, but a restart does not answer a prompt. |
| worker tunnel killed at its establishment deadline | PR 143 | LIVE on both workers since 17:18:06Z (org) and 17:19:08Z (DuckTyper): `worker.enable` lines. The DuckTyper worker prints `worker.checks` every 5 min through 17:54:28Z. |
| capacity refusal | PR 144 (retention + thin server sources), merged 16:44:26Z | arrives with re-pin 2; not live on any controller. DuckTyper's archivals (11:33Z, 13:43Z) are manual workarounds. |
| access-permission hang (TCC) | none; candidate: a stable code-signing identity (ZEO-RT item 3, being proved) with re-pin 2 | **NO FIX YET** |
| launchd log path on an external volume | R-27e (logs under `~/Library/Logs/zeo/`) | DONE for DuckTyper since 02:13:27Z |
| host disk full (O3) | none in the runtime; the operator archived by hand (STEPS-05) | NO FIX |
| every restart record and heartbeat | PR 145 `zeo ci supervise`, merged 17:45:47Z | arrives with re-pin 2 |

## Where the records and the logs disagree

1. **"DuckTyper NOT LIVE, retry pending":** superseded. The retry passed at 17:52:48Z.
2. **D6 restore time:** SOW-09 says 17:41:01Z. The process actually started at 17:39:51Z (`ps`), and its first cycle `at` is 17:39:51Z. 17:41:01Z is when the script confirmed it.
3. **D4 end:** the brief says "~11:53Z". No server output or write appears before 12:38:21Z. The 11:45Z event is not in R-31-as-pasted.md's "The bytes", which lists only 02:35Z, 03:20Z and 04:32Z; SOW-08 cites it as "R-31, amendment 1".
4. **O5 class:** R-31 says "integrity"; STEPS-21 identifies the pre-R-21 stale-base global abort. It is listed as stale-base, which PR 139 fixes.
5. **The TCC hang happened twice today, not once:** D2c (02:13–02:25Z) is the first instance, hidden inside the overnight move.
6. **The move script's health check passed a job that never spawned (D2b).** It tested for no hold rather than for a new cycle. Re-pin 1's script tests for a cycle, which is the right test.
7. **An old org server label is still loaded,** with `RunAtLoad` (see "Not counted" under the org table).

## Values I could not verify, and the source that would settle each

- **O1:** the second the stop started (only the log file's birth time is available) and who restarted it. Settled by #717 comments on 09-20 and 09-21, and the controller-preflight evidence.
- **O3:** who ran the kickstart. Settled by #717 comments from 09-22 around 19:19Z.
- **O4:** the exact time of the ZEO-RT retry. Settled by the ZEO-RT session transcript for 03:14–03:18Z.
- **O5 and D3:** the hold-clear times ("03:31Z", "about 10:58Z") are recorded only to the minute. Settled by the held-file mtimes, which were not preserved.
- **D1 and D4:** who restarted and when. Settled by the DuckTyper session's logs, or by `launchctl` runs counts captured at the time.
- **D2a:** the exact clear time inside step 5, and who ran the script.
- **Capacity:** how the long refusals (main 09-19/20, #173, #177) were released.
- **Pre-activation window (09-19 to 09-20):** how the org gated merges.

## What would still need a human after re-pin 2

1. **Credential and unknown-class holds (R-31e.2).** PR 142 still holds on credential failures (HTTP 401/403, key, JWT, expired publisher policy) and, deliberately, on *unknown* codes. PR 145 never clears a credentials hold.
2. **Publisher and standing authority expiry.** The existing authority expires on 2026-10-20T16:18:36Z, and the five bootstrap revocations are due by 2026-10-03T00:00Z (r16a RESULT.md). An expired publisher policy is credential-class, so it would hold; renewing it is the operator's act (R-31e.4).
3. **Approving PRs (R-31e.1).** Every runtime fix, including the signing-identity change, reaches production only after approval on its exact head. Under R-31b, two failed deploys of one commit also stop deploys until a human decides.
4. **The TCC Removable Volumes grant.**
   - Grants are pinned to the cdhash of ad-hoc, linker-signed builds (`Identifier=a.out`, no team).
   - If the stable-identity proof passes, one first grant is still needed for that identity, answered at the Mac mini's screen.
   - If it fails, every deploy of the DuckTyper server (the only job with its runtime root on an external volume) needs a person at the screen, and self-deploy's health gate will roll back instead.
5. **Deletions beyond retention (R-31e.6).**
   - Removing archived sources is on R-25's deny list for ZEO-RT (STEPS-05).
   - Host-disk exhaustion (O3) has no runtime retention; so far it has been fixed only by the operator stopping daemons and archiving.
6. **DuckTyper retention values (R-9).** Corrected by ZEO-RT from the code: DuckTyper's installed policy has no `source_retention` field, which main (PR 144) reads as evict by default. So once re-pin 2 installs PR 144, retention runs within DuckTyper's current quotas (64 requests, 1 GiB per source, 4 GiB stored), with no operator act. Changing those quota values stays the operator's (R-9). Until re-pin 2, capacity refusals still end with a manual archival, as twice today.
7. **Reboot recovery.** The org venue sparsebundle is not attached automatically at boot; manual attachment is the chosen recovery (reboot-recovery.md, N7). The DuckTyper jobs depend on /Volumes/ZeoWork being mounted, and whether that happens automatically after a reboot is *unverified*.
8. **Reaching the operator (R-31d).** Push notifications reach the phone only if the operator connects Remote Control. Posting notification records to #717 needs a credential choice that is still unruled (STEPS-22).
9. **Launchd hygiene.** Removing the stale `org.zeroemployee.zeo.ci.server.org.20260914` label needs `launchctl bootout`, which the ZEO-RT classifier refuses. Re-pin 2 itself is also a manual operator act; by R-31 it is the last one.
10. **By design:** the deploy freeze (R-31e.7), rulesets, venues (R-20: CPU and memory changes) and judging perceptual output.

## Sources

- **Org logs:**
  - `~/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/controller.stdout` (651 lines; stderr empty);
  - `~/Library/Logs/zeo/ci-controller-org-20260920/controller.stdout`;
  - `~/.local/share/zeo/woodpecker-retirement-20260914-v1/server-production-launchd-v7.stdout`.
- **DuckTyper logs:**
  - `/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-launchd.stdout` (3,961 lines);
  - `~/Library/Logs/zeo/ducktyper-ci-migration-20260919/server-launchd.stdout` and `worker-launchd.stdout`.
- **Runtime directories:** both runtime roots' `server-ci/{held,reports,triggers,trigger-responses,policies}` (no `notifications/` exists in either), plus DuckTyper `local-ci/plans` mtimes.
- **Launchd and processes:** `launchctl print` for the three labels, `ps -o lstart` for pids 51051 and 63415, and the plists.
- **Records:** org-zeo-rt `origin/records/zeo-rt` SOW-02/03/07/08/09 and the SOW-09 evidence (run log, TCC grants); `origin/ops` STEPS-01/02/05/07/20/21/22/24/27 and R-27.
- **ZEO-RT working files:** `/Volumes/ZeoWork/tmp/zeo-rt/R-31-as-pasted.md` and `repin-1/runs/20260923T175045Z/repin-1.log`.
- **DuckTyper working files:** `/Volumes/ZeoWork/tmp/ducktyper/{ci-move-run-20260923T005413Z.log, ci-move-run-v1.sh, ci-logpaths-run-20260923T021327Z.log, archival*-20260923/}`.
- **Earlier evidence:** r16a `controller-discovery-failure-v1/` and `elder-followup-20260921/`.
- **Git history:** `git log origin/main` for zero-employee and ducktyper.
