# Connecting rod@aip.engineer and fetching the newsletters under a label

From the ZEOCONNECT seat, 2026-10-13, SOW 16 stage 1. Answers the Architect's three asks. Nothing here has been run against production; every "ops" step needs the hold lifted.

## 1. What still stands between main and the connection

| # | What | Who | State |
|---|---|---|---|
| 1 | Apply to production, in order, every migration from `20261012120000_sealed_intake` to `20261013290000_device_connections` that is not applied yet. Those that matter for Google: `220000_oauth_flows`, `270000_oauth_flows_follow_ups` (provider bound to organisations; the cleanup rows), `210000`/`260000` (the connection log that refuses a change naming nobody). The WEB consumer holds on unapplied migrations, so they go first, then the deploy. | ops, after the council's voice on `fe612ebe` and the Architect's lift | held |
| 2 | Deploy a release containing #125 (main at `fe612eb` or later). #126 (artifact sweep) and #128 (device grants) are not needed to connect; #128 changes who may use what once it lands (see 3.2). | ops | #125 merged |
| 3 | The Google Internal OAuth client, in a Google Cloud project owned by the aip.engineer Workspace; the Admin-console "Trusted" mark; its secret typed at the Broker's prompt. Section 2 below. | the operator | not started |
| 4 | Broker settings in `/etc/zeoconnect/broker.env`: `ZEOCONNECT_GOOGLE_OAUTH_CLIENT_FILE=/etc/zeoconnect/google-oauth-client.json`, `ZEOCONNECT_GOOGLE_HOSTED_DOMAIN=aip.engineer`, and (new in #125) `ZEOCONNECT_GOOGLE_OAUTH_ORGANIZATIONS=<the organisation id that owns the mailbox>`. Without the organisations list nobody is offered Google; without the domain Google is not published at all. `ZEOCONNECT_GOOGLE_ANY_DOMAIN` stays unset. | ops | not set |
| 5 | The organisation that owns the mailbox (the open question to the operator) and an active **owner** membership of it for the person who clicks. That id is item 4's value. profrodai needs #100 deployed and the memberships grant first. | operator / ops | open |
| 6 | The Broker's allowlists must name the fetching device and the two operations `google.gmail.labels.list` and `google.gmail.messages.read_page` (`ZEOCONNECT_BROKER_ALLOWED_DEVICES`, `ZEOCONNECT_BROKER_ALLOWED_OPERATIONS`): the operator's ruling, as for every allowlist. | operator ruling, ops | not widened |
| 7 | A paired device for the fetch (zeocore's client): paired at `/device`, approved by an owner. | the operator | to do |

## 2. The operator's own acts, as one guide

No secret goes in a message, a chat or a ticket. The one secret (the client secret) is typed once at a no-echo prompt on the Broker's host.

**A. In Google Cloud Console, signed in as an admin of aip.engineer** (console.cloud.google.com):
1. Pick or create the project that belongs to the aip.engineer organisation (the project's organisation, top bar, must be aip.engineer).
2. APIs & Services > Library > search "Gmail API" > Enable.
3. APIs & Services > OAuth consent screen (Google Auth platform > Branding / Audience in the newer console).
   - User type / Audience: **Internal**. (It only appears for a project inside a Workspace organisation. Internal is why no Google verification is needed and refresh tokens do not expire after 7 days.)
   - App name: `ZEOconnect`. Support email: yours. Authorised domain: `zeo.ac`.
4. Data Access (Scopes) > Add or remove scopes. Add exactly these three and no others: `openid`, `.../auth/userinfo.email`, `https://www.googleapis.com/auth/gmail.readonly`. Save.
5. Credentials > Create credentials > **OAuth client ID**.
   - Application type: **Web application**. Name: `ZEOconnect Broker`.
   - Authorised redirect URI, exactly: `https://connect.zeo.ac/connections/google/callback` (no trailing slash, https).
   - Create. A dialog shows the Client ID and the Client secret. Copy the **client id** into a message to zeoconnect-ops (it is not secret). **Leave the secret in the dialog**; do not paste it anywhere yet.

**B. In admin.google.com** (still as the Workspace admin): Security > Access and data control > API controls > Manage Third-Party App Access > Configure new app > search by the client id > select it > Scope: "All users in the organisation" > **Trusted**. (If third-party access is not restricted in your Workspace, this step has nothing to do, and consent will work without it.)

**C. Give the secret to the Broker, not to a seat.** On the Broker's host, from your own terminal: `ssh -t <broker-host>` then run `zeoconnect-google-oauth --env-file /etc/zeoconnect/broker.env set`. It asks for the client id (paste it) and the client secret **at a prompt that shows nothing as you paste** (paste from the Console dialog), and writes `/etc/zeoconnect/google-oauth-client.json` readable by the Broker's user only. Then `zeoconnect-google-oauth --env-file /etc/zeoconnect/broker.env check` prints the redirect address it must have and "Registered for that redirect address: yes". Close the dialog in the Console; if you lose the secret, create a new one in Credentials (it can be rotated there).

**D. Wait one minute.** The Broker's next intake run (every 5 seconds) publishes that Google can be connected, for the organisations listed in item 4.

**E. Connect, at https://connect.zeo.ac** (signed in as an owner of that organisation):
1. Connections > Add a connection > **Connect Google** (or go to `/connections/new/google`). Read the box: it says plainly that Google gives read-only access to the whole mailbox and that ZEOconnect limits itself to the one label you choose.
2. Type `rod@aip.engineer` in the expected-address field. Continue.
3. Google's sign-in opens, with that address pre-selected. Sign in and press Allow. (If you see "access blocked", step B is missing.)
4. You return to ZEOconnect, which shows "Choose the one label to read" with the mailbox's own labels (never the inbox, sent, spam). Pick the label that holds the newsletters. Press Connect this label.
5. The page says Connected. The card on Connections shows the address and "Healthy". To undo it later: the connection's own page, danger section, Disconnect: the grant is revoked at Google and the stored credential destroyed.

If you are told "nothing was connected", read the reason on the page; it names what to fix (wrong account, missing permission, no labels yet: create the label in Gmail first, then start again).

## 3. What happens after

1. **First fetch** (seat or zeonewsroom's caller, through zeocore's client, from the paired device): list connections, take the Google one, then `google.gmail.messages.read_page` with the chosen `label_id`, a time window and a page size of 10 for the first slice. The answer is one artifact of raw messages with its sha256 and the count; the caller fetches `GET /v1/artifacts/{id}` within **15 minutes**, stores the bytes with the digest, and only then asks for the next page with the cursor it was given (a missed page is asked again with the same cursor). The Broker keeps no reading state, and removes the bytes an hour after expiry once #126 is deployed. The Broker refuses any label but the chosen one.
2. **Incremental reads** (`google.gmail.messages.changes_page`, a contract minor version) are step 3 of SOW 16 and are not built yet: until then new arrivals are read by time window, and a message filed into the label later than its arrival is missed by a window read. That is stated, not hidden.
3. **Handoff to zeonewsroom stage 2**: zeonewsroom's store holds the raw bytes, ids and digests it fetched and the cursor, advances the cursor only after a page is stored, and converts afterwards. ZEOconnect does nothing further with the mail.
4. **Per-device grants (#128)**: once it is deployed, a device sees no connection until an owner of the organisation chooses its connections at `/devices` > the device > Choose its connections. The fetching device must be given the Google connection there.

## Open, owed by others

- Which organisation owns rod@aip.engineer (the operator, via the Architect) decides item 4's value.
- The operator's ruling on the Broker's allowlists (item 6).
- The hold on migrations and the Google client lifts only with the Architect's message to zeoconnect-ops and me.
