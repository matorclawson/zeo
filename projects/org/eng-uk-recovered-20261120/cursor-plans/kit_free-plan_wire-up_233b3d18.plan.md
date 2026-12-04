---
name: Kit free-plan wire-up
overview: Point all capture surfaces at Kit form `9802920` and apply real tag IDs + correct custom-field keys at POST time, so free-plan subscribers are segmented without Rules/Automations.
todos:
  - id: kit-catalog
    content: Add src/lib/kitCatalog.ts with form ID, tag/placement/segment/offer maps, resolveKitTagIds helper
    status: completed
  - id: submit-rewrite
    content: "Rewrite submitToKit for form 9802920: why_did_you_sign_up, source, pathname, tags[] IDs, sa_kit_tag backup"
    status: completed
  - id: fix-sites
    content: Wire contact, school apply, Subscribe island, readiness/diagnostic to real tags; fold sa_engagement into message
    status: completed
  - id: tests-docs
    content: Update CookieConsent/kit URL tests; add catalog/body unit tests; brief ANALYTICS.md note
    status: completed
isProject: false
---

# Kit free-plan go-live (form 9802920)

## Constraint that drives the design

On Kit free you have **no Rules/Automations**. Custom field strings like `fields[sa_kit_tag]=subscriber_general` do **not** become tags. Segmentation only works if the form POST includes **`tags[]=<numeric id>`** (as in your HTML embed). Placement is also a tag on this form (`place_*`), not a custom field.

```mermaid
flowchart LR
  UI[EnrollmentCard AuthModal School Contact Subscribe]
  Hook[submitToKit]
  Map[kitCatalog tag and field maps]
  Form["Form 9802920"]
  UI --> Hook
  Hook --> Map
  Hook -->|"email + fields[...] + tags[] IDs"| Form
```

**Security note:** The Kit API key in your message must be rotated in Kit and must never ship in frontend code. This pass keeps the existing `no-cors` HTML form POST (no API key in the browser).

## What is broken today

[`src/hooks/useKitSubscribe.ts`](src/hooks/useKitSubscribe.ts) posts to **`9079592`** and sends:

| Code sends | Form 9802920 expects |
| --- | --- |
| `fields[sa_intent]` | `fields[why_did_you_sign_up]` |
| `fields[sa_source]` | `fields[source]` |
| `fields[sa_page]` | `fields[pathname]` |
| `fields[sa_placement]` | `tags[]` place_* ID |
| `fields[sa_kit_tag]` string only | `tags[]` segment ID (+ keep string as readable backup) |

Surfaces that collect email but apply **no** Kit tag today: school apply, contact, article `:::subscribe`.

## Approach

### 1. Add a single Kit catalog module

Create [`src/lib/kitCatalog.ts`](src/lib/kitCatalog.ts) as the living map (TypeScript, not a new markdown doc):

- `KIT_FORM_ID = 9802920` / `KIT_FORM_URL`
- Tag name → ID for every tag you listed (`subscriber_general`, `student_lead`, … `place_*`, `segment_*`, `offer_customer_list_kit`, …)
- Placement string → place tag ID:
  - `home_hero_tray` → `place_home_hero_tray`
  - `home_after_lesson_slip` → `place_home_after_lesson_slip`
  - `home_dismissal_board` → `place_home_dismissal_board`
  - `auth_modal` → `place_auth_modal`
  - `article_island` → `place_article_island`
  - `school_apply_*` / `school_readiness_*` → `place_school_apply`
  - `contact_form` → `place_contact_form`
  - Unknown placements (e.g. `cookie_consent_decline`, `quiz_result_save`): no place tag; still send `pathname`
- Article segment answer → tag:
  - `Shop or trade` → `segment_shop`
  - `Professional practice` → `segment_practice`
  - `Agency or studio` → `segment_agency`
  - `Something else` → `segment_other`
- Offer slug → tag: `customer-list-kit` → `offer_customer_list_kit`; newsletter-like offers → `subscriber_general`
- Helper: `resolveKitTagIds({ tag, tags, placement, segmentAnswer })` → unique numeric IDs

