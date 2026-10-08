---
sow: content-persona-review
project: profrod-site
rev: a
n: 19
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 18
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: false
requested_by: "spawn message, this session, 2026-08-21, directing this stream to run SOW-6's
  Tier-1 fix pattern (hook-to-front, jargon-inline) on zeo-itam-autumn-2026's two live-course
  lessons already cleared by SOW-12/SOW-16 (02-first-contact.md, 04-the-harness-at-work.md),
  citing the operator sign-off filed there and the SOW-17 conservatism guardrail, and directing
  a pre-check of SOW-3/SOW-12/SOW-16 plus worktree currency before any edit."
resolved_by: "content-persona-review-SOW-12 (operator sign-off, these 2 files, this fix pattern
  only) and content-persona-review-SOW-16 (numbering reconciliation, unrelated to content) both
  read in full and re-verified against disk this session before any edit was made; both found
  correctly filed and unedited. content-persona-review-SOW-18 (Nebius correction, a different
  course) read for context; confirms corpus HEAD c4c3381 is current and consistent."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a7a731216c54afcf2
branch: worktree-agent-a7a731216c54afcf2
last_host: rodbot
last_head_sow_repo: 9d172e8ab9206abc176efe9b6d8264a92495b905
last_head_work_repo: 368d6ae776f20c8ce5900e5d18040be1360173a1
done_when: "satisfied by this filing: both lessons edited per SOW-6's fix pattern only, lint
  floor (89) cleared on both, render-check OK on both, commit landed on this worktree's own
  branch (not pushed, not merged), adversarial self-review confirming no change beyond the
  opening paragraph in either file. Next act is Master's review/merge of this worktree's
  commit 368d6ae against the live-course guardrail, per this stream's spawn instructions not
  to merge or push itself."
restaufwand: "Nothing left specifically on these 2 files under this spawn's scope. Broader
  chain restaufwand unchanged by this filing: SOW-18's still-open items (scoping Nebius's
  actual Tier-2/Tier-3 work), the corpus-wide Tier-1 re-verification persona-review pass
  named in SOW-17, Tier 2's 48 per-course briefs, Tier 3's 62 lessons and the 20-file
  VERIFY-marker fix, the 13 articles/28 notes never run through persona-review, and the
  non-blocking spawn-template mismatch (BOOT-LITTLE-CLAUDE.md cited, absent from org/roles/)
  first flagged at SOW-7 and still unowned."
