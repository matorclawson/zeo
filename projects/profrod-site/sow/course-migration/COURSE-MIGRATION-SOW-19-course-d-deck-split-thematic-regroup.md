---
sow: course-migration
project: profrod-site
rev: a
n: 19
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 18
lifecycle: ESCALATION
requested_by: "spawn message, course-migration seat, this session, citing RULING-047's map and RULING-051's ratchet"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: a77eea2
issue_first: true
status: SHIPPED
resolved_by: "ruling: RULING-056"
done_when: "Master/operator reviews this rev's own named finding (two_architectures_one_day is NOT a length-variant of two_architectures as SOW-1's inventory row 9 characterized it, and Course D's core two-axes/2x2/Rasa-CALM/Claw-family content substantially overlaps already-shipped material in tools-memory-and-multi-agent-systems lessons 01/05/06/10 and why-agents-fail lesson 09) and either confirms this rev's own lean (proceed to brief-completion on the 11 staged lessons with explicit differentiation/cross-link guidance per lesson, no re-teaching of already-shipped architecture material) OR directs a different disposition (e.g. cut Course D from the map entirely, merge it into an existing course, or re-scope which lessons proceed to brief-completion) — checked via: RULING-REQUESTED status closes only once a ruling or Master's own confirmation lands, per this rev's own restaufwand."
restaufwand: 1
ledger:
  - claim: tool-location-and-inbox-verified-fresh-this-session-matching-spawn-message
    state: FINDING
    commit: "n/a — read-only tool discovery"
    check: "zeo --locate/--inbox course-migration, this session: chain dir confirmed, latest SOW-18 (status SHIPPED), YOUR NEXT n:19 supersedes:18 — matching disk exactly, not assumed from the spawn message alone (the spawn message itself instructed reading disk fresh, and disk agreed). Inbox: 0 truly open, SOW-1 answered-by-ruling (RULING-047, already known)."
    gate: "zeo --locate / zeo --inbox, this session"
  - claim: course-d-source-located-on-disk-verified-not-assumed-from-sow-1s-own-path-text
    state: FINDING
    commit: "n/a — read-only source, never a work_repo"
    check: "SOW-1 s2's own Course D row (not re-derived, cited directly): 'Weeks: #8/#9 (two_architectures, two_architectures_one_day — same core comparison at two lengths).' Confirmed on disk via find: both directories exist at ~/code/ducktyper-ai/quackslides/weeks/two_architectures/ (slides.md, 1842 lines/100 slides, plus an old/ dir with two earlier drafts — slides01.md, slides_legacy.md) and ~/code/ducktyper-ai/quackslides/weeks/two_architectures_one_day/ (slides.md, 765 lines). Per SOW-1's own draft-lineage rule, two_architectures/old/ is the spine's own internal draft history (confirmed: both old/ files share the spine's 'headless automator vs conversational co-worker' axis and OpenClaw-vs-Rasa comparison, an earlier working title 'OpenClaw: Two Architectures, One Agent Runtime') — never read as an independent source, matching precedent."
    gate: "find + wc -l against the real source directories, this session; direct read of both old/ files' own opening headings to confirm draft-lineage, this session"
  - claim: mechanical-deck-split-rejected-both-over-and-under-split-same-pathology-sow-3-sow-11-sow-15-found
    state: FINDING
    commit: "n/a — scratchpad-only tool runs, never committed"
    check: "Ran deck-split.mjs for real against both source files (output to scratchpad, never committed). two_architectures/slides.md (the spine): 11 raw H1 groups from 100 slides, several severely oversized ('Part 05' alone = 22 slides, 'Appendix' = 21 slides) — the same under-split pathology SOW-15 found on week01/03/04 (a few Hour-N/Deep-Dive groups absorbing 62-124 slides each). two_architectures_one_day: 30 raw groups from ~30 slides — near-total slide-per-lesson, the same over-split pathology SOW-11 found on cdtm-saturday (130-from-130) and SOW-15 found on week05 (391-from-399). Root cause identical to prior revs' own finding: groupSlides()'s H1-only rule is sound by its own contract; this deck family's H1 usage doesn't track lesson-theme boundaries in either direction (too few H1s in the spine's own hour-long Parts, an H1 on nearly every slide in the one-day variant). Not a tool bug."
    gate: "direct code confirmation (deck-split.mjs unchanged, read this session) + real scratchpad-output tool runs against both source files, this session"
  - claim: two-architectures-one-day-found-to-be-a-different-talk-not-a-length-variant-genuine-finding-against-sow-1s-own-characterization
    state: FINDING
    commit: "n/a — recon finding from reading the full source deck directly"
    check: "SOW-1 s1 row 9 characterized two_architectures_one_day as 'One-day variant of #8' — the same core comparison, shorter. Read the full file this session (765 lines, all of it, not sampled). ACTUAL content: a talk titled 'Harness Engineering — How to make your eLab AI project actually ship,' delivered to a named CDTM eLab cohort (three specific student teams: Unite, R. STAHL, Krämmel Group, each addressed by name throughout), teaching the agent/harness/sovereign-agent vocabulary and FOUR patterns: ticket-and-manifest, summary-not-raw-output, human-in-the-loop-at-the-right-altitude, build-the-harness-before-the-model. ZERO overlap with two_architectures' actual content (no application/implementation axes, no 2x2, no Sarah case study, no CALM architecture walkthrough — confirmed by heading-by-heading read, not keyword grep alone). Cross-checked the four-pattern language directly against cdtm-saturday/slides.md (Course A's own primary, already-shipped source): near-verbatim matches found ('No manifest, no success,' 'the harness is the project,' identical four pattern names in identical order) at cdtm-saturday/slides.md lines 395-416. Cross-checked against the already-shipped why-agents-fail lesson 04 ('Why Harness Engineering Exists as a Discipline'): the same four patterns, same names, same order, same 'no manifest, no success' framing, already live on origin/main. VERDICT: two_architectures_one_day is not a length-variant of two_architectures — it is a compressed derivative of cdtm-saturday delivered to a different, non-transferable audience (a specific eLab cohort's three named projects), and its substantive content is already shipped. SOW-1's own inventory (filed 2026-08-16, before either deck was read in full) was wrong on this specific characterization — named here plainly, not silently corrected without a record."
    gate: "direct full read of two_architectures_one_day/slides.md, this session (all 765 lines); direct grep + read of cdtm-saturday/slides.md's own four-pattern section, this session; direct read of the already-shipped why-agents-fail lesson 04, this session, confirming the same four patterns are already live"
  - claim: two-architectures-one-day-excluded-from-course-d-entirely-judgment-call-named-not-silently-made
    state: FINDING
    commit: "n/a — a scope decision, not a file change"
    check: "Per the prior finding, two_architectures_one_day contributes nothing to Course D's actual theme (the two-axes/2x2 framework) and its one substantive content block (the four harness-engineering patterns) duplicates already-shipped Course A material. EXCLUDED from Course D's source scope entirely — not merely trimmed. This is a stronger version of the same judgment-call shape SOW-11 (Archetype E/F/G exclusion) and SOW-15 (week05 appendix exclusion) already established precedent for: a stream may exclude out-of-scope material from a deck as a named, reversible call, not requiring escalation, as long as it's logged plainly. Judged NOT to require RULING-REQUESTED on its own (a clear precedented lean exists) — but see the SEPARATE, larger finding below (Course D's core content overlap) which DOES warrant escalation."
    gate: "direct comparison against SOW-11 s2/SOW-15's own appendix-exclusion precedent language, this session"
  - claim: duplicate-content-cross-check-run-per-ruling-051-s3-found-real-substantive-overlap-not-clean
    state: FINDING
    commit: "n/a — read-only agent-assisted search against the live work_repo tree, independently reasoned about by this session"
    check: "Per RULING-051 s3's standing requirement, dispatched a thorough cross-check (foreground, all four shipped courses plus content/articles/ and content/notes/) against Course D's eight core themes: application axis, implementation axis, the 2x2 quadrant itself, the Sarah four-layer running example, stochastic-quadrant security/cost arguments, the Rasa-CALM-vs-Claw-family named comparison, cross-quadrant evaluation engineering, and org/team structure per quadrant. RESULT, independently read and verified against the actual cited lesson files (not trusted from the search's own say-so): themes 1 (application axis: headless-automator-vs-conversational-co-worker), 2 (implementation axis: who-decides-what-happens-next), and 6 (Rasa CALM vs Claw-family as named architecture examples) are SUBSTANTIALLY, near-verbatim already taught in tools-memory-and-multi-agent-systems lessons 01, 05, 06, 10, with the Rasa CALM half additionally duplicated in why-agents-fail lesson 09 (RULING-052/054's own named case study). Verified directly: lesson 01's own diagram is captioned 'PyNanoClaw — headless automator' vs 'Voice Rasa Agent — conversational co-worker' — the identical axis, the identical two reference systems (Claw family / Rasa) Course D's own Part 03 uses. Lesson 05 teaches CALM's Command Generator / Flows / Domain pipeline directly, already RULING-054-cleared as a named case study. Themes 3 (the 2x2 quadrant itself, crossing both axes), 4 (Sarah's specific four-layer decomposition), and parts of 5/7/8 (MCP-token-cost specifics, skill-marketplace risk, cross-quadrant eval loops, LLM-as-judge pitfalls, team-structure-per-quadrant) are genuinely new — nothing on the site combines the two axes into a framework, and no file discusses org structure varying by architecture quadrant."
    gate: "foreground research dispatch, this session, findings independently cross-checked against the actual cited files (content/courses/tools-memory-and-multi-agent-systems/lessons/01,05,06,10-*.md and content/courses/why-agents-fail/lessons/09-*.md), not taken at face value"
  - claim: escalation-judgment-not-a-hard-two-way-fork-but-named-plainly-rather-than-silently-worked-around
    state: FINDING
    commit: "n/a — a judgment call, named per the spawn's own instruction to apply RULING-055's test directly rather than re-escalate identical shapes, but this is a DIFFERENT shape (scope/duplication, not the Rasa ownership fence) so judged separately"
    check: "This is not the same question RULING-055 settled (Rasa ownership/citation-vs-adjacency) — the Rasa CALM material in the staged lessons IS clean citation shape, same test applied directly, no new escalation needed on that specific question. The escalation here is different: whether Course D, AS SCOPED BY SOW-1/RULING-047, still makes sense to build in full now that direct reading shows large parts of its intended content are already shipped. Per the spawn's own stop condition ('if Course D's source material has a genuine two-way fork... file RULING-REQUESTED'), judged this DOES warrant a ruling rather than a silent lean, because: (a) it revises a Master-authored, operator-approved course map (RULING-047) based on a finding that map's own author didn't have (SOW-1 predates full reading of either two_architectures file), (b) the disposition materially changes what gets authored — proceeding as scoped risks shipping a course that reads as a rerun to anyone who took Course B, and (c) unlike SOW-11/15's appendix-exclusion calls (which only trim WHICH slides feed a lesson), this finding bears on whether Course D's OWN THEME still holds its originally-approved shape. Not silently resolved either direction — staged the full 11-lesson scaffold (so no further recon work is lost if Master/operator says proceed) while flagging the finding for a ruling before brief-completion begins, exactly the same shape SOW-17 used for the Rasa ownership question: keep working unfenced directions (deck-split + scaffold, which is authorized either way since even a re-scoped Course D would draw from the same source), stop before the step the finding actually bears on (brief-completion, where duplication-vs-differentiation gets decided in the actual prose)."
    gate: "direct comparison of this finding's shape against SOW-11/SOW-15's own appendix-exclusion precedent (judgment call, no escalation) versus SOW-17's own Rasa-fence escalation (genuine conflict against a live ruling, escalated) — this finding sits closer to SOW-17's shape: it revises an approved decision (a course map ruling) based on new information, not merely a within-rev slide-inclusion call"
  - claim: eleven-lesson-thematic-regroup-staged-slide-count-conserved-programmatically-before-any-write
    state: SHIPPED
    commit: "profrod-site@9a3dccd"
    check: "find content/courses/_staging/two-architectures/lessons -type f | wc -l -> 11. Built via a one-off regroup script (scratchpad-only, gitignored profrod-site/tmp/, never committed, per SOW-3/SOW-11/SOW-15's own precedent) that imports splitSlides/extractNotes UNCHANGED from deck-split.mjs. Lesson boundaries read from the deck's own H2 sub-heading structure (H1 'Part NN' groups are too coarse here, matching SOW-15's own week01/03/04 finding) AND from the deck's own 'INSERT AFTER'/'INSERT BEFORE' appendix markers, which explicitly name which Part each appendix ('Extended Material for the 90-minute version') slide belongs to — the deck author had already done this thematic-mapping work; this rev read and applied it rather than re-deriving it blind. BEFORE any file written, asserted programmatically: every one of the 100 source slides (0-indexed) is claimed by exactly one lesson OR named in an explicit EXCLUDED map with a stated reason — script throws on any slide neither used nor excluded, or claimed twice. Console-verified: 94 used across 11 lessons + 6 explicitly excluded = 100. No slide silently dropped."
    gate: "the regroup script's own pre-write assertion (throws on any conservation violation), console-verified this session before any write; post-write find/wc -l"
  - claim: six-explicit-exclusions-named-with-reasons-not-silently-dropped-matches-sow-11-product-pitch-precedent
    state: SHIPPED
    commit: "profrod-site@9a3dccd"
    check: "6 of 100 source slides excluded, each with a stated reason in the regroup script's own EXCLUDED map: slide 64 ('Is your OpenClaw Agent secure? Stress-test it with Toloka Platform' — a promo slide embedded mid-Part-05, product pitch not teaching content, promo code included); slide 67 ('Wrap-up' section-title, no content); slide 68 ('Our next steps' — Hello Rasa/Nebius Academy/AI Product Engineer/Toloka promo block plus a Rasa DevRel contact line — product-pitch/event-logistics, same disposition as SOW-11's own Archetype B closing-licensing-pitch exclusion); slide 69 ('Q&A' section-title, no content); slide 72 ('Appendix' section-title, no content — its real content is folded into lessons 2/3/4/6/8/9 per the deck's own markers); slide 99 ('End of Masterclass Appendix' — a deck-authoring meta-note on how to run the 90-min version, not audience-facing). The SUBSTANTIVE Q&A content (slides 70-71, real applied questions about the quadrant framework — migration patterns, 'can Rasa do what Claude Code does,' etc.) was KEPT, folded into lesson 11's closing, since it is real synthesis content, not a pitch — distinguished explicitly from the excluded pitch/logistics slides rather than dropping the whole Q&A section as one block."
    gate: "direct read of every excluded slide's actual content, this session, before excluding it; direct comparison against SOW-11's own product-pitch-exclusion precedent language"
  - claim: no-oversized-catch-all-lessons-this-rev-defect-sow-15-caught-checked-for-and-not-found
    state: SHIPPED
    commit: "profrod-site@9a3dccd"
    check: "Per SOW-15's own caught-and-fixed defect (two catch-all lessons at 1668/1790 lines, ~5x typical), checked line counts across all 11 staged files before finalizing: range 73-220 lines (min: lesson 10, 'The Organizational Axis,' a genuinely short but single-themed Part 06 section; max: lesson 03, 'The Two Axes and the 2x2 Quadrant'). No file approaches the 5x-typical-size defect shape SOW-15 caught. Word-count sizing was done BEFORE building the regroup script (Part 03 and Part 05's raw word counts, once appendix content is redistributed to its true home per the deck's own INSERT markers, were 2993 and 3551 words respectively — both roughly 2x a single lesson's healthy size), which is why lessons 3/4 and 7/8/9 were split from what would otherwise have been two oversized catch-alls, avoiding the defect proactively rather than catching it after a first draft, unlike SOW-15's own sequence."
    gate: "word-count-per-Part measurement (including appendix redistribution) done BEFORE the regroup script was written, this session; line-count check across all 11 staged files, this session, both console-printed by the build script and independently re-read"
  - claim: brief-stub-shape-verified-parses-clean-all-11-files-matches-precedent-canon
    state: SHIPPED
    commit: "profrod-site@9a3dccd"
    check: "All 11 files carry the tool's own brief-stub field list verbatim (source, target, door, thesis, misconception, receipts, keyword, lineage, blocks, not-this — all unfilled) plus a source_week/source provenance pair naming the exact slide indices each lesson traces to (not a schema field, a recon breadcrumb, same convention SOW-15 used). node script requiring gray-matter and parsing all 11 files in a loop, checking for all 11 required brief-stub fields -> '11/11 parse clean with all brief-stub fields.'"
    gate: "direct gray-matter parse of all 11 staged files in a loop, this session, checked against the full required-field list"
  - claim: pre-commit-content-lint-gate-and-make-verify-both-confirmed-green-staged-committed-not-pushed
    state: SHIPPED
    commit: "profrod-site@9a3dccd"
    check: "node scripts/lint-content.mjs --staged -> '✓ content-lint: no staged content markdown' both before and after git add, confirming RULING-049(c)'s _staging exemption holds for this new course path too. make verify -> full green, 132 pages built (same count as before this rev's commit, confirming _staging content correctly excluded from the live build), ending 'verify complete — safe to deploy.' Committed (9a3dccd, 11 files, 1727 insertions, message names both the tool-pathology finding and the duplicate-content finding). NOT pushed, NOT merged, NOT rebased. Judgment: committing rather than staged-only in the working tree is correct here — the deck-split/scaffold work itself is authorized regardless of how the escalation below resolves (even a re-scoped Course D draws from the same source slides), matching SOW-11/SOW-15's own reasoning; only brief-completion (the next pipeline step, NOT done this rev) actually depends on the escalation's answer."
    gate: "lint-content.mjs --staged and make verify, both run this session against the real repo state, both before and after commit; git log/git status post-commit"
  - claim: scope-fence-held-zero-touch-to-any-shipped-course-zero-touch-outside-content-courses-zero-touch-to-quackslides
    state: SHIPPED
    commit: "n/a — read-only verification against this rev's own single commit"
    check: "git diff --cached --name-only before commit, and git status after: only content/courses/_staging/two-architectures/lessons/*.md (11 files) touched. Zero changes to why-agents-fail/, claude-code-for-business/, agentic-workflows-with-claude/, or tools-memory-and-multi-agent-systems/ (confirmed by the same diff — none of those paths appear). quackslides/ never edited (read-only throughout; the regroup script only reads via readFileSync, confirmed by direct code read)."
    gate: "git diff --cached --name-only and git status, this session, against the rev's own single commit"
