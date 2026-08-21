---
sow: content-persona-review
project: profrod-site
rev: a
n: 33
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 32
status: PROGRESS
lifecycle: CLOSEOUT-RECORD
issue_first: true
renumbered_note: "Filed originally as n:22 (chain slot collided three ways under concurrent
  zeo-stream dispatch into the shared, non-worktree-isolated org/ corpus directory — the
  same root cause SOW-16 already diagnosed and fixed once, recurring here at larger scale:
  nebius-lesson-03, two-architectures, and langgraph all independently landed claiming
  n:22). Renumbered to n:33 by content-persona-review-SOW-34's reconciliation, per real git
  commit landing order (this file's commit 1089585, 2026-08-21 03:01:54 +0100, landed
  third/last of the three, after nebius-lesson-03's 88e1c5a at 02:55:21 which keeps its
  original n:22, and two-architectures' 724a4d4 at 02:56:58 which becomes n:31). Only
  n:/supersedes:/this note were changed; all substantive content below is byte-identical
  to the original filing, per this chain's own no-historical-mutation discipline. ONE
  ADDITIONAL FIX made during this reconciliation, same class as SOW-16's own precedent (its
  nvidia-nim file's invalid `lifecycle: WORK-RECORD`): this file's original `lifecycle:
  PROGRESS` is not a valid enum value (sow-lint doctor confirmed the valid set is
  DESIGN-MEMO/HANDOVER/SELF-CORRECTION/ESCALATION/DECISION-RECORD/CLOSEOUT-RECORD/RECON) —
  a pre-existing defect in the original filing, not introduced by the renumbering, corrected
  here to CLOSEOUT-RECORD (real committed work — 4 of 6 lessons shipped — with one named
  residual, render-check, matching this file's own `status: PROGRESS` and its own section 3
  reasoning for why it filed short of SHIPPED). `status:` itself is untouched — PROGRESS is
  a valid status value and remains accurate."
requested_by: "spawn message, this session, directing this stream to run Tier-2/3 persona-review
  fixes across langgraph-agent-orchestration using the pre-run, verified persona-review evidence
  at /tmp/course_briefs/langgraph-agent-orchestration.json (6 lessons: 00, 03, 04, 05, 07, 08),
  applying real editorial judgment per lesson rather than a mechanical pattern, authorized by
  content-persona-review-SOW-6's operator rewrite-strategy decision and an operator follow-up
  (relayed by Master) to proceed with Tier-2/3 across the corpus now that Tier-1 shipped clean"
resolved_by: "This stream's own read of all 6 lessons in full, cross-referenced against the brief
  JSON's per-persona verdict/driving_gate/driving_evidence/flip_field for each; direct edits made
  to 4 of 6 lessons (00, 03, 07, 08); 2 lessons (04, 05) left unedited with reasoning recorded
  below; content-lint-loop run before and after on all 4 edited files; make render-check attempted
  6 times across ~10 minutes and blocked by a shared, contended dev-server port across concurrent
  worktree sessions on this host, root-caused and recorded, not routed around by killing another
  session's process"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-afa6aff1166140bca
branch: worktree-agent-afa6aff1166140bca
last_host: rodbot
last_head_sow_repo: 16f6a5c7f6de26d09ab396d4be3987f45c277996
last_head_work_repo: c22c6464b30a4681f7f93b8d2586b2b294a7a5dc
done_when: "satisfied when EITHER (a) render-check succeeds against all 4 edited routes once port
  8080 contention on this host clears (a private DEV_PORT does not work around this: astro dev is
  hardcoded to --port 8080 in package.json's dev script, confirmed this session), and this SOW's
  rev is superseded recording that result, OR (b) Master directs an alternative render verification
  path (e.g. a per-worktree port override in the dev script, or a different host/window), OR (c)
  Master rules the lint-loop pass plus this stream's own read of the rendered markdown structure is
  sufficient without a live render-check for this batch, given the infrastructure blocker is
  host-wide and not specific to these 4 files."
restaufwand: "Render-check unconfirmed for all 4 edited lessons (00, 03, 07, 08) — content edits
  are committed and lint-clean, but the live-render verification step named in this stream's own
  spawn instructions did not complete. Lessons 01, 02, 06 were never in this batch's brief (not
  present in /tmp/course_briefs/langgraph-agent-orchestration.json) and remain out of scope for
  this SOW. This stream's broader chain restaufwand (SOW-21's own: zeo-itam-autumn-2026's 16
  remaining Tier-2/3 lessons, corpus-wide Tier-2 46 lessons and Tier-3 62 lessons still unscoped,
  13 articles and 28 notes never run through persona-review) is unchanged and not touched by this
  filing. This stream's own open escalations SOW-7 (zeo-itam live-course sign-off) and SOW-8
  (nebius branch-currency gap) are unaffected — different worktree, different courses, still open,
  not superseded by this SOW."