ledger:
  - claim: preflight-verified-signoff-and-worktree-currency-before-any-edit
    state: SHIPPED
    commit: "n/a — a verification step, no content changed yet at this point"
    check: "sow-lint --locate and --inbox run from org/ at session start showed chain at n:18
      (CLOSEOUT), 2 open escalations (SOW-7, SOW-8) both already closed by SOW-12 and SOW-18
      respectively — read in full to confirm. SOW-12 (n:12, status SHIPPED) verified to contain
      a real, structured operator sign-off for exactly these 2 files, scoped narrowly to SOW-6's
      fix pattern, with the SOW-17 conservatism guardrail explicitly restated. SOW-16 (n:16,
      status SHIPPED) verified as a pure numbering-metadata reconciliation, no content
      implication for this task. git log -1 --oneline in work_worktree at session start showed
      c4c3381, matching the spawn message's named floor commit exactly (not behind it) — no
      rebase needed, confirmed by direct comparison rather than assumed from the spawn
      message's own claim."
    gate: "sow-lint --locate/--inbox run from /Users/rodbot/code/profrodai/org this session;
      direct Read of SOW-12 and SOW-16 in full; git log -1 --oneline in work_worktree"
  - claim: both-lessons-read-in-full-before-any-edit-persona-gate-diagnosed-precisely
    state: SHIPPED
    commit: "n/a — diagnosis, no content changed yet at this point"
    check: ".claude/skills/persona-review/personas/skeptical-skimmer.md read in full: the
      TIME-TO-HOOK gate requires a concrete, human-scale hook within ~150 words, FAIL if theory
      or scene-setting precedes it; JARGON-ON-FIRST-USE requires undefined terms glossed inline
      or deferred. Both target lessons read in full. 02-first-contact.md's opening paragraph
      (114 words, measured with a word-count script this session) already contained a concrete
      hook (Xolo Consulting, invoice reconciliation, the eight-word lazy brief) but opened on an
      unexplained backward reference ('The reference manual is behind you') and later used
      'the seven traps' with no inline gloss. 04-the-harness-at-work.md's opening paragraph
      (118 words) opened on abstract taxonomy ('Five primitives... a handbook, procedures,
      buttons, staff, and reflexes') with no concrete scenario until well past the 150-word
      window, and its callout listed 'memory, skills, commands, subagents, and hooks' with zero
      inline definition."
    gate: "direct Read of both lesson files in full and of skeptical-skimmer.md in full, this
      session; python3 word-count check against each file's opening paragraph boundary
      (before the first callout), 114 and 118 words respectively"
  - claim: 02-first-contact-md-hook-resequenced-jargon-glossed-nothing-else-touched
    state: SHIPPED
    commit: "368d6ae"
    check: "Single-paragraph edit: the concrete Xolo Consulting/invoice-reconciliation scenario
      now opens the paragraph; the 'reference manual is behind you' callback (preserved
      verbatim) now follows it instead of preceding it; 'the seven traps' gained an 8-word
      inline gloss ('seven specific, deliberately seeded errors in Xolo's books, from a
      misspelled client name to a duplicate deposit') without renaming or renumbering the traps
      concept itself. git diff confirmed exactly one paragraph changed in the entire file —
      section header, callout title/body, all subsequent headers, the checkpoint (id
      itam-w03s2-naive-audit, question/options/answer text), the five-part brief code block,
      the steps block, the trap comparison table, the diagram, and the closing 'conversation is
      volatile' line are byte-identical to pre-edit. Nothing that reads as verbatim
      already-delivered class-session content (checkpoint text, table rows, code block, section
      titles) was altered."
    gate: "git diff -- content/courses/zeo-itam-autumn-2026/lessons/02-first-contact.md, this
      session, full diff reviewed line by line; confirmed single-paragraph scope"
  - claim: 04-the-harness-at-work-md-hook-resequenced-jargon-preserved-not-invented-nothing-else-touched
    state: SHIPPED
    commit: "368d6ae"
    check: "Single-paragraph edit: the concrete '/reconcile 2026-07', seven-keystroke scenario
      now opens the paragraph; the 'five primitives... a handbook, procedures, buttons, staff,
      and reflexes' working metaphor is preserved verbatim (not renamed, not redefined) but now
      follows the hook instead of preceding it, framed as what sits behind the command rather
      than as the opening taxonomy. The callout immediately after ('memory, skills, commands,
      subagents, and hooks') was left untouched — its jargon list is prerequisite framing
      explicitly boxed as assuming the previous unit, which is a different case from an
      unboxed body paragraph, and altering the boxed callout's own prerequisite-assumption
      language was judged out of scope for a hook-resequencing fix and a higher-risk edit to a
      likely-already-taught framing line; flagged here rather than changed. git diff confirmed
      exactly one paragraph changed: the callout, the '/context'/'/reconcile 2026-07' walkthrough,
      the diagram, both consolidation tables, the MCP section, the 'Demo four' section, the
      checkpoint (id itam-w03s4-verifier-verdict), and the closing CTA to lesson 05 are all
      byte-identical to pre-edit."
    gate: "git diff -- content/courses/zeo-itam-autumn-2026/lessons/04-the-harness-at-work.md,
      this session, full diff reviewed line by line; confirmed single-paragraph scope"
  - claim: lint-floor-cleared-both-files-no-regression-from-baseline
    state: SHIPPED
    commit: "368d6ae"
    check: "node scripts/lint-content.mjs run on both files before and after the edit.
      02-first-contact.md: 93/100 before, 93/100 after (floor 89, target per SOW-3's gate
      model). 04-the-harness-at-work.md: 92/100 before, 92/100 after. Both scores identical
      pre/post edit — the targeted resequencing did not move the score in either direction,
      and no edit was made to chase a lint number. Pre-commit hook re-ran the same linter at
      commit time and reproduced identical scores (93, 92), confirmed in the commit's own
      captured output."
    gate: "node scripts/lint-content.mjs, run twice (before and after edit) this session, plus
      the pre-commit hook's own re-run at commit time, all three runs producing 93/92"
  - claim: render-check-ok-both-lessons
    state: SHIPPED
    commit: "n/a — a verification step, content already committed by this point"
    check: "make render-check ROUTE=/courses/zeo-itam-autumn-2026/lesson/02-first-contact
      returned HTTP 200, real render confirmed (title 'ZEO ITAM · Autumn 2026 | Lesson | Prof
      Rod', chrome markers present). make render-check
      ROUTE=/courses/zeo-itam-autumn-2026/lesson/04-the-harness-at-work returned the identical
      OK shape. Both run this session, dev server started and stopped by the check itself."
    gate: "make render-check output for both routes, this session, both HTTP 200 with real
      render confirmed per RULING-070's standard"
  - claim: committed-by-explicit-pathspec-on-own-worktree-branch-not-pushed-not-merged
    state: SHIPPED
    commit: "368d6ae"
    check: "git add -- <the 2 exact file paths> (explicit pathspec, no -A/-. used) followed by
      git commit landed 368d6ae776f20c8ce5900e5d18040be1360173a1 on branch
      worktree-agent-a7a731216c54afcf2, 2 files changed. git status --short confirmed clean
      immediately after. No push, merge, or rebase was run against origin or any other branch
      this session — per this stream's explicit spawn instruction that this worktree's work is
      for Master's review/merge, not this stream's own push."
    gate: "git log -1 --oneline (368d6ae) and git status --short (clean), both run in
      work_worktree immediately after commit, this session"
---

# CONTENT-PERSONA-REVIEW SOW-19 — Tier-1 hook fix shipped: zeo-itam-autumn-2026 lessons 02 and 04, live-course sign-off honored, single-paragraph scope confirmed

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** (per this stream's
own spawn instructions; `RULING-206` and its sibling integers remain recorded as absent from
this corpus's own binding-ruling set per `RULING-038`'s finding, unchanged since SOW-6 through
SOW-18 — cited here as inherited context, not re-derived, not treated as binding authority by
this filing).

## 0 — WHAT THIS SOW DOES

Runs `SOW-6`'s Tier-1 hook/jargon fix pattern on the two `zeo-itam-autumn-2026` lessons that
`SOW-12` cleared by explicit, structured operator sign-off, and that `SOW-16` later
renumbered without touching in substance. Both files edited, both re-verified against the
89-point lint floor, both render-check clean, committed on this worktree's own branch by
explicit pathspec. Not pushed, not merged — left for Master, per this stream's spawn
instructions and the live-course guardrail this task carries.

## 1 — PREFLIGHT: WHAT WAS CHECKED AGAINST DISK BEFORE ANY EDIT

Per this stream's boot instruction ("the tool reads disk, a spawn message that disagrees with
it is wrong"), the spawn message's specific claims were checked rather than trusted outright:

- **Sign-off claim** — the spawn message asserted `SOW-12` and `SOW-16` exist and durably
  authorize this exact task. `sow-lint --locate`/`--inbox` (run from `org/`) and direct reads of
  both files confirmed this precisely: `SOW-12` is a real, `SHIPPED` operator decision record
  containing a structured two-option sign-off ("yes, include both" vs. "no, hold both"), scoped
  narrowly to these 2 files and to `SOW-6`'s fix pattern only, with `SOW-17`'s conservatism
  guardrail restated inside it. `SOW-16` is an unrelated numbering-metadata reconciliation.
  Both claims in the spawn message checked out exactly as stated.
- **Worktree currency claim** — the spawn message said to check `git log -1 --oneline` against
  commit `c4c3381` and rebase if behind. This worktree's HEAD was already `c4c3381` at session
  start — at the floor, not behind it — so no rebase was needed or run.
- **Corpus path claim** — the spawn message said the corpus lives at the absolute sibling path
  `/Users/rodbot/code/profrodai/org`. Confirmed correct and used for every `sow-lint`/SOW-read
  operation this session.

This preflight matters because this exact stream's own prior chain (`SOW-7`, `SOW-8`) shows two
recent instances of a spawn message's claims not matching disk, both correctly escalated rather
than acted on blind. This session's spawn message's claims were checked against the same
standard and found accurate, so this stream proceeded rather than escalating a third time.

## 2 — THE DIAGNOSIS: WHERE EACH LESSON ACTUALLY FAILED THE SKEPTICAL-SKIMMER GATES

`.claude/skills/persona-review/personas/skeptical-skimmer.md` was read in full. Its
TIME-TO-HOOK gate requires a concrete, human-scale hook within roughly the first 150 words,
failing on theory or scene-setting arriving first. Its JARGON-ON-FIRST-USE gate requires
unfamiliar terms glossed inline or deferred, failing on unexplained jargon before any hook.

**`02-first-contact.md`** — the 114-word opening paragraph already contained a concrete
scenario (Xolo Consulting, invoice reconciliation, the eight-word lazy brief) within the
window, but opened on an unexplained backward reference ("The reference manual is behind you")
before that scenario, and later used "the seven traps" with zero inline gloss.

**`04-the-harness-at-work.md`** — the 118-word opening paragraph opened on abstract taxonomy
("Five primitives... a handbook, procedures, buttons, staff, and reflexes") with no concrete
scenario anywhere in that paragraph; the actual concrete hook (`/reconcile 2026-07`, seven
keystrokes) did not appear until well past the 150-word window, in the next section.

## 3 — THE FIX, PRECISELY SCOPED

Both edits are a single resequenced/glossed paragraph each — the opening paragraph before the
first callout, nothing else:

- **`02-first-contact.md`** — the Xolo Consulting scenario now opens the paragraph; the
  reference-manual callback (unchanged wording) now follows it; "the seven traps" gained an
  8-word inline gloss without renaming the concept.
- **`04-the-harness-at-work.md`** — the `/reconcile 2026-07` scenario now opens the paragraph;
  the "five primitives" working metaphor (unchanged wording) now follows it as what sits behind
  the command, rather than opening as abstract taxonomy.

The callout in `04` listing "memory, skills, commands, subagents, and hooks" with no inline
gloss was deliberately **left untouched** — it is boxed, explicit prerequisite framing ("This
is the fourth unit... it assumes..."), a different case from an unboxed body paragraph, and
touching it read as a higher-risk edit to what is very plausibly verbatim
already-delivered-in-class framing language. Flagged here rather than changed, per this
stream's own conservatism instruction.

## 4 — ADVERSARIAL SELF-REVIEW AGAINST THE LIVE-COURSE GUARDRAIL

`git diff` was read line by line for both files after editing. In both cases exactly one
paragraph changed — confirmed by diff output, not by intention alone. Everything else in both
files is byte-identical to the pre-edit version: section headers, callout titles and bodies,
checkpoint IDs/questions/options/answers, code blocks (the five-part brief, the `/reconcile`
command), diagrams, tables (the trap-comparison table in `02`, both consolidation tables in
`04`), the `:::steps` blocks, the `:::solution` blocks, and the closing CTA in `04`. Nothing
that reads as verbatim already-delivered class-session content was altered in either file.

## 5 — LINT AND RENDER-CHECK

Lint run before and after editing on both files, using `node scripts/lint-content.mjs` (not
`scripts/content-lint/lint-content.mjs`). `02-first-contact.md`: 93/100 before and after
(floor 89). `04-the-harness-at-work.md`: 92/100 before and after. Neither score moved — the
resequencing was not made to chase a lint number, and none was needed since both were already
well above the floor. `make render-check` on both routes returned HTTP 200 with real render
confirmed.

## 6 — COMMIT

`git add` by explicit pathspec (the 2 exact file paths, no `-A`/`-.`) followed by `git commit`
landed `368d6ae776f20c8ce5900e5d18040be1360173a1` on this worktree's own branch,
`worktree-agent-a7a731216c54afcf2`. `git status --short` clean immediately after. No push, no
merge, no rebase against `origin` or any other branch — per this stream's explicit instruction
that a worktree-isolated run reports its branch/commit for Master's review, and does not merge
or push itself, especially not this task given the live-course guardrail named in the spawn
message.

## CHANNEL AUDIT

All decisions, the preflight verification, the precise per-lesson diagnosis, and the
self-review against the live-course guardrail are recorded in full above, in this file, not
left in any transcript.

**Blocks this rev:** none. **Next act:** Master reviews commit `368d6ae` on branch
`worktree-agent-a7a731216c54afcf2` (worktree path
`/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a7a731216c54afcf2`) against
the live-course guardrail before any merge, per this stream's own spawn instruction that this
one especially should not be merged without that explicit double-check.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
