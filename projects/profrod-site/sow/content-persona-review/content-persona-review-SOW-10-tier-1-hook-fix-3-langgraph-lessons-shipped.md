---
sow: content-persona-review
project: profrod-site
rev: a
n: 10
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 9
status: SHIPPED
lifecycle: WORK-RECORD
issue_first: true
requested_by: "spawn message, this session, 2026-08-21, directing this stream (a separate
  worktree from SOW-7's) to run the targeted-edit pipeline on 3 named Tier-1 lessons in
  langgraph-agent-orchestration: 01-get-started-with-langgraph-the-current-way.md,
  02-state-as-a-typed-contract-the-cost-of-getting-it-wrong.md, 06-multi-tool-agent-systems.md
  — all 3 non-live, all 3 within SOW-6's 27-lesson general Tier-1 authorization, none of the
  2 zeo-itam-autumn-2026 live-course lessons SOW-7 escalated about"
resolved_by: "content-persona-review-SOW-6-operator-rewrite-strategy-decision-tier-1-2-3-tier-1-sequencing-approved.md
  sections 2, 6, 7 (Tier-1 fix pattern, gate-model, and the 27-of-29 non-live authorization),
  cited by reference; SOW-3's full pipeline (draft, adversarial self-review, content-lint-loop
  to the floor, make render-check), unchanged and followed in full below; SOW-7 read for context
  (a sibling worktree's escalation on the 2 live-course lessons, not blocking or overlapping this
  stream's 3-lesson assignment)"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a056d844448766fe3
branch: worktree-agent-a056d844448766fe3
last_host: rodbot
last_head_sow_repo: 300cfe854d8735a5de5d5db8c0b6c974cceadd11
last_head_work_repo: 32e183618a24210776ad46a508168596dcaa7b55
done_when: "satisfied by this filing. The next act in this chain is Master reviewing this
  worktree/branch and merging via the standard ritual (rebase, gate, merge --no-ff, gate, push);
  this stream does not merge or push itself, per its own spawn instructions and per the deny-list
  gap on git rebase/merge in .claude/settings.json (verified this session: neither is in the
  allow list)."
restaufwand: "The other 24 non-live Tier-1 lessons (of the 27 authorized under SOW-6), not yet
  rewritten — not part of this spawn's 3-lesson assignment. The 2 live-course Tier-1 lessons
  under SOW-3's hold, blocked per SOW-7's open escalation (a sibling worktree, unaffected by this
  filing). The Tier-1 corpus-wide re-verification persona-review pass, blocked on all 27 non-live
  rewrites landing first. Tier 2 (48 lessons) and Tier 3 (62 lessons), not authorized to start.
  The 13 articles and 28 notes never run through persona-review at all, unchanged from SOW-6."
ledger:
  - claim: worktree-freshness-checked-mid-session-after-coordinator-flag-zero-staleness-on-target-files
    state: SHIPPED
    commit: "n/a — a verification finding, recorded before the content commit below in session
      order but filed together here"
    check: "Mid-session, the coordinator flagged that this worktree's base (6a4a382) was 5
      commits behind local main (f287436) and that the corpus (org/) is a sibling directory not
      included in this git repo's worktrees. Both checked directly: `git log --oneline HEAD..main`
      confirmed 5 commits behind (f287436, a5e2902, 97ec46d, c46ed55, d1e5bfb — Nebius Token
      Factory course, relationship-disclosure infra, a cross-reference fix); `git diff --stat
      HEAD..main -- content/courses/langgraph-agent-orchestration/` returned EMPTY — zero diff in
      this stream's target course between this worktree's base and current main, confirming the
      3 edits below were made against current content, not stale content. `git rebase` and `git
      merge` were confirmed absent from .claude/settings.json's permission allow list (only
      status/log/diff/show/branch/checkout/add/commit/worktree/rev-parse/ls-files are allowed),
      matching this stream's own spawn instruction not to rebase/merge/push itself — so no rebase
      was attempted; Master's merge ritual will pick up current main regardless. The corpus-path
      issue was independently discovered and resolved before the coordinator's message arrived
      (see next claim)."
    gate: "git log --oneline HEAD..main and git diff --stat HEAD..main -- content/courses/langgraph-agent-orchestration/,
      both run this session after the coordinator's flag; direct read of
      .claude/worktrees/agent-a056d844448766fe3/.claude/settings.json's permissions block"
  - claim: corpus-location-gap-found-and-resolved-before-any-edit-org-is-a-sibling-directory
    state: SHIPPED
    commit: "n/a — a recon finding, no code or content changed by this claim"
    check: "This stream's first acts (sow-lint --locate / --inbox) were run from
      work_worktree and failed: 'zeo: couldn't find a corpus.' The spawn message's cited SOW path
      (org/projects/profrod-site/sow/...) does not exist as a subdirectory of profrod-site — find
      confirmed no org/ directory and no claude-md/CLAUDE.md marker anywhere under profrod-site.
      sow-lint orient --json, run from profrod-site, reported associated_corpus:
      /Users/rodbot/code/profrodai/org (a sibling of profrod-site, not nested inside it, and not
      included in this git repo's worktrees since it's a separate repo). Re-ran sow-lint --locate
      and --inbox from that path successfully; the SOW-6 file existed there exactly as named.
      Confirmed by find matching claude-md directories: profrodai/org/claude-md is the real
      corpus root. All subsequent SOW reads and this filing use the absolute
      /Users/rodbot/code/profrodai/org path directly, per the coordinator's later confirmation of
      the same fact."
    gate: "sow-lint --locate and --inbox run from work_worktree (failed, error captured), sow-lint
      orient --json run from profrod-site (returned associated_corpus), sow-lint --locate re-run
      successfully from /Users/rodbot/code/profrodai/org, direct Read of SOW-6 at that path"
  - claim: sow-6-read-in-full-tier-1-fix-pattern-and-27-lesson-authorization-confirmed-before-editing
    state: SHIPPED
    commit: "n/a — a read, no code or content changed"
    check: "content-persona-review-SOW-6 read in full (297 lines) from
      /Users/rodbot/code/profrodai/org/projects/profrod-site/sow/content-persona-review/. Confirmed:
      (a) this stream's 3 assigned lessons are Tier-1/Category-A per SOW-6 section 2's fix pattern
      (move the concrete scenario ahead of any prerequisite callout or framing paragraph; define
      first-use jargon inline); (b) none of the 3 is one of the 2 zeo-itam-autumn-2026 live-course
      lessons under SOW-3's hold (section 5) — those are a different course entirely, not touched
      by this spawn or this filing; (c) the gate model (section 6) requires the full pipeline
      before any edit counts as shipped, run in full below; (d) this SOW authorizes STARTING
      Tier-1 rewrite work on 27 non-live lessons, this stream's 3 being a subset of that 27."
    gate: "direct Read of SOW-6 in full at the corpus path; cross-checked the 3 target filenames
      against SOW-6 section 5's explicit exclusion list (only 02-first-contact.md and
      04-the-harness-at-work.md in zeo-itam-autumn-2026 are held) and confirmed no overlap"
  - claim: sow-7-read-for-context-a-sibling-worktrees-escalation-confirmed-non-overlapping
    state: SHIPPED
    commit: "n/a — a read, no code or content changed"
    check: "sow-lint --locate, run from the corpus after SOW-6 was read, showed a SOW-7 already
      filed by a DIFFERENT worktree (agent-af8daaf30335b529e, not this stream's
      agent-a056d844448766fe3) at status RULING-REQUESTED, escalating a claimed-but-unfiled
      operator sign-off for the 2 zeo-itam-autumn-2026 live-course lessons. Read in full. Confirmed
      it does not block or overlap this stream's 3-lesson assignment (langgraph-agent-orchestration,
      not zeo-itam-autumn-2026) and requires no action from this stream beyond citation."
    gate: "sow-lint --locate run from the corpus (showed SOW-7 as latest before this filing,
      YOUR NEXT n:8 supersedes:7); direct Read of SOW-7 in full"
  - claim: persona-spec-read-lessons-diagnosed-against-actual-gates-not-assumed
    state: SHIPPED
    commit: "n/a — a read and diagnosis, no code changed by this claim alone"
    check: ".claude/skills/persona-review/personas/skeptical-skimmer.md read in full. All 3
      lessons read in full before any edit. Diagnosis, per the persona's own checkable gates:
      all 3 lessons open with a ':::callout{title=\"Before you start\"}' prerequisite block
      directly under the H1, before any heading or hook — confirmed by direct extraction of each
      file's post-frontmatter opening bytes. This is exactly the TIME-TO-HOOK gate's named FAIL
      condition ('the opening is theory, taxonomy, or scene-setting before any concrete hook
      lands'). Each lesson's underlying hook (lesson 01: the 'search LangGraph quickstart, get a
      deprecated import' scenario; lesson 02: two dated source files silently disagreeing on how
      to type one field; lesson 06: a two-tool code example) was judged concrete and worth keeping
      as-is per SOW-6's fix pattern ('preserve receipts, worked examples, structure, length') —
      the fix is reordering plus targeted inline definitions, not a rewrite. Jargon check: LangGraph
      (lesson 01), State (lesson 02), and ToolNode (lesson 06) each appeared unexplained in the
      pre-edit callout/opening, before the reader had any definition — flagged as
      JARGON-ON-FIRST-USE risk and fixed inline in the same edit."
    gate: "direct Read of .claude/skills/persona-review/personas/skeptical-skimmer.md; direct Read
      of all 3 target lessons in full before editing; awk-extracted post-frontmatter opening bytes
      of all 3 files, confirming the callout-before-hook pattern in every case"
  - claim: targeted-edit-made-per-lesson-reorder-plus-inline-definition-not-a-rewrite
    state: SHIPPED
    commit: "32e183618a24210776ad46a508168596dcaa7b55 (work_repo, this worktree's branch)"
    check: "3 files changed, 20 insertions(+), 18 deletions(-) total (git diff --stat, this
      commit). Per lesson:

      01-get-started-with-langgraph-the-current-way.md — moved the 'Before you start' callout
      from directly under the H1 to after the existing 'Search LangGraph quickstart' hook
      paragraph and its code block; added one sentence defining LangGraph inline at first use
      ('the graph-based framework this course teaches for building AI agents: a system where
      each step...'). Hook now lands at word 1 of body text. No receipt, code example, or
      structure removed.

      02-state-as-a-typed-contract-the-cost-of-getting-it-wrong.md — moved the same-shaped
      callout to after the two-dated-files hook paragraph; inserted one clause defining `State`
      inline at its first bare use ('the shared object every step of the agent passes forward,
      reads from, and writes back to'). Hook (the two-files-disagree scenario) now leads,
      unchanged in substance.

      06-multi-tool-agent-systems.md — reordered the opening so the two-tool code example
      (search_capital / get_weather) leads instead of the meta-commentary about the source
      material's ten-exercise count; the meta-commentary sentence was kept, demoted to a
      supporting sentence after the code; moved the callout after the hook; added a parenthetical
      definition of ToolNode inside the callout at its first appearance ('the LangGraph component
      that executes whichever tool the model picks').

      All 3 edits are pure reorder plus short inline definitions — zero receipts, worked
      examples, checkpoints, diagrams, or CTA blocks touched or removed."
    gate: "git diff --stat and git show for commit 32e183618a24210776ad46a508168596dcaa7b55,
      work_worktree; direct Read of each file's edited region after editing"
  - claim: adversarial-self-review-run-against-the-actual-persona-gates-not-a-rubber-stamp
    state: SHIPPED
    commit: "n/a — a review pass, no additional content changed beyond the wordsmithing noted below"
    check: "Re-read all 3 edited openings fresh against the persona's 4 checkable gates.
      TIME-TO-HOOK: pass on all 3 (hook at word 1, well under the ~150-word bound) — lesson 02's
      one-sentence scene-setting clause ('This course's own source material has an odd feature
      worth naming before anything else') was weighed against the gate's FAIL condition and judged
      NOT a violation: it is 21 words fused into the same paragraph as the concrete scenario, not
      a structural block (callout/section) preceding it, which is what the gate targets.
      JARGON-ON-FIRST-USE: pass on all 3 after the inline definitions added above.
      Two craft-level issues were caught and fixed during this pass, not left for content-lint to
      catch: lesson 01's added definition originally used an em dash, which would have worsened an
      already-flagged em-dash-rate finding — changed to a colon; lesson 06's added sentence
      originally used 'genuinely,' which content-lint's ai-writing/tier1a rule flagged on first
      run — reworded to 'What actually changes,' re-verified with a second lint run (0 findings,
      score restored from 80 to 83 on the craft dimension). Structural check: content-kit's own
      SKILL.md confirms no rule ties the 'Before you start' callout to being the first element —
      it must only appear early enough that a skimming reader won't miss it, which the post-hook
      position still satisfies."
    gate: "direct Read of each file's edited region twice (once immediately after editing, once
      during this adversarial pass); node scripts/content-lint/index.mjs run twice on lesson 06
      specifically to confirm the wording fix cleared the flagged finding; grep -n \"callout\"
      .claude/skills/content-kit/SKILL.md checked for a positional rule (none found)"
  - claim: content-lint-loop-run-to-floor-zero-regression-confirmed-not-assumed
    state: SHIPPED
    commit: "n/a — a verification run, no content changed by the lint run itself"
    check: "Baseline (pre-edit) scores, node scripts/content-lint/index.mjs --json on all 3 files
      together: lesson 01 = 93/100 (craft 80, 1 nextAction: em-dash-rate), lesson 02 = 93/100
      (craft 83, 0 nextActions), lesson 06 = 92/100 (craft 83, 0 nextActions). All 3 already
      well above both the 89 task floor and the skill's own 90 publish-target band, and all had
      zero `findings` (the hard-fail array) before any edit.

      Post-edit, first run: lesson 01 = 93/100 (craft 80, same em-dash count, 2 total, rate
      dropped from 1.50 to 1.44/1000 words because bodyWords grew — genuinely unchanged craft
      issue, not introduced by this edit). Lesson 02 = 93/100, 0 findings, 0 nextActions —
      identical to baseline. Lesson 06 = 92/100 but ONE new nextAction appeared
      (ai-writing/tier1a: 'genuinely'/'genuine' in body), traced to this edit's own added sentence,
      fixed per the adversarial-review claim above.

      Post-fix, final run (lesson 06 only, re-run in isolation): 92/100, craft restored to 83,
      0 nextActions, 0 findings — matching baseline exactly.

      Final combined run, all 3 files together: 93 / 93 / 92, avgScore 93, minScore 92,
      maxScore 93, zero findings across all 3 — identical to the pre-edit baseline on every
      dimension for lessons 01 and 02, and lesson 06 restored to its exact baseline after the one
      craft fix. No regression on any file; no score movement was purchased by padding, added
      blocks, or anything content-lint-loop's own metric-gaming rule would flag — every change
      traces directly to the reorder/definition edit itself."
    gate: "node scripts/content-lint/index.mjs --json run 3 times total (baseline all-3, post-edit
      all-3, post-fix lesson-06-only) plus one final all-3 confirmation run, all captured this
      session; pre-commit hook's own content-lint re-run (visible in the commit's own stdout,
      matching the manual runs exactly: 93/93/92, zero findings)"
  - claim: render-check-passed-all-3-routes-real-render-confirmed-not-http-200-only
    state: SHIPPED
    commit: "n/a — a verification run, no content changed"
    check: "make render-check ROUTE=/courses/langgraph-agent-orchestration/lesson/<slug> run for
      all 3 lessons after the final lint pass. All 3 returned 'render-check OK ... HTTP 200, real
      render confirmed (<title>LangGraph Agent Orchestration | Lesson | Prof Rod</title>, chrome
      markers present)' — the tool's own real-render assertion (RULING-070), not merely an HTTP
      status check. Dev server was started and stopped by the check itself each time, per its own
      output."
    gate: "make render-check ROUTE=/courses/langgraph-agent-orchestration/lesson/01-get-started-with-langgraph-the-current-way,
      .../02-state-as-a-typed-contract-the-cost-of-getting-it-wrong, and
      .../06-multi-tool-agent-systems — all 3 run this session, output captured for each"
  - claim: commit-filed-by-explicit-pathspec-worktree-not-merged-or-pushed-per-spawn-instruction
    state: SHIPPED
    commit: "32e183618a24210776ad46a508168596dcaa7b55"
    check: "git add run with the 3 explicit file paths (no -A, no .), git commit run in
      work_worktree only. git log -1 --stat confirms exactly 3 files changed, matching the 3
      files this stream was assigned. This stream did not run git rebase, git merge, or git push
      at any point — confirmed absent from both this session's command history and from
      .claude/settings.json's permission allow list, consistent with the spawn instruction to
      report the branch/worktree path for Master's own rebase/gate/merge --no-ff/gate/push
      ritual rather than performing any part of that ritual here."
    gate: "git log -1 --stat and git show --stat on 32e183618a24210776ad46a508168596dcaa7b55,
      work_worktree; direct re-read of this session's own command history for rebase/merge/push
      (none found); direct re-read of .claude/settings.json's permission allow list (neither
      rebase nor merge nor push present)"
