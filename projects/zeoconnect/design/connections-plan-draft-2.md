# Connections plan, draft 2: the operator's answers, every zeocore provider, and his click list

**Status:** PROPOSED, 2026-10-12, draft 2. It builds on draft 1 (`connections-plan-draft-1.md`, org `190a785a`, sha256 `30581b06…`), which the Architect approved in direction (`ans_4d9530b09d20d0d6`). Draft 1's §2 per-provider facts and §8 sources still stand. This draft adds to them and changes the order. §6 is the operator's complete, ordered click list for his setup session.

**Roles:** the zeoconnect seat is the producer of ZEOconnect's code, and WEB's consumer for now.

## 1. The operator's answers (about 04:03 UTC, through the Architect)

1. **TikTok:** "Try anyway". Apply for app review, knowing it's likely to be refused. TikTok goes last in the order, and never blocks another provider.
2. **Google:** "Yes, we have Workspace". The app is **Internal**, under the organization: no verification and no weekly reconnect.
3. **LinkedIn:** "Your personal profile first (Recommended)". Use the self-serve Share on LinkedIn product now, and apply for the Community Management API for the company Page in parallel.
4. **Extras:** "Facebook Pages, we should support anything that is available in zeocore". So:
   - Facebook Pages is in;
   - every provider zeocore integrates (`zeroemployeeorg/zeocore` main, `src/zeo_core/integrations`, read 2026-10-12) is in;
   - X is out, because zeocore has no X integration.
5. **Policy pages:** yes. They're drafted as a WEB PR for the Architect's review (`matorclawson:zeoconnect/web-policy-pages`), and follow #82.

## 2. zeocore's integrations, and where each one goes

| zeocore integration | In this plan | How it connects |
|---|---|---|
| `google/{mail, drive, calendar, docs, sheets, slides, youtube}` | yes | Google OAuth, Internal app |
| `hubspot` | yes | Service Key, sealed paste |
| `kit` | yes | v4 API key, sealed paste |
| `social/bluesky` | yes | app password, sealed paste |
| `notion` | **new** | internal integration token, sealed paste |
| `gemini` | **new** | Gemini API key, sealed paste |
| `llms/clients/{anthropic, openai}` | **new** | service-account API keys, sealed paste |
| `database/bigquery` | **new** | Google OAuth, Internal app, `bigquery.readonly` |
| `database/supabase` | **new** | scoped personal access token, sealed paste |
| `github` | its own track | the 1.4 keymaster: App keys in the holder, not this enrolment |
| `revolut` | **held** | the operator's Revolut hold (R1) and the brief's "no request of any kind to Revolut" stand. Not in this plan |
| `llms/clients/ollama`, `database/sqlite`, `ffmpeg`, `pandoc`, `jupytext`, `notebook`, `meetings` | no account | local tools, or built on the Google connection (`meetings` uses Gmail and Calendar reads) |

## 3. The new providers (official docs, read 2026-10-12)

- **Notion.**
  - An **internal integration** fits the organization's own workspace. It's created by a workspace owner, and gives a static token.
  - Each page or database must be shared with it (••• menu, then Add connections).
  - Capabilities: Read content, Update content, Insert content, and Read and Insert comments. User information without email addresses.
  - A public OAuth integration isn't needed. Source: https://developers.notion.com/docs/authorization, https://developers.notion.com/reference/capabilities.
- **Gemini.**
  - An API key from Google AI Studio, tied to a Google Cloud project, created under the Workspace organization's project. Restrict it to the Gemini API only, because unrestricted keys are rejected.
  - Keys created since 28 May 2026 are authorization keys bound to a service account. Source: https://ai.google.dev/gemini-api/docs/api-key.
- **OpenAI.** A **project service-account key**, set to Restricted permissions, with an expiry. Never an admin key. Source: https://developers.openai.com/api/docs/guides/rbac, https://developers.openai.com/api/docs/guides/production-best-practices.
- **Anthropic.** A **service-account key** scoped to one workspace, created under Settings, Service accounts, then API keys, with an expiry. Never an admin key (`sk-ant-admin…`). Source: https://platform.claude.com/docs/en/manage-claude/authentication.
- **BigQuery.**
  - Google OAuth under the same Internal app, scope `https://www.googleapis.com/auth/bigquery.readonly`, or `bigquery` if writes are needed.
  - The owner needs `roles/bigquery.dataViewer` and `roles/bigquery.jobUser`.
  - No service-account JSON key is held. Source: https://docs.cloud.google.com/bigquery/docs/reference/rest/v2/jobs/query, https://docs.cloud.google.com/bigquery/docs/access-control.
