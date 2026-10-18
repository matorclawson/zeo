# #717/#719 review token settlement qualification

Head 30db359af681cda8823bd0bd3a465aa61b69cccb, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PR https://github.com/rodriveracom/zero-employee/pull/138.

Full isolated zeoci PASSED 2026-09-22T08:27:52.510257Z–08:43:23.984067Z. Request 64450b00b42fd6f4aa7872cfefe7e52efbe752bafc2baf908e4c363b965580c4; plan ci-review-30db359a-v1 digest 4c763e63c9239b2e601184e0fc05ef40edb8704e9f0e1dd1bd930cb0e34c6306. Source SHA256 faf76c6a50bdabff97d066929bc8caecc7070d9b9f7689e38cdf1040ecdaf6e0. Signed output 28044 bytes SHA256 626583c31074d941d2797c366c46bd8b68ba73520449a95705eb781efd00a46d. Qualified CLI verified receipt; source/output hashes and size matched.

Focused settlement/usage/prompt/generation tests passed 1.790s; budget/recovery 1.927s; five automatic ruling-completion repetitions 62.933s; source/queue/ledger/provider/socket suites, all 13 race packages, six Darwin cross-compiles and full make verify GREEN passed. Lifecycle 73.120s/service 94.781s in full race. Candidate ran as nobody in the admitted pinned zeoci. Cross-compilation is not native execution.

Preflight 08:27:22Z host 9179112KiB/root 1315192/docker 23680696 exceeded admitted floors. NTP synchronized, lima-guestagent lacked CAP_SYS_TIME, idle and all pins matched. Terminal archive retained-64450b00/guest.tar.gz SHA256 53d4832c82f18d94dced2c2472de3a03806f018218fbb69558f61fa61673bec5; archived source matched, outcome 0, worker 27464 bytes exact signed-output suffix. Post-run 08:44:45Z clock/capability/idle checks passed. Qualified retirement 08:45:17.021108Z retained host evidence.

Receipt-bound PUBLISHED sha256:0d9e1c3b41924b97f1e646543d41c3b15277300da6724ff945b5f2ffec850fdd; independent remote matched. Woodpecker 87 RUNNING exact head, pipeline 1006/workflow 206/agent 4, clone 999 SUCCESS/fullgate 1000 RUNNING, authenticated HTTP200; independent GitHub status pending. https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/87/1. This is not terminal provider success or current-head App attestation.

Initial 51a81cf6 failed two test reopen calls that passed the lifecycle subdirectory to NewStore instead of the runtime parent. 30db359a fixes only those two test calls. Failed signed receipt and archive are retained; failed head was not published.

Explicit user delegation covers existing-zeoci qualification and receipt-bound publication including fixes. Both issues remain incomplete. The writer adds explicitly authorized, idempotent token settlement after operational closure, preserving jobs/outbox/operational receipts and historical admission. Production invocation, correction lineage, whole-job time, pricing/panels/retry integration and broader production observer/queue/worker, ledger/mirror/distillation/retention and native/recovery/operator acceptance remain. No merge, activation, controller retry, credential/ruleset, owner, act9, DuckTyper or new-venue act occurred. Original operator checkout untouched.

Separate follow-up 446e636269fb8425d4a48f3920244df758f5f91f prepares actual child-process exit tests. It is not part of this qualified head and remains untested/unpublished.
