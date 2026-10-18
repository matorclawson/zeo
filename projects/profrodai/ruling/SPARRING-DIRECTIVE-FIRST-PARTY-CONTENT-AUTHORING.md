# SPARRING DIRECTIVE - FIRST-PARTY CONTENT AUTHORING (source to genre: the brief, the skills, the roles, the tools)

**Created:** 2026-08-08 - **Last-updated:** 2026-08-08 - **Status:** ACTIVE
**Genre:** directive (Sparring-to-Master, binding down) - **Authority:** sparring, operator-directed
2026-08-08 - **Scope:** org (profrodai - every authored content surface)
**Landing home:** root ruling/ of profrodai/org, beside the editorial flywheel (substance), the
channel-derivation directive (distribution) and RULING-007 (register). Where they touch: the
flywheel says WHAT, the channel directive says WHERE, RULING-007 says HOW IT SOUNDS, this file
says HOW A PIECE COMES TO EXIST from a source. Amendments APPEND.
**Attestation:** this seat has not read profrod-site's tree; collection paths are taken from the
content-lint design as relayed and are VERIFIED OFF DISK by the seating charter before any skill
names them. The Master mints the charters (s11); this file is the shape.

## 0 - THE THESIS APPLIED TO OURSELVES (why this is doctrine and not a style guide)
The linter grades presentation, richness and SEO. It cannot tell a generic 94 from a great one.
"Not generic" is decided BEFORE the linter runs - in the brief - and CHECKED by an adversarial
editor, then closed by the linter loop. So the pipeline is: SOURCE -> BRIEF (spec) -> AUTHOR ->
EDITOR (adversarial) -> LINT LOOP (deterministic) -> OPERATOR EYES -> PUBLISH, with every paid
lesson banked into the skills. That is harness engineering. The property teaches it; the property
runs on it; the receipts of running it are content (flywheel loop 4).

## 1 - THE TARGET GENRES (one collection each; the names are disambiguated here, once)
- COURSE LESSON - content/courses/<course>/lessons/. One theme per lesson (motion-elements
  precedent), a checkpoint, a next-step. Full rule pack.
- ARTICLE - content/articles/. The ranking asset: complete, ungated, ends in :::cta. Full pack.
- NOTE - notes collection. Short, one idea, one receipt; light pack. The honest home for a
  thought that is not yet an argument.
- NEWSLETTER ISSUE - the owned layer's unit (RULING-007 s4 + flywheel amendment). Presented to
  the reader as "this week's lesson"; INTERNALLY it is an ISSUE and never shares a collection
  with course lessons. Half-private law: >= half exists nowhere public.
- Video/workflow/stack are frontmatter-only surfaces (per the linter) and out of this file's
  authoring scope until a charter brings them in.

## 2 - THE SOURCE GENRES AND THE TRANSFORMATION MAP (every arrow starts with a brief, s3)
| source | default target | the transformation's rule |
|---|---|---|
| marp deck (course back-catalog) | course lessons | slide GROUPS become lessons, never slide-per-lesson; speaker notes are prose seeds; re-cut through the thesis, never re-taught |
| voice transcript (Rod thinking aloud) | note, or article if it argues | Rod's own phrasing is the receipt - preserve it as quotable first-party; every factual claim tagged VERIFY before it ships |
| third-party post/tweet/article | commentary article or note | quote short, paraphrase the rest, cite by URL and name; the piece EARNS existence only by the first-party turn (s4) - what this looks like from inside an agent org |
| raw thought / chat fragment | note | one idea, one receipt, or it stays a diary line |
| org exhaust (SOW, ruling, gate catch) | issue field-note, receipt post, article | the org's own record narrated; numbers per the measurement law; nothing that names the D19 term |
| existing article | issue, or lesson re-cut | derivation, not duplication (channel law s1) |

