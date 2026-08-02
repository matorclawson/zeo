# SPARRING MEMO — COMPILED-MEDIA PROGRAM, AMENDMENT 02 (folding C2V-DOC-01: the silent-video reframe and the per-arc corrections)

**Created:** 2026-07-22 · **Last-updated:** 2026-07-22 · **Status:** ACTIVE — supersedes-in-part SPARRING-MEMO-COMPILED-MEDIA-PROGRAM-01 (arcs stand; their claims sharpen and one SCOPE reframe lands)
**Genre:** program amendment · **From:** Sparring · **Trigger:** C2V-DOC-01 received (the artifact-holding Claude's 24-answer interrogation response — exemplary discipline: per-claim tags, greps named, two self-corrections). Per the work order's contract, every arc-affecting change is stated here explicitly.
**Ground:** C2V-DOC-01 exclusively (its citation convention governs; where it corrected the earlier extraction card, the correction wins).

## 0 — THE SCOPE REFRAME (Q22 — the headline): CODE2VIDEO IS SILENT

Confirmed at code level with named greps: no TTS, no audio track, no narration
anywhere — a silent animated-slideshow generator, benchmarked on TEACHING
EFFECTIVENESS against 3Blue1Brown videos that carry full narration, with the
asymmetry never flagged in the paper (their own relearn prompt even says
"narration" while feeding a silent mp4). **Amendment:** the program's competitive
framing changes from "beat their layout" to **"own the modality they never
entered."** Our pipeline — fully voiced, word-timed, character-performed, with
audio-visual synchrony as a first-class compiled property — is not an increment on
Code2Video; it is a different artifact class. Their TeachQuiz numbers measure
VISUAL-ONLY knowledge transfer; ours would measure the audio-visual artifact. The
north star (the browser-tab studio) is unchanged; the positioning sentence in any
paper, grant, or pitch now leads with the modality gap, with the layout/temporal
win as the second punch, not the first.

## 1 — ARC ONE AMENDMENTS (the space-time verifier: claims upgraded to airtight)

- **The timeless substrate is now publish-grade by THREE independent mechanisms**
  (Q3): no time field in `GridPosition`; a time-incapable repair vocabulary (the
  applier regex-matches only the two `place_*` calls); and — the gift — the critic
  prompt EXPLICITLY instructs *"Do not give the video timestamp."* They didn't
  merely omit time; they forbade it. Cite verbatim.
- **The geometry ceiling is lower than the program assumed** (Q23/Q6): there is NO
  rectangle/intersection/distance math anywhere in their code — conflict detection
  is a string table of model-DECLARED cell assignments handed to a VLM; even cell
  membership is never verified. And `place_in_area` is a point primitive in
  disguise (centroid of two cells; region size never affects scale; overflow
  unhandled; no z-order). So BOTH their primitives are point placements — a real
  containment/region primitive, real interval math, and any time-axis math are all
  unclaimed. Arc One's claim strengthens from "first temporal verifier" to "first
  system doing ANY computed geometry, static or temporal, in this lane."
- **Validation-depth contrast** (Q7): their pre-render gate stubs out `construct`
  entirely — compiles + imports + instantiates, nothing more. Our
  construction-time validation is strictly deeper; state the contrast plainly.
- **Benchmark differentiation** (Q21): their entire acknowledged failure surface
  is static-spatial + asset-visibility; temporal/mid-motion collision and
  pacing/dead-air defects appear NOWHERE in their failure archaeology — the −30 EL
  inference is the only trace. The temporal and pacing defect classes are
  therefore ours to define; seed them from the EP-01 harvest, cite their absence.
- **JUDGE DOCTRINE (Q16 — corrects the program's own eval design):** VLM
  forgiveness is AXIS-SPECIFIC, not general. Element Layout: VLM +30.4 over
  humans. But Attractiveness (−9.6) and Visual Consistency (−7.8): humans are the
  MORE generous judges. Plus ceiling saturation (3B1B pinned at 100 on four VLM
  axes, spread under humans; no caveat in their TeX). **Consequence: Arc One's
  win lands on exactly the axis a VLM judge cannot see — human-graded EL is
  mandatory for the flagship result; VLM-only evaluation would literally miss our
  contribution.** The metric protocol's human/VLM-reported-separately rule is now
  load-bearing, not hygiene.

## 2 — ARC TWO AMENDMENTS (the ablation: replication secured, baseline rebuilt)

- **Condition (b) is now exactly replicable:** C2V-DOC-01 Appendix A carries the
  verbatim Planner/Coder prompts and grid geometry; the prose IS the condition.
- **Their cost baseline cannot be lifted** (Q8): one aggregate token counter across
  all stages; no Planner/Coder/repair/Critic split exists in code or TeX. Our
  ablation instruments per-stage cost from day one — a table they cannot produce.
- **Sampling contrast is airtight** (Q13): provider-default temperature, no seed,
  no top_p, no system prompt, across every backbone. Determinism-by-construction
  vs determinism-impossible-except-by-cache is a clean, quotable contrast.
- **MMMC head-to-head: priced FEASIBLE at low-moderate glue** (Q10) — their AES +
  TQ evaluators run on our mp4s (swap Azure endpoints, supply a key, point at our
  outputs). Caveats before committing: the 3B1B ceiling row is irreproducible
  (topic strings ship, videos don't); the MCQ count discrepancy (paper says 10,
  shipped JSON shows 5 — verify before citing any N, Q9); repo LICENSE and MMMC
  data license are NOT in the artifact — clear both at source before running or
  quoting (Q20). Master prices whether the head-to-head enters run 1 or waits.
- **TeachQuiz: adopt the shape, redesign the controls** (Q17): topic string
  visible to the student, prompt-only "unlearning," same model family as
  generator/judge/student. Our version fixes the controls — and gains a design
  wrinkle their instrument can't have: our artifact carries an audio channel, so
  we can score with-audio vs muted and MEASURE the narration channel's
  contribution to knowledge transfer. That single comparison is a result their
  entire pipeline cannot produce, and it quantifies §0's modality claim.
- **Their efficiency numbers are non-portable** (Q19): wall-clock includes render
  + API latency + repair, hardware undisclosed (grep-confirmed absent). Build our
  own baseline; and note (Q15) the authors' own commented TeX ANNO — "Efficiency
  not recommended to mention here" — their soft spot, by their own annotation.

## 3 — ARC THREE AMENDMENT (identity: confirmed, honestly bounded)

The no-shared-style finding is now exhaustive (Q12): for the entire animation
region there is no fixed font, stroke, size, or palette — only convention prose
re-sent per independent generation plus shared grid coordinates. But per Q11,
concrete cross-section drift CANNOT be exhibited from the artifact (no cached
outputs; figures unviewable). **Amendment to Arc Three's claim language: "a real,
unmeasured hole," never "a demonstrated defect"** — the structural fact (nothing
prevents drift; "the same element" has no representation) carries the argument
without overclaiming an exhibit we don't hold.

## 4 — ARC FOUR AMENDMENT (the local director: whitespace flatly confirmed)

Q14: entirely closed-model — six proprietary backbones, `requirements.txt`
comment "Machine Learning / Deep Learning (NOT USED)", no local inference path,
greps for llama/qwen/mistral/vllm/ollama all empty in code and TeX. The
open-weight lane is empty by construction, not by our reading. State it flatly in
any Arc Four framing.

## 5 — SMALL LEDGER (verify-before-cite items, carried forward)

MCQ count 10-vs-5 (Q9) · LICENSE + MMMC terms at source (Q20) · the 20
human-study topics and rater instructions are ABSENT from the TeX (Q16) — our
human study publishes both · Q1's simultaneity question is UNDETERMINED by the
artifact (no cached outputs): say "unguided and uninspected," not "absent."

**Filing note:** C2V-DOC-01 itself must land in the org repo as the canonical
extraction — if its author hasn't committed it, either have them file it or say
the word and Sparring stages it verbatim from the relay; a document this good
should not live only in a chat paste.

*One line: the interrogation bought three upgrades — the timeless-substrate claim
is now airtight with their own "do not give the timestamp" as the kicker, the
judge doctrine now requires human-graded layout or our win is invisible, and the
silent-video fact reframes the whole program from beating their layout to owning
the voiced modality they never entered.*

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-07-22
