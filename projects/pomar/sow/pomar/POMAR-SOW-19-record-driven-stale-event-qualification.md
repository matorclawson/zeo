---
sow: pomar
n: 19
rev: 1
created: 2026-10-05
updated: 2026-10-05
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
title: "Actual retained provider notifications refused in controlled ingestion after recorded native fences"
requested_by: "operator directive 2026-10-05 adopting council comment 5988089839 clause4"
supersedes: POMAR-SOW-18-continuation-review-corrections-and-adapter-boundary.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/agent-environment-20261004/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/agent-environment-20261004/review-followup-20261005/pomar
branch: fix/continuation-receipts-20261005
last_host: ENG-UK-0006
last_head_sow_repo: 2efc179fc37d672e4b9faf238b78cff5352bdab5
last_head_work_repo: cb434e4654dbc6b8bf3a9af2f6c6c6a8f3067809
issue_first: true
execution_model: OPERATOR
owner: "Pomar owns adapter/source qualification; RT owns normal durable intent/event/result consumer; Ledger owns authenticated recipient proof"
standdown_cause: GATE-CLOSED
standdown_ground: "Source PR48 awaits substantive review. Controlled record-driven stale event ingestion now passes; normal RT-controlled development seat and Ledger authenticated recipient proof remain separate. No independent live provider fault campaign, whole-milestone or crash-durability acceptance follows."
next_three_acts:
  - "Read PR48 feedback and ticket769; preserve original task uncertainty and apply only bounded source corrections if required"
  - "Agree an owner-mediated development transport and distinct RT-owned intent/client input while preserving rodbot and zeobuild separation"
  - "Give actual result and rejected-event provenance to Ledger for the normal recipient/disposition proof; retain stopped guest, original records and verified Git backups"
abweichung: DISCOVERED-WORK
restaufwand: 3
ledger:
  - claim: "Actual old provider turn-start and completion refused through controlled production ingestion"
    state: PASSED
    commit: cb434e4654dbc6b8bf3a9af2f6c6c6a8f3067809
    check: "Two race-enabled private overlays consume actual retained v2 turn-start/completion params through production NewRPC and Broker.Observe, after verifying recorded native old/current fences; isolated current journal reuses the same real thread with a new unassigned turn; full state/binding/accepted events unchanged except durable rejected provenance"
  - claim: "Production source, owner disk and original uncertainty preserved"
    state: PASSED
    commit: cb434e4654dbc6b8bf3a9af2f6c6c6a8f3067809
    check: "Source head and clean tracked state unchanged; overlays use only public-exported journal state and actual machine receipts in separate private journals, with zero inference calls and zero VM starts; real guest stays stopped/fenced at fa7 and original v1 remains unknown"
  - claim: "Normal RT and Ledger organisational acceptance"
    state: HELD
    commit: none
    check: "Record-driven Pomar adapter qualification supplies provenance; independent normal durable intent/result consumption and authenticated recipient acknowledgement/answer were not performed by these controlled fixtures"
---

**Created:** 2026-10-05 · **Last-updated:** 2026-10-05 · **Status:** HELD · **Lifecycle:** HANDOVER

# POMAR-SOW-19: record-driven controlled adapter qualification

This supplements SOW-18's synthetic scope fixtures with actual recovered guest records, applying [council5988089839 clause4](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5988089839). Production source remains exactly cb434e4654dbc6b8bf3a9af2f6c6c6a8f3067809, draft PR48; no implementation changed after its full required green gate.

Two private Go test overlays consume the genuine retained turn/started and turn/completed notifications for codex-listen-port-continuation-v2: source incarnation9fddb7b47ced41dd4e4e3a13e98fd67d, real thread01a10a27-1269-7ff1-9e5c-839fc0ed40ce and turn01a10a27-127c-7763-91c1-b1ad859e6b72. Payloads come from the already-exported broker event journal, not credentials, Codex home, raw transcripts or authentication stderr. Original acceptance remains unknown; the source v2's provider completion remains distinct from its historical test failures.

Before consuming the queued record, each fixture verifies the actual recorded original execution fence and the most recent fa7 fence. Old fence evidence SHA5c4684bfb718617bb221390f427f2cfaf6719174c9132c78b8734643444152ee; latest fence SHAc26bfdf1a05710c657316f7a7cc58ab7e7b0d50512410a2fb740283830a87cd4. The actual owner replacement and later stopped fa7 state occurred before this qualification. The tests then open isolated copies of the exported journal to model an old reader and the new current reporting scope. This does not start a real VM or reuse an incarnation in the real owner service.

The queued actual notification is released through the production newline-delimited RPC reader and Broker.Observe. The current isolated journal retains the same real thread and a distinct current task whose turn is still unassigned. This would be vulnerable if the reader silently relabelled the notification with the current journal incarnation. Both actual turn-start and completion records return stale-incarnation refusal. Full original/current task state, acknowledgement, completion, continuation binding and accepted events remain unchanged. Only bounded diagnostic provenance is appended; its actual operation/thread/turn, source/current scope and payload digest are retained in separate receipts. No permissive endpoint or provider execution was added.

Both controlled checks passed under the race detector. The overlays are private evidence tools outside the source tree; their source, mappings, logs and receipts are filed here. The initially shared scratch overlay pointer was replaced by separate reproducible start/completion mapping files; actual receipts and helper versions identify each run. The tests make zero inference calls and zero actual VM starts, and never modify the real owner journal/disk. Source Git head/status stays unchanged, so no repeat of the full source gate or entire guest exercise was required.

The earlier SOW-18 remains an accurate record of synthetic production-ingestion fixtures and real login-shell qualification. This addition binds the controlled adapter check to genuine retained provider events and actual recorded native fencing/replacement. It is still a controlled record-driven ingestion qualification, not an independently induced live provider/VM fault campaign, abrupt-loss test, power-loss guarantee or whole-milestone acceptance.

The real guest is stopped/fenced at fa7ceb985cfcf054a87041be204d658f. Transient owner85976 uses tool session3830 and source cb434e4; existing managers96104 and85286 remain unchanged. RT's established zeobuild portable-work lane remains independent. The rodbot-only socket stays0600; any normal RT seat needs an explicitly agreed owner-mediated development transport and RT-owned distinct input, not permission/account changes or a credential/signing-identity transfer. No concrete shared gate/resource obstruction was observed; no global host lock or scheduler was imposed.

Next is substantive source review, one normal RT-controlled durable intent/event/result development seat, and Ledger's independent authenticated recipient/disposition proof. The source fixtures and these actual-record checks address Pomar's adapter boundary; they do not enact a stale organisational answer or recipient acknowledgement. Those claims remain with RT and Ledger. Original unresolved identity, previous red Linux all-package result, complete Git recovery objects, private stopped snapshots and conditional forecasts remain intact.

Channel audit: this record-driven supplement and its precise qualification limits are additions to the SOW chain. No fresh general development-authority request is introduced.
