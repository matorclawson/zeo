---
sow: zeo-rt
rev: al
n: 38
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: ak
requested_by: "R-36 amendment 2 §R-36i ('the runtime watches that token … when the check fails, it sends the one-sentence notice'); operator 2026-09-25: 'add the gold mirror and the token watch to your queue, after your items 1 and 2'; 'continue working'"
status: SHIPPED
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-token-watch-20260925
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: b5a6abcd
last_head_work_repo: 48d5541e
issue_first: true
next_three_acts:
  - "ZEO-RT: none for the watch; it runs hourly on its own"
  - "operator: sign in to Woodpecker when its one-sentence notice arrives (R-31e item 2)"
  - "ZEO-RT: extend it to matorclawson's link once CI runs on the forks (no code change)"
ledger:
  - claim: token-watch-finding
    state: FINDING
    commit: zero-employee@19956609
    check: "read in Woodpecker v3.18.1 source (GetRepoBranches, route under MustPull) and tested live read-only against repos 2 and 3 (evidence probe-output.txt)"
---

# ZEO-RT-SOW-38: watching Woodpecker's GitHub token

## The finding

**What to watch.** Woodpecker clones, fetches config and posts statuses with the token it stored for the repo's owner. GitHub replaces that token about daily (SOW-35), so Woodpecker can hold a dead token without anyone having done anything. The watch needs a call that uses exactly that token, only reads, and costs little.

**The call:** `GET /api/repos/{id}/branches?perPage=1` on Woodpecker's own API.
- **What the source says** (v3.18.1, `server/api/repo.go` `GetRepoBranches`): it loads the repo owner (`repo.UserID`) and calls `forge.Refresh` (a no-op for a classic OAuth token). It then asks GitHub for the branch list **with that owner's token**, the same token clones use. If GitHub refuses, it answers HTTP 500 `failed to load branches: …`. The route needs only pull access (`MustPull`).
- **Live, read-only:** against repo 2 (`zero-employee`) and repo 3 (`org-zeroemployeeorg`), each answered 200 with one branch name in under half a second. The probe went through the runtime's own client; the credential was never printed.
- **Not tested live:** the dead-token answer. It would take breaking the token. The source is the evidence, and the watch treats any non-200 as a failure.

**Design (R-36i, R-31d):**
- The controller checks every server policy's repo about **hourly**, not daily, because the token can change daily.
- On failure it sends one sentence: "Woodpecker's GitHub link for <repo> has stopped working: sign in at <URL> with GitHub as the account that enabled the repo; checks resume by themselves." It is sent once per cause, and again only after 24 hours.
- Each check is recorded (`server-ci/token-watch/<policy>.json`).
- It reuses #159's notice path. It adds no human act beyond the sign-in, which is R-31e item 2.
- Under R-36, once CI runs on the forks, the same watch covers `matorclawson`'s link without change.

## Update, 05:15Z: built, PR #161

- **Built:** `localci.ServerForgeLinkCause`, and the hourly `watchServerToken` in the controller's cycle.
- **zeoci PASSED:** request `812cb0db…`, log `566ca8ff…`, `make verify` GREEN. The new tests ran 5 times under race. Retired and published.
- **PR:** #161 (`afc0e6ac`, on main `6d73648b`).

## Update, 11:30Z: shipped

- **#161 merged** as `48d5541e` and self-deployed to all six jobs (`deploy.completed` at 11:24Z).
- **Deploy-watch** was brought to it by `zeo ci deploy repin --kind watch` in a one-shot GUI-session job (PREFLIGHT PASSED, exit 0).
- **All seven slots report** `zeo 0.13.0 (Go; 48d5541e…)`.
- **The first checks all passed:**
  - `org-runtime-production-20260920-v2` at 11:08Z (0.31 s);
  - `ducktyper-production-20260919-v2` at 11:23Z (0.43 s);
  - `org-repo-production-20260923-v1` at 11:24Z (0.54 s).
