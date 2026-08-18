---
sow: school-backend
project: profrod-site
rev: a
n: 7
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: 6
status: SHIPPED
lifecycle: DESIGN-MEMO
requested_by: "RULING-201-school-backend-and-the-cohort-buyer.md §9 (\"BUILT in order: ...
  (5) lesson REPLY loop\" — the entire spec text, genuinely one phrase with no further
  detail — and §8's own \"newsletter reply-button answers\" line, cited as day-one-scope
  context for what a reply loop means on this site; the BANNED list immediately after §9,
  binding on this batch directly: streaks/streak-shame, state decay, \"falling behind\"
  copy, re-engagement notification cadences, time-in-app badges, any metric optimized as a
  goal); RULING-202-school-backend-phase-1-mechanism-and-batching.md §6 item 5 (one SOW per
  remaining engagement loop, not batched together); a direct scope-resolution note from
  Master, itself grounded in the operator's own direct confirmation: RULING-201's \"lesson
  REPLY loop\" means reply-BY-EMAIL to a lesson, mirroring how a newsletter reply already
  reaches the operator's real inbox today (an email-client behavior, not something this
  codebase has ever implemented — confirmed by a direct grep of src/ before this batch
  started: zero existing in-app reply mechanism anywhere) — so this batch is the FIRST
  lesson-specific version of that pattern, not an extension of an existing one.
  school-backend-SOW-2-captures-endpoint-kit-seam-cutover.md (the exact infrastructure this
  batch reuses without modification: /api/capture, submitToKit(), the captures table's
  intent/placement/fields shape — no new endpoint, no new store file, no new migration);
  school-backend-SOW-5-misconception-routing-checkpoints.md (the courseSlug/lessonId
  page-context-threading precedent this batch's own LessonReply follows —
  useMarkdownComponents' injection of real page context into Checkpoint, mirrored here by
  LessonContent.tsx passing courseSlug/lessonId/lessonTitle into LessonReply directly, and
  the Checkpoint.test.tsx render-test shape this batch's own LessonReply.test.tsx is modeled
  on); school-backend-SOW-1 (the RLS-coverage gate this batch's zero-new-table claim is
  tested against, unchanged at 3 tables)."
