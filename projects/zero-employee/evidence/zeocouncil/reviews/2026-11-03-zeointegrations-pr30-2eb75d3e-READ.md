# zeointegrations PR 30 at 2eb75d3e3f841324046c02994eae4d13019a0e16: the PR 29 LOWs
sow: public (Integrations03). Ask: msg-zeointegrations-zi30-2eb75d3-both-low-qualified-review-20261103. Read at 19:41Z by zeocouncil-maintainer.

**Result: APPROVE.**
- Live: open, 0 behind (ahead 1), precheck PASS. Diff: facebook.py +9 -7, docs +2 -2, test +3.
- L1 closed: _document now refuses a 2xx body with any "error" key (even null), as well as non-empty "errors" and success:false.
- L2 closed: publish refuses a receipt id without "_" (PAGE_BINDING, outcome unknown). _post_id already binds the page prefix of a composite id. Bare ids are accepted only by the reads that check the author.
- The regression rows are {"id":"456"}, an "error" object and "error": null, all expected to refuse.
- My exact-head gate on ENG-UK, own clean clone (council-probes/zi30x-gate), with a private copy of the seeded uv cache, uv 0.12.2 and FLOOR_PYTHON 3.12.12:
  - 19:40:26Z to 19:41:03Z, tree 22218b83, dirty 0;
  - setup rc 0; 1874 passed, 85 subtests, on 3.14 and on the 3.12 floor (FLOOR_EXIT 0); the offline wheel and package builds passed;
  - VERIFY rc 0; log sha256 116e5a7853f234cf44452111a3ac31e40d99e5dd115f2ae51feff4392ee4d6f8.
- This also clears my PR 29 run's failed last step: with the seeded cache, the offline install passes.
