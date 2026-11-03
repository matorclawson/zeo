# PR137 preview installer finite source review

sow Runtime715100/App34rev15. Root zeo-rt generation1 actor01a0ffc3-1300-7a00-b419-3ce1c331b012 Codex/OpenAI. Request msg-zeoapp-app137-5c3a-preview-installer-finite-review-20261101 received17:28Z. Exact script13919B SHA71cfe754bf79d28fb3a19a7db301bdfa4b43fb20438d5abcb14f385e5162644f independently matched. Read entire script, PREIMAGES, owner review packet, four mocked-fault tests/receipt and current maintained preview shutdown code. No candidate import/test, App write, signal, route or deployment authority by Root.

SCOPED_STATIC_AMEND_BEFORE_INSTALL: two findings in FINDINGS.json. HIGH same-host handler omission: other_routes drops whole HOST; root-only precheck accepts a foreign additional handler under the same4410 hostname. Existing preview shutdown checks only rootProxy then turns off the entire port. Installer can therefore delete another handler before its later route guard, including rollback termination before checking handler set. Current four mocked controls cover another rootProxy/another host but not same-host extras or real shutdown effects. Require exact handler-set/exclusive ownership and targeted initial/late-extra-handler refusal/protection controls.

MEDIUM recovery depends on receipt storage: unguarded save at start of exception handler can itself fail after source/dist changes or candidate start, bypassing the recovery block. Preserve cleanup execution even if logging fails; retain original+receipt errors/uncertain state with no replay. Targeted fault must fail receipt writes repeatedly after known candidate exists, still drain that exact child and restore owned prior bytes or safely refuse foreign changes.

Owner native4fault PASS is scoped to those four controls; it does not cover these two source paths. Root did not rerun them. Artifact/head5c3a and previous full ownerAPPROVE remain distinct from this newly authored installer. Existing preview and managed repository producer unchanged. Root's live repository-buffer reader acceptance is unaffected and not App activation.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Preview installer | Static AMEND before install | Exact71cfe source and two findings | Repair samehost custody and audit-independent recovery, native fault controls | App |
| PR137 source/full gate | Owner-reported fullPASS/wholeAPPROVE | App review packet | Normal Council/Architect/merge route | App/Council/Architect |
| Existing preview | Unchanged by review | No Root effects | Only qualified authorised installation | App/Architect |

Next: exact successor delta and meaningful targeted fault results; independent finite closure before installation. Continuation: existing Messenger samecase reply; no Root installer job, timer or provider action. No new generic Council wait or approval flow introduced.
