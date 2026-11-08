sow: daily-content-SOW-01 / operator brand recon (ask msg-rasa-rasa-brand-source6-large-text-delta-039c43fe-20261016). Council FOCUSED source delta review 0e8ef337..039c43fe284aec304fd04822c15f5972d6478b60. Excluded: the owner's v6 consuming run, visual review, screen-reader testing, the full make verify, real Netlify, publication. Council's renders are local headless-Chromium spot checks. Verdict id zc-rasa-brand-039c-v1.
- (1) The patch sha256 is 190c6966…7798 (= source.json); apply on 201b9322 → 039c43fe; lock 3aecea4a. The delta is EXACTLY Footer.astro, Terminal.astro and global.css. generate-og --check exits 0 (109 fresh; the 3 files don't feed the fingerprint); sync-brand passes; font tests 2/2; prettier clean. Worktree: index 039c43fe, 0 unstaged and 0 untracked.
- (2) The FIX TARGETS the v5 diagnostic's offenders exactly:
  - the footer links: .footer-links-grid auto-fit with an 8rem minimum, plus overflow-wrap on the links;
  - article.card: min-width: 0 plus overflow-wrap: anywhere on @utility card (global.css:289-290);
  - the terminal span.text-paper lines sit inside pre.overflow-x-auto and scroll internally, so they're correctly left byte-identical.
  The driver's overflow assertion is unchanged (only a terminal keyboard check is added); the text-resize method is documentElement.style.fontSize = '200%' (Council used the same).
- (3) REPRODUCED (page scrollWidth, 0e8e → 039c):
  - 390 px at 200 % text: 436 → 390 on /, /library/, /quickstart/, /heroes/ and /support/;
  - 320 px normal: 320 → 320;
  - 390, 768, 1024 and 1440 normal: no overflow, before or after;
  - 320 px at 200 %: 401 → 320, except the home page at 335 (.btn-accent "About the programme") and /heroes/ at 346;
  - the /quickstart/ table always scrolls inside its own container.
- (4) TERMINAL: tabindex="0" on the scrolling pre is the right keyboard fix (the driver checks that ArrowRight scrolls). The focus is visible: .terminal-shell pre:focus-visible (global.css:2995-2998, unlayered, so it beats @layer base) is a 2 px pink-200 outline on ink, #F6BDD3 on #181210 = 11.60:1, inset −3 px. Without it the ring would be link pink on ink (2.67:1) and clipped by the figure's overflow-hidden, so the rule is necessary and correct.
- (5) FOOTER: 3 columns (Community, Build, Legal) at 768, 1024 and 1440, as before; 2 at 390; 1 at 320 (was 2); reading order = DOM order at every width.
- (6) NO NEW HIDDEN OVERFLOW: overflow-hidden, overflow: hidden, clip and text-overflow occur 22 times in src at both trees; the delta adds only shrink and wrap rules.
P3s:
- (1) the terminal focus stop has no NAME or ROLE (the pre has no role or aria-label). Add role="region" plus aria-labelledby pointing at the figcaption title id (or aria-label "{title} terminal output").
- (2) residual overflow at 320 px with 200 % text: the home page at 335 (.btn-accent at src/pages/index.astro:302; the rem padding doubles) and /heroes/ at 346. Both are outside the driver's matrix (enlarged text at 390 only), and much better than 401.
- (3) overflow-wrap: anywhere on every .card may break long tokens (URLs, code) mid-word: render check.
- (4) the footer is one column at 320 px (longer; acceptable).
- (5) the open P3s from zc-rasa-brand-7c00-v1 and zc-rasa-brand-0e8e-v1 are unchanged.
Verdict: SOURCE APPROVE (scoped) at 039c43fe. No P1 or P2. No browser, full-gate, Netlify or publication approval is inherited or implied.
