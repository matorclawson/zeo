---
ruling: "210"
title: "RULING-209 is reconciled, not open: the operator's direct Cursor build on /school and
  /enroll independently satisfies its one-primary-action law, its eight-question registration
  card, and its banned-mechanics fence, ahead of any stream ever starting its P1/P2/P3"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "school-cutaway-reconciliation#1
  (school-cutaway-reconciliation-SOW-01-the-retroactive-documentation-of-the.md,
  exploration/documentation stream, operator-spawned 2026-08-20, per its own spawn
  message's explicit charge to reconcile RULING-209 against the operator's direct
  cursor/course-genres-and-cutaway-school work) — drafted in full by that stream seat,
  NOT landed by it (a stream does not rule; CLAUDE.md and this session's own boot doctrine
  both hold that a stream escalates with RULING-REQUESTED and does not self-issue a binding
  ruling). This file is a complete draft, integer bound off disk at mint (zeo mint ruling,
  87 existing ruling files scanned across 3 ruling homes, 210 confirmed free), left for
  Master (or the operator directly, per this corpus's own RULING-201 precedent of an
  operator-relayed, non-Master-drafted ruling landing under authority: operator) to review
  and land or amend. `status: DRAFT-AWAITING-LANDING` is a non-standard value, used
  deliberately rather than the landed-only `ACTIVE` every other file in this directory
  carries, so this file cannot be mistaken for a self-landed stream ruling if read before
  Master acts on it."
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: []
genre: ruling
conformance: "on landing, this ruling's own status: line is corrected from
  DRAFT-AWAITING-LANDING to ACTIVE by whoever lands it, and RULING-209's own status: line
  is updated from ACTIVE to RECONCILED-SEE-RULING-210 or equivalent, so a future reader of
  RULING-209 alone does not treat its P1/P2/P3 phasing as still-open work"
---

# DRAFT RULING (stream-authored, Master's landing act owed) — RULING-209 is reconciled, not open

## 0 - WHAT THIS DRAFT CLAIMS, IN ONE LINE

**RULING-209's substantive spec is already satisfied by code that shipped on `main` before
this reconciliation was even chartered.** Not because any stream implemented RULING-209 —
none did; RULING-209 was explicitly minted-not-implemented, seated on a `build` stream
that never started it — but because the operator's own direct session with Cursor, working
outside this corpus's governance entirely, built a `/school` map and an `/enroll`
registration flow that independently converges on nearly the identical design RULING-209
specifies, in most particulars matching it in close to verbatim wording. The full evidence
is in `school-cutaway-reconciliation-SOW-01`, filed alongside this draft. This ruling
states the verdict; the SOW carries the receipts.

## 1 - THE VERDICT, NAMED AGAINST THE FOUR OPTIONS THE SPAWN BRIEF ITSELF POSED

The spawn brief that chartered this reconciliation asked for one of four verdicts: (a)
already satisfied, (b) partially satisfied with named gaps, (c) superseded/moot because
the operator took a different, equally-valid direction, or (d) still fully open. **The
correct verdict is (a), with the qualifications named in §2 below being closer to
"already satisfied" than to "partial."** This is not (c): the operator's build did not
diverge into a different, equally-valid direction — it converged onto the SAME direction,
close enough in wording (§3 of the SOW) that the two read as the same design rather than
two designs that happen to agree on results.

## 2 - MATCHED, POINT BY POINT (the SOW's evidence, restated as ruling verdicts)

