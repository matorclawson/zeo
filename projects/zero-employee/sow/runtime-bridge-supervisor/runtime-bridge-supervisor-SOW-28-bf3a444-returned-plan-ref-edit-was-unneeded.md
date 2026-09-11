---
sow: runtime-bridge-supervisor
rev: ab
n: 28
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 4f4355fe
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 27
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826): return of work_repo bf3a444. Master's own instruction that produced SOW-27 was itself wrong, not merely the artifact identity: gate 32 had already cited the v2 harness under its correct, existing filename and content, so no plan-reference defect existed to fix. Editing that already-consumed instrument's header a second time, even to a new incremented file's own metadata, repeated the class of act SOW-26 corrected two rounds earlier -- caused this time by an unverified relay, named by Master as Master's own error. Required: restore the consumed bytes; a genuinely new report reference, if ever needed, goes in a new incremented artifact, never a header rewrite of an already-cited one"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 954b4ac3a8666f2d35be9cb13b5bd581afb3d99a
last_head_work_repo: 60b134150cae1deec226db2767435ad4c6d19022
open_questions:
  - id: q14-ruling444-declaration-home
    status: OPEN
    text: "Carried unchanged since SOW-17. No new information this rev."
  - id: q20-scripts-not-yet-proven-by-real-launchd
    status: OPEN
    text: "Carried unchanged. Unaffected by this rev's pure revert."
  - id: q23-push-blocked-origin-is-behind
    status: OPEN
    text: "Carried unchanged from SOW-27. This rev's own commits (work_repo 60b1341, this SOW) are also local-only, not pushed, per the same standing checkpoint plus Master's own explicit reiteration this rev to commit locally."
ledger:
  - claim: bf3a444-returned-v2-harness-restored-to-fdbfedee
    state: SHIPPED
    commit: work_repo 60b1341
    check: "git diff fdbfedee HEAD -- ops/bridge-watch-supervisor/bridgewatch-uninstall-v3-guest-harness-test-v2.sh, run live this session against the committed blob, is empty -- byte-identical to the exact bytes gate 32 already cited under this file's own existing name. bash -n exits 0. git status confirms bridgewatch-uninstall-v3.sh, the proven production script, carries no change and was never touched by either the SOW-27 edit or this return."
    gate: "none -- a direct diff against the exact prior-cited commit, and a parse-only check; nothing executed"
  - claim: distinction-preserved-plan-pointer-vs-historical-origin
    state: FINDING
    commit: "none -- a recorded distinction, not a code change beyond the single-line revert already claimed above"
    check: "none -- Master's own message names the distinction this stream drew correctly in SOW-26 (updating a future CI plan pointer is not the same act as rewriting an instrument's historical origin) and states SOW-27's instruction blurred it by treating an unverified relay as grounds to touch an already-cited artifact at all. This rev's own fix is the minimal one: restore, do not add a third artifact, since Master's own instruction states no genuinely new report reference is needed."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-28 — `bf3a444` returned; the plan-reference edit was never needed

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 28`, supersedes `n: 27`.
Same scope: supervisor commissioning. Pure revert this rev — `SOW-27`'s own edit is undone
because the instruction behind it was wrong, not because a new defect was found in it.

## 1 — What happened: an unverified relay, not a real defect

`SOW-27` updated `bridgewatch-uninstall-v3-guest-harness-test-v2.sh`'s own top-of-file
self-citation from `SOW-26` to `SOW-27`, on Master's instruction that the reference was
stale. Master's own correction this rev: *"I told you the v2 harness needed its plan
reference updated. It did not... gate 32 had already used the correct v2 filename, so
nothing was broken and nothing needed fixing... I relayed that item without checking
whether it was necessary."* The result was a second in-place edit of an already-consumed
instrument — the same class of violation `SOW-26` corrected two rounds earlier, this time
caused by an unverified relay rather than this stream's own miss, and named as such.

## 2 — The fix: restore, don't layer a third artifact on top

`bridgewatch-uninstall-v3-guest-harness-test-v2.sh` is restored to its exact `fdbfedee`
bytes — the version gate 32 already cited under this file's own existing name. Verified
this session: `git diff fdbfedee HEAD -- <path>` against the committed blob, empty.
Master's own instruction was explicit that a genuinely new report reference, if one is ever
actually needed, belongs in a new incremented artifact — never a header rewrite of one
already cited. Since no new reference is needed here (the update itself was never
warranted), no new artifact was created; the single prior edit is simply undone.

## 3 — The distinction, restated for the record

Master named this precisely: *"Updating a FUTURE CI PLAN REFERENCE is not the same act as
REWRITING AN INSTRUMENT'S HISTORICAL ORIGIN... My instruction pushed you back across the
line you had already found."* This stream drew that line correctly in `SOW-26` (line 3's
self-citation tracks the current authoring round; line 7's historical citation, naming why
the original file was superseded, stays fixed). `SOW-27` blurred it by touching an
already-cited artifact on an unverified claim. This rev restores the line without
re-litigating it — `bridgewatch-uninstall-v3.sh` itself was never touched by any of this
and remains exactly as proven.

## 4 — Resume pointer

Holding, locally, per Master's own explicit instruction and the standing Operator
permission checkpoint (`SOW-27`'s `open_questions#q23`, unchanged). Master's own message
this rev also reports a broader standing halt — *"all live daemon, persistence, launch and
install actions pending the Operator's direct word... source and contracts only"* — and
assigns two new bounded scopes to this stream: **Scope 1**, a trusted operator-to-effect
authorization contract (source/contract only, no live effect, no permission edit), to be
done first and returned before Scope 2; **Scope 2**, a shared controlling contract for cost
(planned/committed/actual/variance/forecast/release-on-cancel), explicitly queued, not
parked. Neither is started in this SOW — this rev closes only the `bf3a444` return. The
next rev in this chain takes up Scope 1.
