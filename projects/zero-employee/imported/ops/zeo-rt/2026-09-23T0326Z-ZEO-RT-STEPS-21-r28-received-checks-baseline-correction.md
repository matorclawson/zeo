---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T0326Z-ZEO-RT-STEPS-21-r28-received-checks-baseline-correction.md"
source_sha256: 95b47dd7bde4e0d4593e712de0ce8e28eacc52e9def593c0173bc4a528f03d56
source_bytes: 7057
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-21 — R-28 received; PR 140 retry semantics; required checks; the DuckTyper baseline, corrected

**Block:** `ZEO-RT-STEPS-21` · **Written:** 2026-09-23T03:26Z · **Status:** R-28 steps 1, 3 and 5 answered; step 2 in progress · **Rules:** R-28 (committed `8c5ae901`, SHA-256 `72b2a545…` verified as received), R-27, R-9

## R-28 received

The text hashed to the stated `72b2a545` as pasted; committed as `rulings/R-28-no-human-restart.md`
with `shasum -c` OK. It replaces my "hold after two in a row" proposal. That proposal's commit
(`f3940157` on local branch `principal/r27-transport-retry-20260923`) was never pushed and is
superseded.

Live state at receipt: the zero-employee controller has been held since 03:20Z with
`ci.github_source_observation_changed`. That hold is mine: I merged PR 140 (03:20:15Z,
`05db929c`) while PR 141 was open, and the live controller runs the pre-R-21 binary `6f26535b`,
whose predicate treats a stale PR base as a global abort. I knew that and did not refresh
PR 141 first. Recovery under way: PR 141's branch was merged with main (`8f814bf7`) and is being
re-qualified. After that: publish, `ci server retry`, and a controller start from the operator,
because the classifier refuses mine.

## R-28 step 1: does a candidate that hits its deadline get retried? Yes

From PR 140's code (`server_lifecycle.go` at `05db929c`):

- A `BLOCKED` result is never stored as a stop. Every tick re-runs discovery, and every
  candidate whose discovery state is empty goes through `processServerCandidate` again with a
  **fresh** deadline (`candidateTimeout()`). A candidate blocked at `dispatch`, `fetch`, `plan`
  or `publish` is therefore tried again on the very next cycle, every cycle, until it succeeds.
  `TestServerCandidateDeadlineNamesStepAndPassContinues` shows the blocked candidate being
  followed by normal processing.
- An **execution** deadline differs by design. The pipeline is dispatched again once
  (generation `deadline-retry`). After that, each cycle still re-reads the pipeline, and the
  moment it finishes, the normal observe-and-publish path runs. What stops is only further
  re-dispatching. The check stays `action_required` until a qualified receipt replaces it.
- **Main is never re-dispatched** (accepted in R-28 §1). It is loud in three places: the
  candidate reads `BLOCKED ci.server_deadline_exceeded deadline_step=execution` in every report;
  a `zeo-ci phase=execution … state=BLOCKED` progress line prints every cycle; and main's
  `ci/zeo/*` check is `action_required`. Once R-28a's notification path exists, it should also
  cover a main execution block; noted for that PR.

## R-28 step 3 (R-28b): required checks, read-only

`gh api repos/<repo>/rulesets` (parents included) and each ruleset read. There is no classic
branch protection on `main` in either repo (404).

| repo | ruleset | enforcement | required status contexts | bypass |
|---|---|---|---|---|
| zero-employee | 21196807 `main` | active | **`ci/zeo/runtime`**, integration 4796237 | none |
| ducktyper | 21196763 `main` | active | **`ci/zeo/ducktyper`**, integration 4796237 | none |

Other rules in both: deletion, non_fast_forward, pull_request.
**`ci/woodpecker/pr` is not required in either repo.** A hung Woodpecker status cannot block a
merge. The required gate is already the runtime's own `ci/zeo/*` check from App 4796237, which is
the elders' recommendation. No ruleset decision is needed.

## R-28 step 5: is DuckTyper's 13 h p95 caused by holds? No. The figure was my measurement error

**Correction to STEPS-18.** Its "pipeline finished → `ci/zeo` posted" phase used the check run's
`completed_at`. For server plans the controller re-publishes every cycle, and each re-publication
sets `completed_at` to now (`publishCI`, `internal/delivery/local_ci.go`, the
`p.Server.Source != nil` branch). So `completed_at` is the **last** re-publication, not the first
posting, and STEPS-18's "finished → posted" and "push → posted" figures are inflated. Example:
PR 176 is `PASSED` in the controller's reports from 06:58Z on 2026-09-21 (19 min after push),
while STEPS-18 said 612 min.

**Recomputed from the DuckTyper controller's own reports**: 3,994 timed reports across
`server-launchd.stdout` before and after the move; read-only per R-9. For each PR head: push time
→ the first report with that head `PASSED` or `FAILED`. Output
`r27/ducktyper-baseline-from-reports.txt` (SHA-256 `da646bc6…`).

- **Heads that reached a result: n = 11, median 20.5 min**, p95 376 min, max 376 min. The one
  outlier, PR 167 (376 min), was pushed 09-20 18:56Z; the log starts 09-21 01:10Z, so the server
  was probably not serving yet. Without it, the worst is PR 168 at 68.5 min (25 min of
  `ci.server_outcome_unavailable`).
- **Holds:** the server printed 6 BLOCKED tick lines in total. Only one long silence exists:
  09-22 09:22Z → 09-23 02:25Z (17 h), a hold (`ci.server_lifecycle_requires_retry` repeated),
  ended by the move. It explains **one** PR: 183.
- **The real tail is heads that never reach a result.** Of 20: 183 and 185 (blocked now), 177 and
  178 (blocked until superseded), and 171–175 (closed without a result, never blocked). The
  dominant reason is **`ci.server_source_capacity_refused`: 856 BLOCKED candidate lines**. Next
  are `seatprofile.document_unavailable` (62), `ci.server_outcome_unavailable` (22) and
  `ci.server_leaf_invalid` (12).

**Why capacity blocks, and keeps blocking.** DuckTyper's policy `ducktyper-production-20260919-v2`:
`max_source_bytes` 1 GiB, `max_stored_source_bytes` 4 GiB. Admission refuses when stored bytes
exceed `max_stored - max_source` = 3 GiB (`server_lifecycle.go`, the `used >` check). Now:
**7 stored request bundles, 3,376,869,137 bytes (~480 MB each)**, and nothing prunes a finished
request's bundle. So after about six DuckTyper requests the controller refuses every new
candidate, permanently: CI that never finishes, in R-27's terms, and neither PR 140 nor PR 141
addresses it. **PRs 183 and 185 are blocked on it now.**

- Immediate relief means removing old request bundles in DuckTyper's runtime root. That root is
  DuckTyper's under R-9, and deletions are the operator's; *Needs Rod*.
- The lasting fix is code: retain a request's source bundle only until its receipt is
  published or superseded, then release its bytes. It belongs with R-28a or right after it.
  Ruling requested (below).

zero-employee has only three PRs on the current controller path (131, 132, 139). Its STEPS-18
figures carry the same `completed_at` inflation, so they are not used for R-27c grading. The
re-baseline R-28 §3.7 orders, a week after the re-pin, will measure first terminal from the
controllers' reports, not from `completed_at`.

## Requests

1. **Operator (DuckTyper root, R-9):** free DuckTyper's source quota. List of the 7 bundles
   with sizes on request; nothing touched.
2. **Elders:** may the source-bundle retention fix ride in the R-28a PR (same "never waits
   forever" class), or should it be its own PR after it?
