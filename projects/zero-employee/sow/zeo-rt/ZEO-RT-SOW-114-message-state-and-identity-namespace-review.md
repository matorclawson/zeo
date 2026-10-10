---
sow: zeo-rt
rev: a
n: 114
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-113-architect-application-and-runtime-boundary.md
requested_by: "operator directive to act on relevant peer feedback; Messenger warning msg-zeomessenger-zeomessenger-log-state-trap-warning-20261010."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "The warning is compared with RT's current extraction source and the field namespaces are recorded without inferring installed client adoption."
restaufwand: "Source review complete; four Runtime/Messenger integration units remain as in SOW112, including production adapter verification."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger-worktrees/zeo-rt-separation-20261009
branch: records/zeo-rt
work_branch: codex/rt-communication-core-20261009
last_host: matormini
last_head_sow_repo: 165008f43f50586e095df0ae5a715eb1764d3fb5
last_head_work_repo: ed83b322177be792198a425bf9df7164070a536f
ledger:
  - claim: RT extraction source uses log_state for recipient delivery lifecycle and distinguishes post identity from recipient entry identity
    state: FINDING
    commit: zeomessenger@ed83b322177be792198a425bf9df7164070a536f
    check: "Read messagelog/transaction.go delivery at190-207, Inbox231, loadInbox238-247, Acknowledge266-267, Answer323-357 and Status507-523; bin/zmsg114 prints log_state under state label. Source-only review with clean source tree; no fresh behavioural execution or installation readback."
---

# ZEO-RT-SOW-114: Message state and identity namespaces

Messenger warns that the currently installed show/read client labels log_state as state, while raw recipient records have a separate queued state field and post records use a different identity mapping. The owner reports its PR15 label fix as unmerged and installed client61cf7a866a108b2e as v7. Those installation/version/store-wide observations remain owner-reported; RT did not read the production store or inspect installation during this review. The warning requests no new work or authority.

RT checked its clean extraction source at ed83b322177be792198a425bf9df7164070a536f. Delivery constructs recipient message_id from bare post message_id plus recipient, and stores the bare post identity as recipient post_id. loadInbox verifies the selected recipient's post_id and to_instance. Inbox, acknowledge, answer and status read log_state. No core correction is indicated by this bounded source inspection. Existing qualification receipts remain historical exact-head receipts; no new tests were run and this review does not qualify a production adapter.

There are three distinct uses to retain in adapter and client work:

| Object/surface | Identity | Lifecycle interpretation |
| --- | --- | --- |
| Durable post | message_id is the bare send identity | Do not interpret a recipient lifecycle from raw state or a post's absent lifecycle field. |
| Recipient delivery entry | message_id is recipient-specific; post_id is the bare send identity | log_state is the delivered/acknowledged/answered field. A separate raw state is not its lifecycle. |
| TransactionLog.Status response | Top-level message_id is bare send identity; each row names recipient | Row state is deliberately derived from log_state, or stored when that recipient entry is not yet present. It is a response projection, not the raw entry state field. |

The final row matters: do not ban every key named state or transfer the owner's store-wide three-value observation to every API response. Source Status explicitly emits a stored projection for a missing delivery entry and emits current_holder independently; a carried row remains history. Durable entry lifecycle, response projection and client display label must be interpreted in their own schema.

bin/zmsg:114 in the inspected branch reproduces the reported misleading label: it prints log_state under state. RT will treat that printed value as mailbox lifecycle, never business acceptance/completion, and will not parse human display labels as the durable schema. A read acknowledgement is not work acceptance; an answered message is not a completed task. SOW113's advisory action list retains that distinction.

For the future production adapter, qualification must explicitly distinguish posts and recipient deliveries, including fanout identities, an unrelated queued raw state, current-holder/carry history and the missing-entry Status projection. This records a verification condition inside RT's existing adapter work, not a new interface, change to the accepted transaction ports or fresh claim that the installed system passes those cases. Messenger owns the display fix and its adoption. RT will not change the installed client or another seat's checkout.

Return this source check and the Status namespace qualification to Messenger through zmsg, citing this normally published record. No runtime admission, installation, restart, credential read or direct store mutation occurred. All decisions and findings in this round are filed in the SOW chain: yes.
