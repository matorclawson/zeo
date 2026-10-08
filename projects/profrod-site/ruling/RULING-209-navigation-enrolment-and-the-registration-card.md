---
ruling: "209"
title: "Navigation, the enrolment funnel, and the registration card: one primary action per screen, the registrar's questionnaire, and the timetable it produces"
authority: operator
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "intake/2026-08-20-navigation-and-enrolment.md (intake genre, no n: field by design)"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [copy, content-agents]
genre: ruling
---

# RULING - the funnel, the rooms, and the registrar

## 0 - GROUND
Operator walkthrough 2026-08-20: /school room cards present many equal-weight
small links with no answer to "which do I click"; the links fail on mobile;
/courses buries the catalogue behind a map preamble; /study is an orphan nobody
can explain; /enrol is out of universe and its three options read as
improvised. Diagnosis, one line: EVERY SCREEN OFFERS SEVERAL EQUAL CHOICES AND
THEREFORE OFFERS NONE. This ruling fixes hierarchy first, then builds the
funnel on top of it.

## 1 - THE ONE-PRIMARY-ACTION LAW (binding on every page)
Every screen has exactly ONE primary action, styled unmistakably as such.
Everything else is secondary (text link) or tertiary. A screen with three
equal buttons has no call to action. Concretely:
  - ROOM CARD: ONE recommended course, rendered large with its capability line
    and a real button. The rest of the room's courses collapse behind a
    secondary "See all N courses in this room". Never a flat list of equals.
  - Tap targets >= 44px on the minor axis, full-width on mobile, never a small
    inline link as the only route onward. The current room cards FAIL this.
  - Course cards carry a visible hierarchy: title, the capability it ends in,
    genre chip, honest time. One button.

## 2 - THE ROUTES (the map is a room, not a toll gate)
  /courses  - THE CATALOGUE. The full list, ABOVE THE FOLD, filterable by genre
    (tool · method · outcome · live) and by room. The "How the school is
    arranged" preamble is DELETED from this page - a reader who came to browse
    courses is shown courses. A single secondary link to the map lives in the
    filter row, not as a section to scroll past.
  /school   - THE MAP. Kept, as the orientation surface for someone who wants
    to understand the shape before choosing. It links INTO the catalogue,
    filtered per room. It is never a required stop.
  /study    - DELETED. Courses of study are not a separate destination; they
    are (a) a filter and a shelf on /courses, and (b) the OUTPUT of the
    registration card (s4). Existing URL 301s to /courses.
  /enrol    - THE FRONT DOOR. Rebuilt per s3.
Nothing locks (the taxonomy ruling s4): every route stays walkable at any time.

## 3 - /enrol - THE FRONT DOOR, REBUILT
Purpose: state why this school is worth a reader's time, then start
registration. In universe: the front steps and the door, drawn in the
cutaway-poster language - cream, flat spot colour, ben-day halftone, Routed
Gothic signage, sticker-cutout figures.
  - ONE primary action: "Start registration" (-> s4). NOT a sign-in button, and
    NOT three tier buttons. Tiers are chosen at s6, after value is shown.
  - Beneath it, secondary: "Browse the catalogue instead" - the open library,
    honoured, not hidden.
  - The reasons to join are stated as CAPABILITIES and PROPERTIES, in register:
    the whole library is free and ungated; a course of study picked FOR you;
    checkpoints that prove you can do the thing, not that you scrolled; taught
    from a live operation including what broke. NO counters of members, NO
    testimonial walls, NO income claims, NO urgency.
  - The three tiers (the hall pass / the closer tier / the cohort) are NOT
    buttons here. They are named once, plainly, as "what joining can become".

