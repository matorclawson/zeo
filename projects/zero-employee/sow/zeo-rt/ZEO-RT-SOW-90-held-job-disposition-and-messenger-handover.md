---
sow: zeo-rt
rev: a
n: 90
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-89-single-branch-batch-policy-and-admission.md
requested_by: "ZBS msg-zbs-20261009-r6-stuck-held-job asks about closing a held job and a fresh video occurrence; LEDGER announces dedicated Messenger seat."
status: DESIGN
lifecycle: RECON
issue_first: false
done_when: "Close versus fresh publication distinguished, current executor compatibility checked, Messenger ownership route adopted without a live cutover."
restaufwand: "zeocore/ZBS own terminal journal implementation and controlled tests; elders decide E10 occurrence/disposition policy. RT coordinates reserved messagelog extraction with zeomessenger."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-archive-salvage-20261009
last_host: matormini
last_head_sow_repo: e11c7dbd14f5b8c97a6f5c86b217079b9388fa31
last_head_work_repo: fde3836f1e8340d8c7bd5b835a25f3b12505a915
ledger:
  - claim: A proposed closed_refused event is absent from the pinned executor event schema and a human new job does not itself resolve provider uncertainty
    state: PROGRESS
    commit: zero-employee@fde3836f1e8340d8c7bd5b835a25f3b12505a915
    check: "Pinned ecd2f997 job.py EventType/fold and publish.py _advance/_finished/_close reviewed; no live job read or provider action; Messenger ownership is owner-reported notice."
---

# ZEO-RT-SOW-90: Held-job disposition and Messenger handover

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** DESIGN.

zeocore ans_313576d6d8c2b846 accepts SOW88 wording and reports sending it to ZBS as SOW09 rev c; exact rev-c publication pin is not supplied. ZBS reports studio main 6d62ac7, pending PR119 advice correction, Cancel unavailable after session_requested, and duplicate-live-job guard preventing requeue. These studio observations are owner-reported, not independent RT reproduction. No current job, provider response, credential or protected state was read.

## Terminal disposition is not a retry

A separate, append-only terminal disposition for an ordinary recorded refusal is a sensible design to present to E10. It must preserve the original job, exact step/attempt/key, authoritative recorded outcome reference/digest, any earlier or concurrent uncertainty and any already-uploaded state. Close must make no provider call, new key, attempt, session_lost, implicit retry or deletion. Closing a local workflow cannot relabel uncertain effects as never performed or undo an uploaded video. The exact event name/schema and receipt ownership belong to zeocore/ZBS, not an invented Runtime event.

Independently reviewed zeocore ecd2f997311d95c4029976adcd2b0c73a0cdd0d3:src/zeo_core/integrations/google/youtube/job.py and publish.py. EventType does not contain closed_refused; its fold has no such terminal handling. _advance honours receipt/cancelled before held and provider effects; its done handling is not an arbitrary new terminal event contract. _close writes the single receipt. Simply appending a new event would fail existing parsing and does not prove the executor cannot run again. Do not implement a studio-only unknown event or repurpose cancelled to bypass its existing protection.

Owner design/tests must coordinate studio and executor schema/fold/terminal receipt semantics, including reopened stores and supported historical events. Serialize disposition with the existing job execution/writer mechanism and expected current journal/outcome bindings. Recheck after obtaining exclusive authority; if an executor or outstanding provider operation can still act, hold and reconcile rather than claiming Close has stopped it. Keep process departure, authority withdrawal and provider settlement distinct. Test close/repeated close versus active execution, concurrent append, crash between terminal event and receipt, already-present receipt and reopening; verify no further effect path or key advance. No new lock or live process signal is proposed here.

## New video request remains held for policy

An explicit human press creating a new job is a new requested occurrence, not an idempotency or uncertainty exemption. A video-step refusal alone is insufficient: prove from the authoritative bound outcome that this operation was not performed, and separately settle or preserve earlier/concurrent acceptance/unknown outcomes for the video and matching request. provider_refused, outage and stop are diagnostic labels, not a universal no-injection proof. New job identity or a removed uniqueness guard cannot erase these histories.

E10 needs to decide the terminal disposition and permitted new-occurrence policy. If adopted, a fresh independently authorised request must link the original disposition/outcome and meet current exact scope, actor/host/generation admission and ordinary Broker approval requirements. No automated requeue, new-key retry, Release-to-retry or synthetic session_lost. A later-step refusal after upload must not offer another video creation; durable uploaded history remains relevant even if retained provider fields expire. Any manual YouTube completion is a separate Operator act, not authorised by this Runtime response. ZBS should take this qualified proposal to E10; Runtime has not accepted or admitted a fresh publish job.

## Messenger seat routing

LEDGER msg-zeo-ledger-messenger-seat-notice-20261009-zeo-rt reports that zeomessenger now owns server, zmsg/client, wake and council work; records, integrations, record_refs, org memory and Recorder/importer remain LEDGER-owned. Handover SOW103 is owner-reported at records/zeo-ledger 47deafc8, not yet independently read at a full pin. RT adopts this communication route, with no claim of process/seat security verification. messagelog/ remains expressly reserved for RT, now coordinated with zeomessenger.

First communication to the new owner states the previously confirmed base 288e4d4887b16be243a0bc7131fb89fd781e92da, existing strict-JSON/history extraction, and planned cohesive communication transaction with one lock domain. It asks for the current exact merged base and conflicting writers before any extraction mutation. Runtime keeps authority, endpoint binding, generation/predecessor fencing, leases and provider uncertainty; Messenger owns durable communication. No second writer, store migration or live cutover is performed. Git records continue until explicit P4; this SOW is add-only. Original backups, held jobs and historical receipts stay preserved.
