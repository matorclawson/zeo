---
sow: content-persona-review
project: profrod-site
rev: a
n: 14
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 13
renumbered_note: "Originally filed as n:11, colliding with a sibling stream's concurrent
  filing of a different n:11 (why-agents-fail lesson 08) — both streams were writing into
  this shared, non-worktree-isolated corpus directory at the same time (Master's own
  dispatch gap, named in SOW-16). Master renumbered this file to n:14 post-hoc to restore
  a clean sequential chain; content and findings below are unchanged from the original
  filing, only the frontmatter n:/supersedes: fields and this note were touched."
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "spawn message, this session, 2026-08-21, directing this stream (a separate
  worktree from every sibling Tier-1 stream filing in this same chain window) to run the
  targeted-edit pipeline on ONE named Category-A/Tier-1 lesson in nvidia-nim-in-production:
  03-embeddings-and-reranking-for-retrieval.md, per SOW-6's operator-approved Tier-1 fix pattern
  and sequencing decision; explicit RULING-211 stranger-test caution repeated in the spawn
  message not to soften any vendor limit while resequencing"
resolved_by: "org/projects/profrod-site/sow/content-persona-review/content-persona-review-SOW-6-operator-rewrite-strategy-decision-tier-1-2-3-tier-1-sequencing-approved.md
  section 2's Tier-1 fix pattern and section 6's gate-model restatement (both cited by reference);
  SOW-5 section 4's Category-A list confirming this lesson (nvidia-nim-in-production (1):
  03-embeddings-and-reranking-for-retrieval.md) is Tier-1, not live-course-held, authorized to
  start under SOW-6; RULING-211's stranger-test caution, applied and verified not violated by
  this edit"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a5f58e9f591c9460e
branch: worktree-agent-a5f58e9f591c9460e
last_host: rodbot
last_head_sow_repo: 300cfe854d8735a5de5d5db8c0b6c974cceadd11
last_head_work_repo: 9fc89aa2ae4ae237fa2cb5f4515668b546fe955e
done_when: "satisfied by this filing. Restaufwand: Master merges this worktree's one commit
  (9fc89aa) into profrod-site main (not done by this stream, per the spawn message's explicit
  instruction not to push or merge); the Tier-1 re-verification persona-review pass across all
  29 Tier-1 lessons (blocked on every sibling Tier-1 stream's edits landing first, unchanged
  restaufwand from SOW-6) still has not run and is not run by this SOW."
restaufwand: "The merge of this stream's worktree branch (worktree-agent-a5f58e9f591c9460e,
  commit 9fc89aa) into profrod-site main — explicitly not done by this stream per its own spawn
  instruction ('do not push or merge yourself'). The Tier-1 re-verification persona-review pass
  (SOW-6 section 3) on all 29 Tier-1 lessons, still blocked on every Tier-1 lesson's rewrite
  landing first — this SOW ships exactly one of those 29 (or one of the non-live 27). Tier 2's
  48 lessons and Tier 3's 62 lessons, unchanged, not authorized to start under this SOW. A
  concurrent-filing collision was observed and worked around, not resolved: at filing time this
  chain held two independent files both claiming n:8 (content-persona-review-SOW-8-live-course-
  signoff-filed-two-lessons-cleared-escalation-closed.md, status SHIPPED, and
  content-persona-review-SOW-8-tier-1-hook-fix-3-langgraph-lessons-shipped.md, status DONE,
  later apparently renamed on disk to SOW-10), plus a SOW-9 whose own frontmatter still read
  n:8. This stream did not attempt to renumber or resolve any sibling's filing — it read the
  true max n from disk directly (10) at its own filing moment and filed at n:11, consistent with
  this corpus's own RULING-046 precedent for a landing-order collision (rename/renumber at
  discovery, do not fight over the integer). Master or a future recon SOW still needs to
  reconcile the full chain's numbering and confirm no claim was lost across the collision."
