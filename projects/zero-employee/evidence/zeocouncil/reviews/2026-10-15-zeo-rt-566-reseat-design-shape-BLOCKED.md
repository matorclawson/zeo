sow: REQUIREMENT-runtime-reseat-and-handover-v1 (sha 569109b49ff58885e1a17ec9cf2d2283b15335d131a01a7b645bd162cb80d1f3) / RT566. Council DESIGN-SHAPE review (before source; NOT activation) of rodriveracom/org-zeroemployeeorg@e6c0ba50131f3653f3467b01dff835355c041bad:projects/zero-employee/design/DRAFT-runtime-reseat-and-handover-v1-20261015.md (sha256 3c427f53dca8990442da72346db69623e0f3a9d16af8a9269a546f5296d82373; 163 lines).
Seat-checked: the design sha, line 60 (the existing lifecycle leases/generation) and line 94 ("declared untracked"). The rest is agent-checked (a review agent; its source claims were spot-checked against gold zero-employee 8b6ded10: GitHandoverVerifier at handover.go:21, the rotation order at rotation.go:246/:292, RESUME_RECEIPT only an envelope hint).
Verdict: SHAPE RIGHT, COMPOSITION BLOCKED on B1-B6. The stop/start/resume composition needs these in the joint contract before source. The capture/preserve-only slice (08:00Z) may proceed once B2 (for its own boundaries) and B4 are written.
- The shape is right: one durable operation in Runtime, Pomar for profile and fenced stop/start, pomar-cc for session evidence, no parallel silo.
- All five exclusions are honoured: no text-only resume, no PID or unknown stop as success, no operator checklist, no zclaude, no UID504.
BLOCKERS:
B1 Bind the EXISTING generation into the flow. Line 60 lists lifecycle schema1 leases/generation/receipts, but the process (101-108, 121-122) never uses them, and line 105 is an ordering rule, not a fence. Required:
- one non-terminal reseat op per seat (otherwise RESEAT_IN_PROGRESS);
- STOP_REQUESTED revokes generation G; STARTING mints G+1 bound to op_id and the successor incarnation;
- every seat-scoped writer (workledger/RESUMED, Runtime-mediated mail send/reply, custody/publisher pushes, endpoint control) refuses a stale G;
- surfaces that can't check G are named as unfenced and covered by B3;
- a replayed STARTING reuses the recorded candidate and never mints G+2 unless G+1 is positively stopped and FENCED.
B2 A per-transition durability and replay table:
- (a) the intent is written and fsynced (file and dir) before the effect; (b) the idempotency key is op_id (sha256 of the approved plan) plus the step; (c) the effect receipt is fsynced before advancing; (d) the replay rule; (e) the crash classification.
- Minimums: a content-addressed capture manifest; bundles verified with `git bundle verify` against a scratch store; pushes reconciled by ls-remote, never re-pushed blindly; STARTING replay finds the candidate by op_id and G+1; probe evidence keyed by (op_id, G+1, nonce); RESUMED keyed by (op_id, G+1), with the crash between the ledger write and the journal reconciled from the ledger.
- An unknown outcome means UNKNOWN, then HELD, never a redo under a new key.
B3 Define "positive stop" (line 159 names it only as a rehearsal word).
- The predecessor incarnation is the tuple {uid, pid, start time, exe path and hash, pgid/sid, tmux pane, provider session}, fsynced at CAPTURING.
- STOPPED = an exit observed for that exact tuple; no surviving process-group members or descendants; background shells and loops drained; the provider session closed.
- An absent-before-stop PID, a reused PID (different start time), a mismatched uid or cwd, a "signal sent" or a timeout are each UNKNOWN, and UNKNOWN holds before STARTING.
- First case: PID45542 was started by zclaude, not Pomar. State how Pomar's fenced stop ADOPTS a predecessor it didn't launch, or the first target has no positive-stop port.
B4 Complete custody (line 94 preserves only "declared untracked").
- Add, for the declared workspace AND the observed cwd and open repos:
  - git state: every local ref with commits on no remote (heads, every stash entry, local tags and notes) with full ancestry; staged and unstaged binary diffs; ALL untracked non-ignored files (path, mode, sha256); ignored files listed and preserved or named as gaps; in-progress MERGE/REBASE/CHERRY_PICK/BISECT state; every worktree; submodules; LFS pointers without objects named as gaps;
  - mailbox: unread and unanswered ids and reply-token state, read WITHOUT consuming;
  - pomar-cc: held ops and log cursors;
  - the provider: transcript, the project memory dir (keyed by cwd: the old pomar-cwd key won't be seen by a pomar-cc-cwd successor unless carried) and settings.local.
- Custody is a 0700 dir owned by the seat uid. Exceeding a bound holds; it never truncates. ~/zeo/code/pomar is captured read-only and never modified.
B5 Before RESUMED, the candidate is PROVISIONAL, enforced by profile or fence, not by prompt: mail peek-only (no read-marking, ack or reply-token use); no push; no ledger or workledger write; no merge or approval.
- On probe failure, deadline, or a profile/permission/cwd/network mismatch: the candidate is positively stopped and recorded FENCED; the seat goes HELD_VACANT with custody, the old G and the gaps intact; the alarm reaches the Architect board.
- The old incarnation is NOT revived.
- At most N relaunches of the same profile revision under the approved plan; anything else needs a new approval.
B6 Close the capture-to-stop race (97-99). After STOPPED and before STARTING, run a verification capture of the same scope. A delta from PRESERVED is preserved under the same rules; if it can't be, or falls outside the approved gap classes, hold before STARTING.
AMENDMENTS (P2):
- A1: capture open PRs (number, head, base, draft/review/check state) for every repo, branch and fork. The handover record is canonical JSON with a per-item sha256 and an overall digest.
- A2: "declared workspace" means the profile's declared set UNION the observed cwd and open repos. Observed-but-undeclared items are captured read-only or named as gaps (line 28 shows they differ in the first case).
- A3: custody pushes go only to refs/heads/reseat/<op_id>/<branch> on the seat's fork, via Pomar's host-user port, and never move a PR head. Moving a reviewed head forces re-review.
- A4: phase A (capture and preserve, non-destructive) and phase B (ONE operator act binding the post-capture plan digest: op_id, incarnation tuple, before and after profile revisions, custody digest, accepted gaps). Only the operator issues it; delete "under standing authority" as a substitute. A gap found after approval holds and needs a new act.
- A5: probe evidence must come from an origin the actor can't write (a sessiond or hook log under another uid), with the controller nonce checked there, not echoed text. Otherwise label the limit.
- A6: say who writes RESUMED (proposed: the successor calls the admitted ledger method with G+1, and the controller verifies). For the first case, name the ACTIVE SOW source, since the ledger is not an installed CAS controller (line 63).
- A7: run the pomar-cc capture/preserve dry run FIRST. The unpushed fixes (cee2326, 09ea25b, 42c2262, fd7c35cc) exist on one disk only.
P3:
- A8: an account switch binds the before and after profile revisions; a host move is out of scope or needs custody transport.
- A9: pin the first-message template by digest.
- A10: the requirement lives only under /Volumes/ZeoWork/zeo-evidence/architect/threads/; bind it by full sha256 and location, or import it into records.
- A11: missing spaces ("sha569109b4", "and42c2262", "At01:38:58Z", …).
INFO:
1. The requirement says the Architect drives reseats by hand until this ships, while the design holds PID45542 unchanged until 18:00Z or later. The Architect should confirm that hold is accepted while unpushed work sits on one disk (A7).
2. RESUMED proves orientation, not continued health. It doesn't prove the model and effort (unless read from provider metadata), lasting network state, or continued charter adherence; pomar-cc's failure was behavioural. Say so.
3. Installed versus source is labelled honestly (0.13.0, build 727ac7cb, principal absent).
4. Custody on the same disk protects against the process, not the disk; the fork push is the off-host copy.
