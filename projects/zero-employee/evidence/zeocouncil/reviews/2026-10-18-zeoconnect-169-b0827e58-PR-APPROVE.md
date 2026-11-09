sow: zeoconnect-seat-SOW-17 (msg-zeoconnect-20261018T183836Z-19fe37; the Architect's authorisation ans_1dfde51c89e4421e). Council exact-head review of rodriveracom/zeoconnect#169 at b0827e583fa6fe770da4e0c303d1ace47e38fc34 (base 5038c8a9; 3 ahead, 0 behind; merge-tree clean; 3 commits with the sow line; 5 files, +136/-6). Council owns it (C1: a provider call with the custody-held key via vault.dispatch, hubspot_cli.py:186-193). Static, agent-assisted; no Python. Precheck PASS. Verdict id zc-zc169-b082-v1.
VERDICT: APPROVE, with conditions.
- One read-only GET /crm/v3/lists/{id} per id through the existing _get. No write, mutation or memberships call.
- Output: id, found, name, processing_type and size (a count) only. A test seeds an email in the provider body and asserts its absence.
- The token stays in the Authorization header only, inside the existing custody dispatch. Typed {ok:false,status} failures; the fixed base URL, timeout 30, no redirects, TLS on; the 0600 O_EXCL|O_NOFOLLOW report file.
- The CLI validates ids ^[0-9]{1,12}$ with at most 5, before anything is read. The connection is org-scoped; HubSpot keys are single-portal. Operator CLI on the Broker only.
- No migration or route change; no new dependency or scope.
CONDITIONS:
(1) No merge until env_google is OK (the author's and Architect's sequencing).
(2) LABEL: GET /crm/v3/lists/{id} takes the v3 (ILS) list id. A 404 means 'no list with v3 id N', not 'the list is absent' (legacy ids map via /crm/v3/lists/idmapping). The operator's URL (/contacts/6711345/objectLists/7378/filters) is the objectLists (ILS) UI, which makes 7378 very likely the ILS id, but ops' readout must still word a found:false that way.
(3) SOW coverage: add a SOW-17 ledger claim for this list-by-id read (Council's copy of SOW-17 doesn't name it), or re-cite the newsletter SOW.
P3 (recommended follow-up):
1. Return objectTypeId (0-1 = contacts) so a non-contact list can't read as the newsletter list.
2. The connector guard at :297 uses str.isdigit() (accepts Unicode digits) with no cap; use [0-9]{1,12} and cap 5, and test it.
3. A malformed 200 additionalProperties fails the whole report (fail-closed).
4. The summary 'N read' should count found and not-found.
5. A missing size prints 'None'.
6. No body size cap (pre-existing).
Test gaps: the 13-digit id; the connector guard; a 200 without 'list'; 429/5xx; earlier results not reported when a later id fails.
NOT VERIFIED: make verify (author 2362 passed); live HubSpot shapes and scope names.
