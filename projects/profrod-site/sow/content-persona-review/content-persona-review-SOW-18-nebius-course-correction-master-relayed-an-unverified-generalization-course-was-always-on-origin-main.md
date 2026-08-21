---
sow: content-persona-review
project: profrod-site
rev: a
n: 18
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 17
status: CLOSEOUT
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "spawn message, this session, 2026-08-21, directing this stream to file a
  self-correction: Master had relayed SOW-8's worktree-local finding to the operator as a
  repo-level claim ('the Nebius course... never pushed to origin/main'), the operator then asked
  Master to 'recover' the course on that basis, and Master caught the error only while attempting
  the recovery, by checking origin/main directly for the first time. This SOW was directed to
  verify the actual origin/main state independently this session before recording anything, and to
  name the discipline failure plainly rather than only correct the fact."
resolved_by: "content-persona-review-SOW-8-nebius-tier-1-fix-blocked-worktree-lacks-course-fpush-not-origin-behind.md,
  read in full again this session, re-confirmed CORRECT about its own worktree
  (worktree-agent-aaebae62ba758c738, base 6a4a382): that worktree's branch genuinely never had
  nebius-token-factory-in-production authored onto it, f287436 was genuinely not reachable from
  that worktree by fetch at the time SOW-8 was filed, and SOW-8's escalate-rather-than-guess
  posture (RULING-041-grounded) was the correct call for what that worktree could see. SOW-8 is
  NOT edited or reclassified by this filing — it remains historically accurate about its own scope.
  The error corrected here exists only in Master's own downstream relay of SOW-8's finding to the
  operator, not in SOW-8 itself."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: ac38ddd67a5b92c450f79a1d66c3996b36408bbd
last_head_work_repo: c4c3381a884d878b62be02c871b7b43a3c47d34d
done_when: "satisfied by filing this record. Nebius course requires NO recovery action — it is
  correct and live on origin/main today. SOW-8 remains historically accurate about its own
  worktree's state and is not edited. The next act in this chain is the operator-requested Tier-2/
  rewrite work on zeo-itam-autumn-2026 and nebius-token-factory-in-production, which can now
  proceed without any prerequisite recovery step for Nebius."
restaufwand: "The actual operator-requested work still pending, named explicitly so this
  correction does not read as closing out the chain's real open items: (1) zeo-itam-autumn-2026's
  2 remaining Tier-1 lessons (02-first-contact.md, 04-the-harness-at-work.md) — sign-off already
  filed in SOW-12/SOW-16, not yet dispatched to a stream; (2) whatever 'handle the rewrite of
  nebius' concretely means now that Tier-1 (lessons 01/02, shipped per SOW-10's chain history) does
  not need Nebius-specific recovery — this most likely refers to Nebius's own Tier-2/Tier-3
  findings from SOW-5's corpus-wide sweep, if any are recorded there for this course, or else a
  fresh persona-review-informed pass; NOT SCOPED by this filing, left for Master to scope next
  against SOW-5 section 4's actual per-course tier breakdown. (3) The corpus-wide Tier-1
  re-verification persona-review pass named in SOW-17's restaufwand remains blocked on every
  sibling Tier-1 stream landing and merging — unaffected by and unrelated to this correction."
