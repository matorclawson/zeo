---
sow: zeo-rt
rev: a
n: 73
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-72-peer-source-review-and-owner-boundary.md
requested_by: "Operator: cleanly separate Runtime execution, supervision and resources from communication in dedicated ZeoMessenger; ZEO-LEDGER seconded pending a Master."
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: false
done_when: "The reviewed source ownership boundary is adopted and the remaining communication transaction slice migrates without duplicating stores, weakening actor authority or losing crash/retry semantics."
restaufwand: "RT and Messenger: move complete post/fan-out/inbox/ack/answer transaction with fenced ports and crash tests; owner-reviewed CLI/store cutover remains separate. Actual App route is denied; original operation unresolved."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: codex/rt-messenger-separation-20261009
last_host: matormini
last_head_sow_repo: 57ae493d6f407dddbf2fbfab1e4d6804d8955a7d
last_head_work_repo: 0794dd024f306a1e8ddbd66dd6386ee1ebaa23c9
ledger:
  - claim: First communication-only source extraction and exact Runtime adoption
    state: PROGRESS
    commit: zero-employee@0794dd024f306a1e8ddbd66dd6386ee1ebaa23c9
    check: "Messenger PR5 actually merged; Runtime PR238 OPEN; fresh signed verify-publish and scoped native integration race checks PASS. No complete transaction migration or deployment inferred."
  - claim: Actual owner startup and retained App route
    state: BLOCKED
    commit: ""
    check: "Pomar reports actual UID503 coordinator RUNNING with held lease; App's one changed-route hello actually returned operator.denied. Original reads NOT_RUN; no new POST or authority renewal."
---

# ZEO-RT-SOW-73: Runtime/Messenger separation and actual source return

Add-only after SOW72 at57ae493d6f407dddbf2fbfab1e4d6804d8955a7d. Previous receipts and their time-specific status remain historical. Rod is Operator through Architect; external-seat-pilot stays a proposed non-secret label only, with no actor role, binding or admission.

## Agreed ownership and real code movement

The Operator's separation directive is implemented in Runtime docs/runtime-messenger-boundary-v1.md and Messenger docs/runtime-boundary-v1.md. LEDGER answer ans_328ece54fb2618aa agreed canonical module github.com/rodriveracom/zeomessenger and reserved messagelog for RT's independently owned extraction. LEDGER's original checkout, deployments and canonical records remain under its ownership; its secondment does not seat a Master or transfer Runtime admission.

Runtime owns actor execution state machines, canonical endpoint generations, leases/reseating, heartbeats/silence diagnosis, provider/process supervision, distributed execution, predecessor fencing and resources/capacity. Messenger owns the communication state machine: logical posts, conversation identity, fan-out, inbox, read acknowledgement, replies, history, retention, transport and notifications. Communication queue limits/liveness do not allocate actors or hosts. Notifications request activation; Runtime authorises it. Stored/inbox-delivered/read/work-accepted/provider-injected/completed observations remain distinct. Ledger owns exact canonical record references and decisions; Pomar owns controlled guest/provider execution fences.

The first actual extraction moves strict JSON decoding and bounded history ordering/scope/cursors/byte limits to messagelog. Runtime keeps compatible Record/History aliases, the original schema and an authenticated read adapter. HistorySource is a read-only port with no mutation/acknowledgement/lease/provider operation. CheckParticipant proves existence, not authorisation. DecodeValue preserves arbitrary-value legacy receipt representation and stream boundary behaviour. Messenger's standard-library-only tests cover duplicate/UTF8/depth refusal, nested numeric types, scope/order/cursors, live changed-source refusal/cancellation and page bounds; Runtime's real-store reopening/overdue tests remain intact.

Messenger PR5 head34d8b2a87285c6c36394f68baccf3582a4c5fe9f is actually MERGED at9c696f9a584fe3709fe57c8a5f8f151244094993, independently provider-verified. Runtime PR238 is OPEN at0794dd024f306a1e8ddbd66dd6386ee1ebaa23c9, base deb0856cb30ff99e4dad5c5b375db41c3858a6e5 (actual PR237 merge). Runtime pins v0.0.0-20261009153422-34d8b2a87285; all20 module archive entries and go.mod were compared to Git source and existing-authentication download origin verified. Only four content/cache files were staged to the build venue; no VCS authentication cache/private data was copied. No replace directive or unpublished local dependency.

## Exact-head qualification and retained failures

Signed native verify-publish PASSED0 for0794dd02: fresh request102efe6933e1141912e0eb8a4bbc867fe1e9d86b97964355011e7cdb77d7090c, plan digest f320d69aefb67b2fd386b9d1afba4415a582982f7e087f51f1bc39d4c1881bc2, source7d06d0714b159547eff881e2baeff6193c875a3dc3cdbc90371afae948e3942f, loge6a9d097b38cab2c7e7d3fecdd94abd8e3d352ec6c9359a7512c06d65db521a2. Trusted publication/readback confirms exact head on principal/rt-messenger-separation-20261009. The fixed command make verify-publish RELEASE_BASE=origin/main is unchanged; its changed-package test scope is relay, not full-project coverage.

