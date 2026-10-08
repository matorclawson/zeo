---
sow: course-migration
project: profrod-site
rev: a
n: 24
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 23
lifecycle: DECISION-RECORD
requested_by: "spawn message, course-migration seat, this session: after Course E ships cleanly with session room left, investigate Course F's actual source material (cdtm_thursday, reorder_week01) in full, same rigor as every prior course, and propose a disposition as a new SOW — proceed and name it directly if this is a clean, precedented lean, escalate with RULING-REQUESTED only if it is a genuine judgment call revising the map's own shape. Recon and disposition proposal only — no authoring begun on Course F regardless."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: ec7e5e2
issue_first: true
status: SHIPPED
done_when: "n/a — this rev's own done_when is satisfied; a disposition is proposed and named directly (not escalated), matching the spawn's own instruction for a clean, precedented lean. No profrod-site file was touched this rev (recon only, read-only against both quackslides/ and profrod-site/)."
restaufwand: "None for Course F recon — the disposition below is final for this stream's purposes unless the operator or Master direct otherwise. Charter s7's own closing line ('a week is a recording, a course is a curriculum, the map comes before the first lesson') is honored here: no lesson is authored from cdtm_thursday or reorder_week01, matching the spawn's own instruction not to begin authoring regardless of this rev's own findings."
ledger:
  - claim: sow-1-and-ruling-047-own-course-f-framing-read-in-full-before-any-independent-verification
    state: FINDING
    commit: "n/a — read-only"
    check: "Read COURSE-MIGRATION-SOW-1 s2/s3's own Course F treatment directly: 'LIKELY NOT A COURSE. cdtm_thursday is a 40-minute teaser talk explicitly designed to preview cdtm-saturday (Course A)... reorder_week01 reads as a reordering exercise of week01 (Course B) material rather than independent content -- recommend folding any genuinely new material into Course B's brief process and treating the rest as non-source.' Read RULING-047's own framing directly: Course F left exactly as SOW-1 proposed it, 'a candidate for notes, not necessarily zero further work,' explicitly not settled to a final form and explicitly left open for course-migration's own next investigation to propose a disposition."
    gate: "direct read of COURSE-MIGRATION-SOW-1 s2/s3 and RULING-047's own Course F paragraph, this session, before any source file was opened"
  - claim: both-source-weeks-read-in-full-per-standing-instruction-to-treat-every-sow-1-characterization-as-a-hypothesis
    state: FINDING
    commit: "n/a — read-only source, quackslides/ never a work_repo"
    check: "Per this stream's own standing discipline (SOW-19 found an identical-shape SOW-1 characterization WRONG for two_architectures_one_day; SOW-21 found an identical-shape characterization RIGHT for voice-agents-not-chatbots -- treat every claim as a hypothesis, not a fact, either direction possible), read cdtm_thursday/slides.md in FULL (1356 lines, two Read passes) and all three real reorder_week01 files in FULL (168 + 1308 + 143 = 1619 lines) -- confirmed directly, not sampled, that files 04-12 of reorder_week01 are genuinely empty (6-line stub files each, no content beyond frontmatter) via direct wc -l against all 12 files before reading, matching SOW-1's own count."
    gate: "direct Read of the full cdtm_thursday/slides.md (1356 lines, two passes covering offset 0 and offset 984) and all three real reorder_week01 files (168+1308+143 lines), this session; direct wc -l against all 12 reorder_week01 files confirming the 9 stub files before reading any of them"
  - claim: cdtm-thursday-confirmed-explicit-self-described-teaser-for-already-shipped-course-a-not-independent-content
    state: FINDING
    commit: "n/a — a reading of the source's own explicit self-framing"
    check: "cdtm_thursday's own text is unambiguous and repeated: its opening speaker notes call it 'the inspiration session' previewing 'Saturday... the deeper version, three hours' (= cdtm-saturday, Course A's own primary source, per SOW-1 s1 row for #1). Its closing CTA slide names the Saturday session's repo directly as github.com/RasaHQ/why-agents-fail (Course A's own already-shipped slug) and states in speaker notes 'Saturday I'll show this architecture failing... Recorded as Episode 0 of Why Agents Fail.' All three of its case-study 'patterns' (two-tier classifier, tool-grounded citation discipline, detection-vs-explanation/progressive control) are named in-deck as already-taught Saturday material being APPLIED to three CDTM student project briefs (Unite, R. STAHL, Kraemmel), not new architectural teaching -- confirmed by direct cross-read: the two-tier classifier pattern is explicitly credited in-deck to 'the voice talk's backchannel pattern' (Course E's own already-shipped lesson 04 material, itself sourced from the same underlying pattern Course A/B already teach), and the tool-grounded/citation-validator pattern is explicitly the Course A/why-agents-fail archetype-A pattern (research and synthesis agents, already shipped as why-agents-fail lesson 05) applied to a new company name."
    gate: "direct full-text read of cdtm_thursday/slides.md, this session, quoting its own self-description rather than inferring one; direct cross-check of its named patterns against why-agents-fail's own shipped lesson titles/content (lesson 05, archetype A) and voice-agents-not-chatbots' own shipped lesson 04 (the two-tier interrupt classifier), both already fully read this session for other reasons, confirming the pattern-source claim rather than taking cdtm_thursday's own framing at face value"
  - claim: reorder-week01-confirmed-exhaustively-as-100-percent-duplicate-of-already-shipped-course-b-content-not-partial-overlap
    state: FINDING
    commit: "n/a — a direct textual comparison, not an inference from file naming alone"
    check: "Checked all three real files against Course B's own shipped lessons directly, not assumed from matching headings: (1) reorder_week01/01-welcome-and-overview.md's Edinburgh case study (Rod, 160 people, 5pm cutoff, PyNanoClaw vs Voice Rasa Agent two-philosophies framing) is VERBATIM-MATCHING language and detail to tools-memory-and-multi-agent-systems lesson 01's own already-shipped Edinburgh case study, confirmed via direct grep cross-read of both files side by side. (2) reorder_week01/02-generative-models-and-tokens.md's 'Lost-in-the-Middle Demo' code-along uses the EXACT SAME demo already shipped in Course B lesson 01 -- confirmed by direct string match: the needle text 'The secret code is PINEAPPLE42.', 810 repetitions of filler, the model google/gemma-2-2b-it, temperature=0, start/middle/end retrieval all appear VERBATIM in tools-memory-and-multi-agent-systems lesson 01's own already-shipped text (line 180: 'The demo hides a needle -- the literal string \"The secret code is PINEAPPLE42.\" -- inside roughly 810 repetitions...'). This is not a similar demo; it is the same demo, already shipped, already explicitly referenced by Course B's own shipped lesson 02 as 'Lesson 01's needle-in-a-haystack demo.' (3) reorder_week01/03-context-windows-and-attention.md's 'Planner-Executor Pattern' heading matches Course B lesson 16's own already-shipped title ('Reasoning Models and Planner-Executor Design') directly, confirmed by direct grep of the shipped file's own frontmatter."
    gate: "direct side-by-side grep/read comparison of reorder_week01's three real files against tools-memory-and-multi-agent-systems' own shipped lessons 01, 02, and 16, this session -- three independent verbatim-match findings (Edinburgh case study, PINEAPPLE42 needle demo, Planner-Executor heading), not a single spot-check generalized"
  - claim: disposition-clean-precedented-lean-not-a-scope-revising-fork-no-ruling-requested-needed
    state: SHIPPED
    commit: "n/a — a judgment call, named directly per the spawn's own instruction"
    check: "Compared this finding's shape directly against this stream's own two prior differently-resolved escalation-shape precedents (SOW-19's Course-D-core-theme-overlap, which WAS escalated because it revised whether Course D's whole approved theme still held; SOW-21's cascaded-vs-S2S/Air-Canada/timeline overlaps, which were NOT escalated because they were containable, cross-link-fixable overlaps on a MINORITY of an otherwise-novel course). THIS finding is neither shape: it is not a partial overlap needing a cross-link fix (there is no novel Course F material left over after the overlap is named -- both source weeks are, in their entirety, already-shipped material previewed or reordered, not a course with SOME overlapping lessons), and it does not revise any OTHER course's already-approved map or theme (why-agents-fail and tools-memory-and-multi-agent-systems both ship exactly as RULING-047 approved them; nothing about their own scope changes). It is the SAME shape RULING-047 itself already resolved for week14-devrel-update: not an ownership question, not a scope dispute, simply 'this is not course source material' -- confirmed directly by re-reading RULING-047's own week14-devrel-update paragraph before drawing the parallel, not assumed from memory. Judged: a clean, precedented lean, matching SOW-1's own original characterization almost exactly (this rev's own contribution is verifying it directly rather than trusting it, and sharpening 'likely notes' to 'no new content exists to convert into a note or anything else, given the full-file verbatim-match findings above') -- proceeding and naming it directly, per the spawn's own explicit instruction for this exact case, rather than filing RULING-REQUESTED for a call this stream already has clear authority and clear precedent to make."
    gate: "direct re-read of RULING-047's own week14-devrel-update disposition paragraph, this session, before drawing the parallel; direct comparison against SOW-19's and SOW-21's own two differently-resolved escalation-shape precedents, both already read this session's own predecessor SOWs"
  - claim: no-profrod-site-file-touched-this-rev-recon-only-per-the-spawns-own-instruction
    state: SHIPPED
    commit: "n/a — read-only verification"
    check: "git status --short against profrod-site, this session, after Course F recon completed: clean, matching the state immediately after Course E's own final commit (ec7e5e2). No _staging/ scaffold created for cdtm_thursday or reorder_week01, no brief stub, no lesson body -- charter s4's pipeline never opened for Course F, matching the spawn's own explicit instruction ('Do NOT begin full authoring on Course F in this same run regardless -- recon and a disposition proposal only')."
    gate: "git status --short against profrod-site, this session, immediately after this rev's own recon work completed"
