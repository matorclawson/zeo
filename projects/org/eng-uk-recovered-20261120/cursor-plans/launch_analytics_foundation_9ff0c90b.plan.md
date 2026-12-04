---
name: Launch analytics foundation
overview: Add privacy-first GA4 measurement for the real Prof Rod journeys, controlled by strict opt-in consent, then configure and validate the GA4 property. The design will remain playful and accessible; declining analytics will never block the site, and the optional newsletter alternative will be separately consented and dismissible.
todos:
  - id: analytics-core
    content: Implement strict opt-in Consent Mode v2, typed GA loader, consent persistence, and SPA pageviews
    status: completed
  - id: consent-ui
    content: Build the Prof Rod cookie panel, optional dismissible newsletter alternative, and privacy-choice control
    status: completed
  - id: journey-events
    content: Instrument forms, conversions, learning, diagnostics, content, downloads, errors, and outbound journeys
    status: completed
  - id: privacy-policy
    content: Update the privacy policy to accurately disclose GA4 and consent controls
    status: completed
  - id: ga4-admin
    content: Configure GA4 stream settings, dimensions, key events, funnels, audiences, and filters
    status: in_progress
  - id: qa-launch
    content: Add automated tests, run repository checks, validate payloads/consent in Tag Assistant and DebugView, and document measurement
    status: completed
isProject: false
---

# Launch-ready GA4 analytics and consent

## 1. Build a consent-gated analytics core
- Add a typed analytics module (for example [`src/lib/analytics.ts`](src/lib/analytics.ts)) around measurement ID `G-MJW2DZM071`, with safe no-ops before consent, script deduplication, parameter allowlisting, and development/debug support.
- Use **basic/strict Consent Mode v2**: default `analytics_storage`, `ad_storage`, `ad_user_data`, and `ad_personalization` to denied before any measurement; do not load `gtag.js` or send cookieless pings until analytics is accepted. Keep all advertising consent/signals permanently denied and disable Google Signals/ad-personalization features.
- Configure GA with `send_page_view: false`, then add one React Router observer near [`src/App.tsx`](src/App.tsx) to emit accurate SPA `page_view` events on pathname/query changes without duplicate initial views.
- Persist a versioned consent record, honor prior `sa-cookie-consent` values during migration, and provide APIs to grant, decline, revoke, and reopen settings.

## 2. Replace the banner with an in-universe, accessible consent experience
- Rework [`src/components/CookieConsent.tsx`](src/components/CookieConsent.tsx) into a responsive Prof Rod “cookie inspection” panel using [`public/profod-stuffing-himself-cookies.webp`](public/profod-stuffing-himself-cookies.webp), equal-prominence Accept/Decline actions, clear Google Analytics disclosure, dialog semantics, labelled controls, focus handling, keyboard support, reduced-motion behavior, and no delayed tracking.
- After decline, offer a separate, optional newsletter panel using the existing Kit submission path; explicitly state what the email is for and include a clear “Skip and continue.” No GA event will be emitted for declined users.
- Add a persistent “Privacy choices” control in [`src/components/Footer.tsx`](src/components/Footer.tsx) so consent can be withdrawn or changed as easily as it was granted.

## 3. Instrument the journeys that answer business questions
- Centralize events and common context (`sa_placement`, `sa_intent`, content type/slug, route, form ID) while never sending email addresses, names, messages, business descriptions, quiz answers, or other free text to GA.
- Instrument the existing Kit submission layer in [`src/hooks/useKitSubscribe.ts`](src/hooks/useKitSubscribe.ts) and form surfaces to measure `form_view`, `form_start`, validation/error, submit dispatch, and lead type/placement. Treat the current `no-cors` response honestly as “dispatched,” not a server-confirmed subscription.
- Cover the principal funnels at their existing components:
  - Newsletter: home enrollment cards, footer/dock/auth modal, article subscribe blocks.
  - Course: catalog → course view → preview lesson → unlock prompt/submit → lesson and course progress.
  - ZEO Charter: `/school` CTA/form placement → readiness start/complete → application dispatch.
  - Delegation diagnostic: quiz start → progress milestones → result → saved result/recommendation/readiness click.
  - B2B/contact: workshop invite and contact submission.
  - Self-serve/content: article/video engagement milestones, bookmark/share, Stack Builder completion, workflow download, relevant outbound links, filter-empty/coming-soon, and 404 views.
- Prefer a small stable event vocabulary and dimensions over click-tracking everything; use funnel-stage events to expose hesitation and drop-off without collecting sensitive content.

## 4. Correct and strengthen the privacy policy
- Update [`src/pages/Privacy.tsx`](src/pages/Privacy.tsx) and its February 2025 date so the statements match reality: identify Google Analytics/Google as a processor, purposes and lawful basis (consent), data categories and identifiers, `_ga` cookie behavior/duration, recipient and international-transfer safeguards, GA retention period, no advertising use, withdrawal controls, and links to Google’s privacy information.
- Replace inaccurate claims such as “No Tracking,” “not personally identifiable,” “no detailed browsing behavior,” and “kept indefinitely” with precise plain-language commitments. Document Kit/newsletter processing separately from analytics consent.
- Keep legal copy implementation-specific and flag it for final owner/legal review rather than presenting generated text as legal advice.

## 5. Configure the GA4 property after authenticated access is available
- In the GA4 web stream, verify the production domain and measurement ID; disable duplicate automatic SPA pageviews and any enhanced-measurement features duplicated by custom events; retain useful outbound/download measurement only once.
- Set privacy controls (14-month event retention, Google Signals off, granular location/device collection reviewed, unwanted referrals and internal/developer traffic filters, cross-domain settings only if actually needed).
- Register only reporting-critical custom dimensions such as `sa_placement`, `sa_intent`, `content_type`, `content_slug`, `form_id`, `course_slug`, `lesson_id`, and result/tier—not high-cardinality or personal fields.
- Mark the business-critical key events: newsletter signup dispatch, course unlock, ZEO Charter application dispatch, and teaching inquiry. Keep softer engagement events diagnostic rather than conversions.
- Create saved funnel explorations for Newsletter, Course Unlock/Learning, ZEO Charter/Readiness, Diagnostic-to-School, and Content-to-Lead; add audiences/segments for engaged learners, high-intent school visitors, returning non-converters, and content themes without ad activation.

## 6. Test and launch safely
- Add Vitest/Testing Library coverage for stored consent migration, no script/network activity before opt-in, accept/decline/revoke behavior, one-time GA loading, event suppression after decline, SPA pageview deduplication, parameter sanitization, and accessible consent/newsletter states.
- Run lint, typecheck, unit tests, and production build/prerender checks.
- Validate in GA DebugView and Tag Assistant: zero GA requests before strict opt-in, correct consent state after each action, no PII in payloads, one pageview per route, and expected funnel events/parameters.
- Publish a concise measurement dictionary/runbook documenting event owners, definitions, key events, GA reports, QA steps, and a 7/30-day post-launch review for unknown values, duplicate events, funnel loss, and retention decisions.