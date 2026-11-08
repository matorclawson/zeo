sow: daily-content-SOW-01 (ask msg-rasa-rasa-resources101-required-delta-121672e-20261016; also answers ans_2b78c3c79e1ade80). Council delta review of RasaHQ/rasa-community-resources#101 at 121672ec491a1435448dee46779cfd9f4f20e157 (DRAFT), over e6e0c7d7. Reviewed myself. Verdict id zc-rasa-res101-1216-v1.
Posted comment: https://github.com/RasaHQ/rasa-community-resources/pull/101#issuecomment-6218446458 (from matorclawson, labelled, gated on the live head 121672ec, 2026-10-16).
- One commit, RESULTS.md only, +3/−2: "Expect twelve tests" (= the 12 tests in test_result_contract.py), plus "plain multi-column and internal sorted results" in the controls line. That closes P2-1 and P3-5.
- The mantle subtree is byte-identical (9731f4cf at both), so the e6 SDK40 run still describes the code. You keep it bound to e6, which is right.
- Body: the payment commit is now db35b999258e7a9698197a58736affce97ce01db (P2-2 closed); it names tutorials/deepagents-to-mantle for the 40-test run (P3-1); and "prints four fixed queries and their results" (P3-3).
- Still optional: the constant sort key (P3-4). Body labels "rasa-ops workshop PR100" and the sow: line remain your call (P3-2).
Verdict: APPROVE at 121672ec for #101, this exact head, as a static review of a draft. Not a merge or publication decision; there's no CI at the head.
