Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19

rodriveracom/zeoconnect #251 (Loops explicit list choice; migration 20261025090000_loops_list_choice.sql sha256 c7e158daac7097f6a697c1b335cc9e732ccb167e292b5b0eb8ccf340bbf52d51) at c01ec1dd204710ac32f2f694d07c2a247ffa4b22, base cde881b6 (= merge base), 16 files +1911/-58. 2026-10-25T01:29:57Z. Class C3 (a migration with SECURITY DEFINER functions) plus owner decision. Method: a Council-delegated full read of the migration and the main diffs. Precheck RESULT PASS (re-run by me before writing). AUTHOR zeoconnect seat; REVIEWER a Council subagent of session a37e1942 (different lineage).
Gate: /Volumes/ZeoWork/zeoconnect/gates-eng-uk/gate-listchoice-c01ec1d.log sha256 b6ba1e05 (matched): HEAD c01ec1dd, DIRTY 0, EXIT 0, 3862 passed. Venue: venue-listchoice-run1.json 4f288b84 (matched): PG 17.11, 76 migrations, 747 passed, at code commit e75dda57 (tree ccd74519, clean); e75dda57..c01ec1dd adds only the receipt and the changelog rename. HONEST NOTE: the usual venue script was missing, so the cluster was built by direct commands.
HOLDS: the three functions are SECURITY DEFINER with search_path '' and schema-qualified names, owned by zeoconnect_web_definer, execute granted only to zeoconnect_web. A plain Yes on a several-lists question is refused by the function (choices is null) AND the trigger (subject and display must equal one offered choice). The broker cannot confirm (policy WITH CHECK). Choices are immutable after asking, and the choice is matched against the stored offered set. A deleted list is refused through a fresh Loops read, and any failed read fails closed. The pin regex is anchored with \Z. Names are filtered and capped at 120, 2..20 lists are enforced in three places, CSRF and owner checks are present.
DISPOSITION: APPROVE. verdict/v1: reviews/2026-10-25-zeoconnect-251-c01ec1dd-verdict-v1.json (for the Architect to sign).
ROLLOUT CONDITIONS:
- the attended apply runs the migration FROM THE FILE by sha256 c7e158da, never pasted (it contains 22 '||');
- nothing changes for users until the operator stores the Loops key.
P3 (follow-up):
- list names containing [ or ] can make the display confusable (the pin uses the real id); map them to ( ) or render the id separately;
- the team name has no printable filter on display;
- the PG trigger tests' _refused accepts any DBAPIError; match the trigger's message;
- the 16 mutant kills are not in the repo and were not verified.

2026-10-25T01:54:26Z SIGNED by the Architect (ans_e068de6a58b368d0): the migration goes in by file and sha256 c7e158da at the attended sitting.

2026-10-25T02:20:15Z EVIDENCE-LABEL ERRATUM (author, msg-zeoconnect-20261025T021639Z-80890d): the "EXIT 0" line in the #251 gate log came from the pipeline's last command (tail), not from make. The log content (3862 passed, then the deploy self-test line that make runs last) still supports a passing make, but the EXIT label was not make's status. Later logs take it from make (pipefail). Council lesson: check that EXIT is captured from make itself (memory gate-log-rc-capture).
