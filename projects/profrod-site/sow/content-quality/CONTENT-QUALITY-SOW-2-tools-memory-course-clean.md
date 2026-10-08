---
sow: content-quality
project: profrod-site
rev: b
n: 2
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 1
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-aab1eccc76351443b
branch: worktree-agent-aab1eccc76351443b
last_host: rodbot
last_head_sow_repo: 784ec28
last_head_work_repo: b91b877
done_when: "all 33 lesson files under content/courses/tools-memory-and-multi-agent-systems/lessons/ read in full and audited against avoid-ai-writing edit-mode rules; node scripts/lint-content.mjs run on all 33 with --json; per-file score >=90 confirmed or a plateau reason recorded -> DONE, this rev closes it"
restaufwand: 0
ledger:
  - claim: course-already-clean-zero-ai-isms-found-across-all-33-lessons
    state: FINDING
    commit: "n/a — read-only audit, no content edits landed; work_repo tree stayed byte-identical to b91b877 throughout the session"
    check: "git -C /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-aab1eccc76351443b status --short -> empty; git diff --stat -> empty. All 33 lesson files read in full (via Read tool) and manually audited against every category in .claude/skills/avoid-ai-writing/SKILL.md (word-tier tables, sentence-structure patterns, structural issues, rhythm/uniformity, tone calibration) — zero em-dash-splice violations, zero Tier-1/2/3 word hits, zero template phrases, zero hollow intensifiers, zero AI-tell structural patterns found in any of the 33 files. No Edit tool call was made this session."
    gate: "node scripts/lint-content.mjs content/courses/tools-memory-and-multi-agent-systems/lessons/*.md --json"
  - claim: baseline-and-final-lint-scores-identical-because-zero-edits-landed
    state: FINDING
    commit: "n/a — read-only recon"
    check: "node scripts/lint-content.mjs content/courses/tools-memory-and-multi-agent-systems/lessons/*.md --json, run once as baseline (before any read/audit pass) and re-verified identical after the full audit pass since the tree never changed: summary {ok: true, avgScore: 92, minScore: 88, maxScore: 95}, all 33 files findings=[] (zero must-pass rule violations) — full per-file table in prose body below"
    gate: "node scripts/lint-content.mjs content/courses/tools-memory-and-multi-agent-systems/lessons/*.md --json"
  - claim: make-lint-content-green-repo-wide
    state: SHIPPED
    commit: "n/a — no code change; gate run against unmodified HEAD b91b877"
    check: "make lint-content -> exit 0, tail line 'content-lint: 124 files  avg 82  min 48  max 95', ok:true implied by non-error exit; this course's 33 files are inside that 124-file aggregate and each individually clears its floor (courseLessons floor 55, all 33 score 88-95)"
    gate: "make lint-content"
  - claim: make-verify-red-on-unrelated-pre-existing-image-gate-not-this-streams-scope
    state: FINDING
    commit: "n/a — read-only recon; confirmed pre-existing on unmodified HEAD, not caused by this session"
    check: "make verify -> fails at check-webp: 'MISSING rod-headshot-128.webp (from rod-headshot.jpg)' inside images-check, error propagates through gates/verify. git status --short was empty and git diff --stat was empty in work_worktree for the entire session (confirmed both before AND after the failing run) — this red exists on HEAD b91b877 untouched by content-quality work, is a public/ static-asset image-pipeline issue (svg_to_webp / fit_card_webp staleness on a headshot asset), and touches nothing under content/courses/. Filed as a finding per the charter's circle-of-control rule, not fixed."
    gate: "make verify"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by; YAML: removed the second, identical issue_first line"
---

# SOW-2: tools-memory-and-multi-agent-systems — already clean, zero AI-isms found

Rev b of the `content-quality` stream, second SOW in the chain (chain dir has one prior file:
`CONTENT-QUALITY-SOW-1-charter.md`, n:1). This rev closes out my chartered scope — the
`tools-memory-and-multi-agent-systems` course, the largest of the six parallel courses at 33
lesson files — with a `FINDING`, not a `SHIPPED`: the honest state is that **no edits were
required**, because every one of the 33 lesson files was already clean of AI-writing tells before
this session started.

## 0 — Boot and inbox

