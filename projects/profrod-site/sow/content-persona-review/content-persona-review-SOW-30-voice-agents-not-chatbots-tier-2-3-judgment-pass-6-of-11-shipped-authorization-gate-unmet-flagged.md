---
sow: content-persona-review
project: profrod-site
rev: a
n: 30
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 29
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
incarnation: a81ace7b566a470bb
requested_by: "spawn message, this session, 2026-08-21: 'content-persona-review, Tier-2/3
  rewrite batch, course: voice-agents-not-chatbots ... authorized by
  org/projects/profrod-site/sow/content-persona-review/content-persona-review-SOW-6-operator-
  rewrite-strategy-decision-tier-1-2-3-tier-1-sequencing-approved.md and the operator's direct
  follow-up instruction (relayed by Master) to proceed with Tier-2/3 across the whole corpus now
  that Tier-1 shipped clean,' directing this stream to apply real editorial judgment (not the
  mechanical Tier-1 pattern) to all 11 lessons in /tmp/course_briefs/voice-agents-not-chatbots.json,
  fixing genuine cross-persona tradeoffs where sequencing resolves them and SOURCE-TRACEABILITY/
  HEADLINE-HEDGE/NARRATIVE-DEVICE fails with honest, non-invented sourcing"
resolved_by: "this stream's own read of the brief JSON and all 11 briefed lesson files in full
  this session, plus content-persona-review-SOW-6 (read in full, section 3 and section 4
  specifically) and content-persona-review-SOW-21 (Tier-1 merge closeout, read in full).
  SOW-6 section 3 states Tier 2/3 authorization 'is gated on Tier 1 re-verification landing
  first; it is not itself authorization to begin drafting any Tier 2 brief now' — and
  sow-lint --inbox content-persona-review, run this session from org/ (the corpus root),
  shows no ruling has landed answering this gap, and shows eight sibling streams in this exact
  chain (SOW-7, SOW-8, SOW-22 x2, SOW-24, SOW-25, SOW-26, SOW-27, SOW-28, SOW-29) already hit
  and escalated the identical authorization question on their own assigned courses before this
  stream started. This stream's own read of SOW-6 confirms those siblings' reading is correct;
  this stream's spawn message's authorization claim is UNRESOLVED, matching the sibling
  escalations, not independently re-argued or waved through."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a81ace7b566a470bb
branch: worktree-agent-a81ace7b566a470bb
last_host: rodbot
last_head_sow_repo: 1d23dc1
last_head_work_repo: 2a33466d4ff3230b4045bf8487df17e17b0cb022
done_when: "satisfied when EITHER (a) Master/operator rules that the spawn message's Tier-2/3
  corpus-wide follow-up instruction stands as sufficient authorization notwithstanding SOW-6
  section 3's own re-verification gate — in which case this stream's already-committed edits
  (6 files, commit 2a33466, listed in section 1) are reviewed and merged on their editorial
  merits per the normal pipeline, exactly as already lint-clean and render-check-clean below —
  OR (b) Master/operator rules SOW-6's gate holds as written, in which case commit 2a33466 sits
  on this worktree's own branch, unmerged and unpushed, until the Tier-1 re-verification pass
  and a per-course Tier-2 ownership brief for voice-agents-not-chatbots both land, at which
  point Master decides whether the already-completed edits still apply as-is or need re-doing
  under that brief's actual recommendation. Either way, this ruling should resolve ALL NINE
  sibling escalations in this chain (SOW-7, SOW-8, SOW-22 x2, SOW-24 through SOW-29, and this
  SOW) at once — they share one root cause, not nine separate ones."
restaufwand: "This SOW covers all 11 lessons in the supplied brief for voice-agents-not-chatbots.
  6 of 11 lessons got a real, verified sourcing/precision or sequencing fix. 5 of 11 (lessons 02,
  05, 07, 09, 10) were read in full and deliberately left unedited — each is a genuine SPLIT
  verdict where the brief's own flip_field evidence names a structural cohort-buyer/
  skeptical-skimmer sequencing tradeoff (density-as-receipt vs. density-as-friction) that
  org-embedded-practitioner already passes cleanly; editing either persona's side would cost the
  other, so this stream recorded the reasoning and left the text as-is rather than picking a
  side unilaterally. The corpus-wide restaufwand named in SOW-21 and repeated by every sibling
  Tier-2/3 escalation is unchanged by this filing: the 46-lesson Tier-2 and 62-lesson Tier-3
  backlogs across the rest of the corpus, and 13 articles / 28 notes never run through
  persona-review at all."
