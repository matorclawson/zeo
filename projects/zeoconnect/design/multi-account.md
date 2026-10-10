# One person, several accounts at the same provider

**Requirement (operator, 2026-10-09):** the same person connects several accounts
from one vendor.
- The mail Newsroom collects is in **`rod@aip.engineer`** (Gmail).
- Rod uses **`rod@dreamhuggers.com`** for YouTube and other services.
- **Two Instagram accounts** are run.

This record says what already supports that, what doesn't yet, and where each
gap is closed.

## Already true (zeoconnect `main`, 2026-10-09)

| Property | Where |
|---|---|
| **No limit of one per provider.** A connection's key is `(organization_id, connection_id)`; nothing is unique on account + provider | `app/connections/schema.py` |
| **Each connection holds its own external account, credential envelope, granted scopes and selected resources** | `ConnectionRecord` |
| **Each Google credential carries the OAuth client that issued it** (`client_id`, `client_secret`, `token_uri` in the encrypted envelope), so connections issued by *different* Google clients refresh independently | `app/enrollment/oauth.py`, `app/connectors/google_workspace.py` |
| **Callers choose by connection.** `GET /v1/connections` lists each one with its `external_identity` (for example the email), and every invocation names a `connection_id`. Newsroom asks for the `rod@aip.engineer` mailbox by its connection, never "the Gmail" | contract §5–§6 |

## Gaps, and where each is closed

1. **One Google OAuth client per Google Workspace.**
   - A Google app with an **Internal** audience accepts only its own
     organisation's accounts. `dreamhuggers.com`'s app cannot connect
     `rod@aip.engineer`.
   - Making the app **External** instead would put the restricted Gmail scope
     under Google's verification. Its "Testing" mode expires refresh tokens after
     7 days, which is unusable for unattended collection.
   - **Design:** ZEOconnect is configured with a list of Google clients, one per
     Workspace (`dreamhuggers.com`, `aip.engineer`, …). Each is an Internal app in
     a Google project inside that Workspace's organisation.
   - Enrolment chooses the client from the account's domain, which the person
     states when starting, and checks the verified email's domain on return.
   - Today `google_workspace_client_ref` names one client; it becomes a map from
     domain to client reference.
   - **Needs, from the operator, once:** a Google project inside the
     `aip.engineer` organisation. The zeoconnect seat creates it with gcloud
     when signed in as an `aip.engineer` admin. Closed in **W1** (enrolment
     pages).
2. **The same external account connected twice.**
   - Nothing stops a second connection to an account already connected.
   - **Design:** enrolling `(account, provider, external_subject)` again
     **repairs the existing connection**, with new consent, scopes and
     resources, instead of creating a duplicate. A genuinely different external
     account always gets its own connection. Closed in **W1**.
3. **Telling connections apart.**
   - Two connections to one provider need a name a person recognises.
     `external_display` (the email or handle) is shown today.
   - **Design:** add an optional label the person sets ("Newsroom inbox"),
     never used for authorisation. Closed in **W1**.
4. **Instagram.**
   - There is no Instagram connector yet.
   - **Design:** each Instagram professional account is its own connection, even
     when one Meta login authorises both. The connection's external subject is
     the Instagram account id, not the Facebook user.
   - Scheduled after the Gmail path, as a new connector revision.

## What does not change

- **Signing in to ZEOconnect is separate from connecting accounts.** Rod signs in
  once, as `rod@dreamhuggers.com` (or with GitHub), and connects any number of
  accounts from there. Signing in never grants access to any account's data.
- **Authorisation stays per connection.** Stops, approvals, replays and custody
  are all keyed by connection, so two connections to one provider never share a
  credential, an approval or an outcome.
