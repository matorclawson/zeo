---
name: paid ask placement
overview: "Retire the invented seat names (Hall Pass / Studio Key / Charter) for plain words (Free / Membership / Cohort), add a `/membership` page as the one place prices live, and put the paid ask only where a student already has evidence: the end of a lesson after a checkpoint passes, the report card, and a lit Evening Class room on the school map. No new nav item."
todos:
  - id: rename-seats
    content: Rename the three seats to free / membership / cohort in enrollSeats.ts with legacy id aliases in parseEnrollSeat, rename getStudioKeyOffer to getMembershipOffer with new env var names falling back to the old ones, and update every consumer (recommend.ts, EnrollmentJourney, checkout API, webhook, slip/returned views, llms.txt, Terms, Privacy, staticRouteMeta, GO-LIVE.md, .env.example)
    status: completed
  - id: membership-checkout
    content: Rename StudioKeyCheckout.tsx to MembershipCheckout.tsx and update its copy and props to the membership vocabulary
    status: completed
  - id: membership-page
    content: Add the /membership page (membership.astro, MembershipPageIsland, views/Membership.tsx) with a server-rendered h1, the price when env-configured and an honest unpriced state, the cohort named in one line, plus its staticRouteMeta entry
    status: completed
  - id: chrome
    content: Footer gains Membership in the property column; dock Join becomes Enroll + Newsletter with Cohort removed; Sitemap gains /membership; enroll door step gains the one plain line naming the tiers with no buttons
    status: completed
  - id: evening-class-room
    content: "Add the eveningClass room: SchoolRoom union and ROOM_LABEL in courseGenre.ts, SCHOOL_ROOMS/ROOM_COPY/NON_COURSE_FEATURED in schoolDirectory.ts, EveningClassArt illustration, and a lit prop on PosterTile passed only for this room"
    status: completed
  - id: lesson-invite
    content: Add src/lib/lessonProof.ts (checkpoint-pass CustomEvent plus hook), call it from Checkpoint.tsx on a fresh correct answer only, and render a dismissable MembershipInvite in LessonContent.tsx between the completion banner and LessonReply with a global localStorage dismissal key
    status: completed
  - id: report-card-line
    content: Add one contextual prose line to ReportCard.tsx, shown only when the student has at least one checkpoint correct
    status: completed
  - id: ruling-048
    content: Draft RULING-048-where-the-paid-ask-lives.md in the org repo, amending RULING-034 §4 on the dock and extending RULING-047 §6a with The Evening Class
    status: completed
  - id: verify
    content: Update the six-room and seat-id tests, add a render test for the lesson invite, then run make gates and make verify
    status: completed
isProject: false
---

6 Where the paid ask lives

## What's already true

The top nav is already the four items you want. [`src/lib/chrome/nav.ts`](src/lib/chrome/nav.ts) returns `School · Articles · Thoughts` plus a `Videos` entry only when the content-presence flag is on, and `NAV_CTA` is `Enroll`. Nothing to change there.

What contradicts the principle today: the floating dock's **Join** group lists `Cohort · Enroll · Newsletter` ([`Dock.astro`](src/components/chrome/Dock.astro) lines 70-93), which is a paid item in a nav surface. And there is no page anywhere that carries a price, so "the footer carries the link" has nothing to point at.

## 1. Plain words instead of invented ones

`ENROLL_SEATS` in [`src/data/enrollSeats.ts`](src/data/enrollSeats.ts) becomes `["free", "membership", "cohort"]`, replacing `hall-pass` / `studio-key` / `charter`. Object names become `Free`, `Membership`, `Cohort`.

The id rename is safe: `paid_seats.seat` is written by [`api/stripe/webhook.ts`](src/pages/api/stripe/webhook.ts) and read by nothing, so existing rows keep the string `studio-key` as a historical record and no migration is needed.

`parseEnrollSeat()` gains a legacy alias map so live links keep working:

```ts
const LEGACY: Record<string, EnrollSeat> = {
  "hall-pass": "free",
  "studio-key": "membership",
  charter: "cohort",
};
```

That matters because [`EnrollReturned.tsx`](src/views/EnrollReturned.tsx) links to `/enroll#studio-key`, [`Welcome.tsx`](src/views/Welcome.tsx) links to `/enroll#charter`, and published articles link to `/cohort`.

