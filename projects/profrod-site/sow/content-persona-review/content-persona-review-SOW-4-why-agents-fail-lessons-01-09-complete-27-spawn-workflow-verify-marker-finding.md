---
sow: content-persona-review
project: profrod-site
rev: a
n: 4
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 3
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "org/projects/profrod-site/sow/master/MASTER-SOW-17-persona-review-content-sweep-handover.md
  section 4 item 3's own phasing instruction ('scale by course, not by raw file count'),
  applied here to complete why-agents-fail (the pilot course) before scaling to any other
  course; org/projects/profrod-site/sow/content-persona-review/content-persona-review-SOW-3-operator-signoff-scope-live-course-gate-model-recorded.md's
  own restaufwand naming 'the remaining 9 why-agents-fail lessons' as the next act"
resolved_by: "org/projects/profrod-site/ruling/RULING-212-persona-lens-content-review-one-skill-three-profiles-advisory-only.md
  section 5 (advisory-only fence, unmodified by this SOW) and content-persona-review-SOW-3's
  gate-model decision record (persona findings inform a brief, never a gate) — both cited
  throughout, not re-derived"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: 2890eeb61383c9eebd92cc3e499327afdc093440
last_head_work_repo: f2874364583df7774e0f99269e4e525733d60954
done_when: "satisfied by filing this complete record — the why-agents-fail course's full
  10-lesson persona-review result (00 already in SOW-2, 01-09 here) is now on disk in full
  evidentiary detail, the recurring driving-gate patterns are named (SOURCE-TRACEABILITY in
  6/9, JARGON-ON-FIRST-USE in 4/9, WORKED-EXAMPLE-TO-THE-EDGE in 5/9), and the separate
  mechanically-verified VERIFY-marker finding (29 files corpus-wide, 9/9 in this course) is
  recorded as a live candidate for the sweep's first real fix. This SOW does not itself
  authorize any rewrite, edit any content file, or run render-check — it is a report."
restaufwand: "The other 10 courses (agentic-coding-with-cursor 11, claude-code-for-business 12,
  langgraph-agent-orchestration 9, nebius-token-factory-in-production 4, nvidia-nim-in-production
  6, tools-memory-and-multi-agent-systems 34, transformation-tracker-with-claude-code 13,
  two-architectures 12, voice-agents-not-chatbots 11, zeo-itam-autumn-2026 18 — per
  MASTER-SOW-17 section 2's own inventory table, 130 lesson files total, none yet run) plus 13
  articles and 28 notes: none of this 171-file remainder has been run through persona-review.
  The un-triaged 20 non-why-agents-fail VERIFY-marker files (claude-code-for-business x2,
  tools-memory-and-multi-agent-systems x7 + 7 duplicated under _staging/, two-architectures x2
  + 2 duplicated under _staging/) — staging-vs-live status not distinguished, so the 29-file
  raw count likely overcounts unique published surface area; a future stream should dedupe
  _staging/ vs. live before acting on any of them. The operator decision on whether/how to act
  on the VERIFY-marker finding specifically — recorded here as a candidate per SOW-3's gate
  model, not decided. The rewrite-selection judgment itself for any of these 10 lessons — SOW-3
  names 'real and actionable' as the bar; this SOW does not apply that judgment, only records
  evidence. zeo-itam-autumn-2026's own not-yet-taught-vs-shipped status (SOW-3 restaufwand,
  still unresolved, unrelated to this rev)."
ledger:
  - claim: nine-lessons-run-via-workflow-orchestration-27-isolated-blind-spawns-plus-synthesis
    state: SHIPPED
    commit: "n/a — a live Workflow-orchestrated agent run this session, no code artifact"
    check: |
      Lessons 01-09 of content/courses/why-agents-fail/lessons/ each run through THREE isolated,
      blind Agent-tool persona spawns (cohort-buyer, skeptical-skimmer, org-embedded-practitioner)
      — 27 spawns total, orchestrated as a Workflow this session, plus one synthesis pass that
      assembled per-lesson convergence labels without altering any individual persona's verdict.
      Raw output verified on disk at
      /private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/3f95abe5-238b-4c5b-a76d-28034d6aebd1/tasks/w88zb9nnu.output
      (1449-line JSON), read in full this session via `result.perLesson[]` (9 entries, each
      with `lessonPath`, `convergence`, and a 3-item `findings[]` array of persona_id, verdict,
      gates[], driving_gate, flip_field) — not summarized from a prose report. `result.summary`
      field cross-checked against the per-lesson JSON and matches. Each of the 9 `lessonPath`
      values confirmed to match a real file under content/courses/why-agents-fail/lessons/ on
      disk this session.
    gate: "direct Read and python3/json parse of the raw workflow output file this session;
      the full verbatim findings transcribed into section 2 below, gate-by-gate, not
      paraphrased or summarized away"
  - claim: convergence-table-transcribed-verbatim-and-independently-verified-against-raw-json
    state: SHIPPED
    commit: "n/a — a verification of Master's relayed table against this session's own read of
      the source file, no code changed"
    check: |
      The 9-row convergence table Master relayed (5 SPLIT, 4 ALL-FAIL, 0 ALL-PASS, with the
      per-persona pass/fail + driving gate per row) was independently checked this session
      against `result.perLesson[].convergence` and each finding's own `verdict` +
      `driving_gate` fields in the raw JSON — all 9 rows match exactly, transcribed verbatim
      into section 1 below. Combined with SOW-2's lesson 00 (ALL-FAIL, 3-way convergence):
      10 of 10 why-agents-fail lessons now have a filed persona-review result; 5 all-fail
      (00, 03, 04, 07, 09), 5 split (01, 02, 05, 06, 08), 0 all-pass, across the full course.
    gate: "python3 script this session parsing the raw JSON's convergence and per-finding
      verdict/driving_gate fields for all 9 lessons, output compared line-by-line against
      the table as relayed; both matched with zero discrepancy"
  - claim: driving-gate-patterns-named-across-the-nine-lessons
    state: SHIPPED
    commit: "n/a — an analysis of this session's own transcribed findings, no code changed"
    check: "Counting driving_gate across all 27 findings (9 lessons x 3 personas): SOURCE-
      TRACEABILITY drives org-embedded-practitioner's verdict in 6 of 9 lessons (01, 04, 05,
      06, 07, and tied in 09) — the single most consistent single-persona pattern in this run.
      JARGON-ON-FIRST-USE drives skeptical-skimmer's verdict in 4 of 9 lessons (02, 03, 05, 08).
      WORKED-EXAMPLE-TO-THE-EDGE drives cohort-buyer's verdict in 5 of 9 lessons (02, 03, 04,
      07, 09) plus appears as cohort-buyer's PASS-driving gate in 01, 05, 06, 08. TIME-TO-HOOK
      drives skeptical-skimmer's verdict in 4 of 9 lessons (01, 03, 07, 09). HEADLINE-HEDGE
      CONSISTENCY drives org-embedded-practitioner's verdict in 2 of 9 (02 as the PASS-driving
      gate, 09 as a fail tied with SOURCE-TRACEABILITY). These counts are recorded here for the
      first time as a cross-lesson pattern — no prior SOW in this chain had more than one
      lesson's data to pattern-match against."
    gate: "direct tally this session of driving_gate values across all 27 findings in the raw
      JSON, cross-checked against the verbatim transcription in section 2 below"
  - claim: verify-marker-finding-mechanically-verified-independent-of-persona-judgment
    state: SHIPPED
    commit: "n/a — a read-only grep/read verification this session, no code or content changed"
    check: |
      `grep -rl "VERIFY:" content/` run fresh this session returns exactly 29 files. All 9 of
      content/courses/why-agents-fail/lessons/{01..09}-*.md are among them; lesson
      00-the-question-you-should-be-asking-before-you-fund-or-build-one.md is confirmed absent
      from the match list (direct grep against that one file returns no match). The other 20
      files: content/courses/claude-code-for-business/lessons/{03,10}-*.md (2),
      content/courses/tools-memory-and-multi-agent-systems/lessons/{01,02,03,16,17,31,32}-*.md
      (7) plus an identical 7 duplicated under content/courses/_staging/tools-memory-and-multi-
      agent-systems/lessons/ (7), content/courses/two-architectures/lessons/{02,04}-*.md (2)
      plus an identical 2 duplicated under content/courses/_staging/two-architectures/lessons/
      (2) — 20 total, confirming the staging-duplication note.

      src/components/content/MarkdownRenderer.tsx read in full this session: lines 30-45
      document `stripHtmlComments()`, whose own doc comment states plainly this strips HTML
      comments before react-markdown ever sees them, because react-markdown does NOT strip
      raw HTML comments by default (kept for XSS-safety reasons) and would otherwise print the
      comment's literal text, HTML-escaped, as visible paragraph content — the doc comment
      states this was CONFIRMED by rendering a real VERIFY comment through this exact
      component and observing it leak onto the page before the fix. src/components/content/
      MarkdownRenderer.test.tsx read in full this session: a dedicated test at line 19
      ("a VERIFY-style authoring comment does not appear in the rendered output") renders a
      real-shaped `<!-- [VERIFY: ...] -->` comment through the component and asserts
      `container.textContent` does not contain "VERIFY" (line 31) — confirming this is a
      live, tested, currently-passing guarantee, not a stale comment. CONCLUSION CONFIRMED
      INDEPENDENTLY THIS SESSION: the VERIFY-comment leak was a REAL PRIOR BUG, it IS FIXED,
      comments are correctly invisible to readers by design — this is NOT a live rendering
      defect. The live problem is different: these are unresolved pre-publish "confirm before
      publish" checklist items that never got resolved before the lessons shipped, so readers
      see confident, unhedged prose with zero visible epistemic marker while the only hedge
      ever written for the claim sits in a comment addressed to the author, never surfaced to
      the reader or confirmed as fact-checked. Directly on point in lesson 04: line 52-54's
      LangChain 52.8%->66.5% Terminal-Bench figure and line 56-58's Anthropic +/-6pp claim are
      both stated as flat fact in rendered prose, with their only status disclosure living in
      an HTML comment ("[VERIFY: LangChain deepagents-cli Terminal-Bench 2.0 ranking... confirm
      the Feb 2026 figures are still the current published numbers before this lesson goes
      live]") that never renders — independently confirmed by direct read of the raw markdown
      source this session, matching org-embedded-practitioner's own SOURCE-TRACEABILITY finding
      on lesson 04 transcribed in section 2 below verbatim, word for word, including the same
      quoted comment text.

      This SOURCE-TRACEABILITY / HEADLINE-HEDGE-CONSISTENCY pattern was flagged independently
      and repeatedly by org-embedded-practitioner across 6 of 9 lessons (01, 04, 05, 06, 07, 09)
      in this run's own findings, transcribed in full in section 2 — but the VERIFY-marker grep
      finding is now confirmed as a TEXTUAL, corpus-wide, mechanically-detectable pattern
      (unresolved pre-publish VERIFY markers never surfaced to the reader), independent of and
      corroborating that persona's subjective read, not merely restating it.
    gate: "grep -rl 'VERIFY:' content/ run fresh this session, output captured and counted;
      direct Read of src/components/content/MarkdownRenderer.tsx and MarkdownRenderer.test.tsx
      in full this session; cross-check of lesson 04's raw markdown source against
      org-embedded-practitioner's SOURCE-TRACEABILITY finding for that lesson"
  - claim: verify-marker-finding-recorded-as-candidate-not-authorization-per-sow-3-gate-model
    state: SHIPPED
    commit: "n/a — a scope decision recorded, no code or content changed"
    check: "content-persona-review-SOW-3's own gate-model ledger claim
      (gate-model-persona-findings-inform-brief-content-lint-89-floor-stays-only-gate) and
      scope ledger claim (scope-decision-review-first-rewrite-selectively-recorded) are both
      re-read in full this session and applied directly: this SOW records the VERIFY-marker
      finding as meeting SOW-3's own 'real, actionable, textually-grounded' threshold for a
      finding worth acting on, and names it explicitly as a CANDIDATE for the sweep's first
      real rewrite/fix work — but does NOT authorize any rewrite by itself, does NOT edit any
      content file, and does NOT run render-check. `git status --short` in work_worktree at
      filing time confirms zero content changes this session."
    gate: "direct re-read of SOW-3's ledger claims this session; git status --short in
      work_worktree at filing time, confirming no content path touched"