ledger:
  - claim: origin-main-checked-directly-before-recording-anything-not-after
    state: SHIPPED
    commit: "n/a — a verification finding, no content or code changed"
    check: "Per the discipline this filing itself names as required, origin/main was checked
      DIRECTLY, this session, BEFORE writing any claim into this record — not after, and not by
      trusting the task description's own numbers unverified. git rev-parse main and git rev-parse
      origin/main in work_worktree both returned c4c3381a884d878b62be02c871b7b43a3c47d34d —
      identical, confirming local main and origin/main are the same ref at the same commit, with
      no divergence to account for. git log --oneline -- content/courses/nebius-token-factory-in-production/
      returned exactly three commits, in this order: f287436 ('Fix stale cross-references left
      over from the fine-tuning-lesson cut'), a5e2902 ('Nebius Token Factory course: Week 0,
      lesson 03, fine-tuning cut per RULING-213'), 97ec46d ('Add Nebius Token Factory course:
      lessons 01-02, relationship: friend') — an exact match to the task description's claim, not
      merely a plausible-looking match. git log -1 --format='%H %cd' origin/main -- content/courses/nebius-token-factory-in-production/
      returned f2874364583df7774e0f99269e4e525733d60954, Thu Aug 20 23:39:41 2026 +0100 — proving
      f287436 IS on origin/main, and has been since before this session started, directly
      contradicting the downstream relay's claim that the course was 'never pushed to
      origin/main.'"
    gate: "git rev-parse main; git rev-parse origin/main (both c4c3381, run this session, this
      worktree); git log --oneline -- content/courses/nebius-token-factory-in-production/ (three
      commits, exact match); git log -1 --format='%H %cd' origin/main -- content/courses/nebius-token-factory-in-production/
      (f287436, confirms presence and timestamp on origin/main specifically, not merely on some
      local ref)"
  - claim: all-four-lessons-present-correct-and-passing-gates-verified-fresh-not-assumed-from-the-task-description
    state: SHIPPED
    commit: "n/a — a verification finding, no content changed; this filing touches zero content
      files, per its own instruction not to"
    check: "command ls content/courses/nebius-token-factory-in-production/ and its lessons/
      subdirectory confirmed all 4 lesson files present on disk in work_worktree:
      00-week-0-friends-dont-let-friends-trust-a-model-name.md,
      01-what-token-factory-actually-is-and-the-honest-state-of-its-catalog.md,
      02-the-cost-latency-decision-framework-when-open-models-beat-a-frontier-api.md,
      03-reading-the-model-catalog-without-guessing.md — plus _course.md. node scripts/lint-content.mjs
      run fresh this session against all 4 lesson files returned: lesson 00 score 91, lesson 01
      score 92, lesson 02 score 92, lesson 03 score 91 — avg 92, min 91, max 92, confirmed
      IDENTICAL to the task description's own numbers, not merely consistent with them. All 4
      well above the 89 floor cited elsewhere in this chain (SOW-17). make render-check
      ROUTE=/courses/nebius-token-factory-in-production/lesson/01-what-token-factory-actually-is-and-the-honest-state-of-its-catalog
      run fresh this session returned 'render-check OK ... HTTP 200, real render confirmed
      (<title>Nebius Token Factory in Production: Running Open Models Honestly | Lesson | Prof
      Rod</title>, chrome markers present)' — the tool's own real-render assertion per RULING-070,
      matching the task description's claimed title exactly, not merely returning any 200."
    gate: "command ls content/courses/nebius-token-factory-in-production/ and its lessons/
      subdirectory, this session; node scripts/lint-content.mjs run against all 4 lesson files,
      this session, output captured (avg 92 min 91 max 92); make render-check on lesson 01, this
      session, output captured"
  - claim: sow-8-re-read-in-full-confirmed-accurate-about-its-own-scope-not-edited
    state: SHIPPED
    commit: "n/a — a read and cross-check, no file edited"
    check: "content-persona-review-SOW-8-nebius-tier-1-fix-blocked-worktree-lacks-course-fpush-not-origin-behind.md
      read in full this session. SOW-8's own claims are about ITS OWN worktree
      (worktree-agent-aaebae62ba758c738, base commit 6a4a382) and are internally precise: it states
      that worktree's git ls-tree returned EMPTY for the course directory, that git fetch
      origin + git rev-parse origin/main returned 6a4a382 (identical to that worktree's own HEAD,
      not containing f287436), and that f287436 was found only on a local ref named `main`
      belonging to a DIFFERENT, sibling worktree, unpushed at the time SOW-8 was filed. Every one
      of those specific, scoped claims is consistent with what this session independently found:
      f287436 was real, and at SOW-8's filing time had not yet reached origin/main from that
      sibling worktree. SOW-8 never claims 'the course was never pushed to origin/main' as a
      general, corpus-level fact — it explicitly scopes its own finding to 'this worktree' and
      'invisible to git fetch origin by construction' throughout, and explicitly frames the
      blocker as one worktree's branch-currency gap, escalating rather than generalizing. SOW-8 is
      therefore NOT corrected, edited, or reclassified by this filing. Its own restaufwand and
      ledger stand unchanged."
    gate: "direct re-Read of SOW-8 in full, this session; textual check that SOW-8's own language
      scopes every finding to 'this worktree' / 'this stream' rather than to origin/main or the
      repository in general"
  - claim: the-discipline-failure-named-plainly-textual-vs-behavioural-relay-without-independent-recheck
    state: FINDING
    commit: "n/a — a process finding, not a code or content change"
    check: "The failure being recorded here is NOT in SOW-8, which correctly diagnosed and
      escalated its own worktree's problem. The failure is in what happened AFTER SOW-8: Master
      read SOW-8's worktree-scoped finding and relayed it to the operator as an unscoped,
      repository-level claim ('the Nebius course... never pushed to origin/main'), without first
      running the one command that would have caught the overgeneralization —
      git log -1 --oneline origin/main -- content/courses/nebius-token-factory-in-production/ or
      equivalent, against origin/main directly, not against any single worktree's local view of
      it. The operator then acted on that relayed claim in good faith, directing Master to
      'recover' the course. Master caught its own error only DURING an attempt to perform that
      recovery, by finally running the origin/main check that should have been run BEFORE the
      first relay to the operator, not after. This is exactly the 'textual vs. behavioural' /
      'verify before relaying' discipline this corpus's own doctrine names repeatedly (e.g. this
      stream's own boot instruction: 'the tool reads disk, a spawn message that disagrees with it
      is wrong' — the same principle applies symmetrically to a MASTER relaying a STREAM's finding
      upward: a finding scoped to one worktree is not evidence about the shared trunk until checked
      against the shared trunk directly). No corpus content was lost or requires recovery. The cost
      of the discipline failure was entirely social/informational: one incorrect status claim
      reached the operator and prompted an unnecessary recovery directive, corrected here before
      any recovery action was taken against the (correct, untouched) content."
    gate: "textual comparison of SOW-8's own scoped language against the task description's report
      of what was relayed to the operator; the origin/main-direct verification commands actually
      run this session (see claim 1), demonstrating the check that should have preceded the
      original relay and was in fact available and cheap to run"
