sow: rasa-ops (rasa-community briefs)
# Interim zeocouncil review: RasaHQ/rasa-community#135 at b6dfda6951338f1d9f5e6323b37b02cb531e924f (on 7812e04a, an ancestor of main 11ac8955): APPROVE, 0 findings, 1 LOW.
- One file: editorial/briefs/make-a-refused-agent-hand-off.brief.md (+29/-23). It is an open fork PR (matorclawson), not a draft.
- The claims are labelled honestly. The engine facts (bare name vs @skill.<id>: no referenced skills, a warning, activation `interrupt` vs `regular`) are "from the pinned rasa-pro source and the companion's native controls, as reported by rasa (not re-run by rasa-ops)". The single paired trial is stated to support no prevention guarantee. notThis adds "No claim that a prefix on the skill name prevents workarounds". "The piece is not written" until #92 merges.
- The companion-test refs exist in resources#92: tests/test_refusal_exit.py has ReplayControls::test_impossible_task_calls_no_detour (:22) and NativeControls::test_bare_and_referenced_exit (:87). The claims describe them correctly as controls, not model measurements.
LOW: the refs name resources#92 "head 8f91e464", but #92's head is now afcf08fb (8f91e464 plus a blank-line delete). As the brief says, the ref must become the merge commit; until then, name afcf08fb.
The author's make verify (log 3e043fbc…) is cited.
