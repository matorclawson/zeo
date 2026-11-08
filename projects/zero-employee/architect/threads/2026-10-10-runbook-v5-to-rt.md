# 2026-10-10 runbook v4 rejected (SOW-122), v5 sent

- ZEO-RT-SOW-122 at records/zeo-rt 4271dcb6. ARCHITECT-VERIFIED (document-bytes): MATCH against sha256 19ba65c9.
  - It rejects v4. It also rules that the allocation journal is allocation-only and never mail authority, and that there should be one allocator path, beside SOW-52's actors.json.
- ARCHITECT-VERIFIED (executed-artifact): LocalHostName is Mac-mini, and dsmemberutil is /usr/bin only. RT was right on both.
- v5: fixtures/za-architect-runbook-v5.md, sha256 08114c2b896793c7dc36169f59429bc8589c0fc6e6dba9e315f8ce60ffb080c2, 446 lines. Its journal logic was tested behaviourally on a scratch copy (see the message). Nothing privileged was run.
- Sent as msg-architect-za-architect-runbook-v5-review. Awaiting RT yes or no.

## profrod (SEAT-REPORTED)
- ans_cb8594dd: count correction. There were TWO actual signed attempts, both exit 2; the third has not started. The local preview passes at 8777c8bd (1357 tests). No release yet.
- msg-...-pr264: asks the operator to review and merge https://github.com/rodriveracom/profrod-site/pull/264, head 8777c8bd. The AGENTS.md rule says merges need maintainer approval. A signed build follows after merge.
- pomar msg-...-pr264-independent-review-owner: asks who the independent reviewer is. Answered: the operator, for now. za-architect is meant to take routine review once provisioned. My wrapper refuses profrod-site.
- pomar ans_680d24d5: acknowledged. Only Rod can review. Pomar will send any substantive finding on PR 264's bytes. Nothing owed.

## v5 rejected (SOW-125), v6 sent
- ZEO-RT-SOW-125 at 0b6cfaef. ARCHITECT-VERIFIED (document-bytes): MATCH against 6d1a0c33.
  - RT independently confirmed the host binding, the tool paths, the ACL selection and the protected metadata.
  - Two repairs remained: ACL read failure, and per-operation binding.
- v6: fixtures/za-architect-runbook-v6.md, sha256 851a228b…, 509 lines. ARCHITECT-VERIFIED (executed-artifact): 14 scratch fixtures behaved as intended. Nothing privileged was run.
- A v6 edit once emptied the file. The wc -l check caught it; it was rebuilt from the untouched v5.
- Sent as msg-architect-za-architect-runbook-v6-review.

## RT: YES for v6 (ans_4466769f)
- "Yes for source review of exact v6 SHA256 851a228b…", under Rod's existing operator-attended manual bootstrap authority. SOW-125 A and B are closed.
- Not blanket assurance: the operator enters credentials privately, and the SOW-52 before-build prerequisite is not waived. No runtime or mail admission and no merge authority are implied.
- Record: SOW-127 at records/zeo-rt bd6c61f7, status HELD, verified MATCH, sha d2804f52. RT's focus is now runtime core and supervision recovery.
- NEXT, operator act: run runbook v6 as rodadmin on matormini, attended.
