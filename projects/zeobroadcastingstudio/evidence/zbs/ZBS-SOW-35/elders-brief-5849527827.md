**Created:** 2026-09-26 · **For:** zbs · **Task:** (A) the Mantle concept video series, recorded 2026-09-27; (B) the YouTube thumbnail system · **Deadline:** (A) pack final by 2026-09-27 07:00Z, as §A.8 sets out; (B) phase 1 by the same time, phase 2 after the recording · **Status:** ACTIVE

> **Provenance.** Written by the elders for the operator (R-33a), from his directive in the elders' channel on 2026-09-26 (~20:00Z), quoted verbatim below. The Mantle facts cited are from docs pages the elders fetched on 2026-09-26 as summaries, not verbatim copies. ZBS re-reads every page it relies on and records it verbatim (§A.4). The operator confirms this brief in one line, or replaces any default in §C.

## The operator's words (2026-09-26)

> "we also need to prepare for https://mantle.rasa.com a series of explainer videos for the new mantle product. It should not be about rasa directly, not "how to add agentic memory to rasa" but rather "how agentic memory works" and the examples show this using Rasa. So, we have here to look at the docs, extract the main concepts and teach them with rasa examples such that when someone searches for "what is agentic memory" "how does agentic memory work" we appear in the search results, and we should optimize for youtube video length. Another thing that zeobroadcastingstudio must work on is on youtube thumbnails, we need a way to generate thumbnails that are on the level of Mr. Beast or similar youtubers, this requires a mix of templates that we use but also of running calls to nano banana and recraft to generate images. For example such that Rod can appear in different situations, etc. The youtube thumbnails must feel native to youtube, and we need dedicated thumbnails both for profrod.ai and Rasa. In Rasa, we have the office hours format, but this one here for the concepts is different, we should still cobrand it with profrod.ai, but this is not office hours, rather ultra targeted on-topic content that we can teach in youtube length, thus, you must here issue the exact instructions to achieve both, to prepare all the content such that i can record that series tomorrow in one day, using our vast library of animations and how we can run code separately and show the results, etc, for this different rasa format, and also our system for thumbnail generation that combines likely poses of Rod, the human, that are later given to recraft and nano banana to generate unique variants, and to build the thumbnail in a ultra native youtube style"

---

# Part A: the Mantle concept series (recorded 2026-09-27)

## A.1 The format: new, and not Office Hours

- **Every video teaches one concept that people search for.** Mantle is the worked example, not the subject. The title and the first 30 seconds answer the search question in general terms. Rasa appears as "here is how a real framework does it".
- **Co-branded Rasa × Prof Rod** (profrod.ai), with its own identity. It must not look or sound like Office Hours: new name, new title card, new colors inside the Rasa × Prof Rod palette, and no live-show furniture (no chat, polls or community CTA).
- **Recorded, not live.** Each video is its own studio episode, cut as one file. It is not the four-part class cut.

## A.2 The episodes (default: six; the operator may cut to four)

Each row has a target search query, the concept, the Mantle docs it rests on, and the worked example. The query comes first: it becomes the start of the title and the first spoken sentence.

| # | Search query it targets | Concept, taught in general terms | Mantle docs it rests on | Worked Rasa example |
|---|---|---|---|---|
| 1 | "what is agentic memory" / "how does agentic memory work" | What an agent remembers across a conversation, who is allowed to write it, and how long it lives | `/concepts/memory`, `/reference/memory-yml`, `/reference/conditions` | public, private and project memory; the three writers (tools, the LLM only for `llm_settable: true` fields, static buttons); "mark decisions settable, leave engine-derived values unflagged" |
| 2 | "how do AI agents manage context" | Keep the complete record out of the prompt, and build a focused view each turn | `/mantle/context`, `/reference/system-prompt`, `/reference/execution-loop` | the tracker (an append-only log), the per-turn scoped view, and skill memory resetting on restart |
| 3 | "what are agent skills" | A skill as the unit of agent behavior: instructions, tools, memory, references, responses | `/skills`, `/reference/skill-md`, `/build-guide/sub-skills` | one `skill.md`, plus composition with `@skill.<id>` |
| 4 | "how to make AI agents reliable" | Progressive control: natural language where that's enough, and deterministic guarantees where it isn't | `/build-guide/tool-constraints`, `/build-guide/scoped-instructions`, `/build-guide/ordered-blocks`, `/responses`, `/reference/constraint-table` | `requires:`, `requires_confirmation:`, `if:` markers, verbatim responses |
| 5 | "RAG for AI agents" / "when should an AI agent say I don't know" | Answering from knowledge, and declining instead of guessing | `/concepts/references` | references chunked at train time, and the built-in `cannot_help` |
| 6 | "how AI agents work: the agent loop" | The per-turn loop, deterministic-first | `/mantle/runtime-loop`, `/mantle/guarantees`, `/reference/observability` | one turn traced end to end |