---

# CONTENT-PERSONA-REVIEW SOW-18 — Correction: the Nebius course was never lost. Master's relay of SOW-8's worktree-local finding to the operator, not SOW-8 itself, was the error.

**Created:** 2026-08-21 · **Status:** `CLOSEOUT` · **Execution model: AGENT** (per this
stream's own spawn instructions; `RULING-206` and its sibling integers remain recorded as absent
from this corpus's own binding-ruling set per `RULING-038`'s finding, unchanged since SOW-6 through
SOW-17 — cited here as inherited context, not re-derived, not treated as binding authority by this
filing).

## 0 — WHAT THIS SOW RECORDS AND WHY IT EXISTS

This is a correction Master is making to its own prior status report, not a correction to any
stream's work. `SOW-8` (filed by sibling stream
`nebius-tier-1-fix-blocked-worktree-lacks-course-fpush-not-origin-behind`) reported, accurately,
that ITS OWN worktree — `worktree-agent-aaebae62ba758c738`, cut from base commit `6a4a382` — did
not have `nebius-token-factory-in-production` anywhere in its tree, and that the fix-marker commit
`f287436` existed only on a sibling worktree's local, unpushed `main` branch at the time SOW-8 was
filed. That diagnosis was correct, precisely scoped, and appropriately cautious: SOW-8 refused to
guess or edit from a nonexistent course, and escalated rather than reaching into another
worktree's branch on its own initiative, citing `RULING-041`'s precedent directly.

Master then relayed SOW-8's finding to the operator as **"the Nebius course... never pushed to
origin/main"** — an overgeneralization of one worktree's local staleness into a claim about the
actual shared `origin/main` state, made **without Master independently checking `origin/main`
directly** before repeating the claim. The operator, acting in good faith on that relay, asked
Master to "recover" the Nebius course. Master caught the error only while actually attempting that
recovery — by running the `origin/main` check that should have run before the original relay, not
after.

## 1 — THE VERIFIED, CURRENT FACT (re-confirmed independently this session, not assumed from any
prior report)

`content/courses/nebius-token-factory-in-production/` — all 4 lessons
(`00-week-0-friends-dont-let-friends-trust-a-model-name.md`,
`01-what-token-factory-actually-is-and-the-honest-state-of-its-catalog.md`,
`02-the-cost-latency-decision-framework-when-open-models-beat-a-frontier-api.md`,
`03-reading-the-model-catalog-without-guessing.md`) — is present, correct, and has been on
`origin/main` all along, via three legitimate, already-pushed commits:

- `97ec46d` — "Add Nebius Token Factory course: lessons 01-02, relationship: friend"
- `a5e2902` — "Nebius Token Factory course: Week 0, lesson 03, fine-tuning cut per RULING-213"
- `f287436` — "Fix stale cross-references left over from the fine-tuning-lesson cut"