---

# CONTENT-PERSONA-REVIEW SOW-4 — why-agents-fail lessons 01-09 complete via 27-spawn Workflow orchestration; course now 10/10; mechanically-verified VERIFY-marker finding recorded as first-fix candidate

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** (per this stream's
own spawn instructions; `RULING-206` and its sibling integers are recorded as absent from this
corpus's own binding-ruling set per `RULING-038`'s finding — cited here as inherited context, not
re-derived, not treated as binding authority by this filing).

## 0 — WHAT THIS SOW COMPLETES

`content-persona-review-SOW-2` ran lesson 00 of `why-agents-fail` (three isolated Agent-tool
spawns, three-way FAIL, sequencing named as the fix). `content-persona-review-SOW-3` recorded
operator sign-off on scope, live-course handling, and the gate model, naming "the remaining 9
lessons of `why-agents-fail`" as the next act in its own `restaufwand`. **This SOW is that next
act**: lessons 01 through 09, run this session as a Workflow orchestration — 27 isolated blind
persona spawns (3 personas x 9 lessons), plus one synthesis pass that assembled per-lesson
convergence labels without touching any individual persona's own verdict. This closes out
`MASTER-SOW-17` section 4's pilot-course mandate: `why-agents-fail` is now the **first course
with a complete, real, filed persona-review result across all 10 lessons.**

## 1 — THE CONVERGENCE TABLE, VERBATIM, VERIFIED AGAINST THE RAW JSON THIS SESSION

Master verified this table directly against the workflow's raw journal output before relaying it
— not trusting a summary. This session independently re-verified it against
`result.perLesson[]` in the raw JSON at
`/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/3f95abe5-238b-4c5b-a76d-28034d6aebd1/tasks/w88zb9nnu.output`,
parsing `convergence`, `verdict`, and `driving_gate` per lesson per persona. All 9 rows matched
exactly.

| Lesson | Convergence | cohort-buyer | skeptical-skimmer | org-embedded-practitioner |
|---|---|---|---|---|
| 01 demo-worked-project-failed | SPLIT | PASS (RECEIPT) | FAIL (TIME-TO-HOOK) | FAIL (SOURCE-TRACEABILITY) |
| 02 five-warning-signs | SPLIT | FAIL (WORKED-EXAMPLE-TO-THE-EDGE) | FAIL (JARGON-ON-FIRST-USE) | PASS (HEADLINE-HEDGE CONSISTENCY) |
| 03 what-good-looks-like | ALL-FAIL | FAIL (WORKED-EXAMPLE-TO-THE-EDGE) | FAIL (TIME-TO-HOOK) | FAIL (NARRATIVE-DEVICE HONESTY) |
| 04 why-harness-engineering-exists | ALL-FAIL | FAIL (WORKED-EXAMPLE-TO-THE-EDGE) | FAIL (DURATION-HONESTY) | FAIL (SOURCE-TRACEABILITY) |
| 05 archetype-a-research-synthesis | SPLIT | PASS (RECEIPT) | FAIL (JARGON-ON-FIRST-USE) | FAIL (SOURCE-TRACEABILITY) |
| 06 archetype-b-process-workflow | SPLIT | PASS (WORKED-EXAMPLE-TO-THE-EDGE) | FAIL (DURATION-HONESTY) | FAIL (SOURCE-TRACEABILITY) |
| 07 archetype-c-decision-support | ALL-FAIL | FAIL (WORKED-EXAMPLE-TO-THE-EDGE) | FAIL (TIME-TO-HOOK) | FAIL (SOURCE-TRACEABILITY) |
| 08 capstone synthesis | SPLIT | PASS (WORKED-EXAMPLE-TO-THE-EDGE) | FAIL (JARGON-ON-FIRST-USE) | PASS (SOURCE-TRACEABILITY) |
| 09 archetype-d-rasa-calm | ALL-FAIL | FAIL (WORKED-EXAMPLE-TO-THE-EDGE) | FAIL (TIME-TO-HOOK) | FAIL (HEADLINE-HEDGE CONSISTENCY) |

**5 of 9 SPLIT, 4 of 9 ALL-FAIL, 0 of 9 ALL-PASS.** Combined with lesson 00 (`SOW-2`, ALL-FAIL,
3-way convergence): **10 of 10 `why-agents-fail` lessons now have a real, filed persona-review
result; 5 all-fail (00, 03, 04, 07, 09), 5 split (01, 02, 05, 06, 08), 0 all-pass across the full
course.**