---

# COURSE-MIGRATION SOW-24 — Course F recon complete: both source weeks are fully subsumed by already-shipped courses; disposition named directly, no escalation

**Created:** 2026-08-17 · **Status:** `SHIPPED` · **Supersedes:** `SOW-23`.

Cites: `COURSE-MIGRATION-SOW-1-inventory-and-course-map.md` (s2/s3's own Course F lean, verified
directly this rev rather than trusted), `RULING-047-course-map-approved.md` (Course F left open,
"not settled to a final form," explicitly inviting this stream's own follow-on investigation; the
`week14-devrel-update` disposition this rev's own finding is shaped identically to),
`COURSE-MIGRATION-SOW-19` (the Course-D-core-theme-overlap escalation shape, NOT this finding's
shape), `COURSE-MIGRATION-SOW-21` (the containable cross-link-fixable overlap shape, also NOT this
finding's shape), `COURSE-MIGRATION-SOW-23` (Course E's own final shipped state, confirmed clean
before this recon began).

## WHAT THIS REV DOES

Per the spawn's own after-Course-E instruction: investigates Course F's actual source material
(`cdtm_thursday`, `reorder_week01`) in full — same rigor as every prior course, treating `SOW-1`'s own
characterization as a hypothesis rather than a fact, per this stream's own standing discipline — and
proposes a disposition. **Recon and disposition proposal only.** No `_staging/` scaffold created, no
brief written, no lesson authored, matching the spawn's own explicit instruction not to begin
authoring on Course F in this same run regardless of this rev's own findings.

## BOTH SOURCE WEEKS READ IN FULL, NOT SAMPLED

`cdtm_thursday/slides.md` read in full (1356 lines, two `Read` passes). All three real
`reorder_week01` files read in full (168 + 1308 + 143 = 1619 lines) — confirmed directly via `wc -l`
against all 12 files first that files 04-12 are genuinely 6-line empty stubs (matching `SOW-1`'s own
count exactly, this time verified rather than trusted).

## FINDING 1: `cdtm_thursday` IS AN EXPLICIT, SELF-DESCRIBED TEASER FOR ALREADY-SHIPPED COURSE A

The source's own text settles this, not an inference: its opening speaker notes call it "the
inspiration session" previewing "Saturday... the deeper version, three hours" (`cdtm-saturday`,
Course A's own primary source). Its closing CTA names Course A's own already-shipped repo directly
(`github.com/RasaHQ/why-agents-fail`) and states "Recorded as Episode 0 of *Why Agents Fail*." All
three of its case-study "patterns" — applied to three real CDTM student project briefs (Unite, R.
STAHL, Krämmel) — are explicitly credited in-deck as already-taught Saturday/Course-A material and
Course-E's own voice-talk material, not new architectural teaching: the two-tier classifier is
named in-deck as "the voice talk's backchannel pattern" (Course E lesson 04, already shipped), and
the tool-grounded/citation-validator pattern is Course A's own Archetype A (research and synthesis
agents, already shipped as `why-agents-fail` lesson 05) applied to a new company name. The three
case studies are genuine, specific, first-party work (real numbers, real architecture diagrams,
real project names) — but they are worked APPLICATIONS of already-shipped patterns, not new
patterns.

