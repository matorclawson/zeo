---
name: Welcome page rewrite
overview: Rewrite `/welcome` so its copy matches what Prof Rod actually is — a free classroom for delegating real business work to AI agents — and turn the cosmetic "Quick Question" buttons into a working path chooser that reveals three real, hand-picked pieces of content per role.
todos:
  - id: hero
    content: Rewrite the ListingPageHero badge/title/accent/subhead in src/pages/Welcome.tsx to classroom + weekly-lesson positioning, and reduce the sections nav array to four entries (expect, email, start, you)
    status: completed
  - id: valueprops
    content: Replace the five valueProps (OpenClaw, hardware benchmarking, deployment playbooks, live session) with the weekly lesson, field notes, worked examples, essays, and the Lab; swap Cpu/Radio icons for classroom icons and remove unused imports
    status: completed
  - id: email
    content: Rewrite the email checklist reply prompt from 'Reply with Operator' to asking for the one task they'd hand over first
    status: completed
  - id: remove-claims
    content: "Delete the WhatsApp community section and the Friday live session section, including the dead #upcoming-session button and the brandGlobals.operatorCount line"
    status: completed
  - id: lesson-one
    content: Add a new id="start" section pointing to the free ungated Lesson One (/courses/claude-code-for-business/lesson/01-chatbot-to-coworker), with a slim honest strip for /community and /school
    status: completed
  - id: chooser
    content: Replace the dead-anchor segments array with a StartingPoint model of five roles, each carrying three verified content links; render chips as buttons with aria-pressed that reveal recommendation cards on click
    status: completed
  - id: analytics
    content: Fire trackEvent("cta_click", ...) on each revealed recommendation link, matching the shape used in QuizResult.tsx
    status: completed
  - id: verify
    content: Run make lint and make typecheck, and check the page in the dev server
    status: completed
isProject: false
---

# Welcome page rewrite

Everything below is one file: [src/pages/Welcome.tsx](src/pages/Welcome.tsx). No route, meta, or content changes needed — `/welcome`'s entry in [src/data/staticRouteMeta.mjs](src/data/staticRouteMeta.mjs) ("You've joined Prof Rod. Here's what happens next.") is already correct, and [scripts/prerender.mjs](scripts/prerender.mjs) only emits head tags for static routes, so there is no prerendered body to keep in sync.

## The problem

The page still sells the old positioning: "Operator Class", "sovereign agent stacks", "No SaaS lock-in", OpenClaw updates, Mac Mini / RTX hardware benchmarking, an invite-only WhatsApp group, and a Friday live session. The rest of the site — [ChalkboardHero.tsx](src/components/home/ChalkboardHero.tsx), [About.tsx](src/pages/About.tsx), [Footer.tsx](src/components/Footer.tsx) — sells a *free classroom for Zero-Employee Organizations*: one lesson a week, delegation and verification, a worked example you can copy on Monday. Three links are also dead: `#founder`/`#operator`/etc. and `#upcoming-session` have no targets anywhere in the repo.

## 1. Hero and section nav

Rewrite the `ListingPageHero` props: badge "You're enrolled" instead of "Newsletter Confirmed", drop the "Operator Class" accent for classroom language, and replace the sovereign-infrastructure subhead with the home page's actual promise — one lesson a week on handing real work to an agent and being able to prove it got done. Free, and it stays free.

The `sections` array shrinks from five to four, since one section is being removed:

```ts
const sections = [
  { id: "expect", label: "What Arrives" },
  { id: "email", label: "Check Email" },
  { id: "start", label: "Start Now" },
  { id: "you", label: "Where to Start" },
] as const;
```

## 2. "What arrives" — rewrite the five value props

