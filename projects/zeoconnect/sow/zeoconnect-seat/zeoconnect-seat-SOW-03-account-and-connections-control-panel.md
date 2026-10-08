---
sow: zeoconnect-seat
n: 3
schema_rev: 17
project: zeoconnect
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-10-08'
updated: '2026-10-08'
genre: sow
issue_first: true
requested_by: operator directive 2026-10-08 (social sign-in with Google and GitHub, then a control panel to connect services through a UI)
supersedes: zeoconnect-seat-SOW-02-hetzner-cloudflare-deployment-design.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: e68fc98
reference_repo: rodriveracom/profrod-site@59ddd05a (read only)
done_when: The operator accepts the slices, the elders rule on the three questions in section 6, and slice S1 opens as a PR.
restaufwand: 8  # slices S1-S8 below
ledger:
  - claim: existing-ui-inventoried
    state: FINDING
    commit: zeoconnect@e68fc98
    gate: "none — source reading"
    check: "app/web/browser.py (server-side Supabase PKCE sign-in, __Host- cookies, /signin /auth/callback /account), app/web/setup.py (read-only setup page, strict CSP), app/identity/browser_auth.py:72 provider fixed to google"
  - claim: connection-services-exist-without-routes
    state: FINDING
    commit: zeoconnect@e68fc98
    gate: "none — source reading"
    check: "app/enrollment/oauth.py OAuthEnrollmentService (Google web OAuth, PKCE, one-time state); app/connectors/revolut_enrollment.py 'service layer only. It has no routes'; zeoconnect#20 lists the missing routes and composition"
  - claim: hosted-catalogue-not-admitted
    state: FINDING
    commit: zeocore@1ff5bf1e
    gate: "none — catalogue readback"
    check: "zeo_core SETUP_CATALOGUE: every hosted integration reports hosted=not_admitted"
---

# zeoconnect seat — SOW 03: account and connections control panel

**Stream:** `zeoconnect-seat` · **SOW:** this file, rev 1 · **DoD:**
- an account created through Google or GitHub sign-in;
- a control panel where an organisation's owner connects, repairs and disconnects
  services through the browser, with no hand-collected tokens.

The design is below and is built in reviewed slices. SOW 02's deploy templates move to
SOW 04.

## 1. What exists today (main `e68fc98`)

- **Sign-in:**
  - server-side Supabase Auth with PKCE, on the WEB profile;
  - `__Host-` cookies, so sibling `*.zeo.ac` apps cannot read or set them;
  - no JavaScript, and a strict CSP: `default-src 'none'`;
  - routes `/signin`, `/auth/callback`, `/account`, logout and refresh;
  - **Google only.** `browser_auth.py` hard-codes `"provider": "google"`.