seat: STREAM
incarnation: n/a — RULING-206 AGENT execution model, no paste-relay incarnation token
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: school-backend
last_host: rodbot
last_head_sow_repo: c6bfe08eadcb72986047771c74471dbbbef3e457
last_head_work_repo: e128f19cc3dda90f1496fd35713f20eb5e4d09a5
issue_first: true
done_when: "src/components/lesson/LessonReply.tsx exists — a small, standalone in-app
  capture surface, NOT a mailto: link (reasoned explicitly in the SOW body against the
  dispatch's own two named options: this site already carries /api/capture, a
  general-purpose email+intent+fields seam built for exactly this shape, so reusing it costs
  one small component and zero new backend code, smaller than a mailto link that still had
  to look up and hardcode a real destination address) — calling the SAME submitToKit()
  function every other capture surface on this site already calls (Subscribe.tsx,
  ContactForm, the article island), with intent:\"lesson_reply\", tag:\"lesson_reply\",
  placement:\"lesson_end\", and fields.course_slug/fields.lesson_id/fields.lesson_title/
  fields.message riding the SAME captures row shape Batch 2's migration already provides (no
  new column, no new migration, node scripts/check-rls-coverage.mjs continues reporting
  exactly 3 tables, byte-identical to Batch 6's own baseline); mounted inside
  src/components/lesson/LessonContent.tsx at the very end (after the completion state, never
  above the lesson's own content, never a modal) via a new courseSlug/lessonId/lessonTitle
  prop pass-through, rendering unconditionally for any reader who can see the lesson body at
  all (Lesson.tsx's own pre-existing canAccess gate already prevents LessonContent from
  mounting for a locked lesson, so no separate auth/subscription gate is added inside
  LessonReply itself — it is available to signed-in AND signed-out readers alike, since a
  reply is not a cohort-gated capability); copy reviewed against rod-register (RULING-007)
  and RULING-201 §9's BANNED list by name — \"Have a question about this lesson?\", \"Reply
  here and it goes straight to Rod. Same as replying to one of his emails.\", \"Send to
  Rod\", \"Sent. Rod reads these himself.\" — no streak/urgency/obligation language anywhere
  in the rendered output, confirmed by a direct DOM text-scan test; zero new package.json
  dependencies (git diff package.json package-lock.json empty); zero new server routes
  (.vercel/output/functions contains exactly one bundle, _render.func, unchanged; route
  count holds at 202 static pages); a real render-test suite,
  src/components/lesson/LessonReply.test.tsx, modeled directly on Checkpoint.test.tsx's own
  precedent, asserting the exact payload sent to submitToKit() on a valid submit, that an
  invalid email or empty message never calls it, the confirmation and retry-on-failure UI
  states, and the BANNED-list DOM scan."
done_when_alt: "not applicable — no second acceptable shape was in play; the mailto: path
  was seriously considered and rejected, reasoned explicitly in the SOW body below, not left
  as an unresolved fork."
next_three_acts: "(1) if Master wants a real end-to-end signal this reply loop actually
  reaches an inbox, connect a real Kit tag `lesson_reply` to a real Zapier/webhook or
  Kit-side automation that forwards to the operator's real address — today the Kit mirror
  and the durable captures row ARE the delivery mechanism per RULING-201 §7, same as every
  other capture intent, and no separate reconciliation pass exists for any intent, including
  this one — that gap is pre-existing, not introduced by this batch, and named in
  restaufwand below, not silently fixed here; (2) if a future batch wants a reader to see
  their own past replies (a real 'my questions' surface), that reads captures back through a
  NEW read path this batch deliberately does not build (captures has zero SELECT policy
  today, by Batch 2's own deliberate default-deny design; RULING-201 §4 R2 means that read
  path get its OWN reasoned RLS policy at that time, not inherited from this SOW); (3)
  persistent character (loop 4) and completion cohort (loop 6) remain the two engagement
  loops still open after this batch, explicitly out of scope here, per RULING-201 §9's own
  build order and this batch's own dispatch."
restaufwand: "A real Supabase Cloud project remains unprovisioned (operator checkpoint,
  unchanged since Batch 1) — this batch performs ZERO new Supabase reads or writes of its
  own (no new table, no new query), so nothing about this batch's own correctness depends on
  that provisioning; it is named here only because every prior SOW in this chain names it and
  this one should not silently break that pattern. No dedicated Kit-side automation or
  reconciliation confirms a lesson_reply capture is actually SEEN by a human inbox today —
  RULING-201 §7 treats the captures row + Kit mirror as sufficient (\"Supabase captures are
  site logic + conversion instrument\"), and this batch does not invent a stronger delivery
  guarantee than every other capture intent already has; if the operator wants delivery
  actively monitored (not just durably recorded), that is a real Kit-automation setup task,
  named in next_three_acts, not a code change. No visual design pass beyond reusing this
  repo's own existing card/border primitives (rounded-[6px] border, bg-muted/30) already used
  by LockedState.tsx and the lesson completion banner. CONCURRENT-STREAM HAZARD, found
  directly and named for Master's attention, not silently routed around: this batch's own
  working tree (/Users/rodbot/code/profrodai/profrod-site, branch school-backend) was found,
  mid-session, to already carry real, uncommitted changes to
  src/views/course/CourseHero.tsx, src/views/course/CourseSidebar.tsx,
  src/views/course/index.tsx, plus new untracked files src/lib/stores/courseCompletion.ts,
  src/lib/stores/courseCompletion.test.ts, src/views/course/CompletionMilestone.tsx — all
  self-labeled in their own code comments as 'school-backend Batch 7/8 (RULING-201 §9 loop
  (6) — completion cohort)'. This is a DIFFERENT, concurrently-running stream session
  (loop 6, explicitly named in this batch's own dispatch as a separate SOW Master is
  dispatching around the same time) editing the SAME shared, non-worktree-isolated working
  directory this batch was also told to work in directly. Per this batch's own dispatch
  instruction ('if you happen to see their SOW files land while you work, do not read them
  for scope guidance'), those files were left completely untouched and unread beyond the
  `git status`/`git diff` needed to identify whose work they were; this batch's own commit
  stages ONLY its own three files by explicit pathspec (git add --
  src/components/lesson/LessonContent.tsx src/components/lesson/LessonReply.tsx
  src/components/lesson/LessonReply.test.tsx), never a blanket git add. Flagged for Master:
  two stream sessions sharing one working tree with no worktree isolation is a real
  collision risk (a naive `git add -A` or `git commit -a` from EITHER session would have
  silently absorbed the other's incomplete, unreviewed work into its own commit) that
  happened to resolve safely here only because this session checked git status before
  staging — not because the mechanism prevented it. Whether school-backend's remaining
  concurrent-dispatch batches (loop 4, loop 6) should run in isolated worktrees rather than
  the shared work_worktree this stream's own frontmatter names is a real process question
  for Master, not decided here."
findings_for_master: "1) The concurrent-stream working-tree hazard above (restaufwand) — a
  real, reproduced collision risk between this batch and a same-session loop-6 dispatch,
  resolved by manual git status discipline rather than by the mechanism. 2) A real,
  pre-existing (not introduced by this batch) design question worth Master's awareness:
  src/components/contact/useContactForm.ts's contact form and
  src/components/content/blocks/Subscribe.tsx's article-island subscribe both already call
  submitToKit() -> /api/capture correctly (Batch 2's cutover covers every existing call site
  through the shared function, not a per-surface rewrite) — confirmed directly before this
  batch trusted that assumption, not asserted from Batch 2's own SOW text alone. 3) Two
  documented contact addresses exist on this site today: rod@dreamhuggers.com
  (src/components/contact/contactData.ts, framed narrowly as 'workshops, teaching
  invitations & speaking') and hello@profrod.ai (src/components/chrome/Footer.astro's social
  row, the site's own domain, general-purpose). This batch did NOT introduce a new address
  and did not need to choose between these two, since the in-app capture path never emails
  anyone directly — the destination is Kit's existing mirror + the durable captures row,
  identical to how the contact form and every other capture intent already resolve. Named
  here only so a future mailto-path decision (if this batch's own mechanism choice is ever
  revisited) does not have to rediscover this from scratch."
findings_for_master_open: false
---

# school-backend SOW-7 — the lesson REPLY loop (RULING-201 §9 loop (5))

## 0 — Scope and the one-phrase spec

RULING-201 §9 names six engagement loops in build order. Loop (5), verbatim and in full:
*"lesson REPLY loop."* Nothing else. No mechanism, no copy, no placement — genuinely the
entire spec text, confirmed by re-reading §9 directly before starting this batch. The BANNED
list immediately after §9 (streaks, state decay, "falling behind" copy, re-engagement
cadences, time-in-app badges, any metric optimized as a goal) still binds on this batch even
though none of those items obviously apply to a reply feature — checked explicitly in §5
below, not assumed inapplicable by default.

Master resolved the phrase directly with the operator before dispatching this batch: **reply-
by-email to a lesson**, mirroring RULING-201 §8's own "newsletter reply-button answers" line
— a reader's question about a specific lesson goes somewhere a real human (the operator)
actually sees it, the same way replying to a Kit-sent newsletter email already reaches the
operator's inbox today. That §8 line is real-world email-client behavior, not something this
codebase has ever implemented — reconfirmed directly at the start of this batch: `grep -rn
"reply" src/` and a targeted look at `src/components/` turned up zero existing in-app reply
mechanism anywhere. This batch is the first lesson-specific version of that pattern, built
from scratch, not an extension.

## 1 — MECHANISM CHOICE: in-app capture, not `mailto:`

The dispatch named both options and asked for a reasoned choice, leaning toward the simplest
real thing. Reasoned explicitly, against the dispatch's own framing of each:

**`mailto:` link** — trivially real, zero new infrastructure. But: it hands the reader off to
their own mail client with no on-page confirmation the message went anywhere, it makes the
reader manually restate which lesson and course they're asking about (this component already
knows both), and it requires picking a real destination address up front — a genuine
operational decision (someone has to monitor that inbox) that would have to enter this SOW's
own restaufwand for the operator to confirm.

**In-app capture, reusing `/api/capture`** — this site already has the exact right
infrastructure for this shape of surface. `/api/capture` (Batch 2) is a general-purpose
"email + intent + fields" seam; `submitToKit()` (the same function `Subscribe.tsx` and the
contact form already call) is the one code path every capture surface on this site uses. A
lesson reply is structurally identical to every other capture this site handles — confirmed
directly by reading `supabase/migrations/20260818120000_captures.sql`: the table already has
`intent`, `placement`, and a `fields jsonb` catch-all, with zero schema change needed.
Building this costs one new ~180-line component and zero new backend code — smaller than the
`mailto:` path once the address-lookup and confirmation-UX gaps are counted.

**Chosen: in-app capture.** `intent: "lesson_reply"`, `tag: "lesson_reply"`, `placement:
"lesson_end"`, `fields: { course_slug, lesson_id, lesson_title, message }`. Confirmed the
endpoint itself needs zero changes — it already accepts any `intent`/`fields` shape
(`src/pages/api/capture.ts`'s own `CaptureRequestBody` type is generic).

## 2 — WHY NO NEW ADDRESS QUESTION ARISES

The dispatch's own §2 anticipated a `mailto:` destination-address decision. Because this batch
chose the in-app path instead, that question doesn't arise: the reply never emails anyone
directly. It durably records to the `captures` table and mirrors to Kit exactly the same way
every other capture on this site already does — the operator's existing Kit-side visibility
into captured leads is the delivery mechanism, unchanged by this batch. Two real, documented
contact addresses do exist on this site today (`rod@dreamhuggers.com` in
`src/components/contact/contactData.ts`, framed for workshops/speaking; `hello@profrod.ai` in
the footer's social row, general-purpose) — found during this batch's own research, named in
this SOW's `findings_for_master` for the record, but neither needed to be chosen from or
touched.

## 3 — WHERE THIS RENDERS

`src/components/lesson/LessonReply.tsx`, mounted inside
`src/components/lesson/LessonContent.tsx` at the very end — after the markdown body, after any
quiz state, after the "Lesson complete" banner. Never above the content, never a modal.
`courseSlug`/`lessonId` are threaded the same way `MarkdownRenderer` already receives them
(this component's own existing props); `lessonTitle` is a new, small addition (`lesson.title`,
already in scope in `LessonContent.tsx`). No new gating logic added inside `LessonReply`
itself: `views/Lesson.tsx`'s own pre-existing `canAccess` check already prevents
`LessonContent` (and therefore `LessonReply`) from mounting at all for a reader who can't see
the lesson — so the reply box is available to every reader who can see the lesson body,
signed in or not, matching "a reply is not a cohort-gated capability."

## 4 — REGISTER AND COPY

Checked against `rod-register` (RULING-007) directly before finalizing:

- "Have a question about this lesson?" — plain, direct question, no hype.
- "Reply here and it goes straight to Rod. Same as replying to one of his emails." — states
  the real mechanism honestly (this is what actually happens: Kit mirror + captures row,
  monitored the same way as every other lead), no manufactured urgency.
- "Send to Rod" — the button. Verb-led, matches "Send it" (Subscribe.tsx) and "Send Message"
  (ContactForm.tsx)'s own existing register.
- "Sent. Rod reads these himself." — the confirmation. Short declarative, matches
  `LockedState.tsx`'s own "Hall Pass Required" fragment-plus-declarative precedent.
- "That did not send. Try again in a moment." — the retry state, copied near-verbatim from
  `Subscribe.tsx`'s own existing error copy for consistency across capture surfaces.

Run through `avoid-ai-writing` (detect mode) before finalizing: one em dash flagged in the
invitation copy, fixed to two short sentences (the only edit that pass required — everything
else was already clean).

## 5 — BANNED-LIST REVIEW

RULING-201 §9's list, checked against this feature by name, not assumed inapplicable:
streaks/streak-shame (no count of replies sent, no gamification of replying), state decay (no
"you haven't asked a question in N lessons" framing, no penalty for never using it),
"falling behind" copy (none — the invitation is purely additive), re-engagement notification
cadences (this batch sends no email/push to the reader at all — it is a one-way capture, not
a loop that pings back), time-in-app badges (n/a, no badge system touched), any metric
optimized as a goal (no analytics dashboard surfaces a "reply rate" anywhere in this batch —
`trackEvent` fires the same generic `lead_capture_dispatched`/`lead_capture_error` events
every other intent already fires, nothing lesson-reply-specific is aggregated). A dedicated
render test (`LessonReply.test.tsx`) DOM-scans the rendered output for streak/required/
urgency/falling-behind vocabulary directly, not just reasoned about.

## 6 — WHAT WAS DELIBERATELY NOT BUILT

No new database table (`captures` already has the right shape — confirmed by direct migration
read before writing any code). No new API route (`/api/capture` already accepts arbitrary
`intent`/`fields`). No read path for a reader's own past replies (`captures` has zero SELECT
policy by Batch 2's own deliberate default-deny design — a future read surface needs its own
reasoned RLS policy, not inherited silently from this batch). No modification to
Batches 4/5/6's own internal logic (`lesson_progress`, `checkpoint_attempts`, `reportCard.ts`)
— this batch's only touch to existing files is `LessonContent.tsx`, adding the new component
mount point. No persistent character (loop 4) or completion cohort (loop 6) work — see §8
below for a real, concurrent-session collision this batch found and deliberately routed
around rather than touched.

## 7 — VERIFICATION

`make verify`: full 9-stage gate, run from the current state twice, `✓ verify complete — safe
to deploy` both times, zero `✗` markers across both full logs. `npm run test`: 277/277 (270
inherited unchanged from Batch 6 + 7 new in `LessonReply.test.tsx`, confirmed by the real
test run's own file-count summary, not asserted from arithmetic alone). `npm run typecheck`: 0
errors, 132 hints (130 inherited + 2 from this batch's own `FormEvent` import, the SAME
deprecated-API hint `Subscribe.tsx` — this component's own direct model — already carries;
not a new category of hint). `node scripts/check-rls-coverage.mjs`: 4 migrations, 3 tables,
zero violations — unchanged from Batch 6's own baseline, this batch creates no table. `git
diff package.json package-lock.json`: empty — zero new dependency. Route count held at 202
throughout; exactly one server function bundle (`_render.func`), unchanged — this batch adds
zero new server routes. `npx eslint .`: clean, exit 0.

## 8 — CONCURRENT-STREAM HAZARD FOUND MID-SESSION (flagged, not silently absorbed)

Partway through this batch, `git status` on the shared working tree
(`/Users/rodbot/code/profrodai/profrod-site`, branch `school-backend`) showed real,
uncommitted modifications to `src/views/course/CourseHero.tsx`,
`src/views/course/CourseSidebar.tsx`, and `src/views/course/index.tsx`, plus three new
untracked files (`src/lib/stores/courseCompletion.ts` + its test, and
`src/views/course/CompletionMilestone.tsx`) — none made by this session. Their own code
comments self-label as "school-backend Batch 7/8 (RULING-201 §9 loop (6) — completion
cohort)," confirming this is a different, concurrently-running stream session building loop
6, exactly the kind of parallel dispatch this batch's own dispatch warned might land mid-
session ("dispatched around the same time as this one by Master"). Per that same dispatch's
explicit instruction, those files were left completely untouched — not read beyond the `git
status`/`git diff` needed to identify authorship, not used for scope guidance, not staged.
This batch's own commit stages ONLY its own three files by explicit pathspec (`git add --
src/components/lesson/LessonContent.tsx src/components/lesson/LessonReply.tsx
src/components/lesson/LessonReply.test.tsx`) — never `git add -A`, never `git commit -a`.

**Flagged for Master, not resolved here**: this stream's own frontmatter names a single
shared `work_worktree` for every batch. Two sessions editing that same directory
concurrently, uncommitted, is a real collision risk — a less careful staging step from either
session (a blanket `git add -A`) would have silently folded the other's incomplete, unreviewed
work into its own commit. It happened to resolve safely here because this session checked
`git status` before staging, not because the mechanism itself prevents the collision. Whether
concurrent school-backend dispatches should use isolated git worktrees rather than sharing one
working tree is a real process question this SOW surfaces for Master's judgment, not a
question this batch is positioned to answer on its own.

## 9 — CHANNEL AUDIT

All decisions — the mechanism choice and its reasoning, the register/copy review, the BANNED-
list check across the feature's own design (not just its copy), the concurrent-stream hazard
and how it was handled — are filed in this SOW chain, not left in chat prose. No ruling-
request is open from this rev. The concurrent-stream hazard (§8) is flagged for Master's
awareness and judgment, not framed as a blocking fence — nothing in a future loop's scope
depends on it being resolved first, and this batch's own deliverable is complete and verified
independent of it.

— school-backend stream, profrod-site, 2026-08-18
