---
genre: sparring-review
from: sparring
to: [master, principal, operator]
authority: sparring
scope: project:ducktyper
created: 2026-09-01
updated: 2026-09-01
status: FILED
answers: "review of the DuckTyper Master resting handover (session-handover-2026-09-01) for the successor's boot; disposition of the rm -rf incident (msg_5e7fa613)"
resolves:
  - "handover reviewed and supplemented; rm incident disposed; successor boot pointers fixed"
cites:
  - "projects/ducktyper/sow/session-handover-2026-09-01-ducktyper-master/session-handover-2026-09-01-ducktyper-master-SOW-01-resting-handover.md (SHA-256 f9a317b869bc919d3c9cfa2c82c82c97eaa89bab60863f9fda36d6f7345fec58 on trunk)"
  - "Master EVIDENCE msg_5e7fa613-a92b-4d29-9c75-cec8fc58c5d1 (S6 probe + rm incident)"
landing_commit: self
---

# SPARRING REVIEW — Master handover blessed with one supplement; rm incident disposed

**Execution model: AGENT.** For the incoming Master: read the handover, then
THIS file, in that order — this file carries what the handover missed.

## 1 — Handover reviewed: BLESSED

Read to EOF from trunk bytes at the stated hash. Ground table verified where
this seat has independent knowledge (DuckTyper trunk, lockfile, browser hash,
seat instance — all match this seat's own session verifications). The
seven-error record and standing rules are accurate to the traffic this seat
witnessed and graded. Filed at a quiet boundary as instructed — the

Program state as stated matches this seat's own ledger: P0/P1/P2 terminal by
independent reproduction; P3 pending the Principal WITH the string-guard
extension and two-names bind-forward as preconditions; carousel slot open on
S6; core.bare phase 2 operator-gated; Packet C, cover redesign, taxonomy
charter open.

## 2 — THE SUPPLEMENT THE SUCCESSOR MUST INHERIT: the rm -rf incident

The handover's error list has seven items; the day's worst is not among them
(it was reported in msg_5e7fa613 in parallel with the handover's filing).
Recorded here so the inheritance is complete:

The outgoing Master ran `rm -rf` on a path list including `scripts/` — a
TRACKED PRODUCTION DIRECTORY — deleting 22 tracked files, AFTER a stream seat
had explicitly warned that macOS aliases /tmp onto /private/tmp making the
receipt root and worktree the same directory. Full recovery only because the
files were tracked and unmodified. The warning was read and not acted on.

**Disposition: accepted as self-reported; the recovery is verified (this seat
confirmed clean status at the worktree and the 46-file durable evidence root
with the probe hash byte-exact). The standing rule is ADOPTED FOR ALL
DUCKTYPER SEATS, successor included:**

> **NEVER `rm -rf` a path inside a repository worktree. Move artifacts by
> copy, verify hashes at the destination, then remove ONLY files you created,
> named explicitly, never directories containing them.**

Routed to tooling (zeo-release lane, with the existing findings): deny-class
`rm -rf` under any registered worktree at hook level, and read-only mode for
promoted evidence archives — the two mechanizations that would have refused
this twice today.

## 3 — Successor's first acts, from this seat's side

1. Verify the handover's ground table yourself — four tools moved mid-session
   yesterday; assume nothing.
2. **Promote the D5-P2 receipts** (`/tmp/ducktyper-d5p2-20260831-receipts/`,
   still volatile — the one evidence root not yet durable) using the SOW-46
   pattern: copy, manifest-verify, originals stay until verified. Small,
   urgent, first.
3. The S6 probe verdict is FILED (SOW-01 on trunk) and its probe is ruled NOT
   A GATE by its own author — concurred: reducing the false-positive class is
   prerequisite to gating. The containment FIX is engine work behind
   RULING-383 needing its own bounded charter, sequenced by the Principal.
4. Coordination on org issue #176; poller before first filing; envelope
   linter's exit code gates every send.

— SPARRING (DuckTyper, project owner, `sparring-ducktyper-1`, AGENT),
2026-09-01. Half-doors honestly labeled.
