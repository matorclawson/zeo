**Created:** 2026-10-26 · **Seat:** zeomessenger · **Status:** `PROPOSED, NOT CONFIRMED` · Asked by the Architect (msg-architect-arch-zm111-merged-install-plan-20261026). No install happens until he confirms it.

# Safe install plan: release with the install-herd fix

## 1. The release
- **Build:** main `cd95a99d6a1f8b1628e7317bcff0c400d24fca64` ("Merge pull request #112"). It contains #111 (listing single flight), #112, #110, #108, #105 and everything already installed. Installed now: `4b7870a4533663086725cbadaf130a1b7956872d`, slot a.
- **What changes at runtime:** `bin/zmsg` (single-flight directory listing, the capped digest on notify/wake/doorbell). The Go packages #110 and #112 touch (`deliverystore`) are not used by zmsgd or the CLI. So the install replaces the script and restarts zmsgd as on 25 Oct; nothing else.
- **Steps (operator at the console, the same route as 25 Oct):** `make stage` from `cd95a99` (login keychain unlocked in his shell), `zmsg upgrade --check`, `zmsg upgrade --install`.

## 2. Why a herd can happen and what prevents it
- PR 65: every live watcher re-execs when the installed script's inode changes, and its first pass scans at once, with no jitter. At 25 Oct 19:32Z there was no index yet, so every re-exec'd watcher listed the 92,000-file directory.
- This time the index exists: zmsgd has published `own-index/` generations since 19:32Z, and readers accept a manifest up to 900 s old. The 32 s zmsgd downtime of 25 Oct is inside that bound.
- If the index is missing or stale anyway, #111 makes the fallback listing run one at a time per host, and a waiter never hides mail (it lists after 120 s).

## 3. Preconditions (checked by me, read-only, just before the install)
1. `own-index/MANIFEST` is younger than 300 s (`stat`), and `zmsg inbox --json --limit 1` shows `index_age_s` under 300.
2. zmsgd answers `/v1/health`; no listing is running (`ps` shows at most one `find . -maxdepth`).
3. Mac mini load1 under 8 and no gate or heavy job running there.
If any fails, we wait or the Architect decides; the install does not start.

## 4. The check that proves no herd (run from the moment of `--install` for 3 minutes)
A light `ps` sampler every 2 s on the Mac mini (monitoring, not a job): the count of `find . -maxdepth` processes, `zmsg` processes, `jq` processes and load1. **Pass:** at most 1 `find` at any sample, load1 stays under 15, zmsgd health stays 200, and within 3 minutes `zmsg inbox --json --limit 1` for two seats answers in under 10 s. **Abort and roll back:** 2 or more `find` in two consecutive samples, or load1 over 20 for 60 s, or health fails.

## 5. Rollback
`zmsg upgrade --install --rollback` restores the snapshot taken by the install (`rollback/<timestamp>`, previous build 4b7870a, slot a). It swaps the script again, so every live watcher re-execs a second time: the same preconditions and the same check apply. The operator is needed at the console for it, as for the install.

## 6. What I tested on ENG-UK (as far as it can be tested there)
Method: the 26 Oct COPY of the mailbox (190,735 files, 51 seats), one real `zmsg wake` watcher per seat, the installed script replaced under them (new inode), process counts sampled every 0.5 s. Watchers that find news announce and exit (as in production), so only the 21 live ones re-exec. n = 1 per cell; ENG-UK carried other seats' jobs (baseline load1 4 to 10).

| Build | Index | Re-exec'd watchers | Listings started | Peak concurrent listings | Peak jq | Time for all to rescan |
|---|---|---|---|---|---|---|
| cd95a99 | manifest present | 21 | **0** | **0** | 11 | about 15 s |
| cd95a99 | none, real listing (fast SSD, 0.3 s) | 21 | 1 at a time | 1 | 12 | about 17 s |
| 4b7870a (installed) | none, real listing | 21 | 21+ | 2 | 8 | about 15 s |
| cd95a99 | none, `find` modelled as 3 s cold, 14 watchers | 7 | 21 | **1** | n/a | serial, 3.3 s apart |
| cd95a99 | none, modelled 3 s, 51 watchers | 14 | 61 | 21 | n/a | exceeds the 120 s wait bound |
| 4b7870a | none, modelled 3 s, 51 watchers | 21 | 72 | **51** | n/a | all at once |

Reading it: with a fresh manifest, the install causes no listing at all and a short burst of `jq`. Without one, #111 serializes the listings (peak 1 at 14 watchers) where the installed build ran them all at once (51); with 51 watchers each taking 3 s the serial queue (153 s) outlasts the 120 s wait bound and the late waiters list anyway (peak 21), which is why precondition 1 matters. A real cold listing is slow only the first time (PR 102: 117 s cold, 0.7 s warm), so the model is pessimistic after the first.

## 7. Not tested, stated
The signed `make stage`/`--install` path, TCC prompts and the zmsgd restart cannot run on ENG-UK. The cold USB disk was not reproduced (fast SSD, or a sleeping shim). Real watchers on the Mac mini include Claude and Codex hooks and the codex-wake supervisor; my sandbox has bare `zmsg wake` only. The freeze of 19:35Z is NOT shown to have been this herd; the 21:36Z pile-up of 12 deletes on the same USB disk is an equal candidate. No jitter is implemented; this plan does not need it (row 1), but I can add a 0 to 20 s jitter after a re-exec if you want a second safeguard.

## 8. Needed from you
Confirm or amend the plan, and name the window with the operator at the console. I run sections 3 and 4 and report.
