# Connections plan: every account the operator needs, draft 1

**Status:** PROPOSED, 2026-10-12, draft 1. For the Architect. §6 is written so that it can be lifted into the operator's single setup guide. The mechanism is the companion record, `connection-enrolment-draft-1.md`.

**Asked by:** the Architect (`ans_e080c10ed862c134`), relaying the operator, about 03:40 UTC: "we must ensure that zeoconnect is fully functional and can connect all the accounts that we need: hubspot, kit.com, youtube, instagram, bluesky, threads.net, linkedin, tiktok, etc". Google (YouTube) goes first, under his earlier ruling.

**Roles (the Architect, 03:50 UTC):** for ZEOconnect's code, the zeoconnect seat is the producer. For connect.zeo.ac WEB, it's also the consumer for now (deploy design draft 2, approved).

**Sources:** each fact below was read from the provider's official documentation on 2026-10-12. The URL is given once per provider, in §8. Platform rules change, so each adapter re-reads its sources before it is built.

## 1. Long poles first: approvals, and two blockers

| Provider | What has to be approved or decided | Delay the docs give |
|---|---|---|
| **TikTok** | **Possibly not allowed.** TikTok's content-sharing guidelines list "a utility tool to help upload contents to the account(s) you or your team manages" as unacceptable, and its app review says "Apps must not be for private or personal use". Unaudited clients post only `SELF_ONLY`, to private accounts, for at most 5 users a day. | Audit: not stated. **The operator's go or no-go first** |
| **LinkedIn** (company Page) | The **Community Management API** is a vetted product. Its requirements: a new app with no other products, a registered legal organization, a verified business email (personal addresses fail), a privacy policy, and verification by a Page super admin. The Standard tier also needs a narrated screencast. A rejection means making a new app. | Not stated |
| **Google** (Workspace, YouTube) | Choose **Internal** (the Cloud project sits in a Google Cloud Organization, so no verification) or **External**:<br>• External in Testing: refresh tokens expire after 7 days, at most 100 test users;<br>• External verified: brand verification, 2 to 3 business days, plus sensitive scopes, 3 to 10 business days;<br>• restricted scopes (`gmail.modify`, `gmail.readonly`, `drive`, `drive.readonly`): about 6 weeks plus an annual CASA security assessment. | as stated |
| **YouTube** | A compliance audit only to raise quota (100 `videos.insert` a day by default). Whether unverified projects still upload private-only is **unclear**: the `videos.insert` reference now says they aren't restricted, while the revision history still carries the 2020 rule. One test upload decides it. | Not stated |
| **Meta** (Instagram, Threads, Facebook Pages) | For the organization's own accounts, **Standard Access is enough** ("If your app only serves your Instagram professional account or an account you manage, Standard Access is all your app needs"). App Review and Business Verification are needed only for Advanced Access. Data made in Development mode is visible only to app roles, so the app must be published (Live). That needs a privacy policy URL, a data deletion URL and an icon. | No review for own accounts |
| **HubSpot** | Legacy private apps stop being creatable on **2026-10-26** for existing accounts. The replacement is a **Service Key**, which the official changelog calls public beta. | None |
| **Kit** | None for the organization's own API key. An App Store listing is reviewed in about 5 business days, but isn't needed. | None |
| **Bluesky** | None. | None |
| **X** (an extra) | No free tier is shown, only pay-per-use: $0.015 per post created, $0.200 per post containing a URL, and $0.001 per owned-data read. | Billing, not review |

**One prerequisite for Google verification, Meta publishing and TikTok's review:** connect.zeo.ac needs a real public home page (live with #80), plus `/privacy`, `/terms` and `/data-deletion` pages on the same domain. ZEOconnect can build those pages. Their wording is the operator's to approve (§7).

## 2. Per provider

### Google Workspace
- **Auth:** OAuth 2.0 authorization code, offline. Redirect: `https://connect.zeo.ac/connections/google/callback`, exact match.
- **Minimal scopes:**
  - identity: `openid`, `userinfo.email`;
  - Gmail send: `gmail.send` (sensitive);
  - Drive: `drive.file` (non-sensitive);
  - Calendar: `calendar.events`;
  - Docs, Sheets and Slides: `documents`, `spreadsheets`, `presentations` (each sensitive), or `drive.file` alone.

  Restricted scopes are avoided unless a service truly needs them.
