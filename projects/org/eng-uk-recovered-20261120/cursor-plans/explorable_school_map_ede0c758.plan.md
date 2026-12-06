---
name: Explorable School Map
overview: Turn the site into a school you can walk. `/school` is an explorable 1950s atomic campus map with unique room SVGs. Chrome leads with School and Enroll. `/courses` stays as the catalog in the footer. `/enroll` is a hall of three seats (Hall Pass, Studio Key, The Charter) with email first and real Stripe checkout, never a SaaS pricing grid.
todos:
  - id: room-model
    content: Create the shared six-room directory model and explanatory copy
    status: completed
  - id: school-svgs
    content: Draw original per-room SVGs in the 1950s "our friend the atom" classroom-poster register
    status: completed
  - id: school-page
    content: Build `/school` as a selectable campus map plus selected-room directory
    status: completed
  - id: courses-teaser
    content: Slim `/courses` to a catalog with a short map invitation; keep it reachable from footer
    status: completed
  - id: chrome-funnel
    content: Put School first in the main menu; replace The ZEO Charter with Enroll; move Courses to footer/dock Learn
    status: completed
  - id: enroll-page
    content: Build `/enroll` as three in-universe seats (Hall Pass, Studio Key, Charter) with email first
    status: completed
  - id: stripe-checkout
    content: Add Stripe checkout, webhooks, and entitlements; hide a paid door until its price ID is set
    status: completed
  - id: legal-meta
    content: Update Terms, Privacy, llms.txt, GO-LIVE, sitemap, and redirects from `/school-readiness`
    status: completed
  - id: route-verify
    content: Tests plus visual/keyboard/reduced-motion checks of `/school`, `/enroll`, `/courses`, and chrome
    status: completed
isProject: false
---

# Explorable school, then Enroll

The visitor arrives in a place, not a catalog. The school map explains the rooms. Enroll is how you take a seat. Courses remain the register of classes, reachable without living in the top nav.

## 1. Shared room model

Add a typed directory (for example [`src/data/schoolDirectory.ts`](src/data/schoolDirectory.ts)) on top of [`src/lib/courseGenre.ts`](src/lib/courseGenre.ts): purpose, who it is for, destinations, and current occupants.

- Workshop: current, version-checked tool courses.
- Lecture Hall: methods meant to outlast a particular tool.
- Science Fair: courses organized around an artifact you leave with.
- In Session: a live, term-bound teaching run.
- Library: articles and essays.
- Notice Board: short, current notes.

Checkpoint "You are here" from [`src/lib/schoolRooms.ts`](src/lib/schoolRooms.ts) stays optional personalization, not the explanation of the map.

## 2. `/school` is a map, not a card grid

New route: [`src/pages/school.astro`](src/pages/school.astro) + island + view. Graph-paper field is the campus ground.

**Illustration:** six original inline SVGs in [`src/components/school/SchoolRoomIllustrations.tsx`](src/components/school/SchoolRoomIllustrations.tsx), drawn in the existing classroom register ([`ChalkShapes`](src/brand-local/primitives/ChalkShapes.tsx), dashed chalk stroke, off-true geometry, atom/orbit/starburst vocabulary). Each room must read as that room at a glance:

- Workshop: bench, tools, atom schematic pinned to the wall.
- Lecture Hall: board in a wood frame, rows of seats, chalk diagram.
- Science Fair: display boards, medals, a starburst over a project.
- In Session: calendar, occupied desks, a lesson in progress.
- Library: shelves and a ruled index card.
- Notice Board: cork, pushpins, torn slips.

Decorative SVG only. Interaction is buttons, hash-addressable room state, one directory slip at a time (meaning, who it is for, destinations). Desktop: two-floor cutaway. Mobile: compact room picker + one detail panel. No scroll hijacking. `prefers-reduced-motion`, visible focus, useful no-JS initial state.

Prof Rod can appear as the guide in the margin. Copy on this page is Rod-the-human's teaching voice ([rod-register](.claude/skills/rod-register/SKILL.md)): short, specific, no hype.

## 3. Courses stay; they leave the main menu

[`src/views/Courses.tsx`](src/views/Courses.tsx) remains the filterable catalog. Replace the six-card `SchoolCutaway` stack with a short invitation to `/school`. People still open a specific course from the catalog, room slips, and study paths.

Footer Learn keeps Courses (and Courses of study). The dock Learn group keeps Courses under School.

## 4. Chrome: School first, Enroll instead of The ZEO Charter

Update [`Navigation.astro`](src/components/chrome/Navigation.astro) (today RULING-032 lists Articles · Thoughts · Videos · Courses · Charter):

- Links: **School**, Articles, Thoughts, Videos when present. Courses is not in the top row.
- Primary action: **Enroll** → `/enroll` (not `/school-readiness`).

Same change in the mobile menu, [`Dock.astro`](src/components/chrome/Dock.astro) Join group, [`Footer.astro`](src/components/chrome/Footer.astro) (Enroll; School in Learn), [`Sitemap.tsx`](src/views/Sitemap.tsx). Keep existing `/school-readiness` URLs working via redirect to `/enroll#charter`.

## 5. `/enroll` is a hall of seats, not a pricing page

Do not copy [AI Shipping Labs membership](https://aishippinglabs.com/membership): no comparison table, no "Most popular", no stacked checkmark columns, no urgency.

Three physical objects on one desk (paper grain, hall-pass slip, tagged key, signed ledger):

- **Hall Pass (free).** The first conversion. Email via existing [`EnrollmentCard`](src/components/enroll/EnrollmentCard.tsx) / Kit. What it includes, said plainly: self-paced courses, articles, notes, the weekly lesson, and the free community at zeroemployee.org. Community stays free and unsold; Enroll only points there.
- **Studio Key (paid membership).** Closer working with Rod: live studio hours / working sessions, materials that are not on the open register, a private working room. Email is collected before or with checkout. Amounts never invented: Stripe Price IDs and display amounts live in env/config. If a price is unset, the key is described and the pay action is withheld.
- **The Charter (cohort).** The existing application from [`src/views/School.tsx`](src/views/School.tsx) / [`SchoolReadiness`](src/components/SchoolReadiness.tsx), restated as a named term you apply for. Fit first, then Stripe for a confirmed place. Do not put the cohort on a self-serve buy button beside Studio Key.

Prof Rod can sit at the desk. Copy explains rather than sells. Verbs over adjectives. No exclamation marks, no manufactured scarcity.

## 6. Checkout without looking like SaaS

This pass raises the commercial bar in [`GO-LIVE.md`](GO-LIVE.md) §4.11. There is no Stripe in the repo today.

- Stripe Checkout Session from a server route; success/cancel pages as stamped school slips, not Stripe chrome.
- Webhook updates entitlements (the stub in `src/lib/stores/entitlements.ts` if it still fits).
- Kit tags for hall-pass vs studio-key vs charter-apply vs charter-paid.
- GA4 purchase funnel only after the real checkout domain is in the journey ([ANALYTICS.md](ANALYTICS.md)).
- Rewrite the "no page takes payment" line in [`src/pages/llms.txt.ts`](src/pages/llms.txt.ts); align Terms/Privacy with on-site Studio Key and Charter payment.

## 7. Verify

- Room grouping tests; chrome tests for School-first + Enroll; enroll seat copy tests that no invented amount renders when env is empty.
- Typecheck, lint, production build.
- Visual pass: `/school` and `/enroll` at phone and desktop, keyboard room picker, reduced motion, Hall Pass submit, Studio Key checkout only when priced.
