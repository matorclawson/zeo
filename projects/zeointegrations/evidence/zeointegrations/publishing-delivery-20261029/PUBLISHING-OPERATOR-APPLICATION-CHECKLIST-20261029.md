# Publishing: operator-only application cards

**Created:** 2026-10-29 · **Last updated:** 2026-10-29 · **Status:** PREPARATION; NONE SUBMITTED

sow: existing zeointegrations-SOW-02 coordination; new publishing SOW allocated by actual Architect ans_92b72d953735a1f5, runtime-minted id pending. This implements ruling4's checklist requirement. The operator alone submits external reviews. These are internal preparation cards, not external-facing form text; they do not waive the outside-publication stop. Show one operator card at a time when its client is actually ready.

No credentials, cookies, tokens or secrets go in cards, screencasts, messages or source. External material uses the appropriate product/channel branding and no internal machinery, source paths, SOW/Council/seat labels or internal repo names.

## Common release gate

Before a card is actionable, receiving owner must attach: the working client/version and its offline qualification receipt; exact operations and minimal scope list; actual operator-owned app/account identifiers supplied through the approved custody path; publicly accessible product/site/privacy/data-deletion/callback information as required by that vendor; and a redacted end-to-end OAuth/publish demo using only the authorized account. Do not submit a generic “all permissions” request or claim a mock demo is a live integration.

Review duration below is vendor guidance where verified, never a committed launch date. Account ownership, business verification, app review, OAuth verification and production tier access are different steps.

## Meta: Instagram first

**When needed:** after Instagram professional-account client is functional, before authorization/publication for people outside permitted app-role/tester access; proposed client review-ready31Oct–2Nov, subject to real delays. Not ready to submit today.

**Concrete packet:** operator-controlled Meta app with the Instagram use case; selected login route; eligible Business/Creator account; validated OAuth redirect/callback and required public policy/deletion URLs; minimal publishing-permission justification mapped to actual create-container/status/publish calls; redacted video showing account authorization, selected media/caption, processing and published result in that account; requested app access level and any business-verification evidence the app dashboard requires.

For the proposed Instagram Login first slice, the official Meta collection lists instagram_business_basic and instagram_business_content_publish. Do not add messaging/comment permissions merely because they appear in the sample collection. If choosing Facebook Login instead, the official collection lists instagram_basic, instagram_content_publish, pages_show_list and pages_read_engagement and requires linked Page; treat that as a different flow, not an unnoticed scope substitution. Stories require business eligibility. Final permission panel must match the exact implemented/versioned route.

**Open prerequisite:** main Meta spec was429/inaccessible; current image/carousel/publishing caps and exact dashboard review access remain to be attached before submission. No usual review duration verified; do not promise7days.

