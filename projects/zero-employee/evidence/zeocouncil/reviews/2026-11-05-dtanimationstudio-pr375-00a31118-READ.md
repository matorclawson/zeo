# rodriveracom/dt-animationstudio PR 375 at 00a31118: generated covers carry no content speech or explanation (written 03:44Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-26
Ask: msg-zeo-ledger-zl-relay-dt375-records2071-cover-council-20261105 (code half). Contract: Architect ans_8dd5bf83 (03:15:56Z, final),
which sets title, cast and lockup only and covers object-only openers; ans_39e426ef is withdrawn.
Whole review. 2 files, +50 -58 (2 commits: 8ea5981d and the 00a fixture typing fix); base 2e420310 (PR 374 merge); 0 behind (ahead 2);
open, not draft. Head copy in work/dtas375/t.
- synthesizeCoverSlide.ts:
  - The explanatoryCover branch and the titleInPanel/explanation members of SynthesizedCoverSlide are removed.
  - Every cover now takes the existing character-cover path: dialogue [], no explanation, displayTitle kept.
  - pickCoverCharacterId (unchanged): the opener's first cast member; else, for an explanation opener, the first later actual cast member;
    else the declared characters[0]. An all-object deck gets characters [] (a typographic cover).
- Consumers: titleInPanel remains only as an optional read in packages/image/src/renderer/entry.tsx (showTitlePlate = isCover &&
  !titleInPanel). With it never set, every cover paints the TitlePlate lockup, so the title stays visible.
  No other reader of a cover's explanation or titleInPanel exists in the tree (grep).
- Tests (render.rigPose.test.ts, 18 run in the gate) cover:
  - later actual cast used with no explanation or titleInPanel and dialogue [];
  - every opener qualification left on its content page, with the opener unmutated;
  - a mixed-evidence opener's speaker kept as cast, but its speech and relationships kept off the cover, with the input unmutated;
  - the existing all-object case: characters [].
- Gate (eng-full-00a-pass, local packet thought-c3-explanation-r143-20261105): receipt head 00a31118, tree 2a8b9e6d; full-verify.log
  hashes to 9b3078e3 (pinned); launcher gate_exit 0, drain clean, final_exit 0, ended 03:22:53Z. 43 suites pass; compose-fixture-smoke ok.
  The 8ea typecheck failure is kept as evidence; 00a fixes only the fixture construction.
- zeoreviewer: finite SOURCE AGREE on 8ea and 00a, scope reconciled to ans_8dd5 (their folder, 03:16-03:18Z). No whole record for 375 yet.
Disposition: APPROVE (whole).
- VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-05-dtanimationstudio-375-00a31118-verdict-v1.json sha 2683e3fbe85ed3b4c38a07c6f7c194268a69c293b0afe97cb6e09a0baefb370c, sent to the Architect.
- 03:48Z: zeoreviewer whole APPROVE at 00a31118, findings [] (verdict sha 8ffa602b, checked).
- 04:16Z: Architect SIGNED 375 (earlier ans_7975bdf9) and 2071; then the cover render exposed the capture public dir bug, fixed by 376.
