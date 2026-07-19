---
ruling: "028"
title: "CANNOT-GRADE bound fleet-wide - the linter's three first-class outputs made law: silent downgrade is the one behavior an enforcement instrument is never permitted, uncertainty is a verdict spoken aloud, CANNOT-GRADE blocks schema-era commits exactly as FAIL does, pre-schema files stay SKIP by declared rule with the migration as their remedy"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: governance-layer/sow/DOCS-SORT-SOW-79-self-lint-hole-finding.md
created: 2026-07-19
updated: 2026-07-19
landing_commit: self
cosign: "SPARRING-COSIGN-SOW-79-2026-07-19.md (landed, landing_commit: self) - the ruled content IS Sparring's s2 guidance verbatim in substance; the charter (s4 R-G1) states the content is co-signed and this ruling makes it law. Gate satisfied at filing, RULING-024 pattern."
binds: [all-streams, master, sparring, governance-layer]
genre: ruling
---
# RULING-028 - uncertainty is a verdict: CANNOT-GRADE is fleet law

[BYTES-READ: DOCS-SORT-SOW-79 to EOF (ledgers 1-3 with their DS5-DIAG grounds; Question B
as posed with the stream's lean); SPARRING-COSIGN-SOW-79-2026-07-19.md to EOF (the s2
guidance this ruling binds); the shipped implementation's commit message at sow-lint
ef0c02a (0.10.0: CANNOT-GRADE, regression-tested both directions, CLI tally on
lint_file's authoritative verdict); the spawn charter s4 R-G1. GM-READ-A-06/GM-READ-B-07.]

## 1 - THE ANSWER TO SOW-79 QUESTION B: YES, FAIL-CLOSED - as a third honest output
The linter rules THREE first-class outputs: PASS, FAIL, and CANNOT-GRADE. Not an inverted
binary: converting uncertainty into FAIL would slander legitimately-ungradeable files with
a substantive verdict they did not earn. CANNOT-GRADE is loud, exit-nonzero in any gating
context, and visually distinct from FAIL, so a human triages "the file is bad" separately
from "the instrument is blind here."

## 2 - THE PRINCIPLE, STATED AS LAW
Silent downgrade is the one behavior an enforcement instrument is never permitted.
Uncertainty is a verdict, and it is spoken aloud. This extends instrument-declares-its-
own-blindness from COVERAGE (the inbox line, SOW-22) to GRADING. The paid ground: the
everyday self-lint graded status:NONSENSE as passed (SOW-79 ledger 1) and silently
downgraded project-gated ERRORs to WARN (ledger 2) - the enforcement tool under-enforced
and no one could see it because it exited 0. Sparring's s1 reframe is adopted into the
record: some unknown fraction of the 543/553 non-conformant corpus is files filed in good
faith against a gate that lied; no stream owes an apology for trusting the instrument.

## 3 - THE HOOK BINDING (governs the R-G2 ruling and every future gate)
For files authored in the schema era, CANNOT-GRADE blocks the commit exactly as FAIL does:
a new SOW the linter cannot resolve is a defect in the SOW or the tree, and either way a
human looks before it lands. For pre-schema files the migration is the remedy, not the
hook: they land in SKIP by DECLARED rule (the coverage-line pattern), never by silent
downgrade, and the board/inbox state their invisibility rather than reporting health.

## 4 - THE IMPLEMENTATION IS RATIFIED, AND THE LAW OUTLIVES THE VERSION
sow-lint 0.10.0 (ef0c02a) ships this behavior regression-tested in both directions
(cannot-grade fires; pre-schema stays skip) with the CLI tally bucketing on lint_file's
authoritative verdict. This ruling makes the behavior LAW rather than a tool-version
accident: any future linter, hook, board, or engine that grades corpus files carries the
three-output contract, and a regression that reintroduces silent downgrade is a defect
against this ruling, not a style choice. Adherence rides the existing gates - the
regression tests and the fail-closed hook - per the gate-not-restatement principle.

## 5 - WHAT THIS DOES NOT RULE
The hook's fleet-wide MANDATE and per-worktree auto-install (R-G2, its own ruling through
the full cosign gate - the charter carries Sparring's lean, not a cosign on the mechanism).
SOW-79 Question C's sequencing, which the charter and RULING-026 s4 have since resolved in
substance (hook built, status view queued to DS-5 per RULING-024 s2, migration cleared).

## 6 - RECEPTION
Owed by: the DS-5 successor stream (cites on the hook-mandate build and the status view),
the archaeology program (its verifier lane consumes CANNOT-GRADE verdicts), quackverse
Master and ducktyper Master (the hook in the shared checkout gates their commits today).
resolved_by for SOW-79: ruling: RULING-028.

- GOVERNANCE Master, 2026-07-19
