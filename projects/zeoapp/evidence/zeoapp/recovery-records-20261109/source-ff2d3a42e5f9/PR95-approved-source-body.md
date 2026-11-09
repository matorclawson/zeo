A confirmed Architect conversation can be temporarily absent from the latest mailbox read. The composer previously offered an enabled send that silently refused, and New question erased the next draft. This change makes the missing conversation visible, keeps sending disabled, and preserves the exact typed words when the user explicitly starts a separate question.

Recovery guidance also names the current request journal and distinguishes older unreadable recovery copies, with Finder selecting the current file. Retention, corruption recovery, freshness, identity, durable intent and no-replay behavior remain enforced.

sow: zeoapp#293, carrying #231/#285/#289/#290. Current exact head: 1829f3202d23735c83fcda4c3e43e8e25a90dc5c. Required prerequisite: PR94 at fixed 46c762755eb8675682a9b463aefc7fceaf3ee5ae, pending integration on gold 6ca1be2a3c33ed136e814a6e39e9910fb69feba5. Do not integrate this dependent Draft before PR94. Architect sequences PR94, operator-directed Ready PR92, and this child. Revalidate the final gold base and approvals after upstream integration.

The latest commit adds 33 lines to the existing mailbox model test only; production code is unchanged from 35e023e2. It covers Council P3-2's combined case: the selected own conversation survives while its explicit Architect reply disappears. A newer reply in the same conversation and an unrelated question remain available. The model must refuse fallback and a silent top-level ask, preserve the exact target identities and Unicode draft bytes, restore only the original reply's destination if it reappears, and permit a separate ask only after explicit New question.

Current validation: exact committed-head make ci-static and whitespace checks PASS; complete bundle restored into an empty bare repository with head, parent, PR94 and gold prerequisites, and changed-test bytes matched. Native model/store tests and mandatory make verify are NOT_RUN for 1829f320. Native scheduling is held pending confirmation that the admitted ENG-UK/zeobuild window-free lane does not share the live broadcast studio's resource boundary. No studio service, process, configuration or GUI was touched.

Historical qualification applies only to parent35e023e2: focused mailbox model/store PASS8.230192s and full make verify PASS817.791527s, all753 source hashes/21 named controls matched, original holder7504 normal result=ok14m release. Council source/interaction APPROVE was also at35e023e2. The native receipt is not qualification of this new head. Council ans_17860cb0a5a650ec now SOURCE APPROVE at1829f320 and P3-2 CLOSED; exact native execution is still required.

Current source bundle: /Volumes/ZeoWork/zeocouncil/handoff/zeoapp-mailbox-1829f320.bundle
SHA256: 29db84779bae0d134cbd6ab8e46adba64c80da440897f3c2bf72261b348df466.
Source proof: /Volumes/ZeoWork/zeoapp/reviews/mailbox-lost-reply-sow293-20261015.
Historical native proof: /Volumes/ZeoWork/zeoapp/reviews/mailbox-native-sow285-v2-20261015. Its first failed v1 orchestration attempt remains retained as FAILED; the distinct parent35 v2 succeeded.

Council P3-1's actual disabled-Send GUI interaction remains pending. Existing journey bindings exclude mailboxView and do not establish that interaction. P3-2 is closed by current source review; the new regression is not executed yet. Council INFO is retained: the local-value byte/identity assertion does not exercise a view refresh mutating the composer. GUI, live mailbox delivery, production signing, installation and release are NOT_RUN. Canonical records remain locally committed provenance, not accepted.