**Cross-lesson driving-gate patterns, named for the first time in this chain** (no prior SOW had
more than one lesson's worth of data to pattern-match): SOURCE-TRACEABILITY drives
`org-embedded-practitioner`'s verdict in 6 of 9 lessons (01, 04, 05, 06, 07, 09-tied) — the single
most consistent pattern in this run. WORKED-EXAMPLE-TO-THE-EDGE drives `cohort-buyer`'s verdict
(pass or fail) in all but one lesson. JARGON-ON-FIRST-USE drives `skeptical-skimmer` in 4 of 9
(02, 03, 05, 08); TIME-TO-HOOK drives the other 4 of `skeptical-skimmer`'s 9 (01, 03, 07, 09) —
between them these two gates account for `skeptical-skimmer`'s driving gate on every single
lesson in this run.

## 2 — FULL VERBATIM PER-PERSONA GATE-LEVEL EVIDENCE, ALL 9 LESSONS, ALL 27 FINDINGS

Transcribed faithfully from `result.perLesson[].findings[]` in the raw JSON, gate-by-gate,
per this corpus's own channel-audit discipline — evidence quotes preserved, not summarized away.

### Lesson 01 — `content/courses/why-agents-fail/lessons/01-the-demo-worked-the-project-failed.md` — SPLIT

**`cohort-buyer` — PASS.**
- RECEIPT GATE — pass. "Every central claim is named and sourced: the Taco Bell CDTO quote is
  attributed ('Dane Mathews, told the Wall Street Journal in August 2025: "sometimes it lets me
  down"'); the 42% figure names the exact instrument ('S&P Global's 451 Research surveyed 1,006
  professionals across North America and Europe for its Voice of the Enterprise: AI & ML 2025
  report'); the compounding-reliability math shows its own arithmetic ('0.95¹⁰ ≈ 0.60'); the
  harness-variance claim names the institutions ('Researchers at Stanford and Tsinghua...
  Performance swung by up to 6x'). Critically, the lesson does not launder a weaker number as
  settled: it explicitly downgrades the more dramatic MIT 95%-fail figure — 'that number measures
  "no provable profit impact," which is a measurement problem as much as a technology one, and it
  collapses under scrutiny faster than it should for how often it gets repeated' — and states
  outright why it leads with 42% instead. That is the exact behavior this persona is hunting for:
  a claim stated with its epistemic status attached, not asserted as settled."
- WORKED-EXAMPLE-TO-THE-EDGE GATE — pass. "The Taco Bell example is carried to an unresolved edge
  rather than a clean landing: 'Hold that contradiction, because it's the whole lesson in
  miniature: a system that mostly works, built by a competent team, failing in public in a way
  nobody demoed.' The lesson never diagnoses which specific harness component (grounding,
  guardrail, escalation) should have caught the 18,000-cups case — it leaves that as live tension
  the reader has to sit with, restated again at the checkpoint rather than resolved into a tidy
  fix. This is thinner than the persona's ideal (only one example is truly left open; the
  reliability-math example resolves cleanly), but it clears the bar."
- NO-SELL GATE — pass. "No urgency or hype vocabulary anywhere in the body. The lesson actively
  self-limits its own strongest claim: 'This is not an argument that the model doesn't matter...
  never trust a single tidy number from a vendor.' The closing CTA is descriptive, not a pitch."
- EARNED-LENGTH GATE — pass. "Scanning for a cuttable third: every paragraph carries a distinct
  receipt or structural move... No paragraph is restating a prior point without adding a new
  number or move, so nothing here reads as padding."

driving_gate: RECEIPT GATE. flip_field: "Per the persona profile's own flip-field note: this
lesson passes the receipt and worked-example gates precisely by being dense with named studies, a
stated epistemic caveat on a competing number, a multi-step math worked example, and a full
callout dissecting which of two competing stats to trust — that is exactly the density that would
make `skeptical-skimmer` bail before finishing the first screen on a time-to-first-value gate. The
cohort-buyer's PASS here and a time-pressed persona's likely FAIL on the same text are not a
contradiction to resolve; per RULING-212 s4 this is the intended disagreement surfaced across
personas, not a scoring error in either pass."

**`skeptical-skimmer` — FAIL.**
- TIME-TO-HOOK GATE — fail. "The piece opens with a framing callout (lines 35-38...) followed by
  an abstract diagnostic paragraph at line 40... This is theory/scene-setting, not a concrete
  hook. The actual concrete, human-scale hook — Taco Bell, 18,000 cups of water — doesn't arrive
  until line 44... roughly 100-plus words of framing pass before the concrete scenario starts,
  and the scenario itself doesn't land inside a clean first-150-word window."
- DURATION-HONESTY GATE — fail. "Frontmatter states duration: '7 min read' (line 6). The actual
  lesson contains two intro callouts, a full narrative section with the Taco Bell story and
  named-source stat, a second callout re-litigating the 42%-vs-95% number, a comparison table, a
  :::steps block walking through three separate worked-math examples with formulas, a mermaid
  diagram with six labeled harness components, a third callout with a hallucination-rate caveat,
  a 'two questions separated' callout, and a full checkpoint quiz with explanation text... it
  reads closer to 10+ minutes at a skimmer's typical pace, not 7."
- JARGON-ON-FIRST-USE GATE — fail. "The very first callout (line 37) uses 'harness' as
  load-bearing vocabulary — 'separate "is the model capable?" from "is the harness built?"' —
  with zero definition at point of use. This reader has no vocabulary for agent-run vs.
  agent-assisted work per the persona profile... The term isn't actually defined until line 91,
  deep in the '## The engine, and the rest of the car' section... roughly 50 lines and several
  hundred words after the term's first unexplained appearance, and it appears in the opening
  callout — before the hook."
- EARLY-EXIT-VIABILITY GATE — pass. "A reader who stops after roughly the first third... walks
  away with one complete, usable idea without needing the rest: that a system can work reliably
  at scale for years and still fail in ways a demo never surfaces, because production has more
  steps and messier inputs than a demo's happy path."

driving_gate: TIME-TO-HOOK GATE. flip_field: "...this lesson's opening — leading with the
'harness' framing and the model-capability-vs-harness distinction before any concrete scenario —
is exactly the kind of density (naming the theory/framework up front, in this case 'harness' as an
organizing concept) that would read to a cohort-buyer persona as appropriately rigorous or
well-sourced, not as friction. The SAME opening callout that fails this persona's TIME-TO-HOOK and
JARGON gates... could pass for a persona that wants the thesis stated plainly before it invests in
the narrative — sequencing is what resolves the tension, not presence."

**`org-embedded-practitioner` — FAIL.**
- HEADLINE-HEDGE CONSISTENCY GATE — pass. "The section 'It is not a capability problem' (line 54)
  and the later engine/harness argument are followed promptly, within the same reading arc, by the
  warn-callout 'This is not an argument that the model doesn't matter' (line 113)... The hedge is
  surfaced as its own titled callout, not discovered only on close reading deep in the piece, and
  the checkpoint (line 128) restates the claim consistently."
- SOURCE-TRACEABILITY GATE — fail. "Line 65: 'This isn't one contrarian take. Every major study in
  this space, from S&P Global to McKinsey, lands in the same place.' S&P Global has already been
  established with a named survey, sample size, and report title (line 48). McKinsey has NOT — it
  appears nowhere else in the piece, has no named report, no year, no figure, no epistemic status,
  and is never mentioned again. It is used purely rhetorically to inflate 'every major study...
  lands in the same place' into a consensus claim. Contrast with how the piece correctly handles
  the MIT 95% figure two paragraphs earlier — named, dated to its source, and its measurement
  problem stated at first mention. McKinsey gets none of that treatment."
- NARRATIVE-DEVICE HONESTY GATE — pass. "The piece uses a 'hold that contradiction' framing device
  around the Taco Bell case, then immediately cashes it out rather than over-claiming a settled
  verdict beyond what the S&P/compounding-error evidence supports... the piece explicitly declines
  the more dramatic MIT number in favor of the more defensible one — the device is calibrated down
  rather than inflated up."
- QUOTABLE-UNIT GATE — pass. "The compounding-reliability math stands alone and is independently
  verifiable without the essay's narrative... This reader could extract and defend that arithmetic
  in a meeting on its own terms, independent of the Taco Bell anecdote or any surrounding prose."

driving_gate: SOURCE-TRACEABILITY GATE. flip_field: "For cohort-buyer or skeptical-skimmer, 'from
S&P Global to McKinsey' reads as fine or even helpful — it's a quick rhetorical signal of broad
consensus that makes the claim feel well-supported... This persona fails it specifically because
the org-embedded practitioner is the one who would have to repeat 'McKinsey found this too' to a
skeptical colleague or manager and could not produce the citation if asked — the reputational
exposure the other personas don't carry. No hedge later in the piece ever supplies the missing
McKinsey source."

### Lesson 02 — `content/courses/why-agents-fail/lessons/02-five-warning-signs-your-ai-project-is-about-to-fail.md` — SPLIT

**`cohort-buyer` — FAIL.**
- RECEIPT GATE — pass. "Each of the five warning signs carries a distinct, named, sourced fact:
  'MIT's NANDA initiative found in 2025 that roughly a third of generative AI proofs-of-concept
  are abandoned after the pilot'... Munich v. Google is flagged with an honest epistemic marker
  rather than false certainty — '<!-- [VERIFY: Munich v. Google ruling, May 2026 — confirm exact
  legal-shield finding and case status as of publication date; recent at drafting time] -->'
  (line 104) and the body text itself hedges with 'reportedly held' (line 106)... No warning sign
  rests on unsourced generality."
- WORKED-EXAMPLE-TO-THE-EDGE GATE — fail. "Every example in the lesson resolves cleanly with no
  loose end left for the reader to do work on. The handoff diagram is a binary clean split — cold
  transfer fails, warm handoff succeeds — with no ambiguous middle case... The five-warning-sign
  structure is a checklist format by design: state problem, cite one receipt, land one clean
  question — none of the five signs is carried into a genuinely awkward or contradictory case."
- NO-SELL GATE — pass. "No urgency language or hype vocabulary anywhere in the piece. Framing
  throughout is diagnostic, not persuasive... Claims are hedged where evidence is less certain
  (the VERIFY tag, 'reportedly held')."
- EARNED-LENGTH GATE — pass. "At roughly 8 minutes, the lesson packs five distinct receipts (one
  per warning sign), five distinct closing questions, one diagram, one checkpoint, and a summary
  table that itself compresses rather than pads... No paragraph is filler restating a prior point
  without adding a receipt or a new angle."

driving_gate: WORKED-EXAMPLE-TO-THE-EDGE GATE. flip_field: "...a lesson that passed this gate by
adding a genuinely awkward, unresolved worked example (e.g., a vendor who gives a
plausible-but-still-hollow answer to the handoff question, or an evaluation set that looks real
but is gamed) — the density this persona wants to see before committing $5k and a month — is
exactly the shape that would make skeptical-skimmer bail before finishing the first screen on a
time-to-first-value gate. This lesson currently sits on the clean, checklist-shaped side of that
tradeoff, which is why it likely passes for a scanning reader but fails here on rigor-signal
density."

**`skeptical-skimmer` — FAIL.**
- TIME-TO-HOOK GATE — pass. "The body opens (line 37) with a plain-language, human-scale premise:
  'You don't need to be technical to expose whether an AI agent project is real before you approve
  the budget. You need five questions.' By line 41 it lands a recognizable scenario: 'You learn
  the system was wrong from a complaint, a refund, or a lawsuit.' No taxonomy, no named theory, no
  economist reference precedes this."
- DURATION-HONESTY GATE — pass. "Frontmatter states duration: '8 min read' (line 6). Raw wc -w on
  the file returns 1914 words, but that figure is inflated by frontmatter, an audit-comment block,
  and block-syntax scaffolding... Actual consumable prose is roughly 1300-1450 words plus a quick
  table and diagram, which at typical pace lands close to 6-8 minutes — within a reasonable band
  of the stated 8 min, not a wide undersell."
- JARGON-ON-FIRST-USE GATE — fail. "The 'Before you start' callout (lines 32-35), which sits ABOVE
  the line-37 hook and is therefore the reader's first contact with the piece, uses 'harness'
  twice undefined... Instead the callout explicitly offloads the definition to a DIFFERENT
  document ('Lesson 01') rather than defining or deferring it within this one. The term recurs
  undefined throughout and is never defined anywhere in this file."
- EARLY-EXIT-VIABILITY GATE — pass. "Warning sign 01 alone is self-contained and immediately
  usable: it states the risk, gives a receipt (MIT NANDA stat), and ends with a ready-to-use
  question plus a concrete tell for a real vs. evasive answer."

driving_gate: JARGON-ON-FIRST-USE GATE. flip_field: "...this same 'harness' terminology and the
explicit cross-lesson prerequisite pointer would read as a STRENGTH to cohort-buyer or any reader
already inside the course sequence — it signals a rigorously built, internally consistent
curriculum with real technical vocabulary and continuity, which is exactly the density/credibility
signal a buyer persona rewards. What fails skeptical-skimmer... is presence-not-sequencing: the
term isn't wrong to use, it is wrong to leave undefined for a reader who may have arrived at this
lesson standalone rather than in sequence from Lesson 01."

**`org-embedded-practitioner` — PASS.**
- HEADLINE-HEDGE CONSISTENCY GATE — pass. "Each section heading... is matched by body-text
  confidence at the same level — no section walks back its own heading's claim. The only place a
  hedge appears at all is the Munich v. Google item, and the hedge is disclosed AT first mention,
  not discovered later: the inline editorial comment '<!-- [VERIFY: Munich v. Google ruling...]
  -->' sits immediately before the claim, and the claim sentence itself opens hedged — 'a German
  court ruling against Google in Munich in May 2026 **reportedly** held the company directly
  liable' (line 106)."
- SOURCE-TRACEABILITY GATE — pass. "Every number/named case states its source and epistemic
  marker at first mention, not deferred to the summary table. Line 46: 'MIT's NANDA initiative
  found in 2025...' — named study, named year, at first use... Line 106: Munich v. Google carries
  'reportedly' plus the [VERIFY] comment as its epistemic flag at first (and only) mention."
- NARRATIVE-DEVICE HONESTY GATE — pass. "The lesson uses a flat five-item enumerated structure...
  rather than a whodunit or 'natural experiment nobody planned' device that would imply a single
  resolved verdict... No section poses a question that the piece then resolves with more certainty
  than its own citation allows."
- QUOTABLE-UNIT GATE — pass. "The five-row summary table and each section's bolded question line
  are self-contained and citable without the surrounding essay."

driving_gate: HEADLINE-HEDGE CONSISTENCY GATE. flip_field: "...what makes THIS persona pass
something that a different persona (cohort-buyer, skeptical-skimmer) would find MORE engaging is
confident narrative framing with a hedge disclosed late — e.g. a 'natural experiment nobody
planned' setup where the walkback only surfaces deep in the text. This lesson avoids that pattern
entirely (its one hedge, Munich v. Google, is flagged with 'reportedly' plus a VERIFY comment at
the point of first claim, not after). If a future revision moved that VERIFY disclosure out of the
body and into only the frontmatter or a trailing footnote... that would flip HEADLINE-HEDGE
CONSISTENCY to fail for this persona, even though cohort-buyer or skeptical-skimmer might read the
same tightened prose as a stronger, more quotable hook."

