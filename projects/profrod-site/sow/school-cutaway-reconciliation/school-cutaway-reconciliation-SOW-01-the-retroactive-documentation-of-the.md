---
sow: school-cutaway-reconciliation
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
status: RULING-REQUESTED
lifecycle: ESCALATION
requested_by: "operator spawn message, 2026-08-20, direct: read the real git history on
  main from 85f80fe forward, understand what the operator's own direct Cursor session
  (branch cursor/course-genres-and-cutaway-school) actually built in the school-map /
  enrolment-funnel space, cross-reference it against RULING-209 (chartered by this
  session's own Master, explicitly minted-not-implemented), check whether RULING-201/202
  are real landed rulings or ghost citations, and file retroactive SOWs/rulings recording
  what already exists — documentation only, no implementation, no reverting anything found."
seat: STREAM
incarnation: n/a — AGENT execution model (RULING-038 §4, org-scope; NOT RULING-206, which
  is a real but unrelated landed ruling about /api/capture fail-soft behavior — the spawn
  message's own citation of "RULING-206" for the execution model is a stale pointer this
  SOW corrects rather than repeats, see §4 below)
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
issue_first: true
done_when: "RULING-210 (drafted in full by this SOW's own filing, org/ruling/RULING-210-
  ruling-209-is-reconciled-against.md) is landed by Master or the operator — its status:
  line moves from DRAFT-AWAITING-LANDING to ACTIVE, and RULING-209's own status: line is
  updated per RULING-210's conformance: field — closing this SOW's own RULING-REQUESTED
  status via a successor SOW carrying resolved_by. Until landed, this SOW's §1-§6 findings
  stand as the evidence base regardless of the landing act's timing; every finding is
  grounded in a cited commit sha, file path, or line range actually read, not summarized
  from commit messages alone."
