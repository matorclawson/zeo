---
sow: content-persona-review
project: profrod-site
rev: a
n: 21
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 20
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "spawn message, this session, directing this stream to record Master's review and
  merge of SOW-20's nebius lesson 00 fix, including one correction Master made before merging: a
  verification-timing overclaim the fix itself introduced ('fetched directly and verified twice
  against Nebius's live docs in the course of authoring this course') that misattributed WHEN the
  cited re-verification happened"
resolved_by: "content-persona-review-SOW-20 (this stream's own prior filing, read in full this
  session) for the original fix, its ledger, and its own explicit disclosure that it did NOT
  re-fetch the deprecation-notice URL live during that pass; git log on origin/main (this
  session) confirming merge commit 0cdf8df and the commit sequence df1d34f -> ... -> c4c3381 ->
  368d6ae -> 128588b -> bf13bab -> 559f093 -> 0cdf8df; git show 559f093 (this session) for
  Master's exact correction diff; node scripts/lint-content.mjs run this session against the
  merged file, confirming 89/100 with zero findings; make render-check run this session against
  the merged file's route, confirming HTTP 200; git diff c4c3381..0cdf8df (this session) confirming
  the RULING-211 disclosure/cuts/tone lines are byte-identical to pre-fix;
  org/projects/profrod-site/sow/tutorial-courses-nebius/TUTORIAL-COURSES-NEBIUS-SOW-3-course-complete-4-lessons-currency-review-clean.md
  (grepped this session) confirming its own ledger records a fresh subagent WebFetch
  re-verification, word-for-word match, of the exact deprecation-notice triple, done in that
  prior session"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
last_host: rodbot
last_head_sow_repo: a80a9fbf4a732a743bfe39594693d2bd9c4abc27
last_head_work_repo: 0cdf8df7d7722c45fbf67de84e33a6d24280087f
done_when: "satisfied by filing this record. Nebius course: complete for this round (all 4
  lessons addressed appropriately — 2 Tier-1 fixed, 1 real-fixed, 1 needed nothing).
  zeo-itam-autumn-2026: Tier-1 complete (2/2), Tier-2/3 (16 remaining lessons, mostly
  unsourced-claim gaps) is the next real open item in this chain, not yet scoped into a
  per-lesson brief."
restaufwand: "zeo-itam-autumn-2026's 16 remaining lessons needing real Tier-2/3 editorial
  judgment (not mechanical) — mostly SOURCE-TRACEABILITY gaps per org-embedded-practitioner. The
  corpus-wide Tier-2 (46 lessons across other courses) and Tier-3 (62 lessons, dominated by the
  same VERIFY-marker/unsourced-claim pattern) are still entirely unscoped, per SOW-6's own
  sequencing (Tier 1 first, THEN propose Tier 2/3 sequencing). 13 articles and 28 notes have never
  run through persona-review at all. None of this is started; none of it is silently considered
  done."