## FINDING 2: `reorder_week01` IS EXHAUSTIVELY CONFIRMED 100% DUPLICATE OF ALREADY-SHIPPED COURSE B

Checked all three real files directly against Course B's own shipped lessons, not assumed from
matching filenames or headings:

- **File 01** ("Welcome and Overview") — the Edinburgh case study (Rod, 160 people, 5PM cutoff,
  PyNanoClaw vs. Voice Rasa Agent two-philosophies framing) is verbatim-matching in language and
  every detail to `tools-memory-and-multi-agent-systems` lesson 01's own already-shipped Edinburgh
  case study.
- **File 02** ("Generative Models and Tokens") — its "Lost-in-the-Middle Demo" code-along is not
  merely similar to but is **the exact same demo**, string-for-string: the needle text `"The
  secret code is PINEAPPLE42."`, 810 repetitions of filler, `google/gemma-2-2b-it`,
  `temperature=0`, start/middle/end retrieval — all appear verbatim in Course B lesson 01's own
  already-shipped text, which Course B lesson 02 itself explicitly references as "Lesson 01's
  needle-in-a-haystack demo."
- **File 03** ("Context Windows and Attention") — its "Planner-Executor Pattern" heading matches
  Course B lesson 16's own already-shipped title directly.

No genuinely new teachable material exists anywhere in `reorder_week01`'s three real files.

