**Created:** 2026-10-26 · **Last-updated:** 2026-10-26 · **Status:** ACTIVE

# External council review of the ITAM document-processing outline (v5), Tue 27 and Thu 29 Oct 2026

The operator pasted his external council's review at about 16:06 UTC on 26 Oct 2026, with "regarding the itam class:". The Architect reads it as his yes to the topic, conditional on the restructure below. It binds outline v6, which the Architect checks point by point before the build. It does not return to the operator.

Reviewed outline: https://github.com/matorclawson/org-zeroemployeeorg/blob/f8934e8654a0d922511cb8deb9d5bc6704d49879/projects/profrod-site/itam-docproc-20261027/outline-v5-2026-10-26.md

## The council's seven points (summary, binding on v6)
1. **Two distinct promises.**
   - Tuesday: "Where did Lucy's phone number disappear?" Trace a document through the stages and locate failures. Result: a parsed document with field-level evidence and unresolved failures.
   - Thursday: "What is safe to remember from this document?" Result: a memory write with supported fields, provenance and explicit uncertainty.
   - Closing tests: Tuesday, identify the stage responsible for a missing or misplaced field; Thursday, handle a new document without silently inventing or misassigning information.
2. **Keep today's missing data separate from Tuesday's experiment.**
   - Today's fixture shows the phone absent from some records, which does not establish an OCR failure.
   - Tuesday's controlled experiment creates a note with a known phone, degrades it, and observes where it is lost.
   - Lucy's goal is concrete: call the supplier to confirm Saturday's delivery. A missing number blocks the action; a wrong number causes a different problem, and that difference drives the acceptance policy.
3. **Open Tuesday with the surprise.**
   - Show page OCR score 0.986 next to the incomplete phone, and ask "Would you let the assistant use this number? What does that score tell you?"
   - Sequence over 90 minutes, not 80:
     - 0-10: Lucy needs to make the call.
     - 10-25: follow the field.
     - 25-40: choose a reading route, comparing born-digital text, a scan, and questionable embedded text.
     - 40-60: diagnose three failures.
     - 60-75: the agent in control, with the existing hosted session and Jev.
     - 75-85: student repair exercise.
     - 85-90: return to Lucy.
   - Keep both required integrations.
4. **Visual centrepiece: one inspectable document in three synchronised views.**
   - The views are original page, parser representation and application field, revealed one transformation at a time.
   - Zoom into the digits before showing outputs.
   - Show the heavy scan ending with the system stopping and asking for a better source, not always a rescue.
   - Code excerpts stay brief, only to explain an observed mechanism.
5. **Thursday needs a richer fictional supplier packet:**
   - delivery note;
   - contact section with separate ordering and billing numbers;
   - terms with delivery windows and a cancellation deadline;
   - a table continuing onto a second page.
   Compare a fixed-size split with a structure-aware split on the same question and document, then repair it and rerun retrieval. The Docling label/value result is a structure problem, not chunking evidence, so demonstrate the failure stages separately. Show that field extraction can work on regions or structured elements while chunking prepares retrieval.
6. **Stronger acceptance logic.** Five distinct checks:
   - expected format;
   - source-region support;
   - independent agreement;
   - match with the supplier record;
   - correct contact role.
   A mismatch with the record triggers investigation, never automatic replacement. Distinguish the states not present, unreadable, conflicting and not yet processed.
7. **Tighten research claims.**
   - Reading-order code suggests, not proves, the cause.
   - Marker's short-block exclusion limits that check only.
   - Zero extracted characters means the text route yielded nothing, not definitive proof the page is a picture.
   - A valid typed result can still be wrong or misassigned.
   - The four-tool comparison is scoped to this fixture and these configurations.
   - Benchmarks, unread datasets and advanced chunkers go to supporting material.
   - Main measure: was the required field recovered correctly, attached to the right entity, and supported by inspectable evidence?

**Close:** the final demonstration returns to Lucy's call. The assistant either provides a supported contact number or explains precisely what evidence it still needs.
