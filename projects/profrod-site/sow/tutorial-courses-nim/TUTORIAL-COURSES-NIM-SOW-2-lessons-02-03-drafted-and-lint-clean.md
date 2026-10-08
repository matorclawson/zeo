---
sow: tutorial-courses-nim
project: profrod-site
rev: a
n: 2
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 1
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
binds: [tutorial-courses-nim]
requested_by: "ruling: RULING-065"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 784b97e803b765fff7f94a344b0002cfb855537c
last_head_work_repo: 715de3c6aa6e7cc6dcfb19c5c20fce80deb87c24
issue_first: true
restaufwand: 5
done_when: "Master/operator rules SOW-1's open fork (lesson count 5 vs 6, lesson 01's fate) and the unreceipted-lesson question for lessons 05-06 (self-hosting, production deployment); until then this stream continues unfenced work on lesson 04 once its own image/video model-currency recon is run, and drafts lessons 05-06 with their gap explicitly flagged, per SOW-1 s5's own stated plan, pending the ruling on whether flagged-unreceipted ships or holds."
ledger:
  - claim: lesson-02-chat-completion-drafted-and-lint-clean-above-floor-and-above-standing-90
    state: SHIPPED
    commit: "profrod-site@uncommitted (staged for this rev's commit)"
    check: "node scripts/content-lint/index.mjs content/courses/nvidia-nim-in-production/lessons/02-chat-completion-and-the-openai-compatible-client.md --json -> ok: true, score: 95, floor: 55 (courseLessons/full pack), findings: [], nextActions: []. Dimensions: seo 100, structure 95, richness 100, media 100, engagement 85, craft 83. 95 clears both this program's 89 publish floor (RULING-065 s6) and the standing 90 default. Self-reviewed FORCE-stance against first-party-specificity's six clauses (a-f) this session, interim editor role per the inherited charter s5 since content-agents is HELD: passes on all six (receipt gap named honestly per (a), a real position per (b), a genuine question hook per (c), NVIDIA docs credited by name and checked-date per (d), professor structure intact per (e), source material credited and modernized rather than summarized-and-shipped per (f))."
    gate: "node scripts/content-lint/index.mjs <file> --json, this session, run to a clean 0-findings/0-nextActions result after two fix iterations (steps-block heading syntax, em-dash rate, a template phrase, a diagram add, a false-positive placeholder match on a diagram node label)"
  - claim: lesson-03-embeddings-reranking-drafted-and-lint-clean-above-floor-and-above-standing-90
    state: SHIPPED
    commit: "profrod-site@uncommitted (staged for this rev's commit)"
    check: "node scripts/content-lint/index.mjs content/courses/nvidia-nim-in-production/lessons/03-embeddings-and-reranking-for-retrieval.md --json -> ok: true, score: 94, floor: 55, findings: [], nextActions: []. Dimensions: seo 100, structure 95, richness 100, media 85, engagement 85, craft 88. 94 clears both floors. Self-reviewed FORCE-stance, same six clauses, same interim-editor basis: passes on all six, with (a)'s receipt gap substituted honestly by a genuinely dated, checked, citable fact (the double-deprecation of NIM's current reranking models, verified against build.nvidia.com model cards this session and again independently in SOW-1's own API-currency recon) rather than an invented Rod-specific number."
    gate: "node scripts/content-lint/index.mjs <file> --json, this session, one fix iteration (added a :::diagram for the media dimension; the file had zero em dashes on first draft, unlike lesson 02, a direct result of applying lesson 02's own fix as a drafting habit rather than a post-hoc pass)"
  - claim: both-lessons-honor-the-refusal-rule-flagged-not-invented
    state: FINDING
    commit: "n/a — a doctrine-conformance check on the two files above, not a separate artifact"
    check: "Both lessons' brief frontmatter blocks carry a receipts field whose first entry is literally 'FLAGGED. No first-party (Rod-specific) receipt exists...' citing this stream's own SOW-1 recon by path, per SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING s3's refusal rule and RULING-065 s5's explicit instruction that a genuine gap is named, not padded. Neither lesson invents a Rod incident, a Rod-specific number, or a fabricated case study. Both substitute a real, checked, dated, cited fact (current model roster staleness; the reranker double-deprecation) as the concrete specificity that stands in for a first-party receipt on a mechanical API-pattern lesson, which is the honest reading of 'flagged, not blocking' this stream proposed in SOW-1 s5 and is proceeding on absent a ruling to the contrary."
    gate: "direct grep + read of the receipts field in both files' frontmatter, this session"
  - claim: content-lint-loop-mechanics-confirmed-against-live-tool-not-assumed-from-skill
    state: FINDING
    commit: "n/a — tool-behavior confirmation, no repo write"
    check: "Ran node scripts/content-lint/index.mjs directly (not make lint-content) against each file individually with --json this session. Confirmed courseLessons/full pack floor is 55 (matches content-lint-loop skill's stated table), confirmed findings vs nextActions are the two distinct arrays the skill describes (a non-empty findings blocked lesson 02's first draft at score 89 despite the score already exceeding the 89 program floor, exactly the 'findings always fails ok regardless of score' rule the skill names), and confirmed the em-dash hard-max (1/1000 words) and steps-block heading-syntax requirement by hitting both as real findings/nextActions on the first run, not by reading the skill alone."
    gate: "two live --json runs per file (before/after fixes), this session"
---

# TUTORIAL-COURSES-NIM SOW-2 — lessons 02 and 03 drafted, lint-clean, both above the 89 floor

