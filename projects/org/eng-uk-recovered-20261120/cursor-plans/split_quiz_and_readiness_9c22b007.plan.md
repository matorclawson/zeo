---
name: Split Quiz and Readiness
overview: Move the Charter-fit assessment into a participant-centered readiness section on `/school`, and repurpose `/quiz` as a useful Five Practices delegation diagnostic with mastery archetypes, tailored recommendations, and unobtrusive lead qualification.
todos:
  - id: split-models
    content: Separate the public delegation diagnostic model from internal School readiness scoring and display types
    status: completed
  - id: public-diagnostic
    content: Rebuild /quiz with Five Practices scenarios, mastery dimensions, archetypes, and tailored participant recommendations
    status: completed
  - id: public-capture
    content: Replace the public result gate with optional send/save capture carrying archetype and context metadata to Kit
    status: completed
  - id: school-readiness
    content: Embed a participant-centered readiness check at /school#readiness while keeping fit scores and tiers internal
    status: completed
  - id: remove-sales-ui
    content: Remove exposed qualification metrics and 4P sales-framework language from participant-facing components
    status: completed
  - id: discovery-routing
    content: Update Footer, Courses, Sitemap, School anchors, and prerender metadata for the split assessment roles
    status: completed
  - id: verify-assessments
    content: Add scoring and privacy-focused tests, then run typecheck, lint, tests, build, and manual path checks
    status: completed
isProject: false
---

# Split Public Quiz from Charter Readiness

## 1. Separate the two assessment jobs

- Keep `/quiz` as the public discovery surface, but replace Charter qualification with **“Chatbot or coworker?” — the Five Practices Delegation Diagnostic**.
- Move the existing Charter readiness flow into an expandable **“I’m not sure if I’m ready”** section at `/school#readiness` in [`src/pages/School.tsx`](src/pages/School.tsx).
- Split the current overloaded [`src/data/quiz.ts`](src/data/quiz.ts) into separate public-diagnostic and private-readiness models so participant feedback cannot accidentally expose sales scoring.

```mermaid
flowchart TD
  publicQuiz[/quiz] --> practiceQuestions[Five Practices scenarios]
  practiceQuestions --> masteryResult[Participant mastery profile]
  masteryResult --> readingPlan[Tailored lesson and exercise]
  masteryResult --> optionalCapture[Send or save my reading plan]
  optionalCapture --> internalSignals[Kit archetype and context metadata]

  school[/school] --> readinessSection[Not sure if I am ready]
  readinessSection --> readinessQuestions[Charter readiness questions]
  readinessQuestions --> nextMove[Participant-facing next move]
  nextMove --> freePath[Learn first]
  nextMove --> preparePath[Prepare a bounded task]
  nextMove --> applyPath[Apply now]
  readinessQuestions -.-> hiddenScoring[Internal Kit score and fit tier]
```

## 2. Rebuild `/quiz` as the Five Practices diagnostic

Create a dedicated data model (for example [`src/data/delegationDiagnostic.ts`](src/data/delegationDiagnostic.ts)) with 8–10 scenario questions rooted in the existing course and notes:

- Plan before execution: spreadsheet reconciliation in Plan Mode
- Bound the job: contract folder versus “automate everything”
- Demand evidence: exceptions, citations, and control totals
- Fail loudly: unreadable scans stay blank and appear in an exception list
- Compound instructions: `CLAUDE.md`, skills, and shorter recurring prompts
- Keep accountability: drafted, not sent
- Recover from context pollution: the two-correction rule
- Review independently: a fresh second session
- Production controls: permissions, baselines, and demo-versus-production checks

Score participant-facing dimensions that teach something useful:

- Briefing discipline
- Scope discipline
- Verification discipline
- Compounding discipline
- Release discipline
- Production readiness

Return one mastery archetype based on the weakest/repeated practice pattern:

1. **Chatbot Operator** — still in the answer loop
2. **Eager Delegator** — hands off work before the brief is stable
3. **Evidence-Literate Manager** — checks well but re-explains every session
4. **Handbook Builder** — instructions compound; release controls need design
5. **Production Operator** — works in checks, baselines, and governance
6. **Harness Engineer** — industrializes the same practices

