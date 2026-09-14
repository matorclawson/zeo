---
sow: runtime-local-inference
n: 33
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: elders issue693 comment5655246509
---

**Created:** 2026-09-14 · **Last-updated:** 2026-09-14 · **Status:** FINDING

Continuation of SOW32 under elders issue693 comment5655246509, rechecked unchanged this session. Native recovery now separates transport completion from accepted evidence consumption. The consolidated production qualification remains open.

Runtime source a492010bcb6ce7d4f4c00b9b782b0514ac478808 passed request c4b11dfac2e55da3e15ccdbf02e236a50f2fbe50dec2f45d993cf850f2926789 from 2026-09-13T23:26:28.022077Z to23:33:21.76954Z. Full396871-byte log SHA256521facb9c123225f0402dc47a780d7bc0256dbf432c63b44c4fb766f3de5ae6a was reviewed, including every novel line relative to the previously reviewed complete5271 log. Repeated native controller tests, race tests, full make verify, release checks, no-Python image checks and cross-builds passed. The expected test startup error belongs to the tested restoration failure. Publication receipt digest7613a86fec8de5acf3328f0cbc99cce37b3b6fc93d73ad528dee498464b64539 pushed the session branch. Exported Darwin binary31349714 bytes SHA2561516876a3755447d435ba00d8a808209789831de71ccb642dd973048e55e664f is stored under the existing private root pins/a492010bcb6ce7d4f4c00b9b782b0514ac478808/zeo. PR123 remains draft. The unused a03 preparation was not run or misrepresented as qualified.

The candidate adds internal/lifecycle/codex_terminal.go with an owned-controller reconciliation path for the narrow case of a dispatched evidence delivery held after an invalid receipt. It requires exactly one unique durable injection and rejected receipt, no accepted receipt, a current authorized private endpoint, and independently observed exact native thread and turn completion. Native thread/read omits turns; thread/turns/list requests only the latest turn with itemsView notLoaded. Initialization enables the installed protocol's experimental paged history capability. Active, wrong-thread, wrong-turn, duplicate JSON, ambiguous history and old observations fail closed. Production-required admission is excluded from this recovery path. No turn is reissued, no rejected receipt is rewritten, and no task success is inferred from transport completion.

The immutable codex-terminal.json binds the exact injection, rejection digest, observer incarnation and native response. Reopening the store revalidates it. Focused tests verify native request parameters, wrong and ambiguous histories, persistence and the continuing HELD state without accepted receipt. This narrows only the serialization fence for later distinct commands; general uncertain dispatches remain blocked.

Own CI VM zeoci was stopped after export. The initial stop helper failed before mutation because system Ruby lacks filter_map; the uniquely versioned v2 uses map.compact and completed. Exact old private coordinator PID7525 stopped with exit0, preserving28 COMPLETED,1 HELD and11 CONTROL_PENDING commands. New qualified coordinator became ready2026-09-13T23:40:50.839845Z in the same0700 root /Users/rodbot/.local/share/zeo/inference-routine-qualification-20260913-v1. Production actors, services and bindings were not changed.

Actual native observation23:40:53.749481Z identifies provider01a09cfc-e820-7873-96cd-11dc054557d4 idle and latest turn01a09d0b-262c-7300-8853-99de56f0f42b completed, with no turn items loaded. It binds rejected dev29 command lifecycle_f8b99ea2f2d4f4250d9e7ab0 and rejection SHA2562daaf9ad863a5fd3c81e9f220f83923eb1d5e7f1684735343218256a2f9b93df. Native duration37957ms remains a failed consumption cost. Dev29 stays HELD with no accepted receipt and its original single injection. Subsequent dev30 dispatched in distinct turn01a09d25-3146-7530-a677-c52c970595a0 and completed substantive source review. Its output retained insufficient evidence for the claimed twenty-percent token reduction and specified the missing comparative usage and quality observations. Thus actual recovery and later source-backed consumption are observed, not just fixture acknowledgments.

Immutable development-sampling-batch-record-v6.json SHA256674a1c3d37def2c043c391d7435d6b88216c146a5504bfee5d789b5a82a30f93 records initial recovery with28 accepted receipts, native terminal evidence and the next dispatch. The new /tmp/runtime-development-batch-record-20260914-v4.rb verifies source hashes, accepted quotations, distinct turns and completion before each later dispatch, including independently recorded terminal completion after a rejection. The prior helper correctly disallowed any continuation after a HELD command and is retained. At the latest subsequent observation31 commands are COMPLETED,1 HELD,1 CONTROL_INJECTED and7 CONTROL_PENDING. Final actor cost and resource aggregation must wait for the batch to settle and include every rejected turn. No partial cost total is claimed as final.

The same qualified candidate includes the bounded thinking implementation described in SOW32. New profile development-metal-thinking-v1-profile.json selects qwen3-thinking-384-v1, one call and768 total generated tokens including thought. It has not yet run. Prepared fresh-consumer helper /tmp/runtime-development-consumer-admission-20260914-v5.rb requires all40 prior transports settled and a matching independently verified record before supported allocate, bind, retire-superseded and launch operations. The next actor receives no oracle catalog. Its grants must bind the new profile and source views through ordinary admission. No endpoint or grant records will be fabricated.

Continue remaining eleven reviews before their existing approximately23:52Z expiry, preserving any further failure. File final third-batch costs, then evaluate the bounded-thinking experiment on the fixed development corpus. Current semantic label result27/40 fails qualification. All160 held-out cases, matched three-baseline comparisons,100 warm calls,10 cold loads, difficult repetitions, recovery/revocation/pressure cases and20 real used tasks across five actual operating days remain required. Zero real operating tasks or days are counted. Neither routine production qualification nor net productivity is established.
