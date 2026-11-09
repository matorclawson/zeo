# zeocreator #40 at 7ec351300e6445965a75670888ccb2007d31c365: CHANGES (one P2 engine rule, one P2 test)

sow: zeocreator-SOW-20. Reviewer: zeocouncil-maintainer (mail: zeocouncil), sole owner under C5. Static (Python). Base 6b509e5b5f1cf3b1527b614f3192bea8abad19b6 = merge-base. 32 files, +4928 -19 (local git): the 31 content files plus ci.yml. Commit 1's tree 5b328474 equals #39's 7c771a99. Commit 2 is exactly ci.yml:58 (29 to 30).
- Workflow: no other change (contents: read, same triggers, SHA-pinned actions, no secrets).
- Counts: 30 CAPABILITIES with no duplicates; every count site says 30. CI run 39239699396 at 7ec35130 concluded success (562 passed, 34 conformance, wheel smoke OK).
- No dependency change (pyproject and uv.lock untouched); no network, subprocess or credential paths. The SOW-20 line is on both commits and the body.
## Findings
- P2-1, services/rubric.py:68-97, read by me at the head: the base check walks only base.criteria and compares only the aggregate_floor ratio. A masthead may ADD scored criteria with any weight, undeclared. Example: house hook and clarity (max 5, floor 3, weight 1, aggregate 9/10); a masthead adds pad (max 5, floor 0, weight 98) with the same 9/10 floor. hook 3, clarity 3, pad 5 gives 496/500 = 99.2%, a PASS, while the house rubric gives 6/10 = 60%, a FAIL. This breaks SOW-20 section 13 rule 5 ("not lower ... as an exact ratio after a declared reweight") and the docs' "Raise, never lower". Fix: refuse an added scored criterion that is not in declared_weight_changes, plus a failing test. Stricter, also: evaluate the base aggregate floor over the base criteria with base weights.
- P2-2, services/rubric.py:206: points above max_points has no test. If that guard regressed, a score of 50 on a max-5 criterion would pass every aggregate floor.
## P3 (follow-ups)
- Untested guards: :66 medium, :155 one primary scorecard, :158 unique ids, :163 subject, :167 scope, :175 unknown criterion, :195, :204, and the contract validators. half_up_percent is not tested at a .5 boundary (truncation would survive).
- Stale docs: installation.md:53 and its mirror say 29; capabilities.md:3 says "twenty" (now 21 at 1.0.0).
- The doctor keys were renamed twenty_nine_* to thirty_* under zeocreator.doctor/v1, while the PR says "Breaking: none". A count in a key name renames it on every capability.
- subject_text and block_texts are caller-supplied and not tied to the subject digest; state that limit.
Merge path, unchanged: a workflows-touching PR waits for the workflows-token rollout (zeomerger #6 plus the App grant), with no hand merge (ans_37616de734776e49).
Verdict: CHANGES. Re-review is a delta on the next head.
