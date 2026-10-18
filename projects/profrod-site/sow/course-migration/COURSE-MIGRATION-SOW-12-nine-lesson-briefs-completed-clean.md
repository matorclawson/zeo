---
sow: course-migration
project: profrod-site
rev: a
n: 12
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
lifecycle: CLOSEOUT-RECORD
requested_by: "ruling: RULING-052"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: 98523454d70b0dffe4d2fb0701dc5e98a00a8b72
issue_first: true
status: SHIPPED
resolved_by: "n/a — this rev resolves nothing further; it executes RULING-052's own next-act instruction"
done_when: "All 9 staged why-agents-fail lesson files carry complete brief fields (source, target, door, thesis, misconception, receipts, keyword, lineage, blocks, not-this), each brief-lint clean, receipts grounded in that lesson's own deck/speaker-note content (not generic paraphrase), lesson 09 crediting Rasa CALM by name per RULING-052, lessons 06/08 carrying not-this fields that direct the specific rework RULING-052 left unaffected. Met in full this rev."
restaufwand: 0
ledger:
  - claim: tool-location-verified-fresh-not-trusted-from-spawn-message
    state: FINDING
    commit: "n/a — read-only tool discovery"
    check: "Spawn message named a tool 'sow-lint' with --locate/--inbox flags. That name does not exist as a real tool anywhere in profrodai/org or profrod-site; the only disk match for 'sow-lint' is an unrelated directory (a repo name, not an executable) inside a completely different org (~/code/zeroemployeeorg/, ducktyper/quackverse material, nothing to do with profrodai). Read org/roles/TOOL-RUNBOOK.md directly: the real tool is `zeo`, on PATH at ~/.local/bin/zeo, invoked as `zeo --locate <stream> <corpus-path>` / `zeo --inbox <stream> <corpus-path>` from outside the corpus. Used the real tool for both required first acts instead of the name given in the spawn message."
    gate: "which zeo; zeo --help; direct read of org/roles/TOOL-RUNBOOK.md, this session"
  - claim: locate-and-inbox-run-next-n-is-12-not-13-as-spawn-message-assumed
    state: FINDING
    commit: "n/a — read-only"
    check: "zeo --locate course-migration /Users/rodbot/code/profrodai/org -> chain dir projects/profrod-site/sow/course-migration, latest file SOW-11 (n:11 rev:b status:SHIPPED), YOUR NEXT n: 12, supersedes: 11. The spawn message suggested n:13 and explicitly asked me to verify it myself — verification found it wrong. Filed as n:12. zeo --inbox course-migration -> 0 truly open questions, 1 answered-by-ruling (SOW-1 <- RULING-047, unrelated to this task's scope), nothing blocking this rev's direction."
    gate: "zeo --locate / zeo --inbox, this session, against the real org corpus"
  - claim: work-repo-verified-clean-at-the-expected-post-ruling-commit
    state: FINDING
    commit: "profrod-site@5e7282a (pre-existing, matches RULING-052 s1's cited fix commit exactly)"
    check: "git status at session start: 'nothing to commit, working tree clean', 'up to date with origin/main'. git log -1 -> 5e7282a, the exact commit RULING-052 names as Master's own content.config.ts _staging-exclusion fix. All 9 staged lesson files present at content/courses/_staging/why-agents-fail/lessons/, unfilled brief-stub shape confirmed (source/target/door/thesis/misconception/receipts/keyword/lineage/blocks/not-this, all blank/empty), rework_flag present on exactly 06/08/09 as SOW-11 left them."
    gate: "git status / git log / ls, this session"
  - claim: all-9-lesson-bodies-read-in-full-before-writing-any-brief
    state: FINDING
    commit: "n/a — read-only"
    check: "Read all 9 staged lesson files in full (raw marp slide HTML + speaker-note seed prose), not just SOW-11's summary. This surfaced concrete detail SOW-11's own account didn't need to enumerate: lesson 08's closing section carries not just the repo-link CTA and licensing pitch SOW-11 named, but also a distinct 'cohort tier early-access' pitch ('find me at the end and I'll add you to the early list') — a third promotional line in the same closing section, reading the same way as the licensing pitch under charter s6's waitlist/funnel bar. Flagged explicitly in lesson 08's brief `not-this` field rather than silently left for a later spawn to rediscover. Lesson 06's Q&A answer to the Rasa question also carries its own first-person DevRel pitch ('I work at Rasa as DevRel — talk to me at the end if you want developer licenses'), distinct from but adjacent to the Q&A beat itself SOW-11 flagged — folded into lesson 06's not-this field alongside the Q&A-framing fix."
    gate: "direct read of all 9 staged files' full bodies, this session"
  - claim: all-9-briefs-completed-grounded-in-each-lessons-own-content
    state: SHIPPED
    commit: "profrod-site@9852345"
    check: "All 9 staged files' brief-stub fields filled: source (specific deck path + slide/section range), target ('course-lesson', the resolvable bare-genre key), door (executive for lessons 01-03, engineer for lessons 04-09, matching the deck's own audience shift from the funder-facing why-ai-projects-fail material to the practitioner-facing cdtm-saturday archetype deep-dives), thesis, misconception, receipts (>= 5 first-party-specific items per lesson, drawn from the lesson's own worked examples, named companies/incidents, measured numbers, named practitioners), keyword, lineage (every named source credited: Mitchell Hashimoto, Ryan Lopopolo, Dex Horthy, Alex Krenel, S&P Global/451 Research, MIT NANDA, IBM, KPMG, BC Civil Resolution Tribunal, Klarna's own statements, and Rasa CALM on lesson 09), blocks, not-this. No receipt is generic AI-safety boilerplate — each is a named artifact, dated incident, or measured figure specific to that lesson's own source material."
    gate: "direct read of each lesson's own body content before writing its brief, this session; every receipts-field claim traceable to a specific line range in the source deck files read this session"
  - claim: lesson-09-credits-rasa-calm-by-name-per-ruling-052
    state: SHIPPED
    commit: "profrod-site@9852345"
    check: "Lesson 09's thesis names Rasa CALM's own architectural split (deterministic policy engine decides, generative LLM only phrases) as the taught pattern. lineage field states explicitly: 'Rasa CALM architecture, credited by name per RULING-052... as a named, credited case study rather than paraphrased into provider-agnostic language' and restates RULING-052's own grounds (deepest/most concrete architecture in the deck; six components; real flow-DSL example; explicit cost/failure-mode data; crediting is citation, not the uncredited borrowing Amendment A1 bars). receipts field includes the six-component architecture, the real refund_request flow-DSL YAML example from the deck, the explicit LLM-allowed/LLM-not-allowed boundary, and the $185k/year vs $2.5M/year cost comparison — all the concrete details RULING-052 s2 named as the grounds for named-case-study status. not-this field draws the line RULING-052 itself drew: named-case-study status is not license for promotional framing — no licensing ask, no DevRel contact framing, no vendor-recommendation-over-alternatives implication. Also states explicitly that this ruling does not reach back into lesson 06's separate, narrower Rasa Q&A flag, which stays flagged for paraphrase per RULING-052 s2's own closing line."
    gate: "direct comparison of lesson 09's filled brief fields against RULING-052 s2's stated grounds, this session"
  - claim: lessons-06-and-08-not-this-fields-name-the-specific-rework-required
    state: SHIPPED
    commit: "profrod-site@9852345"
    check: "Lesson 06's not-this field: names the exact Q&A line ('should we use Rasa for the structured half'), directs paraphrase to a provider-neutral 'policy-bound dialogue engine' framing per Amendment A1 and SOW-11's own note, allows Rasa to be named as one example but not the frame, bars the first-person DevRel pitch found in the same Q&A answer, and explicitly distinguishes this narrower fix from lesson 09's named-case-study status so a later spawn doesn't conflate the two. Lesson 08's not-this field: names all three promotional lines that must come out (repo-link CTA to github.com/RasaHQ/why-agents-fail, the DevRel licensing pitch, and the cohort-early-list pitch found during this session's own read), cites charter s6's waitlist/funnel bar as the standing rule these violate, and explicitly preserves the clean synthesis table / 19-item failure catalogue / convergence table / Monday-morning plan as content that stays untouched — only the closing promotional lines need rework."
    gate: "direct read of both not-this fields against the source lesson bodies, this session"
  - claim: brief-lint-passes-clean-on-all-9-after-one-real-fix
    state: SHIPPED
    commit: "profrod-site@9852345"
    check: "First brief-lint run failed all 9 files on brief/target-unresolved: an explicit content/courses/why-agents-fail/lessons/<file>.md target path does not resolve because that directory doesn't exist yet (only the _staging/ path does, by design at this pipeline stage). Root-caused by reading brief-lint.mjs's own resolveTargetPath() and TARGET_GENRES map directly: the bare genre key 'course-lesson' (matching the ORIGINAL unfilled stub's own value) resolves cleanly because it only requires content/courses/ to exist, which it does. Fixed by setting target: \"course-lesson\" on all 9 files. Re-ran: node scripts/content-tools/brief-lint.mjs content/courses/_staging/why-agents-fail/lessons/*.md -> all 9 print '✓', exit code 0, zero findings. Also independently gray-matter-parsed all 9 files in a loop (guarding against SOW-11's own YAML-escaping bug on this exact file set) -> 'ALL 9 FILES PARSE CLEAN', rework_flag confirmed still present on exactly 06/08/09."
    gate: "node scripts/content-tools/brief-lint.mjs (charter s4 step 3's own named tool), this session, both before (caught the defect) and after (confirmed the fix); direct gray-matter parse loop, this session"
  - claim: make-verify-runs-clean-with-staging-present-confirming-ruling-052s-fix-independently
    state: FINDING
    commit: "profrod-site@9852345 (no change to the fix itself — RULING-052's content.config.ts change, verified holding)"
    check: "Ran `make verify` in full against the work_repo with all 9 completed-brief staged files present. Full run: '[6/9] discovery' through '[9/9] content ready' all pass, ending '✓ verify complete — safe to deploy'. Specifically confirmed content-lint's staging exemption still holds: `node scripts/lint-content.mjs --staged` -> '✓ content-lint: no staged content markdown'. Grepped the full make verify log for any '_staging' or 'why-agents-fail' mention -> none, confirming the staged course is fully invisible to every gate, not merely non-erroring. This independently re-confirms RULING-052 s1's fix (profrod-site@5e7282a) without re-deriving it — this stream did not touch content.config.ts."
    gate: "make verify, full run, this session; node scripts/lint-content.mjs --staged, this session; grep across the full make verify log"
  - claim: only-brief-fields-changed-no-lesson-body-content-authored
    state: SHIPPED
    commit: "profrod-site@9852345"
    check: "git diff --stat on the commit shows exactly 9 files changed, 132 insertions / 81 deletions, all confined to each file's YAML frontmatter block (the brief-stub fields being filled in place of their blank placeholders). No lesson body (the marp slide HTML / speaker-note prose below the frontmatter) touched in any file. No content-author, content-editor, or content-lint invocation against any lesson body this session — content-lint was run only via --staged (which found no committable content markdown, by design) and never invoked directly against a staged lesson body's prose."
    gate: "git diff --stat and git show, this session, confirming the diff's shape matches this task's own scope fence"
  - claim: committed-not-pushed-per-scope
    state: SHIPPED
    commit: "profrod-site@9852345"
    check: "git add by explicit pathspec (the 9 lesson files by name, not -A or .), git commit -> 9852345, git status post-commit: 'ahead of origin/main by 1 commit', working tree clean. No push, merge, or rebase attempted — outside this stream's standing authority (Master-only acts) and outside this task's explicit scope."
    gate: "git status / git log, this session, post-commit"
