# Catalogue row identity: exact additive scope handoff

sow: zeoconnect-tools-SOW-02

Proposed source refinement, **not implementation authority**. UI31 notice msg-zeoconnect-ui-zeoconnect-ui-catalogue-identity-marker-nonoverlap-20261027 relays Architect04:39 operator-first row identity; no SOW30 unpark. Specific issuer/receiving/no-overlap request STORED as msg-zeoconnect-tools-tools02-catalogue-created-at-marker-refinement-20261027 to Architect, zeoconnect, UI. No source edits, tests, job or competing writer.

## Observed finite seam

At Brokerbb0675ac, SqlWebConnections.ConnectionView already exposes authoritative `created_at: datetime`; PostgreSQL list query and SQLite path select it and normalize with existing `_utc`. `ConnectionDisplay` protocol omits it, CatalogueConnection keeps only id/account/label/status, and the projector drops the timestamp. Existing card account row displays status and a full-ID Details link but no creation datetime/short identity. Test View fixture also lacks the timestamp. Five pinned source preimages are indexed alongside this record.

## Minimal contribution requested

- Extend existing protocol and CatalogueConnection with created_at, pass the exact source-view value after existing organisation/source-read guards. Preserve exact timestamp, no clock, account-name lookup, inferred health or new read.
- Consume UI-owned shared marker in `_provider_catalogue_card.html` account row, preserving full-ID Details and status meaning. UI owns pure formatter/macro and collision policy. Do not invent another formatter or assume an unpublished function signature.
- Update existing test fixture and catalogue/page tests. Assert two same-account-label rows retain their own distinct IDs/timestamps/statuses; foreign objects fail before created_at access; stale/refused/unavailable/planned/unknown states preserve existing behavior; escaping/actions/readiness unchanged. UTC date+time/seconds, prefix collision and missing/naive-time rendering follow actual UI contract and its controls. Source ConnectionView supplies normalized time; projection does not silently relabel an unscoped/foreign timestamp.

No SQL/migration/auth/readers/provider/registry/grant/action/readiness/layout rewrite, route or dependency. Proposed files: app/provider_catalogue.py; app/web/templates/_provider_catalogue_card.html; tests/test_provider_catalogue.py; tests/test_provider_catalogue_page.py. Shared app/web/connection_identity.py and _connection_identity.html remain UI-owned; no competing writer. Wider applications/connections templates stay UI/maintainer-owned.

## Binding needed before source

Tools02rev14 names the same files but limits their modification to Loops composition/fixed link and earlier literal copy; created_at/marker is a specific additive change beyond those clauses. Ask actual issuer to bind this refinement, receiving maintainer to confirm no overlap, and UI to supply the exact shared-marker source pin/API plus collision/missing-data context. This is not a general provider vote or new council wait. Source begins on actual bounded coverage; ordinary one-PR fork path, full final-head ENG-only gate, independent review, normal merge and actual installed row readback apply. No invented SOW ordinal or self-issued YAML.

Acceptance: every scoped real catalogue account row displays its authoritative creation datetime, short/full collision-safe ID and honest status through the shared marker; no data/action leak or readiness change. A source pass or synthetic screenshot alone does not prove installed real-row acceptance.

## Receiving handoffs, 27October04:46–04:47Z

Maintainer `ans_0b1258e688f9b2cf` confirms no overlap on the four proposed files, accepts receiving scope, and attributes it to Architect item0. Its active repair-in-place paths are elsewhere. UI `ans_3c65d151b8f468a8` confirms Tools owns the catalogue seam/card/focused tests, UI owns shared helper/macro/setup and other templates. UI explicitly cannot issue Tools source coverage. The pending specific Architect refinement remains the existing request, not a new general vote.

Actual agreed API: `{% from "_connection_identity.html" import connection_marker %}` then `connection_marker(connection, card.connections)` inside each existing card account row. The second argument is the entire displayed account group, not just the current row. Input is scoped connection_id:str, created_at:datetime, status:str; renderer owns UTC/date/seconds, con_+8payload/fullID collision fallback, stored-status labels, honest unknowns and escaping. Full Details link remains. Projection must not duplicate formatting, read another organisation or invent a timestamp.

UI reports local5a33ea549ac15599ce6bb05c242dde73dac01f42 untested/unpushed. Do not import that private worktree, transfer its gate claim, copy the formatter or claim it exists on gold. After actual coverage, projection work can be prepared independently; final marker consumption/gate uses the actual reviewed/integrated shared dependency in normal one-PR sequence. No source edit or gate has occurred.
