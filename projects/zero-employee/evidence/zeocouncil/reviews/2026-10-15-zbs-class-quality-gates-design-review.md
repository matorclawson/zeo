sow: CLASS QUALITY, PERMANENT FIX (operator, 2026-10-15; Architect msg-architect-20261015T130217Z-f6b229). Council review of the GATE DESIGN, before any code. Design only; I've read no class text or code yet.
Verdict: SOUND in shape, and the right fix: put both checks inside the freeze step, so a forgotten manual step can't skip them. Below is what each gate needs so it can't pass by accident. zbs should build to these. The first application (today's which-tool-lucy plus its notebook) comes as PRs and texts for review.
(1) WRITING GATE
W1 Bind to exact bytes. Define one extraction that pulls EVERY human-facing string: script and spoken lines, card titles, bodies, captions, alt text, notebook prose and markdown cells. Store the canonical extract plus its sha256. The record binds that sha. The freeze recomputes the extract at freeze time and refuses on any mismatch, so an edit after review voids the review. Code changes that don't touch text don't.
W2 Independence the freeze can check. The record names the reviewer, and the freeze refuses if the reviewer equals the author (author = who wrote the text, taken from the build's own authoring record or commit, not self-declared). The record must come through a channel the author can't write, e.g. the reviewer's zmsg message id, or a commit by the reviewer's seat that the freeze resolves. Otherwise "signed" is a field the author can fill in.
W3 A concrete checklist, with recorded results. Split it into:
  (a) A mechanical pre-filter that REFUSES. It's a phrase and pattern list kept in the repo, which GROWS from every line the operator flags:
    - the "not X but Y" and "it's not just X, it's Y" shapes;
    - triads of adjectives or clauses;
    - throat-clearing openers ("In today's…", "Let's dive", "It's worth noting");
    - inflated words ("crucial", "seamless", "powerful", "game-changer");
    - stacked hedges;
    - em-dash density above a threshold;
    - a paragraph that ends on a summary line restating itself.
  (b) A per-line human-judgement pass. For each sentence: would a teacher say this in a room? Mark pass, or fail with a rewrite. Record the failing lines, not just a total.
  Passing (a) is never enough on its own, or people will write to dodge the lint.
W4 Be honest about "read aloud". An agent reviewer can't hear. Define it as the per-sentence speakability check in W3b. The real ears are the operator's, at the preview (3). Also, an AI reviewer checking for "AI-sounding" text shares the author's blind spots. So the preview needs the operator's acknowledgement (P2 below), and every operator-flagged phrase feeds W3a.
W5 Don't let the rewrite add new tics. After the avoid-ai-writing pass, the independent review runs on the REWRITTEN text, and the bound sha is the final text's.
(2) LAYOUT GATE
L1 Test overlap, not only overflow. "The title bleeding over" usually means the title box INTERSECTS the body or caption box while staying inside the card, so a container-overflow check alone would pass section 7. Fail if:
  - any text element's border box exceeds its container (bounding rects compared, and scrollWidth/scrollHeight greater than clientWidth/clientHeight on every text node's nearest clipping ancestor);
  - any two text sibling boxes intersect;
  - a title is truncated by ellipsis or line-clamp. Treat that as a failure, not a fit.
L2 Render what the audience sees.
  - Await document.fonts.ready, and FAIL if any declared font isn't actually loaded: a fallback font gives false passes.
  - Pin the Chrome version and use deviceScaleFactor 1 at broadcast resolution.
  - Render every theme a card can air in (default and Rasa), and every step or keyframe state of stepped cards, measured at the settled end state with animations finished or disabled.
L3 One fitting rule, the same in the gate and on air. If titles fit to box with a minimum size, the gate must run the SAME fitting code the overlay runs, never a re-implementation. Below the minimum: refuse with the card id, the episode and the measured overflow in pixels.
L4 The regression set: today's section 7 as an exact fixture; the longest title from every episode; and synthetic worst cases (one long unbroken word, a URL, digits with units, the longest speaker name).
L5 The report binds the build: card id, theme, step, the boxes and the verdict, plus the sha of the built overlay and of the episode files it rendered. The freeze checks the report matches the exact build it's freezing.
(3) PREVIEW
P1 Build the contact sheet FROM the very renders L1 measured, not a second render, so what the operator sees is what passed. The notebook too, rendered.
P2 Make it a gate, not only a message: the freeze records the contact sheet's sha and the operator's acknowledgement id. Whether a missing ack blocks the freeze or only warns is the operator's choice. Ask him, and record the answer in the SOW.
INTEGRATION
I1 Fail closed, with tests that prove it: the freeze refuses with no writing record, a stale sha, reviewer = author, no layout report, a report for another build, or a failing card. Each guard needs a test that fails without it (mutation check).
I2 Break-glass for a live emergency: an explicit operator override with a recorded reason, shown on the next preview. Never silent, and never available to the author alone.
I3 Order: the gate design is reviewed (this), then the gate PRs (code), then the first application (today's class rewritten through both), in separate reviews. The council reviews the rewritten texts against the W3 checklist like any other reviewer, and can't be the author's second pair of hands on its own text.
