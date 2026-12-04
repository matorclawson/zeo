---
name: Vanilla newsletter panel
overview: Replace the click-loaded 459 KB React newsletter modal (footer/dock) with a framework-free vanilla panel built on the consentPanel.ts pattern, preserving the existing conversion surface and Kit/analytics wiring.
todos:
  - id: module
    content: Create src/lib/chrome/newsletterPanel.ts (newsletterPanelMarkup + mountNewsletterPanel + openNewsletterPanel) mirroring consentPanel.ts, as a modal with backdrop/close/Escape/focus-trap, reusing buttonClass and shared input/checkbox classes.
    status: completed
  - id: conversion
    content: "Reproduce the newsletter conversion surface: title/subtitle copy, ProfRod greeting+celebrating imagery via ?url imports, email + required terms checkbox (links to /terms & /privacy), success state with /welcome link, and a newsletter-appropriate submit label."
    status: completed
  - id: kit-analytics
    content: Wire Kit submit via submitToKit with intent=newsletter, tag=subscriber_general, placement=auth_modal, and emit lead_capture view/start/error events matching consentPanel.ts.
    status: completed
  - id: wire
    content: Inject the panel markup in SiteChrome.astro and update site.ts to mount it and call openNewsletterPanel() from [data-newsletter-open] instead of the dynamic React import.
    status: completed
  - id: retire
    content: Delete src/lib/chrome/newsletterModal.ts and src/components/chrome/NewsletterHost.tsx; keep AuthModal.tsx (still used by AuthProvider).
    status: completed
  - id: tests
    content: Add src/lib/chrome/newsletterPanel.test.ts (real-markup vitest) covering open, copy, terms refusal, valid Kit POST, success state, Escape/focus; optionally extend site.test.ts for the open-on-click wiring.
    status: completed
  - id: docs-budget
    content: Update PERFORMANCE.md and ISLAND_MAP.md, then run npm test, make check-js-budget, and make verify.
    status: completed
isProject: false
---

# Vanilla newsletter panel

Build a framework-free newsletter panel modeled on [src/lib/chrome/consentPanel.ts](src/lib/chrome/consentPanel.ts) and wire the footer/dock `Newsletter` buttons to it, retiring the React chrome path so the ~459 KB modal graph never loads.

## Why this is the "cheaper version"
Today `[data-newsletter-open]` in [src/components/chrome/Footer.astro](src/components/chrome/Footer.astro) and [src/components/chrome/Dock.astro](src/components/chrome/Dock.astro) triggers a dynamic `import("@/lib/chrome/newsletterModal")` in [src/lib/chrome/site.ts](src/lib/chrome/site.ts), which mounts React → `NewsletterHost` → `AuthModal` (~459 KB, per [PERFORMANCE.md](PERFORMANCE.md)). The consent panel already posts to Kit with zero framework; this applies the same technique here.

## New module: `src/lib/chrome/newsletterPanel.ts`
Mirror `consentPanel.ts` structure: an exported `newsletterPanelMarkup(): string` plus `mountNewsletterPanel(root)` and an `openNewsletterPanel()` entry point. Unlike the non-modal consent panel, this is a real modal (explicit user action): `role="dialog"`, `aria-modal="true"`, backdrop, close `X`, Escape-to-close, a lightweight Tab focus trap, and focus restored to the opener button on close.

Reuse the same primitives the consent panel uses so the row "reads as one set":
- `buttonClass(...)` from [src/components/ui/buttonVariants.ts](src/components/ui/buttonVariants.ts)
- `INPUT_CLASS` / `CHECKBOX_CLASS` / `LABEL_CLASS` conventions and the `index-card` + `h-1.5 bg-primary` header treatment
- `submitToKit` + `leadCaptureParameters` from [src/lib/kitSubscribe.ts](src/lib/kitSubscribe.ts), `trackEvent` from `@/lib/analytics`