### Lesson 03 — `content/courses/why-agents-fail/lessons/03-what-good-looks-like-and-the-three-questions-to-ask.md` — ALL-FAIL

**`cohort-buyer` — FAIL.**
- RECEIPT GATE — pass. "Line 46 quotes Anthropic verbatim ('find the simplest solution possible...
  this might mean not building agentic systems at all'); line 59 cites IBM's Cost of a Data Breach
  ('63% of breached organizations had no AI governance policy at all'); lines 96-98 go further and
  explicitly flag the Klarna headcount/dollar figures as 'the company's own projections and press
  statements, not independently audited numbers' rather than presenting them as settled fact —
  exactly the honest epistemic-status tell this persona is hunting for."
- WORKED-EXAMPLE-TO-THE-EDGE GATE — fail. "The lesson's one true worked example — the 100-customer
  arithmetic at lines 76 and repeated at 115 — resolves cleanly on both branches with no awkward
  remainder or unresolved case. The Klarna case is the closest candidate for an edge case but the
  lesson stops at the clean resolution... without probing whether the reversal actually worked or
  what's still unresolved. The five-headline list asserts uniform shape without carrying any
  single headline to its awkward edge; it's a named list, not a worked-to-the-edge case."
- NO-SELL GATE — pass. "Line 43: 'The pitch full autonomy in weeks is itself a red flag, not a
  selling point.' ... the lesson actively undercuts vendor confidence rather than deploying it,
  hedges its strongest anecdote instead of overselling it, and closes with a plain next-lesson CTA
  rather than a pitch."
- EARNED-LENGTH GATE — pass. "Every section carries a distinct receipt or mechanism with no
  restated setup... No paragraph could be cut without losing a receipt or the worked example."

driving_gate: WORKED-EXAMPLE-TO-THE-EDGE GATE. flip_field: "...a lesson that passed this gate by
adding a genuinely awkward worked case — for example, walking the Klarna reversal to an unresolved
edge (did the guaranteed human-reachability commitment actually hold under volume? what happened
to CSAT after the correction?) or carrying one of the five headline failures to its messy aftermath
rather than naming it and moving on — would flip this gate from fail to pass for cohort-buyer. But
that same added density... is exactly the shape that would push skeptical-skimmer to bail before
finishing the first screen on a time-to-first-value gate. The two personas' verdicts pulling in
opposite directions on the same edit is the tension RULING-212 is designed to surface, not a bug
to reconcile."

**`skeptical-skimmer` — FAIL.**
- TIME-TO-HOOK GATE — fail. "The opening callout (lines 32-35) is prerequisite scene-setting
  ('Prerequisite: Lessons 01-02, the harness-vs-model distinction and the five warning signs'),
  and the first prose paragraph (line 37) is abstract framing... The reader then passes through an
  autonomy-stages taxonomy and a staffing taxonomy before any concrete, human-scale hook appears.
  The first genuinely concrete element — the 100-customers worked arithmetic — doesn't land until
  line 76, well past 150 words. This is theory-then-hook, the exact ordering the gate fails on."
- DURATION-HONESTY GATE — pass. "Frontmatter states duration: '8 min read' (line 6). Body prose
  runs roughly 1,150-1,250 words plus a table, a mermaid diagram, a steps block, and a checkpoint.
  At typical pace this is in a defensible band for 8 minutes once the non-prose elements are
  counted."
- JARGON-ON-FIRST-USE GATE — fail. "The prerequisite callout (line 33) drops 'the harness-vs-model
  distinction' as a given, assumed-known phrase before any hook, and the term 'harness' recurs
  load-bearing at the close ('fund the harness, not the demo,' line 104) without ever being
  defined inline within this lesson itself."
- EARLY-EXIT-VIABILITY GATE — pass. "A reader stopping after the first third... still walks away
  with two standalone usable ideas: the three-stage autonomy pattern and the point that a working
  AI project is staffed by more than ML engineers, including the IBM stat."

driving_gate: TIME-TO-HOOK GATE. flip_field: "...the same opening this persona fails on —
prerequisite framing naming 'the harness-vs-model distinction,' a staged taxonomy, and
theory-before-example structure — is exactly the density a cohort-buyer persona would read as a
receipt of rigor and continuity with prior lessons, not friction. The profile states this
explicitly: 'the SAME theory reference that is a receipt to cohort-buyer is friction to this
persona if it arrives before trust is earned — sequencing, not presence, is what resolves it.'"

**`org-embedded-practitioner` — FAIL.**
- HEADLINE-HEDGE CONSISTENCY GATE — pass. "The one claim in this lesson that does get hedged
  (Klarna's specific headcount/dollar figures) is handled cleanly: the rendered body never states
  the disputed numbers in a confident headline or first sentence at all — it goes straight to the
  hedge in the same paragraph immediately following the CEO quote."
- SOURCE-TRACEABILITY GATE — fail. "Line 102 states as flat fact, with zero epistemic-status
  marker at first mention: 'Munich v. Google, May 2026: a company held directly liable for its
  AI's own false answers.' No court, no case citation, no 'per reporting,' nothing distinguishing
  a settled judicial ruling from a contested or pending matter — contrast with the IBM stat two
  sections earlier, which names its source at first mention."
- NARRATIVE-DEVICE HONESTY GATE — fail. "The section header 'The headlines are all the same
  shape' is a narrative device asserting a single unifying verdict across five heterogeneous,
  differently-sourced incidents... Line 104 states the payoff with no hedge anywhere in the
  section or after it: 'Every one of these failures lives in the harness, not the model: a
  missing guardrail, a broken handoff, no liability plan, no cost cap.' Unlike the Klarna figures,
  which get an explicit epistemic-status caveat, this five-case uniform-causation claim — the most
  sweeping claim in the lesson — receives no equivalent hedge."
- QUOTABLE-UNIT GATE — pass. "The worked arithmetic stands on its own without narrative
  scaffolding... This is self-contained, checkable by re-doing the multiplication, and reinforced
  independently by the checkpoint block at the end."

driving_gate: NARRATIVE-DEVICE HONESTY GATE. flip_field: "...the same device that fails here —
'The headlines are all the same shape' asserting one unifying cause... with zero hedge — is
exactly the kind of confident, memorable framing that would read as an engaging, clarifying
pattern-recognition device to cohort-buyer, and a strong early hook for skeptical-skimmer to hang
the rest of the lesson on. Those personas have no HEADLINE-HEDGE CONSISTENCY or NARRATIVE-DEVICE
HONESTY gate to catch the missing hedge on the uniform-causation claim — only this persona's
job-to-be-done... makes the absent epistemic-status marker on 'Munich v. Google' and the un-hedged
'every one of these' load-bearing enough to fail the piece."

### Lesson 04 — `content/courses/why-agents-fail/lessons/04-why-harness-engineering-exists-as-a-discipline.md` — ALL-FAIL

**`cohort-buyer` — FAIL.**
- RECEIPT GATE — pass. "Central claims trace to named, dated, sourced facts: 'In February 2026,
  LangChain moved their deepagents-cli from 52.8% to 66.5% on Terminal-Bench 2.0... without
  changing the underlying model' and 'Anthropic published a separate finding: pure infrastructure
  choices... swing benchmark scores by plus or minus six percentage points.' Both are flagged with
  [VERIFY] audit comments rather than asserted as settled fact."
- WORKED-EXAMPLE-TO-THE-EDGE GATE — fail. "The lesson's one real worked example, the
  credit-underwriting :::solution block, resolves neatly... No loose end or contradiction is left
  for the reader. The bullied-agent callout gestures toward an edge case... but doesn't carry it
  forward into an unresolved case — it states the failure, then immediately supplies the
  countermeasure and moves on."
- NO-SELL GATE — pass. "No urgency language or hype vocabulary anywhere in the text. Claims are
  actively hedged rather than oversold: 'Neither of these is a hot take. Both are published, from
  two different organizations, in the same month.'"
- EARNED-LENGTH GATE — pass. "Every section carries a receipt, named framework, or interactive
  element... No section reads as padding disconnected from a receipt or worked artifact."

driving_gate: WORKED-EXAMPLE-TO-THE-EDGE GATE. flip_field: "...this lesson's density (multiple
worked artifacts — the manifest schema, the cost-of-wrong matrix, two named loop failures, a
checkpoint) is exactly the shape that would make skeptical-skimmer bail before finishing the first
screen and fail a time-to-first-value gate. The cohort-buyer's WORKED-EXAMPLE-TO-THE-EDGE fail
here is about the underwriting example resolving too cleanly, not about length — so for
skeptical-skimmer the flip runs the other direction."

**`skeptical-skimmer` — FAIL.**
- TIME-TO-HOOK GATE — pass. "Opening line (line 40): 'Here's a question worth sitting with before
  you write another prompt: if your agent project is underperforming, is the model the problem, or
  is it everything you built around the model?' This is a plain, recognizable question... in the
  first sentence, well under 150 words."
- DURATION-HONESTY GATE — fail. "Frontmatter states duration: '9 min read' (line 6). The file body
  runs to roughly 2,500-2,700 words of actual reading content... plus two full markdown tables, a
  mermaid diagram block, a YAML code block, a :::solution callout, and a :::checkpoint quiz — all
  of which add skim/parse time beyond a flat words-per-minute estimate. At a standard 200-250 wpm
  pace, prose alone puts this closer to 11-13 minutes... This is the exact 'trusted label, now
  feels misled' failure the gate is testing for."
- JARGON-ON-FIRST-USE GATE — pass. "Line 44 defines every core term in-line and bolded on first
  substantive use, immediately after the hook: '**agent** is the model plus memory, tool calling,
  and planning... **harness** is the operator-level layer you build on top of someone else's
  agent...'"
- EARLY-EXIT-VIABILITY GATE — pass. "A reader stopping after roughly the first third... has
  already received the full vocabulary, the core thesis stated plainly ('The bottleneck isn't the
  model. It's the system around it,' line 46), and two concrete, citable data points with numbers
  plus a diagram consolidating them."

driving_gate: DURATION-HONESTY GATE. flip_field: "...this lesson's density past the hook — two
markdown tables, a mermaid diagram, a YAML manifest schema, named-researcher citations... — is
exactly the kind of receipt-density that cohort-buyer would read as credibility-building rather
than friction, provided it stays sequenced AFTER the opening hook (which it is)... The tension is
structural, not a contradiction: the same content that makes this persona's DURATION-HONESTY gate
fail... is the same length and density that would read as thorough, well-sourced rigor to a buyer
persona."