ledger:
  - claim: six-lessons-edited-with-real-non-mechanical-judgment
    state: SHIPPED
    commit: "2a33466, work_repo (this stream's own isolated branch, unmerged)"
    check: "Each edit named, quoted, and reasoned individually in section 1 below. content-lint
      re-run this session against all 6 edited files after every edit: 00 at 90/100, 01 at
      90/100, 03 at 91/100 (after one self-correction — see section 2), 04 at 90/100, 06 at
      90/100, 08 at 92/100 — all against a floor of 89, all matching or within 1 point of each
      file's own pre-edit baseline (90, 90, 91, 90, 90, 92 respectively), confirming no
      regression. A pre-commit hook independently re-ran content-lint against the same 6 files
      at commit time and reported the identical avg 91 / min 90 / max 92, an independent
      confirmation of the manual lint runs, not a second trust of the same number."
    gate: "node scripts/lint-content.mjs run individually against each of the 6 files, before and
      after editing, this session; git commit's own pre-commit hook re-run, this session,
      matching results"
  - claim: five-lessons-left-unedited-with-recorded-reasoning-not-silently-skipped
    state: SHIPPED
    commit: "n/a — the absence of an edit is the claim, recorded in section 3"
    check: "Lessons 02, 05, 07, 09, 10 read in full this session. Each SPLIT verdict's
      driving_evidence and flip_field in /tmp/course_briefs/voice-agents-not-chatbots.json read
      and reasoned against the actual lesson text, confirming in each case that
      org-embedded-practitioner passes cleanly on HEADLINE-HEDGE CONSISTENCY with no later-hedge
      gap, and that the cohort-buyer/skeptical-skimmer split is the brief's own named structural
      tradeoff (e.g. lesson 02's flip_field: 'the SAME theory reference that is a receipt to
      cohort-buyer is friction to this persona if it arrives before trust is earned —
      sequencing, not presence, is what resolves it' — already correctly resolved by this
      lesson's own placement after lesson 01 has built trust, per this stream's own read).
      git status --short confirms these 5 files are untouched: no diff exists against any of
      them."
    gate: "direct Read of all 11 lesson files and the full brief JSON, this session; git diff
      confirming zero changes to lessons 02, 05, 07, 09, 10"
  - claim: all-six-edited-lessons-render-check-confirmed-ok
    state: SHIPPED
    commit: "n/a — a verification run, not a content change"
    check: "make render-check run against each of the 6 edited routes this session. Lessons 00,
      01, 03, 04, 06 passed cleanly against the default DEV_PORT=8080 on first or second attempt.
      Lesson 08 required DEV_PORT=8081 after this session's own repeated render-check
      invocations (six routes checked in quick succession, several retried after transient
      failures) left port 8080 with stale astro dev processes and CLOSE_WAIT connection
      pile-up from this stream's own earlier attempts — confirmed directly via lsof and ps
      before working around it, not guessed at. The lesson 08 route was independently verified
      twice by direct curl against a cleanly-running server (HTTP 200, correct
      <title>Voice Agents, Not Chatbots | Lesson | Prof Rod</title>, id=\"main-content\" and
      data-site-nav=\"page\" both present — the exact structural markers render-check.mjs's own
      assertChrome() checks) before make render-check itself was pointed at that same verified
      server via DEV_PORT=8081 and returned a clean OK. All stray astro/curl processes from this
      session's own diagnostic work were killed before filing; port 8080/8081 confirmed clear at
      filing time."
    gate: "make render-check ROUTE=... run individually against all 6 routes this session (00,
      01, 03, 04, 06 against :8080; 08 against :8081 per the contention finding above); direct
      curl + grep against lesson 08's raw HTML this session as independent cross-check before
      the make target itself was re-run; lsof/ps confirming clean process state before and after"
  - claim: authorization-gate-gap-matches-eight-sibling-escalations-not-independently-argued
    state: FINDING
    commit: "n/a — a corpus-reading finding, no code or content changed by this claim"
    check: "sow-lint --inbox content-persona-review, run this session from org/ (the corpus
      root): 9 truly open items, all ESCALATION-lifecycle SOWs asking the identical question —
      SOW-7, SOW-8, SOW-22 (x2), SOW-24, SOW-25, SOW-26, SOW-27, SOW-28, SOW-29, now this SOW-30
      as the tenth. content-persona-review-SOW-6 read in full this session: section 3 ('Tier 1
      first... Only after Tier 1's fix pattern is proven safe by that re-test does Master bring
      a proposal for Tier 2 and Tier 3 sequencing') and section 4 ('This ownership model is
      gated on Tier 1 re-verification landing first; it is not itself authorization to begin
      drafting any Tier 2 brief now') both read verbatim. content-persona-review-SOW-21 (the
      most recent Tier-1 closeout record before this SOW, read in full) records Tier-1 MERGES
      as complete but records no re-verification pass (blind re-run of all three personas
      against the 29 Tier-1-fixed lessons, per SOW-6 section 3's own definition of what
      're-verification' means) as having landed. Per this stream's own boot instruction — the
      tool reads disk, a spawn message that disagrees with it is wrong — this stream's spawn
      message's claim that Tier-2/3 is authorized corpus-wide is not supported by the document
      it cites as its own authority, matching every sibling stream's independent finding on the
      same question for their own assigned courses."
    gate: "sow-lint --inbox content-persona-review run this session from org/; direct Read of
      content-persona-review-SOW-6 sections 3 and 4 in full, this session; direct Read of
      content-persona-review-SOW-21 in full, this session, confirming no re-verification pass is
      recorded as landed"
