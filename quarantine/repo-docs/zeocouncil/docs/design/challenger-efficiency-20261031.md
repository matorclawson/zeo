# Evidence-driven Council with fewer coordination turns

Candidate implementation, 31 October 2026. Based on supplied main dfb881756a0d.
Not deployed; full signing and mutation gate still required on the supported gate host.

## Findings from the supplied system

The approval service is already substantial: signed exact-head verdicts, live PR and provenance checks, a hash-chained journal, independent identities, durable merge receipts, explicit conditions, idempotent retries and withdrawals. Preserve it. The expensive part is preparing, carrying and repeating the review work around it. The supplied tools include generated per-PR verdict scripts and a carry script that reconstructs decisions from mail and shell output. Do not run those tools in this review environment.

The supplied `data/burn-by-seat.json`, generated at 2026-10-31T19:46:53Z, records 6,879,293 new tokens and 1,733 turns for Council in the preceding 24 hours, 20.6% of that Claude account. Cache reads are a separate 918,010,771 tokens; do not add them to “new tokens.” The brief's 1,724 turns is a different observation. Its 15 faults found on second reads and 108 same-vendor PRs are supplied historical claims, not independently remeasured here. The coordination report records 81 administrative merges on the Claude account and 12 product merges; it does not establish that every administrative review can be eliminated.

## Changes implemented

1. **Strict sensitive-review mode:** `require_independent_review: true` in the existing lane policy. Sensitive approvals need two independently signed reviewer identities, distinct sessions and at least two vendor labels supplied by the owner-controlled trusted-key file. Both attest the same author, author session, packet digest and base commit. The author identity must match the branch seat already resolved by the lane. Ordinary reviews retain the existing policy. Strict mode overrides the interim single-delegate exception for sensitive approvals.
2. **Evidence and accountability:** signed `checks`, `author_identity`, `author_session`, `review_base`, and structured finding ID/basis/evidence/regression criterion. Every strict approval has 1–64 exact-head checks with status `pass`; `fail` and `not_run` cannot approve. High/medium findings cannot approve and must name a path and regression criterion. Reproduction, code inspection and reported evidence remain distinct; a reviewer must never invent a test run.
3. **Durable independent proof:** accepted approval envelopes are journaled as `review_proof` only after the ordinary consultation, provenance and condition checks. Condition release rechecks signatures against current trust, freshness, vendor assignments, head, base and scoped paths. The final status check also refuses a base that moved during the operation. An urgent signed veto does not need a second vendor or a review packet. It retains the existing withdrawal checks; scoped vetoes still need scope authority.
4. **Scoped signing keys:** optional `repositories` and `paths` must both be supplied. Repositories are exact; paths are exact files or anchored directory prefixes ending in `/`. A complete live file list is required, including old rename paths. No globs or traversal. Scopes constrain existing authority; they do not create a new approval route, prove that a file is a harmless record, or automatically create a record-carrier identity.
5. **`zeocouncil review --in packet.json [--previous prior.json] --json`:** strict, bounded offline JSON input; canonical sorting and SHA-256 request identity; output at most 8 KiB. Missing checks are returned together, with exit 3. An incomplete manifest cannot dispatch normal review. Previous unresolved finding IDs cannot silently disappear. All current finding claims, including “accepted,” are listed for independent rechecking. The command reads no credentials, executes no packet content and sends nothing.
6. **`zeocouncil review-audit --in observations.jsonl --json`:** offline token, elapsed-time and outcome totals per reviewer seat. Identical event retries count once; conflicting IDs and duplicate facts under new IDs are refused. Missing token data is explicitly unmeasured. Confirmed findings and escaped defects are separate. This is a report over supplied observations, not authentication of telemetry and not an approval record.

No dependency added. No deployed policy or trusted keys changed. No automatic mail, sign, submit, merge or installation occurs.

## A cheaper review conversation

The producer makes one immutable packet per exact head/base/evidence set. It contains repository IDs, task/acceptance references, a complete changed-file manifest, required check results and prior finding dispositions. Hash each artifact; use the SHA-256 of the reviewed bytes for files, including the last existing bytes for deletions. A file digest describes bytes, not the fact that a file was added or deleted: the full exact-head diff at `artifact` must show operation and mode changes. The packet producer and reviewers must verify that the manifest matches that diff. The preparer does not fetch or attest it.

Run deterministic preflight before asking an LLM: lane rules, exact head/base, complete diff, required test results, packet validation, scope checks and hash checks. Missing evidence goes back once as a structured missing list. Do not spend a model turn to paraphrase “CI still running.” Exceptional security investigations may start before checks pass, but that is an explicit escalation, not an approval bypass.

Use the returned `request_id` as the logical work key. Send one actionable Messenger request referencing the immutable packet, its digest, task and requested decision. The existing Messenger delivery obligation/receipt machinery owns retries; an identical packet is **not** evidence of completed review. A delivered message is not a completed challenge, and HTTP 304 is not acknowledgement. Receipt state, reviewer completion and approval state remain distinct.

The reviewer reads the full diff on first review. On rereview, inspect changes since `previous_head`, all unresolved findings and affected invariants; a new head always needs new signatures. Return one batch of concrete findings with stable IDs. The author responds by ID with fix commit and regression evidence. The challenger verifies those claims; the author cannot self-close the signed condition. The packet's `accepted` value is only a claim and does not satisfy lane conditions.