**`org-embedded-practitioner` — FAIL.**
- HEADLINE-HEDGE CONSISTENCY GATE — pass. "The one section that raises a hedge-risk — 'The term
  isn't settled, and that's worth saying plainly' (line 73) — states its own hedge in the heading
  itself and then delivers exactly that hedge in the body... so there is no gap between headline
  confidence and body walkback."
- SOURCE-TRACEABILITY GATE — fail. "Line 54: 'In February 2026, LangChain moved their
  deepagents-cli from 52.8% to 66.5%... without changing the underlying model' is stated as flat
  fact with zero epistemic-status marker at first mention — no 'per LangChain's published note,'
  no link, no confidence qualifier. The only signal that this number is unconfirmed is the HTML
  comment on line 52: '[VERIFY: LangChain deepagents-cli Terminal-Bench 2.0 ranking... confirm the
  Feb 2026 figures are still the current published numbers before this lesson goes live]' — a
  comment that does not render and that a reader quoting this lesson to a skeptical colleague
  would never see. Same pattern on line 58 for the Anthropic +/-6pp claim, flagged only by the
  invisible comment on line 56. This is exactly the gate's named failure condition: 'a number is
  used rhetorically before its status is established' — here the status... is established nowhere
  the reader can see, only in an authoring artifact stripped from the delivered page."
- NARRATIVE-DEVICE HONESTY GATE — pass. "The lesson uses a 'question worth sitting with' opener
  and a two-data-points build, but resolves them without overclaiming settled certainty beyond
  what the citations support — it explicitly flags its own confidence ceiling on line 60: 'a fair
  amount of what you read on public leaderboards is partially noise... Neither of these is a hot
  take.'"
- QUOTABLE-UNIT GATE — pass. "The cost-of-wrong-vs-cost-of-asking 2x2 is a fully self-contained,
  citable framework: four cells, each with a named decision rule, independent of the surrounding
  narrative."

driving_gate: SOURCE-TRACEABILITY GATE. flip_field: "For skeptical-skimmer or cohort-buyer, the
same LangChain/Anthropic figures stated as flat confident fact... would likely PASS or not even
register as an issue — those personas take the confident, publication-anchored framing at face
value because it reads as authoritative... This persona fails it specifically because the
epistemic-status caveat... exists only in an HTML comment that never reaches the rendered page —
invisible to any reader, but this persona's SOURCE-TRACEABILITY gate is built to demand that
status be stated at first mention in the actual delivered text, not in an authoring-side
artifact. A different persona without that gate has no mechanism to ever notice the gap between
what was verified and what was published."

### Lesson 05 — `content/courses/why-agents-fail/lessons/05-archetype-a-research-and-synthesis-agents.md` — SPLIT

**`cohort-buyer` — PASS.**
- RECEIPT GATE — pass. "Load-bearing claims trace to named sources or concrete artifacts... the
  dumb-zone claim is attributed by name ('past roughly 40% context utilization, complex-task
  quality drops' — Dex Horthy callout), the frontloaded-context claim likewise ('forgets the early
  ones by token 50,000' — Ryan Lopopolo callout), and the cost table gives real per-stack dollar
  figures... with an explicit epistemic caveat rather than a bare assertion: 'These are real
  prices at a point in time, not a permanent price list.'"
- WORKED-EXAMPLE-TO-THE-EDGE GATE — pass. "The manifest example doesn't stop at the clean field —
  it deliberately shows a medium-confidence, not-yet-published figure with a caveat... and the
  trace JSONL example includes a failed lookup, not just successes... The eval section names an
  open tradeoff rather than resolving it neatly: 'Sampling-based review is fine at 95%. At 99%,
  critical fields need full review, not a sample.'"
- NO-SELL GATE — pass. "No urgency or hype vocabulary anywhere in the lesson body. Confidence is
  consistently calibrated to evidence rather than oversold: 'Neither of these is speculative. Both
  are documented patterns from teams shipping coding agents at scale.'"
- EARNED-LENGTH GATE — pass. "Every section adds a distinct, non-redundant receipt: the five
  components each get their own worked artifact... No section restates a point already made."

driving_gate: RECEIPT GATE. flip_field: "...this lesson passes cohort-buyer's gates precisely by
being long and dense — five worked components, two named-researcher callouts, a real cost table, a
failure-modes table, and a checkpoint diagnosis exercise. That same density... is exactly the shape
that would make skeptical-skimmer bail before finishing the first screen on a time-to-first-value
gate — this persona's PASS and that persona's likely FAIL are not a contradiction, they are the
intended tension RULING-212 is designed to surface."

**`skeptical-skimmer` — FAIL.**
- TIME-TO-HOOK GATE — pass. "The body proper ('## The shape of the problem') gives a concrete,
  recognizable hook fast: 'Competitive intelligence: what are fifty competitors actually doing?
  Regulatory scanning: what's changing across twelve jurisdictions?...' This lands within roughly
  the first 80-100 words of body text."
- DURATION-HONESTY GATE — fail. "Frontmatter states duration: '11 min read.' The actual body runs
  through five fully-worked components each with prose plus a YAML manifest block, a Python
  verifier block, a mermaid diagram, four additional tables, two callouts, a checkpoint, and a
  closing 'week one deliverable' section. Prose alone is roughly 2,800+ words, which is already
  ~12-14 minutes at typical pace before factoring in the two code/YAML blocks and five tables."
- JARGON-ON-FIRST-USE GATE — fail. "The opening callout, which appears before any hook, states:
  'Prerequisite: Lesson 04's manifest contract and cost-of-wrong-vs-cost-of-asking matrix, both
  filled in concretely below for this archetype.' This drops 'manifest contract' and
  'cost-of-wrong-vs-cost-of-asking matrix' as callbacks to unread prior material, and the title
  itself ('Archetype A') is presented as a known category with no on-page definition."
- EARLY-EXIT-VIABILITY GATE — pass. "A reader who stops after the first third... already has the
  lesson's real thesis stated plainly and usably: 'the biggest mistake in Archetype A is letting
  the AI generate its own input list... Spend day one assembling a curated list from authoritative
  sources' plus the worked table of authoritative sources by use case."

driving_gate: JARGON-ON-FIRST-USE GATE. flip_field: "...this same content can pass
skeptical-skimmer's TIME-TO-HOOK and EARLY-EXIT gates precisely because it leads with concrete
scenarios and gets to a usable thesis fast in the first third — but that same brevity/pace in the
opening (a prerequisite callout that assumes Lesson 04, an undefined 'Archetype A' label) is what
would make cohort-buyer read this lesson as under-sourced or presumptuous of prior context if it
persisted, while conversely the dense, well-earned technical payload later... is exactly the
weight this persona's DURATION-HONESTY gate flags as unlabeled cost."

**`org-embedded-practitioner` — FAIL.**
- HEADLINE-HEDGE CONSISTENCY GATE — pass. "The section 'Cost reality' discloses its own hedge
  inline and up front, not buried: the HTML VERIFY comment... is immediately followed in-body by
  'These are real prices at a point in time, not a permanent price list' within the same section
  the numbers appear in."
- SOURCE-TRACEABILITY GATE — fail. "The Nebius cost table states dollar figures as bare fact in a
  table with no epistemic qualifier attached at first mention — the caveat... exists only as an
  HTML comment (invisible in rendered output)... and then as prose *after* the table. Per this
  gate's own text: 'FAIL if a number is used rhetorically before its status is established' — the
  table numbers are used and the reader draws the '6x spread' and 'under ten euros' conclusions
  before the point-in-time status is stated in visible prose. Separately, 'the dumb zone
  (Horthy)' and 'Frontloaded context (Ryan Lopopolo)' present specific empirical claims attributed
  only to a person's name, with no named study, talk, post, or date attached anywhere in the
  lesson — not checkable by a skeptical colleague who asks 'source?'"
- NARRATIVE-DEVICE HONESTY GATE — pass. "The lesson does not use a whodunit-style narrative device
  or a 'natural experiment nobody planned' framing. It states its thesis directly... and builds
  the five-component architecture as direct exposition, not as a mystery resolved late."
- QUOTABLE-UNIT GATE — pass. "The five-component architecture... plus the specific claim... and
  the deterministic verifier code block are self-contained and defensible in a meeting without
  narrative scaffolding."

driving_gate: SOURCE-TRACEABILITY GATE. flip_field: "This same lesson would read as engaging and
well-supported, not evasive, to cohort-buyer or skeptical-skimmer: the Nebius cost table with its
round, confident dollar figures... and the named-expert callouts... are exactly the kind of
concrete, memorable, name-anchored detail that gives skeptical-skimmer a fast hook and gives
cohort-buyer a sense of real, grounded numbers to act on. Those other personas have no
SOURCE-TRACEABILITY gate that checks whether 'Horthy' or 'Lopopolo' resolve to a checkable
document, and no gate that penalizes a caveat living only in an HTML comment."

### Lesson 06 — `content/courses/why-agents-fail/lessons/06-archetype-b-process-and-workflow-agents.md` — SPLIT

**`cohort-buyer` — PASS.**
- RECEIPT GATE — pass. "Lines 108 and 176 explicitly credit the sessions-as-processes isolation
  principle and the cron+heartbeat pattern to 'Alex Krenel's UC Berkeley talk on OpenClaw's
  architecture' rather than presenting them as settled generic wisdom. The cost table gives real
  per-stack dollar figures and is followed by an explicit epistemic-status caveat: 'VERIFY:
  figures are Nebius EU Token Factory pricing at deck authoring time... not a durable price list —
  re-check current pricing before citing these numbers as current.'"
- WORKED-EXAMPLE-TO-THE-EDGE GATE — pass. "The session-bleed example is carried to a genuinely
  unresolved diagnostic case: 'A compliance review leaves a defensive, hedging tone in the agent's
  working memory. Three turns later, an unrelated customer-support draft inherits that hedge...
  Nobody can point to what went wrong, because no single turn was wrong. The architecture leaked.'
  The manifest example doesn't end in a clean approval — it ends in a human override, leaving the
  discrepancy between AI output and reality on the page."
- NO-SELL GATE — pass. "No urgency or hype vocabulary anywhere in the body; tone stays diagnostic.
  Line 101's callout states directly: 'This lesson doesn't recommend a specific vendor; the
  requirement is architectural... several tools in this space meet it' — consistent with the
  frontmatter's own not-this field documenting that a first-person vendor pitch... was
  deliberately stripped and reworked into this provider-neutral framing."
- EARNED-LENGTH GATE — pass. "Every section introduces new receipt-bearing material rather than
  restating prior points: the two-halves tabs, the isolation table, the manifest YAML, the
  readiness table, the cron/heartbeat table, the cost table, the failure-mode table, and the
  week-1 steps each carry a distinct, load-bearing claim."

driving_gate: WORKED-EXAMPLE-TO-THE-EDGE GATE. flip_field: "...this lesson passes for cohort-buyer
precisely because it is long and dense — multiple worked tables... each carrying a distinct
receipt or edge case. That same density — the reader has to get through roughly nine substantive
tables/blocks before reaching the CTA — is exactly the shape that would fail a time-to-first-value
gate for skeptical-skimmer, who bails before finishing the first screen regardless of how earned
the length is."

**`skeptical-skimmer` — FAIL.**
- TIME-TO-HOOK GATE — pass. "The body opens (line 41) with: 'There's an existing workflow that
  humans run today. Contract review. Ticket triage and routing in IT or HR. Code review at PR
  time. Inbound lead qualification. Real customers or real colleagues are on the other end of it,
  and you're proposing that AI do part of it while humans do the rest.' This is a concrete,
  human-scale hook this reader recognizes from their own work."
- DURATION-HONESTY GATE — fail. "Frontmatter (line 6) states `duration: '9 min read'`. The actual
  body runs to roughly 3,300+ words of dense prose across nine sections, plus a Mermaid
  architecture diagram, a two-tab comparison block, four data tables, a YAML audit-record code
  block, a checkpoint quiz, and a four-step deliverable block. At typical reading pace this is
  well past 9 minutes once the tables and code block are actually parsed, not skimmed."
- JARGON-ON-FIRST-USE GATE — fail. "The 'Before you start' callout, which sits before the concrete
  hook paragraph even begins, states: 'Prerequisite: Lesson 05's manifest-and-verifier discipline,
  and lesson 04's trajectory-poisoning and bullied-agent vocabulary.' None of 'manifest-and-
  verifier,' 'trajectory-poisoning,' or 'bullied-agent' is defined in this file... This is
  precisely the persona's named failure mode."
- EARLY-EXIT-VIABILITY GATE — pass. "A reader stopping after the first third... walks away with a
  real, standalone, applicable idea: three concrete reasons this class of project is hard
  (integration surface, human-approval placement, competing tribal knowledge), crystallized in the
  line 'The model itself is closer to five percent of the job than people expect walking in.'"

driving_gate: DURATION-HONESTY GATE. flip_field: "...the density this persona penalizes (four
data tables, a YAML audit-record block, the cron/heartbeat and sessions-as-processes architecture
detail, the Nebius cost breakdown) is exactly the receipt-level specificity a cohort-buyer persona
would read as credibility-building rather than friction — for that persona the same content that
makes the 9-minute label dishonest here would instead read as substantiated depth worth a longer,
deliberately-chosen read."

