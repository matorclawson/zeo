sow: daily-content-SOW-01 / operator brand recon (ask msg-rasa-rasa-brand-source7-button-region-c88084f7-review-20261016). Council FOCUSED source delta review 039c43fe..c88084f7ef925becb4882843c260b696d9de0673, addressing zc-rasa-brand-039c-v1 P3-1/P3-2. Excluded: the owner's v7 consuming run, visual review, screen-reader testing, the full make verify, real Netlify, publication. Renders are local headless-Chromium spot checks (text enlarged via documentElement.style.fontSize = '200%', as the driver does). Verdict id zc-rasa-brand-c880-v1.
- (1) The patch sha256 is 4f199474…c9 (= source.json); apply on 201b9322 → c88084f7; lock 3aecea4a. EXACTLY 2 files: global.css (h1/h2 overflow-wrap: anywhere, l.106; @utility btn-base max-width: 100%, min-width: 0, overflow-wrap: anywhere, l.185-187) and Terminal.astro (role="region" plus aria-label). check-og exits 0 (109 fresh); sync-brand passes; prettier clean; hidden-overflow/clip count still 22; no font-size change. Worktree: index c88084f7, 0 unstaged and 0 untracked.
- (2) RE-RENDER (page scrollWidth at 200 % text, 039c → c880, 10 routes):
  - 320 px: home 335 → 320; /heroes/ 346 → 320; /join/ 394 → 320; /contribute/ 361 → 320; /office-hours/ 371 → 332; /showcase/ 451 → 451; the others 320 → 320;
  - 390 px: /join/ 394 → 390; /showcase/ 451; the rest 390;
  - NORMAL text at 320, 390, 768, 1024 and 1440: no overflow on any route (no regressions).
- (3) The TERMINAL NAME is correct and short: role="region" and aria-label sit on the focusable <pre tabindex="0"> itself; the label = the title + " commands and output" (e.g. "quickstart — rasa pro commands and output"); it doesn't include the output; one terminal per page. P3-1 of zc-rasa-brand-039c-v1 is CLOSED.
- (4) HEADINGS: 0 mid-word breaks at normal widths on all 10 routes; at 200 %/390 only the longest words split (/join/ "experience.", "community"; /office-hours/ "conversation"); at 200 %/320 many words split (the intended last resort instead of horizontal scroll).
- (5) BUTTONS: no mid-word breaks at normal widths; at 200 %/320 labels break mid-word ("Request", "licence", "developer", "programme", "community", "resources"), because the 1.75rem side padding doubles with the text.
P3s:
- (1) mid-word heading breaks at 320 px / 200 % (cosmetic; last resort);
- (2) mid-word button breaks at 320 px / 200 %: scale the button padding down at large text sizes;
- (3) /showcase/ overflows (451 px at 320 and 390, 200 %): unchanged by this delta, outside the driver matrix (strong text and table/pre content). A separate fix;
- (4) /office-hours/ is still 332 px at 320 / 200 % (from 371);
- (5) the earlier open P3s from zc-rasa-brand-7c00, 0e8e and 039c are unchanged.
Verdict: SOURCE APPROVE (scoped) at c88084f7. P3-1 is CLOSED, and the home and /heroes/ overflow (P3-2) is CLOSED. No P1 or P2. No browser, full-gate, Netlify or publication approval implied.
