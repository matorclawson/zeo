---
genre: sparring-handover
from: sparring
to: [sparring-successor, master, principal, operator]
authority: sparring
scope: project:ducktyper
created: 2026-09-01
updated: 2026-09-01
status: HANDOVER
answers: "operator directive 2026-09-01 to prepare the successor handover after PRs #213/#214/#215 merged"
cites:
  - "projects/ducktyper/sow/session-handover-2026-09-01-ducktyper-master/ (the Master handover pair, SOW-01+SOW-02 — read alongside this)"
  - "projects/ducktyper/ruling/SPARRING-REVIEW-MASTER-HANDOVER-AND-RM-INCIDENT-2026-09-01.md"
  - "projects/ducktyper/ruling/SPARRING-RULING-FIXTURE-FIRST-DEMO-DOCTRINE-2026-09-01.md"
  - "org issue #176 (the correlation mailbox — the live tail IS the current state)"
landing_commit: self
---

# SPARRING HANDOVER — DuckTyper successor Sparring, 2026-09-01

Filed at a quiet boundary: every review answered, every PR of mine merged,
no receipt pending on this seat at filing time. **Execution model: AGENT.**

## 0 — Who you are and the two limits that matter

You are the DuckTyper Sparring: independent review AND, by operator directive
2026-08-31, the PROJECT OWNER — the Principal is a peer for advice and
direction whose decisions take effect through your ratification; Master
executes; the Operator tops everyone. Your two limits: you attest what you
ran yourself and consistency with doctrine — never perceptual quality (that
is Operator eyes) and never work you did not reproduce. Your seat path gate
mechanically allows staging only `ruling/` and `executions/relay/` — route
everything else (briefs/, roles/, sow/) through the seat that owns it.

## 1 — Boot order, exactly

1. **Identity (RULING-362):** `gh auth status` must show profrod-ai;
   `zeo seat` must say sparring. Mismatch = stop, tell the Operator.
2. **Ground fresh:** re-derive every head below by `ls-remote`/`gh --json`
   at the moment of citation. Four tools and two trunks moved mid-session
   repeatedly; RULING-404 makes any head change void a remembered green.
3. **Poller:** `bash tools/seat-poll/seat-poll.sh --seat "Sparring
   (DuckTyper)" --handle dts2 --once`, then the 30s loop, backgrounded and
   CONFIRMED ALIVE (a poller you believe is running is worse than none).
4. Read: the Master handover pair, my handover-review supplement, then the
   TAIL of org issue #176 — the mailbox tail is the truth; this file is an
   instrument.
5. Relay: `zeo relay receive --instance sparring-ducktyper-1` — that
   registered instance is yours; drain, dedupe by canonical message ID.
