---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T0318Z-ZEO-RT-STEPS-20-outage-mirror-pr141-venue-request.md"
source_sha256: 9a23efeba52704d0b3e0325468bfd69ef9c62de73281115e8b458fbd85f41729
source_bytes: 5345
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-20 — controller outage 02:35Z; mirror qualified as PR 141; R-27d.5 venue ruling request

**Block:** `ZEO-RT-STEPS-20` · **Written:** 2026-09-23T03:18Z · **Status:** controller stopped, hold cleared, start refused by the classifier and needed from Rod; PR 141 open; ruling requested · **Rules:** R-27, R-22, R-21

## 1. The zero-employee controller stopped at 02:35Z (read 03:14Z)

The operator approved PR 140 at about 03:14Z; `rodriveracom:APPROVED@4e12d84b` was read back.
PR 140 had no `ci/zeo/runtime` because **the controller's last report was 02:34:10Z**.

- `server-ci/held/org-runtime-production-20260920-v1.json` (03:35 local = 02:35Z):
  `{"reason":"github_app.provider_unavailable","state":"BLOCKED"}`.
- `controller.stdout` ends with the same BLOCKED line. `launchctl print`: `state = not running`,
  `runs = 5`, `last exit code = 0`. `serve` wrote BLOCKED and returned; the job has no
  KeepAlive, so nothing restarted it.
- `github_app.provider_unavailable` has one source: `client.Do` returning a transport error, so
  no HTTP response at all (`github_client.go:76-77` at `6f26535b`; the client timeout is 15 s).
  A 4xx/5xx would read `provider_refused`. **It appears once in the controller's entire
  193 KB stdout.**
- At 03:15Z, `curl https://api.github.com/zen` returned 200 ×3 (0.02–0.20 s), and `gh` calls
  from this session had succeeded throughout.

**Reading:** one transient network failure stopped zero-employee CI for 40+ minutes. That is the
R-27 failure mode in the live gate.

**Acts:** `zeo ci server retry --policy org-runtime-production-20260920-v1` with the controller's
own qualified binary → exit 0; the hold directory is now empty. The cause was identified and gone,
so the retry was informed, not blind. `launchctl kickstart gui/501/org.zeroemployee.zeo.ci.controller.org.20260920`
was **refused by the session classifier ("Interfere With Workloads")**. It was not retried or
worked around (R-22 §2.8). *Needs Rod:* that one command.

**PR 140 does not cover this case.** Its transient exemption covers only its own deadline
errors. A transport error at discovery still holds and ends `serve`, which is what R-21b kept for
transport-class codes. R-27a ("the next cycle tries again once") argues for holding only after two
consecutive transport failures. Proposed as a small follow-up PR; noted here so PR 140's scope is
not overstated.

## 2. Mirror (R-27d.4): qualified, PR 141

Branch `principal/r27-fleet-mirror-20260923`, head **`3a15850698c881b2f8258cd08c7ab3fdb390ef6d`**
on main `0f8b6827`, separate from PR 140 (it touches only `fleet_freeze.go` plus its test and
fragment). Design: one persistent private bare mirror per remote at
`fleet-ci-mirror/<sha256(remote)[:32]>.git`. Fetch by exact SHA with the tips kept as
`refs/zeo/seen/<sha>` for negotiation, capped at 512, then `gc --auto`. Each candidate is bundled
from a throwaway repo borrowing objects via `alternates`. The mirror is flock-guarded and must be
private; credential handling, deadline, size bound and diagnostics are unchanged.

Tests against a real local remote: after a 20-commit history the second fetch adds ≤5 objects;
bundles clone and pass `fsck` with the mirror hidden; the ref cap holds; a symlinked mirror is refused.
The two existing real-git freeze tests pass unchanged.

zeoci: plan `ci-review-3a158506-v1`, digest `2a59dc1639bf4222779293dcef3d15ed499b18050606d7c4e2ceb522d37a756f`.
Request `3b451181e8c5218f36596609e77cf47043847fa87132208de5a5830359c1cf24`. **PASSED**
03:08:19Z → 03:15:33Z, `make verify GREEN`, 15 pass lines for the freeze tests, log `5d60d1ea…`.
Retired, receipt **`fe45c82247e9d2fa4928ecd031531624fd2dbd95c2265a7f62ec2cd3d3663fde`**.
Published through `zeo publish`. PR: <https://github.com/rodriveracom/zero-employee/pull/141>.

## 3. Ruling request R-27d.5: venue size and concurrency

The operator's decision under R-20; nothing was changed. Numbers read 2026-09-23 (`limactl list`
per LIMA_HOME, `sysctl`):

| venue | CPU | memory | disk | serves |
|---|---|---|---|---|
| `wp-control` | 1 | 2 GiB | 8 GiB | Woodpecker server, both gates |
| `wp-linux-canary` | 2 | 4 GiB | 8 GiB | DuckTyper agent |
| `wp-linux-org` | 4 | 8 GiB | 20 GiB | zero-employee agent 4 |
| `zeoci` | 2 | 4 GiB | 20 GiB | isolated qualifications |
| **host** | **12** | **64 GiB** | | also runs the app runtimes and agent sessions |

The CI VMs already take 9 of 12 CPUs. From STEPS-18: pipeline creation <1 min in both repos;
DuckTyper execution median 18.5 min, p95 51.5; zero-employee's recent executions 6.2 / 11.8 / 30.0
min. **The largest block of time is after execution**: DuckTyper finished → posted median 57 min,
p95 775 min. That is controller time (full clone per cycle, holds, outages like section 1), not
VM time.

**Recommendation:** no venue change yet. First land PR 140 and PR 141, re-pin (R-27e, the
operator's act), then read a day of `zeo-ci` progress lines. Those split "finished → posted" into
fetch, plan, publish and wait. If execution is still the bottleneck afterwards, the candidates are
`wp-linux-canary` 2 → 4 CPU for DuckTyper's renders (host 11/12 CPUs committed, which is tight),
or parallel candidate processing in the controller (code, ZEO-RT's, no venue change). The
operator decides; R-27c's 20-minute p95 target for zero-employee stands.
