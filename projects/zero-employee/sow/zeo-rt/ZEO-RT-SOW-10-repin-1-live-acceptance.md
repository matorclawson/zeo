---
sow: zeo-rt
rev: j
n: 10
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: i
requested_by: "operator 2026-09-23 item 1: finish re-pin 1 and file the live acceptance (worker tunnels at 15 minutes); R-31 (amended, sha256 6aaf656f) execution order 1"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-standing-main-e0892043-20260923
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: bdaa597c
last_head_work_repo: e0892043
issue_first: true
next_three_acts:
  - "item 3: signing identity (operator runs create-signing-identity-v2.sh, then prove-stable-grant-v2.sh) and its FINDING"
  - "item 4: re-pin 2 script from main f8606b9d plus item 3's fix"
  - "item 5: CI reliability ledger FINDING"
ledger:
  - claim: repin-1-live-on-all-four-jobs
    state: SHIPPED
    commit: zero-employee@e0892043
    check: "launchctl print, 18:09Z: all four jobs state = running, program = .../zeo-standing-main-e0892043-20260923/zeo-darwin-arm64; plists 5f6e3562 (org worker), b916e37b (org controller), 876ac475 (DuckTyper worker), 635b8390 (DuckTyper server) with KeepAlive = true; no hold files"
  - claim: acceptance-1-progress-lines-both-controllers
    state: SHIPPED
    commit: zero-employee@e0892043
    check: "org controller phase=cycle lines from 17:18:54Z, DuckTyper server from 17:52:40Z; all outcome=ok (evidence files)"
  - claim: acceptance-2-attested-end-to-end
    state: SHIPPED
    commit: zero-employee@e0892043
    check: "org publishes PASSED: main 675f265c (pipeline 114), PR 145 d163b873 (116), PR 146 2cdac3b4 (117), main 95f42c30 (118), PR 146 43ace107 (120); DuckTyper main e2648a9a (pipeline 103) PASSED at 18:07:09Z"
  - claim: acceptance-3-worker-tunnels-past-15-min
    state: SHIPPED
    commit: zero-employee@e0892043
    check: "both workers keep their original two ssh tunnels, ESTABLISHED, at 24-25 min (17:43Z) and at 50-51 min (18:09:41Z): org worker pid 50818 (ssh 50874, 50877), DuckTyper worker pid 51277 (ssh 51331, 51332); org worker logs about 60 passing checks every 5 min"
  - claim: acceptance-4-mirror-second-fetch-new-objects-only
    state: SHIPPED
    commit: zero-employee@e0892043
    check: "DuckTyper first fetch (main e2648a9a) 107.3 s -> pack of 38032 objects, 482562042 bytes; second fetch (PR 189 6fbe659d) 4.7 s -> +8 loose objects, 52 KiB"
  - claim: acceptance-5-no-hold-and-transport-recovers-alone
    state: SHIPPED
    commit: zero-employee@e0892043
    check: "no hold file on either controller since the re-pin; DuckTyper publish failed github_app.provider_unavailable at 17:58:44Z (one candidate BLOCKED for that cycle only) and published PASSED at 18:07:09Z with no human act"
---

# ZEO-RT-SOW-10: re-pin 1 is live; all five acceptance checks pass

Re-pin 1 (SOW-04's package: PRs 140-143, `KeepAlive: true`) took two operator runs:

- `repin-1-v2.sh` at 17:17:58Z: three jobs passed. The DuckTyper server rolled back on a macOS
  Removable Volumes prompt (SOW-09).
- `repin-1-ducktyper-server-v1.sh` at 17:50:45Z: PASS, with its first cycle at 17:52:40Z. There was
  no prompt, because the grant for this exact binary was already recorded.

## Acceptance (the five checks in SOW-04)

| # | check | result |
|---|---|---|
| 1 | Progress lines from both controllers | PASS. Org from 17:18:54Z; DuckTyper from 17:52:40Z. Every cycle `outcome=ok`. |
| 2 | One PR attested end to end on the new binary | PASS. Org: main `675f265c`, PR 145 `d163b873`, PR 146 `2cdac3b4` and `43ace107`, main `95f42c30`. DuckTyper: main `e2648a9a`. |
| 3 | Worker tunnels up past 15 minutes (the PR 143 bug) | PASS. Both workers keep their original two SSH tunnels, `ESTABLISHED` at about 25 and 51 minutes. |
| 4 | DuckTyper's second fetch transfers only new objects (PR 141) | PASS. The first fetch took 107 s and brought 38,032 objects (482 MB). The second took 4.7 s and brought 8 objects (52 KiB). |
| 5 | No hold on the first cycles | PASS. No hold on either controller. |

**First automatic recovery observed.** At 17:58:44Z the DuckTyper server's publish failed with
`github_app.provider_unavailable`. Under the old binary, that class of failure held the server
and stopped it until someone acted (SOW-02, SOW-07). Under PR 142 it blocked that one candidate for
one cycle, and the check published PASSED at 18:07:09Z with no human act.

## Still open (not part of re-pin 1)

- **Capacity:** R-31c retention (PR 144) arrives with re-pin 2.
- **Supervision and self-deploy:** PRs 145 and 146 arrive with re-pin 2.
- **Volume access:** each new build needs a new macOS Removable Volumes grant (SOW-09). That is
  item 3.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-10/`:
- the retry run log;
- worker tunnels at 18:09:41Z;
- org controller cycles and publishes;
- DuckTyper server phases;
- mirror counts;
- `launchctl print` for the four jobs.

`SHA256SUMS` covers them.
