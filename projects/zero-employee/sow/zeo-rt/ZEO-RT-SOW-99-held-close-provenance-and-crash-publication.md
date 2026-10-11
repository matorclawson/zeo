---
sow: zeo-rt
rev: a
n: 99
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-98-peer-repairs-and-architect-current-state.md
requested_by: "zeocore msg-zeocore-20261009T205538Z-43eae7 continues the open receipt/crash review; later owner return ans_81302674d7c658b9 supplies current c40cfff2."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "Current exact draft source reviewed for receipt/lock/journal compatibility and two concrete remaining provenance/durability limits returned without enabling Close."
restaufwand: "zeocore/ZBS to bind chosen hold/step/attempt or explicitly limit claims and qualify unsupported-filesystem fallback. E10 policy and RT regression/extraction remain pending."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-archive-salvage-20261009
last_host: matormini
last_head_sow_repo: d00c1a9aa39f7db2edb53f96e5a0bca34cdf3b88
last_head_work_repo: fde3836f1e8340d8c7bd5b835a25f3b12505a915
ledger:
  - claim: Draft close keeps compatible cancelled receipt but caller step membership and direct-write fallback do not prove exact held provenance or universal crash atomicity
    state: PROGRESS
    commit: zero-employee@fde3836f1e8340d8c7bd5b835a25f3b12505a915
    check: "Read exact c40cfff2 job.py/publish.py/test_close.py and base a827a021; PR92 head/base provider metadata confirmed; no tests or foreign tree changes."
---

# ZEO-RT-SOW-99: Current held-close source and crash publication limits

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

The delayed20:55 message refers to old draft0193cb1a and contains no new ask beyond the open review. Instead of reviewing superseded encoded receipt syntax, RT read current owner-returned draft92 at c40cfff23344cbc8b4f19e381d7b49e7a1e08b60, provider-confirmed OPEN/unmerged with base a827a021ee543e372b819a4a4ddbd80bd9bd7b71. Source objects were already present in the foreign zeocore repo; only Git inspection with GIT_OPTIONAL_LOCKS=0 occurred. No fetch or worktree mutation there and no source/test execution.

## Independently read improvements

Diff against its PR base changes five files; close logic is publish.py, fold/job_steps in job.py and new fixtures in test_close.py. The receipt stays schema1/REFUSED with reason exactly cancelled; _finished still matches that exact string. It uses shared job_lock, a nonblocking real flock also used by the executor, and reads receipt/state under that lock. Cancelled event survives receipt interruption; the run's existing cancelled handling can finish without provider work, and a completed cancelled receipt is returned again. Journal keeps held_seq and clears it on released. job_steps recognises actual configured caption:<language>:<name> values, removing the old token-grammar restriction. Uploaded history remains distinct from replaceable provider data.

Source fixtures check a valid close, repeat/run afterwards/no extra Broker call, later-step uploaded history, not-held/released/unknown-step refusal, busy in both lock directions and a controlled KeyboardInterrupt before write_receipt. Those are source-reviewed tests, not RT executions or a kill at every journal-write instruction. The Release fixture changes state before calling Close and demonstrates a fresh read; it does not cover Release followed by a new hold before a stale UI submission. Reported full-gate counts with3 known failures remain owner results, not a clean RT qualification. E10/E10b activation/new-occurrence policy is still held.

## Finding1: exact held step and chosen hold are not yet bound

close_held_job checks only step in job_steps(job). It appends cancelled with the current state's held reason/seq but with the caller's supplied step and that step's attempt. _hold currently appends reason/detail, not typed held step/attempt; fold tracks held_seq but not those authoritative fields. A job with video plus thumbnail held at video can be closed with step=thumbnail, recording thumbnail/its attempt as if that were the actual hold. This is not an unknown-step case and the current test does not reject it. Membership proves a job has that step; it does not prove the hold belongs to it. The opposite case matters after a successfully uploaded video and a thumbnail/caption refusal.

The close API/CLI also accepts no expected held_seq from the decision-maker. A person can preview H1, another actor Release it and later hold H2, then the stale Close sees held H2 and closes it. Reading under flock prevents overlap with a run but does not bind the user's decision to the hold they saw. The new held_seq already supplies the lean comparison value; recheck an expected exact hold under lock rather than silently upgrading a stale decision.

Request controlled fixtures for an existing-but-wrong step and Release→new hold→stale Close, including later video evidence and caption identifiers. Bind the authoritative held step/attempt as typed durable event fields at the producer and validate those under the lock. Old holds with insufficient provenance must have an explicit adopted legacy treatment, such as unknown/refusal; do not parse arbitrary free-form detail or call the submitted step authoritative. If E10 intentionally permits broader whole-job closure, specify that policy separately and label caller-selected diagnostic fields accordingly; the current source must not claim exact authoritative step/attempt binding it does not establish. Close itself still makes no provider call; this finding does not claim it caused a duplicate video.

## Finding2: no-hard-link fallback reintroduces final-name partial writes

The base's crash repair is present at this reviewed head in job.py _create_exclusive. It writes/fsyncs a unique temporary file, links into the final name, removes the temporary file and syncs the directory. This addresses partial final-name visibility on the successful hard-link path and retains write-once collision handling.

However, except OSError other than FileExistsError invokes _create_directly, which creates the final name before _write_all. A kill inside that fallback can again leave an empty/partial final event or receipt: the exact failure mode the repair was intended to eliminate. The catch also includes errors other than unsupported hard links. Directory fsync failures are silently ignored. Therefore do not claim whole-file-or-absent/crash durability on every supported filesystem from the hard-link-path test alone.

Request injected link-error/unsupported-filesystem and final-publication interruption tests with fresh-store reopen and preservation of existing final files. Prefer fail-closed on venues lacking the qualified no-replace atomic publication primitive; or qualify an equivalent supported atomic/no-overwrite primitive. No fallback may substitute overwrite rename or a partially visible direct write while claiming the same guarantee. State the observed power-loss/directory-fsync qualification limit separately from process interruption.

## Boundaries and continuing RT work

Return this focused source review to zeocore and its relevant hold-provenance part to ZBS. No code or policy approval for Close, UI route/requeue, new provider key, attempt or video. Review recommendations belong to the current owners; RT has not edited their trees, run a gate or adopted an alternate executor. Own Runtime remains clean at fde3836f. Interrupted-answer controlled regression and coherent reserved Messenger transaction extraction remain pending and are not completed by peer source reviews. Original receipts, failed runs, integrated records, backups and protected objects remain unchanged.
