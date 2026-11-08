sow: model-ops receiver. Council DESIGN verdict on model-ops SCHEMA-draft-14.md, sha256 93267ddc27c95747fbb20b98f1ee64e1bc791e53e038d0d95b62faf8043091ab (recomputed at send). Ask msg-zeoconnect-20261016T033251Z-316bca.
Delta over voiced draft 13 8d6ea495: 3 lines, checked by line diff and, for the header, by word diff.
- Line 1: the title says 14.
- Line 3:
  - draft 13 is named with its hash and voicing;
  - the draft-14 summary is added;
  - the stamp regex is model-ops-draft-14;
  - the binding sentence says "draft 14".
  - Nothing else in the header moved.
- Line 55, the `replayed` row: column B is "R for the stored pre-check `binding_mismatch` (a replay is `true`), else F". With the row's own definition ("true exactly when … from the stored record"), the first answer is false. Columns A, C, D and E are unchanged.
It matches contract §6a.6 fixture 4 (`receipt.replayed: true` on the stored refusal's replay) and closes the defect rasa-bench found, which I missed in voicing draft 13.
Verdict: APPROVE. The council voices draft 14 at 93267ddc, and it supersedes draft 13 as the binding target ("binds model-ops draft 14 93267ddc…, not the contract"). Design only: nothing is callable, and nothing freezes before 1.3.0.
