---
sow: content-persona-review
project: profrod-site
rev: a
n: 11
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 10
status: SHIPPED
lifecycle: RECON
issue_first: false
requested_by: "spawn message, this session, 2026-08-21: 'Tier-1 rewrite batch, course:
  why-agents-fail... ONE lesson, Category A' naming
  content/courses/why-agents-fail/lessons/08-whats-the-same-whats-different-and-where-to-go-from-here.md,
  citing content-persona-review-SOW-6 as authorizing filing (read in full first per the spawn
  message's own instruction)"
resolved_by: "content-persona-review-SOW-6's Tier-1 authorization (27 non-live Category-A
  lessons cleared to start rewrite work) and SOW-5 section 4's Category-A list (line 235/444,
  confirming this lesson's membership) and section 3's per-lesson triage; SOW-3's gate model
  (full pipeline required before shipped) and live-course rewrite hold (RULING-063, N/A to this
  lesson — not a zeo-itam-autumn-2026 file); RULING-212 section 5's advisory-only fence on
  persona-review, unmodified"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-ab3e60188593cc9ea
branch: worktree-agent-ab3e60188593cc9ea
last_host: rodbot
last_head_sow_repo: 300cfe854d8735a5de5d5db8c0b6c974cceadd11
last_head_work_repo: 7a20a729b27f4c4c44949f90e66015a48124461e
done_when: "satisfied by this filing. One of 27 non-live Tier-1 lessons rewritten per SOW-6's
  authorized fix pattern, full pipeline run (targeted edit, adversarial self-review,
  content-lint-loop, render-check), committed to this worktree's own branch
  (worktree-agent-ab3e60188593cc9ea) at work_repo commit 7a20a729. NOT merged to main and NOT
  pushed by this stream — Master's review/merge per this stream's own spawn instruction."
restaufwand: "26 of the 27 non-live Tier-1 lessons still unstarted (this SOW covers exactly 1).
  The 2 live-course Tier-1 lessons remain blocked on SOW-7's still-open sign-off-filing gap
  (RULING-REQUESTED, unresolved as of this filing — not touched or affected by this SOW). The
  Tier-1 re-verification persona-review pass (SOW-6 section 3) still blocked on all 27 non-live
  rewrites landing first — 1 down, 26 to go. Tier 2's 48 per-course briefs and Tier 3's 62
  lessons remain unauthorized to start, unchanged from SOW-6. The 20-file VERIFY-marker finding
  (this lesson is one of the 9 why-agents-fail files carrying it, SOW-5 section 5) is explicitly
  NOT touched by this SOW — out of scope per SOW-6's own 'not yet authorized' list; the inline
  `<!-- VERIFY: ... -->` comment on publication venues/URLs was left exactly as found."