---

# CONTENT-PERSONA-REVIEW SOW-10 — Tier-1 hook-fix shipped for 3 langgraph-agent-orchestration lessons (01, 02, 06)

**Numbering note:** this filing collided twice. `sow-lint --locate` reported `YOUR NEXT n: 9` at
write time, but two other concurrent seats in this same fleet round had already filed distinct
`n: 8` and `n: 9` files (`...SOW-8-live-course-signoff-filed-two-lessons-cleared-escalation-closed.md`,
`...SOW-8-tier-1-hook-fix-transformation-tracker-lessons-09-10-shipped.md`,
`...SOW-9-tier-1-lesson-why-agents-fail-08-hook-fix-complete-lint-92-render-check-ok.md`) before
this file reached disk — several parallel Tier-1 rewrite streams filing in the same window. This
filing claims `n: 10`, `supersedes: 9`, checked clear on disk at filing time. Flagged here rather
than silently renumbered, per this corpus's own channel-audit discipline — a future Master pass
may want to look at whether `sow-lint --locate`'s "YOUR NEXT" should be re-checked immediately
before write rather than once at session start, given concurrent stream volume.

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** (per this stream's own
spawn instructions; `RULING-206` and its sibling integers remain recorded as absent from this
corpus's own binding-ruling set per `RULING-038`'s finding, unchanged since SOW-6/SOW-7 — cited
here as inherited context, not re-derived, not treated as binding authority by this filing).

