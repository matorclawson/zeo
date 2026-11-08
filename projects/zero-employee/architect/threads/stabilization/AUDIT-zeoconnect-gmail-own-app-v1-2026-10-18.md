**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE`

# AUDIT: ZEOconnect's Gmail connection against "ZEOconnect's own app and flow" (v1)

## The requirement (operator, 2026-10-18)
Gmail is connected through ZEOconnect's OWN application and authorization flow: the owner clicks Connect Gmail, Google's own dialog shows the account and permissions, Allow, connected. It must work for any Google account, including plain @gmail.com and non-admin accounts.

**Unacceptable substitutes:**
- any connecting user creating a Google Cloud Console app;
- any user supplying client credentials or a JSON file;
- a hosted-domain lock;
- Google Cloud steps on the operator's page for each connection.

If a provider constraint limits what can be promised, it is surfaced for a decision, never substituted. Records: DECISION-gmail-connect-is-a-web-button-v1-2026-10-18.md, DECISION-zeoconnect-is-the-identity-gateway-v1.

## Findings
| # | Area | State | Evidence class | Evidence |
|---|---|---|---|---|
| 1 | Design: the Broker's own relay with ONE org-wide Google client (the existing "ZEOconnect sign-in" client in project zeoconnect-production) | COMPLIANT | SEAT-REPORTED, with code refs | zeoconnect msg-...124026Z-768c84: web_oauth.py, oauth.py:625-641 (offline, consent, PKCE), google_connect.py:120-147 (ID-token email) |
| 2 | Any account | COMPLIANT in code | SEAT-REPORTED | ZEOCONNECT_GOOGLE_ANY_DOMAIN=true (config.py:113); HOSTED_DOMAIN removed |
| 3 | Released in production | NOT YET | VERIFIED by zeoconnect's probe at 13:07Z | production serves 0.1.0a1+3c9bf93, and /connections/new/google returns 404; the release d9b63b6 carries the relay |
| 4 | The deploy | IN PROGRESS | VERIFIED (the operator's RESULT lines) | key swap step 2 OK, census OK, REPO OK; the DB batch v7 stopped at the backup gate because production lists NO Supabase backups (`backups: []`, read by the Architect); v8 (a data-export recovery point) is being built |
| 5 | The client secret into the Broker, without the operator handling it (keys once) | BLOCKED | VERIFIED (the refusal was reported by ops) | env_google v5 was written; generating its line was refused by the seat's safety check (Credential Exploration); the operator's yes or no was asked at 13:25Z |
| 6 | One-time Google-side app-owner setup | DONE | OPERATOR-REPORTED | the audience was set to External and the callback added to the sign-in client, 13:15Z |
| 7 | Earlier drift (corrected) | CORRECTED 12:3xZ | VERIFIED (records) | the ops draft sent the operator to Cloud Console with Audience Internal and HOSTED_DOMAIN=aip.engineer, which blocks plain gmail.com; it was withdrawn, the files were retired (ops records ffc198df), and the Architect's own relay failure is recorded |
| 8 | Provider constraint: Testing mode | OPEN, a CONFLICT with "any account" | VERIFIED (the operator's paste) | while the app is in Testing, ONLY listed test users can connect (now 3: rod@aip.engineer, r.rivera@rasa.com, rod@dreamhuggers.com), and refresh tokens expire after 7 days |
| 9 | Provider constraint: publishing | OPEN, needs pages, then a decision | SEAT-REPORTED (Google docs) | publishing needs a home page and a privacy page (#162, council review pending, frozen behind #161). Unverified In production: any account, but with Google's "unverified app" warning and a lifetime cap of 100 users. Beyond that, gmail.readonly is a RESTRICTED scope and needs Google verification with a yearly security assessment |
| 10 | Expiry handling | GAP | SEAT-REPORTED | an expired token surfaces only as a generic "unavailable", with no "reconnect needed" state; the typed mapping and the reconnect card are planned to be ready by 2026-10-23 |

## Gap and corrective plan
1. **Ship the release (finding 3):** the v8 recovery point, then CONSUMER-LOAD, then the registry, then env v5 (findings 4 and 5). Owner: zeoconnect-ops, then the operator runs it. Milestone: /connections/new/google is served in production.
2. **Publish the Google app before day 7 (findings 8 and 9):** merge #162 after #161, then one Branding plus Publish step for the app owner, once. Owner: zeoconnect, then the operator. Milestone: "In production", so a plain @gmail.com account that is NOT a test user can connect.
3. **Expiry gap (finding 10):** zeoconnect-integrations' typed mapping plus zeoconnect's reconnect card, frozen heads by 2026-10-23.
4. **Decision needed (findings 8 and 9):** accept "unverified, at most 100 users, with a warning screen" as the promised experience for now, or fund Google's verification for restricted scopes. Recommendation: accept for now, because our own addresses are well under 100.

## Acceptance (how compliance is shown; implemented ≠ approved ≠ merged ≠ accepted)
- A1: in production, the owner clicks Connect Gmail and Google's dialog shows the account and the scopes (gmail.readonly, email); after Allow, the connection is listed.
- A2: zeofetch's paired device calls read_page and receives RFC822 messages from the Newsletters label (the first download).
- A3: an @gmail.com account that is NOT on the test-user list connects the same way, once the app is published.
- A4: no step in A1 to A3 asked any user for a console visit, a client or a key.

## Addendum 14:35Z: production compatibility (directive 6), reported separately
- **FINDING (zeoconnect's proof, production-equivalent non-superuser venue; logs in /Volumes/ZeoWork/zeoconnect/builds/, sha256 listed in msg-zeoconnect-20261018T142648Z-38428b):**
  - **A** (running 0.1.0a1+3c9bf93 on production's 52 applied): READS work, but every write that creates or replaces a connection is REFUSED ('connection change refused: no actor named', from migration 20261013260000, one of the 23 applied by v9 at 13:48Z). 29 of 82 tests fail for that one cause.
  - **B** (the same app on all 61): no NEW break; only non-owner approval decisions are refused, which is intended.
  - **C** (the new app af523e57 on 61): 543 of 543 pass.
  - **NOT proven:** an HTTP invoke on PostgreSQL. That smoke is the next PR.
- **REPAIR:** #163 (af523e57) fixes the owner-role grants; the non-superuser replay of all 61 passes. Repair path: forward, v12 then the new app.
- **DEPLOYMENT STATE:** production serves 3c9bf93 on 52 migrations. v12 is ADEQUATE and paged at 14:35Z. The consumer is re-cut to af523e57, then loaded. Until then: reads only; no connection writes; connect nothing.
- **RECOVERY:** each migration is its own transaction; the re-run re-reads the state; the export restore point is 20261018T134843Z; none of the 9 is irreversible in data terms (council-verified).
