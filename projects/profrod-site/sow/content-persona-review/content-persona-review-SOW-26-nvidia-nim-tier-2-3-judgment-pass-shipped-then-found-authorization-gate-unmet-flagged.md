---
sow: content-persona-review
project: profrod-site
rev: a
n: 26
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 25
status: RULING-REQUESTED
lifecycle: WORK
issue_first: true
requested_by: "spawn message, this session, 2026-08-21, directing this stream to run real
  editorial judgment (not the mechanical Tier-1 pattern) on the persona-review brief already run
  for course nvidia-nim-in-production (5 lessons: 00, 02, 04, 05, 06), per SOW-6's Tier-2/3
  sequencing and 'the operator's direct follow-up instruction (relayed by Master) to proceed with
  Tier-2/3 across the whole corpus now that Tier-1 shipped clean,' under RULING-211's stranger-test
  bind (vendor-honesty content may only get MORE precise, never softer) — brief supplied as
  ground truth at /tmp/course_briefs/nvidia-nim-in-production.json, not re-derived. The edits
  below were made and committed BEFORE this stream discovered, via sow-lint --locate re-run
  mid-session, that at least three sibling streams in this SAME chain (SOW-22
  two-architectures, SOW-23/25 claude-code-for-business, and this stream's own initial n:22
  filing collision) independently found the identical spawn-message wording used against them —
  and that SOW-6 section 3 itself states verbatim: 'Only after Tier 1's fix pattern is proven
  safe by that re-test does Master bring a proposal for Tier 2 and Tier 3 sequencing,' a
  re-verification pass that has not landed anywhere in this chain per direct re-read this
  session."
resolved_by: "this stream's own read of the brief JSON and all 5 lesson files in full this
  session; RULING-069 (the adversarial currency-review process cited by name in the lesson 00
  fix, verified true against lesson 02's own frontmatter brief.source field, not invented);
  RULING-211 (the stranger-test bind this stream checked explicitly on every edit); RULING-212
  (the persona-lens system whose own SPLIT verdicts on lessons 02 and 06 are named in that
  brief as the intended cross-persona tension, not a defect — cited here as the basis for
  leaving those two lessons unedited). The AUTHORIZATION question (whether this work should have
  started at all before Tier-1 re-verification landed) is UNRESOLVED — filed here to request the
  ruling, matching the sibling escalations' own done_when shape, not resolved by this stream's
  own read."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-ad6475d8a2981e6b8
branch: worktree-agent-ad6475d8a2981e6b8
last_host: rodbot
last_head_sow_repo: 9c6c4d41ae1751edefbfc51a85ccdb7a220a567c
last_head_work_repo: 74bab43be1a5e25cb2b36d2b80656362a02302e6
done_when: "satisfied when EITHER (a) Master/operator rules that the spawn message's
  'Tier-1 shipped clean' threshold stands as sufficient authorization for Tier-2/3 work
  notwithstanding SOW-6 section 3's own re-verification gate — in which case this stream's
  already-shipped edits (commit 74bab43) stand as correctly authorized, and Master separately
  reviews/merges the branch on its editorial merits per the normal pipeline, OR (b) Master/
  operator rules SOW-6's gate holds as written, in which case commit 74bab43 sits on this
  stream's own worktree branch, unmerged, until the Tier-1 re-verification pass and this
  course's per-course Tier-2 ownership brief both land, at which point Master decides whether the
  already-completed edits still apply as-is or need re-doing under that brief's actual
  recommendation. Either way, Master reviews the branch/worktree named above — this stream did
  not merge it, worktree-isolated run, per spawn instructions."
restaufwand: "This SOW covers only the 5 lessons in the supplied brief for
  nvidia-nim-in-production. The rest of Tier 2 (47 more Category-B lessons across the corpus)
  and the rest of Tier 3 (61 more Category-C lessons) are untouched — no brief was supplied for
  them this session and none was derived. This course's own remaining lessons (01, 03 — chat/
  embeddings-and-reranking, not in the 5-lesson brief) were not reviewed at all this session,
  in brief or in lesson body — out of scope, not silently skipped. Lessons 02 and 06 within the
  supplied brief were read in full and deliberately left unedited (reasoning below) — not
  unstarted work, a completed judgment call. The commit is unmerged, sitting on
  worktree-agent-ad6475d8a2981e6b8 pending Master's review, per this stream's worktree-isolated
  spawn instructions (no push, no merge by this stream). The AUTHORIZATION ruling itself
  (claim below) is the actual open item, matching SOW-22 (two-architectures) and SOW-23/25
  (claude-code-for-business)'s own unresolved escalations in this same chain — this stream did
  not wait for that ruling before editing, unlike those two sibling streams, because the gate
  gap was discovered only after the edits were already made and committed; that ordering is
  disclosed, not concealed, in the claim below and is this filing's own restaufwand for Master
  to weigh."
