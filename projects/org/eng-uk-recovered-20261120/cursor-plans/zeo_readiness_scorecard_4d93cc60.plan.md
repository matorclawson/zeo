---
name: ZEO Readiness Scorecard
overview: Replace the placeholder `/quiz` with an in-universe ZEO readiness scorecard that diagnoses cohort ICP fit, tiers leads into three awareness buckets, captures them in Kit with score metadata, and routes mid/high leads through a 4P pre-sell content stack built from existing site assets (with video slots for later).
todos:
  - id: rewrite-data
    content: Replace quiz.ts persona/XP model with ZEO readiness questions, weighted tier scoring, and diagnosis result payloads
    status: completed
  - id: quiz-flow
    content: Rebuild Quiz.tsx landing + question flow in classroom voice; add email gate before diagnosis unlock
    status: completed
  - id: results-tiers
    content: Rewrite QuizResult into tiered diagnosis UI with distinct low vs mid/high next paths
    status: completed
  - id: content-stack
    content: Build 4P ContentStack stepper (Pain/Promise/Process/Proof) using existing pages/articles + video placeholders
    status: completed
  - id: kit-apply
    content: Wire Kit capture (scorecard gate) and school-application handoff with sa_tier/score fields
    status: completed
  - id: discovery-copy
    content: Update Footer, School, Courses, Sitemap, PageMeta entry points to readiness scorecard naming
    status: completed
isProject: false
---

# ZEO Readiness Scorecard

## Goal

Turn [`/quiz`](src/pages/Quiz.tsx) from a dummy “Find Your Stack” path-finder into a **cohort pre-selling machine**: diagnose the lead, score readiness, capture email with tier tags, then route them through a **Pain → Promise → Process → Proof** stack before apply (or to free nurture if they are not ready).

Route stays `/quiz` (already linked in footer, sitemap, prerender). Copy and mechanics change completely.

## Who this diagnoses

Mirror [`School.tsx`](src/pages/School.tsx) filters (`FOR_YOU` / `NOT_FOR_YOU`), organised by **business situation** (RULING-025), not practitioner role:

- Runs something with real revenue
- Manual admin is eating the week
- Next hire would be for admin work
- Can read code or will learn fast
- **Not:** no business yet, raising to hire a team, wants to sell agent builds to clients

## Funnel shape

```mermaid
flowchart TD
  entry[Landing on /quiz] --> questions[Readiness questions]
  questions --> gate[Email gate unlocks diagnosis]
  gate --> score[Tier scoring]
  score --> low[ProblemAware]
  score --> mid[SolutionAware]
  score --> high[MostAware]
  low --> nurture[Free course + articles + community]
  mid --> stack[4P content stack]
  high --> stack
  stack --> pain[Pain: diagnosis breakdown]
  pain --> promise[Promise: outcome]
  promise --> process[Process: how the month works]
  process --> proof[Proof: operating record]
  proof --> apply[Apply to ZEO Charter with tier fields]
  high -.->|skip optional| apply
```

## 1. Rewrite assessment data and scoring

Replace the persona/XP model in [`src/data/quiz.ts`](src/data/quiz.ts) with a readiness schema:

- **Questions (~7–8):** business reality, manual-work load, next-hire intent, technical willingness, awareness of agent workforces, urgency, budget posture, and a hard disqualifier (e.g. “I want to sell agent builds”).
- **Scoring:** weighted points into three tiers — `problem_aware` | `solution_aware` | `most_aware` — plus soft/hard disqualifiers that force low tier even if other scores are high.
- **Result payload:** tier id, title, tagline, diagnosis copy (“the gap”), score summary dimensions, recommended next path, and which 4P assets to show.

Drop cosmetic XP, streak-as-game, emoji-heavy “path discovered” framing. Keep classroom register: chalk progress, Prof Rod, receipts language.

Example dimension labels (shown on results): *Business footing*, *Admin load*, *Hire alternative*, *Steering readiness*, *Urgency*.

## 2. Keep shell, rebuild quiz UX for diagnosis

Reuse page shell and motion patterns in [`Quiz.tsx`](src/pages/Quiz.tsx), [`QuizQuestion.tsx`](src/components/quiz/QuizQuestion.tsx), [`QuizProgress.tsx`](src/components/quiz/QuizProgress.tsx); rewrite content and result flow.

**Landing:** e.g. “Where does your week go?” / “A short readiness scorecard for operators deciding whether the next hire is the only option.” ~3 min, no XP.

**Questions:** same one-at-a-time UI; options become situation statements (optional chalk icons, not gamified emojis).

**After last answer → email gate (before full diagnosis):** inline form (pattern from School `ApplyForm` + [`submitToKit`](src/hooks/useKitSubscribe.ts)):

- `intent`: `readiness_scorecard`
- `tag`: `scorecard_{tier}` (e.g. `scorecard_most_aware`)
- `placement`: `quiz_results_gate`
- `fields`: `sa_tier`, `sa_score_total`, key answer ids, optional one-line “what do you run”

Then unlock the diagnosis view.

## 3. Tiered results + deep “what happens next”

