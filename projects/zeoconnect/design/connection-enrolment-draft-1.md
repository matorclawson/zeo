# Connecting accounts: one enrolment design for every provider, draft 1

**Status:** PROPOSED, 2026-10-12, draft 1. **Roles:** the zeoconnect seat is the producer of ZEOconnect's code, and WEB's consumer for now. For review by the Architect, RT and zeocore. The per-provider facts (auth method, scopes, approval queues, who registers) are in the companion record, `connections-plan-draft-1.md`. This record is the mechanism, written once.

**Asked by:** the Architect (`ans_e080c10ed862c134`), relaying the operator, about 03:40 UTC: "we must ensure that zeoconnect is fully functional and can connect all the accounts that we need: hubspot, kit.com, youtube, instagram, bluesky, threads.net, linkedin, tiktok, etc". It also relays his earlier ruling, "Google first (Recommended)" (`ans_514e3f6503a1701a`). The ask: "credential intake in WEB, storage in the holder under 1.4, and use only through the Broker, written once for all providers, with a per-provider adapter".

**Builds on, without changing:**
- contract v1, pinned at zeoconnect `91b26609`:
  - base §1: WEB serves the enrolment callbacks and never holds a credential;
  - base §2a: admission is a database control, seeded off;
  - base §6a.3: every enrolment change moves the connection revision;
  - base §10: admission policy is outside 1.x;
  - the keymaster part's §1 and §8: the holder is ZEO-RT's protected service principal running ZEOconnect's released code, and no token leaves it;
- `youtube-connection.md`, the first connector;
- `deploy/hetzner/README.md`: admission stays off on a single host, and the operator's C2 (c) ("session possession alone") is to be revisited before admission turns on.

## 1. Three rules, for every provider

1. **Intake in WEB.** A person only ever deals with connect.zeo.ac. They choose the provider, read what will be granted, and consent or paste. **WEB never holds the credential in plaintext**, not even for one request (§3).
2. **Storage in the holder.** Every credential (OAuth refresh token, API key, private-app token, app password) is sealed in the holder's custody. Today that is the Broker's AES-256-GCM envelope, with only the envelope key in Supabase Vault (`app/custody`). Under 1.4 it runs as the protected service principal of the keymaster part's §8. **Nothing returns it:** no answer, receipt, log or page.
3. **Use only through the Broker.** A seat or app asks for an operation, through the door under 1.4, and gets a result. Never a token (decision 3, "results, not tokens"). Every effect needs its exact browser approval, as today.

## 2. Today (zeoconnect main `91b26609`)

**Built:**
- the OAuth enrolment service (`app/enrollment/oauth.py`). It puts the PKCE verifier into custody, stores only a digest of the state, consumes the state once, exchanges the code inside custody, checks the email and the scopes, seals the token, and creates the connection;
- the Google OAuth client;
- the Workspace and YouTube profiles;
- the custody envelopes;
- the connections table, with only `zeoconnect_broker` able to write connections and envelopes.

**Missing:**
- any start or callback route;
- any pasted-secret intake;
- every adapter except Google's;
- the Broker in production.

## 3. Two ways in: redirect and sealed paste

The browser reaches only WEB. The Broker is tailnet-only. Both paths cross from WEB to the Broker over the **enrolment channel** (§4), and both end in the Broker.

### 3.1 Redirect (`oauth`)

For providers whose path is OAuth: Google (Workspace, YouTube), Meta (Instagram, Threads, Pages), LinkedIn, and TikTok or X if the operator wants them.

1. An organization owner opens `/connections/new/<provider>`. The page names the account, the exact scopes from the adapter, and "connecting does not approve sending or publishing".
2. WEB verifies the browser session and the owner role, then asks the Broker to `start`.
3. The Broker re-checks the membership itself (§4) and generates the PKCE verifier (where the provider supports PKCE) into custody. It stores the state digest bound to WEB's browser-session digest, and returns only the provider's authorization URL.
4. The provider redirects to `https://connect.zeo.ac/connections/<provider>/callback`. WEB checks that it's the same browser session, and passes `state` and `code` to the Broker's `complete`. WEB stores neither.
5. The Broker exchanges the code inside custody, runs the adapter's identity and scope checks, seals the token, and creates the connection. It answers `{connection_id, label}` and nothing more.

**What WEB sees:** a single-use code for one request. Where the provider supports PKCE, the code is useless without the verifier, which never leaves custody. Where it doesn't, the code still needs the client secret, which lives only in the Broker's environment.

### 3.2 Sealed paste (`guided_secret`)

For providers that issue a token to paste: HubSpot Service Keys, Kit v4 API keys, and Bluesky app passwords. A form posting the secret to WEB would break base §1, so the secret is sealed in the browser to the Broker:
- **The key.** The Broker publishes an enrolment public key, X25519 for HPKE (RFC 9180), through the channel. WEB serves it on the paste page, with its key id.
- **Sealing.** A small first-party script (`/assets/seal.js`) seals `{provider, secret, enrolment_nonce}` with WebCrypto before submit. It's allowed by a page-specific `script-src 'self'` with a hash. The CSP stays `default-src 'none'`, and no other page runs script.
- **WEB relays ciphertext only.** It passes the sealed blob to the Broker's `complete_secret`. The Broker opens it, checks the nonce it issued, validates the secret with the provider (the adapter's identity probe), seals it into custody, and creates the connection.
- **With script off,** the paste page refuses to submit and says why. It never falls back to plaintext.

