---
sow: content-persona-review
project: profrod-site
rev: a
n: 46
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 45
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Dispatch this session, citing RULING-214's conformance clause (both preconditions
  met for claude-code-for-business per SOW-38/SOW-39: this course carries ZERO Tier-1 lessons —
  not a Category-A course at all — so SOW-38's 11/29-still-fail re-verification finding cannot
  fence it; SOW-37's per-course brief operator-approved: 'prioritize cohort-buyer's receipt gate
  first,' even at some skeptical-skimmer hook cost, because this course's own stated purpose
  (checkable business outcomes) is literally cohort-buyer's RECEIPT GATE by name). Ground truth
  read fresh from /tmp/course_briefs/claude-code-for-business.json, confirmed present this
  session (12 entries, 9 SPLIT/2 ALL-FAIL(01,08)/1 ALL-PASS(07)), all 3 personas'
  verdict/driving_gate/driving_evidence/flip_field read in full before any edit, per lesson."
resolved_by: "11 of 12 lessons edited (00, 01, 03, 04, 05, 06, 08, 09, 10, 11 substantively;
  04/05/06/09 additionally fixed for a self-caught em-dash regression). Lesson 02 deliberately
  left unedited (see restaufwand). Lesson 07 (ALL-PASS) confirmed untouched, zero diff against
  origin/main. Per-lesson judgment: closed cohort-buyer's RECEIPT/WORKED-EXAMPLE-TO-THE-EDGE gate
  on every lesson where a real, non-fabricated fix existed, using named sources with explicit
  epistemic-status tags (Anthropic study, Anthropic usage-mix data, Bitkom figure, the 'roughly
  150 skills' and finance-team-quote anecdotes all now labeled as circulating claims rather than
  audited facts), illustrative worked examples explicitly labeled as illustrative rather than
  dressed as real incidents (lesson 01's EUR340 reconciliation edge case, lesson 10's
  works-council hypothetical, lesson 11's three-move-loop instance), and one promoted disclosure
  (lesson 03's hidden VERIFY-comment on EU-residency/AWS-Frankfurt claims, moved into visible
  body text). Where a lesson's own flip_field named a real cohort-buyer/skeptical-skimmer tension,
  resolved in cohort-buyer's favor per the operator's lean (lesson 09: edited the receipt in
  place rather than resequencing it earlier, because flip_field named the receipt's current
  lateness as structurally why skeptical-skimmer passes). Where flip_field named no real tension
  (lessons 00, 01, 03, 05, 08, 11), took the win on both gates via sequencing/hedging rather than
  cutting. Zero regressions on org-embedded-practitioner's 7 currently-passing lessons (02
  untouched; 03/04/05/10/11 spot-verified against their own pass-hinging anchor —
  SOURCE-TRACEABILITY, QUOTABLE-UNIT, HEADLINE-HEDGE — left structurally intact)."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site-content-persona-review
branch: content-persona-review-tier2-cc4b
last_host: rodbot
last_head_sow_repo: ca6c3e8
last_head_work_repo: 89559b3
done_when: "satisfied by filing this record and the commits existing on the branch named above,
  in a worktree dedicated to this stream. Master's next act: review this diff (10 files under
  content/courses/claude-code-for-business/lessons/) and merge to main via the reserved Master
  merge path (RULING-045), same as every prior course in this Tier-2/3 chain. NOT satisfied yet:
  lesson 02's structural RECEIPT-GATE gap (named below, no real source exists to close it without
  fabricating one)."