[Primary Meta collection](https://www.postman.com/meta/instagram/documentation/6yqw8pt/instagram-api?entity=request-23987686-66f145c2-29b1-4d97-afbd-5710369027c0)

## Meta: Facebook Pages

**When needed:** after the Page/Reel client is functional, before real accounts outside allowed app roles; proposed client3–4Nov.

**Concrete packet:** operator-controlled Meta app; actual Page and operator's management rights; chosen Page upload/publish endpoints and Graph version; exact minimal permissions and Advanced/production access requested for those endpoints; required site/privacy/deletion/callback material; redacted OAuth/Page selection/video upload/processing/publish demonstration; business verification if required by the dashboard. Show Page publishing, not an unsupported personal-profile workflow.

**Readiness gate:** the accessible official collection proves Page Reel flow but not a complete current review permission set. The exact Page scope list is NOT VERIFIED yet and must be filled from the working client's versioned permissions before this card goes to the operator. We will not ask him to submit guessed scopes or an obsolete v16 demo as proof of current limits.

[Official collection](https://www.postman.com/meta/facebook/documentation/r56bjfd/facebook-api)

## Meta: Threads

**When needed:** after the Threads container/publish flow and refresh lifecycle work, before users outside permitted app roles; proposed client5Nov.

**Concrete packet:** Threads-use-case Meta app and operator's Threads profile; exact minimal basic/publishing permissions from the chosen current API route; validated redirect/callback, required site/privacy/deletion material; operation-specific permission justification; redacted consent -> media container -> processed status -> publish demonstration; required app access/review and dashboard business verification if applicable.

**Readiness gate:** app registration and OAuth/publishing flow are primary-verified, but complete current scope/access/media/quota details must be attached before submission. Long-lived token in Meta's collection is60days with refresh, not a90day provider token. Internal90day grants must not hide expiry. No review-turnaround guarantee verified.

[Official collection](https://www.postman.com/meta/threads/documentation/dht3nzz/threads-api)

## LinkedIn organization posting: Development then Standard

**When needed:** after the organization client/use-case demo is ready, before general organization production access; proposed client11–13Nov. Member Share on LinkedIn is a distinct product; do not request organization permissions for a member-only feature.

**Development submission:** new eligible developer app associated with the actual LinkedIn Company Page; Page/app verification by authorized operator; approved organic-publishing use case; verified business email, organization, website/domain; Community Management Development access form. Don't choose the unrelated Verified on LinkedIn identity product, whose instant approval is not publishing approval.

**Standard submission:** approved Development app, working end-to-end integration, Standard access form in the app Products panel, valid privacy policy/data-use/storage/security explanation and a screen recording accurately demonstrating every requested operation and authorization flow. Only request the implemented member/organization posting permissions and actual required role access. No placeholder screenshot or wireframe-only demo.

**Readiness gates:** pin a supported API version (do not build against202511, which the current docs say sunsets16Nov); carry the official500MB-vs5GB video contradiction with conservative500MB first support until qualified. Production quotas are endpoint-specific. No reliable usual review duration verified from the program's primary documentation; hearsay from Q&A is not a promise.

[Primary application requirements](https://learn.microsoft.com/en-us/linkedin/marketing/community-management/community-management-api-migration-guide?view=li-lms-2026-07), [program/tier details](https://learn.microsoft.com/en-us/linkedin/marketing/increasing-access)

## Pinterest: Trial then Standard

**When needed:** Trial registration is needed to perform the real app demo; Standard is needed before accepting publicly visible production Pins as supported. Proposed client14–15Nov. Sequence operator steps explicitly rather than calling a creator-only Trial Pin “public production success.”

**Trial submission:** operator-controlled business account with verified email; developer terms accepted by operator; app registration/use-case details, app name and required public policy/site/auth redirect details. Receive approval before treating the app as usable.

**Standard submission:** already-approved Trial app, My Apps -> eligible Upgrade, current app/use-case/privacy-policy details and a video of the real working Pinterest integration. The video must show the actual OAuth authorization flow and API action; the official access-tier docs say wireframes or a generic demo are not enough.

Minimal first-slice scopes are selected board/Pin read/write operations; request only what the implemented flow uses. Standard is reviewed access, not a purchased subscription. Official docs say allow a few days before access-status follow-up, not a fixed Standard completion SLA.

[Registration](https://developers.pinterest.com/docs/getting-started/connect-app/), [Standard packet](https://developers.pinterest.com/docs/key-concepts/access-tiers/)

## Google Business Profile: Basic API access

**When needed:** before authorized real-location API use, with client planned16–18Nov. Eligibility must be checked early: if there is no already-verified active60+day profile, that requirement can dominate any build/review date.

**Concrete submission:** operator's real eligible profile, verified and active60+days; representative live business website shown on the profile; Cloud project's numeric Project Number; operator email actually listed as profile owner/manager; complete business/profile information; GBP API contact form with “Application for Basic API Access.” Request approval for that actual project, then enable relevant APIs. OAuth consent verification, where applicable, is a separate packet handled by the account owner.

**Acceptance evidence:** official quota/status for the approved project, appropriate location access, working real-profile text/photo flow under actual authorization. 0QPM means not approved; absence of an email isn't approval. Do not invent a fake business as a test fixture. Do not promise product posts or video upload because a UI or an enum lists it.

Official FAQ says requests reviewed within14days; that excludes any waiting for eligibility or separate OAuth/account steps.

[Prerequisites/form fields](https://developers.google.com/my-business/content/prereqs), [review duration and test constraints](https://developers.google.com/my-business/content/faq)

## Other operator decisions, not review applications

- YouTube: shared canonical-copy/writer agreement is complete: Integrations copy publishedpost14 is canonical; Core seat ports the staging seam once. Operator-owned Google project/channel, OAuth scopes, channel verification and any required OAuth verification/audit remain separate from code. Private is explicit, not an assumed upstream default.
- TikTok: operator decides inbox upload with manual final post in TikTok, or skip. NO Direct Post application on our behalf, even though official APIs exist.
- X: HELD. Operator decides a credit/spending cap; build nothing until that answer. No card charging or paid subscription is initiated here.
- Substack: operator already accepts UNOFFICIAL risk. A dedicated editor account/session is provisioned by Connect's once/no-echo host flow, not an application to Substack or another generic policy vote. Cookie remains full-account; no secret in this checklist.
- Bluesky/Mastodon: account/server authorization and limits are still needed, but there is no central review queue to invent.

## State and continuation

No application or external-facing content was submitted. Architect receives cards serially only when the named client and evidence are ready; the operator supplies the owner-only action. Source allocation, actual admission, independent review, package publication and consumer acceptance stay distinct.