## 4 - THE REGISTRATION CARD (the questionnaire, in universe)
Framing: a NEW STUDENT REGISTRATION CARD, filled in with the registrar. Drawn
as an index card / enrolment form on the school's letterhead, one question per
screen, a progress rule along the top drawn as the dotted-arrow route line.
EIGHT QUESTIONS. NOT SEVENTEEN - our reader is a senior operator, and a long
therapeutic quiz insults them. Every question must EARN its place by changing
the output; a question that does not personalise the timetable is cut.
Auth is NOT requested here. No email is requested here. Nothing is locked.
A persistent secondary link on every screen: "Skip - take me to the catalogue".

  Q1  WHICH DESCRIBES YOU BEST? (the ICP filter)
      Independent - consultant, freelance or agency · Founder or exec of a
      small company · Inside a larger organisation · Studying or early career
  Q2  WHAT DO YOU WANT TO BE ABLE TO DO THAT YOU CAN'T TODAY? (outcome)
      Get real work done with AI myself · Build agents that survive production ·
      Decide and lead on AI projects · Run my operation with fewer hands
  Q3  WHERE DOES IT BREAK RIGHT NOW? (the misconception hook)
      The demo works, production doesn't · I can't tell if the output is right ·
      No system - scattered chats and no method · I can't tell hype from real
  Q4  HOW DO YOU WORK WITH THESE TOOLS TODAY? (level, without condescension)
      A chat window, occasionally · Regularly, for real tasks · I build
      workflows · I ship agent systems others depend on
  Q5  WHAT IS THE NEAREST REAL TASK ON YOUR DESK? (the bring-your-own hook)
      A messy list or dataset · Documents and reports · A recurring weekly
      process · Code and product work · Content and publishing
  Q6  HOW DO YOU PREFER TO LEARN? (maps DIRECTLY to the genre taxonomy)
      Hand me the tool, I'll work it out (-> TOOL) · Teach me the discipline
      behind it (-> METHOD) · Walk me to a finished result (-> OUTCOME)
  Q7  HOW MUCH TIME A WEEK, HONESTLY?
      Twenty minutes · About an hour · A few hours
  Q8  ANYTHING SPECIFIC YOU'RE TRYING TO GET DONE? (optional, free text)
      One line. This is the editorial research desk: real words from real
      operators, and the highest-value field on the card.

**Q6 is the load-bearing question**: it maps onto the tool/method/outcome
taxonomy, so the personalisation is REAL rather than theatre - the same three
genres the catalogue is built from decide which shelf the timetable is drawn
from. Q1/Q2 set the destination, Q4 sets the entry rung, Q7 sets the pace.