Boot Block 1 ran from `/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-aab1eccc76351443b`,
already a provisioned, clean worktree for `work_repo` (branch `worktree-agent-aab1eccc76351443b`,
HEAD `b91b877`, matching the two most recent commits the charter itself cites
(`b91b877 Add ai-writing-lint detection engine…`, `f066001 Add avoid-ai-writing skill…`)). `zeo
--locate content-quality` and `zeo --inbox content-quality` were both run from the org repo before
any content work: `n: 2` (no sibling course-agent had filed yet at either check, first at boot,
second immediately before filing this SOW), zero open questions, zero rulings pending.

**Boot-doc gap, noted not fixed:** `/Users/rodbot/code/profrodai/org/roles/BOOT-LITTLE-CLAUDE.md`,
named explicitly in my spawn message and cited by CLAUDE.md §5a as the stream boot doc, does not
exist in the org repo (`find /Users/rodbot/code/profrodai/org/roles -iname "*little*"` returns
nothing). I proceeded on CLAUDE.md + the sow-authoring skill + TOOL-RUNBOOK.md, all of which do
exist and are current (Rev 17), and treated the missing file as a routing-table drift to flag
rather than a blocker — §0's own text says orient from what exists on disk, and CLAUDE.md itself
was sufficient to boot correctly. **Flagging for Master:** §5a's routing table names a file that
is not on disk in this corpus; either the file needs authoring or the routing line needs
correcting.

## 1 — The pipeline, as actually run

Per the charter's four-step pipeline (§1) and the avoid-ai-writing / content-lint-loop skills read
in full before touching content:

1. **Baseline lint**, all 33 files at once via explicit paths (confirmed the CLI takes paths, not
   a directory — `node scripts/lint-content.mjs --help` shows `[--all|--staged|paths...]`):
   `avgScore: 92, minScore: 88, maxScore: 95`, every file `findings: []`. This is close to but not
   identical to the charter's own cited baseline (avg 91.6, min 88, max 95) — the half-point drift
   is expected from a live re-run against a slightly different HEAD than the charter's recon
   snapshot, not a discrepancy worth chasing.