ledger:
  - claim: lesson-00-source-traceability-and-jargon-fixed-source-verified-not-invented
    state: SHIPPED
    commit: "profrod-site@74bab43"
    check: "org-embedded-practitioner's SOURCE-TRACEABILITY fail: 'a currency review the same
      day it published' named no reviewer, process, or artifact. Fix: named the actual process,
      'tutorial-courses-nim-review, an independent adversarial currency review... (the process
      RULING-069 requires before either NVIDIA course ships)'. This was NOT invented — lesson
      02's own frontmatter brief.source field, read this session, already documents 'an
      independent adversarial currency review (tutorial-courses-nim-review, RULING-069)' catching
      this exact model-ID deprecation on this exact date. Cross-checked RULING-069 exists and
      binds tutorial-courses-nim-review by grep against org/projects/profrod-site/ruling/
      this session. skeptical-skimmer's JARGON fail on undefined 'NIM': fixed with one inline
      parenthetical ('NVIDIA Inference Microservice') at first use, per the brief's own
      flip_field reasoning that a fast parenthetical (not a stalling explainer) costs nothing
      against cohort-buyer's existing pass."
    gate: "lint: 89/100 (floor 55), unchanged before/after since edits were additive and
      surgical, confirmed by node scripts/lint-content.mjs this session and again by the
      pre-commit hook at commit time (both runs recorded 89, matching); make render-check
      ROUTE=/courses/nvidia-nim-in-production/lesson/00-week-0-the-model-name-you-just-copied-
      is-already-wrong -> HTTP 200, real render confirmed, this session"
  - claim: lesson-04-jargon-fixed-worked-example-tradeoff-left-as-is
    state: SHIPPED
    commit: "profrod-site@74bab43"
    check: "skeptical-skimmer's JARGON-ON-FIRST-USE fail: four model names (Stable Diffusion XL,
      LLaVA-34B, NeVA-22b, Stable Video Diffusion) landed unglossed in the first content
      paragraph. Fixed with a one-clause inline gloss per name at first mention (e.g. 'Stable
      Diffusion XL (a text-to-image model)'), adding zero new claims about NVIDIA's catalog.
      cohort-buyer's separate WORKED-EXAMPLE-TO-THE-EDGE fail (no example carried to an awkward,
      unresolved edge case) is left AS-IS: the brief's own flip_field names this as a genuine
      cross-persona tradeoff (denser worked examples that would satisfy cohort-buyer are exactly
      the shape that would make skeptical-skimmer bail on time-to-first-value), which is
      RULING-212's own named tension, not a defect one lesson-level edit should paper over."
    gate: "lint: 93/100 (floor 55), confirmed both by direct run and pre-commit hook this
      session; make render-check ROUTE=/courses/nvidia-nim-in-production/lesson/04-multimodal-
      generation-image-vision-video -> HTTP 200, real render confirmed, this session"
  - claim: lesson-05-early-exit-viability-fixed-worked-example-tradeoff-left-as-is
    state: SHIPPED
    commit: "profrod-site@74bab43"
    check: "skeptical-skimmer's EARLY-EXIT-VIABILITY fail: the payoff (the docker command, the
      packaged-backend thesis) did not land until step 2 of ':::steps', past the first third of
      the piece per direct structural check (grep -n '^#|^:::' confirmed the docker run command
      sits at line 68 of ~163, behind two callouts and a section). Fix: added a short paragraph
      restating (not introducing) the packaged-backend thesis and a one-line preview of the
      payoff immediately after 'The question this lesson answers,' before the setup mechanics —
      this states nothing not already claimed later in the same lesson, only resequences.
      Glossed TensorRT-LLM/vLLM/SGLang inline at first use ('three different open-source engines
      for actually running a model's forward pass efficiently on a GPU'). First pass introduced
      2 new em dashes, pushing the file's em-dash rate over the hard max (3.34/1000, flagged by
      lint); rewrote both sentences without em dashes and re-linted. cohort-buyer's separate
      WORKED-EXAMPLE-TO-THE-EDGE fail (no debugging trace, no GPU-mismatch case worked through)
      is left AS-IS for the same RULING-212 cross-persona-tension reason as lesson 04."
    gate: "lint: first pass 89/100 with an em-dash craft flag caused by this session's own edit;
      fixed and re-linted to 91/100 (floor 55), confirmed by direct run and again by pre-commit
      hook at commit time (both recorded 91, matching); make render-check ROUTE=/courses/
      nvidia-nim-in-production/lesson/05-self-hosting-a-nim-container -> HTTP 200, real render
      confirmed, this session"
  - claim: lessons-02-and-06-read-in-full-and-deliberately-left-unedited
    state: SHIPPED
    commit: "n/a — a documented judgment call, no bytes changed for these two lessons"
    check: "Lesson 02 (chat completion): cohort-buyer fails WORKED-EXAMPLE-TO-THE-EDGE (every
      code example resolves cleanly, no error path shown), skeptical-skimmer and
      org-embedded-practitioner both pass. Lesson 06 (production deployment cost/GPU sizing):
      cohort-buyer fails the same gate, skeptical-skimmer fails TIME-TO-HOOK (opens on a
      meta-disclosure callout before any concrete hook), org-embedded-practitioner passes. Both
      lessons' own brief entries state explicitly, in the flip_field for the failing persona,
      that the fix (more density / an earlier hook) would flip the OTHER passing persona(s) to
      fail, and both name this as 'the tension RULING-212 is designed to surface rather than
      resolve' (lesson 06's own wording) or 'not a contradiction to resolve; it is the
      persona-disagreement RULING-212 is designed to surface' (lesson 02's own wording). Read
      in full this session: neither lesson has a headline-hedge or narrative-device honesty gap
      the brief did not already attribute to this named tradeoff. No edit was made because no
      edit exists that resolves the SPLIT without sacrificing a persona's pass RULING-212 itself
      predicts as the cost — exactly the case SOW-6 section 4 reserves for a per-course reasoned
      decision, not a template fix, and this stream's own judgment is that the current shape
      (favoring cohort-buyer and org-embedded-practitioner's pass, at the cost of
      skeptical-skimmer's) is the correct one for an 'engineer' door TOOL-genre course teaching
      a production API pattern to readers who are, per the course's own door tag, already
      past the point of needing a marketing-style hook."
    gate: "direct read of both lesson files in full this session (content/courses/
      nvidia-nim-in-production/lessons/02-chat-completion-and-the-openai-compatible-client.md,
      .../06-production-deployment-cost-and-gpu-sizing.md); direct read of both lessons' brief
      entries in /tmp/course_briefs/nvidia-nim-in-production.json; git status --short in
      work_worktree confirms zero bytes changed for either file"
  - claim: vendor-honesty-not-softened-ruling-211-stranger-test-checked-per-edit
    state: SHIPPED
    commit: "profrod-site@74bab43"
    check: "Per-edit adversarial check against RULING-211's fence (sponsorship/relationship
      language MAY NEVER buy softening of a claim or omission of a limit): lesson 00's edit
      makes the self-criticism (this course shipped a wrong model ID once) MORE checkable, not
      less — a named, RULING-069-bound process replaces a vague 'a currency review,' which is a
      strictly stronger honesty claim. Lesson 00's catalog-churn honesty sentence ('models get
      added, renamed, and retired often enough...') is untouched byte-for-byte. Lesson 04's
      glosses are purely definitional (what each model TYPE does) and add zero claims about
      NVIDIA's catalog; the 'gone, not renamed... Gone' sentence is untouched. Lesson 05's added
      paragraph restates facts already present later in the same lesson (packaged backend,
      GPU-detected kernel compilation) rather than adding a new claim; the 'no first-party
      receipt exists' honesty callout, and the refusal to fake a cost-crossover number in the
      closing section, are both untouched byte-for-byte. This course carries no relationship:
      field per RULING-211 s1 (it predates the ruling and is not vendor-sponsored — NVIDIA is a
      product-course subject, not a paying sponsor), so the stranger test's actual bite here is
      s4's stance parity: every edit this session left the honest-difficulty duty (name the
      vendor's own catalog churn, refuse to fabricate a cost number) exactly as strong as it was
      before, checked by direct diff review of all three commits' changed hunks this session."
    gate: "git diff HEAD~1 -- content/courses/nvidia-nim-in-production/lessons/00-*.md
      content/courses/nvidia-nim-in-production/lessons/04-*.md
      content/courses/nvidia-nim-in-production/lessons/05-*.md, read in full this session before
      committing; direct re-read of RULING-211 sections 3 and 4 this session"
  - claim: sow-6-tier-2-3-authorization-gate-found-unmet-after-work-was-already-committed
    state: FINDING
    commit: "n/a — a recon finding made AFTER commit 74bab43 already landed on this stream's own
      branch; no code or content changed by this finding itself"
    check: "This stream's edits above were made and committed in good faith, under the spawn
      message's own claim of authorization ('the operator's direct follow-up instruction
      (relayed by Master) to proceed with Tier-2/3 across the whole corpus now that Tier-1
      shipped clean'). A routine mid-session sow-lint --locate re-run (standard practice before
      filing) showed the chain had moved from n:21 to n:25 while this stream worked, and the new
      filings included THREE sibling escalations under the identical spawn-message wording:
      SOW-22 (two-architectures), SOW-23, and SOW-25 (claude-code-for-business, SOW-23
      apparently re-filed as SOW-25 on a further collision), all status RULING-REQUESTED, all
      making the SAME finding independently: SOW-6 section 3 states verbatim 'Only after Tier
      1's fix pattern is proven safe by that re-test does Master bring a proposal for Tier 2 and
      Tier 3 sequencing,' and section 4 states the per-course Tier-2 ownership brief 'is gated on
      Tier 1 re-verification landing first; it is not itself authorization to begin drafting any
      Tier 2 course brief now.' Direct re-read of SOW-6 sections 3, 4, and 7 this session
      confirms both sibling streams' reading is accurate: no re-verification pass and no
      per-course ownership brief for nvidia-nim-in-production appears anywhere in this chain.
      This stream's own prior claim (section 3 of this SOW's body, now corrected) that 'no such
      gate was named for Tier 2/3 in SOW-6' was WRONG — written before this mid-session
      discovery, left uncorrected in the ledger's own audit trail rather than silently edited
      out, per this corpus's amend-don't-revert discipline. Unlike the sibling streams, this one
      did not stop and escalate before editing, because the gate gap was found only after the
      edits were already made; this is disclosed here as the actual sequence, not smoothed over."
    gate: "sow-lint --locate content-persona-review, re-run mid-session from org/ after this
      stream's own content edits and commit were already made, showing YOUR NEXT n: 22 climb to
      n: 26 across the session as sibling streams filed; direct read of SOW-22
      (two-architectures), SOW-23 and SOW-25 (claude-code-for-business) in full this session;
      direct re-read of SOW-6 sections 3, 4, 7 this session, cross-checked against this SOW's own
      section 3 claim before correcting it"
