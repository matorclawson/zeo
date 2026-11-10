# Go Unit 2A — golden compatibility and read-only inspection

Unit 2A implements read-only inspection of existing Python ZEO corpora. The
compatibility claim is limited to lossless interpretation of the overlapping
governance surface: corpus discovery, SOW/ruling/design identity, declared and
normalized status, relationships, unknown frontmatter preservation, Git facts,
diagnostics, deterministic snapshots, and a canonical plan digest.

It is not a behavior-for-behavior port of the Python CLI. Python at source
commit `0cd4a0e2f7c20a52bc9437ff5332c2027f531c5b` is the pinned transitional
baseline for the overlapping semantics used in this unit.

RULING-378 state is explicitly outside Unit 2A import scope. `.zeo/provisioning/`
is host-local Python runtime/provisioning state. `migrate inspect` reports that
directory as excluded local runtime state, counts files for operator visibility,
and does not read, copy, expose source paths from, or serialize provisioning
receipts as governance records.

Unit 2A must remain source read-only. Transactional apply, generations/current,
receipt-backed migration, rollback, and rebuildable SQLite projections belong
to Unit 2B.