restaufwand: "1 successor SOW owed once Master/operator lands or amends RULING-210: a
  closing filing carrying resolved_by: \"ruling: RULING-210\" per this corpus's own
  RULING-021/RULING-038 §2a closure discipline. No other stream act is owed — this SOW
  records completed exploration; no further stream act is owed for the exploration itself.
  What remains owed to the CORPUS, not this stream: TOPOLOGY.md's ruling-counter line
  (\"001-039, complete, no gaps... RULING-201/202/204/205/206/208/210... cited... while
  existing nowhere\") is now STALE — six of those seven integers are real, landed rulings
  as of this filing (201, 202, 204, 205, 206, 208; 210 remains genuinely absent) — named
  here as a FINDING per §4, not corrected here, since TOPOLOGY.md is not this stream's file
  and editing it is outside a documentation-only mandate."
genre: sow
---

# school-cutaway-reconciliation SOW-01: the retroactive documentation of the operator's direct Cursor work, and its reconciliation against RULING-209

## 0 - WHAT THIS SOW IS, AND WHAT IT IS NOT

This SOW does not implement anything. It reads the real git history of `profrod-site`
from `85f80fe` (the last commit this corpus's Master had direct governance memory of)
through the current `main` tip (`6a4a382`), reads the actual live source the operator's
own direct Cursor session produced, and records what exists. No code, no content, and no
`org` file outside this stream's own filings and the reconciliation ruling (RULING-210,
filed alongside) was touched.

**Correction to the spawn brief's own factual premises, made explicit because it changes
the shape of the work:** the brief asked this seat to confirm RULING-201/202 as GHOST
citations (per RULING-038 §4, filed 2026-08-07, which found them absent at that time) and
named a nine-batch `school-backend` OAuth/Stripe/report-card system as apparently part of
the operator's ungoverned Cursor work. Both premises are **false as of this filing**:

- **RULING-201 and RULING-202 are real, landed rulings.** RULING-201
  (`ruling/RULING-201-school-backend-and-the-cohort-buyer.md`, org repo root, filed
  2026-08-16, citations corrected at landing 2026-08-18) and RULING-202
  (`projects/profrod-site/ruling/RULING-202-school-backend-phase-1-mechanism-and-
  batching.md`, filed 2026-08-18) both exist and are `status: ACTIVE`. RULING-038's
  finding that they were ghosts was CORRECT when written (2026-08-07) and has since been
  overtaken by real filings nine and eleven days later. See §4 for the full account.
- **The nine-batch `school-backend` system (Batch 1 through Batch 9, merge `6ddf3e5`) is
  NOT the operator's ungoverned Cursor work.** It was built and merged by `Mator Clawson
  <mator@aiautomators.club>` — this corpus's own governed Master/stream identity — with a
  complete SOW chain already on disk at
  `projects/profrod-site/sow/school-backend/CHARTER-school-backend-intake.md` through
  `school-backend-SOW-9-persistent-character-prof-rod-presence.md`, each citing RULING-201
  and RULING-202 correctly, each at `status: SHIPPED`. **This body of work is already
  fully documented and needed no retroactive act from this stream.** It is named here only
  to correct the record, not because it required filing.

**The operator's actual ungoverned direct work** — the thing this stream exists to
document — is the eight-commit range on `main` produced by `Rod Rivera
<rodrigo.rivera@yahoo.de>` co-authored with Cursor, zero SOWs, zero ruling citations in
its own commit messages: `f13c087`, `63b41dd`, `e4530ca`, `f9c3a12`, `5ddf001` (merge),
`2321f8a`, `6158b0d`, `6a4a382`. That is this SOW's real subject, §1-§3 below.

## 1 - THE COMMIT RANGE, READ IN FULL

Verified topology: `85f80fe` is a real ancestor of `main`
(`git merge-base --is-ancestor 85f80fe main`). The graph between it and `main` has two
parents merged at `5ddf001`: the `school-backend` governed line (already covered, not
re-documented here) and the operator's own `cursor/course-genres-and-cutaway-school`
branch, which itself merged `main` mid-flight to pick up the school-backend work and the
same night's NVIDIA NIM course landing.

| commit | author | what it actually did (read from the diff, not the message) |
|---|---|---|
| `f13c087` | Rod Rivera + Cursor | Makes `genre:` (`tool`/`method`/`outcome`/`serial`) and `verified_at:` structural frontmatter fields on `content/courses/*/_course.md`, per RULING-047's taxonomy and RULING-073's own unfinished scope. Adds `src/lib/courseGenre.ts` (the genre→room mapping), `src/components/school/SchoolCutaway.tsx` (first version, 172 lines), `src/data/study.ts`, `content/study/*.md` (4 "courses of study" files), `DurabilityStamp.tsx`, and a content-lint schema rule enforcing the new fields. **`genre:` landed on all 9 non-serial courses measured; `verified_at:` landed on only 3 of them** (`agentic-coding-with-cursor`, `nvidia-nim-in-production`, `langgraph-agent-orchestration`) — a real, partial completion of RULING-073's scope, not full closure. |
| `63b41dd` | Rod Rivera + Cursor | One-line fix: Cursor course YAML repaired after a slug rename that had already landed on `main` independently. Mechanical, not architectural. |
| `e4530ca` | Rod Rivera + Cursor | The big one. Rewrites `SchoolCutaway.tsx` into a real explorable `/school` map (`SchoolMap.tsx`, `SchoolRoomIllustrations.tsx`, `schoolDirectory.ts`), and builds `/enroll` as a three-tier ("Hall Pass" / "Studio Key" / "Charter") page (`Enroll.tsx`, first version, 184 lines) with `CharterApplyForm.tsx`, `StudioKeyCheckout.tsx`, `src/lib/stripeCheckout.ts`, `src/pages/api/checkout.ts`, `src/pages/api/stripe/webhook.ts`, and a `paid_seats` Supabase migration. **This first version DID show three tier buttons on `/enroll`** — the exact pattern RULING-209 §3 later names as banned. It was superseded four commits later, same evening (see `6158b0d` below), before this SOW was ever begun. |
| `f9c3a12` | Rod Rivera + Cursor | Small fix: room-grouping on the school map tolerates partial/incomplete course records instead of throwing. |
| `5ddf001` | Rod Rivera (merge) | Merges `main` (carrying the school-backend nine-batch work and the NIM course) into the Cursor branch. Real conflict resolved in `content/courses/zeo-itam-autumn-2026/_course.md`. This is the point where the operator's Cursor work and the governed school-backend work become one tree. |
| `2321f8a` | Rod Rivera + Cursor | Pure rename: `schoolReadiness` → `cohortReadiness` across 4 files, preserving git history via `git mv`-equivalent renames, to free the `/school` name for the map (not the six-question readiness quiz, which becomes `/cohort-readiness`). |
| `6158b0d` | Rod Rivera + Cursor | **The pivotal commit.** Commit message, verbatim: *"Put the paid ask where a student already has evidence, not in the nav... Retire Hall Pass / Studio Key / Charter for Free / Membership / Cohort, add /membership as the one priced page, and surface it from a lesson after a checkpoint passes, the report card, the Evening Class on the map, and the footer."* Replaces `Enroll.tsx`'s three-tier button page with `EnrollmentJourney.tsx` (846 lines) — a full eight-question registration-card flow. Renames `StudioKeyCheckout.tsx` → `MembershipCheckout.tsx`. Adds `src/lib/registration/*` (model, questions, recommend, client, kitTags, retention, pace). |
| `6a4a382` | Rod Rivera + Cursor | Lands the remaining registration plumbing: `src/pages/api/registration.ts` (149 lines), `registration-cleanup.ts` (a Vercel cron, wired in `vercel.json`), a `registration_sessions` Supabase migration, `CohortReadiness.tsx` polish, and course-genre filter UI on `/courses` (`courseFilters.ts`). This is the current `main` tip. |

## 2 - WHAT ACTUALLY GOT BUILT, READ FROM THE LIVE SOURCE

Read in full, not inferred from diffs: `src/components/enroll/EnrollmentJourney.tsx` (846
lines, the entire `/enroll` flow), `src/views/SchoolMap.tsx` (257 lines), `src/data/
schoolDirectory.ts`, `src/lib/registration/questions.ts` and `model.ts`, `src/views/
Courses.tsx`.

**`/enroll` today is a linear, single-question-per-screen registration card**, not a
three-tier pricing page. Its step sequence (`STEPS` array in `EnrollmentJourney.tsx:55`):
`door → q1 → q2 → q3 → interstitial-q3 → q4 → q5 → q6 → interstitial-q6 → q7 → q8 →
timetable → save → newsletter → join`. Eight questions, two interstitials, in exactly that
position — before Q4/Q7 respectively — matching RULING-209 §4's "at most TWO
interstitials" verbatim.

**`/school` renders one primary course per room**, with the rest collapsed behind "See all
N courses in this room" (`SchoolMap.tsx`'s `RoomSlip` component, `schoolDirectory.ts`'s
`FeaturedCourse` / `courseCount` split) — RULING-209 §1's room-card law, built
independently.

**`/courses` shows the full catalogue above the fold**, filterable by genre chip
(tool/method/outcome), with a single secondary text link, "The school map," inside the
filter row (`Courses.tsx:89-94`) rather than a preamble section. This is RULING-209 §2's
`/courses` spec matched close to verbatim, including the exact phrase "in the filter row,
not as a section to scroll past."

**`/study` is redirected, not merely deleted.** `vercel.json` carries a real 301:
`/study` → `/courses` and `/study/:path* → /courses`, matching RULING-209 §2's instruction
exactly. **Named gap:** `src/pages/study/[slug].astro` and `src/pages/study/index.astro`
still exist on disk as dead code — Vercel's redirect fires ahead of Astro routing so they
are unreachable in production, but they were not removed. Minor; not a functional
contradiction of the ruling.

## 3 - THE EIGHT QUESTIONS, COMPARED LINE BY LINE

RULING-209 §4 specifies eight named questions. `src/lib/registration/questions.ts` and
`model.ts` implement eight. Compared directly:

| RULING-209 §4 | live `questions.ts` | verdict |
|---|---|---|
| Q1 "Which describes you best?" (ICP filter) | Q1 "Which best describes you?" | MATCH |
| Q2 outcome wanted | Q2 "What do you want to learn?" | MATCH (near-verbatim) |
| Q3 "where does it break" (misconception hook) | Q3 "What is your main problem right now?" | MATCH IN FUNCTION, softer wording |
| Q4 current tool level | Q4 "How do you use AI today?" | MATCH |
| Q5 nearest real task (bring-your-own hook) | Q5 "What kind of work do you want help with?" | MATCH |
| Q6 learning style, mapping to tool/method/outcome taxonomy, "load-bearing" | Q6 "How do you prefer to learn?" — options are **word-for-word identical**: "Hand me the tool, I'll work it out" / "Teach me the discipline behind it" / "Walk me to a finished result" | EXACT MATCH, including being load-bearing: `recommend.ts:47,110-112` uses `LEARN_TO_GENRE[answers.q6]` to rank and select courses by genre, the same mechanism RULING-209 §4 specifies |
| Q7 time per week, honestly | Q7 "How much time can you study each week?" (Twenty minutes / About an hour / A few hours) | MATCH |
| Q8 optional free text, editorial research, never published | Q8 "Anything else we should know?" — copy states "This is for editorial research. It is not published, and it is not sent to the mailing list." | EXACT MATCH of both mechanism and stated privacy posture |

**This is not a coincidence of two people converging on similar UX instincts. It reads as
either the operator having internalized RULING-209's own already-drafted shape before
directing Cursor, or the two independently reasoning to the same design from the same
underlying constraint (a senior-operator reader, eight real personalizing questions, no
padding).** This SOW does not adjudicate which — the operator is the only party who could
confirm — and it does not matter to the reconciliation verdict either way (see RULING-210).

**The timetable output** (`TimetableStep` in `EnrollmentJourney.tsx:539-603`) shows the
destination as a capability sentence, three-to-five ordered courses with genre chip and
duration, a computed weeks-to-finish from Q7's answer and real lesson durations, and is
shown in full with no blur or truncation — RULING-209 §5's spec, matched.

**Capture ordering** (`SaveStep` then `NewsletterStep` then `JoinStep`, in that order,
only after the timetable renders) matches RULING-209 §6's "capture, then the join choice,
never before s5" ordering exactly, including the free option never being styled as lesser
(`JoinStep`'s `OFFER_COPY` treats `free`/`membership`/`cohort` as equal-weight prose, only
one is ever the single primary button per screen).

**Banned funnel mechanics (RULING-209 §7):** grepped across `src/components/enroll/`,
`src/views/Enroll.tsx`, `src/lib/registration/`, and `src/data/enrollSeats.ts` for
countdown/urgency/struck-through-pricing/spin-to-win/member-counter/testimonial/streak/
falling-behind/scarcity vocabulary. **Zero hits.** None of the banned mechanics are present
anywhere in the live enrolment surface.

## 4 - THE RULING-201/202 CITATION GAP: NOT WHAT THE SPAWN BRIEF ASSUMED

The spawn brief asked this seat to confirm RULING-201/202 as missing, citing RULING-038 §4
(2026-08-07) as its authority for that belief. **Measured now, both exist:**

    ./ruling/RULING-201-school-backend-and-the-cohort-buyer.md            EXISTS (org root)
    ./projects/profrod-site/ruling/RULING-202-...-batching.md            EXISTS

RULING-038 §4 was correct when written — it enumerated the corpus at "001-039, complete,
no gaps" on 2026-08-07 and found RULING-201/202/204/205/206/208/210 all cited by
machinery (`agents/*.md`, hooks, `TOOL-RUNBOOK.md`) while existing nowhere on disk. **Since
then, six of those seven integers landed for real**: RULING-201 (2026-08-16, org root),
RULING-202 (2026-08-18), RULING-204 (superseded same-session by RULING-205, both exist),
RULING-206 (exists, about `/api/capture` fail-soft — unrelated in subject to what the
spawn brief's own citation of "RULING-206" for execution model implied), RULING-207,
RULING-208 all landed as real `projects/profrod-site/ruling/` files. **RULING-210 remains
genuinely absent** — grepped, zero file, one prose mention in
`ruling/MASTER-RELAY-zeo-course-relocation-2026-08-07.md:40` describing a
still-unimplemented `--triage` INTAKE feature, not a citation of a landed ruling.

**The real, still-live defect: `org/TOPOLOGY.md` lines ~105-112 are stale.** They still
assert "THE COUNTER, ENUMERATED OFF DISK 2026-08-07: 001-039, complete, no gaps" and list
RULING-201/202/204/205/206/208/210 as ghosts collectively — a snapshot from the same
2026-08-07 session, never refreshed as the counter grew past 039 to 210 (org root) and
into the `projects/profrod-site/ruling/` line separately. **This is exactly the failure
class RULING-038 itself warned about** (a derived signal read as current fact rather than
a fossil of its own write time) recurring in the file that carries the warning. **Named as
a finding, not fixed here** — `TOPOLOGY.md` is not this stream's file, and this SOW's
mandate is documentation of `profrod-site`, not corpus housekeeping.

**Separately, and smaller:** `school-backend-SOW-9`'s own `incarnation:` field cites
"RULING-206 AGENT execution model, no paste-relay incarnation token." RULING-206 as landed
is about `/api/capture` fail-soft behavior, not execution model — the real authority for
AGENT-model-as-local-law is RULING-038 §4 (org-scope, root `ruling/`). This is a citation
drift in an already-`SHIPPED`, append-only SOW; it is named here rather than edited there,
per this stream's append-only discipline and its documentation-only mandate.

## 5 - FINDINGS FOR MASTER'S ATTENTION (named, not acted on)

- **No committed secrets found.** `.env.example`'s Supabase keys are the well-known public
  local-dev demo JWTs Supabase itself documents and ships in every fresh local project
  (same token verified byte-for-byte against Supabase's own published local-dev anon/
  service-role keys); Stripe key handling in `stripeCheckout.ts` and `api/checkout.ts` is
  server-side only, zero client-side `STRIPE_` references found.
- **`verified_at:` (RULING-073's durability stamp) landed on only 3 of 9 measured
  non-serial courses** (`agentic-coding-with-cursor`, `nvidia-nim-in-production`,
  `langgraph-agent-orchestration`). `genre:` landed on all 9. This is a real, partial
  completion, not a full closure of RULING-073's scope — flagged for whichever stream owns
  that ruling's remaining work, not claimed as done.
- **`src/pages/study/[slug].astro` and `study/index.astro` are dead code** behind a working
  `vercel.json` 301. Cosmetic; not a routing risk given the redirect fires first.
- **Zero SOWs exist anywhere in the corpus for the eight-commit Cursor range** (`f13c087`
  through `6a4a382`, excluding the school-backend merge parent). This SOW and RULING-210
  are the first governance-layer record of that work's existence.

## 6 - DELIVERY, AND THE ASK

This SOW is the evidence base for a drafted-but-not-landed ruling,
`org/ruling/RULING-210-ruling-209-is-reconciled-against.md` (org root, matching RULING-201's
own root placement as a program-scope decision rather than a project-scope one, since it
reconciles a program-scope ruling). RULING-210 carries the full reconciliation verdict
(§2-§4 of that draft); this SOW carries the receipts it is grounded in.

**This SOW's own `status: RULING-REQUESTED` is the ask, stated plainly per this session's
own doctrine that a stream escalates rather than rules:** RULING-210's draft is complete
and, in this seat's judgment, ready to land as written — but a stream does not land a
ruling under its own authority, so the landing act (changing RULING-210's own `status:`
from `DRAFT-AWAITING-LANDING` to `ACTIVE`, and updating RULING-209's own `status:` line
per RULING-210's `conformance:` field) is owed to Master or the operator directly, not
performed here. The lean, stated per this corpus's own escalation convention: land
RULING-210 as drafted. This seat found no fork inside it that needs a decision RULING-210
does not already make — the one genuinely open item is RULING-209 §9's measurement layer,
and RULING-210 §4.3 already names that as the one thing a future stream should still pick
up, so it is not a second question waiting on this escalation.

— school-cutaway-reconciliation stream, 2026-08-20, AGENT execution model per RULING-038 §4.
