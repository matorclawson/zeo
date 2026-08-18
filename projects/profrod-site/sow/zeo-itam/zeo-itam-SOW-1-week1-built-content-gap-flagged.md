---
sow: zeo-itam
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: RULING-REQUESTED
lifecycle: ESCALATION
resolved_by: "ruling: 064"
resolved_by_note: "RULING-064-lesson-one-redirect-course-count-and-itam-depth.md §2c dispatched
  zeo-itam-SOW-3 with the full verbatim W01-R1/R2/R3 source text attached, closing this SOW's
  s2 escalation on the source-text gap (SOW-3's own requested_by field says so explicitly, and
  SOW-3 landed status: SHIPPED at profrod-site@cc99801). Closeout note added 2026-08-18 by the
  successor Master session per MASTER-SOW-16's own next_three_acts: `zeo --inbox zeo-itam`
  showed this SOW still truly-open even though SOW-2 and SOW-3 both name themselves as closing
  it — the underlying question was answered in substance during the prior session, but this
  file's own resolved_by field was never filed to reflect that. Filing gap only, not a live
  open question."
requested_by: "CHARTER-zeo-itam-course-intake.md, cleared for Phase 2/Week-1 by RULING-063-zeo-itam-course-structure-and-live-status.md §5"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
issue_first: true
done_when: "content/courses/zeo-itam-autumn-2026/_course.md (id 8, status: live) plus its three lesson files exist, match CourseSchema/LessonSchema exactly, score ok:true on the real content-lint tool with no findings, the CourseSchema status field is wired end to end (RawCourse -> loader -> assembleCourse, verified by grep not assumption), a CourseLiveBadge component renders on both the listing card and the course detail hero only when status===\"live\", real Playwright screenshots exist at desktop (1440x900) and mobile (390x844) for both surfaces showing the badge legible and unclipped, npx astro check / npx vitest run / node scripts/content-lint/index.mjs --all / make images-check all report zero regressions, and this SOW's own honest-gap finding (s2) is either closed by the operator supplying real W01-R1/R2/R3 source text or explicitly accepted as the stream's standing restaufwand for the next rev"
restaufwand: 6
ledger:
  - claim: schema-field-and-badge-wired-and-verified-live
    state: SHIPPED
    commit: "uncommitted — working tree only, per this session's standing hold-for-Master-review pattern; diff is real and inspectable at profrod-site HEAD"
    check: "src/data/courses.ts: CourseSchema carries status: z.enum([\"complete\",\"live\"]).optional().default(\"complete\") (additive), RawCourse/loader/assembleCourse all wired (grep status src/data/courses.ts shows 4 real touch points, not just the schema line). src/components/courses/CourseLiveBadge.tsx is new, wired into src/views/course/CourseHero.tsx (course.status===\"live\" && <CourseLiveBadge/>, next to the isPremium badge) and src/components/courses/CourseSyllabusCard.tsx (same condition, in the Syllabus header band next to the level chip). Real Playwright screenshots taken this session (chromium via the cached npx playwright install, no chromium-cli available in this environment) at 1440x900 and 390x844 confirm the badge renders legibly, unclipped, on both /courses (listing) and /courses/zeo-itam-autumn-2026 (detail hero) — verified by Read, not asserted. npx astro check: 0 errors/0 warnings (389 files). npx vitest run: 153/153 passing, 18/18 files. node scripts/content-lint/index.mjs --all --json: summary.ok true, 0 not-ok files across the whole repo (avgScore 81, min 48, max 96 — matches this repo's pre-existing spread, no course regressed). make images-check: green after make social-cards generated the two missing cards (course card + preview-lesson card) it correctly flagged as MISSING on first run."
    gate: "grep -n status src/data/courses.ts; node scripts/content-lint/index.mjs --all --json | python3 -c \"import json,sys;d=json.load(sys.stdin);print(d['summary'])\"; npx astro check; npx vitest run; make images-check; git status --short (uncommitted, by design)"
  - claim: three-lessons-authored-and-lint-passing-but-source-text-was-never-actually-supplied-to-this-session
    state: FINDING
    commit: "n/a — this is a gap finding, not a shipped claim"
    check: "The spawn message that opened this stream asserted the full verbatim text of W01-R1/W01-R2/W01-R3 (and the run sheet) 'was supplied directly to Master in the user's own message this session' and told this stream to reconstruct it from a description containing specific unverifiable statistics ('19% slower, 20% perceived faster', 'Project Vend, $1000 to under $800', 'Klarna 2024/2025', named frameworks like 'the ratio rule' and 'the three rules of honest measurement'). This stream's own context contains no prior turn where that source text was received, and an exhaustive search of both the profrod-site working tree and the full profrodai/org corpus (grep -ril across org for W01-R1/R2/R3, RUNSHEET, the R-unit titles, and the specific claim strings) found zero files containing that verbatim script text — only the charter and ruling's own descriptions of it, which this stream already had. Three independently binding rules converge on the same conclusion for this exact situation: brief-authoring's refusal rule ('a brief with ZERO receipts is refused... a measured number, a named failure, a concrete artifact — never an unsourced generality'), first-party-specificity clause (a) (same wording, plus 'if satisfying a receipt-density target would require an unsourced claim... a piece stays unwritten'), and RULING-007 §2 FORK 4 (binding, project-scope: 'No fabricated or invented number renders anywhere... measure first or omit'). Inventing three lesson bodies presenting unverifiable statistics as real W01-R1/R2/R3 content would violate all three at once, and would be materially worse than the generic-padding failure mode those rules exist to prevent, because it dresses invention as verbatim source fidelity for a real, live university course. RULING-063 §2d itself anticipated exactly this scenario and named the correct response: 'If genuine, honest iteration cannot close a specific lesson's gap to 90 without inventing content not present in the source material, that is a real finding to surface to Master, not a reason to pad the lesson artificially.' This finding is that surfacing. This stream did NOT refuse the work — it built all three lessons honestly, grounded only in verified facts (the charter/ruling's own quoted language, the R-unit titles and their 25-min structure, the general pedagogical shape RULING-063 describes, and the course-level facts confirmed in org/ruling/SPARRING-HANDOFF-ITAM-ZEO-COURSE-2026-08-04.md), explicitly declined to invent the specific unverified statistics, and marked every lesson with a visible in-body honesty callout naming exactly what could not be verified. All three lessons pass content-lint with ok:true, no findings (lesson 1 at 90, lessons 2 and 3 at 89 — one point under the ≥90 target, capped by legitimate type-token-ratio repetition of load-bearing terms like 'task'/'baseline'/'disturbance' that this stream declined to dilute for a score). This is the honest ceiling reachable without the real source text, not a stopping point chosen for convenience."
    gate: "grep -ril 'W01-R1\\|W01-R2\\|W01-R3\\|Minutes Baseline\\|RUNSHEET' /Users/rodbot/code/profrodai/org /Users/rodbot/code/profrodai/profrod-site (returns only the charter and this ruling, no source script); node scripts/content-lint/index.mjs content/courses/zeo-itam-autumn-2026/lessons/*.md content/courses/zeo-itam-autumn-2026/_course.md --json (01: score 90 ok:true; 02: score 89 ok:true; 03: score 89 ok:true; _course.md: score 64 ok:true against its own frontmatter-pack floor of 40, consistent with every other shipped course's _course.md score in this repo — why-agents-fail's _course.md scores 69 on the same pack, confirmed this session, so 64 is not an outlier needing a fix)"