- **Supabase.** A **scoped personal access token** (`sbp_fc…`), limited to chosen organizations, projects and permissions. Supabase recommends scoped tokens for agents and automation. Source: https://supabase.com/docs/guides/platform/personal-access-tokens.
- **Facebook Pages** (the same Meta app as Instagram and Threads).
  - Standard Access is automatic, for app users who have a role on the app.
  - Business Verification isn't needed when only app-role users use the app.
  - Permissions: `pages_show_list`, `pages_read_engagement`, `pages_manage_posts`, `read_insights`. Posting needs the Page's CREATE_CONTENT task.
  - Long-lived Page tokens don't expire. Source: https://developers.facebook.com/docs/graph-api/overview/access-levels, https://developers.facebook.com/docs/development/release/business-verification/, https://developers.facebook.com/docs/permissions.

## 4. Google, Internal: what it changes

- **No verification and no 7-day expiry.** Refresh tokens still stop if unused for 6 months, after a password change when they hold Gmail scopes, or past 100 per account per client. Source: https://developers.google.com/identity/protocols/oauth2.
- **YouTube caveat.** A channel owned directly by a Workspace user works with an Internal app. A **Brand Account** channel is reported to fail with `org_internal`. That comes from community reports, not Google's docs, and the first test connection settles it.
- **YouTube must be turned on** for the operator's organizational unit in the Workspace Admin console.

## 5. The order

1. **The mechanism**, from the enrolment design: the channel, the redirect, the sealed paste, and the owner-only page where app credentials (client ID and secret) are pasted.
2. **Google:** YouTube first, then Gmail, Drive, Calendar, Docs, Sheets and Slides, and BigQuery. All are in the one Internal app.
3. **Sealed-paste providers:** HubSpot, Kit, Bluesky, Notion, Gemini, Anthropic, OpenAI, Supabase.
4. **Meta:** Instagram, Threads, Facebook Pages.
5. **LinkedIn:** the personal profile now. The company Page when Community Management is approved.
6. **TikTok,** last: an application only, never blocking.

Every provider goes live only with the Broker in production (the 1.4 build) and the admission switches on.

## 6. The operator's click list, in order

**The rule for every secret:** paste it only into connect.zeo.ac, once intake is live. Never email it, put it in chat, or send it to a seat. Where a step says "paste", that's what it means.

**A. Before anything (5 minutes).**
1. Read and approve the wording of `/privacy`, `/terms` and `/data-deletion`. The Architect brings them to you.
2. Confirm the contact address those pages show.

**B. Google: one Internal app for every Google service (20 minutes).** Do this signed in as a **Workspace** account, not a personal Gmail.
1. In the Workspace Admin console (admin.google.com): Apps, then Additional Google services, then **YouTube: ON** for your organizational unit.
2. In the Cloud console (console.cloud.google.com): IAM & Admin, then **Create a Project**, named "ZEOconnect". For Location, choose Browse, then **your Workspace organization**. If the organization isn't listed, you aren't signed in with the Workspace account.
3. APIs & Services, then Library. **Enable:**
   - Gmail API, Google Drive API, Google Calendar API;
   - Google Docs API, Google Sheets API, Google Slides API;
   - YouTube Data API v3, YouTube Analytics API;
   - BigQuery API;
   - Generative Language API (for Gemini).
4. Google Auth Platform, then Branding:
   - App name "ZEOconnect", your support email;
   - Audience: **Internal**;
   - your contact email;
   - Create.
5. Google Auth Platform, then **Data Access**, then Add or Remove Scopes:
   - `openid`, `userinfo.email`;
   - `youtube.upload`, `youtube.readonly`, `yt-analytics.readonly`;
   - `gmail.send`, `drive.file`, `calendar.events`;
   - `documents`, `spreadsheets`, `presentations`;
   - `bigquery.readonly`.

   Save.
6. Google Auth Platform, then **Clients**, then Create Client, then **Web application**, named "ZEOconnect":
   - Authorized redirect URI: `https://connect.zeo.ac/connections/google/callback`.
   - Create.
   - **The secret is shown in full only once.** Keep that window open until you've pasted the client ID and secret into connect.zeo.ac's provider-app page, or download its JSON to your own Mac only.
