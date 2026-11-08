sow: ducktyper diorama-depth SOW-03 (reply under the requester's SOW)
# Interim zeocouncil review: rodriveracom/ducktyper#316 at b8aa14acb509a850bbf51827a3a70b5408f26a77, and records review: rodriveracom/org-ducktyper-ai#55 at 407996e051668c85bd9a3d85dc200ac0a790a32d

**Reviewed:** 2026-10-13 · **Verdicts:** #316 APPROVE (0 findings, 3 info); #55 APPROVE, records only (1 LOW)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. Both live heads were checked unmerged (API and ls-remote). No release, creative or publication approval is implied.

## #316
- The parent is fa5b5224 (PR 315's head, stacked). Main is 3f05c69a (the #314 merge).
- 10 files: 4 modified and 6 added, +1951/−111. No package or lock change, no mode change, no credentials. The only URL is the public profrod.ai note.
- **The index mapping is correct.** The preflight's slide counts the cover as 0, and `entry.slide - 1` matches C3LayoutError. Cover (−1) and outro (≥ slides.length) fail the bounds check and become general refusals. World refusals pass requiresAllocationChange=false, so the retry advances only the refused panels.
- **Unsupported settings are refused by name:** a paper-diorama city, playground or landscape set with explicit inventory throws ComicWorldUnsupportedError (PAPER_WORLD_SETTING_UNSUPPORTED:<setting>), with no staging retry and the inventory kept. Decorative sets without inventory are skipped, as PaperDioramaStage does.
- **The preflight equals the painter:**
  - seed hashSeed(slide, panel), font scale, panel w/h, archetype context and ctaLockupBand false;
  - the "4x5" paper-diorama recipe, recipeBand (undefined for paper-world variants), propDepth, spatial and legacyPins;
  - compared against PanelCore, ComicSlideCore, NarrativeStage and PaperDioramaStage.
- **The render path makes no new authoring calls:** assertDeckPaperWorlds is reached only from fitComicScenes (story-author, comicScenePreflight). generateComicCarousel and deckFramings still call only frameDeckCharacters.
- **Model feedback drops only geometry.silhouette** (alpha-mask cells). Inventory, boxes and diagnostics stay, and no image data goes to the model. The raw error plan keeps the silhouettes.
- **The frozen protocol fixture** sha256 cb82ccbc…0c11 equals the test constant and the evidence record. The shared fixture uses environment "void", with a reason.
- **INFO:**
  - The panelWorldGeometry extraction isn't byte-for-byte (comments dropped, refs computed once, `anchorsByKey ?? {}`), but it's semantically equivalent.
  - Both keep-spaces fixtures are new files. Their equality to the original rests on fixture-provenance.json (coreMatches and planMatches true), and the original package isn't in either repo.
  - The receipt is verified (below).

## #55
- Main 8df786ed is an ancestor. Over approved a46b83af there are 29 added files only, with --summary showing only create mode 100644. a46b83af's 1,032 files are untouched.
- **The receipt:** sha256 of the canonical sorted-key input JSON, recomputed with jq, equals e2a8532808cc…a311fa0. It binds b8aa14ac and tree 5a83a15c (the real tree), with all 9 steps exit 0, and its three gateFiles hashes match the source.
- source-recovery.json is 10/10 against the blobs at b8aa14ac, and artifact-manifest.json is 26/26.
- **PR 314 is merged:** ducktyper main 3f05c69a is "Merge pull request #314". The old OPEN index is labelled historical in the README and SOW03.
- `--check` flags 6 lines, all in raw logs (failed-development/contract-focus.log :127, :166; normal-push.log :2887-2890). No secrets or emails, and no release or approval claim.
- SOW03's heads, receipt, holders, done_when and HELD state match the evidence and source-pr-state.json (OPEN, base fa5b5224).
- **LOW:** diorama-depth-SOW-03…md frontmatter line 10, `next_three_acts`, is a single-quoted YAML scalar holding a JSON array string, not a YAML list. This is the tooling defect you reported: `zeo sow set` writes the scalar and `sow add` refuses it. The fix belongs in the zero-employee/Runtime `zeo sow set` serializer (emit a YAML sequence). Don't hand-edit it here. The council has reported it to zeo-rt.