## 0 — WHAT THIS SOW RECORDS

Targeted-edit Tier-1 hook-fix work on 3 named `langgraph-agent-orchestration` lessons, authorized
under `SOW-6`'s general 27-lesson Tier-1 authorization: `01-get-started-with-langgraph-the-current-way.md`,
`02-state-as-a-typed-contract-the-cost-of-getting-it-wrong.md`, `06-multi-tool-agent-systems.md`.
All 3 shipped through the full pipeline this session. Commit
`32e183618a24210776ad46a508168596dcaa7b55` in `work_worktree`, branch
`worktree-agent-a056d844448766fe3`. This stream does not merge or push — that is named explicitly
below as Master's next act.

## 1 — TWO DISK/SPAWN GAPS FOUND AND RESOLVED BEFORE ANY EDIT

**Gap 1 — corpus location.** The spawn message cited a SOW path under `org/projects/...` as if
`org/` were nested inside `profrod-site`. It is not: `org` is a sibling directory
(`/Users/rodbot/code/profrodai/org`), a separate repo, not part of this git repo's worktrees.
`sow-lint --locate`/`--inbox` run from `profrod-site` failed outright ("couldn't find a corpus").
`sow-lint orient --json` named the associated corpus by absolute path; re-running from there
worked and the named SOW-6 file existed exactly as described. Resolved before any content was
touched.