ledger:
  - claim: lesson-diagnosed-against-both-named-gates-before-editing
    state: SHIPPED
    commit: "n/a — diagnosis, not an edit"
    check: "Read the full lesson (content/courses/nvidia-nim-in-production/lessons/
      03-embeddings-and-reranking-for-retrieval.md) and the skeptical-skimmer persona profile
      (.claude/skills/persona-review/personas/skeptical-skimmer.md) before editing. Measured by
      direct word-count (python3, this session): the original opening ran a prerequisite callout
      (~50 words) followed by abstract taxonomic scene-setting ('Three model choices go into
      that pipeline... which should you assume you'll need to swap out soonest?') with the
      concrete payoff (the lesson's own proven reranker-deprecation finding) not landing until
      ~900+ words in, well past the TIME-TO-HOOK gate's ~150-word window — confirmed FAIL.
      'NIM' appeared twice in the first 150 words (in the callout and in 'NIM's reranking
      layer') with zero inline definition anywhere in the lesson or in lesson 00's own NIM usage
      — confirmed JARGON-ON-FIRST-USE FAIL. Both cohort-buyer and org-embedded-practitioner were
      confirmed already passing on this lesson per SOW-5's own Category-A classification,
      re-checked against SOW-5 section 4's list (nvidia-nim-in-production (1):
      03-embeddings-and-reranking-for-retrieval.md), not re-derived independently this session."
    gate: "direct python3 word-count of the lesson body this session; direct grep for 'NIM' across
      the lesson and lesson 00 confirming zero inline definition anywhere in the course; SOW-5
      section 4's Category-A list, read this session, not re-run"
  - claim: targeted-edit-applied-hook-moved-jargon-defined-nothing-else-touched
    state: SHIPPED
    commit: "9fc89aa2ae4ae237fa2cb5f4515668b546fe955e (worktree
      agent-a5f58e9f591c9460e, work_repo profrod-site)"
    check: |
      BEFORE (opening, verbatim): "# Embeddings and Reranking for Retrieval\n\n:::callout{...
      Before you start}\n**Prerequisite:** Lesson 02's client pattern...\n:::\n\n## The question
      this lesson answers\n\nYour retrieval pipeline embeds a query, searches a vector store, and
      reranks the top results before handing them to a model. Three model choices go into that
      pipeline... Which of those three should you assume you'll need to swap out soonest?\n\nThe
      answer, checked directly against NVIDIA's own catalog this session, is the reranker. Not as
      a guess. NIM's reranking layer has a documented replace-and-retire cadence..."

      AFTER (opening, verbatim): "# Embeddings and Reranking for Retrieval\n\nIf you hardcoded a
      NIM (NVIDIA Inference Microservices, NVIDIA's hosted model API) reranker model ID (the
      model that re-scores your search results for relevance) into a retrieval pipeline and
      haven't looked at it since, there's a real chance it's already gone. This lesson's own
      first code sample already lived through it: the reranker it originally taught,
      `llama-3.2-nv-rerankqa-1b-v2`, was flagged for a scheduled deprecation, and checked directly
      against NVIDIA's own catalog, that deprecation date has now passed. The model is retired
      and renamed. That's not a hypothetical risk this lesson is warning you about. It's a thing
      that already happened to this exact lesson.\n\nYour retrieval pipeline embeds a query...
      [same taxonomic paragraph, now second, not first] ... Which of those three should you
      assume you'll need to swap out soonest? The reranker, and not as a guess: NIM's reranking
      layer has a documented replace-and-retire cadence..."

      The concrete hook (the lesson's own already-proven reranker-deprecation finding) now lands
      in the first sentence (within the first ~15 words), well inside the ~150-word gate. 'NIM'
      and 'reranker' are both defined inline at their very first use. The prerequisite callout
      was moved to AFTER the hook, not deleted. The intermediate heading '## The question this
      lesson answers' was removed (its content merged into flowing prose) since the fix pattern
      calls for moving the hook ahead of ALL prerequisite/framing material, not just the callout.
      Every vendor-attribution/hedge sentence elsewhere in the lesson (the frontmatter brief
      block, the deprecation table, the warn callout, the checkpoint, the closing section) is
      byte-for-byte unchanged, confirmed by `git diff` scoped to this one file showing only the
      opening section touched (15 insertions, 11 deletions, all within the first ~25 lines of
      the body)."
    gate: "git diff --stat and git diff (this session) scoped to the one file, confirming only
      the opening section changed; adversarial-review sub-agent's independent read (below) as a
      second check on the same diff"
  - claim: adversarial-self-review-run-vendor-honesty-confirmed-not-softened
    state: SHIPPED
    commit: "n/a — a review pass, not an edit"
    check: "A fresh, isolated sub-agent (Agent tool, general-purpose) was given the full file and
      the exact diff and asked adversarially to find any vendor-honesty softening, factual
      drift, structural breakage, or unmet persona-gate goal — not to confirm the edit was fine.
      Findings: (1) vendor-honesty check CLEAN — the new opening's deprecation claim
      ('was flagged for a scheduled deprecation... checked directly against NVIDIA's own
      catalog, that deprecation date has now passed... retired and renamed') was checked against
      the lesson's own later, more detailed claim in the table/finding section and matches with
      no drift in certainty, scope, or attribution; the NIM expansion was checked as an accurate,
      defensible acronym expansion, not invented; the hook was checked against the frontmatter's
      own 'FLAGGED. No first-party receipt exists' line and does not claim an operational
      receipt beyond what that line already permits. (2) factual consistency CLEAN — the cited
      model name and status in the new opening matches the table exactly. (3) structural check
      CLEAN — no dangling reference to the removed heading found anywhere else in the file,
      heading hierarchy intact. (4) ONE real gap found: 'reranker' itself was used undefined in
      the opening two paragraphs, past the point 'NIM' was fixed — flagged back and fixed in a
      follow-up edit (see next claim) before this SOW was filed, not left as a known gap."
    gate: "sub-agent's full findings text, produced this session, read directly by this stream
      before proceeding; the one gap it found was fixed, not merely noted, before filing"
  - claim: reranker-jargon-gap-fixed-and-em-dash-rate-cleaned-honestly
    state: SHIPPED
    commit: "9fc89aa2ae4ae237fa2cb5f4515668b546fe955e"
    check: "Added an inline gloss for 'reranker' at its first use ('reranker model ID (the model
      that re-scores your search results for relevance)') per the adversarial review's finding.
      Separately, content-lint flagged the new opening's em-dash rate (3.89/1000 words, 5 total)
      as exceeding the hard max of 1/1000 (ai-writing/em-dash-rate, estGain 6) — this was fixed
      by converting 3 of the em dashes this stream's own edit had introduced into parentheses or
      period breaks, changing punctuation only, zero change to any claim, hedge, or attribution.
      This is NOT the 'edit content to game a metric' pattern content-lint-loop bans — no block
      was added, no takeaway padded, no fact altered; it is a mechanical punctuation cleanup of
      this stream's own newly-introduced prose, run once and not iterated further once the
      finding cleared."
    gate: "content-lint --json run before and after this specific fix, this session, showing the
      em-dash finding present then absent with score otherwise stable (92 before and after this
      specific sub-fix; the earlier 94->92 dip from the hook-move itself, described in the lint
      claim below, is separate and not gamed back)"
  - claim: content-lint-loop-run-to-89-floor-render-check-passed
    state: SHIPPED
    commit: "9fc89aa2ae4ae237fa2cb5f4515668b546fe955e"
    check: "content-lint --json this session: BEFORE this stream's edit, score 94/100 (floor 55
      for courseLessons/full pack per the live tool's own config, not the operator's 89 target;
      ok:true, zero findings, zero nextActions). AFTER this stream's edit and the em-dash
      cleanup: score 92/100 (ok:true, zero findings, one remaining nextAction: low
      type-token-ratio, estGain 3, dimension craft). 92 clears the operator's own 89 floor named
      in the spawn message. The 94->92 dip is attributed to (a) the structure dimension dropping
      95->87 from removing the intermediate '## The question this lesson answers' heading, an
      expected and intended consequence of the fix pattern itself, not a defect, and (b) craft
      moving with the new prose's own em-dash/TTR profile before and after the em-dash cleanup.
      The remaining low-TTR nextAction (craft, +3 estGain) was left unfixed deliberately: fixing
      it would mean synonym-swapping words purely to move a lexical-diversity metric, which is
      exactly the metric-gaming content-lint-loop's own directive bans; 92 already clears the
      89 floor without it. make render-check ROUTE=/courses/nvidia-nim-in-production/lesson/
      03-embeddings-and-reranking-for-retrieval, run this session: render-check OK, HTTP 200,
      title and chrome markers (<main id=\"main-content\">, data-chrome-nav or
      data-site-nav=\"page\") confirmed present. One transient FAIL (timeout) was observed first,
      traced to a sibling worktree's dev server churning on the shared port 8080 (lsof showed a
      stale/exited PID at the moment of the first attempt); the immediately following plain
      retry (no DEV_PORT override — the tool's DEV_PORT env var does not actually change the
      hardcoded 'astro dev --port 8080' in package.json's own dev script, a real but out-of-scope
      infra gap named here, not fixed by this SOW) started its own dev server cleanly and
      passed. Not a content defect."
    gate: "node scripts/content-lint/index.mjs <file> --json, run twice (before/after) this
      session, both outputs read directly; make render-check ROUTE=... run this session, final
      run's own stdout showing 'render-check OK ... HTTP 200, real render confirmed'"
  - claim: worktree-rebased-onto-current-local-main-before-filing-no-conflict
    state: SHIPPED
    commit: "n/a — a git operation, no content changed by the rebase itself"
    check: "Mid-session, the coordinating agent flagged that this worktree's branch
      (worktree-agent-a5f58e9f591c9460e) was cut at 6a4a382 while local main had moved 5 commits
      ahead to f287436 (Nebius Token Factory course additions, RULING-211 relationship-disclosure
      infrastructure, and the persona-review skill's own initial commit), all local-only (not on
      origin/main). Checked directly: `git log --oneline 6a4a382..main -- content/courses/
      nvidia-nim-in-production/` returned zero commits — none of the 5 new commits touched this
      course. Stashed the in-progress edit, ran `git rebase main` (clean, zero conflicts, since
      no files overlapped), popped the stash, confirmed the diff was byte-identical before and
      after the rebase via `git diff`, then continued editing on top of f287436. Worktree HEAD
      after this stream's commit is 9fc89aa, one commit ahead of f287436."
    gate: "git log --oneline 6a4a382..main -- content/courses/nvidia-nim-in-production/ (empty
      output, this session); git diff output compared before stash and after stash pop, this
      session, byte-identical; git log -1 --oneline after rebase and after commit, both read
      this session"
