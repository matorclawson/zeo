---
sow: lse-workshops
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: none
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: n/a — no code_repo write this rev; the deliverable is this SOW itself
work_worktree: n/a
branch: main
last_host: matormini-01
last_head_sow_repo: pending-first-commit-this-rev
last_head_work_repo: n/a
issue_first: true
done_when: "5-10 workshop proposals exist on disk, each naming source quackslides weeks, a 90-180min duration, and a participant capability claim — met by section 2 below, 8 proposals"
restaufwand: 0
ledger:
  - claim: eight-workshop-proposals-filed-per-intake-done-when
    state: SHIPPED
    commit: self (this SOW's own filing commit, profrodai/org)
    check: "section 2 below lists 8 proposals (P1-P8), each with a Source line naming quackslides/weeks/* directories, a Duration line in the 90-180min band, and a 'Can now' capability line stated as an action, not a topic — grep -c '^### P' on this file → 8"
    gate: "none — this is a documentation/proposal SOW with no code_repo write; the check is a direct grep against this file's own body, not a project build gate"
  - claim: intake-2026-08-07-lse-workshop-proposals-closed
    state: SHIPPED
    commit: profrodai/org (this rev, same commit as the SOW filing)
    check: "intake/2026-08-07-lse-workshop-proposals.md frontmatter status changed OPEN -> CHARTERED, with a closing note added to the intake body pointing at this SOW by filename — grep 'status: CHARTERED' on the intake file after this commit"
    gate: "none — intake closure is a frontmatter/body edit per intake/README.md's convention, not a project build gate"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# LSE-WORKSHOPS SOW-1 — eight workshop proposals, cut from existing quackslides material

**Cites:** `intake/2026-08-07-lse-workshop-proposals.md` (the source intake, OPEN at read
time, closed by this SOW — see §3). `COURSE-MIGRATION-SOW-1-inventory-and-course-map.md`
(`projects/profrod-site/sow/course-migration/`) for the 18-week inventory, read in full
before this SOW was written, not re-derived. `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md`
Amendment A1 (no week excluded on ownership grounds — every week, Rasa-adjacent included,
is fair game for a proposal here, same footing as course-migration). `RULING-047-course-
map-approved.md` for the six-course map (A-F) this SOW deliberately does NOT re-derive —
this is a different cut of the same source, not a competing map.

**What this SOW is not:** not a ruling round (the intake says the packaging decision is
made — this SOW does not ask whether to write proposals, only writes them). Not new
material — every proposal below cites its exact source week(s) and states plainly where a
topic needed dropping rather than authoring to reach a clean cut. Not one recommendation —
eight options, unranked, for LSE to choose among.

## 0 — HOW THE EIGHT WERE CHOSEN, AND WHAT WAS LEFT OUT

The 18-week inventory (`COURSE-MIGRATION-SOW-1` §1, backed by `RECON-BATCH-1` and
`RECON-BATCH-2` in the same directory) already records, per week: slide count, an
explicit-or-soft-explicit duration signal, speaker-notes format, topic, and — critically
for this SOW — exactly which weeks are Rasa-clean (ROD-OWN) versus which carry Rasa
product/technical content that would need paraphrase before standing as clean standalone
teaching material (Amendment A1: not excluded, but flagged for rework).

**A workshop proposal is a stricter cut than a course lesson.** A course lesson can carry
a REWORK FLAG forward into the brief-authoring pipeline (`course-migration`'s own process:
brief → author → editor → lint loop). A 90-180 minute LSE workshop delivered from existing
material has no such pipeline sitting under it — per this intake, packaging is the whole
job. So the bar here is: **usable as a clean standalone session with at most a trim (drop
a closing section, drop a slide range), never a rewrite.** That bar excluded three
candidates worth naming rather than silently dropping:

- **`week01`** (Nebius Academy series, week 1 of 5) — Project B ("Voice Rasa Agent") is
  one of exactly two parallel graded projects taught from the title slide onward, with a
  ~145-line dedicated Rasa CALM architecture deep-dive and a required-reading homework
  item pointing at Rasa's own docs (`RECON-BATCH-2` §7). This is not a closing pitch to
  trim — Rasa CALM is architecturally load-bearing across roughly half the week's content.
  Cutting it clean would mean re-authoring the removed half, which is out of scope per the
  intake's own NOT-THIS clause. **Proposed different cut instead:** P3 below uses week01's
  Project A thread (the agent loop, PyNanoClaw, tool calling) and its Edinburgh-scenario
  framing only — general agent-engineering content unrelated to the Rasa half — as the
  opening session of a Nebius-series-based workshop, alongside the fully clean week02.
- **`office-hours`** — Rasa CALM is a functional, graded architectural component discussed
  throughout roughly one-sixth of the deck (the "Vianu's question" section), and the
  deck's own metadata co-brands it "Nebius Academy × Rasa" (`RECON-BATCH-1` §4). No
  standalone-usable Rasa-free majority exists to cut around. **Left out — no proposal
  uses it.** If a future rework pass paraphrases the CALM-specific Q&A into a
  provider-neutral architecture-debugging session, this could resurface as a ninth
  proposal, but that is authoring, not packaging, so it stays out now.
- **`two_architectures`** (the current/primary deck, 75min) — Rasa CALM is one of the two
  named architecture "schools" that IS the deck's entire 2×2 teaching framework, not an
  add-on (`RECON-BATCH-2` §4: co-branded in the deck's own label, a dedicated "Rasa CALM
  in one slide" section, a worked CALM code example as the deck's conversational-quadrant
  example, a closing FAQ built around Rasa positioning questions). Stripping Rasa here
  removes half the compare-and-contrast structure the talk is built on. **Left out.** Its
  sibling `two_architectures_one_day` (45-60min) is the cleaner cut — see P7 — because
  there the Rasa material is a single ~19-line closing section, not the framework itself.

`week14-devrel-update` is not teaching material at all (internal DevRel status report,
confirmed by both this SOW's own reading and `RULING-047`'s operator instruction to ignore
it for the course map) and was never a candidate. `week05`'s Rasa touchpoints (homework
handoff + one appendix slide, `RECON-BATCH-2` §11) are cleanly separable from its 3-hour
live-taught architecture content — used in P6 below with that handoff section trimmed, not
authored around.