ledger:
  - claim: master-reviewed-the-diff-before-merging-not-just-the-self-report
    state: SHIPPED
    commit: "n/a — a review-process finding"
    check: "Confirmed this session: the merge commit 0cdf8df sits after TWO commits on the
      pre-merge branch, not one — bf13bab (the stream's own fix, matching SOW-20's b439840 by
      content) and 559f093 (Master's own follow-up commit, authored the same session, before the
      merge). git log --oneline 0cdf8df~1..0cdf8df shows all three in sequence. This means Master
      did not fast-forward SOW-20's branch straight into main on the strength of SOW-20's own
      SHIPPED status and clean ledger — Master opened the diff, read it against RULING-211, found
      a problem the stream's own gates had not caught (the stream's ledger entry
      'rulng-211-stranger-test-adversarial-self-review-nothing-softened' checked for softening and
      found none, correctly, but did not check the NEW sentence for a different failure mode:
      overclaiming rigor rather than understating it), and fixed it before merge rather than
      merging first and filing a follow-up."
    gate: "git log --oneline 0cdf8df~2..0cdf8df, this session, showing bf13bab then 559f093 then
      0cdf8df in that order, both non-merge commits authored 'Mator Clawson' same session"
  - claim: the-overclaim-master-caught-named-exactly
    state: SHIPPED
    commit: "n/a — a verification finding"
    check: "git show 559f093 read in full this session. BEFORE (SOW-20's own shipped text,
      confirmed via git show 559f093's diff context): 'fetched directly and verified twice
      against Nebius's live docs in the course of authoring this course.' This is a real overclaim
      — SOW-20's own ledger (entry 'deprecation-claim-and-source-lesson-both-named-with-a-real-checkable-citation')
      explicitly states 'Did NOT re-fetch this URL live in this session (no WebFetch tool used
      this session)', directly contradicting the phrase 'in the course of authoring this course'
      the shipped sentence used, which reads as claiming a fresh fetch during SOW-20's own
      editorial pass. The underlying FACT (model, date, replacement) was never wrong — confirmed
      this session by grep against TUTORIAL-COURSES-NEBIUS-SOW-3's own ledger text (line 54:
      'spawned a fresh general-purpose subagent with zero prior context... re-fetch every external
      claim live... CURRENT... the August 2026 deprecation notice's Llama-3.3-70B-Instruct/date/
      replacement triple (word-for-word re-fetch)'), which records a real, independent,
      word-for-word re-confirmation. The defect was narrower than 'is this true' — it was
      'when and in which session did this verification happen,' and the shipped sentence answered
      that question wrong."
    gate: "git show 559f093 (this session, full diff read); grep -n 'word-for-word\\|CURRENT' against
      TUTORIAL-COURSES-NEBIUS-SOW-3's file (this session), confirming the cited prior
      re-verification is real and on record independent of this correction"
  - claim: correction-preserves-claim-and-confidence-fixes-only-attribution
    state: SHIPPED
    commit: "559f093, work_repo"
    check: "AFTER (current file, confirmed by direct grep this session, lines 46-47):
      'fetched live and independently re-confirmed word-for-word during this course's own
      currency review.' Same underlying claim (fetched live, independently re-confirmed,
      word-for-word), same confidence level (still asserts a real live fetch happened, still
      asserts word-for-word confirmation) — the only change is WHICH event and WHEN: 'this
      course's own currency review' (TUTORIAL-COURSES-NEBIUS-SOW-3, a real, already-filed,
      earlier event) instead of 'the course of authoring this course' (implying SOW-20's own
      editorial pass, which is when it did NOT happen). Nothing about Nebius's own limits was
      softened by this correction; nothing about this site's own verification rigor was
      overstated after it, where it had been overstated before."
    gate: "grep -n 'currency review\\|verified twice\\|fetched' against the merged file, this
      session, confirming the corrected sentence's exact current wording matches 559f093's diff"
  - claim: master-also-fixed-the-em-dash-the-correction-introduced
    state: SHIPPED
    commit: "559f093, work_repo"
    check: "git show 559f093's diff (read this session) shows the correction itself was written
      without introducing a new em-dash violation — commit message states 'Also fixed an em-dash
      the correction introduced, back to 89/100 with zero lint findings.' Re-ran
      node scripts/lint-content.mjs against the merged file this session: 89/100, craft 83,
      no findings block printed (clean pass). Em-dash count in the current file: 2 total (checked
      via python3 count this session), both inside the verbatim 'What actually renders' code-block
      quote SOW-20 already carved out as non-prose and pre-existing; zero prose em dashes remain,
      consistent with the 1/1000-word hard max content-lint enforces."
    gate: "node scripts/lint-content.mjs run this session against the merged file: 89/100, zero
      findings, ok: true; python3 em-dash count run this session: 2, both pre-existing/non-prose"
  - claim: content-lint-89-not-gamed-after-the-correction
    state: SHIPPED
    commit: "n/a — a verification run"
    check: "89/100 confirmed this session by direct re-run against the merged, post-correction
      file (seo 100, structure 95, richness 93, media 80, engagement 75, craft 83) — identical to
      SOW-20's own final-pass score before Master's correction, meaning Master's fix neither
      lifted nor dropped the score once the em-dash side-effect was cleaned up. No padding, no
      added content to chase the score past what SOW-20's fix earned, consistent with
      content-lint-loop's own doctrine (SOW-20 already invoked this against a richness dip; this
      filing confirms Master held the same line rather than re-opening the question post-merge)."
    gate: "node scripts/lint-content.mjs run this session, this filing, against
      content/courses/nebius-token-factory-in-production/lessons/00-week-0-friends-dont-let-friends-trust-a-model-name.md
      at HEAD (0cdf8df): 89/100, zero findings"
  - claim: render-check-ok-confirmed-independently-twice
    state: SHIPPED
    commit: "n/a — a verification run"
    check: "SOW-20's own ledger records render-check run twice by the stream, both HTTP 200,
      before merge. This session (Master's independent check, after the correction, at HEAD)
      re-ran make render-check against the same route: HTTP 200, real render confirmed,
      correct <title>, chrome markers present. Two independent confirmations across two different
      sessions/seats, not one self-report trusted twice."
    gate: "make render-check ROUTE=/courses/nebius-token-factory-in-production/lesson/00-week-0-friends-dont-let-friends-trust-a-model-name
      run this session: HTTP 200, title and chrome markers present"
  - claim: ruling-211-framing-byte-identical-to-pre-fix-after-master-merge
    state: SHIPPED
    commit: "n/a — a verification finding"
    check: "git diff c4c3381..0cdf8df (this session) run against the full file, spanning both the
      stream's original fix AND Master's correction, confirms: the relationship-disclosure
      sentence and bolded disclosure line, the 'Nobody paid for this course' heading and framing,
      the two-cuts admission (fine-tuning and dedicated endpoints, both still named explicitly as
      cuts), the checkpoint block, and the overall structure/self-critical tone are byte-identical
      to the pre-SOW-20 version wherever neither the stream nor Master explicitly targeted them.
      The only prose changes across both commits are the duration frontmatter, the sourcing/gloss
      paragraph, and the fine-tuning-method paragraph — all strictly more specific and more
      checkable after both commits than before either."
    gate: "git diff c4c3381..0cdf8df -- content/courses/nebius-token-factory-in-production/lessons/00-week-0-friends-dont-let-friends-trust-a-model-name.md,
      this session, read in full"
  - claim: merged-to-origin-main-at-0cdf8df-in-the-days-tier-1-rewrite-sequence
    state: SHIPPED
    commit: "0cdf8df, work_repo (merge commit)"
    check: "git log --oneline origin/main (this session) confirms the sequence: ... df1d34f (merge,
      transformation-tracker-with-claude-code Tier-1) -> 34445b6/c4c3381 (Tier-1 hook fix + merge,
      tools-memory-and-multi-agent-systems, 15 lessons) -> 368d6ae/128588b (Tier-1 hook fix + merge,
      zeo-itam-autumn-2026 lessons 02, 04) -> bf13bab (SOW-20's fix) -> 559f093 (Master's
      correction) -> 0cdf8df (merge commit, 'Merge editorial fix: nebius-token-factory-in-production
      lesson 00 (Week 0)'). git merge-base --is-ancestor 0cdf8df origin/main confirmed true this
      session: the merge is live and visible to the fleet, not just local."
    gate: "git log --oneline -8 origin/main and git merge-base --is-ancestor 0cdf8df origin/main,
      both run this session, both against origin/main directly (not a local ref)"
  - claim: all-27-tier-1-lessons-plus-nebius-lesson-00-now-merged-and-live
    state: SHIPPED
    commit: "n/a — a status rollup, not a new file change"
    check: "As of this filing: 25 non-live-course Tier-1 lessons (SOW-9 through SOW-19's hook-fix
      chain, per the content-persona-review directory listing confirmed this session) plus 2
      zeo-itam-autumn-2026 live-course Tier-1 lessons (under SOW-12/16's sign-off, merged at
      128588b per the log read this session) equal 27 Tier-1 lessons, all merged and live on
      origin/main. Separately, nebius-token-factory-in-production's lesson 00 — the one lesson in
      that course needing a real, non-mechanical fix — is now also merged and live at 0cdf8df.
      This closes the operator's 'handle the rewrite of itam and nebius' instruction at the
      Tier-1/immediate-fix level: nebius-token-factory-in-production now has all 4 of its lessons
      addressed (00 real-fixed this SOW-20/21 pair, 01/02 Tier-1 hook-fixed per this chain's
      earlier filings, 03 needed nothing/ALL-PASS already per SOW-20's own requested_by context).
      zeo-itam-autumn-2026 has its 2 Tier-1-eligible lessons done; its other 16 lessons remain
      Tier-2/3 and are NOT started — named explicitly here as still-open scope, not silently
      folded into 'done.'"
    gate: "command ls org/projects/profrod-site/sow/content-persona-review/ (this session,
      confirms SOW-9..19 exist on disk); git log --oneline origin/main (this session, confirms
      128588b and 0cdf8df are both ancestors of origin/main)"