---

# COURSE-MIGRATION SOW-19 — Course D deck-split and thematic regroup; 11 lessons staged; a scope-revising finding escalated

**Created:** 2026-08-17 · **Status:** `RULING-REQUESTED` (one open item — see below; the
deck-split/scaffold work itself is `SHIPPED`, not blocked) · **Supersedes:** `SOW-18`.

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s4 pipeline step 1), `COURSE-MIGRATION-
SOW-1-inventory-and-course-map.md` (§1 row 9, §2 Course D proposal — the characterization this
rev found needs correction), `RULING-047-course-map-approved.md` (the six-course map, Course D
fourth in the ratchet order), `RULING-051-pilot-closed-ratchet-opens-on-course-a.md` (§3's
standing duplicate-content cross-check requirement), `RULING-055-the-ownership-fence-and-the-
named-case-study-reconciled-operator-directed.md` (the citation-vs-adjacency test applied
directly to this rev's own Rasa CALM material, per the spawn's own instruction), `RULING-052`/
`RULING-054` (the named-case-study precedent this rev's Rasa CALM lesson relies on and would
duplicate), `COURSE-MIGRATION-SOW-11`/`COURSE-MIGRATION-SOW-15` (the deck-split-over/under-split
precedent, the reuse-not-reimplement regroup methodology, and the product-pitch-exclusion
precedent, all followed here).