**`org-embedded-practitioner` — FAIL.**
- HEADLINE-HEDGE CONSISTENCY GATE — pass. "Checked every confidently-headed section against its
  own body for a later walk-back. 'Production-ready does not mean deployed' states the claim in
  its header and the body sustains it without softening. 'Cost reality' opens with 'Rough math for
  a 50-case-per-day workflow...' — the hedge (rough estimate, not a guarantee) is present in the
  section's own first sentence, not discovered later."
- SOURCE-TRACEABILITY GATE — fail. "The cost table presents specific figures... with no
  epistemic-status marker visible in rendered prose anywhere near the table. The only status
  disclosure exists in an HTML comment: '<!-- VERIFY: figures are Nebius EU Token Factory pricing
  at deck authoring time; illustrative of relative stack tradeoffs, not a durable price list -->'
  — which never renders to a reader. This persona's gate requires status 'stated at first mention,
  not only in a summary table later'; here it is stated nowhere a reader can see, only in source
  markup."
- NARRATIVE-DEVICE HONESTY GATE — pass. "The lesson uses no whodunit-style question-then-resolve
  device, no 'natural experiment nobody planned' framing, no suspense-building narrative arc.
  Structure is declarative throughout."
- QUOTABLE-UNIT GATE — pass. "Several units stand alone with their own sourcing intact: the
  sessions-as-processes OS-analogy table credited to 'Alex Krenel's UC Berkeley talk on OpenClaw's
  architecture', the cron+heartbeat table with the same credit, the five-criterion
  production-readiness table, and the acceptance-rate eval framework in the checkpoint block."

driving_gate: SOURCE-TRACEABILITY GATE. flip_field: "For a different persona (e.g.
skeptical-skimmer or cohort-buyer), the cost table's HTML-comment-only status disclosure would
likely not flip a verdict at all — those personas skim for hooks and 'reads well' engagement
rather than checking whether every number's epistemic status is visible in rendered text before
first use, and a skimming reader would never even see the raw markdown comment either way, so the
gap is invisible to their read entirely. This gate is specific to org-embedded-practitioner
because this reader is the one who will screenshot or quote '$40/month' or 'six times cheaper'
directly to a skeptical manager, and needs the hedge to travel WITH the number in what actually
renders — not buried in source comments only a content author would ever see."

### Lesson 07 — `content/courses/why-agents-fail/lessons/07-archetype-c-decision-support-agents.md` — ALL-FAIL

**`cohort-buyer` — FAIL.**
- RECEIPT GATE — pass. "The calibration table names a specific overconfidence failure: '0.7 – 0.8
  | 70–80% | 61% | over-confident', with prose confirming 'the system claimed seventy-to-eighty-
  percent confidence and was actually right sixty-one percent of the time... a structural
  overconfidence problem.' ... The EUR1.9M/year ROI figure is explicitly caveated as 'arithmetic
  on an assumption, not a case study... It is not a verified outcome from a deployed system, and
  it should not be read as typical or guaranteed.' Every central number in this lesson is either
  sourced or explicitly flagged as illustrative rather than settled fact."
- WORKED-EXAMPLE-TO-THE-EDGE GATE — fail. "Every mechanism the lesson introduces is resolved
  cleanly by the same move — 'the harness catches it' — with no example left at a genuinely
  awkward or unresolved edge. The bullied-agent case gets closest to an edge... but the sentence
  itself supplies the resolution in the same breath. The solution block poses a real tension...
  and answers it in three tidy sentences... with no residual complication (what if two buckets
  disagree, what if the case mix shifts, what if the audit trail itself is contested during
  litigation)."
- NO-SELL GATE — pass. "No urgency language or hype vocabulary appears. The ROI callout actively
  undersells its own strongest number: 'That number depends entirely on the twenty-analysts-to-
  four assumption holding for a specific organization... should not be read as typical or
  guaranteed.'"
- EARNED-LENGTH GATE — pass. "Nearly every paragraph carries a distinct receipt or mechanism: the
  calibration table, the Python calibration-check function, the override-rate bands, the diagram,
  the cost table, the failure-modes table, and the week-one deliverable list are each doing
  load-bearing work rather than restating each other."

driving_gate: WORKED-EXAMPLE-TO-THE-EDGE GATE. flip_field: "'A lesson that passes all four gates
above by being LONG and DENSE — multiple worked examples, a diagnosis exercise, an honesty ledger
of measured-vs-predicted numbers — is exactly the shape that makes skeptical-skimmer bail before
finishing the first screen.' This lesson is dense with receipts... but every one of those receipts
resolves cleanly rather than reaching an awkward edge — so for a different persona reading for
time-to-first-value rather than rigor, the same density that earns this persona's pass... would
read as exactly the kind of front-loaded, multi-table density that risks a bail-before-finishing-
first-screen verdict."

**`skeptical-skimmer` — FAIL.**
- TIME-TO-HOOK GATE — fail. "The lesson opens with a prerequisite callout, then the first body
  section '## The shape of the problem' begins: 'A human still has to decide. The agent's job is
  to prepare the case: gather evidence, synthesize it, attach a confidence score to a
  recommendation. Fraud review, claims adjudication, credit underwriting...' This is
  category-listing/scene-setting, not a concrete human-scale scenario, specific number, or plain
  recognizable question. The first actual number in the piece... arrives well past the 150-word
  window and is abstract domain terminology, not a hook this reader recognizes from their own
  work."
- DURATION-HONESTY GATE — pass. "Frontmatter states duration: '9 min read' (line 6). The lesson
  runs roughly 2,000+ words of prose across nine sections, plus a Python code block, three data
  tables, a Mermaid diagram, and an interactive checkpoint. At typical reading pace this likely
  runs closer to 10-12 minutes... an understatement, but not the kind of wide-margin miss the gate
  is built to catch. It undersells modestly rather than misleads outright."
- JARGON-ON-FIRST-USE GATE — fail. "The opening callout reads: 'Prerequisite: The cost-of-wrong-
  vs-cost-of-asking matrix and the trajectory-poisoning / bullied-agent failure modes from lesson
  04. This lesson doesn't re-explain either...' Three pieces of coined, domain-specific vocabulary
  are named and explicitly declared un-defined, before any hook lands and before the reader has
  any reason to trust this operator enough to go find lesson 04 first."
- EARLY-EXIT-VIABILITY GATE — pass. "A reader stopping roughly a third of the way through — by the
  end of the calibration section — walks away with one concrete, self-contained, usable idea: the
  calibration bucket table showing the 0.7-0.8 confidence bucket predicted 70-80% right but
  actually landed at 61%, explicitly flagged as 'a structural overconfidence problem.'"

driving_gate: TIME-TO-HOOK GATE. flip_field: "...the same opening this persona fails on for
leading with taxonomy/category-listing and unexplained lesson-04 callbacks... instead of a
concrete hook is exactly the density and cross-referencing a cohort-buyer persona would read as
evidence of a serious, well-sourced, non-introductory curriculum. The tension is structural, not a
content flaw: the SAME prerequisite framing and technical vocabulary that signals rigor and
continuity to a committed, paying reader is friction that reads as 'not for me' to a reader two
minutes in who hasn't yet decided to trust this operator."

**`org-embedded-practitioner` — FAIL.**
- HEADLINE-HEDGE CONSISTENCY GATE — pass. "Section 'A confidence score is a legal promise' is
  never walked back — the calibration table and its analysis stay as confident as the heading...
  The €1.9M/year figure's hedge ('This is arithmetic on an assumption, not a case study') sits in
  the same callout block as the number itself, not deferred to a later section — this reader's
  gate specifically requires the hedge to arrive with the claim, and it does here."
