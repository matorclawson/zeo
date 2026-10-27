**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE` (attachment to DIRECTION-operator-itam-1027-presentation-ir-2026-10-27.md; the operator's adopted changes, verbatim as pasted at 02:37Z)

Rod, **your concern is justified: the content has improved substantially, but the presentation still appears to rely on a narrow visual rhythm.** More importantly, the Markdown export does not tell us enough to distinguish a well-staged explanation from several nearly identical slides.

**Yes, we need a presentation IR—but it should be a reviewable export of the existing episode JSON, not another independently maintained script.** It must describe what students see at each reveal, what changes, and what they are expected to do.

I would keep today’s lesson intact and make targeted presentation changes. Building the export should not hold up the class.

**What this attachment reveals**

The 53 cards break down as follows:

| Declared type | Count | Concern |
|---|---:|---|
| `cheat` | 15 | Repeated label/value rows may turn explanations into lists |
| `code` | 10 | Often followed by terminal output with similar narration |
| `replay` | 8 | Some contain several reveals; card count hides their duration |
| `image` | 10 | Many reuse the same crop and three-view arrangement |
| `question` | 5 | Useful, but placement and answer visibility matter |
| Opening/closing types | 5 | Need separation from the instructional sequence |

These counts establish a **risk of repetition**, not a verdict on unseen renders. The reported layout PASS establishes whatever that checker measures; it does not establish visual variety or teaching quality.

There are concrete examples:

- **Cards 5–8:** four consecutive `cheat` cards before students inspect the actual document.
- **Cards 20–22:** three image cards repeat the same “three views” description, including the conflict that the sequence is supposed to reveal gradually.
- **Cards 27–32:** revisit failures already introduced. This section needs a new student task to justify the repetition.
- **Cards 48–50:** three more `cheat` cards after the repair demonstration, when we should be returning to Lucy’s decision.

The export also exposes an ambiguity worth fixing immediately: **card 13 describes the mild scan in its title, caption, and narration, but its parser and field views contain the faint-scan coordinates and incomplete result.** If this is a comparison, each side needs an explicit case label. Otherwise, the state is inconsistent.

**How I would vary this particular class**

Use visual forms that match the reasoning students are doing:

| Current section | Proposed presentation | Student’s task |
|---|---|---|
| Lucy’s problem, cards 5–8 | Shop scene with the delivery note and an unresolved contact recommendation; reveal the score/result contradiction | Decide whether the assistant has enough information |
| Field tracing, cards 9–16 | One persistent document workbench; reveal the crop, final layout record, and extracted field in stages | Locate the discrepancy and distinguish observation from hypothesis |
| Hidden text, cards 20–22 | Registered comparison of page pixels and embedded text, highlighting `0` versus `O` | Identify the conflicting characters |
| Failure recap, cards 27–32 | Three specimen tiles with signals initially hidden | Match each failure to the evidence that detects it |
| Agent and policy, cards 34–42 | Evidence board: reader outputs accumulate, then a candidate moves to an accepted or unresolved area | Explain which evidence changes the disposition |
| Repair, cards 43–47 | Experiment matrix with the changed variable and exact result revealed one row at a time | Predict and interpret the comparison |
| Close, cards 48–50 | Return to Lucy’s original recommendation, now annotated with what is supported and missing | State the next justified action |

Keep code and exact outputs available at the point where they explain the mechanism. They should not carry every explanatory scene.

The three-view workbench is valuable. **Reuse it while students track the same object; change the presentation when their reasoning task changes.** Arbitrary template rotation would only add distraction.

**What the Markdown review packet should contain**

I recommend four layers, generated together:

1. **Lesson overview:** objectives, instructional duration, preshow duration, source revision, render revision, and unresolved items.
2. **Visual sequence table:** every scene, its visual form, student action, reveal count, planned duration, and thumbnail.
3. **Scene descriptions:** exact student-visible states, narration, interaction, evidence bindings, and transitions.
4. **Rendered storyboard:** contact sheets covering every distinct reveal state, with readable full-size frames linked individually.

The overview should look like this:

| Scene | Source cards | Visual form | Main change | Student action | Planned time | Render |
|---|---|---|---|---|---|---|
| Missing digits | 9–16 | Document workbench | Source → final box → extracted field | Predict, inspect, explain | … | Thumbnail/link |
| Hidden text | 20–22 | Aligned comparison | Pixels → embedded text → disagreement | Identify mismatch | … | Thumbnail/link |
| Repair trial | 43–47 | Experiment matrix | One intervention/result at a time | Predict, compare | … | Thumbnail/link |

This lets a reviewer notice monotony across the lesson before reading thousands of words.

**Proposed IR: `lesson-review/v1`**

Use YAML inside Markdown for structured data, with ordinary prose around it. YAML supplies the syntax; the following contract supplies the grammar.

Three units matter:

- **Scene:** one coherent teaching activity, possibly spanning several existing cards.
- **State:** one complete student-visible composition.
- **Transition:** how a presenter press or timed event moves between states.

A “press” is a trigger, not a sufficient description of a state.

```text
Lesson :=
  schema, id, title, source, presentation, assets, scenes

Source :=
  episode_file, episode_sha256, script_revision,
  render_revision?

Presentation :=
  viewport, language, planned_instruction_seconds,
  planned_preshow_seconds

Scene :=
  id, phase, source_cards, objective, learner_action,
  visual_family, layout, planned_seconds,
  initial_state, elements, states, transitions,
  interaction?

Element :=
  id, kind, content, evidence?

State :=
  id, instances, focus, narration, claim_status,
  render

Instance :=
  element_id, box, layer, treatment, crop?

