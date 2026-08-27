---
sow: session-handover-2026-08-27-governance
project: org
n: 4
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-27
updated: 2026-08-27
supersedes: 3
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: master/successor-briefing-20260827
last_host: matormini
last_head_sow_repo: "69975611 (the tip of the three rescued commits this SOW's own
  branch carries - see ledger; the branch was pushed BEFORE this SOW was written,
  durability first)"
last_head_work_repo: same-as-sow_repo
issue_first: true
requested_by: "operator, live in-session 2026-08-27: provide the handover sow for
  your successor"
resolved_by: null
done_when: "N/A - this filing's own job is to be the successor's entry point."
restaufwand: 3
next_three_acts:
  - "COLLECT THREE PENDING SPARRING VERDICTS: RULING-394 cosign (org scope - NOT IN
     FORCE until cosigned or waived; ask msg_6f9a0ff4bea0470f, follow-up
     msg_f9676d3bb74148ff), RULING-393 review (msg_190a9b4aec6f4686), RULING-324 A2
     cosign (same channel). If Sparring stays silent a second full session, a dated
     reasoned waiver IN THE RULING is the honest move - not silence, not chat."
  - "RUN THE DRIFT CHECK AT BOOT AND AT CLOSE (git rev-list --count origin/main..main)
     and expect it to FIRE: it fired during this very handover - three commits at
     22:21-23:27 on local main, no remote, a seat still live in this same clone.
     Rescued SHA-exact by the PR carrying this SOW. Until RULING-391's tripwire ships
     (fenced on zero-employee PR #30, still OPEN/DRAFT/BLOCKED), YOU are the tripwire."
  - "SPAWN THE TWO CHARTERS (projects/zero-employee/sow/sparring-cosign-grader/,
     projects/org/sow/boot-subagent-currency/). The Sparring-stranded-392 escalation
     is MOOT: their ruling landed on origin/main mid-handover (52fe0308/45c87fa2) -
     see the corrected open-items row in s3."
ledger:
  - claim: three-stranded-shared-main-commits-rescued-sha-exact-during-handover
    state: SHIPPED
    commit: "69975611 (tip; with 8d45d387, 1dc9dfc7)"
    check: "git branch -r --contains 69975611 -> origin/master/successor-briefing-20260827 (pushed before this SOW was drafted); after this PR merges, git merge-base --is-ancestor 69975611 origin/main must hold"
    gate: "sow-lint --commit-check-corpus . green on the branch before PR"
  - claim: successor-briefing-filed-as-chain-tail-resting-state
    state: SHIPPED
    commit: self
    check: "this file; chain tail carries HANDOVER, a resting status per the terminal-state rule; sow-lint 1 passed 0 failed before filing"
    gate: "zeo --commit-check (pre-commit hook)"
  - claim: a-second-seat-was-committing-in-this-shared-clone-during-this-handover
    state: FINDING
    commit: self
    check: "index snapshot at 23:2x showed two STAGED foreign handover SOWs; my rescue commit of them failed on a stale pathspec because the owning seat committed them itself (8d45d387 23:26:17, corrected 69975611 23:27:11) between my read and my write - the race is measured, one minute wide, not hypothetical"
    gate: "none — a FINDING records an observation; the check is the evidence"
---

# Successor briefing — 2026-08-27 governance, second seat

**Created:** 2026-08-27 · **Last-updated:** 2026-08-27 · **Status:** `HANDOVER`

Supersedes SOW-3 (this session's record — read it second; its ledger carries the
session's shipped claims with commits and checks). SOW-1 and SOW-2 are the first
seat's half of the day. This is the tail of the whole day.

## 0 — THE TWO THINGS THAT MATTER MOST

**1. RULING-394 is FILED, NOT IN FORCE.** Org scope, cosign pending
(msg_6f9a0ff4bea0470f). Until Sparring answers or you file a dated reasoned waiver,
the six-session Q1 is *recorded* but not *binding*. Do not treat its holdings as
settled precedent in another ruling without checking the cosign state first — and do
not re-litigate its content either; RATIFY/VETO/MODIFY is Sparring's move, the
waiver is yours, silence is nobody's.

**2. THE SHARED LOCAL MAIN IS STILL A LIVE HAZARD, measured tonight.** Three
commits landed directly on local `main` (no remote) at 22:21–23:27 *while this
handover was being written*, by a sovereign-agent seat working this same clone.
The PR carrying this SOW rescues them SHA-exact. That is the FIFTH-plus occurrence
in two days. RULING-391 is the fix and its implementation is fenced on zero-employee
PR #30 (OPEN, DRAFT, BLOCKED at close — verify live, do not trust this line).
Sequencing returns to the Principal if #30 stalls; it is not yours to resolve by
holding it.

## 1 — STATE, VERIFIED AT CLOSE

- org `main` protected (ruleset: PR-only + required `zeo` check + no bypass) —
  measured in RULING-394 §1. Merge via PR; a direct push is refused and that is
  RULING-347 working.
- Merged this session: **PR #68** (`b56f0467` — RULING-391 + cosigns on trunk) and
  **PR #70** (`ac1c61a8` — RULING-393, RULING-394, RULING-324 A2, two charters,
  SOW-3). Corpus gate green from a clean tree at every read: 338 rulings, 1899
  SOWs, 0 collisions.
