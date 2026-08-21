---
sow: content-persona-review
project: profrod-site
rev: a
n: 29
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 28
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
incarnation: a33db8c334f96d76b
requested_by: "spawn message, this session, 2026-08-21: 'content-persona-review, Tier-2/3 rewrite
  batch, course: zeo-itam-autumn-2026 ... authorized by
  org/projects/profrod-site/sow/content-persona-review/content-persona-review-SOW-6-operator-
  rewrite-strategy-decision-tier-1-2-3-tier-1-sequencing-approved.md and the operator's direct
  follow-up instruction (relayed by Master) to proceed with Tier-2/3 across the whole corpus,'
  directing this stream to run source-traceability/receipt-gate sourcing fixes and flag (not
  edit) any Tier-2 tradeoff, across the 16 lessons in
  /tmp/course_briefs/zeo-itam-autumn-2026.json, with explicit extra-caution instructions matching
  this course's own SOW-3 live-course conservatism"
resolved_by: "this stream's own read of the brief JSON and all 16 briefed lesson files in full
  this session, plus RULING-063 (course structure/live status) and SOW-3 (live-course rewrite
  hold, still binding) both read in full; content-persona-review-SOW-6, SOW-12, SOW-19 read in
  full, confirming the 2 lessons NOT in this dispatch's 16-lesson brief (02-first-contact.md,
  04-the-harness-at-work.md) already received their own narrow, filed, per-lesson sign-off for
  hook-resequencing only and shipped under a separate worktree (SOW-19) — correctly excluded from
  both the brief and this stream's edits, confirmed by disk. The AUTHORIZATION question for the
  Tier-2/3 work itself (whether it should have started at all before SOW-6 section 3's own Tier-1
  re-verification pass landed) is UNRESOLVED — filed here to request the ruling, matching eight
  sibling escalations already in this same chain (SOW-7, SOW-8, SOW-22 x2, SOW-24, SOW-25,
  SOW-26, SOW-27, SOW-28), not resolved by this stream's own read."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a33db8c334f96d76b
branch: worktree-agent-a33db8c334f96d76b
last_host: rodbot
last_head_sow_repo: 991ec61
last_head_work_repo: e76ada420282a6de0a51de051328b9d41a88bf09
done_when: "satisfied when EITHER (a) Master/operator rules that the spawn message's Tier-2/3
  corpus-wide follow-up instruction stands as sufficient authorization notwithstanding SOW-6
  section 3's own re-verification gate — in which case this stream's already-committed edits (11
  files, commit e76ada4, listed in section 1) are reviewed and merged on their editorial merits
  per the normal pipeline, OR (b) Master/operator rules SOW-6's gate holds as written, in which
  case commit e76ada4 sits on this worktree's own branch, unmerged and unpushed, until the Tier-1
  re-verification pass and a per-course Tier-2 ownership brief for zeo-itam-autumn-2026 both
  land, at which point Master decides whether the already-completed edits still apply as-is or
  need re-doing under that brief's actual recommendation. Either way, Master reviews the worktree
  named above — this stream committed to its own isolated branch but did not push or merge, per
  its own worktree-isolated spawn instructions."
