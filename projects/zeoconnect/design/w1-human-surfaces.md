# W1: the pages a person uses (device approval, effect approval, connections)

**Basis:** the gap the composition root exposed (#722 6073856585): the services
exist, but WEB serves no route for them. Sequenced before P2, as recommended to the
elders; zeonewsroom's SOW-03 already places W1 before enrolment. **Stack:**
FastAPI server-rendered templates, no JavaScript, the existing CSP (operator
question, 2026-10-09).

## The constraint that shapes everything

WEB's database role (`zeoconnect_web`) may touch only sign-in flows, browser
sessions and memberships. **It has no grant on `device_pairings`,
`browser_approvals`, `connections` or custody,** and it never holds a provider
credential (contract §1). So every W1 write goes through a new **definer function**
that:

- derives the person from the browser session's bound issuer and subject, as
  `require_active_browser_binding` already does, never from a form field;
- checks an active membership in the organisation the row belongs to;
- does exactly one narrow thing, and returns nothing secret.

Each function is a new migration, so it needs a receipt from the local venue
before production. That run is repeatable now.

## Slices

| Slice | Page | Definer function (new migration) | Notes |
|---|---|---|---|
| **S1** | `GET/POST /device`: enter the code shown by the device, choose the organisation (from memberships), approve | `web_approve_pairing(user_code_sha256, organization_id)`: the pairing must be pending and unexpired; the account comes from the membership | `verification_url` already points here (#41) |
| **S2** | `GET /approvals/{id}` shows the exact preview, operation, connection display and expiry; `POST` approve or refuse | `web_decide_approval(approval_id, approve)`: the approval's organisation and account must equal the person's membership, and it must be pending and unexpired | one decision ever; same-origin POST, session-bound |
| **S3** | `GET /connections`: own connections with provider, external identity, label and status; set a label; revoke | `web_list_connections()`, `web_set_label(connection_id, label)`, `web_request_revocation(connection_id)` | revocation is requested by WEB and executed by the Broker's custody (cleanup obligations already exist) |
| **S4** | `GET /connections/google/start?workspace=<domain>`, `GET /connections/google/callback` | `web_seal_enrollment_code(state_digest, sealed_code)` | **needs review**: see the handoff below |
| S5 | Instagram, one connection per professional account (#46) | — | after the Gmail path |

## S4: how the authorization code reaches custody without WEB holding a credential

The OAuth callback is public, so it lands on WEB. But the code exchange and the
resulting tokens belong to the Broker's custody. **Proposal: a sealed handoff.**

1. WEB receives `code` and `state`, verifies `state` against the enrolment
   session (one use), and **encrypts `code` to the Broker's public key** (X25519
   plus AES-GCM, using `cryptography`, which is already a dependency).
2. WEB stores only the sealed bytes in the enrolment session row, through the
   definer function. WEB cannot decrypt them afterwards.
3. The Broker claims the session, decrypts with its private key (from its 0400
   environment file, with a kid, as for relay seals), exchanges the code against
   the Workspace's Google client, and stores the tokens in custody. The code is
   single-use and expires in minutes, so a stolen sealed blob is worthless.
4. **Per-Workspace clients (#46):** `start` takes the Workspace domain. The
   session records which client reference it used. The Broker exchanges with that
   client and refuses if the verified email's domain differs.
5. **Repair, not duplicate (#46):** re-enrolling the same `(account, provider,
   external_subject)` replaces the existing connection's credential. A different
   subject is a new connection.

## Security properties each page keeps

- No JavaScript; `default-src 'none'`; forms post to the same origin only.
- Every action is bound to the browser session, which is bound to the signed-in
  person (`require_active_browser_binding`). The logout fence ends it.
- No page shows a token, secret or credential. The device code is never shown;
  only the user code is entered.
- The effect approval page shows the **exact** preview the Broker will dispatch
  (`ApprovalRecord.preview`). The approval binds the argument digest, so a
  different request is never covered by it.

## Open with the elders

1. S4's sealed handoff (above), versus calling the Broker over loopback. I
   recommend the handoff: WEB never holds a usable credential, and there is no
   WEB→BROKER channel to defend.
2. Whether S3's revocation needs a recent-authentication check. C2 = (c) today:
   session possession alone, revisited before admission.
