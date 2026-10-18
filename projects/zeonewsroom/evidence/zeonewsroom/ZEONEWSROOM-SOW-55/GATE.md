# Gate record: rasa.community newsletter issue 2 (2026-10-19), draft v1, 2026-10-15 ~20:00 UTC

**Status: v1 COMPOSED AND GATED AT TIER 1 (house). NOT SENT. create_draft NOT RUN. NO HUMAN ACCEPTANCE RECORDED.**

Source: rasa-ops pool a26fdb7e74969b21a1c904a28fdcd47b3ae1d8006bc32b315c8f7814f20ed52f, manuscript 4081e4b7864be75050ef3610ec0001228e0af3a171f4448c561305c4fab23410 (recomputed here; issue.json is a byte copy). Casebook sources read at RasaHQ/rasa-community 14987cdc04ca3d387fc6655a62d3c6e8e27898dd (titles of all four equal the manuscript's).

| Check | Result |
|---|---|
| gate check, house profile, class article, on issue.md (rules house-article-10, code 07cf12fb) | pass, no findings |
| links live, 15 Oct ~20:00 UTC | 3 of 4 casebook pages HTTP 200 with h1 equal to the manuscript title; casebook index 200 |
| item 4 (banking-dispute) | **404 until Fri 16 Oct 09:00 UTC (rasa-ops notes)**; v1 links to a page not yet live |
| rasa prose / plain scorers | NOT run here (scripts not in my clone); rasa-ops' 13 Oct dry run was 100/100 on an earlier text; rasa-ops owes the final run |
| gate email | NOT run: needs HubSpot template id, audience id, sender (not supplied) |
| rendered desktop/mobile previews | NOT made |

issue_digest (Newsroom's claim about what it hands over, per SOW-48 v2): sha256:4c7a486249fd0002b754a1626336f8fc75cfdda5996ed8834a663b9af5e581e1
issue_draft_id newsletter_issue_ccee024e6ae716edfc6a; quality_review_ref newsletter_quality_ad28e734678f270d2d77; idempotency_key newsletter_draft_c9fab4d17913ebfa64a8 (the key changes when the placeholders are filled).
The real path refuses without a human ACCEPTED (as designed). The DRY-RUN request names the draft "(operator test, v1)" and carries PLACEHOLDERS for: template_path and rich-text module, from_email, subscription_id, office_location_id, audience list id (operator-test list only).

## Update 2026-10-16 ~12:20 UTC (appended; v1 unchanged)
- Item 4 banking-dispute is LIVE: HTTP 200, h1 'Recover a card dispute after its reply is lost', byline Rod Rivera, 16 October 2026. Re-traced by rasa-ops (12:02Z) and independently by me against the live page: the summary and the check line agree. rasa-ops issue.md sha256 1ef8ae97631a53ccf8996ea1f5a2914ea0b5528eeb74fbc113bb27c455190070 is byte-identical to this v1 issue.md (cmp equal). No v2 for item 4; issue_digest is unchanged.
- rasa-ops scorers at upstream main 201b9322: prose 100 (floor 85), plain 100 (floor 80), PASS. Reported by rasa-ops; not rerun here.
- Still NOT run: gate email and rendered previews (need the template path, audience id, sender and a browser). create_draft NOT RUN.
