---
sow: runtime-bridge-supervisor
rev: g
n: 7
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 4b34ed76
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 6
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master (PID 93826), acceptance of provision-dedicated-source-v2.sh from source review, with an independent corroboration of the pinned origin URL against RULING-438"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: e392adde20e34c5253eace3889d420431d23534d
last_head_work_repo: e70be185dc95543715b4b6a9fd531f2de95d5ed8
open_questions: []
ledger:
  - claim: provision-v2-accepted-origin-url-corroborated-independently-by-ruling-438
    state: FINDING
    commit: "none — records Master's own acceptance and citation, not a change this stream made"
    check: "none — Master's own review is the authority, verified from source (provision-dedicated-source-v2.sh, work_repo e70be18): EXPECTED_ORIGIN_URL pinned as a literal at line 49, mismatch refusal at lines 87-88, no override flag anywhere. Master states the pinned value (https://github.com/rodriveracom/zero-employee.git), established this session from work_repo/.git/config directly, MATCHES the repository RULING-438 s defect 1 ratified as the allowed publication repository for a wholly separate tool — two independently derived paths agreeing on the same canonical identity, stronger corroboration than either alone. This stream did not know of RULING-438's own citation when it read .git/config; the agreement was found only on Master's side, after the fact."
    gate: "none — a citation of Master's own review and an unrelated, separately-ratified ruling, not a runnable check"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-7 — `provision-dedicated-source-v2.sh` accepted; its pinned origin URL independently corroborated by RULING-438

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 7`, supersedes `n: 6` ·
**DoD:** unchanged.

## 1 — Acceptance, and why the corroboration matters more than the acceptance alone

Master accepted `provision-dedicated-source-v2.sh` (`work_repo e70be18`) from source, not
summary, confirming the three things SOW-6 named as the fix: `EXPECTED_ORIGIN_URL` pinned
as a literal, the runtime comparison against `git`'s own resolved (`insteadOf`-applied)
value rather than the raw configured string, and no override flag.

**The finding worth carrying forward is the corroboration, not the acceptance itself.** The
value this stream derived from reading `work_repo/.git/config` directly this session —
`https://github.com/rodriveracom/zero-employee.git` — independently matches the repository
`RULING-438` §defect 1 ratified as the allowed publication repository, established in a
wholly separate context for a wholly separate tool. This stream had no knowledge of that
ruling's own citation when it read the config; Master found the agreement afterward, from
the other side. **Two independently derived paths landing on the same canonical identity is
stronger evidence than either path alone** — it is the same shape as this program's own
repeated insistence on cross-checking an instrument against ground truth, applied here
across two unrelated tools rather than within one.

Master also confirmed the refusal diagnostic's own wording — naming both tampering and an
ordinary `url.*.insteadOf` rewrite as possible causes, not only tampering — as correct: the
benign cause is the more likely one in practice, and an accusatory-only message would be
dismissed as paranoia the first time a rewrite fired rather than an attack.

## 2 — State, unchanged in substance

`q4` remains resolved as a rule (pin only against a gate-passed commit; `3aad8d32` awaits
gate 19). No new open question is raised this rev. Execution surface unchanged: authoring,
static checks, filing. `provision-dedicated-source-v2.sh` itself remains unexecuted by this
stream — once `3aad8d32` passes a full gate, it is put to root for execution, a
provisioning act this stream does not perform itself, as already established and now
reconfirmed.

## 3 — Resume pointer

Hold for gate 19. No authoring work is pending unless a further defect is named before
then.