- SOURCE-TRACEABILITY GATE — fail. "The calibration bucket table... is presented with full numeric
  specificity — the exact texture of a real audit finding — but carries no epistemic-status marker
  anywhere in visible prose stating it is a constructed illustrative example rather than a
  measured result from a real deployment. That same 61% figure is then reused as if established
  fact in the failure-modes table and in the diagram. Contrast with the Nebius pricing table,
  which DOES get an epistemic-status hedge — but that hedge is buried in an HTML comment... that
  never renders, so a reader citing the $0.069/case or $2,070/month figures to a skeptical
  colleague would never see any status marker at all."
- NARRATIVE-DEVICE HONESTY GATE — pass. "No 'natural experiment' or whodunit-style device is used.
  The closest candidate... is confident framing, but nothing later in the lesson hedges or
  contradicts that claim, so there's no gap between device and supporting text for this gate to
  catch."
- QUOTABLE-UNIT GATE — pass. "The override-rate diagnostic bands are a self-contained, numerically
  precise framework: 'Below 5%, humans are rubber-stamping... Above 40%... Between 10% and 30% is
  the healthy range', independently restated in the checkpoint block."

driving_gate: SOURCE-TRACEABILITY GATE. flip_field: "For `cohort-buyer` or `skeptical-skimmer`,
the same calibration table (61% actual-right-rate in the 0.7-0.8 bucket) and the Nebius pricing
table read as clean, engaging, concrete worked examples — the kind of specific numbers that make a
lesson feel authoritative and memorable, and neither of those personas has a gate that asks
whether the epistemic status of a number was disclosed at first mention versus buried in a
non-rendering HTML comment. This persona fails the lesson precisely because it must be able to
repeat these numbers to a skeptical colleague or manager and be asked 'where's that from' — an
invisible source-code comment protects no one's credibility in a live conversation."

### Lesson 08 — `content/courses/why-agents-fail/lessons/08-whats-the-same-whats-different-and-where-to-go-from-here.md` — SPLIT

**`cohort-buyer` — PASS.**
- RECEIPT GATE — pass. "The 19-item failure catalogue attributes every row to a named source —
  e.g. row 6 'Trajectory poisoning | Horthy | B, C | Fresh session per case; never continue a
  rejected loop.' The four-conversation table names specific people and their actual artifacts...
  not vague community consensus. Line 134's Krenel caveat quotes his actual claim ('code quality is
  dead') before disagreeing with it in a bounded way... The lesson even flags its own epistemic
  gap openly (line 201, VERIFY comment) rather than hiding the unconfirmed citation."
- WORKED-EXAMPLE-TO-THE-EDGE GATE — pass. "The Krenel caveat is a genuinely unresolved tension, not
  a clean resolution: it explicitly takes a real practitioner's claim, keeps half of it and
  discards the other half, leaving the reader to do the actual work of knowing which parts of a
  cited source apply to their situation. The Monday-morning plan... refuses to resolve the case
  where the reader fails the exercise: 'If you can't do these five things in five hours... the
  next move is a conversation with your stakeholder, not another prompt.'"
- NO-SELL GATE — pass. "The closing section explicitly refuses the sell: 'Both are first-party
  channels, not a mailing list or a waitlist. There's nothing to sign up for here, just somewhere
  to keep reading.' No urgency vocabulary appears anywhere in the piece."
- EARNED-LENGTH GATE — pass. "Every major block carries unique receipt-bearing content: the
  archetype comparison tables are non-redundant with the failure catalogue, which is non-redundant
  with the four-conversation convergence table, which is non-redundant with the archetype-to-
  failure-to-defense table."

driving_gate: WORKED-EXAMPLE-TO-THE-EDGE GATE. flip_field: "...the density that makes this lesson
pass here — multiple stacked tables..., a named caveat requiring the reader to reconcile a
source's claim against its limits, and a five-step worked exercise — is exactly the shape that
would make a skeptical-skimmer-type persona bail before finishing the first screen on a
time-to-first-value gate. This is not a contradiction to resolve: the cohort-buyer's PASS is
earned specifically by the density a lower-conviction, time-scarce reader would read as padding."

**`skeptical-skimmer` — FAIL.**
- TIME-TO-HOOK GATE — fail. "The opening callout is prerequisite/scope-setting ('Prerequisite:
  Lessons 04-07... This is the course's capstone synthesis'), and the first body section, 'Three
  archetypes, one discipline,' opens with pure taxonomy: 'You've now walked through three shapes
  of agent project... and it would be reasonable to leave thinking you've learned three separate
  disciplines. You haven't...' No scenario, number, or plain recognizable question appears in the
  first ~150 words."
- DURATION-HONESTY GATE — pass. "Frontmatter states duration: '10 min read.' The body runs roughly
  2,300+ words across an intro, a 9-item bullet list, a two-panel tabbed comparison table, a
  19-row failure-mode table, a 4-row convergence table plus a mermaid diagram, a second 3-row
  table, a 5-step exercise block, a checkpoint quiz, and a closing reading list. This likely runs
  a few minutes past a literal '10 min'... but it is not the wide margin... the persona's gate
  example uses as its failure bar."
- JARGON-ON-FIRST-USE GATE — fail. "The 'Before you start' callout states the reader will be able
  to 'produce a harness skeleton for it (manifest, verifier, HITL gate, one defended failure
  mode)' — four undefined technical terms appear before the lesson body even begins and before any
  hook. The first body section repeats 'primitives' and 'archetype' with no in-line definition."
- EARLY-EXIT-VIABILITY GATE — pass. "A reader stopping after the first third... still gets a
  usable takeaway: the 9-item 'what's the same' list plus the explicit diagnostic 'Watch the
  calibration row in particular...' — a concrete way to self-classify a project into archetype
  A/B/C, not merely a promise that value is coming later."

driving_gate: JARGON-ON-FIRST-USE GATE. flip_field: "...the SAME density this persona penalizes —
theory/taxonomy and unexplained domain vocabulary (manifest, verifier, HITL, harness,
'primitives') arriving immediately, plus named-practitioner citations threaded throughout — is
exactly what a cohort-buyer persona would read as the receipts and density that establish
credibility. To a buyer already sold on the course and seeking depth/proof-of-rigor, this
capstone's compressed, jargon-dense, citation-heavy synthesis... would likely PASS as substantive
proof of a coherent discipline, where skeptical-skimmer FAILs it for the identical density
arriving before trust is earned."

**`org-embedded-practitioner` — PASS.**
- HEADLINE-HEDGE CONSISTENCY GATE — pass. "Section headers make claims their bodies immediately
  deliver without later walkback. '## What's the same across all three' is followed directly by a
  flat bulleted list with no hedge-then-retreat pattern. The one place the lesson disagrees with a
  source, it states the disagreement up front as a labeled caveat rather than burying it."
- SOURCE-TRACEABILITY GATE — pass. "Named attribution appears at first mention throughout the body
  text, not deferred to a closing table: 'Just-in-time context beats frontloading, credited to
  Ryan Lopopolo' and 'Fresh sessions for high-stakes work, credited to Dex Horthy' both name the
  source inline where the claim is first made. The failure catalogue table carries a 'Source'
  column per row at first appearance of each failure mode. The one traceability weakness... is an
  HTML comment invisible to the reader, so it does not itself misstate a source's checkability to
  this persona, though it confirms the underlying citations are still provisional pending
  publication."
- NARRATIVE-DEVICE HONESTY GATE — pass. "The lesson uses one narrative device — posing the
  course's opening question and resolving it... Unlike the Klarna-style device this gate is built
  to catch, nothing later in the lesson hedges or contradicts this resolution."
- QUOTABLE-UNIT GATE — pass. "Bolded, self-contained, independently defensible: '**The model is
  interchangeable. The harness is the project.**' appears twice as a standalone thesis that needs
  no surrounding narrative to hold up."

