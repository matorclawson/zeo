---
sow: operator-runtime-restoration
n: 85
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator 2026-09-10 app voice ephemeral UI and per-project organization
  direction
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW84 at a9d86a03763c7a3a1e347ba59e2c640f52db7749. The operator sharpened the product goal: ZEO itself is the human interface, through voice and ephemeral contextual UI; no chat window or active conversation should be necessary to keep the organization working or know that it is present. One standing operator-facing role handles intent and coordinates the system; each project retains its own organizational structure. This supersedes SOW84's product requirement for a stable conversation/address. Continuity belongs to durable intent, work and decisions, independently of any conversation, window, provider or seat incarnation. The earlier unattended provisioning and recovery requirements remain binding.

This continues existing work rather than commissioning another disconnected surface. The org intake intake/2026-09-02-zeo-app-voice-ephemeral-experience-and-runtime-ready.md is already promoted to the zeo-app-experience-frontier chain and explicitly rejects chatbot/dashboard defaults, fake activity and voice-to-authority. Its dated implementation claims are not present-tense acceptance evidence. The latest app-experience charter must be reconciled by its owner before changes; this report does not declare that chain complete.

Verified source at runtime 5f831f0db655f5e0ba0baa8a44f2d4734cf18f96:
- app/Operator/OperatorShell.swift:28 contains the native shell, work selection, contextual details and summoned/settings sheets. Its task periodically refreshes the store. A running view or refresh timer alone is not evidence of a standing orchestration role.
- app/Operator/OperatorStore.swift:193 refresh invokes hello, work.list and plan.get, then projects actual responses into decisions and plan. At line298 mutations obtain a stable operation ID and invoke OperatorGateway.call. At line513 meeting intake chooses organization/project scope, constructs a transcript artifact, invokes meeting.import and reads meeting.get. These are actual invocation paths, not placeholders, but this reading is source evidence only.
- app/Operator/OperatorGateway.swift:10 builds versioned requests; line26 invokes OperatorProcess.request; line46 begins the bounded process transport, which actually executes the configured command. Its child cleanup leaves runtime and actor lifetimes independent. docs/operator-gateway-v1.md:5 states the same client/runtime boundary and documents durable operations, plans and presentation leases. No live native-client-to-completed-project-effect test was run in this interval.
- app/ZEOPlayground/Experience/Summoned.swift contains a phase-based ephemeral surface driven by capture state and completed transcripts. It also constructs WindsorQuote, so its existence cannot certify general project orchestration. app/Operator/OperatorMeetingCapture.swift contains actual capture/review interaction and explicit submission scope; meeting recording is not permission to interpret every ambient utterance as a command.
- roles/BOOT-STEWARD.md:5 currently defines a per-project strategy role, with execution/deciding exclusions at lines39-41. The new organization-wide operator-facing orchestration responsibility therefore needs an explicit charter amendment, preserving project Principal decisions, Master execution and independent Sparring review. Steward remains a working name, not an operator naming decision.

Product and operating contract:
1. The operator interacts with ZEO through a native voice or focused UI moment: express intent, correct it, inspect a result, or make a necessary decision. Keyboard and pointer remain first-class alternatives. Every control has an observable consequence, an explicit commit/cancel boundary and a recoverable state. Closing a transient surface must not erase accepted work.
2. One standing role owns continuity with the operator and routes work across projects. Project identity, existing commitments and approved scope resolve routine routing; ambiguity requiring human intent is surfaced once in the app. The operator should not choose worker seats, discover PIDs, relay messages, configure replacement sessions or keep a chat open. Project org roles remain accountable behind this interface.
3. Presence is quiet and truthful. The app provides an unobtrusive, accessible status and an on-demand account of accepted work, outcomes and exceptions. Meaningful results or necessary decisions may surface according to the operator plan, quiet windows and valid presentation eligibility. Do not steal focus, simulate progress, or show stale cached health as current. Concrete visual treatment remains subject to native-window review.
4. Ephemeral presentation rests on durable state. Intent, scope, operation identity, approvals, outstanding questions, delivery receipts and results survive view dismissal, app relaunch and seat replacement. Runtime work continues while the client is closed. Reconnection reconciles the original operation before any retry can duplicate an effect.
5. Voice uses deliberate invocation and visible capture state, with correction/cancellation before commitment. Existing approved scope applies equally to voice and UI; words alone cannot broaden authority. Do not impose a confirmation on every reversible routine action. Authentication or genuinely new authority is a distinct, consolidated exception.
6. Provisioning, wake, internal delivery, retries, incarnation fencing and replacement are runtime responsibilities. The app presents human intent and consequences; it must not expose infrastructure setup as the everyday workflow.

Goal-backward acceptance: trace a real voice request and a real UI request from capture/control through persisted intent, project selection, the standing orchestration role, the correct project org, an actual authorized effect and its durable receipt, then back to the ephemeral result. Repeat in a second project to expose hidden single-project assumptions. Distinguish accepted, working, awaiting a decision, complete, failed, disconnected and uncertain states using real runtime evidence. A demo fixture, generated plan, sent message or live PID cannot substitute for effect proof.

Exercise surface dismissal, client relaunch, loss of a reply after an effect, duplicate delivery, replacement of the operator-facing role and replacement of a project seat while work is pending. Reconcile to one intended effect and preserve unresolved decisions. Count operator prompts, configuration edits, console visits and relayed messages: routine recovery within approved scope requires zero. Validate voice cancellation and correction, keyboard/focus/accessibility behavior, empty state, stale state and meaningful failure feedback in the real native window. Capture actual-window artifacts for the operator's perceptual verdict; computational gates alone cannot certify delight. Lifecycle disruption fixtures run in isolation, with live acceptance separately authorized where required.

Master routing: carry this correction to existing app-experience/operator-gateway and charter owners, coordinate the shared durable intent/recovery contract with the existing seating, bridge and supervisor owners, and return a connected execution plan with named responsibility for each boundary and its behavioral proof. Root has made no production edits or duplicate spawns. Publication of this report is not owner incorporation.

Status remains incomplete. Signing is complete; the new Principal and Sparring remain unlaunched, unattended end-to-end recovery unproven, and the latest full gate is red as recorded in SOW83. The original actor's daemon-transition action was rejected before execution; the pending specific permission proposal is unchanged. This product clarification does not authorize modifying permissions or retrying that action. Root remains in judge dredd oversight. This interval files the corrected product requirement and source trace, not a delivered app capability.
