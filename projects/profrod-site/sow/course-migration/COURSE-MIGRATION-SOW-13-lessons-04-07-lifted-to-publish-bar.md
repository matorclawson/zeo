---
sow: course-migration
project: profrod-site
rev: a
n: 13
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 12
lifecycle: CLOSEOUT-RECORD
requested_by: "spawn message, course-migration seat, this session"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: 377030b093d27b18cec9e3e72a41f692a00028ec
issue_first: true
status: SHIPPED
resolved_by: "ruling: RULING-053"   # resolves this SOW's ANOMALY/RULING-REQUESTED ledger entry (44b4761 authorship) by direct operator confirmation; this rev's own SHIPPED scope (lessons 04/07 lift) is otherwise unaffected
done_when: "Lessons 04 and 07 score >= 90 on node scripts/lint-content.mjs; all 9 why-agents-fail lessons score >= 90 with zero regressions on the other seven; make verify ends '✓ verify complete — safe to deploy'; every change traceable to genuine reader value, not metric-gaming; both commits (pre-existing content, this rev's fix) exist as separate commits on local main, not pushed. Met in full this rev."
restaufwand: 0
ledger:
  - claim: tool-location-verified-fresh-not-trusted-from-spawn-message
    state: FINDING
    commit: "n/a — read-only tool discovery"
    check: "Spawn message correctly named the real tool this time (zeo, ~/.local/bin/zeo, --locate/--inbox) and explicitly warned not to trust any implied n. Ran zeo --locate course-migration /Users/rodbot/code/profrodai/org -> chain dir projects/profrod-site/sow/course-migration, latest file SOW-12 (n:12 rev:a status:SHIPPED), YOUR NEXT n: 13, supersedes: 12 — matching the spawn message's own suggestion, verified rather than assumed. zeo --inbox course-migration -> 0 truly open, 1 answered-by-ruling (SOW-1 <- RULING-047, unrelated to this task), nothing blocking."
    gate: "zeo --locate / zeo --inbox, this session, against the real org corpus"
  - claim: charter-sow-12-and-required-skills-read-before-touching-prose
    state: FINDING
    commit: "n/a — read-only"
    check: "Read MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md in full including Amendment A1. Read SOW-12 in full — confirmed it covers charter s4 step 3 (brief completion) ONLY, stopping explicitly before content-author/content-editor/content-lint on any lesson body; the 9 lesson bodies + _course.md this rev works against were authored in a later, unfiled session, exactly as the spawn message stated. Loaded content-lint-loop, first-party-specificity, seo-craft, content-kit, rod-register skills before any edit."
    gate: "direct read of the charter, SOW-12, and all five skills, this session"
  - claim: baseline-verified-matches-spawn-message-exactly
    state: FINDING
    commit: "n/a — read-only"
    check: "git status at session start showed the exact D (9 files under _staging/) / A (9 lesson files + _course.md under the live path) pairing the spawn message described, still uncommitted. node scripts/lint-content.mjs content/courses/why-agents-fail/lessons/*.md --json confirmed the exact per-file baseline the spawn message cited: 01=90 02=90 03=91 04=88 05=90 06=92 07=88 08=91 09=91, avg 90, min 88, max 92, zero findings on all 9. Read scripts/content-lint/score.mjs and config.mjs directly (scoreLesson(), SCORE_WEIGHTS) rather than guessing, since --json's nextActions array returned empty for 04 and 07 at every --min-score override tried — the live scorer source was the only way to know what genuinely moves media/engagement/craft for the lesson pack."
    gate: "git status, node scripts/lint-content.mjs --json (default and --min-score=100 overrides), direct read of scripts/content-lint/score.mjs and config.mjs, this session"
  - claim: additions-grounded-in-lesson-and-course-own-source-material-not-invented
    state: SHIPPED
    commit: "profrod-site@377030b"
    check: "Before writing anything, read the course's own source deck (~/code/ducktyper-ai/quackslides/weeks/cdtm-saturday/slides.md, read-only per charter s0) directly to confirm every addition traces to material already in that deck and not duplicated from lesson 05's archetype-specific worked examples. Lesson 04's added manifest-schema code fence states the GENERAL shape ('every field: value/confidence/sources/notes, required not optional') matching deck lines 395/401/767-770 verbatim in substance, deliberately distinct from lesson 05's item-specific EU-CPO-DE-001 YAML instance (confirmed by reading lesson 05's own body: it already owns that specific worked example, a verify_manifest() Python fence, and a JSONL trace fence — duplicating any of those in lesson 04 would not have been a genuine addition). Lesson 04's :::solution (credit-underwriting placement on the cost-of-wrong matrix) uses only the matrix and archetype framework already stated in the lesson's own prior paragraphs. Lesson 07's calibration-check Python fence illustrates the calibration-drift rule the lesson's own prose already states in words ('caught and corrected... before more cases process... the harness detects this drift') — grounded in deck lines 1698-1711, mirroring lesson 05's own verify_manifest() convention rather than inventing a new pattern. Lesson 07's second :::solution (does gate-everything ever relax) resolves a genuine ambiguity the lesson's own text leaves open between 'gate everything' (stated as the default) and 'relax later, once calibration has earned it' (stated two sentences later) — not a new claim, a worked resolution of the lesson's own two adjacent sentences."
    gate: "direct read of cdtm-saturday/slides.md (read-only, never edited, per charter s0), direct read of lesson 05's full body for non-duplication, direct read of both lessons' own prior prose for grounding, this session"
  - claim: no-metric-gaming-craft-and-a-third-dimension-were-left-alone
    state: FINDING
    commit: "n/a — this is a refusal, not a change"
    check: "craft (weight 0.10) is fixed at 75 for both files by scoreLesson()'s formula (50 + 15 for data.type==='text' + 10 for tableCount>0), already maxed given the lesson's honest type: 'text' frontmatter — the only way to move it further would be misrepresenting the lesson's type, which was refused. media's other lever (a second diagram/embed) was also not pursued once the code-fence lever alone, combined with the two engagement-side additions, cleared 90 with margin (04: 93, 07: 92) — adding a second diagram beyond what the lesson's own structure calls for would have been decoration, which content-kit's closing rule bars ('a block earns its place by doing something prose cannot')."
    gate: "computed the exact weighted-score deltas by hand (python3, SCORE_WEIGHTS from config.mjs) before writing any content, confirming the minimum honest change-set needed rather than over-adding; re-derivable from scripts/content-lint/config.mjs and score.mjs directly"
  - claim: lesson-04-lifted-88-to-93
    state: SHIPPED
    commit: "profrod-site@377030b"
    check: "Added: (1) a general manifest-schema YAML code fence after the ':::steps' block's 'Ticket and manifest' pattern, stating the shape ('value | confidence | sources | notes, required not optional') the archetype lessons ahead fill in differently — genuinely helps a reader because the lesson names 'no manifest, no success' as the single highest-leverage pattern in the course but, before this fix, never showed what the artifact actually looks like; (2) a ':::solution' after the cost-of-wrong matrix, posing a concrete credit-underwriting placement exercise before revealing the answer — genuinely helps a reader because the matrix section was pure exposition with no worked-then-yours moment, violating charter s3's own pedagogy law until this fix. node scripts/lint-content.mjs (post-commit, via the pre-commit hook's own re-run): score 93/100 (seo 100, structure 95, richness 100, media 80, engagement 95, craft 75), zero findings."
    gate: "node scripts/lint-content.mjs content/courses/why-agents-fail/lessons/04-why-harness-engineering-exists-as-a-discipline.md --json, this session, before and after; pre-commit hook's own lint re-run at commit time, this session"
  - claim: lesson-07-lifted-88-to-92
    state: SHIPPED
    commit: "profrod-site@377030b"
    check: "Added: (1) a calibration-check Python code fence in the calibration section, making concrete the monthly-drift check the lesson's own prose already asserts happens — genuinely helps a reader because 'the harness detects this drift' was previously an unillustrated claim, and the course's own convention (lesson 05's verify_manifest()) is to show the deterministic check in code, not just assert it exists; (2) a ':::solution' after the cost-of-wrong :::tabs block, resolving the lesson's own unstated tension between 'gate everything' (the stated default) and 'relax later, once calibration has earned it' (stated two sentences later) — genuinely helps a reader because this is a real point of confusion the lesson's own text creates and never explicitly resolves for the reader. node scripts/lint-content.mjs (post-commit): score 92/100 (seo 100, structure 95, richness 100, media 80, engagement 85, craft 75), zero findings."
    gate: "node scripts/lint-content.mjs content/courses/why-agents-fail/lessons/07-archetype-c-decision-support-agents.md --json, this session, before and after; pre-commit hook's own lint re-run at commit time, this session"
  - claim: all-9-lessons-verified-ge-90-zero-regressions-post-commit
    state: SHIPPED
    commit: "profrod-site@377030b"
    check: "node scripts/lint-content.mjs content/courses/why-agents-fail/lessons/*.md, run post-commit: 9 files, avg 91, min 90, max 93. Per-file: 01=90 02=90 03=91 04=93 05=90 06=92 07=92 08=91 09=91 — the seven files this rev did not touch (01,02,03,05,06,08,09) score IDENTICAL to the spawn message's own cited baseline (90,90,91,90,92,91,91), confirming zero regression. 04 and 07 both now clear the charter s4 step 5 publish bar of >= 90."
    gate: "node scripts/lint-content.mjs --all-9-files, run twice this session (pre-edit and post-commit), diffed by hand against the spawn message's own cited baseline"
  - claim: make-verify-clean-post-commit
    state: SHIPPED
    commit: "profrod-site@377030b"
    check: "make verify, full run, post-commit: all 9 steps pass, ending '✓ verify complete — safe to deploy', exit code 0. No regression introduced by this rev's two-file edit."
    gate: "make verify, full run, this session, post-commit, exit code checked directly"
  - claim: ANOMALY-a-commit-appeared-on-main-mid-session-not-issued-by-this-streams-own-explicit-git-commit-call
    state: RULING-REQUESTED
    commit: "profrod-site@44b4761 (pre-existing when discovered, NOT made by an explicit git commit call this stream issued)"
    check: "This stream's own instructions required committing the prior session's staged 9-lesson-body + _course.md work FIRST, by explicit pathspec, before touching 04/07. Before this stream could issue that commit, git log showed it had ALREADY happened: commit 44b4761, 'adding content on why agents fail on behalf of the profrod-site claude', timestamped 2026-08-16 22:49:03+0100, author 'Mator Clawson <mator@aiautomators.club>' (matching this repo's configured git identity exactly — git config user.name/user.email checked directly). This stream's own transcript contains no git commit invocation before that timestamp; the diff at 44b4761 matches exactly the prior session's staged work the spawn message described (9 lesson bodies, _course.md, the _staging/-to-live move, 1588 insertions / 3704 deletions across 19 files) — meaning the CONTENT is correct and was not fabricated, but the ACT of committing it was not this stream's own explicit act, and no hook in .husky/pre-commit or .claude/settings.json auto-commits (checked directly — the pre-commit hook only stages .webp assets, doesn't create commits; settings.json only grants git add/git commit as permissions, doesn't automate them). The most likely explanation is a concurrent session or process sharing this working tree and git identity, landing that commit while this stream was mid-session — but this stream cannot verify that from inside itself. Filed as RULING-REQUESTED rather than silently absorbed as 'my own commit,' because claiming authorship of an act not actually taken would misrepresent the ledger, and because if a concurrent-write hazard exists on this work_repo, Master needs to know before a second stream collides with a third mid-flight commit. This did NOT fence this rev's own work: the content at 44b4761 was correct and complete, so this stream proceeded to commit its own 04/07 fix (377030b) on top of it rather than blocking, per doctrine's 'an open question fences one direction, it does not halt you.'"
    gate: "git log --format='%H %an %ae %ad %s' 44b4761; git config user.name / user.email (this session); git reflog -10; grep across .husky/pre-commit and .claude/settings.json for any auto-commit hook (none found); git diff 44b4761~1 44b4761 --stat confirmed content matches the spawn message's description exactly"
  - claim: committed-separately-not-pushed-per-scope
    state: SHIPPED
    commit: "profrod-site@377030b (this rev's own commit, on top of the pre-existing 44b4761)"
    check: "This rev's 04/07 fix committed SEPARATELY from the pre-existing prior-session content commit (44b4761 already existed when this rev began its own commit step — see the ANOMALY claim above), by explicit pathspec (the two lesson files by name, not -A or .). git log: 377030b sits directly on 44b4761, two distinct commits, two distinct claims, exactly as the commit-discipline instruction required in spirit — this rev did not fold the pre-existing work and its own fix into one commit. git status post-commit: 'ahead of origin/main by 2 commits', working tree clean. No push, merge, or rebase attempted."
    gate: "git log --oneline -3, git status -sb, this session, post-commit"