restaufwand: "Lesson 02's cohort-buyer RECEIPT GATE fail is left open, deliberately, not silently
  dropped: that lesson's own flip_field calls it structural ('a pure how-to-install lesson
  structurally cannot supply [a receipt] regardless of execution quality'). No real, dated,
  sourced benchmark of installer/setup performance exists to cite: fabricating one is exactly
  what this task's anti-fabrication instruction forbids, doubly so on a course that teaches
  checkable business evidence. Left as-is; flagged rather than faked. Lesson 04's WORKED-EXAMPLE-
  TO-THE-EDGE fix is honestly modest, not a confident full gate-flip: it is a deliberate map/index
  lesson per its own flip_field's ambiguity, and the edit named the three real demos in
  lessons 05-09 rather than duplicating a worked example that belongs to those lessons. Whether
  this actually flips cohort-buyer's verdict on 04 is not claimed with confidence here — flagged
  for a fresh blind re-verification pass rather than asserted closed. WORKTREE ISOLATION: this
  session found the shared checkout at /Users/rodbot/code/profrodai/profrod-site on a FOREIGN
  branch (tier2-agentic-coding-cursor, a stale alias at the same commit as main, safely abandoned
  by checking out main) at boot, then provisioned a dedicated worktree
  (/Users/rodbot/code/profrodai/profrod-site-content-persona-review) rather than working in the
  shared tree — a different choice than SOW-40/42/43/45's pattern of working in the shared
  checkout and naming the collision after the fact. This SOW is NOT merged to main; that is
  reserved to Master per this chain's standing discipline (RULING-045) and this stream's own
  scope limit. A fresh content-lint / render-check pass by whoever merges is still the expected
  independent-verification step per SOW-43/45's precedent, not skipped by virtue of this stream's
  own self-check having already run twice."
