# tools/doctrine/ - the transforms that carry doctrine between org corpora, plus operational migration tooling

Filed under the doctrine-propagation ruling. Doctrine flows OUTWARD from this canonical
corpus; these are the transforms that carry it, and they live here for the same reason
proof-instruments do (RULING-049): a transform in a transit folder evaporates and gets
rebuilt from memory.

- `scaffold-org-corpus.sh` - FOUNDS a new org corpus from canonical. A new org is founded by
  this script, never hand-built: a hand-built corpus starts stale on day one.
- `resync-inherited-corpus.sh` - RE-DERIVES an existing corpus's inherited files. Skips and
  REPORTS any file lacking `UPSTREAM-SHA:` - that file is locally authored and is never
  re-derived (profrodai/RULING-001 A3).
- `private-repo-migrate.sh` - the reusable mechanism for the private-repo-account-migration
  program (`projects/org/sow/private-repo-account-migration-build/`): pre-flight dest-account
  plan-tier check, live private-repo enumeration, prepare-transfer (exact command + local
  cleanliness check), after-transfer (remote update + rename + fetch verify), and
  verify-corpus-root (zeo --triage + persona resolution). Never executes the actual
  `gh api .../transfer` call itself -- that remains the operator's own personal act, always
  (member-role identities cannot hold org-owner/repo-admin rights the API requires, confirmed
  live via a real HTTP 422 in private-repo-account-migration-SOW-1).

REFERENCE-AT-USE: run from this path against the target corpus/repo. Never copy a transform
into a downstream repo. WHEN TO RUN scaffold/resync: `sow-lint --resync-check` reports a
stale `UPSTREAM-SHA`. WHEN TO RUN private-repo-migrate.sh: any step of the private-repo
migration program, per its own `--help`.
Each script carries the three-line provenance header; bump `proven-at` when you re-prove it.
