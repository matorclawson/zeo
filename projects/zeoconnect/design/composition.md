# The Broker's composition root

**Basis:** S4 step 2 in the order of #722 adviser note 10 Q4; scope from adviser
note 11 Q4 (#722 6073620384). **Code:** `app/composition.py`,
`app/broker_main.py`. **Tests:** `tests/test_composition.py`.

Draft 2's F1 was that the Broker's central objects were constructed only under
`tests/`. The process now composes them once, at start
(`uvicorn --factory app.broker_main:create_broker_app`), and the tests go
through that same entry.

## What is composed

| Part | Built from |
|---|---|
| Database | the Broker's own identity (`ZEOCONNECT_BROKER_DATABASE_URL`) for every repository |
| Devices | `DeviceService` over `SqlDeviceRepository`; `verification_url` = WEB origin + `/device` |
| Custody | `CredentialVault` over SQL envelopes; DEKs wrapped by `SupabaseVaultKeyWrapper` |
| §9 pre-check | `SqlStopCheck`, tenant-scoped |
| Authorization issuer | `HmacAuthorizationIssuer.ephemeral()`: a key per process, never stored (note 11 Q1) |
| Approvals, executions, artifacts | `SqlApprovalRepository`, `SqlBrokerExecutionStore`, `SqlArtifactStore` |
| Connectors | Gmail reads; Kit and HubSpot drafts and Kit observation (`build_newsroom_connectors`); Revolut Business reads (`revolut.business.accounts.list`, `revolut.business.transactions.read_page`); YouTube when `ZEOCONNECT_GOOGLE_YOUTUBE_CLIENT_REF` is set |

## Revolut Business: composed, never on by default (note 11 Q4, R1)

- **Its own controls.** `revolut_business` is in `EXPLICIT_PROVIDERS`: an act
  needs an enabled `revolut_business` row as well as the global one, for
  admission, dispatch and refresh alike. A missing row refuses, so a global
  "on" never turns banking on.
- **No credential, no request.** Until a person enrols through admission, the
  token source answers `revoked` and nothing is sent.
- **Selected accounts only.** `transactions.read_page` requires `account_id`,
  and the Broker refuses an account the member did not select (and, generally,
  any operation that names a resource argument but carries none).
- **Proved behaviourally.** `tests/test_composition.py` serves the composed
  process with every socket connection and name lookup refused. With global
  dispatch on, Revolut is refused (403, scope `revolut_business`). Seeded off,
  refused. Turned on with nothing admitted, it fails safe as
  `CONNECTION_REVOKED`. **Zero attempts.** `tests/test_revolut_read.py` covers
  the dispatcher against a mock transport only.
- **The standing limit holds:** no request of any kind has been made to
  Revolut. It is now enforced by the controls and by the absence of
  credentials, as the adviser asked, not by the absence of code.

Composing makes **no network request** and admits no credential. A test serves
the composed process with every outbound socket refused and asserts that none was
attempted, through pairing, a stopped read and a read with dispatch on.

## What is not composed, and the step that composes it

Recorded so that no omission persists by default (note 11 Q4).

| Not composed | Why | Named step |
|---|---|---|
| Google Docs read, Drive download, Bluesky post | Their dispatchers exist, but their connector revisions exist only in tests, and Workspace enrollment exposes only `google.identity.inspect` | **C2**: define their revisions in `app/` with the enrollment that exposes them |
| YouTube's OAuth client | Composed only when configured. Its client configuration must be resolved from custody, and no resolver exists yet, so naming the reference refuses start (never a half-composed YouTube) | **C3**, with the first YouTube enrollment |
| **WEB's human surfaces** | `DeviceService.approve`, `MemberBroker.decide_approval` and the enrollment services exist, but WEB serves no route for them: no `/device` page, no `/approvals/{id}` page, no enrollment start or callback | **W1**, before any person can pair a device or approve an effect; raised on #722 |

## Deploy

- The BROKER unit runs `uvicorn --factory app.broker_main:create_broker_app`;
  WEB keeps `app.main:app`.
- **`ZEOCONNECT_WEB_BASE_URL`** (HTTPS origin, no path) is required by a
  production Broker.
- `ZEOCONNECT_AUTHORIZATION_SIGNING_REF` is no longer required; old env files
  still load.
- **Controls before the first start**, written with the audited administrative
  command and never by a migration:
  - no global `dispatch` row until the operator decides: absence refuses every act;
  - `admission` stays off. Admission is the operator's;
  - the three `revolut_business` rows are written **off** explicitly (absence
    refuses too, but an explicit row records who decided it).
