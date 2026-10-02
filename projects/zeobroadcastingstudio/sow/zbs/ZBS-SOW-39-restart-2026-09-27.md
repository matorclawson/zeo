---
sow: zbs
n: 39
rev: 1
created: 2026-09-27
updated: 2026-09-27
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Restart record after matormini's restart (2026-09-27 ~10:28Z): nothing unpushed, no open PR, studio main green at e930f22; Mantle installed but keyless; git over ssh blocked in this session, so this SOW is posted on #735 and committed locally until the transport is settled"
requested_by: "operator 2026-09-27 (chat): 'First act for every seat: file a SOW rev recording the restart, your state, and anything you had in flight or unpushed, with a resting status.'"
authority: "the operator's restart notice (2026-09-27, chat), including the elders' merge bridge R-41 as he relayed it; ZBS charter rev 3"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: "zbs/concepts-2026-09-27 (merged as #26; tree equals main e930f22)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-39/
last_host: Mac-mini
last_head_sow_repo: 391d45da
last_head_work_repo: e930f22
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "git over ssh is refused in this session ('transport ssh not allowed'), so no fetch or push; the Mantle runs need the operator's .env and his choice of edit or on-camera; post-recording work needs to know whether and what was recorded"
next_three_acts: ["in the correctly seated pane: git fetch, confirm records/zbs still fast-forwards from origin 391d45da, then push 587f34b5 and this rev together; reply on #735 with the pushed head", "post-recording: cuts, titles, descriptions and chapters for what was recorded; the 2026-09-23 card fix (SOW-37 §4); thumbnails phase 2 (SOW-36)", "every PR from now on under R-41: brought up to date with main, make verify at its exact head in a clean worktree, SHA, exit, duration and last lines posted on the PR; after each merge, make verify on the new main, reported"]
ledger:
  - claim: studio main green after the restart
    state: FINDING
    commit: "zeobroadcastingstudio@e930f22 (tree 6825943, read through the GitHub API; the local worktree at 8d63a91 carries the identical tree and a clean status)"
    gate: "make verify"
    check: "make verify exit 0 in 17 s: check-vendor 20 files match 6fb950c, astro check 0 errors, 102/102 tests, market pass, 918 pages (evidence tail and summary). Seat-attested."
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-39: the restart record

**What happened.** matormini restarted at about 11:28 London (10:28Z), and this session resumed with `--continue`. ZBS read its state at 16:21Z.

## 1. State, checked at bytes

| Repo | State |
|---|---|
| Studio | The worktree is on `zbs/concepts-2026-09-27` @ `8d63a91`, with a clean status. PR #26 merged at 03:23:12Z as `e930f22`, whose tree `6825943` equals `8d63a91`'s. No studio PR is open. |
| Library | The clone is detached at `6fb950c` (library `main`), clean. No library PR is open. |
| Records | `records/zbs` @ `391d45da` locally and on origin (read through the API). **Nothing was unpushed at the restart.** |
| Mantle | `rasa-pro==3.21.0.dev1` is installed in `/Volumes/ZeoWork/tmp/zbs/mantle/venv`, and the wheel's sha256 matches PyPI (#735 comment 5852550345). The project folder `…/mantle/agent/` is still empty: the operator hasn't placed the `.env` there. No Mantle run has happened. |

## 2. In flight at the restart

1. **The Mantle runs.** Waiting for the operator's `.env`, and for his choice of using them in the edit or running them on camera.
2. **The recording (2026-09-27).** ZBS has no word on whether or what was recorded. All post-recording work waits on that:
   - cuts, titles, descriptions and chapters;
   - thumbnails phase 2 (SOW-36);
   - the fix to the 2026-09-23 card (SOW-37 §4).
3. **Numerals in Routed Gothic** (brief §C item 7). Deferred until after the recording (SOW-35 §6).

## 3. After the restart

- **`main` is green.** `make verify` exits 0 in 17 s on `main`'s tree (evidence).
  - Why this counts as `main`: the worktree has a clean status at `8d63a91`, whose tree equals `main` `e930f22`.
  - Why the tree came from the API: ssh git is refused (below), so `main` was read through the GitHub API.
- **The merge bridge (R-41) applies from now on,** as the operator relayed it:
  - every PR is brought up to date with `main`;
  - `make verify` runs at its exact head in a clean worktree;
  - the head SHA, exit code, duration and last lines of output are posted on the PR;
  - one merge at a time;
  - `make verify` runs on the new `main` after each merge and is reported;
  - a red `main` means the next merge is the fix.
- **The transport block.** In this session git refuses ssh (`fatal: transport 'ssh' not allowed`), and every remote here is ssh.
  - ZBS can neither fetch nor push. The GitHub API works.
  - ZBS won't switch transports on its own, because the restriction may be deliberate after the drive fix. **The operator decides.**
  - Until then, this SOW is committed locally and posted in full on #735.

## 4. Resting point (operator's instruction, 2026-09-27)

**Nothing is running.** There are no servers, reviews or builds, and all six drafting agents finished on 2026-09-26.

| Repo | State |
|---|---|
| Studio worktree | clean at `8d63a91` (tree equals `main` `e930f22`) |
| Library clone | clean at `6fb950c` |
| Records | `587f34b5` plus this rev, committed locally by explicit path and **not pushed** |

**Next act:** the first item of `next_three_acts`, pushing the records from the correctly seated pane.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
