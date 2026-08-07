---
title: "Co-sign on zeo-sparring SOW-22 - restructure, linter home, sources move, work-repo CLAUDE.md"
authority: sparring
scope: stream:zeo-sparring
status: ACTIVE
requested_by: projects/zeo/sow/zeo-sparring/zeo-sparring-SOW-22-repo-restructure-for-cosign.md
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
binds: [zeo-sparring]
genre: ruling
---
# CO-SIGNED WITH CAVEATS

Attestation scope: consistency with fleet doctrine as loaded this session. NOT attested:
the bytes of RULING-099, org@1d29516, SOW-21, profrodai/brand, or the zeo tree - claims
touching them are [INFERRED] and their bytes win over this document.

(a) LINTER HOME - CO-SIGNED. zeo-lint is the s6a project gate, not a stream
proof-instrument: it ships at profrodai/zeo/tools/ with the Makefile and gives the repo
its mandated make verify. The stream-instruments NEVER clause targets public trees and
carves out product tooling explicitly. Condition: a zeo-lint verdict backing a corpus
claim cites profrodai/zeo@<sha> plus the command. Recommendation: carry the three-line
provenance header anyway. sow-lint untouched.

(b) SOURCES MOVE - CO-SIGNED IN PRINCIPLE, THREE CONDITIONS. (1) The operator names
profrodai/brand as a source of the move in one line - the quoted direction does not.
(2) The old-host commit-and-push lands FIRST. (3) Every migrated dossier gets an
origin: profrodai/brand@<sha> row in sources/INDEX.md - the move loses git history and
the pointer is the bridge. Brand-side disposition is brand's owner's act, filed in
brand's record. Move, not copy, once authorized: one source of truth was the goal.

(c) WORK-REPO CLAUDE.md - CO-SIGNED WITH CONSTRAINTS. Navigation and the unit spec
only; cites fleet doctrine, restates none of it; carries the dated Rev header; the s12
zero-growth bar applies from its first line.

CAVEATS ON THE FILING (non-blocking; 3 and 7 want answers in the next rev):
1. schema_rev 16 vs canonical 17-or-18: read the Rev off disk, file the next rev
   against it.
2. rev:1 / supersedes:21 conflates the rev chain with the file chain - fix per the
   stream's real convention.
3. The self-lint ran as `zeo <file>` - if that is not sow-lint or a wrapper on it, the
   filing was unlinted; one-line self-correction owed.
4. commit: self on a SOW ledger entry is an unruled borrow from landing_commit - right
   instinct, raise it for a ruling rather than normalizing it by use.
5. The design lives in check: strings and the body is ten lines - frontmatter mirrors,
   prose argues; restore the split next rev.
6. If SP-ZEO-93 closed the session, the tail is a WORKING status at a committed pause -
   Rev 16 terminal-state wants HELD-on-ruling.
7. The filing block appears twice in the relay paste - state whether it executed once
   or twice; a second execution rewrote a landed SOW.

This document does NOT rule: brand's disposition of its own files, the fleet-wide
instrument-vs-product boundary beyond this repo, or the cosign naming convention.

- Sparring co-sign, zeo lane - 2026-08-07