Env vars gain new names with the old ones as fallback, so a configured Vercel project doesn't break: `STRIPE_PRICE_MEMBERSHIP` ?? `STRIPE_PRICE_STUDIO_KEY`, `PUBLIC_MEMBERSHIP_PRICE_LABEL` ?? `PUBLIC_STUDIO_KEY_PRICE_LABEL`. `getStudioKeyOffer()` becomes `getMembershipOffer()`, keeping its rule that a missing label withholds the pay action rather than inventing a figure.

Files carrying the old words: [`enrollSeats.ts`](src/data/enrollSeats.ts) + [its test](src/data/enrollSeats.test.ts), [`recommend.ts`](src/lib/registration/recommend.ts) + [its test](src/lib/registration/recommend.test.ts), [`EnrollmentJourney.tsx`](src/components/enroll/EnrollmentJourney.tsx), [`StudioKeyCheckout.tsx`](src/components/enroll/StudioKeyCheckout.tsx) (rename to `MembershipCheckout.tsx`), [`CharterApplyForm.tsx`](src/components/enroll/CharterApplyForm.tsx), [`api/checkout.ts`](src/pages/api/checkout.ts) + [its test](src/test/apiCheckout.test.ts), [`enroll.astro`](src/pages/enroll.astro), [`EnrollPageIsland.tsx`](src/components/astro/EnrollPageIsland.tsx), [`Enroll.tsx`](src/views/Enroll.tsx) (prop `studioKeyLabel` → `membershipPriceLabel`), [`EnrollSlip.tsx`](src/views/EnrollSlip.tsx), [`llms.txt.ts`](src/pages/llms.txt.ts), [`Terms.tsx`](src/views/Terms.tsx), [`Privacy.tsx`](src/views/Privacy.tsx), [`staticRouteMeta.mjs`](src/data/staticRouteMeta.mjs), [`GO-LIVE.md`](GO-LIVE.md), `.env.example`.

## 2. `/membership` — the one page that carries a price

New [`src/pages/membership.astro`](src/pages/membership.astro) + `src/components/astro/MembershipPageIsland.tsx` + `src/views/Membership.tsx`, following the `/cohort` shape ([`cohort.astro`](src/pages/cohort.astro) + [`CohortPageIsland.tsx`](src/components/astro/CohortPageIsland.tsx)).

What it says: the weekly live class, what happens in it, the price when the env is configured and an honest "not open yet" when it isn't, and one plain line naming the cohort as the other paid thing with a link. It reuses `MembershipCheckout`.

Two gates constrain it: [`check-route-meta`](scripts/check-route-meta.mjs) requires a `staticRouteMeta["/membership"]` entry, and [`check-discovery`](scripts/check-discovery.mjs) requires a real `<h1>` in the served HTML with no `client:only` island — so `client:load`, same as every other page.

## 3. The four places the ask appears

```mermaid
flowchart LR
  Checkpoint["Checkpoint passes"] --> Invite["Lesson-end card, dismissable"]
  Report["Report card, students only"] --> Line["One contextual line"]
  Map["School map"] --> Room["The Evening Class, lit"]
  Footer["Footer"] --> Page["/membership"]
  Invite --> Page
  Line --> Page
  Room --> Page
```

**a. End of a lesson, after a checkpoint passes.** Today [`Checkpoint.tsx`](src/components/content/blocks/Checkpoint.tsx) keeps its pass state entirely local — `handleSubmit` at line 108 is the only place that knows — so nothing outside the block can react. New `src/lib/lessonProof.ts` with an `announceCheckpointPass()` that dispatches a window `CustomEvent` and a `useCheckpointPassed()` hook, matching the DOM-event pattern the chrome already uses for `data-newsletter-open`. `Checkpoint.tsx` calls it from `handleSubmit` on a correct answer only, not from the `useEffect` that restores a saved answer on mount.

New `src/components/lesson/MembershipInvite.tsx` renders in [`LessonContent.tsx`](src/components/lesson/LessonContent.tsx) between the "Lesson complete." banner (line 225) and `LessonReply` (line 244). One card, in the school's own voice, saying they just did it on their own and the live class is where it's done each week. A dismiss control writes `localStorage` key `membership-invite-dismissed` — one global key, so dismissing once means never again, not once per lesson. This is a new pattern; the repo has no dismissable-card precedent (the closest, [`CharacterPresence.tsx`](src/components/lesson/CharacterPresence.tsx), deliberately refuses one).

**b. Report card.** One line at the bottom of [`ReportCard.tsx`](src/views/course/ReportCard.tsx), styled as prose like the ratios above it, never as a button. Gated on the student having at least one checkpoint correct so it can't greet someone who hasn't started. The surface is already student-only: [`CourseSidebar.tsx`](src/views/course/CourseSidebar.tsx) line 221 renders it behind `hasSubscribed`, and [`useReportCard.ts`](src/views/course/useReportCard.ts) requires a signed-in session.