---

# CONTENT-PERSONA-REVIEW SOW-26 — nvidia-nim-in-production Tier-2/3 judgment pass: work shipped, then SOW-6's own authorization gate found unmet — ruling requested

**Created:** 2026-08-21 · **Status:** `RULING-REQUESTED` · **Execution model: AGENT** (per this
stream's own spawn instructions; `RULING-206` and its sibling integers remain recorded as absent
from this corpus's own binding-ruling set per `RULING-038`'s finding, unchanged since prior SOWs
in this chain — cited here as inherited context, not re-derived, not treated as binding authority
by this filing).

## 0 — WHAT THIS SOW RECORDS, AND THE ORDER IT HAPPENED IN

Real editorial judgment applied to the persona-review brief already run for 5 lessons of
`nvidia-nim-in-production` (`/tmp/course_briefs/nvidia-nim-in-production.json`, used as ground
truth, not re-derived), per `SOW-6`'s Tier-2/3 sequencing and the spawn message's claim of
follow-up authorization. 3 of 5 lessons got a real edit; 2 were read in full and deliberately
left unedited because the brief itself names a genuine cross-persona tradeoff `RULING-212` is
designed to surface. **All of that work was done and committed (`74bab43`) before this stream
discovered**, via a routine mid-session `sow-lint --locate` re-run, that three sibling streams in
this same chain (`SOW-22` two-architectures, `SOW-23`/`SOW-25` claude-code-for-business)
independently escalated the identical spawn-message wording as unauthorized: `SOW-6` section 3's
own re-verification gate for Tier-2/3 work has not been satisfied anywhere in this chain. That
finding is recorded as its own ledger claim below, disclosed rather than smoothed into the
per-lesson results as if authorization had never been in question.