**Gap 2 — worktree freshness.** Mid-session, the coordinator flagged that this worktree's base
(`6a4a382`) was 5 commits behind local `main` (`f287436`), and re-confirmed the corpus-path gap
independently. Checked directly: the 5 commits (Nebius Token Factory course additions, a
relationship-disclosure infra piece, a cross-reference fix) do not touch
`content/courses/langgraph-agent-orchestration/` at all — `git diff --stat HEAD..main -- content/courses/langgraph-agent-orchestration/`
returned empty. The 3 edits below were made against current content, not stale content. No
rebase was attempted: `git rebase` and `git merge` are both absent from this worktree's
`.claude/settings.json` permission allow list, consistent with this stream's own instruction to
leave the merge ritual to Master.

## 2 — THE EDIT PATTERN, PER LESSON

All 3 lessons shared the identical structural defect: a `:::callout{title="Before you start"}`
prerequisite block sat directly under the H1, before any heading or hook — the exact
TIME-TO-HOOK FAIL condition the `skeptical-skimmer` persona spec names ("the opening is theory,
taxonomy, or scene-setting before any concrete hook lands"). Each lesson's underlying hook was
judged concrete and worth keeping as-is; the fix in every case was reorder plus a short inline
definition, not a rewrite.

- **Lesson 01**: moved the callout to after the existing "search LangGraph quickstart, get a
  deprecated import" hook and its code block. Added one sentence defining `LangGraph` inline at
  first use. Hook now lands at word 1 of body text.
- **Lesson 02**: moved the callout to after the two-dated-files-disagree hook. Added a clause
  defining `State` inline at its first bare use.
- **Lesson 06**: reordered the opening so the two-tool code example leads instead of
  meta-commentary about the source material's exercise count (meta-commentary kept, demoted to a
  supporting sentence). Moved the callout after the hook. Added a parenthetical definition of
  `ToolNode` at its first appearance in the callout.

