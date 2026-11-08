# Setup section 8: connecting your accounts to ZEOconnect

**For:** Rod, in the setup session. **Written:** 2026-10-12. **From:** connections plan draft 2 (org `9baec19e`, approved by the Architect in `ans_efa959e44e6f9217`), with his four fixes. Every console path below was checked on 2026-10-12 against the provider's current official documentation, which is linked beside it. Where the documentation doesn't name a button, this says so.

**The rule for every secret:** paste it only into connect.zeo.ac's paste page. Never email it, put it in chat, or send it to a seat. "Paste" below always means that page.

**Two kinds of step:**
- **NOW:** you can do it today. It registers apps, and nothing secret leaves the provider's console.
- **WHEN THE PASTE PAGE IS LIVE:** do it in the same sitting as pasting, because some secrets are shown only once. The Architect tells you when ZEOconnect's Broker is live and the paste page is open.

## Your answers (fill in during the session)

- The Workspace domain the Google project sits under: ____________________
- The YouTube channel is owned directly by your Workspace account (yes / no, it's a Brand Account): ______
- Notion pages ZEOconnect may use: ____________________
- BigQuery datasets ZEOconnect may read: ____________________
- Supabase projects ZEOconnect may use: ____________________

## A. The policy pages (NOW, 5 minutes)

1. Read and approve `/privacy`, `/terms` and `/data-deletion` on connect.zeo.ac. They name Dreamhuggers PTE LTD (Singapore) as the operator, and `privacy@zeo.ac` as the contact. That address already forwards to your inbox, and there's nothing to verify.

## B. Google: one Internal app for every Google service

Sign in as your **Workspace** account, not a personal Gmail account.

**NOW:**
1. **YouTube on.** Admin console (admin.google.com): Menu > Apps > Additional Google services > YouTube.
   - Click **Service status**.
   - Pick your organizational unit on the left, choose **On**, and click **Save** (or **Override** if it shows Inherited).
   - Docs: https://knowledge.workspace.google.com/admin/users/access/turn-youtube-on-or-off-for-users
2. **Project.** Cloud console (console.cloud.google.com): Menu > IAM & Admin > **Create a Project**.
   - Name it "ZEOconnect".
   - In **Location**, click **Browse**, select your Workspace organization, then **Select**, then **Create**.
   - If the organization isn't listed, you aren't signed in with the Workspace account. You need the Project Creator role.
   - Docs: https://developers.google.com/workspace/guides/create-project
3. **APIs.** In that project: APIs & services > **Library**. Search for each API, open it, and click **Enable**:
   - Gmail API, Google Drive API, Google Calendar API;
   - Google Docs API, Google Sheets API, Google Slides API;
   - YouTube Data API v3, YouTube Analytics API;
   - BigQuery API;
   - Generative Language API.

   Docs: https://support.google.com/googleapi/answer/6158841
4. **Consent screen.** Menu > **Google Auth platform** > **Branding**, then **Get Started**. The wizard asks, in order:
   - App Information: "ZEOconnect", and your support email;
   - **Audience: Internal**;
   - Contact Information: your email;
   - Finish, then **Create**.

   Docs: https://developers.google.com/workspace/guides/configure-oauth-consent
5. **Scopes.** Google Auth platform > **Data Access** > **Add or Remove Scopes**. Add:
   - `openid` and `.../auth/userinfo.email`;
   - `.../auth/youtube.upload`, `.../auth/youtube.readonly`, `.../auth/yt-analytics.readonly`;
   - `.../auth/gmail.send`, `.../auth/drive.file`, `.../auth/calendar.events`;
   - `.../auth/documents`, `.../auth/spreadsheets`, `.../auth/presentations`;
   - `.../auth/bigquery.readonly`.

   Then **Save**. Docs: same page as step 4.
6. **Trust internal apps.** Admin console: Security > Access and data control > **API controls**. Click **Settings** and tick **Trust internal apps**. You need the Service Settings administrator privilege.
   - Docs: https://knowledge.workspace.google.com/admin/apps/control-which-apps-access-google-workspace-data
7. **BigQuery access.** In the Cloud console, give your own account `roles/bigquery.dataViewer` and `roles/bigquery.jobUser`, on the datasets you listed above.
   - Docs: https://docs.cloud.google.com/bigquery/docs/access-control

**WHEN THE PASTE PAGE IS LIVE:**
8. **Client.** Google Auth platform > **Clients** > **Create Client**:
   - Application type **Web application**, named "ZEOconnect";
   - under **Authorized redirect URIs**, click **Add URI** and enter `https://connect.zeo.ac/connections/google/callback`;
   - **Create**.

   **The secret is shown in full only once.** Paste the client ID and secret straight away.
   - Docs: https://developers.google.com/workspace/guides/create-credentials
9. **Gemini key.** In Google AI Studio (aistudio.google.com):
   - Dashboard > Projects > **Import projects**, select "ZEOconnect", then **Import**;
   - API Keys > **Create API key** in that project. New keys are restricted to the Gemini API by default;
   - paste it.

   Docs: https://ai.google.dev/gemini-api/docs/api-key

## C. LinkedIn

**NOW:**
0. **The company Page, if Dreamhuggers PTE LTD (Singapore) has none yet.** On desktop or iOS (not Android):
   - LinkedIn > **For Business** > **Create a Company Page**, pick the type, and enter "Dreamhuggers PTE LTD";
   - tick the verification box, then **Create page**.

   LinkedIn requires your account to have more than one connection and to be at least one day old. It may ask you to verify your workplace by work email.
   - Docs: https://www.linkedin.com/help/linkedin/answer/a543852 and https://www.linkedin.com/help/linkedin/answer/a726850
1. **App 1, "ZEOconnect", for your personal profile.** developer.linkedin.com > **My apps** > **Create app**:
   - **App name** "ZEOconnect", **LinkedIn Page** "Dreamhuggers PTE LTD";
   - **Privacy policy URL** `https://connect.zeo.ac/privacy`;
   - **Upload a logo**, tick the terms, then **Create app**.

   Then:
   - on the **Products** tab, add **Share on LinkedIn**. That lets ZEOconnect post as you;
   - on the **Auth** tab, add the redirect URL `https://connect.zeo.ac/connections/linkedin/callback`.

   Docs: https://www.linkedin.com/help/linkedin/answer/a1667239 and https://learn.microsoft.com/en-us/linkedin/shared/authentication/authorization-code-flow
2. **App 2, "ZEOconnect Pages", for the company Page.** Create a **second, new** app the same way, **with no products added**. LinkedIn greys out the Community Management API on any app that already has another product, and a rejected app can't apply again. Then:
   - **Settings** tab > **Verify** > **Generate URL** > **Copy URL**. Open that link as the Page's super admin (that's you), and approve. The link lasts 30 days, and an approval can't be undone.
   - **Products** tab: request the **Community Management API** (Development tier first). Fill in the access form with a business email on the organization's own domain; personal email fails.
   - **Auth** tab: add the redirect URL `https://connect.zeo.ac/connections/linkedin-pages/callback`.
   - Write the date you submitted it here: ____________

   Docs: https://www.linkedin.com/help/linkedin/answer/a1665329 and https://learn.microsoft.com/en-us/linkedin/marketing/community-management-app-review

