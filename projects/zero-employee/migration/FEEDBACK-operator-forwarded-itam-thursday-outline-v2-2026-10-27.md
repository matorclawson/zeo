**Created:** 2026-10-27 · **Status:** `ACTIVE` · Verbatim feedback forwarded by the operator at about 18:16Z on 27 Oct, on outline v2 (https://github.com/matorclawson/org-zeroemployeeorg/blob/106ec0f1cf6d5d1a8392a925ac3247c6cf83e7d5/projects/profrod-site/itam-chunking-20261029/OUTLINE-thursday-chunking-v2-2026-10-27.md). Applied by DIRECTION-operator-itam-thursday-outline-v2-feedback-2026-10-27.md.

**V2 is much closer. Approve the teaching direction, but change the data plan and evaluation before building.** The live reader, three chunkers, separate uncertainty fields, and controlled comparison now form a coherent lesson.

The remaining problems could undermine what students learn.

**1. Keep unrelated handwriting out of Lucy’s survey.**

“Real handwriting is used where the words do not matter” is the wrong compromise for a lesson about preserving meaning. Newspaper sentences and lecture notes cannot serve as customer answers. Query 3—“What did the German respondent like most?”—would then have no meaningful survey evidence behind it.

Use coherent synthetic survey answers throughout the six-page experiment. Put any unrelated real-handwriting samples in a clearly separate reader demonstration. Ideally, someone handwrites two of the actual questionnaires, including their corrections and ticks. That gives us real handwriting with relevant meaning.

**2. Reject runtime dataset downloads as the self-contained solution.**

A public mirror and a hash do not establish permission to use or redistribute a dataset. Avoid making IAM availability or unresolved rights a dependency for Thursday.

More practically, replacing a failed download with generated handwriting changes the experimental input. The matching recorded readings then become unavailable, and students may be comparing different documents.

Use one fixed, embedded set of survey assets. If a separate optional handwriting example cannot be loaded, mark that demonstration unavailable. **Do not substitute a different input inside the main comparison.**

**3. Correct the retrieval questions and their expected answers.**

Several currently introduce confounding factors:

| Proposed question | Required correction |
|---|---|
| “Which customers think the small cone is too expensive?” | “Too much” alone does not establish either price or cone size. Include it as ambiguous evidence, not a relevant confirmed answer. |
| “What did the German respondent like most?” | Requires a meaningful survey answer and evidence identifying the respondent. Language alone does not establish nationality. Prefer “What answer appears under Q6 on page P4?” |
| “Did anyone say they would not come back?” | Define how checkbox selections become searchable records. Otherwise the retriever never receives the evidence needed to answer. |
| “What did respondent 6 say about cleanliness?” | Do not equate P6 with respondent 6. The identifier is uncertain. The correct response is that respondent identity cannot be established, not simply “nothing found.” |

Also, English queries against Spanish and German answers test language matching as well as chunking. For the main experiment, use queries in the answer’s language or an explicitly documented, identical translation procedure across all strategies. Leave cross-language failure as a separate limitation students investigate.

**4. Make the chunking comparison fair—and inspectable.**

All three strategies should receive the same underlying information. If only the question–answer strategy receives clean template questions, corrected transcriptions, or verified identities, the experiment changes more than chunking.

Assign each source answer an internal evaluation ID that is never added to searchable text. Track which answer regions each chunk contains. Students can then measure:

- Whether relevant evidence appears in the top three.
- Whether the answer remains complete.
- Whether its question and respondent association are supported.
- Whether unresolved evidence is presented as unresolved.

For fixed-size chunking, retain character offsets and source mappings for evaluation. Splitting searchable text does not inherently require discarding provenance; students should understand that distinction.

**5. Reduce the number of functions students must write.**

Seven implementations plus OCR inspection, checkbox analysis, retrieval evaluation, and written explanations is too much for the proposed 90 minutes.

Make these three the required coding exercises:

- `fixed_chunks`
- `qa_records`
- `tick_status`

Provide inspectable implementations of page chunking, box measurement, lexical search, and result display. Students change their parameters and explain their behavior. Put implementing those helpers from scratch in extensions.

For `fixed_chunks`, include boundary cases such as `overlap >= size`, which must fail clearly rather than hang.

**6. Tighten the evidence contract.**

The record needs an explicit `respondent_id`, nullable independently of its verification status. Each region needs a page reference and a defined coordinate system. Explain how `transform` maps crop coordinates back to the source page.

“Verified” must name its basis: for example, a human checked the transcription against the visible region. Knowing the text supplied to the synthetic generator is evaluation ground truth; it is not proof that the reader recovered it.

Use separate labels for the document’s fictional setting, the origin of its marks, and the source of its reading. A synthetic questionnaire can contain genuine human handwriting; one `REAL/RENDERED/SYNTHETIC` category cannot express that cleanly.

**7. Change the Colab acceptance criterion.**

“Final numbers are close to the slides” is not a sufficient check. Live OCR can vary, but the notebook should distinguish:

- Deterministic chunking checks with exact expected results.
- Reader-dependent results that may vary.
- Recorded results tied to a particular input and run.

The seat should first supply its completed local execution evidence and a precise Colab checklist. If it cannot access Colab, record **Colab validation pending**. Rod’s short acceptance run can close that gap; it should not become the first integration test.

My decisions on the open points are:

- **Handwriting:** change the proposed mixing of unrelated dataset lines into survey responses.
- **pypdf:** proceed as an implementation choice; validate the actual installation and extraction.
- **Runtime dataset fetches:** remove from the required path.
- **Operator Colab checklist:** proceed after local qualification, with explicit expected outcomes.
- **Outro:** “Announced by Prof Rod” is fine.

**Proceed with the build after these corrections; another outline round is unnecessary.** The next review should contain the actual notebook, six rendered pages, one worked retrieval comparison, and execution evidence. That will let us assess whether the lesson works for a student, rather than whether the outline incorporates our wording.
