# Continuous operations corrections

Created: 2026-09-09. Status: implementation under verification. Supersedes the affected behavior described in continuous-capacity-operations.md and its original release note.

## Authority boundaries

Unattended GitHub App delivery is disabled in the daemon. Both delivery.queue.create and delivery.queue.retry return delivery_authority_unavailable. Existing records remain available through delivery.queue.list and operations.status. The standing worker does not execute any queued record, including records admitted by the previous version. No caller field, executable name, same-UID access, or queue schedule establishes a Principal release or path lease. A future enabling change requires an authenticated operator-issued durable release and lease, exact-content binding, current validation, and atomic consumption. The standalone delivery integrate command remains an explicitly operator-trusted local operation, not a per-seat privilege boundary; do not expose it as an unattended service.

RESUME_WORK admission is mechanically refused, and any previously recorded nonterminal resume command becomes REFUSED at REQUEST_RECORDED or HELD at later states before provider dispatch. A rotation with resume_instruction still preserves the plan and transfer history, but ends HELD after predecessor release, with an explicit missing-authority reason and no continuation command. Normal rotation with no continuation completes. A future commission resolver must bind and validate current authority independently of caller instructions before this feature is enabled. The prompt again forbids mutations, but refusal is enforced by runtime control flow, not by the prompt.

## Submission and certification recovery

The immutable submitted marker is an exclusive cross-process claim. Only the process that publishes it may submit the merge; losing processes reconcile. A crash after claim publication is conservatively uncertain even if the network request never occurred, and never grants another automatic submission. Publication uses a fully written and fsynced temporary file, an exclusive hard link, and directory fsync before mutation.

Recovery loads the post-merge receipt from its prepare-key binding and either final or staged record. It validates the exact installed authorization and prepare record, original receipt identity, evidence and certification time, then completes installation of those original bytes. It does not generate a replacement timestamp, reread credentials or ask the provider to merge again. Invalid or missing keyed evidence refuses recovery.

## Capacity and bounded preparation

Trend history stops at adjacent counter decreases, changed resets/windows, epochs, staleness and out-of-order observations. Reserve/exhaustion separately uses the maximum fresh observed percentage for the same window/reset and credential epoch, never the sum. A stale low report from another seat cannot erase a fresh high-water observation. An over-100 Codex report is clamped to exhausted; negative/malformed values still refuse.

A trend-only warning requires two distinct fresh provider observations before preparing. Direct reserve or exhaustion retains immediate preparation. A batch whose commands are all terminal can be superseded within the epoch when fresh later evidence warrants it and at least one command failed, or a reset window changed. Successful prepared handovers are retained until a new reset, rather than repeatedly requesting the same work. Every batch and command remains immutable; rearming installs a new numbered batch with new command IDs, and restart selects the latest durable sequence even if the process died before issuing it. This does not stop actors, log out or switch accounts.

Codex capacity observations are queued to a bounded worker off the RPC reader. Capacity Tick never holds its mutex across Control.Issue. Overflow conservatively invalidates the account policy, including when the dropped event could have changed accounts; payloads never enter logs. Actual notification availability with the installed provider and experimentalApi false remains unverified. Claude ingestion is a documented, manually composed statusline bridge, not an installed hook. Comparing two caller-provided session fields establishes only internal consistency; the policy on disk and exact registered endpoint/generation/session are the binding checks. Neither proves authenticated account identity.

A malformed policy, sample or batch produces a HELD diagnostic for that policy without hiding other attention classes. A policy with no observations is informational, not material interruption. Preparation artifacts must remain the predecessor HEAD: the existing GitHandoverVerifier requires the single-path handover commit at HEAD, so making further commits invalidates early-preparation adoption and requires new evidence. Adoption checks exact authority and resolves capacity batch provenance; one prepared command cannot be reused by a second rotation even after a hold.

## Recovery and operating evidence

Review/orientation intents are validated before publication and reused with exact IDs on replay. An expired or permanently refused intent puts rotation into HELD rather than repeatedly provisioning. Intermediate HANDOVER_READY, REVIEW_ACCEPTED and PREDECESSOR_STOPPED replay paths are exercised directly. Business work is never resumed at CUTOVER_AUTHORIZED.

Operations counts HELD occurrences separately. Clock-skewed handover duration and negative observed lead remain absent instead of becoming zero. Exhaustion records are keyed by credential epoch and reset window and written after the quota sample; restart can derive missing metric evidence from the durable sample. Technical certification remains separate from accepted business outcomes.

The original PR97 packet's in-progress Go CI receipt, cached affected-package run and full gate before final edits did not establish the claimed final verification. The correction packet must bind a full uncached gate and final completed CI receipt to the exact committed source. No live provider login, production delivery, account migration or cutover is claimed by these tests.