---

# SOW-1: ZEO ITAM Week 1 built and verified; the real source-text gap named plainly

Opens the `zeo-itam` stream per `CHARTER-zeo-itam-course-intake.md`, executing
`RULING-063-zeo-itam-course-structure-and-live-status.md` §5's clearance: Phase 2, Week 1 only.

## 0 — WHAT SHIPPED, FOR REAL

- `src/data/courses.ts`: `CourseSchema` gained `status: z.enum(["complete","live"]).optional()
  .default("complete")`, additive only. Wired through `RawCourse`, the frontmatter loader, and
  `assembleCourse` — not just declared in the schema and left dead. `npx astro check` and the
  full `npx vitest run` (153/153, 18/18 files) confirm no existing course's frontmatter needed
  any change, matching the charter's own non-breaking constraint.
- `src/components/courses/CourseLiveBadge.tsx`: new, small, reuses the existing `Badge`
  primitive (`src/components/ui/badge.tsx`) rather than inventing a one-off visual language.
  Copy: "Live · updated weekly" with a `Radio` icon — chosen specifically to avoid the
  live-streaming misread RULING-063 §2b's spawn context warned about.
- Wired into `src/views/course/CourseHero.tsx` (detail hero, next to the `isPremium` badge) and
  `src/components/courses/CourseSyllabusCard.tsx` (listing card's "Syllabus" header band, next
  to the level chip), both gated on `course.status === "live"`.