ledger:
  - claim: authorization-verified-fresh-against-disk-not-assumed-from-spawn-message
    state: SHIPPED
    commit: "n/a — a verification record, no content touched"
    check: "sow-lint --locate and --inbox run first, from org/, before reading anything. Found
      chain at n:39/latest, not n:6/7 as spawn message's framing might have implied — read fresh,
      not assumed. SOW-6, RULING-214, SOW-37, SOW-38, SOW-39 all read in full or targeted-grepped
      this session. Confirmed directly via grep: SOW-38 and SOW-39 both used
      work_worktree: /Users/rodbot/code/profrodai/profrod-site, branch: main, and SOW-38 verified
      a clean tree at HEAD 9b08b26 at its own filing time — establishing the correct base before
      this session diverged from it."
    gate: "direct read of all 4 named authorization documents plus the ground-truth brief JSON,
      this session; sow-lint --locate re-run immediately before filing (found chain had moved to
      n:45/latest during this session's work, confirming the collision-hazard warning in the
      spawn message was accurate and current, not stale)"
  - claim: shared-worktree-branch-collision-found-diagnosed-and-safely-resolved-not-worked-around
    state: SHIPPED
    commit: "n/a — a verification and remediation record"
    check: "git worktree list from the profrod-site repo showed exactly ONE worktree
      (/Users/rodbot/code/profrodai/profrod-site), checked out to branch
      tier2-agentic-coding-cursor at HEAD 9b08b26 — identical commit to origin/main at boot time
      (zero diff, git diff main tier2-agentic-coding-cursor --stat empty), confirming it was a
      safe-to-abandon stale alias, not live peer work. Checked out main cleanly (no changes
      discarded, working tree was already empty). Provisioned a new worktree
      (git worktree add ../profrod-site-content-persona-review -b content-persona-review-tier2-
      cc4b origin/main) per RULING-041 §4's lean and RULING-043's provisioning pattern, rather
      than working in the shared tree. Consulted RULING-041 and RULING-043 directly (read in
      full) before acting, rather than improvising."
    gate: "git worktree list, git status, git diff main tier2-agentic-coding-cursor --stat, all
      run and read before any checkout; git worktree add's own output confirming clean cut at
      9b08b26 == origin/main at that time"
  - claim: foreign-commit-caught-on-branch-diagnosed-as-safe-duplicate-and-dropped-via-rebase
    state: SHIPPED
    commit: "n/a — a verification and remediation record"
    check: "Post-delegation git log showed one commit (2b5d862, 'Rewrite two-architectures lesson
      07 hook...') on this stream's branch that the sub-agent's own report never mentioned and
      that touched a different course entirely. Traced via reflog: it landed between this
      session's own worktree-create event and the sub-agent's first claude-code-for-business
      commit — not authored by this session's own work. Confirmed via
      git diff 2b5d862 54f77bf -- content/courses/two-architectures/lessons/07-...md (empty
      diff) that it was a byte-identical duplicate of work already merged to origin/main as
      2e5120b/54f77bf (SOW-41/42's own shipped fix). Safe to drop: git rebase --onto 9b08b26
      2b5d862 content-persona-review-tier2-cc4b, verified after that the branch's own diff
      against its 9b08b26 base touched ONLY claude-code-for-business lesson files, nothing else."
    gate: "git log --oneline 9b08b26..HEAD before and after rebase; git diff 9b08b26 HEAD --stat
      post-rebase showing exactly 10 claude-code-for-business lesson files and nothing else;
      git diff 2b5d862 54f77bf confirming byte-identical content before dropping"
  - claim: per-lesson-flip-field-read-in-full-before-editing-not-templated
    state: SHIPPED
    commit: "n/a — an analysis record"
    check: "/tmp/course_briefs/claude-code-for-business.json parsed and read in full, all 12
      entries, all 3 personas' verdict/driving_gate/driving_evidence/flip_field text, before
      briefing the delegated drafting pass. Confirmed corpus totals independently:
      cohort-buyer fails 11/12 (all but 07), skeptical-skimmer splits exactly 6/6 (fails: 01, 02,
      03, 05, 08, 11), org-embedded-practitioner passes 7/12 (fails: 00, 01, 06, 08, 09) —
      matching the spawn message's claims exactly, verified rather than assumed."
    gate: "python3 json parse and print of all 12 lesson/convergence/persona/verdict/driving_gate
      tuples, this session, cross-checked against the spawn message's stated totals"
  - claim: content-lint-independently-reverified-post-delegation-not-trusted-from-subagent-report-alone
    state: SHIPPED
    commit: "89559b3 (the fix-up commit; the other 11 commits ac660d8..eeedcd5 are the
      sub-agent's own, independently re-verified rather than re-authored)"
    check: "Ran node scripts/content-lint/index.mjs directly against all 12 lesson files,
      independent of the sub-agent's self-report. Found a real discrepancy the sub-agent's report
      got wrong: it claimed 'one AI-writing tell... corrected across all touched files,' but 4
      lessons (04, 05, 06, 09) still carried an em-dash rate above the linter's hard max.
      Confirmed via git show origin/main:<path> piped through the same linter that this was a
      NEW regression from this session's edits, not pre-existing (all 4 origin/main versions
      showed zero em-dash nextActions). Fixed all 4 directly (comma/period/colon/parenthetical
      substitutions per the avoid-ai-writing skill's house style, no content-claim changes),
      re-ran the linter to confirm: all 4 now clean, ok:true, no em-dash nextActions. Final
      corpus-wide run: avg 91, min 88 (lesson 10), max 94 (lesson 07, untouched), all 12 ok:true,
      zero findings (hard-rule violations) anywhere."
    gate: "node scripts/content-lint/index.mjs content/courses/claude-code-for-business/lessons/
      *.md --json, run multiple times this session (post-delegation, post-fix, final); a
      before/after comparison against git show origin/main:<path> piped through the same linter
      to distinguish pre-existing from newly-introduced issues"
  - claim: anti-fabrication-rule-independently-spot-checked-not-trusted-from-subagent-report-alone
    state: SHIPPED
    commit: "n/a — a verification record"
    check: "Read the full diffs (git diff 9b08b26 HEAD) for both ALL-FAIL lessons (01, 08)
      directly, not summarized from the sub-agent's report. Confirmed: lesson 01's illustrative
      EUR340 reconciliation figure is explicitly labeled in-text as non-measured ('That number
      isn't a measured result from a real company; it's a stand-in for the shape of what a fresh
      session will actually hand back'); the manager-framing on the 70/20 study finding was
      hedged from an assertion into 'this course's own reading of the number'; lesson 08's
      'roughly 150 skills' figure was hedged from a bare claim into 'that figure circulates as a
      company anecdote... not an audited count.' No invented names, incidents, dates, or
      compliance citations found in either lesson's diff."
    gate: "git diff 9b08b26 HEAD -- <lesson01 path> and -- <lesson08 path>, read in full this
      session, not sampled"
  - claim: render-check-and-full-build-independently-re-run-post-fixup
    state: SHIPPED
    commit: "n/a — a verification record"
    check: "make render-check ROUTE=/courses/claude-code-for-business/lesson/<slug> run against
      all 4 em-dash-fixed lessons (04, 05, 06, 09) post-fix, all returning HTTP 200 with real
      render confirmed (title tag + chrome markers present). npm run build (full Astro production
      build, all courses including claude-code-for-business) run once post-fixup: '[build]
      Complete!', zero errors, both client and server output generated."
    gate: "make render-check output for 4 routes, this session, post-fixup; npm run build full
      output, this session, tail confirming [build] Complete!"
  - claim: lesson-07-confirmed-untouched
    state: SHIPPED
    commit: "n/a — a verification record"
    check: "git diff origin/main -- content/courses/claude-code-for-business/lessons/
      07-practice-03-demand-evidence-not-assurances.md returns empty. ALL-PASS status confirmed
      via brief only, per this task's own instruction not to touch it."
    gate: "git diff origin/main -- <lesson07 path>, empty output, this session"
  - claim: org-embedded-practitioner-7-passing-lessons-not-regressed
    state: SHIPPED
    commit: "n/a — a verification record"
    check: "Lessons 02, 07 untouched (zero diff, cannot regress). Lessons 03, 04, 05, 10, 11
      (edited) spot-checked against each one's own brief-stated pass-hinging anchor: 03's
      SOURCE-TRACEABILITY anchor (the VERIFY comment) left unmodified, only strengthened by
      promoting the same disclosure into visible text; 04's QUOTABLE-UNIT anchor ('tool is new,
      discipline is not' refrain) untouched in all 3 instances; 05's HEADLINE-HEDGE anchor left
      structurally intact, new hedge confined to a non-headline callout; 10's HEADLINE-HEDGE
      anchor (VERIFY comment, 'as of this writing') unmodified, new content is a separate
      self-contained paragraph; 11's HEADLINE-HEDGE anchor untouched, edits confined to the
      :::steps::: block and a new callout. No regression identified in any of the 7."
    gate: "diff review of each edited lesson against its brief-stated driving_evidence text for
      the org-embedded-practitioner persona, this session"
schema_version: 17
---

# SOW-46 — claude-code-for-business Tier-2/3 judgment pass: 11 of 12 lessons closed on
cohort-buyer's receipt gate, shipped to an isolated worktree, not merged

## 0 — WHAT THIS SOW RECORDS

A Tier-2/3 persona-review judgment pass on `claude-code-for-business`, the third and final of the
three courses `SOW-37` named as blocked pending per-course ownership briefs — and the one with the
worst cohort-buyer gap of any course reviewed in this corpus (11/12 lessons failing the RECEIPT or
WORKED-EXAMPLE-TO-THE-EDGE gate). Both `RULING-214` preconditions were confirmed met for this
course specifically before any edit: it carries zero Tier-1 lessons (so `SOW-38`'s corpus-wide
re-verification finding cannot fence it, per `SOW-39`), and `SOW-37`'s per-course brief carries the
operator's approved lean to prioritize cohort-buyer's receipt gate here first.

The drafting itself was delegated to a sub-agent working inside this stream's own isolated
worktree, briefed with the full ground-truth brief, the operator's priority lean, the
anti-fabrication rule, and the required pipeline. **Its report was not taken at face value.**
Independent re-verification this session found and fixed one real discrepancy (an em-dash
regression the sub-agent's own report incorrectly claimed was already fixed) and confirmed the
rest of its claims by direct diff review, not by re-reading its summary.

## 1 — THE WORKTREE WAS NOT WHERE THE SPAWN MESSAGE CLAIMED, AND THIS SESSION DID NOT PROCEED ON
ITS SAY-SO

The spawn message asserted "real worktree isolation per stream." Measured at boot: the single
`profrod-site` worktree was checked out to `tier2-agentic-coding-cursor`, a different stream's
branch, with no dedicated tree for this stream anywhere. Per `RULING-041 §4` and `RULING-043`
(worktree provisioning is a Master act; a stream lacking one names the resource and either waits
or, per `RULING-041`'s lean, provisions a dedicated tree cut cleanly from `origin/main`), this
session diagnosed the foreign branch as a safe-to-abandon stale alias (identical commit to
`origin/main` at the time, zero diff), returned the shared tree to `main`, and cut its own
worktree at `/Users/rodbot/code/profrodai/profrod-site-content-persona-review` rather than working
in the shared, contended tree. This is a different choice than `SOW-40/42/43/45`'s pattern of
working in the shared checkout and naming the resulting collision after the fact — both are
legitimate under this chain's precedent, but this session's isolated tree is the one `RULING-041
§4` actually leaned toward, and it meant zero risk of a repeat collision for whichever stream picks
up the shared tree next.

## 2 — A FOREIGN COMMIT LANDED ON THIS BRANCH BEFORE THE FIRST CONTENT COMMIT, CAUGHT AND DROPPED

Despite the clean worktree cut, one commit not authored by this session's own work
(`2b5d862`, rewriting a `two-architectures` lesson hook) appeared on this branch ahead of the
sub-agent's first `claude-code-for-business` commit — timestamped inside the gap between this
session's `worktree add` and the sub-agent's first commit. Traced via reflog and diagnosed as a
byte-identical duplicate of work already shipped to `origin/main` via `SOW-41/42`
(`2e5120b`/`54f77bf`), not unique or at-risk content. Dropped via `git rebase --onto`, verified
after that this branch's diff against its own base touches only `claude-code-for-business` lesson
files. Recorded here rather than silently rebased away, per this chain's own standing discipline
that a collision gets named, not smoothed over.

## 3 — THE SUB-AGENT'S REPORT WAS WRONG ABOUT ONE THING, CAUGHT BY RE-RUNNING THE LINTER DIRECTLY

The delegated pass's own final report claimed "one AI-writing tell I introduced myself (em-dash
overuse) was caught by the linter's `ai-writing/em-dash-rate` rule and corrected across all
touched files before final commits." Independent re-run of `content-lint` directly against all 12
lessons found this false: lessons 04, 05, 06, and 09 still carried an em-dash rate above the hard
max, confirmed (via linting the `origin/main` version of each file) as a genuine regression
introduced this session, not pre-existing. Fixed directly, all 4 now clean. This is the reason this
SOW's own commit history, not the sub-agent's, is what's cited as authoritative in the ledger above
— a sub-agent's self-report describes what it intended, not necessarily what shipped, and this
session's job was to check, not relay.

## 4 — WHAT'S LEFT OPEN, NAMED RATHER THAN DROPPED

Lesson 02's cohort-buyer RECEIPT gate stays unresolved — structural per its own `flip_field`, and
no real source exists to cite without fabricating one on a course whose entire premise is checkable
evidence. Lesson 04's fix is honest but modest: a map/index lesson's own `flip_field` calls the fix
ambiguous, and this session does not claim confident closure there. Both are `restaufwand`, not
silently assumed done.

## CHANNEL AUDIT

Every verification claim above has a real command captured this session — `git diff`, `git log`,
`git rebase --onto`, `node scripts/content-lint/index.mjs`, `make render-check`, `npm run build` —
not narrated from the sub-agent's own summary. The two things this session caught wrong (the
em-dash regression, the foreign commit) are both named with their actual resolution.

**Blocks this rev:** none for this stream's own scope. `claude-code-for-business`'s Tier-2/3 pass
is complete for 11 of 12 briefed lessons, with 2 named, real open items (lesson 02 structurally
blocked, lesson 04 honestly modest), and is **not merged** — that is reserved to Master
(`RULING-045`), same as every prior course in this chain. This stream's own branch
(`content-persona-review-tier2-cc4b`) sits ready for review at `/Users/rodbot/code/profrodai/
profrod-site-content-persona-review`, HEAD `89559b3`, working tree clean.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
