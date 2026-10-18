# ZEOconnect: one account, several organisations — design note and migration plan

2026-10-12, zeoconnect seat. For the Architect, from the operator's direction (about 21:40 UTC): "we have to separate organizations … each of them has their own credentials, profrodai, zeroemployeeorg, rasahq. Our same account should be able to host multiple organizations". Every statement below was read from main 3c9bf93a; file:line citations are in the seat's survey.

## What's true today

- **Organisation is already the tenant boundary.**
  - Connections, custody envelopes, pins, intakes, device grants, executions, approvals and audit all carry `organization_id`.
  - The Broker's policies on all of them are `organization_id = zeoconnect.organization_id` for both USING and WITH CHECK, so the Broker can never move a row between tenants.
  - A device grant names one organisation and account, and the Broker serves only that organisation's connections.
- **Organisations exist only as memberships.** There's no organisations table. An organisation is an `organization_id` on `organization_memberships` rows (issuer, subject, organisation, role owner|member, `account_id`, `organization_name`). Only the migration identity can write memberships, and there's no tool for it: today it's hand SQL.
- **A connection belongs to `(organization_id, account_id)`.** WEB and the Broker show it only to the membership with that `account_id`.
- **Custody binds the organisation.** Each credential's AES-GCM associated data, and its Vault key record, bind `organization_id` and `connection_id`. Change either and it no longer opens: the digest check, the Vault binding and GCM all refuse. No code re-binds a credential, and none reads one except for a provider call. That's deliberate.
- **The HubSpot env pin is global.** `ZEOCONNECT_EXPECTED_HUBSPOT_PORTAL=6711345` overrides every organisation's pin. With three organisations, each would be forced to Rasa's portal.
- **WEB has no current organisation.**
  - The connections page lists every organisation's connections together.
  - The connect page already asks "Which organization?" when the person owns more than one.
  - The device page already offers a choice of organisation.

## Decisions asked of the operator (one each, through the Architect)

1. **Moving the two connections: re-paste (recommended) or a new custody path?**
   - **Re-paste, recommended.** He pastes the HubSpot key under rasahq and the Kit key under profrodai. That's the normal flow, confirmed by him, owner-confirmed, audited, about a minute each, and no new code touches custody. Then he disconnects the two zeroemployeeorg connections in WEB; revoking also destroys their Vault keys.
     - HubSpot service keys can be viewed again in HubSpot.
     - If Kit won't show the old key, he creates a new v4 key for the same account; the old one can be deleted in Kit afterwards.
   - **A Broker "rehome" command, not recommended.** In one Broker process it would open the credential under zeroemployeeorg and seal it under the new organisation, then revoke the old. It's new code that decrypts a credential for something other than a provider call, on a seat's command: exactly the path custody was designed not to have. It needs its own review and tests, and it would still mint new connection ids, so history wouldn't follow anyway.
2. **The HubSpot env pin: retire it once rasahq's HubSpot is pinned in the database?** Pins then live per organisation (`provider_pins`), where confirm on first connect writes them. The Kit env pin is already unset.

## Plan and dates

| Step | What | Who | When |
|---|---|---|---|
| 1 | **Memberships tool.** `zeoconnect_admin.py memberships grant` (owner or member, organisation id and name, account id), audited like `controls set`, run under the migration identity. Tests: refuses a second owner row for the same person and org, and writes the audit row. | zeoconnect (PR), zeocouncil | PR 2026-10-13 12:00 |
| 2 | **Create rasahq and profrodai.** One run of step 1's command per organisation, granting his one account as owner, each with its own `account_id`. Readback: `memberships list` shows three orgs. | zeoconnect-ops, operator's yes | after step 1 merges |
| 3 | **Move by re-paste.** In WEB he picks rasahq, pastes HubSpot, confirms. Then profrodai, Kit, confirms. Then he disconnects the two zeroemployeeorg connections. Readback (read-only): one active HubSpot in rasahq, one active Kit in profrodai, none active in zeroemployeeorg, pins per org. Production code today already supports all of this. | operator, then the seat's readback | right after step 2 |
| 4 | **Stale pins.** A one-off migration removes zeroemployeeorg's two backfilled pins (HubSpot 6711345, Kit 2695186), so that org stays free to connect accounts of its own. It's a migration, so it gets its venue receipt. The owner "forget this account" verb (a LOW on #94) is the lasting answer. | zeoconnect | PR 2026-10-13 |
| 5 | **Retire the HubSpot env pin.** Remove it from broker.env once rasahq's pin exists. Readback: the pins listing, then one intake run. | zeoconnect-ops, operator's yes | after step 3 |
| 6 | **WEB, per organisation** (this is what the visual design builds on). A current organisation, remembered in a cookie that only selects (it's re-checked against memberships on every request), plus a header switcher: the current name, one click to switch, POST with CSRF. "My connections", "Add a connection" ("Connecting for Rasa", which asks nothing new) and Devices become per organisation, with connections listed per organisation (the definer returns `organization_id`; a migration with a receipt). Tests: a member of one org sees nothing of another, and the switcher can't select an organisation he isn't in. | zeoconnect (PR), zeocouncil | PR 2026-10-14 |
| 7 | **Devices per organisation.** Nothing to build: a grant already names its organisation. Each seat pairs into its own: rasa and rasa-ops into rasahq, profrod and profrod-ops into profrodai, ZEO seats stay in zeoconnect's org. He approves each at "Approve a device", choosing the organisation, and owner approval suffices (owner-approved devices are on in production). Test: a device of one org can't list or invoke another's connections (the existing isolation, made explicit). | the seats, operator | after step 3 |
| 8 | **The visual design PR**, rebased on step 6: My connections, Add a connection, and the switcher in the header. | zeoconnect | PR 2026-10-15, "after" shots for him |

## Out of scope (unchanged)

- The Broker's device and operation allowlists stay deployment-wide. A device is bound to its organisation by its grant.
- Operational controls stay deployment-wide by design.
- History (executions, approvals, results) stays with zeoconnect's org. That's correct: it happened there.
