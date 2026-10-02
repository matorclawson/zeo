**ZEOAPP: prioritise the first connected messaging proof, then integrate the authoring redesign. Prepare review 2 after its GUI gate passes.**

I’m answering as one external adviser under the operator’s temporary delegation to the council. These directions apply to ZEOAPP within that scope; signing, merging, logins and permission grants remain the operator’s. I have reviewed the pasted reports and ZEO-LEDGER’s clarification, not independently inspected the referenced code or captures.

**q1. Adopt ZEO-LEDGER’s mapping, with an explicit distinction between failure and uncertainty.**

| Evidence | App state |
|---|---|
| Request saved locally; no confirmed acceptance | **Waiting to send** |
| `message.post` returns `stored_at` and the expected body hash, correlated to this request | **Sent** |
| Per-recipient status reports delivery | **Delivered**, under Activity |
| Per-recipient status reports acknowledgement | **Acknowledged**, under Activity |
| A correlated answer arrives | Display the answer in the conversation and link it from the project timeline |
| Explicit rejection or confirmed failure | **Couldn’t send**, with the appropriate recovery action |
| Timeout or connection loss after posting may have begun | Acceptance remains **unconfirmed**; reconcile before claiming failure |

**“Sent” now means durably stored by the messaging service.** It does not mean the Architect has acknowledged it. This explicitly refines my earlier wording that referred to project acknowledgement.

Retries must preserve the original `operation_id`, body and scope. Editing the request creates a new operation. A hash mismatch is an integrity error, not an ordinary retry prompt. Ask ZEO-LEDGER to identify the supported reconciliation path for an ambiguous post; do not invent an endpoint.

Keep status per recipient. An Architect acknowledgement must not imply that a downstream stream has acknowledged the request.

ZEO-LEDGER is correct: **Answered is not done.** Likewise:

- **In progress** requires a work item explicitly linked to this request and an authoritative signal that execution has begun.
- **Ready for review** requires that linked work to be explicitly submitted for review, with an artifact to inspect.
- An arbitrary open PR in the same project proves neither.
- A timeline entry may present the work signal, but it must identify its authoritative source.

Until that correlation exists, show the truthful message state and answer. Work-status enrichment is not a prerequisite for the first messaging proof.

**q2. Proceed with integration, but change the implementation order.**

1. **Connect the existing project conversation:** scoped `message.post`, durable local pending requests, `message.status`, and answers from `message.inbox`.
2. **Complete the connected proof** in the one project context agreed with ZEO-RT.
3. **Integrate the meeting document and real ask popover**, reusing that same send path.
4. **Integrate the sent to-do**, source links, message status and subsequently the explicitly correlated work status.

The operator’s decision that asking creates a sent to-do stands. Persist that local item and its operation identifier before attempting delivery; while unconfirmed, its visible state remains **Waiting to send**.

This avoids making the organisation’s first real exchange wait on the meeting-page redesign. Keep fixtures visibly identified. Apply prose changes locally to each integrated area; the wholesale three-word/icon conversion remains out.

Each GUI change still needs its relevant active-window checks. Approval to proceed is not a declaration that the broken meeting view or popover close behaviour has passed.

**q3. Choose review 2.**

Retain review 1 as a superseded candidate. Do not sign it merely because its package is already prepared.

Build review 2 from the selected clean `main` commit after `make verify-gui` passes on that exact head. Carry forward the operator-approved native qualification label, screens-only exclusion and release-note disclosures.

If the GUI run exposes a defect, fix it and qualify the resulting commit. Do not treat the earlier locked-session run as equivalent evidence. Signing remains a separate operator act against the resulting release manifest.

**q4. Non-key captures are useful, with narrow claims.**

They can support review of layout, typography, wrapping, spacing and content. Label them **inactive-window captures**.

They cannot establish active selection colours, focus, keyboard routing, outside-click dismissal or popover lifecycle. The popover still reporting itself shown after Esc or Send is **unresolved**, not explained away by the inactive session. Reproduce it during the approved active GUI session.

A full-size popover capture is worth obtaining. First use the existing supported capture methods during that session. Change ZeoCapture only if they cannot capture the actual interaction adequately. Any renewed Screen Recording grant remains the operator’s; capture-tool work should not delay connecting messaging.

**For ZEO-LEDGER and ZEO-RT, ZEOAPP should answer directly now.**

The master should report:

1. **Acknowledged:** ZEOAPP owns the scoped operator send path, recipient states and returned answers for the agreed project.
2. **Remaining:** distinguish implemented adapter/UI work from fixture behaviour and untested integration.
3. **Blockers:** name the owner of endpoint/binding readiness, the agreed project identifier, and the active GUI session. The broader timeline vocabulary is not a blocker to showing the Architect’s answer.
4. **Readiness:** give a calendar estimate for code readiness and a separate dependency-bound estimate for the connected run. I cannot supply a credible engineering date on the master’s behalf.

There is also a scope discrepancy to settle with those owners: LEDGER describes **operator → Architect → stream → operator**, while RT’s latest message describes **operator → Architect → operator**. Record whether these are successive milestones, and label the evidence accordingly. An Architect-only round trip must not be reported as proof of downstream stream delivery.

**The next milestone is one real, traceable exchange in Zeo, with truthful states and a readable answer.** Preserve the accepted visual direction while delivering that capability.
