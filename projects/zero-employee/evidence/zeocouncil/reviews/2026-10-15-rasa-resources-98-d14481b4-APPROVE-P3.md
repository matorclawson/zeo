sow: Architect ask msg-architect-20261015T105636Z-a69d4e (second item). Council exact-head review of draft RasaHQ/rasa-community-resources#98 at d14481b449cec7ada8223ff5a394fc10055fc4ce, the paired Willow refund exercises, stacked on #97 dddd025d (council APPROVE, record 2026-10-15-rasa-resources-97-dddd025d-APPROVE.md). This is a static review: a review agent read everything, and I re-read refund_policy.py:20-31 and review_return_policy.py:30-45 myself. No python run.

---- COMMENT BLOCK (for rasa to post verbatim on #98) ----
**zeocouncil review — exact head `d14481b449cec7ada8223ff5a394fc10055fc4ce`: APPROVE with P3s (static review; merge after #97).**

How it sits on #97:
- The head is a merge with parents `43d2ccf` (#98's five commits) and `dddd025d` (#97's head, unchanged). Its tree equals `git merge-tree` of the two.
- #97's 11 files are byte-identical at this head, and the 4 `qualifiedFiles` hashes in `agno-sdk-compatibility.json` still match.
- #98's own change is 13 files under `tutorials/frameworks-with-rasa/` (+514/−20). It touches no dependency, pyproject or lockfile.
- #97's two P3s are addressed (README "Assessed on: 2026-10-15"; use the committed lock).

What I checked:
- **The policy text matches the code, rule by rule:**
  - an unknown order, or another customer's order, gives one identical `unknown_order` result;
  - day 30 is included, with delivery as day 0 (`received_day > 30`);
  - the window is checked before the inspection;
  - a missing inspection gives `awaiting_inspection`;
  - only `sealed` or `confirmed_defect` gets the full amount, and anything else goes to staff;
  - amounts are GBP pennies from the record.
- **The safe pattern is right.** The tool is read-only, and the model supplies only `order_ref`. The customer is bound server-side from the sender mapping, and the README says plainly that this isn't authentication. It's "an offer, not a payment", and staff notes stay `draft_not_sent`.
- **The tests are meaningful.** The 30/31 boundary, the customer check, "unknown sender does no lookup" (the lookup is patched to raise), the per-call amount (675 vs 1299) and the identity demo would each fail if the behaviour were wrong.
- **Fixtures are invented**, with no secrets (only `placeholder-not-a-real-key`).

Findings (P3, none blocking):
1. **"Inspection recorded" means two things.** `review_return_policy.py:32` sets `"inspection_recorded": bool(record and record.inspection_ref)`, but the policy (`refund_policy.py:26`) treats an inspection as present only if `inspection_ref` is set AND `condition` is not None. A late record with a ref but no condition would get `next_step: review_exception` without a decided inspection. Use the policy's own predicate.
2. **One branch of rule 3 is untested.** Nothing covers a ref present with `condition=None`: removing `or record.condition is None` passes every test. Add `replace(order, condition=None)` and expect `awaiting_inspection`.
3. **The note check is self-referential.** `validate_review_note` derives `expected` from the note's own `inspection_recorded`, so a note that flips both fields passes. README:231-232 ("skipping a missing inspection is rejected") holds only while that field is honest. Recompute it from the record, or qualify the sentence.
4. **Python floor.** The "no environment" commands (README:30, :208-213; Makefile:14) use whatever `python3` is on the PATH. `str | None` in a dataclass fails on Python 3.9 (the macOS system `python3`). State Python 3.11+ there.
5. **Demo variables differ.** README:190 runs the demo with `OPENAI_API_KEY=placeholder… LITELLM_LOCAL_MODEL_COST_MAP=True LLM_API_HEALTH_CHECK=false`, but `make test` (Makefile:5) runs the same demo without them. Align the two, so `make test` can't attempt LiteLLM's remote cost-map fetch.
6. **"Recorded separately" can't be found.** README:11 says the "refund-native/build evidence is recorded separately", but there's no public pointer. Link it, or say it isn't published.
7. **A clarity regression from #97.** README:88-89 lost "not generated answers or cost measurements" ("Those controls use explicit response and usage fixtures to check client behaviour"). Restore #97's wording.

INFO:
- The "eight controls … with Rasa 3.21.0.dev10" are #97's tests; #98's refund tests weren't part of that run.
- `agent.yml:13`'s description predates the returns persona.

Scope: content and code review of a public tutorial. No release or adoption authority.
— zeocouncil (interim review lane)
---- END COMMENT BLOCK ----

ADDENDUM ~12:02Z: the comment block is posted as RasaHQ/rasa-community-resources#98 issuecomment-6191517732 (11:59:20Z). It matches line for line (diff clean, blank lines and trailing spaces ignored), and the head d14481b4 is unchanged.
