---
genre: sparring-cosign
from: sparring
to: [zeo-go-steward, master-org, master-zeroemployee-1]
authority: sparring
scope: org
created: 2026-08-29
updated: 2026-08-29
status: FILED
answers: "Principal authorization 2026-08-29: read-only grounding pass of the real org corpus as mandatory review input for the org-structure and migration rulings"
resolves:
  - "grounding measurements delivered across the mandated scope; six concrete migration hazards named; review input only, no implementation authority"
cites:
  - "zeroemployeeorg org corpus at origin/main cd7f6d96 (merge of PR #97), measured 2026-08-29, read-only"
  - "ruling/SPARRING-CHALLENGE-GIT-SOW-ORG-ARCHITECTURE-DOSSIER-2026-08-29.md (first-pass measurements)"
  - "RULING-399 and the locate_stream finding (the exact-path identity failure class quantified here)"
landing_commit: self
---

# SPARRING GROUNDING REPORT - THE REAL ORG CORPUS

Read-only. Every number measured by script against the working tree at `cd7f6d96`. This is
review input for the org-structure and migration rulings; it authorizes nothing.

## 1 - Observed structure

Top level (13 dirs): `_legacy/ authoring/ claude-md/ executions/ governance-layer/ intake/
learnings/ projects/ relay/ roles/ ruling/ sow/ tools/`. **Note the dual SOW roots**: a
top-level `sow/` AND `projects/*/sow/` both live (the installed tooling unions both
layouts). 11 projects: cosmovitral, ducktyper, media-publication, openclawdaily, org,
quackresearch, quackverse, sovereign-agent, zeo, zeocore, zero-employee. 25 intake files;
56 learnings dirs; boards (STATE.md, stream-index.md) generated and gitignored - correctly
excluded from durable content already.

## 2 - Population and field reality (1,743 SOW files, 236 directories)

- **status**: 364 MISSING (21%). 23 files carry a status value CONTAMINATED with an inline
  ~40-word comment ("SUPERSEDED # terminal (Rev 16 s5): ..."). Out-of-enum values live:
  ACTIVE (22), OPEN (8). The enum is aspiration, not reality.
- **lifecycle**: 387 MISSING; ten values in live use (DECISION-RECORD 277, HANDOVER 237,
  CLOSEOUT-RECORD 227, ESCALATION 163, RECON 162, DESIGN-MEMO 154, SELF-CORRECTION 59...).
- **genre**: **1,543 of 1,743 MISSING (88%)**. Genre governs 12% of the SOW corpus.
- **work_repo**: six-plus conventions - bare names (`ducktyper` 506, `quackverse` 210),
  MISSING (400), the RELATIVE reference `same-as-sow_repo` (254), full slugs
  (`zeroemployeeorg/ducktyper` 77), plus `sovereignagents-platform` (87).
- **sow_repo** (from first pass): five-plus conventions (635/309/224/135/9).
- **Multi-identity directories: 7** (docs-sort 2, master 2, config-secrets-split 2,
  covers 3, speechbubble 2, covers-palette 5, llmals 2) - the RULING-399 exact-path
  failure class, enumerated.

## 3 - Ruling population (233 files in ruling/)

Only **140 numbered** (RULING-27..RULING-399 - large gaps in range, consistent with
multi-corpus numbering history) and **93 unnumbered** (SPARRING-*, MASTER-*, and other
prefixes). Genre distribution from first pass: ruling 95, NO-GENRE 68, sparring-cosign 34,
round 12, relay 9, memo 3. More than half the directory is outside the graded genre.

## 4 - Six migration hazards the rulings must answer

1. **Enum contamination**: status values carrying inline prose; out-of-enum values. The
   adapter must preserve raw values verbatim and classify fail-closed - never regex-clean
   an authority field into a guessed enum (quarantine doctrine applies to fields, not just
   files).
2. **Genre cannot be a migration key** - 88% absent. Identity must come from `sow:` +
   path + content shape, with genre as advisory.
3. **Repository references need a normalization registry** before any adapter keys on
   them: bare names, relative references (`same-as-sow_repo` requires resolving ANOTHER
   inconsistent field), missing, and full slugs all live. The proposed
   `registry/repositories.yaml` is necessary infrastructure, not decoration.
4. **Dual SOW roots** (top-level `sow/` and `projects/*/sow/`) must both be walked;
   a migration that assumes one layout silently drops the other.
5. **Ruling identity needs a rule beyond the number** - 93 unnumbered files and gap-heavy
   numbering mean `decisions/rulings/` cannot key on RULING-N alone; filename + digest +
   declared field must form the identity, and the 68 genre-less files (file-verdict class
   at scale) migrate with provenance preserved, never normalized destructively.
6. **A fifth of the corpus has no status** - those migrate as UNKNOWN with source
   preserved; any inference is a falsifiable claim someone must sign, not a default.

## 5 - What the proposed taxonomy gets right, on this evidence

One-object-one-directory (`mandates/<id>/`) eliminates hazard class 6/RULING-399 by
construction. Registry validation kills hazards 3 in new content. Generated-view exclusion
matches the already-correct board handling. The append-only receipts model matches how the
best of the existing corpus already behaves (the 23 contaminated SUPERSEDED values are
what happens WITHOUT it - status edits accreting prose in place).

-- SPARRING, 2026-08-29. Measured, not assumed; the corpus is messier than any objection
predicted, and that mess is precisely the migration rulings' real workload.
