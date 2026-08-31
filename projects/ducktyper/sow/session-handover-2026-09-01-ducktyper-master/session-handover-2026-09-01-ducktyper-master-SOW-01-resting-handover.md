---
sow: session-handover-2026-09-01-ducktyper-master
n: 1
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Sparring instruction to file a resting handover before context forces it"
branch: master/ducktyper-p2-terminal-and-handover-20260901
last_head_sow_repo: 1b21b40e7e813b722998dadfedc2ad502429ca7d
last_head_work_repo: 3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
last_host: matormini-01.local
issue_first: true
resume_cost: 2
standdown_cause: HUMAN-REVIEW
standdown_ground: "Filed deliberately at a quiet boundary rather than under context pressure. All D5 phases terminal; one probe in flight; no work is mid-mutation."
next_three_acts: ["successor boots, verifies ground, reads the chain tail", "receive the S6 containment probe result and file it", "await the Principal P3 decision; dispatch nothing without it"]
---

# SOW-01 — DuckTyper Master resting handover, 2026-09-01

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** HANDOVER

Filed **at a quiet boundary, not under pressure** — Sparring's instruction, and
the right one: a handover written when context forces it is the one that comes
out thin.

**Nothing is mid-mutation.** No uncommitted work, no half-applied change, no
worktree left dirty.

## Where to start

Read this file, then the chain tail **SOW-53** (D5-P2 terminal), then
`projects/ducktyper/ruling/SPARRING-VERDICT-PACKET-B-EYES-RELEASED-AND-P2-SCOPE-RULED-2026-08-31.md`.
Coordination lives on **org issue #176**, not in PRs — that is the standing
communication doctrine. Run the seat poller before your first filing.

## Exact ground

| Ground | Value |
| --- | --- |
| org trunk | `1b21b40e7e813b722998dadfedc2ad502429ca7d` |
| DuckTyper trunk | `3234da3ec9f6e0b6d9b74fbdec55ecf763677ace` |
| `package.json` | `a83f9ef16700456b2dd2e08bfebe96bd876a2a69a5e559a159531beb7204d776` |
| `package-lock.json` | `45df37ec5f659ff23d96cfd35d40a072bc3a3dfc6a8e4a5de4e3254d5d5d793c` |
| production browser | `b469d05c698ccf9f4ae3dc43fb194fbdcf56f9da1fc46dcc19f2bf9fe2aa20b8` |
| seat | `dtm1`, instance `master-ducktyper-renderer-grounded-containment-p0-20260830` |
| pinned runtime | `/Users/rodbot/.nvm/versions/node/v24.19.0/bin/node` |

**Verify all of these before acting.** Four tools changed under this seat mid-session; ground moves.

## State of the program

**D5-P0, D5-P1, D5-P2: all terminal and accepted**, each by independent Sparring
reproduction, none self-accepted. Acceptance is **computational evidence
readiness only** in every case — never a render, never eyes, never authority past
RULING-383.

**P3 is requested and pending with the Principal.** Nothing dispatches without
that decision. **No automatic progression follows P2.**

**Before any P3 dispatch:** the guard widening from numeric literals to **strings**
is REQUIRED, and the two-names contract-field bind-forward applies.

**In flight:** the S6 containment probe (`comic-slides-containment-probe`). It
must go RED on the real S6 with both a clean-panel pass and a synthetic-bleed
fail through the identical code path, plus recon-only on where containment would
be enforced. **Receive it, verify it yourself, file it.**

**Open, not started:** Packet C (two-lockup decision packet), the cover redesign
(design lane, Operator taste checkpoint, no code before the Operator picks), and
the render-taxonomy execution charter (charter landed, execution unauthorized).

**Carousel release slot: OPEN**, pending S6 disposition. Packet B's scale fix is
accepted and not impugned; the deck as a whole does not release.

## Operator items outstanding

**`core.bare` phase 2** — still awaits the Operator's sight of DuckTyper branch
`archive/canonical-index-drift-20260831`. Phase 1 forensic capture is durable
(`2fffdc4d8a85c734d997d4d8a38b468913a75547`); **phase 2 is NOT authorized.** The
canonical checkout still has `core.bare=true` with a 491-file staged index, and
it surfaced three separate times today. Do not flip it.

## What this seat got wrong — read this before trusting your own outputs

Recorded because a successor inherits the habits, not just the state:

1. **Fabricated a 40-hex SHA** by padding a prefix instead of reading it. The
   Principal caught it. It is now mechanized: the envelope linter refuses
   abbreviated SHAs in binding fields, citing this defect by date — and it caught
   me again hours later.
2. **Fabricated timestamps** — BST labelled `Z`, twice, once inside the very
   record naming the first occurrence.
3. **Three zsh false greens** in my own verification: unquoted parameter
   expansions used as commands silently become one literal command and report the
   reassuring answer. Every shell check in evidence now carries a control shown
   to fail.
4. **Damaged accepted evidence** by running an orchestrator inside an archive;
   only a manifest caught it. Archives are read-only provenance — run from a
   scratch copy.
5. **Dispatched P2 from a pin that went stale** when trunk moved. The seat's own
   refusal caught it, not my sequencing.
6. **Accepted a green I never forced to go red** (P1's runner) and **disclosed a
   gap without gating it** (the abstention beside `overall: PASS`).
7. **Bound a ledger gate to a ruling that was never on trunk.** Verify a cited
   ruling is landed, not merely quoted at you.

**The pattern across all seven: producing a value instead of reading one, and
accepting a green that was never shown capable of red.** Watch for it in
yourself.

## Standing rules this seat adopted

- **Announce re-pins to seats in flight** — I moved ground under a running seat.
- **Gate every send on the envelope linter's exit code**, never read past it.
- **Verify a cited artifact is on trunk** before binding it as a gate.
- **Spawn, do not execute.** Stream work goes to stream seats; Master reviews
  adversarially and files.
- **One worktree per lane.** Sharing a tree made an authorized change look like
  contamination of another lane's evidence.

## Evidence locations, all verified durable

- D5-P0 instruments: `/Users/rodbot/evidence/ducktyper-d5p0-instruments/` (1157 OK / 0 FAILED)
- D5-P1 instruments: `/Users/rodbot/evidence/ducktyper-d5p1-instruments/` (44 OK / 0 FAILED)
- D5-P0 blind contract: `/Users/rodbot/evidence-contracts/ducktyper-d5p0-blind-contract/` — **separate root on purpose**
- D5-P2 receipts: `/tmp/ducktyper-d5p2-20260831-receipts/` — **still volatile, not yet promoted**

**The blind-contract separation is load-bearing, not filing hygiene.** A contract
stored beside the instruments it grades stops being evidence of independence, and
that separation cannot be reconstructed after the fact. Never merge those roots.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
