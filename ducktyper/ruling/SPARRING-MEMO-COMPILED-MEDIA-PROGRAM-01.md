# SPARRING MEMO — THE COMPILED-MEDIA PROGRAM (the concrete road from this pipeline to a frontier-grade lab)

**Created:** 2026-07-22 · **Last-updated:** 2026-07-22 · **Status:** ACTIVE
**Genre:** research program (concrete builds, measurements, claims — not positioning) · **From:** Sparring
**Replaces:** the two unfiled lab memos (HARNESS-LAB-THESIS-01, FUNDABLE-THESIS-02 — never landed; operator-rejected as framing-without-direction; their guardrails §4/§2 fold in here as one paragraph, §5). **Correction owned:** those memos cited survey confidence (incl. a 2-citation preprint) as settled evidence — instrument treated as ground. This memo's external evidence is ONE artifact: the operator's Code2Video extraction card + Q&A (primary-source, code-read), plus our own corpus.
**Ground:** the C2V card's five code-facts; our IR (ms-timed CompiledMoment, SCHEMA_VERSION 8, frozen, byte-identical); EDITORIAL-RECON P1 (IR has named slots, no pixel geometry); the EP-01 defect harvest; the LS cycle ledger (intent-level corrections + deterministic applier); Directive 4 (descriptor, swappable backend); the postrender memo's chartered gates.

## 0 — THE NORTH STAR (the demo that defines the lab, in the operator's own words)

**The studio that fits in a browser tab.** Text in → a LOCAL model authors a typed,
verified IR → a deterministic renderer draws it client-side → a branded, consistent,
editable video out. No server farm, no diffusion queue, no per-frame GPU bill. Every
arc below is a measurable step toward that demo, and every step ships from streams
that already exist. That demo — not a deck, not a framing — is what makes this a lab:
a capability nobody has, built on a substrate nobody else can copy without first
running a daily show through it.

## 1 — ARC ONE: PUT TIME IN THE VERIFIER (beat them where humans live)

**The C2V fact:** the failures surviving their entire repair-and-critique pipeline are
TEMPORAL — brief occlusions, mid-transition collisions — because `GridPosition` has no
time field; their whole QA substrate is timeless. Humans scored their layout 60.2
where the VLM judge said 90.6. **Our position:** the IR is already time-structured
(ms-timed moments); what it lacks is geometry (P1). C2V lacks time and has (crude)
geometry. Whoever has BOTH owns the axis humans actually judge.
**The build:** the SPACE-TIME OCCUPANCY LAYER — extend the compiler with declared
motion envelopes per element (slot/band + entrance/exit/tween windows the schema
already times), producing a queryable (x-band, y-band, t) occupancy structure. Then
the check the field cannot write: *"two elements occupy intersecting envelopes at the
same instant"* fails at COMPILE, before any render. This is the already-chartered L3
collision-gate program (postrender memo §1), upgraded from engineering fix to the
program's flagship claim; RQ's render-space measurement stays as the calibration
instrument (does the envelope model predict pixel truth — measured, then frozen as
constants, per RQ's own determinism lean).
**The measurement:** EP-01's defect harvest is the seed evaluation set — before/after
temporal-defect rates, plus human ratings on re-rendered fixtures. **The artifact:**
the temporal staging benchmark (our defect classes, formalized — the time-axis
successor to their static anchor test). **The claim:** first construction-time
spatio-temporal staging verification for generated media, with human-judged deltas.

## 2 — ARC TWO: THE FULL-ENVELOPE ABLATION (generalize their one honest table)

**The C2V fact:** their single most-validated result is the anchor-granularity
ablation (6×6 ≫ self-directed) — constraint helps — but they constrained ONLY
position, ONLY by prompt; and their two worst scores (Attractiveness, Visual
Consistency) are exactly the axes they left open. Colors, mobjects, timing: all free,
all bleeding.
**The build:** almost nothing new — a designed experiment on the ALREADY-RULED EP-01
comparison run. Three authoring conditions on identical briefs: (a) open code,
prompt-constrained (their regime); (b) position-only constraint (their regime,
faithfully); (c) our full typed IR — primitives registry, descriptor tokens for
color, schema-timed motion, construction-time validation. Frontier model AND a local
Qwen-class model per condition.
**The measurement:** parse rate · render-success · on-model rate (operator + VLM
judge, reported separately — their own card proves the judges diverge) · temporal-
defect count via Arc One's gates · repair cost in tokens/wall-clock (their 2.5×
inter-model token spread and 9.7× no-repair blowup are the numbers to beat).
**The claim:** full-vocabulary construction-time constraint captures the ablation win
across ALL score axes and deletes the brute-force repair tax — the generalization of
the one table they got right. This is the program's first paper, and Master's only
action item this week: fold this metric set into the comparison protocol before run 1
executes (one amendment to a ruled protocol).