Rewrite [`QuizResult.tsx`](src/components/quiz/QuizResult.tsx) into a multi-step post-result experience (new components under `src/components/quiz/` as needed):

### Tier routing

| Tier | Diagnosis framing | What happens next |
|------|-------------------|-------------------|
| **Problem aware** | Feels the admin pain / curious, not ready for a cohort | Free path: Lesson 1 / [`claude-code-for-business`](content/courses/claude-code-for-business/), key articles, community. Soft CTA to re-take later or newsletter. No apply push. |
| **Solution aware** | Has a real operation, exploring options | Full **4P stack**, then soft apply (“If this still fits, Rod reads applications himself”). |
| **Most aware** | Fits FOR_YOU, urgency/budget signals | Full **4P stack** with apply elevated; optional “skip to apply” after Pain. Prefill apply with business note + attach `sa_tier` / score fields. |

### 4P content stack (ship with existing assets + video placeholders)

In-page stepper after diagnosis (mid/high). Each step: one headline, one short supporting sentence, one primary asset, next control.

| P | Role | Ship now (existing) | Placeholder for later |
|---|------|---------------------|------------------------|
| **Pain** | Feel the gap | Written diagnosis from answers + short “what this means” breakdown on-page | Optional embed slot for results-breakdown video |
| **Promise** | Big outcome | School promise copy + link into ungated Lesson 1 and/or [what-is-a-zero-employee-organization](content/articles/what-is-a-zero-employee-organization.md) | VSL / PASTOR video slot |
| **Process** | How it works + objections | School “The month” strands + Five Practices lesson link; short FAQ (disqualifiers, “not a certificate”, Rod reads apps) | Founder presentation video slot |
| **Proof** | Trust | School meta-proof (“This site was built by the thing you would be building”) + 1–2 field articles (e.g. customer-list walkthrough, unverified-output margin) + About credibility | Long-form testimonial video slots |

Video slots: simple branded empty state (“Film pending”) that does not block the stack — so the UX is complete when assets land.

### Apply handoff

Reuse School apply fields (email + “what do you run”) on the final stack step for mid/high, posting with:

- `intent`: `school-application` (or keep `readiness_scorecard` + tag that marks high-intent — prefer **`school-application`** for high so Kit sequences stay coherent, plus `sa_from_scorecard=1`, `sa_tier`, score summary)
- Prefer high-intent path: `intent: school-application`, `placement: quiz_stack_apply`, fields carrying scorecard metadata

Low tier never hits this form.

## 4. Wire discovery and in-universe naming

Update entry copy/links (still `/quiz`):

- [`Footer.tsx`](src/components/Footer.tsx): “Quiz” → “Readiness scorecard” (or “Where does your week go?”)
- [`Courses.tsx`](src/pages/Courses.tsx) CTA that points at `/quiz`
- [`School.tsx`](src/pages/School.tsx): secondary CTA above/beside apply — “Not sure yet? Take the readiness scorecard” → `/quiz`
- [`Sitemap.tsx`](src/pages/Sitemap.tsx) + [`PageMeta`](src/pages/Quiz.tsx) title/description
- Prerender already includes `/quiz` — no route change needed

Tone: classroom / receipts, aligned with School — not “sovereign stack / XP / MatorApproved”.

## 5. Implementation files (expected)

| Action | File |
|--------|------|
| Rewrite data + `calculateTier()` | [`src/data/quiz.ts`](src/data/quiz.ts) (or rename to `readiness.ts` and update imports) |
| Landing + flow + email gate | [`src/pages/Quiz.tsx`](src/pages/Quiz.tsx) |
| Diagnosis + tier CTAs | [`src/components/quiz/QuizResult.tsx`](src/components/quiz/QuizResult.tsx) |
| New: 4P stepper | `src/components/quiz/ContentStack.tsx` (and small step presenters) |
| New: results email/apply forms | `src/components/quiz/ScorecardCapture.tsx` |
| Tone down progress chrome | [`src/components/quiz/QuizProgress.tsx`](src/components/quiz/QuizProgress.tsx) |
| Option UI without gamified emoji requirement | [`src/components/quiz/QuizQuestion.tsx`](src/components/quiz/QuizQuestion.tsx) |
| Nav/CTA copy | Footer, Courses, School, Sitemap |
| Optional Kit intent type | [`src/contexts/auth/types.ts`](src/contexts/auth/types.ts) only if AuthModal is reused; prefer dedicated inline forms like School |

## Out of scope (explicit)

- No Calendly / live booking (site is async Kit + Rod replies)
- No Score App / third-party quiz embed — first-party, on-brand
- No real VSL/testimonial video production in this pass — placeholders only
- Leave [`/stack-builder`](src/pages/StackBuilder.tsx) alone (hardware recommender, separate job)
- Lesson-quiz infrastructure unchanged

## Success criteria

1. `/quiz` reads as ZEO/classroom, not sovereign-stack placeholder.
2. Completing the scorecard captures email in Kit with tier + score metadata.
3. Low / mid / high see different next steps; only mid/high walk the 4P stack toward apply.
4. High-intent apply from the stack carries scorecard context so Rod can triage.
5. Video slots exist so media can drop in without redesigning the funnel.