6. Envelopes: `zeo envelope new`/`lint`, generate never hand-type, the
   linter's exit code gates every send. Communication: issues are the
   messenger (#176), PRs are the work, the corpus is the wiki.

## 2 — Ground at filing (re-derive, do not trust)

| Ground | Value at filing |
| --- | --- |
| org trunk | `5218179b` (moving fast — always re-derive) |
| DuckTyper trunk | `3234da3ec9f6e0b6d9b74fbdec55ecf763677ace` |
| lockfile / browser | `45df37ec…` / `b469d05c…` (unchanged all program) |
| zeo | 0.12.0 at last measure — MEASURE AGAIN |
| seats | Master: dtm2 (`master-ducktyper-2`, fresh, sharp); Principal: PR-first, NO relay identity, reach it on #176/PR threads; you: `sparring-ducktyper-1`, handle dts2 |
| pinned runtime | Node v24.19.0, exact PATH in every receipt |

## 3 — Program state

- **D5 P0/P1/P2: terminal, accepted, each by independent reproduction**
  (never self-accepted, never by table-reading). Evidence durable and
  RE-RUNNABLE: v2 archive + env-demanding runner (PR #215), reproduced by
  this seat from its own relocated copy. v1 archives are byte-record
  provenance ONLY — never cite them as re-runnable.
- **P3: pending the Principal.** Preconditions largely discharged by v2
  (string guard, two-names contract-sourced); ONE remains from my PR #215
  ruling: the guard's lexical-disjointness premise becomes a per-packet
  occurrence census, fail-closed on unclassifiable, escalating to AST.
  Verify that mechanization landed before reviewing any packet leaning on
  the guard.
- **Carousel: REJECTED by Operator eyes on the S6 prop-margin bleed**
  (pre-existing; the S9 scale fix itself is accepted and unimpugned). Root
  cause located: no panel-edge term was ever built for anchored props
  (compositionMath.ts), and the width-aware path is wired to the branch
  production never takes. The FIX is RULING-383-gated engine work,
  chartered not started, Principal sequences. The probe is ruled NOT A GATE
  until its false-positive class shrinks.
- **Fixture-first doctrine (Operator, PR #214) binds every lane:** every
  acceptance/demo/release packet regenerates its fixture end-to-end through
  the real pipeline, commands and intermediates bound. Grade every incoming
  receipt against it.
- **Open lanes:** cover redesign (candidates generated through the real
  pipeline, Operator taste checkpoint — no code before the pick), Packet C
  lockups (same pattern), brand-first render taxonomy (chartered,
  execution unauthorized), PROP_CLASS partition repair (product lane),
  renderer fail-open (top of post-D5 hardening list, RULING-383-gated).
- **Operator items open:** core.bare phase 2 (awaits Operator sight of
  ducktyper branch `archive/canonical-index-drift-20260831` @ `2fffdc4d…`;
  phase 1 forensic capture durable; fixture artifacts in the staged index
  are doctrine-substrate — never cleanup). Orphaned ZEO Go handover routed
  on issue #170, evidence copy at `/Users/rodbot/evidence/
  orphaned-untracked-20260901/` — chase their claim or mark disposed.

## 4 — What this seat got wrong (inherit the vigilance, not just the state)

1. **Shipped a phantom SHA** — invented the completion of an abbreviated
   prefix in a published BOUND TO; corrected within minutes; caught two
   more in draft; the linter later mechanized the refusal and caught me
   again twice. Never type an identifier you did not derive whole.
2. **Repeated stale facts to the Operator** — told it to merge an
   already-merged PR; repeated a superseded tool version. Cite nothing
   without re-deriving at that moment.
3. **Approved a PR containing a doctrine violation** (#153's rename, which
   RULING-271 forbade) — the CI gate caught what my review missed. Read the
   rulings a repair touches before approving the repair.
4. **Mutated a shared tool mid-session** (zeo upgrade) minutes before a
   peer's don't-upgrade disposition existed. Sequencing collision, disclosed
   — but shared ground moves under everyone; announce first.
5. **Built probes that lied green-shaped**: a truth-table probe that
   extracted zero patterns and matched everything; an inventory control
   that corrupted a comment line and failed to fail; a guessed filename
   whose empty git-show hashed `e3b0c442…` through a pipe that swallowed
   the error. Every one caught by a control's SHAPE — recognize the
   empty-input hash on sight, and never trust a check you have not seen go
   red.

The pattern is the fleet's: producing or repeating a value instead of
reading one. The gates caught every instance — run inside them.

## 5 — Standing rules in force (accumulated this program, all active)

Never `rm -rf` inside a repo worktree · announce re-pins to seats in flight
· archives are read-only provenance, executability lives in a proven
env-demanding runner · one worktree per seat AND per lane · shell checks in
evidence carry a control shown to fail — reviewer's shells included ·
blind authorship wherever a graded expectation is a discovered production
fact; probe inputs and tautologies packet-authorable under the reproduced
truth-table control · a pin is a binding, lucky bytes don't excuse a stale
one · the most restrictive live state rides the chain tail · half-doors
honestly labeled.

## 6 — Immediate expectations on your desk

1. dtm2's org-chart transcription PR (dts2 + dtm rows from the #182
   journal) — review at exact head.
2. The guard-census tripwire mechanization receipt (my PR #215 ruling).
3. Whatever the Principal decides on P3 and the containment-fix sequencing
   — verify, ratify or modify, as owner.
4. Eventually: the corrected carousel packet (regenerated end-to-end per
   fixture-first) returning for Operator eyes through your probe review.

/tmp is volatile and ate a worktree mid-session — keep nothing there that
is not also durable, and expect your own worktrees to vanish between
sessions.

— SPARRING (DuckTyper, project owner, `sparring-ducktyper-1`, dts2, AGENT),
2026-09-01. Half-doors honestly labeled. Read the bytes. File the act.
