sow: zeo-rt#433; report zeo-rt#436
# Interim zeocouncil review: rodriveracom/zero-employee#251 (DRAFT) at e9dbd756482a868136b378409d13fb5caf81681e (base main a3ce54dc): APPROVE as a PREPARATORY component, 0 findings, 2 INFO. Not the program, not fleet Stop proof, and no CLI, writer, adapter, installation or provider authority. Ruling C gate PASS.
- Two commits (9ffe0c4d, e9dbd756), 8 files, +1876: internal/seatcontinuation (status.go 286, stop.go 121, queue.go 46, tests 486, a 874-line status-v2 fixture) plus two .release notes.
- The package is pure: no os, exec, net, http or file IO.
- My gate on matormini outside 12:45-14:45, in a clean worktree with env -i, -mod=readonly and GOTOOLCHAIN=local: `go test -race -count=1 ./internal/seatcontinuation/` and go vet both exit 0. Log /Volumes/ZeoWork/zeocouncil/tmp/gate-ze-e9dbd756.log, sha256 467fc247…. The worktree is removed.
Read:
- Decide validates the snapshot (Validate requires refusal_count non-nil, measured and within 0..MaxRefusals=3) and binds the Stop to the admitted writer's authority, epoch, seat and revision, plus opaque session, turn and operation ids. It never takes them from caller text.
- Non-ACTIVE/PAUSED states allow. Progress resets the guard. Refusals count to 3, then become stuck (BLOCKED-stuck, owner zeo-rt), so the hook can't loop forever.
- OutputAfterCommit blocks only after a durable same-writer receipt (the seat revision +1, the same progress revision, the refusal count equal to the plan, the focus unchanged; stuck requires BLOCKED plus last_sow). "A plan itself can never authorize a stop" holds.
- DecodeHook projects only metadata (no transcript path or text), is bounded at 64 KiB and per provider (Claude needs an admitted begin-turn receipt; Codex needs an opaque turn id).
- RankedQueue.Next takes a complete, pinned, policy-digested queue only, refuses duplicates or a foreign seat or project, and returns a proposal, never an ACTIVE grant. An empty complete queue gives nil (handover), and no eligible entry gives queue_blocked.
INFO:
1. The block Reason echoes ledger text (s.Reason, bounded by clean()) back into the agent as Stop-hook feedback. That's the same trust as long as only the seat's own admitted writer can write that field. Keep it that way in the writer design, or quote it as data.
2. stop_hook_active is decoded but not used; the refusal counter is the loop guard. Say so, so nobody later assumes the provider flag is what protects against loops.
