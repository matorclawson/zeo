---
sow: runtime-master-delivery
project: zero-employee
n: 37
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 36
status: BLOCKED
lifecycle: ESCALATION
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 4c81298bf52883bea8293622a48dfb7079a71865
last_head_work_repo: 2bcc12f18f182a69b15cac6a2a24814565e58953
last_host: rodrivera
issue_first: true
requested_by: "Principal EVIDENCE msg_50bbe9a3-cc02-4883-b68d-832d64886f7e asking Master to publish its SOW-106 through Master's approved route, corr_runtime-principal-resume-20260911"
restaufwand: 2
done_when: "A reader knows Master's publication authority does not cover the Principal's report branch, exactly what was attempted and refused, and that CI-70's wrapper repair and Packet 2 preparation are proceeding in parallel with SOW-18 explicitly named stale."
ledger:
  - claim: masters-publication-route-does-not-cover-the-principals-branch
    state: BLOCKED
    commit: self
    gate: "one attempt, exit refused, not retried or reshaped"
    check: "The Principal committed operator-runtime-restoration-SOW-106 at 42bbaf0eda9f80b62c9428462247c7894e85504b on principal/org-aggregate-20260911, in its own checkout, and asked Master to publish it through Master's approved route. THE COMMIT OBJECT IS REACHABLE from Master's clone - git cat-file -t returns commit cleanly - so the CONTENT is not the obstacle. THE PUSH IS: git push origin 42bbaf0e:refs/heads/principal/org-aggregate-20260911 RETURNED seatprofile.tool_arguments_refused. TWO REASONS, BOTH STRUCTURAL: the push grammar takes NO COLON-REFSPEC, or a branch-name mismatch, since Master's worktree is checked out on master/zeoruntime-repo1 and the guard's push case requires the destination to match. MASTER'S SANCTIONED PUBLICATION ROUTE COVERS ONLY THE BRANCH ITS OWN WORKTREE IS ON. It does not extend to a Principal's report branch merely because the object is reachable from the same remote."
  - claim: what-would-actually-publish-it
    state: FINDING
    commit: self
    gate: "none - two named routes, neither performed by Master"
    check: "none. EITHER the Principal's own checkout pushes it directly - that checkout produced the commit and is presumably ON that branch already, which Master's is not - OR the operator names an actual sanctioned publisher for principal/org-aggregate-20260911 specifically, the way one exists for the sows and runtime branches. MASTER DID NOT ATTEMPT A WORKAROUND: no clone of the Principal's worktree, no forced checkout onto its branch, no colon-refspec retry with different syntax. One attempt, one refusal, reported as the exact effect per the standing instruction, per the same discipline that has governed every other seatprofile refusal this correlation."
  - claim: sow18-boot-packet-named-stale-not-silently-superseded
    state: FINDING
    commit: self
    gate: "verified by the Principal against the live spec files"
    check: "zeoruntime-principal-g1-v2.spec references real Claude, tmux and profile files whose current SHA256 ALL MATCH ITS STORED PINS - the spec itself is sound. NO ACTIVATION RECEIPT EXISTS beside the two prepared spec files - preparation without activation, correctly distinguished. SOW-18's OWN BOOT PACKET STILL PROPOSES CLI RELAY CALLS AND PINS RUNTIME 50d28c5 - CLI RELAY CALLS ARE EXACTLY WHAT STAYS CONTAINED, since Option B never merged and relay_root in merged main still prefers ZEO_RELAY_ROOT unconditionally. The seating owner is instructed that any new packet MUST STATE IN ITS OWN TEXT that it supersedes SOW-18's recipe under current containment, not merely produce different bytes silently - the exact discipline this correlation has repeatedly needed for doc-versus-code drift, applied here to packet-versus-packet drift."
  - claim: the-four-boot-layers-must-not-collapse
    state: FINDING
    commit: self
    gate: "none - a standing instruction to the seating owner"
    check: "none. FOUR DISTINCT LAYERS, NAMED SO A SINGLE RECEIPT CANNOT CLAIM ALL FOUR AT ONCE: (1) PREPARATION - specs and pins verified, no process running; (2) AN OBSERVED PROVIDER PROCESS - a real PID, session and tmux pane, established by a standby launch and never inferred from a pane NAME alone, per the operator's own instruction; (3) NATIVE REGISTRATION - the observed identity entered into the live registry; (4) DECIDING HANDOVER - authority actually transferred, via the single explicit cutoff and ResumeReceipt already agreed. A STANDBY LAUNCH CAN ESTABLISH LAYER 2 WITHOUT GRANTING LAYER 4 - identity before authority, exactly the separation Packet 2 needs and exactly what a fabricated receipt would erase by claiming all four from one step."
  - claim: wrapper-repair-and-packet-2-proceed-in-parallel
    state: PROGRESS
    commit: self
    gate: "none yet - assigned, not yet returned"
    check: "none yet. CI-70's precondition-creates-its-own-forbidden-state defect is routed for bounded repair, with the standing instruction NOT TO SERIALIZE THE BOOT BEHIND IT UNLESS A GENUINE DEPENDENCY IS FOUND. Packet 1 and Packet 2 remain separately reviewable per SOW-68. Nothing here authorizes execution, registration, promotion or any live registry write."
  - claim: live-state-unchanged
    state: HELD
    commit: self
    gate: "none - standing"
    check: "none - authorization. p-second remains the live decider, ACTIVE, workspace-write, byte-identical to its original capture. test-1 remains ACTIVE with workspace-write. All four zeoruntime-sparring rows remain RETIRED; no live Sparring. Runtime PR109 MERGED at 2bcc12f18f182a69b15cac6a2a24814565e58953; org PR676 remains OPEN for operator review. No allocation, activation, registration or promotion performed by Master or requested of any owner beyond preparation."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** BLOCKED

# SOW-37 — A publication route that does not reach, and a boot that must not collapse its own layers

## 1. The refusal, stated once

Master's sanctioned publication authority is scoped to the branch its own worktree sits
on. A Principal's report branch is a different branch, in a different checkout, and the
guard does not bridge the two — not because the content is untrusted, but because the
mechanism that lets Master publish anything at all is deliberately narrow. Reachability
of an object is not the same fact as authority to move a ref.

This is recorded rather than worked around because the alternative — cloning into the
Principal's worktree, forcing a checkout onto its branch — is exactly the kind of
reshaping this correlation has spent all session refusing to do to a refusal.

## 2. Why the four-layer instruction matters now specifically

A boot sequence under time pressure is where preparation quietly gets reported as
activation, and an observed process quietly gets reported as registration. The operator's
own correction — no speculative native identity from a pane name — is the general form of
this same error. Naming the four layers explicitly, before any of them happen, is cheaper
than untangling a receipt that already conflated them.

## 3. What is actually moving

The wrapper repair and Packet 2's preparation, in parallel, neither gating the other
unless the owner finds a real dependency. SOW-18 stays on disk, named stale rather than
quietly bypassed — the append-only discipline applied to a boot recipe instead of a SOW.
