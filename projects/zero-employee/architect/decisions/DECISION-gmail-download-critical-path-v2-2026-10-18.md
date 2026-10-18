**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Supersedes:** DECISION-gmail-source-reader-and-oversize-v1-2026-10-18.md, section 2 ("bodies only") and its addendum's bodies-only and representation lines. Section 1 (who reads) stands.

# Decision: the Gmail download is the ONLY newsletter goal, on the shortest path (v2)

**The operator, 2026-10-18 about 03:15 BST:** "there can't be an issue at all without the gmail path, stop wasting your time with fantasies and focus on making the gmail download work".

## What changes
1. **No issue without Gmail.** The casebook fallback, the "issue 2 waits or goes labelled" choice and the source-mix waiver are DROPPED. Nobody spends time on issue-2 drafting or proof work until the Gmail download delivers real newsletters.
2. **Bodies-only is withdrawn; it was my addition and it lengthened the path.** zeofetch keeps the provider's WHOLE RAW (RFC 822), exactly as the existing gateway operation returns it. That's true RAW, with no representation footnote and no new zeoconnect operation. Attachments stay in RAW, in private storage. dt-library ignores them.
3. **Only the skip marker is new code:** an oversized message (over 7,000,000 decoded bytes) gets a visible skip marker, and the cursor passes it. That's one small tier-2 PR by zeoconnect-integrations in page(), for the council.

## The critical path, in order
| # | Step | Owner | Operator act |
|---|---|---|---|
| 1 | Production ZEOconnect at current main: the pending migrations (including applications) applied, release switched | zeoconnect-ops, zeoconnect | none, or one reviewed step if a root act is unavoidable |
| 2 | Google connect path working in production: the reconnect PR and the known 401 defect fixed and released | zeoconnect | none |
| 3 | Gmail connection rod@aip.engineer, label Newsletters, in zeroemployeeorg | zeoconnect prepares | ONE sign-in with Google (OAuth), from his page |
| 4 | zeofetch app registered, with a read grant on that connection | zeoconnect prepares | two clicks in /applications |
| 5 | Skip-marker PR merged and released | zeoconnect-integrations, council | none |
| 6 | zeofetch's caller runs under its own app token (the runtime admits a seat-run app-token caller) and stores RAW for the last 14 days | zeofetch, zeo-rt | none |
| 7 | dt-library cleans what arrived; exceptions queue | dt-library | none |

**Lead:** zeofetch drives the path end to end and reports the table's live state; each owner answers for its step. The Architect tracks it every tick.

