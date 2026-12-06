# ZEOconnect named-application instance preparation

SOW: zeoapp#294. Architect ruling `ans_13917cf71f57a687` selects the
0.2 named-application flow and permits source/test-double development now.
This preparation does not admit ZeoApp to a live Broker or complete the
operator's requested authenticated handshake.

An owner creates the application named `zeoapp` (display ZeoApp), chooses its
connections, and renews/revokes its grants in ZEOconnect's WEB `/applications`.
Those are owner browser acts, not native Broker API calls. The App pairs as
an instance; the owner chooses the application during WEB `/device` approval.
The native token request cannot choose an application or organization.

## Implementation input, not an adopted contract

Connect owner `ans_01273f0eeeff3061` explicitly reports that an adopted public
application/grant contract and fixture pin do not yet exist. The existing
Broker contract1.4.1 is not such a contract. The following immutable merged
source at `rodriveracom/zeoconnect@eb397eeb2a01c8dbc89c76e809263a74e76f7bc5`
was independently downloaded and Git-blob/hash verified:

| Path | Git blob | SHA256 |
| --- | --- | --- |
| app/api/application.py | 8aa72804a7b2c08d6d2ea00cc5baaba75b777eca | 029beca849c1243ecd19a859044e2d897ca3f5b998239068b29b7d6e8f1f715d |
| app/identity/devices.py | 55e158ba9b28ce8ab124be32ed66934fa716febb | 987555b2d283bcff72e9c197171370e5b9b461f91b4cceb82226842a28fb124d |
| app/identity/device_connections.py | 91ebb49f1c03bec079fbcdc4acd1df80509d42e4 | 0475e18e48da0f8b14d182c7bae22b669d2b057b5a36f53787a83d62ba98c352 |

Synthetic URLProtocol replies in `OperatorConnectTests.swift` are derived
App regression inputs. They are not Connect golden fixtures, protocol
adoption, deployed behavior or authenticated production evidence.

## Prepared flow

Services now hosts a native Shared accounts component. Its default production
composition has no client or custody adapter, so it displays setup unavailable
and makes zero authenticated requests. There is no environment-variable,
configuration-file or CLI-session shortcut to enable it.

An explicitly injected recording client/custody can exercise:

1. Begin instance pairing (`POST /v1/device/authorizations`, device_name ZeoApp).
2. Show the short-lived code and only the validated owner HTTPS `/device` link.
   The App opens no browser automatically. No background token polling runs.
3. Check approval manually, respecting the server interval and expiry.
   `POST /v1/device/token` sends only the opaque device code;428 stays pending.
4. Persist accepted instance credentials through the App custody boundary before
   `GET /v1/connections`. The bearer goes only to the fixed Broker origin.
5. Present shared account metadata; an empty list is not an online/ready claim.
   A401 is distinct from403 `grant_expired`; the latter points to owner renewal,
   not re-pairing. No automatic token refresh, owner grant mutation, revoke,
   provider operation or Runtime/Architect authority is implemented or implied.

Offline/background/disappearance cancels the view task and invalidates late
model replies, clearing transient codes and displayed accounts. Replies are
bounded to96KiB, JSON and protocol header1; redirects, cookies, ambient OS
credentials, compressed bodies and authentication challenges are refused.
No connection metadata or token is written to SQLite, preferences or logs.

## Prepared App custody

Core co-design `ans_ccd2f814ff7d7994` agrees the App-owned native adapter, with
separate service/account/access group and no CLI session fallback. Core has no
native holder. `OperatorConnectKeychain` is uncomposed preparation: an admitted
signed operator-Mac composition must supply the independently approved team.
No signing profile, entitlement, build script or deployment was changed here.

The adapter checks a running Apple-anchored Developer ID Application signature
(the existing App release route, not Apple Development) against the exact team
and App identifier, the App application-identifier, a single App-specific
access group, and absence of debugging entitlement. Unsigned/ad-hoc/missing
entitlement contexts refuse before any Keychain operation. Writes use the
data-protection Keychain, nonsynchronizing, unlocked/this-device-only access,
and a noninteractive authentication context. Its service is
`org.zeroemployee.zeo.operator.zeoconnect-instance`, account
`zeoapp-instance-v1`; stored JSON declares schema `zeoapp-connect-instance/v1`.
The access group is
`<approved-team>.org.zeroemployee.zeo.operator.connect-instance`.

Tests inject identity and item-writer doubles only. They do not invoke real
signature inspection, `/usr/bin/security`, Keychain, provider or network calls.
System enforcement and persistence/relaunch remain NOT_RUN until the
separately admitted signed operator-Mac check. Credential rotation/recovery,
Keychain read/disconnect and production composition are subsequent work;
the save-only adapter is not a complete credential lifecycle.

Opaque credential wrappers redact descriptions and reflection; they are not
secure-memory allocators. Swift strings, request bodies and Keychain JSON form
plaintext copies in process memory, without a zeroization guarantee. No such
copy is intentionally written to files, environment, SQLite or diagnostics.
Pairing OTP/device-code and Keychain payload descriptions/mirrors are redacted.
The timestamp regression inputs include Python's zero-fraction and six-digit
microsecond `datetime.isoformat()` forms, including the grant-expiry refusal.

Apple's references for the prepared implementation:
[data-protection Keychain](https://developer.apple.com/documentation/security/ksecusedataprotectionkeychain),
[access groups](https://developer.apple.com/documentation/security/ksecattraccessgroup),
[code signing requirements](https://developer.apple.com/documentation/technotes/tn3127-inside-code-signing-requirements),
[signing-information keys](https://developer.apple.com/documentation/security/signing-information-dictionary-keys).

## Qualification and remaining receiving work

The existing `service-health-test` now includes pairing, pending/refusal,
credential-redaction, custody-before-read, manual interval, protocol/link,
Offline, and fake signing/group rejection cases. It remains part of the
unchanged full `make verify` gate. Native execution stays on ENG-UK as
zeobuild under ordinary shared admission, two workers and no windows.

Live use additionally requires the single held Connect go-live block, its
owner WEB checklist naming zeoapp, actual App/device admission, approved
operator-Mac custody/signing composition and a new bounded authenticated
read receipt. No source review or merged ancestor transfers those facts.
The broadcast studio is live and untouched.
