# SOW-SYSTEM · SOW-10 · SCHEMA ARTIFACTS — status + a format-conformance finding · Rev1
**Created:** 2026-07-10 · **Last-updated:** 2026-07-10 · **Status:** HELD — artifacts drafted + presented, one format fix owed before landing (§13)

## THE TWO ARTIFACTS (Master's "bring me both" — drafted, presented for review)
1. CLAUDE.md §14 canonical-SOW-schema section (short: rule + fields + enums + SEAM-proof + pointer to skill).
2. sow-authoring/SKILL.md (full how-to; house convention matched; worked example from llmals Rev Z).
Both content-complete and ratify-ready on SUBSTANCE (schema ratified by Master: frontmatter+prose, BLOCKED≠HELD, SHIPPED-over-DONE, SELF-CORRECTION first-class, ledger[]{claim,state,commit,check} keystone with check required-or-explicitly-absent for SHIPPED). Presented as files for exact-byte review (not pasted — paste-mangle risk on 120 lines).

## FINDING (self-audit against real Rev6 bytes — my §14 draft violates §12/§13 FORM)
Read the actual Rev6 changelog block. My draft mis-formatted the revision header two ways:
- WRONG: I put a `**DOC-DATE … · net +NN lines**` line INSIDE the §14 section.
- RIGHT (Rev6 actual): revisions are `<!-- Rev N (date, delta, §12-compliant: named trigger) — TRIGGER: … -->` entries in the changelog COMMENT block at the doc top, each with a self-note justifying its token delta. The section body carries NO date line.
- TRIGGER must name a PAID FAILURE (Rev4=298 lint errors, Rev6=undated-rot). SOW-SYSTEM's is: SEAM — a SHIPPED overclaim no check caught (cost: trust in the record; recurrence proven by worldprops Rev R self-catching the same class). That is a real named paid failure, §12-compliant.
So landing §14 = (a) add a `Rev 7` changelog comment + self-note to CLAUDE.md's top block (trigger: SEAM/SOW-SYSTEM), (b) insert the §14 section body WITHOUT an in-section date line, (c) update DOC-DATE/LAST-REVIEWED to 2026-07-10, (d) fill the real net-line-delta.

## OPEN FOR MASTER (the landing gate)
1. Ratify the two artifacts as presented (substance) + this format-conformance fix (form).
2. Where does sow-authoring/SKILL.md physically live? (our doctrine, not an Anthropic skill — wants a version-controlled home; I don't know the skill-load path.)
3. Confirm the Rev 7 changelog trigger line naming SEAM as the paid failure.
4. (flagged, Master's call) status/lifecycle enum overlap — collapse lifecycle to non-state genres only, or keep as ratified?

## STATE
Nothing landed in CLAUDE.md (ratify-first gate holds). Placeholder junk file cleared. arch-sep SEAM-2 untracked files are that stream's, untouched. Cursor: DS-10 pending Master.

## PARALLEL, UNBLOCKED
worldprops Layer-2 unique-claim table (first real findings ledger: Rev E/K/R/U stranded ideas) — owed, doesn't wait on the schema landing. Awaiting operator go.

uid: DS-10-SCHEMA-ARTIFACTS-STATUS-Rev1
