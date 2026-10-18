**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE`

# DECISION: connecting Gmail is a web button, never Google Cloud steps for the operator (v1)

Supersedes the Google-client parts of OPERATOR-GMAIL-batch-1-v1-2026-10-18.md (step 4, the google_client_v2 check and run lines), the Google client section of OPERATOR-GMAIL-page-ops-final-v1-2026-10-18.txt, and every operator-facing step that sends him to console.cloud.google.com. The rest of DECISION-gmail-download-critical-path-v2 stands.

## The operator's ruling, 2026-10-18, verbatim

> "the connection should be via web, when I for example connect to a gmail client, I never have to go to console.cloud.google.com and go through any of the things that you describe, that is super complicated, user unfriendly and it means for example, that we will not be able to connect addresses that don't offer the cloud console, like regular gmail addresses or those where we are not admin. It should be that after clicking on zeocore the button to connect gmail, the google gmail dialogue appears showing us which permissions we are granting for which account, we click on accept and it connects. Btw, that list above was already proposed days ago and it was rejected and we had agreed in what i am describing here"

## What went wrong (Architect's own failure)

1. zeoconnect-ops reported "no Google OAuth client exists" (SOW 9, 2026-10-15) and drafted fresh Google Cloud developer steps for the operator. That missed the 2026-10-09 setup in projects/zeoconnect/operator/sign-in-apps.md: the Google Cloud project `zeoconnect-production` and its consent screen already exist, and the ZEOconnect sign-in client lives in the Supabase Auth config.
2. The draft locked the app to Audience Internal and ZEOCONNECT_GOOGLE_HOSTED_DOMAIN=aip.engineer. That shuts out plain @gmail.com addresses and accounts where we are not admin, the exact cases the operator names.
3. I relayed it to his page without checking it against his earlier agreement. Per check-own-records-before-reversing, I should have.

## The required shape

- On connect.zeo.ac, an owner clicks **Connect Gmail**. Google's own dialog opens, he picks the account, Google lists the permissions (read Gmail, see email address), he clicks **Allow**, and the connection is sealed in ZEOconnect.
- It works for **any** Google account: a Workspace member, a non-admin, a plain @gmail.com. There is no hosted-domain lock. The connection records the address from Google's verified ID token.
- The operator never visits console.cloud.google.com for a connection, and is never asked for a client ID, a secret, or a JSON file (keys-once, DECISION-zeoconnect-is-the-identity-gateway-v1).
- zeoconnect reuses the Google app registration that already exists (keys once). Look first at whether the Gmail grant can go through the existing sign-in route: Supabase Auth's Google provider with the extra gmail.readonly scope, access_type=offline and prompt=consent returns a provider refresh token at the callback that is already registered. That route needs no new client and no new redirect URI.

## Limits zeoconnect must check against Google's documentation and report, never guess

1. **Audience.** An Internal app lets in only accounts in the project's own Workspace. Letting other accounts in is one setting on Google's site, made by the project owner. Google offers no API for it. First establish whether the first address (rod@aip.engineer) is already inside that Workspace. If the setting has to change, the Architect puts that one setting on the operator's page, once ever, as the only Google-side act. It is never a per-account step.
2. **Restricted scope.** gmail.readonly is a restricted scope. For an External app that Google has not verified, users see Google's "unverified app" notice, and the app is capped at 100 users. Publishing status must be In production, because in Testing status refresh tokens expire after 7 days. Google's app verification matters only before people outside the org connect. It is a separate program and not on the critical path.
3. If the existing client needs the Gmail callback added as a redirect URI, that change is made in the same single owner visit as limit 1. Prefer the route that needs none.

## Owners

- **zeoconnect:** the design and the PR for the button. Use the existing registration, drop the hosted-domain requirement (an absent value means any account), and give code references for the route chosen.
- **zeoconnect-ops:** retire google_client_v2 and operator-google-cloud-steps.md. Re-cut env_google without HOSTED_DOMAIN, and only after zeoconnect's design.
- **zeofetch:** unchanged. It still calls read_page through its paired device.

## Addendum 12:45Z: zeoconnect's answer and my rulings

- **Route:** the Broker's own relay, already in main (web_oauth.py, oauth.py:625-641, google_connect.py:120-147), using the SAME sign-in client. The Supabase route is rejected: the Broker must refresh the token with the client secret, WEB must never hold a Google credential, and Supabase does not refresh provider tokens.
- **Any account:** ZEOCONNECT_GOOGLE_ANY_DOMAIN=true (config.py:113), with no code change. The council's explicit-flag design stays. HOSTED_DOMAIN is removed.
- **Env lines left:** OAUTH_CLIENT_FILE, OAUTH_ORGANIZATIONS=zeroemployeeorg, ANY_DOMAIN=true. The STEPREG ordering still applies.
- **Google side, once ever, the project owner:** Audience External, Publishing status In production, and https://connect.zeo.ac/connections/google/callback added to the existing sign-in client. zeoconnect drafts the text and I place it. It must never include copying or creating a secret.
- **Keys once:** zeoconnect-ops checks whether the Supabase Auth config can return the 10-09 client secret, read-only and never printed. If it can, env_google v5 writes the client file itself. If it cannot, the Architect decides the fallback.
- Status of the Updated header: ACTIVE.

## Addendum 12:55Z

- zeoconnect confirms that release d9b63b6 contains the relay and the any-domain flag.
- The Google visit text is accepted. It is one visit with three changes: Make external, Publish app, and the redirect added to the "ZEOconnect sign-in" client. The text is in msg-zeoconnect-20261018T124536Z-448175. It is NOT paged until zeoconnect proves that an External audience gives a stranger's Google sign-in on connect.zeo.ac no organisation, no /device approval, no connection and no Broker call.
- The secret relay is RULED as keys once. env_google v5 is one operator line run as his user. It reads the Supabase Auth config read-only and streams the client straight into the 0600 host file, never printed. If the secret is unreadable, it prints HOLD and writes nothing. The council reviews it as a secret relay. zeoconnect-ops was right to refuse to handle the token itself.