- **RULING-209 §1, the one-primary-action law**: SATISFIED. `/school` room cards
  (`schoolDirectory.ts`, `SchoolMap.tsx`'s `RoomSlip`) show one featured course with one
  real button, the rest collapsed behind "See all N courses in this room" — the exact
  mechanism named, not merely the same intent.
- **RULING-209 §2, the routes**: SATISFIED. `/courses` shows the full catalogue above the
  fold with a genre filter row and one secondary link to the map ("The school map," inside
  the filter row, not a scrolled-past section — RULING-209's own phrase, matched). `/study`
  redirects 301 to `/courses` via a real `vercel.json` rule. `/school` is the orientation
  map, never a required stop. `/enroll` is rebuilt per §3 below.
- **RULING-209 §3, /enroll as the front door**: SATISFIED, WITH A DOCUMENTED FALSE START.
  The FIRST version of `/enroll` (commit `e4530ca`, same session) shipped three tier
  buttons — Hall Pass / Studio Key / Charter — which is precisely what RULING-209 §3 names
  as banned. **The operator's own session caught and reversed this itself, four commits
  later, same evening** (`6158b0d`, commit message: "Put the paid ask where a student
  already has evidence, not in the nav"), before this reconciliation stream ever read a
  line of it. The live `/enroll` today has one primary action ("Answer the questions"),
  states value as capabilities/properties in register, and names the tiers once, plainly,
  deferred to the end of the flow — RULING-209 §3's spec matched after the operator's own
  self-correction, not before it.
- **RULING-209 §4, the eight-question registration card**: SATISFIED, matched in the SOW's
  §3 table line by line. Q6's options are word-for-word identical to RULING-209's own
  text and drive the same tool/method/outcome genre taxonomy as the "load-bearing"
  question, exactly as specified. Q8 is optional, free-text, explicitly stated as
  unpublished editorial research — matched.
- **RULING-209 §5, the timetable**: SATISFIED. Destination-as-capability, ordered courses
  with genre chip and duration, honest computed pace from Q7, shown in full, never
  truncated or blurred to force capture.
- **RULING-209 §6, capture-then-join ordering**: SATISFIED. Save step (OAuth or decline)
  fires only after the timetable is visible; join choice comes after; the free option is
  never styled as lesser.
- **RULING-209 §7, banned mechanics**: SATISFIED. Zero hits on a direct grep for
  countdown/urgency/struck-through-pricing/spin-to-win/member-counter/testimonial/streak/
  falling-behind/scarcity vocabulary anywhere in the live enrolment surface.
- **RULING-209 §8, the backend seam (Supabase capture, Kit mirror, server-side writes)**:
  SATISFIED BY A DIFFERENT BODY OF WORK. `src/pages/api/registration.ts` and
  `registration-cleanup.ts` (landed in the operator's own `6a4a382`) implement this, but
  the underlying seam rule ("the client never writes Kit or a trusted table directly") was
  established earlier by the SEPARATE, fully-governed `school-backend` stream under
  RULING-201 §7 and RULING-202. The operator's registration endpoint is consistent with
  that seam, not a violation of it, but this ruling does not credit RULING-209 §8 as
  satisfied BY the ungoverned work alone — it was satisfied by the governed
  `school-backend` stream's own prior act, which the ungoverned work correctly built on
  top of.

## 3 - NOT YET TOUCHED: RULING-209 §9 (MEASUREMENT) AND PARTS OF §10 (PHASING)

**No conversion-funnel measurement instrumentation matching RULING-209 §9's named metrics**
(per-step start rate, per-question completion/drop-off, timetable reach rate, capture
rate, first-lesson-started rate, checkpoint-one pass rate) was found as a dedicated
reporting surface — `trackEvent` calls exist throughout `EnrollmentJourney.tsx`
(`enrol_start`, `enrol_step`, `enrol_timetable`, `enrol_capture`, `enrol_first_lesson`)
which appear to feed the RAW events RULING-209 §9 would need, but no dashboard, band
definition, or aggregation was found in this pass. **This is the one real, named gap** —
not a contradiction of RULING-209, an absence of its measurement layer specifically.

RULING-209 §10's P3 (sign-in, saved timetables, the lit report card, "with the pilot
course, per the backend ruling") is LARGELY SATISFIED by the separate, governed
`school-backend` stream's Batches 3-9 (OAuth, resume, checkpoints, report card) — again, a
different body of work than the one this reconciliation was chartered to examine, credited
accurately rather than to the ungoverned commits.

## 4 - RULED (draft, pending Master's landing act)

1. **RULING-209 is RECONCILED, not open.** Its substantive spec (§1-§8, minus the
   measurement layer named in §3 above) is satisfied by code already on `main`, built by
   the operator directly with Cursor, outside this corpus's stream/SOW pipeline, and
   independently convergent with RULING-209's own text to a degree this draft states
   plainly it did not expect going in.
2. **No stream owes an implementation of RULING-209's P1/P2/P3 phasing.** The `build`
   stream RULING-209 §10 seated this work on is RELEASED from that obligation — the work
   described is done, by a different route.
3. **The one real gap — RULING-209 §9's measurement bands — is OPEN and is the ONLY part
   of RULING-209 a future stream should treat as outstanding.** Whoever picks this up
   should instrument the existing `trackEvent` calls into the named per-step bands rather
   than rebuild the funnel; the funnel itself does not need rebuilding.
4. **RULING-209's own `status:` field should be updated on landing** (see this file's own
   `conformance:` line) so a future reader does not read it as still-open work needing a
   `build` stream dispatch.
5. **The three-tier-buttons false start (`e4530ca`) is recorded, not treated as a defect
   requiring correction** — it was already corrected, by the same session that created it,
   before this stream ever ran. RULING-209 §3's ban is affirmed as correct doctrine by the
   fact that the operator's own unguided instinct reversed course to match it.

## 5 - WHAT THIS DRAFT DOES NOT DO

- It does not touch `profrod-site` — no code, no content, no revert of the `e4530ca`
  three-tier false start (already superseded on `main` by the operator's own later commit,
  and reverting shipped-then-superseded work is not this stream's mandate regardless).
  It does not rule on whether `school-backend`'s separately-governed work needs any
  further act — that stream's own SOW chain speaks for itself and is `SHIPPED`.
- It does not correct `TOPOLOGY.md`'s stale ruling-counter line, named as a finding in
  `school-cutaway-reconciliation-SOW-01 §4` — out of this ruling's scope.
- It does not adjudicate WHY the operator's build converged so closely with RULING-209's
  own wording (prior exposure to the drafted ruling vs. independent convergence on the
  same constraints) — irrelevant to the verdict and not this seat's to determine.

---

**Drafted by the school-cutaway-reconciliation stream, 2026-08-20, grounded in
school-cutaway-reconciliation-SOW-01's own commit-and-file citations, every claim above
checked against the live `profrod-site` source directly, not inferred from commit
messages. Landing act — the change from `DRAFT-AWAITING-LANDING` to `ACTIVE`, and the
corresponding update to RULING-209's own status — is owed to Master or the operator, per
this corpus's own RULING-201 precedent for a non-Master-drafted ruling landing under a
different authority line.**
