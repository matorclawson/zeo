# The issuer key's home

**Basis:** #722 external adviser note 11 Q1
([6073620384](https://github.com/rodriveracom/org-zeroemployeeorg/issues/722#issuecomment-6073620384)).
The adviser agreed that the key belongs in a `0400` env file, not the database's
Vault: in the Vault, a database compromise would gain the power to **mint**
authorizations, not only to read credentials. The adviser asked a prior question
first: does the key need to persist across a restart at all? This page answers
it from the redemption path.

## The answer: there are two keys, and only one persists

The Broker used one HMAC key for two jobs. They have different lifetimes, so
they are now split.

| Key | Signs | Must it outlive the process? | Home |
|---|---|---|---|
| **Authorization key** | zeocore's `EffectAuthorization` | **No** | process memory only: `HmacAuthorizationIssuer.ephemeral()` |
| **Relay seal keys** | the YouTube upload relay's `relay_seal` | **Yes, while the relay is on** (off by default) | the Broker's `0400` env file: `ZEOCONNECT_RELAY_SEAL_KEYS`, `ZEOCONNECT_RELAY_SEAL_KID` |

### Why the authorization key needs no storage

An authorization never leaves the call that issues it:

- `MemberBroker._observe` issues it (`app/broker/member.py:524`) and hands it
  straight to zeocore's `ObservationOrchestrator.observe`
  (`app/broker/member.py:534`), which verifies it in the same call.
- `MemberBroker._effect` does the same: it issues
  (`app/broker/member.py:634`), then `EffectOrchestrator.execute` verifies
  (`app/broker/member.py:645`).
- It expires five minutes after issue (`app/broker/member.py:276`). The store
  keeps only its digest (`authorization_digest`) and nonce, never the token.
- **A browser approval is not a token.** It is an `ApprovalRecord` row
  (`app/broker/member.py:76`), redeemed by a later call that mints a **fresh**
  authorization. An approval made before a restart is still redeemable after
  it, without the old key.

So a key generated at startup is enough. Nothing is written to disk, nothing
needs rotating, and a host snapshot holds nothing that can mint an
authorization. A restart invalidates only the authorizations of calls that were
in flight at that moment, and those calls fail with the process anyway.

The production setting `authorization_signing_ref` named a Vault reference for
this key. Once the composition root (S4 step 2) composes
`HmacAuthorizationIssuer.ephemeral()`, nothing reads that setting, and it is to
be removed in that change.

### Why the relay seal keys must persist

`relay_seal` is returned to the device with a YouTube upload session
(`app/connectors/youtube.py:694`). The device stores it for the whole resumable
upload, which can run for hours, and presents it with every chunk
(`X-Zeo-Relay-Seal`). A Broker restart in the middle of an upload must not
strand the job, so the key that verifies the seal has to survive the restart.
Before this change the seal key was derived from the authorization key, which
forced that key to persist too. Separating them is what lets the authorization
key become ephemeral.

## The four conditions, as built

1. **The `kid` travels in the token, and an unknown `kid` is refused
   outright.**
   - A seal is `"<kid>.<hex>"` (`RelaySealer`, `app/connectors/youtube.py`).
   - `verify` looks up the named key only: no fallback to other keys, no fetch.
   - Rotation: add the new key, make it current, and keep the previous `kid` in
     the keyring for the overlap window (the longest upload a device may still be
     resuming). Then remove the previous key.
   - The authorization key needs no `kid`, because it never outlives the process
     that verifies it.
2. **Two hosts.**
   - **Authorizations:** each host's authorizations are verified by that host,
     inside the same call, so a second host needs nothing.
   - **Relay seals:** a seal made on host A must verify on host B. This is
     solved by **the same keyring in both hosts' env files**, an operational step
     with the same security posture as one host. If the hosts ever need to stop
     sharing a secret, the upgrade is asymmetric: the issuing host signs and both
     verify. The `kid` already in the seal is what makes that switch possible
     without stranding old seals.
3. **Host snapshots carry secrets.** They already carried the database URLs.
   With the relay on, they also carry the relay seal keys. Restore quarantine
   treats a host image as secret-bearing, and restoring one onto an untrusted
   host means rotating the relay keys. The authorization key is in no snapshot.
4. **Never logged, never stored in the database, never returned in an error.**
   - The keys are `SecretStr` settings.
   - Settings refuse without echoing their input (`hide_input_in_errors`), and no
     message names a key's value.
   - `RelaySealer` and `HmacAuthorizationIssuer` have reprs that name kids only.
   - The keys are refused outside the Broker profile and in preview.
   - The seal itself, like the upload link, is never stored and is `null` on a
     replay.

## Configuration

```
# /etc/zeoconnect/broker.env (0400, owned by the Broker's user). Only while
# ZEOCONNECT_YOUTUBE_UPLOAD_RELAY_ENABLED=true.
ZEOCONNECT_RELAY_SEAL_KEYS=<kid>:<base64 of >=32 random bytes>[,<previous kid>:<base64>]
ZEOCONNECT_RELAY_SEAL_KID=<kid>
```

A `kid` matches `[a-z0-9-]{1,32}`. A relay that is on without a valid keyring
refuses to start.