**WHEN THE PASTE PAGE IS LIVE:** paste App 1's client ID and secret (Auth tab), and App 2's once LinkedIn approves it.

## D. Meta: Instagram, Threads and Facebook Pages

**NOW:**
1. **Developer account.** developers.facebook.com/async/registration: **Next**, then the phone and email codes, then your occupation.
   - Docs: https://developers.facebook.com/docs/development/register
2. **The app.** developers.facebook.com/apps/creation/:
   - App details: "ZEOconnect".
   - **Use cases**: add **Manage everything on your Page**, **Manage messaging and content on Instagram**, and **Access the Threads API**. Meta greys out use cases that can't be combined; if one is greyed out, tell the Architect.
   - **Business**, then **Go to dashboard**.

   Docs: https://developers.facebook.com/docs/development/create-an-app/
3. **Instagram.** In the Instagram use case:
   - left menu **API setup with Instagram Login** > **Add all required permissions**;
   - add the **Redirect URL** `https://connect.zeo.ac/connections/instagram/callback` > **Save**.

   Docs: https://developers.facebook.com/docs/development/create-an-app/instagram-use-case
4. **Threads.** In the Threads use case's settings:
   - valid OAuth redirect URI `https://connect.zeo.ac/connections/threads/callback`;
   - Data Deletion Requests URL `https://connect.zeo.ac/data-deletion`.

   Then:
   - **App roles > Roles > Add People > Threads Tester**, and add your Threads account;
   - accept it in Threads: Account Settings > **Website permissions**.

   Docs: https://developers.facebook.com/docs/development/create-an-app/threads-use-case and https://developers.facebook.com/docs/threads/get-started
5. **Facebook Pages.** In the Pages use case, add the redirect URL `https://connect.zeo.ac/connections/facebook/callback`.
6. **Instagram tester.** Meta's current docs don't describe adding an Instagram tester. You're the app's admin, and Meta's Standard Access covers app-role users, so this step may not be needed. If Instagram refuses at connect time, the Architect will bring you the fix.
7. **Settings and publishing.** Dashboard **Settings > Basic**:
   - Privacy Policy URL `https://connect.zeo.ac/privacy`;
   - Terms of Service URL `https://connect.zeo.ac/terms`;
   - User Data Deletion `https://connect.zeo.ac/data-deletion`;
   - an App Icon.

   Then left menu **Publish**: check its "Go live" list, and click **Publish**.
   - Docs: https://developers.facebook.com/documentation/development/create-an-app/app-dashboard

