# Getting into ZEOconnect's control panel: your organisation membership

**For:** Rod (the operator). **Time:** about 2 minutes of yours. **Written:** 2026-10-12.

Signing in proves who you are. It doesn't yet give you any organisation. The control panel at connect.zeo.ac shows an organisation only when a membership record names your sign-in. That record is created once, with your sign-in ID.

## What you do (two steps)

1. **Sign in.** Open https://connect.zeo.ac/signin and click **Continue with Google** (use `rod@dreamhuggers.com`) or **Continue with GitHub**.
   - If you see "This sign-in could not start", the fix (zeoconnect PR #76) isn't deployed yet. Wait for Claude to say it is.
2. **Copy your account ID.** The page says "Your account has no active organization access" and shows **"Your account ID, to give to your administrator"**, a code like `1b9d6bcd-bbfd-4b2d-9b5d-ab8dfbbd4bed`. Copy it and send it to the Architect: "my ZEOconnect account ID is …".
   - It isn't a secret. It's the identifier Supabase gave your sign-in.
   - If you'll use both Google and GitHub, sign in with each and send both IDs. Each sign-in method is a separate identity.

That's all. ZEOconnect's seat then writes the membership and tells you when to reload the page.

## What ZEOconnect writes for you

One row in `organization_memberships` on the production database, written through the database's administration role (WEB itself can only read memberships):

| Field | Value |
|---|---|
| issuer | `https://tkidehqviltrkdyloeqi.supabase.co/auth/v1` |
| subject | your account ID |
| organization_id | `zeroemployeeorg` |
| organization_name | `Zero Employee Org` |
| account_id | `operator` |
| role | `owner` |
| status | `active`, with no expiry, at revision 1 |

The organisation's id and name and the account name are proposals: tell the Architect if you want different ones before it's written.

## What it grants

As **owner** of the organisation, in WEB at connect.zeo.ac, you can:
- see the organisation on your account page;
- approve a device pairing (a seat's or app's `zeo`) and approve an effect preview, once the Broker serves;
- manage connections and, under 1.3.0, budgets, once those are deployed.

## What it doesn't grant

- **No Broker access.** The Broker isn't running. Nothing reaches GitHub, Google or any provider through it, and no key is created.
- **No connection can be enrolled yet.** Credential admission is off in production (`ZEOCONNECT_CREDENTIAL_ADMISSION_ENABLED=false`).
- **Nothing for other people.** It names your sign-in only. Anyone else needs their own record.
- **No change to GitHub, Supabase or Cloudflare settings.** It's one database row.

## Undoing it

Revoke it by setting `status` to `revoked` in the same row. ZEOconnect's seat does this on request, and the panel shows no organisation from the next page load.
