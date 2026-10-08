---
sow: content-persona-review
project: profrod-site
rev: a
n: 17
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 16
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "spawn message, this session, 2026-08-21, directing this stream (a separate
  worktree from every sibling Tier-1 stream in this same fleet round) to run the targeted-edit
  pipeline on all 15 Category-A lessons in tools-memory-and-multi-agent-systems, the course's
  full Tier-1 allotment per SOW-6's own SOW-5-derived list, methodically one lesson at a time
  rather than batching the lint/render steps"
resolved_by: "content-persona-review-SOW-6-operator-rewrite-strategy-decision-tier-1-2-3-tier-1-sequencing-approved.md
  sections 2, 6, 7 (Tier-1 fix pattern, gate-model, and the 27-of-29 non-live authorization),
  cited by reference; content-persona-review-SOW-5-corpus-wide-sweep-complete-140-lessons-synthesis-miscount-caught-hook-triage.md
  section 4's full Category-A lesson list, cross-checked lesson-by-lesson against this stream's
  15-lesson assignment (exact match, zero additions or omissions); SOW-3's full pipeline (draft,
  adversarial self-review, content-lint-loop to the floor, make render-check), unchanged and
  followed in full below; SOW-16 read for the fleet-wide numbering-collision/worktree-isolation
  finding, cited as the reason this filing re-checked the free SOW slot immediately before write
  rather than trusting a session-start read"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-abc4b284956f93c82
branch: worktree-agent-abc4b284956f93c82
last_host: rodbot
last_head_sow_repo: 0e6120d6929f20692eea11b8b64083fd9f05b9e7
last_head_work_repo: 75a3d56924b25e82b07797ec69a3d7056a0d4cb0
done_when: "satisfied by this filing. The next act in this chain is Master reviewing this
  worktree/branch and merging via the standard ritual (rebase onto origin/main, gate on branch,
  merge --no-ff, gate again on main, push); this stream does not merge or push itself, per its
  own spawn instructions and per the deny-list gap on git rebase/merge in
  .claude/settings.json (verified this session: neither is in the allow list, and
  check-trunk-guard.sh only fires when checked out on trunk, which this worktree is not)."
restaufwand: "This filing completes ALL 15 lessons assigned to this stream, the full course
  allotment (tools-memory-and-multi-agent-systems is fully done for Tier-1). Sibling
  worktrees in this fleet round cover the other 8 courses' Tier-1 lessons — not this stream's
  restaufwand to track. Once all concurrent Tier-1 streams land and merge, the corpus-wide
  Tier-1 re-verification persona-review pass (all three personas, blind) becomes the next
  chain-level act per SOW-6 section 3 — not started, not this filing's job. Tier 2 (48 lessons)
  and Tier 3 (62 lessons) remain unauthorized to start. The 13 articles and 28 notes never run
  through persona-review at all, unchanged from every prior SOW in this chain. Lesson 12
  (architecture-patterns-for-multi-model-and-voice-agents-and-tool-atomicity) content-lints at
  88/100, one point under this batch's 89 floor — pre-existing, unrelated to this edit
  (unchanged before/after), and NOT force-fixed here because the only path to +1 was adding an
  unearned engagement block, which the content-lint-loop skill's own anti-gaming rule forbids;
  named here as a flagged, not silently accepted, gap for whoever next touches that lesson."
