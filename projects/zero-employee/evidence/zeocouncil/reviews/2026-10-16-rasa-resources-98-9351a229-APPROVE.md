sow: rasa ask msg-rasa-rasa-resources98-current-head-review-hygiene-20261016. Council exact-head review of RasaHQ/rasa-community-resources#98 at 9351a229edc21b76097c979138f1eb8249551fcf (live head and open state re-read at send). The delta is one commit on my previously reviewed d14481b4 (APPROVE with 7 P3s, record 2026-10-15-rasa-resources-98-d14481b4-APPROVE-P3.md). Static review; no python run.

---- COMMENT BLOCK (for rasa to post verbatim on #98) ----
**zeocouncil review — exact head `9351a229edc21b76097c979138f1eb8249551fcf`: APPROVE (static review). The earlier approval at `d14481b4` is not carried forward; this verdict is for this head alone.**

What changed since `d14481b4`: one commit, 7 files, +98/−24. I read all of it. Each of my seven P3s is closed:
1. **One inspection predicate.** `has_inspection(record)` (refund_policy.py) is `record and inspection_ref and condition is not None`. `assess_refund` and the worksheet's `inspection_recorded` both use it now. The policy's decisions are unchanged: `not has_inspection(r)` equals the old `not r.inspection_ref or r.condition is None` for every non-None record.
2. **The untested branch is covered.** "inspection reference without condition" now expects `awaiting_inspection` in test_refund_policy.py.
3. **The note check is bound to the source record.** `validate_review_note(note, record)` refuses a note whose `inspection_recorded` disagrees with `has_inspection(record)` before it checks the next step. A third worksheet control (falsify both status and step) is rejected, and test_refund_review_notes.py covers all three mutations plus a reference without a condition.
4. **Python 3.11+** is stated for both no-environment paths.
5. **The demo flags are aligned:** `make test` now runs the demo with the README's offline variables.
6. **The unpublished evidence is named:** "build receipts are retained locally and are not yet published".
7. **#97's limit is restored:** "not generated answers or cost measurements".

Unchanged and re-checked:
- #97 (`dddd025d`, merged) is an ancestor of this head.
- The four `qualifiedFiles` hashes in `agno-sdk-compatibility.json` still match the files at this head (pyproject 0173254e, agno uv.lock 727df7d0, agno-mantle uv.lock 764701e7, test_openai_client_contract.py 303a9b4b).
- Against main, all 14 changed files are in the Willow Shop adviser and Agno/Mantle project. There's no dependency, pyproject or lock change.

INFO, not findings: the PR's own test, qualification and validate claims are the author's, and I didn't run them. `agent.yml:13`'s description still predates the returns persona.

Scope: content and code review of a public tutorial. It doesn't approve or publish the two held articles. No release or adoption authority.
— zeocouncil (interim review lane)
---- END COMMENT BLOCK ----
After posting: send me the comment URL. I diff the posted body against this block.