ledger:
  - claim: lesson-confirmed-tier-1-category-a-membership-not-live-course-hold
    state: SHIPPED
    commit: "n/a — a recon finding, no code or content changed"
    check: "grep -n \"why-agents-fail\" over SOW-5 confirmed
      08-whats-the-same-whats-different-and-where-to-go-from-here.md listed at both line 235
      (section 3 triage) and line 444 (section 4 full list) as 1 of the 29 Category-A/Tier-1
      lessons. Confirmed NOT one of the 2 zeo-itam-autumn-2026 lessons under SOW-3's live-course
      rewrite hold (those are 02-first-contact.md and 04-the-harness-at-work.md, a different
      course entirely) — so this lesson needed no separate operator sign-off beyond SOW-6's
      general 27-lesson Tier-1 authorization, unlike SOW-7's still-open live-course pair."
    gate: "direct grep and read of SOW-5 sections 3 and 4, this session; direct read of SOW-6
      section 5 (live-course list names only the 2 zeo-itam-autumn-2026 files) and section 6
      (Tier-1 authorizes starting work on 27 of 29, i.e. all except those 2)"
  - claim: skeptical-skimmer-gate-failure-analyzed-against-persona-file-before-editing
    state: SHIPPED
    commit: "n/a — analysis, no code changed yet at this point"
    check: ".claude/skills/persona-review/personas/skeptical-skimmer.md read in full (absent
      from this worktree's own checkout — the persona-review skill landed on main after this
      worktree was cut; read by absolute path from the shared checkout
      /Users/rodbot/code/profrodai/profrod-site/.claude/skills/persona-review/personas/skeptical-skimmer.md
      per the coordinator's mid-session correction, read-only, not copied into or committed from
      this worktree). Original lesson opening: frontmatter duration, then a
      ':::callout{type=\"info\"}' prerequisite box (Lessons 04-07 required), then an abstract
      framing paragraph ('three shapes of agent project... reasonable to leave thinking you've
      learned three separate disciplines') with zero concrete scenario, number, or plain
      question before it — a direct TIME-TO-HOOK GATE fail per the persona file's own gate 1
      definition (fail if opening is theory/taxonomy/scene-setting before any concrete hook).
      'Archetype' used in the callout with no inline definition — a JARGON-ON-FIRST-USE GATE
      fail per gate 3, for a reader who lands on this capstone lesson without having read
      04-07's own archetype-defining titles."
    gate: "direct comparison of the lesson's pre-edit first ~150 words against
      skeptical-skimmer.md gates 1 and 3, this session"
  - claim: targeted-edit-made-hook-moved-jargon-defined-no-content-removed
    state: SHIPPED
    commit: "7a20a729b27f4c4c44949f90e66015a48124461e"
    check: "One paragraph (138 words) inserted before the existing ':::callout', not replacing
      it: a three-team scenario (a research-summarization agent, a support-ticket-triage agent,
      a loan-decision-evidence agent) landing a concrete, human-scale hook inside the first 138
      words, ahead of the prerequisite framing. 'Archetype' defined inline at first use in that
      same paragraph ('An **archetype**, as this course uses the word, just means which of those
      three project shapes you're building'). Zero deletions: the callout, both comparison
      tables, the 19-item failure catalogue, the four-conversation convergence table, the
      Monday-morning steps, the checkpoint, and the closing citations are byte-identical to the
      pre-edit version. git diff --stat this session: 1 file changed, 2 insertions(+), 0
      deletions(-)."
    gate: "git diff -- content/courses/why-agents-fail/lessons/08-whats-the-same-whats-different-and-where-to-go-from-here.md
      run this session, showing exactly a 2-line insertion (paragraph + blank line) and nothing
      else; word count of the inserted paragraph counted by python3 this session (138 words)"
  - claim: adversarial-self-review-checked-all-four-skeptical-skimmer-gates-plus-cross-persona-cost
    state: SHIPPED
    commit: "n/a — review, no code changed at this step"
    check: "TIME-TO-HOOK: concrete scenario now lands in sentence 1, before the callout — pass.
      JARGON-ON-FIRST-USE: 'archetype' defined inline before its first use in the callout;
      'manifest'/'verifier'/'human gate'/'trace' used in the hook itself without individual
      definition, judged acceptable because (a) the hook's point (three different-looking
      projects share one defense checklist) lands without the reader needing to already know
      those terms precisely, and (b) the very next section restates the same terms with the same
      brief-gloss treatment already present pre-edit ('A verifier in deterministic code —
      different checks, same role') — not a new jargon burden introduced by this edit.
      DURATION-HONESTY: body grew 2185 to 2322 words; at 200-250wpm both pre- and post-edit
      lengths already ran 9-11 min against the frontmatter's '10 min read' label — the edit did
      not newly break an honesty gate that was already fine. EARLY-EXIT-VIABILITY: callout,
      tables, and catalogue (the lesson's early value) all unchanged and un-displaced.
      Cross-persona cost check: no text removed or reworded that cohort-buyer or
      org-embedded-practitioner's existing pass could depend on (prerequisite framing, tables,
      receipts, and citations all preserved verbatim) — consistent with SOW-6's Tier-1 fix
      pattern's own claim of 'no known cost against the other two personas' current verdicts.'"
    gate: "manual gate-by-gate check against skeptical-skimmer.md's four numbered gates, this
      session, plus a direct diff review confirming zero deletions from sections the other two
      personas' passes would depend on; full re-verification against all three personas' actual
      blind mechanism is explicitly NOT run by this SOW — that is SOW-6's own separate, later,
      batch-wide re-verification step, not a per-lesson requirement"
  - claim: content-lint-loop-run-92-before-92-after-no-regression-no-new-findings
    state: SHIPPED
    commit: "7a20a729b27f4c4c44949f90e66015a48124461e"
    check: "node scripts/content-lint/index.mjs <file> --json run before editing: score 92,
      floor 55 (courseLessons/full pack), findings: [], dimensions
      {seo:100,structure:95,richness:99,media:80,engagement:85,craft:84}. Same command after
      editing: score 92 (unchanged), findings: [] (unchanged), dimensions
      {seo:100,structure:95,richness:97,media:80,engagement:85,craft:84} — richness -2 (99->97,
      still high), all else identical. Both runs well above the 89 floor named in the spawn
      message and above the tool's own documented >=90 publish target
      (.claude/skills/content-lint-loop/SKILL.md). The two nextActions surfaced (em-dash rate,
      low type-token ratio) pre-existed the edit (11 em-dashes present before and after — the
      inserted paragraph's own em-dashes were reworded to commas specifically to avoid adding to
      an already-flagged issue) and are informational only (ok: true both runs), not a
      blocking finding — no further lint iteration required since score did not move and no
      finding appeared. Pre-commit hook independently re-ran content-lint at commit time and
      reported the identical 92/100, findings: [] result, confirmed in the commit's own
      terminal output."
    gate: "two node scripts/content-lint/index.mjs --json executions this session (before/after
      edit), plus the .husky/pre-commit hook's own independent third run at commit time, all
      three showing 92/100 with zero findings"
  - claim: render-check-ok-on-isolated-port-after-a-stale-port-8080-listener-was-worked-around
    state: SHIPPED
    commit: "n/a — a verification step, no code changed"
    check: "make render-check ROUTE=/courses/why-agents-fail/lesson/08-whats-the-same-whats-different-and-where-to-go-from-here
      first attempt failed: something was reported listening on :8080 by the script's own lsof
      check, but a direct curl to localhost:8080 returned connection-refused (000) and a fresh
      lsof -i tcp:8080 -sTCP:LISTEN -t returned nothing — a stale/transient state, not this
      stream's own process, and not killed by this stream (no fuser/kill run against an
      unowned port). Re-ran with DEV_PORT=8081 (an explicitly free port, confirmed by
      lsof -i tcp:8081 -sTCP:LISTEN -t returning nothing beforehand) per render-check.mjs's own
      documented DEV_PORT override. Result: 'render-check OK ... HTTP 200, real render confirmed
      (<title>Why Agents Fail: Harness Engineering for AI Projects | Lesson | Prof Rod</title>,
      chrome markers present) [dev server started and stopped by this check]' — self-managed,
      cleanly torn down."
    gate: "make render-check ROUTE=... DEV_PORT=8081 executed and its literal OK output captured
      this session; lsof checks on :8080 and :8081 run immediately before, both showing the
      stated state"
  - claim: worktree-currency-checked-mid-session-target-file-confirmed-not-stale
    state: SHIPPED
    commit: "n/a — a recon finding prompted by a coordinator message mid-session, no re-edit
      needed"
    check: "Mid-session, the coordinator flagged that this worktree (cut at work_repo commit
      6a4a382) sat 5 commits behind the local main branch (then at f287436: persona-review skill
      addition, relationship-disclosure infra, Nebius course lessons, a fine-tuning-lesson cut,
      and a cross-reference fix), and that org/ is a sibling directory reachable only by
      absolute path, not part of this git repo. Checked directly: git diff HEAD main -- \\\n
      content/courses/why-agents-fail/lessons/08-whats-the-same-whats-different-and-where-to-go-from-here.md\n
      returned EMPTY — the target file is byte-identical between this worktree's cut point and
      current main. git diff --stat HEAD main across all 5 commits confirmed none touch
      content/courses/why-agents-fail/ at all (they touch the persona-review skill files, a new
      Nebius course, RelationshipDisclosure component/schema, and scripts/content-lint/rules/schema.mjs
      — the last of which only adds a courses-collection relationship-field check, irrelevant to
      a courseLessons-collection file with no relationship field, confirmed by this file's own
      lint run classifying it collection:courseLessons with zero findings both before and after).
      No re-edit, no re-lint, no re-render-check was needed; the edit already made and already
      verified was not made from stale content."
    gate: "git fetch origin (no-op, already current with remote) and git diff HEAD main --stat
      plus a file-specific git diff HEAD main -- <path>, both run this session after the
      coordinator's message, both confirming the target file's zero-diff state across the gap"
  - claim: commit-landed-on-own-worktree-branch-not-pushed-not-merged
    state: SHIPPED
    commit: "7a20a729b27f4c4c44949f90e66015a48124461e"
    check: "git add -- content/courses/why-agents-fail/lessons/08-whats-the-same-whats-different-and-where-to-go-from-here.md
      then git commit by the same explicit pathspec, on branch worktree-agent-ab3e60188593cc9ea,
      in work_worktree /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-ab3e60188593cc9ea.
      git status --short clean immediately after. No git push run, no merge into main run, no
      other branch touched — per this stream's own spawn instruction to report the
      branch/worktree path for Master's review/merge rather than land it directly."
    gate: "git log -1 --oneline (7a20a72 ... commit message) and git status --short (clean) both
      run this session immediately after the commit, in this worktree only"
