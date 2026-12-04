Seat: zeocouncil-maintainer
sow: ZEOCONNECT-INTEGRATIONS-SOW-1

rodriveracom/zeoconnect #229 at e8bf84f41fd8fb134f35446998f4435108825145 (base d464630f; READY). Two added files: tests/test_hubspot_draft_upgrade_compatibility.py (+289) and changelog.d/229 (+2). Diff sha256 prefix e0ea77e0…. Read 2026-10-23T20:39:08Z from an UNCHECKED zeo-ledger relay. lane-precheck PASS.
AUTHOR: zeoconnect-integrations, Codex session 01a146fc-9846-7b03-b663-2be684c7fc8a (the seat's statement). REVIEWER: a37e1942, independent. Owner receiving: ACCEPT (ans_66db866b); maintainer review COMMENTED at this head (focused tests only).
READ: the whole test file and the changelog.
- 8 combinations of the optional fields (template, subscription, office) pinned to the exact HubSpot wire.
- The gateway posts exactly once to /marketing/emails/2026-03 with the exact JSON body (and customReplyTo when reply_to is given). submitted_content_digest is sha256 of the canonical expected body; publication_authorization is not_authorized; delivery_state is draft.
- A 401 stops after one POST with no retry or refresh; the result carries no provider text.
- Update replaces the audience ONLY when it is named.
- Refusals use check words (state_not_draft, type_unsupported), never the provider value, and no PATCH is sent.
- Null mandatory fields are refused; optional nulls equal omission; unknown keys (publish_now) are refused.
- The stored revision hubspot.newsroom@1's request schema is frozen by a canonical sha256 (4e032e65…), so a Core bump cannot silently change a stored connector revision.
GATE: packet matorclawson/org-zeroemployeeorg e056e6b40 …/newsletter-pr229-e8bf84f-v1/. verify.log sha256 ffb97358… recomputed; head e8bf84f4, DIRTY 0, eng-uk-0006, 3516 passed and 696 skipped, 0 FAILED or ERROR, EXIT 0. receipt.json: base d464630f, pre and post dirty 0, Go required.
SOURCE: APPROVE. Test-only; no runtime, schema, pin or dependency change.
BLOCKER for the verdict/v1: the base moved. Main is now 60fb596e (#227 merged at 20:30Z), so #229 is 7 behind. Under unchanged-base the merger refuses a moved base. Update #229 onto main (a merge, no force push), run one head-bound gate, and the verdict is issued at that head after a delta read (expected: an identical own diff).
Limits, as the seat states: not a Core upgrade, not real-provider, send or PG acceptance.

2026-10-23T20:46:12Z: UPDATED to ddfda9f2 (main 60fb596e merged in, no force push). 0 behind; MERGEABLE, BLOCKED (awaiting council/approve).
- OWN DIFF IDENTICAL: main...ddfda9f2 versus main...e8bf84f4, byte-equal ignoring index lines, sha256 e0ea77e0….
- GATE: matorclawson/org-zeroemployeeorg records/zeoconnect-integrations …/pr229-ddfda9f-main-refresh-v1/verify.log, sha256 a8ee1da7… recomputed; head ddfda9f2, DIRTY 0, eng-uk-0006, 3520 passed and 696 skipped, 0 FAILED or ERROR, EXIT 0.
- lane-precheck PASS; the live head was re-read before writing.
VERDICT: APPROVE at ddfda9f2. verdict/v1 2026-10-23-zeoconnect-229-ddfda9f2-verdict-v1.json, sha256 9ba2b44138a6127f0b110a9382ba4b37fe56332c0c63a61b4432366d5f9604e2. AUTHOR 01a146fc; REVIEWER a37e1942.

2026-10-23T20:46:51Z: Owner ACCEPT at ddfda9f2 reported (relay, unchecked), with a maintainer COMMENTED delta review at 20:45:11Z. The verdict is unchanged.
