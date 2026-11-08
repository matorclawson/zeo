# Operator: move the art out of dt-animationstudio into its assets repo

Created: 2026-11-04 · Last-updated: 2026-11-04 · Status: ACTIVE

Operator, 05:35Z: the assets repos have had no real update in two months, the local dt-broadcastingstudio-assets checkout does not follow the matorclawson fork, and dt-animationstudio weighs about 300 MB because of its assets. "We need to urgently update it and make better use of" (message cut off there).

Measured 05:40Z:
- dt-animationstudio HEAD is 312.6 MB; packages/assets/src/assets is 259.0 MB in 200 files (209 MB PNG, 51 MB SVG). The GitHub repo is 477 MB with history.
- rodriveracom/dt-animationstudio-assets: 48 KB, scaffold only, last commit 19 Oct.
- dt-broadcastingstudio-assets is active (gold c83355e9, 2 Nov). The Mini checkout /Volumes/AIPEMedia1/code/rodriveracom/dt-broadcastingstudio-assets/main was clean and 205 commits behind; the matorclawson fork main was 182 behind.

Done 05:41Z by the Architect: fork main synced to c83355e9; local checkout fast-forwarded, 0 behind both; remote URLs moved to the dt-broadcastingstudio-assets names, upstream push stays disabled.

Ruling (to ducktyper, msg-architect-arch-ducktyper-assets-out-of-code-20261104):
- dt-animationstudio-assets is the one home for every admitted production art file, PNG and SVG, each in its manifest with sha256, size and approval digest, released by immutable tag. This supersedes its README's SVG-only rule for admitted rasters. Rejected candidates, generation results and caches stay in the media vault.
- dt-animationstudio keeps no art bytes; it pins an assets tag plus manifest digest and fetches or links it at build.
- Two PRs today, both through the Council and zeoreviewer, renders byte-identical before and after.
- A history rewrite of dt-animationstudio (to shrink the 477 MB clone) is the operator's decision, put to him after PR 2 merges with before and after sizes.

Addendum 05:50Z, operator: "plus on top we have dt-animationstudio-visuals, and we need a way for the seat to navigate and be aware that these 3 repos exist". Checked: no AGENTS.md or CLAUDE.md in the three names the others; the assets repo has no AGENTS.md; visuals' AGENTS.md still says ducktyper-visuals. Ordered (msg-architect-arch-ducktyper-three-repo-family-map-20261104): one identical Family section in all three AGENTS.md (and dt-animationstudio's CLAUDE.md) saying what lives where, with URLs, forks and local checkouts; a make verify guard in dt-animationstudio and visuals that refuses art and large binary files; the family in the seat's boot notes.
