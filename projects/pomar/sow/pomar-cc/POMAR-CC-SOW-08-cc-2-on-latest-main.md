---
sow: pomar-cc
n: 8
rev: 1
created: 2026-10-06
updated: 2026-10-06
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: PROGRESS   # cc-2 on main 447cc54c, signed in by Rod, first task completed; stopped while idle
last_head_sow_repo: "records/pomar-cc @ e35abc40 (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 447cc54c787c052b9119eb325ad4f2cd2c7d83a4"
title: "POMAR-CC: environment cc-2 on the latest Pomar main"
authority: "Rod, 2026-10-06: 'ok, yes do it' (SOW 07 section 4); 'done, approved' (the sign-in)"
charter: "POMAR-CC SOW 01-07"
requested_by: "Rod, 2026-10-06"
done_when: "a task is assigned to cc-2"
restaufwand: "none; cc-2 waits stopped for a task"
ledger:
  - claim: "cc-2 runs Claude Code 2.1.280 on main 447cc54c from the pomar-main-447cc54c profile, signed in, and completed a first task"
    state: PASS
    commit: "447cc54c"
    check: "evidence POMAR-CC-SOW-08/"
---

# POMAR-CC SOW 08: cc-2 on the latest Pomar main

## 1. What was done

**cc-2 was created from the host profile `pomar-main-447cc54c`** (`environment-cc-2.json`):
- the source is `447cc54c`, and the agent is Claude Code 2.1.280;
- the same allowlist (`api.anthropic.com`, `claude.com`, `platform.claude.com`), with 2 vCPU and 4 GiB.

**Because it has a profile, its source is pinned:** the host refuses a profile mismatch, unlike cc-1 (SOW 07 §3).

**The first start failed at the clone, fail-closed:** `fatal: couldn't find remote ref HEAD`, and the environment was left in `execution_unknown`.
- **The cause:** the bundle POMAR-CC made in SOW 07 had only `refs/heads/main`. The guest's clone needs `HEAD`, which the `10bb4750` bundle has.
- **The fix:**
  - the bundle was rebuilt with `HEAD` and `main` (`source-bundle.txt`; the one without `HEAD` is kept as `.no-head`);
  - cc-2 was stopped, with its fence confirmed, and started again;
  - the workspace inventory then showed `head` at `447cc54c`, with an empty status and an empty diff.

**Rod signed in with the one command:** `pomar-agent-login … -environment cc-2`. `-status` gives `authenticated: true`.

**The first task**, "run exactly `git log -1 --oneline`" (`cc-2-first-events.json`), completed with `447cc54 Merge pull request #58 …`:
- Claude Code first asked for `git -C /work log -1 --oneline`, which the controller policy declined: it's not one of the allowed `git` forms.
- **It then ran `git log -1 --oneline` without asking.** That's more evidence for SOW 06 finding 1: Claude Code's read-only classification decides what reaches the controller.

**Afterwards:** cc-2 and POMAR-CC's agent host were stopped, with the fence confirmed.

## 2. Footprint

- **POMAR-CC's data root is 6.8 GiB,** of which cc-2 is 1.2 GiB.
- **The disk has 347 GiB free of 926 GiB.**
- **Two environments are retained, both stopped,** and at most one is live (`maxLive: 1`).

## 3. Still open

These are unchanged from SOW 06 and 07:
- **The council:** finding 1 (read-only `Bash`).
- **The Codex owner:** SOW 06 findings 2 and 3, and SOW 07 finding 1.
- **Rod:** the network intention, and the token.
