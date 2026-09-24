# #717/#719 settlement process-exit qualification

Head 446e636269fb8425d4a48f3920244df758f5f91f, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PR https://github.com/rodriveracom/zero-employee/pull/138.

This delta adds actual child-process exit tests at the token settlement writer's before/after-commit boundaries. The child exits42 without Go defers, including lock release; the parent waits for that exact exit and reopens the runtime store. Before commit the journal is unchanged; after commit the original receipt survives and replay does not charge twice. Jobs, outbox, operational receipts and prior postings remain unchanged. This tests process exit, not power loss, full daemon restart or production backend capacity. Production settlement code is unchanged from30db359a.

Full isolated zeoci PASSED 2026-09-22T08:49:54.802296Z–09:05:40.892292Z. Request9b3dc56f7980f72bc4df314ac86b394d03ae7a7c271fd0314f761333b3c43704; plan ci-review-446e6362-v1 digest21517e315af83a18fe0fd75eda0d9a4991450b8dca1c336ce9bd22bf469252a9. SourceSHA25614096ce08423c0ebde3ff8c15fa9e6ec387b902799419e1d6263777d3cf2247b; signed output28044bytes SHA2560964b08f31f30e9deb63657f15d2c5899a44185294dfe20b321efa4459c67014. Qualified CLI verified receipt; source/output hashes and size matched.

Focused settlement/process/usage/prompt tests passed1.963s,budget/recovery1.974s,five automatic ruling-completion repetitions69.108s; source/queue/ledger/provider/socket suites,all13race packages,sixDarwin cross-compiles and make verify GREEN passed. Lifecycle73.900s/service97.207s fullrace. Candidate ran as nobody in admitted pinned zeoci. Cross-compilation is not native execution.

Preflight08:49:25Z host8340948KiB/root1315188/docker23680684 above floors,NTPyes/lima-guestagent noCAP_SYS_TIME/idle/pinsmatched. Retained archive retained-9b3dc56f/guest.tar.gz SHA256103cde1b7b87e90ae7a1b113ee2d5e3255d795a1a35319afc6c44488cf3f4714; archived source exact,outcome0,worker27464bytes exact signed-output suffix. Post09:07:57Z clock/capability/idle checks passed. Qualified retirement09:07:58.087697Z retained host evidence.

Receipt-bound PUBLISHED sha256:0ed5dd7c0680fbc2c8c1c4a649b0f9c40b1e2ae488f705d1bf941a6b4e55373b; independent remote exact. Woodpecker88 RUNNING exacthead,pipeline1010/workflow207/agent4,clone1001SUCCESS/fullgate1002RUNNING,authenticatedHTTP200/GitHubpending. https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/88/1. Terminal provider success and App attestation are not claimed.

Prior30db359a also passed Woodpecker87 (terminal v57, elders5773788171). That success does not qualify this newer head.

Both issues remain incomplete. Context-aware lock waiting and protected settlement supervisor are separately prepared atccf1b786 and UNQUALIFIED/UNPUBLISHED. Production invocation/live acceptance, correction lineage, whole-job time/pricing/panels/retries and broader production observer/queue/worker,ledger/mirror/distillation/retention,native/recovery/operator scope remain. Explicit delegation covers this existing-zeoci qualification/publication. No merge,activation,controller retry,credential/ruleset,owner,act9,DuckTyper or new-venue act occurred. Original operator checkout untouched.
