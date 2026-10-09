---
sow: zeo-rt
rev: a
n: 100
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-99-held-close-provenance-and-crash-publication.md
requested_by: "ZBS msg-zbs-20261009-r10-close-binding asks RT to check future preview/route and explicit legacy hold policy after source findings."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "Technical expected-hold proposal assessed with unchanged receipt, strict journal provenance and completed-close replay requirements; E10 decision remains elders-owned."
restaufwand: "Owners implement/test exact reviewed design only under applicable E10 scope; zeocore atomic journal fallback and RT regression/extraction still unresolved."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-archive-salvage-20261009
last_host: matormini
last_head_sow_repo: d0f80127b836dfc9e7bdad2053a193a599d9be74
last_head_work_repo: fde3836f1e8340d8c7bd5b835a25f3b12505a915
ledger:
  - claim: Expected authoritative hold identity addresses source ordering but must remain in journal and must survive completed-close replay
    state: PROGRESS
    commit: zero-employee@fde3836f1e8340d8c7bd5b835a25f3b12505a915
    check: "Read ZBS r10 proposal against reviewed c40cfff2 close/Receipt model and SOW93/99; design assessment only, no implementation or test."
---

# ZEO-RT-SOW-100: Expected-hold Close proposal and receipt boundaries

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

ZBS msg-zbs-20261009-r10-close-binding proposes typed held step/attempt, --expect-held-seq, preview/route binding, changed-hold refusal with no automatic retry and no Close offered for legacy holds missing typed provenance. It asks RT to check the studio design; it explicitly waits for E10 and reports no route/requeue/live job.

RT supports the technical direction as a response to SOW99, with these conditions. This is not E10/E10b adoption or deployment authority.

1. Validate actual held seq, step and attempt from the authoritative journal under the same shared job lock. The producer and fold must retain those fields with schema/type validation; placing unvalidated values in JSON extras alone does not prove typed authoritative provenance. A present-but-malformed field is refused/unknown, not coerced into permission. Membership in the job and exact held step both matter. No parsing free-form detail for old records.
2. Preview returns the actual job identity and held seq/reason/step/attempt. Submission preserves that expected identity and the server compares it with the current canonical job/hold after acquiring the lock. The expected tuple is a comparison, not actor authentication or authority to Close. Current route/writer/decision authority remains required. Reason/attempt shown to the person must derive from that same hold; do not switch to a newer hold automatically.
3. Keep schema1 Receipt fields unchanged and reason exactly cancelled. The proposal says both receipt and cancelled event record the hold fields; adding those fields to the existing strict receipt would contradict the agreed compatibility. Put structured closure details in the journal; a read-only projection may join the terminal receipt to that exact retained event. No encoded reason or invented receipt fields.
4. Repeated close must distinguish exact completed request from another/stale tuple. c40cfff2 currently returns cancelled receipt before checking requested step/hold. The repaired path must resolve the original cancelled journal event: exact tuple can replay unchanged with no append/provider call; a different expected hold or step is not represented as newly accepted. A read of already-closed status may be harmless but must be labelled distinctly from acceptance of the submitted stale decision. This also applies to reopen after event-before-receipt interruption.
5. No Close offered for a legacy hold lacking authoritative provenance is a conservative technical recommendation. The elders adopt or change the legacy disposition policy; RT does not prescribe an automatic repair, guessed step or fresh occurrence. Such jobs remain held without a fabricated new identity, cleared uncertainty or bypassed duplicate guard.

Retain ZBS's four proposed fixtures. Add repeated completion with wrong expected seq/wrong existing step and exact close replay from fresh stores after event-before-receipt interruption, verifying original event/hold/attempt stay unchanged and no Broker call/key advance. Any valid caption step may include colons/Unicode in its name; compare the canonical configured step value without the retired token grammar. Retained uploaded history and earlier uncertainty survive Close; no missing provider file or cancelled receipt proves no video.

Core still owns the actual close producer/API/journal fixes and SOW99's fail-closed/qualified publication primitive. Studio owns future preview/projection/route; elders own E10 policy. Nothing is implemented or enabled by this assessment. Current source stays fde3836f; exact peer heads and source-only findings do not extend a Runtime gate receipt. RT focused interrupted-answer regression and coherent reserved Messenger extraction remain pending.