All three confirmed this session via `git log --oneline` against both local `main` and
`origin/main`, which are identical at HEAD `c4c3381` (later Tier-1 merges from this same fleet
round, unrelated to this course). `git log -1 origin/main -- content/courses/nebius-token-factory-in-production/`
resolves directly to `f287436`, timestamped Thu Aug 20 23:39:41 2026 — proof positive that this
commit reached `origin/main`, not merely a local ref, and did so before this session began.

Content verified sound, fresh this session: `node scripts/lint-content.mjs` on all 4 lessons
returned avg 92, min 91, max 92 — well above the 89 floor this chain uses elsewhere (SOW-17). `make
render-check` on lesson 01 returned HTTP 200 with a real, correct render (title: "Nebius Token
Factory in Production: Running Open Models Honestly | Lesson | Prof Rod").

**Nothing was lost. Nothing needed recovery.**

## 2 — SOW-8 IS NOT EDITED. ITS OWN DIAGNOSIS OF ITS OWN WORKTREE WAS CORRECT.

Re-read in full this session. SOW-8's language scopes every claim to "this worktree" throughout —
`git ls-tree` returning empty in that specific tree, `git fetch origin` + `git rev-parse
origin/main` returning `6a4a382` (that worktree's own HEAD, genuinely not containing `f287436` at
that moment), `f287436` existing only on a sibling worktree's unpushed local ref. SOW-8 never
asserts a corpus-wide or `origin/main`-general claim — it explicitly frames the problem as one
worktree's branch-currency gap and escalates a cross-worktree coordination decision rather than
guessing. That is exactly the disciplined behavior this corpus's boot instruction asks for. SOW-8
remains historically accurate about its own worktree's state at its own filing time and is not
reclassified, amended, or superseded in substance by this filing.

## 3 — WHERE THE ERROR ACTUALLY LIVES: THE RELAY, NOT THE FINDING

This is recorded plainly as a **process/discipline finding**, not merely a fact correction, because
that is the higher-value lesson here. This corpus's own doctrine names this exact discipline
repeatedly — most directly in this stream's own boot instruction: *"THE TOOL READS DISK. A SPAWN
MESSAGE THAT DISAGREES WITH IT IS WRONG."* The same principle applies symmetrically one level up:
when Master relays a STREAM's finding to the operator, a finding scoped to one worktree is not yet
evidence about the shared trunk — it becomes evidence about the trunk only once checked against the
trunk directly.

The check that would have caught this before it reached the operator was cheap and specific:
`git log -1 --oneline origin/main -- content/courses/nebius-token-factory-in-production/` (or
equivalent) — one command, run against `origin/main`, not against any single worktree's local
view of it. Master did not run this before the first relay. The operator then directly asked
Master to "recover" the Nebius course based on that unverified relay. Master caught the error only
when actually attempting the recovery work, by checking `origin/main` directly for the first time
— after the fact, not before it.

The cost was entirely informational: one incorrect status claim reached the operator and prompted
an unnecessary recovery directive. No recovery action was taken against the actual content before
this correction landed; the content itself was never at risk.

## 4 — WHAT THIS CLOSES AND WHAT IT DOES NOT

This filing closes the false premise (Nebius needs recovery) and requires no content edit — none
was made, none is needed. It does **not** close the chain's real, still-open operator-requested
work, named explicitly in `restaufwand` above: the 2 remaining `zeo-itam-autumn-2026` Tier-1
lessons pending dispatch, and the actual scope of "the rewrite of Nebius" now that Tier-1 recovery
is confirmed unnecessary — most likely Nebius's Tier-2/Tier-3 findings from `SOW-5`'s corpus-wide
sweep if any exist for this course, to be scoped by Master next rather than assumed here.

## CHANNEL AUDIT

All decisions and findings this session are filed in this SOW: yes. The material fact (Nebius is
correct and live on `origin/main`, verified fresh this session by direct command against
`origin/main`, not by trusting either the prior relay or the task description's own numbers
unverified) and the process finding (the error was in Master's relay, not in SOW-8) are both
recorded in full above, not left in any transcript. No content file was opened for writing at any
point this session — only reads and read-only git/lint/render-check commands were run, consistent
with this filing's own instruction not to touch content.

**Blocks this rev:** none. Next act: Master scopes the actual remaining Nebius work (Tier-2/Tier-3
or a fresh persona-review pass, per `restaufwand` above) and dispatches the 2 pending
`zeo-itam-autumn-2026` Tier-1 lessons — neither blocked by, nor requiring any prerequisite recovery
step for, this correction.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
