---
sow: course-migration
project: profrod-site
rev: a
n: 21
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 20
lifecycle: DECISION-RECORD
requested_by: "spawn message, course-migration seat, this session, citing RULING-047's map, RULING-051's ratchet order, and COURSE-MIGRATION-SOW-20's confirmation that Course D shipped in full — charter s4 step 1 only (deck-split + scaffold + brief-stub) on Course E, per the ratchet"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: 427002b
issue_first: true
status: PROGRESS
done_when: "A fresh spawn completes briefs for all 10 staged Course E lessons (thesis/misconception/receipts/keyword/lineage/blocks/not-this filled), with lessons 02/07/10 specifically satisfying the binding cross-link requirements this rev left in their not-this fields (verified directly in the completed brief text, not trusted from a self-report) before content-author drafts any lesson body — checked via: gray-matter parse of all 10 files showing every required field non-empty, plus direct read confirming the three flagged lessons name their cross-link target lesson explicitly."
restaufwand: "Brief-completion, content-author drafting, content-editor FORCE pass (including a render check per RULING-051 s2's standing addition), content-lint loop to the >=90 avg publish target, and move-to-live for all 10 Course E lessons — explicitly deferred to a fresh spawn per this rev's own stop condition, matching every prior deck-split rev's fence."
ledger:
  - claim: tool-location-and-inbox-verified-fresh-this-session-matching-disk-not-assumed-from-spawn
    state: FINDING
    commit: "n/a — read-only tool discovery"
    check: "zeo --locate/--inbox course-migration, this session: chain dir confirmed, latest SOW-20 (status SHIPPED, resolved_by RULING-056), YOUR NEXT n:21 supersedes:20 — matching disk exactly, matching the spawn message's own account. Inbox: 0 truly open, SOW-1 answered-by-ruling (RULING-047, already known, cited)."
    gate: "zeo --locate / zeo --inbox, this session, both run before reading any other file"
  - claim: course-d-final-state-confirmed-shipped-per-sow-20-before-starting-course-e
    state: FINDING
    commit: "n/a — read-only verification"
    check: "Read COURSE-MIGRATION-SOW-20 in full: Course D (two-architectures) shipped in full this same day — 11 lessons live at content/courses/two-architectures/, content-lint avg 90 (min 88, max 93), make verify green, 144 pages built. Confirms the spawn message's own account of 'four of six mapped courses now fully shipped and live' is accurate, not assumed."
    gate: "direct read of COURSE-MIGRATION-SOW-20, this session, before any Course E work began"
  - claim: course-e-source-lineage-verified-not-trusted-from-sow-1-characterization-alone-genuine-same-lineage-confirmed
    state: FINDING
    commit: "n/a — read-only source, quackslides/ never a work_repo"
    check: "SOW-1 s1/s2 characterized #10/#18/#19 (voice-agents-not-chatbots, why-voice-ai-2, why-voice-ai-og) as 'one lineage, three drafts collapsed to one,' picking voice-agents-not-chatbots as the most-complete draft. Per this session's own standing instruction (SOW-19 found an identical-shape SOW-1 characterization WRONG for two_architectures_one_day — treat every SOW-1 claim as a hypothesis, not a fact), dispatched a foreground research agent to read all three files in FULL (1247 + 1953 + 1071 = 4271 lines, not sampled) rather than trust the inventory. VERDICT, independently confirmed: genuine same-lineage draft evolution — identical thesis slide verbatim across all three ('Voice is not text with audio glued on'), identical bio slide (Rasa DevRel byline present and INTACT in all three, never genericized — a fact worth flagging: no de-vendoring has happened at any point in this lineage), identical core failure examples reused near-verbatim (ASR phone-number endpointing, yes/backchannel two-tier classifier, Air Canada pullquote, the four-incident public-failures timeline). Line-count non-monotonicity (og 1247 < v2 1953 > final 1071) resolved directly: scope grew monotonically (4 failures -> 6 failures -> 6 failures) but final was edited DOWN in verbosity for a live-demo/TMLS-2026 delivery format (democue slides, make script-NN cues), not a shorter draft of a smaller talk. SOW-1's pick of voice-agents-not-chatbots as primary source CONFIRMED correct (most complete failure taxonomy, freshest polish signal — 'Rasa · TMLS 2026' cover vs the other two's generic 'Rasa · 2026' — and a documented RUN-OF-SHOW note indicating an actual delivered script, not just a draft)."
    gate: "foreground research-agent dispatch, this session, reading all three source files in full; independently corroborated by this session's own direct read of the full primary source file (all 1071 lines, via two Read calls, offset 0 and 400 and 800) before any regroup work began"
  - claim: primary-source-slide-count-confirmed-by-direct-node-script-not-trusted-from-agent-report-alone
    state: FINDING
    commit: "n/a — read-only measurement"
    check: "The research agent's own slide count (39) for voice-agents-not-chatbots/slides.md was independently re-derived this session via a direct node script using deck-split.mjs's own unmodified splitSlides() function (gray-matter frontmatter strip + \\n---\\n split) rather than trusted from the agent's own manual `---` grep count. Result: 39 slides, matching the agent's own count exactly — cross-verified, not merely repeated."
    gate: "direct node script run against the source file, this session, using deck-split.mjs's own splitSlides import"
  - claim: mechanical-deck-split-over-split-confirmed-same-pathology-every-prior-rev-found-not-a-tool-bug
    state: FINDING
    commit: "n/a — scratchpad-only tool run, never committed"
    check: "Ran deck-split.mjs for real against the primary source (scratchpad output to /private/tmp/.../deck-split-e/, never committed). Result: 26 raw H1 groups from 39 slides — near slide-per-lesson, the same over-split pathology SOW-11 found on cdtm-saturday (130-from-130), SOW-15 found on week05 (391-from-399), and SOW-19 found on two_architectures_one_day (30-from-30). Root cause confirmed identical to every prior finding: this deck uses an H1 on nearly every failure-title/section-divider/democue slide (Marp's own _class markers separate from H1 usage), so groupSlides()'s H1-only rule fragments far below real lesson-theme boundaries. Not a tool bug — deck-split.mjs's own code was read this session and is unchanged; the tool's contract (H1 = new lesson) is sound, this deck family just doesn't follow it."
    gate: "direct code read of deck-split.mjs (unchanged) + a real scratchpad-output run against the actual source file, this session"
  - claim: no-internal-insert-after-style-markers-found-in-this-deck-confirmed-directly-thematic-map-hand-authored-from-section-structure-instead
    state: FINDING
    commit: "n/a — a negative finding from direct reading"
    check: "Per the spawn's own instruction to check for two_architectures-style 'INSERT AFTER' internal markers before inventing an original thematic map: grepped the primary source (and the research agent independently grepped all three lineage files) for INSERT AFTER/INSERT BEFORE/TODO/FIXME/[MOVE/[REORDER/SECTION MARKER — zero hits in any of the three files. This deck family carries no internal reorg scaffolding of that shape. The thematic map below was instead built from the deck's OWN section-divider structure (_class: section, _class: failure-title, _class: democue slides), which IS present consistently and does mark real theme boundaries (each of the 6 named failures gets its own failure-title divider slide; live-demo cues bound each failure's own close) — read and applied directly, not invented from a blind heuristic."
    gate: "direct grep for INSERT/TODO/FIXME/MOVE/REORDER/SECTION-MARKER patterns against the primary source, this session; corroborated by the research agent's own identical grep against all three lineage files, independently"
  - claim: ten-lesson-thematic-regroup-staged-slide-count-conserved-programmatically-before-any-write
    state: SHIPPED
    commit: "profrod-site@427002b"
    check: "find content/courses/_staging/voice-agents-not-chatbots/lessons -type f | wc -l -> 10. Built via a one-off regroup script (scratchpad-only, gitignored profrod-site/tmp/, never committed, per SOW-3/11/15/19's own precedent) importing splitSlides/extractNotes UNCHANGED from deck-split.mjs; only groupSlides() replaced with a hand-authored map keyed to the deck's own section/failure-title/democue divider slides (read directly from all 39 slides' own _class markers and content, this session, via two full-file Read passes covering the entire 1071-line source). BEFORE any file written, the script asserts programmatically: every one of the 39 source slides (0-indexed) is claimed by exactly one lesson OR named in an explicit EXCLUDED map with a stated reason — throws on any slide neither used nor excluded, or claimed twice. Console-verified: 'conservation OK: 39 slides, 10 lessons, 2 excluded, 0 unclaimed, 0 double-claimed.' No slide silently dropped."
    gate: "the regroup script's own pre-write assertion (throws on any conservation violation), console-verified this session before any write; post-write find/wc -l"
  - claim: two-explicit-exclusions-named-with-reasons-ruling-055-citation-vs-adjacency-test-applied-directly
    state: SHIPPED
    commit: "profrod-site@427002b"
    check: "2 of 39 source slides excluded, each with a stated reason in the regroup script's own EXCLUDED map: slide 37 ('Why Rasa' — a free-developer-license pitch with its own dedicated QR-code graphic captioned 'Scan to start building,' a 'Try it today' CTA callout; read directly this session, lines 989-1029 of the source) and slide 38 (the closing CTA slide — repo/course QR codes, Rasa-branded signature, 'Get the scripts. Get the course.' framing; deck-authoring/event-logistics, not audience-facing teaching content). RULING-055's citation-vs-adjacency test applied DIRECTLY per the spawn's own instruction (no new escalation for an identical-shape question, matching SOW-19's own precedent for lesson 4's Rasa CALM material): this specific slide-pair IS the adjacency the ownership fence targets (acquisition/lead-gen QR-CTA language), clearly distinguished from the deck's OWN clean, credited technical citations of 'Rasa flows' elsewhere (kept, not excluded, since those are architecture citation not product pitch) — same disposition SOW-11 gave Archetype B's closing-licensing-pitch and SOW-19 gave two_architectures' 'Our next steps' slide."
    gate: "direct read of both excluded slides' actual content (source lines 988-1071), this session, before excluding either; direct comparison against RULING-055's own text and SOW-11/SOW-19's own product-pitch-exclusion precedent language"
  - claim: no-oversized-catch-all-lessons-checked-proactively-before-writing-per-sow-19s-own-proactive-discipline
    state: SHIPPED
    commit: "profrod-site@427002b"
    check: "Per-slide word counts computed via a direct node script (using the source's own splitSlides output) BEFORE the regroup script was finalized, grouped under 11 candidate lesson boundaries first (1460 words for a combined opening-frame group, next-largest 799) — the 1460-word combined group was itself split into two (707 + 753 words) once its own two sub-themes (the 200ms/600ms timing-research grounding vs. the thesis/landscape/taxonomy framing) were read as genuinely separable, arriving at the final 10-lesson map. Post-write line-count check across all 10 staged files: range 48-132 lines (min: lesson 06, 'Failure 04: The Agent Says Goodbye Too Soon,' a genuinely thin single-beat failure with only 3 slides in the source itself; max: lesson 01, 'The Two Numbers Behind Every Voice Failure'). Max/min ratio ~2.75x, well under the 3-5x oversized-catch-all threshold SOW-15 caught reactively and SOW-19 avoided proactively; this rev matched SOW-19's proactive discipline, not SOW-15's reactive one."
    gate: "word-count-per-candidate-group measurement done BEFORE the regroup script was finalized, this session (two node script runs, the second after splitting the oversized combined-opening group); line-count check across all 10 staged files, this session, both console-printed by the build script and independently re-verified via wc -l"
  - claim: brief-stub-shape-verified-parses-clean-all-10-files-matches-precedent-canon-exactly
    state: SHIPPED
    commit: "profrod-site@427002b"
    check: "Checked Course D's OWN original deck-split-only commit (profrod-site@9a3dccd, read directly via git show, not the current post-brief-completion state of the same files) to confirm the exact brief-stub shape to match — unfilled fields with comment placeholders (door/thesis/misconception/keyword/lineage/not-this), empty arrays (receipts/blocks), plus a source_week/source provenance pair. All 10 Course E files built to this exact shape. node script requiring gray-matter and parsing all 10 files in a loop, checking for all 11 required brief-stub fields (source_week/source/target/door/thesis/misconception/receipts/keyword/lineage/blocks/not-this) -> '10/10 parse clean with all brief-stub fields.' Re-run after adding the three cross-link comment blocks (see below) to confirm the edits didn't break frontmatter parsing -> still 10/10 clean."
    gate: "direct git show of Course D's own original SOW-19 commit, this session, to confirm the precedent shape (not assumed from the CURRENT state of those now-brief-completed files, which would have been the wrong precedent); direct gray-matter parse of all 10 staged files in a loop, run twice (before and after the cross-link edits), this session"
  - claim: extractnotes-_class-marker-leakage-found-identical-to-course-ds-own-accepted-precedent-not-a-new-defect
    state: FINDING
    commit: "n/a — a tool-behavior observation, not a defect requiring a fix this rev"
    check: "Spot-read of a staged lesson file found deck-split.mjs's extractNotes() (imported unchanged) treats EVERY HTML comment as a speaker note, including the deck's own Marp _class: X directive comments (e.g. '_class: failure-title' appearing as literal text inside a 'speaker notes, slide N' block) — not just genuine spoken-note prose. Checked whether this was a new defect introduced by this rev's own script: grepped Course D's OWN original SOW-19 commit (profrod-site@9a3dccd) directly and found the IDENTICAL leakage already present there ('_class: title', '_class: divider' inside its own speaker-notes blocks) — confirmed pre-existing, already-accepted tool behavior (the tool's own docstring states the conservative 'every comment is a note' contract deliberately), not a regression this rev introduced. Judged not blocking: this is cosmetic seed-prose noise in an unfilled scaffold, the kind content-author naturally cleans up when drafting the actual lesson body from the seed prose, same as it evidently was for Course D."
    gate: "direct read of a staged Course E file finding the leakage, this session; direct git show of Course D's own original commit confirming identical pre-existing behavior, this session, before concluding this is not a new defect"
  - claim: duplicate-content-cross-check-run-per-ruling-051-s3-against-all-shipped-courses-plus-articles-notes-found-containable-overlap-not-a-scope-revising-fork
    state: FINDING
    commit: "n/a — read-only agent-assisted search against the live work_repo tree, independently reasoned about by this session"
    check: "Dispatched a foreground research agent against all six required locations (why-agents-fail, claude-code-for-business, agentic-workflows-with-claude, tools-memory-and-multi-agent-systems, two-architectures, content/articles/, content/notes/) checking Course E's 10 planned lesson themes for overlap. RESULT, independently read and verified against the actual cited files (not trusted from the agent's own say-so): 7 of 10 themes (turn-taking/ASR-endpointing, backchannel classification, cooperative-cancellation/split-state, premature-goodbye/progressive-control, handoff-envelope, the 200ms/600ms human-timing research, voice-specific eval metrics like p95/false-barge-in-rate) are GENUINELY NEW — confirmed by direct grep for 'cancellation' finding the only site hits are Rasa's own dialogue-flow Conversation Pattern and an unrelated Gartner project-cancellation statistic, not this deck's distributed-systems shared-cancellation-token pattern. 3 of 10 themes have real, confirmed overlap: (1) the cascaded-STT-LLM-TTS-vs-speech-to-speech architecture comparison, already made with the same auditability argument in tools-memory-and-multi-agent-systems lesson 12; (2) Moffatt v. Air Canada, already a named quoted citation in why-agents-fail lessons 02/03/09 (RULING-052-cleared); (3) the four-incident public-failures timeline (Air Canada/McDonald's-IBM/Klarna/Taco Bell), already the SAME four dated headlines in why-agents-fail lessons 01-03's own evidence trio. Rasa CALM itself (named architecture citation) is ALSO already cleared three times over (RULING-052/054/055) — confirmed this is the same citation shape those rulings blessed, not a new ownership question."
    gate: "foreground research dispatch, this session, findings independently cross-checked against the actual cited files (why-agents-fail lessons 01/02/03/09, tools-memory lesson 12, two-architectures lesson 04) via direct grep/read, not taken at face value"
  - claim: overlap-judged-a-within-rev-cross-link-call-not-a-scope-revising-fork-ruling-055-applied-directly-no-new-escalation
    state: FINDING
    commit: "n/a — a judgment call, named per the spawn's own instruction to apply RULING-055's test directly rather than re-escalate identical shapes"
    check: "Compared this finding's shape directly against SOW-19's OWN two escalation-shape precedents: (a) the Rasa-CALM-citation question, which SOW-19 resolved by applying RULING-055 directly without a new escalation (same test, same citation shape here — applied identically, no RULING-REQUESTED needed); (b) the Course-D-core-theme-overlap question, which SOW-19 DID escalate because it revised whether Course D's whole approved theme still held (large parts of an operator-approved course map turned out to already be shipped). THIS rev's overlap is shape (a), not shape (b): only 3 of 10 lessons touch already-shipped ground (not the course's own core, novel material — the 200ms/600ms research, the six-failure taxonomy, all five orchestration patterns, the compliance/eval material are all confirmed new), and in every one of the 3 cases the fix is a cross-link-and-differentiate requirement (same remedy RULING-056 made BINDING for Course D's own lessons 1-5), not a re-scoping of the course itself. Judged NOT to require RULING-REQUESTED — a within-rev judgment call with clear precedent (SOW-11/SOW-15/SOW-19's own product-pitch and slide-inclusion calls), same authority level. Flagged plainly here rather than silently absorbed: the three cross-link requirements are written directly into lessons 02/07/10's own not-this fields as binding constraints for the next spawn's brief-completion work, not left as a loose recommendation in this SOW alone."
    gate: "direct comparison of this finding's shape against SOW-19's own two differently-resolved escalation shapes, this session; the three binding cross-link comments read back after writing to confirm they name the exact target lesson (tools-memory L12, why-agents-fail L02/L03/L09) rather than a vague pointer"
  - claim: pre-commit-content-lint-gate-and-make-verify-both-confirmed-green-staged-committed-not-pushed
    state: SHIPPED
    commit: "profrod-site@427002b"
    check: "node scripts/lint-content.mjs --staged -> '✓ content-lint: no staged content markdown', confirming RULING-049(c)'s _staging exemption holds for this new course path too. make verify -> full green, 144 pages built (same count as Course D's own post-move baseline, confirming _staging content correctly excluded from the live build), ending 'verify complete — safe to deploy.' Committed (427002b, 10 files, 884 insertions, by explicit pathspec: content/courses/_staging/voice-agents-not-chatbots/lessons/ only). git status confirmed clean immediately after. NOT pushed, NOT merged, NOT rebased (mechanically denied to this stream regardless)."
    gate: "lint-content.mjs --staged and make verify, both run this session against the real repo state, before commit; git status/git log post-commit, this session"
  - claim: scope-fence-held-zero-touch-to-any-shipped-course-zero-touch-outside-content-courses-zero-touch-to-quackslides
    state: SHIPPED
    commit: "n/a — read-only verification against this rev's own single commit"
    check: "git log --stat against 427002b: only content/courses/_staging/voice-agents-not-chatbots/lessons/*.md (10 files) touched. Zero changes to why-agents-fail/, claude-code-for-business/, agentic-workflows-with-claude/, tools-memory-and-multi-agent-systems/, or two-architectures/ (confirmed by the same diff — none of those paths appear). quackslides/ never edited (read-only throughout; both the research agent's own reads and this session's own direct Read calls, plus the regroup script's readFileSync, confirmed read-only by direct code inspection of the regroup script before running it). git status clean immediately after commit; git status showed 'ahead of origin/main by 1 commit' — no push attempted."
    gate: "git log --stat against 427002b, this session; git status before and after commit, this session"