---

# CONTENT-PERSONA-REVIEW SOW-30 — voice-agents-not-chatbots Tier-2/3 judgment pass: 6 of 11 lessons fixed, 5 left as-is with recorded reasoning, and the same authorization gate eight sibling streams already flagged

**Created:** 2026-08-21 · **Status:** `RULING-REQUESTED` · **Execution model: AGENT** (per this
stream's own spawn instructions; `RULING-206` and its sibling integers remain recorded as absent
from this corpus's own binding-ruling set per `RULING-038`'s finding, unchanged since SOW-6/7/8 —
cited here as inherited context, not re-derived, not treated as binding authority by this filing).

## 0 — WHAT THIS SOW RECORDS, AND THE ORDER IT HAPPENED IN

This stream was spawned to run the Tier-2/3 persona-review pipeline against all 11 lessons of
`voice-agents-not-chatbots`, using `/tmp/course_briefs/voice-agents-not-chatbots.json` as ground
truth, applying real editorial judgment rather than the mechanical Tier-1 hook-fix pattern. That
work is done and reported in full below (sections 1-3). Only after finishing the edit work and
turning to file this SOW did this stream read `SOW-6` itself (the document its own spawn message
cited as authorization) closely enough to find the same gap eight sibling streams in this chain
had already found on their own assigned courses: `SOW-6` section 3 gates Tier-2/3 authorization
on a Tier-1 re-verification pass, and nothing on disk shows that pass has landed.

This SOW reports both things honestly, in the order they actually happened: the edit work is real
and verified; the authorization question underneath it is unresolved, same as the sibling chain.

## 1 — WHAT WAS EDITED, PER LESSON, AND WHY

**Lesson 00** (`00-your-agent-passes-in-text-and-fails-on-a-real-call.md`) — ALL-FAIL across all
three personas, all three converging on the same root cause: "By 2026, ASR is production-grade,
TTS is close to indistinguishable from a real voice on short prompts, and sub-second components
are table stakes" was stated as settled fact with no source, and "two measured numbers" was
referenced without saying where they're sourced. Fix: replaced both with explicit forward-pointers
— to lesson 02 (where the shipped/not-shipped table is sourced) and lesson 01 (where the two
numbers are named and cited by study). No new claim invented; the fix is honest deferral instead
of implied-but-absent sourcing, and the paragraph got shorter, not longer.

