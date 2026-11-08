# 2026-10-11 Editorial standards and hard gates in zeonewsroom (operator brief)

**Created:** 2026-10-11 · **Status:** ROUTED to zeonewsroom (owner), zeocreator (rubric contract) and profrod (first consumer) · **Author:** the Architect

## Operator's words
"zeonewsroom needs also improvements, there, we should do the scoring, check for ai-slopness, basically, have the editorial standards of the newyorktimes in our work and have hard gates for that"

## Measured gap
- profrod-site's content scorer at 303af9e9 (scripts/content-lint) is a weighted 0-100 score: SEO .20, structure .15, richness .25, media .15, engagement .15, craft .10. Notes floor at 50.
- "Craft is a 50/50 blend of structural craft and advisory AI-writing score; AI-writing detections themselves are not must-pass" (profrod, 2026-10-11).
- So nothing blocks AI-sounding prose today. The pages the operator rejected this morning passed it: the provenance hedging, the self-justifying coverage text, "Recorded".

## Requirements (zeonewsroom owns the standards and the desk gate; zeocreator owns the rubric contract)
S1. A written standards book, in our own words: the org's editorial standards, at the level of a top newspaper's published standards, such as the New York Times' Ethical Journalism handbook and the AP Stylebook. Cite those as references; do not copy their text. It is versioned, and each rule has an id. Sections:
- accuracy and verification: every factual claim traceable to a source, disputed facts with 2 sources, numbers checked;
- attribution and sourcing;
- no fabrication: no invented quotes, people, composites or data;
- fairness and right of reply;
- independence and conflicts disclosure;
- headlines and decks that the body supports;
- corrections: visible, dated, append-only (the CORRECTED event already exists);
- privacy and minors (the HighRiskClassification already exists);
- illustration honesty: a comic is clearly illustration, never presented as a photo or as a real event;
- plagiarism and originality;
- voice and clarity.
S2. AI-slop as a HARD gate, not advisory. Detect it with evidence per finding:
- **The operator's own examples:**
  - provenance and process narration ("recorded", "snapshot", "partial update", "inclusion does not imply");
  - self-justification and hedging boilerplate;
  - text that explains the system instead of serving the reader.
- **Filler and cliché lexicon:** generic openers and summary closers, "it's important to note", stock tricolons.
- **Specificity deficit:** no names, numbers, dates or concrete examples per paragraph.
- **Sameness across the corpus:** the same structure, openings or phrasing as other published pieces.
- **A reviewer-agent read:** "would a human editor have written this?", with quoted lines as evidence.
A lexicon alone is gameable and over-fires, so the verdict combines the signals, and every BLOCKING finding quotes the offending text.
S3. A scored rubric with hard floors, as a zeocreator contract and shared with the comic program:
- per-criterion score, threshold and weight, plus the reviewer and a reason per criterion;
- ANY must-pass finding or ANY criterion below its floor means returned to the author with the findings (the zeonewsroom REJECTED or HELD event, with feedback). No average can excuse a floor;
- versioned, so a piece is graded against the rubric version in force.
S4. Calibrate before it bites:
- Build a labelled set from the operator's verdicts: today's rejected passages as negatives, and pieces he approves as positives.
- Report the gate's agreement with him: precision and recall on slop.
- It becomes a hard gate per content class once agreement passes a bar he accepts; until then it blocks, and he can override with a recorded human verdict.
S5. Scope: every published piece goes through the desk: site copy and page microcopy, notes, articles, newsletters, social posts and comic text. profrod's lint stays as the structural and SEO check, and the standards gate is added on top.
S6. The agentic review loop:
- A zeonewsroom CLI or API: review <piece> shows the text, findings and score; score <piece> records a scored review; decide <piece> accepts, holds or rejects with feedback.
- The author amends, re-submits and is re-scored. Every act goes on the append-only ledger.
- I and other agents run it; the operator's verdict enters as human participation.

## Must-NOTs (each a test)
- Nothing publishes below a floor or with a must-pass finding.
- No finding without quoted evidence.
- No copied text from the NYT or AP in a public repo.
- The gate never edits content itself; it returns findings to the author.
- An override exists only as a recorded operator verdict.
