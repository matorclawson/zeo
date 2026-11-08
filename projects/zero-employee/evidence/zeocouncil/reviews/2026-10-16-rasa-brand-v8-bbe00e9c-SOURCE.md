sow: daily-content-SOW-01 / operator brand recon (ask msg-rasa-rasa-brand-source8-menu-bbe00e9c-review-20261016). Council FOCUSED source delta review c88084f7..bbe00e9cd0f78ae0a9051029684b7d7460ea161a. Excluded: the owner's v8 consuming run, visual review, screen-reader testing, the full make verify, real Netlify, publication. Local headless-Chromium spot checks of both builds, with text enlarged the driver's way. Verdict id zc-rasa-brand-bbe0-v1.
- (1) The patch sha256 is 08d8acf0…2a73 (= source.json and manifest.json); apply on 201b9322 → bbe00e9c; lock 3aecea4a. EXACTLY 1 file, src/components/HeaderLinks.astro: the mobile list grid-cols-2 → grid-cols-[repeat(auto-fit,minmax(min(100%,8rem),1fr))], plus min-w-0 on each li and a. check-og 0; prettier clean. Worktree: index bbe00e9c, 0 unstaged and 0 untracked.
- (2) MENU OPEN (home), c880 → bbe0:
  - 320 normal: 2 × 138 px columns, unchanged;
  - 320 / 200 %: page 336 → 320. Before, Quickstart, Showcase, Contribute and Join community overflowed their box and li (three past the viewport); after, 1 column of 280 px, all 8 links inside 20-300 px, 1 line each, no clipping;
  - 390 normal: unchanged;
  - 390 / 200 %: 2 columns with 2-line wraps → 1 column of 350 px, every link 1 line.
  - DESKTOP nav at 1024, 1440 and 1024 / 200 %: every link box is pixel-identical before and after (min-w-0 has no visible effect).
- (3) No label clips or ellipsizes. The fix drops to one column at large text, and min-w-0 lets items shrink to their track. The links have no overflow-wrap, so a label longer than 280 px would overflow visibly; none of the 8 comes close.
- (4) Visual order = DOM order (navItems), filled row by row. Keyboard order with the menu open is identical in both trees at all four mobile sizes (Quickstart → … → Join community → content); the header CTA still precedes the summary.
P3s:
- (1) the desktop nav wraps onto 2 rows at 1024 px (pre-existing in c880; for visual review);
- (2) the earlier open P3s (v4–v7) are unchanged.
Verdict: SOURCE APPROVE (scoped) at bbe00e9c. The clipped mobile-menu labels at 320 px / 200 % are reproduced in c880 and FIXED, with no regressions. No P1 or P2. No browser, full-gate, Netlify or publication approval implied.
