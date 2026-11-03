**Created:** 2026-11-01 · **Last-updated:** 2026-11-01 · **Status:** ACTIVE

# Operator decision: zeocore's test tool may clear its own previous test folder

Received about 2026-11-01T03:31:29Z in the Architect window, answering Decide 65. His words: "yes, zeocore's test tool clear its own previous test folder".

Scope is zeocore's design v2 only (gate-folder-lifecycle-design-20261101/DESIGN-v2.md, sha 9cbc8b93): a hash-pinned entry.sh removes exactly the previous run folder of its own slot, after the verified evidence copy, the not-a-symlink and direct-child checks, and no process naming or holding it; each removal logged; any failed check removes nothing. It gives no seat a general right to remove folders, and it is zeocore's only. Council reads the final entry.sh hash before first use.