- **Identity:**
  - the verified human is the Supabase user id, independent of which provider signed in;
  - `/v1/human/organizations` lists memberships.
  - Memberships are set by an audited admin command for the alpha, with
    `connections:manage` limited to owners (#722 C53).
- **Setup pages:** `/connections/setup/{integration}` renders zeocore's setup manifest,
  read-only.
- **Connection services, without routes:**
  - Google web OAuth enrollment, with one-time state, PKCE and direct deposit into
    custody;
  - YouTube on that same profile;
  - Revolut assisted enrollment;
  - custody, with envelope encryption and a Vault-held DEK.

  #20 lists the missing composition: no enrollment or approval routes, and no Broker
  composition root.
- **Catalogue:** zeocore marks every hosted integration `not_admitted`.

profrod-site uses the same Supabase social sign-in (GitHub, Google and Apple, from a
client-side modal). zeoconnect keeps its server-side, no-JavaScript flow, which is
stricter, and adds GitHub.

## 2. The rule that shapes everything: signing in is not connecting

Signing in with Google or GitHub only proves **who the person is**. It does not grant
access to their Gmail, YouTube or GitHub repositories.

Each service in the control panel is its **own consent**:
- with the smallest scopes that service needs;
- deposited straight into custody;
- revocable on its own.

Two consequences:
- Supabase's sign-in `provider_token` is **never** stored or reused as a service
  credential. That would bypass custody, widen scopes and tie revocation to signing in.
- The sign-in scopes stay `openid email profile` for Google, and the equivalent minimal
  identity scopes for GitHub (`read:user user:email`).

## 3. Account

**Sign-in page:**
- two buttons, "Continue with Google" and "Continue with GitHub", as plain HTML forms
  posting to `/signin/start`;
- no Apple and no email or password, as the operator directed.

**Code change:**
- the provider becomes an allowlisted parameter, `{google, github}`;
- `Settings.identity_github_enabled` sits beside `identity_google_enabled`, each off by
  default;
- the refusals stay as they are (fixed origin, PKCE, one-time flow cookie).

**Operator setup:**
- **GitHub OAuth App:** callback `https://<identity-ref>.supabase.co/auth/v1/callback`.
  Its client id and secret go into Supabase Auth's GitHub provider.
- **Google sign-in client:** as before.
- **Supabase Auth:** Site URL and the redirect allowlist set to
  `https://connect.zeo.ac/auth/callback` (SOW 02).

**First sign-in with no organisation:**
- The account page says "not a member of an organisation yet" and shows the person's
  account id, to hand to the administrator.
- The admin command then creates the organisation and the **owner** membership:
  `zeoconnect admin grant-owner`, audited, run by the operator.
- Self-service organisation creation is **not** in the alpha (C53). It is listed in
  section 6.

## 4. Control panel (`connect.zeo.ac/connections`)

**Technology:** WEB, server-rendered (Jinja and CSS, like today's pages), no JavaScript.
- Every form is CSRF-protected: SameSite=Lax cookies, an `Origin` check and a per-form
  token.
- Every response is `no-store`.

**One page per organisation, for owners.** The page has three parts.

### Connected

For each connection:
- the provider and its account label (for example the channel handle or the Google
  address);
- status (`active`, `pending`, `repair_required`, `revoked`);
- scopes, connection date and last health check.

Actions:
- **Reconnect** for repair;
- **Disconnect**: custody revoke plus provider-side revoke where the provider offers it.

### Available

zeocore's catalogue, filtered to hosted integrations, with the truthful availability
state. Most read **not yet admitted**: the panel shows that state; it does not hide it.
**Connect** appears only where the deployment has admitted the integration.

### Approvals

Pending effect approvals: YouTube's five effects are already built "behind exact browser
approval".

### How "Connect" works, by kind of credential

| Kind | Services | Flow |
|---|---|---|
| OAuth consent | Gmail, Drive, Docs, Sheets, Slides, Calendar, YouTube (services built); later GitHub, Notion, HubSpot | WEB start → provider consent → WEB callback → forwarded to the Broker (Option B, C53) → custody deposit → identity probe → `active` |
| Pasted secret | Bluesky app password, Kit API key, LLM keys | A form whose secret must reach custody **without WEB keeping it** (question 6.2) |
| Assisted certificate | Revolut Business | A wizard: the Broker generates the key in custody → the member downloads the public certificate → uploads it in Revolut Business → pastes the `client_id` → consent → callback → account selection → activation. Read-only scope, and no request to Revolut until the operator authorises the sandbox. |

**Google detail.** The Google-family connections already require "the verified ID-token
email must match the member". A person who signs in with **GitHub** has GitHub's email as
their member email, so connecting a different Google account would be refused. This needs
a ruling (question 6.3).

**Google verification.** Gmail read is a *restricted* scope, and YouTube and Drive are
*sensitive* scopes. If the zeo Google OAuth client is either of:
- an **Internal** app in the organisation's Google Workspace, or
- in "testing" with named test users,

it works for our own accounts without Google's external verification. Admitting outside
organisations later needs Google verification, and for Gmail, a security assessment.

## 5. Slices (each one reviewed PR; tests on SQLite and fixtures; no live provider calls)

1. **S1: GitHub sign-in beside Google.**
   - provider choice page, allowlisted provider;
   - `identity_github_enabled`;
   - "no organisation yet" account state.

   This needs no ruling and touches no custody.
2. **S2: Audited admin command** for creating an organisation and its owner membership
   (C53).
3. **S3: Read-only control panel:** the catalogue, the organisation's connections and
   availability, on WEB.
4. **S4: The WEB→Broker interface and the Broker composition root.** This is #20 plus
   the #722 Option B interface. It **waits on the §5 P2 ruling**.
5. **S5: OAuth connect, reconnect and disconnect** for the Google family and YouTube,
   using the services that already exist.
6. **S6: Pasted-secret connections** (Bluesky, Kit), after question 6.2.
7. **S7: The Revolut wizard.** Built offline; live use waits on the sandbox
   authorisation.
8. **S8: The approvals page** for effects.

**Live use needs:**
- the deployment (SOW 02 and 04);
- an authorised migration venue (the #722 freeze);
- the README's credential-admission gates.

The slices can be built and reviewed before that.

## 6. Questions for the elders (issue 722)

1. **§5 P2 (pending since draft 2):** how the Broker verifies the browser user behind a
   WEB request. The proposal is that the Broker validates the user's Supabase token and
   reads membership through a `SECURITY DEFINER` function. Slices S4–S8 depend on it.
2. **Pasted secrets under Option B:** WEB may not touch custody. Should a pasted API key
   or app password:
   - (a) pass through WEB's memory, forwarded once over the narrow interface;
   - (b) be posted by the form straight to the Broker host with a WEB-minted one-time
     token; or
   - (c) take another route?
3. **Member email versus connected account:** with GitHub sign-in, should a Google or
   YouTube connection require the Google account's email to equal the member's sign-in
   email (today's rule), or should the owner state the expected account, which must then
   be verified?
4. **Self-service organisation creation** after the alpha: when, and under what checks.
