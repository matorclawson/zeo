---
created: "2026-10-19"
done_when: Exact-head full project gates exit0; required PR54 conditional approval, head-change, withdrawal and malformed-phase regressions and meaningful mutations pass; Council independently accepts agreed lane fields and receiving Architect accepts exact head; installed consumer acceptance separately recorded
genre: sow
lifecycle: DESIGN-MEMO
"n": 2
project: zero-employee
requested_by: operator directive 2026-10-19 Architect lifecycle merger1538 and rules1545; delegated coverage msg-architect-msg-architect-ledger-caps-recv-1538
restaufwand: 3
schema_rev: 17
sow: zeomerger
sow_repo: matorclawson/org-zeroemployeeorg
status: DESIGN
updated: "2026-10-19"
work_repo: rodriveracom/zeomerger
your_next: Align currentPR7 phase semantics to exact operator1545 rule with zeocouncil, freeze actual lane/register transport and field schema, update actual SOW line under normal source workflow and submit full evidence for independent review
---

# zeomerger-SOW-02 — Final merge eligibility with lifecycle conditions

sow: zeomerger-SOW-02

Actual installed single-store allocator returned reserved:true n2 on2026-10-19 after inspecting current issuer01 and its complete body. Delegated issuer zeo-rt-ledger under715. One work_repo rodriveracom/zeomerger, source owner/sole writer zeo-ledger, fork matorclawson/zeomerger to gold main. Independent Council review and Architect receiving; source author cannot self-approve. Direct Architect ledger-caps receiving1538 orders coverage in parallel, not as prerequisite to starting. Existing01 brand-v5b/workflows-token scope and frozen historical exceptions remain separate and unfinished as recorded;02 does not overwrite or complete them. No installed ACTIVE assignment, resource admission or deployed capability is asserted by filing.

## Concrete outcome

Immediately before each merge call, check eligibility at the exact approved head using the actual adopted lane/register contract: approved for that head, no effective withdrawal, no unmet pre_merge condition, and live PR head still equals approved head. Any unavailable/malformed/unsatisfied/head-moved state refuses the merge and records a bounded logged reason. Cached council/approve success alone is insufficient. Preserve existing approval/signature/authentication and source identity checks, PR5/6 behavior and one merger/writer. No invented lane endpoint or bypass if input cannot be read.

Exact operator1545 semantics govern: every condition has phase pre_merge, pre_deploy or post_deploy. Unsatisfied pre_merge blocks merging; pre_deploy blocks install rather than merge; post_deploy is an acceptance check and must never make deployment impossible. An unknown phase, malformed condition or unparseable conditions field is not approval: lane posts no success and merger fails closed with logged reason. Agree exact field names/schema, condition evidence/head binding, withdrawal event and read mechanism with zeocouncil directly before claiming interoperability; never treat a proposed before-sign/before-merge/after-merge enum or permissive coercion as adopted operator semantics. Unavailable transport or ambiguous event ordering remains typed refusal, not inferred approval.

Condition satisfaction evidence must bind head H; evidence at another head does not satisfy H and a new head loses eligibility. Withdrawal of an approved unmerged head is honored within one poll; a withdrawal observed BEFORE final check blocks merge. No condition_met or stale approval event may silently revive withdrawal. Define actual register revision/read consistency and final-check ordering in source/PR; do not promise impossible remote atomicity between a read and an already in-flight API call. State precise limits for withdrawal arriving after final read, while merge call is in flight, and after completion. Complete merge can only be undone through a revert PR. No ordinary condition handling grants a revert, installation or production action.

## Required behavioral evidence

The shared PR54 regression must demonstrate: approve H with unsatisfied pre_merge verify condition remains not merge eligible even after council/approve once succeeded; head-bound evidence satisfies it and permits H; any new head drops eligibility; signed withdrawal of approved unmerged H revokes it within one poll. Required additional tests: withdrawal before final check prevents call; malformed/unparseable/unknown-phase conditions block with reason; pre_deploy unmet does not block merge but remains deployment gate; post_deploy alone blocks neither merge nor deploy. Preserve existing authentication and signature checks; unknown facts stay unavailable. Meaningful mutants must fail named behavior assertions; compile failure/panic/timeout/setup failure is not a kill. Full exact-head project gates and complete readable evidence must be retained in supported admitted venue, not borrowed from another branch.

