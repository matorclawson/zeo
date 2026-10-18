---
ruling: "073"
title: "The course taxonomy (tool · method · outcome, plus the live serial), the courses of study, and the cutaway-poster world that renders them"
authority: operator
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "intake/2026-08-20-course-taxonomy-and-paths.md (intake genre, no n: field by design)"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [course-migration, content-skills, content-tools, content-agents, copy, master]
genre: ruling
---

# RULING - what a course IS, how courses combine, and how the school is drawn

## 0 - The ground
The catalogue reached ten courses with no genre distinction, so a reader cannot
tell a tool tutorial that rots in eighteen months from a method that does not,
and cannot see that four courses in sequence are one course of study. The
operator's own reframe is the ground (2026-08-20, filed): a library is a TOPIC,
an outcome is a CAPABILITY; implementation knowledge got cheap, decomposition
and verification did not. This ruling makes that distinction structural rather
than editorial.

## 1 - THE FOUR GENRES (`genre:` is a REQUIRED frontmatter field on every course)
The axis is DURABILITY, and it is shown to the reader, not hidden:

  TOOL     - teaches a named product or library. Perishable by nature. Carries a
             MANDATORY `verified_at:` date and the tool version taught. Value is
             immediate and dated. (Cursor, LangGraph, NVIDIA NIM, Claude Code.)
  METHOD   - teaches a durable discipline that survives the tool it is taught on:
             harness engineering, architecture decisions, tools/memory design,
             voice orchestration, verification. No `verified_at:` - a method does
             not expire. This is the layer the property is FOR.
  OUTCOME  - the learner finishes HOLDING something that runs: a tracker, a
             scoring workflow, a working business task. Named for the result, not
             the technology. Carries `deliverable:` naming what they leave with.
  SERIAL   - a live, dated teaching run published as it happens (the ITAM
             semester). Carries `running: true`, a term, and a lesson count that
             GROWS. Never presented as evergreen; never mixed into an evergreen
             path without its date visible.

**The genre is stated, never inferred.** A course whose genre is ambiguous is
badly scoped: split it. A TOOL course that is really teaching a method is
mislabelled and loses its durability claim; a METHOD course carrying a
`verified_at:` is confessing it is really a tool course.

### 1a - The initial assignment (this seat's read of the live catalogue; the
### stream VERIFIES each against the course's own body before writing the field)
  TOOL:    Agentic Coding with Cursor · LangGraph Agent Orchestration ·
           NVIDIA NIM in Production · (Claude Code for Business - see note)
  METHOD:  Why Agents Fail · Two Architectures · Tools, Memory and Multi-Agent
           Systems · Voice Agents, Not Chatbots
  OUTCOME: The 12-Week Transformation Tracker · Claude Code for Business
  SERIAL:  ZEO ITAM Autumn 2026
NOTE, to be settled by the stream against the bytes: `Claude Code for Business`
reads as an OUTCOME wearing a TOOL name - its lessons deliver business tasks
done, not the product toured. If the body confirms it, it files as OUTCOME and
the title is a rename candidate (a separate act; never a silent rewrite).
NOTE ALSO, confirmed this session by direct read of `_course.md`: the course
filed under the slug `agentic-workflows-with-claude` carries the LIVE title
"Agentic Coding with Cursor" and its body teaches Cursor throughout (Tab,
Cmd-K, Composer, `.cursor/rules`) - not Claude. This predates tonight's Week 0
retrofit (confirmed via `git log`) and is a genuine slug/title mismatch, not a
miscategorization this ruling's own taxonomy work caused. The stream assigning
genres to this course does so against its ACTUAL content (TOOL, teaching
Cursor) and separately flags the slug/title mismatch for the operator's own
naming decision - not silently renamed, not silently left as a Claude-branded
directory teaching a competitor's tool without comment.

## 2 - THE DURABILITY STAMP (the honesty mechanism, and it is load-bearing)
Every TOOL course renders a visible line: what version it was checked against and
when. Every METHOD course renders the counterpart: that it teaches a discipline
that outlives its examples. This is not a disclaimer - it is the reader being
told exactly what their time buys, which is the register's whole posture. A TOOL
course whose `verified_at:` is older than the freshness window renders a STALE
badge and enters the re-verification queue. `make verify` FAILS on a TOOL course
with a missing or unparseable `verified_at:`.