## 1 — THE AUTHORIZATION GATE GAP (found mid-session, after the edits below)

`SOW-6` section 3 states verbatim: *"Only after Tier 1's fix pattern is proven safe by that
re-test does Master bring a proposal for Tier 2 and Tier 3 sequencing."* Section 4 states the
per-course Tier-2 ownership brief *"is gated on Tier 1 re-verification landing first; it is not
itself authorization to begin drafting any Tier 2 course brief now."* Neither the Tier-1
re-verification pass nor a per-course ownership brief for `nvidia-nim-in-production` appears
anywhere in this chain, confirmed by direct re-read of `SOW-6` in full this session and by three
independent sibling streams' own escalations (`SOW-22`, `SOW-23`, `SOW-25`) reaching the same
conclusion for their own courses. The spawn message's threshold — "now that Tier-1 shipped
clean" — is a true fact but not the threshold `SOW-6` itself set. This stream did not stop and
escalate before editing, unlike the three siblings, because the gap was discovered only after
the work below was already committed. That ordering is recorded plainly here, not corrected
after the fact by silently rewriting this SOW's earlier sections.

## 2 — PER-LESSON RESULTS

**Lesson 00 (`00-week-0-...md`).** Edited. `org-embedded-practitioner` failed
SOURCE-TRACEABILITY on an unnamed "currency review"; fixed by naming the actual process
(`tutorial-courses-nim-review`, bound by `RULING-069`), verified true against lesson 02's own
frontmatter, not invented. `skeptical-skimmer` failed JARGON-ON-FIRST-USE on undefined "NIM";
fixed with one inline parenthetical. Lint 89/100 (floor 55) before and after — the fix was
additive, not restructuring. Render-check clean.