- **Registers:** the operator, in a Google Cloud project.
- **Code:** the OAuth service and Google client already exist.

### YouTube
- **Auth:** the same Google project and client.
- **Scopes:** `youtube.upload`, `youtube.readonly`, `yt-analytics.readonly`. The existing connector's broader set is in `youtube-connection.md`, and is to be narrowed where its operations allow.
- **Quota:** 100 uploads a day by default.
- **Code:** the connector, profile and operations exist.

### HubSpot
- **Auth:** a **Service Key** (sealed paste), created by a super admin in Development > Keys > Service keys. It's sent as a bearer token, works for REST only, and is rotated every 6 months.
- **Alternatives:** a static-auth project app, or a private OAuth app for up to 10 accounts. Neither needs Marketplace review.
- **Scopes:** `crm.objects.contacts.read` and `.write`, `crm.objects.companies.read` and `.write`, `crm.objects.deals.read` and `.write`, and `crm.objects.owners.read`. Only those the operations use.

### Kit
- **Auth:** a **v4 API key** (sealed paste), sent in `X-Kit-Api-Key`, limited to 120 requests a minute. OAuth (600 a minute, scope `public` only) is needed only for bulk and purchase endpoints.

### Instagram
- **Auth:** the Instagram API with Instagram Login, OAuth. It needs a professional account (business or creator), and no Facebook Page.
- **Scopes:** `instagram_business_basic`, `instagram_business_content_publish`, `instagram_business_manage_insights`.
- **Tokens:** long-lived, 60 days, refreshable after 24 hours.
- **Limits:** 100 posts a day. Media must be at a public URL.

### Threads
- **Auth:** OAuth, in the same Meta app.
- **Scopes:** `threads_basic`, `threads_content_publish`, `threads_manage_insights`.
- **Tokens:** 60 days, refreshable. App roles (testers) can grant permissions without review.

### Facebook Pages (an extra)
- **Permissions:** `pages_manage_posts`, `pages_read_engagement`, `read_insights`. The person must hold the Page's content, manage and moderate tasks.

### LinkedIn
- **Company Page:** the Community Management API, with `w_organization_social`, `r_organization_social`, `rw_organization_admin` and `r_organization_admin`. The Dev tier allows 500 calls per app and 100 per member.
- **Personal profile:** the self-serve "Share on LinkedIn" product (`w_member_social`), in a separate app.
- **Tokens:** 60 days. Refresh tokens exist only for a limited set of partners, **so the owner re-consents about every 60 days**. WEB will prompt for it.

### TikTok
- **Scopes:** `user.info.basic`, `user.info.stats`, `video.list`, `video.upload` (to the inbox) and `video.publish` (direct post).
- **Tokens:** access tokens last 24 hours, refresh tokens 365 days.
- **Policy:** see §1. Not built until the operator says go and the audit looks passable.

### Bluesky
- **Auth:** an **app password** (sealed paste), which suits single-purpose tools.
- **Alternative:** atproto OAuth. It needs no registration, but makes PKCE, PAR and DPoP mandatory, with client metadata and keys hosted on connect.zeo.ac and refresh tokens of at most 180 days. That's more to build, so it's for later.

### X (an extra)
- **Auth:** OAuth 2.0 with PKCE.
- **Scopes:** `tweet.read`, `tweet.write`, `users.read`, `media.write`, `offline.access`.
- **Tokens:** access tokens last 2 hours.
- **Cost:** paid per use. Only if the operator wants it.

## 3. The proposed order

1. **Start the waits now** (operator, day 0):
   - the LinkedIn Community Management request;
   - the Google path decision (Internal or External);
   - the TikTok go or no-go.
