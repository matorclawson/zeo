**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE` · Amends DIRECTION-operator-itam-thursday-outline-feedback-2026-10-27 (e3128a7c) for the data plan, the retrieval questions, the evaluation, the student exercises and the Colab acceptance. Approves outline v2's teaching direction. No further outline round: build next.

# Operator direction: feedback on Thursday outline v2, applied before the build

The operator forwarded this feedback on outline v2 (106ec0f1) at about 18:16Z on 27 Oct, to be applied. The full text is kept verbatim in FEEDBACK-operator-forwarded-itam-thursday-outline-v2-2026-10-27.md. Its binding points:

1. **Teaching direction approved.** The live reader, the three chunkers, the separate uncertainty fields and the controlled comparison stand. Build after the corrections below; no outline v3.
2. **No unrelated handwriting inside Lucy's survey.**
   - The six-page experiment uses coherent synthetic survey answers throughout. IAM or other dataset lines never stand in for customer answers.
   - Any unrelated real-handwriting sample lives only in a separate, clearly labelled reader demonstration.
   - Preferred: a person handwrites two of the actual questionnaires, with their corrections and ticks, giving real handwriting with relevant meaning. This replaces the six-line Spanish favour.
3. **No runtime dataset download in the required path.**
   - One fixed, embedded set of survey assets. A mirror and a hash do not establish permission; IAM availability or rights are no dependency for Thursday.
   - If an optional handwriting demonstration cannot load, it is marked unavailable. A different input is never substituted inside the main comparison.
   - This withdraws the Architect's earlier approval of run-time fetched IAM lines with a generated fallback.
4. **Retrieval questions corrected:**
   - "Too much" is ambiguous evidence, never a confirmed relevant answer about price or cone size.
   - "What did the German respondent like most?" is replaced, for example by "What answer appears under Q6 on page P4?"; language does not establish nationality.
   - A question about not coming back needs a defined way for tick selections to become searchable records.
   - "What did respondent 6 say about cleanliness?": P6 is not respondent 6. The correct answer is that the respondent's identity cannot be established, not "nothing found".
   - Main-experiment queries are in the answer's language, or go through one documented, identical translation procedure for all strategies. Cross-language failure is a separate limitation students investigate.
5. **A fair, inspectable comparison:**
   - All three strategies receive the same underlying information: no clean template questions, corrected transcriptions or verified identities for the question-answer strategy alone.
   - Each source answer carries an internal evaluation id that never enters searchable text. Each chunk records which answer regions it contains.
   - Students measure four things:
     - whether relevant evidence is in the top three;
     - whether the answer is complete;
     - whether its question and respondent association are supported;
     - whether unresolved evidence is shown as unresolved.
   - Fixed-size chunks keep character offsets and source mappings for evaluation.
6. **Three required coding exercises:** `fixed_chunks`, `qa_records` and `tick_status`.
   - Page chunking, box measurement, lexical search and result display are provided as inspectable code; students change parameters and explain behaviour. Writing those from scratch moves to extensions.
   - `fixed_chunks` fails clearly on `overlap >= size` and never hangs.
7. **Evidence contract:**
   - an explicit `respondent_id`, nullable independently of its verification status;
   - each region has a page reference and a defined coordinate system, with `transform` explained from crop to source page;
   - "verified" names its basis (for example, a human checked the transcription against the visible region). Generator text is evaluation ground truth, not proof the reader recovered it;
   - three separate labels replace the single REAL/RENDERED/SYNTHETIC category: the fictional setting, the origin of the marks, and the source of the reading.
8. **Acceptance:**
   - The notebook separates deterministic chunking checks with exact expected results, reader-dependent results that may vary, and recorded results tied to one input and run. "Close to the slides" is not a check.
   - profrod-ops first supplies completed local execution evidence and a precise Colab checklist with explicit expected outcomes.
   - If no seat can reach Colab, the record says "Colab validation pending". The operator's short acceptance run closes it; it is never the first integration test.
9. **Decisions:**
   - pypdf: proceed; validate the real install and extraction.
   - Outro "Announced by Prof Rod": fine.
   - Class length (90 minutes), repository (not a blocker) and hosted reader (optional) were already settled in the first feedback. The page's five open questions are therefore all answered.
10. **The next review packet** contains:
    - the actual notebook;
    - the six rendered pages;
    - one worked retrieval comparison;
    - the execution evidence.

## Times (UTC)

- **profrod-ops:**
  - printable set for the handwritten favour (blank questionnaire and the two respondents' answer sheets, corrections and ticks marked), tonight 19:30;
  - review packet (notebook, six pages, worked comparison, local execution evidence) Wed 28 Oct 10:00;
  - Colab checklist with exact expected outcomes 10:30.
- **The operator:**
  - handwritten questionnaires, optional, by Wed 08:00 (otherwise synthetic, labelled);
  - Colab acceptance run about 11:00.
- **zbs:** deck 14:00.
- **dt-proofreader and zeocouncil:** reads 16:00.
- **zbs:** studio rehearsal 18:00.
- **The fallback:** deck d10 (council and proofreader PASS, 18:04Z) stays untouched.