## 3 - COURSES OF STUDY (the paths, named in-universe)
A COURSE OF STUDY is an ordered set of courses with a stated destination.
Registrar vocabulary, deliberately: it avoids the "track" collision with the
workshops page, and it fits the school.
  - Each carries: a name, the CAPABILITY it ends in (stated as "on completion you
    can X" - never a topic list), an ordered course list, and an honest total time.
  - A course belongs to ZERO OR MORE courses of study. Membership is metadata on
    the PATH, never duplicated into the course.
  - A path SHOULD cross genres - the shape that teaches is tool -> method ->
    outcome, because that is the property's actual argument: pick up the tool,
    learn the discipline, ship the result.
  - Paths are curated by the operator, never auto-generated from tags.

## 4 - NOTHING LOCKS (binding, and it is where gamified learning usually goes wrong)
The library is open (RULING-028's spirit: content is ungated). The map SHOWS a
suggested route and WHERE THE LEARNER IS. It does not gate. Every room, every
course, every lesson is reachable at any time, in any order, by anyone.
BANNED BY NAME: locked levels, prerequisite gates, "complete X to unlock Y",
greyed-out rooms, and any copy implying the learner is not permitted somewhere.

## 5 - ADVANCE IS ON CHECKPOINTS PASSED, NOT LESSONS OPENED
Position on the map moves when a CHECKPOINT PASSES - never on scroll, never on
time-in-app, never on lessons opened. The recursion is the point and it is worth
stating: the property whose thesis is that CHECKING is the scarce skill advances
its own students only on checks that actually passed. Progress is a verification
system wearing a friendly coat.
Inherits the engagement fence (the school-backend ruling s9): no streaks, no
decay, no falling-behind copy, no time-in-app badges, no metric optimised as a
goal. The report card reflects CAPABILITIES lit as checkpoints prove them, and
compares the learner only to their own baseline.

## 6 - THE VISUAL LANGUAGE: THE CUTAWAY POSTER (not the platform game)
The world is a mid-century EDUCATIONAL CROSS-SECTION - a schoolhouse sliced open,
rooms visible, sticker-cutout figures at stations, the route drawn as the dotted
arrow line every 1950s "how it works" poster used. It is a 2D side-scrolling
world drawn as INSTRUCTIONAL APPARATUS, not as arcade grammar. Level maps,
coins, lives, world-numbers and platform-game motifs are OUT OF REGISTER and
banned: the universe is scholastic-optimistic, not arcade.
Execution: flat spot colour on cream; ben-day halftone; thick contour lines;
die-cut white keylines on cutout figures; Routed Gothic for room labels and
signage (the typeface ruling); atomic orbits and starbursts as connective
tissue; the dotted-arrow route line as the single navigational primitive.

### 6a - THE ROOMS (the taxonomy made spatial; these ARE the site's navigation)
  THE WORKSHOP / SHOP CLASS   - TOOL courses. Benches, tools on a pegboard.
  THE LECTURE HALL            - METHOD courses. Blackboard, cutaway diagrams.
  THE SCIENCE FAIR            - OUTCOME courses. Trifold boards; things that run.
  IN SESSION (the classroom)  - the SERIAL. A term calendar on the wall.
  THE LIBRARY                 - articles and essays.
  THE NOTICE BOARD            - the weekly lesson / newsletter.
The map is the site's real navigation, not a decoration beside it. A room with
no occupants is drawn empty and honest, never hidden.

### 6b - THE IN-UNIVERSE VOCABULARY (fixed here; copy uses these words)
  path -> COURSE OF STUDY · progress object -> REPORT CARD · completion ->
  CERTIFICATE or SCIENCE-FAIR RIBBON · a course -> a COURSE · a lesson -> a
  LESSON · the check -> the CHECKPOINT · the learner -> a STUDENT.
  BANNED: XP, levels, worlds, streaks, unlocks, quests, badges-with-numbers.

## 7 - SEQUENCING (the map is the fun part, therefore the tempting part)
  PHASE 1 - the taxonomy: `genre:`, `verified_at:`, `deliverable:` on every
    course; the durability stamp rendered; catalogue filterable by genre. Cheap,
    pays immediately in navigation and SEO. NO map required.
  PHASE 2 - courses of study: the path schema, the curated paths, a path page
    per course of study, cross-links from member courses. Still no map.
  PHASE 3 - the drawn cutaway world, WITH position. Ships only after progress
    persists (the school-backend ruling: auth arrives with the pilot course) -
    a map with nothing to plot on it is decoration, and decoration is not on the
    critical path.
Phases land in order. A later phase does not open until its predecessor is live.

## 8 - WHAT THIS DOES NOT RULE
Which courses of study exist and their names (operator, curating); the final
room illustrations (operator's eyes are the verdict - render-is-verdict);
whether any course is renamed (s1a note - a separate act, never silent);
certificate design or whether certificates are issued at all; the freshness
window for the STALE badge (the build stream proposes a number from measured
tool-churn, the operator sets it); anything about paid tiers.

## 9 - AN OPEN COLLISION, RAISED NOT RESOLVED
The catalogue publishes `ZEO ITAM Autumn 2026` with the gated zero-employee
term in its title and subject tag, on a public surface the D19 gate says it may
not appear on. Either the gate was lifted (and no ruling records it) or the card
is a leak. This ruling re-renders every course card, so the answer propagates -
the operator decides BEFORE phase 1 ships. Raised, not smoothed.

## 10 - FENCES BY POINTER
RULING-007 s3 register - RULING-028 content ungated - the typeface ruling
(Routed Gothic, provenance test) - the visual-identity spec (atomic mid-century)
- the school-backend ruling s9 engagement fence - capability claims never income
claims - the calibration constitution: these instruments tune FORM; the register
and the pedagogy are not for sale to a progress curve.

RULING filed 2026-08-20 by the operator's relay; drafted by the profrodai
Sparring seat; landed by the Master citing `intake/2026-08-20-course-taxonomy-
and-paths.md` as the receipt (filed the same session, after the fact, per
`intake/README.md`'s own append-only operator-verbatim discipline, since this
ruling arrived as complete pre-drafted text rather than through a filed
intake first) - integer bound off disk at mint (071/072 were the two prior
highest; 072 landed same session immediately before this one), not asserted.