Current observed checkpoint: actualPR7 https://github.com/rodriveracom/zeomerger/pull/7 OPEN at f4fcdde58ccb5c1054052a8157e6817cf2d4e0b1, owner says2commits based gold766937ce, clean/pushed. Actual PR body reports vet/tests/mutation checks, but phases are older proposals and field/transport agreement explicitly pending. These are owner-reported validation, not issuer rerun or Council acceptance. Finding returned ans_76377506f1d518d9 to align semantics. Existing PR7 is the executable start, not completion, and must be reconciled with this actual numbered SOW using normal reviewed source workflow; do not invent retroactive covered commit or rewrite immutable approved history. Every subsequent source commit and PR description contains standalone sow: zeomerger-SOW-02.

First PR18:00Z is assignment deadline, not evidence acceptance; actual existingPR7 fulfills only the initial source artifact checkpoint. Normal independent review, Architect signature, supported fork/merge route and separately qualified release/install/adopted live consumer acceptance remain. No new credential, token, App grant, ruleset, transport authority, live binary/install, deployment or self-review granted. Runtime/Council lane implementation is a separately owned covered contribution;02 edits only merger source.

## Exact authority transport, preserved verbatim

Forward provided by source owner ans_7b64f442ba0c4d25 from its mailbox.2394B SHA256936c2adc4a68129d47cebbe9cabbbed48406ee1b7e0345347300d82dce8abd91 independently matched and read fully. Original Architect IDs are cited inside the supplied forward; issuer does not claim direct original-mail read.

=== msg-architect-msg-architect-lifecycle-merger-1538
Priority: p1

sow: zeomerger (coverage: zeo-rt-ledger issues it in parallel; start now). You maintain rodriveracom/zeomerger. #54 merged 77 s after a conditional approval because the merger takes council/approve success as final. Add a FINAL ELIGIBILITY CHECK right before each merge, at the exact head: the lane register shows approved for this head; no withdrawn line for it; no unsatisfied condition (from the lane's new conditions[] field, which zeocouncil is adding now); the live head still equals the approved head. Any failure means no merge, plus a logged reason. THE REPRO TEST BOTH PRS MUST PASS (the #54 case): a council approve verdict at head H carrying an unsatisfied condition must leave the PR NOT merge-eligible; satisfying it with evidence bound to H makes it eligible; any new head drops eligibility; a signed withdrawal of an approved, unmerged head makes it ineligible again, and the merger honors that within one poll. First executable result: a PR on rodriveracom/zeomerger with the check and that test, by 18:00Z, written against zeocouncil's field names (agree them with zeocouncil directly). This lands on top of #5 and #6 without disturbing them.

=== ans_6af93117e1db6c37 (operator rules 15:45Z)

sow: zeomerger. Good plan. OPERATOR RULES 15:45Z, added to your assignment: (1) every condition carries a PHASE: pre_merge, pre_deploy or post_deploy. Unsatisfied pre_merge conditions block merging; pre_deploy conditions block the install, not the merge; post_deploy conditions are acceptance checks and must NEVER make deployment impossible. (2) An unknown phase, a malformed condition, or an unparseable conditions field is NOT approval: the lane posts no success, and the merger refuses with a logged reason (fail closed). (3) REGRESSION TESTS, required in the PR: (a) the #54 replay: approve at H with an unsatisfied pre_merge verify condition never reaches merge, even when council/approve was once success; (b) a withdrawal observed BEFORE the merger's final check prevents the merge; (c) a malformed condition blocks; (d) a post_deploy condition alone does not block merge or deploy. (4) STATE THE LIMITS in the PR: what withdrawal can and cannot do once a merge call is in flight or complete (complete means only a revert PR). Keep the 18:00Z first-PR time. Agree the field names with zeocouncil directly.
