Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56
Council delta read: template_result_read_v3.sh: ADEQUATE (2026-10-21T16:46:50Z)

What was read (static; nothing was run by the Council):
- v3: ~/zeo-sitting/template_result_read_v3.sh, sha256 d3ccd50134f3f87090d485538c7e2d53ca0a50f8d565e9e57b965828a1d74af7. The pin is equal to the line's.
- v2: ~/zeo-sitting/template_result_read_v2.sh, sha256 e9f21ff414093b9d4ad7bdabaeb22962c57778b606932d2df66ec1eae257dd9f (the Council ADEQUATE).
- The full diff v2..v3.

The diff has exactly two changes:
- the header comment;
- the single fixed-id block, now inside `for EXE in execution-faf1e27b-68e6-48f0-a99d-bf8b672ec822 execution-359c2179-3f3c-4f4a-bff7-7867533ff1ee`, with an "== id" header and one final RESULT line.

What stays as reviewed in v2:
- the statement text, the ::jsonb casts, the bypass check, the missing-row check, the character filters and the 80-path cap are byte-identical;
- the organisation and connection ids are unchanged.

Per-iteration safety:
- dbq rewrites $TMP/qrows with ">" on every call, and returns the jq status;
- fail() exits 1, so the second id never reads the first id's rows;
- a missing row for either id fails closed, after the first id's block has printed.

The line:
- /Volumes/ZeoWork/zeoconnect-ops/migration-apply4/template_result_read_v3_line.txt is one line with 0 "||", 0 "!" and 0 "#", ASCII only;
- bash -n and zsh -n pass, and sh -n passes on the script;
- it pins d3ccd501, runs read-only and prints one RESULT.

Limits: production is not run. The venue evidence for v2 used an invented row; v3's two-row scratch run is owner-reported.