---

# CONTENT-PERSONA-REVIEW SOW-21 — Master's review and merge of SOW-20's Nebius lesson 00 fix, including one verification-timing overclaim caught and corrected before merge

**Created:** 2026-08-21 · **Status:** `SHIPPED` (merged to `origin/main` at `0cdf8df`).

## 0 — WHAT THIS RECORD IS

SOW-20 shipped a real editorial fix to
`content/courses/nebius-token-factory-in-production/lessons/00-week-0-friends-dont-let-friends-trust-a-model-name.md`,
closing three genuine gate failures (duration self-contradiction, unsourced deprecation claim,
undefined jargon) on a worktree branch, and handed off merge to Master per its own instructions.
This SOW records what Master did with that handoff: reviewed the diff directly rather than
trusting the stream's clean ledger at face value, found one real problem the fix itself
introduced, corrected it, and then merged.

## 1 — THE OVERCLAIM

SOW-20's fix, in the course of naming a precise citation for the deprecation notice (replacing a
vague "Nebius's own official deprecation notice" with a named document), wrote:

> "fetched directly and verified twice against Nebius's live docs in the course of authoring this
> course"

This is false in one specific way. SOW-20's own ledger says, in its own words, that it "did NOT
re-fetch this URL live in this session (no WebFetch tool used this session)." The shipped sentence
said the opposite — that the verification happened live, during the authoring of the fix itself.