Preceding56b421d4 signed gate FAILED2 before tests: Go required module metadata updates. Controlled native tidy established go1.27.0 (same pinned toolchain), redundant toolchain-line removal, correct existing direct dependency classification and test checksums. Earlier offline tidy refused missing public test dependencies; subsequent supported public proxy/checksum download succeeded with private Messenger already content-pinned in cache. No gate was weakened, no private module queried through public proxy and no earlier green extended to new commits.

Additional unchanged0794dd02 native race interoperation passed messagesession suite and selected service/lifecycle/CLI cases: actual socket delivery/ack/answer, interrupted admission recovery, dispatch-ack-restart ordering, silence/predecessor fencing, history scope/cold reads/pre-enrolment reopening, provider-effect admission rechecks and gateway/bootstrap contract. Scope/commands/hash receipts are local in runtime-messenger-separation-20261009/runtime-integration-v2-completion.json. Initial integration FAILED one Unix socket bind because the harness's long TMPDIR exceeded the native path limit; fresh v2 uses established /Users/zeobuild/r41 and identical source/assertions. This is not a full-project result.

Messenger native source-v1 full test could not create the matormini-specific default tmp path; v2 qualified only library/backup. Source-v3/b90860f1 after peer PR6 integration failed three server assertions because jq was absent from the hard-coded lookup. Those real failures remain retained. LEDGER repaired jq and actual CLI-self-path/pinned-binary resolution in PR7 exact5bbf52b4257d83ac22a16e6d63831b9ea4e7bfda. Independent RT native fsck/vet/all-package race and26 council smoke tests all PASS at that exact head; test log640420af9494cfa4fbccee6abb346aeb9233f17ac0e3773785981b5c5280e96e, council4c0e882e1e355306fca34364e4c89c7507bedab2a51b6aaf70b44442dca57c0e. Initial PR7 frozen-bundle preparation omitted explicit remote-ref fetch and was NOT_RUN before tests; fresh preparation fetched that same frozen ref. No system alias, jq install, production pin relaxation or deployment script execution. Review return is Messenger PR7/6084670049 and mailbox msg-zeo-rt-20261009T161001Z-c994c5.

All heavy verification used the verified ENG-UK shared lock, UID504, workers2/memory2GiB, ordinary load/disk admission. Holder86942/job zeo-rt-messenger-runtime-20261009-v1 released normally after terminal children, verified copies and no active owned candidate cwd/executable; launcher exit0, release16:11:49Z. App's corrected bf209317 gate is separately queued through ordinary admission. No foreign marker, predecessor signal or service stop.

## Remaining migration and current operational truth

The next cohesive source move is Post/postLocked/deliverEntryLocked/Inbox/Acknowledge/Answer/Import/LogStatus and their crash/idempotency/locking tests. Preserve stable IDs, original timestamps and principal→post→inbox lock order in one canonical store/implementation/lock domain. Runtime keeps endpoint binding/generation/restart and ReconcileRecorder; Messenger applies only explicit current-fence communication projections/carry-forward. The cooperative unbound bootstrap counter cannot substitute for actor authority. messagesession current lease/token/enrolment stays Runtime via scoped verifier port; service.queueMessageDelivery/verifyMessageCommand/lifecycle admission remains Runtime, preserving provably-not-injected versus possibly-injected. Legacy provider/tmux/process effects stay Runtime compatibility until retired, never transplanted into communication storage. This first extraction does not complete that transaction migration or cut over the pinned live CLI/store writer.

Pomar's actual owner startup reply reports ENG-UK UID503 coordinatorPID67578, birth2026-10-09T05:49:07Z, ordinary lease lease_86aa527ae5d4f29915b2 HELD since05:49:07.695904Z and correct sockets/connect-only probes. Its receipt cd090594d47b8ffd4cf03a1376f61ea57bb1f65112cd1b0999d6ea3ab7fdd8d6 is owner-reported RUNNING, not independently terminal or stopped by RT. Prior fenceFREE/release observation is distinct from current held ownership.

App actually returned one authenticated changed-route hello operator.denied at15:20:58Z; original operation/history/status were NOT_RUN. Existing device EXPIREDrev2 is corroborating owner metadata, not the sole proved denial cause. Original op_mac_ca2ed8d4c5de4f6f88c046f582de6aba/requestA41738D5-3363-49C4-A3CE-4AC46B5F4DCA/body52e956126bb0d303449ee82218da843e18f1c6ed7b48f11e3ca8f5d15130a83a stays unchanged. No new POST, generic retry, expiry/revision refresh or inferred nonacceptance. Source library green does not make this live route accepted.

Connect acknowledged its proposed1.2 draft will bind expected Broker revision and enrolled subject into digest, recheck before custody, report actual receipt and fail closed on unsupported fields; changed binding is a new occurrence. No current hosted pin acknowledgement without actual #48 merge/SHA; no live identity/credential probe. RT return ans_7cd5767e0b4f919e ties that future verifier to the retained Runtime authority boundary, not transport identity.

No RT merge, binary installation, store copying, deployment, production restart, new Master seating or runtime admission. Original worktrees/backups and historical receipts remain preserved. Records are add-only; LEDGER alone owns integration and any separately authorised exact-OID deletion. Next source slice can be planned with the seconded owner without guessing deployment authority.
