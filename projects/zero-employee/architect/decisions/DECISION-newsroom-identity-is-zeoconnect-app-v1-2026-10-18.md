**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE`

# Decision: the newsletter's identity is its ZEOconnect app token, not a dedicated macOS user (v1)

**Decided by:** the operator, 2026-10-18 about 02:30 BST: "i don't understand why we need a dedicated user for the newsletter ... that's why we have zeoconnect, we don't need to reinvent the wheel, we have tokens for apps and that's what gives the identity".
**Supersedes:** the 10-15 plan that the newsletter runs as its own service user _zs-newsroom (the "three attended acts", the first being the account packet), and newsletter link 5 as it stood on the operator's page (step N1).

## What is decided
1. **Identity = a ZEOconnect app.** The newsroom is registered as an app in ZEOconnect, in the rasahq organisation, with an app token whose grant is ONLY creating a draft in Rasa's HubSpot. HubSpot's tokens never leave the Broker.
2. **Safety comes from ZEOconnect, not the OS user:**
   - a narrow grant: create a draft, never send, never touch contacts or lists;
   - every write approved by an owner (the per-write approval of zeoconnect #150), with an invocation record per call (#156);
   - the app token can be revoked in the web, and scopes_unknown must be resolved before use.

   A stolen app token can at most queue a draft for the operator's approval.
3. **The app token is stored** in rodbot's macOS Keychain, or in a file with mode 600 under the seat's config, read at run time and never printed. It is not stored in a repo.
4. **Dropped:** the _zs-newsroom account packet (v3 and the planned v4), its resume mode, and the newsroom service bootstrap as a separate OS user. zeonewsroom's caller runs under the ordinary seat runtime.
5. **Left as is:** the half-created group record /Groups/_zs-newsroom (macOS defaults only: no PrimaryGroupID, no members, no user). It is harmless and is removed later by a small reviewed packet; it is not urgent and no hand cleanup is done.
6. **Still useful, not on the newsletter path:** the _zs-* ssh DenyUsers packet, for the existing service accounts (zeocouncil, zeomerger, zeorecorder, zeo-gateway, zeo-runtime).

## Owners
- **zeoconnect:** register the newsroom app in rasahq with the draft-only grant (after the Rasa move and the production deploy steps).
- **zeonewsroom:** the caller uses the app token. zeo-rt's group id (K1 GID) and the registration release for _zs-newsroom are no longer needed; zeonewsroom says what it still needs.
- **zeo-rt:** stop the account packet; the cleanup of the defaults-only group comes later.