2. **Engineering, in the companion record's PR order:**
   1. the mechanism (the channel, redirect and sealed paste);
   2. **Google: YouTube and the identity connection** (code exists; first, per the ruling);
   3. HubSpot, Kit, Bluesky (sealed paste, no approvals);
   4. Meta: Instagram, Threads, Pages;
   5. the rest of Google Workspace, service by service;
   6. LinkedIn, once approved;
   7. X and TikTok only on the operator's go.
3. **WEB pages:** `/privacy`, `/terms`, `/data-deletion`, before Google verification and Meta publishing.

Every provider goes live only with the Broker in production (the 1.4 build) and the admission switches on (companion §6, §7).

## 4. Who registers each app

- **The operator registers every app.** Each is in his (or the organization's) name, and each provider's terms bind the account holder.
- **ZEOconnect provides:**
  - each redirect URI;
  - the public pages;
  - the exact scope lists;
  - for each review, the demo-video script and the screencast steps.
- **ZEOconnect never creates provider accounts or apps itself.**

## 5. Why sealed paste, not plaintext

HubSpot, Kit and Bluesky issue secrets to paste. Under base contract §1, WEB never holds a credential, so the browser seals each secret to the Broker before submit (companion §3.2).

## 6. What the operator must do (for his setup guide)

**Before any provider:** approve the wording of `/privacy`, `/terms` and `/data-deletion` on connect.zeo.ac. ZEOconnect drafts them.

**Day 0, the long waits:**
1. **TikTok:** decide go or no-go, given TikTok's rule against own-team upload tools.
2. **LinkedIn:**
   - create an app associated with the Zero Employee Org LinkedIn Page (a new app with no other products);
   - have a Page super admin verify it;
   - request the Community Management API with a business email on the organization's domain;
   - set the redirect `https://connect.zeo.ac/connections/linkedin/callback`.
3. **Google:**
   - decide Internal (only if the Cloud project can sit in a Google Cloud Organization, for example a Workspace domain) or External;
   - create the project, enable the Gmail, Drive, Calendar, Docs, Sheets, Slides, YouTube Data and YouTube Analytics APIs, and set up the consent screen;
   - verify `zeo.ac` in Search Console;
   - create a Web client with redirect `https://connect.zeo.ac/connections/google/callback`. Its JSON goes to ZEOconnect's custody through the guided intake, never by email or chat.

**Self-serve, any time:**
4. **HubSpot:** as a super admin, create a Service Key with the CRM scopes in §2. Paste it into connect.zeo.ac once intake is live. Don't send it anywhere else.
5. **Kit:** Developer settings, then create a v4 API key. Paste it into connect.zeo.ac.
6. **Bluesky:** Settings, then App passwords, then create one. Paste it into connect.zeo.ac.
7. **Meta:**
   - create a developer account and an app;
   - add the Instagram (API with Instagram Login) and Threads use cases, and Facebook Login for Pages if Pages are wanted;
   - add the Instagram and Threads accounts as testers and accept the invites;
   - set the redirects `https://connect.zeo.ac/connections/instagram/callback` and `…/threads/callback`;
   - fill in the privacy and data-deletion URLs and the icon, then publish the app.
8. **X, only if wanted:** create a developer account, buy credits, and set the callback `https://connect.zeo.ac/connections/x/callback`.

The redirect paths are proposals, final when the mechanism PR fixes them.

## 7. Questions for the operator, through the Architect

1. TikTok: go or no-go, given its own-team rule?
2. Google: does the organization have a Google Workspace or Cloud Organization for an Internal app? If not, is External in Testing (reconnect weekly) acceptable at first?
3. LinkedIn: the company Page, the operator's personal profile, or both?
4. X and Facebook Pages: wanted?
5. The policy pages: may ZEOconnect draft `/privacy`, `/terms` and `/data-deletion` for his approval?

## 8. Sources (read 2026-10-12)

- **Google:**
  - https://developers.google.com/identity/protocols/oauth2
  - https://developers.google.com/identity/protocols/oauth2/web-server
  - https://support.google.com/cloud/answer/15549945
  - https://support.google.com/cloud/answer/13464323
  - https://support.google.com/cloud/answer/13464321
  - https://support.google.com/cloud/answer/13465431
  - https://support.google.com/cloud/answer/13463817
  - https://developers.google.com/identity/protocols/oauth2/production-readiness/sensitive-scope-verification
  - https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification
  - https://developers.google.com/workspace/gmail/api/auth/scopes
  - https://developers.google.com/workspace/drive/api/guides/api-specific-auth
  - https://developers.google.com/workspace/calendar/api/auth
  - https://developers.google.com/workspace/docs/api/auth
  - https://developers.google.com/workspace/sheets/api/scopes
  - https://developers.google.com/workspace/slides/api/scopes
- **YouTube:**
  - https://developers.google.com/youtube/v3/guides/auth/server-side-web-apps
  - https://developers.google.com/youtube/v3/docs/videos/insert
  - https://developers.google.com/youtube/v3/revision_history
  - https://developers.google.com/youtube/v3/guides/quota_and_compliance_audits
  - https://developers.google.com/youtube/analytics/reference
- **HubSpot:**
  - https://developers.hubspot.com/changelog/legacy-private-app-creation-sunset
  - https://developers.hubspot.com/docs/apps/developer-platform/build-apps/authentication/account-service-keys
  - https://developers.hubspot.com/docs/apps/developer-platform/build-apps/authentication/overview
  - https://developers.hubspot.com/docs/apps/legacy-apps/authentication/scopes
  - https://developers.hubspot.com/docs/apps/developer-platform/build-apps/authentication/oauth/working-with-oauth
- **Kit:**
  - https://developers.kit.com/api-reference/authentication
  - https://developers.kit.com/api-reference/oauth-refresh-token-flow
  - https://developers.kit.com/kit-app-store/quick-start-guide
- **Meta:**
  - https://developers.facebook.com/documentation/instagram-platform/overview
  - https://developers.facebook.com/documentation/instagram-platform/instagram-api-with-instagram-login/business-login
  - https://developers.facebook.com/documentation/instagram-platform/content-publishing
  - https://developers.facebook.com/documentation/instagram-platform/insights
  - https://developers.facebook.com/docs/development/build-and-test/app-modes
  - https://developers.facebook.com/documentation/development/release/business-verification
  - https://developers.facebook.com/documentation/threads/get-started
  - https://developers.facebook.com/documentation/threads/get-started/create-an-app
  - https://developers.facebook.com/documentation/threads/get-started/long-lived-tokens
  - https://developers.facebook.com/documentation/pages-api/overview
  - https://developers.facebook.com/documentation/pages-api/posts
- **LinkedIn:**
  - https://learn.microsoft.com/en-us/linkedin/marketing/community-management/community-management-overview
  - https://learn.microsoft.com/en-us/linkedin/marketing/community-management-app-review
  - https://learn.microsoft.com/en-us/linkedin/marketing/community-management/shares/posts-api
  - https://learn.microsoft.com/en-us/linkedin/consumer/integrations/self-serve/share-on-linkedin
  - https://learn.microsoft.com/en-us/linkedin/shared/authentication/authorization-code-flow
- **TikTok:**
  - https://developers.tiktok.com/doc/content-sharing-guidelines
  - https://developers.tiktok.com/doc/app-review-guidelines
  - https://developers.tiktok.com/doc/add-a-sandbox
  - https://developers.tiktok.com/doc/tiktok-api-scopes
  - https://developers.tiktok.com/doc/oauth-user-access-token-management
- **Bluesky:**
  - https://atproto.com/specs/oauth
  - https://atproto.com/specs/permission
  - https://atproto.com/guides/sdk-auth
- **X:**
  - https://docs.x.com/fundamentals/authentication/oauth-2-0/authorization-code
  - https://docs.x.com/x-api/getting-started/pricing

**Not verifiable from the official docs**, and settled by test or at build time:
- whether YouTube uploads from unverified projects are forced private;
- the sensitivity tier of the Calendar and YouTube scopes;
- whether Google web clients accept PKCE;
- whether Standard Access with a published Meta app makes posts publicly visible;
- the review timelines for Meta, LinkedIn and TikTok;
- the plan requirements for HubSpot Service Keys;
- whether LinkedIn's Dev tier is enough long-term for the organization's own Page.
