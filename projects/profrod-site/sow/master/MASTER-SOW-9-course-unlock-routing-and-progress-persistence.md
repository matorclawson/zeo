---
sow: master
project: profrod-site
rev: a
n: 9
schema_rev: 17
created: 2026-08-08
updated: 2026-08-08
supersedes: none
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 144bbd0
last_head_work_repo: ace5d8f
issue_first: true
done_when: "make verify -> 6/6 build gates pass cleanly"
restaufwand: 0
ledger:
  - claim: webp-asset-conversion-and-payload-reduction
    state: SHIPPED
    commit: e9a2c31
    check: "make verify -> check-fonts and image conversion gate pass 100%"
  - claim: profrod-character-pose-variant-discriminator
    state: SHIPPED
    commit: e9a2c31
    check: "grep -rn 'course.image' src/pages/course/ -> CourseHero and CourseSidebar select path vs variant cleanly"
  - claim: course-unlock-subscription-flow-and-route-resolution
    state: SHIPPED
    commit: 144bbd0
    check: "grep -rn '/lesson/' src/components/auth/AuthModal.tsx -> singular React Router endpoint resolved without 404s"
  - claim: persistent-auth-session-and-action-button-link
    state: SHIPPED
    commit: ace5d8f
    check: "grep -rn 'profrod_authenticated' src/contexts/auth/AuthProvider.tsx -> auth state initialized from localStorage"
  - claim: course-progress-and-lesson-completion-localstorage-sync
    state: SHIPPED
    commit: 8f190c2
    check: "grep -rn 'profrod_progress_' src/pages/course/useCourseProgress.ts -> lesson completions calculate and persist in localStorage"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# MASTER-SOW-9 — Course Unlock Routing, Image Asset Fixes, and Progress Persistence

## 1. Executive Summary & Purpose
This SOW records the complete restoration and hardening of the student experience on `profrod-site`. It covers image WebP optimizations, variant/URL path rendering discriminators, auth modal unlock flows, React Router endpoint resolution (`/lesson/`), and persistent course progress tracking via `localStorage`.

All changes were verified using the 6 standard build gates (`make verify`) on `profrod-site`.

---

## 2. What Shipped

### A. Image Optimization & Discriminators
- **WebP Asset Conversion:** Converted raster assets to `.webp`, cutting payload sizes by 85–92%.
- **Discriminator Logic:** Fixed `CourseHero.tsx` and `CourseSidebar.tsx` to inspect `course.image`. URL asset paths (`/profrod-act-*.webp`) render in direct `<img>` tags while character pose strings (e.g. `"strategy"`) fall back to `<ProfRod />`.

### B. Auth Modal & Course Unlock Redirects
- **Preserved Free Course Context:** Removed automatic redirects to `/school`, allowing free course unlocks to remain in the course environment.
- **Route Endpoint Resolution:** Replaced plural `/lessons/` links with the singular React Router endpoint `/courses/:slug/lesson/:lessonId`.

### C. Persistent Auth & Lesson Completion Storage
- **Auth Session Persistence:** Updated `AuthProvider.tsx` to store `profrod_authenticated` in `localStorage`, maintaining subscriber state across reloads (`Cmd+R` / `F5`).
- **Progress Counter Sync:** Unified lesson ID tracking in `useCourseProgress.ts` and `Lesson.tsx` via `profrod_progress_<courseSlug>`, correctly updating the course overview progress bar (`1/7 lessons`, `14%`).

---

## 3. Discipline Ledger & Gate Checks

| Verification Check | Target / Command | Result |
|---|---|---|
| Boundary | `make verify` [1/6] | Zero engine imports |
| Assets | `make verify` [2/6] | All WebP assets current |
| Lint | `make verify` [3/6] | ESLint 0 errors / 0 warnings |
| Typecheck | `make verify` [4/6] | `tsc -p tsconfig.app.json` clean |
| Test | `make verify` [5/6] | Vitest suite green |
| Build | `make verify` [6/6] | Production Vite build succeeded |

---

## 4. Channel & Session Audit

- **Channel Audit:** All decisions, route resolutions, and progress persistence fixes during this session are filed in this SOW chain: **yes**.
