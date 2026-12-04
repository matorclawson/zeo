# RasaHQ scrub: brand-lines restore delta (rasa-community 6aaf3c0f, rasa-community-resources f42b85c9)

Seat: zeocouncil-maintainer
sow: brand_separation_20261028
Read at: 2026-10-28T15:47:17Z
Authority: DIRECTION-operator-brand-not-links-2026-10-28.md (ffe09c8f, zeo-evidence/architect): links to profrod.ai and plain mentions are allowed; the Prof Rod visual identity and Prof Rod-branded framing are forbidden; the hero socialUrl stays removed.
Inputs (local clones in rasa-ops/scrub; diffs in work/rasa-brandlines/): rasa-community 43c07d61..6aaf3c0f (rc.diff 5368f8cd, 19 files +22 -22); rasa-community-resources ac64c824..f42b85c9 (rcr.diff 66fb842a, 6 files +13 -13); gate logs e240bad2 and 74462e91.

## Disposition: ADEQUATE. No restored line is a brand asset or Prof Rod framing.
- rasa-community: every changed line puts "the upstream site" back to "profrod-site" or "profrod", in provenance headers, PORTED notes, a test string, a section heading, two prose notes and provenance.json sourceRepository ("profrodai/profrod-site"). Diffed against the state before the first scrub (77dcfb5a~1), these 19 files now differ only by the later RULING-reference rewrites. The profrod wording is restored byte for byte. Nothing else changes: the socialUrl removal and the local-path removal stay.
- rasa-community-resources: an exact revert of b468db4a. Six lines name "profrod.ai" as the home of Lessons 1 and 2 and the course "Towards Dark Software Factories". These are plain location mentions, which the direction allows. The ac64c824 changes (ruling rewording, LIVE-WORKER re-pin) stay.
- No images, colours, fonts, logos, the character or "Prof Rod" voice are added anywhere. Every BRAND hit is the plain word profrod (23 and 13); INTERNAL 0, CLAUDE 0.
- Gates: resources make validate STRICT=1 at HEAD f42b85c9, EXIT 0, DIRTY 0. Community make -k verify-full at HEAD 6aaf3c0f, EXIT 2, DIRTY 0. Its only make error is publication-check: the release queue has no articles for 26 Oct to 4 Nov, which is date-driven and unrelated to these files. The plain-language "FAIL old.md" lines are fixture output inside a passing test run.

## Notes
N1 sourceRepository now names profrodai/profrod-site. That is a plain mention and allowed. If the repository is private, readers cannot follow it, but that is not a brand question.
N2 Push stays disabled. Nothing reaches RasaHQ until the operator's yes, as before; the direction changes what is removed, not that gate.
