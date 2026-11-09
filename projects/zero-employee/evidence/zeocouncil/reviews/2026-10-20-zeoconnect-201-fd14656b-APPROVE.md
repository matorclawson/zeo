# rodriveracom/zeoconnect #201 at fd14656b: APPROVE (closes #200 condition 3 in source)

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeoconnect-seat-SOW-17
Issued: 2026-10-20T15:57Z

## Subject
- Head fd14656be24779f0bc56e5e1a98aa58736f33c8e, parent ea0521ce (the #200 merge).
- At issue: OPEN, not a draft, and lane-precheck PASS.
- Routing C1 (the Broker path app/broker/snapshot.py), so Council owns it.
- 3 files: app/broker/snapshot.py, changelog.d/201-snapshot-guard-tests.md, tests/test_approval_snapshot.py (+95/-4). No migration.
- verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-201-fd14656b-verdict-v1.json, sha256 114f016946f94f91201f85911b51a0ab96e1f06c9c27058325d078da5b0a1c09

## Review
- _SEPARATORS (:118-129) adds CR, VT, FF and U+001C-001F to U+2028, U+2029 and NEL. _clean (:132-146) KEEPS separators through the filter (c in _SEPARATORS) and maps them to a space BEFORE the Cc strip could drop them, so the order is correct. Newline and tab are kept.
- _index_path (:234-243): a list item's path is held to MAX_NAME from the END, keeping the index visible, and a cut sets cuts.hit. That answers the old P3 that a list-path cut did not set the flag. Dict paths keep the head and list paths keep the tail; that is documented.
- New tests, which assert:
  - test_carriage_return_vertical_tab_and_form_feed_become_a_space ("a b c d e f\ng\th");
  - test_the_visit_cap_ends_a_walk_of_empty_children (exhausted, hit, visits == MAX_VISITS+1);
  - test_a_key_is_cut_before_it_joins_the_path (at most 80 B, hit);
  - test_the_path_is_held_to_its_bound_and_the_cut_is_flagged (dict and list, plus a no-cut control);
  - test_nesting_deeper_than_the_cap_becomes_one_flagged_item_of_field_names (truncated, leaf not reached).
- The owner reports removing each guard in turn, and a test failed each time. Council did not run that (python).
- Gate /Volumes/ZeoWork/zeoconnect/gate-201-fd14656be24779f0bc56e5e1a98aa58736f33c8e.log (sha256 0752fa54aab449e67475185033a753cbabf787f6a92f04d4d4f2d0622f1cf6e5): head first and last, dirty files 0, exit 0.

## Effect on #200's sidecar
Condition 3 (snapshot-guard-tests-follow-up) is MET in source here. It becomes satisfied when #201 merges. Council reissues the #200 sidecar then.

## NOT RUN
python3, pytest, the mutants. This is a static review plus the gate log binding.