**c. The Evening Class, on the school map.** A seventh room. It is not derived from a course genre, so it follows the `library` / `noticeBoard` pattern rather than touching `roomForGenre()`:

- [`courseGenre.ts`](src/lib/courseGenre.ts): add `eveningClass` to the `SchoolRoom` union and `ROOM_LABEL` as `"The Evening Class"`.
- [`schoolDirectory.ts`](src/data/schoolDirectory.ts): add to `SCHOOL_ROOMS`, a `ROOM_COPY` entry with `href: "/membership"`, and a featured entry alongside `READING_ROOM_FEATURED` (renamed to `NON_COURSE_FEATURED`, since it is no longer only reading rooms).
- [`SchoolRoomIllustrations.tsx`](src/components/school/SchoolRoomIllustrations.tsx): an `EveningClassArt` SVG in the same hand-drawn style, added to the `ART` map.
- [`PosterTile.tsx`](src/components/school/PosterTile.tsx): a `lit` prop giving a warm fill, passed by [`SchoolMap.tsx`](src/views/SchoolMap.tsx) for this room only. **I am not dimming the other five** — the map is the site's real navigation per RULING-047 §6a, and darkening five clickable rooms to stage one would cost more than it buys. The Evening Class reads as lit because it is the only lit tile.

Floor choice: floor 2, which currently holds the Lecture Hall, Library and Notice Board against three rooms on floor 1 — this evens the cutaway out.

Tests to update: [`schoolDirectory.test.ts`](src/data/schoolDirectory.test.ts) and [`SchoolCutaway.test.tsx`](src/components/school/SchoolCutaway.test.tsx) both assume six rooms.

**d. The weekly lesson email.** Copy only, sent through Kit, nothing in this repo. Named in the ruling so it doesn't get lost.

## 4. Chrome and the enroll page

- **Top nav:** unchanged.
- **Footer** ([`Footer.astro`](src/components/chrome/Footer.astro) lines 38-63): add `Membership` to the `property` column. This is the unprompted-price link. `Cohort` stays.
- **Dock** ([`Dock.astro`](src/components/chrome/Dock.astro) lines 70-93): **Join** becomes `Enroll · Newsletter`. `Cohort` moves out; `Membership` never goes in. This is the one deliberate departure from RULING-034 §4, which ruled the dock's Join group, and the ruling below amends it.
- **Enroll page:** one plain line in the `door` step of [`EnrollmentJourney.tsx`](src/components/enroll/EnrollmentJourney.tsx) (near the existing "No paywall" copy at line 340) naming what enrolling can become — free courses now, a membership for the weekly live class, a cohort you apply to — as prose, with no buttons.
- **Sitemap** ([`Sitemap.tsx`](src/views/Sitemap.tsx)): add `/membership` to The Property.

## 5. The ruling

`RULING-048-where-the-paid-ask-lives.md` in `/Users/riverar/repos/rodriveracom/profrodai/org/projects/profrod-site/ruling/`, front matter matching [RULING-047](file:///Users/riverar/repos/rodriveracom/profrodai/org/projects/profrod-site/ruling/RULING-047-what-a-course-is.md)'s shape (`ruling: "048"`, `authority: operator`, `scope: program:profrod-site`, `status: ACTIVE`, `binds: [build, copy]`).

Sections: the plain-vocabulary retirement of Hall Pass / Studio Key / Charter and why invented names cost more than they buy; the paid ask appears only where a student has evidence, and the four named places; the nav stays four items and gains no paid slot; **amends RULING-034 §4** on the dock's Join group; **extends RULING-047 §6a** with The Evening Class as a room that is not a course genre; closes RULING-047 §8's open question on paid-tier placement; and what it does not rule (price, schedule, cohort mechanics).

Left as a new uncommitted file for you to read and commit, the same state RULING-047 is in right now.

## 6. Verification

`make gates` first (it catches the route-meta parity break cheaply), then `make verify`. New and updated tests: legacy seat-id aliases in `enrollSeats.test.ts`, the seven-room directory in `schoolDirectory.test.ts` and `SchoolCutaway.test.tsx`, `recommend.test.ts` for the renamed ids, `apiCheckout.test.ts` for the renamed env vars, and a render test for the lesson invite covering pass-then-show and dismiss-then-stay-gone.