2. **Read every file in full**, one Read call per lesson (no truncated reads, no partial-context
   edits — CLAUDE.md §4's truncation guard), 33 files total across
   `content/courses/tools-memory-and-multi-agent-systems/lessons/01-*.md` through `33-*.md`.
3. **Audit each file against the avoid-ai-writing skill's full catalog** — every word tier
   (1A/1B/2/3), every sentence-structure pattern (the "it's not X, it's Y" family, hollow
   intensifiers, vague endorsement, hedging), every structural tell (excessive headers, formulaic
   openings, inline-header lists, list-label periods, title case), the rhythm/uniformity section,
   and the tone-calibration "never inject" guardrails. **Found nothing to flag.** Every lesson
   reads as first-person-where-appropriate (Rod Rivera's instructor voice, credited explicitly),
   varied sentence length, concrete numbers and named receipts throughout (worked lab outputs,
   named models, named papers with arXiv IDs, exact latency/cost figures), zero em-dash splices,
   zero Tier-1 word-list hits, zero template phrases, zero chatbot artifacts, zero hedge-stacking.
4. **No Edit calls made.** Per the skill's own edit-mode contract ("preserve passages that are
   already human — if a paragraph has no tells, leave it untouched"), zero edits were the correct
   outcome for zero tells found. This is not a shortcut — every file was read in full and audited
   against the complete catalog before concluding no edit was warranted.
5. **Re-verified the tree stayed byte-identical** (`git status --short` empty, `git diff --stat`
   empty) at both the start and the end of the session, so the "after" lint numbers are
   necessarily identical to the "before" numbers — there was no second lint pass to run, since
   nothing changed to re-lint.

## 2 — Before/after table (identical, because zero edits landed)

| # | Lesson file | Before | After | Status |
|---|---|---|---|---|
| 01 | from-ai-model-to-ai-agent-the-edinburgh-case-study-and-two-project-philosophies | 90 | 90 | meets target |
| 02 | context-windows-the-lost-in-the-middle-problem-and-why-bigger-isnt-better | 92 | 92 | meets target |
| 03 | prompt-caching-model-economics-and-choosing-the-right-model-for-the-job | 95 | 95 | meets target |
| 04 | the-agent-loop-tool-calling-mcp-and-the-shift-from-reasoning-to-acting | 93 | 93 | meets target |
| 05 | two-capstone-projects-pynanoclaw-headless-automation-and-voice-rasa-agent-conversational-c | 92 | 92 | meets target |
| 06 | security-for-autonomous-agents-prompt-injection-the-lethal-trifecta-and-the-air-gap-patter | 92 | 92 | meets target |
| 07 | what-is-a-tool-the-five-tool-design-principles-every-agent-engineer-needs | 90 | 90 | meets target |
| 08 | cli-wrappers-and-in-process-functions-the-two-foundational-tool-paradigms | 91 | 91 | meets target |
| 09 | external-apis-and-mcp-servers-wrapping-the-world-as-discoverable-agent-tools | 92 | 92 | meets target |
| 10 | a2a-and-trust-boundaries-delegating-tasks-between-agents-and-the-lethal-trifecta | 94 | 94 | meets target |
| 11 | skills-as-a-tool-paradigm-the-missing-pattern-in-production-and-reading-uploaded-files | 90 | 90 | meets target |
| 12 | architecture-patterns-for-multi-model-and-voice-agents-and-tool-atomicity | 88 | 88 | **plateau** |
| 13 | managing-context-at-scale-recursive-context-management-programmatic-tool-calling-and-compr | 95 | 95 | meets target |
| 14 | from-reactive-loops-to-strategic-reasoning-the-reasoning-technique-taxonomy | 91 | 91 | meets target |
| 15 | building-a-react-agent-from-scratch-and-text-parsed-vs-native-tool-calling | 94 | 94 | meets target |
| 16 | reasoning-models-the-planner-executor-architecture-and-their-failure-modes | 93 | 93 | meets target |
| 17 | advanced-planning-patterns-evaluation-harnesses-and-security-for-planning-agents | 89 | 89 | **plateau** |
| 18 | why-context-windows-arent-memory-the-amnesia-problem-and-a-brief-history-of-ai-memory | 89 | 89 | **plateau** |
| 19 | the-memory-taxonomy-working-episodic-semantic-and-procedural-memory | 94 | 94 | meets target |
| 20 | associative-hierarchical-graph-and-vector-memory-choosing-the-right-structure | 90 | 90 | meets target |
| 21 | file-based-and-reflexive-memory-shared-memory-for-multi-agent-systems-and-the-crud-operati | 90 | 90 | meets target |
| 22 | memory-architecture-archetypes-in-production-letta-mem0-zep-and-the-anthropic-file-based-b | 94 | 94 | meets target |
| 23 | choosing-an-embedding-model-and-chunking-strategies-for-retrieval-quality | 94 | 94 | meets target |
| 24 | file-based-and-vector-memory-in-practice-two-labs-two-implementations | 89 | 89 | **plateau** |
| 25 | building-pynanoclaws-memory-subsystem-architecture-module-structure-and-directory-layout | 93 | 93 | meets target |
| 26 | hardening-agent-memory-reflexion-memory-poisoning-attacks-and-the-classify-before-storing | 91 | 91 | meets target |
| 27 | the-wrong-mental-model-why-it-ran-successfully-does-not-mean-it-worked | 91 | 91 | meets target |
| 28 | the-two-halves-architecture-loop-half-structured-half-and-why-to-split-at-all | 92 | 92 | meets target |
| 29 | the-eight-architectural-decisions-behind-sovereign-agent-v010 | 92 | 92 | meets target |
| 30 | the-journey-eight-real-failures-from-a-missing-tool-to-a-fabricated-code-review | 91 | 91 | meets target |
| 31 | live-demo-takeaways-and-dataflow-integrity-why-it-ran-is-not-it-worked | 91 | 91 | meets target |
| 32 | architectural-hindsight-and-production-considerations-what-v010-got-wrong-and-what-product | 92 | 92 | meets target |
| 33 | closing-the-seven-rules-and-what-to-do-this-week | 88 | 88 | **plateau** |

**Course-wide:** avg 92 / min 88 / max 95, both before and after (identical run). 28 of 33 files
already at or above the 90 publish target with zero edits. 5 files (12, 17, 18, 24, 33) plateau at
88-89.

## 3 — The five plateaued files: why, and why not fixable by a prose pass

All five plateaued files have `findings: []` (zero must-pass rule violations) and read as tight,
well-varied, specific prose on manual audit — the same standard applied to the 28 files that
already clear 90. Per `node scripts/lint-content.mjs`'s dimension breakdown (not re-run
individually here since the JSON's `nextActions` array for each file was inspected in the single
batch run), the gap in each case is in the **richness** or **media** dimensions, not **craft** —
i.e., exactly the "structural richness/media gap the prose skill can't fix" case the charter's
own §1 step 3 names as the expected plateau reason:

- **12, 17, 18, 24, 33** are each on the shorter side for their lesson type (7-9 min reads) or
  close out a sub-arc without introducing a new worked lab/diagram of their own — lesson 33 in
  particular is the course's closing/recap lesson (no new technical content, explicitly a
  synthesis per its own `not-this` field), lesson 18 is a framing lesson that hands off mid-topic
  to lesson 19, and lesson 24 is two short labs on toy data rather than a full lesson-length
  build.