7. In the Workspace Admin console: Security, then Access and data control, then API controls. If any Google service there is set to **Restricted**, tick **"Trust internal apps"**.
8. **Gemini:** in Google AI Studio (aistudio.google.com), create an API key **in the "ZEOconnect" project**, restricted to the Gemini API. Paste it.

**C. LinkedIn (15 minutes, then a wait).**
1. At linkedin.com/developers, create an app "ZEOconnect", associated with the Zero Employee Org company Page. Add the product **Share on LinkedIn**. Redirect URL: `https://connect.zeo.ac/connections/linkedin/callback`. Paste its client ID and secret.
2. Create a **second** app "ZEOconnect Pages", with no other products. Have a Page super admin verify it. Request the **Community Management API**, using a business email on the organization's own domain. Redirect URL: `https://connect.zeo.ac/connections/linkedin-pages/callback`. Then wait for LinkedIn.

**D. Meta: Instagram, Threads, Facebook Pages (20 minutes).**
1. At developers.facebook.com, create a developer account, then an app "ZEOconnect".
2. Add the use cases:
   - Instagram API with Instagram Login;
   - Threads API;
   - Manage everything on your Page (Facebook Pages).
3. Under App roles, add your Instagram account and your Threads account as testers. Accept both invites in those apps.
4. Redirect URLs:
   - `https://connect.zeo.ac/connections/instagram/callback`;
   - `https://connect.zeo.ac/connections/threads/callback`;
   - `https://connect.zeo.ac/connections/facebook/callback`.
5. In App settings, fill in:
   - Privacy policy URL: `https://connect.zeo.ac/privacy`;
   - Terms: `https://connect.zeo.ac/terms`;
   - Data deletion: `https://connect.zeo.ac/data-deletion`;
   - an icon.

   Then **Publish** the app.
6. Paste the Instagram, Threads and Facebook app IDs and secrets.

**E. The keys you create and paste (2 to 5 minutes each).**
1. **HubSpot:** as a super admin, Development, then Keys, then Service keys. Create one with:
   - `crm.objects.contacts.read`, `crm.objects.contacts.write`;
   - `crm.objects.companies.read`, `crm.objects.companies.write`;
   - `crm.objects.deals.read`, `crm.objects.deals.write`;
   - `crm.objects.owners.read`.

   Paste it.
2. **Kit:** Developer settings, then create a v4 API key. Paste it.
3. **Bluesky:** Settings, then Privacy and security, then App passwords. Create one named "ZEOconnect". Paste it.
4. **Notion:** as a workspace owner, at notion.so/profile/integrations, create a new **internal** integration "ZEOconnect":
   - capabilities: Read, Update and Insert content, Read and Insert comments, user information without email;
   - share each page ZEOconnect may use (••• menu, then Add connections, then ZEOconnect).

   Paste the token.
5. **Anthropic:** in the Console, Settings, then Service accounts. Create "zeoconnect", then an API key scoped to one workspace, with an expiry. Paste it.
6. **OpenAI:** in the Platform, your project, then a **service account** "zeoconnect". Give its key **Restricted** permissions and an expiry. Paste it.
7. **Supabase:** Account, then Access Tokens, then a **scoped** token limited to the projects ZEOconnect may use. Paste it.

**F. TikTok, last (only an application).**
1. At developers.tiktok.com, create a developer account and an app "ZEOconnect".
2. Add Login Kit and the Content Posting API. Redirect URL: `https://connect.zeo.ac/connections/tiktok/callback`.
3. Add the sandbox and your account as a target user.
4. Submit for app review and the Direct Post audit, knowing TikTok's rules may refuse an own-team tool.

**What you send back:** nothing by message. Every key and app secret is pasted into connect.zeo.ac, and ZEOconnect confirms each connection on its connections page. Only these are told to the Architect, as text:
- B2: which Workspace domain the project sits under;
- C2: the date LinkedIn's request was submitted;
- F4: the date TikTok's review was submitted.

The paste pages open when the Broker is live and intake is switched on (§5). Until then, parts A to D and F can be done, and their secrets kept in the provider consoles.

## 7. Questions for the operator (through the Architect)

1. Which Workspace domain is the Google project under?
2. Is the YouTube channel owned directly by your Workspace account, or by a Brand Account? A Brand Account may not work with an Internal app.
3. Which Notion pages, BigQuery datasets and Supabase projects may ZEOconnect use? Those become the shares and scopes in E4, B5 and E7.