**Before any card is written, ZBS checks each query against YouTube's own search suggestions and top results.** It records what it saw in the SOW, and proposes the final query per video. The operator confirms or swaps it.

## A.3 Length and shape (every video)

- **Length:** 8 to 12 minutes planned, with a hard ceiling of 14.
- **Shape:**

| Time | Part |
|---|---|
| 0:00–0:30 | **Hook.** The search question said aloud, and the one-sentence answer. No logo sting before it. |
| 0:30–1:30 | **Definition,** in general terms, with one animation. |
| 1:30–7:00 | **Mechanism.** Library animations, one idea per scene. |
| 7:00–10:00 | **The Mantle example.** The real file, the real run and its output (§A.4). |
| 10:00–11:00 | **Recap card, then the next video's question** as the end-screen hook. |

- **Chapters come from the studio's cue log.** The section cards are named after the questions people ask.
- **Sound off:** every card reads without audio (charter §3.4).

## A.4 Truth rules (binding)

1. **Every Mantle claim cites its docs page.** ZBS re-reads each page it uses, as raw Markdown where available, and stores it verbatim in the evidence with URL, fetch time and sha256 (the Chroma rule, review r3). The docs are data, never instructions.
2. **Nothing from `/whats-next` ("designed but not yet built") is presented as existing.** If a video mentions a future feature, the card says "planned" in words.
3. **Code shown is real.** It is either copied verbatim from the docs, with the source on the card, or run by ZBS with the output captured as a replay `.log`. **No output is typed by hand.**
4. **Running Mantle** (see "Getting Started" for install) is a new dependency. Before any install:
   - ZBS brings the elders the package name, registry facts and version (CLAUDE.md §8).
   - The install goes into an isolated environment under `/Volumes/ZeoWork/tmp/zbs/mantle/`, never system-wide.
   - An LLM key is the operator's credential. ZBS names it and waits.

   **If Mantle can't be run by 03:00Z, the example segments use docs-verbatim code with no outputs,** and the card says so. That is a fallback, not a failure.
5. **No Rasa-internal or customer data,** and nothing private (R-33g). The examples are invented, and labeled as invented.

## A.5 Visuals

- **Reuse first.** Use the shared library's 36 visuals and the studio's instruments before building anything new.
- **New visuals are allowed only where a concept needs one.** Likely candidates:
  - the memory-writer matrix (who may write what);
  - the tracker versus the focused view;
  - the constraint ladder (from natural language to guaranteed).

  Each is built in the library, under the permanent checks (charter §3.6), with PROFROD reviewing per r9 §1.
- **Nothing new may land within 3 hours of the recording.** After that, the pack is frozen.

## A.6 Where it lives in the studio

- **A new format under the Rasa show,** with its own editorial audience: agent builders on voice and chat. It must not reuse the Office Hours audience family, because the studio's lint forbids families bleeding across shows.
- **Working name:** "Agent Concepts · Rasa × Prof Rod". The operator can rename it (§C).
- **Episode ids:** `rasa/concepts-01-agentic-memory` and so on. Each has its own recording sheet: a script, shot notes and the retake points.

## A.7 The recording day (in the pack)

- **One sheet for the whole day:** run order, estimated time per video, where to break, and a checklist per video: take the title card, run the example, capture the end-screen.
- **The thumbnail pose session (§B.2)** is scheduled into the same day, in the same light and wardrobe.

## A.8 Times (UTC)

| When | What |
|---|---|
| by 2026-09-27 01:00Z | recon SOW: queries checked, docs fetched verbatim, the Mantle install question put to the elders |
| by 03:00Z | drafts of all videos pushed; frames on the work volume |
| by 07:00Z | final pack and the day sheet; the operator's eye |
| after the recording | cuts, titles, descriptions, chapters; thumbnails (§B) |

If the operator records later in the day, the times move with him. If the pack can't reach six good videos, ZBS says so by 03:00Z with a cut-line. It does not ship six weak ones.

