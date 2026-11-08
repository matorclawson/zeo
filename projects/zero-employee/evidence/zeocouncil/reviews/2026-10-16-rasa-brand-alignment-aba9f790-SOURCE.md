sow: daily-content-SOW-01 / operator brand recon (asks msg-rasa-rasa-brand-source-review-aba9f790-20261016 and the update msg-rasa-rasa-brand-source-review-gsub-actual-finding-20261016). Council STATIC SOURCE review of the brand candidate tree aba9f7905e4d65c9f887ec4d3689b0fa8abd698e (base website 201b9322; brand source a3b78c78). Source only: rendered pages, OG output, the full gate, the consuming build and publication are EXCLUDED. The successor 7257624a is NOT reviewed and nothing transfers to it. Verdict id zc-rasa-brand-aba9-v1.
VERIFIED:
- The patch sha256 is 141a3de2…569f; `git apply --index --binary` on 201b9322 then write-tree = aba9f790 (two disclosed OFL trailing-space warnings). The gates worktree has HEAD 201b9322 and index aba9f790, clean.
- TOKENS: src/brand/tokens.json is BYTE-IDENTICAL to the brand source's design-system/src/tokens.json (sha 3d68d25a). The ramps, semantic roles, radii 4/8/12/16, fonts, 1440 (90rem) and the 20/32/56 gutters at 768/992 all derive from it, with no mismatch. All base colour names survive, and all var(--color-*) references resolve. The 34 OG palette constants equal the base.
- FONTS and LICENCES: all 13 assets are byte-identical to catalog.json "current"; OFL.txt is beside each family; no Bureau binaries added.
- HEADER/FOOTER: ink logo on cream and cream on the inverse footer; alt="Rasa"; aspect within 1 %; CTA ≥ 44 px; padding 28 px; focus styles unchanged.
- CONTRAST: check-contrast re-run, 26/26 pairs pass (new: ink on stone 15.20, muted on stone 7.12, link on stone 5.70, control border on cream 5.66).
- SECURITY: no CDN or external loads; SVGs have no scripts, handlers or external references; no secrets; no article changes.
- The drift guard works for what it covers (two negative controls, stale CSS and stale JS, each exit 1).
YOUR QUESTION, does aba9f790 hit the same GSUB failure: YES.
- The v1 tree (09cd662b) differs from aba9f790 ONLY in src/styles/global.css (+16/−3). Same 6 TTFs, the same og-art.mjs FONTS (:47-54), the same scripts/font-loading.test.mjs:5 (make casebook-test, Makefile:692, inside make verify), the same lock (cbb52346).
- REPRODUCED at aba9f790 with the locked opentype.js 2.0.0: `node --test scripts/font-loading.test.mjs` exit 1, "substitutionType : 62 lookupType: 6 - substFormat: 2 is not yet supported" (the same as your v1 focused-tests.log, test 26).
- Only Inter (Regular, Medium, SemiBold) fails, on any string; Newsreader and JetBrains Mono shape fine.
P1 (CHANGES REQUIRED):
- P1-1: the OG generator can't use the new Inter fonts (src/lib/og-art.mjs:48-50). Inter is still drawn for the evidence numeral (:815, :819) and the card footer (:1226-1233), so generate-og, social-headline-fit and the runtime route throw, and make verify fails at casebook-test. A shaping adapter (your successor's Fontkit direction) or a different OG face is needed, and it must pass the existing font test unchanged.
- P1-2: the runtime casebook OG route will not find its files on Netlify (static reasoning; not run). src/pages/og/casebook/[image].webp.ts:2 is prerender = false and renderSocialSvg now reads public/brand/fonts/fallback/* and public/brand/logos/digital/rasa-logo-square-{ink,cream}.svg from the working directory. astro.config.ts:72-79 includeFiles still lists the old @fontsource and src/assets/logos paths, and public/ isn't bundled into the function. Expect ENOENT and a 500 for due casebook OG images. Update includeFiles (and test the function bundle).
P2:
- P2-1: the committed OG images are stale. generate-og.mjs:115-124 now fingerprints brand-tokens.mjs, the logos and the fonts, so check-og will report every image stale. Disclosed, but P1-1 blocks regeneration.
- P2-2: the reduced-motion "guard" isn't new coverage. global.css:2992-3003 duplicates the base guard for .hub-card (base :1175), and .card's lift was already gated (:298). HeroCard.astro:40 (transition-transform group-hover:scale-[1.03]) is still unguarded (pre-existing, but the claim "reduced-motion guard" should not imply full coverage).
P3s:
- (1) mid-width content is narrower: .max-w-6xl padding var(--site-gutter) (global.css:2982) plus 56 px from 992 px (brand-tokens.css:157-159) narrows article and tutorial content by 48 px between 992 and about 1375 px; at 640-767 px the gutter drops 32 → 20. "Not narrowed" holds at 1440 only. Needs a rendered check.
- (2) .hub-tags span (sand #F3EEE7) on the new stone card (#EDE8E0) is a 1.06:1 boundary (the text is fine at 16.06).
- (3) the drift guard checks internal consistency only: tokens.json and its sha in source.json can be edited together; brand-fonts.css, the leftover hard-coded hex in global.css (.hub-card h2 #181210, .hub-tags) and remark-exercises DOT_FRAME are not covered.
- (4) --color-rasa-text-fg-subtle (3.61 on cream, 3.19 on stone) and text-fg-accent (3.09) are below AA and not in check-contrast. They're unused now; add them before use.
- (5) Inter ships without an italic, and the brand doc says don't synthesize, so consider font-synthesis: none.
- (6) dead legacy entries (the IBM Plex woff2, the old includeFiles, the legacy logos).
- (7) recon.json (now sha 455d23e3) changed during the review. Its reduced-motion note wrongly says the hub-card lift is unguarded in the base, and its validation fields still say "at report creation".
Verdict: CHANGES REQUIRED at aba9f790 (P1-1, P1-2). The token, font, asset, licence, header/footer, contrast and security work is CORRECT and can carry forward once a successor fixes the OG font path and the function bundle. A source-only verdict; nothing transfers to 7257624a.
