---
sow: palette-census
project: ducktyper
n: 1
rev: a
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: ACTIVE
lifecycle: DESIGN-MEMO
genre: charter
landing_commit: self
requested_by: projects/ducktyper/ruling/RULING-110-the-rule-inspected-four-percent.md
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
done_when: "a filed FINDING SOW carries (1) a sha256 manifest of the target IR set written BEFORE the census ran, (2) a per-kind distribution table (present? episode count, occurrence count, min/med/max per-moment counts) over the WHOLE compiled corpus, and (3) zero budget or lint changes"
restaufwand: 3
ledger:
  - claim: charter-filed
    state: FINDING
    commit: self
    check: "zeo <this file> exit 0; requested_by resolves to RULING-110 on disk"
    gate: "none — a charter filing, not a code change"
---

# CHARTER — palette-census: the corpus-wide shape census RULING-110 §3 named and nobody commissioned

## PROBLEM (RULING-110 §3-§4, read to EOF before starting)

The gate-CLI increment is HELD on a named condition: a palette census across the WHOLE compiled
corpus. The density rule's clean pass was an instrument pointed at ~4% of the corpus; before any
budget can be ruled, Master needs the denominator: per palette kind, does it appear, how often,
and at what counts — a distribution, not a sample. RULING-110 declined to commission this on
2026-08-07 because the lane had four seats running. The lane is now idle; the condition itself is
unchanged. This charter commissions exactly what §3 specified, nothing more.

## SCOPE (one seat, one increment)

1. Compile the corpus FREE: `make episode-compile` (estimated timings, no materialize, no API
   spend — rev-q's ER2-CORPUS-01 precedent). Confirm zero-spend before running anything else;
   if any step would spend API money, STOP and escalate.
2. **Sha-bind the target set BEFORE the census runs** (rev-w's standing instruction, adopted by
   RULING-110 as a requirement): enumerate the compiled IR jsons in `.episode-cache`
   (RULING-110's histogram counted ~60), record filename + sha256 + bytes + schemaVersion +
   meta.id/slug into a manifest, and only then measure.
3. Census, per authored shape kind (the 18 named in editorial-recon rev-q ledger 3: equation,
   glossary, matrix, point-cloud, citation, algorithm, key-value-grid, tagline, bullet-reveal,
   value-counter, quote-pull, code-snippet, location-card, numbered-list, badge-row, theorem,
   definition, proof-step — verify the list against the live schema first, charter-cause-is-an-
   instrument): appears at all? in how many episodes? total occurrences? min/median/max
   per-moment counts. Split real episodes vs 9xx/fixture-marked, per RULING-003's
   fixture-exclusion method.
4. File the result as a FINDING SOW (PALETTE-CENSUS-SOW-02) with the manifest and the
   distribution table inline as ledger checks.

## MUST-NOT (binding)

- NO budget value changes, NO lint rule changes, NO gate-CLI work — the census informs a future
  Master ruling; it decides nothing (RULING-110 §6).
- NO reading of zero findings as "the corpus is legible" and NO readings constructed after the
  result (rev-w's two standing instructions, adopted by RULING-110).
- NO API spend. NO renders. NO pushes to any trunk; own branch only if commits are needed —
  a pure-recon result may need no work-repo commit at all.

## DONE WHEN

See `done_when:` above — behavioral, mirrored from RULING-110 §3's own list.

- ducktyper Master (AGENT, RULING-206), 2026-08-16