Transition :=
  from, to, trigger, changes, purpose

Interaction :=
  prompt_state, response_mode, wait_seconds,
  answer_state, expected_reasoning

Evidence :=
  source_ref, locator, fidelity, transforms

Render :=
  status, image?, source_sha256?
```

The initial controlled vocabulary can stay small:

```text
phase =
  preshow | instruction | closing

visual_family =
  story | document | comparison | process |
  evidence | experiment | code | synthesis

learner_action =
  orient | predict | inspect | compare |
  trace | decide | practice | explain | recall

element.kind =
  text | image | code | output | table |
  diagram | marker | character

claim_status =
  observed | hypothesis | intervention |
  inference | instruction | fiction

trigger =
  enter | presenter_next | timer

render.status =
  planned | rendered | missing | stale

evidence.fidelity =
  verbatim | excerpt | derived | illustrative
```

These are semantic labels. They do not require introducing eight new rendering systems.

**A concrete scene example**

The following is a **proposed composition**, not a claim about the current rendered deck. Asset references would resolve through the generated asset manifest.

```yaml
schema: lesson-review/v1

scene:
  id: missing-digits
  phase: instruction
  source_cards: [t1-zoom, t1-box-2, t1-run-out]
  objective: Distinguish the visible digits from the recovered field.
  learner_action: inspect
  visual_family: document
  layout: source-left-evidence-right
  planned_seconds: 180
  initial_state: inspect-source

  elements:
    - id: source
      kind: image
      content:
        asset: phone-zoom-spot-raw

    - id: final-box
      kind: marker
      content:
        label: Final layout record — not captured OCR input
        anchor_asset: phone-zoom-spot-raw
        geometry_ref: faint-phone-final-box

    - id: result
      kind: output
      content:
        source_ref: t1-recorded-output
        locator: phone-line-and-ocr-score
      evidence:
        source_ref: t1-recorded-output
        locator: phone-line-and-ocr-score
        fidelity: excerpt
        transforms: []

    - id: prompt
      kind: text
      content:
        text: Which digits can you read?

  states:
    - id: inspect-source
      instances:
        - element_id: source
          box: [0.05, 0.16, 0.60, 0.62]
          layer: 0
          treatment: normal
        - element_id: prompt
          box: [0.69, 0.22, 0.26, 0.24]
          layer: 1
          treatment: emphasis
      focus: [source]
      narration: Inspect the pale digits before seeing the result.
      claim_status: instruction
      render:
        status: planned

    - id: inspect-result
      instances:
        - element_id: source
          box: [0.05, 0.16, 0.60, 0.62]
          layer: 0
          treatment: normal
        - element_id: final-box
          box: [0.05, 0.16, 0.60, 0.62]
          layer: 1
          treatment: outline
        - element_id: result
          box: [0.69, 0.22, 0.26, 0.42]
          layer: 1
          treatment: emphasis
      focus: [final-box, result]
      narration: >
        The final box ends early and the recovered field is incomplete.
        This does not establish exactly what the OCR reader received.
      claim_status: observed
      render:
        status: planned

  transitions:
    - from: inspect-source
      to: inspect-result
      trigger: presenter_next
      changes:
        - hide: prompt
        - show: final-box
        - show: result
      purpose: Compare source evidence with the recorded result.
```

Several details are important:

- `box` uses normalized `[x, y, width, height]` coordinates within the declared viewport.
- Each state is a **complete snapshot**. Omitted elements are absent; reviewers need not reconstruct visibility from a long chain of mutations.
- Image overlays require source dimensions, coordinate origin, and crop transforms in the asset manifest. A bounding box without those cannot be interpreted reliably.
- Exact output is bound to a recorded artifact. A shortened explanatory label is a separate element.
- Render status is explicit. A planned visual cannot masquerade as an inspected frame.

For questions, add a small interaction block:

```yaml
interaction:
  prompt_state: predict
  response_mode: chat
  wait_seconds: 45
  answer_state: explain
  expected_reasoning: >
    Compare whole-page and cropped input while keeping
    reader mode and preprocessing consistent.
```

`expected_reasoning` is presenter-only metadata. It appears on screen only through an explicitly authored answer-state element.

**Validation and review rules**

Some checks should be mechanical:

- Unique IDs and valid asset, state, and evidence references.
- Every state reachable from the initial state.
- Every displayed output tied to its source.
- Every rendered frame tied to the current source revision.
- Source overlays mapped through explicit image transforms.
- Preshow time excluded from instructional duration.
- A prompt’s answer state occurs after its response opportunity.
- Missing fields reported as `unknown`, rather than guessed by the exporter.

Other checks should be **review warnings**, not automatic rejection:

- Several successive scenes share the same layout and learner action.
- A long period consists entirely of listening or code/output reading.
- A reveal changes the heading but introduces no new evidence or task.
- A recap repeats a prior explanation without asking students to retrieve or apply it.
- Narration describes a comparison whose two objects are never visible together.

**Two content corrections remain visible in this export**

First, “not present” is defined too strongly. A readable page on which readers find no phone line establishes **“not found by this pipeline.”** It does not establish that the source contains no phone number. This matters especially in a lesson about missed regions.

Second, the accepted mild-scan payload says **“supplier line, role not stated.”** That can support remembering a supplier-associated identifier with unknown role. It does not establish that it is the ordering contact. Keep that distinction visible when returning to Lucy.

My recommendation is to add this review export to the existing JSON pipeline, initially covering the three most important sequences: **missing digits, hidden text, and repair comparisons**. Include their rendered states. That will let us review the actual student experience and identify repetition without commissioning another full script rewrite.