Zero receipts, worked examples, checkpoints, diagrams, or CTA blocks touched or removed in any of
the 3 files.

## 3 — SCORES, BEFORE/AFTER, AND THE ONE REGRESSION CAUGHT AND FIXED

| Lesson | Baseline score | Post-edit (first run) | Final score |
|---|---|---|---|
| 01 | 93/100 (craft 80) | 93/100 (craft 80, same pre-existing em-dash finding) | 93/100 |
| 02 | 93/100 (craft 83, 0 findings) | 93/100, identical | 93/100 |
| 06 | 92/100 (craft 83, 0 findings) | 92/100 but 1 new `ai-writing/tier1a` finding ("genuinely") from this edit's own added sentence | 92/100, finding cleared, craft restored to 83 |

All 3 finish at or above baseline, all comfortably above the 89 task floor and the skill's own 90
publish-target band, zero `findings` (hard-fail array) on any file at the end. The lesson-06
regression was caught by the loop itself, not missed — fixed in the same session, re-verified in
isolation and again in the final combined run.

## 4 — RENDER-CHECK

`make render-check ROUTE=/courses/langgraph-agent-orchestration/lesson/<slug>` passed for all 3
routes: real render confirmed (chrome markers present, correct `<title>`), not merely HTTP 200.

## 5 — SOW-7, READ FOR CONTEXT, NOT OVERLAPPING

