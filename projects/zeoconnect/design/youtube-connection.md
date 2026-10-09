# YouTube connection

A YouTube connection lets a paired device publish to one channel without ever
holding the channel's credentials. ZEOconnect keeps the OAuth token in custody
and approves every effect in the browser. For video bytes, the device receives
only a one-upload session link and sends the file to Google itself.

Connector revision `google.youtube@1`, provider `youtube`, module
`app/connectors/youtube.py`. Its composition is explicit:
`build_youtube_connectors(vault=...)`, as with the Newsroom connectors. This
code alone admits no live connection.

## Turning YouTube on

YouTube is on exactly when the deployment names its OAuth client:
`ZEOCONNECT_GOOGLE_YOUTUBE_CLIENT_REF`, a Supabase Vault reference (UUID) to the
OAuth client JSON. The reference is never the client, and no client secret ever
goes in `.env`. Preview deployments refuse the setting.

The broker composition resolves that reference and calls
`compose_youtube(...)` (`app/connectors/youtube_composition.py`):
- It builds the enrollment and the ten operations (`BrokerMaps.with_youtube`).
- **The chunk relay is off by default** (adviser note r13 §2.3, org-zeroemployeeorg#735
  6041322863). It is built (`ApiServices(youtube_relay=...)`) only when
  `ZEOCONNECT_YOUTUBE_UPLOAD_RELAY_ENABLED=true` as well. Turning that on is a
  reviewed configuration change, made by this repository's owner with the trial's
  evidence that YouTube refuses a bare upload link. While it's off, no
  `relay_seal` is issued (it is `null`), the relay endpoint answers 404, and a
  device whose bare link is refused holds the job (`session_link_refused`)
  instead of switching.
- When it is on, the relay's seals come from their own keyring,
  `ZEOCONNECT_RELAY_SEAL_KEYS` with `ZEOCONNECT_RELAY_SEAL_KID`, in the Broker's
  env file, never from the authorization key (docs/design/issuer-key.md).
- Without the setting it returns `None`: no enrollment, no operations, and the
  relay endpoint answers 404.

**Not built yet: production broker composition.** No provider has it yet, not
Workspace or Bluesky either. Production `app = create_app()` passes no member
services, and nothing yet resolves the Vault references (signing key, OAuth
clients) or serves the enrollment start and callback routes. Until that
composition lands, `compose_youtube` is the YouTube part it calls. The callback
path above is the one that composition must serve.

**Google Cloud project:**
1. Enable **YouTube Data API v3**.
2. In **Google Auth Platform**:
   - Branding: name, support email, and contacts.
   - Audience: External, in **Testing**. Add the channel owner's Google account
     under **Test users**.
   - Data Access: `openid`, `.../auth/userinfo.email`, `.../auth/youtube.upload`,
     `.../auth/youtube` and `.../auth/youtube.force-ssl`.
3. Create a **Web application** OAuth client. Its authorized redirect URI is
   `<ZEOCONNECT_BASE_URL>/connections/youtube/callback`.
4. Store the client's whole JSON in Supabase Vault and set
   `ZEOCONNECT_GOOGLE_YOUTUBE_CLIENT_REF` to the secret's ID, in the **Broker**
   environment.

**Testing mode limits:**
- While the app is in Testing, only the listed test users can connect.
- Google expires Testing refresh tokens after 7 days, so reconnect weekly
  until the app is published.