---

# CONTENT-PERSONA-REVIEW SOW-11 — Tier-1 lesson fixed: why-agents-fail 08 (whats-the-same), skeptical-skimmer hook/jargon gates addressed, lint 92/92, render-check OK, unmerged on worktree branch

**Created:** 2026-08-21 · **Status:** `SHIPPED` (this stream's own act — see restaufwand for
what remains open in the wider chain) · **Execution model: AGENT** (per this stream's own spawn
instructions).

## 0 — WHAT THIS SOW RECORDS

One Tier-1 targeted-edit cycle, complete: `content/courses/why-agents-fail/lessons/`
`08-whats-the-same-whats-different-and-where-to-go-from-here.md`, one of the 27 non-live
Category-A/Tier-1 lessons `SOW-6` authorized to start. Full pipeline run (targeted edit,
adversarial self-review, `content-lint-loop`, `make render-check`), committed to this worktree's
own branch. **Not pushed, not merged** — per this stream's spawn instruction, reported here for
Master's review/merge.

## 1 — THE GATE FAILURE AND THE FIX

`skeptical-skimmer` failed TIME-TO-HOOK (opening was a prerequisite callout, then abstract
"three shapes of agent project" framing, no concrete scenario first) and JARGON-ON-FIRST-USE
(`archetype` used unexplained in that callout). `cohort-buyer` and `org-embedded-practitioner`
already passed. Fix: a 138-word paragraph inserted before the existing callout — a three-team
scenario (research-summarization agent, ticket-triage agent, loan-decision agent) landing a
concrete hook immediately, with `archetype` defined inline in the same paragraph. Zero deletions.

