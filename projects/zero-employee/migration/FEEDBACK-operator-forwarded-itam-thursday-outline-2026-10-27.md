**Created:** 2026-10-27 · **Status:** `ACTIVE` · Verbatim feedback forwarded by the operator about 18:04Z on 27 Oct, on outline v1.1 (https://github.com/matorclawson/org-zeroemployeeorg/blob/d3a7e31f53202b10ac3182c8062d6a79b3beb35c/projects/profrod-site/itam-chunking-20261029/OUTLINE-thursday-chunking-v1.1-2026-10-27.md). Applied by DIRECTION-operator-itam-thursday-outline-feedback-2026-10-27.md.

**The survey is a strong setting for Thursday, but I would change the outline before approving it.** It connects the handwriting questions to a consequential chunking problem: Lucy could receive perfectly readable text that is attributed to the wrong customer or question.

The central question should be: **“What must stay together for this answer to mean what the customer intended?”** Handwriting gives us uncertainty about the words; layout gives us uncertainty about their relationships. Chunking must preserve both.

The current proposal repeats a problem we already corrected on Tuesday: students mainly inspect recorded reader outputs. Keep those as a comparison and fallback, but students should also run a reader, inspect regions, and implement the chunking strategies themselves.

I would send profrod-ops these changes:

**1. Make the survey produce a visible, consequential failure.**

Start with Lucy asking: “What should we change about our prices?” Show an answer such as “Está bien así” detached from its question. Students cannot tell whether it concerns price, cleanliness, or flavor. Then reveal the page.

Use the same pages throughout the class. By the end, students should explain precisely why their improved representation answers Lucy’s question more faithfully.

Include these deliberate cases:

- An answer whose meaning depends on its question: “Too much,” “Nothing,” or “Yes.”
- A handwritten correction that changes the answer.
- An arrow connecting a margin note to an answer.
- An uncertain respondent identifier.
- An ambiguous checkbox selection.

Six respondents are enough for investigating mechanisms, **not for drawing customer-population conclusions**.

**2. Teach the hybrid-document distinction explicitly.**

Printed text and handwriting on the same page do not necessarily require different engines. They require identifying what evidence is available and testing which reading approach preserves it.

Distinguish two inputs students can inspect:

- A scanned form: both printed questions and handwritten answers are pixels.
- A PDF with an actual text layer plus handwritten annotations or images: text extraction may retrieve the questions while missing the answers.

Do not provide a “printed text layer” for the scan without explaining its origin. If it comes from the blank questionnaire template, label it **template information**, not text extracted from the completed scan.

Students should compare a full-page reading with a targeted answer-region reading. Ask what the crop improves—and what context it removes.

**3. Compare three chunking strategies, using identical source readings.**

| Strategy | What students implement | What it exposes |
|---|---|---|
| Fixed-size text | Split the concatenated page readings, with adjustable overlap | Broken answers and mixed respondents |
| Page-based | One chunk per questionnaire | Preserved respondent context, but unrelated answers compete |
| Question–answer-based | One record per response, linked to its source region | More precise retrieval, provided associations are correct |

Keep the reader outputs fixed during this comparison. Otherwise, students cannot tell whether an improvement came from reading or chunking.

Then introduce a separate experiment: change the reader output while keeping the chunker fixed. **Better chunking cannot repair incorrectly transcribed words.**

**4. Make uncertainty part of the representation.**

The proposed single `state` field is too coarse. Students should distinguish:

- Transcription status: verified, uncertain, or not assessed.
- Question association: verified or uncertain.
- Respondent identity: verified or uncertain.
- Selection status: clear, ambiguous, blank, or not assessed.

An uncertain respondent number must not become `R-006` merely because it is the sixth page. Preserve `page_id` as the stable source reference and leave respondent identity unresolved.

Likewise, preserve the raw reading separately from any normalized text. A margin answer may need **multiple source regions**, rather than one bounding box.

For retrieval, students can construct readable text such as:

> Question: What should we change?
> Answer: Lower the price of the small cone.

Keep provenance and uncertainty in structured metadata. Discuss which fields belong in searchable text and which are used for filtering or tracing evidence.

**5. Turn retrieval into an experiment students can measure.**

Prepare four to six questions before running the comparisons. Include:

- An explicit question about price.
- An indirect price comment: “Too expensive for such a small scoop.”
- A respondent-specific lookup.
- A question whose evidence is ambiguous or missing.

Students should inspect retrieved chunks and measure whether they contain the relevant answer, preserve its question and respondent, and expose uncertainty.

A simple local lexical retriever is sufficient for the default experiment, but label it accurately. It does not establish how embedding retrieval would behave. Also distinguish **retrieving relevant evidence** from generating a correct summary.

**6. Keep checkbox darkness as a baseline students can break.**

Darkness alone cannot reliably distinguish a selected box from a crossed-out selection. Printed borders can also dominate the measurement.

Have students measure the interior of each box, compare it with the blank template, and inspect the ambiguous examples. The successful outcome may be **“needs review,”** rather than identifying the intended selection.

Similarly, a visually empty free-text region and an OCR result containing no text are different observations. The latter does not establish that the customer left the question unanswered.

I would use this revised 90-minute route:

| Minutes | Activity | Student output |
|---|---|---|
| 0–8 | Lucy’s misleading answer; inspect the original page | Prediction and explanation |
| 8–23 | Hybrid documents and handwriting: run one reader; compare page and crop | Raw readings with uncertainty |
| 23–38 | Implement fixed-size and page-based chunks | Two failure cases and checks |
| 38–58 | Build question–answer records with provenance | Working structural chunker |
| 58–68 | Checkbox ambiguity and margin-answer association | Explicit unresolved cases |
| 68–83 | Run the same retrieval questions against all three strategies | Comparison table and explanation |
| 83–90 | Export evidence and unresolved items; exit ticket | Defensible answer to Lucy |

The four-reader comparison belongs in an extension. In the core session, **one live reader and a carefully labeled recorded comparison** leave enough time to go deep into chunking.

For the implementation, give the seat a firm requirement: **the notebook must contain its practice assets**, either embedded or generated locally. A manifest can verify embedded assets; it must not depend on an unpublished repository. We have already encountered that exact failure. Publishing a Colab link is a distribution step, not a prerequisite for producing a runnable notebook.

I would also revise the requested decisions:

- **Real handwriting:** strongly preferred for at least two examples. Font-rendered text is useful for controlled layout experiments, but does not validate performance on human handwriting. Proceed with synthetic fixtures while clearly marking this limitation.
- **Fonts:** routine implementation choice after verifying redistribution terms and glyph coverage; four fonts are not a teaching requirement.
- **Hosted reader:** optional comparison, not a blocker. Record the actual input, prompt, model identifier, output, and date.
- **Duration:** retain 90 minutes, with installation and model preparation handled before the session.
- **Repository:** not a blocker; deliver the self-contained `.ipynb` first.

**Acceptance should require a fresh Colab execution of the student path**, including its advertised live reader, plus checks that blank submissions and do-nothing functions cannot pass. Preserve the Tuesday review rules.

The lesson should end with students demonstrating: **“I can trace this retrieved answer back to the right question and source region, and I know which associations remain uncertain.”** That connects handwriting, document structure, and chunking into one coherent class.
