Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56
Council design and editorial review of Rasa newsletter issue 1, for the operator through the Architect. Written 2026-10-22T23:48:35Z.
Reviewed bytes (snapshotted and hashed, equal to zeonewsroom's SHA256SUMS):
- issue1-v3-complete.html 3537f73311336f9fd48fe6e2665366112f432ffcdb7564c41a758916b9911de2;
- create-v20.json 0f86c74231a7924679b008ba762098e053c9de9ca5159ebc757db88706bd8ed7;
- lead-article-r4.json 21b7facca51a3fe42038db265f06af8ee1a3c5b40dc751ee5c56234d38fc1d19.
Method: I read all 11 desktop and the phone screenshots myself. A helper agent did a line-level read of the HTML and the request. Every MUST below I re-checked myself, with jq on create-v20.json, grep on the HTML, and the screenshots.
Verdict: CHANGES. Do not spend an operator approval on the upload yet. The render is much better than the operator's draft, but the request that would be uploaded is not the render he would be approving.

== MUST (before any upload approval) ==
M1. The lead article is not in the upload.
- create-v20.json widgets, by order: preheader, hero, reading_header/cards, edge_header/cards, thinking_header/list, news_header/list, updates_header/cards, cta, footer. There is no lead widget.
- The lead text appears only in draft.content.plain_text.
- The HTML shows the lead (it matches lead-article-r4 word for word), so the render and the request disagree. The operator's "where is also the leading article?" would come back in HubSpot.
- Fix: add a lead module to the template and the request. Then re-render the review HTML from exactly that request. If the v2 template carries the lead as module defaults, say so, and show the template bytes.
M2. The news list differs.
- The request has 6 news items. The HTML has 5.
- "Orchestration has the same bottleneck as a code review queue" is in the request and missing from the render.
- Fix: decide whether it goes in, then make the two agree.
M3. plain_text is stale. It still has:
- the old hero intro;
- the old long reading bodies;
- two CTAs the HTML lacks: "Run your first agent" and "Browse the library";
- "four steps above" where the HTML says "below";
- "A pointer on stop buttons.";
- the steps placed before the limits.
Fix: regenerate plain_text from the same source as the HTML, in the same order.
M4. Phone, lead standfirst: no side margin. The text touches both screen edges (phone-1). The cause is class="gutter lede", where the mobile .lede rule sets padding-left and padding-right to 0 !important. Fix: drop the padding reset from .lede, or wrap the standfirst in the gutter.
M5. Phone, "Your move" step cards (the section the operator singled out): the number column keeps desktop width plus padding, so the text column wraps at 3 to 4 words (phone-7). Fix: on phone, a fixed number cell of 40 to 48px with no card-pad, or stack the badge above the title.
M6. The top doesn't say one thing:
- subject: "Who writes the plan: you or the model?";
- hero h1: "Agent controls, tests and fallback plans";
- hero dek: "Four pieces on where an agent's controls, tests and fallback belong.";
- lead h2: "When the model writes the workflow, review the budget and the hand-offs".
A reader can't tell what this issue is about. "Four pieces" makes the lead read as piece one of four.
Fix: hero h1 "Who writes the plan: you or the model?" (the same as the subject). Hero dek: "This week's lead on dynamic workflows, four reports on where an agent's controls belong, and four steps to try on one agent." Keep the two-sentence intro.

== SHOULD (design: the "sloppy" look) ==
S1. Square borders and corner specks everywhere.
- The CSS reset table{border-collapse:collapse !important} (HTML line 35) overrides each inline border-collapse:separate.
- The result: square 1px borders around rounded fills, specks in button corners, and lead-table rows that touch with notched corners. This is the main source of the unfinished look in the screenshots.
- Fix: drop !important from that reset, or give card and button tables their own class with separate.
S2. The lead's subheads use another type system. "What changes when the model writes the plan", "Choose per step, not per product", "Three things to do before the first run" and "What we do not know" render as browser-default bold sans, because .rt h3 has no style. Every other heading is a regular serif. Fix: style .rt h3 like the card titles.
S3. Too many component styles for one email. There are three logo treatments and three image styles (diagram cards, pink-highlight guide covers, letterboxed video thumbnails). There are three or four h3 sizes, two eyebrow styles, and three numbering styles (dark circles, 01-05 mono, the ordered list in "The short version"). Fix: one numbering style (the dark circles), one eyebrow style and one card style.
S4. The two reading sections repeat each other and disagree on the week: "READING / Last week's reading" and "MORE READING / More from the week's reading". Fix: rename them "THIS WEEK'S READING / Four reports on where an agent's controls belong" and "IN BRIEF / Also worth reading".
S5. Order and weight.
- "Limits of the evidence" takes a full section between the readings and the steps. Make it a short note at the foot of the four reports, under the heading "What these reports can't tell you". "Latent.Space is a report" is loose, since the issue cites two Latent.Space pieces: say "The Latent.Space conference report".
- Swap steps 3 and 4 so the steps follow the readings in order.
S6. Lead article.
- Move "The short version" box to just under the byline. Email readers stop early.
- Byline: "By the Rasa team, from a talk reported on 13 October 2026" leaves it unclear what is dated. Use: "By the Rasa team. Based on Latent.Space's report of a 13 October 2026 talk."
- "This is our rule of thumb, not Rasa's documented guidance" reads oddly under a Rasa-team byline. Use: "This is our rule of thumb; the Rasa documentation doesn't prescribe it."
- "Three things to do before the first run" is a paragraph. Make it a 3-item list, the same items as in the short version.
- Table labels are 4 to 7 lines on phone. Shorten them to "Can't be undone", "Reads or researches; a wrong answer can be caught" and "Mixes both", and keep the examples under each label.
S7. Buttons and sources.
- The buttons mix verbs: "Read the report", "Visit Decoding AI", "Read the excerpt", "Visit The Information".
- The card says "Applied AI" but the button says "The Information". A newcomer can't connect them, and both "Visit" buttons go to a homepage, not the piece.
- Fix: link to the piece and say "Read the post" or "Read the report". Name the source once, as "The Information's Applied AI newsletter".
- "Read the first-task guide" becomes "Read the guide: choosing your agent's first task".
S8. Images that disagree with their text.
- Reading card 2 shows two identical bars beside "95% vs 53%". The alt text says they are illustrative, not measured, but next to those numbers equal bars read as a contradiction. Draw no bars, or bars that match.
- Guide card 3: the cover says "Test card replacement permissions", but the headline says "What evidence to ask for before approving an agent action". Use the cover's own wording or another cover.
- YouTube thumbnails are letterboxed with black bars, because hqdefault is 4:3. Use maxresdefault (16:9) or crop.
- The alt text of the seven community and video images just repeats the headings. Describe the picture, or use alt="" when the heading is next to it.
S9. "New from Rasa Community": the items are dated 10 September to 2 October, which is not new for this issue. There are 7 full cards, about 3 desktop screens. Fix: rename it "From the Rasa Community". Make it a compact list (title, one line, link), or keep 3 cards. Video titles are in Title Case, and everything else is sentence case.
S10. Length: about 11 desktop screens. With S5, S6 and S9, it drops by about a third.

== NIT ==
- Every eyebrow and the byline ask for 'STK Bureau Sans Mono', which did not load in this render and will not in most mail clients, so they fall back to Courier New 12px. Pick a web-safe fallback that looks intended, or use uppercase sans for eyebrows.
- Footer: "Not interested? Unsubscribe here" and the copyright sit ragged on one line. Stack them. The address line has a space before the comma ("Example street 1 , Berlin"). Check that the template doesn't add it around the real address token.

== The operator's six complaints, at this file ==
1. Same layout as before: NOT FIXED. Same template, the lead block inserted, the old section order.
2. Old and new Rasa elements mixed: NOT FIXED (S1, S3).
3. "Try this on one agent this week" more graphical: PARTLY. There are numbered cards, but they are broken on phone (M5) and have no graphic per step.
4. Footer "Guard one action": FIXED in the HTML and the widgets ("See a tool refuse a risky action" / "Open the tutorial").
5. "what none of them shows": FIXED in wording ("What the four readings above can't tell you").
6. Where is the lead article: FIXED IN THE RENDER ONLY, NOT IN THE UPLOAD (M1).
