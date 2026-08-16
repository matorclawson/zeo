- date: 2026-08-16
  stream: rebase-coord
  sow-ref: REBASE-COORD-SOW-2-archaeology-recon.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A ruling that RATIFIES a requesting stream's plan and instructs "your next rev
    cites this ruling" does not make that rev happen — the instruction can go
    unpaid forever with nothing surfacing the gap, because the requester's chain
    never gets a second file and the tool's own inbox view can miss the binding.
  ground: >
    RULING-031-merge-queue-live-serialization.md:47-48,85 twice tells rebase-coord
    "next rev cites RULING-031 and records the retirement" (2026-07-19); no such
    rev was ever filed (grep -rl RULING-031 projects/ducktyper/sow/rebase-coord/
    → empty) and `zeo --inbox rebase-coord` reports 0 answered-by-ruling despite
    RULING-031's own requested_by/binds fields naming this exact stream.
