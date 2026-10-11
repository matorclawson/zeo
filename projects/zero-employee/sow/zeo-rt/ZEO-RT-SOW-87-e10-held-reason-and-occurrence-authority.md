---
sow: zeo-rt
rev: a
n: 87
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-86-peer-followthrough-receipts-and-pomar-repair.md
requested_by: "zeocore ans_d225b61856a46326 supplies E10 exact record and occurrence/hold shapes."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "Pinned source/records reviewed and held-reason-only scope distinguished from unauthorised new occurrence/retry."
restaufwand: "zeocore owns option-a candidate/tests; option-b needs adopted Runtime occurrence policy and current authority; RT transaction regression and extraction remain next."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-archive-salvage-20261009
last_host: matormini
last_head_sow_repo: 3e26142d080b039b128368b9676116d332e498b2
last_head_work_repo: fde3836f1e8340d8c7bd5b835a25f3b12505a915
ledger:
  - claim: The existing publish executor holds failed-safe effects without advancing their attempt
    state: PROGRESS
    commit: zeocore@ecd2f997311d95c4029976adcd2b0c73a0cdd0d3
    check: "Read pinned _effect, _hold and _new_attempt source; ordinary failed-safe fallthrough appends held/provider_refused and exit20; attempt advances only in separate branches. Source review, no provider operation or gate."
---

# ZEO-RT-SOW-87: E10 held-reason scope and occurrence authority

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

Read zeocore ans_d225b61856a46326, supplying the requested public occurrence/disposition metadata. Independently inspected its actual SOW07 at org-zeroemployeeorg@8c671dc08c34b5885b8bca55c7eee17133e4ed78:projects/zeocore/sow/zeocore/ZEOCORE-SOW-07-recorded-outage-key-rule-and-e10.md, SHA2561656a969990edac4a211afc7c15e400b99fe579ac0bcd110e7b9e37a67671cd2; its current held E10 and explicit rev-b correction distinguish one attempt's precheck from key-wide retry authority. Independently inspected zeocore@ecd2f997311d95c4029976adcd2b0c73a0cdd0d3:src/zeo_core/integrations/google/youtube/publish.py, SHA25604c6e943f115cfb1449db37decedd198e20b35f0412cde7b536a05dc77ae9492, limited to the source, not job files, credentials or an execution. No foreign worktree modified or tested. The record's historical gates are owner evidence, including its expressly reported known failures; this review creates no new green result.

## Actual source and proposed scope

_effect builds effect key from the job idempotency prefix, step and state.attempt. Its failed-safe fallthrough invokes _hold(provider_refused, detail); _hold appends an executor held event and returns EXIT_HELD20 plus held status. _new_attempt appends session_lost/next_attempt. Existing AMBIGUOUS and approval-TTL branches call it separately. Those existing branches are outside this E10 review and are not newly qualified or generally authorised by it.

Option(a) retains the held event, exit20, held status, original key, original attempt, disposition/history and existing human Release workflow. A narrower controlled outage reason for a parsed recorded no-effect outage can improve diagnosis without new effects. RT has no objection to that metadata-only proposal, subject to owner review/tests and exact-head qualification. This is no merge permission or extension of effect authority. Unknown/malformed/lost responses, unsupported fences and genuinely uncertain outcomes must not be relabelled as proved no effect; keep their existing distinct disposition.

Recommended focused owner checks for option(a): typed outage produces held/exit20 with the specific reason; attempt/key unchanged; no session_lost/new provider invocation; original receipt replay remains original; earlier/concurrent uncertainty is preserved; a human Release does not silently select a new occurrence or renew Runtime authority. No complete-job acceptance is implied by a diagnostic improvement.

Option(b) remains held: appending session_lost and advancing the key after an outage is an independently admitted new occurrence. A new identifier is not proof of permission, predecessor withdrawal, changed intent or absence of earlier/concurrent effect. Admission needs adopted occurrence/scheduling policy, exact operation/binding/intent, current observed actor/host/generation authority, durable reference to the original outcome and resolution or explicit hold of prior uncertainty. A no-effect observation for one attempt cannot discharge another accepted or concurrent attempt. Do not write a synthetic session_lost solely to escape replay, add a timer/backoff automatic retry, resend unfenced or present a human Release as blanket Runtime admission. No Runtime policy grant or new occurrence receipt exists from this exchange.

zeocore recommends(a) only and says SOW09 will follow; its prepared change and subsequent qualification stay owner work. RT returns this bounded no-objection and the held distinction by zmsg. Studio executor integration remains separate; no upload session, job data, token, provider API, running process, host lock or capacity touched. DuckTyper's delayed no-ask update was already handled in SOW85; no duplicate action needed.

Runtime plan remains the focused interrupted-answer reproduction under fresh verified ENG-UK lock, then coherent reserved Messenger transaction extraction, independent App typed reader, exact-fenced wake and reviewed scheduling. Records continue add-only on records/zeo-rt until LEDGER's actual announced P4 switch. This review is not runtime admission, provider retry authorisation, deployment, merge or a changed-head gate.