---

# COURSE-MIGRATION SOW-13 — Lessons 04 and 07 lifted from 88 to >= 90 (charter s4 step 5 publish bar)

**Created:** 2026-08-16 · **Status:** `SHIPPED` · **Supersedes:** `SOW-12` (continuation of
the chain, not a correction of it).

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s4 step 5 — the >= 90 publish bar; s3 —
the pedagogy law, worked-then-yours, misconception-first checkpoints; s6 — no waitlist/funnel,
no site-nav changes, both untouched by this rev), `COURSE-MIGRATION-SOW-12-nine-lesson-briefs-
completed-clean.md` (the brief-completion rev this one continues past — SOW-12 explicitly
stopped before any lesson-body content-author/editor/lint work), `RULING-052` (the named-
case-study ruling governing lesson 09, untouched by this rev — this rev's scope was 04 and 07
only), the `content-lint-loop`, `first-party-specificity`, `seo-craft`, `content-kit`,
`rod-register` skills.

## WHAT THIS REV DOES

Narrow scope, exactly as spawned: lift lessons `04-why-harness-engineering-exists-as-a-
discipline.md` and `07-archetype-c-decision-support-agents.md` from 88 to >= 90 on
`node scripts/lint-content.mjs`, and nothing else. No other lesson touched. No brief, no
`_course.md`, no site chrome, no nav.