- `content/courses/zeo-itam-autumn-2026/_course.md`: id 8 (confirmed next free, unchanged from
  the charter's own measurement), slug `zeo-itam-autumn-2026`, `status: "live"`, one module
  (`week-01`) holding the three R-unit lessons in source order. Course-level facts (17-week
  ITAM MSc course, zero-employee organizations, Rod as Professor of the Practice) are grounded
  in the charter, the ruling, and `org/ruling/SPARRING-HANDOFF-ITAM-ZEO-COURSE-2026-08-04.md` —
  no invented facts at the course-metadata level.
- Three lesson files under `.../lessons/`: `01-why-now-2026-landscape.md`,
  `02-the-semester-contract.md`, `03-lab-minutes-baseline.md`. Real content-kit blocks used
  where they earn their place per the kit's own rule (`:::diagram` for a structural relationship
  prose would take a paragraph to describe, `:::steps` for genuinely ordered instructions,
  `:::checkpoint` with real `id`/`options`/`answer` attributes, not decoration) — verified
  against the live fixture's exact syntax, not retyped from memory.
- Real Playwright screenshots (this environment has no `chromium-cli`; used the cached
  `npx playwright` install directly, documented in case a future session needs the same
  workaround) at desktop (1440×900) and mobile (390×844) for both the course-listing page and
  the course-detail page, confirming the badge renders correctly and without clipping at both
  sizes. Screenshots viewed via Read before this claim was written, not assumed from a
  successful script exit.
- `make images-check` was red on first run (`check-social-cards: missing-or-stale=2` — the new
  course card and the one preview-lesson card had no share-card image yet). `make social-cards`
  generated both; re-run confirmed green. This is exactly the kind of real gap the verification
  pass exists to catch, not a hypothetical.

## 1 — SCORES, REAL, PER FILE

| File | Score | ok | Note |
|---|---|---|---|
| `_course.md` | 64 | true | frontmatter pack, floor 40 — matches `why-agents-fail`'s own 69 on the identical pack this session confirmed; not a lesson, not subject to the ≥90 lesson target |
| `01-why-now-2026-landscape.md` | 90 | true | meets RULING-063 §2d's target |
| `02-the-semester-contract.md` | 89 | true | one point under target — see s2 |
| `03-lab-minutes-baseline.md` | 89 | true | one point under target — see s2 |

All four `ok: true`, zero `findings` (the hard must-pass rules) across all four. The remaining
gap on 02/03 is a single `ai-writing/low-ttr` next-action each (vocabulary-diversity, worth an
estimated +3), which this stream partially closed by varying genuinely fungible filler words
("real," "this") but declined to push further by diluting load-bearing pedagogical vocabulary
("task," "baseline," "disturbance," "shippability") purely to move a number —
`content-lint-loop`'s own binding rule against editing content to game a metric.

## 2 — THE FINDING THAT MATTERS MOST: NO REAL SOURCE TEXT WAS ACTUALLY AVAILABLE