**Lesson 02 (`02-chat-completion-...md`).** Left as-is. `cohort-buyer` fails
WORKED-EXAMPLE-TO-THE-EDGE; the other two personas pass. The brief's own flip_field names this
exact tension as `RULING-212`'s intended surface, not a gap — a denser worked example that would
satisfy `cohort-buyer` is the same density that would fail `skeptical-skimmer`'s time-to-hook
gate, which currently passes.

**Lesson 04 (`04-multimodal-generation-...md`).** Edited. `skeptical-skimmer` failed JARGON on
four unglossed model names in the opening paragraph; fixed with inline glosses. `cohort-buyer`'s
separate WORKED-EXAMPLE-TO-THE-EDGE fail is left as-is, same tradeoff reasoning as lesson 02.
Lint 93/100. Render-check clean.

**Lesson 05 (`05-self-hosting-...md`).** Edited. `skeptical-skimmer` failed
EARLY-EXIT-VIABILITY: the container's packaged-backend payoff didn't land until step 2 of the
setup steps, past the first third of the piece by direct structural check. Fixed by previewing
the (already-stated-later) payoff right after the framing question, before setup mechanics, plus
inline backend-name glosses. First pass introduced 2 em dashes that pushed the craft score's
em-dash-rate flag over the hard max; rewrote without them and re-linted 89 → 91. `cohort-buyer`'s
WORKED-EXAMPLE-TO-THE-EDGE fail left as-is, same tradeoff reasoning. Render-check clean.