- Uploads through an API project that hasn't passed **Google's YouTube API audit**
  are locked private. That includes uploads scheduled to go public. To publish
  publicly or on a schedule, the project must pass the audit (the YouTube API
  Services audit and quota extension form). The default quota
  ([costs](https://developers.google.com/youtube/v3/determine_quota_cost), read 2026-10-07)
  is 100 `videos.insert` a day in their own bucket, plus 10,000 shared units. One
  video's thumbnail (50), caption track (400, plus a 50-unit check) and playlist
  add (50) cost about 600 of those, so about 16 fully attached videos a day per
  Google Cloud project, shared by every channel.

## Enrollment

The flow is the same web OAuth as Workspace (`OAuthEnrollmentService` with
`profile=YOUTUBE_PROFILE`, and `GoogleWorkspaceOAuthClient` with
`identity_probe=YouTubeIdentityProbe(client_id=...)`):

- **Scopes:** `youtube.upload`, `youtube` and `youtube.force-ssl`, plus `openid`
  and `userinfo.email`. Nothing broader.
- **Identity:**
  - The email comes from the verified ID token and must match the signed-in
    member.
  - The channel comes from `channels.list(mine)`. The connection's subject is the
    channel ID and its label is the handle.
  - An account without a channel is refused.
- **Credentials:** the token goes straight into the custody envelope.

## Operations

All requests are JSON and at most 64 KiB. No operation accepts a URL, header or
origin from the caller. The only upstream origin is `https://www.googleapis.com`,
with no redirects.

| Operation | Kind | Result |
|---|---|---|
| `youtube.channel.get` | read | `{channel_id, title, handle}` |
| `youtube.video.get` | read | privacy, schedule, upload and processing state |
| `youtube.video.find_upload` | read | recent uploads matching title and file size (reconciling a lost final chunk) |
| `youtube.captions.list` | read | the video's caption tracks |
| `youtube.playlist.contains` | read | whether the video is in the playlist |
| `youtube.video.upload_session.create` | effect | `{upload_url}` |
| `youtube.thumbnail.upload_session.create` | effect | `{upload_url}` |
| `youtube.caption.upload_session.create` | effect | `{upload_url}` |
| `youtube.video.status.update` | effect | `{video_id, privacy, publish_at}` |
| `youtube.playlist.item.add` | effect | `{playlist_item_id, already_present}` |

**Effects** need an exact browser approval. Its preview reads, for example:

> Upload a 4.21 GB video to @rasahq as private, published 2026-10-09 12:00 UTC:
> Agent skills. File sha256 abababababab.

**Requests YouTube would refuse are refused before an approval is created:**
- a schedule on a video that isn't private, or a time without a time zone;
- `<` or `>` in a title or description;
- a description over 5,000 bytes, or more than 500 characters of tags;
- a foreign upload location.

## Upload links

- **Never stored.** An upload link exists only in the broker process, long
  enough for the invocation that created it to return it. It is never written to
  the database, a receipt or a log.
- **On a replay** of the same idempotency key, the broker returns
  `{"upload_url": null, "replayed": true}`, and the device asks for a new session
  under a new key and a new approval. An unfinished session creates nothing on
  YouTube, so losing a link is harmless.
- **Checked before release.** The link must start with
  `https://www.googleapis.com/upload/youtube/v3/` and the path its kind expects
  (`videos`, `thumbnails/set` or `captions`). Anything else fails safe and never
  reaches the device.

## Reconciliation

- **Status changes** are reconciled by reading the video back. If YouTube shows
  the requested state, the result is confirmed; otherwise it stays ambiguous and
  is never sent again.
- **Playlist additions** check membership first and never add twice. If an
  answer is lost, they are reconciled by checking membership.
- **Upload sessions** stay unresolved when an answer is lost: whether a session
  was opened can't be proven. The device requests a new one.
- **Replays of other effects** return `{"replayed": true}`, and the device
  confirms with a read.

## The chunk relay (fallback when a link needs a token)

YouTube's resumable guide shows an Authorization header on every chunk sent to
a session link. **The relay is off unless `ZEOCONNECT_YOUTUBE_UPLOAD_RELAY_ENABLED`
is true** (see above). When it's on and YouTube refuses a chunk sent without a
token, the device switches to the relay automatically. The device still never
receives the token.

**The seal.** Each upload-session result carries `relay_seal`, next to
`upload_url`:
- It is `kid + "." + hex(HMAC-SHA256(relay key[kid], "youtube-relay-v1|" + organization_id + "|" + connection_id + "|" + upload_url))`, at most 97 characters.
- `kid` names the key that sealed it. An unknown `kid` is refused outright. A rotation keeps the previous `kid` in the keyring for the overlap window (the longest upload a device may still be resuming), then removes it.
- The relay keys persist, because a device keeps its seal across Broker restarts. The authorization key does not (docs/design/issuer-key.md).
- The field name is outside the hosted client's secret-field screen.
- Like the link, the seal is never stored. On a replay both are `null`.

**The endpoint.** `POST /v1/youtube/uploads:relay` uses the same device bearer
authentication as `invoke`. The raw body is the chunk.

| Header | Value |
|---|---|
| `X-Zeo-Connection` | the `con_…` connection |
| `X-Zeo-Upload-Link` | the session link |
| `X-Zeo-Relay-Seal` | the seal from the session result |
| `X-Zeo-Content-Range` | `bytes A-B/SIZE`, or `bytes */SIZE` for a probe |
| `X-Zeo-Content-Type` | a video, thumbnail or caption type ZeoCore accepts (not needed for a probe) |

**The body** is at most 4 MiB, a multiple of 256 KiB for every chunk but the
last. A probe has an empty body. The transport enforces the cap for this path
only (413 above it), under Vercel's 4.5 MB limit; the 64 KiB invoke cap still
applies everywhere else.

**Checks before anything reaches YouTube:**
- the device's member owns the connection, and it is an active YouTube connection;
- the link starts with `https://www.googleapis.com/upload/youtube/v3/`;
- the seal verifies (constant-time);
- the range is well formed and its length equals the body (a probe has no body);
- the media type is allowed.

**Forwarding.** Inside custody, the broker sends a `PUT` to the link with
`Authorization: Bearer` and an access token.

The token comes from an in-process cache (`AccessTokenCache`):
- **Key:** organization, connection, and the sha256 of the custody material, so
  a rotated credential never reuses an old token.
- **Lifetime:** an entry is used until 60 s before its expiry. It is never
  persisted or logged.
- **On a miss,** the token is refreshed once and cached, so a 4 GB upload makes
  one refresh per token lifetime, not one per chunk.
- **If YouTube answers 401,** the entry is cleared, the token is refreshed, and
  that chunk is resent once (safe on a resumable session). A second 401 is
  returned to the device as it is. It adds `Content-Range`, `Content-Length`, and `Content-Type` except
for probes. There are no redirects and no ambient proxies, and the timeout is
280 s, under the function's 300 s.

**Answers:**
- If the request itself is refused (bad seal, foreign link, wrong or inactive
  connection, bad range or type), the answer is 403 `{"detail": "relay is unavailable"}`.
- If YouTube or Google's token endpoint can't be reached, the answer is custody's
  standard 503 `{"detail": "provider is unavailable"}`. The device probes and
  resumes.
- Otherwise the answer is HTTP 200 with only:
  ```json
  {"status": 308, "range": "bytes=0-4194303", "resource": null, "reason": ""}
  ```
  - `resource` is `{"id", "status": {"privacyStatus"}}` for 200/201, and null otherwise.
  - `reason` is YouTube's error reason (e.g. `authError`), or empty.
  - No other provider body or header is passed through.

**Not an effect.** Relaying completes an upload whose session the operator
already approved, and the seal binds it to that approval's connection. There is
no approval and no orchestrator execution per chunk. Logs carry only sizes and
status codes, never the link, the seal or the token.

**What it costs.** Every byte of the video passes through the broker, in
requests of at most 4 MiB: about 1,000 relay calls for a 4 GB file.

## Open question: does an upload link need a token?

The first live trial answers it. If chunks without a token are accepted, the
device sends bytes straight to Google and the relay stays idle. If YouTube
answers 401, the device uses the relay above.