Publish routine progress as task-linked activity and compact digests using the reconciled Messenger features, after their deployment is verified. Reserve actionable wakes for review ready, changes requested, evidence ready, decision, urgent regression or timeout requiring intervention. No courtesy ACK mail and no recurring “still waiting” model turns. Urgent p0/p1 messages retain exact delivery/attention semantics and must not be sampled, summarized away or held for a digest.

A suggested orchestration budget is one initial findings batch and one consolidated response per revision. When another round is necessary, state the unresolved finding IDs and evidence needed. Escalate repeated disagreement with that compact record, not the entire conversation. This is guidance for the orchestration owner, not an enforced cap that could silence a blocker.

## Review content that earns its cost

Challenge failure modes: stale assignment ownership, duplicated effects on retry, crash between commit and notification, cursor gaps after retention, partial backups, path/symlink/rename scope escapes and condition-release bypasses. Each material finding needs a concrete trigger, consequence, code location, evidence basis and a regression acceptance criterion. Tests and artifacts settle factual disagreements; neither majority vote nor finding volume is a quality metric.

Required check IDs must come from the repository/risk-class review contract. The lane validates the submitted checks; it cannot infer a missing required test that neither reviewer declared. Reviewers must verify the packet and check coverage. This is deliberately not an LLM judging another LLM's prose score.

Collect `completed` observations from Runtime with measured new tokens and start/end times; confirmations and escaped defects need linked evidence. Compare cost per completed review, rereview rounds, confirmed material catches, escaped defects, oldest unresolved finding, and queue latency. The implemented audit reports totals and elapsed review time, not percentiles, queue latency or a causal savings estimate. Do not optimize “findings per token”: it rewards noisy low-value objections. No token reduction has been measured after this change.

## Trust limits

The owner assigns `vendor` to a signing key. Model names inside signed prose do not establish vendor identity. Signatures prove which key signed the assertions; they do not prove a vendor actually ran, that a claimed test happened, or that two people did not share credentials. Author session is a signed assertion, not a Runtime attestation. Runtime-bound session attestations and separate key custody remain integration work. Both reviewers must be independent of the author; merely using two vendors is insufficient.

Scoped keys must be provisioned by the owner. Use a dedicated record-only repository/path and deterministic record schema/hash validation for record carrying. A path prefix alone cannot distinguish harmless records from instruction-bearing policy or executable artifacts. The brief mentions an in-progress record-carrier design that was not included in the archive; this return adds scope primitives, not a competing implementation of it.

## Installation, compatibility and rollback

Apply the ordered patch series to the supplied baseline, reconcile any newer main changes, and independently review it with zeoreviewer and the Architect. Run the entire existing gate under the sanctioned signing sandbox. The new signing tests are compiled here but not executed; this is not a release-ready result until that gate passes.

Rollout is explicitly staged:

1. Run the offline review/request and audit commands on real sanitized packets; verify output and measure duplicate requests/coordination turns. Nothing is sent automatically.
2. Install the reader-compatible journal/verdict additions. Before using new signed fields, update every verifier. Older strict verdict decoders reject them. Preserve an operational rollback binary at journal format 2 or above (deploy/README.md, "The rollback floor").
3. Provision genuinely separate reviewer keys with owner-reviewed vendor mappings and optional scopes. Exercise same-vendor, same-session, author-self-review, out-of-scope rename, base movement, restart, revoked-key and condition-release refusal cases.
4. Pause the merger while enabling strict policy and enumerate outstanding ready/held heads. Revalidate/revoke legacy ready heads through the existing service workflow before resuming. Enabling the flag does not retroactively invalidate all ready rows or continuously sweep key revocations. A merger must still check the recorded base/head immediately before merging; service checks cannot close that external race.
5. Enable strict mode only when both vendors can produce compatible evidence. Roll it out with explicit policy ownership. A missing vendor fails closed for sensitive approvals; an unscoped signed request for changes remains usable.
6. Wire the packet producer, Messenger work obligations/activity and Runtime telemetry. These cross-repository production changes are not included in the Council source archive.

The new `review_proof` journal action is a compatibility boundary. After it is written, do not roll back to dfb881756a0d: that binary does not recognize the action. Roll back only to the first reader-compatible commit `Add structured review evidence and compatible proof journal reader` (the first commit of this series) in this series (or a later compatible build), under a merger pause and explicit policy decision. Do not delete or rewrite journal events. Disabling strict mode re-enables legacy policy and is a security policy change, not an invisible availability fix. Key revocation and base changes after a previously posted approval need the existing withdrawal/merger process; replay refusal alone does not remove the old ready row.

## Verification in this environment

See the accompanying validation logs and return manifest for exact commands and outcomes. Pure packet/audit/scope/independence guards and CLI checks run without signing keys or remote services. Whole-module compilation and vet are checked. Signing integration, full regression and full mutation gate remain blocked by the required macOS sandbox here; its `/usr/bin/dscl` dependency is absent and Linux user namespaces are denied. The sandbox is unchanged and was not bypassed.

Proof freshness uses the existing maximum verdict age. Expired proof needs a fresh eligible review round. For a disposed consultation that cannot accept a renewed round, use the existing challenge/reopen procedure or a new reviewed head; do not bypass the age check or edit the journal.
