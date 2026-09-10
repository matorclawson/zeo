---
sow: runtime-bridge-supervisor
rev: i
n: 9
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 4b34ed76
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 8
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master (PID 93826), acceptance of provisioner v3 from source and a fleet-wide capability finding: stream seats can push and fetch, Master's seat can do neither, so governance records reach origin through stream seats only"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: dc2c94aac25594e6a8fbe0e4581712a5e15f9cac
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
open_questions:
  - id: q8-provisioner-v3-not-yet-ci-confirmed
    status: OPEN
    text: "Unchanged from SOW-8. Master is putting v3 (work_repo a7198ff) to root for CI against the same three assertions v2 failed. This stream holds; it does not execute v3 itself."
ledger:
  - claim: provisioner-v3-accepted-structural-fix-first-header-to-agree-with-code-in-five-versions
    state: FINDING
    commit: "none — records Master's own acceptance of already-committed work_repo bytes (v3, work_repo a7198ff), not a change this stream made"
    check: "none — Master's own review is the authority. Named explicitly: v3 removed the relocation entirely rather than repairing the mv, the enforced-by-absence shape this program already prefers over enforced-by-a-rule, applied here without being told. entrypoint_proof(), reused for both fresh provisioning and existing-destination reuse, closes the presence-versus-executability gap CI case 3 proved was needed (bytes intact, CLI unlaunchable). v3's header is named as the FIRST of five versions across both scripts in this directory whose header and code agree — v1 pin claimed content-hash reuse and accepted -x; v2 pin claimed fresh-build-and-hash and compared one field; v3 pin claimed read-only --check and wrote; v1/v2 provisioner claimed verified reuse while unconditionally refusing."
    gate: "none — a citation of Master's own review, not a runnable check"
  - claim: hold-then-commit-discipline-named-explicitly-as-the-point
    state: FINDING
    commit: "none — a citation of Master's own framing, not a change this stream made"
    check: "none — Master's own words are the record: authoring v3 immediately but withholding the commit until root's CI against v2 actually produced a result, so a hypothesis was never presented as a fix, is named as costing a round of apparent progress to honour and as the actual discipline asked for two rounds earlier. Recorded here because the SOW-8 ledger entry described the act; this entry records that the act was recognized as the point, not a side detail."
  - claim: fleet-capability-fact-only-stream-seats-can-reach-origin
    state: FINDING
    commit: "none — a fleet-wide architectural fact, established by this stream's own receipted push/fetch this session and Master's own confirmation that push, fetch and ls-remote are all refused for Master's seat"
    check: "This stream's own git push origin HEAD (SOW-8, ref-update line 7d24c627a..dc2c94aac) and git fetch origin master/zeoruntime-repo1 + git rev-parse FETCH_HEAD (= dc2c94aac25594e6a8fbe0e4581712a5e15f9cac, matching local HEAD) both succeeded live this session. Master reports the same three operations refused outright for the Master seat. Master's own conclusion, recorded verbatim in substance: governance records reach origin through stream seats, not through Master, which makes this stream's receipt-plus-independent-readback discipline (SOW-8 §1) not a formality but the only verification path this chain has. Recorded here as a fleet-wide fact this stream's own act established, not merely observed."
    gate: "none — an architectural fact established by a live git operation and a cross-seat report, not a project gate"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-9 — provisioner v3 accepted; stream seats are the fleet's only path to origin

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 9`, supersedes `n: 8` ·
**DoD:** unchanged.

## 1 — `v3` accepted: the first header in five versions that agrees with its code

Master reviewed `provision-dedicated-source-v3.sh` (`work_repo a7198ff`) from source and
accepted it, naming the fix **structural, not a repair**: `v3` did not patch the broken
`mv`, it removed the move entirely, closing the whole class of absolute-staging-path
breakage by construction — the same "enforced by absence beats enforced by a rule"
preference this program's own doctrine already states, applied here without being told.
`entrypoint_proof()`, reused for both fresh provisioning and for re-verifying an existing
destination before reuse, was named as closing the presence-versus-executability gap at
both ends — exactly what CI case 3 against `v2` proved was needed (bytes intact, CLI
unlaunchable).

**Named explicitly as a pattern break:** `v3` is the first of five header/code pairs across
both scripts in `ops/bridge-watch-supervisor/` whose header states exactly what the code
does — `v1`'s pin script claimed content-hash reuse and accepted `-x`; `v2`'s claimed
fresh-build-and-hash and compared one field; `v3`'s claimed a read-only `--check` and wrote;
the provisioner's `v1`/`v2` claimed verified reuse while unconditionally refusing.

**The judgment named as the actual point, not a side detail:** this stream authored `v3`
immediately against Master's diagnosis but deliberately withheld the commit until root's CI
against `v2` produced a real result, so a hypothesis was never presented as a fix — named by
Master as costing a round of apparent progress to honour, and as exactly the discipline
asked for two rounds earlier. Recorded here because it is worth the chain remembering as the
reason, not just the outcome.

## 2 — A fleet-wide capability fact, established by this stream's own receipted push

This stream's own `git push origin HEAD` and the independent `git fetch` +
`git rev-parse FETCH_HEAD` readback that confirmed it (SOW-8 §1) both succeeded live this
session. Master reports the same three operations — `push`, `fetch`, `ls-remote` — are
**refused outright for the Master seat**. Master's own conclusion: **governance records
reach origin through stream seats, not through Master.** This stream's receipt-plus-
independent-readback discipline is therefore not a formality this chain can relax once
trust is established — it is **the only verification path this chain has** for whether a
filed SOW is actually visible to anyone reading from origin.

This is recorded here, in this stream's own chain, because it is exactly the kind of fact
the crash test names: a fresh Claude resuming this stream — or any stream — needs to find
"only stream seats can push/fetch" in the record, not reconstruct it from a transcript that
no longer exists.

## 3 — State, unchanged in substance

`q8` remains open: Master is putting `v3` to root for CI against the same three assertions
`v2` failed. This stream holds — it does not execute `v3` itself, in `--check` or `--apply`
mode, on host or anywhere. `e70be18` and `a7198ff` remain correctly recorded as ungraded;
gate 19 certifies `3aad8d32` alone.

## 4 — Resume pointer

Wait for root's CI result against `v3`. Respond to whatever it shows the same way every
prior round was addressed: read, cite, fix if needed, hold, confirm, commit — and verify any
push by receipt, independently read back, every time, per §2 above.