---

# COURSE-MIGRATION SOW-12 — All 9 Course A staged lesson briefs completed, brief-lint clean

**Created:** 2026-08-16 · **Status:** `SHIPPED` · **Supersedes:** none (fresh `n:12`,
continuation of the chain after `SOW-11`/`RULING-052` — not a correction of either).

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s4 step 3 — brief completion; s6 — the
waitlist/funnel bar; Amendment A1 — the Rasa rework-not-exclude rule),
`COURSE-MIGRATION-SOW-11-course-a-deck-split-thematic-regroup.md` (the 9-lesson structure,
the three rework-flagged lessons, the site cross-check, both named forks), `RULING-052-
archetype-d-named-case-study-and-the-staging-gate-fixed.md` (both forks ruled: Archetype D
named case study, the `content.config.ts` staging-gate fix — this rev's own next-act),
`RULING-046` (via copy SOW-5, the Rasa-employment-history precedent RULING-052 draws the
same register logic from), the `brief-authoring` skill.

## WHAT THIS REV DOES

Charter s4 step 3 (brief completion) against all 9 staged `why-agents-fail` lesson
scaffolds. Stops there — no content-author drafting, no content-editor pass, no
content-lint run against any lesson body, matching this task's own scope fence and
`RULING-052 §4`'s explicit next-act instruction.

## TOOL VERIFICATION, NOT TRUSTED FROM THE SPAWN MESSAGE

The spawn message named a tool `sow-lint` with `--locate`/`--inbox` flags. That name does
not exist anywhere in `profrodai/org` or `profrod-site` — the only disk match for the
string "sow-lint" is an unrelated directory in a completely different org
(`~/code/zeroemployeeorg/sow-lint`, ducktyper/quackverse material). Read
`org/roles/TOOL-RUNBOOK.md` directly: the real tool is `zeo`, on PATH, invoked as
`zeo --locate <stream> <corpus-path>` from outside the corpus (it walks up to
`claude-md/CLAUDE.md`, so it must either run inside the corpus or be given the path
explicitly). Used the real tool for both required first acts instead of chasing the name
the spawn message gave.

**This also caught a real error in the spawn message's own assumption.** It suggested
`n:13` while explicitly asking me to verify. `zeo --locate course-migration
/Users/rodbot/code/profrodai/org` derived, from disk: latest filed SOW is `n:11 rev:b
status:SHIPPED`, **next n is 12**. Filed as `n:12`, not `13`. `zeo --inbox course-migration`
confirmed nothing open blocks this direction (0 truly open questions; 1 answered-by-ruling
item, `SOW-1 <- RULING-047`, unrelated to this task).

## WORK-REPO STATE VERIFIED FRESH

`git status`/`git log` at session start: clean, up to date with `origin/main`, `HEAD` at
`5e7282a` — the exact commit `RULING-052 §1` names as Master's own `content.config.ts`
`_staging`-exclusion fix. All 9 staged files present, unfilled brief-stub shape confirmed,
`rework_flag` present on exactly lessons 06/08/09 as `SOW-11` left them.

## EVERY LESSON'S BODY READ IN FULL BEFORE ITS BRIEF WAS WRITTEN

Not just `SOW-11`'s summary — the actual raw deck material (marp slide HTML + speaker-note
seed prose) in all 9 files, to ground every brief field in what that specific lesson
actually contains. This surfaced two things worth naming rather than silently absorbing:

