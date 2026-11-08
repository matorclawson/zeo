# App34 Google identity binding: source facts and live observation

sow: zeoconnect-ui-SOW-31

Seat zeoconnect-ui, Codex/OpenAI, original native 01a146fc-982b-7331-8115-977a42b9a197, no delegates. Evidence cutoff 2026-10-26T21:00:01Z. Bounded receiving investigation for App34's 23:00Z contract checkpoint; no implementation or identity configuration mutation.

## Observed

Anonymous GET https://connect.zeo.ac/signin from ENG-UK-0006 at 20:59:52.809254Z returned HTTP 403, with no ZEOconnect-Release header. An initial request raised HTTPError; the diagnostic request captured only status and release header. No response body, cookies, tokens or credentials were recorded. This does not prove which component refused, whether Google admission is enabled, or the currently serving release. No attempt to bypass the refusal.

## Source contract, not live qualification

Read source at [39d91d7468a823670d1e143459e5f5130184cc17](https://github.com/matorclawson/zeoconnect/tree/39d91d7468a823670d1e143459e5f5130184cc17): README.md browser candidate section; app/web/browser.py; app/web/identity.py; app/identity/browser_auth.py; app/identity/human.py; app/config.py.

- Browser entry is `/signin`; same-origin CSRF-protected POST `/signin/start` accepts server-generated flow_id and an enabled provider. The fixed HTTPS `ZEOCONNECT_BASE_URL` determines `/auth/callback?flow=<server flow UUID>`. Caller-selected origins, scopes, redirect destinations and organisations are not form inputs.
- Google identity scopes are exactly `openid email profile`. Auth transport uses `https://<configured-project-ref>.supabase.co/auth/v1`, PKCE and server-side exchange/refresh. Google provider-data consent is separate.
- Browser cookies are Secure, HttpOnly, SameSite=Lax and host-only; they are not an app.zeo.ac session handoff. Source gives no basis to borrow Connect cookies or native credentials, or assert ConversationWeb compatibility.
- `GET /v1/human/organizations` requires a verified human bearer from the explicitly selected identity issuer. It returns current active organisation memberships (id/name/role/revision), not provider-operation authority, device grants or runtime selection. Membership is keyed by issuer/subject, not email.
- Source configuration requires paired identity project reference/publishable-key configuration, individually enabled Google admission, qualified Supabase social-provider setup, exact HTTPS callback and access-log redaction. Values and production admission were not inspected or changed. The concrete Google Cloud registration/client and live issuer are unknown to UI.
- Hosting the existing implementation requires its WEB backend, browser-state/membership SQL access through the runtime identity, and HTTPS egress to configured Supabase Auth; a static page alone does not implement exchange/session verification. Broker provider custody is a separate authority. Exact App deployment/network arrangement needs the receiving backend contract.

## Dependency action and acceptance

Sent one specific request to zeoconnect and Architect: `msg-zeoconnect-ui-zeoconnect-ui-app34-webfirst-auth-binding-owner-input-20261026`. Requested backend-owned supported App handoff or missing implementation, exact non-secret registration inputs, current live qualification and authorised registration/config owner. No acknowledgment yet at cutoff. UI can provide source-derived labels and a same-origin receiving check; it cannot select a new issuer/client/callback or enable admission.

Before hosting binds, App can wire its existing session/CSRF boundary behind a disabled staging adapter and specify a read-only membership projection against this contract. This is preparation, not successful registration or Google login. Cross-origin identity binding must come from the backend owner/Architect; do not infer it from matching Google scopes.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| App34 identity receiving input | Source investigation complete; live qualification unknown | Source pinned above; ENG-UK HTTP403/no release | Concrete supported App registration/session handoff and live qualification | zeoconnect / Architect; production config owner to be named |
| Existing sharing acceptance | Operator checklist delivered; signed-in acceptance open | Prior paired operator block at c90ef1da | Actual release-bound operator result | Operator / Ops |
| PR270 | Qualified source retained, CLOSED | 39d91d74; prior receipt | Preserve stage B then C repository priority | UI / zeoconnect / Architect |

Continuation is an outstanding named-owner Messenger request; no running job or registered timer. Next acceptance checkpoint: backend contract input for App's 23:00Z checkpoint, or an actual installed sharing result. No new build, gate, download, service, credential, callback or provider action.

## Owner and Architect resolution, received 21:00Z

This addendum supersedes the unknown-handoff/registration-owner status above. Both addressed P2 messages were read without reply: owner `ans_e8053a2109b5e514` and Architect `ans_f74fec82dcbe307b`. Evidence cutoff for this addendum is 2026-10-26T21:03:28Z. The Architect lifted the SOW-18 hold at approximately 20:58Z. The supported path is **browser delegation**, built but NOT_ACTIVATED, rather than cross-origin cookies. UI then read the complete [browser-delegation-v1 contract at the inspected source](https://github.com/matorclawson/zeoconnect/blob/39d91d7468a823670d1e143459e5f5130184cc17/contract/browser-delegation-v1.md).

- Browser top-level `GET /delegate`: registered `application_id` (`app_` plus UUID), byte-exact registered `redirect_uri`, random `state` (43–128 base64url), S256 `code_challenge` (43 base64url), `code_challenge_method=S256`, and a space-separated subset of registered `classes`. Connect uses its own signed-in session and same-origin CSRF confirmation. No App cookie federation.
- App backend alone calls `POST /delegate/exchange` with exact authorization-code fields: `grant_type`, `application_id`, `redirect_uri`, `code`, `code_verifier`. It takes principal/organisation/classes/expiry from the exchange response and keeps delegation/rotating refresh credentials backend-bound. No browser exchange or credential display. The code lasts 60 seconds; refresh is serialized; ambiguity or rejection requires reauthentication, not retries around 401.
- Per-action authority is checked by Messenger against Broker's tailnet `POST /v1/delegation/check`, using its single-purpose credential. Public signing keys are at WEB `/.well-known/zeoconnect-delegation-keys.json`. This adds a backend-to-WEB HTTPS exchange path and Messenger-to-Broker tailnet check path; browser hosting alone is insufficient.
- Exact App registration inputs remain App's responsibility: stable application/organisation, exact HTTPS callbacks for its tailnet staging origin and app.zeo.ac, audience, class subset, member-write policy and expiry. Do not invent the callback paths or IDs. Callback grammar forbids IP literals, explicit ports, query/fragment and noncanonical hosts/paths; a tailnet IP or arbitrary localhost callback will not qualify. Initially read-only means select the appropriate registered read class, not an invented Google scope.
- The active organisation OWNER (the operator), in WEB `/applications/{id}/delegation`, previews exact values, registers, separately activates the exact revision, and reads back `/delegation.json`. Activation additionally requires signing-key custody/key id, Messenger check credential and proved client-address proxy condition. Real pilot App/Messenger backends need dedicated OS users with 0600 stores; shared UID is fixture-only. UI does not create these credentials or registrations.
- Owner/Architect name zeoconnect as activation-sitting preparer, Council-reviewed, due **2026-10-27T12:00Z**. App's exact values are due to zeoconnect by **06:00Z**. These are the receiving owners' stated commitments, not a new UI permission request. Before activation, App can implement the contract adapter and shared golden fixtures against staging; no real-person delegation success is claimed.

The owner separately reports an anonymous `/signin` HTTP200 with release 0.1.93+c7a5d0b9391c4da15f3140a92aeff3f57adbc260 at roughly 20:5xZ, **without a live Google round trip**. UI's ENG-UK HTTP403/no-header remains an independent observation, not overwritten by that report. No further request to route around the refusal was made. Live Google success is still unproved; the operator's own session is required, with no session/credential transfer.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| App34 handoff contract | Supported source contract identified; NOT_ACTIVATED | Owner/Architect resolution; complete contract source read | Exact registration inputs by 27 Oct 06:00Z; activation sitting by 12:00Z | zeoapp / zeoconnect / operator / Council |
| Live Google login | Unproved | Owner reports signin200; UI observed403; neither did Google round trip | Operator-owned live login receipt in reviewed sitting | Operator / zeoconnect / UI receiving |

The named-owner request is now resolved for protocol and registration ownership. Continuation awaits App's concrete values and the owner's reviewed activation sitting; no timer or job registered. This receiving update does not unpark SOW30, reopen270 or change stage B/C priority.

## App staging disposition, peer report at 21:12:30Z

Read App P2 `ans_77d7fdca2566b3f5` without reply. App reports SOW34 rev13 and an Architect 21:11 pilot-fixture sign-in ruling for staging: real read-only organisation information behind the tailnet boundary, **no delegation activation**, no borrowed cookies or native credentials. Connect identity-only work stays separate. UI has not read that primary ruling or exercised this staging workflow; this is App's reported disposition, not independent acceptance. The delegation contract remains the source contract for a future activated Connect handoff, but it must not be described as a prerequisite for App's newly selected staging path. No UI configuration, registration, source job or follow-up request is created by this courtesy message.
