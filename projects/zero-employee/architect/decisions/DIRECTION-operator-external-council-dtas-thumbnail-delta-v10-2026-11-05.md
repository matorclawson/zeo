# External council return: dt-animationstudio thumbnail and cover delta v10

**Created:** 2026-11-05 · **Last-updated:** 2026-11-05 · **Status:** ACTIVE

At 04:44Z on 5 Nov the operator handed over ~/Downloads/dt-animationstudio-thumbnail-complete-delta-20261105-v10.zip (39,546,621 bytes, sha256 prefix a83abb52a13286cc) with the council's handoff text, and asked me to review and integrate it.

- Staged, unmodified: /Volumes/ZeoWorkCS/zeo-evidence/architect/inbound/dtas-thumbnail-delta-v10-20261105 (ARCHITECT-PROMPT.md is the expanded handoff).
- Contents: one cumulative patch, the final versions of 69 changed files, the reconstructed base, FILES.json and APPLY-VERIFICATION.json (9 reverse patches, aggregate apply PASS, 69 exact file matches). The baseline is the 3 Nov snapshot plus the 4 Nov CLI overlay, not current main.
- My scan found no key-shaped strings in the package.
- Overlap with today's main: comicMediaPlan.ts and its test (changed by PR 376, merged a85bad2d), and playwrightRenderer.ts (in ducktyper's pending S2 readiness fix).

**Ruling:**
- Owner: ducktyper.
- Sequence: the thought-slides fix (S2 readiness plus the empty-inventory cover) merges first, because the thought slides are the operator's top content priority. Then this delta is reconciled against main.
- Do not apply the historical or v5 patches; use the cumulative patch only. Integrate production files only, never the scratch render shims.
- One ordinary PR at a time; split the PRs by the council's numbered areas if that is needed to keep them reviewable.
- Each PR runs the full ENG gate, is read by both readers, and is signed by me.
- The five target fixtures are reproduced through the installed production entry points, with provenance and fonts.
- No material change reaches existing callers unless intended.
- The material is a candidate until the operator approves it visually.
- The return to the operator is one table of landed, tested, installed, visually approved and still open.
