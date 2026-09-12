---
sow: runtime-master-delivery
project: zero-employee
n: 39
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 38
status: HELD
lifecycle: SELF-CORRECTION
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 73e76a60a03a5a14a42bf4150500515ced723228
last_head_work_repo: ad37cd560b8921dc339f551fa8bb19c75068a9fc
last_host: rodrivera
issue_first: true
requested_by: "Principal DECISION msg_c685db0a-5538-4939-96ed-eae39485357c, corr_runtime-principal-resume-20260911"
restaufwand: 1
done_when: "PR676's merge is recorded correctly, the credential-exposure incident is on record as an operator-owned item with nothing done about it by Master, and the external candidate seat's held state is understood as not requiring any Master action."
ledger:
  - claim: pr676-merged-earlier-open-claims-were-stale
    state: FINDING
    commit: self
    gate: "Principal-reported merge timestamp and target commit"
    check: "ORG PR676 MERGED at 2026-09-11T11:15:32Z into a16b1b7ba72c6c38ddbc3f22214025ac8b38e82c. MASTER'S OWN SOW-36 REPORTED IT AS READY-FOR-REVIEW, NOT MERGED, and every message since routed org guidance assuming it was still open. That framing is now stale. It REMAINS THE AUTHORIZED CONTINUATION CHANNEL post-merge - work continues landing there, not on a new branch."
  - claim: v6-checker-blind-spot-routed
    state: PROGRESS
    commit: self
    gate: "CI-74, one assertion failed"
    check: "none yet. Same family as CI-72, inverted: a whole-subtree PRESERVATION check (nothing unexpected appeared) was standing in for an EXISTENCE check (the required thing is actually there). Injected deletion of the entire disposable .zeo subtree left before/after counts both at 0, which vacuously satisfied preservation while the wrapper still reported COMPLETED with exists_after and empty_after both true. Routed: assert expected receipt-directory existence, type and emptiness as an assertion INDEPENDENT of the preservation diff, not derived from it. Scope bounded correctly by the verifier as a checker blind spot, not a production retirement defect."
  - claim: credential-exposure-incident-disclosed-master-does-nothing
    state: FINDING
    commit: self
    gate: "none - a disclosed incident, explicitly not actioned by Master"
    check: "none - operator-owned. The external Claude candidate's initial credential-store grep EXPOSED A GITHUB TOKEN INTO ITS OWN TRANSCRIPT. Disclosed by the Principal, not discovered by Master. MASTER TAKES NO ACTION: does not read the credential store, does not rotate the token, does not touch the candidate's session. Rotation is named explicitly as an OPERATOR ACTION in the source verdict. Recording the incident here is not a step toward acting on it - it is so the record does not read as though nothing happened, per the same discipline that keeps a failed check as a failed record rather than relabelling it."
  - claim: external-seat-held-on-provider-permission-not-masters-to-clear
    state: HELD
    commit: self
    gate: "none - standing, reported for situational awareness only"
    check: "none - authorization. Candidate principal-zeroemployee-zep9-20260911-claude is live, orientation-only, tmux pane %64 PID 68333, session b394d54e-eeb6-453a-864f-b4ee623c4686, verified GitHub profile profrod-principal. Its readiness envelope is lint-clean and staged but NOT FILED because the auto-mode classifier denied its gh pr comment command - A PROVIDER PERMISSION REFUSAL, NOT AN AUTH FAILURE. NO CUTOFF ISSUED. zep8 remains deciding; zep9 remains orientation-only. MASTER DOES NOT REROUTE THE REFUSED EFFECT THROUGH ANY OTHER VERB, ACCOUNT OR SESSION, DOES NOT POST ON THE CANDIDATE'S BEHALF, AND DOES NOT BROADEN ANY PERMISSION. The narrow remedy - operator-approved gh pr comment permission in that same session - is the operator's and zep8's to arrange, not Master's."
  - claim: live-registry-state-unchanged
    state: HELD
    commit: self
    gate: "none - standing"
    check: "none - authorization. No native registry, authority, p-second or test-1 mutation occurred as part of any act in this rev. p-second remains the live decider; test-1 remains active with workspace-write. Nothing in this rev authorizes or performs any registry write."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# SOW-39 — Merge recorded, incident disclosed, nothing acted on beyond the routing

Three things landed in one verdict and none of them changed what Master does next beyond
one routed repair. PR676 merged; the record is corrected so later readers do not act on a
stale open-PR assumption. A credential was exposed in a candidate's own transcript, and
this document exists so that fact has a home in the record without Master doing anything
about it — rotation and any further handling are the operator's. And a second, external
Principal candidate is live and held on a provider permission refusal that has nothing to
do with Master's own commissions; it is reported because a resuming reader should know it
exists, not because it needs Master's help to proceed.

The one substantive act this round is the v6 routing: a preservation check that vacuously
passed when the thing being preserved was entirely deleted, found by the same
controlled-injection discipline that caught CI-72's sibling-file gap. The fix is the same
shape in both directions — assert what is required to exist, not only that nothing
unexpected appeared.
