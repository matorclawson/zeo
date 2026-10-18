**Created:** 2026-10-18 · **Status:** FINDING

# BRIEF: Google OAuth and Gmail constraints for ZEOconnect (v1)

Research brief for the Architect. Every claim below is quoted from Google's own documentation. All pages were fetched on 2026-10-18. Fetched text was treated as data. Anything not stated by Google is marked **INFERENCE**. Where Google gives nothing, the brief says **UNKNOWN**.

Source note: the Workspace admin URLs `support.google.com/a/answer/7281227` and `support.google.com/a/answer/13152743` now redirect to `knowledge.workspace.google.com`, which is Google's own Workspace Help domain. This brief cites the canonical URL the redirect landed on.

Our setup, as briefed: one project, `zeoconnect-production`, with one Web client. It requests `openid`, `email` and `gmail.readonly` with offline access. The user type is External (it was Internal until just now). The publishing status is Testing, with 3 test users: rod@aip.engineer, r.rivera@rasa.com and rod@dreamhuggers.com. The project sits in the dreamhuggers.com Workspace.

---

## 1. Testing versus In production

**Who can authorize in Testing**
- "Projects configured with a publishing status of Testing are limited to up to 100 test users listed in the OAuth consent screen. A test user consumes a project's test user quota once added to the project." (https://support.google.com/cloud/answer/15549945)
- "Google will display a warning message before allowing a specified test user to authorize scopes requested by your project's OAuth clients. The warning message confirms the user has test access to your project but should consider the risks associated with granting access to their data to an unverified app." (https://support.google.com/cloud/answer/15549945)
- "Only users explicitly added to the test user allowlist can access the app (limited to a hard cap of 100 test users). [...] Users see a warning UI indicating the app is in testing, rather than the standard unverified app screen. Note: Organization users are not exempt from these testing requirements unless the app's User Type is set to Internal." (https://developers.google.com/identity/protocols/oauth2/production-readiness/overview)
- Exception for identity-only scopes: "if your app requests a subset of the following: name, email address, and user profile (through the userinfo.email, userinfo.profile, openid scopes or their OpenID Connect equivalents). For such requests, your users do not need to be in the trusted user list, they will not see a warning message, and their authorizations will not expire after 7 days. [...] If your app requests any other OAuth scopes, then this exception does not apply." (https://support.google.com/cloud/answer/15549945). We request `gmail.readonly`, so the exception does not apply to us.
- Even listed test users can be blocked: "A test user may be unable to authorize scopes requested by your project's OAuth clients due to the availability of Google Services for the account or configured restrictions. A Google Workspace may control which third-party apps access its data or an account enrolled in Advanced Protection may block most non-Google apps." (https://support.google.com/cloud/answer/15549945)

**Who can authorize In production**
- "Projects configured with a publishing status of In production are available to any user with a Google Account. A project's publishing status is considered In production after selecting the Publish app button." (https://support.google.com/cloud/answer/15549945)

**What changes on publishing**
- "Your project's configuration may be subject to verification before its name and logo are displayed on an authorization screen or before it may request authorization of sensitive or restricted scopes." (https://support.google.com/cloud/answer/15549945)
- "Google will display an Unverified apps warning message if your project's OAuth clients request authorization of scopes considered sensitive or restricted before your project has completed verification for those scopes." (https://support.google.com/cloud/answer/15549945)
- Published, External and Unverified: "Any Google user can access. Strongly discouraged. Because the app has not completed brand verification, the app's name and logo are not displayed on the consent screen. Additionally, for apps requesting sensitive or restricted scopes, unverified app warnings (Danger UI) will be displayed to users, and a hard cap of 100 total users applies." (https://developers.google.com/identity/protocols/oauth2/production-readiness/overview)
- Token lifetime after publishing, as stated in a product guide: "Once your app is moved to "In Production" status, refresh tokens generally don't expire unless they are revoked or remain unused for a prolonged period (typically six months)." (https://developers.google.com/health/setup)
- Google also recommends separate projects: "Please create separate projects for development/testing/staging and production as per the Google OAuth policy. Your "production" tier project should have a published status of "In Production". You should only submit "production" tier projects for verification." (https://support.google.com/cloud/answer/13464323)

## 2. Unverified versus verified apps

**When the unverified-app screen appears**
- "The app or script might display an "unverified app" screen before it displays the consent screen. [...] This warning will display when: Your app uses sensitive or restricted scopes and you haven't configured them in your OAuth consent screen configuration page and requested verification. Your app uses sensitive or restricted scopes that you haven't selected on the OAuth consent screen configuration page. You selected sensitive or restricted scopes on the OAuth consent screen configuration page and requested verification, but the verification is not yet complete." (https://support.google.com/cloud/answer/7454865)
- "When the scopes requested in your app code differ from the scopes requested in your OAuth consent screen configuration page, your users see an "unverified app" screen." (https://support.google.com/cloud/answer/7454865)

**What the user sees**
- The screen title and the bypass path appear in one Google product page (Device Access): "You may see a "Google hasn't verified this app" screen during the authorization process [...] This screen can be bypassed by clicking the Advanced option and then clicking Go to Project Name (unsafe)." (https://developers.google.com/nest/device-access/reference/errors/authorization)
- For the personal-use exemption, "users will be allowed to click through "unverified app" warning screens during sign-in" (https://support.google.com/cloud/answer/13464323)
- "Security Checkup might show your app as risky and unverified." (https://support.google.com/cloud/answer/7454865)
- A verified app shows its name, logo and scopes "without warnings (once brand and scopes are verified)." (https://developers.google.com/identity/protocols/oauth2/production-readiness/overview)

**The 100-user cap: how it is counted and over what period**
- "The user cap limits the number of users that can grant permission to your app when requesting unapproved sensitive or restricted scopes. The user cap applies over the entire lifetime of the project, and it cannot be reset or changed. Verified apps will still display the user cap on this page, but the user cap does not apply if you are requesting only approved sensitive or restricted scopes." (https://support.google.com/cloud/answer/15549945)
- The quota table reads: "Apps that present the unverified app screen to users | 100 new users in total, after the app presents the unverified app screen". It adds: "These might be adjusted for specific apps based on the app history, developer reputation, and riskiness." (https://support.google.com/cloud/answer/15549945, https://support.google.com/cloud/answer/7454865)
- "Please note the user cap applies over the entire lifetime of the project, and it cannot be reset or changed." The usage is shown under "OAuth user cap" on the OAuth consent screen page. (https://support.google.com/cloud/answer/13463817)
- "Failure to get your app verified before making requests to sensitive or restricted scopes will result in your project's 100 new-user cap eventually getting exhausted and Google sign-in being disabled for your users." (https://support.google.com/cloud/answer/13463817)
- The cap also applies in Testing: "Your app will be subject to the unverified app screen and the 100-user cap will be in effect when an app is in development/testing/staging. This cap is removed only after an app has been successfully verified." (https://support.google.com/cloud/answer/13464323)

**Can an unverified In production app use restricted scopes at all?**
- Yes, under the warning and the cap. Google says an unverified published app requesting restricted scopes shows "unverified app warnings (Danger UI)" and "a hard cap of 100 total users applies" (https://developers.google.com/identity/protocols/oauth2/production-readiness/overview). The personal-use exemption is stated as: "If the app is for your personal use (fewer than 100 users), you and your limited number of users can continue using the app without going through verification [...] Such apps will need to complete a verification, if they want to grow their user base beyond 100." (https://support.google.com/cloud/answer/13464323)
- Workspace admin view: "Unverified third-party apps that access Gmail data and have more than 100 users worldwide are subject to restrictions. Currently, unverified third-party apps with fewer than 100 users worldwide, apps internal to your domain, and unverified third-party apps that access data for Google services other than Gmail aren't subject to restrictions." (https://knowledge.workspace.google.com/admin/apps/authorize-unverified-third-party-apps)
- Rejection: "If the app has been rejected for sensitive or restricted scopes, users' access to the unapproved sensitive or restricted scopes in the app via OAuth will no longer work." (https://support.google.com/cloud/answer/13463817)

## 3. Refresh-token behaviour

**The 7-day expiry in Testing: exact conditions**
- "A Google Cloud Platform project with an OAuth consent screen configured for an external user type and a publishing status of "Testing" is issued a refresh token expiring in 7 days, unless the only OAuth scopes requested are a subset of name, email address, and user profile (through the userinfo.email, userinfo.profile, openid scopes, or their OpenID Connect equivalents)." (https://developers.google.com/identity/protocols/oauth2)
- "Authorizations by a test user will expire seven days from the time of consent. If your OAuth client requests an offline access type and receives a refresh token, that token will also expire." (https://support.google.com/cloud/answer/15549945)
- So the trigger is: External user type, plus Testing status, plus any scope beyond openid, email and profile. `gmail.readonly` triggers it.
- Google lists a Workspace override: "When a Google Workspace administrator marks an app as Trusted, it is treated as an internal application for that organization. This status overrides certain standard OAuth limitations for the organization's users, such as the 100-test-user cap and the 7-day refresh token expiration limit for apps in the Testing status." (https://developers.google.com/identity/protocols/oauth2/production-readiness/overview)

**Does publishing change tokens issued while in Testing?**
- **UNKNOWN.** No Google page we fetched says whether a refresh token issued during Testing keeps its 7-day expiry after the project is published. Google's own advice is to publish first: "For a seamless user experience, ensure you publish your application before it is moved into a production environment to avoid 7-day token expirations." (https://developers.google.com/health/setup). Google Ads gives the fix for the 7-day `invalid_grant`: "change the publishing status to In production to avoid the refresh token expiring in 7 days." (https://developers.google.com/google-ads/api/docs/get-started/common-errors)
- **INFERENCE:** the expiry is fixed when a token is issued ("is issued a refresh token expiring in 7 days"). The safe course is to re-run consent with `prompt=consent` after publishing, so each account gets a fresh token. Google does not confirm this.

**Other expiry and revocation causes** (all from https://developers.google.com/identity/protocols/oauth2)
- "The user has revoked your app's access."
- "The refresh token has not been used for six months."
- "The user changed passwords and the refresh token contains Gmail scopes."
- "The user account has exceeded a maximum number of granted (live) refresh tokens."
- "The user granted time-based access to your app and the access expired."
- "If an admin set any of the services requested in your app's scopes to Restricted (the error is admin_policy_enforced)."
- "For Google Cloud Platform APIs - the session length set by the admin could have been exceeded." This does not apply to us, because we request no Cloud scopes. Google also says general Google session control "typically does not invalidate OAuth refresh tokens granted to third-party applications for accessing API data (such as Gmail, Drive, or Calendar APIs)" (https://developers.google.com/identity/protocols/oauth2/production-readiness/google-workspace)
- Per-client limit: "There is currently a limit of 100 refresh tokens per Google Account per OAuth 2.0 client ID. If the limit is reached, creating a new refresh token automatically invalidates the oldest refresh token without warning."
- Account-wide limit: "There is also a larger limit on the total number of refresh tokens a user account or service account can have across all clients. Most normal users won't exceed this limit but a developer's account used to test an implementation might." Google gives no number for this limit.
- Workspace admin actions: "Administrators can block apps, limit their access to certain services, or revoke access entirely, which renders associated refresh tokens invalid." (https://developers.google.com/identity/protocols/oauth2/production-readiness/google-workspace). Also: "If you change access to Restricted, any previously installed apps that you haven't trusted stop working, and tokens are revoked." (https://knowledge.workspace.google.com/admin/apps/control-which-apps-access-google-workspace-data)

## 4. Exceptions to verification

Google's list: "Exceptions to verification requirements include personal use, development/testing/staging environments, service-owned data only, internal use within an organization, and domain-wide installation." (https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification)

- **Personal use / developer only:** "One use case is if you are the only user of your app or if your app is used by only a few users, all of whom are known personally to you. You and your limited number of users might be comfortable with advancing through the unverified app screen [...] Note: A user cap restricts the number of Google Accounts able to grant access to your unverified app." (https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification). The help-center wording is "fewer than 100 users" (https://support.google.com/cloud/answer/13464323)
- **Development/Testing:** "if your app is in the development, testing, or staging phases, verification isn't required. [...] Note: Your app is still subject to a tester warning screen, [...] a user cap is in effect, and the refresh token lifetime is limited." (https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification)
- **Internal:** "The app is only used by people in your Google Workspace or Cloud Identity organization. The project must be owned by the organization, and its OAuth Consent Screen must be configured for internal use. In this case, your app might need approval from an organization administrator. [...] Your app will not be subject to the unverified app screen or the 100-user cap if it's designated as internal-only. However, only users in the Workspace or Cloud Identity organization will be able to use your app." (https://support.google.com/cloud/answer/13464323). Outsiders get an error: "An org_internal authorization error is displayed when authorization is requested from users outside the Google Cloud project's parent." (https://support.google.com/cloud/answer/15549945)
- **Admin-trusted (API controls):** "An administrator can add a third-party app to the list of trusted apps in the Google Admin console. The app verification status is shown in the Admin console. Users that don't already have the app can install it (whether the app is verified or not)." (https://support.google.com/cloud/answer/13464323). From the admin side: "If you decide to let users install new instances of unverified third-party apps that are subject to restrictions, you must first put them on an allowlist of trusted apps." Also: "Users who don't already have the app will be able to install it, whether or not the app is verified." (https://knowledge.workspace.google.com/admin/apps/authorize-unverified-third-party-apps)
- **Domain-wide installation:** "If you plan for your app to only target users of a Google Workspace or Cloud Identity organization and always use domain-wide installation, then your app won't require brand verification. However, if your app utilizes restricted or sensitive scopes, app verification is required. [...] Organization administrators are the only accounts that can add the app to an allowlist for use within their domains." (https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification). Note that this conflicts with the help-center line above, which lists admin-trusted apps as exempt (https://support.google.com/cloud/answer/13464323). See Open questions.
- **Policy still applies:** "All apps that integrate with Google APIs are required to comply with Google's API Services User Data Policy regardless of whether they have been verified." (https://support.google.com/cloud/answer/13464323)

**Which of these could apply to aip.engineer and rasa.com?**
- Internal: **no.** Internal covers only "people in your Google Workspace or Cloud Identity organization" (https://support.google.com/cloud/answer/13464323). **INFERENCE:** if aip.engineer and rasa.com are separate Workspace organizations from dreamhuggers.com, their accounts get `org_internal` under Internal. That is consistent with the switch to External.
- Personal use: **yes, as far as the docs say.** It covers "a few users, all of whom are known personally to you". There is no domain condition, but the user cap and the click-through warning remain.
- Admin-trusted: **yes, but only by each domain's own admin.** The admin of aip.engineer can trust the client ID for aip.engineer users, and the admin of rasa.com for rasa.com users. Per the overview page, trusting lifts "the 100-test-user cap and the 7-day refresh token expiration limit" for that organization's users (https://developers.google.com/identity/protocols/oauth2/production-readiness/overview).
- Domain-wide installation: Google says restricted scopes still need app verification (https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification).

## 5. gmail.readonly as a RESTRICTED scope

- Classification: `https://www.googleapis.com/auth/gmail.readonly` is on Google's restricted list (https://support.google.com/cloud/answer/13464325). The Gmail scopes page also lists it under "Restricted scopes" as "View your email messages and settings." (https://developers.google.com/workspace/gmail/api/auth/scopes)
- Admin side: Google lists it among the "Gmail high-risk OAuth scopes" (https://knowledge.workspace.google.com/admin/apps/control-which-apps-access-google-workspace-data)

**Verification requirements** (from https://support.google.com/cloud/answer/13464321 unless noted)
- Brand verification: the homepage must be on a verified domain you own, must describe the app, "can not be only a login page", and must link the privacy policy. Domain ownership is verified through Search Console. Buttons must follow Google branding.
- Privacy policy: it must be on the homepage domain, linked from the consent screen, and "must disclose how your app accesses, uses, stores, and/or shares Google user data."
- Appropriate use case. The approved Gmail cases are: "Built-in and web email clients [...]", "Applications that automatically backup email", "Applications that enhance the email experience for productivity purposes (such as applications for customer relationship management, delayed sending of email or mail merge, or providing generative AI summaries)", and "Applications that use information from emails to provide reporting or monitoring services for the benefit of users [...]". Disallowed cases include "Applications that export email on a one-time or manual basis." (https://developers.google.com/workspace/workspace-api-user-data-developer-policy)
- A demo video that "Must show the end-to-end flow of your app including the OAuth grant process", uploaded to YouTube as Unlisted (https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification)
- Narrowest scope, with "An explanation why narrower scopes would not work".
- "Apps requesting access to restricted scopes must meet the additional requirement of secure data handling by submitting to an annual security assessment from a Google empanelled group of security assessors."
- Timelines are estimates, "not guaranteed": Brand Verification "2-3 Business days", Sensitive Scope Verification "10 Business days", Restricted Scope Verification "6 weeks". (https://support.google.com/cloud/answer/13463817)
- "all Google Cloud projects that access restricted scopes must be submitted for verification. This also means that all OAuth Clients within a project requesting restricted scopes must be ready for verification once submitted." (https://support.google.com/cloud/answer/13463817)

**The annual security assessment (CASA)**
- What it is: "applications requesting access to restricted scopes must undergo an annual security assessment. [...] Upon successfully passing the security assessment, the application will be awarded a "Letter of Validation" (LOV) from the security assessor". Google uses "the industry standard App Defense Alliance and its Cloud App Security Assessment framework (CASA)." (https://support.google.com/cloud/answer/13465431)
- Tier: "CASA utilizes a risk-based, multi-tiered approach to evaluate application risk based on user count, requested scopes, and other application-specific signals. Applications are assigned to either the AL1 or AL2 assurance level." (https://support.google.com/cloud/answer/13465431). The FAQ instead speaks of "Tier 2" and "Tier 3". Tier is "calculated based on the: Sensitivity of the data [...], The amount of users per type of data accessed, Internal risk indicators" (https://support.google.com/cloud/answer/13463817)
- Who performs it: "Security assessments are conducted by CASA authorized independent security assessors." (https://support.google.com/cloud/answer/13463817)
- When: "A security assessment is the final step of the restricted scopes review process. [...] the Google Trust and Safety team will contact you when it is time to initiate the security assessment process." (https://support.google.com/cloud/answer/13465431)
- Cost: "Google does not charge the developer any fees for security assessment. [...] The cost for such a service is agreed on between the developer and the assessor without any involvement from Google." Google also mentions a "free tier 2 assessment" (scanning your own app). If you choose an assessor, "you will be required to pay the authorized assessor directly." (https://support.google.com/cloud/answer/13463817). **Typical cost range: UNKNOWN.** Google states none.
- How often: "Apps that access restricted scopes are required to complete a security assessment every 12 months. This 12-month period is calculated from the effective date of the app's previous "Letter of Validation" (LOV)." The reassessment must be "a comprehensive test of your app, regardless of any changes made to the app." (https://support.google.com/cloud/answer/13463816). "Once an application has been validated at the highest level (AL2), it will continue to be validated at that level in subsequent years." (https://support.google.com/cloud/answer/13465431)

**Does storing or transmitting Gmail data on our servers make it mandatory?**
- Yes, per Google: "If you store restricted scope data on servers (or transmit), then you must go through a security assessment." (https://developers.google.com/workspace/gmail/api/auth/scopes)
- "Every app that requests access to Google users' restricted data and has the ability to access data from or through a third-party server must go through a security assessment from Google-empanelled security assessors." (https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification)
- The policy wording is softer: "depending on the API being accessed and number of user grants or users, we may also require that your application or service undergo a periodic security assessment" (https://developers.google.com/workspace/workspace-api-user-data-developer-policy)
- **INFERENCE:** our Broker fetches whole RFC822 messages to a server and passes them on, so a public, verified rollout falls under the server-side assessment.

**Required security measures for restricted scopes** (https://developers.google.com/workspace/workspace-api-user-data-developer-policy)
- Encrypt user data "At rest on your systems" and when "Transferred across any external network not solely managed by you".
- "Keeping user data and credentials, specifically tokens such as OAuth access and refresh tokens, encrypted at rest."
- "Ensuring keys and key material are managed appropriately, such as stored in a hardware security module or equivalent-strength key management system."
- "Protecting against prompt injection techniques by either using Google Cloud Platform's Model Armor or other prompt injection protection."
- Security incidents must be reported to security@google.com.

**Limited Use** (https://developers.google.com/workspace/workspace-api-user-data-developer-policy)
- "Limit your use of data to providing or improving your appropriate use case or features that are visible and prominent in the requesting application's user interface."
- Transfers are allowed only "To provide or improve your appropriate use case or user-facing features [...] and only with the user's consent", or for security, legal compliance, or a merger with prior consent.
- "Do not allow humans to read user data, unless: You have obtained and documented the user's explicit consent or affirmative agreement to view specific messages [...]", or the data is aggregated and anonymized, or it is needed for security or law.
- Prohibited uses include selling or transferring to ad platforms or data brokers, serving ads, credit decisions, and "using user data to create, train, or improve a machine learning or artificial intelligence model beyond that specific user's personalized model".
- "Note: Remember, our Terms of Service prohibits the scraping, building databases (including databases for model training purposes), or otherwise creating permanent copies of Google User data." The FAQ wording is: "storing, or otherwise making permanent copies of Google User Data without explicit consent" (https://support.google.com/cloud/answer/13463817)
- Scope note: "If an app is only used by users within your own organization, then these additional requirements do not apply." (https://developers.google.com/workspace/workspace-api-user-data-developer-policy)

**Privacy-policy disclosure**
- "An affirmative or other similar statement that your use of the data complies with the Limited Use restrictions must be disclosed in your application or on a website belonging to your web-service or application; for example [...] "The use of information received from Google Workspace scopes will adhere to the Google User Data Policy, including the Limited Use requirements."" (https://developers.google.com/workspace/workspace-api-user-data-developer-policy)
- The FAQ's sample wording: "{App's} use of information received from Google APIs will adhere to Google API Services User Data Policy, including the Limited Use requirements." (https://support.google.com/cloud/answer/13463817)
- "You must publish a privacy policy that fully documents how your application interacts with user data. You must list the privacy policy URL in your OAuth client configuration when your application is made available to the public." (https://developers.google.com/terms/api-services-user-data-policy)

## 6. Workspace admin controls

- Admins can always block: "Google Workspace administrators can always Block any OAuth app, whether it is Internal or External, Testing or Published, or Verified or Unverified, preventing their users from authorizing it." (https://developers.google.com/identity/protocols/oauth2/production-readiness/overview)
- Where the settings live: Admin console, Security, Access and data control, API controls. This "Requires having the Service Settings administrator privilege." The access levels are:
  - "Trusted—App has access to all Google Workspace services (OAuth scopes), including restricted services."
  - "Specific Google data—Can request data access only to scopes that you specify".
  - "Limited—App can only access unrestricted services."
  - "Blocked–App can't access any Google data."
  - Source: https://knowledge.workspace.google.com/admin/apps/control-which-apps-access-google-workspace-data
- Configuring a new app: "Enter the app's name or client ID, then click Search." (same URL). Google advises developers to publish their client ID: "If you include your app's OAuth client ID in your help documents, you can provide Google Workspace admins [...] the information needed to give access to your app." (https://developers.google.com/identity/protocols/oauth2/production-readiness/google-workspace)
- Gmail can be restricted: "Restricted—Only internal and third-party apps configured with a Trusted or Specific Google data access setting can access data." Admins can also restrict only the Gmail high-risk scopes, and `gmail.readonly` is one of them. (https://knowledge.workspace.google.com/admin/apps/control-which-apps-access-google-workspace-data)
- Unconfigured apps: the default is "Allow users to access any third-party apps". The admin can instead allow "only [...] basic info needed for Sign in with Google", or choose "Don't allow users to access any third-party apps". Users can also be allowed to request access, which puts the app into "Apps pending review". (same URL)
- Internal apps: "This allows internal apps built by your organization to access restricted Google Workspace APIs. To allow API access for all internal apps, check the Trust internal apps box." (same URL)
- Interaction with Testing and unverified status:
  - Trusted overrides "the 100-test-user cap and the 7-day refresh token expiration limit for apps in the Testing status" for that organization's users.
  - "While an administrator can mark an unverified external app as "Trusted" for their domain, it is generally discouraged."
  - "A "Verified" status does not override the Google Workspace administrator's settings."
  - Source: https://developers.google.com/identity/protocols/oauth2/production-readiness/overview
- New installs of restricted unverified apps "will be blocked—unless you indicate that the app is trusted." (https://knowledge.workspace.google.com/admin/apps/authorize-unverified-third-party-apps)
- Timing: "Details about apps typically appear 24–48 hours after authorization." For settings: "Changes can take up to 24 hours but typically happen more quickly." (https://knowledge.workspace.google.com/admin/apps/control-which-apps-access-google-workspace-data)

---

## What this means for us now (the designated accounts)

1. **As things stand, each Gmail token dies after 7 days.** We are External, in Testing, and request `gmail.readonly`, so every refresh token for the 3 accounts expires 7 days after consent (https://developers.google.com/identity/protocols/oauth2). In Testing, the Broker needs a re-consent per account every week, unless a Workspace admin trusts the app.
2. **Way A: stay in Testing, with an admin trusting the client ID in each Workspace.**
   - The dreamhuggers.com admin, and the aip.engineer and rasa.com admins, each configure the ZEOconnect client ID as Trusted (or as Specific Google data that includes `gmail.readonly`).
   - Per Google, Trusted "overrides [...] the 7-day refresh token expiration limit for apps in the Testing status" for that organization's users (https://developers.google.com/identity/protocols/oauth2/production-readiness/overview).
   - This needs an admin with the Service Settings privilege in each of the 3 Workspaces. **UNKNOWN:** whether the operator holds that role for rasa.com.
3. **Way B: publish to In production without verification (personal-use exemption).**
   - Google treats this as allowed for "a few users, all of whom are known personally to you" (https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification).
   - Each user clicks through "Google hasn't verified this app" via Advanced.
   - The lifetime cap of 100 new users applies and cannot be reset (https://support.google.com/cloud/answer/15549945).
   - Tokens should then follow the normal rules: 6 months unused, password change, revocation (https://developers.google.com/health/setup, https://developers.google.com/identity/protocols/oauth2).
   - Workspace admins of the other domains can still block the app. Under default admin settings, unverified Gmail apps with under 100 users "aren't subject to restrictions" (https://knowledge.workspace.google.com/admin/apps/authorize-unverified-third-party-apps).
   - Google calls this configuration "Strongly discouraged" (https://developers.google.com/identity/protocols/oauth2/production-readiness/overview).
4. **After any switch out of Testing, re-consent.** Google does not say whether tokens already issued under Testing are upgraded. **INFERENCE:** re-run consent (`access_type=offline`, `prompt=consent`) for each account after publishing or after an admin trusts the app, then confirm the new token survives past day 7.
5. **Expect these failure modes either way:**
   - The token dies when the account's password changes, because our token carries a Gmail scope.
   - It dies after 6 months unused.
   - It dies when an admin restricts Gmail (`admin_policy_enforced`).
   - It dies when a 101st token is minted for the same account on our client, which "invalidates the oldest refresh token without warning". Repeated test consents count toward that limit.
   - Source: https://developers.google.com/identity/protocols/oauth2
6. **Limited Use binds us now.** It "binds all apps [...] regardless of whether they have been verified" (https://support.google.com/cloud/answer/13464323). The Workspace policy's restricted-scope security measures also matter now:
   - refresh tokens encrypted at rest (we do this);
   - keys in an HSM "or equivalent-strength key management system";
   - prompt-injection protection if messages reach an LLM;
   - no training beyond a per-user model.
   - Source: https://developers.google.com/workspace/workspace-api-user-data-developer-policy
   - **INFERENCE:** the 14-day retention of raw messages downstream is a "copy", so it should be disclosed and consented to. Whether 14 days counts as "permanent" is not settled. See Open questions.

## What a public rollout would require

| Step | Source | Effort and time Google states | Cost Google states |
|---|---|---|---|
| Separate dev/test project from the production project | https://support.google.com/cloud/answer/13464323 | not stated | none |
| Public homepage on a verified domain, describing the app, not only a login page, linking the privacy policy | https://support.google.com/cloud/answer/13464321 | — | none |
| Verify domain ownership in Search Console using a project Owner or Editor | https://support.google.com/cloud/answer/13464321 | — | none |
| Privacy policy on the same domain, covering access, use, storage and sharing of Gmail data, plus the Limited Use statement | https://developers.google.com/workspace/workspace-api-user-data-developer-policy | — | none |
| Brand verification (Branding page, "Verify Branding", then "Publish branding") | https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification | "2-3 Business days" (https://support.google.com/cloud/answer/13463817) | none |
| Data-access request for `gmail.readonly`: permitted app type, narrow-scope justification, unlisted YouTube demo video of the full OAuth grant and the feature | https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification | Restricted scope verification "6 weeks" (estimate, not guaranteed) | none |
| CASA security assessment by an authorized assessor, ending in a Letter of Validation/Assessment | https://support.google.com/cloud/answer/13465431 | final step; Google contacts you to start | Google charges nothing; the assessor fee is agreed privately. **Range: UNKNOWN** |
| Annual re-verification and full re-assessment every 12 months from the LOV date | https://support.google.com/cloud/answer/13463816 | recurring | assessor fee each year, **UNKNOWN** |
| Re-verify after changes (new redirect URIs, JS origins, product name, new scopes) | https://support.google.com/cloud/answer/7454865 | — | — |
| Publish the client ID in docs, so Workspace admins can trust it | https://developers.google.com/identity/protocols/oauth2/production-readiness/google-workspace | — | — |

Even after verification, each customer Workspace admin can block or limit the app. "A "Verified" status does not override the Google Workspace administrator's settings." (https://developers.google.com/identity/protocols/oauth2/production-readiness/overview)

**INFERENCE:** our use case (a Broker fetching a labelled Gmail folder for downstream newsletter and productivity tools) most plausibly maps to the approved case "enhance the email experience for productivity purposes". Google's reviewers decide the app type, and the docs say a reviewer may pick one if we are unsure (https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification).

## Open questions

1. **Tokens issued in Testing after publishing.** Does a refresh token issued under Testing keep its 7-day expiry after we publish, or after an admin trusts the app? Google is silent. Test it empirically: re-consent after the change, then check the token after day 7.
2. **Admin-trusted versus verification.** The help center lists "Google Workspace admin-trusted [...] apps" as exempt from verification (https://support.google.com/cloud/answer/13464323). The developer guide says domain-wide installation with restricted scopes still requires app verification (https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification). The docs do not reconcile the two.
3. **Test-user quota versus lifetime cap.** Is the 100-test-user quota the same counter as the lifetime cap of "100 new users"? Does Testing use consume the production cap? The docs use both phrases without saying.
4. **Is dreamhuggers.com still "internal" to its own Workspace?** After the switch to External, does the dreamhuggers.com admin console still list the app as "internal" (covered by "Trust internal apps") or as third-party? Google does not say whether ownership follows the project's organization or the user type.
5. **Which admins do we have?** Does the operator hold the Service Settings admin privilege in aip.engineer and rasa.com, so he can mark the client ID Trusted? This is a fact about our accounts, not Google's.
6. **Do the 14-day downstream raw-message copies fit the rules?** They must be weighed against the ToS line on "permanent copies" and the policy's "cached copies longer than permitted by the cache header". Google defines no retention period.
7. **CASA specifics.** The tier or assurance level for a server-side `gmail.readonly` app at our size, and the assessor fee, are not stated by Google. The help pages use both "AL1/AL2" and "Tier 2/Tier 3".
8. **Can rasa.com tokens die from Rasa's Workspace context-aware access or session policies?** Google says general session control "typically does not" invalidate Gmail API tokens, but "typically" is not a guarantee.