**WHEN THE PASTE PAGE IS LIVE:** paste the app ID and app secret (Settings > Basic).

## E. Keys you create and paste (WHEN THE PASTE PAGE IS LIVE, 2 to 5 minutes each)

Each key is shown only once, so create it in the same sitting as pasting.

1. **HubSpot** (super admin, or a user with Developer tools access):
   - **Development** > **Keys** > **Service keys** > **Create service key**, named "ZEOconnect";
   - **Add new scope** for each of: `crm.objects.contacts.read`, `crm.objects.contacts.write`, `crm.objects.companies.read`, `crm.objects.companies.write`, `crm.objects.deals.read`, `crm.objects.deals.write`, `crm.objects.owners.read`;
   - **Update**, then **Create**, and confirm. Paste it.

   Service keys are in public beta since February 2026. Docs: https://developers.hubspot.com/docs/apps/developer-platform/build-apps/authentication/account-service-keys
2. **Kit:** Account settings > **Developer** tab (app.kit.com/account_settings/developer_settings) > **Add a new key**, named "ZEOconnect". Paste it.
   - Docs: https://developers.kit.com/api-reference/authentication
3. **Bluesky:** in the app, Settings > **Privacy and security** > **App passwords** > **Add app password**, named "ZEOconnect". Paste it.
   - Bluesky's own docs only show the 2023 path, Settings > Advanced > App Passwords, so if the first path isn't there, look under Advanced.
   - Docs: https://bsky.social/about/blog/5-19-2023-user-faq
4. **Notion** (as Workspace Owner):
   - app.notion.com/developers/connections > **Build** > **Internal connections** > **Create a new connection**, named "ZEOconnect", in your workspace;
   - on its **Configuration** tab, set the capabilities: Read, Update and Insert content; Read and Insert comments; user information without email;
   - copy the token, and paste it;
   - then share each page you listed above: in the page, **•••** > **Connections** > **+ Add connection** > ZEOconnect.

   Docs: https://developers.notion.com/guides/get-started/internal-connections
5. **Anthropic** (organization admin):
   - **Settings → Service accounts** (platform.claude.com/settings/service-accounts): create one named "zeoconnect", and add it to your workspace. The docs don't name the buttons on that page;
   - then **Settings → API keys** > **Create key**: name it, choose an expiration, set **Linked account** to the service account, and scope it to that one workspace;
   - paste it.

   Docs: https://platform.claude.com/docs/en/get-api-key and https://platform.claude.com/docs/en/manage-claude/authentication
6. **OpenAI** (organization or project owner):
   - in your project, **Members** > **+ Service account**, named "zeoconnect". Its key is shown once: copy it;
   - then, in the project's **API keys** settings, change that key's permissions to **Restricted**. It starts with All permissions, and the creation dialog doesn't offer the choice;
   - paste it.

   Docs: https://help.openai.com/en/articles/9186755 and https://help.openai.com/en/articles/8867743 (these two pages couldn't be read automatically, so the path comes from their search summaries).
7. **Supabase:** supabase.com/dashboard/account/tokens. Create a **scoped** token (not "Create legacy token"):
   - **Resources:** the projects you listed above;
   - **Permissions:** read only, unless a project needs writes;
   - **Expiry:** up to 1 year;
   - review and create it. Paste it.

   Docs: https://supabase.com/docs/guides/platform/personal-access-tokens

## F. TikTok, last (NOW, only an application; it may be refused)

1. developers.tiktok.com: profile icon > **Manage apps** > **Connect an app**. Choose the owning organization, then the app details:
   - name "ZEOconnect";
   - a 1024×1024 icon;
   - Terms `https://connect.zeo.ac/terms` and Privacy `https://connect.zeo.ac/privacy`, under URL verification.

   Docs: https://developers.tiktok.com/doc/getting-started-create-an-app
2. **Add products:** Login Kit and Content Posting API. In Login Kit's configuration, add the redirect URI `https://connect.zeo.ac/connections/tiktok/callback`.
   - Docs: https://developers.tiktok.com/doc/login-kit-web
3. **Sandbox:** **Sandbox** > **Create Sandbox** > **Confirm** > **Apply changes**. Then **Sandbox settings** > **Target users** > **Add account**, with your TikTok account.
   - Docs: https://developers.tiktok.com/doc/add-a-sandbox
4. **Review:**
   - verify URL ownership;
   - in the App review section, add 1 to 5 demo videos, **Save**, then **Submit for review**;
   - turn on Direct Post, and apply for its audit at https://developers.tiktok.com/application/content-posting-api.
   - Write the date here: ____________

   TikTok's own guidelines call an own-team upload tool unacceptable, so a refusal is likely. Nothing else waits on TikTok.

## What you send back

No secrets, ever, by any message. Only the filled-in lines above go to the Architect as text: the Workspace domain, the YouTube channel answer, the Notion, BigQuery and Supabase lists, and the LinkedIn and TikTok submission dates.