Between questions, at most TWO interstitials, and they teach rather than
flatter: one honest line each (e.g. "Generation got cheap. Checking did not -
which is why every course here ends in a checkpoint."). No statistics about
other students, no reassurance theatre.

## 5 - THE TIMETABLE (the result, and it must be genuinely worth keeping)
Rendered as a school TIMETABLE / course-of-study card in the poster language:
  - THE DESTINATION, as a capability: "On completion you can <X>" - taken from
    Q2, phrased as the thing they will be able to DO.
  - THE ROUTE: three to five courses in order, drawn along the dotted-arrow
    line, each with its genre chip and honest time; the first one marked START
    HERE with the ONLY primary button on the screen.
  - THE PACE: weeks-to-finish computed honestly from Q7 and the real reading
    times. Never a fake deadline, never a countdown.
  - THE STARTING REPORT CARD: capabilities listed unlit, to be lit by
    checkpoints passed (the taxonomy ruling s5).
  - Shown IN FULL and usable immediately. Nothing about it is withheld to force
    the capture in s6. A blurred or truncated result is a dark pattern.

## 6 - CAPTURE, THEN THE JOIN CHOICE (in this order, never before s5)
  (a) SAVE YOUR TIMETABLE. After the timetable is visible, ONE honest offer:
      "Save this and keep your place" - GitHub or Google sign-in (the backend
      ruling: social only), or an email address if they prefer. Stated plainly:
      everything here is free and readable without an account; saving keeps
      your place and lights your report card. Declining proceeds to the first
      lesson with nothing withheld.
  (b) THE JOIN CHOICE, after capture, framed as how they want to attend, with
      ONE recommended by their answers and the others plainly available. The
      free option is never styled as the lesser one. Register per RULING-007:
      no urgency, no discount theatre, no anchoring against a struck-through
      price.
  (c) THE WELCOME: lands them ON THE FIRST LESSON of their timetable, not on a
      congratulations page. The first act is learning something.

## 7 - BANNED, BY NAME (harvested from the reference funnel; all refused)
Spin-to-win and any prize mechanic · countdown timers and reserved-discount
clocks · live enrolment tickers and member counters · fake or unattributed
testimonials · struck-through anchor pricing and percentage-off theatre ·
fear-ladder questions ("are you afraid of falling behind", "will your job be
automated") · guilt or shame copy · auto-renew traps and dark-pattern
cancellation · blurred results held hostage for an email · pre-ticked consent.
These are not merely off-register: several would break the property's own
anti-coercion fence and one (fear laddering) contradicts what it teaches.

## 8 - WHAT THE ANSWERS FEED (the backend ruling's seam, unbroken)
Answers persist to Supabase against the session/account (captures table +
registration answers); the email mirrors to Kit with door tags derived from
Q1/Q2/Q6. Kit stays list-of-record. All writes server-side through an Astro
endpoint. Q8's free text is editorial research and is never published without
the writer's consent. The answers are personal data: privacy line, retention
period, and a plain "why we ask" link on the first card.

## 9 - MEASUREMENT (this is the conversion instrument the corpus has been owed)
Per step: start rate on /enrol, per-question completion and drop-off, timetable
reach rate, capture rate at s6a, first-lesson-started rate, and checkpoint-one
pass rate. Read as BANDS, never chased as targets. The first honest read of
these numbers is what any future argument about gating content must cite.

## 10 - PHASING
  P1 (now, no backend): s1 hierarchy fix · s2 routes incl. /study deletion and
     the /courses preamble removal · s3 the rebuilt front door. Ships alone and
     already removes most of the loss. Seated on the `build` stream
     (`projects/profrod-site/sow/build` specifically, not the `zeo` project's
     own same-named stream - named here in prose since `binds:` cannot
     currently express that qualification, see the closing note below).
  P2: the registration card + timetable, computed client-side, capture by email
     via the existing endpoint. No auth required. Also `build`.
  P3: sign-in, saved timetables, the lit report card - with the pilot course,
     per the backend ruling. Also `build`, alongside whichever stream owns the
     auth/session work by then.

## 11 - WHAT THIS DOES NOT RULE
Tier names and prices (operator); the final illustrations - render is the
verdict; the exact recommendation algorithm behind the timetable (the build
stream proposes, the operator judges its outputs against real answers); whether
a certificate exists; copy wording beyond the constraints above.

## 12 - FENCES BY POINTER
RULING-007 s3 register · RULING-028 content ungated · the taxonomy ruling
(genres, nothing locks, checkpoints not scroll) · the school-backend ruling
(social-only auth, Kit list-of-record, engagement fence) · the typeface and
visual-identity rulings · capability claims never income claims · the gated
term on no public surface.

RULING filed 2026-08-20 by the operator's relay; drafted by the profrodai
Sparring seat; integer bound off disk at mint (208 was the prior highest,
landed same session immediately before this one; 072/073 were the two
nearest prior instances of this same mint-then-file pattern), not asserted;
landed by the Master citing `intake/2026-08-20-navigation-and-enrolment.md`
as the receipt (filed the same session, after the fact, per `intake/
README.md`'s own append-only operator-verbatim discipline, since this ruling
arrived as complete pre-drafted text rather than through a filed intake
first, the same handling this session already gave RULING-073). `binds:`
omits `build` (named in this ruling's own s10 phasing prose instead): two
distinct `build` streams exist fleet-wide (`projects/profrod-site/sow/build`
and `projects/zeo/sow/build`), no qualified-form syntax exists yet to
disambiguate — the same confirmed, reported gap this session already hit on
RULING-073, not re-litigated here.

## RECONCILED — 2026-08-20, SAME SESSION — SEE RULING-210, DO NOT DISPATCH s10's PHASING

This ruling was minted with an explicit "mint it, do not implement it" instruction. Separately,
in parallel, the operator's own direct work session with Cursor (branch `cursor/course-genres-
and-cutaway-school`, merged to `main`) built a `/school` map and `/enroll` registration flow that
independently converges on this ruling's own spec, in many places matching its wording closely —
confirmed by direct read of the live source, not inferred from commit messages
(`school-cutaway-reconciliation-SOW-01`, `RULING-210`). s1 through s8 above are satisfied by that
already-shipped work. The one confirmed, real gap is s9's measurement/bands layer — raw
`trackEvent` calls exist (`enrol_start`, `enrol_step`, `enrol_timetable`, `enrol_capture`,
`enrol_first_lesson`) but no dashboard or band aggregation was found. **No stream should dispatch
this ruling's own s10 P1/P2/P3 phasing** — that work is done, by a different route than the one
this ruling names. See `RULING-210` for the full verdict and evidence.

— PROFROD Master, 2026-08-20.

## AMENDMENT A1 — 2026-08-20 — s7's BANNED LIST IS EXTENDED BY RULING-211

**s7's banned-mechanics list is extended by one further entry, landed in `RULING-211` (partner/
vendor content honesty as a class): undisclosed material relationships.** The addition itself
lives in `RULING-211` s6, not here — append-don't-revert (`CLAUDE.md` s5) means a landed ruling's
own body is not mutated to grow a list, even for a genuinely related addition. This amendment
exists solely so a reader of s7 alone knows the list does not stop at pre-ticked consent; the
governing text for the eleventh entry is `RULING-211`'s own.

— PROFROD Master, 2026-08-20, per Sparring's own correction of this Master's first attempt at
this same note (which wrongly edited s7's body text directly — reverted, redone as this proper
dated amendment).