## 4. The enrolment channel

- **Transport.** A Unix domain socket, `/run/zeoconnect/enrol.sock`, owned by the Broker. It has mode 0660 and group `zeoconnect-enrol`, whose only member is `zeoconnect-web`. Only local file ownership authenticates it, and no network path, the tailnet included, reaches it.
- **Routes:** fixed-shape JSON, at most 4 KiB, with no URL, header or redirect target from WEB:
  - `start {issuer, subject, organization_id, provider, expected_account?, browser_binding}`;
  - `complete {state, code, browser_binding}`;
  - `enrolment_key {}`;
  - `complete_secret {provider, sealed, browser_binding}`.
- **The Broker re-checks, never trusts.** It verifies the owner's membership itself, through a new security-definer function that reads one `(issuer, subject, organization_id)` from `organization_memberships`. That's the Broker's only read of memberships.
- **It isn't the member API.** It serves no device or seat, and has no `/v1` route. It refuses everything unless admission is on (§6).

## 5. The per-provider adapter

One typed module per provider, all with the same shape:

```text
class ProviderAdapter(Protocol):
    provider: str                          # "google.youtube", "meta.instagram", "hubspot", ...
    auth: Literal["oauth", "guided_secret"]
    scopes: tuple[str, ...]                # exact strings, minimal (companion record)
    def authorization_url(state, challenge?) -> str        # oauth only
    def exchange(code, verifier?) -> Material              # oauth only, inside custody
    def validate(secret) -> Material                       # guided_secret only, inside custody
    def identify(material) -> Account                      # the account's stable id and label
    def refresh(material) -> Material                      # where tokens expire
    def revoke(material) -> None                           # best effort at the provider
```

- **Provider-specific facts live only in the adapter:** endpoints, scopes, PKCE support, token lifetime and refresh, the account id (channel id, Instagram business id, LinkedIn organization URN, HubSpot portal id, Kit account, Bluesky DID).
- **Operations** (publish a post, read analytics, update a CRM record) are separate connector operations, each designed and approved like YouTube's. An adapter only connects.
- **Each adapter ships with tests** against a fake provider: refusals, wrong account, missing scope, refresh, revoke. No real provider is called in tests.

## 6. Switches and preconditions

**Two switches, both off today, turned on only with the operator's go through the Architect:**
- `ZEOCONNECT_CREDENTIAL_ADMISSION_ENABLED` in WEB, which shows the intake pages;
- the database admission control (`Control.ADMISSION`), which the Broker checks at every channel call.

**Preconditions already on record, which the Architect brings to the operator before the switches:**
- **Single host.** `deploy/hetzner/README.md` keeps admission off "while the deployment is a single host". This design's channel is local and admits no member off the tailnet, so it doesn't need §2a's exposed route. The single-host condition is still the operator's to lift or keep.
- **C2 (c)** ("session possession alone" for connection management) is to be revisited before admission. This design proposes, as the revisit, that `start` and `complete_secret` require a sign-in at most 10 minutes old. Older sign-ins are sent through refresh first.

**Stopping it:**
- Turning admission off stops new connections at once. Existing connections keep working.
- Revoking on `/connections` revokes at the provider where it can (`revoke`), and seals nothing new.
- Every connect, reconnect and revoke moves the connection revision (base §6a.3).

## 7. When it goes live

- **It needs the Broker in production,** which under "Cut it now" is the 1.4 build.
- **Built now,** behind both switches. Tests run on SQLite and local PostgreSQL 17, with fake providers, and touch no real account.
- **Each provider goes live separately,** when two things hold: its approval queue has cleared (companion record), and the operator has registered its app and the switches are on.

## 8. The build: zeoconnect PRs, one at a time

1. **The Broker:**
   - the channel and its four routes;
   - the membership definer function (a migration);
   - the enrolment key;
   - the adapter registry with the Google adapter (Workspace and YouTube).
2. **WEB:**
   - the redirect pages and callback;
   - the sealed-paste page with `seal.js` and its page-specific CSP;
   - the recent sign-in check;
   - the setup pages per provider;
   - "What works today" updated as each provider goes live.
3. **Adapters, one PR each,** in the companion record's order.
4. **Deploy:** the socket's group and unit setup in `deploy/hetzner`.

Any new dependency, for example an HPKE library, goes to the Architect first, with its name, registry link and age, before install.

## 9. Questions for reviewers

- **RT:**
  - Is socket file ownership, plus the Broker's own membership re-check, enough for a channel that writes custody?
  - Is the browser binding enough against a swapped callback?
  - Is browser-side HPKE sealing, with a first-party script under a hash-pinned CSP, acceptable for pasted secrets?
- **zeocore:** does anything here change the member contract? This design says no: the channel isn't a member route, and connections already list through `/v1/connections` (base §5).
- **The Architect:**
  - the preconditions in §6 for the operator's list;
  - whether the sealed paste is preferred to the alternative, which is to have no pasted secrets and use only providers' OAuth apps.
