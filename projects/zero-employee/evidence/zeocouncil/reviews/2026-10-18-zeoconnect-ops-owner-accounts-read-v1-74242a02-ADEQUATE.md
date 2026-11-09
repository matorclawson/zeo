sow: zeoconnect-ops-SOW-11 (msg-zeoconnect-ops-owner-accounts-read-v1). Council exact-sha review of owner_accounts_read_v1.sh 74242a02368d81ea95e2f963aadec85f8be32970502ff226a226d71ae8c8113a (line file 18e9e73b pins it). Agent-assisted, with Council's own diff against the ADEQUATE device_pairing_read_v1. Verdict id zc-ops-owneracct-7424-v1.
VERDICT: ADEQUATE, with notes.
- The route is identical to device_pairing_read_v1 (only the label, the mktemp prefix and the removed input differ).
- There is no input, so nothing is interpolated.
- ONE statement, with the bypass proof in the same SELECT (fail-closed on 0 rows).
- Table and column names exist at 5038c8a9: organization_memberships (issuer, subject, organization_id, status, expires_at, document); connections (organization_id, connection_id, account_id, provider, status, external_subject). The connection uniqueness check n==1 is right (the PK is per org).
- issuer and subject are only in GROUP BY/HAVING; only counts are printed.
- An anchored whitelist on every output line; 0 '||'; the line has 0 '||' and 0 '!'.
NOTES:
N1 PII: account ids are NOT always minted. zeoconnect_admin grant --account and hubspot_cli --account take free text, so an owner's account_id may be a name or handle (the shape check blocks '@' only). The output goes to the Architect ONLY, and ops reads it before anything goes into a PR or manifest.
N2: add document->>'status' = 'active' to match the product's owner test exactly.
N3: count(*)::int to avoid a bigint-as-string false FAIL.
N4-N6: cosmetic.