## 1 — WHERE THESE SIT AGAINST WHAT ALREADY EXISTS

Two things already exist in `profrod-site` and this SOW deliberately does not duplicate
either:

**`src/data/workshops.ts`** (committed 2026-08-11, before this intake was filed) is a
live, shipped 16-session workshop menu already pitched partly at LSE (`TAUGHT_AT` names
"LBS & LSE — Workshops and invited engagements" by name). Its sessions read as topic
descriptions with no per-source-week citation — session 9 ("Why Agents Fail: Harness
Engineering") clearly draws on the same cdtm-saturday/why-ai-projects-fail material as
Course A, but the file itself never names the source directory. **This SOW's proposals are
additive, not a replacement**: they carry exactly the traceability `workshops.ts` doesn't
— each names its quackslides directory by name, which is the intake's own DONE WHEN
condition and something the existing menu does not do. Where a proposal below covers
similar ground to an existing `workshops.ts` session, that is noted inline rather than
treated as a conflict — LSE can compare a topic-pitched session against a source-cited one
and pick either.

**`content/courses/why-agents-fail/`** and **`content/courses/claude-code-for-business/`**
are shipped, self-paced online courses built from cdtm-saturday/why-ai-projects-fail
(Course A) and claude-code-business (Course C, the pilot) respectively, per
`course-migration`'s own ledger. A live 90-180min workshop drawing on the same source
weeks is a different delivery format, not a competing product — per this intake's own
text, "not a commitment to deliver all of them," and workshops/courses are not mutually
exclusive. Where a proposal below shares source material with a shipped course, this is
named as a genuine strength: the workshop's instructor material can draw on
already-edited, already-lint-passed lesson prose rather than working from the raw deck.

## 2 — THE EIGHT PROPOSALS

Unranked. LSE decides which, if any.

### P1 — Why AI Agents Fail: Harness-Engineering Diagnosis
**Source:** `quackslides/weeks/why-ai-projects-fail` (spine) + `quackslides/weeks/cdtm-
saturday` (extension material for archetypes A, B, C, E, F, G only — Archetype D's
~450-line Rasa CALM appendix, `RECON-BATCH-1` §1, is dropped, not paraphrased).
**Duration:** 120 min (why-ai-projects-fail's ~30-40min diagnosis talk as the opening act,
extended with three of cdtm-saturday's six non-Rasa archetype case studies and a closing
"three questions" vendor-evaluation exercise).
**Pitch for LSE:** for a research-university audience evaluating AI claims — in a lab, in
industry partnerships, or reading the trade press — this is the discipline of telling a
working demo from a system that will hold in production, taught through named failure
archetypes rather than general skepticism.
**Can now, could not before:** run a stated demo or vendor pitch through a concrete
diagnostic (harness vs. model, five warning signs, three closing questions) and produce a
defensible verdict — not a gut-feel opinion — on whether it survives contact with real
production conditions.
**Relationship to existing material:** overlaps thematically with the shipped `why-agents-
fail` online course and `workshops.ts` session 9 — this proposal is the live, source-cited
90-180min cut of the same diagnostic content, not a third independent product.

### P2 — Tool-Calling and Agent-to-Agent Protocols: Building the Hands of an Agent
**Source:** `quackslides/weeks/week02` (Nebius Academy series, week 2 of 5) — fully
ROD-OWN, zero Rasa content (`RECON-BATCH-2` §8: the deck's only Rasa occurrence is a
closing bio line).
**Duration:** 150 min (the deck's own 3-hour "Today's Plan" compresses to 2.5h by cutting
the slowest-paced live-coding stretches to demo-only, per the same compression logic
`COURSE-MIGRATION`'s lesson-unit work already applies elsewhere in this corpus).
**Pitch for LSE:** a hands-on technical session on how an agent actually acts on the
world — CLI tools, Python functions, external APIs, MCP, and the Agent-to-Agent (A2A)
protocol — for a technical audience (MSc data science, applied AI, engineering tracks)
that has used a chat model but not built a tool-using agent.
**Can now, could not before:** choose the correct tool-calling paradigm for a stated task,
wire a tool through MCP, and explain the A2A protocol well enough to evaluate whether a
given multi-agent design needs it.

### P3 — From Model to Agent: The Loop, Memory, and the Edinburgh Scenario
**Source:** `quackslides/weeks/week01` (Nebius Academy series, week 1 of 5) — **Project A
thread only** (the agent loop, PyNanoClaw, the Edinburgh running-scenario framing, general
tool-calling introduction). Project B ("Voice Rasa Agent") and the associated CALM
deep-dive/required-reading are dropped per §0 above — not the different cut of a rejected
topic, but a genuine subset already present as a separable thread in the same deck.
**Duration:** 100 min (roughly the non-Project-B third of the week's 3-hour original,
extended slightly for a live walkthrough).
**Pitch for LSE:** the on-ramp session — what actually changes when a language model
starts reading files and running commands rather than only answering questions. Aimed at
a technical audience new to agents specifically (not new to AI/ML broadly).
**Can now, could not before:** describe the agent loop (perceive-plan-act-observe) from a
concrete worked example, distinguish an agent from a chat interface in engineering terms,
and read a simple tool-calling trace.
**Overlap flag:** covers similar introductory ground to `workshops.ts` session 8 ("How
Always-On AI Agents Actually Work") — that session is a topic pitch with no cited source;
this proposal is the source-traceable version of comparable material, offered as an
alternative cut, not a must-run-both pairing.

### P4 — Reasoning and Planning for AI Agents: Before the Agent Acts
**Source:** `quackslides/weeks/week03` (Nebius Academy series, week 3 of 5) — fully
ROD-OWN (`RECON-BATCH-2` §9: single closing bio-line Rasa mention only).
**Duration:** 150 min (compressed from the deck's native 3-hour block structure, same
compression logic as P2).
**Pitch for LSE:** reasoning techniques, reasoning-model behavior, and the
Planner-Executor architecture pattern — a natural fit for an MSc AI/data-science track
wanting the layer above tool-calling: how an agent decides what to do, not just how it
acts once decided.
**Can now, could not before:** implement a Planner-Executor split for a multi-step task,
choose an appropriate reasoning technique for a stated problem shape, and name where a
given planning approach's evaluation and security exposure sit.

### P5 — Memory Architectures for Production Agents
**Source:** `quackslides/weeks/week04` (Nebius Academy series, week 4 of 5) — fully
ROD-OWN (`RECON-BATCH-2` §10: two identical closing bio-line mentions only; the deck's
`prompt-research.md.internal` scratch file is correctly excluded as non-source, per that
recon's own flag).
**Duration:** 150 min.
**Pitch for LSE:** memory-subsystem taxonomy, embeddings, vector stores, and integrating a
memory subsystem into a working agent (PyNanoClaw) — for a technical audience that has
already met the agent loop (natural pairing with P3, not a hard prerequisite).
**Can now, could not before:** choose between retrieval and structured memory stores for a
stated workload, and name the memory-related failure modes that only surface at
production scale rather than in a demo.
**Overlap flag:** covers similar ground to `workshops.ts` session 12 ("Memory Architectures
for Production Agents") — same title, in fact. This proposal is the source-cited version
of that exact session; LSE could treat them as the same offering, now with a named
quackslides source.

### P6 — The Sovereign-Agent Architecture: Eight Decisions, Live
**Source:** `quackslides/weeks/week05` (Nebius Academy series, week 5 of 5, the capstone)
— live-taught architecture content only. The final 30-minute homework-handoff segment and
one comparative appendix slide (both Rasa-touching, per `RECON-BATCH-2` §11: "the
deck's actual 3-hour teaching content... is entirely about the sovereign-agent framework
itself and is Rasa-free") are dropped, not paraphrased — a trim, per that recon's own
"migration-ready" characterization of the remaining ~6,100 lines.
**Duration:** 150 min (dropping the homework-handoff segment from the native 3-hour deck
directly yields this length; no compression needed beyond that one cut).
**Pitch for LSE:** a single architecture walked through end to end — eight named design
decisions, the loop-half/structured-half split, session directories, a live demo against
a real model, and a dataflow-integrity/production-monitoring segment. The most
advanced/capstone-level proposal in this set; best paired with P2-P5 as a closer if LSE
runs several sessions as a sequence, or run standalone for an audience already comfortable
with agent basics.
**Can now, could not before:** read and defend an eight-decision agent architecture
against a stated production requirement, and name what a dataflow-integrity check
verifies that a green test suite does not.

### P7 — Two Architectures, One Day: Shipping Under a Deadline
**Source:** `quackslides/weeks/two_architectures_one_day` — the closing ~19-line "One more
thing — Rasa" section (`RECON-BATCH-2` §5, lines 680-698) and its two short framing
mentions are dropped; the body (four general shipping patterns: ticket-and-manifest,
summary-not-raw-output, human-in-the-loop altitude, build-harness-before-model) is
untouched and was already characterized by that recon as "Rasa-free general teaching
content."
**Duration:** 90 min (native talk length is already 45-60min per its own speaker notes;
extended to 90 with a worked exercise applying the four patterns to a case the room
brings).
**Pitch for LSE:** the shortest, most compressed proposal in this set — four concrete
shipping patterns for getting an agent project from prototype to something that survives
contact with a deadline. Good fit as a single guest-lecture slot inside an existing course,
or as an opener before a longer technical session (natural pairing ahead of P2-P6).
**Can now, could not before:** apply four specific shipping patterns (ticket-and-manifest
scoping, summary-not-raw-output handoffs, calibrated human-in-the-loop checkpoints,
harness-before-model sequencing) to a project the participant is already running.

### P8 — Voice Agents Are Not Chatbots With a Microphone
**Source:** `quackslides/weeks/voice-agents-not-chatbots` — the most evolved draft of a
three-draft lineage (`why-voice-ai-og` → `why-voice-ai-2` → `voice-agents-not-chatbots`,
per `RECON-BATCH-2` §6, §14, §15; using the latest draft only, not all three). The
technical body (turn-taking, backchannel false positives, interrupt handling, tool-call/
speech desync, hallucination-in-audio, handoff patterns) is untouched; the dedicated "Why
Rasa" closing slide, the Rasa-brand-color CSS palette (cosmetic, re-skinned not
paraphrased), and the QR-code product pitch are dropped.
**Duration:** 90 min (native ~45min talk + Q&A, extended with a listen-and-diagnose
exercise using recorded interrupt-handling failures — material the talk's own five-pattern
framework already sets up).
**Pitch for LSE:** voice-agent engineering as its own discipline distinct from text-agent
engineering — five concrete technical failure patterns and the five patterns that fix
them. Fits a specialized elective slot (speech/NLP-adjacent tracks) better than a general
agent-engineering audience.
**Can now, could not before:** name five specific voice-agent failure modes (distinct from
text-agent failure modes) and apply the corresponding fix pattern (e.g., semantic
turn-taking, cooperative cancellation) to a described voice-agent design.

## 3 — THE INTAKE IS CLOSED BY THIS SOW

`intake/2026-08-07-lse-workshop-proposals.md`'s own DONE WHEN condition — "5-10 proposals
exist on disk, each naming its source weeks in quackslides, its duration, and what a
participant can do afterwards that they could not before" — is met by §2 above: 8
proposals (within the 5-10 band), each with a named source week or weeks, a duration in
the 90-180 minute band, and a stated capability claim. Per `intake/README.md`'s own
closure convention ("A Master converts an OPEN intake into a CHARTER... sets the intake's
`status: CHARTERED`... THAT CITATION IS THE RECEIPT"), this SOW plays the equivalent role
for a packaging deliverable rather than a charter: the intake's `status:` is set to
`CHARTERED` in the same commit as this filing, with a closing note in its body naming this
SOW by filename, since no closed intake yet existed in this corpus to copy a more specific
pattern from — this is the first one, and README's general convention (cite the
closing document, mark the field, don't invent new fields) is followed rather than a
narrower pattern that does not yet exist on disk.

## 4 — WHAT THIS SOW DOES NOT DO

Does not rank the eight proposals or recommend one over another — the intake's own NOT-THIS
clause forbids narrowing to a single pick. Does not commit to delivering any of them —
also explicit in the intake. Does not touch `quackslides/weeks/` (read-only source,
unedited, confirmed by this session's own read-only recon use). Does not touch
`src/data/workshops.ts` or any live site file — no `work_repo` write this rev; the
deliverable is this SOW's own prose, which is where the proposals live. If LSE or the
operator later wants one or more of these eight turned into a `workshops.ts` entry or a
handout page (the `archive/content-orphans/workshops/*.md` frontmatter shape — `slug`,
`title`, `duration`, `audience`, `format`, `order` — is the closest existing precedent in
`profrod-site` for that follow-on act), that is a new, smaller act this SOW does not
presume.

## CHANNEL AUDIT

All decisions this session — the three-candidate exclusion at §0, the relationship to
`workshops.ts` and the two shipped courses at §1, the eight proposals themselves at §2,
and the intake-closure mechanism at §3 — are filed here, in this SOW, not left in chat or
in a spawn-message reply. No ruling was requested and none was needed; the intake's own
text states the packaging decision is made, and this session found no fork inside that
decision requiring escalation.

— lse-workshops stream, 2026-08-17, spawned by Master (profrod-site) to close the
2026-08-07 intake.