**Lesson 01** (`01-the-two-numbers-behind-every-voice-failure.md`) — `org-embedded-practitioner`
failed SOURCE-TRACEABILITY on a phantom "~200-300ms" figure that appeared nowhere else in the
lesson and silently widened the already-cited, already-sourced "~200ms" Stivers number two
paragraphs above. Fix: replaced the phantom range with an explicit back-reference to the sourced
figure ("roughly five times slower than the ~200ms gap Stivers measured above"). `cohort-buyer`'s
own WORKED-EXAMPLE-TO-THE-EDGE fail on this lesson was left as-is — the brief's own `not-this`
field states this is lesson 1 of 11, deliberately deferring worked diagnosis to later lessons,
and a rewrite that satisfied that gate would cost `skeptical-skimmer`'s own clean TIME-TO-HOOK
pass on the same lesson. Structural tradeoff, not a drafting defect; left alone.

**Lesson 03** (`03-failure-01-turn-taking-is-harder-than-you-think.md`) — two real, independent
fixes. `cohort-buyer` failed RECEIPT GATE on an unsourced superlative, "the single most common
voice-agent failure in production," stated with no study or count behind it. Fix: hedged to "one
of the most common... not the most exotic, the most ordinary" — same rhetorical work, no longer
claims an unearned #1 ranking. `skeptical-skimmer` failed JARGON-ON-FIRST-USE on "ASR" appearing
five times unglossed before any expansion. Fix: glossed at first substantive use ("ASR (automatic
speech recognition, the layer that turns the caller's audio into text)"). Neither fix costs
`org-embedded-practitioner`'s existing pass on this lesson's HEADLINE-HEDGE gate.

**Lesson 04** (`04-failure-02-tools-that-look-like-backchannels.md`) — ALL-FAIL, all three
converging on the same unsourced "~95% accuracy in production" figure for the two-tier
classifier. The brief's own `lineage` field states this is "the deck's own first-party
engineering result," but that disclosure lived only in frontmatter the site strips at build
time (`courseLessons`'s Zod schema, confirmed by the file's own audit-block comment) — a reader
never sees it. Fix: disclosed the figure's real status in the body, honestly, exactly matching
the brief's own lineage claim: "this course's own first-party result: built and run against the
reference stack this course uses throughout, not a published benchmark or a third-party study."
No citation invented; the true status was already known and simply wasn't visible to a reader.

**Lesson 06** (`06-failure-04-the-agent-says-goodbye-too-soon.md`) — same pattern as lesson 04,
for the "~20% of the time" premature-goodbye failure rate. Fix: identical honest first-party
disclosure, additionally pointing to the already-described, already-runnable `make script-04`
demo as the reproducible source a skeptical colleague could actually check.

**Lesson 08** (`08-failure-06-the-handoff-that-loses-everything.md`) — `skeptical-skimmer` failed
JARGON-ON-FIRST-USE on "SIP" appearing unglossed inside the lesson's own opening hook (a `:::steps`
block), not defined until three sections later. Fix: moved the gloss to true first use inside the
hook itself, and trimmed the now-redundant full expansion in the later section (kept the
sentence, dropped the repeated parenthetical). Pure sequencing fix — the technical content is
byte-identical, only word order changed — so it costs `cohort-buyer` and `org-embedded-practitioner`
nothing.

## 2 — ADVERSARIAL SELF-REVIEW: ONE SELF-CAUGHT REGRESSION

Lesson 03's first fix, in its initial form, used an em dash in prose ("...in production —
not the most exotic..."), which content-lint flagged as a new hard-max violation (score dropped
90 -> resolved to 91 after fixing) not present in the pre-edit baseline. Caught by re-running
`node scripts/lint-content.mjs` immediately after every edit rather than only at the end, and
fixed by removing the dash in favor of a comma, restoring the lesson to (and one point above) its
original 91/100 baseline. Recorded here rather than silently corrected, per the stranger-test
discipline (`RULING-211`): a caught-and-fixed defect in this stream's own work is not a defect
that gets to disappear from the record just because it never shipped.

## 3 — FIVE LESSONS LEFT AS-IS, WITH REASONING

Lessons 02, 05, 07, 09, and 10 were each read in full, and each SPLIT verdict was checked against
the actual lesson text rather than trusted from the brief summary alone. In all five cases,
`org-embedded-practitioner` passes cleanly on HEADLINE-HEDGE CONSISTENCY (no confident heading is
contradicted or walked back later in the same lesson), and the `cohort-buyer`/`skeptical-skimmer`
split is the brief's own named structural tension: density and cross-lesson vocabulary that reads
as a receipt of rigor to an already-committed, buyer-type reader reads as friction to a cold,
time-scarce reader, and vice versa for brevity. This stream found no edit that resolves one side
of that tradeoff without costing the other on the exact same paragraph — which is different from
the SOURCE-TRACEABILITY, HEADLINE-HEDGE, and NARRATIVE-DEVICE fails fixed above, where the fix
was honest disclosure or sequencing that cost no persona anything. Editing any of these five
lessons to favor one persona over another is exactly the kind of judgment call this stream is not
positioned to make unilaterally — SOW-6 section 4 reserves that call for a Master-drafted,
operator-approved per-course brief, not a stream's own read of a SPLIT verdict.