## 3 - THE BRIEF (the spec; the unit of work; nothing is authored without one)
A brief is a small file beside the piece (<piece>.brief.md) or a frontmatter block, and it is the
FIRST thing a stream writes. Required fields:
  source:        path / URL / transcript id - the provenance, cited in the piece's frontmatter
  target:        genre + collection path (s1)
  door:          executive | engineer | in-between (the ONE audience, its door)
  thesis:        one sentence, through the org-programmability lens, that a reader could disagree with
  misconception: the specific thing readers get wrong here (-> the :::checkpoint)
  receipts:      >= 1 first-party specific - a measured number, a named failure, a concrete artifact
  keyword:       one primary, up to two secondary (s5)
  lineage:       who is credited by name for the ideas used
  blocks:        the kit blocks the piece will EARN (steps / tabs / diagram / checkpoint / cta)
  not-this:      what the piece must not do (fences, scope, the adjacent claim it does not make)
THE REFUSAL RULE: a brief with ZERO receipts is refused - "we have nothing first-party to say" is
a valid and common outcome, and the piece is not written. That single rule removes most generic
content before a word exists. brief-lint (s8) enforces the fields; the editor (s7) judges them.

## 4 - THE NON-GENERIC LAW (what the editor checks; what the skills teach; mechanized where it can be)
A piece is FIRST-PARTY when: (a) it carries the brief's receipts in the body, at a density the
skill sets by length; (b) it takes a POSITION a reader could reject - the professor's stance, not
a survey; (c) its hook is the trick question (channel s3), never the dunk; (d) it credits lineage
by name; (e) it follows the professor's structure - the question, the theory beats credited, the
receipts, what to do, the checkpoint, the next step; (f) any third-party source is answered by the
first-party turn, never summarized and shipped. BANNED, and heuristically checkable: hype
vocabulary (RULING-007 s3), listicle filler, the fast-paced-world opener class, source-summary
without analysis, income promises, telemetry overclaims (bounded to what the instrument measures),
and any public appearance of the D19-gated term. Register outranks SEO on every conflict.

## 5 - SEO CRAFT, BOUNDED (the linter's seo dimension is the instrument; this is the intent)
One primary keyword per piece, present naturally in title, one H2, and excerpt; slug from the
title's noun phrase; internal links to the canonical spine (episodes, lessons, the kit) at every
honest opportunity; the excerpt written as the search snippet it will be. No stuffing, no
keyword-shaped headings that lie about the section. Where the linter's band and the register
disagree, the register wins and the band is a next-action, not a fix.

## 6 - THE SKILLS (Claude Code skills; layered so one edit lands once)
Location: profrod-site/.claude/skills/<name>/SKILL.md, each with frontmatter name/description and
the Rev-teaching header this org uses everywhere. Cross-cutting POINTER skills, never restatements:
  rod-register           -> ROD.md + RULING-007 s3 (voice, banned list, structure)
  content-kit            -> the-content-kit.md: which block EARNS its place, paste-ready skeletons
  first-party-specificity-> s4 as a checklist; the receipt density by length; the first-party turn
  seo-craft              -> s5 + the linter's seo dimension read as intent
  brief-authoring        -> s3 fields, the refusal rule, brief-lint
  content-lint-loop      -> run --json, read findings then nextActions, fix, re-run to the target
                            (floor to commit, >= 90 to publish), iteration cap, never edit content
                            to game a metric
Per TARGET: article-authoring - lesson-authoring (course arc, one theme, checkpoint, next-lesson
pointer) - note-authoring - issue-authoring (lesson shape, half-private test, reply question,
the number only when it teaches).
Per SOURCE: deck-to-lessons - transcript-to-piece - third-party-to-commentary - exhaust-to-receipt.
Skills teach the WHY and the shape; tools (s8) do the mechanical part. A skill that grows a
paragraph a tool could check is a skill that owes a tool.

