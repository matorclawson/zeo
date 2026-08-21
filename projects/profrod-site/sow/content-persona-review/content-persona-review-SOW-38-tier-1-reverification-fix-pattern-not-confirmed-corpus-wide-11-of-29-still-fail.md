---
sow: content-persona-review
project: profrod-site
rev: a
n: 38
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 37
status: RULING-REQUESTED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "RULING-214 section 1(1) and content-persona-review-SOW-6 section 3, both binding:
  'the Tier-1 re-verification persona-review pass will actually run — all 3 blind personas,
  re-tested against the 29 shipped Tier-1 lessons, filed as its own SOW in the
  content-persona-review chain on completion. The prior \"proceed with Tier-2/3\" instruction is
  ruled to not retroactively satisfy this precondition' (RULING-214 s1); 're-run persona-review
  (all three personas, blind, same mechanism as every prior pass in this chain) on those same 29
  lessons to CONFIRM the fix pattern actually flips skeptical-skimmer to pass without costing
  cohort-buyer's or org-embedded-practitioner's existing pass. This confirmation is NOT assumed —
  it is explicitly required' (SOW-6 s3). This SOW is that pass, dispatched to the
  content-persona-review stream this session, run for real against on-disk content rather than
  inferred as already-satisfied."
resolved_by: "UNRESOLVED — the confirmation this pass was chartered to produce did NOT land clean.
  18 of 29 Tier-1 lessons are CONFIRMED SAFE (skeptical-skimmer now passes, cohort-buyer and
  org-embedded-practitioner both retain their prior pass). 11 of 29 do NOT confirm: 9 of those 11
  received an actual hook-fix commit but skeptical-skimmer still FAILS post-fix (the fix pattern
  did not flip the gate it targeted), and 2 of those 11 (both nebius-token-factory-in-production
  lessons) never received any hook-fix commit at all — a coverage gap, not a fix-pattern failure.
  Within the 18 flipped lessons, 2 show the EXACT regression SOW-6 s3 designed this pass to catch:
  skeptical-skimmer now passes, but a previously-passing persona (cohort-buyer on
  transformation-tracker-with-claude-code/09, org-embedded-practitioner on
  tools-memory-and-multi-agent-systems/04) now fails. Net: 16 of 29 are fully confirmed safe by
  this pass's own strict reading (all three personas pass, matching or improving on baseline);
  13 of 29 need a second look before Tier-2/3 can proceed on any course containing one of them,
  per RULING-214's own conformance clause. Escalated rather than silently absorbed, per this
  chain's own non-inference discipline (RULING-214 s0's own citation of SOW-16's precedent)."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: 88f92ae
last_head_work_repo: 9b08b26
done_when: "satisfied by filing this record. The next act is a ruling on how to treat the 13
  not-fully-confirmed lessons before any Tier-2/3 course containing one of them (notably
  two-architectures, one of RULING-214's 3 blocked courses, whose sole Tier-1 lesson
  07-the-cost-of-stochastic-planning.md is in the not-confirmed set) is allowed to proceed under
  RULING-214's conformance clause."
restaufwand: "13 of 29 Tier-1 lessons not fully confirmed by this pass (9 fix-pattern-did-not-flip,
  2 fix-never-shipped, 2 fix-cost-another-persona) — none edited by this SOW, all flagged for a
  second look per the task's own explicit instruction not to fix them here. The operator/Master
  ruling on what 'CONFIRMED SAFE corpus-wide' requires before Tier-2/3 proceeds on a course
  containing a not-confirmed lesson — specifically two-architectures, whose SOW-37 per-course brief
  is already RULING-REQUESTED and would need to account for this finding. The 2
  nebius-token-factory-in-production lessons still awaiting their original Tier-1 hook fix (never
  shipped, no commit found). Tier-2's 48 per-course briefs and Tier-3's 62 lessons, both still
  blocked on matters upstream of this SOW's own scope, unchanged."