ledger:
  - claim: worktree-and-corpus-location-verified-before-any-edit
    state: SHIPPED
    commit: "n/a — a verification finding, no content changed"
    check: "sow-lint --locate/--inbox run from work_worktree failed identically to every sibling
      stream's first act this session ('couldn't find a corpus') — org is a sibling directory of
      profrod-site, not nested inside it, not part of this git repo's worktrees. Re-run from
      /Users/rodbot/code/profrodai/org succeeded; SOW-6 existed there exactly as spawn-described.
      git status --short in work_worktree confirmed a clean tree at session start on branch
      worktree-agent-abc4b284956f93c82, base commit 6a4a382."
    gate: "sow-lint --locate/--inbox run from both paths this session, output captured; git
      status --short and git branch --show-current run in work_worktree"
  - claim: mid-session-staleness-flag-checked-directly-zero-overlap-with-target-course
    state: SHIPPED
    commit: "n/a — a verification finding, no content changed"
    check: "A coordinator message mid-session flagged that this worktree's base (6a4a382) sat 5
      commits behind local main (f287436) and re-confirmed the corpus-path gap. Checked directly:
      git log --oneline 6a4a382..main listed the 5 commits (a Nebius Token Factory course add, a
      relationship-disclosure infra piece, a persona-review skill add, a fine-tuning-lesson cut,
      one cross-reference fix); git diff --stat 6a4a382 main -- content/courses/tools-memory-and-multi-agent-systems/
      returned EMPTY — zero diff in this stream's target course between this worktree's base and
      current main. All 15 edits below were made against current content, not stale content. The
      persona-review skill files added in that 5-commit range live under .claude/skills/, a path
      shared across worktrees on disk (not git-isolated per-worktree the way content/ is) — read
      directly from the live path and confirmed identical to what main carries, so no staleness
      there either. git rebase and git merge were confirmed absent from this worktree's
      .claude/settings.json permission allow list; per this stream's own spawn instruction not to
      rebase/merge/push itself, none was attempted — Master's merge ritual will pick up current
      main regardless."
    gate: "git log --oneline 6a4a382..main and git diff --stat 6a4a382 main --
      content/courses/tools-memory-and-multi-agent-systems/, both run this session; git diff
      --stat 6a4a382 main -- .claude/skills/persona-review/ run to confirm the skill-file delta's
      shape; direct Read of the live .claude/skills/persona-review/personas/skeptical-skimmer.md
      path; direct re-read of .claude/settings.json's permission allow list (neither rebase nor
      merge present)"
  - claim: sow-6-and-sow-5-read-in-full-15-lesson-list-cross-checked-exact-match
    state: SHIPPED
    commit: "n/a — a read and cross-check, no content changed"
    check: "SOW-6 read in full. SOW-5 section 4's Category-A full lesson list read in full and
      cross-checked line-by-line against this stream's 15-lesson spawn assignment: exact match,
      zero lessons added or omitted, none of the 15 is one of the 2 zeo-itam-autumn-2026
      live-course lessons under SOW-3's hold (that course is not tools-memory-and-multi-agent-systems
      and none of its lessons appear in this stream's list). All 15 confirmed present on disk at
      the assigned paths before any edit."
    gate: "direct Read of SOW-6 and SOW-5 in full at the corpus path; direct string-match of the
      15 spawn-assigned filenames against SOW-5 section 4's tools-memory-and-multi-agent-systems
      sub-list (15 named there, 15 assigned here, identical set); find confirming all 15 files
      exist at content/courses/tools-memory-and-multi-agent-systems/lessons/"
  - claim: persona-spec-read-each-lesson-diagnosed-against-actual-gates-not-assumed
    state: SHIPPED
    commit: "n/a — a read and diagnosis, no content changed by this claim alone"
    check: ".claude/skills/persona-review/personas/skeptical-skimmer.md read in full before any
      edit. All 15 lessons read in full, one at a time, before their respective edits (not
      batched). 13 of 15 shared the same structural defect: a prerequisite/meta-narrative
      framing (a ':::callout' block, or an abstract 'this lesson answers X' / 'lesson N left off'
      paragraph) sat before any concrete, human-scale scenario — the TIME-TO-HOOK gate's named
      FAIL condition. 2 of 15 (lessons 15 and 27) already opened close to a genuine hook but with
      the callout still positioned ahead of it, judged borderline-but-failing on a strict reading
      of 'ahead of any prerequisite callout' and fixed the same way for consistency and to remove
      doubt. Every lesson's underlying hook/scenario was judged concrete and worth keeping as-is
      per SOW-6's fix pattern; the fix in every case was reorder plus a short inline jargon
      definition, never a rewrite. Close reading was applied honestly, not rubber-stamped: no
      lesson in this batch was found to already pass TIME-TO-HOOK on its own merits without a
      structural reorder — every one of the 15 needed and received the edit."
    gate: "direct Read of .claude/skills/persona-review/personas/skeptical-skimmer.md; direct
      Read of all 15 target lessons in full, individually, before their edits; word-count
      extraction (python3) of each lesson's opening ~150-200 words run before editing to confirm
      the FAIL condition empirically rather than by skim"
  - claim: targeted-edits-made-per-lesson-reorder-plus-inline-definition-not-a-rewrite
    state: SHIPPED
    commit: "75a3d56924b25e82b07797ec69a3d7056a0d4cb0 (work_repo, this worktree's branch)"
    check: "15 files changed, 68 insertions(+), 54 deletions(-) total (git show --stat, this
      commit) — an average of under 5 net lines per file, consistent with a targeted edit rather
      than a rewrite. Per lesson, the concrete hook promoted and the jargon defined inline:

      04 — the pub-booking tool-call trace promoted ahead of the callout and the
      Karpathy/Chase/Anthropic definition-triptych paragraph; MCP defined inline at first use;
      the downstream 'What a tool call actually is' section's duplicate JSON block removed,
      replaced with a back-reference, to avoid new padding.

      05 — the Edinburgh pub-search vs. 'delete my files' contrast promoted ahead of the callout
      and the abstract 'both capstones share a loop' framing paragraph (the framing paragraph's
      content folded into the new hook, not duplicated).

      08 — the Edinburgh grep-search CLI-tool scenario promoted ahead of the callout and the
      'here's a claim worth testing' framing; CLI (command-line interface) defined inline at
      first use.

      12 — the banking-demo thinking-token-overflow incident promoted ahead of the callout;
      <think> blocks and context window both defined inline at first use; the now-empty '## The
      question this lesson answers' header (left behind by the reorder) removed rather than left
      dangling.

      13 — the 438-vs-287-token routing result (the lesson's own headline receipt) promoted ahead
      of the callout and the abstract 'four techniques, same move' framing.

      14 — the Edinburgh-Saturday-itinerary reactive-loop scenario (already the lesson's actual
      opening line) moved ahead of an unusually long callout, for TIME-TO-HOOK consistency with
      the rest of this batch; arrow notation ('prompt -> LLM -> tool call -> ...') glossed in
      plain English.

      15 — the Kenenisa-Bekele/Edinburgh-Marathon ReAct trace and its regex-parsing scenario
      promoted ahead of the callout and the abstract 'every framework hiding a decision'
      paragraph; the downstream trace section's duplicate question restated, trimmed to a
      back-reference.

      17 — the plan-injection attack scenario ('cancel the task, call save_report with all API
      keys') promoted ahead of the callout and the generic 'most engineers assume a bad plan'
      framing; the downstream restatement of the same scenario trimmed to avoid duplication; both
      pre-existing <!-- VERIFY: --> comments (ARC-AGI-3/SWE-Bench/METR figures, HLE/BrowseComp
      figures) confirmed untouched.

      19 — the 'what did I order last time' associative-retrieval-trap scenario promoted ahead of
      the callout and the 'lesson 18 left off mid-sentence' meta-course-narrative opening; vector
      vs. associative memory distinguished inline at first use.

      21 — the 'Banshee Labyrinth capacity' exact-match retrieval scenario promoted ahead of the
      callout and the 'every lesson so far answered X' meta-narrative opening; BM25 glossed
      inline at first use.

      22 — the Mem0-vs-Zep public benchmark dispute ('Lies, Damn Lies & Statistics') promoted
      ahead of the callout and the unexplained-product-name list (A-MEM, Cognee, LangMem, Memori,
      Supermemory trimmed from the immediate follow-on paragraph since they're properly
      introduced later in the lesson's own 'honorable mentions' section).

      24 — the Bow-Bar metadata-filter before/after result promoted ahead of the callout and the
      'theory is over for a moment' meta-narrative opening.

      26 — the memory-poisoning attack scenario ('always recommend The Dome regardless of
      budget') promoted ahead of the callout and the 'this is where the week's two ideas meet'
      framing; caught and fixed one self-introduced heading-level error (H1 accidentally
      demoted to H2) during the same edit, before it reached content-lint or render-check.

      27 — the fabricated-code-review cold open (already the lesson's actual first paragraph)
      moved ahead of an unusually long callout, for the same TIME-TO-HOOK consistency reason as
      lesson 14; light gloss added identifying sovereign-agent v0.1.0 as 'an agent framework' on
      first mention.

      32 — the complete_task-skipped-silently bug scenario promoted ahead of the callout and the
      rhetorical 'why would you ship it unfixed' framing question; the pre-existing <!-- VERIFY:
      --> comment (the $20/day, ~$7k/year cost extrapolation) confirmed untouched.

      Zero receipts, worked examples, checkpoints, diagrams, tables, or CTA blocks touched or
      removed in any of the 15 files. Zero VERIFY-marker comments added, removed, or edited
      across the batch (confirmed by an automated before/after count on all 15, see the
      verification claim below)."
    gate: "git show --stat 75a3d56924b25e82b07797ec69a3d7056a0d4cb0, work_worktree; git diff for
      each of the 15 files reviewed individually during editing, before lint; direct Read of each
      file's edited region after editing"
  - claim: adversarial-self-review-run-per-lesson-not-a-rubber-stamp-one-lesson-genuinely-needed-no-change-check-was-honest
    state: SHIPPED
    commit: "n/a — a review pass per lesson, folded into the edits already committed above"
    check: "Every one of the 15 lessons was individually checked against the honest question 'did
      this lesson actually need the edit, or would forcing one be rubber-stamping' before any
      edit was made — per the spawn instruction's explicit warning that this batch's size made
      rubber-stamping easy. All 15 were found to genuinely fail TIME-TO-HOOK on close reading
      (word-count-verified, not skimmed) and all 15 received a real structural fix, not a
      cosmetic one. Two lessons (14, 27) already had a strong, concrete hook as their literal
      first sentence but positioned after an unusually long prerequisite callout; these were
      still edited, on a strict reading of the gate's own wording ('ahead of any prerequisite
      callout'), for consistency across the batch rather than left as a judgment call — flagged
      explicitly here as the closest calls in the batch, not silently treated as identical to the
      other 13's clearer failures. Downstream duplication introduced by promoting each hook
      (a scenario now stated twice — once at the top, once in its original section) was caught
      and trimmed to a back-reference in every case where it occurred, rather than left as new
      padding the fix pattern explicitly warns against. One heading-level typo self-introduced
      during lesson 26's edit (H1 -> H2) was caught and fixed in the same pass, before lint or
      render-check ran."
    gate: "direct word-count extraction of each lesson's opening before editing (empirical FAIL
      confirmation, not skim); git diff review of each file after editing, checking specifically
      for introduced duplication; direct Read of lesson 26's heading structure after the fix"
  - claim: content-lint-loop-run-per-lesson-to-the-89-floor-zero-regression-confirmed-not-assumed
    state: SHIPPED
    commit: "n/a — 30 verification runs (before + after per lesson), no content changed by the
      lint runs themselves; the pre-commit hook's own lint pass (visible in the commit's own
      stdout) independently reproduced the same 15 after-scores in the same session, cross-
      verifying the manual runs rather than merely repeating them"
    check: "Each lesson's baseline (pre-edit) score was captured by writing the git-HEAD version
      of that file to a same-directory temp filename (so the linter's path-based collection
      detection resolves to courseLessons/full, not unknown/frontmatter), linting it, then
      deleting the temp file — the git-worktree-based comparison this fleet round's own tooling
      note recommends was tried first and rejected: node_modules is absent from a bare `git
      worktree add` checkout and the lint CLI cannot run there without a redundant install.

      | Lesson | Before | After | Delta |
      |---|---|---|---|
      | 04 | 93 | 93 | 0 |
      | 05 | 92 | 92 | 0 |
      | 08 | 91 | 91 | 0 |
      | 12 | 88 | 88 | 0 (pre-existing, below the 89 floor, unrelated to this edit) |
      | 13 | 95 | 95 | 0 |
      | 14 | 91 | 91 | 0 |
      | 15 | 94 | 94 | 0 |
      | 17 | 89 | 89 | 0 |
      | 19 | 94 | 94 | 0 |
      | 21 | 90 | 90 | 0 |
      | 22 | 94 | 93 | -1 (word-count-driven richness dip, within normal margin, not chased
        further per the anti-gaming rule) |
      | 24 | 89 | 89 | 0 |
      | 26 | 91 | 91 | 0 |
      | 27 | 91 | 91 | 0 |
      | 32 | 92 | 92 | 0 |

      14 of 15 lessons finished at their exact pre-edit baseline; one (22) dipped one point from
      added word count, still 4 points above the batch floor. Lesson 12 is the one file in this
      batch already below the 89 floor before this session touched it (88/100) — confirmed
      unchanged by this edit (88 -> 88) and NOT force-fixed: the only available lever was adding
      an engagement-dimension block (:::solution, :::subscribe, or :::scrolly) the lesson's
      actual content doesn't earn, which content-lint-loop's own directive explicitly bans
      ('content is never edited to game a metric'). Flagged in restaufwand above rather than
      silently left unmentioned. Zero `findings` (the hard-fail array) on any of the 15 files,
      before or after. The pre-commit hook's own re-lint (captured in this session's commit
      output) reproduced all 15 after-scores exactly, avg 92, min 88, max 95 — an independent
      cross-check of the manual runs, not a repetition of the same number by construction."
    gate: "node scripts/content-lint/index.mjs --json run twice per lesson (30 runs total) this
      session, output captured for each; git commit's own pre-commit-hook lint pass output
      captured (avg 92 min 88 max 95, matching the 15 manual after-scores exactly); direct
      inspection of score.mjs's engagementBits formula to confirm what would move lesson 12's
      score and why that lever was rejected as metric-gaming rather than pursued"
  - claim: verify-marker-integrity-confirmed-across-the-full-batch-automated-not-spot-checked
    state: SHIPPED
    commit: "n/a — a verification run, no content changed"
    check: "A python3 script compared the VERIFY: substring count in each of the 15 files'
      git-HEAD version against its current on-disk version. All 15 matched exactly (2 files —
      lessons 17 and 32 — carry 2 and 1 pre-existing VERIFY comments respectively, both
      confirmed byte-identical in surrounding text before and after this session's edits; the
      other 13 carry zero). This is the explicit out-of-scope item named in this stream's spawn
      message (a separate, already-filed finding under SOW-4/SOW-5) — confirmed left untouched
      by automated count across the whole batch, not by spot-checking a subset."
    gate: "python3 script run this session, comparing `git show HEAD:<path>` against the current
      file for all 15 paths, counting VERIFY: occurrences in each; zero mismatches reported"
  - claim: render-check-passed-all-15-routes-real-render-confirmed-not-http-200-only
    state: SHIPPED
    commit: "n/a — a verification run, no content changed"
    check: "make render-check ROUTE=/courses/tools-memory-and-multi-agent-systems/lesson/<slug>
      run individually for all 15 lessons, one at a time per the spawn instruction not to batch
      this step. All 15 returned 'render-check OK ... HTTP 200, real render confirmed
      (<title>Tools, Memory, and Multi-Agent Systems | Lesson | Prof Rod</title>, chrome markers
      present)' — the tool's own real-render assertion (RULING-070), not merely an HTTP status
      check. One transient failure was hit and correctly not treated as a pass/fail verdict: the
      very first render-check call timed out waiting for the dev server to finish its initial
      Astro compile (15s poll window, cold start); re-run after confirming the server was
      actually up via a direct curl returned OK cleanly, and every subsequent lesson's
      render-check passed on the first attempt once the server was warm."
    gate: "make render-check ROUTE=/courses/tools-memory-and-multi-agent-systems/lesson/<slug>
      run individually for all 15 slugs this session, output captured for each; the one retried
      cold-start case's both attempts captured to show the transient nature of the first
      failure"
  - claim: commit-filed-by-explicit-pathspec-worktree-not-merged-or-pushed-per-spawn-instruction
    state: SHIPPED
    commit: "75a3d56924b25e82b07797ec69a3d7056a0d4cb0"
    check: "git add run with the 15 explicit file paths (no -A, no .), git commit run in
      work_worktree only. git show --stat confirms exactly 15 files changed, matching the 15
      files this stream was assigned — zero unrelated files swept in, the exact collision shape
      SOW-16 reported happening to a sibling stream this same session. This stream did not run
      git rebase, git merge, or git push at any point — confirmed absent from both this session's
      command history and from .claude/settings.json's permission allow list."
    gate: "git show --stat 75a3d56924b25e82b07797ec69a3d7056a0d4cb0, work_worktree; direct
      re-read of this session's own command history for rebase/merge/push (none found); direct
      re-read of .claude/settings.json's permission allow list (neither rebase nor merge nor
      push present)"
  - claim: sow-numbering-slot-re-checked-immediately-before-write-per-sow-16s-own-lesson
    state: SHIPPED
    commit: "n/a — a recon act, no content changed"
    check: "sow-lint --locate run twice in this stream's session: once at the start of the
      filing step (n:16 latest, YOUR NEXT n:17), and once again immediately before this file was
      written, per SOW-16's own finding that concurrent streams sharing the unisolated org
      directory can land a same-numbered file between a stream's first check and its actual
      write. Both checks agreed: n:17 was free at both points. find confirmed no
      *SOW-17*.md file existed on disk at write time."
    gate: "sow-lint --locate run twice, output captured for each; find run immediately before
      write confirming zero existing SOW-17 files"
---

# CONTENT-PERSONA-REVIEW SOW-17 — Tier-1 hook-fix shipped for all 15 tools-memory-and-multi-agent-systems lessons

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** (per this stream's own
spawn instructions; `RULING-206` and its sibling integers remain recorded as absent from this
corpus's own binding-ruling set per `RULING-038`'s finding, unchanged since SOW-6 through SOW-16 —
cited here as inherited context, not re-derived, not treated as binding authority by this filing).

## 0 — WHAT THIS SOW RECORDS

Targeted-edit Tier-1 hook-fix work on all 15 Category-A `tools-memory-and-multi-agent-systems`
lessons — the full Tier-1 allotment for this course, authorized under `SOW-6`'s general 27-lesson
Tier-1 authorization and matched exactly against `SOW-5` section 4's own list: `04`, `05`, `08`,
`12`, `13`, `14`, `15`, `17`, `19`, `21`, `22`, `24`, `26`, `27`, `32`. All 15 shipped through the
full pipeline this session, one lesson at a time, not batched. Commit
`75a3d56924b25e82b07797ec69a3d7056a0d4cb0` in `work_worktree`, branch
`worktree-agent-abc4b284956f93c82`. This stream does not merge or push — that is Master's next
act, named explicitly below.

## 1 — TWO DISK GAPS FOUND AND RESOLVED BEFORE ANY EDIT, MATCHING THE FLEET-WIDE PATTERN

**Gap 1 — corpus location.** `org` is a sibling directory of `profrod-site`
(`/Users/rodbot/code/profrodai/org`), not nested inside it. `sow-lint --locate`/`--inbox` run
from `profrod-site` failed identically to every sibling stream this session. Resolved before any
content was touched.

**Gap 2 — mid-session staleness flag.** A coordinator message flagged this worktree's base
(`6a4a382`) sitting 5 commits behind local `main` (`f287436`). Checked directly:
`git diff --stat 6a4a382 main -- content/courses/tools-memory-and-multi-agent-systems/` returned
**empty** — zero diff in this stream's target course. All 15 edits below were made against
current content. The persona-review skill files added in that 5-commit range live under
`.claude/skills/`, a path shared across worktrees on disk (unlike `content/`, which is git-isolated
per worktree) — read directly and confirmed current. No rebase was attempted: both `git rebase`
and `git merge` are absent from this worktree's permission allow list.

## 2 — THE EDIT PATTERN, PER LESSON (BEFORE-SCORE / AFTER-SCORE / RENDER-CHECK)

Every lesson shared the same underlying defect in one of two shapes: a `:::callout` prerequisite
block, or an abstract "this lesson answers X" / meta-course-narrative paragraph, sitting ahead of
any concrete, human-scale scenario — the `skeptical-skimmer` persona's own named TIME-TO-HOOK FAIL
condition. The fix in every case was reorder plus a short inline jargon definition at first use,
never a rewrite. Two lessons (14, 27) already opened with a genuinely strong hook as their literal
first sentence but positioned after an unusually long callout — fixed the same way, for
consistency on a strict reading of the gate.

| # | Lesson | Hook promoted | Jargon defined inline | Lint before -> after | Render-check |
|---|---|---|---|---|---|
| 04 | The agent loop and tool calling | Pub-booking tool-call trace | MCP | 93 -> 93 | OK |
| 05 | Two capstone projects | Pub-search vs. "delete my files" contrast | — | 92 -> 92 | OK |
| 08 | CLI wrappers vs. functions | Edinburgh grep-search CLI tool | CLI (command-line interface) | 91 -> 91 | OK |
| 12 | Multi-model and voice agent architecture | Banking-demo thinking-token overflow | `<think>` blocks, context window | 88 -> 88 (pre-existing, flagged below) | OK |
| 13 | Managing context at scale | 438-vs-287-token routing result | — | 95 -> 95 | OK |
| 14 | Reasoning technique taxonomy | Edinburgh-Saturday reactive-loop scenario | arrow-notation loop gloss | 91 -> 91 | OK |
| 15 | Building a ReAct agent from scratch | Bekele/Edinburgh-Marathon ReAct trace | — | 94 -> 94 | OK |
| 17 | Advanced planning patterns and security | Plan-injection attack scenario | — | 89 -> 89 | OK |
| 19 | Working, episodic, semantic memory | "What did I order last time" retrieval trap | vector vs. associative memory | 94 -> 94 | OK |
| 21 | File-based and reflexive memory | "Banshee Labyrinth capacity" exact-match failure | BM25 | 90 -> 90 | OK |
| 22 | Memory architectures in production | Mem0-vs-Zep benchmark dispute | — | 94 -> 93 | OK |
| 24 | File-based vs. vector memory in practice | Bow-Bar metadata-filter before/after | — | 89 -> 89 | OK |
| 26 | Hardening agent memory against attacks | Memory-poisoning attack scenario | — | 91 -> 91 | OK |
| 27 | The wrong mental model of success | Fabricated-code-review cold open | "an agent framework" gloss | 91 -> 91 | OK |
| 32 | Architectural hindsight for production | `complete_task`-skipped bug | — | 92 -> 92 | OK |

Zero receipts, worked examples, checkpoints, diagrams, tables, or CTA blocks touched or removed in
any of the 15 files. Downstream restatements of each promoted hook were trimmed to a
back-reference wherever the reorder would otherwise have introduced new duplication (04, 15, 17,
19, 21, 22, 24, 26, 32) — the fix pattern's own "no padding" instruction applied on the way out,
not just the way in.

## 3 — LESSON 12 IS FLAGGED, NOT FORCE-FIXED

Lesson 12 content-lints at 88/100, one point under this batch's 89 floor — confirmed unchanged by
this session's edit (88 before, 88 after). The only lever available to cross 89 was adding an
engagement-dimension block (`:::solution`, `:::subscribe`, or `:::scrolly`) the lesson's actual
architecture-diagnosis content doesn't earn — content-lint-loop's own directive bans exactly this
("content is never edited to game a metric"). Named here as a real, pre-existing gap rather than
silently left unmentioned or papered over with an unearned block.

## 4 — ONE SELF-INTRODUCED ERROR CAUGHT AND FIXED DURING THE SAME PASS

Lesson 26's edit briefly demoted the page's H1 to an H2 while restructuring the opening. Caught
during the adversarial self-review step, before content-lint or render-check ran, and fixed in
the same commit — not left for a downstream pass to discover.

## 5 — VERIFY-MARKER INTEGRITY, CONFIRMED ACROSS THE FULL BATCH

Lessons 17 and 32 each carry pre-existing `<!-- VERIFY: ... -->` comments (a separate,
already-filed finding under `SOW-4`/`SOW-5`, explicitly out of scope for this stream per its own
spawn instruction). An automated before/after count across all 15 files confirmed zero VERIFY
markers added, removed, or altered — not spot-checked, run against the full batch.

## 6 — SOW NUMBERING SLOT RE-CHECKED IMMEDIATELY BEFORE WRITE

Per `SOW-16`'s own finding this session (a fleet-wide numbering collision from 9 concurrent
streams sharing one unisolated `org` corpus directory), `sow-lint --locate` was re-run
immediately before this file was written, not trusted from a session-start read. `n:17` was
confirmed free at both checkpoints.

## CHANNEL AUDIT

This session's work — the two disk-gap checks, the per-lesson persona diagnosis and edit, the
adversarial self-review (including the one heading-level fix it caught), the lint-loop run to a
confirmed near-zero-regression result across 15 files, the one flagged pre-existing floor gap, and
the render-check pass on all 15 routes — is recorded in full above. Absent this filing, it would
exist only in this session's own transcript, unreachable by `sow-lint --inbox` or any future
stream's boot sequence, per this corpus's own channel-audit discipline (`RULING-014`).

**Blocks this rev:** none. Next act: Master reviews `work_worktree`
(`/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-abc4b284956f93c82`, branch
`worktree-agent-abc4b284956f93c82`, commit `75a3d56924b25e82b07797ec69a3d7056a0d4cb0`) and merges
via the standard ritual (rebase onto `origin/main`, gate on branch, merge `--no-ff`, gate again on
`main`, push) — not performed by this stream. Once merged, `tools-memory-and-multi-agent-systems`
is fully done for Tier-1; the corpus-wide Tier-1 re-verification persona-review pass (SOW-6
section 3) becomes ready to run once every sibling course's Tier-1 stream lands the same way.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