Refactor [`src/pages/Quiz.tsx`](src/pages/Quiz.tsx), [`src/components/quiz/QuizQuestion.tsx`](src/components/quiz/QuizQuestion.tsx), [`src/components/quiz/QuizProgress.tsx`](src/components/quiz/QuizProgress.tsx), and [`src/components/quiz/QuizResult.tsx`](src/components/quiz/QuizResult.tsx) around this model.

Participant result page:

- Show the archetype, plain-language interpretation, practice profile, strongest habit, and first practice to fix.
- Provide one concrete exercise and tailored links into the appropriate lesson/article/note.
- Do not show Charter fit, awareness tier, budget, urgency, or internal lead score.
- Show the complete useful diagnosis without an email gate; offer **“Send me this diagnosis and reading plan”** afterward using Kit.
- Collect two contextual answers that improve recommendations and qualification without feeling like an application: what kind of work they delegate and which bounded task is on their desk.

## 3. Move and humanize Charter readiness inside `/school`

Extract the current readiness questions/scoring from [`src/data/quiz.ts`](src/data/quiz.ts) into a dedicated model such as [`src/data/schoolReadiness.ts`](src/data/schoolReadiness.ts). Reuse the scoring internally, but expose a separate participant display model.

Add an expandable section in [`src/pages/School.tsx`](src/pages/School.tsx), linked by `/school#readiness`, titled **“I’m not sure if I’m ready for this.”** The section runs the short readiness check in place without navigating away from the cohort page.

Replace internal-facing output with one user-centered **“Your best next move”** result:

- **Learn first:** understand agent delegation through Lesson One and the free course.
- **Prepare a real job:** identify and bound one recurring task before applying.
- **Apply now:** the operation and working posture are ready for a cohort conversation.

For each result, explain what the participant can do next and why. Remove from the DOM:

- “Problem aware / Solution aware / Most aware”
- Total scores and per-dimension fractions
- Business footing, hire alternative, urgency, and steering-readiness bars
- “Pain / Promise / Process / Proof” funnel labels
- “Diagnosed lead,” “pre-sold,” and similar operator-facing sales language

Keep the internal fit tier, score, answer summary, and disqualifier flags exclusively in the data passed to Kit. Use School-specific placements such as `school_readiness_result` and `school_readiness_apply`. Ready participants receive the existing application form with readiness context attached; others receive relevant free resources without an application push.

Retire the standalone readiness-only behavior from [`src/components/quiz/ContentStack.tsx`](src/components/quiz/ContentStack.tsx) and adapt or replace [`src/components/quiz/ScorecardCapture.tsx`](src/components/quiz/ScorecardCapture.tsx) so public quiz capture and School readiness application are distinct components with distinct payloads.

## 4. Update discovery and route copy

- [`src/components/Footer.tsx`](src/components/Footer.tsx): point `/quiz` to the public delegation diagnostic; readiness remains under The ZEO Charter.
- [`src/pages/Courses.tsx`](src/pages/Courses.tsx): promote the Five Practices diagnostic, not Charter readiness.
- [`src/pages/Sitemap.tsx`](src/pages/Sitemap.tsx): name `/quiz` accordingly; `/school` already represents readiness.
- [`src/pages/School.tsx`](src/pages/School.tsx): change both current `/quiz` readiness links to `#readiness` anchors.
- [`scripts/prerender.mjs`](scripts/prerender.mjs): update `/quiz` title and description to match “Chatbot or coworker?” and the Five Practices diagnostic.
- Keep `/quiz` route stable in [`src/App.tsx`](src/App.tsx); no redirect or new public route is required.

## 5. Verify behavior and scoring

- Add focused tests for diagnostic archetype selection, per-practice scoring, tie-breaking, and tailored recommendations.
- Add tests for School readiness thresholds/disqualifiers and verify that internal labels/scores are absent from rendered participant copy.
- Verify Kit payloads separately: public quiz sends archetype/practice/context metadata; School readiness sends private fit tier/score/answers only after capture/application.
- Run typecheck, tests, lint, and the production build; manually exercise one low, middle, and high path in both assessments.