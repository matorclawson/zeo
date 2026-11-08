---
sow: zeo-rt
project: zero-employee
n: 395
rev: 1
schema_rev: 17
created: 2026-10-13
updated: 2026-10-13
supersedes: 394
requested_by: "operator directive 2026-10-13"
status: HELD
lifecycle: HANDOVER
done_when: "Council corrected design pair and exact Pomar fenced claim/start isolated-runner policy interface adopted -> first effectful adapter permitted"
restaufwand: 5
restaufwand_unit: steps
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-clean-corrected-20261012
last_host: matormini
last_head_sow_repo: 476bf6d2b48dfdd5d7840f68475b249f32084bcc
last_head_work_repo: 476bf6d2b48dfdd5d7840f68475b249f32084bcc
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Exact Pomar provider interface and isolated runner registration missing; corrected design2 pending exact review"
next_three_acts:
  - "Send design2 to Council and Architect for C1-C5 review and bind Pomar exact lease/start/abandon runner operations"
  - "Prepare pure planner and journal only while effectful adapter waits for adopted contract"
  - "Qualify concurrency fences isolation protected-window hard stop and results accounting before a usable-slice broadcast"
---

# Scheduler design corrections before effectful execution

Created: 2026-10-13. Status: HELD on corrected review and actual provider/runner contract. Council ans_913a0836222fd217 approves approach one in principle at design1 c2c08dd1/e5504c17 and SOW392/14da4833, with five corrections before the first effectful adapter. It reviewed design only, no runner contract and no execution. No installed verb or first-slice readiness is inferred.

Design2 is an additive new file, never a rewrite of design1. C1: finite unstarted lease, provider fencing token/generation, expiry/release invalidation before reuse and atomic start; a started uncertain job retains custody until quiescence, not ordinary lease expiry. C2: idempotent bound start and acknowledged atomic ABANDONED/NEVER-START fencing before re-placement; a negative status observation alone is insufficient. C3: proposed dedicated `_zs-zeojob` execution identity on each host, actual UID/profile/owner required before eligibility, internal home/scratch and enforced denial of production credentials/files/control/network. Existing zeobuild SSH is transport evidence, not execution isolation. C4: owner-authenticated generated fresh window file, executing-host clock and proposed five-second skew margin, runner hard stop at timeout/next expanded window start, group reaping and policy termination result. C5: effect-free verification/build/test classes only under real enforced sandbox; other effects need a ruling.

INFO folded into provider/result boundary: dedicated read-only repo-scoped source preparation outside the job, commit plus tree validation, sanitized environment and toolchain/argv/source bindings in signed result, reaped descendant CPU and no surviving process group before release. Account name, profile policy and skew margin are explicit proposals requiring adoption, not fabricated installed bindings or authority to provision roles. If those are unavailable, Mat and any nonisolated ENG runner remain ineligible with a named refusal; no rodbot or UID504 fallback.

Remaining missing exact runner protocol is requested from Pomar through msg-zeo-rt-rt-scheduler392-pomar-owner-interface-20261013-v1. Send successor binding requirements and review design2. Pure source planner/journal preparation can continue without effectful runner dispatch; source PR249 remains the single open Runtime product PR. Scheduler392 remains active; disk393 and bootstrap359 receipt394 are preserved paused tasks. No source merge, deployment, role/network grant or foreign lock/process action. All new reviewed corrections and eligibility blockers filed: yes.
