**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE` · SUPERSEDES the Thursday outline v1.1 (e48d0ecd) route and decisions, and the decks built from it (d3 to d9, and d10 if built). It amends DIRECTION-operator-itam-thursday-survey-handwriting-chunking-2026-10-27 (78ee740a); the topic and problem setting stand.

# Operator direction: feedback on the Thursday chunking outline, to be applied in full

The operator forwarded this feedback on outline v1.1 at about 18:04Z on 27 Oct, to be applied. The full text is kept verbatim in the Architect's mail to profrod-ops (msg-architect, 27 Oct about 18:05Z). Its binding points:

1. **Central question:** "What must stay together for this answer to mean what the customer intended?" Handwriting gives uncertainty about the words; layout gives uncertainty about their relationships. Chunking must preserve both.
2. **Students run a reader and implement the chunkers themselves.** Recorded outputs are only a labelled comparison and fallback. The core session uses one live reader; the four-reader comparison moves to an extension.
3. **A visible, consequential failure first.** Lucy asks "What should we change about our prices?" and sees "Esta bien asi" detached from its question. The same pages are used all class. Deliberate cases:
   - question-dependent answers ("Too much", "Nothing", "Yes");
   - a handwritten correction;
   - an arrow from a margin note;
   - an uncertain respondent id;
   - an ambiguous checkbox.

   Six respondents investigate mechanisms; they support no claim about the customer population.
4. **Hybrid documents made explicit.**
   - A scanned form, where everything is pixels, is contrasted with a PDF that has a real text layer plus handwritten annotations.
   - Any template text is labelled as template information, never as text extracted from the scan.
   - Students compare a full-page reading with an answer-region crop, and ask what the crop gains and what context it loses.
5. **Three chunking strategies on identical readings:** fixed-size with overlap, page-based, and question-answer-based with linked source regions. A separate experiment changes the reader while the chunker stays fixed: better chunking cannot repair wrong words.
6. **Uncertainty in the representation:**
   - transcription status (verified, uncertain, not assessed);
   - question association (verified, uncertain);
   - respondent identity (verified, uncertain);
   - selection status (clear, ambiguous, blank, not assessed).

   page_id is the stable source reference; no R-006 from page order. The raw reading stays separate from normalised text, and a record may have multiple source regions. Searchable text is kept apart from filter and provenance metadata.
7. **Retrieval as a measured experiment.**
   - Four to six questions are fixed in advance: an explicit price question, an indirect price comment, a respondent lookup, and an ambiguous or missing case.
   - Students check whether each retrieved chunk contains the answer, keeps its question and respondent, and exposes its uncertainty.
   - The local lexical retriever is labelled as such, making no embedding claim. Retrieval is kept distinct from summary generation.
8. **Checkbox darkness is a baseline to break.** Measure the box interior against the blank template; "needs review" is a valid outcome. A visually empty region and an empty OCR result are different observations.
9. **Route (90 minutes, installs and model preparation handled before the session):**

| Minutes | Activity |
|---|---|
| 0–8 | Lucy's misleading answer, then the page |
| 8–23 | Hybrid documents, one live reader, page against crop |
| 23–38 | Fixed-size and page-based chunks |
| 38–58 | Question-answer records with provenance |
| 58–68 | Checkbox ambiguity and margin association |
| 68–83 | The same retrieval questions against all three strategies |
| 83–90 | Export, unresolved items, exit ticket |

10. **Implementation requirements:**
    - The notebook contains its practice assets, embedded or generated locally, verified by a manifest. It never depends on an unpublished repository.
    - The Colab link is a distribution step, not a prerequisite.
    - Acceptance requires a fresh Colab execution of the student path, including its advertised live reader, and checks that blank submissions and do-nothing functions cannot pass.
    - The Tuesday review rules hold.
11. **Decisions:**
    - Real handwriting is strongly preferred for at least two examples; synthetic fixtures are allowed with their limitation marked.
    - Fonts are routine, once redistribution terms and glyph coverage are verified.
    - The hosted reader is optional; if used, record its input, prompt, model, output and date.
    - The class stays 90 minutes.
    - The repository is not a blocker; deliver the self-contained .ipynb first.
12. **End state:** "I can trace this retrieved answer back to the right question and source region, and I know which associations remain uncertain."

## Times (UTC, Wed 28 Oct)

- **profrod-ops:** outline v2 at 21:00Z tonight; notebook v2 rendered on ENG-UK at 10:00Z.
- **Fresh Colab run of the student path:** 12:00Z.
- **zbs:** deck at 14:00Z.
- **dt-proofreader and zeocouncil:** reads at 16:00Z.
- **zbs:** studio rehearsal at 18:00Z.