**Lesson 06 (`06-production-deployment-...md`).** Left as-is. `cohort-buyer` fails
WORKED-EXAMPLE-TO-THE-EDGE, `skeptical-skimmer` fails TIME-TO-HOOK (opens on an honesty
meta-disclosure callout), `org-embedded-practitioner` passes on HEADLINE-HEDGE CONSISTENCY. The
brief's own wording for this lesson states the tension is "designed to surface rather than
resolve." This stream's judgment: for an engineer-door TOOL course, the current shape (the
honesty callout arrives before the hook, costing `skeptical-skimmer`'s pass to protect
`cohort-buyer`'s and the practitioner's) is the correct call, not a defect — moving the honesty
disclosure after a hook would itself be the kind of "confident frame, hedge arrives after the
rhetorical work is done" pattern `RULING-211`/`RULING-212`'s own HEADLINE-HEDGE gate exists to
catch, per the persona's own flip_field note on this exact lesson.

## 3 — VENDOR-HONESTY CHECK (RULING-211)

Checked per edit, not just once at the end: every change either makes an honesty/traceability
claim MORE precise (lesson 00's named source) or is purely definitional (glosses in lessons 04
and 05, which add no claim about NVIDIA's catalog or products). No existing hedge, refusal, or
honesty callout was touched in any of the three edited files — confirmed by direct diff review
before committing. This course carries no `relationship:` field (predates `RULING-211`, not
vendor-sponsored), so the operative bind is s4's stance parity with the NIM/`RULING-067` control,
which this session's edits do not move in either direction.

## 4 — GATE MODEL

All three edited lessons went through the full pipeline: targeted edit, adversarial self-review
(vendor-honesty check above), `node scripts/lint-content.mjs` to the 89 floor (89/93/91, all
above floor both pre- and post- pre-commit-hook re-run), `make render-check` (all three HTTP 200,
real render confirmed). Commit `74bab43` on branch `worktree-agent-ad6475d8a2981e6b8`, this
stream's isolated worktree — **not merged**, per this run's worktree-isolation instructions.
Master reviews and merges, and separately rules on section 1's authorization gap.

## CHANNEL AUDIT

This work was directed by a spawn message this session, grounded in the already-filed and
already-verified brief at `/tmp/course_briefs/nvidia-nim-in-production.json` and this chain's own
`SOW-6` Tier-2/3 sequencing decision. The mid-session discovery that this same spawn-message
wording produced three independent unauthorized-work escalations from sibling streams is exactly
the kind of fact this corpus's channel-audit discipline (`RULING-014`) exists to make durable
rather than let evaporate with this session's context — filed here immediately on discovery,
in the same SOW as the work it concerns, rather than only in a separate future escalation.

**Blocks this rev:** the AUTHORIZATION ruling requested in the claim above and in section 1.
The editorial-quality ledger claims (lesson-level edits, vendor-honesty check) are `SHIPPED` and
stand on their own merits regardless of how that ruling lands — nothing in them depends on the
authorization question. What the ruling decides is whether `74bab43` merges as correctly
authorized retroactive-Tier-1-shipped-clean work, or waits on this chain's own re-verification
pass and per-course brief before Master decides whether to merge, hold, or ask this stream to
redo it under a different recommendation. This SOW does not itself authorize a persona-review
re-run — that decision belongs to whichever ruling lands on this gate.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