---

# CONTENT-PERSONA-REVIEW SOW-11 — Tier-1 hook fix shipped: nvidia-nim-in-production lesson 03 (embeddings and reranking), targeted edit, adversarial review, lint 92/89, render-check OK

**Created:** 2026-08-21 · **Status:** `DONE` · **Execution model: AGENT** (per this stream's own
spawn instructions; `RULING-206` recorded elsewhere in this chain as absent from this corpus's
binding-ruling set per `RULING-038` — cited as inherited context, not re-derived, not treated as
authority by this filing).

## 0 — WHAT THIS SOW RECORDS

One Tier-1 (`SOW-5` Category A) lesson's hook/jargon fix, shipped in an isolated worktree, per
`SOW-6`'s operator-approved fix pattern and sequencing decision. This is real content-shipping
work through the full existing pipeline (draft, adversarial self-review, `content-lint-loop`,
`render-check`) — not a decision record. `SOW-6`'s gate model (starting Tier-1 work is
authorized; shipping still requires the full pipeline) is satisfied end-to-end by this filing.

## 1 — THE LESSON AND WHY IT WAS TIER-1

`content/courses/nvidia-nim-in-production/lessons/03-embeddings-and-reranking-for-retrieval.md`
is `SOW-5` section 4's sole `nvidia-nim-in-production` Category-A entry: `skeptical-skimmer`
FAILs on TIME-TO-HOOK and JARGON-ON-FIRST-USE, `cohort-buyer` and `org-embedded-practitioner`
already PASS. Not in the `zeo-itam-autumn-2026` live-course hold — authorized to start under
`SOW-6` without separate sign-off.