- Open at close: the PR carrying this SOW (three rescued commits + this file).
- Q1 CLOSED by RULING-394 (cosign pending); Q5 CLOSED by RULING-393; both asking
  SOWs carry `resolved_by` receipts. Three of the board's five OPEN rows were
  already stale (receipts: RULING-373/374/375 cited in their chains) — the board
  does not follow past SOW-1; always verify a row against its chain tail.
- Relay: my instance `master-governance-20260827-2` is RETIRED at close, so the
  singleton master slot is FREE — register your own first (I inherited a dead
  registration holding the slot and had to retire it; you should not).

## 2 — WHAT COST THIS SEAT, WITH THE NUMBERS ATTACHED

1. **`zeo mint` said 392 was free while 392 was claimed.** Its ref scan cannot see
   unpushed local branches — Sparring's RULING-392 sat committed at 69f8fb91 on a
   local-only branch. Survived per RULING-216: their earlier commit kept the
   integer, mine renumbered to 394 after enumerating claims across ALL local and
   remote refs by hand. Before trusting a minted integer, run the enumeration
   yourself: `for-each-ref` over heads+remotes, `ls-tree` each tip's `ruling/`.
2. **I raced a live seat on the shared index and lost — safely, by luck.** I read
   two complete handover SOWs STAGED-uncommitted in the shared index and attempted
   to rescue-commit them; the owning seat committed them itself in the sixty
   seconds between my read and my write, and my commit failed on the stale
   pathspec. Had the timing inverted, I would have filed another seat's work under
   my message. In a shared working tree, `git status` is a MOVING read: rescue
   COMMITS (immutable), never index contents (volatile), and prefer waiting one
   minute over acting on a snapshot.
3. **`zeo relay status` said `active` for a seat 4 days dead** (`last_heartbeat ==
   registered_at`). The registry measures registration, not liveness — yet the
   QUEUE works fine (a Sparring verdict arrived minutes after my send). Distrust
   the status field; trust the message flow.
4. **The pre-commit hook refused my first ruling commit** (`binds-ambiguous`:
   bare `master` matches 2 stream dirs, WARN→ERROR under `--commit-check`). The
   gate was right. Qualify colliding ids per RULING-328 or name only real streams.
5. **TOOL-RUNBOOK documents a `--skill` flag the installed zeo no longer has.**
   Runbook staleness, feeds the boot-subagent-currency charter; verify a verb by
   RUNNING it, never by the runbook alone.

## 3 — OPEN, WITH EXACT HANDLES

| Item | Exact state |
|---|---|
| RULING-394 cosign | pending; msg_6f9a0ff4bea0470f + follow-up msg_f9676d3bb74148ff to sparring-ducktyper-1 |
| RULING-393 review | pending; msg_190a9b4aec6f4686 (the ask was addressed to Sparring; Master answered after 3 days, their MODIFY lands as amendment and prevails) |
| RULING-324 A2 cosign | pending; same follow-up message |
| Sparring's RULING-392 | RESOLVED mid-handover: Sparring pushed and it LANDED on origin/main (`52fe0308` file, `45c87fa2` incorporate) while this SOW's PR was in flight — the nudge worked; their incorporation SOW-16 (llmals chain) landed with it. Nothing left to escalate; the corpus gate holds 339 rulings, 0 collisions with 392/393/394 coexisting |
| zero-employee PR #30 | OPEN/DRAFT/BLOCKED at close; RULING-391 §7 fence HOLDS; verify live before any Unit 2C act |
| Two charters | PROPOSED, unspawned: sparring-cosign-grader (work_repo zero-employee), boot-subagent-currency-repair (work_repo org) |
| Q5 perceptual half | zeppelin six-view packet waits on operator eyes (paths: information-display-props SOW-03 §2) |
| unit-7 / sovereign-agent | NOT this chain's scope — the three rescued commits carry their own handovers (unit-7-workspaces SOW-04, v1-educational-reboot SOW-02); their successor seats read those, not this |

## 4 — HOW TO START

Boot Block 1, then: drift check (expect nonzero if a seat committed overnight —
rescue by branch+PR, SHA-exact, exactly as this SOW's own branch did), `zeo relay
receive` for the three verdicts, `sow-lint --triage` read against chain tails, and
only then new work. The machine minds the machine. Mind the duck.
