# R143 synthesized cover refusal

Exact canonical 2e42031048c2376c9ec18fac85656092fa4c8f40 / tree 2cdc68627fb3113e72fb2c61602ec78934388c3b.

The first failing panel is synthesized S0 panel 0, not authored P1. It has an actual 1080 × 1262 frame, base font 45, no cast and a void background. Cover synthesis copies P1’s explanation (relationship thought-r120-page-1-1) and its ProfRod/Mator human speech into that castless cover. The unchanged semantic guard rejects this before label or subject bounds exist. There is no measured overlapping box to report. No authored content panel was reached.

Own the repair at packages/covers/src/protocolCarousel/synthesizeCoverSlide.ts and its existing test file: route genuinely object-only explanation openers through explanatoryCover; mixed cast/speech/evidence openers through the established character-cover branch. Keep all authored content, speech/roles/voices, evidence and placements frozen. Keep the semantic guard and object-only explanatory cover intact. Add a mixed-opener regression and retain ordinary/object-only cases, then fresh normal ENG full hook before any PR. This is a proposal, not an implemented change.

One setup failure before C3 execution is preserved separately. One corrected complete planning trace reproduced the original failure. Both bounded controllers drained cleanly, released claims, and removed TMP; source returned clean. No render or full gate was run. Detailed bindings: DIAGNOSIS.json, INPUT.json, diagnostic-r2/C3-INPUT.json, RESULT.json, diagnostic-receipt.json and full-verify.log.
