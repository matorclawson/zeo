- date: 2026-08-16
  stream: quackverse-lint-mypy-backlog
  sow-ref: SOW-44 (archaeology recon, chain-archaeology program)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A per-rev "named debt carried forward" list is not itself a durable carry-forward
    mechanism — an item can silently exit the list between two revs with no diff-visible
    removal event, and nothing in the schema flags the drop. A stream that wants a debt
    item to survive should give it its own SOW row or ledger entry, not rely on prose
    repetition alone.
  ground: >
    quackverse-lint-mypy-backlog's own 43-file chain names N803 (18 Google-Drive
    fileId-rename findings) as explicit, RULING-232-declined debt through SOW-22 (n:22,
    round 9) — grep confirms it in every "named debt" list from SOW-01 through SOW-22,
    then zero hits across all 21 subsequent revs (SOW-23 through SOW-43), despite those
    later revs faithfully repeating three OTHER debt items (repo-restructure, a duplicate
    LLMIntegration class, examples/toolkit_usage.py) every single round. Three smaller
    items (a C2 mypy-pin hygiene note, a pandoc output_path UX defect, an orphaned
    mocks.py file) show the identical one-mention-then-silence pattern.
