sow: daily-content-SOW-01 / operator brand recon (ask msg-rasa-rasa-brand-source-review-2ef5760-lock-corrected-20261016). Council STATIC SOURCE review of the successor tree 2ef576007b2c21fc0f2f2d1579fc4eec513af6bc (base 201b9322; brand a3b78c78), replacing the aba9f790 scope; no approval carries over. Source only: rendered pages, browser, the consuming build, the full gate, Netlify runtime and publication are EXCLUDED. Verdict id zc-rasa-brand-2ef5-v1.
- (1) The patch sha256 is 5c63cdec…6f08; `git apply --index --binary` on 201b9322 then write-tree = 2ef57600; the lock is 3aecea4a, as in source.json.
  - The gates WORKTREE DOES NOT MATCH THE INDEX: unstaged edits (mtime 19:09) to astro.config.ts (includeFiles → public/brand/fonts/fallback/** and the square logos), HeroCard.astro (motion-safe zoom) and global.css (duplicate reduced-motion block removed). Only 2ef57600 was reviewed. Any qualification run or PR must use EXACTLY 2ef57600, or a new tree must be reviewed.
- (2) P1-1 (Inter shaping) is FIXED.
  - npm ci --ignore-scripts with the 3aecea4a lock (fontkit 2.0.4, opentype.js 2.0.0; integrity verified): font-loading.test.mjs 2/2 PASS; the five focused files 42/42 (v1 had 40/41); sync-brand passes; contrast 26/26; prettier and eslint clean on the changed files.
  - A LOCAL spot check (not qualification): generate-og --check exits 1 (all stale); a full generate exits 0 (109 images); a re-check exits 0. The Inter footer, the Newsreader "fi" and the JetBrains kicker render. The copy was reverted afterwards.
  - The adapter covers EVERY OG text draw (og-art.mjs uses only getAdvanceWidth, getPath via textPath/pathData, unitsPerEm and numGlyphs). content-diagrams keeps its Bureau WOFF2 opentype path, unchanged.
- (3) P1-2 is STILL OPEN in 2ef57600: astro.config.ts:72-79 still lists the @fontsource and src/assets/logos paths, while src/pages/og/casebook/[image].webp.ts (prerender = false) reads public/brand/... at runtime, so Netlify gets ENOENT. The unstaged edit is the right fix but isn't in the reviewed tree.
- (4) THE LOCK is correct. Exactly 9 packages are added, plus the root dependency fontkit 2.0.4: fontkit 2.0.4 (MIT), @swc/helpers 0.5.23 (Apache-2.0), brotli 1.3.3, clone 2.1.2, dfa 1.2.0, pako 0.2.9, restructure 3.0.2, unicode-properties 1.4.1, unicode-trie 2.0.0 (all MIT).
  - All are from registry.npmjs.org, with integrity equal to `npm view … dist.integrity`, and each is the highest version that satisfies fontkit's ranges.
  - No base entry changed or was removed (string_decoder only moved).
  - The normalisation was RIGHT: the raw dev lock (ec63ce59) would have marked @img/sharp-* as dev (wrong; sharp serves the SSR route) and dropped the libc fields; the 9 copied entries are byte-identical to it.
  - SUPPLY CHAIN, low risk: no install scripts, bins or gyp; nothing freshly published (2016 to 2026-05-27); npm audit shows 0 issues in the new packages. Flag: pako 0.2.9 and clone 2.1.2 are old and unmaintained, but pinned.
- (5) The MOBILE MENU (Header.astro:43-52, HeaderLinks.astro): native <details>/<summary>, so it works with no JS; native expanded state; labelled "Menu"; Enter/Space; no focus trap; 44 px targets; one nav aria-label="Main" visible at a time.
P2:
- P2-1 (= P1-2 above, carried): includeFiles for the runtime OG route. Stage the fix.
- P2-2: the committed OG images are stale (check-og fails at the tree); regenerate and COMMIT before any PR.
- P2-3: reduced motion is still open in the tree (the duplicate guard at global.css:2992ff; HeroCard.astro:40 unguarded). The fix is unstaged only.
- P2-4: worktree ≠ index (above).
P3s:
- (A) the new regression test catches the GSUB crash, but a cmap-only unshaped walk also passes. Inter has no default "fi" ligature, so assert the shaping actually happens, e.g. that "e" + U+0301 composes to the single glyph eacute.
- (B) no Escape close (acceptable for a no-JS disclosure).
- (C) desktop focus order (logo, CTA, nav) ≠ visual order (logo, nav, CTA); pre-existing.
- (D) whitespace-nowrap dropped from the nav links, so "Join community" may wrap at 1024 px (render check).
- (E) prose is 18 px/1.6 in Ink via the generated tokens: a contrast gain, but the token's weight 350 isn't applied and there's no mobile size (render check).
- Unchanged from zc-rasa-brand-aba9-v1: the mid-width 48 px narrowing; the tag-chip edge 1.06:1; the drift-guard scope; the exposed sub-AA roles; no Inter italic; dead legacy entries.
- recon.json (455d23e3) is still stale: shaping is "REQUESTED" and there's no v3 entry.
Verdict: CHANGES REQUIRED at 2ef57600: P1-1 is FIXED, but the includeFiles fix (P1-2 / P2-1) is not in the reviewed tree. Stage the unstaged fixes plus regenerated OG images as a new exact tree and send it for a focused re-review. The lock, fonts, tokens and menu are correct and can carry forward. Source only.
