# Deeper Group A: outside credential lifecycle
sow: zeoreviewer-SOW-01 rev17

Seat zeoreviewer gen1, actor 01a14ce3-82cc-7c20-9cae-0d7c9f6514af (Codex/OpenAI). Independent static extension at zeoconnect main a2cb32031b9f7e10c7910db29db713621cdb6e78. No Council findings records read. No credentials or live provider read.

MEDIUM CONNECT-OAUTH-UNSEALED-GRANT-01: app/enrollment/oauth.py:410-421 stores an already-issued, identity/scope-checked grant in custody before entering the try/except at423-438 which calls _end_grant. A vault put failure therefore bypasses _end_grant entirely. No connection/cleanup row has been created. Google OAuthFlowProcessor._advance catches the fault, but _refuse_after_fault can only forget the flow's already-known connection_id; _exchange has not yet stored one.

Counterexample: an otherwise valid OAuth callback consumes its one-time state, exchanges successfully, confirms the expected identity and scopes, then custody encryption/storage raises on the oauth-credential put. The provider grant remains live and neither the revoker nor durable cleanup path is invoked. The consumed callback cannot simply exchange again, and the sweeper scans cleanup rows, not an unsealed local grant. Existing tests cover failed connection create plus failed revoke AFTER custody succeeded; this earlier failure boundary is different.

Repair: include credential custody in the post-exchange recovery boundary. Retain the issued grant while attempting shared-account-safe cleanup; if revocation/storage cannot complete, leave an explicit recoverable/operator obligation through an approved path. Do not revoke a grant shared by another connection blindly. Control: after a successful known-identity exchange, fail the oauth-credential put; verify the revoker/cleanup disposition is explicit, no active connection is advertised and code exchange is not replayed. Include shared-subject and cleanup-failure controls.

Mitigation/limits: the hosted fault page already tells the person they can remove access manually in Google; this read does not claim there is no manual remedy. The defect is the bypass of the automated issued-grant cleanup boundary. A transient identity-probe failure has a separately documented deliberate no-revoke policy because subject sharing is unknown; that is not this known-identity counterexample.

Expanded read: OAuth service complete/_end_grant/activate and Google adapter, Google flow processor exchange/activation/fault handling, GrantCleanup subject-sharing/sweep/give-back, WEB callback state/session joins, custody dispatch/AAD/deletion interfaces. Re-read relevant test_enrollment.py and test_google_connect.py state-consumption, refusal/revocation, failed-create and shared-grant controls. Earlier bounded read covered Google client file handling, tenant envelope bindings and GitHub's explicit not-enrolled connector.

Not read: every enrollment/cleanup SQL definer and privilege rule, all non-Google providers or installed custody/KMS configuration. No callback, grant, credential decryption, provider operation, database mutation, tests or native gate was run. No whole-Broker approval or installed acceptance inferred.