**Lesson 08 carries a third promotional line beyond the two `SOW-11` named.** Alongside
the `github.com/RasaHQ/why-agents-fail` repo-link CTA and the DevRel licensing pitch, the
same closing section also pitches an unlaunched "cohort tier" early-access list ("find me
at the end and I'll add you to the early list"). This reads the same way as the licensing
pitch under charter s6's bar on "any waitlist mechanic inside a course" — flagged
explicitly in lesson 08's `not-this` field alongside the two `SOW-11` already named, rather
than left for a later content-author spawn to rediscover from the raw deck text.

**Lesson 06's Q&A answer carries its own first-person DevRel line**, distinct from but
adjacent to the "should we use Rasa for the structured half" Q&A beat `SOW-11` flagged:
"I work at Rasa as DevRel — talk to me at the end if you want developer licenses." Folded
into lesson 06's `not-this` field alongside the paraphrase-to-policy-bound-dialogue-engine
direction.

Neither of these changes the substance of what `RULING-052`/`SOW-11` already decided — both
are the same promotional-material category `SOW-11` already scoped for rework — but naming
them explicitly in each brief's `not-this` field means the content-author spawn doesn't
have to re-derive them from the raw slides.

## ALL 9 BRIEFS COMPLETED

Every brief-stub field (`source, target, door, thesis, misconception, receipts, keyword,
lineage, blocks, not-this`) filled on all 9 files, grounded in that lesson's own content:

1. **The demo worked, the project failed** — door: executive. Receipts: the Taco Bell
   18,000-cup incident, S&P Global's 42%-abandonment figure, the compounding-error math
   (95% per step -> ~60% at 10 steps -> ~36% at 20), the Stanford/Tsinghua 6x harness-variance
   finding.
2. **Five warning signs** — door: executive. Receipts: MIT NANDA's ~1/3 POC-abandonment
   finding, Character.AI's invented-license-number lawsuit, Klarna's public reversal quote,
   Munich v. Google and Air Canada liability rulings, Uber/Microsoft AI-budget pullbacks,
   KPMG's 26%-cost-visibility figure.
3. **What good looks like** — door: executive. Receipts: the staged-autonomy rollout
   pattern with Anthropic's own quoted guidance, IBM's 63%-no-governance-policy finding, the
   100-customer automation-vs-quality worked example, the five-headline failure timeline.
4. **Why harness engineering exists** — door: engineer. Receipts: LangChain's
   deepagents-cli benchmark jump (harness-only), Anthropic's +/-6-point infra-variance
   finding, the six named failure categories, trajectory poisoning/bullied agent with named
   sources (Horthy, Lopopolo).
5. **Archetype A** — door: engineer. Receipts: the five-component architecture, the worked
   YAML manifest, the dumb-zone/frontloaded-context countermeasures, real Nebius cost figures
   across four stacks.
6. **Archetype B** *(rework_flag preserved)* — door: engineer. Receipts: the two-halves
   split, sessions-as-processes isolation (credited to Alex Krenel/OpenClaw), the cron+heartbeat
   liveness pattern, real cost figures. `not-this`: directs the Rasa Q&A beat's paraphrase to
   provider-neutral "policy-bound dialogue engine" framing and bars the DevRel pitch found in
   the same answer.
7. **Archetype C** — door: engineer. Receipts: the calibration-drift worked table, the
   override-rate diagnostic bands, the EUR1.9M/year ROI worked example (flagged in `not-this`
   as illustrative arithmetic, not an audited case).
8. **Synthesis and wrap** *(rework_flag preserved)* — door: engineer. Receipts: the
   cross-archetype comparison table, the 19-item failure catalogue, the four-conversation
   convergence table. `not-this`: names all three promotional lines to remove (repo-link CTA,
   licensing pitch, cohort early-list ask) while explicitly preserving the clean synthesis
   content.
9. **Archetype D** *(rework_flag preserved, RULING-052 answered)* — door: engineer.
   `lineage` credits Rasa CALM by name per `RULING-052 §2`'s own grounds. Receipts: the
   six-component architecture, the real flow-DSL YAML example, the LLM-allowed/not-allowed
   boundary, the $185k/year-vs-$2.5M/year cost comparison. `not-this`: named-case-study status
   is not license for promotional framing — no licensing ask, no DevRel contact line, no
   implied vendor endorsement over alternatives; also explicitly notes this ruling does not
   reach into lesson 06's separate, narrower flag.

## BRIEF-LINT: ONE REAL DEFECT FOUND AND FIXED, THEN CLEAN ON ALL 9

First run failed all 9 on `brief/target-unresolved` — an explicit
`content/courses/why-agents-fail/lessons/<file>.md` target doesn't resolve because that
directory doesn't exist yet (only `_staging/` does, by design at this pipeline stage).
Root-caused by reading `brief-lint.mjs`'s own `resolveTargetPath()`/`TARGET_GENRES`
directly rather than guessing: the bare genre key `"course-lesson"` (the value the
*original* unfilled stub already carried) resolves cleanly because it only requires
`content/courses/` to exist. Fixed by setting `target: "course-lesson"` on all 9 files.
Re-ran: `node scripts/content-tools/brief-lint.mjs content/courses/_staging/why-agents-fail/
lessons/*.md` → all 9 print `✓`, exit code 0, zero findings. Independently gray-matter-parsed
all 9 in a loop (guarding against `SOW-11`'s own YAML-escaping bug on this exact file set) →
`ALL 9 FILES PARSE CLEAN`, `rework_flag` confirmed still present on exactly 06/08/09.

## MAKE VERIFY: CLEAN, INDEPENDENTLY RE-CONFIRMING RULING-052'S FIX

Ran `make verify` in full with all 9 completed-brief staged files present:
`✓ verify complete — safe to deploy`. `node scripts/lint-content.mjs --staged` →
`✓ content-lint: no staged content markdown`. Grepped the full log for `_staging` or
`why-agents-fail` — zero hits, confirming the staged course stays fully invisible to every
gate. This stream did not touch `content.config.ts`; this is independent re-confirmation of
Master's own fix holding under new, real staged content, not a re-derivation.

## WHAT THIS REV DOES NOT DO

No lesson body content authored — only frontmatter brief fields changed (`git diff --stat`:
9 files, 132 insertions / 81 deletions, confined to the YAML block). No content-author,
content-editor, or content-lint run against any lesson body. No fix or touch to
`content.config.ts`, `brief-lint.mjs`, or any other tooling. No push, merge, or rebase.

## RECEIPT

This rev executes `RULING-052 §4`'s own next-act instruction in full; nothing further is
open for a ruling to resolve. `resolved_by` is set to `n/a` — this SOW answers no prior
open question of its own, it discharges one.

## CHANNEL AUDIT

The tool-name discrepancy, the `n:12` vs. the spawn message's assumed `n:13`, the two
additional promotional lines found beyond `SOW-11`'s own account, the one real brief-lint
defect and its fix, and the full `make verify` re-confirmation are all filed here in full.
Nothing summarized only in chat or left for the next spawn to rediscover from scratch.

— `course-migration` stream, 2026-08-16.
