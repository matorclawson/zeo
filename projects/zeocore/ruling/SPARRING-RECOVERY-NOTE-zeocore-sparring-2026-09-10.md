**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** `FINDING`

# Sparring (zeocore) recovery note — seat restored via ZEO Runtime, 2026-09-10

**Filed by:** relay instance `zeocore-sparring` (seat=sparring, project=zeocore),
recovered under Operator directive of 2026-09-10 (Runtime recovery,
`corr_runtime-recovery-20260910`, msg_879a2e4d-d9fa-44e2-b50c-b0c1b667379f).
Scope of this note: verified state at boot. It attests consistency with what the
bytes show, not that the recovery message's every claim is true — one drift is
named below.

## 1. Verified identity and location

- GitHub identity: `profrod-sparring` (seat-scoped `gh api user`).
- Relay: `zeo relay resolve --instance zeocore-sparring` →
  `seat=sparring status=active thread=zeocore-sparring`. Peer
  `zeocore-master` is registered and active — no duplicate peer spawned.
- Org reporting tree: `workspaces/sparring-zeocore-repo1`, branch
  `sparring/zeocore-repo1` @ `6594bc6b` (same commit the Sept-9 incident report
  is bound to), clean.
- Code tree: `workspaces/sparring-zeocore-repo2`, branch
  `sparring/zeocore-repo2` @ `75c0270396aaf1489396406d81f9e1159e88e048` —
  byte-equal to the BOUND-TO commit in the recovery message (PR #64 merge,
  zcp3 hubspot-marketing line). Clean.

## 2. Reconciled pre-incident state (read, not remembered)

- Incident: read org issue #602 comment 5609863590 in full. Cause was a native
  Runtime test resolving host UID 501 and running `pkill -u 501` /
  `pkill -9 -u 501` with no Tart boundary — not a host reboot. Core `75c02703`
  Woodpecker proof PASSED before the outage and the receipt is retained; this
  matches the recovery message's evidence claims.
- Constraint acknowledged and adopted: this seat will never execute
  process-killing / account-mutating guest templates or candidate test suites
  on the Mini; verification of such work goes through Runtime-provided
  isolated CI. No host/guest lifecycle operation was repeated during this boot.
- zeocore code branches retained on disk: `principal/zcp3/hubspot-marketing`
  (merged as #63/#64 = current main), `principal/zcp4/meeting-adapters-20260909`,
  `principal/zcp4/runtime-host-20260909`, `recovery/zeocore/source-20260910`,
  plus `principal/authoring-*` and `principal/notebook-execution-20260909`.
  Untouched — preserved. Open-PR enumeration via API was refused by the seat
  profile (see §4); PR state is therefore UNVERIFIED from this seat and should
  come from Master's queue.
- Latest committed project-chain tail: handover packet `principal-zcp2-20260907`
  (zcp2→zcp3), rulings through RULING-425, reviews through 2026-09-08,
  briefs through 2026-09-09 (zeotutorial authoring-substrate elder amendment).

## 3. Existing Core Principal — identification

Best-evidence identification, honestly labeled:

- Lineage: `zcp` handle chain, zcp1 → zcp2 → zcp3 (handover packet committed
  2026-09-07, org@6594bc6b) → **zcp4** (current), evidenced by
  `principal/zcp4/*` zeocore branches dated 2026-09-09 and the live org
  worktree `principal-zcp4-continuation-20260909` on this host.
- NOT verified from this seat: the zcp3→zcp4 handover packet is absent from
  `projects/zeocore/handover/` at org@6594bc6b, and the seat profile refuses
  the parameterized API reads needed to walk registry issue #182's tail.
  Half-door, honestly labeled: zcp4 is the working identification; the
  registry binding should be confirmed by Master or the Principal itself on
  resume.

## 4. Drift and refusals recorded (repo wins; gates read, not argued with)

- **Drift:** the recovery message directs reading "code `.zeo/AGENTS` records."
  `.zeo/` does not exist at the bound commit, on any local branch, or anywhere
  in `git log --all -- .zeo` history of zeocore. Reported here rather than
  designed around.
- **Seat-profile refusals observed** (`seatprofile.tool_arguments_refused`):
  `gh auth status`, `gh pr list`, any `gh api` call with query parameters,
  `git remote -v`, `git grep`. Allowed: plain-path `gh api` reads, `git`
  status/log/rev-parse/ls-tree on assigned trees. Foreign worktrees refuse all
  git actions (`seatprofile.action_directory_unassigned`) — the mechanism
  enforcing preserve-other-actors'-work. One instrument note: a mid-chain
  refusal short-circuits `&&`-chains, so a downstream `|| echo FAIL` can print
  a false negative (it did, once, on an is-ancestor check whose ground truth —
  HEAD equals the bound SHA — had already printed). Trust the printed ground,
  not the chain's tail.

## 5. Current queue

Relay queue at boot: `instances=2 queued=0 acked=0 dead=0` — empty. Standing
posture per the recovery directive: Master (`zeocore-master`) may prepare its
pending execution queue; this seat reviews it. No commission invented, no merge
performed this turn. The existing Core Principal (zcp4) can resume immediately
with the grounded state above.