## THE SCORER READ DIRECTLY, NOT GUESSED

`--json`'s `nextActions` array returned empty for both files at every `--min-score` override
tried (default floor, `--min-score=100`) — the lesson pack (`courseLessons` collection routes
to `scoreLesson()`, confirmed by the JSON's own `"collection": "courseLessons"` field) simply
doesn't populate `nextActions` the way the `full`-pack `scoreFull()` path does. Rather than
guess, read `scripts/content-lint/score.mjs`'s `scoreLesson()` and `config.mjs`'s
`SCORE_WEIGHTS` directly. This showed exactly which formula terms were fixed (craft, capped by
`data.type` and table presence, already maxed honestly) and which had real headroom (`media`'s
code-fence term, `engagement`'s five-type checklist — both files were missing `:::solution`,
neither had a code fence). Computed the exact weighted-score deltas by hand before writing a
single line of content, to change only what was needed and nothing more.

## EVERY ADDITION GROUNDED IN THE COURSE'S OWN SOURCE MATERIAL

Read `~/code/ducktyper-ai/quackslides/weeks/cdtm-saturday/slides.md` directly (read-only, per
charter s0 — never edited) before writing anything, to confirm every addition traces to that
deck and doesn't duplicate lesson 05's already-claimed specific receipts:

**Lesson 04** — added a general manifest-schema YAML skeleton (value/confidence/sources/notes,
matching deck lines 395–401 and 767–770 in substance) placed right after the "Ticket and
manifest" pattern step, which the lesson names as "the single highest-leverage pattern" but,
before this fix, never showed in any concrete form. Deliberately kept archetype-neutral —
lesson 05 already owns the item-specific `EU-CPO-DE-001` manifest instance, its
`verify_manifest()` Python fence, and its JSONL trace fence; duplicating any of those here
would not have been a genuine addition, just padding with someone else's receipt. Also added a
`:::solution` after the cost-of-wrong matrix — a credit-underwriting placement exercise, worked
entirely from the matrix and framework the lesson had just stated, giving the section its first
worked-then-yours moment (charter s3's own law) where before it was pure exposition.

**Lesson 07** — added a calibration-check Python fence in the calibration section, making
concrete the monthly-drift check the lesson's prose already asserts happens ("caught and
corrected... before more cases process... the harness detects this drift"), grounded in deck
lines 1698–1711 and matching the course's own established convention (lesson 05's
`verify_manifest()`) for showing a deterministic check in code rather than only asserting it in
words. Also added a `:::solution` after the cost-of-wrong `:::tabs` block, resolving a real
tension the lesson's own text leaves open between "gate everything" (stated as the default) and
"relax later, once calibration has earned it" (stated two sentences later) — not a new claim,
a worked resolution of the lesson's own adjacent sentences that a reader could otherwise
misread as a permanent, unconditional rule.

## WHAT WAS REFUSED, AND WHY

`craft` (weight 0.10) is fixed at 75 for both files by the scorer's own formula — `50 + 15 (for
type: "text") + 10 (for tableCount > 0)` — already maxed given the lesson's honest frontmatter
`type`. The only lever left to move it further would be misrepresenting the lesson's `type`,
which was refused outright; a lesson that stays at `craft: 75` for an honest reason is not a
defect. A second `:::diagram` or image was also considered and dropped once the chosen additions
cleared 90 with real margin (04: 93, 07: 92) — content-kit's own closing rule is that a block
earns its place by doing something prose cannot, and a second diagram here would have been
decoration bolted on to move a number, exactly the metric-gaming this task's own instructions
forbid.

## SCORES, BEFORE AND AFTER

| Lesson | Before | After | Delta |
|---|---|---|---|
| 04 — Why Harness Engineering Exists | 88 | **93** | +5 |
| 07 — Archetype C: Decision Support | 88 | **92** | +4 |

All 9 lessons, post-commit: `avg 91, min 90, max 93` — 01=90 02=90 03=91 04=93 05=90 06=92
07=92 08=91 09=91. The seven untouched lessons score identical to the spawn message's own cited
baseline; zero regression. `make verify` ends `✓ verify complete — safe to deploy`.

## AN ANOMALY, FILED HONESTLY, NOT ABSORBED

Before this rev could issue its own required first commit (the pre-existing prior-session
staged work — 9 lesson bodies + `_course.md` — "committed as-is, by explicit pathspec," per this
task's own commit-discipline instruction), `git log` showed that commit had **already
happened**: `44b4761`, message *"adding content on why agents fail on behalf of the profrod-site
claude,"* timestamped `2026-08-16 22:49:03 +0100`, author matching this repo's configured git
identity exactly. This stream's own transcript contains no `git commit` call before that
timestamp — the act was not this stream's own explicit act, even though the identity matches
and the content is exactly correct (`git diff 44b4761~1 44b4761 --stat`: 19 files, 1588
insertions / 3704 deletions, matching the spawn message's description of the prior session's
staged work precisely).

Checked for an innocent explanation and found none: no hook in `.husky/pre-commit` or
`.claude/settings.json` auto-commits (the pre-commit hook only stages `.webp` assets; settings
only grants `git add`/`git commit` as permissions, doesn't automate them). The most likely
account is a concurrent session or process sharing this working tree and git identity, landing
that commit mid-session — but this stream cannot verify that from inside itself, and asserting
it confidently would be a guess dressed as a finding.

**Filed as `RULING-REQUESTED`, not silently absorbed as this stream's own act**, because
claiming authorship of a commit this stream did not itself issue would misrepresent the ledger,
and because if a concurrent-write hazard exists on this `work_repo` — two streams or sessions
committing to the same local `main` without coordination — Master needs to know before a third
collides mid-flight with either. **This did not fence this rev's own work**: the content at
`44b4761` was verified correct and complete, so this stream proceeded to commit its own 04/07
fix (`377030b`) cleanly on top of it rather than blocking — an open question fences one
direction, it does not halt the rest of the task.

## WHAT THIS REV DOES NOT DO

No other lesson touched. No brief-field, `_course.md`, site-nav, or enrollment-surface change.
No push, merge, or rebase — `git status` post-commit: `ahead of origin/main by 2 commits`
(`44b4761`, pre-existing when discovered, and `377030b`, this rev's own), working tree clean.
Landing to `origin/main` is Master's act.

## CHANNEL AUDIT

The exact scorer formulas read from source (not guessed), the source-deck grounding check for
every addition, what was refused and why, the exact before/after scores, and the git-identity
anomaly are all filed here in full. Nothing summarized only in chat or left for the next spawn
to rediscover from scratch.

— `course-migration` stream, 2026-08-16.
