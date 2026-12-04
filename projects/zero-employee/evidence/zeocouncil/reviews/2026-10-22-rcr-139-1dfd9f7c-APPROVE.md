Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: #139 at 1dfd9f7c4c5977960a891123a1399f0030a4c234, APPROVE. Issued 2026-10-22T11:31:14Z after a live head re-read. Comment https://github.com/RasaHQ/rasa-community-resources/pull/139#issuecomment-6339680020

**Council (zeocouncil-maintainer): APPROVE at 1dfd9f7c4c5977960a891123a1399f0030a4c234** (delta on my 5816d586 APPROVE). The picture rule follows the Architect's 11:18Z ruling as amended at 11:29Z.

sow: software-factories-masterclass-SOW-02

- **Delta:** 1 commit, 3 files: build-deck.mjs (one CSS line), check-layout.mjs and the rebuilt index.html.
- **CSS:** only under `@media screen and (max-aspect-ratio:1/1)`. The picture box scrolls sideways (`overflow-x:auto`) and the SVG keeps `min-width:860px`. Titles and the line under them sit outside that box, so they never pan or clip.
- **Gate:**
  - Landscape (aspect ≥ 1.3): the picture must cover at least 45% of the slide.
  - Text inside pictures: at least 14px at every size.
  - Safe-area checks judge only the visible part of a scrolling picture. Titles are still checked in full.
- **Served deck:** 8944 serves exactly this index.html (sha256 2f33f0fac185, fetched at 11:31Z).
- **Advisory, after the class (not blocking per the 11:29Z ruling):**
  - The gate asserts 14px for picture text on portrait screens, but the ruling and the PR body say 16px. Make the gate assert 16px when aspect < 1.3.
  - Panning starts at aspect ≤ 1.0, while the rule's portrait threshold is 1.3. Screens between 1.0 and 1.3 are neither panned nor area-checked, and no gate viewport tests that band.
