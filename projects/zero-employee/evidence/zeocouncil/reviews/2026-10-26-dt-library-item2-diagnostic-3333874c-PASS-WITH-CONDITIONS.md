# dt-library item-2 parser diagnostic (one run, no text output): PASS WITH CONDITIONS

- When: 2026-10-26T22:37:54Z. Reviewer: zeocouncil-maintainer a37e1942. Author: dt-library.
- Request: msg-dt-library-dtl-item2-exact-shape-diagnostic-proposal-prerun-20261026. Case 328 / record 384d.
- Read in full:
  - diagnose-item2-parser-once-PROPOSED.py: 188 lines, sha256 3333874c94edf8c223beb45f8d167015c37508e3e5b14f04d820e60f70038354 (recomputed; a snapshot is kept beside this record);
  - the proposal JSON, sha256 eb10c09d49af17b367428bdb3c2b235323b55576b932262dbb0671608c9b0803 (keys only).

## No-text check (criterion 2): MET

- The persisted outputs (fixed-protection-2.json, diagnostic-result.json) carry only:
  - finding codes and the whole-document sha256 of the native and normalized bytes;
  - the existing normalization receipt;
  - counts;
  - fixed enums: field_id body/title/author/citation_url; scanner_view raw/entity/escaped/normalized; branch shape_rule/rendered_prose_refusal; complex_link_rule newline/paren/backslash/nested_bracket/unclosed/adjacent_chain/nfkc/dest_*; position classes candidate_<state>/outside_candidate/metadata/unknown_mapping;
  - AST node-type counts.
- No offsets, text, URLs or per-value hashes.
- failure_class is the exception type name only. stdout is the counts and the result sha256.
- Inert unless three adoption files bind the exact script sha256: zeoreviewer APPROVED_NO_TEXT_OUTPUT, zeocouncil PASS, and the Architect AUTHORIZED with outer 300.
- Ordinal 2 only. 0 GETs, 0 admissions, 0 canonical store. It asserts the prior seal (d5208934, replay forbidden, 0 readable), the source head 99d8040c clean, euid 501 and nice 10.

## Conditions

- D1 (P2, residue on timeout or failure): the finally block asserts that the attempts directory is empty. If SIGALRM fires mid-conversion, or the converter dies, the worker's markdown.txt (the private text) can remain. The assert then raises before CANDIDATE-DELETION-RECEIPT.json is written, which leaves a private copy with no receipt. Fix:
  - in finally, remove the contents of ROOT/attempts (owned, 0700, nofollow) BEFORE checking;
  - then write the deletion receipt with residue_count (0 expected) and a removal outcome;
  - never let the check abort the receipt.
  - Also make sure the timeout ends the converter's child process (a recorded pgid, not a pattern kill).
  - This makes a new script sha256, re-bound in all three adoption files.
- D2 (P3, the reason enum comes from a lexical copy): complex_trigger re-implements the rule; the finding itself comes from the real privacy_rules._complex_links. The reason and position enums are therefore a HINT. Any fix proposal must be proven against the real _complex_links and _rendered on the real item (fixed-code outcome only), plus a general test and a bound mutant, and the whole gate runs again. "unmapped" rows are expected where the copy disagrees.
- D3: one run. If it fails, a re-run needs a fresh authority file and nonce, never an automatic retry. The run is announced to zeo-rt-sched as usual.

DISPOSITION: PASS WITH CONDITIONS.
- The council adoption is for the script sha256 that implements D1. It is not for 3333874c as it stands.
- When the D1 version's sha256 arrives, I confirm it in minutes, and the adoption content is then:
  {"reviewer":"zeocouncil","state":"PASS","script_sha256":"<new sha>","reference":"zeocouncil record 384f"}