## 3 — ARC THREE: ELEMENT IDENTITY (the consistency result they can't have)

**The C2V fact (confirmed code-level, Q4):** zero cross-section state — a matrix
shown in sections 2 and 4 is independently re-authored with nothing enforcing
matching anything; "the same element" has NO representation. Consistency rests on the
model happening to emit similar code.
**Our position:** the descriptor (brand constants), the AG registry (fingerprinted
assets), and the exposition surface (an element that PERSISTS across scenes by
design) are three-quarters of a cross-scene ELEMENT IDENTITY REGISTRY. **The build:**
formalize it in the IR — named element instances with stable identity, style, and
state across moments and scenes (the ruled-before-built persistence act the
postrender memo already fenced). **The measurement:** visual-consistency and
recurring-element human ratings, registry-on vs registry-off, on real episodes.
**The claim:** persistent element identity in the representation measurably closes
the consistency gap that pixel models can't address and code-branch prompt systems
don't represent.

## 4 — ARC FOUR: THE LOCAL DIRECTOR (the distillation that makes the tab demo real)

**The C2V fact (Q1):** the fluency cost is MODEL-DOMINATED — strong models write
mostly-valid code even against an illegible prose constraint (GPT-5: 19K tokens);
weak models drown in repair (o4-mini: 49K, their own commented-out TeX admits it).
The card's inference, which our IR is built to test: a MORE LEGIBLE structural target
pulls mid-tier models toward fluency.
**The build:** the production exhaust becomes training data — (brief → frozen IR)
pairs from every shipped artifact, plus the cycle ledger's intent-level corrections
(which are ALREADY the propose-within-primitives + deterministic-applier shape the
card says to steal — we built it before reading them). Fine-tune a small open model
against the IR; re-run Arc Two's grid per model generation.
**The measurement:** the frontier-vs-local gap ON OUR IR, tracked over tuning rounds
— the curve that says when the browser studio stops needing an API key. **The
claim:** a purpose-built IR plus production correction data closes the local-model
fluency gap for structured media authoring. This is the capability story, made
concrete: not "a director model" as a slogan, but a measured parity curve and a
dataset only this org produces.

## 5 — SEQUENCE, COST, AND THE STANDING GUARDRAILS (one paragraph, unchanged)

Order: Arc Two's metric amendment (this week, near-zero cost) → Arc One rides the
chartered collision-gate program (its research duty adds a fixture format, not a
program) → Arc Three lands with the exposition-surface design round already sequenced
→ Arc Four begins the day Arc Two produces its first (brief, IR) table and compounds
forever after. Nothing preempts content; every arc is exhaust from work the board
already carries — that remains the test that distinguishes a research program from
the engine-tinkering disease, and any arc activity that is not a byproduct of
shipping is suspect on sight. Funding follows artifacts, not before them: the Arc Two
table and the Arc One benchmark are what a grant application or a seed conversation
holds up; the tab demo is what a frontier conversation holds up. Naming the program
is the operator's canon act.

*One line: they proved constraint works and built it out of prompts and regex; we
already built it out of types and time — the program is four measured steps from
"our little pipeline" to the studio in a browser tab, and every step ships an
artifact someone can cite, fund, or fail to copy.*

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-07-22
