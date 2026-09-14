---
sow: runtime-woodpecker-retirement
n: 27
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Elders issue703 comment5668927268
---

Runtime016e193e021be1cdeaf0124b4d4db93aa8c2fe82 passed full isolated gate v10 and signed qualification c897002482456e618e4243be1aca308ebcc69129a496a53358c31326aea69fa4, then qualified publication. Its installed Darwin binary SHA256 is6432b46b28027935df19aec497380e96d227becd11a36cbbe8857033f240fd4b. It corrects exact-line EOF handling without modifying downloaded signed log bytes.

Normal non-draft PR711 opening automatically produced pipeline22 for head c5b9f89cdae6302440e27f75f0f9b17a9415986b and base565b491ac1155f1c7842a943de8503670edc8e8e. Standing Go qualification passed at20:32:26Z and App4796237 check104136350441 completed success at20:32:32Z. Signed receipt digest is sha256:cca987874319bd68b58bd53358635c08be2de87d59819abeb6adf13a848f7c04. Initial concurrent creation converged on exactly one App check as independently verified with filter=all.

Pushing39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2 automatically produced pipeline23 on the same base. Execution ran20:33:56Z to20:35:15Z. The standing service admitted the source at20:34:47Z, qualified it at20:36:22Z and completed App check104142746551 at20:36:28Z. No manual acceptance tick produced this update qualification. Its request is fdfe3b4162f29d89b16a179c6332db735af727d0834d5b5a1f858d80d8e95160. Direct replay of pipeline22 after the update refused ci.server_pipeline_superseded at20:34:05Z.

Supported manual active-execution-interruption-v1 request then refused ci.check_not_converged before dispatch. Real provider diagnostics established that GitHub preserves completed success when PATCH requests in_progress without a conclusion; conclusion:null returns422. Explicit completed/action_required on the existing check succeeded and blocks without manufacturing a signed failed receipt. That diagnostic transition is not a Go operational proof. The current check104142746551 remains action_required. Both owned standing CI LaunchAgents are stopped for qualified replacement; other production services are preserved.

Uncommitted Go changes keep the same logical check ID, use action_required to block a previously completed check, serialize blocking metadata through durable intent and provider dispatch, and refuse publication behind unresolved or newer trigger authority. A new generation cannot bypass uncertain prior dispatch. Historical intents on different heads do not gain authority over PR711. Full isolated gate v12 is running with31 source-overlay files. These changes are not yet qualified or deployed.

Next: finish gate and exact-source signed qualification, publish through the qualified route, install the verified binary, restore pipeline23 qualification through Go, then execute supported manual retry and the actual active-worker interruption case. Reconcile uncertain execution before a fresh attempt. Preserve failures and distinguish diagnostic from supported Go evidence. Prepare the flat review and exact administrator action. No ruleset mutation, Actions retirement, protected merge or resumed inference is claimed. Latest elder direction remains issuecomment5668927268; seven operating days is not a gate.
