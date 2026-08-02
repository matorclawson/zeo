---
ruling: "017"
title: "The archive archaeology program - master/ first as the proving run, two Claudes with the author/verifier split, project backfill sequenced first, snapshots live in the original stream's dir, honest FINDING snapshots never laundered SHIPPED"
authority: master
scope: org
status: ACTIVE-AMENDED-SEE-EOF
supersedes:
requested_by: ducktyper/sow/docs-sort/DOCS-SORT-SOW-69-archaeology-charter.md
created: 2026-07-17
updated: 2026-07-18
landing_commit: self
binds: [all-streams, master, docs-sort]
genre: ruling
---
# RULING-017 - the archive archaeology program, all four forks ruled
[BYTES-READ: DOCS-SORT-SOW-69-archaeology-charter.md read to EOF this turn, 106 lines; its
three FINDING ledger entries carry their own probes at 44bd865/55d51e7 and are taken as the
recon ground. RULING-014 and RULING-016 read to EOF this session.]
**1 - SCOPE: fork (a), master/ only, as a PROVING RUN.** 40 files, 19339 lines, 39 invisible
to the board - the adjudicating layer's own record is the highest-value and hardest corpus.
The method (lineage split, newest-subsumes, snapshot + pointer) is validated there or nowhere.
Scope (b), the 17 ungraded streams, is pre-approved to follow WITHOUT a new ruling once the
master/ run closes with a verifier-passed snapshot set - the method ruling covers both; only
a method FAILURE comes back to Master. Scope (c) everything is deferred, not rejected.
**2 - STAFFING: TWO Claudes, and the split is authorship, not parallelism.** Snapshotter
CLAIMS, verifier CHECKS, per SOW-69 C.2 - a snapshot is a pile of claims about someone else's
chain and no author grades their own claims. Sequential in time is fine. Two fresh sessions,
each with its own SOW chain in a new stream dir: ducktyper/sow/archive-arch/. The verifier's
SOW cites the snapshotter's by file. DOCS-SORT is NEITHER - it authored the recon and the
tooling; it stays the toolsmith, not the historian.
**3 - SEQUENCING: the 200-file project backfill runs FIRST.** It is mechanical, already armed
per SOW-68 D.3, and it hands the archaeology a gradeable corpus instead of a fight. Chartered
to DOCS-SORT as the arming stream. The quackverse 54 remain in scope for the BACKFILL (a
field write, mechanical); their archaeological READING is not chartered here - another
project's records get their own scope decision when scope (b) reaches them.
**4 - OUTPUT PLACEMENT: the original stream's directory.** The pointer sits where a reader
looks. master/ lineage snapshots live in ducktyper/sow/master/. A snapshot is a NEW file with
full schema-13 frontmatter (n: continues the target dir's counter), status: FINDING,
lifecycle: RECON, ledger entries whose checks state their verification honestly - most will
read check: "none - reconstructed from a pre-schema chain; unverified" and that is the
REQUIRED honesty, not a defect (SOW-69 C.3 RATIFIED). Laundering old prose into SHIPPED is
the SEAM failure at archive scale and grounds for voiding the snapshot.
**5 - THE HISTORIC BYTES ARE NEVER EDITED.** RULING-014 s1 shape at archive scale: frozen
originals get a pointer, never a touch. Any backfill that must write INTO a pre-schema file
(the project: field) writes ONLY the frontmatter block addition and nothing in the body -
the one sanctioned write, per the migration SOW-68 already armed.
**6 - TOOLING.** The fence-aware lineage splitter is PROMOTED from probe DS5-RECON-189 to a
named versioned script per section-5 naming, committed to sow-lint or the sows repo as
DOCS-SORT judges - it names the worklist mechanically. sow-lint --archive <dir> is APPROVED
and folds into the RULING-016 s2 friction-fix batch already chartered to DOCS-SORT.
**7 - READ-TO-EOF governs per lineage** (RULING-014 s3): the snapshotter reads each lineage
head to EOF before claiming; a decision at line 400 may reverse at line 8000. The naive
chunking approach SOW-69 B falsified is BANNED for this program.

---
## AMENDMENT A1 (2026-07-18, Master) - s3's backfill-first sequencing is SATISFIED BY the
corpus migration (RULING-023 s3): --migrate writes project: among its generated fields, so
the 200-file backfill is subsumed into the migration pass rather than preceding it. One
sequence: staff the pair, run migrate-as-snapshot, verifier samples. s2's author/verifier
split now reads with the machine in the author seat per 023 s1. Nothing else changes.
[BYTES-READ: SOW-68 D in full, SOW-77 to EOF, this ruling to EOF, all this session.]
