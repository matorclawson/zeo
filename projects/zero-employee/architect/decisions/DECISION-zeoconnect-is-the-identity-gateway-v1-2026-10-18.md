**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` (direction; not urgent)

# Decision: ZEOconnect is the security gateway: every app connects through it and gets its tokens from it (v1)

**Decided by:** the operator, 2026-10-18 about 02:40 BST: "all our apps must connect and get tokens from zeoconnect, that's how we identify and guarantee identity, at the moment, it is not urgent, but at some point, we will have to see how zeomerger and the council are also plugged into zeoconnect, as zeoconnect should serve as the security gateway into the zeo and hold the credentials and access".

## The principle
1. **Every org app gets its identity from ZEOconnect.** That covers the newsroom, the seats' tools, zeomerger, the council and future services: a registered app with a scoped token, an owner-approved grant and a record per call. No app holds a third-party credential itself.
2. **ZEOconnect holds the credentials and the access:** third-party tokens (HubSpot, Google, Revolut and the rest) stay in the Broker; apps act through admitted operations.
3. **Identity is the app token, not the OS user or a hand-placed key file.** OS-level isolation (service users, file modes) can remain defence in depth, but it is not the identity.

## Now and later
- **Now:** the newsroom is the first app on this model (DECISION-newsroom-identity-is-zeoconnect-app-v1-2026-10-18). New apps start on it.
- **Later (not urgent):** a design for plugging zeomerger and the council into ZEOconnect. Today they hold their own GitHub App keys in role-account files under /private/var/db. That design must keep merging and review available if ZEOconnect is down (pinned local fallbacks, as for the repo register), and it goes through the council.
- **Owners:** zeoconnect (with zeoconnect-tools) for the design when its turn comes; the council reviews it; zeo-ledger (zeomerger's maintainer) and the council each for their own wiring.

## Addendum, 2026-10-18 about 03:20 BST: keys ONCE, in ZEOconnect, NOW (no longer "not urgent" for keys)
**The operator:** "i am so tired of sharing all those api keys everywhere, we already has provided them, those keys belong in zeoconnect once and for all, remember, all our apps must plug and request from zeoconnect if they need an access".
1. **No seat ever asks the operator for a key, licence or token again.** Not on his page, not in mail, not in chat. An ask like that is refused at the source.
2. **Keys he already provided move into ZEOconnect once,** from where they sit today (named files, the Keychain, ops' vault), through an owner-approved import that he confirms with ONE click, never a re-paste. zeoconnect-ops inventories every key on record with its location (never its value) and imports them.
3. **Apps request access from ZEOconnect:** a registered app, a scoped grant, and the Broker making the call or issuing a short-lived token. No app reads a key file once ZEOconnect has that key.
4. **Where ZEOconnect lacks the provider** (for example OpenAI, or the Rasa licence), zeoconnect adds it as a provider kind. Until it lands, the key stays where it already is; nobody asks him again.