Replace `valueProps` (OpenClaw updates, hardware benchmarking, deployment playbooks, live session invites) with the five things the site actually ships, matching the shelves named in the home page syllabus: the weekly lesson, the field notes in between, the worked examples (spreadsheet reconciliation, contract folder to renewals tracker, the monthly report that writes itself — all real lessons in [content/courses/claude-code-for-business](content/courses/claude-code-for-business)), the essays on cost and where it breaks, and the Lab. Swap the `Cpu`/`Radio` icons for classroom-appropriate ones (`GraduationCap`, `NotebookPen`, `FlaskConical`) and drop the now-unused imports.

The closing line changes from "Running AI infrastructure that produces real outcomes" to the delegation-and-evidence framing.

## 3. Email deliverability — keep the section, fix one line

The checklist stays (it is genuinely useful), but `'Reply with "Operator" so I know you\'re real'` becomes a reply prompt that is both honest and useful to Rod: reply with the one task they would hand over first.

## 4. Remove the two false claims, replace with Lesson One

Per your call, both the invite-only WhatsApp community section and the "Every Friday: Live Operator Session" section come out, along with the dead `#upcoming-session` button and the `brandGlobals.operatorCount` line.

In their place, one section (`id="start"`) pointing at the strongest thing that actually exists and is free and ungated: **Lesson One, "Chatbot vs. Coworker"** at `/courses/claude-code-for-business/lesson/01-chatbot-to-coworker`. Below it, a slim two-line footer strip with the honest versions of the other two offers, worded the way their own pages word them:

- The practitioners are at [/community](src/pages/Community.tsx), which forwards to zeroemployee.org — free, open, nothing sold.
- The paid cohort has its own page, `/school`, and it will not come looking for you here (mirroring the home page's Dismissal copy).

## 5. "Quick Question" becomes a working path chooser

This is the substantive behavioral change. Replace the `segments` array of dead anchors with role definitions that each carry three real destinations, following the existing pattern in [QuizResult.tsx](src/components/quiz/QuizResult.tsx):

```ts
type StartingPoint = {
  id: string;
  label: string;        // "I run a business"
  intro: string;        // one line acknowledging the pick
  picks: readonly { label: string; href: string; kind: string; description: string }[];
};
```

Clicking a chip sets local state and reveals three cards below it (animated in with `AnimatePresence`), each a real `<Link>` to a verified route. Proposed mapping, all slugs confirmed to exist:

- **I run a business** — Lesson 1 "Chatbot vs. Coworker"; `/articles/what-is-a-zero-employee-organization`; `/notes/let-claude-interview-you`
- **I manage a team** — `/articles/claude-code-permissions-are-your-org-chart`; Lesson 6 "Demo vs. Production"; `/notes/the-two-correction-rule`
- **I build software** — `/notes/hooks-beat-instructions`; `/articles/when-to-let-an-agent-run-unsupervised`; `/notes/worktrees-for-real-parallelism`
- **I work for myself** — `/articles/clean-a-messy-customer-list-with-claude-code`; Lesson 3 "Two Spreadsheets That Don't Match"; `/notes/run-init-before-anything-else`
- **I'm just curious** — `/articles/what-claude-code-changes`; `/articles/why-ai-agents-dont-dissolve-the-firm`; `/quiz`

Implementation notes: the chips become real `<button>` elements with `aria-pressed`, not anchors, so there are no dead hrefs and keyboard users get correct semantics. Each revealed card fires `trackEvent("cta_click", { content_id: "welcome_starting_point", content_type: <roleId>, destination: <href> })`, the same shape [QuizResult.tsx](src/components/quiz/QuizResult.tsx) already uses, so Rod gets real data on which reader type picks what. Selection is component state only — no localStorage, no Kit call, no email re-ask.

Note that listing pages such as `/articles` and `/notes` filter with local state and ignore `?category=` / `?tag=` (only `/stack` reads search params, in [src/pages/stack/hooks.ts](src/pages/stack/hooks.ts)), which is why every pick links to a concrete document rather than a pre-filtered listing.

## 6. Verify

`make lint && make typecheck` covers the unused-import and type risk; `make verify` is the full gate if you want it before deploying.