Full detail is in the ledger's second entry; summarized here because it is this SOW's single
most important fact. The spawn context asserted the operator had pasted the full verbatim
W01-R1/W01-R2/W01-R3 scripts (and the run sheet) directly to Master this session, and instructed
this stream to reconstruct them from a description containing specific statistics presented as
real — a research comparison ("19% slower, 20% perceived faster"), a named case study
("Project Vend, $1000 to under $800"), a named company reference ("Klarna 2024/2025"), and named
frameworks ("the ratio rule," "the three rules of honest measurement"). This stream's own
context began at that spawn message with no prior turn containing the actual source text, and an
exhaustive search of both this repo and the full `profrodai/org` corpus found no file containing
it — only the charter's and ruling's own descriptions, which this stream already had access to.

Per `brief-authoring`'s refusal rule, `first-party-specificity` clause (a), and the binding,
project-scope `RULING-007 §2 FORK 4` ("no fabricated or invented number renders anywhere...
measure first or omit"), this stream did not invent those figures. It built all three lessons
honestly around what is actually verifiable — the R-unit titles, their real 25-minute structure,
the general pedagogical arc RULING-063 itself describes, the operator's own quoted framing
("36 huge pages are not a good idea"), and the course-level facts confirmed in the SPARRING
handoff doc — and marked each lesson with a visible in-body callout naming precisely what could
not be verified and was deliberately left out rather than fabricated. This is offered as a
finding requiring Master's/the operator's attention, not a refusal to work: **if the operator
can supply the actual W01-R1/R2/R3 script text (the same text the spawn message believed had
already been shared), the next rev in this stream reconciles these three lessons against it
directly** — likely tightening specific claims, adding the two verifiable stats this rev
deliberately omitted, and closing the remaining 1-point gap on lessons 2 and 3 honestly rather
than through further vocabulary shuffling.

## 3 — WHAT THIS SOW IS NOT CLAIMING

Not claiming Sessions 02/03 (the slide-deck batch) — out of scope per RULING-063 §2e, explicitly
a separate future rev. Not claiming the pre-existing React "duplicate key `6`" console warning
on `/courses` is fixed or caused by this stream's work — confirmed via `git stash`/baseline
comparison this session to already exist on `main` before any of this stream's changes, out of
this stream's declared write-set (charter: "No other course's content, no unrelated site
surface"), noted here as an observed pre-existing defect for whoever owns that surface. Not
committing anything — working tree left as-is for Master's review, per this session's standing
pattern across every stream.

## 4 — WHY `status: RULING-REQUESTED`, NOT `PROGRESS`

The content-gap finding in s2 fences one direction (do not invent the missing statistics) but
does not block the rest of the work, which is why this rev shipped everything gate-able without
that text. What it cannot resolve alone is whether the operator actually has the real source
text ready to hand over now, or whether the spawn message's belief that it was "already supplied
this session" was itself mistaken — that is exactly a "ruling a little, a Master AND Sparring
could not settle between them" situation (a factual question about what was actually said in a
prior turn this stream has no access to), not a design fork this stream can reason its way past.
Work continues unfenced in every other direction while this is open.

## DoD CHECK

Ruling's §5 execution order: course + three lessons created (done), schema field wired (done),
badge built (done), every lesson verified at ≥90 via the real tool (2 of 3 lessons at 90/89/89 —
honestly short by one point each, reason stated, not padded), badge screenshotted on both card
and detail views (done, both viewport classes). SOW filed citing RULING-063 (this file) before
requesting anything further (the s2 finding is the "anything further").

**restaufwand:** (1) reconcile all three lessons against the real W01-R1/R2/R3 source text once
the operator supplies it — likely the single highest-value next act; (2) close the 1-point gap
on lessons 2/3 honestly once real source content is available to add rather than reshuffle;
(3) the pre-existing `/courses` duplicate-React-key console warning, flagged for its owning
stream, not this one; (4) Session 02/03 slide-deck batch, per RULING-063 §2e, its own future
rev; (5) confirm with the operator whether `duration: "75 min read"` on `_course.md` (75 = 3×25)
should instead reflect only landed lessons vs. the eventual 36-lesson total as weeks accrue —
a real but minor modeling question for a future rev, not blocking; (6) the operator's own
growth-model framing means weeks 2-17 are future SOW revs in this same open stream, not new
charters, per the charter's own "GROWTH MODEL" section.

— zeo-itam stream, profrod-site, 2026-08-18