## 2 — THE DIAGNOSIS (BOTH GATES CONFIRMED FAIL BY DIRECT MEASUREMENT)

**TIME-TO-HOOK:** the original opening ran a prerequisite callout, then an abstract taxonomic
question ("which of three model choices should you swap out soonest?"), with the actual concrete
payoff — the lesson's own proven reranker-deprecation finding — not landing until roughly 900
words in. Confirmed FAIL, measured by direct word count this session.

**JARGON-ON-FIRST-USE:** "NIM" appears twice in the original first 150 words with zero inline
definition anywhere in this lesson OR in the course's own lesson 00. Confirmed FAIL.

## 3 — THE FIX (TARGETED, NOT A REWRITE)

Moved the lesson's own concrete hook — "this lesson's original reranker recommendation has
already been retired and renamed once" — from deep in the body to the first sentence. Defined
`NIM` and `reranker` inline at first use. Left the prerequisite callout in place, just after the
hook instead of before it. Removed one intermediate heading ("## The question this lesson
answers") whose content is now flowing prose inside the hook. **Nothing else in the file
changed** — confirmed by `git diff --stat`: 15 insertions, 11 deletions, all inside the opening
~25 lines.

## 4 — ADVERSARIAL SELF-REVIEW (VENDOR-HONESTY EXPLICITLY CHECKED)

A fresh, isolated sub-agent reviewed the full file and the exact diff, tasked to find a problem,
not confirm the edit was fine. **Vendor-honesty: clean** — the new opening's deprecation claim
matches the lesson's own later, more detailed claim (same date, same models, same "retired and
renamed" outcome, same NVIDIA-catalog attribution) with no drift toward more certainty or wider
scope. The NIM acronym expansion is accurate. The hook does not imply a first-party receipt the
frontmatter's own `receipts` field says doesn't exist. **One real gap found and fixed before
filing:** "reranker" itself was left undefined in the new opening — fixed with an inline gloss.

## 5 — LINT AND RENDER-CHECK

`content-lint`: 94 (before) → 92 (after), floor 55 per the tool's own config, operator's named
target 89 — cleared. Zero findings both times. The dip is the structure dimension losing the
removed heading (expected, intended) and craft settling after an em-dash-rate cleanup (mechanical
punctuation only, not a content change). `render-check`: OK, HTTP 200, real render confirmed,
after one transient timeout traced to a sibling worktree's dev server on the shared port 8080 —
not a content defect, named in `restaufwand` as a real but out-of-scope infra gap (`DEV_PORT`
doesn't actually reach `astro dev`'s hardcoded `--port 8080` in `package.json`).

## 6 — WORKTREE STATE

Rebased onto local `main` (`f287436`, 5 commits ahead of this worktree's original cut point,
none touching this course) mid-session after the coordinating agent flagged staleness risk.
Clean rebase, zero conflicts, diff verified byte-identical before/after. Worktree HEAD after this
stream's own commit: `9fc89aa`, branch `worktree-agent-a5f58e9f591c9460e`, in
`work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a5f58e9f591c9460e`.
**Not pushed, not merged** — per this stream's own spawn instruction, routed to Master for
review/merge.

## 7 — CONCURRENT-FILING COLLISION, NAMED NOT RESOLVED

At filing time this chain held a numbering collision: two independently-filed files both
originally claimed `n:8` (one on live-course signoff, one on a sibling stream's langgraph
Tier-1 batch — the latter now on disk renamed to `SOW-10` but its own frontmatter still reads
`n:8`), plus a `SOW-9` whose frontmatter also still reads `n:8`. This stream did not attempt to
renumber any sibling's file. It read the true max `n` directly off disk (10) at its own filing
moment and filed here at `n:11`, consistent with this corpus's own `RULING-046` precedent for a
landing-order collision. **A future recon SOW still needs to fully reconcile this chain's
numbering** — named in `restaufwand`, not fixed here.

## CHANNEL AUDIT

This SOW's own filing is the durable record of one Tier-1 lesson's shipped fix, the adversarial
review that ran against it, and the lint/render-check evidence — without this filing, all of it
exists only in this session's own transcript, unreachable by `sow-lint --inbox` and lost when
this session's context expires, per this corpus's own channel-audit discipline (`RULING-014`).

**Blocks this rev:** none — all six ledger claims above are `SHIPPED`. **Restaufwand:** the merge
of this worktree's commit into `profrod-site` main (Master's act, not this stream's); the Tier-1
re-verification persona-review pass across all 29 Tier-1 lessons, still blocked on every sibling
Tier-1 lesson's own edit landing first; the chain's own numbering-collision reconciliation.

— content-persona-review stream, profrod-site, worktree `agent-a5f58e9f591c9460e`, 2026-08-21,
AGENT execution model.
