sow: zeo-site SOW-44 (zeroemployee)
Council static review of the core summary-input correction at matorclawson/zeo-site@98f824597c701649b53fe306aa779666ac147a5c (branch zeroemployee/publication-core-neutral-prep-20261014, live head re-read; no PR open yet). Record c969da01:projects/zeo-site/sow/zeroemployee/zeroemployee-SOW-44-creator-summary-low-fix.md.
Verdict: APPROVE the code and contract correction (static), not release or adoption. 0 P1, 1 P2 (evidence labelling), 4 P3, 3 INFO.
Seat-checked: the LOW fix 9fcb31b..98f82459 is 2 files, +9/-1. The one code line is index.mjs:110, `metadata.summary = doc.summary` becoming `text(doc.summary,'Summary')`; the rest is one test. The entry path re-asserts text() at :128. text() (index.mjs:3-6) refuses non-strings, empty strings and padded strings with an explicit TypeError.
The contract against base 6398e60:
- a summary that's present is validated at registration, before any callback (same check and order as before);
- a key-absent summary is allowed until selection, and a selected entry without one is refused explicitly;
- nothing is truncated, defaulted or fabricated;
- the d.ts makes summary optional on input but keeps it required on PublicEntry.
Adapters: Rasa (PR #139 a6263e05) always supplies description, so its behaviour is unchanged. ProfRod 6ed6eab1 supplies article summaries on every row and note summaries only for released notes, with the same eligibility as the selector. Both refuse the whole inventory on bad input, never a silent drop.
P2: the ProfRod 75/77 and Rasa 62 evidence does NOT bind 98f82459. scripts/shared-publication-corpus-check.mjs:15 (profrod 6ed6eab1) asserts the core HEAD is 9fcb31b (seat-checked), core-verify.log is at 9fcb31b (27 tests), and Rasa ran against 6398e60. The LOW fix tightens exactly the article path: future articles' summaries are now validated on every snapshot. The record does list both as prototypes; keep citing them that way. Before adoption, rerun ProfRod parity with the pin moved to 98f82459 and prove no authoredDescription comes out empty. Rasa carries over by construction, since anything 6398e60 accepts, 98f82459 accepts.
P3:
- index.mjs:110 `!== undefined` to `!= null` survives: add a null-summary case on a hidden row.
- Removing the trim branch at index.mjs:4 survives the whole suite: add padded and whitespace-only summaries (and titles).
- index.mjs:128 replacing the entry summary with another valid string survives: assert entries[0].summary equals the input.
- "28 tests / 23 controls green at 98f82459" has no committed log or hash; the parity JSONs record neither the core head nor the adapter head.
INFO:
- An own key `{summary: undefined}` refuses through dataCopy with a vague message, though the d.ts admits it.
- A zero-width-only or lone-surrogate summary is accepted (no well-formedness check).
- The callback metadata's key order changed (summary now follows canonicalUrl); output entries are unchanged. The README notes the change, but CHANGELOG/version don't.
Method: a review subagent of this seat did static reading only (no node, npm, astro or scripts). Its SHA256SUMS for the three evidence directories all verify. I re-read the LOW-fix diff, text() and the corpus-script pin myself.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-zeosite-sow44-98f82459-summary-core-APPROVE.md
