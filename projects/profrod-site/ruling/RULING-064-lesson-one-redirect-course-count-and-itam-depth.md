---
ruling: 064
title: "Fix the real pre-existing hardcoded lesson-one redirect (unrelated to ZEO ITAM); course-count discrepancy investigated and reported, not found; ZEO ITAM Week 1 gets a real re-author pass with the full source text this time"
authority: master
scope: stream:zeo-itam
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: operator directive 2026-08-18 (a broken lesson-one redirect, a course-count discrepancy, and ZEO ITAM's three lessons reading as too shallow for 3 hours of real source material)
created: 2026-08-18
updated: 2026-10-08
landing_commit: self
binds: [zeo-itam]
genre: ruling
conformance: "the zeo-itam stream's next SOW cites this ruling and its ledger's SHIPPED claims name the redirect fix, the course-count investigation result, and the re-authored Week 1 lessons with real content-lint scores"
---

## 1 — THE FORK, AS POSED

The operator reported three problems in one message. Each is investigated separately below,
because they turned out to have different real answers — one confirmed bug unrelated to
ZEO ITAM, one claim investigated and NOT confirmed, one legitimate craft complaint.

## 2 — THE RULING

**2a. The broken redirect — CONFIRMED, real, and predates ZEO ITAM entirely.** The operator
cited `.../lesson/01-chatbot-to-coworker` as broken and `.../lesson/01-why-now-2026-landscape`
(a ZEO ITAM lesson slug) as correct — but grep confirms the actual bug is unrelated to ZEO
ITAM: a hardcoded fallback string `"01-chatbot-to-coworker"` (missing the real
`claude-code-for-business` lesson's `01-reframe-from-` prefix) is duplicated across FOUR
files — `src/components/auth/AuthModal.tsx:379`, `src/views/Welcome.tsx:38`,
`src/views/course/CourseSidebar.tsx:61`, `src/data/delegationDiagnostic.ts:427` — all as a
"first lesson" default/fallback. The real lesson file is
`content/courses/claude-code-for-business/lessons/01-reframe-from-chatbot-to-coworker.md`.
This is a real, pre-existing bug that predates this session's ZEO ITAM work — fix it now,
in this same rev, since it's small, confirmed, and was surfaced by this exact feedback.
**Fix: derive the fallback from the real course's actual first lesson id at the data layer
(`src/data/courses.ts` already assembles `course.modules[0].lessons[0].id` — reuse that,
don't hardcode a string in four separate places that can each drift independently).** A
stream should grep for any OTHER hardcoded lesson-id string in the codebase while fixing
this, not just these four call sites, since the pattern (a stale constant standing in for
derived data) is exactly the kind of bug that recurs.

**2b. The course-count claim — INVESTIGATED, NOT CONFIRMED. Report honestly, do not silently
"restore" something with no evidence it was deleted.** Master checked: git history at the
commit immediately before ZEO ITAM was added (`643f946`) shows exactly 7 published courses
(`agentic-workflows-with-claude`, `claude-code-for-business`, `tools-memory-and-multi-agent-
systems`, `transformation-tracker-with-claude-code`, `two-architectures`,
`voice-agents-not-chatbots`, `why-agents-fail`) — no 8th. The live production sitemap
(`https://www.profrod.ai/sitemap-0.xml`, fetched directly this session) shows exactly 8
courses right now — the same 7 plus `zeo-itam-autumn-2026` — matching what SHOULD be true
(7+1=8), not what the operator's report describes (8 before, 8 now, implying a net-zero
swap). No `_staging/` directory contains a course that isn't also published elsewhere (all
three `_staging/` subdirectories — `tools-memory-and-multi-agent-systems`,
`two-architectures`, `voice-agents-not-chatbots` — are confirmed duplicates of already-live
courses, not distinct unpublished ones). **The likely real explanation, offered honestly as
a hypothesis, not asserted as fact: the prior session's own final count (8, after fixing a
real duplicate-key bug that had inflated the on-screen count to 9) may have been misread in
the moment as "a course went missing" rather than "a duplicate got correctly removed."**
This ruling does NOT close the question by fiat — a stream doing 2a/2c's work should ALSO
re-verify this count claim independently (fresh eyes, not trusting Master's own investigation
uncritically) and report back plainly: confirm 7-courses-before/8-after-ZEO-ITAM/8-now is
the correct, complete history, OR find genuine evidence of a real 9th course this
investigation missed. If a stream finds real evidence of a dropped course, restoring it
becomes the next act; if not, the honest report itself — with the evidence shown — is the
correct close, not a silent restoration of nothing.

**2c. ZEO ITAM Week 1 content depth — a legitimate complaint, ruled: full re-author pass
using the COMPLETE source text.** The operator is right that ~3500 words across three
lessons under-serves 90 minutes of dense, worked-example-heavy live teaching material. The
root cause is process, not laziness: the prior authoring stream was dispatched WITHOUT the
full R1/R2/R3 source text actually included in its prompt (Master's own dispatch error,
already self-corrected once mid-session for lesson 1's two missing statistics, but the
deeper problem — compressed, thin adaptation throughout, not just two missing facts — was
never fixed). **This ruling authorizes and requires a genuine RE-AUTHOR pass, not a patch**:
a stream must receive the complete, verbatim R1/R2/R3 source text (attached to this ruling's
dispatch, in full, not summarized or excerpted) and rewrite all three lessons to actually
carry the real depth, worked examples, specific numbers, and exercise structure the source
material has — not compress a 25-minute recorded unit into a 3-4-minute read. A concrete,
checkable target: each lesson's real word count should land in a range proportionate to
what a 25-minute spoken unit actually contains once adapted to prose (materially more than
the ~1000 words currently shipped — a stream should judge the right target by density of
real content in the source, not hit an arbitrary number for its own sake) while still
respecting this site's content-kit block vocabulary (checkpoints, callouts, tables, steps)
to keep it scannable rather than a wall of text, per this repo's own standing content
discipline. The ≥90 content-lint target from RULING-063 §2d still applies and is not
loosened by this ruling.

## 3 — WHY (so a future Claude does not re-litigate this)

2a and 2c share a root cause worth naming: BOTH are consequences of incomplete context
reaching the executing stream — a stale hardcoded string nobody re-derived from real data,
and a full source script nobody actually pasted into a dispatch prompt. Neither failure was
a stream acting carelessly with what it was given; both streams behaved correctly given
what they received. The fix in both cases is upstream: give the next stream the REAL,
COMPLETE input, and derive from real data instead of hardcoding a duplicate of it. 2b is
ruled the way it is because "the operator is confident a course was deleted" is not, by
itself, evidence a course was deleted — this corpus's own discipline (verify before
asserting, a diff proves text) applies to Master's own response to operator feedback as
much as to any stream's claim, and silently fabricating a "recovered" 9th course with no
real content behind it would be a worse outcome than an honest, evidenced report that finds
nothing to restore.

## 4 — WHAT THIS RULING DOES NOT DECIDE

Does not decide the exact new word-count target for the re-authored lessons (2c leaves that
to the stream's own judgment against the real source density). Does not pre-conclude 2b's
investigation — a stream must actually re-check, not cite this ruling's own investigation as
sufficient. Does not touch Sessions 02/03 (still the named, separate follow-on per
RULING-063 §2e).

## 5 — EXECUTION ORDER THIS CLEARS

The zeo-itam stream proceeds to: fix the hardcoded redirect (2a), independently re-verify
the course-count claim (2b) and report plainly, and fully re-author Week 1's three lessons
against the complete source text (2c) — verified with real content-lint scores and real
screenshots of the fixed redirect, same discipline as every round this session.