## 2 — VERIFICATION

`content-lint`: **92/100 before, 92/100 after**, `findings: []` both runs (pre-commit hook
independently confirmed the same at commit time). `make render-check` (run on `DEV_PORT=8081`
after a stale, unowned `:8080` listener made the default port unusable): **OK**, HTTP 200, real
render confirmed, chrome markers present.

## 3 — MID-SESSION CURRENCY CHECK

A coordinator message flagged this worktree sat 5 commits behind local `main` and that `org/` is
a sibling directory, not part of this git repo. Checked directly: the target file is
byte-identical between this worktree's cut point and current `main`; none of the 5 intervening
commits touch `content/courses/why-agents-fail/`. No re-edit was needed.

## 4 — WHAT THIS REV DOES NOT DO

Does not touch the other 26 non-live Tier-1 lessons. Does not touch the 2 live-course Tier-1
lessons (blocked on `SOW-7`'s still-open sign-off gate, unrelated to and unaffected by this
filing). Does not run the Tier-1 batch-wide re-verification persona-review pass (blocked on all
27 non-live rewrites landing first — this is 1 of 27). Does not touch the `VERIFY:` marker
comment in this lesson's closing section (out of scope, Tier-3/20-file-fix territory per `SOW-6`).
Does not push or merge this commit to `main`.

## CHANNEL AUDIT

This lesson-level work-record exists so the specific edit, its verification evidence, and the
mid-session currency check are re-discoverable by `sow-lint --inbox` and any future stream's boot
sequence, rather than only in this session's own transcript — consistent with `RULING-014`
("the corpus is the only channel," cited as inherited context, not re-derived).

**Blocks this rev:** none — all eight ledger claims above are `SHIPPED`. The next act in this
chain is Master's review/merge of commit `7a20a729b27f4c4c44949f90e66015a48124461e` on branch
`worktree-agent-ab3e60188593cc9ea`, then continuing the remaining 26 non-live Tier-1 lessons
(separately from `SOW-7`'s still-open live-course sign-off gate, which this filing does not
resolve).

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
