# tools/doctrine/ - the transforms that carry doctrine between org corpora

Filed under the doctrine-propagation ruling. Doctrine flows OUTWARD from this canonical
corpus; these are the two transforms that carry it, and they live here for the same reason
proof-instruments do (RULING-049): a transform in a transit folder evaporates and gets
rebuilt from memory.

- `scaffold-org-corpus.sh` - FOUNDS a new org corpus from canonical. A new org is founded by
  this script, never hand-built: a hand-built corpus starts stale on day one.
- `resync-inherited-corpus.sh` - RE-DERIVES an existing corpus's inherited files. Skips and
  REPORTS any file lacking `UPSTREAM-SHA:` - that file is locally authored and is never
  re-derived (profrodai/RULING-001 A3).

REFERENCE-AT-USE: run from this path against the target corpus. Never copy a transform into
a downstream repo. WHEN TO RUN: `sow-lint --resync-check` reports a stale `UPSTREAM-SHA`.
Each script carries the three-line provenance header; bump `proven-at` when you re-prove it.