## WHAT THIS REV DOES

Charter s4 step 1 (deck-split) and its immediate follow-on (per-lesson scaffold + brief stub)
against Course D's source. Stops there — no brief completion, no content-author, no
content-editor, no content-lint on lesson bodies, matching `SOW-11`'s and `SOW-15`'s own scope
fence exactly, per the spawn's own explicit instruction to stop after this step. Does not touch
`why-agents-fail/`, `claude-code-for-business/`, `agentic-workflows-with-claude/`, or
`tools-memory-and-multi-agent-systems/` (verified: `git diff` shows no changes to any of those
paths).

## SOURCE, RE-VERIFIED ON DISK — AND ONE CORRECTION TO SOW-1'S OWN CHARACTERIZATION

Per `SOW-1 §1` row 9 (not re-derived, cited directly): `two_architectures_one_day` was
characterized as a "one-day variant" of `two_architectures` — the same core comparison, shorter.
**Direct full reading this session (both files, in full, not sampled) found this wrong.**
`two_architectures/slides.md` (100 slides, the spine, used as Course D's sole source below) is
"The Two Axes of Agent Engineering" — the application/implementation axes, the 2×2, Sarah's
triage system. `two_architectures_one_day/slides.md` (765 lines) is a **different talk
entirely** — "Harness Engineering — How to make your eLab AI project actually ship," delivered
to a named CDTM eLab cohort (three specific student teams addressed by name throughout), teaching
the ticket-and-manifest/summary-not-raw/human-in-the-loop/build-harness-first four-pattern
material. Cross-checked directly against `cdtm-saturday/slides.md` (Course A's own primary
source): near-verbatim matching language ("No manifest, no success," "the harness is the
project," identical four pattern names in identical order). Cross-checked against the
already-shipped `why-agents-fail` lesson 04: the same four patterns, same names, same order,
already live on `origin/main`. **`two_architectures_one_day` is excluded from Course D's source
scope entirely** — not a length-variant, a compressed derivative of Course A's own material
delivered to a non-transferable audience. Named here plainly since it corrects a Master-authored,
operator-approved course-map document (`SOW-1`, blessed by `RULING-047`).

## THE DECK-SPLIT OVER-SPLIT AND UNDER-SPLIT, BOTH REJECTED, SAME PATHOLOGY AS SOW-3/11/15

Ran `deck-split.mjs` for real against both source files (scratchpad output, never committed).
**`two_architectures` under-splits**: 11 raw H1 groups from 100 slides, several severely
oversized ("Part 05" = 22 slides, "Appendix" = 21 slides) — the same pathology `SOW-15` found on
`week01/03/04`. **`two_architectures_one_day` over-splits**: 30 raw groups from ~30 slides —
near-total slide-per-lesson, the same pathology `SOW-11` found on `cdtm-saturday` and `SOW-15`
found on `week05`. Root cause identical to every prior rev's own finding: `groupSlides()`'s
H1-only rule is sound by its own contract; this deck family's H1 usage just doesn't track
lesson-theme boundaries in either direction. Not a tool bug.

## OUTPUT: 11 LESSON SCAFFOLDS STAGED AND COMMITTED, FROM `two_architectures` ALONE

`content/courses/_staging/two-architectures/lessons/` — 11 files, built by reading the deck's
own H2 sub-heading structure **and its own "INSERT AFTER"/"INSERT BEFORE" markers**, which name
exactly which "Part" each appendix slide (the deck's own "Extended Material for the 90-minute
version") belongs to — the deck author had already done this thematic mapping; this rev applied
it rather than re-deriving it blind:

1. **The Question Nobody Asks Before Building** (Part 01, intro/framing)
2. **The Anatomy Every Agent Shares** (Part 02 + token-snowball/context-rot/three-definitions
   appendix inserts)
3. **The Two Axes and the 2×2 Quadrant** (Part 03's axis/orthogonality/2×2 core + appendix
   "what quadrants feel like"/"migration pattern")
4. **Two Named Architectures: the Claw Family and Rasa CALM** (Part 03's Claws/CALM detail +
   appendix Claw-ecosystem/why-OpenClaw-exists/CALM-gives/CALM-doesn't-give)
5. **Sarah's Triage System: One Brief, Four Quadrants** (Part 04 in full)
6. **Designing the Handoff Between Quadrants** (appendix handoff/state/layered-hybrid/graduated-
   autonomy)
7. **The Cost of Stochastic Planning** (Part 05's structural argument + Evidence 1-4)
8. **Hardening the Stochastic Quadrant** (Part 05's engineering-disciplines-differ + appendix
   trifecta-applied-to-Sarah/hardening-checklist/rug-pull)
9. **Evaluation Engineering Across Both Quadrants** (Part 05's eval intro + appendix eval-
   starting-point/LLM-as-judge/three-eval-loops/model-selection)
10. **The Organizational Axis** (Part 06 in full)
11. **Closing: Exercises, Further Reading, and the Questions We Get** (Part 05's closing +
    substantive Q&A content, kept distinct from the excluded pitch/logistics slides + appendix
    exercises/further-reading)

Built by a one-off regroup script (scratchpad-only, gitignored `profrod-site/tmp/`, never
committed, per `SOW-3`/`SOW-11`/`SOW-15`'s own precedent) importing `splitSlides`/`extractNotes`
**unchanged** from `deck-split.mjs`. Slide-count conservation asserted programmatically before
any file was written — 94 of 100 slides used across the 11 lessons, 6 explicitly excluded, script
throws on any slide neither used nor excluded or claimed twice. **No oversized catch-all
lessons** (73-220 lines across all 11) — the `SOW-15` defect (two lessons at ~5x typical size)
was avoided proactively this rev by measuring per-Part word counts, including appendix
redistribution, *before* writing the regroup script, rather than catching an oversized lesson
after a first draft.

## SIX EXPLICIT EXCLUSIONS, EACH NAMED WITH A REASON

Slide 64 (a Toloka/OpenClaw red-teaming promo embedded mid-Part-05, with a promo code); slide 68
("Our next steps" — Hello Rasa/Nebius Academy/AI Product Engineer/Toloka promo block plus a Rasa
DevRel contact line, same disposition as `SOW-11`'s own Archetype B closing-pitch exclusion);
slides 67/69/72 (bare section-title slides — Wrap-up, Q&A, Appendix — with no content of their
own); slide 99 (a deck-authoring meta-note on how to run the 90-minute version, not
audience-facing). **The substantive Q&A content (slides 70-71) was kept**, folded into lesson
11's closing — real applied questions about the quadrant framework, not a pitch, distinguished
explicitly from the excluded slides rather than dropping the whole Q&A section as one block.

## THE ESCALATION: A FINDING THAT REVISES AN APPROVED COURSE MAP, NOT A WITHIN-REV SLIDE CALL

Per `RULING-051 §3`'s standing duplicate-content cross-check, a thorough search (all four shipped
courses, `content/articles/`, `content/notes/`) against Course D's eight core themes found real,
substantive, near-verbatim overlap — independently verified against the actual cited files, not
trusted from the search alone:

- **Theme 1 (application axis — headless automator vs. conversational co-worker)**: already
  taught in full in `tools-memory-and-multi-agent-systems` lesson 01, using the *same two
  reference systems* (PyNanoClaw / Voice Rasa Agent) Course D's own Part 03 would reuse (Claw
  family / Rasa). Lesson 01's own diagram is captioned "PyNanoClaw — headless automator" vs.
  "Voice Rasa Agent — conversational co-worker."
- **Theme 2 (implementation axis — who decides what happens next)**: the underlying distinction
  is taught in full in the same course's lesson 05, though not labeled "stochastic vs.
  deterministic."
- **Theme 6 (Rasa CALM vs. the Claw family as named architecture examples)**: `tools-memory-and-
  multi-agent-systems` lesson 05 already teaches CALM's Command Generator / Flows / Domain
  pipeline directly as a `RULING-054`-cleared named case study; `why-agents-fail` lesson 09 is a
  full separate named case study of the same architecture.

**Genuinely new and not duplicated**: the 2×2 quadrant itself (nothing on the site crosses the
two axes into a framework), Sarah's specific four-layer decomposition, MCP-token-cost and
skill-marketplace-risk specifics, a cross-quadrant evaluation framework with LLM-as-judge
pitfalls, and team/org structure varying by quadrant.

**Why this is escalated rather than resolved with a lean, unlike the six exclusions above**: this
finding is not a within-rev "which slides feed which lesson" call (the shape `SOW-11`/`SOW-15`
already established stream authority to make without a ruling). It revises a Master-authored,
operator-approved course map (`RULING-047`) on the basis of a finding that map's own author
didn't have — `SOW-1` proposed Course D's shape without having read either source file in full.
Proceeding to brief-completion exactly as originally scoped risks shipping lessons that read as a
rerun to anyone who has taken `tools-memory-and-multi-agent-systems`. This session's own lean, if
asked: **proceed to brief-completion on all 11 staged lessons, but require each of lessons 1-4
(and to a lesser extent lesson 5, which reuses the same two named systems) to explicitly
cross-link and differentiate from the already-shipped material rather than re-teach it from
scratch** — Course D's own reason to exist is the *synthesis layer* (the 2×2 itself, the
four-layer decomposition, the org/eval material), not a second telling of the two axes
individually. This is a lean, not a decision this stream is positioned to make unilaterally,
given it revises an operator-approved map.

## THE RASA CALM MATERIAL: CITATION SHAPE CONFIRMED DIRECTLY, `RULING-055`'S TEST APPLIED

Per the spawn's own instruction to apply `RULING-055`'s citation-vs-adjacency test directly
rather than re-escalate an identical shape: lesson 4's Rasa CALM and Claw-family content is named
and credited (both systems named by name, architecture-level detail, zero product-pitch or
licensing language present) — the same citation shape `RULING-055` cleared for Course B lesson
05. No new escalation on the ownership-fence question itself. The escalation above is a
**different** question (scope/duplication against already-shipped content), not the Rasa fence.

## `MAKE VERIFY` AND CONTENT-LINT GATES: BOTH GREEN

`node scripts/lint-content.mjs --staged` → `✓ content-lint: no staged content markdown`, both
before and after `git add`, confirming `RULING-049(c)`'s `_staging` exemption holds for this new
course path. `make verify` → full green, 132 pages built (same count as before this rev's
commit, confirming `_staging` content stays correctly out of the live build), closing line
`verify complete — safe to deploy`. Committed (`profrod-site@9a3dccd`, 11 files, 1727 insertions).
**Not pushed, not merged, not rebased.**

## SCOPE FENCE HELD

`git diff --cached --name-only` before commit and `git status` after: only the 11 new
`content/courses/_staging/two-architectures/lessons/*.md` files touched. Zero changes to
`why-agents-fail/`, `claude-code-for-business/`, `agentic-workflows-with-claude/`, or
`tools-memory-and-multi-agent-systems/`. `quackslides/` never edited (read-only throughout).

## WHAT THIS REV DOES NOT DO

No brief completed. No lesson authored. No content-editor or content-lint run against lesson
bodies. No push, merge, or rebase of `profrod-site`. **No resolution of the escalation above** —
named and staged, not adjudicated. Per the spawn's own stop condition, this rev stops here
regardless of the escalation's eventual answer: brief-completion, authoring, editing, and lint
for Course D are explicitly left for a fresh spawn.

## RECEIPT

`resolved_by: "ruling: RULING-056"` — `RULING-056` (2026-08-17) adopts this rev's own lean as
the ruling: brief-completion proceeds on all 11 staged lessons, Course D is not cut or merged,
and lessons 1-5's cross-link/differentiation requirement against already-shipped material is
made BINDING rather than optional guidance. Landed in the same batch as the ruling, per the
RULING-045 receipt-gap lesson.

## CHANNEL AUDIT

All findings — the source re-verification and the `SOW-1` correction, the deck-split
over/under-split results, the full 11-lesson build with its conservation assertion, the six named
exclusions, the duplicate-content cross-check and its independent verification against the actual
cited files, the citation-vs-adjacency application to lesson 4, and the full gate/scope
verification — are filed here in full, not left in a sub-agent transcript or summarized only in
chat.

— `course-migration` stream, 2026-08-17.
