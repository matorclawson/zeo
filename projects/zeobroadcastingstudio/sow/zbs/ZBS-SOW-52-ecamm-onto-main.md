---
sow: zbs
n: 52
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Ecamm bridge onto main (PR #38 landed on #37's merged branch) and self-registration with Ecamm (studio PR #39)"
requested_by: "operator 2026-09-30 (chat): 'zbs is running in matormini, but ecamm is running on the imac, also we merge the pr. Can we keep this setup … right now under remote control i only see the elgato stream deck. I imagine we must install something?'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-51-ecamm-follows-cues.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#39); the live tailnet studio on 4397 serves /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs detached at 219226d"
branch: zbs/ecamm-to-main-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-52/
last_host: Mac-mini
last_head_sow_repo: 68785a36
last_head_work_repo: 219226d
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #39 needs the operator's merge; the scenes Studio Camera / Studio Stage are the operator's to create in Ecamm"
next_three_acts: ["after the operator names the scenes: observe and record one camera → stage → camera round trip", "after #39 merges: make verify on main (R-41)", "the operator's decision on the screensaver scenes at f/1.4, 26 mm (SOW-49 §2)"]
ledger:
  - claim: The Ecamm bridge was not on main after #38 merged
    state: FINDING
    commit: "zeobroadcastingstudio@4fe88c4"
    gate: "git merge-base --is-ancestor 89562e4 origin/main"
    check: "NOT on main: #38 merged into #37's branch 93 s after #37 merged; carried to main by #39 (cherry-pick 199f300, clean)"
  - claim: The studio registers itself with Ecamm; approval needs no click by default
    state: SHIPPED
    commit: 219226d
    gate: "live probe + make verify (R-41, clean worktree)"
    check: "Not Found → getInfo → Allowed; the live bridge is ready and reads Ecamm's scenes; exit 0 in 25 s, 120/120"
  - claim: A real scene switch on the set
    state: OPEN
    gate: "the operator names the scenes Studio Camera / Studio Stage"
    check: "not yet observed"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-52: the Ecamm bridge onto main, and registration

## 1. #38 missed main

#38 was stacked on #37's branch. The operator merged #37 into main, then #38 into #37's branch 93 seconds later, so main never got the bridge.

This is the case ZBS's check-before-push rule covers, one step later: a stacked PR must be retargeted to main as soon as its base merges. ZBS said "it retargets to main once #37 merges" but had no way to act between the two merges.

**The lesson:** don't stack PRs for this operator. Branch each PR from main, even when that means waiting for the first PR to merge. Studio PR #39 carries the commit onto main (a clean cherry-pick) with the fix below.

## 2. Registration

The operator saw only the Stream Deck in Ecamm → Settings → Remote Control.
- **Cause:** Ecamm answers `Not Found` until a client makes a real request, and the #38 bridge asked only `getConnectionStatus`.
- **Probe (`probe.txt`):** one `getInfo`, and the answer turned to `Allowed` with no click.
- **Change:** the bridge now sends that `getInfo` itself.
- **Live result:** the bridge is `ready` and reads the scenes "Default Scene" and "New Scene" (`ecamm-status-live-ready.json`).

**The operator's question.** The Mac mini and iMac setup stays as it is. Nothing is installed: the two find each other on the local network.

## 3. Open

The two scenes still need their names in Ecamm, and then a real switch needs to be observed on the set.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
