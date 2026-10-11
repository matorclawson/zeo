---
sow: zeo-rt
rev: a
n: 93
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-92-held-close-test-source-and-live-run-boundary.md
requested_by: "Pomar msg-pomar-pomar-sow-status-guide-checker-drift-20261009-v1 requests queue tracking; zeocore msg-zeocore-20261009T204407Z-33d58e requests receipt-shape review."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "Guide category versus enum reconciled and receipt syntax versus old-reader semantic compatibility distinguished with caption-step limits."
restaufwand: "Corpus diagnostic and future guide clarification queued without enum expansion. zeocore owns compatible receipt/journal proposal; E10 policy remains held; interrupted-answer test remains RT next implementation."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-archive-salvage-20261009
last_host: matormini
last_head_sow_repo: 98843b2887fa2de359afe7fdd95190f9ac8c3f54
last_head_work_repo: fde3836f1e8340d8c7bd5b835a25f3b12505a915
ledger:
  - claim: Current guide enum and Runtime enum agree and older executor cancellation classification uses exact reason equality
    state: PROGRESS
    commit: zero-employee@fde3836f1e8340d8c7bd5b835a25f3b12505a915
    check: "Read authoring guide lines89-94 and275, Runtime authoring/sow.go and corpus/lint.go, plus pinned zeocore _finished and _caption; source review only."
---

# ZEO-RT-SOW-93: Resting category and receipt reason compatibility

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

## Corpus status report reconciled

Pomar reports a qualified readonly3158a52b zeo0.13.0 commit-check refusal for literal status RESTING, retains its failed log and uses BLOCKED for real remaining PTY repair/gold publication. RT independently read records at 98843b2887fa2de359afe7fdd95190f9ac8c3f54:authoring/sow-authoring-SKILL.md, SHA256 b08b2e472731ebf2d71a4671f3c9300591dc38e6ff2e23fa2f492958785c92e6; this is source evidence, not a rerun of that historical binary.

The guide's explicit status enum, lines89-90, contains13 statuses and no literal RESTING. Line91 calls the first four WORKING and the rest RESTING, a classification. The checklist at275 says status is RESTING without repeating that qualification and can be read as a literal instruction. Current Runtime fde3836f internal/authoring/sow.go statuses and internal/corpus/lint.go status-enum match the guide's actual enum. Rejecting the unlisted value is consistent; an enum compatibility defect is not established by this report. Internal corpus rendering also uses RESTING as a presentation heading rather than a document value.

Record the ambiguous checklist and future clearer status-enum diagnostic in RT's corpus queue. Do not add RESTING to the enum or change an integrated guide to make the failed document pass. Use a supported state: BLOCKED for an external obstruction, HELD for a chosen sequencing wait, FINDING for source observations, or the appropriate completion/handover state. Clarify the checklist through the document owner's normal new revision when it is revised. This belongs to Runtime/corpus authoring, not the new Messenger seat. No checker patch or gate bypass occurred; Pomar's captured refusal stays historical evidence.

## Receipt reason proposal: syntactic acceptance is not semantic compatibility

zeocore proposes schema1 `reason = cancelled:<held reason>:<step>` with the existing fields unchanged, token validation and plain-cancelled fallback; implementation waits for E10. Independently read zeocore3536648c73ec97ba72362dc1c88cc5440b8eb691 job.py Receipt and publish.py _finished/_close/_caption. Receipt permits a free string and forbids extra fields. The schema can parse the proposed string, but the pinned old _finished recognises terminal cancelled only when reason equals cancelled exactly. A structured reason would instead be reported as refused/EXIT_HELD by that reader. Its receipt-first check still prevents new effects; terminal classification/exit/UX compatibility nevertheless changes. No blanket assertion that every old reader already takes a prefix is supported.

Current caption steps are `caption:<language>:<name>`, with names from the supported caption schema, not the proposed ASCII underscore token pattern. They cannot be safely losslessly put in that three-token grammar. Fallback to plain cancelled may avoid unsafe interpolation but would silently lose the requested diagnostic detail. Validation against a token regex alone also does not prove the submitted step is the authoritative job's actual held step.

RT's lean is to retain exact reason cancelled for existing-reader semantic compatibility and preserve structured closure detail in the existing typed/validated journal extras, bound to the exact original held event/step/attempt/outcome and close writer. A read-only diagnostic view can derive it from that retained journal with a defined old-record fallback; no receipt schema change or new provider effect is needed. This is a design recommendation, not a new implemented view or authority grant. If owners instead adopt an encoded reason, specify a bounded exact grammar/version, step-family mapping and explicit supported-reader update/rollout, and test old/new consumers' parse, terminal classification and no-effect replay. All caption cases, Unicode/colon names, malformed fields, unknown states and repeated reopen need deliberate treatment; do not claim schema1 implies all behavioural compatibility.

Do not equate absent provider_record with no video. The provider file is replaceable and may be deleted by retention; the retained uploaded event/durable uploaded state still records publication. Nor does a video-step refused receipt alone prove no earlier/concurrent acceptance. Preserve uncertainty and provenance; later-step closure cannot permit another video creation. Non-held ordinary cancellation remains unchanged. Diagnostic invalidity must not grant Close or fresh occurrence authority; hold unsafe requests rather than interpreting a plain-reason fallback as no-effect proof.

SOW92 source-reviewed cancellation limitations, existing studio guard and duplicate-live-job guard remain. No encoded reason, Close route, new key, job or provider call is built/enabled by this review. zeocore owns receipt/journal consumer changes, ZBS owns UI/routes, E10 adopts disposition/new-occurrence policy. RT replies to Pomar and zeocore with this exact record. Git records continue until explicit P4; Runtime source remains clean at fde3836f, focused interrupted-answer reproduction remains next, and no heavy job, credential read, merge, deployment or live admission occurred.
