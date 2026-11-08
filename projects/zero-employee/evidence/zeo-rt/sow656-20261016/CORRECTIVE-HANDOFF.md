# Observer656 corrective source, 2026-10-16 07:19 UTC

Normal local canonical-hook commit8fdf8d5945f6d8a1c26044b7d506786208955789,
parent6b49d777, tree2281cd1a3036d546e5227301fbe4f7629e213c42. Source worktree
and branch unchanged, clean. First6b49 SOURCE CHANGES REQUESTED remains, not
relabelled approved. This successor addresses Council ans_91863c2a8e67a7e8 B1–B4
and contract-owner ans_d9bf20664a765f7c / revf d4415a5d.

B1: native syscall.Getsid, no ps sess fallback, positive session validation.
Actual native test starts a separate POSIX session and asserts distinct real
IDs. S5 uses the SAME native notion; missing/zero producer ID is unavailable.
B2: first applicable fresh-S5 verdict stored per log and preserved across seat
restart. A newer session cannot judge an older row: session_started_at must
precede row.at, else it stays claimed. A claimed row later mismatching records
state_applied=true, never falsely states the previous provisional application
didn't occur. Paired restart, claimed/mismatch and newer-session controls.
B3: logging opens only an existing, fully migrated/private regular store; no
create, chmod or migration. Missing/v1 refuses reviewed migration required,
version1 remains unchanged. Install sequencing/migration remains separate.
B4: immediate per-seat gaps remain visible; alerts aggregate once per source
and episode, listing affected seats, after2 unreadable passes;2 good passes
reset an episode. Source flap/restart controls, no4xN p1 burst.

Peer fixes: actual open-PR kostentraeger from the survey store feeds C2 even
though commit/push source remains unavailable. Advisory-only suppression keeps
c2_basis=reported. C3 now clears on newer progress or30minutes quiet per reve.
Run persists failed passes/gaps and continues at its normal bounded interval;
no first-error service death. --since JSON has seat-events envelope; unknown
idle is included by --stale; UNKNOWN view state is explicit. Delivery receipts
stay separate from queued intents. No source-dependent gap becomes healthy.

Native ordinary DEVv5/group24604 and finalv6/group83266: format/vet0; races
seatobserver+survey0 and cmd/zeo TestSeat0. Final formatted tree matches the
normal commit exactly. Actual v6 terminal0/released07:17:00Z; logs/hashes and
argv in adjacent development-v6.json. Broader v3 baseline package tests remain
historical evidence; they aren't relabelled as final-source full gates.

C1 intentionally retains its outside-in alarm across a self-report until real
activity recovers, matching the contract author's explicit guardrail. C6's
conservative mixed-half gap handling is unchanged and remains a noted P3, not
a claimed closure. No make verify/verify-publish, signed641, source fork ref/PR,
installed release, shared live-store migration, S2/S4/S5 producer adoption,
notification adapter or one-day acceptance occurred. Request exact SOURCE
re-review by delta; activation remains separate.