ledger:
  - claim: 29-lesson-scope-verified-against-sow-5-section-4-not-transcribed-from-spawn-message
    state: SHIPPED
    commit: "n/a — read-only verification, no content file touched"
    check: "The 29-lesson Tier-1/Category-A list in this session's spawn message was independently
      re-read against content-persona-review-SOW-5 section 4's own authoritative list (grep +
      direct read of that section this session) before any persona pass was dispatched. Match
      confirmed exact: same 9 courses, same lesson filenames, same 2+3+1+15+2+1+2+2+1=29 count. All
      29 files independently verified present on disk in work_worktree via a bash existence loop
      before dispatch (output: 'ALL 29 FILES PRESENT')."
    gate: "direct read of SOW-5 section 4 this session, cross-checked line-by-line against the
      spawn message's transcription; a 29-item bash file-existence check against work_worktree,
      zero missing"
  - claim: three-blind-persona-passes-run-per-skill-m2-mechanism-not-single-context-sequential
    state: SHIPPED
    commit: "n/a — read-only analysis, no content file touched"
    check: "Read .claude/skills/persona-review/SKILL.md and its 3 personas/*.md files in full before
      dispatch. Per the skill's own M2 mechanism ('a single long-running session... cannot choose
      to ignore that context faithfully... spawn a separate, isolated agent per persona'), 3
      separate, isolated Agent tool invocations were launched in the SAME message (concurrent,
      background), one per persona, each covering all 29 lessons for that persona only. No agent
      saw another persona's verdict, content-lint's score, or any prior persona-review finding for
      these files — each was given only the raw lesson files and its one persona profile. This
      satisfies M2's 'three separate spawns, none of which can see the other two's output... before
      filing its own verdict' requirement; assembly (this SOW) happened only after all 3 completed
      independently."
    gate: "direct read of SKILL.md's M2 section this session; 3 Agent tool calls issued in one
      message with run_in_background:true, each prompt instructing the persona to read ONLY its
      own profile file and the raw lesson files, explicitly forbidding it from searching for or
      reading other persona-review output"
  - claim: synthesis-arithmetic-checked-against-raw-per-lesson-data-not-agent-summary-claims
    state: SHIPPED
    commit: "n/a — read-only synthesis, no content file touched"
    check: "Per this task's own explicit warning (SOW-5's own chain has a documented precedent of a
      synthesis agent's miscount caught only by checking raw data directly), the per-lesson verdicts
      were NOT taken from each agent's own prose summary line. Instead, all 29×3=87 individual
      per-lesson verdicts were transcribed directly from each agent's structured per-lesson output
      block into a python3 script (crosstab.py), and the cross-tab was computed programmatically:
      skeptical-skimmer 18 pass/11 fail, cohort-buyer 27 pass/2 fail, org-embedded-practitioner 27
      pass/2 fail — all independently summed by python3, matching each agent's own stated tally
      (skeptical-skimmer's own summary said '18 pass / 11 fail'; cohort-buyer's own summary said
      '28 of 29... 1 fails' which the raw-data recount corrects to 27 pass/2 fail — see next claim).
      16+11+2=29 confirmed by the script's own assertion and printed counts, re-verified by direct
      inspection of this SOW's own body tables below."
    gate: "python3 script run this session against a manually-transcribed 29×3 verdict table built
      directly from each agent's structured per-lesson blocks (not their prose summaries), output
      captured and cross-checked line-by-line against this SOW's section 2 tables before filing"
  - claim: cohort-buyer-agents-own-summary-tally-miscounted-caught-by-raw-data-check-not-repeated
    state: SHIPPED
    commit: "n/a — a caught-and-corrected finding, no content file touched"
    check: "The cohort-buyer sub-agent's own prose summary stated '28 of 29 lessons pass; 1 fails'
      (transformation-tracker/09 only). Direct inspection of that same agent's own structured
      per-lesson blocks shows a SECOND fail not carried into its summary count:
      langgraph-agent-orchestration/06-multi-tool-agent-systems.md is explicitly marked
      'verdict: fail' in that agent's own per-lesson block (driving_gate:
      WORKED-EXAMPLE-TO-THE-EDGE GATE, 'the absence of any actually-observed failure... is the
      exact tell of thin practitioner content this persona is trained to notice and penalize').
      The correct cohort-buyer tally, from raw per-lesson data, is 27 pass / 2 fail, not 28/1. This
      is exactly the failure mode this task's own instructions warned against repeating (SOW-5's
      synthesis-miscount precedent) — caught here by reading each per-lesson block directly rather
      than trusting the sub-agent's own final-paragraph count."
    gate: "direct re-read of the cohort-buyer agent's own per-lesson block for
      langgraph-agent-orchestration/06-multi-tool-agent-systems.md, contradicting that same agent's
      own summary paragraph; python3 recount of all 29 raw per-lesson verdicts confirming 27/2 as
      correct"
  - claim: 16-of-29-fully-confirmed-safe-all-three-personas-pass-fix-pattern-held-clean
    state: SHIPPED
    commit: "n/a — a finding, no content file touched"
    check: "16 of 29 Tier-1 lessons show skeptical-skimmer PASS, cohort-buyer PASS, and
      org-embedded-practitioner PASS in this session's blind re-run — the exact outcome SOW-6 s3
      required to call the fix pattern proven. Full list: agentic-coding-with-cursor/06,
      agentic-coding-with-cursor/08, nvidia-nim-in-production/03,
      tools-memory-and-multi-agent-systems/05, /08, /13, /15, /17, /19, /21, /22, /24, /26, /27,
      /32, transformation-tracker-with-claude-code/10. These 16 are CONFIRMED SAFE by this pass;
      no further re-verification needed on them before any course containing ONLY these lessons
      among its Tier-1 set proceeds to Tier-2/3, per RULING-214's conformance clause."
    gate: "python3 crosstab script's own 'CONFIRMED SAFE' filter (skeptical=='pass' and
      cohort=='pass' and org=='pass'), printed count 16, list cross-checked by hand against each
      of the 3 raw agent outputs' per-lesson blocks"
  - claim: 9-of-29-fix-pattern-did-not-flip-skeptical-skimmer-despite-a-real-hook-fix-commit-shipping
    state: SHIPPED
    commit: "n/a — a finding, no content file touched, escalated not fixed per task instruction"
    check: "9 lessons received an actual hook-fix commit (verified by git log grep for
      'hook|tier-1|persona-review' in each file's history, all returning >=1 matching commit) but
      skeptical-skimmer STILL fails in this blind re-run, meaning the fix pattern named in SOW-6 s2
      ('move the concrete scenario/example ahead of any prerequisite callout... define first-use
      jargon inline') did not flip the gate it targeted on these 9: langgraph-agent-orchestration/01
      (commit 439e1fa), /02 (439e1fa), /06 (439e1fa), tools-memory-and-multi-agent-systems/12
      (34445b6), /14 (34445b6), two-architectures/07 (6142a31), zeo-itam-autumn-2026/02 (368d6ae,
      live-course sign-off already filed per SOW-12/16), /04 (368d6ae, same), why-agents-fail/08
      (d45bd47). cohort-buyer and org-embedded-practitioner still pass on 8 of these 9 (baseline
      held); langgraph-agent-orchestration/02 additionally shows org-embedded-practitioner now
      FAILING (see next claim) — a second, compounding finding on that one lesson. Root cause not
      diagnosed here (out of this SOW's read-only scope) — several of skeptical-skimmer's own
      per-lesson notes suggest these are prerequisite-gated, mid-sequence, or code-first lessons
      where the persona's own flip_field notes the density that fails it is exactly what the other
      two personas reward, i.e. these may be lessons where SOW-6's uniform fix pattern was the
      wrong tool for this specific structural shape, not merely under-applied."
    gate: "git log --oneline -- <path> | grep -ic 'hook|tier-1|persona-review' run against each of
      the 11 not-fully-confirmed lessons individually, confirming exactly 9 have >=1 matching
      commit and 2 (both nebius lessons) have zero, cross-checked against skeptical-skimmer's own
      per-lesson verdict blocks"
  - claim: 2-of-29-never-received-the-tier-1-fix-at-all-nebius-token-factory-both-lessons
    state: SHIPPED
    commit: "n/a — a finding, no content file touched"
    check: "nebius-token-factory-in-production/01-what-token-factory-actually-is-and-the-honest-
      state-of-its-catalog.md and /02-the-cost-latency-decision-framework-when-open-models-beat-a-
      frontier-api.md both fail skeptical-skimmer in this re-run, but git log for both files shows
      ZERO commits matching 'hook', 'tier-1', or 'persona-review' — only an unrelated
      stale-cross-reference fix (f287436) and the course's original authoring commit (97ec46d).
      This is DIFFERENT from the 9-lesson finding above: these 2 were never rewritten under SOW-6's
      Tier-1 authorization at all, despite being members of the 29-lesson Category-A/Tier-1 set
      this pass was chartered to re-verify. This is a coverage gap in the prior rewrite-dispatch
      work, not a fix-pattern failure — flagged here because this pass's own scope is read-only
      re-verification, not diagnosis of why a prior act didn't happen."
    gate: "git log --oneline -- <path> | grep -ic 'hook|tier-1|persona-review' for both nebius
      lesson paths, both returning 0, contrasted against the same check returning >=1 for all other
      27 lessons in the 29-lesson set"
  - claim: 2-of-29-show-the-exact-regression-sow-6-chartered-this-pass-to-catch
    state: SHIPPED
    commit: "n/a — the central finding this SOW exists to surface, no content file touched"
    check: "Two lessons show skeptical-skimmer now PASSING (the fix pattern's intended effect)
      while a persona that passed at baseline now FAILS — precisely the tradeoff SOW-6 s3 named as
      not-assumed and requiring this re-test:
      (1) tools-memory-and-multi-agent-systems/04-the-agent-loop-tool-calling-mcp-and-the-shift-
      from-reasoning-to-acting.md — skeptical-skimmer PASS (driving_gate: DURATION-HONESTY GATE,
      not directly the hook gate SOW-6 targeted), cohort-buyer PASS, org-embedded-practitioner now
      FAIL (driving_gate: NARRATIVE-DEVICE HONESTY GATE — the tool-poisoning lab's 'capability and
      obedience-to-injection scale together' claim is judged to outrun what an n=3-models,
      single-prompt-variant test can support, per that agent's own evidence field).
      (2) transformation-tracker-with-claude-code/09-nine-more-weeks-the-same-loop-at-scale.md —
      skeptical-skimmer PASS (driving_gate: TIME-TO-HOOK GATE, the exact gate SOW-6's fix pattern
      targets — this is the clean confirmed-flip case), cohort-buyer now FAIL (driving_gate:
      RECEIPT GATE — the lesson's two named failure modes are judged asserted rather than sourced
      to any case, study, or number, and its worked example is a summary-reference to Lesson 5's
      example rather than a new one), org-embedded-practitioner still PASS. Neither lesson is
      edited by this SOW. Both are flagged, per this task's explicit instruction, for separate,
      subsequent judgment-call work rather than silently treated as fine or fixed here."
    gate: "direct re-read of org-embedded-practitioner's own per-lesson evidence field for
      tools-memory/04 and cohort-buyer's own per-lesson evidence field for transformation-tracker/09,
      both confirming a FAIL verdict with a named driving_gate and quoted evidence, cross-checked
      against the python3 crosstab's own 'COST FOUND' filter output"
  - claim: two-architectures-blocked-course-directly-implicated-sow-37s-brief-may-need-revision
    state: SHIPPED
    commit: "n/a — a cross-reference finding, no content file touched"
    check: "two-architectures-07-the-cost-of-stochastic-planning.md is that course's ONLY Tier-1
      lesson (SOW-5 section 4's Category-A list has exactly 1 entry for two-architectures) and is
      in this pass's 9-lesson 'fix-pattern-did-not-flip' set: skeptical-skimmer still FAILS
      post-fix (driving_gate: TIME-TO-HOOK GATE — the CrowdStrike/ClawHub cold open is judged to
      read as 'an abstract third-party industry statistic... not a human-scale scenario the reader
      personally recognizes,' and the lesson additionally requires Lesson 06 as a stated
      prerequisite). two-architectures is one of RULING-214's 3 fully-blocked courses, and its
      per-course Tier-2 ownership brief was JUST filed this session as content-persona-review-SOW-37
      (status RULING-REQUESTED, awaiting operator approve/override), independently of this SOW.
      RULING-214's conformance clause requires BOTH the re-verification pass (this SOW) AND the
      per-course brief (SOW-37) to close before any Tier-2/3 edit proceeds on that course — this
      SOW's finding on 07 is relevant input SOW-37's operator decision may need to account for,
      flagged here rather than silently left for a future reader to cross-reference unprompted."
    gate: "direct cross-check of SOW-5 section 4's two-architectures entry (1 lesson: 07) against
      this pass's own 9-lesson not-flipped list; direct read of SOW-37's existence and status via
      sow-lint --locate output at filing time"
  - claim: zero-content-files-touched-read-only-pass-confirmed-clean-tree-at-filing
    state: SHIPPED
    commit: "n/a — the gate this claim itself verifies"
    check: "git status --short in work_worktree at filing time shows only 'M ruling-index.md' in
      the SOW/org repo (an unrelated concurrent index update, not a content-persona-review file)
      and a fully clean work_worktree (profrod-site) tree at HEAD 9b08b26 — the same HEAD this
      pass's own agents read from. No lesson file, no persona profile file, no skill file was
      edited by this task. All 87 persona-passes and the synthesis were read-only, exactly as this
      task's own instructions required ('This is read-only analysis. Do NOT edit any content
      file.')."
    gate: "git -C work_worktree status --short at filing time, showing a clean tree; git -C
      work_worktree rev-parse HEAD matching 9b08b26 both before dispatch and at filing"
---

# CONTENT-PERSONA-REVIEW SOW-38 — Tier-1 re-verification pass run for real: fix pattern CONFIRMED on 16/29, NOT confirmed on 13/29 (9 unflipped despite a real fix commit, 2 never fixed, 2 cost a previously-passing persona)

**Created:** 2026-08-21 · **Status:** `RULING-REQUESTED` · **Execution model: AGENT** (per this
stream's own spawn instructions).

## 0 — WHAT THIS SOW IS

The Tier-1 re-verification persona-review pass `RULING-214` section 1(1) and `SOW-6` section 3
both required to actually run, not be inferred as already satisfied. All 3 blind personas
(`skeptical-skimmer`, `cohort-buyer`, `org-embedded-practitioner`) were re-run, per the
`persona-review` skill's own M2 blind-execution mechanism (3 separate, isolated agent spawns, none
seeing another's verdict), against the current on-disk text of all 29 shipped Tier-1 lessons. This
is read-only analysis — `git status --short` in `work_worktree` at filing time confirms a clean
tree, zero content files touched.

**Headline finding: the confirmation SOW-6 required did NOT land clean corpus-wide.** 16 of 29
lessons are fully confirmed (all three personas pass). 13 of 29 are not — see section 2.

## 1 — METHOD

Read `SKILL.md` and all 3 `personas/*.md` files in full before dispatch. Re-verified the 29-lesson
scope against `SOW-5` section 4 directly (not the spawn message's own transcription) — exact match,
all 29 files confirmed present on disk. Dispatched 3 separate `Agent` tool calls in one message,
`run_in_background: true`, one per persona, each told to read ONLY its own profile file and the raw
lesson files, explicitly forbidden from searching for or reading any other persona's output,
content-lint's score, or any prior persona-review finding — satisfying the skill's own M2
requirement that blindness is enforced by what's put in front of the pass, not by an instruction to
ignore something already in context.

All 87 per-lesson verdicts (29 lessons × 3 personas) were transcribed directly from each agent's
structured per-lesson output block — not from that agent's own prose summary — into a `python3`
cross-tab script, per this task's own explicit warning about `SOW-5`'s documented
synthesis-miscount precedent. **That check caught a real miscount in this session's own inputs**:
the `cohort-buyer` agent's summary paragraph claimed "28 of 29 pass, 1 fails," but its own
per-lesson block for `langgraph-agent-orchestration/06-multi-tool-agent-systems.md` is marked
`verdict: fail` — a second fail its own summary dropped. The corrected, raw-data tally is
**cohort-buyer: 27 pass / 2 fail**, not 28/1. This SOW's own synthesis uses the corrected number
throughout, catching the exact failure mode `SOW-5`'s own chain already flagged rather than
repeating it.

**Raw per-persona tallies (29 lessons each), confirmed by `python3`, not narrated:**

| Persona | Pass | Fail |
|---|---|---|
| skeptical-skimmer | 18 | 11 |
| cohort-buyer | 27 | 2 |
| org-embedded-practitioner | 27 | 2 |

## 2 — THE CROSS-TAB (16 + 11 + 2 = 29, verified by script)

**16 lessons — CONFIRMED SAFE (all three personas pass; fix pattern held clean):**
`agentic-coding-with-cursor/06-review-diffs-like-a-pr.md`,
`agentic-coding-with-cursor/08-when-the-agent-gets-it-wrong.md`,
`nvidia-nim-in-production/03-embeddings-and-reranking-for-retrieval.md`,
`tools-memory-and-multi-agent-systems/05-two-capstone-projects-...md`, `/08-cli-wrappers-...md`,
`/13-managing-context-at-scale-...md`, `/15-building-a-react-agent-...md`,
`/17-advanced-planning-patterns-...md`, `/19-the-memory-taxonomy-...md`,
`/21-file-based-and-reflexive-memory-...md`, `/22-memory-architecture-archetypes-...md`,
`/24-file-based-and-vector-memory-...md`, `/26-hardening-agent-memory-...md`,
`/27-the-wrong-mental-model-...md`, `/32-architectural-hindsight-...md`,
`transformation-tracker-with-claude-code/10-the-graduation-gate-...md`.

**9 lessons — fix commit shipped, but skeptical-skimmer STILL FAILS (fix pattern did not flip the
gate it targeted):** `langgraph-agent-orchestration/01-get-started-...md` (commit `439e1fa`),
`/02-state-as-a-typed-contract-...md` (`439e1fa` — **also now fails org-embedded-practitioner, see
below**), `/06-multi-tool-agent-systems.md` (`439e1fa` — **also now fails cohort-buyer, see
below**), `tools-memory-and-multi-agent-systems/12-architecture-patterns-...md` (`34445b6`),
`/14-from-reactive-loops-...md` (`34445b6`), `two-architectures/07-the-cost-of-stochastic-
planning.md` (`6142a31` — **the sole Tier-1 lesson in one of RULING-214's 3 blocked courses**),
`zeo-itam-autumn-2026/02-first-contact.md` (`368d6ae`, live-course, sign-off already filed),
`/04-the-harness-at-work.md` (`368d6ae`, same), `why-agents-fail/08-whats-the-same-...md`
(`d45bd47`). cohort-buyer and org-embedded-practitioner still pass on 8 of these 9 — baseline held
even though skeptical-skimmer didn't flip.

**2 lessons — NO fix commit ever shipped (coverage gap, not a fix-pattern failure):**
`nebius-token-factory-in-production/01-what-token-factory-actually-is-...md`,
`/02-the-cost-latency-decision-framework-...md`. `git log` for both shows zero commits matching
`hook`/`tier-1`/`persona-review` — only an unrelated stale-cross-reference fix and the course's
original authoring commit. These were never rewritten under `SOW-6`'s Tier-1 authorization.

**2 lessons — THE REGRESSION THIS PASS EXISTS TO CATCH (skeptical-skimmer now passes, a
previously-passing persona now fails):**
- `tools-memory-and-multi-agent-systems/04-the-agent-loop-tool-calling-mcp-and-the-shift-from-
  reasoning-to-acting.md` — skeptical-skimmer PASS (driving gate: DURATION-HONESTY, not the hook
  gate itself), cohort-buyer PASS, **org-embedded-practitioner now FAILS** (driving gate:
  NARRATIVE-DEVICE HONESTY — the tool-poisoning lab's "capability and obedience-to-injection scale
  together" claim is judged to outrun what its own n=3-models, single-prompt-variant test
  supports).
- `transformation-tracker-with-claude-code/09-nine-more-weeks-the-same-loop-at-scale.md` —
  skeptical-skimmer PASS (driving gate: TIME-TO-HOOK, the exact gate the fix pattern targets — a
  clean confirmed flip), **cohort-buyer now FAILS** (driving gate: RECEIPT — its two named failure
  modes are judged asserted rather than sourced, and its "worked example" is a reference back to
  Lesson 5's rather than a new one), org-embedded-practitioner still PASS.

## 3 — WHY THIS MATTERS FOR THE 3 BLOCKED TIER-2/3 COURSES

`two-architectures` is one of `RULING-214`'s 3 fully-blocked courses. Its per-course Tier-2
ownership brief was filed this same session as `content-persona-review-SOW-37`
(`RULING-REQUESTED`, awaiting operator approve/override), independently of this pass.
`RULING-214`'s conformance clause requires BOTH the re-verification pass (this SOW) AND the
per-course brief (`SOW-37`) to close before any Tier-2/3 edit proceeds on that course. This pass's
finding — that `two-architectures/07`, that course's only Tier-1 lesson, does NOT confirm clean —
is relevant input to the operator's pending `SOW-37` decision, flagged here rather than left for a
future reader to notice unprompted.

`agentic-coding-with-cursor` (both Tier-1 lessons, `06` and `08`, are in the 16 CONFIRMED SAFE set)
and `claude-code-for-business` (zero Tier-1 lessons — not a Category-A course) are unaffected by
this pass's negative findings.

## 4 — WHAT THIS SOW DOES NOT DO

Does not edit any of the 13 not-fully-confirmed lessons, per this task's explicit instruction — a
fix here would be a separate, subsequent judgment call, potentially requiring its own reasoning
about why 9 lessons resisted the uniform fix pattern SOW-6 prescribed, why 2 were never touched,
and how to resolve the 2 genuine cross-persona cost cases. Does not diagnose root cause for the
9-lesson resistant set (several of skeptical-skimmer's own notes suggest these are
prerequisite-gated, mid-sequence, or code-first lessons — a structural mismatch with the uniform
fix pattern, not merely an under-applied one — but that diagnosis is not run here). Does not rule
on what "CONFIRMED SAFE corpus-wide" requires before Tier-2/3 proceeds on `two-architectures` or
any other course containing a not-confirmed lesson — that is escalated, not decided, below.

## RULING REQUESTED

This chain's own doctrine (per this stream's spawn instructions: "you escalate with
`status: RULING-REQUESTED` and keep working in an unfenced direction — an open question fences ONE
direction, it does not halt you") applies here. The open question: **does "CONFIRMED SAFE
corpus-wide," as `RULING-214`'s conformance clause requires before Tier-2/3 proceeds, mean (a) all
29 Tier-1 lessons need to individually confirm before ANY Tier-2/3 course starts, or (b) each
Tier-2/3 course's own gate is scoped only to that course's own Tier-1 lessons, so
`agentic-coding-with-cursor` (both Tier-1 lessons confirmed) could proceed once its `SOW-24`/
per-course-brief gate closes, independent of `two-architectures`' unresolved `07`?** This SOW does
not guess; it names the fork and stops there for a ruling, while everything else in this filing
(the raw findings, the cross-tab, the flagged regressions) stands as delivered work product usable
either way.

**Fences ONE direction only:** no Tier-2/3 edit proceeds on `two-architectures` (via `SOW-37`) or
on any future course whose Tier-1 set includes one of the 13 not-confirmed lessons, until this
question is answered. Courses whose entire Tier-1 set is in the 16-lesson CONFIRMED SAFE list
(`agentic-coding-with-cursor`) are not fenced by this open question and may proceed once their own
`RULING-214` per-course-brief gate closes on its own terms — that is a reading of (b), offered as
the seat's own lean, not a ruling.

## CHANNEL AUDIT

This finding — that 13 of 29 Tier-1 lessons do not confirm clean, including 2 genuine
cross-persona regressions and a coverage gap on an entire course — exists only in this session's
work until filed. Absent this filing it is unreachable by `sow-lint --inbox`, unreachable by any
future stream's boot sequence, and lost the moment this session's context expires. `RULING-214`
and `SOW-6` section 3 are cited above as this task's binding authority and requesting instrument,
per this chain's own citation discipline.

**Blocks this rev:** the ruling-requested fork in the section above. Ledger claims 1-10 are all
`SHIPPED` (the pass itself ran to completion, cleanly, read-only) — the `RULING-REQUESTED` status
reflects the open scoping question this filing surfaces, not incomplete execution of the task this
SOW was chartered to run.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