The underlying fact was never wrong. `meta-llama/Llama-3.3-70B-Instruct`'s deprecation, date, and
replacement model are real and independently confirmed: `TUTORIAL-COURSES-NEBIUS-SOW-3`'s own
ledger records a fresh subagent, with no prior context, re-fetching the notice live and reporting
a word-for-word match against the same triple. That verification is real, on record, and
citable. It just didn't happen in SOW-20's session — it happened earlier, in the course's own
currency review.

## 2 — THE CORRECTION

Master rewrote the sentence to:

> "fetched live and independently re-confirmed word-for-word during this course's own currency
> review"

Same claim. Same confidence. Different, correct attribution — to `TUTORIAL-COURSES-NEBIUS-SOW-3`,
a real, already-filed event, instead of implying a fresh fetch that never happened in SOW-20's
pass. Master's correction also fixed one em-dash the new phrasing introduced, keeping the file at
its 89/100 lint score with zero findings rather than letting a lint regression ride into main
alongside the content fix.

## 3 — WHY THIS IS THE POINT OF THE RECORD

This lesson's entire thesis is that "friends don't get a softer review" — that a vendor
relationship doesn't buy a claim a softer bar. SOW-20's own fix, aimed squarely at making the
lesson's sourcing MORE rigorous, introduced a small, real overclaim about its own verification
rigor: it implied a fresh check that didn't happen. Had Master merged on the strength of SOW-20's
clean ledger and zero-findings lint pass alone, that overclaim would have shipped, uncaught, in a
lesson whose entire premise is that this site holds itself to the same bar regardless of
relationship.

