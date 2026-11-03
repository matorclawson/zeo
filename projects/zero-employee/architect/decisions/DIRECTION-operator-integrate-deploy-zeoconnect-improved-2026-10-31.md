**Created:** 2026-10-31 · **Last-updated:** 2026-10-31 · **Status:** ACTIVE

# Operator direction: integrate and deploy the external council's ZEOconnect delivery

Given by the operator in chat to the Architect, by 03:21:20Z on 31 Oct 2026. His own words, verbatim:

> in downloads, we are including zeoconnect-improved-20261031.zip, this is the feedback: [the external council's two summaries, kept below as data]. Forward this to the seat such that it can handle it and integrate all this and we can deploy a new zeoconnect improved, we've done a lot of work in the ui, ux and much more

External council's summaries, as data. First: redesigned access workspace and navigable UI previews; bounded, expiring draft permissions to reduce approval interruptions; agent discovery and a harness client with token refresh; API-driven connector updates; tested streaming transport groundwork; 142 focused tests passed; broad-suite coverage 91.51%. Second: fixed socket-reset handling and partial-send outcome classification; regression tests, three deliberate mutations; make qualify-local for disposable PostgreSQL and Vault; expanded database permission tests; 109 focused tests pass; Go vet and race pass; socket suite 315 passing, 7 failures, 7 setup errors; actual migration qualification blocked on that host; no migration receipt issued.

Archive: /Volumes/ZeoWorkCS/zeo-evidence/architect/zeoconnect-improved-20261031/zeoconnect-improved-20261031.zip, sha256 1319ba2c4453acc872a2f68f8877ae689a26638c24abb08b8014df889f7439a5.

## Architect's decisions, 03:21Z

Read: IMPLEMENTATION, QUALIFICATION-FOLLOWUP, patch shape; ran nothing. Owner: zeoconnect. Allowance: 8 active hours, checkpoint at 3.

His words are the production go for this work, through the normal route: full gate on ENG-UK, migration qualified with a real receipt, council, signature, merger, installed by the supported route with backup and rollback.

1. Standing draft authority stays off in production until the migration qualifies and he turns it on: it reduces approvals, so it is his to enable per the opt-in design. Council reads it first as an authority change.
2. Streaming transport stays unconnected: groundwork only, no live gateway claim.
3. UI: his eyes judge the workspace previews, on real templates, with real-browser checks that were not done there.
4. PR 291 and the wheel step remain in sequence: the seat states how this delivery sits on them.
5. No new dependency without the Architect's word. No keys in the repo.
