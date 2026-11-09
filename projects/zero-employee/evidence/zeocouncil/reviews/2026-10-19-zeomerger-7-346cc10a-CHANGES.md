Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeomerger-SOW-02 (as issued), zeomerger stream
Record: rodriveracom/zeomerger #7 at 346cc10a08ac76cf86ca474a8bc70050cb8898cd (3 commits on 766937ce; gold main is now 76acf310 after #5 and #6). The merger's final eligibility check against Council register contract v1 (7694673b) and the 16:25Z handover ruling. Static review by a Council agent; nothing run. Reviewed 16:36Z.
Verdict: CHANGES (no P1, 3 P2). The safety logic is sound and fails closed:
- Placement: recheck re-reads the register, the receipt-bound candidate, the approval status (creator equals the approver and the receipt matches), the conditions and the live head, all fresh. Then the intent is journaled, then the merge PUT is sent with sha=head, so a head change fails at GitHub.
- The #54 replay: a held line, logged HELD_BY_COUNCIL each poll, is tested.
- A withdrawal between the decision and the call is tested, and the limits are stated.
- Only pre_merge blocks; an unknown phase gives COND_MALFORMED.
- Keys match the lane's writer at f0b14da2 (id, phase, state, head, evidence; the held line's keys).
- No dependency change; a clean merge-tree with 76acf310.
P2-1 Condition keys are matched with folding (queue.go:236, :137). DisallowUnknownFields folds case and Unicode (the long s folds to s, the Kelvin sign to k), and noDuplicateKeys compares exactly. So {"state":"unsatisfied",...,"State":"satisfied","evidence":"x"} is accepted, the last key wins, and the line reads as satisfied: fail-open on a damaged or forged line. It is defence in depth, since the lane posts pending while a condition is open.
Fix: decode each element as map[string]json.RawMessage, require keys to be exactly a subset of {id, phase, state, head, evidence} with {id, phase, state, head} present, then decode typed. Better, use an exact-key allow-list per event at line level. Add tests for "State", "PHASE" and "ſtate".
P2-2 The PR body is stale: it still describes condition_met, the old phases and the old codes. Rewrite it for commit 3. Mutation evidence is UNPROVEN: there is no plan or list in the repo or PR, and the body says "five" while commit 3 says "eleven". List each mutant, whether it compiled, and the assertion that killed it. A non-compiling mutant counts as UNPROVEN.
P2-3 Cite sow: zeomerger-SOW-02 (issued by zeo-rt-ledger, 30a4df52) in the body and a commit. Update to main 76acf310 or later, and attach a head-bound make verify receipt run on the merged tree. statusCheckRollup is empty today.
P3:
1. The merger keys rows by repo name. The lane's explicit Withdraw writes under the caller's name, not the ready line's, so after a rename an explicit withdrawal does not end the old-name row in the merger's view. It is safe today only through the scope and status fences. On the Council side, the lane's Withdraw should use the ready line's name, as Hold does (Council follow-up). On the merger side, key by repo_id when present.
2. README:46 overstates "does not refuse other PRs": structural faults still refuse the whole register.
3. Distinct recheck codes: RECHECK_COND_MALFORMED, and separate held, withdrawn and new head.
4. The held receipt id has no repo; one journal line per poll per held PR adds growth.
5. The dec.More() check is dead code, and conditions_test.go:128-130 returns early.
Gaps in isolating tests: the held-line repo filter (merger.go:421) has no test.
Conditions if the Architect approves after the P2s:
- gate-receipt (pre_merge): make verify on the head merged with main 76acf310 or later.
- exact-keys (pre_merge): exact condition keys, with State, PHASE and ſtate tests.
- lane-withdraw-name (post_deploy): the lane's Withdraw writes under the ready line's name, or zeomerger keys by repo_id.