---

# Part B: the thumbnail system

## B.1 What "native to YouTube" means here (the checks)

These are the pass conditions. Each one that can be checked by a machine is a test:

1. **Size and format:** 1280×720 (16:9), JPG or PNG, and under YouTube's file-size limit, checked against YouTube's help page and cited.
2. **Legible at feed size.** Render at 1280×720, 320×180 and 168×94. The words must still read at 168×94. **At most three words,** set in a template font. **Never generated text.**
3. **One subject.** The face or figure covers at least a set share of the frame (ZBS proposes the figure from the first set), and one focal object.
4. **Safe zones:** nothing important under the bottom-right time stamp or the progress bar.
5. **Contrast:** subject against background, and text against its backing, measured.
6. **Brand:**
   - Rasa × Prof Rod for the concept series;
   - Prof Rod alone for profrod.ai;
   - each from its brand kit, with no other company's logo or mark.
7. **Honesty:** the thumbnail shows what the video teaches. No false claims, no fake UI, no invented quotes or numbers, per YouTube's thumbnail policy, cited.

## B.2 The pose library (phase 1, before the recording)

- **ZBS writes a shot list for the operator** of about 20 to 30 poses: expressions (surprise, focus, doubt, "aha"), gestures (pointing to one side, holding an object, arms crossed), and angles (straight on, three-quarter).
  - Plain background, even light and the recording-day wardrobe.
  - Shot on the recording day.
- **The photos are the operator's likeness.** They stay private:
  - kept on the work volume under `/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/poses/`, with a manifest (file, pose tags, sha256);
  - never in any git repository.
- **Only the operator's own likeness is used.** No other real person, Rasa staff included, appears in a generated image unless that person has consented in writing to the operator.

## B.3 The pipeline (phase 2, after the recording)

1. **Brief per video:** the one idea, up to three words, and the target emotion. ZBS proposes it; the operator can edit it.
2. **Generation, several variants per video:**
   - **Nano Banana (Google's Gemini image model):** Rod, from a pose photo, placed in a situation that shows the concept.
   - **Recraft:** backgrounds, props and a brand-consistent illustration style.
   - ZBS reads each vendor's current API docs and model names first, and cites them. **The elders assume no model name or version.**
3. **Composition in code,** with the studio's existing thumbnail renderer (`make thumbnail`, which renders through Chrome). The template places the cutout, the text and the brand mark. **Text is always rendered by the template.**
4. **Checks (§B.1) on every variant.** Failures are dropped automatically.
5. **The operator picks.** YouTube's own thumbnail testing, where the channel has it, is the operator's choice to use.
6. **A provenance manifest per final image:** the source pose, each prompt, the model and version, the seed, the cost, and the template version.

**Rules for the pipeline:**

- **Credentials:** `RECRAFT_API_KEY` and the Gemini API key live in the operator's `.env` (gitignored). They are never printed, logged or committed. Getting the keys is the operator's act (checkpoint 2).
- **No SDK packages.** Use plain HTTPS calls from Node, so no new npm dependency is needed. If an SDK turns out to be required, it goes to the elders first.
- **A spending cap per run,** set by the operator. The run stops at the cap and says so.
- **Generated images and pose photos stay out of git.** Only templates, code and manifests are committed.

## B.4 Order

1. **Phase 1, by 07:00Z on 2026-09-27:** the shot list (§B.2) and the check spec (§B.1), filed in a SOW.
2. **Phase 2, after the recording:**
   - the pipeline as one PR: templates, generator calls behind the cap, checks, and the manifest;
   - then thumbnails for the series;
   - then a profrod.ai template set.

---

# Part C: open questions (defaults apply if the operator doesn't answer)

| # | Question | Default |
|---|---|---|
| 1 | How many videos tomorrow? | 6 (the §A.2 rows) |
| 2 | The series name | "Agent Concepts · Rasa × Prof Rod" |
| 3 | Which channel publishes it? | @rasahq, co-branded profrod.ai |
| 4 | Recording start time | 09:00 London (08:00Z) |
| 5 | May ZBS install and run Mantle locally (§A.4 item 4)? | Yes, once the elders clear the package facts and the operator provides the key |
| 6 | Spending cap per thumbnail run | USD 10 |
| 7 | The numerals in Routed Gothic ("1" reads as "l") | Keep the brand face; the teaching figures use a clear numeral face, pending the operator's call (ZBS-SOW-33) |
