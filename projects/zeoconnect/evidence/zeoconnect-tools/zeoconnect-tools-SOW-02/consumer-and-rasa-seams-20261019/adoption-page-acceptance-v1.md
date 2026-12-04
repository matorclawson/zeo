# Covered adoption: concrete future page acceptance

Created: 2026-10-19. sow: zeoconnect-tools-SOW-02. Acceptance preparation only; no source edits, run or claimed pass. Applicable issuedrev12 and post168 receiving conditions preserved. Findings: UI30 ans_ef1d1de69a1dc88d and maintainer ans_a37cc595adfcda03, published inputd092, projector7b. No new readiness probe, schema or route proposed.

| Input / condition | Required observable outcome |
|---|---|
| Projector read unavailable, stale or refused | Existing temporarily-unavailable page, HTTP503, no connect actions; never No accounts shown or green connected success |
| Known provider with unknown connection status | Same unavailable handling, including a mixture of active and unknown rows; no Connected success from active-row shortcut |
| Reference metadata missing or invalid; load_reference ValueError | Same503/no-actions path; no raw exception detail or silent empty catalogue |
| Ready, actual empty org | Honest not-connected state; distinguish this from failed read |
| Foreign-org row and current-org row | Foreign data absent before render; only trusted current-org rows shown |
| Account email / HTML characters | connection.account through shown_account in card BODY; plain_account stays autoescaped in aria-label, never marker markup in attribute |
| Label containing email / HTML characters | connection.label through marked wrap-only filter, escaped by template semantics; no shown_account label parsing |
| Nonowner, inactive owner or readiness false | No connect link beyond current approved GETnew behavior; preserve google_ready and exact template href allowlist |
| Ready owner plus approved published readiness | Only existing Google/HubSpot/Kit route links already available to that user; display does not grant runtime permission |
| Planned reference provider | Explicit ReferenceProvider-to-PlannedProvider conversion; inert text only, no account/capability/action inheritance |
| Existing Google/HubSpot/Kit/new-connection behavior | Existing test_connections_page and connect tests still pass; PR lists exact changed layout-string assertions and why |
| Reference names reuse | Existing MIT LICENSE/NOTICE retained verbatim with exact source provenance |

Implement page checks in tests/test_provider_catalogue_page.py after owner post168 base, alongside preparation tests. Projector tests/gate/static review are not browser acceptance. UI30 remains parked, UI31 active; Tools sole covered adapter writer after conditions. Source WIP1, projector first then adoption, independent UI/maintainer/council receiving.
