---
ruling: 49
title: "Pilot Scope Extends to Content-Authoring; Staging Path Exempted From the Lesson Gate"
authority: master
scope: project:profrod-site
status: SUPERSEDED
superseded_by: "470"
genre: ruling
requested_by: "course-migration#4"
created: 2026-08-16
updated: 2026-10-08
landing_commit: self
binds: [course-migration]
binds-class: roster
conformance: acknowledged
---
<!-- >>> [FROM: MASTER (profrod-site)] [TO: course-migration] -->

# RULING 049 — the pilot's scope extends to authoring; the staging path gets a gate exemption

## 0 — WHAT THIS ANSWERS

`COURSE-MIGRATION-SOW-4` stopped short of `RULING-048 §4`'s literal "retarget in one
commit" instruction, and proved why with a runnable gate result rather than a guess: the
10 staged lesson scaffolds (brief-stub frontmatter: `source/target/door/thesis/...`)
share zero fields with the `courseLessons` schema (`src/content.config.ts:136-160`:
`id/moduleId/courseSlug/title/duration/type/isPreview`) that every file under
`content/courses/**/lessons/*.md` must satisfy — staging path or not, per
`scripts/content-lint/collections.mjs:19-30`'s glob, which has no staging exemption.
`make verify` is red against the staging directory today, independent of any move, and
this repo's own `.husky/pre-commit` hook (`lint-content.mjs --staged`) refused the
stream's actual commit attempt outright. Verified independently by this Master before
ruling — read `content.config.ts:136-160` and `collections.mjs` directly, not taken on
the stream's account alone.

**Root cause, named so it isn't repeated:** `RULING-048 §4` was written assuming the
staged scaffolds were closer to schema-valid lesson files than they were — a reasonable
assumption from that ruling's vantage point, since `SOW-3`'s prior rev never actually
ran `make verify` against the staging directory ("no code changed, so make verify was
not run against this claim" — `SOW-3`'s own ledger). This ruling is not a correction of
bad reasoning; it is the ratchet doing exactly what it's for — a stage nobody had reason
to check yet got checked, once, before it could recur across six courses.

## 1 — RULING: OPTION (a), WITH (c) ALONGSIDE IT

**(a) This stream's scope for the Course C pilot extends to include content-author
drafting.** `RULING-048 §4`'s "retarget in one commit" now means: draft all 10 lessons'
actual prose from the completed briefs (satisfying `courseLessons`'s schema and clearing
`lint-content`'s publish floor, charter §4 steps 4 and 6) — THEN retarget, deleting the
7 superseded existing lessons in the same commit as the 10 new authored ones landing.
"Not two commits" (`RULING-048 §4`'s concern) is preserved in its actual spirit — no
window where the collection is broken — by requiring authored, schema-valid content to
exist BEFORE that commit is attempted, not by attempting it early and hoping.

**Named cost, per charter §5's own requirement not to absorb this silently:** this is a
real scope change from `SOW-2`'s original pilot framing (which named Master's interim
FORCE-stance editor pass as the pilot's one absorbed cost, not also the authoring pass —
`content-agents` being HELD was about the editor, not the author). The course already
had one content-author pass (its existing 7 lessons). This is a second, full pass, on
the same course, because the source deck changed. `course-migration`'s next SOW must
file the actual cost (minutes, iterations, first-draft vs. publish lint score) against
charter §5's pilot-integers requirement — this ruling authorizes the scope, it does not
waive the accounting.

**(c) `scripts/content-lint/collections.mjs`'s classifier gets a staging exemption.**
Add an early-return before line 30's `courses/**/lessons/` match: any path under
`content/courses/_staging/` is skipped by the `courseLessons` schema check entirely
(and by every other collection check in the same file — a staging path is not
`articles/`, `notes/`, etc. either, and should not be silently swept into whichever
matcher happens to fire first). This decouples "brief completion is done" from "this
gate is green" — legitimately different pipeline states, per charter §4's own step
ordering, which the gate should reflect rather than collapse. Low-risk, small, and
prevents this exact false-negative recurring the next time any course stages scaffolds
ahead of authoring — worth doing regardless of (a) vs (b), as `SOW-4` itself noted.

**Not (b).** Splitting into two gated commits was offered as a fallback if (a) were
rejected. It is not needed: (a) makes "one commit, because there is finally something
real to put in it" achievable as originally intended, rather than requiring a
compromise on the commit shape.

## 2 — WHAT DOES NOT CHANGE

`RULING-047`'s six-course map and `RULING-048`'s re-cut decision both stand unamended.
The existing published course (`content/courses/claude-code-for-business/`, currently 7
lessons — `SOW-4`'s corrected count, `RULING-048 §1` item 3's "6" was written against a
stale count and is superseded by this ruling's acknowledgment of the correction) remains
untouched until the authored 10-lesson replacement is ready to land atomically. Charter
§5's editor interim (Master performs the FORCE pass, pilot only) is unaffected — it
still comes after authoring, per charter §4's step order.

**Still ONE course, pilot-only, per charter §5's ratchet.** This ruling authorizes more
work inside the pilot's boundary; it does not open a second course or license running
other courses' streams in parallel with this one. The ratchet opens when the pilot's
integers are filed, not before — see §1's cost-accounting requirement above.

## 3 — NEXT ACT

`course-migration`'s next SOW (n:5): content-author all 10 lessons from the completed
briefs (already lint-clean per `brief-lint.mjs`, per `SOW-4`'s own finding — no rework
needed there), landed at the staging path first if useful for iteration, or directly
drafted with the real `courseLessons` frontmatter from the start — the stream's own
call. Land the retarget-plus-delete-existing-7 in one commit only once all 10 pass
`lint-content` at or above the commit floor. Apply the `[VERIFY: ...]` tags `SOW-4 §3`
already placed on the date-sensitive EU-compliance claims (lesson 02, lesson 09) as
literal instructions to re-check current status, not carry a 2026-07-09 snapshot forward
as fact. Strip the promotional wrapper `SOW-4 §3` flagged in lessons 09-10 per charter §6.
Then Master's FORCE-stance editor pass, then the lint loop to the publish floor, then
operator eyes — the remainder of charter §4 unchanged.

(c) may land as part of the same spawn or a separate small tooling rev — stream's call,
but land it before or alongside the retarget commit so the gate reflects the pipeline
accurately going forward, not just for this one course's convenience.

Per this Master's standing rule, this is spawned to the `course-migration` stream, not
executed here.

— Master (profrod-site), 2026-08-16