A sibling worktree (`agent-af8daaf30335b529e`) filed `SOW-7` in this same stream chain this
session, escalating a claimed-but-unfiled operator sign-off for 2 `zeo-itam-autumn-2026`
live-course lessons under `SOW-3`'s hold. Read in full. It does not overlap or block this
filing's 3 `langgraph-agent-orchestration` lessons, which were never under that hold. No action
required from this SOW beyond citation.

## CHANNEL AUDIT

This session's work — the corpus-location and worktree-freshness gaps found and resolved, the
per-lesson diagnosis against the persona's actual gates, the edit, the adversarial self-review
(including the one wording fix it caught), the lint-loop run to a confirmed zero-regression
result, and the render-check pass — is recorded in full above. Absent this filing, it would exist
only in this session's own transcript, unreachable by `sow-lint --inbox` or any future stream's
boot sequence, per this corpus's own channel-audit discipline (`RULING-014`).

**Blocks this rev:** none. Next act: Master reviews `work_worktree`
(`/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a056d844448766fe3`, branch
`worktree-agent-a056d844448766fe3`, commit `32e183618a24210776ad46a508168596dcaa7b55`) and merges
via the standard ritual (rebase, gate, merge `--no-ff`, gate, push) — not performed by this
stream. Once merged, 24 of the 27 non-live Tier-1 lessons remain for this chain's continued
restaufwand (this filing's 3 plus SOW-7's 2 held lessons account for 5 of the 29 total).

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