Only IDs that exist in your Kit account will be appended. Unknown tag **names** from school readiness / diagnostic (`school_readiness_*`, `delegation_*`) will **not** invent IDs; those surfaces get the closest real tag (below) so free-plan lists stay clean.

### 2. Rewrite `submitToKit` field/tag contract

In [`src/hooks/useKitSubscribe.ts`](src/hooks/useKitSubscribe.ts):

- Switch `KIT_FORM_URL` to form **9802920** (import from catalog).
- Build body as:
  - `email_address`
  - `fields[why_did_you_sign_up]` ← intent
  - `fields[source]` ← `"website"` unless caller overrides via `fields.source`
  - `fields[pathname]` ← `window.location.pathname`
  - `fields[sa_kit_tag]` ← primary tag name (human-readable; optional backup)
  - Passthrough of known custom fields unchanged: `sa_course_id`, `sa_course_name`, `sa_company_size`, `sa_primary_challenge`, `sa_institution`, `business`, `name`, `subject`, `message`, `segment`, …
  - For each resolved ID: `body.append("tags[]", id)`
- Extend options with optional `tags?: string[]` so call sites can send multiple segment tags (e.g. offer + segment + general).
- Keep analytics dimensions (`sa_intent`, `sa_placement`, `sa_kit_tag`) as today — GA4 labels stay stable even though Kit field keys change.
- Keep `mode: "no-cors"` for this pass (truthful success still requires a later server/API path).

### 3. Fix every capture surface that should segment

| Surface | File | Tags to send |
| --- | --- | --- |
| Home / cookie newsletter | already `subscriber_general` | + place tag when mapped |
| AuthModal intents | [`AuthModal.tsx`](src/components/auth/AuthModal.tsx) | existing INTENT_TAGS → real `tags[]` via hook |
| Contact | [`useContactForm.ts`](src/components/contact/useContactForm.ts) | `contact_inbound` + place |
| School apply ×3 | [`School.tsx`](src/pages/School.tsx) | `school_applicant` + place |
| School readiness | [`SchoolReadiness.tsx`](src/components/SchoolReadiness.tsx) | `school_applicant` (+ keep tier text in `why_did_you_sign_up` / existing fields; do not POST fake tag IDs) |
| Article island | [`Subscribe.tsx`](src/components/content/blocks/Subscribe.tsx) | map `offer` → `offer_customer_list_kit` (or general); map question answer → `segment_*`; also add `subscriber_general` so they stay on the class list |
| Diagnostic quiz | [`DiagnosticCapture.tsx`](src/components/quiz/DiagnosticCapture.tsx) | `subscriber_general` (closest real tag); keep archetype detail in intent/fields text |

Teaching invite: `sa_institution` exists; `sa_engagement` does **not**. Fold engagement into `fields[message]` (or append to `why_did_you_sign_up`) so the free-plan form still stores it.

### 4. Tests and docs touch

- Update [`CookieConsent.test.tsx`](src/components/CookieConsent.test.tsx) (and any URL assertions) for `9802920`.
- Add a focused unit test for `resolveKitTagIds` / body field mapping (form URL, `why_did_you_sign_up`, `pathname`, multiple `tags[]`).
- Adjust [`ANALYTICS.md`](ANALYTICS.md) one short note: Kit POST uses form 9802920 + `tags[]` IDs; analytics still use `sa_*` names.

## Explicitly out of scope (this pass)

- Kit UI work you do in the dashboard: double opt-in, confirm copy, redirect to `/welcome`, welcome/handout sequences (free plan may still allow basic confirmation + broadcasts; sequences/automations wait for paid).
- Replacing `no-cors` with Kit API v4 (needs a server secret; after key rotation).
- Welcome page role → `role_*` tags (needs update-subscriber API after confirm).
- Creating new Kit tags for `school_readiness_*` / `delegation_*` (can add later and extend the catalog).
- Kit sticky/modal embeds on the site (keep classroom-native UI).

## Kit-side companion (you, not code)

Before/while shipping: on form **9802920**, turn on confirmation email, set success redirect to live `/welcome`, and confirm the form includes the tag checkboxes / placement select matching the catalog IDs. Without confirm, free-plan list quality still suffers; without `tags[]` in the POST, none of the code tags apply.
