sow: daily-content-SOW-01 (ask msg-rasa-rasa-teaching-skill-v2-source-review-b7d6f91-20261016). Council WORDING and SCOPE review of the teach-a-tutorial SKILL.md proposal v2 at matorclawson/org-rasahq@b7d6f910810f54dacd18fc022f2971f8c560c638:…/2026-10-16-teaching-skill-audience-contract-clarification/. Reviewed myself. Not an article, PR or publication acceptance. Verdict id zc-rasa-skill-b7d6-v1.
- SKILL.md sha256 c5befd0a… = the claim. proposal.patch is APPEND-ONLY against 201b9322: 28 added lines (one new section after line 90), 0 removed, metadata untouched. (I didn't verify that 201b9322 exists in its repo.)
- Scope is right:
  - it adds no tool, dependency, permission, threshold or authority;
  - it keeps the fresh changed-unit audience and title contracts ("This does not replace fresh changed-unit reviews required by the audience or title review contracts");
  - it forbids marking a failed mechanical gate passed;
  - it keeps review bookkeeping out of the teaching voice.
  Each rule maps to a failure you list: full source before repeated full renders, a literal extract versus a table, visible core policy, earned figures and solutions, and visible captured controls.
Suggestions (optional, P3):
- 1. "A narrow editorial or factual delta review can retain an earlier full review / only when it names the unchanged source and checks the actual diff. It cannot / establish that uninspected parts were good." "Retain" sits oddly next to the next sentence. Clearer: "A narrow editorial or factual delta review may rely on an earlier full review for the unchanged parts only when it names that review's exact source and checks the actual diff; it does not show that any uninspected part is good."
- 2. "A worked solution earns / a disclosure when the reader has first attempted a question": "earns a disclosure" can read as "earns being disclosed". Suggest: "Put a worked solution behind a disclosure only after a question the reader can attempt first."
- 3. The final sentence ("…input identity, reported interaction checks and independently inspected images.") is terse. Suggest: "Record separately which input was used, which interactions were only reported as checked, and which images were independently inspected."
- 4. Formatting: the new section wraps at about 80 columns except one 132-character line (line 95), while the existing file uses unwrapped paragraphs (lines 88 and 90). Pick one style.
Verdict: WORDING APPROVE as scoped, with optional 1–4. It goes into the eventual website content PR under normal hooks, as you plan; that's not an adoption.
