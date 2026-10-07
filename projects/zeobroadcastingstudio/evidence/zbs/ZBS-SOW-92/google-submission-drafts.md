# Drafts for Rod: the YouTube audit, the quota request, and the OAuth app's status

**Prepared by ZBS** under the external adviser's note r13 §2.4 (org-zeroemployeeorg#735, comment 6041322863).
**Drafts only.** Rod submits them: each is a credential act on his Google account. Every statement below describes only
what the system does today. Google's pages were read on 2026-10-07 and are cited for each requirement. Fields marked
**[Rod]** are facts only Rod can supply.

## 0. What has to exist before anything is submitted

| Item | Why | Status |
|---|---|---|
| A **privacy policy** at a public URL on a domain Rod owns and verifies in Google Search Console | Required by the audit form ("Privacy Policy URL", plus screenshots) and by OAuth brand verification ("hosted within the domain that hosts your homepage"; domains verified "using Google Search Console"), [support.google.com/cloud/answer/13464321](https://support.google.com/cloud/answer/13464321) | **Missing.** zeroemployee.org/privacy answers HTTP 402 today. Draft text in §4 |
| A **homepage** on that domain that links to the privacy policy | Audit form: "Homepage Screenshot — showing where Privacy Policy link is located" | **[Rod]** |
| The **Google Cloud project number** of the project holding the YouTube OAuth client | Audit form, per project | **[Rod]**, after creating the project (zeoconnect `docs/youtube-connection.md`) |
| zeoconnect's **production composition** (zeoconnect#20) | The audit form asks for OAuth-flow and upload-interface screenshots of a working client | **Not built.** Submit after it exists and the test-channel trial passes |

## 1. The OAuth app's publishing status (decide first; no submission needed)

**What Google says:**
- Testing: "limited to up to 100 test users"; "Authorizations by a test user will expire seven days from the time of
  consent … [the] refresh token will also expire"
  ([support.google.com/cloud/answer/15549945](https://support.google.com/cloud/answer/15549945)).
- Verification is not needed when "the app is for your personal use (fewer than 100 users) … you and your limited number
  of users can continue using the app without going through verification"
  ([support.google.com/cloud/answer/13464323](https://support.google.com/cloud/answer/13464323)). Google then shows an
  "unverified app" warning at sign-in for sensitive scopes, which the user clicks through
  ([answer/15549945](https://support.google.com/cloud/answer/15549945)).

**Options:**

| Option | Weekly reconnect | Warning at sign-in | Work |
|---|---|---|---|
| A. Stay in **Testing** | yes, every 7 days | no | none |
| B. **In production, unverified** (personal use, under 100 users) | no | yes, once per connection | switch the status in Google Auth Platform |
| C. **In production, verified** | no | no | homepage, privacy policy and domain verification, a demo video, a scope justification ([answer/13464321](https://support.google.com/cloud/answer/13464321)) |

**ZBS's recommendation: B.** Only Rod connects his own channels, so the warning appears only to him, once per connection.
C is needed only if other people will connect their channels.

**Not verified by ZBS:** that an unverified In-production app's refresh tokens live past 7 days. Google's page ties the
7-day expiry to test users in Testing. Check it after the switch: the connection should still work on day 8.

## 2. The YouTube API Services audit (lifts the private-only lock)

**Why:** "All videos uploaded via the `videos.insert` endpoint from unverified API projects created after 28 July 2020
will be restricted to private viewing mode … Each API project must undergo an audit to verify compliance with the Terms
of Service" ([developers.google.com/youtube/v3/docs/videos/insert](https://developers.google.com/youtube/v3/docs/videos/insert)).

**Where:** the "YouTube API Services - Audit and Quota Extension Form",
[support.google.com/youtube/contact/yt_api_form](https://support.google.com/youtube/contact/yt_api_form). Draft answers,
in the form's order:

**Request type:** a compliance audit, with no quota change.

**Organization and contact.**
- Applying as: **[Rod]** (organization or individual).
- Legal names, website, legal address, category, organization size, and the primary, technical and business contacts:
  **[Rod]**.

**"Describe your organization's work as it relates to YouTube"** (100–5,000 characters). Draft:

> We produce educational videos about AI agents and engineering, which we record in our own studio and publish to
> YouTube channels we own or manage. Our internal tool, ZEO Broadcasting Studio, takes a finished recording through
> post-production and uploads it to YouTube on the channel owner's explicit instruction. The owner enters the title,
> description, tags, privacy and publication time, reviews each upload request on a confirmation page, and approves it
> before anything is sent. The tool uploads the video, sets its thumbnail and caption track, adds it to one of the
> channel's playlists, and checks its processing state. It does not search YouTube, read other people's content, display
> or embed videos, or provide analytics. It is used only by the channel owner; it is not offered to the public.

- **Target audience:** **[Rod]**. The tool has no audience; the videos' audience is the channels' viewers.
- **Monetization of the API client:** none. It is an internal production tool.
- **Ads or sponsorships within video content:** **[Rod]**.
- **Google Partner Manager:** **[Rod]**.
- **Content Owner ID / Google Ads IDs:** **[Rod]**, if any.

**API client.**
- **Name:** "ZEO Broadcasting Studio". Contains "YouTube": no.
- **Primary access URL:** **[Rod]**. The studio is internal and not publicly reachable; the form may expect the homepage
  from §0.
- **Privacy policy URL:** **[Rod]**, the §4 page once published.
- **Terms of Service URL:** optional; none.
- **Publicly accessible:** no.
- **Demo account:** none. The client is used by the channel owner only. Offer a screencast instead, if asked.

**Use case, per project.**
- **Google Cloud project number:** **[Rod]**.
- **Use case category:** the closest option for "uploading the owner's own videos" (**[Rod]** picks from the form's
  list).
- **Users sign in with their Google Account:** yes. The channel owner connects the channel once, through Google's OAuth
  consent.
- **Expected API usage volume:** the lowest tier (fewer than 1,000 requests a day). See §3.
- **Evidence:**
  - privacy-policy screenshots;
  - a homepage screenshot showing the policy link;
  - terms documentation (none of our own, so state "the client has no terms of its own; users are bound by YouTube's
    Terms of Service");
  - OAuth flow and upload-interface screenshots, taken from the real system after the trial: the studio's Publish
    screen, the zeoconnect approval page, and Google's consent screen.
- **Endpoints used:**
  - `videos.insert`, `videos.update` (status only), `videos.list`;
  - `thumbnails.set`;
  - `captions.insert`, `captions.list`;
  - `playlistItems.insert`, `playlistItems.list`;
  - `channels.list`.

  Nothing else.
- **Total quota requested:** no change (the default). See §3.

## 3. The quota request: not needed now

**Google's default:**
- 100 `videos.insert` a day, in their own bucket, at 1 unit each;
- 10,000 units a day for everything else
  ([developers.google.com/youtube/v3/guides/quota_and_compliance_audits](https://developers.google.com/youtube/v3/guides/quota_and_compliance_audits),
  [developers.google.com/youtube/v3/determine_quota_cost](https://developers.google.com/youtube/v3/determine_quota_cost)).

**Per published video:**
- `videos.insert` 1 (uploads bucket);
- `thumbnails.set` 50;
- `captions.insert` 400 per track, plus `captions.list` 50 to check first;
- `playlistItems.insert` 50, plus `playlistItems.list` 1;
- reads of 1 unit each while waiting for processing.

That is about 600 shared units per fully attached video: **about 16 videos a day per project**. The studio caps itself at
15 a day across all channels (studio #100).

**Recommendation:** request no extension. Ask for one through the same form only if a real schedule exceeds about 15
videos a day, with the figures above as the justification.

**The earlier "about six uploads a day" was wrong** (ZBS-SOW-91, #735). It came from the old 1,600-unit cost of
`videos.insert`. The studio and zeoconnect docs are corrected.

## 4. Draft privacy policy (for the §0 page)

The requirements come from the YouTube API Services Developer Policies
([developers.google.com/youtube/terms/developer-policies](https://developers.google.com/youtube/terms/developer-policies)):
- notify users that the client uses YouTube API Services;
- reference and link the Google Privacy Policy;
- say what user information is accessed, collected, stored and used, and what is shared;
- say how to revoke access through Google's security settings;
- give a contact;
- link YouTube's Terms of Service.

Draft text, to be checked by Rod (and a lawyer, if wanted) before publishing:

> **Privacy policy: ZEO Broadcasting Studio**
>
> ZEO Broadcasting Studio is an internal tool that publishes our own recorded videos to YouTube channels we own or
> manage. **It uses YouTube API Services.** By using it, you agree to be bound by the YouTube Terms of Service
> (https://www.youtube.com/t/terms). Google's handling of your data is described in the Google Privacy Policy
> (http://www.google.com/policies/privacy).
>
> **What we access and why.** When a channel owner connects a channel, Google asks for permission to manage that
> channel's videos (upload, set the thumbnail and captions, change privacy and schedule, add to playlists, read the
> channel's videos). We use that permission only to publish videos the owner has approved, one request at a time.
>
> **What we store.**
> - The connection's OAuth tokens, encrypted, in our credential service (ZEOconnect), to act on the owner's
>   instruction. They are never stored on the computer that uploads the video.
> - For each published video, its YouTube video ID, privacy setting and link, as the record of that publication.
>
> We don't collect information about viewers, and we don't sell or share any data with third parties.
>
> **How long.** **[Rod: fill in after confirming the Developer Policies' storage rules (section III.E.4): authorized
> data may be kept for at most 30 calendar days, then refreshed or deleted. Decide whether the stored video IDs and
> publication records fall under that rule, and state the retention here.]** When access is revoked, we delete the
> stored tokens within 7 days.
>
> **Revoking access.** You can remove our access at any time at https://security.google.com/settings/security/permissions,
> or by asking us at the contact below.
>
> **Contact.** **[Rod: an email address for privacy questions]**

**One open item for Rod: storage.** The Developer Policies limit stored authorized data to 30 days, then a refresh or a
deletion. The publish jobs keep each video's ID, privacy and link indefinitely, in the job receipt. Before the audit,
either:
- confirm that the policy permits keeping those identifiers, or
- ZBS changes the studio to refresh them within 30 days (one `videos.list` call, 1 unit), or to drop them after 30 days.

ZBS has not decided this; it changes what the policy may truthfully say.

## 5. Order of operations for Rod

1. Decide §1 (ZBS recommends B), then switch the OAuth app to In production once zeoconnect's composition exists.
2. Decide the storage question in §4, then publish the privacy policy and a homepage link on a verified domain.
3. After the test-channel trial passes, take the evidence screenshots from the real system.
4. Submit the audit form (§2), with no quota change (§3).
5. Until the audit passes, every upload stays private, including scheduled ones. The studio holds such a job as
   `privacy_overridden` instead of reporting it done.