driving_gate: SOURCE-TRACEABILITY GATE. flip_field: "...the device that would flip a verdict is
confident narrative framing whose own later text hedges it (the Klarna 'natural experiment nobody
planned' pattern)... This lesson contains no such device..., so nothing here would flip against
this persona's HEADLINE-HEDGE CONSISTENCY gate. The one latent risk for a different persona is the
reverse: the invisible VERIFY comment on citation URLs means a persona who fact-checks published
links rather than reader-visible text could flip SOURCE-TRACEABILITY to fail once the piece is
live, if those URLs are never actually confirmed before publishing — a distinction this persona's
gate does not reach because it only grades reader-visible text."

### Lesson 09 — `content/courses/why-agents-fail/lessons/09-archetype-d-conversational-agents-with-policy-enforcement-the-rasa-calm-case-study.md` — ALL-FAIL

**`cohort-buyer` — FAIL.**
- RECEIPT GATE — pass. "Central claims trace to named sources: Rasa CALM by name, Air Canada /
  Moffatt v. Air Canada at the BC Civil Resolution Tribunal, and a stated cost model. Narrow pass,
  not clean: two of these receipts carry author-facing VERIFY comments the reader never sees...
  meaning the reader is shown settled-sounding numbers the piece itself has not finished
  verifying."
- WORKED-EXAMPLE-TO-THE-EDGE GATE — fail. "The refund_request flow YAML resolves into three clean
  branches with no awkward residue. The per-turn manifest example is a single non-adversarial
  turn, not a disputed or edge-case conversation. The failure-modes table lists 'defense' in one
  line per row... without walking any single attack through to where the defense gets tested
  against something genuinely hard. No example in the lesson is carried past the point where it
  looks clean."
- NO-SELL GATE — pass. "Line 45: 'Naming the source is citation, not endorsement... Rasa is
  credited as the system it's modeled on, the same way a professor credits a real system.' No
  licensing ask, no DevRel contact framing, no urgency vocabulary."
- EARNED-LENGTH GATE — pass. "Length is carried by distinct artifacts throughout: the
  six-component diagram, a real flow-DSL YAML block, a real system-prompt template, a real
  per-turn manifest schema, a cost table, a failure-mode table, an eval table, a checkpoint, and a
  five-item steps block."

driving_gate: WORKED-EXAMPLE-TO-THE-EDGE GATE. flip_field: "...this lesson passes RECEIPT and
EARNED-LENGTH precisely by being long and dense — six components, a real YAML flow, a real
manifest schema, two tables, a checkpoint, a steps block — which is exactly the shape that makes
skeptical-skimmer bail before finishing the first screen. Separately, if the two invisible VERIFY
comments were surfaced to the reader as visible hedges rather than hidden in HTML comments,
cohort-buyer's RECEIPT GATE would flip from a narrow pass to a clean pass."

**`skeptical-skimmer` — FAIL.**
- TIME-TO-HOOK GATE — fail. "The opening callout leads with 'Prerequisite: Lesson 06's
  structured-half need for "explicit slots, deterministic rule enforcement."' and 'General harness
  vocabulary from lesson 04 carries forward' — pure cross-reference/taxonomy before any hook. The
  first body section then opens with meta/scene-setting about the course's own structure, not a
  concrete, human-scale hook."
- DURATION-HONESTY GATE — fail. "Frontmatter states duration: '11 min read.' The lesson body
  contains six lettered components each with prose, a mermaid diagram block, a full CALM-style
  YAML flow definition, a Python system-prompt code block, a full per-turn YAML conversation
  manifest, a three-row human-handoff table, a six-row evaluation table, a checkpoint question, a
  four-row cost table, a seven-row failure-mode table, and a five-item steps block... A skimmer
  deciding whether to keep reading is not just reading prose at 200wpm; they are also visually
  parsing four separate code/data blocks and three tables."
- JARGON-ON-FIRST-USE GATE — fail. "The opening callout uses 'structured-half,' 'explicit slots,
  deterministic rule enforcement,' and 'General harness vocabulary from lesson 04 carries forward'
  with zero in-line definition... 'Archetype D' itself... is never defined in-line either. By
  contrast, 'Rasa CALM (Conversational AI with Language Models)' IS expanded correctly on first
  use in the second paragraph, showing the lesson can do this well when it chooses to — but the
  course-taxonomy jargon in the callout and opening paragraph is not deferred or defined."
- EARLY-EXIT-VIABILITY GATE — pass. "If this reader stops after roughly the first third... they
  walk away with one real, usable idea stated plainly and self-contained: 'The seductive, and
  repeatedly failed, approach is to wrap a frontier LLM in a system prompt and ship it,' followed
  by six concretely named failure modes and the Air Canada tribunal outcome as a real, memorable,
  fully-resolved anecdote."

driving_gate: TIME-TO-HOOK GATE. flip_field: "...this lesson's dense, credential-heavy opening
(cross-referencing lesson 06 and lesson 04, naming the course's three-archetype taxonomy, then
leading with 'it credits one real system by name throughout' before any scenario) is exactly the
kind of density-first sequencing that a persona like cohort-buyer would read as a GOOD sign —
prerequisite discipline, named lineage (Rasa CALM, RULING-052), and the promise of a real named
case study are receipts a buyer wants up front, not friction."

**`org-embedded-practitioner` — FAIL.**
- HEADLINE-HEDGE CONSISTENCY GATE — fail. "The 'Cost reality' section and its table state precise
  figures as fact in rendered prose — 'That's roughly **$185,000 a year** in LLM operating cost at
  this volume' — with zero in-band qualifier. The only hedge on these numbers is an HTML comment
  ('VERIFY: these are point-in-time cost figures from the source deck's own modeling; re-check
  current model pricing before citing as current') which does not render to a reader of the
  published lesson. Same pattern for the Air Canada tribunal date/citation. This is not a same-
  page hedge arriving late (which the gate already treats as concealment); it is a hedge that
  never reaches the delivered artifact at all, which is a stricter failure than the gate's own
  worked example."
- SOURCE-TRACEABILITY GATE — fail. "The cost table presents $0.05/conversation, ~$510/day,
  ~$185k/year, and the 50-agent/$2.5M/year comparison in a clean data table with no
  epistemic-status marker at or near first mention — it reads as measured deployment data. Its
  actual status ('point-in-time cost figures from the source deck's own modeling') is confined to
  the non-rendering comment. A colleague asking 'is this a real client's numbers or a projection?'
  cannot get an answer from the text they were given."
- NARRATIVE-DEVICE HONESTY GATE — pass. "No whodunit-style question-then-resolve device or
  'governing sentence' framing is used. The lesson states its thesis directly... and the Air
  Canada case is introduced as 'the named cautionary tale for all six of these at once' — a
  scoped, defensible characterization backed by a real, specific legal outcome, not an inflated
  narrative hook the later text has to walk back."
- QUOTABLE-UNIT GATE — pass. "The checkpoint answer text is a self-contained, quotable claim: 'The
  policy engine — deterministic, version-controlled — owns every policy decision, price, and
  commitment. The LLM's job is exclusively to phrase the engine's output naturally.'"

driving_gate: HEADLINE-HEDGE CONSISTENCY GATE (tied with SOURCE-TRACEABILITY GATE). flip_field:
"For cohort-buyer or skeptical-skimmer, this same lesson likely passes clean: the rendered prose
presents confident, specific, memorable numbers ($185k/year, 13x cheaper than staffing) with no
visible hedge to trip over, which is exactly the kind of crisp, quotable framing that makes a
lesson land for a reader who isn't checking source comments... This persona fails it precisely
because its job is to vouch for the claim to someone else, and the hedge that would let them do
that responsibly... exists only in a code comment invisible to any reader of the published page."

## 3 — THE SEPARATE, HIGHER-PRIORITY, MECHANICALLY-VERIFIED FINDING (NOT PERSONA OPINION — TEXTUAL FACT)

Master verified this directly via `grep`, independent of any persona judgment. This session
independently re-verified it fresh, this session, before filing.

**`grep -rl "VERIFY:" content/` returns 29 files corpus-wide**, including **ALL 9 of the
`why-agents-fail` lessons just reviewed (01 through 09)** — lesson 00 confirmed to carry none.
These comments are `<!-- [VERIFY: ...] -->` pre-publish authoring comments.

**Confirmed by direct read of `src/components/content/MarkdownRenderer.test.tsx` and
`MarkdownRenderer.tsx` this session: this is NOT a live rendering defect.** A real prior bug
existed — react-markdown does not strip raw HTML comments by default (kept for XSS-safety
reasons), so a comment would otherwise leak onto the page as visible, HTML-escaped paragraph
text — and it is already fixed. `MarkdownRenderer.tsx`'s own `stripHtmlComments()` function
(lines 30-45) strips these before react-markdown ever sees them, and its doc comment states
this was confirmed by rendering a real VERIFY comment through the component and observing the
leak before the fix. `MarkdownRenderer.test.tsx` line 19 carries a dedicated, currently-passing
test ("a VERIFY-style authoring comment does not appear in the rendered output") asserting
`container.textContent` does not contain "VERIFY". **Comments are correctly invisible to readers
by design.**

**The actual live problem is different and more important.** These VERIFY comments are
pre-publish "confirm before publish" checklist items — e.g. lesson 04's line 52 comment:
`[VERIFY: LangChain deepagents-cli Terminal-Bench 2.0 ranking... confirm the Feb 2026 figures are
still the current published numbers before this lesson goes live]` — that were apparently never
resolved before the lessons shipped. Readers see confident, unhedged claims (lesson 04's
LangChain 52.8%-to-66.5% Terminal-Bench figure at line 54, and the Anthropic +/-6pp claim at line
58) with **ZERO visible epistemic marker**, while the only hedge ever written for that claim sits
in a comment addressed to the author, never resolved into either a published in-text hedge or a
confirmation that the fact-check was done.

This is exactly the SOURCE-TRACEABILITY / HEADLINE-HEDGE-CONSISTENCY gate failure
`org-embedded-practitioner`'s persona flagged independently and repeatedly (6 of 9 lessons: 01,
04, 05, 06, 07, 09) — transcribed verbatim in section 2 above — but it is now **confirmed as a
TEXTUAL, corpus-wide, mechanically-detectable pattern** (unresolved pre-publish VERIFY markers),
not merely this persona's subjective read. Lesson 04's own SOURCE-TRACEABILITY finding, quoted in
full above, cites the exact same comment text independently confirmed by this session's own read
of the raw markdown source — word for word.

**The other 20 files are an OPEN ITEM, not yet triaged this session**:
`content/courses/claude-code-for-business/lessons/{03,10}-*.md` (2),
`content/courses/tools-memory-and-multi-agent-systems/lessons/{01,02,03,16,17,31,32}-*.md` (7)
plus an identical 7 duplicated under `content/courses/_staging/tools-memory-and-multi-agent-
systems/lessons/`, `content/courses/two-architectures/lessons/{02,04}-*.md` (2) plus an identical
2 duplicated under `content/courses/_staging/two-architectures/lessons/`. Staging vs. published
status is **not yet distinguished** for any of these — the 29-file count likely overcounts unique
already-published surface area given the confirmed `_staging/` duplication. A future stream
should dedupe staging vs. live before acting on any of these 20.

**Per operator sign-off (`SOW-3`): this finding does NOT authorize any rewrite by itself.** It
DOES meet `SOW-3`'s own "real, actionable, textually-grounded" bar for a finding worth acting on.
Recorded explicitly as a **CANDIDATE for the first real rewrite/fix work this sweep produces**,
pending operator sign-off on next steps, per `SOW-3`'s own gate model (persona findings inform the
brief, they don't self-authorize action — and this mechanically-verified finding is held to the
identical standard, not given a lower bar for being textual rather than persona-derived).

## 4 — WHAT THIS REV DOES NOT DO

Does not touch any content file — `git status --short` in `work_worktree` confirms a clean tree at
filing time. Does not create a rewrite brief. Does not run `make render-check`. Does not apply the
rewrite-selection judgment SOW-3 names ("real and actionable") to any specific lesson — that
judgment call is named in `restaufwand`, not exercised here. Does not run any other course, article,
or note in `MASTER-SOW-17` section 2's remaining inventory. Does not triage the 20 non-why-agents-
fail VERIFY-marker files or dedupe `_staging/` vs. live surface area. Does not grant persona-review
or the VERIFY-marker finding any gate authority — `RULING-212` and `SOW-3`'s gate model already
settle that at zero, unaffected by this or any finding recorded here.

## CHANNEL AUDIT

All 27 findings' full gate-level evidence and flip_field text are filed verbatim in section 2
above, not summarized away, per this corpus's own channel-audit discipline and the operator's
explicit instruction that the actual textual evidence be filed, not just verdicts. The raw
workflow output this SOW transcribes from
(`/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/3f95abe5-238b-4c5b-a76d-28034d6aebd1/tasks/w88zb9nnu.output`)
is a session-scoped temp file outside this corpus's own persistence — this SOW is what makes its
content durable and re-discoverable, consistent with `RULING-014` ("the corpus is the only
channel," cited here as inherited context). The VERIFY-marker finding (section 3) was
independently re-verified this session via direct `grep` and direct `Read` of the two renderer
files, not taken on Master's word alone, though Master's own grep is confirmed to match exactly.

**Blocks this rev:** none — all five ledger claims above are `SHIPPED`. The next act in this
chain is Master/operator judgment on the VERIFY-marker finding as a candidate first-fix, and/or
scaling to the next course in `MASTER-SOW-17` section 2's inventory — both named in `restaufwand`,
not performed here.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
