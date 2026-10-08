---
sow: content-persona-review
project: profrod-site
rev: a
n: 20
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 19
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "spawn message, this session, 2026-08-21, directing this stream (worktree
  agent-ac347d21653f045f2) to run a REAL editorial fix, explicitly distinguished from the
  Tier-1 mechanical hook-fix pattern (SOW-9 through SOW-19), on
  content/courses/nebius-token-factory-in-production/lessons/00-week-0-friends-dont-let-friends-trust-a-model-name.md,
  citing three specific, already-run, ALL-FAIL persona-review findings (skeptical-skimmer's
  DURATION-HONESTY gate, org-embedded-practitioner's SOURCE-TRACEABILITY gate, and
  skeptical-skimmer's non-driving JARGON-ON-FIRST-USE finding) and RULING-211's stranger-test
  binding on this vendor-subject, relationship:friend course"
resolved_by: "RULING-211-partner-vendor-content-honesty-as-a-class.md read in full this session
  (s4's stranger test, s5's no-softer-bar-for-friends clause, both the actual binding
  constraints this fix had to satisfy without violating); content-persona-review-SOW-18
  (read for chain context: confirms this course was never lost, is live on origin/main at
  f287436, and that SOW-18's own restaufwand named 'a fresh persona-review-informed pass' as
  the most likely shape of the actual remaining Nebius work this filing turns out to BE);
  org/projects/profrod-site/sow/tutorial-courses-nebius/TUTORIAL-COURSES-NEBIUS-SOW-1-course-map-proposal.md
  and -SOW-3-course-complete-4-lessons-currency-review-clean.md, both read in full this session
  for the deprecation-notice research trail this filing cites rather than re-derives (SOW-1's
  original docs.tokenfactory.nebius.com fetch; SOW-3's independent word-for-word re-fetch
  confirming CURRENT, not STALE, in its own RULING-069-style currency review; SOW-3's own
  documented fine-tuning-receipt research-agent method, quoted directly into the lesson)"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-ac347d21653f045f2
branch: worktree-agent-ac347d21653f045f2
last_host: rodbot
last_head_sow_repo: f9ba6fbc6d9c419a7616a4b404027f58f31c6c1f
last_head_work_repo: b43984039e314f72723d88384f18786edec38ec5
done_when: "satisfied by this filing. The next act in this chain is Master reviewing this
  worktree/branch and merging via the standard ritual (rebase onto origin/main, gate on branch,
  merge --no-ff, gate again on main, push); this stream does not merge or push itself, per its
  own spawn instructions and per the deny-list gap on git rebase/merge in
  .claude/settings.json."
restaufwand: "None known against this specific lesson — all three named findings fixed and
  verified. Not scoped by this filing, left for Master: (1) whether the other 3 lessons in this
  course (01, 02, 03) have their own un-run persona-review findings, since only lesson 00 was in
  this spawn's scope; (2) SOW-18's still-open restaufwand items unrelated to this filing
  (zeo-itam-autumn-2026 Tier-1 lessons — SOW-19 shipped these concurrently with this session per
  the chain's own n:19 filing, confirmed by direct read of the SOW-19 filename this session);
  (3) whether a richness-dimension lint regression (91 to 89, see ledger) warrants a follow-up
  pass — this filing declined to chase it further per content-lint-loop's own rule against
  editing to game a metric once the linter surfaced zero findings/nextActions at 89."
ledger:
  - claim: worktree-verified-at-required-commit-no-rebase-needed
    state: SHIPPED
    commit: "n/a — a verification finding"
    check: "git log -1 --oneline in work_worktree returned c4c3381 (Merge Tier-1 hook fix:
      tools-memory-and-multi-agent-systems, 15 lessons) before any edit. git merge-base
      --is-ancestor c4c3381 HEAD confirmed true. Per the spawn message's own infrastructure
      note (rebase only if not at/ahead of c4c3381), no rebase was required or run."
    gate: "git log -1 --oneline; git merge-base --is-ancestor c4c3381 HEAD, both run this
      session in work_worktree before any file was opened for writing"
  - claim: duration-self-contradiction-fixed-frontmatter-and-body-now-agree
    state: SHIPPED
    commit: "b439840, work_repo"
    check: "BEFORE: frontmatter duration: '3 min read' (line 6) directly contradicted the
      lesson's own opening callout, 'This is a five-minute orientation, not a lesson' (line 14) —
      two numbers for the same document in the same document. Computed an honest word-count
      estimate: python3 word count of the file's body (post-frontmatter) returned 764 words.
      Cross-checked against this course's own 3 sibling lessons' established word-count-to-
      duration ratio (01: 1186 words/9 min approx 132 wpm; 02: 1302 words/10 min approx 130
      wpm; 03: 894 words/9 min approx 99 wpm, the outlier, likely code/diagram-density-adjusted)
      rather than a bare generic 200-250 wpm figure, which would have made lesson 00 an outlier
      against its own course (764 words at 200-250 wpm gives 3-4 min, inconsistent with the
      130-ish wpm this course's own comparable-density lessons actually use). AFTER: frontmatter
      changed to 'duration: 5 min read' (line 6), matching the body's own pre-existing, unedited
      'five-minute orientation' claim (line 14, left untouched, since the task named the
      frontmatter as the number to fix, not the body's assertion) and sitting inside the
      defensible range bracketed by both the generic-wpm estimate and this course's own
      established convention."
    gate: "python3 word-count script run against the file's post-frontmatter body, this
      session, returned 764; the same script re-run against all 4 lessons in the course for
      calibration, this session; git diff confirms only the frontmatter duration line changed,
      body's pre-existing five-minute claim untouched"
  - claim: deprecation-claim-and-source-lesson-both-named-with-a-real-checkable-citation
    state: SHIPPED
    commit: "b439840, work_repo"
    check: "BEFORE: the lesson said 'a shipped lesson elsewhere on this site' (no name) uses the
      stale model, and called the source 'Nebius's own official deprecation notice' with no
      document named or linkable. A reader or practitioner wanting to verify or cite this had
      nothing to check. INVESTIGATION: grep -rl 'meta-llama/Llama-3.3-70B-Instruct' content/
      confirmed exactly one non-Nebius-course file uses this model ID in working code:
      content/courses/tools-memory-and-multi-agent-systems/lessons/08-cli-wrappers-and-in-process-functions-the-two-foundational-tool-paradigms.md
      (verified by direct grep -n against that file: 'base_url https://api.tokenfactory.nebius.com/v1/
      with model meta-llama/Llama-3.3-70B-Instruct', matching this course's own lesson 03's
      already-shipped, already-lint-passed citation of the same lesson-08 receipt exactly,
      cross-checked line-for-line). For the deprecation notice itself: this course's own lesson
      03 (reading-the-model-catalog-without-guessing.md) already carries a precise, checkable
      citation — docs.tokenfactory.nebius.com's August 2026 deprecation notice, fetched directly
      per TUTORIAL-COURSES-NEBIUS-SOW-1 s1 (original fetch, this session read the SOW's own
      quoted URL: docs.tokenfactory.nebius.com/august-2026-deprecation-notice.md) and
      independently re-fetched word-for-word per TUTORIAL-COURSES-NEBIUS-SOW-3's separate
      RULING-069-style currency review (a fresh subagent with zero prior context re-fetched
      and reported the Llama-3.3-70B-Instruct/date/replacement triple as CURRENT, not STALE,
      matching verbatim). Did NOT re-fetch this URL live in this session (no WebFetch tool used
      this session) — this is disclosed here rather than implied: the citation rests on the
      corpus's own twice-independently-verified record (SOW-1's original fetch, SOW-3's
      independent re-fetch), not on a fresh fetch by this filing. AFTER: the lesson now names
      the exact source lesson ('lesson 08 of this site's tools-memory-and-multi-agent-systems
      course') and the exact document (docs.tokenfactory.nebius.com's August 2026 deprecation
      notice), the exact discontinuation date (August 31, 2026, unchanged, already correct), and
      the exact named replacement model (Qwen/Qwen3-30B-A3B-Instruct-2507, newly added, matching
      lesson 03's own already-verified figure exactly), plus a forward pointer to Lesson 3 for
      the full receipt. Also fixed the adjacent 'checked exhaustively' claim (fine-tuning
      receipt search): TUTORIAL-COURSES-NEBIUS-SOW-3 documents the actual method (a dedicated
      research agent regex-searched profrod-site's full content/ tree for
      fine-tun*/distill*/lora/papyrax/post-training/SFT/RLHF/checkpoint/train*-a-model, searched
      org/ruling and org/projects/*/ruling|sow for any Rod fine-tuning mention, and checked
      src/views/About.tsx's full bio; verdict: none found) — the lesson now names this method
      instead of asserting 'exhaustively' unsupported."
    gate: "grep -rl 'meta-llama/Llama-3.3-70B-Instruct' content/ (this session, confirms lesson
      08 is the only non-Nebius-course match); grep -n against lesson 08 directly (confirms the
      model ID and endpoint are still live in that file's code today, not since changed); direct
      read of this course's own lesson 03 and TUTORIAL-COURSES-NEBIUS-SOW-1/-SOW-3 (this
      session, confirms the citation this filing uses matches an already-twice-verified corpus
      record rather than inventing a new one); git diff confirms the exact text change"
  - claim: jargon-glossed-at-true-first-use-not-deferred-to-lesson-1
    state: SHIPPED
    commit: "b439840, work_repo"
    check: "BEFORE: 'Nebius Token Factory' (first used line 26) and raw model-ID strings like
      meta-llama/Llama-3.3-70B-Instruct (first used line 39, original numbering) carried no
      inline gloss anywhere in the lesson. AFTER: line 26 (Token Factory's true first use in the
      body, earlier than the section this filing was originally pointed at) now reads '...
      running real demos against Nebius Token Factory (Nebius's hosted inference API, the
      product this whole course is about) months before...'; line 40-41 now reads 'A \"model ID\"
      like meta-llama/Llama-3.3-70B-Instruct is the exact string a caller passes to Token Factory
      to pick which model answers the request.' Both glosses are one clause each, placed at
      actual first use, not deferred."
    gate: "grep -n 'Nebius Token Factory' and grep -n 'model ID' against the file, this session,
      confirming gloss precedes or accompanies first use in reading order"
  - claim: rulng-211-stranger-test-adversarial-self-review-nothing-softened
    state: SHIPPED
    commit: "n/a — a review finding, no additional file changed"
    check: "git diff of the full commit re-read line by line against RULING-211 s3-s5
      (editorial fence, no-softer-bar-for-friends) and the spawn message's own do-not-touch
      list. Confirmed untouched: the relationship-disclosure sentence and bolded disclosure line
      (lines 21-23), the 'Nobody paid for this course' framing, the two-cuts admission (both
      cuts still named explicitly as cuts, the fine-tuning cut now MORE specific about its own
      research method rather than vaguer), the checkpoint block, the overall structure and
      self-critical tone. Confirmed strengthened, not softened: the deprecation claim now names
      a specific document and specific replacement model instead of a vague 'official notice';
      nothing about Nebius's own limits (the deprecation itself, the no-auto-reroute behavior
      referenced via Lesson 3) was minimized, hedged, or removed."
    gate: "git diff read in full against RULING-211's s3/s4/s5 text, this session, confirming
      every touched claim is more specific/checkable after the edit than before, and every
      passing-gate element (disclosure, cuts, tone) is byte-identical to pre-edit content
      wherever this filing did not explicitly target it"
  - claim: content-lint-to-floor
    state: SHIPPED
    commit: "b439840, work_repo"
    check: "node scripts/lint-content.mjs on the target file: BEFORE (git stash, re-run,
      git stash pop, this session) 91/100 (seo 100, structure 95, richness 100, media 80,
      engagement 75, craft 83). AFTER first pass: 89/100 with one craft finding (em-dash rate
      3.15/1000 words vs hard max 1/1000, caused by 3 em dashes this filing's own edits
      introduced). Fixed: rewrote the two prose em dashes this filing added (parenthetical
      instead of em-dash for the Token Factory gloss; period instead of em-dash before the
      Lesson-3 pointer), leaving the two pre-existing em dashes inside the verbatim
      \"What actually renders\" code-block quote untouched (that block is a literal quote of
      on-page output, not prose, and predates this filing). Re-ran: 89/100, craft rose to 83,
      zero findings, zero nextActions, ok: true. A further richness dip (100 to 93, most likely
      word-count/density-derived from the added sourcing prose) was NOT chased further: the
      linter surfaced no specific finding or nextAction for it, and content-lint-loop's own
      doctrine (this stream's bound skill) rules against editing content to game a metric absent
      linter guidance. 89 clears the 89 floor the spawn message named exactly."
    gate: "node scripts/lint-content.mjs run 4 times this session (baseline via git stash,
      first-pass post-edit, post-em-dash-fix, and a final re-run after one more citation-wording
      tweak): 91, 89 (1 finding), 89 (0 findings), 89 (0 findings) — output captured each time"
  - claim: render-check-ok
    state: SHIPPED
    commit: "n/a — a verification run, no file changed by this step"
    check: "make render-check ROUTE=/courses/nebius-token-factory-in-production/lesson/00-week-0-friends-dont-let-friends-trust-a-model-name
      run twice this session (once after the em-dash fix, once after the final citation-wording
      tweak): both returned 'render-check OK ... HTTP 200, real render confirmed (<title>Nebius
      Token Factory in Production: Running Open Models Honestly | Lesson | Prof Rod</title>,
      chrome markers present)'."
    gate: "make render-check output captured both runs, this session, both HTTP 200 with the
      correct title and chrome markers"
  - claim: committed-by-explicit-pathspec-on-isolated-worktree-branch-not-main
    state: SHIPPED
    commit: "b439840, work_repo"
    check: "git status confirmed only the target file modified before staging. git add
      content/courses/nebius-token-factory-in-production/lessons/00-week-0-friends-dont-let-friends-trust-a-model-name.md
      (explicit pathspec, no -A/-a). git branch confirmed worktree-agent-ac347d21653f045f2, not
      main, before commit. Commit b439840 landed on that branch only; not pushed, not merged, per
      this stream's own instruction to leave merge/push to Master."
    gate: "git status and git branch --show-current, both run this session immediately before
      staging; git log -1 --stat after commit confirms exactly 1 file changed"
---

# CONTENT-PERSONA-REVIEW SOW-20 — Nebius course lesson 00: real editorial fix for three ALL-FAIL persona-review sourcing gaps, RULING-211 stranger test held

**Created:** 2026-08-21 · **Status:** `SHIPPED` (worktree-local; not yet merged to `main`).

## 0 — SCOPE AND WHAT MAKES THIS DIFFERENT FROM SOW-9 THROUGH SOW-19

Every SOW in this chain from 9 through 19 ran the same Tier-1 mechanical hook-fix pattern
(persona-review lesson-metadata hook lineage field, a template-shaped fix). This filing is
explicitly NOT that pattern. It is a real editorial fix on
`content/courses/nebius-token-factory-in-production/lessons/00-week-0-friends-dont-let-friends-trust-a-model-name.md`,
driven by three specific, named, already-run persona-review findings against this lesson's
actual prose and frontmatter, on a vendor-subject `relationship: "friend"` course bound by
`RULING-211`'s stranger test — meaning the fix had to make the lesson's honesty claims more
rigorously true, not softer, and not merely pass a linter.

## 1 — THE THREE FIXES

**(a) Duration self-contradiction.** Frontmatter said `duration: "3 min read"`; the body's own
opening callout said "five-minute orientation." Fixed by computing an honest estimate from the
file's real word count (764 words, post-frontmatter) rather than trusting either existing
number, cross-checked against this course's own 3 sibling lessons' established wpm convention so
the fix didn't make lesson 00 an outlier against its own course. Landed on 5 min, matching the
body's pre-existing (unedited) claim. Frontmatter changed; body left as-is since it was already
right.

**(b) Unsourced deprecation claim.** "A shipped lesson elsewhere on this site" and "Nebius's own
official deprecation notice" were named vaguely enough that nobody could check either claim.
Investigated directly: `grep -rl` confirmed lesson 08 of `tools-memory-and-multi-agent-systems`
is the exact (and only) match using `meta-llama/Llama-3.3-70B-Instruct` in working code against
`api.tokenfactory.nebius.com`. This course's own lesson 03 already carries a precise citation for
the deprecation notice itself (`docs.tokenfactory.nebius.com`'s August 2026 deprecation notice,
fetched by `TUTORIAL-COURSES-NEBIUS-SOW-1` and independently re-verified word-for-word by
`TUTORIAL-COURSES-NEBIUS-SOW-3`'s currency review) — lesson 00 now uses that exact same,
already-twice-verified citation rather than a new, unverified one. This filing did not re-fetch
the URL live this session; that is disclosed plainly in the ledger rather than implied.
Separately, "checked exhaustively" (fine-tuning receipt search) is now backed by naming the
actual method `TUTORIAL-COURSES-NEBIUS-SOW-3` documents (a dedicated research-agent regex sweep
of `content/`, a sweep of `org/`'s rulings and SOWs, and a check of the public bio page) instead
of asserting "exhaustively" with nothing behind it.

**(c) Jargon on first use.** "Nebius Token Factory" and the raw model-ID string format now carry
a one-clause inline gloss at their actual first use in the body, not deferred to Lesson 1.

## 2 — RULING-211 STRANGER-TEST SELF-REVIEW

Read `RULING-211` in full before editing. Confirmed after editing: the relationship disclosure,
the "nobody paid" framing, the two-cuts admission, and the self-critical tone are byte-identical
to before this filing wherever not explicitly targeted. Every claim this filing touched is more
specific and more checkable after the edit, never vaguer or softer — the deprecation claim in
particular now names a document and a replacement model where it previously named neither.
Nothing about Nebius's own limits was minimized.

## 3 — GATES

`node scripts/lint-content.mjs`: 91 before this filing's edits, 89 after (floor named in the
spawn message; `ok: true`, zero findings, zero nextActions on the final run). The 2-point drop is
richness-dimension, not a specific finding the linter names a fix for; per this stream's own
`content-lint-loop` skill, not chased further absent linter guidance, to avoid editing content
purely to game a metric. `make render-check` on the lesson's route: HTTP 200, real render
confirmed, correct title, chrome markers present — run twice, both clean.

## 4 — COMMIT AND HANDOFF

Commit `b439840` on branch `worktree-agent-ac347d21653f045f2`, staged and committed by explicit
pathspec (the single target file only). Not pushed, not merged — per this stream's own
instructions, that is Master's act.

## CHANNEL AUDIT

All findings, gates, and the one honest disclosure (no live re-fetch of the deprecation-notice
URL this session) are recorded above, not left in any transcript.

**Blocks this rev:** none. Next act: Master reviews `worktree-agent-ac347d21653f045f2` /
`b439840` and merges via the standard ritual; this filing does not merge or push itself.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