restaufwand: "This SOW covers all 16 lessons in the supplied brief for zeo-itam-autumn-2026.
  11 of 16 lessons got a real, verified sourcing/precision fix (named or hedged unsourced claims,
  cross-referenced RCT citations, one jargon gloss). 5 of 16 were read in full and deliberately
  left unedited — the brief's own driving_gate/flip_field evidence for each names a Tier-2-shaped
  cross-persona sequencing tradeoff (deferred worked examples, hook resequencing, lab-result
  density) that would require touching the taught narrative itself, not a sourcing gap this
  stream's edit should paper over. All 16 render-checks could not be completed this session —
  port 8080 showed persistent single/multi-PID contention across the whole session (a live,
  unresponsive node process observed holding the LISTEN socket across every retry), consistent
  with concurrent sibling worktrees on this same host running their own dev servers on the same
  shared, non-worktree-scoped port — this chain's own inbox shows 8 sibling escalations filed in
  this same session across 7 other courses, confirming heavy concurrent activity. Lint for all 11
  edited files is confirmed clean (89-96/100, all at or above the 89 floor, re-confirmed by the
  pre-commit hook's own re-run at commit time) — the render-check gap is an honest gap, not
  silently waved through. The AUTHORIZATION ruling itself (claim below) is the actual open item,
  matching SOW-22 (two-architectures), SOW-24 (agentic-coding-with-cursor), SOW-25
  (claude-code-for-business), SOW-26 (nvidia-nim-in-production), SOW-27
  (transformation-tracker-with-claude-code), and SOW-28 (why-agents-fail)'s own unresolved
  escalations in this same chain. This stream's broader restaufwand (unaffected by this filing)
  is unchanged from the chain's prior state: corpus-wide Tier-2/Tier-3 beyond zeo-itam-autumn-2026
  minus whatever the 6 other concurrently-escalated batches have already covered, 13 articles/28
  notes never run through persona-review."
ledger:
  - claim: eleven-lessons-sourcing-precision-fixed-not-invented
    state: SHIPPED
    commit: "e76ada420282a6de0a51de051328b9d41a88bf09"
    check: "11 of 16 briefed lessons got exactly one to three targeted sentence-level edits each,
      19 line-level changes total (git diff --stat), confirmed by direct diff review this
      session: 00-why-this-course.md (Klarna/Project Vend claims hedged with real epistemic-status
      language, not a fabricated citation), 01-tokens-generative-models-and-what-a-model-costs.md
      (input/output pricing asymmetry hedged, caching-savings claim hedged as 'general shape not a
      measured figure', invented token-probability example labeled illustrative), 01-what-an-
      agent-actually-is.md (context-degradation claim attributed to the real 'needle in a
      haystack'/'lost in the middle' benchmark line rather than left as bare 'measured behavior'),
      02-context-windows-and-the-shape-of-forgetting.md (the 2025 'context rot' claim named to
      Chroma Research, matching this file's own existing Liu-et-al. citation style), 02-prompting-
      is-briefing.md (three superlative claims — 'single most useful technique', 'every time',
      'every token spent on flattery' — softened to heuristic/rule-of-thumb framing rather than
      settled fact), 02-the-semester-contract.md (the 'last unit's RCT' cross-reference named to
      its actual source lesson, plus one jargon gloss identifying 'Claudius' inline), 03-lab-
      minutes-baseline.md (same RCT cross-reference fix at two mentions, plus the 'instructor's
      own baseline card... public record' claim corrected to cite a real, verifiable corpus fact
      — the Milpapel disclosure rule already stated in 02-the-semester-contract.md — after an
      earlier draft of this same edit was caught and reverted for asserting an unconfirmed
      external link/resources-page that does not exist on disk, see the adversarial-self-review
      claim below), 03-the-permanent-files.md (two superlative claims softened: 'single most
      common mistake' and the unhedged 'overwhelming majority of the time' compliance-rate claim),
      04-the-claude-directory-is-the-organization.md (one HEADLINE-HEDGE CONSISTENCY fix: 'the
      output shows it immediately' softened to 'tends to show it right away' to match the hedged
      language two sentences later in the same section), 05-doctrine-and-whats-next.md (the
      'Anthropic's own canonical workflow' claim hedged to avoid implying a verbatim quote from an
      unnamed document), 01-why-now-2026-landscape.md (the Klarna 'org chart' verdict at line 39
      given its epistemic-status hedge AT THE POINT OF THE CLAIM rather than four sections later,
      closing the exact HEADLINE-HEDGE CONSISTENCY gap org-embedded-practitioner's own brief entry
      named). Every edit traces to either (a) a real source already cited elsewhere in this
      corpus for the identical claim (METR-shaped RCT cross-references, Chroma Research's
      published context-rot report, Liu et al.'s already-cited Lost in the Middle paper) or (b)
      an honest epistemic-status softening of a claim this stream could not verify further,
      never an invented citation, external link, or fabricated study."
    gate: "git diff --stat e76ada4~1 e76ada4 (11 files, 19 insertions, 19 deletions); git diff
      e76ada4~1 e76ada4 -- content/courses/zeo-itam-autumn-2026/lessons/ | grep -E \"checkpoint|
      :::steps|:::solution|:::diagram|:::files|:::run|graph (LR|TD|TB)\" run this session,
      returning zero matches — confirmed no scenario/exercise/checkpoint/table/code-block/diagram
      touched in any of the 11 diffs"
  - claim: one-fabrication-caught-and-corrected-before-commit-adversarial-self-review-worked
    state: SHIPPED
    commit: "e76ada420282a6de0a51de051328b9d41a88bf09"
    check: "During the 03-lab-minutes-baseline.md edit, this stream's first draft asserted 'the
      instructor's own baseline card and delegation ratio... live on the course's public record
      (linked from this course's own resources page)' — a specific, checkable-sounding claim
      about a resources page and external link that this stream had NOT verified existed.
      Immediately caught on self-review: command find content/courses/zeo-itam-autumn-2026
      -iname '*resource*' (this session) returned nothing, and grep for 'instructor.*baseline' or
      'public record' elsewhere in the course found no supporting page. The draft was reverted
      and replaced with a claim traceable to a real, on-disk corpus fact instead — 02-the-
      semester-contract.md's own existing line that Milpapel (the instructor's live-built
      business) 'reports its actual numbers the same week they're taught, subject to the same
      rules as everyone else's.' This is disclosed here as a caught-and-fixed near-miss, not
      smoothed over: the task's own instruction to prefer flagging over guessing was nearly
      violated by inventing a plausible-sounding but unverified external mechanism, and the fix
      was to trace the claim back to something actually on disk instead."
    gate: "command find content/courses/zeo-itam-autumn-2026 -iname '*resource*' and grep -rn
      'instructor.*baseline|public record' content/courses/zeo-itam-autumn-2026/, both run this
      session, confirming no resources page or external link exists; direct comparison of the
      three successive edits made to the same sentence this session, preserved in this stream's
      own tool-call history"
  - claim: lint-confirmed-all-eleven-floor-and-above-no-regression-attempted
    state: SHIPPED
    commit: "e76ada420282a6de0a51de051328b9d41a88bf09"
    check: "node scripts/lint-content.mjs run on each of the 11 edited files individually during
      editing (before/after each edit) and again as a batch of all 16 briefed lessons before
      commit: scores ranged 89-96, avg 91, min 89, max 96, all at or above the 89 floor this
      course's own gate model (SOW-3, unchanged) requires. The pre-commit hook re-ran the
      identical linter at commit time and reproduced the same per-file scores (captured in this
      session's commit output), confirming no drift between the pre-commit check and this
      stream's own pre-commit runs."
    gate: "node scripts/lint-content.mjs run repeatedly this session, before and after each edit,
      per file and as a full-16 batch; pre-commit hook's own lint re-run at commit time,
      captured in this session's tool output, scores matching this stream's own prior runs
      exactly"
  - claim: render-check-blocked-all-sixteen-shared-port-contention-not-silently-waved-through
    state: FINDING
    commit: "n/a — a verification-scope disclosure, not a content change"
    check: "make render-check attempted repeatedly this session against
      /courses/zeo-itam-autumn-2026/lesson/00-why-this-course and
      /courses/zeo-itam-autumn-2026/lesson/01-tokens-generative-models-and-what-a-model-costs,
      intended as a representative pair before running the remaining 14 routes. Every attempt
      (6 total across the session, spaced with waits and direct lsof/curl verification between
      attempts) failed with a 15s timeout despite port 8080 always showing something listening —
      direct investigation (lsof -i tcp:8080 -sTCP:LISTEN, repeated) found a single node PID
      holding the LISTEN socket at each check, but a DIFFERENT PID each time (83556, then 85820,
      then 88981, then 95719, then 14734, then 17648, then 20104), consistent with concurrent
      sibling worktrees on this host repeatedly starting and stopping their own dev servers on
      this same shared, non-worktree-scoped port — this chain's own inbox shows 8 sibling
      escalations filed in this exact session across 7 different courses, confirming heavy
      concurrent activity, matching SOW-27's own identical finding for a different course this
      same session. This stream did not attempt DEV_PORT override through a modified invocation
      (package.json's 'dev' script hardcodes --port 8080, so DEV_PORT alone would not route
      around the shared port without editing scripts this stream was not asked to touch) and did
      not kill any process on the port, since every PID observed was either already dead (ps -p
      confirmed no such process) or could not be positively ruled out as a live sibling seat's
      server, per this chain's own occupancy discipline (RULING-041). All 16 render-checks remain
      genuinely unconfirmed this session, disclosed here rather than silently reported as
      passing."
    gate: "make render-check output from 6 attempts this session, each showing 'something is
      already listening... reusing it' followed by a 15s timeout; lsof -i tcp:8080 -sTCP:LISTEN
      run before/after each attempt showing a different PID holding the socket each time; ps -p
      on the first stale PID (83556) confirming it no longer existed even while lsof still
      reported it; package.json's dev script read this session confirming the hardcoded --port
      8080"
  - claim: five-lessons-read-in-full-and-deliberately-left-unedited-tier-2-tradeoffs-real
    state: SHIPPED
    commit: "n/a — a documented judgment call, no bytes changed for these lessons"
    check: "Lessons 03-claude-code-from-the-inside.md, 03-lab-the-needle-in-xolos-ledger.md,
      04-brackets-rotation-and-the-defended-document.md, 01-meeting-the-tool.md, and 05-working-
      practices-and-whats-next.md were read in full this session alongside their brief entries.
      In every case the failing persona's own driving_gate/flip_field evidence names a
      restructuring fix (more worked-example density carried to an edge case, an earlier/heavier
      hook, moving concrete scenarios ahead of theory) as the identical change that would cost a
      currently-passing persona's gate (most of these five already PASS org-embedded-practitioner
      per the brief) — RULING-212's own named cross-persona tension, not a sourcing defect a
      single-sentence edit resolves. Two of the five (03-lab-the-needle-in-xolos-ledger.md and
      04-brackets-rotation-and-the-defended-document.md) explicitly and deliberately decline to
      supply a specific numeric result inside the lesson text itself ('trust what you actually
      observe on your own run', 'treat every specific number in this class as a snapshot') — this
      stream did not invent a number or result to satisfy the RECEIPT gate on either, since doing
      so would fabricate an experimental outcome, which is a materially worse failure than the
      gap it would paper over."
    gate: "direct read of all five lesson files in full this session; direct read of all five
      lessons' brief entries in /tmp/course_briefs/zeo-itam-autumn-2026.json; git status --short
      in work_worktree, this session, confirms zero bytes changed for any of the five before
      commit e76ada4 was made against only the other 11 files"
  - claim: two-live-course-signoff-lessons-correctly-excluded-not-touched-not-re-litigated
    state: SHIPPED
    commit: "n/a — a scope-boundary confirmation, no bytes changed for these 2 files"
    check: "content/courses/zeo-itam-autumn-2026/lessons/02-first-contact.md and
      04-the-harness-at-work.md exist in this worktree's tree (confirmed via command ls, this
      session) but are NOT present in this dispatch's brief
      (/tmp/course_briefs/zeo-itam-autumn-2026.json's 16 entries, confirmed by direct diff against
      the 18 files on disk this session) and were NOT opened for writing at any point this
      session. Direct read of content-persona-review-SOW-7 (this stream's own chain's prior
      escalation about these exact 2 files), SOW-12 (the operator's narrow, structured, two-file
      sign-off), and SOW-19 (the shipped hook-resequencing edit, single paragraph each, merged)
      confirmed these 2 files already received their own separate, filed, narrow authorization
      for a single specific fix pattern (hook-to-front, jargon-inline) — a DIFFERENT authorization
      chain than the Tier-2/3 corpus-wide dispatch this SOW covers, correctly not re-opened,
      re-litigated, or extended by this stream."
    gate: "command ls content/courses/zeo-itam-autumn-2026/lessons/ this session (18 files);
      python3 diff against the 16-entry brief JSON, this session, confirming exactly
      02-first-contact.md and 04-the-harness-at-work.md are the 2 files present on disk but
      absent from the brief; direct read of SOW-7, SOW-12, and SOW-19 in full this session"
  - claim: sow-6-tier-2-3-authorization-gate-found-unmet-independently-ninth-seat-same-finding
    state: FINDING
    commit: "n/a — a recon finding, no ruling-authorizing content changed"
    check: "This stream's boot check (sow-lint --inbox, run before any edit) found only SOW-7 and
      SOW-8 open at that time, both already about this exact course but a DIFFERENT, already-
      resolved question (the 2-lesson live-course sign-off, closed by SOW-12/SOW-19). SOW-6 was
      read in full and, on a first pass focused on whether Tier-2/3 categories existed and were
      approved in principle, reads as clearing them — the actual gate in SOW-6 section 3 ('Only
      after Tier 1's fix pattern is proven safe by that re-test does Master bring a proposal for
      Tier 2 and Tier 3 sequencing') requires closer reading to register as a timing condition
      rather than a structural approval. This stream proceeded on the spawn message's own
      authorization claim as a result, same as SOW-22/24/25/26/27/28 before it. The gap surfaced
      only when a sow-lint --locate re-run immediately before filing this SOW showed the chain
      had grown from n:21 (at this session's start) to n:28, and reading the new arrivals
      (SOW-22, SOW-24, SOW-25, SOW-26, SOW-27, SOW-28) surfaced six sibling streams independently
      reaching the identical conclusion for six other courses, all citing the same SOW-6 section
      3 gate and the same SOW-21 restaufwand line ('corpus-wide Tier-2/3... is still entirely
      unscoped... None of this is started; none of it is silently considered done') as the
      contradiction. This is the NINTH independent finding of the same false authorization
      (counting SOW-7 and SOW-8 as the first two instances of this general pattern, though for a
      narrower claim, plus the six Tier-2/3-specific siblings, plus this filing) — not
      coincidence, the same upstream relay gap this chain has now named nine times in one
      session."
    gate: "sow-lint --locate and sow-lint --inbox, both run from org/ this session, showing the
      chain at n:28 with 8 open RULING-REQUESTED items before this filing; direct read of SOW-6
      in full (sections 3, 4, 5, 7), SOW-21 in full (restaufwand), and SOW-22/24/25/26/27/28 in
      full, all this session, all already-filed corpus documents, not re-derived or assumed"
---

# CONTENT-PERSONA-REVIEW SOW-29 — zeo-itam-autumn-2026 Tier-2/3 sourcing pass: 11 of 16 lessons fixed and committed, 5 flagged not touched, then SOW-6's own authorization gate found unmet (ninth independent finding, same session)

**Created:** 2026-08-21 · **Status:** `RULING-REQUESTED` · **Execution model: AGENT** (per this
stream's own spawn instructions; `RULING-206` and its sibling integers remain recorded as absent
from this corpus's own binding-ruling set per `RULING-038`'s finding — cited here as inherited
context, not re-derived, not treated as binding authority by this filing).

## 0 — WHAT THIS SOW RECORDS, AND THE ORDER IT HAPPENED IN

Real editorial judgment applied to the persona-review brief already run for 16 lessons of
`zeo-itam-autumn-2026` (`/tmp/course_briefs/zeo-itam-autumn-2026.json`, used as ground truth, not
re-derived). Before starting, this stream read its own chain's inbox and found SOW-7 and SOW-8
open — both about this same course, but a narrower, already-resolved question (the 2-lesson
live-course rewrite hold under `RULING-063`/`SOW-3`, closed by `SOW-12`'s filed sign-off and
shipped by `SOW-19`). Those 2 files (`02-first-contact.md`, `04-the-harness-at-work.md`) exist on
disk but are correctly absent from this dispatch's 16-lesson brief and were not touched.

11 of 16 briefed lessons got a real, verified sourcing/precision fix, committed to this worktree's
own branch (`e76ada4`). 5 were read in full and deliberately left unedited because the brief's own
evidence names a genuine cross-persona sequencing tradeoff `RULING-212` is designed to surface,
not resolve unilaterally by one stream's guess. All of that work was done — and lint-confirmed for
all 11 — before this stream discovered, via a `sow-lint --locate` re-run immediately before
filing, that six sibling streams in this same chain (`SOW-22` twice, `SOW-24`, `SOW-25`, `SOW-26`,
`SOW-27`, `SOW-28`) independently escalated the identical spawn-message wording as unauthorized:
`SOW-6` section 3's own re-verification gate for Tier-2/3 work has not been satisfied anywhere in
this chain. That finding is recorded as its own ledger claim below, disclosed rather than smoothed
into the per-lesson results as if authorization had never been in question.

## 1 — WHAT WAS EDITED, PER LESSON

**Fixed (sourcing/precision only, committed in `e76ada4`):**

| Lesson | Fix |
|---|---|
| `00-why-this-course.md` | Klarna/Project Vend claims given real epistemic-status hedges |
| `01-tokens-generative-models-and-what-a-model-costs.md` | Pricing-asymmetry and caching-savings claims hedged; invented token-probability example labeled illustrative |
| `01-what-an-agent-actually-is.md` | Context-degradation claim attributed to the real "lost in the middle" benchmark line |
| `02-context-windows-and-the-shape-of-forgetting.md` | The unnamed "context rot" research named to Chroma Research |
| `02-prompting-is-briefing.md` | Three superlative claims softened to heuristic framing |
| `02-the-semester-contract.md` | "Last unit's RCT" cross-reference named to its source lesson; "Claudius" glossed inline |
| `03-lab-minutes-baseline.md` | Same RCT cross-reference fix (two mentions); public-record claim corrected to a real, on-disk fact after an unverified-link draft was caught and reverted |
| `03-the-permanent-files.md` | Two superlative claims softened |
| `04-the-claude-directory-is-the-organization.md` | One HEADLINE-HEDGE CONSISTENCY fix, aligning an over-confident opening with its own already-hedged follow-up sentence |
| `05-doctrine-and-whats-next.md` | "Anthropic's own canonical workflow" claim hedged against implying a verbatim quote |
| `01-why-now-2026-landscape.md` | Klarna "org chart" verdict given its hedge at the point of the claim, not four sections later |

**Flagged, not touched (Tier-2-shaped, needs operator/Master sign-off before any edit):**

| Lesson | Why |
|---|---|
| `03-claude-code-from-the-inside.md` | cohort-buyer RECEIPT fail wants documented cases/diagnosis exercise this lesson doesn't have; skeptical-skimmer TIME-TO-HOOK is a sequencing issue |
| `03-lab-the-needle-in-xolos-ledger.md` | cohort-buyer RECEIPT fail is the lab's own deliberate "?" results table (students run their own experiment) — fabricating a result would be worse than the gap |
| `04-brackets-rotation-and-the-defended-document.md` | Same pattern — lesson explicitly declines specific numbers by design ("treat every number as a snapshot") |
| `01-meeting-the-tool.md` | Both fails are structural (deferred worked example to lesson 2, syllabus-preview opening) |
| `05-working-practices-and-whats-next.md` | Both fails are structural/sequencing, no isolated unsourced claim to fix |

**Correctly excluded (separate authorization chain, not this dispatch's scope):**
`02-first-contact.md`, `04-the-harness-at-work.md` — already cleared and shipped under `SOW-12`/
`SOW-19`'s narrow, per-lesson, hook-resequencing-only sign-off.

## 2 — THE ONE NEAR-MISS, DISCLOSED

While fixing `03-lab-minutes-baseline.md`'s "instructor's own baseline card... public record"
claim, this stream's first draft asserted it was "linked from this course's own resources page" —
a specific, checkable claim about a page and link this stream had not actually verified existed.
Self-review caught it immediately: no resources page exists anywhere in this course (confirmed by
`find`/`grep`), so the draft was reverted and replaced with a claim traceable to a real, on-disk
fact instead (`02-the-semester-contract.md`'s own existing statement that Milpapel "reports its
actual numbers the same week they're taught, subject to the same rules as everyone else's").
Recorded here because the task's own instruction was to prefer flagging over guessing, and this
was the one moment this stream came closest to guessing instead.

## 3 — GATE MODEL

All 11 edited files: targeted sentence-level edit only, adversarial self-review (`git diff`
grepped for any checkpoint/steps/solution/diagram/files/run/graph block touched — zero found
across all 11 diffs), `node scripts/lint-content.mjs` (all 11 at or above the 89 floor, 89-96
range, re-confirmed by the pre-commit hook's own re-run at commit time), `make render-check`
(blocked all session by shared-port contention — see section 4, not silently skipped).

## 4 — RENDER-CHECK: BLOCKED ALL SESSION, NOT SILENTLY WAVED THROUGH

Port 8080 showed a live process holding the LISTEN socket at every check this session (6 attempts,
spaced with waits and direct `lsof`/`curl` verification between each), but a **different PID each
time** (83556, 85820, 88981, 95719, 14734, 17648, 20104) — consistent with several concurrent
sibling worktrees repeatedly starting and stopping their own dev servers on this same shared,
non-worktree-scoped port. This chain's own inbox shows 8 sibling escalations filed this exact
session across 7 other courses, confirming heavy concurrent activity — matching `SOW-27`'s
identical finding for `transformation-tracker-with-claude-code` this same session. `package.json`'s
`dev` script hardcodes `--port 8080`, so a `DEV_PORT` override would not route around the shared
port without editing a script this stream was not asked to touch, and no process on the port was
ever positively confirmed as safe to kill (each was either already dead per `ps -p` while `lsof`
still reported it, or could not be ruled out as a live sibling's server) — consistent with this
chain's own occupancy discipline (`RULING-041`). All 16 render-checks remain genuinely unconfirmed
this session.

## 5 — THE AUTHORIZATION GATE GAP (found after the edits and commit below)

`SOW-6` section 3 states verbatim: *"Only after Tier 1's fix pattern is proven safe by that
re-test does Master bring a proposal for Tier 2 and Tier 3 sequencing."* No re-verification pass
appears anywhere in this chain — `SOW-21` (Master's own most recent filing, later in this same
session than `SOW-6`) states plainly in its own restaufwand that `zeo-itam-autumn-2026`'s "16
remaining lessons needing real Tier-2/3 editorial judgment" is future work, and that corpus-wide
Tier-2/3 "is still entirely unscoped... None of this is started; none of it is silently considered
done." This stream's own boot check found only `SOW-7`/`SOW-8` open, both about a narrower,
already-resolved question for this course, and a first read of `SOW-6` reads as approving Tier-1
sequencing without the re-verification gate in section 3 jumping out on a single pass — this
stream proceeded on the spawn message's own authorization claim, same as six siblings before it.
The gap surfaced only when a `sow-lint --locate` re-run immediately before filing showed the chain
had grown from `n:21` at session start to `n:28`, and reading the new arrivals surfaced six sibling
streams (`SOW-22` twice, `SOW-24`, `SOW-25`, `SOW-26`, `SOW-27`, `SOW-28`) independently reaching
the identical conclusion for six other courses. Counting `SOW-7`/`SOW-8` as the first instances of
this general pattern (narrower claim, same shape) and this filing as the latest, this is the
**ninth** independent finding of the same false authorization in one session.

## 6 — THE FORK

Same fork as every sibling escalation in this chain. **Option A:** the operator's Tier-2/3
corpus-wide follow-up is real but unfiled — a relay gap, the same shape `SOW-7`/`SOW-8` already
found for the narrower live-course question. If so, Master files the sign-off, and this stream's
(and its eight siblings') work is reviewed on editorial merits rather than discarded for a
paperwork gap. **Option B:** the claim was premature — `SOW-6`'s own gate holds as written. If so,
this stream's edits sit on this worktree's own branch, unmerged and unpushed, until the Tier-1
re-verification pass and a per-course Tier-2 ownership brief for `zeo-itam-autumn-2026` both land.

Nine independent seats hitting the identical claim, in the identical form, across seven different
courses in one session is not nine independent errors — it is one upstream relay event. That makes
Option A plausible. It does not make it filed, which is the bar this chain has now set nine times
today.

## CHANNEL AUDIT

This work was directed by a spawn message this session, grounded in the already-filed and
already-verified brief at `/tmp/course_briefs/zeo-itam-autumn-2026.json` and this chain's own
`SOW-6` Tier-2/3 sequencing decision. The near-miss fabrication caught and corrected in section 2,
and the discovery that this same spawn-message wording produced eight prior independent
unauthorized-work escalations from sibling streams, are exactly the kind of facts this corpus's
channel-audit discipline (`RULING-014`) exists to make durable rather than let evaporate with this
session's context — both filed here immediately on discovery, in the same SOW as the work they
concern.

**Blocks this rev:** the AUTHORIZATION ruling requested in the claim above and in section 5, and
all 16 render-checks (blocked on shared-port contention resolving, not on this content). The
editorial-quality ledger claims (sourcing fixes, lint confirmation, the deliberately-unedited five,
the correctly-excluded two) are `SHIPPED`/documented and stand on their own merits regardless of
how the authorization ruling lands. Next act: Master reads this SOW alongside `SOW-22`, `SOW-24`,
`SOW-25`, `SOW-26`, `SOW-27`, and `SOW-28` together — nine escalations plus the authorizing
contradiction are best resolved as one corpus-wide ruling rather than nine separate per-course
ones, since they are the same finding — and either files the missing authorization or directs
disposition of commit `e76ada4` in this worktree
(`/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a33db8c334f96d76b`, branch
`worktree-agent-a33db8c334f96d76b`). This stream does not push or merge anything in `work_worktree`
pending that direction.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