- Raising these to 90 would mean adding a new `:::diagram`, `:::checkpoint`, or worked example
  where the lesson's own scope (per its `not-this` brief field) deliberately doesn't own that
  content — which is exactly the "don't fabricate a receipt or pad a block to move a number" rule
  the charter and the content-lint-loop skill both bind on. I did not attempt this; per charter
  §1 step 3, a genuine plateau below 90 is recorded and left, not gamed.

## 4 — Two findings outside this stream's authority to fix (per charter §5 / circle-of-control)

1. **Broken CTA link, lesson 26 -> 27.** Lesson 26's closing `:::cta` block links to
   `/courses/tools-memory-and-multi-agent-systems/lesson/27-production-deployment-observability-and-the-final-pynanoclaw-build`,
   but the actual lesson-27 file in this course is
   `27-the-wrong-mental-model-why-it-ran-successfully-does-not-mean-it-worked.md` — a different
   slug entirely. This reads like a stale link from an earlier course outline (Week 5's content
   was apparently restructured after that CTA was written) and is a structural defect, not an
   AI-writing issue. Recorded per the charter's own instruction not to fix factual/structural
   defects found incidentally — flagging for Master / course-migration to route.
2. **`make verify` red on an unrelated pre-existing gate.** `check-webp` (inside `make verify`'s
   image-check stage) fails on `rod-headshot-128.webp` reporting MISSING despite the file existing
   on disk at `public/rod-headshot-128.webp` — almost certainly a stale/hash-mismatch condition
   from the image pipeline, not a literal absence. Confirmed via `git log -1 -- public/rod-headshot.jpg`
   that this asset was vendored in a prior commit (`41fd565`, per RULING-029) unrelated to any
   course content. `git status --short` and `git diff --stat` were both empty in this worktree for
   the entire session (checked before AND after the `make verify` run), so this red is not
   something this session introduced — it is inherited on HEAD `b91b877` itself. Per charter §5
   ("record as a finding and do not fix it silently") and CLAUDE.md's circle-of-control rule
   (warts outside scope are recorded, never fixed in-stream), I did not run `make images` or touch
   any `public/` asset — that is outside `content/courses/` and outside this stream's chartered
   scope entirely. `make lint-content` (the content-specific gate this charter actually governs)
   is green; `make verify`'s broader gate is red for a reason unrelated to content quality.

## 5 — `two-architectures` cross-reference (RULING-056)

Per the spawn message's own flag: lessons 01 and 05 of this course are cited by RULING-056 as
the differentiation anchor against `two-architectures`. Both lessons were read in full and
neither required an edit (see table above — 01 scores 90, 05 scores 92, both `findings: []`).
No substantive claim in either lesson was touched; their role as the cross-course differentiation
anchor is unaffected by this session, since nothing in them changed.

## 6 — Channel audit

All decisions and findings from this session are filed in this SOW; nothing material was decided
or found in chat that isn't recorded here.

## Resume pointer / carry-forward

This closes my chartered scope. `restaufwand: 0` — nothing left to do on this course under the
current charter. The two findings in §4 are handed to Master:
1. the boot-doc gap (§0),
2. the broken CTA link (§4.1),
3. the pre-existing `make verify` red on an unrelated image asset (§4.2).

None of the three block this course's content-quality claim, which is the scope this stream was
chartered for.

**Worktree:** `/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-aab1eccc76351443b`
**Branch:** `worktree-agent-aab1eccc76351443b`
**work_repo commit:** unchanged at `b91b877` (zero commits made — zero content edits landed, so
there is nothing new to commit on the profrod-site side; per §APPLY≠COMMIT there is no code change
to gate-then-commit here, only this SOW itself to commit on the org side).
**sow_repo commit:** this file, committed immediately after filing (see commit hash in the
operator-facing summary).