RULING-211's stranger test is designed to catch exactly this shape of defect — a claim written by
someone with a stake in the subject reading generously to itself. Here it caught the site's own
fix ABOUT precision failing to be precise about itself. This is evidence the review-before-merge
step in this Master's process — independently reading every stream's diff before merging, not
merely trusting a stream's SHIPPED status and its own gate results — is doing real work.

## 4 — FINAL STATE

- `content-lint`: 89/100, zero findings, `ok: true` — unchanged by the correction once its own
  em-dash side effect was cleaned up. Not padded to push the score higher; content-lint-loop's own
  doctrine against chasing a metric past what the content earns was held, not just cited.
- `render-check`: OK, confirmed twice independently — once by SOW-20's own stream before merge,
  once by Master after the correction, against the merged route.
- Merged to `origin/main` at `0cdf8df` (merge commit "Merge editorial fix:
  nebius-token-factory-in-production lesson 00 (Week 0)"), following `df1d34f` -> ... ->
  `128588b` -> `bf13bab` (stream fix) -> `559f093` (Master's correction) -> `0cdf8df` in the day's
  Tier-1/rewrite merge sequence.
- RULING-211 framing (relationship disclosure, "nobody paid," two-cuts admission, self-critical
  tone) confirmed byte-identical to pre-fix across the full diff spanning both commits.

## 5 — CLOSEOUT: NEBIUS COURSE AND TIER-1, TODAY'S SCOPE

As of this filing, all 27 Tier-1 lessons (25 non-live-course lessons from this chain's SOW-9
through SOW-19, plus 2 `zeo-itam-autumn-2026` live-course lessons under SOW-12/16's sign-off) are
merged and live on `origin/main`, and `nebius-token-factory-in-production` lesson 00 — the one
lesson in that course needing a real, non-mechanical fix — is now also merged and live.

This closes the operator's "handle the rewrite of itam and nebius" instruction at the
Tier-1/immediate-fix level. `nebius-token-factory-in-production` now has all 4 of its lessons
addressed: 00 real-fixed (SOW-20/21), 01 and 02 Tier-1 hook-fixed, 03 needed nothing
(already ALL-PASS). `zeo-itam-autumn-2026` has its 2 Tier-1-eligible lessons done; its other 16
lessons remain Tier-2/3 — mostly `SOURCE-TRACEABILITY` gaps per `org-embedded-practitioner`,
real editorial judgment calls, not mechanical fixes — and are named here explicitly as still-open,
not silently folded into "done."

## RESTAUFWAND

Named explicitly, not silently dropped:

- `zeo-itam-autumn-2026`'s 16 remaining lessons needing real Tier-2/3 editorial judgment.
- The corpus-wide Tier-2 backlog (46 lessons across other courses) and Tier-3 backlog (62 lessons,
  dominated by the same `VERIFY`-marker/unsourced-claim pattern), both still entirely unscoped per
  SOW-6's own sequencing (Tier 1 first, then propose Tier 2/3 sequencing).
- 13 articles and 28 notes that have never run through persona-review at all.

## CHANNEL AUDIT

All verification for this filing (diff reads, lint re-run, render-check re-run, log/ancestry
checks, the SOW-3 ledger grep) was performed directly against disk and `origin/main` this session
and is recorded above with its own gate. No content file was touched by this filing.

**Blocks this rev:** none. Next act: not scoped by this filing — see restaufwand.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
