---
genre: master-recovery-pointer
project: zeocore
scope: "seat:master; lifecycle:runtime-recovery; artifact:pointer"
created: 2026-09-10
updated: 2026-09-10
status: POINTER
authority: "Operator directive of 2026-09-10 to restore project Masters and Sparrings through ZEO Runtime, relayed as msg_97deb03c-c061-4a9a-8da0-9917ff55886f (corr_runtime-recovery-20260910)"
points_to: projects/zeocore/sow/master-runtime-recovery/master-runtime-recovery-SOW-01-zeo-runtime-recovery-of-the.md
---

# ZeoCore Master — ZEO Runtime recovery, 2026-09-10 (pointer)

**This lane is where an incoming Master boots. The recovery record itself is a
board-visible SOW, not a handover doc, and it lives here:**

    projects/zeocore/sow/master-runtime-recovery/
      master-runtime-recovery-SOW-01-zeo-runtime-recovery-of-the.md

**Why a SOW and not another file in this directory.** The first draft of this
recovery record *was* written here, as a `genre: master-recovery-note`. `zeo sow
doctor` graded it: *"genre: master-recovery-note has no grader — SKIPPED, not graded
as a SOW."* An ungraded document is invisible to `zeo triage`, which is the same
condition as the three `DARK` items the board already reports. A recovery record the
board cannot see is a decision in a drawer, so it was refiled as a linted SOW and this
file was reduced to the pointer you are reading.

**The 60-second version, for a Master booting cold:**

- Seat is **BOOTED, not READY**. Instance `zeocore-master`, GitHub `matorclawson`,
  code `profrodai/zeocore @ 75c02703` (clean, matches the directive), org corpus
  `@ 6594bc6b` (clean). `workflow_grants: ["propose","advance"]` — **no merge grant.**
- **The Master chair was vacant from 2026-09-03 to 2026-09-10.** zcm7 never sat.
  Read `MASTER-HANDOVER-FOR-INCOMING-zcm7-2026-09-03.md` (digest verified: `cfd96a07…`,
  14,047 bytes, 240 lines) and `ZEOCORE-MASTER-CONTINUITY-BOOTCAPSULE-REVIEW-PACKET-2026-09-04.md`
  — that packet is this seating's charter, and the SOW re-grades it against today.
- **Do not restart:** org PR #384 / RULING-423 (landed, `f1e68a4b`), the AuthResult
  repair, ZC0 steps one–three. **Still held:** ZC0 step four.
- **The board is stale.** Six of nine PAUSED zeocore chains, plus the one WORKING
  chain, wait on PRs that already merged. A `v0.10.0` tag exists with no release SOW.
  Reconcile before you trust any "waiting on" line.
- **Five questions are open to the Principal** (q1–q5 in the SOW): the undischarged
  Sparring launch-blocker, the one unmerged branch `57df48b8`, ZC0 step four, the
  ruling-versus-lease gate open since 2026-09-03, and the unjournaled zcp3/zcp4
  succession.
- **Know your limits before you report anything:** remote GitHub is refused for this
  seat, so issues #180 and #182 — named as first acts by both zcm6 and the capsule —
  are unreachable, and every PR claim in the SOW is from local refs only.

**Never run a process-killing, account-mutating, or host/guest lifecycle operation on
the Mini.** The 2026-09-09 outage was a test substituting the host uid 501 into a
`pkill -u` template and running it outside Tart; it killed its own runner (exit 143),
11 SSH sessions, and the ZEO services. Route verification to the isolated CI plan
`zeocore-py314-proof-v2` (**v2, not v1 — v1 reds on host env leakage, not on code**).