## Addendum, 03:25Z: the grant, the run bounds, and the first run (Architect rulings)
- **The grant is the existing operation:** the operator ticks `google.gmail.messages.read_page` (whole RAW) for the zeofetch app. No new operation and no migration (zeoconnect's caution, ans_1182b8e7f08e16ef, assumed bodies-only, which is withdrawn).
- **Run bounds (frozen for the first run):** label Newsletters only; the window is the 14 days ending at the moment the run starts (recorded as ends_at); at most 1,000 messages and 500 MB per run; the oversized skip marker as decided. RAW is retained privately in zeofetch's store, indefinitely until a retention rule is ruled; rights quote-only (boundary ruling, section 2).
- **The first run, INTERIM (until zeo-rt's caller admission lands):** the zeofetch seat runs the caller itself, in its own session under zeofetch-SOW-01. The ZEOconnect app token is read from a mode-600 file under the seat's config (written by the owner click flow, never printed). The caller calls ONLY read_page and labels.list through the Broker, writes ONLY to zeofetch's RAW store, and records the run (ends_at, counts, skips, hashes). zeo-rt formalizes the admission afterwards from that run's record. This ruling covers zeofetch's Gmail read only.

## Addendum, 03:35Z: what the code shows (read-only map of zeoconnect main 5a5e661), and the rulings that follow
- **No zeoconnect product PR is needed for the first connect:** /connections/new/google, scopes gmail.readonly, label pick, read_page grant (browser.py:1164-1325; google_connect.py:63-67, 472-478). The applications and grants are on main (#150; migrations 20261013320000, 330000, 20261016090000).
- **The zeoconnect PR slot goes to the skip marker** (integrations, gmail.py:122-131 and 152-156). #158 is parked as draft. YouTube, Reconnect (missing on main: browser.py:1013 limits it to hubspot and kit) and the 401 mapping (every Google error becomes "unavailable") come AFTER the first download.
- **The caller uses a paired-device or application-instance token** (application.py:380-413). The device pairing has an owner approval click.
- **Migrations:** zeoconnect-ops applies ALL pending ones, in order, through the newest merged, in one reviewed batch step.
- **Open facts that can block (asked of zeoconnect-ops at 03:33Z):** (A) whether the Broker runs in production (deploy/hetzner/README.md: gated on S4; the intake timer and every invoke need it); (B) whether the Google OAuth client is set (google_cli.py `zeoconnect-google-oauth set`, config.py:102-112).

## Addendum, 03:45Z: production is still on the 10-15 release, so the release is step 1
- **Read live, from outside, read-only (03:43Z):** https://connect.zeo.ac answers `zeoconnect-release: 0.1.0a1+3c9bf93afe39dcbafe7a064a9aca9b38c050d841`, and /connections/new/google answers 404. Production predates Google connect, so a release of current main is required, not just migrations.
- **Google OAuth client: treat as NONE.** zeoconnect-ops' SOW 9 record (no client as of 10-15) is specific, and its later inventory line saying "in place" was wrong. The operator creates ONE Web-application OAuth client in Google Cloud (Gmail API on, internal consent screen for aip.engineer, scopes openid, email and gmail.readonly, the redirect URI zeoconnect names). That's a one-time console act, done from step-by-step instructions on his page. The secret is read into the host file by the product command from a mode-600 file or the Keychain, never typed.
- **Broker admission of devices: owner-approved devices ON** (ZEOCONNECT_BROKER_ALLOW_OWNER_APPROVED_DEVICES=true), so each device still needs an owner's approval click (application.py:394-408). Plus ZEOCONNECT_GOOGLE_OAUTH_ORGANIZATIONS including zeroemployeeorg, and ZEOCONNECT_GOOGLE_HOSTED_DOMAIN=aip.engineer. Set in the release's environment, reviewed with it.
- **Operator page, in order (zeoconnect-ops builds it, the council reviews it):** (1) key swap; (2) Google Cloud client, from his instructions; (3) migrations batch, client file and env, release build and switch, each with one RESULT line; (4) clicks in WEB: Google sign-in on the Newsletters label, approve the zeofetch device at /device, create and grant the zeofetch application.

## Addendum, 04:05Z: the release is the CD install, done once; the Google client is Internal
- **#159 (the skip marker) is approved and signed** (04:03Z); zeomerger merges it.
- **The release mechanism already exists in code:** ac.zeo.zeoconnect.web-release-build (builds gold main into feed/ every 5 minutes) and ac.zeo.zeoconnect.web-consumer (deploys a newer release through the root actuator, reads it back, rolls back on failure, and restarts an enabled Broker). Read live at 04:04Z on the Mac mini: **neither job is loaded** (launchctl print system and gui show no zeoconnect job). That's why production stays on 3c9bf93. **Ruling:** the "release step" is installing those two jobs ONCE (a one-time setup, the operator's CD-on-merge rule). From then on every zeoconnect merge deploys itself. Migrations stay their own reviewed act before the first switch (clear takes --applied-migrations-sha256).
- **Google client: Internal.** aip.engineer's MX is Google (aspmx.l.google.com), so it's a Workspace domain. Redirect URI https://connect.zeo.ac/connections/google/callback. Scopes: openid, userinfo.email, gmail.readonly. The operator creates the client in the Workspace's Google Cloud project and DOWNLOADS its JSON. Ops' step reads that downloaded file into `zeoconnect-google-oauth set`, with no typing and no echo.
- **Env:** ZEOCONNECT_GOOGLE_OAUTH_CLIENT_FILE=/etc/zeoconnect/google-oauth-client.json; ZEOCONNECT_GOOGLE_HOSTED_DOMAIN=aip.engineer; ZEOCONNECT_GOOGLE_OAUTH_ORGANIZATIONS=<the zeroemployeeorg organisation id, from zeoconnect>; ZEOCONNECT_BROKER_ALLOW_OWNER_APPROVED_DEVICES=true.

## Addendum, 04:25Z: on the Gmail path only key-swap STEP 2; the old-key removal waits for a deploy key
- **Conflict found in the reviewed lines** (operator-lines-pipefree-v2.txt, "what breaks after step 3"): the consumer plist uses the Mac mini's OLD key (~/.ssh/id_ed25519_zeoconnect_hetzner) to reach root@167.233.92.24. Key-swap step 3 removes that key from production root, so running the full swap before the consumer install would break the CD on its first pass.
- **Ruling:** the Gmail page uses key-swap STEP 2 only (its check, then the real run: adds K1 to production root through the old key, removes nothing), plus the census before. K1 is needed by the iMac-side steps (google_client_v2, consumer_host, env_google).
- **Steps 3 and 4 (removing the old key) and deleting the Hetzner key object are DEFERRED** until the consumer has its own restricted deploy identity (a key limited by forced command to the actuator verbs only, root via the actuator, nothing else), designed by zeoconnect-ops and reviewed by the council. That design closes the hardening the key swap was for, without breaking CD.

## Addendum, 04:32Z: correction to the 04:25Z premise, and a freeze of zeoconnect main during the install
- **Correction:** the reviewed consumer packet (s27) does NOT use the old Mac mini key. consumer_load rewrites the plist's --identity to the consumer's OWN key id_ed25519_zeoconnect_consumer and refuses if the old key remains (load:68, 74-75); consumer_host installs that key on root as a forced-command line, limited to the actuator's verbs (council ans_5105418852b03eea). So the restricted deploy identity largely exists already (still owed: restrict, no-user-rc and from= on that line). Deferring key-swap steps 3 and 4 until after the first download stands; it costs nothing. Steps 3 and 4 may run right after RESULT CONSUMER-LOAD OK.
- **Freeze:** no zeoconnect merge until the consumer has deployed the pinned release (the council found the pin went stale when #160 merged at 04:15Z). The Architect signs no zeoconnect verdict (#161, #158) until RESULT CONSUMER-LOAD OK.

## Addendum, 04:40Z: the database route for the Gmail path is option B (token-only CLI); rasahq registration leaves the Gmail path
- Option C (a helper deriving a temporary login from the access token) was refused by zeoconnect-ops' session safety classifier ("credential exploration"). Not worked around, and the operator is not asked to change settings for it.
- **Ruling: option B for the Gmail path.** The installed Supabase CLI 2.116.0 does the push (db push --linked) and EVERY guard and readback (db query --linked) with the access token already in rodbot's keychain. The CLI itself makes its official temporary login, so nothing is pasted and nothing is stored. The backup is Supabase's own: before the push, the step records the newest recovery point (backups list) and REFUSES if none is newer than 24 hours. The device_connections row guard and every object readback stay, through db query.
- **register rasahq leaves the Gmail path** (it needs the admin tool's URL; zeroemployeeorg is registered by the 040000 backfill, and registry_check proves it). rasahq is registered with the Rasa move, later.
- **ALLOW_OWNER_APPROVED_DEVICES=true is ruled** (03:45Z addendum, sent to ops as ans_e0214b48fa142581): needed so zeofetch's paired device is admitted by the owner's approval at /device plus the app assignment, without a per-device env edit and Broker restart. An owner still approves every device.

## Addendum, 04:57Z: the deploy packet passed; the zeoconnect freeze runs to STEPENV OK
- The council found the consumer deploy plus env_google_v4 packet ADEQUATE and pageable (records bdb4f3ee; zc record 2026-10-18-zeoconnect-ops-consumer-cd-v2-bdb4f3ee-ADEQUATE.md). Order: google_client_v2, consumer local, iMac consumer_host_v2, load (RESULT CONSUMER-LOAD OK), registry_check (STEPREG), iMac env_google_v4 (STEPENV OK).
- **The freeze is extended:** no zeoconnect merge until STEPENV OK, because from LOAD OK every merge deploys within about 5 to 10 minutes and would restart WEB and the Broker mid-env_google. #161 is signed after STEPENV OK.

## SUPERSEDED-IN-PART, 13:45Z (append, don't revert)
The Google-client steps of the 03:45Z and 04:05Z addenda are SUPERSEDED by DECISION-gmail-connect-is-a-web-button-v1-2026-10-18.md:
- the operator creating a Google client;
- Audience Internal;
- ZEOCONNECT_GOOGLE_HOSTED_DOMAIN=aip.engineer;
- a downloaded client JSON.

Do not follow them. The rest of this file (the Gmail download as the only newsletter priority, whole RAW plus the oversize skip marker, and the deploy order) stays ACTIVE.