**Created:** 2026-08-20 · **Status:** `RULING-REQUESTED` · **Supersedes:** SOW-1 (`rev a`).

Cites: `TUTORIAL-COURSES-NIM-SOW-1-course-map-proposal.md` (s5's unfenced-work decision, which this
rev executes) · `RULING-065` (s4 pipeline, s6 the 89 floor) · `SPARRING-DIRECTIVE-FIRST-PARTY-
CONTENT-AUTHORING.md` s3/s4 (the refusal rule and non-generic law, self-applied FORCE-stance
below) · the `brief-authoring`, `seo-craft`, `content-kit`, `first-party-specificity`,
`rod-register`, `avoid-ai-writing`, and `content-lint-loop` skills, all loaded and applied during
drafting per the spawn brief's explicit instruction, not as a late pass.

## WHAT THIS REV DOES

Per SOW-1 s5's own stated plan, moved directly into lesson-scaffold and brief-stage work on
lessons 02 (chat completion) and 03 (embeddings and reranking) without waiting for SOW-1's
ruling round-trip, since neither lesson carries API-currency ambiguity or a blocking receipt
gap. Both lessons are now fully drafted, self-edited against `avoid-ai-writing`, self-reviewed
FORCE-stance against `first-party-specificity`'s six clauses (this stream acting as interim
editor per the inherited charter s5, since `content-agents` is `HELD`), and run through
`content-lint-loop` to a clean, zero-finding result above both this program's 89 floor and the
standing 90 default.

`content/courses/nvidia-nim-in-production/` now exists with:
- `lessons/02-chat-completion-and-the-openai-compatible-client.md` — score 95
- `lessons/03-embeddings-and-reranking-for-retrieval.md` — score 94

No `_course.md` yet (that's written once the full lesson map is settled, matching the
`why-agents-fail` precedent's own sequencing — `_course.md` was authored after all nine lessons,
not before). No lesson 01, 04, 05, or 06 touched, per SOW-1 s5's explicit fence.

## THE ITERATION LOOP, AS RUN (not summarized from the skill)

Lesson 02's first draft scored 89 with `ok: false` — two hard findings (a `:::steps` block using
numbered-list items instead of the kit's required `### heading` sub-step syntax, and a missing
media unit) blocked it despite the raw score already meeting this program's own 89 target,
concretely demonstrating the `content-lint-loop` skill's own rule that findings always fail `ok`
regardless of score. Fixed the steps syntax against the actual kit fixture
(`content/articles/the-content-kit.md`), added a `:::diagram`, cut the em-dash rate from
5.58/1000 words to nearly zero, and removed one slot-fill template phrase ("whether you're").
Second run: 95, zero findings, zero nextActions.

Lesson 03's first draft scored 88 with one finding (missing media unit only) — no em-dash or
template-phrase issues, a direct result of applying lesson 02's fix as a drafting habit rather
than a late pass. Added a `:::diagram` for the two-stage retrieval flow. Second run: 94, zero
findings, zero nextActions.

## THE REFUSAL RULE, HONORED EXPLICITLY (not silently satisfied)

Per SOW-1's own receipt-sourcing finding, zero first-party receipts exist for any NIM/GPU/
inference topic in either corpus right now. Both lessons' brief frontmatter states this directly
in their `receipts` field's first entry, citing SOW-1's own recon by path, rather than omitting
the field or inventing a Rod-specific number. Both then name a genuine substitute: a real,
dated, checked, citable fact about NIM's own catalog behavior (current-model staleness in
lesson 02; the reranker double-deprecation in lesson 03) stands in as the piece's concrete
specificity. This is offered as this stream's own reading of SOW-1 s5's "flagged, not blocking"
line for a mechanical API-pattern lesson — not asserted as the only correct reading. If Master
or operator judge that even a flagged-but-substituted receipt is insufficient for this program's
first-party bar, that is exactly the kind of forking call SOW-1 already named as open, and this
rev's own claim above is the evidence to judge it against.

## WHAT REMAINS OPEN (carried from SOW-1, unchanged)

1. **Lesson count fork** — 5 vs 6 lessons, lesson 01's fate (standalone vs folded into
   `_course.md` intro). Still not decided; still not blocking lessons 02/03's own work.
2. **Lesson 04's API-currency gap** — Stable Diffusion XL / LLaVA / NEVA / Stable Video
   Diffusion currency was never checked. Not started this rev; the next act on lesson 04 is that
   recon, not drafting.
3. **Lessons 05-06 (self-hosting, production deployment)** — fully unreceipted, the sharpest gap
   named in SOW-1 s2. Per SOW-1 s5, brief-stage work there was explicitly held for a ruling on
   whether a flagged-but-unreceipted lesson on a load-bearing capability claim (self-hosting)
   ships with the gap named, or waits for the ZEO ITAM course's week 3-4 Verda/vLLM exercise to
   produce a real receipt. Still held, unchanged, not started this rev.

## RESUME POINTER

Next unfenced act: lesson 04's image/video model-currency recon (same shape as SOW-1's own s1
recon, scoped to Stable Diffusion XL/LLaVA/NEVA/Stable Video Diffusion), which is read-only
research work that doesn't depend on any of the three open forks above. Lessons 05-06 stay held
pending a ruling.

## CHANNEL AUDIT

Both lessons' full lint output, the iteration history, and the FORCE-stance self-review are
recorded here in full — nothing left only in chat.

— `tutorial-courses-nim` stream, 2026-08-20.