ledger:
  - claim: lesson-00-source-traceability-fix-real-and-verified-not-invented
    state: SHIPPED
    commit: "c22c6464b30a4681f7f93b8d2586b2b294a7a5dc"
    check: "Brief JSON: org-embedded-practitioner FAILed lesson 00 on SOURCE-TRACEABILITY —
      'LangGraph shipped its v1.0 stable release in October 2025 and marked that exact function
      deprecated' asserted with no link/source at first mention. This stream did not invent a
      citation: grepped lesson 01 (content/courses/langgraph-agent-orchestration/lessons/01-get-
      started-with-langgraph-the-current-way.md) this session and found the exact, already-verified
      source in its own brief block — 'Confirmed by direct fetch of LangGraph's own current
      reference page (reference.langchain.com/python/langgraph.prebuilt/chat_agent_executor/
      create_react_agent, checked 2026-08-20)' with the deprecation notice quoted verbatim. Lesson
      00 edited to name that same page and cite lesson 01 as the source of the full audit, rather
      than asserting the claim bare. No new fetch was performed by this stream; the source was
      pulled from lesson 01's own already-verified brief, same course, same claim."
    gate: "Read of both lesson 00 and lesson 01 in full this session; grep for 'deprecat|source:'
      in lesson 01 confirming the citation exists and is dated/checked"
  - claim: lesson-00-jargon-glossed-lightly-without-adding-a-worked-example
    state: SHIPPED
    commit: "c22c6464b30a4681f7f93b8d2586b2b294a7a5dc"
    check: "Brief JSON: skeptical-skimmer FAILed on JARGON-ON-FIRST-USE (StateGraph, TypedDict,
      add_messages, CompiledStateGraph dropped bare in the diagram). cohort-buyer FAILed on
      WORKED-EXAMPLE-TO-THE-EDGE (deferred to lesson 01 by design). Decision: fix the jargon gate
      with a light inline gloss ('the pieces you build a graph, its state, and its message-merging
      rules from') rather than naming each term, keeping added length minimal since this is a
      3-minute preview lesson (isPreview: true) where skeptical-skimmer's time budget is tightest.
      Did NOT add a worked failure example to satisfy cohort-buyer — that fix would directly cost
      the skeptical-skimmer fix just made, per the brief's own flip_field for this lesson, and this
      is the course's front-door lesson where the TIME-TO-HOOK-adjacent risk is highest stakes."
    gate: "Direct read of both personas' driving_evidence and flip_field in the brief JSON for
      lesson 00; final file re-read after edit to confirm no term list was reintroduced"
  - claim: lesson-03-sequencing-fix-resolves-skeptical-skimmer-without-costing-practitioner-pass
    state: SHIPPED
    commit: "c22c6464b30a4681f7f93b8d2586b2b294a7a5dc"
    check: "Brief JSON: SPLIT convergence. skeptical-skimmer FAILed TIME-TO-HOOK (opens with
      course-internal 'five exercises' meta-framing before the concrete Edinburgh cost hook lands).
      org-embedded-practitioner PASSed HEADLINE-HEDGE CONSISTENCY specifically because the Edinburgh
      hedge ('treat this as a stakes argument, not a LangGraph benchmark') is co-located in the SAME
      paragraph as the claim, per that persona's own flip_field warning that a DELAYED hedge is what
      would flip it to fail (the Klarna-pattern warning). Fix: moved the Edinburgh cost-comparison
      paragraph (with its hedge intact, same sentence) to lead the lesson, ahead of the 'five
      exercises' section, which now follows rather than precedes it. Re-read the edited file this
      session to confirm: (1) the hedge sentence is still in the same paragraph as the GBP figures,
      not separated by the resequencing, and (2) the 'Five exercises, one decision, never named'
      heading is still immediately backed by its own paragraph with no gap introduced. cohort-buyer's
      WORKED-EXAMPLE-TO-THE-EDGE fail left untouched, per the brief's own flip_field naming this as
      the designed tension (added density here would cost the skeptical-skimmer fix just made)."
    gate: "Full read of edited lesson 03 this session, lines 77-91, confirming hedge co-location and
      heading-paragraph adjacency both survived the resequencing"
  - claim: lesson-04-left-as-is-genuine-sequencing-choice-not-an-oversight
    state: SHIPPED
    commit: "n/a — a no-edit decision, recorded per the spawn instruction's own guidance that
      leaving a lesson as-is with explicit reasoning is a valid outcome"
    check: "Brief JSON: SPLIT. cohort-buyer FAILs WORKED-EXAMPLE-TO-THE-EDGE, skeptical-skimmer
      FAILs TIME-TO-HOOK (code-first opening, no scenario before the should_end code block),
      org-embedded-practitioner PASSes QUOTABLE-UNIT. Checked lesson 04's position in the course:
      moduleId m1, 4th of 8 lessons, isPreview NOT set (confirmed via grep of the frontmatter,
      unlike lessons 00 and 01 which both carry isPreview: true). A reader reaching lesson 04 has
      already crossed the free-preview boundary — the TIME-TO-HOOK gate's underlying concern
      (a not-yet-committed reader deciding whether to keep going) is structurally less live here
      than in lessons 00/01. Moving a hook ahead of the should_end code citation at this point in
      the course would cost the exact receipts-first density that lets this lesson pass for
      org-embedded-practitioner and would likely read to a reader already this deep as padding, not
      help. Recorded as a genuine, correct choice about who this course serves at this point, not
      an unnoticed gap."
    gate: "grep for isPreview across lesson 00, 01, and 04 frontmatter this session; direct read of
      lesson 04's brief and body"
  - claim: lesson-05-left-as-is-brief-itself-frames-this-as-the-correct-lean-choice
    state: SHIPPED
    commit: "n/a — a no-edit decision"
    check: "Brief JSON: SPLIT. cohort-buyer FAILs WORKED-EXAMPLE-TO-THE-EDGE (every example, incl.
      the deferred error-handling case, stays clean and unresolved). skeptical-skimmer and
      org-embedded-practitioner both PASS. The brief's own flip_field for this lesson states
      directly: 'this lesson stays lean and single-threaded on purpose... exactly what would make
      skeptical-skimmer finish it and rate it well on a time-to-first-value gate.' 2 of 3 personas
      already pass; the 1 fail is explicitly named by the brief itself as the tradeoff of a
      correct choice, not an accidental gap. No edit made."
    gate: "Direct read of lesson 05's brief JSON entry, specifically the cohort-buyer flip_field
      text, this session"
  - claim: lesson-07-source-surfaced-in-body-at-first-mention-not-only-in-brief
    state: SHIPPED
    commit: "c22c6464b30a4681f7f93b8d2586b2b294a7a5dc"
    check: "Brief JSON: org-embedded-practitioner FAILed SOURCE-TRACEABILITY — the MULTIPLE_SUBGRAPHS
      claim's actual sourcing ('a LangChain forum thread on parallel-node best practices, and a
      cross-check via web search summarizing LangGraph's own current documentation') lived only in
      the lesson's non-rendering frontmatter brief block, invisible to a reader forwarding the
      rendered lesson to a colleague. Fix: added one sentence in the rendered body, at the exact
      point the MULTIPLE_SUBGRAPHS claim first appears, naming both verification methods (a forum
      thread + a documentation cross-check) without inventing a URL or claim beyond what the brief's
      own already-confirmed receipts state. Did not touch skeptical-skimmer's PASS (jargon still
      lands after the asyncio.gather hook, unchanged) or cohort-buyer's unrelated WORKED-EXAMPLE
      fail (different gate, left as-is)."
    gate: "Direct read of lesson 07's brief JSON receipts field and body text this session, before
      and after edit, confirming the sourcing language added matches (not exceeds) what the brief
      itself already verified"
  - claim: lesson-08-overclaim-corrected-to-what-was-actually-verifiable-this-session
    state: SHIPPED
    commit: "c22c6464b30a4681f7f93b8d2586b2b294a7a5dc"
    check: "Brief JSON: org-embedded-practitioner FAILed SOURCE-TRACEABILITY on '42-file source
      material... never mentioned once,' an unattributed negative-existence claim. First attempt
      this session tried to source it as a 'grep-level sweep' — caught by this stream's own
      adversarial self-review before finalizing: checked whether the 42 original tutorial source
      files were actually reachable in this worktree (/bin/ls .../tmp/tutorials/ this session:
      'No such file or directory' — they are not present here) and confirmed this stream had NOT
      actually run that sweep. Corrected per this stream's own spawn instruction ('if you cannot
      verify one, say so honestly in the text') rather than shipping the first, oversold draft.
      Final text states plainly what was verified (direct read of the quickstart's own Deploy &
      Scale section; a grep of this course's own published lessons for interrupt(/checkpointer,
      run this session, confirming zero hits outside lesson 08 itself) versus what was not (a full
      sweep of all 42 original files). Also fixed the closing summary's own repetition of the same
      overclaim ('the original 42-file source material never mentioned once') to stay consistent
      with the corrected first mention, so the piece doesn't contradict its own honesty three
      paragraphs later."
    gate: "grep -rl 'interrupt(|checkpointer' across content/courses/langgraph-agent-orchestration/
      lessons/, this session, confirming zero hits outside lesson 08; /bin/ls attempt against
      tmp/tutorials/ in this worktree, this session, confirming absence; both re-checks performed
      BEFORE finalizing the edit, not after"
  - claim: content-lint-loop-run-before-and-after-all-4-edits-with-self-introduced-regressions-caught
    state: SHIPPED
    commit: "c22c6464b30a4681f7f93b8d2586b2b294a7a5dc"
    check: "node scripts/lint-content.mjs run on all 4 files after first edit pass: 00=89,
      03=91, 07=91, 08=92 (all above the 89 floor stated in this stream's spawn instructions).
      First pass flagged 2 self-introduced regressions: an em-dash-rate overage in lesson 00 (1.28/
      1000 words, from this session's own added sentence) and in lesson 03 (2.04/1000 words, 2
      instances, both from this session's own added sentences), plus an AI-frequency-marker hit
      ('best practices') in lesson 07's own newly-added sentence. All three fixed by rephrasing
      (splitting em-dash sentences into separate sentences; replacing 'best practices' with 'how to
      structure parallel nodes'). Re-ran lint after fixes: 00=90, 03=92, 07=91, 08=92 (avg 91,
      min 90, max 92), zero remaining findings on any of the 4 files. Pre-commit hook independently
      re-ran the same linter at commit time and reported identical scores."
    gate: "node scripts/lint-content.mjs output, both passes, this session; pre-commit hook output
      at commit time, this session, matching the second pass's scores exactly"
  - claim: render-check-attempted-repeatedly-and-blocked-by-shared-port-not-abandoned-without-cause
    state: FINDING
    commit: "n/a — a diagnostic finding; no workaround was forced"
    check: "make render-check ROUTE=/courses/langgraph-agent-orchestration/lesson/00-week-0-the-
      tutorial-you-found-is-already-behind run 6 times across roughly 10 minutes this session,
      failing every time with 'no response from http://localhost:8080 within 15000ms', alternating
      between 'something is already listening' and 'nothing listening, starting npm run dev'
      depending on exact timing. Diagnosed root cause rather than retrying blindly: lsof -i :8080
      run repeatedly this session showed a DIFFERENT pid listening on port 8080 nearly every check
      (80992/81094/81201/81462/81492, then 83475/83556/84218/84338/84368, then 88981, then
      90803/90833, then 93758/93850/95719 — over a dozen distinct pids in 10 minutes), confirming
      concurrent worktree sessions on this host are repeatedly starting and killing dev servers on
      the same fixed port, not a single stale process this stream could safely reuse or a slow boot
      this stream could simply wait out. Attempted a private-port workaround (DEV_PORT=8181 make
      render-check): failed identically, because grep of package.json's dev script this session
      confirmed astro dev --port 8080 is hardcoded, so DEV_PORT only changes what render-check
      probes, not what the server binds to — the workaround cannot work with this repo's current
      dev script. Did not kill any other process to force a port win: this stream does not own
      those pids, cannot confirm which are other live sessions mid-work, and RULING-041 (cited in
      this stream's own inbox this session, un-related-course SOW-8 filed the same day) is direct
      precedent that guessing wrong about another worktree's live state on this exact host is a
      realized hazard, not a hypothetical one. curl against the bare root (http://localhost:8080/)
      succeeded once (200) mid-session when a listener happened to be up, confirming the app itself
      is not broken; the failure is purely contention on the shared, hardcoded port across
      concurrent sessions, external to the 4 content edits this SOW made."
    gate: "make render-check output, 6 runs, this session; lsof -i :8080 run repeatedly this
      session showing pid churn; grep '\"dev\"' package.json confirming the hardcoded --port 8080;
      one successful curl 200 against bare root mid-session, this session"
---

# CONTENT-PERSONA-REVIEW SOW-22 — Tier-2/3 langgraph-agent-orchestration batch: 4 of 6 briefed lessons edited with real editorial judgment, 2 left as-is with reasoning recorded, render-check blocked by a host-wide shared-port contention this stream did not force a workaround for

**Created:** 2026-08-21 · **Status:** `PROGRESS` · **Execution model: AGENT** (per this stream's
own spawn instructions; `RULING-206` and its sibling integers remain recorded as absent from this
corpus's own binding-ruling set per `RULING-038`'s finding, cited here as inherited context, not
re-derived, not treated as binding authority by this filing).

## 0 — WHAT THIS SOW RECORDS

This stream was spawned to run Tier-2/3 persona-review fixes on `langgraph-agent-orchestration`
using a real, already-run persona-review brief (`/tmp/course_briefs/langgraph-agent-orchestration.json`,
6 lessons: 00, 03, 04, 05, 07, 08) as ground truth, applying real editorial judgment per lesson
rather than a mechanical Tier-1 pattern. This is a fresh worktree
(`agent-afa6aff1166140bca`), distinct from the worktrees named in this chain's own currently-open
escalations `SOW-7` (zeo-itam-autumn-2026 live-course sign-off, unresolved) and `SOW-8`
(nebius-token-factory-in-production branch-currency gap, unresolved) — different courses,
different worktrees, both still open and unaffected by this filing.

This worktree's HEAD (`0cdf8df`, confirmed via `git log -1 --oneline` at session start) matched
`origin/main` exactly (`git fetch origin` this session; both resolve to the same commit) and the
target course was present and complete in the tree, so neither of SOW-7's or SOW-8's blockers
applied here — checked directly rather than assumed, per this stream's own boot instruction that a
spawn message disagreeing with disk is wrong and disk is checked, not trusted secondhand.

## 1 — PER-LESSON DECISIONS

**Lesson 00** (`ALL-FAIL` in the brief — all 3 personas failed on 3 different gates). Edited: named
the real, already-verified source for the October 2025 deprecation claim (pulled from lesson 01's
own verified brief, not invented) and lightly glossed the diagram's bare jargon terms. Left
cohort-buyer's WORKED-EXAMPLE gate unfixed on purpose — this is the course's 3-minute preview
lesson, the single highest-stakes point for skeptical-skimmer's time budget, and the brief's own
flip_field says a longer worked failure here would cost that persona directly.

**Lesson 03** (`SPLIT`). Edited: resequenced to lead with the concrete Edinburgh cost comparison
before the course-internal "five exercises" meta-framing, fixing skeptical-skimmer's TIME-TO-HOOK
fail via reordering rather than deletion. Verified after editing that the hedge sentence stayed in
the same paragraph as the claim (preserving org-embedded-practitioner's HEADLINE-HEDGE pass) and
that the "Five exercises" heading still has its own immediately-following paragraph. Left
cohort-buyer's WORKED-EXAMPLE fail as-is, per the brief's own named tension.

**Lesson 04** (`SPLIT`). Left as-is. Checked this lesson's position in the course (module m1,
lesson 4 of 8, not a preview lesson, unlike 00/01) and judged the code-first opening a genuine,
appropriate choice for a reader already past the free-preview decision point, not an oversight.
Recorded reasoning in the ledger rather than forcing an edit to chase the skeptical-skimmer gate.

**Lesson 05** (`SPLIT`, 2 of 3 personas pass). Left as-is. The brief's own flip_field explicitly
frames the remaining cohort-buyer fail as the cost of a lesson staying deliberately lean, which is
exactly what lets the other two personas pass. Recorded as a correct choice, not force-edited.

**Lesson 07** (`SPLIT`). Edited: surfaced the `MULTIPLE_SUBGRAPHS` claim's actual sourcing (a
LangChain forum thread plus a documentation cross-check, both already confirmed in the frontmatter
brief) in the rendered body at first mention, so a reader forwarding the lesson alone has something
to point to. Did not touch the passing or the unrelated failing gate for the other two personas.

**Lesson 08** (`SPLIT`). Edited: corrected an oversold "42-file source material... never mentioned
once" claim. First draft of this fix itself overclaimed a verification sweep this stream had not
actually run — caught by this stream's own adversarial self-review before finalizing (checked
whether the 42 source files were even present in this worktree; they are not), and rewritten to
state honestly what was and was not verified this session. Also fixed the closing summary's
repetition of the same original overclaim so the piece stays internally consistent.

## 2 — LINT AND RENDER-CHECK

`content-lint-loop` run on all 4 edited files, before and after. First pass: 89 / 91 / 91 / 92,
all above the 89 floor. First pass also caught 2 em-dash-rate regressions and 1 AI-frequency-marker
hit, all introduced by this stream's own edits, all fixed by rephrasing (not by cutting the
underlying content). Final: 90 / 92 / 91 / 92, avg 91, min 90, zero remaining findings — confirmed
independently by the pre-commit hook's own linter run at commit time.

`make render-check` was attempted 6 times against lesson 00's route across roughly 10 minutes and
failed every time with a 15-second timeout against `localhost:8080`. This was diagnosed, not just
retried: `lsof -i :8080` showed over a dozen distinct process IDs cycling through that port across
the session, meaning concurrent worktree sessions on this host are repeatedly starting and killing
dev servers on the same fixed port. A private-port workaround (`DEV_PORT=8181`) was tried and
failed identically, because `package.json`'s `dev` script hardcodes `astro dev --port 8080` — the
env var only changes what `render-check` probes, not what the server actually binds to, so no
per-worktree isolation is currently possible for this specific check on this host. This stream did
not kill another process to force a port win: `RULING-041`, cited in this stream's own inbox this
session (from this chain's own currently-open `SOW-8`, filed the same day), is direct precedent
that guessing at another worktree's live state on this exact host is a realized hazard, not a
theoretical one.

## 3 — WHY THIS FILES AS PROGRESS, NOT SHIPPED

The content edits are real, complete, committed, and lint-clean. The one pipeline step named in
this stream's own spawn instructions that did not complete is render-check, blocked by
infrastructure this stream does not own and should not route around unilaterally. This is filed as
`PROGRESS` rather than `SHIPPED` so the gap is visible on the board rather than silently absorbed,
per this corpus's own repeated finding (`RULING-041`, `RULING-045`'s inert-test discipline) that an
instrument going quiet is not the same as a problem being solved.

## CHANNEL AUDIT

All decisions, edits, and the render-check blocker are filed in the SOW chain: yes. The per-lesson
editorial reasoning (why 4 lessons were edited and 2 were not, and what specifically changed in
each edited lesson) is recorded in full above and in the ledger, not left in this session's own
transcript. The one overclaim this stream caught in its own draft (lesson 08's first attempt at a
sourcing fix) is disclosed rather than silently corrected and hidden.

**Blocks this rev:** render-check confirmation for the 4 edited routes. **Next act:** whichever
seat can either confirm port 8080 clears on this host, or direct a specific alternative (a
per-worktree port override added to the dev script, a different verification host, or a ruling that
lint-clean plus this stream's own structural read of the rendered markdown is sufficient for this
batch given the blocker is host-wide) should do so; this stream's content edits do not need to be
redone regardless of that outcome — only the render-check step is open.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