---

# COURSE-MIGRATION SOW-21 — Course E deck-split and thematic regroup; 10 lessons staged, containable overlap flagged with binding cross-links, no escalation needed

**Created:** 2026-08-17 · **Status:** `WORKING` · **Supersedes:** `SOW-20`.

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s4 pipeline step 1), `COURSE-MIGRATION-
SOW-1-inventory-and-course-map.md` (§1 rows 10/18/19, §2 Course E proposal — verified, not
merely trusted, this rev), `RULING-047-course-map-approved.md` (the six-course map, Course E
fifth in the ratchet order), `RULING-051-pilot-closed-ratchet-opens-on-course-a.md` (§3's standing
duplicate-content cross-check requirement), `RULING-055-the-ownership-fence-and-the-named-case-
study-reconciled-operator-directed.md` (the citation-vs-adjacency test applied directly, twice, in
this rev — once to the excluded pitch slides, once to the Rasa CALM/Air-Canada citation overlap),
`RULING-056-course-d-proceeds-as-synthesis-layer-differentiation-required.md` (the binding
cross-link-not-reteach remedy this rev applies to its own 3 overlapping lessons, by the same
shape), `COURSE-MIGRATION-SOW-11`/`SOW-15`/`SOW-19` (the deck-split over/under-split precedent, the
reuse-not-reimplement regroup methodology, the product-pitch-exclusion precedent, and the
proactive-oversized-lesson-check discipline, all followed here), `COURSE-MIGRATION-SOW-20` (Course
D's final shipped state, confirmed before this rev began).

## WHAT THIS REV DOES

Charter s4 step 1 (deck-split) and its immediate follow-on (per-lesson scaffold + brief stub)
against Course E's source. Stops there — no brief completion, no content-author, no
content-editor, no content-lint on lesson bodies, matching `SOW-11`/`SOW-15`/`SOW-19`'s own scope
fence exactly, per the spawn's own explicit instruction to stop after this step. Does not touch
`why-agents-fail/`, `claude-code-for-business/`, `agentic-workflows-with-claude/`,
`tools-memory-and-multi-agent-systems/`, or `two-architectures/` (verified: `git log --stat` shows
no changes to any of those paths).

## SOURCE, VERIFIED ON DISK — SOW-1'S CHARACTERIZATION CONFIRMED CORRECT THIS TIME

Per the spawn's own instruction (treat every `SOW-1` characterization as a hypothesis, matching the
discipline that found `SOW-1` WRONG about `two_architectures_one_day`): dispatched a foreground
research agent to read all three lineage files **in full** (1247 + 1953 + 1071 = 4271 lines) rather
than trust `SOW-1`'s "three drafts collapsed to one" call. **Unlike Course D's finding, this one
holds up**: genuine same-lineage draft evolution, confirmed by identical thesis-slide language,
identical (never-genericized) Rasa-DevRel bio slide across all three drafts, and near-verbatim
reuse of the same core failure examples. The line-count non-monotonicity (og 1247 < v2 1953 > final
1071 lines) initially looked suspicious — resolved directly: the talk's *scope* grew monotonically
(4 failures → 6 failures → 6 failures) while its *verbosity* did not, because the final draft was
edited down for a live-demo/TMLS-2026 delivery format. `voice-agents-not-chatbots` (39 slides,
independently re-counted via a direct node script using `deck-split.mjs`'s own `splitSlides`,
matching the research agent's own count exactly) is confirmed the correct primary source.

**One fact worth flagging for the next spawn**: none of the three drafts ever stripped the Rasa
DevRel byline — de-vendoring the bio slide is a required editing step regardless of which draft was
picked, not something this lineage already did partway.

## THE DECK-SPLIT OVER-SPLIT, SAME PATHOLOGY EVERY PRIOR REV FOUND

Ran `deck-split.mjs` for real against the primary source (scratchpad output, never committed).
**26 raw H1 groups from 39 slides** — near slide-per-lesson, the same pathology `SOW-11` found on
`cdtm-saturday`, `SOW-15` found on `week05`, and `SOW-19` found on `two_architectures_one_day`. Root
cause identical to every prior finding: this deck uses an H1 on nearly every failure-title/
section-divider/democue slide (Marp's own `_class` directive, separate from H1 usage), so
`groupSlides()`'s H1-only rule fragments far below real lesson-theme boundaries. Not a tool bug —
`deck-split.mjs`'s own code was read this session and is unchanged.

**No internal "INSERT AFTER"-style markers found** (checked directly, per the spawn's own
instruction to look before inventing an original map) — zero hits for `INSERT AFTER`/`TODO`/`FIXME`/
`[MOVE`/`[REORDER`/`SECTION MARKER` across all three lineage files. This deck family's own thematic
scaffolding instead lives in its **section-divider slide structure** (`_class: section`,
`_class: failure-title`, `_class: democue`) — read directly and applied, not invented blind.

## OUTPUT: 10 LESSON SCAFFOLDS STAGED AND COMMITTED

`content/courses/_staging/voice-agents-not-chatbots/lessons/` — 10 files, built by reading all 39
slides directly (two full-`Read` passes covering the entire 1071-line source) and grouping by the
deck's own divider-slide structure:

1. **The Two Numbers Behind Every Voice Failure** (slides 0-6: the 200ms/600ms human-timing
   research, "humans predict, don't react," industry latency stat, live demo 1)
2. **The Thesis, the Landscape, and the Six Failures** (slides 7-10: "voice is not text with audio
   glued on," cascaded vs. speech-to-speech, the six-failures-five-patterns overview)
3. **Failure 01: Turn-Taking** (slides 11-13)
4. **Failure 02: Backchannels** (slides 14-16)
5. **Failure 03: Split State / Cooperative Cancellation** (slides 17-19)
6. **Failure 04: Premature Goodbye** (slides 20-22)
7. **Failure 05: Spoken Hallucination** (slides 23-26, includes the Air Canada pullquote)
8. **Failure 06: Handoff Amnesia** (slides 27-29)
9. **Know It, Comply, Evaluate** (slides 30-33: EU AI Act, FCC TCPA, deepfake fraud, voice-specific
   eval metrics, live demo 4)
10. **Five Patterns, and You Own All Five** (slides 34-36: public-failures timeline, patterns
    recap, core takeaway)

Built by a one-off regroup script (scratchpad-only, gitignored `profrod-site/tmp/`, never
committed, per `SOW-3`/`SOW-11`/`SOW-15`/`SOW-19`'s own precedent) importing `splitSlides`/
`extractNotes` **unchanged** from `deck-split.mjs`. Slide-count conservation asserted
programmatically before any file was written — 34 of 39 slides used across the 10 lessons, 2
explicitly excluded, script throws on any slide neither used nor excluded or claimed twice.

**No oversized catch-all lessons** (48-132 lines across all 10, ~2.75x max/min ratio) — per-slide
word counts were measured before finalizing the map, exactly `SOW-19`'s own proactive discipline: an
initial 11-way candidate grouping showed one combined-opening group at 1460 words (vs. next-largest
799), which was itself split into two genuinely separable sub-themes rather than shipped oversized.

## TWO EXPLICIT EXCLUSIONS, RULING-055's TEST APPLIED DIRECTLY

Slide 37 ("Why Rasa" — a free-developer-license pitch, its own dedicated QR-code graphic captioned
"Scan to start building," a "Try it today" CTA) and slide 38 (the closing CTA slide — repo/course
QR codes, Rasa-branded signature, "Get the scripts. Get the course." framing). Applying
`RULING-055`'s citation-vs-adjacency test directly (no new escalation, per the spawn's own
instruction): this specific slide-pair IS the adjacency the ownership fence targets — clearly
distinct from the deck's own clean, credited technical citations of "Rasa flows" elsewhere, which
were kept. Same disposition `SOW-11` gave Archetype B's closing-licensing-pitch and `SOW-19` gave
`two_architectures`' "Our next steps" slide.

## A TOOL-BEHAVIOR NOTE, NOT A NEW DEFECT: `_CLASS` MARKER LEAKAGE INTO SEED-PROSE NOTES

`extractNotes()` (imported unchanged) treats every HTML comment as a speaker note, including the
deck's own `<!-- _class: X -->` directive comments — these leak into the scaffold's seed-prose
"speaker notes" blocks as literal text (e.g. `_class: failure-title` appearing mid-note). Checked
whether this rev's own script introduced this: **it did not** — `git show`'d Course D's own original
`SOW-19` commit directly and found the identical leakage already present there (`_class: title`,
`_class: divider`), confirming this is pre-existing, already-accepted tool behavior (the tool's own
docstring states its "every comment is a note" contract is deliberately conservative), not a
regression. Judged non-blocking: cosmetic seed-prose noise a content-author pass naturally cleans up.

## DUPLICATE-CONTENT CROSS-CHECK (RULING-051 §3): CONTAINABLE OVERLAP, NO SCOPE-REVISING FORK

Per `RULING-051 §3`'s standing requirement, dispatched a research agent against all six locations
(all four shipped courses plus `two-architectures`, plus `content/articles/` and `content/notes/`)
checking Course E's 10 planned themes. **7 of 10 are genuinely new** (turn-taking/ASR-endpointing,
backchannel classification, cooperative cancellation, premature-goodbye/progressive-control,
handoff-envelope, the 200ms/600ms timing research, voice-specific eval metrics) — independently
confirmed, e.g. the only site hits for "cancellation" are Rasa's own unrelated dialogue-flow pattern
and a Gartner statistic, not this deck's distributed-systems shared-token pattern.

**3 of 10 have real, confirmed overlap**, all citation-shaped, all already cleared by standing
rulings:

- **Cascaded-vs-speech-to-speech architecture** — already made, same auditability argument, in
  `tools-memory-and-multi-agent-systems` lesson 12.
- **Moffatt v. Air Canada** — already a named, quoted citation in `why-agents-fail` lessons 02/03/09
  (`RULING-052`-cleared).
- **The public-failures timeline** (Air Canada/McDonald's-IBM/Klarna/Taco Bell) — the same four
  dated headlines already `why-agents-fail` lessons 01-03's own evidence trio.
- **Rasa CALM itself** as a named architecture citation is also already cleared three times over
  (`RULING-052`/`054`/`055`) — confirmed the same citation shape, not a new ownership question.

**Why this is a within-rev cross-link call, not a `RULING-REQUESTED` escalation, unlike Course D's
own finding**: compared directly against `SOW-19`'s own two differently-resolved precedents. The
Rasa-citation question there was resolved by applying `RULING-055` directly (same test, same shape
here). The Course-D-core-theme-overlap question there WAS escalated, because it revised whether
Course D's whole approved theme still held — large parts of its intended *spine* were already
shipped. Here, only 3 of 10 lessons touch shipped ground, and the course's own novel material (the
timing research, the six-failure taxonomy, all five orchestration patterns, the compliance/eval
material) is confirmed new — no course-theme-level revision, just three lessons needing a
cross-link instead of a fourth retelling. **Flagged plainly, not silently absorbed**: written
directly into lessons 02, 07, and 10's own `not-this` fields as binding constraints (naming the
exact target lesson each must cross-link to) for the next spawn's brief-completion work, the same
binding-not-optional shape `RULING-056` established for Course D's own lessons 1-5.

## `MAKE VERIFY` AND CONTENT-LINT GATES: BOTH GREEN

`node scripts/lint-content.mjs --staged` → `✓ content-lint: no staged content markdown`, confirming
`RULING-049(c)`'s `_staging` exemption holds for this new course path too. `make verify` → full
green, 144 pages built (unchanged from Course D's own post-move baseline, confirming `_staging`
content stays out of the live build), closing line `verify complete — safe to deploy`. Committed
(`profrod-site@427002b`, 10 files, 884 insertions, by explicit pathspec:
`content/courses/_staging/voice-agents-not-chatbots/lessons/`). **Not pushed, not merged, not
rebased.**

## SCOPE FENCE HELD

`git log --stat` against `427002b`: only the 10 new
`content/courses/_staging/voice-agents-not-chatbots/lessons/*.md` files touched. Zero changes to
`why-agents-fail/`, `claude-code-for-business/`, `agentic-workflows-with-claude/`,
`tools-memory-and-multi-agent-systems/`, or `two-architectures/`. `quackslides/` never edited
(read-only throughout, confirmed by direct code inspection of the regroup script before running it).

## WHAT THIS REV DOES NOT DO

No brief completed. No lesson authored. No content-editor or content-lint run against lesson
bodies. No push, merge, or rebase of `profrod-site`. Course F (`cdtm_thursday`/`reorder_week01`) not
touched this rev — per the spawn's own framing, it stays a later-rev candidate, and this rev's own
session room went entirely into Course E's own deck-split/regroup/cross-check work, matching
`SOW-19`'s own reasoning for not starting Course E within Course D's own rev.

## RECEIPT

No `resolved_by` this rev — no `RULING-REQUESTED` was filed (the overlap finding was resolved
within this stream's own existing authority, applying `RULING-055` directly, matching `SOW-19`'s own
precedent for an identical-shape question). `status: PROGRESS`, not `SHIPPED`, because this rev's
own `done_when` names a follow-on spawn's brief-completion work as the actual completion condition
for Course E's deck-split-to-brief-stub step in the fuller sense the charter's pipeline expects; the
deck-split/scaffold/exclusion/conservation work itself is fully committed and verified — `restaufwand`
names the fresh spawn's job explicitly rather than leaving it implicit.

## CHANNEL AUDIT

All findings — the source-lineage re-verification (confirming, not correcting, `SOW-1` this time),
the slide-count cross-verification, the deck-split over-split result, the internal-marker negative
check, the full 10-lesson build with its conservation assertion, the two named exclusions, the
`_class`-leakage tool-behavior note and its precedent check, the duplicate-content cross-check and
its independent verification against the actual cited files, the escalation-shape comparison against
`SOW-19`'s own two precedents, and the full gate/scope verification — are filed here in full, not
left in a sub-agent transcript or summarized only in chat.

— `course-migration` stream, 2026-08-17.