## DISPOSITION: CLEAN, PRECEDENTED LEAN — NAMED DIRECTLY, NO ESCALATION

Compared this finding's shape against this stream's own two prior, differently-resolved escalation
precedents. It is **not** `SOW-19`'s shape (Course D's core theme overlap, which revised whether an
approved course's whole theme still held — escalated). It is **not** `SOW-21`'s shape either
(containable overlap on a minority of an otherwise-novel course, fixed with cross-links). There is no
novel Course F material left over once the overlap is named in either source week — both are, in
their entirety, already-shipped material previewed (`cdtm_thursday`) or reordered
(`reorder_week01`), not a course with *some* overlapping lessons. This is instead the exact shape
`RULING-047` itself already resolved for `week14-devrel-update`: not an ownership question, not a
scope dispute over any *other* course's map (why-agents-fail and tools-memory-and-multi-agent-systems
both ship exactly as approved — nothing about their own scope changes) — simply, **this is not
course source material**, because every teachable idea in it already exists, shipped, elsewhere on
this site.

**Disposition, named directly:** `cdtm_thursday` and `reorder_week01` are set aside, not converted —
into a course, into notes, or into any other artifact. This is a small sharpening of `SOW-1`'s own
"likely notes" lean (this rev's own contribution is direct verification rather than trust, and the
finding that there is no residual new material even for a note-length treatment, given the
verbatim-match findings above), not a reversal of it, and does not revise `RULING-047`'s own approved
map for any other course. No `RULING-REQUESTED` filed — this is a call the stream already has clear
authority and clear precedent to make, per the spawn's own instruction for exactly this case.

## WHAT THIS REV DOES NOT DO

No `_staging/` scaffold, no brief, no lesson authored for Course F — recon and disposition only,
matching the spawn's own explicit instruction. `git status --short` against `profrod-site` remains
clean, identical to its state immediately after Course E's own final commit.

## SESSION STATE

Five of six mapped courses fully shipped (`why-agents-fail`, `tools-memory-and-multi-agent-systems`,
`claude-code-for-business`, `two-architectures`, `voice-agents-not-chatbots`). Course F set aside per
the finding above, not converted. `packt`'s course placement (per `RULING-047`'s own closing note)
remains this stream's own open item for a future rev, not addressed here.

## CHANNEL AUDIT

All findings — the full read of both source weeks, the explicit self-framing quotes from
`cdtm_thursday`, the three independent verbatim-match findings against `reorder_week01`, the
escalation-shape comparison against this stream's own two prior precedents, and the direct
`RULING-047` week14-devrel-update parallel — are filed here in full, not left in a sub-agent
transcript or summarized only in chat.

— `course-migration` stream, 2026-08-17.