## 4 — THE AUTHORIZATION GATE GAP (found after the edits below, not before)

`SOW-6` section 3, read in full this session: *"Operator selected: Tier 1 first... Only after
Tier 1's fix pattern is proven safe by that re-test does Master bring a proposal for Tier 2 and
Tier 3 sequencing."* Section 4: *"This ownership model is gated on Tier 1 re-verification landing
first; it is not itself authorization to begin drafting any Tier 2 brief now."*

`sow-lint --inbox content-persona-review`, run this session from `org/` (the corpus root), shows
nine other truly-open items in this exact chain, all filed today, all `ESCALATION` lifecycle,
all asking a version of the same question on their own assigned courses: `SOW-7`, `SOW-8`,
`SOW-22` (twice), `SOW-24`, `SOW-25`, `SOW-26`, `SOW-27`, `SOW-28`, `SOW-29`. `SOW-21` (the most
recent Tier-1 closeout in this chain before this filing, read in full) records Tier-1 **merges**
as complete but records no blind three-persona **re-verification** pass against those 29
Tier-1-fixed lessons — which is what section 3 actually requires before Tier-2/3 opens.

Per this stream's own boot instruction — *the tool reads disk, a spawn message that disagrees
with it is wrong* — this stream's own spawn message's claim that Tier-2/3 is authorized
corpus-wide, "now that Tier-1 shipped clean," does not hold up against the document it names as
its own authority. This is not a fresh disagreement this stream is raising alone; it is the same
finding nine sibling streams already independently reached on nine other courses, now reached a
tenth time on `voice-agents-not-chatbots`.

## 5 — THE FORK

**Option A.** Master/operator rules the spawn message's corpus-wide Tier-2/3 go-ahead stands as
sufficient, notwithstanding `SOW-6` section 3's re-verification gate — a relay-gap shape this
corpus has precedent for (`RULING-042`, `RULING-046`). If so, this stream's commit `2a33466` is
reviewed and merged on its own editorial merits (already lint-clean and render-check-clean, per
the ledger above), no re-work needed.

**Option B.** Master/operator rules `SOW-6`'s gate holds as written. If so, commit `2a33466`
stays on this worktree's own branch, unmerged and unpushed, until the Tier-1 re-verification pass
lands and a per-course Tier-2 ownership brief for `voice-agents-not-chatbots` is drafted and
approved, at which point Master decides whether these specific edits still apply as-is.

This stream cannot choose between A and B from disk alone — same reasoning nine sibling streams
already gave for the same fork on their own courses. **One ruling on this fork should resolve all
ten open items in this chain at once** (`SOW-7`, `SOW-8`, `SOW-22` x2, `SOW-24` through `SOW-29`,
and this `SOW-30`) — they share exactly one root cause, not ten independent ones, and answering
it nine more times as more courses get dispatched would be the same relay gap repeating rather
than closing.

## CHANNEL AUDIT

All decisions and ruling-requests this session are filed in the SOW chain: yes. The edit work
(section 1), the self-caught regression (section 2), the reasoning behind every unedited lesson
(section 3), and the authorization gap this stream found only after finishing the edits (section
4) are all recorded above in full, not left in any transcript. Commit `2a33466` is on this
stream's own isolated worktree branch (`worktree-agent-a81ace7b566a470bb`) only — not merged, not
pushed, per this stream's own worktree-isolated spawn instructions.

**Blocks this rev:** the ruling named in section 5's fork. Next act: whichever seat can bring this
question to the operator directly (Master, per this stream's own escalation ladder — a
little-Claude stream does not rule) resolves the fork for all ten open items in this chain at
once, citing this SOW and its nine siblings to close the loop; this stream (or whichever stream
picks up this course next) then proceeds exactly as that ruling directs.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
