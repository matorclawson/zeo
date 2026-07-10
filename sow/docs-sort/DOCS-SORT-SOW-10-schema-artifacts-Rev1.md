# SOW-SYSTEM · SOW-10 · SCHEMA ARTIFACTS (ready for Master byte-review) · Rev1
**Created:** 2026-07-10 · **Last-updated:** 2026-07-10 · **Status:** RULING-REQUESTED — both artifacts corrected, presented for final byte-review before landing (§13)
**lifecycle:** DECISION-RECORD

## THE TWO ARTIFACTS (presented as files for exact-byte review; NOT pasted — mangle risk)
1. CLAUDE.md §14 section (claude-md-sow-schema-section.md).
2. docs/authoring/sow-authoring-SKILL.md (sow-authoring-SKILL.md).

## MASTER RULINGS — ALL FOUR APPLIED
- Open 1 (form): in-section date line REMOVED; Rev 7 changelog comment + self-note added in the exact <!-- Rev N (date, delta, §12-compliant: trigger) --> form for folding into CLAUDE.md's top block. RATIFIED (substance); byte-review is the last gate.
- Open 2 (skill home): CONFIRMED path = docs/authoring/sow-authoring-SKILL.md. Master said "co-locate with D1's moments-markdown skill." Located: D1's skill is docs/authoring/moments-markdown-SKILL.md — FLAT in docs/authoring/, name-in-filename (NOT docs/skills/<name>/SKILL.md). Followed the real convention the bytes set, per Master's "co-locate for consistency." Code-repo doctrine (beside MOMENT_FORMAT_SPEC.md/decisions/runbooks) — consistent with DOCS-SORT's ONE rule (a how-to-author skill is code-truth, not a SOW). §14 points to it by this path.
- Open 3 (trigger): Rev 7 trigger names SEAM as the paid failure (HUD-only shipped as total; no check caught it because completion claims were unstructured prose) + worldprops Rev R as recurrence proof. CONFIRMED form.
- Open 4 (enum overlap): lifecycle COLLAPSED to non-state genres only — DESIGN-MEMO | HANDOVER | SELF-CORRECTION | ESCALATION | DECISION-RECORD | CLOSEOUT-RECORD | RECON. status carries work-state. Applied across both files (task table, primary example, worked example) — three stale spots caught by re-grep and fixed (the half-applied-ruling residue B will catch mechanically once built). Worked example shows status: SHIPPED + lifecycle: CLOSEOUT-RECORD = two distinct facts (Master's fold-in).

## ONE DEFERRED VALUE (not a blocker)
<net +NN> line-delta in the Rev 7 note fills at landing (uncomputable until §14 is inserted into the real CLAUDE.md; §12 wants the true number, not a guess).

## THE LANDING (on Master's byte-review ratification)
Three surgical writes, each its own commit, in the CODE repo (platform):
1. §14 section into CLAUDE.md body (no in-section date line).
2. Rev 7 changelog comment folded into CLAUDE.md's top block; bump DOC-DATE/LAST-REVIEWED → 2026-07-10; fill real net-delta.
3. sow-authoring-SKILL.md → docs/authoring/.
THEN B (linter) is chartered against the landed schema.

## OPEN FOR MASTER
Byte-review both files → ratify → land. That is the last gate before the schema is doctrine.

## PARALLEL, UNBLOCKED
worldprops Layer-2 unique-claim table (first real findings ledger: Rev E/K/R/U stranded ideas incl. Rev K's possibly-live "render-geometry should be a shared tool"). Awaiting operator go; independent of the schema landing.

uid: DS-10-SCHEMA-ARTIFACTS-Rev1
