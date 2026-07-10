# SOW-SYSTEM · SOW-11 · §14 LANDING BLOCKED — canonical CLAUDE.md is stale vs Rev6 · Rev1
**Created:** 2026-07-10 · **Last-updated:** 2026-07-10 · **Status:** BLOCKED — §14 cannot land until Master resolves the canonical-CLAUDE.md question (§13)
**lifecycle:** ESCALATION

## THE BLOCKER (found by reading real bytes before editing the constitution)
Master's landing plan assumed CLAUDE.md is in the platform repo root and is Rev6. Both are false:
1. LOCATION: CLAUDE.md lives at sovereignagents-SOWS/claude-md/CLAUDE.md (NOT platform root). So the §14 landing is a SOWS-repo commit, not platform. (Only the skill is a platform commit.)
2. STALENESS (the real blocker): live claude-md/CLAUDE.md = 340 lines, ends at §11, has NO changelog block, NO DOC-DATE/LAST-REVIEWED, NO §12/§13. The uploaded CLAUDE-Rev6.md (39K) HAS §12/§13 + the changelog. So the live canonical CLAUDE.md is OLDER than the Rev6 snapshot — someone advanced the CLAUDE-RevN.md archive files without promoting the newest into the canonical CLAUDE.md name.
3. CONSEQUENCE: §14 references §12 (mechanize-then-compress) and §13 (timestamps). Appending §14 onto the live CLAUDE.md would cite sections THAT FILE DOES NOT CONTAIN → an incoherent constitution. Cannot land §14 here.

## THE STRUCTURAL QUESTIONS (Master's call — above a stream's pay grade)
Q1 CANONICAL SOURCE: which file is authoritative — live claude-md/CLAUDE.md (340L, older content) or CLAUDE-Rev6.md (newest)? The name CLAUDE.md should be canonical, but it currently holds stale content. Reconcile: promote Rev6's content into CLAUDE.md (then land §14 on THAT as Rev7), or is the live 340L file canonical and Rev6 an unmerged draft?
Q2 HISTORY vs CANONICAL NAME (operator raised): keep CLAUDE.md as the canonical name while tracking revisions — the claude-md/ dir already does file-per-rev snapshots (CLAUDE-Rev2..6.md) + a live CLAUDE.md. Is that the intended convention (snapshot-per-rev + canonical live file), and does Rev7 add a CLAUDE-Rev7.md snapshot too?
Q3 HOME (operator raised): CLAUDE.md is a cross-project handbook, likely moving to its own location. Until it does, §14 lands where CLAUDE.md actually is (sows/claude-md/).
Q4 (DOCS-SORT datum, flagged not acted): by DOCS-SORT's ONE rule, is CLAUDE.md code-truth or process? It's operating doctrine → arguably sows is right; but a fresh Claude needs it → arguably code-repo. Currently sows. Not moving it; noting the classification tension.

## WHAT LANDS ANYWAY (not blocked by the above)
- sow-authoring-SKILL.md → platform docs/authoring/ — self-contained, references §14 by pointer, does not require §14 landed. CLEARED to land now (Master ratified the bytes).
- SOW-10 chain already committed in sows.

## WHAT'S HELD
§14 section + Rev7 changelog into CLAUDE.md — HELD pending Q1/Q2. Ready to apply the instant Master says which file is canonical and whether Rev6 promotes first. Artifacts are byte-ratified; only the target is unresolved.

## NET-DELTA NOTE
The <net +NN> in the Rev7 note is still uncomputable AND now doubly so — it depends on which CLAUDE.md (340L or Rev6's ~larger) §14 lands in.

uid: DS-11-CLAUDEMD-LANDING-BLOCKED-Rev1