### Preserve the conversion surface (from [src/components/auth/AuthModal.tsx](src/components/auth/AuthModal.tsx), `intent="newsletter"`)
- Title `Get the Weekly Briefing`; subtitle "Free lessons, field reports... one a week... No spam, ever."
- ProfRod imagery: import the same bundled assets the React character uses via `?url` (greeting = `profrod-waving-hello.webp`, success = `profrod-act-celebrating.webp`, per [ProfRodRegistry.ts](src/assets-local/characters/ProfRodRegistry.ts)), rendered as `<img>` like the consent panel's static webp.
- Email input + required terms checkbox linking `/terms` and `/privacy`.
- Success step: "You're in." + confirm-email copy + a link to `/welcome`.
- Kit submit: `submitToKit(email, { intent: "newsletter", tag: "subscriber_general", placement: "auth_modal" })` — identical tags (`subscriber_general` + `place_auth_modal`, both already in [src/lib/kitCatalog.ts](src/lib/kitCatalog.ts)).
- Analytics parity: emit `lead_capture_view` on open and `lead_capture_start` on first focus/input (as `consentPanel.ts` does); validation errors via `lead_capture_error` with `terms_required` / `invalid_email`; `submitToKit` already fires `lead_capture_dispatched` + the `newsletter_signup` key event.
- Minor cleanup: the current submit label reads `Subscribe & Unlock` even for pure newsletter intent — use a newsletter-appropriate label (e.g. `Subscribe`).

## Wiring changes
- [src/components/chrome/SiteChrome.astro](src/components/chrome/SiteChrome.astro): inject the panel once, next to the consent panel — `<Fragment set:html={newsletterPanelMarkup()} />`.
- [src/lib/chrome/site.ts](src/lib/chrome/site.ts): mount the panel (like `mountConsentPanel`) and change the `[data-newsletter-open]` handler from the dynamic React import to a direct `openNewsletterPanel()` call.
- Footer/Dock `[data-newsletter-open]` buttons stay unchanged.

## Retire the React chrome path
- Delete [src/lib/chrome/newsletterModal.ts](src/lib/chrome/newsletterModal.ts) and [src/components/chrome/NewsletterHost.tsx](src/components/chrome/NewsletterHost.tsx) (only consumers are each other + `site.ts`).
- Keep [src/components/auth/AuthModal.tsx](src/components/auth/AuthModal.tsx): still used by `AuthProvider` for in-app CTAs (courses/lessons/articles).

## Tests
Add `src/lib/chrome/newsletterPanel.test.ts` mirroring [src/lib/chrome/consentPanel.test.ts](src/lib/chrome/consentPanel.test.ts) (real markup, jsdom): opens on the open event, shows title/subtitle/email/terms, refuses submit without terms (no `fetch`), posts to `KIT_FORM_URL` with `9802920` + email + `why_did_you_sign_up` + `tags[]` on a valid submit, renders the success state, and Escape closes + restores focus. Optionally extend [src/lib/chrome/site.test.ts](src/lib/chrome/site.test.ts) to assert a `[data-newsletter-open]` click opens the panel.

## Docs / budget
- Update [PERFORMANCE.md](PERFORMANCE.md): the newsletter modal is no longer a 459 KB dynamic import; note it now ships as vanilla chrome (drop the "would make it a few KB" recommendation as done).
- Update the `newsletterModal.ts` row in [ISLAND_MAP.md](ISLAND_MAP.md).
- Verify: `npm test`, `make check-js-budget` (knowledge-page JS must stay under the 40 KB gate now that this logic is in the always-loaded chrome bundle), and `make verify`.

## Flow
```mermaid
flowchart TD
  btn["Footer/Dock [data-newsletter-open]"] --> site["site.ts click handler"]
  site --> openFn["openNewsletterPanel()"]
  openFn --> panel["newsletterPanel.ts (vanilla modal)"]
  panel --> kit["submitToKit(intent=newsletter, tag=subscriber_general, placement=auth_modal)"]
  kit --> url["POST app.kit.com/forms/9802920/subscriptions"]
```