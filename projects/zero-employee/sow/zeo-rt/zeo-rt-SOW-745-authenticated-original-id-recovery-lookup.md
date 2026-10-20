---
created: "2026-10-20"
done_when: Exact approved source full verify and verify-publish -> 0; independent sensitive review and maintained API caller/server read-only recovery outcome accepted by Root and consumer
genre: sow
lifecycle: DECISION-RECORD
"n": 745
project: zero-employee
requested_by: operator directive 2026-10-20 Architect original-id lookup allocation and API-only delivery
restaufwand: 4
rev: 1
schema_rev: 17
sow: zeo-rt
sow_repo: rodriveracom/org-zeroemployeeorg
status: HELD
updated: "2026-10-20"
work_repo: rodriveracom/zeoruntime
---

# zeo-rt-SOW-745: authenticated original-ID recovery lookup API

sow: zeo-rt-SOW-745

Actual Architect ans_3002efb8a27cc956 and public DECISION-architect-2026-10-20-original-id-lookup-allocation-v1.md (2695B, independently hashed b2a9eabca10381c8ec36d82c3896fe81b40c75ddcb5bf37b307ea4edd25242f7) authorize ONE new Runtime implementation SOW. The message's earlier abbreviated b2eca672e8099fa5 is not the actual file hash; preserve it as historical message attribution only. Actual later Architect ans_6311984f71b6b9c1 at12:30:05.908941Z chooses API-only first delivery with a maintained authenticated caller invoked by tests; CLI NOT_IMPLEMENTED. Installed mint reserved745, not an expansion of738/739. Root designs/receives; zeo-rt-sched is exclusive source writer; Council independently reviews. Report rodriveracom/org-zeroemployeeorg, work_repo rodriveracom/zeoruntime.

Root msg-zeo-rt-rt-original-lookup-architect1225-six-path-actual-issue and msg-zeo-rt-rt-original-lookup-api-only-architect1230-six-path select immutable base482801237e5f1901ca7af9565c14b95c1b7f3434. EXACT six-path source allocation: existing internal/buildadmission/server.go blob0757dc29e67eae7542da7f460ece283f89008c26 only atomic acceptance UID/command association and separate strict nonmutating request routing/response; existing internal/buildadmission/history.go blobf252be66148c98c6e160d217e556a8827ff51087 only legacy-compatible existing-registry schema/immutable owner UID+command acceptance and bounded lookup/archive read; NEW internal/buildadmission/original_lookup.go, internal/buildadmission/original_lookup_test.go, docs/migration/original-id-recovery-lookup-v1.md and .release/original-id-recovery-lookup.md. Issuer independently inspected base preimages; bind a new isolated worktree/branch and no-overlap checkpoint before edits. Do not change client.go/Main, scheduler.go,738/739 checkout or any credential/signing/native source. Server changes on this base do not authorize overlaying frozen738; later integrated base and hunk serialization require owner receiving.

At acceptance, record existing Request.CommandHash and authenticated kernel owner UID immutably in the EXISTING original registry, atomically with acceptance under the existing consistency boundary. No second store/index/journal/signer/executor. Review nullable legacy-compatible schema migration and crash/rollback/restart semantics. Old digest-only entries remain unattributable UNKNOWN: no inference from callers, no backfill or guessing. The read route may be /v1/original-lookup with strict bounded exact originalID and expected CommandHash; no token, arbitrary argv/query flags or caller-declared UID authority. Authenticate existing admission-socket kernel peer credentials and match stored owner UID plus expected command digest. Accepted limitation: any process sharing that UID can read the same non-secret status; a seat label is not isolation and no new principal is created.

Implement a maintained authenticated read-only caller in original_lookup.go using existing Client transport, plus actual caller/server tests. No unused function may be called a CLI feature. CLI is NOT_IMPLEMENTED and any later Main dispatch is a separate fresh-base item after738 ownership receiving. The handler dispatches before side-effectful tick/persist paths and takes a consistent bounded observation under the existing mutex. The reader never ticks, samples, persists, initializes a registry, repairs, dispatches, cancels, reconciles, releases capacity or creates an original. Query only existing bounded retained archive/index evidence. Replies whitelist nonsecret original/status/state/result/reason evidence as appropriate; never return token, argv, environment, Launch secret or foreign details.

Statuses ACTIVE, TERMINAL, COMPACTED_OR_UNKNOWN and ABSENT_AUTHORITATIVE_INDEX_ONLY express retained evidence only. Absence is not NEVER_STARTED, native quiescence, authorization to replay/new ID/cancel/release, or proof no side effects occurred. Corruption, incomplete IO, expired archive, unavailable authoritative index and unattributable entries refuse or return truthful UNKNOWN. Foreign UID/wrong command and legacy records must not disclose other-original details or silently mutate history. Preserve permanent original identity and actual terminal outcomes.

Meaningful tests through real maintained caller/server cover peer UID mismatch, wrong command, malformed/oversize/unknown fields, legacy migration, archive expiration/compaction/corruption/partial IO, immutable duplicate acceptance/rollback, persisted reopen, concurrent admission consistency and zero read-side effects. Guard mutations must fail named assertions, not setup/build/timeouts. Preserve exact base/head/tree/tool/argv/RELEASE_BASE, normal hooks and admitted Linux compile-first, race/assertion mutation/full verify/verify-publish and trusted publisher receipts. No author-host candidate execution, direct push, borrowed grant or alternate actor. Every source commit/PR carries sow: zeo-rt-SOW-745.

The triggering profrod343-review-fixes-20261020-v13 remains UNKNOWN until actual native outcome is shown; neither API delivery, an index absence nor tests settle it. No replay/cancel/new original/alternate actor, native probe or private broker read is granted. Actual helper/service adoption, authenticated maintained invocation/readback and consumer receiving remain distinct from source review and merge. Next: Scheduler returns isolated exact source tuple/freeze and immutable bounded packet for Root/Council review, admitted qualification, normal publication and actual nonmutating recovery receiving. HELD is documentary receiving, not a requirement to ask another general authority/model question.
