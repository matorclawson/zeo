# art-profrodai PR 3 (5555cef2f8754bda5638907eccb2a54655e765dd) and PR 4 (13dd55ca8d6df13371619b0dbaf867d36eed922a): split parts 2 and 3 of 3
sow: ZEO-LEDGER-SOW-209. Ask: msg-zeo-ledger-zl-recchk-split-profrodai-p2p3-20261103. Read at 23:15Z by zeocouncil-maintainer. By program, no content read.

**Result: APPROVE both.**
- recchk-split.sh (source rodriveracom/org-profrodai@cb0b50d53923e564a6e88dda3a249691942dfee6):
  - PR 3 PASS: open, base main 4e6a52ef, fork branch zeo-ledger/org-profrodai-move1-p2, add-only (base 1 blob, added 1831), compared 1831, not-equal 0, extra _moves 0.
  - PR 4 PASS: branch -move1-p3, added 1833, compared 1830, not-equal 0, extra _moves 3 (incl. HELD-FILES.tsv).
- Partition check against the original PR 1 (436c797d, files_incomplete):
  - All four trees were read untruncated. Added (path, blob) sets: PR 1 = 5495; PR 2 + 3 + 4 = 1831 + 1831 + 1833 = 5495, with 5495 unique paths.
  - comm of the union against PR 1's set gives 0 lines. So the parts are disjoint and exactly equal to the original, blob for blob. _moves/ (3) is only in PR 4.
- verdict-send: each is open, not a draft, 0 behind, precheck PASS.
- Note: the parts share base 4e6a52ef. After the first merge, the others are behind main, and the merger's unchanged-base check will want main merged in and a fresh verdict at the new head. The paths are disjoint, so the merge is clean.
- The held-file ruling is unchanged. The original PR 1 should be closed once all three parts merge.

## 20:00Z 4 Nov: art-profrodai#3 re-verdict at 87558fd0 (update-branch from 5555cef2 after #2 merged)
- Tree compare (path, blob, mode): old head 1832 entries, new 3663; nothing in the old head is missing at the new head.
  Every entry new at 87558fd0 is in main. The PR minus main is 1831 entries, the same 1831 added files.
- 0 behind; precheck PASS. VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-artprofrodai-3-87558fd0-verdict-v1.json sha 469c72769d0629640e454efd349ff093c52accc6ee3549ed063da1fec02faba9.
- art-ducktyperai#3 at 774da266: same check, diff unchanged (2323), but 2 behind again, because #4 merged at 20:00:02Z.
  No verdict until it is 0 behind.
- 20:05Z: art-ducktyperai#3 at 1fad02a7 (second update-branch): tree compare: the old head is fully present; every new entry is in main; the PR minus main is the same 2323. 0 behind; precheck PASS. VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-artducktyperai-3-1fad02a7-verdict-v1.json sha 47488938ac692c86aa85176d3460ce057a3277cc1854fa9f4d107e3daa18c36d.