## 7 - THE ROLES (agents in .claude/agents/; two are load-bearing, one is convenience)
  content-author  - drafts FROM A BRIEF using the skills; never publishes; never invents a receipt.
  content-editor  - ADVERSARIAL, FORCE stance: the piece is generic until the bytes prove otherwise.
                    Checks s4 clause by clause, register, fences, every VERIFY tag; returns
                    FINDINGS with required fixes, never a rewrite. Separate agent by design -
                    self-grading is the failure this org was built against.
  source-intake   - turns a raw source into a brief (transcript cleaning, deck grouping,
                    third-party extraction) and STOPS at the brief; the refusal rule lives here.
The Master orchestrates the sequence in s0; the operator's eyes are the last gate on anything
public; a piece the editor passed and the linter scored is still not published until seen.

## 8 - THE TOOLS (deterministic; scripts/content-tools/ beside content-lint; each carries the
##     three-line instrument header if it ever backs a claim)
  content-lint     - as designed; the closing loop.
  brief-lint       - the s3 fields present; receipts >= 1; keyword present; target path valid.
  specificity-check- heuristic scorer: banned-phrase hits, receipt density (numbers, named
                     failures, artifact refs), first-person evidence, named lineage -> feeds the
                     linter's craft dimension when stable; a WARN instrument first, never a gate
                     until it has been A/A-diagnosed against pieces the operator judged.
  deck-split       - marp deck -> per-slide-group markdown scaffolds with notes as seed prose,
                     one file per proposed lesson, brief stub attached.
  transcript-clean - fillers, timestamps, speaker labels -> paragraphs; claims list with VERIFY
                     tags; runs on the host's local ollama where it can (zero token cost - the
                     minutes and tokens are logged either way).
  provenance       - a source: field in every derived piece's frontmatter, checked by the linter's
                     schema layer; a piece with no source is either original (say so) or a defect.

## 9 - THE MEASUREMENT (the property instruments its own pipeline)
Per piece, by source type: operator-minutes, tokens, linter score at first draft vs publish,
editor iterations. This is the same telemetry the ZEO pedagogy asks of students; the org is
student zero. It lands in the session-costs instrument the corpus already carries, tracked not
orphaned, and it prices every future automation request in demonstrated cost.

## 10 - THE FENCES, BY POINTER (unchanged, restated once so this file is complete)
RULING-007 s3 register - the flywheel s7 fences (D19 term, Rasa seam, render-is-verdict) -
capability claims never income claims - telemetry bounded to what it measures - third-party
sources cited and paraphrased, never copied; licences read before any byte is reused - the
D19 term on no public surface, including briefs that could be published by mistake.

## 11 - EXECUTION (the Master mints; these are the charter shapes, sequenced)
  CHARTER A - `content-skills`: the s6 skill set on disk, each a pointer where a canon file exists,
    each with the Rev header; DoD: every skill names its canon source and passes a read-through
    by the editor agent against a fixture piece. Integer: minutes.
  CHARTER B - `content-tools`: brief-lint, specificity-check (WARN), deck-split, transcript-clean,
    provenance in the linter schema; DoD: fixtures pass, `make lint-content` unchanged, each tool
    carries its header. Depends on the linter's JSON shape being stable.
  CHARTER C - `content-agents`: the three roles, wired to the skills; DoD: one article produced
    end-to-end from a fixture transcript, editor findings visible, lint >= 90, operator eyes.
  CHARTER D - `deck-migration`: the first course from the marp back-catalog via deck-split;
    DoD: one course, N lessons, all pass floor, first lesson at >= 90, minutes per lesson measured.
  CHARTER E - `source-pipeline`: the first voice transcript -> article and the first third-party
    commentary, both through the full loop; DoD as C plus the measured integers.
  SEQUENCE: A -> B and C in parallel -> D and E. GATES: no piece publishes without a brief, an
  editor pass, lint >= floor, and the operator's eyes; no skill grows a paragraph a tool could
  check; no receipt is invented - a piece without one is refused at the brief.
  Standing precedence unchanged: the operator's production session and the first track page
  outrank all of it.

*A brief is a spec. An editor is a gate. A linter is a loop. A skill is a lesson that stayed.*
- Sparring (profrodai) - 2026-08-08 - authored at the operator's direction; the Master lands it
  verbatim and mints against s11.
