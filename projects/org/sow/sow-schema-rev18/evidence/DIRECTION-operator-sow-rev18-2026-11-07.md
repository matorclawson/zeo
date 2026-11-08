# Direction: SOW schema Rev 18, a task registry, and onboarding the external council

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE
From: the operator, about 22:30Z and 22:40Z on 7 Nov, in the Architect's session. Recorded by the Architect.

## What the operator said

- "who owns the schema for the sows? where is it living, version 17? provide it, it is time that we think about 18"
- About his discussion with the external council for zeoruntime, which covered seats, SOWs and tasks; a SQLite registry with immutable IDs; and Kanban as a view over tasks: "I want that we fix what you're saying plus that we implement that discussion, but we need clearly to onboard the external council into the sow format"
- "also in this version, we should have lastenheft and pflichtenheft inside such that we can reflect what we wanted and what is the commitment, etc, and yes, not every sow is a pflichtenheft or a lastenheft, we should make it modular and use linters everywhere here for the various options"

## What the Architect found (22:30Z)

- **Doctrine:** CLAUDE.md §5, §13, §14 and §15, and authoring/sow-authoring-SKILL.md, in rodriveracom/org-zeroemployeeorg. The skill says it teaches Rev 17. The CLAUDE.md header says Rev 17, dated 2026-08-02, yet its body already holds two Rev 18 rules: paste-relay physics retired, and §EXPLICIT-PATHSPEC. claude-md/CHANGELOG.md stops at Rev 17. So Rev 18 is in use without having been declared.
- **Enforcement:** zeoruntime. RULING-227 folded sow-lint into `zeo`. The code is in internal/corpus (frontmatter and lint) and internal/authoring (the writer). `SchemaRev = 17` and `MaxSchemaRev = 18` are in internal/authoring/sow.go:27-28.
- **The exact v17 reference and a corpus survey** are being extracted: SOW-SCHEMA-REV17-REFERENCE-2026-11-07.md and SOW-CORPUS-SURVEY-2026-11-07.md.

## Decided

1. **Rev 18 is written by the Architect and approved by the operator.**
   - It declares the two rules already in the text.
   - It adds immutable registry identity, with today's references kept as aliases.
   - It makes SOWs modular: Lastenheft (what was wanted), Pflichtenheft (what is committed), tasks, ledger (evidence), recon, handover, ruling request. Each SOW declares which modules it carries, and the linter checks each declared module, and the traceability between them.
2. **zeoruntime implements it through the external council:**
   - Rev 18 linting and authoring;
   - an authoritative SQLite work registry behind one Runtime service: immutable IDs, aliases, assignments, attempts and revisions;
   - a read-only import of the v17 corpus, which flags duplicates and rewrites nothing.
   Agenda plans and ZeoApp shows the Kanban, all on the same task IDs.
3. **The external council gets an onboarding pack on the SOW format before it builds:** the v17 reference, the survey, the skill, the CLAUDE.md sections, one real SOW of each kind, the Rev 18 proposal, and the operator's discussion.
4. **R6's open defects 8 and 9 are fixed first** (Do 327). The registry work does not wait on them, but nothing is installed until defect 8 is fixed.

## Addendum, 22:55Z: interfaces

Operator, about 22:55Z: "the lastenheft must request interfaces, perhaps we can consider even simulate them with arazzo or openapi or similar even before they get implemented ahead such that instead of just having here pure descriptive text we work with some form of pseudocode that is more binding and precise". Answered in SOW-SCHEMA-REV18-PROPOSAL-v2-2026-11-07.md section 3.9 (interfaces module: OpenAPI, AsyncAPI, Arazzo, JSON Schema; specs in zeocontracts; proposed, mocked, implemented, verified).
