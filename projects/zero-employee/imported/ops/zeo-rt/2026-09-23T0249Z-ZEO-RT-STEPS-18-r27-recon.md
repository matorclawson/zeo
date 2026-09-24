---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T0249Z-ZEO-RT-STEPS-18-r27-recon.md"
source_sha256: 7574f632441fe56e21e3073691f8949a1d0257ca37d6eb8dc92fcc7c6b267b8b
source_bytes: 6411
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-18 — R-27 step 1: the SSH sessions are tunnels by design; timing baseline

**Block:** `ZEO-RT-STEPS-18` · **Written:** 2026-09-23T02:49Z · **Status:** recon complete; nothing killed, restarted or changed · **Rules:** R-27 (committed `1ecb99e1`, SHA-256 `93c6303e…` verified), R-9, R-20

## R-27 received

The operator's paste lost its line breaks. Restoring Markdown's blank-line breaks and a trailing
newline reproduces SHA-256 `93c6303ece592c5db0b92f821926a22580996cb4395ef957a4713c8af4399e6a`,
matching the stated prefix. That text is committed as `rulings/R-27-ci-never-waits-forever.md`,
with `SHA256SUMS` updated and `shasum -c` OK. The flattened paste is retained as received
(`r27/R-27-as-received-flattened.md`, `769fd3e7…`).

**R-27d step 2 was already done.** R-21 was qualified, published as
`principal/r21-discovery-predicate-20260922` at `d2a99094` and merged as PR 139 (`0f8b6827`)
before R-27 arrived (STEPS-15 to 17). The ruling's `bdb7d21b` is the stale pre-fragment head;
nothing was re-pushed.

## 1. The SSH sessions: all four are tunnels by design, none is a blocked call

Read 02:46Z. `ps -ww`, `lsof -nP -i`, the workers' observation records, and the qualified source
`6f26535b`.

| pid | parent | since | to | kind | forward |
|---|---|---|---|---|---|
| 77956 | org worker 77931 | 2026-09-21T02:36:28Z | `wp-control` :58903 | control tunnel | `-L 127.0.0.1:49203 → guest :49000` |
| 77959 | org worker 77931 | 2026-09-21T02:36:29Z | **`wp-linux-org`** :57352 | worker tunnel | `-R guest 127.0.0.1:49101 → host :49202` |
| 20550 | DuckTyper worker 18650 | 2026-09-23T02:25:51Z | `wp-control` :58903 | control tunnel | `-L 127.0.0.1:49103 → guest :49000` |
| 20552 | DuckTyper worker 18650 | 2026-09-23T02:25:51Z | `wp-linux-canary` :59510 | worker tunnel | `-R guest 127.0.0.1:49101 → host :49102` |

- **Every one is `ssh -N`**, meaning no remote command, so there is no call that could block.
  Each is a `ControlMaster=yes` with `ExitOnForwardFailure=yes`, `ConnectTimeout=5` and
  `ServerAliveInterval=3` × `ServerAliveCountMax=2`, so a dead peer drops the session in about
  9 s. Source: `internal/localci/worker_admission_host.go:567` (options), `:737` (control
  `-N … -L`), `:776` (worker `-N … -R`).
- **They carry live traffic.** Each worker listens on its proxy port (77931 on 49202, 18650 on
  49102) and holds established connections through its control tunnel (77931 → 49203 ×2,
  18650 → 49103 ×2). The org pair carried pipelines 96 and 97 in the last hour (STEPS-17).
- **Their age is the worker's `ENABLED` age.** Org worker observations end at `PREPARING`
  02:36:27Z and `ENABLED` 02:36:32Z on 2026-09-21. The tunnels opened between those two, and
  observations are written only on state changes. DuckTyper: `PREPARING` 02:25:50Z, tunnels
  02:25:51Z, `ENABLED` 02:25:54Z on 2026-09-23.
- **Correction to R-27 §1:** the org worker's second session goes to `wp-linux-org`, not
  `wp-control`.

So the "2-day session" is not a stall, and there is no reason to kill or restart anything.
R-27a still applies to the calls these tunnels carry and to every non-tunnel `ssh`, `git` and
HTTP call, which is where step 3 goes.

## 2. Timing baseline, last 20 PRs per repo

Tool `r27/baseline.py` (SHA-256 `04207db1…`), read-only over the GitHub API. For each PR's head
commit it reads: push time (repo `PushEvent`, falling back to the earliest check-suite),
Woodpecker pipeline created (first `ci/woodpecker/*` status), Woodpecker finished (first
terminal `ci/woodpecker/*` status), and `ci/zeo/*` posted (check-run `completed_at`). Outputs:
`baseline-zero-employee.json` (`58b97698…`), `baseline-ducktyper.json` (`d9240a88…`).

| phase (minutes) | zero-employee | DuckTyper |
|---|---|---|
| push → pipeline created | median 0.1, p95 0.5 (n=17) | median 0.1, p95 0.6 (n=19) |
| pipeline execution | 6.2 / 11.8 / 30.0 (n=3, the only complete ones) | **median 18.5, p95 51.5**, max 56.0 (n=16) |
| pipeline finished → `ci/zeo` posted | 0.8 / 19.8 / **2,310.8** (n=3) | **median 57.2, p95 774.8**, max 986.4 (n=15) |
| push → posted | 8.0 (PR 139) / 49.8 (131) / 2,322.7 (132) | **median 73.9, p95 795.0**, max 1,042.5 (n=16) |

What the numbers say:

1. **Getting to the pipeline is not the problem.** Webhook to pipeline takes under a minute in
   both repos.
2. **"Never finishes" is real and measurable.** **14 of the last 20 zero-employee PR heads carry
   a `ci/woodpecker/pr` status that never reached a terminal state**, 3 of 20 in DuckTyper.
   Example: PR 137 `3ce22ae7` went `pending` 12:54:07Z → `running` 16:34:07Z (2026-09-20) and
   has not changed since. That matches R-19's pipeline 45, which was killed after the capacity
   park; the kill was never reported to GitHub. A pipeline killed or lost after `running` leaves
   the PR pending forever. **That is R-27a's missing deadline, observed on GitHub.**
3. **Most of the wait is after the gate finishes.** DuckTyper runs its gate in a median of 18.5
   minutes, then waits a median of 57 minutes (p95 13 hours) for `ci/zeo/*`. That span is the
   controller: its cycle (a full clone per cycle, R-27 §1), holds and outages
   (`github_app.provider_unavailable`), and its poll cadence. zero-employee's 38-hour case
   (PR 132) was a controller hold, cleared by the act 7 retry.
4. **zero-employee cannot be scored against R-27c yet.** Only three PRs ran the current
   controller path end to end (8.0, 49.8 and 2,322.7 min). The rest predate it: before
   2026-09-19, `ci/zeo/runtime` was posted by a zeoci qualification made *before* the push, so
   push → posted reads as seconds. PR 139, the first run with nothing held, took 8.0 minutes,
   inside the 20-minute target.
5. Four DuckTyper heads show `ci/zeo` `action_required` (PR 132's terminal result for blocked
   or canceled qualifications). Two have a slightly negative "attest" (−0.5, −2.3), where a
   blocked result was posted before Woodpecker's own terminal status.

**Named as unknown:** the breakdown inside "finished → posted" (poll wait vs fetch vs
publication). Nothing records it today, which is R-27b's point. The first progress lines from
step 3 will measure it.

## Next

R-27a/b in `zero-employee` (server and worker), then the persistent mirror (R-27d.4), each
through qualification. Venue size and concurrency go to the operator as a ruling request with
these numbers.
