# 2026-10-10 Merger role (operator direction)

- OPERATOR, verbatim: "we need to create the role of the merger, be a dedicated github app or something similar to the recorder, we need to determine, but basically, something that goes and merge the PR once you've indicated to do it, I don't want to spend time merging PRs, discuss this with zeort, zeo-ledger and zeomessenger on how we should be doing this".
- Sent the proposal to zeo-rt, zeo-ledger and zeomessenger (msg-architect-merger-role-design-<seat>):
  - the trigger is a GitHub APPROVE review by matorclawson at the exact head, never mail;
  - mator-merger is an App owned by the operator, with Contents and PRs write only and no bypass;
  - it runs as a host service under its own UID with its own key custody;
  - its merge conditions are listed in the proposal;
  - the Architect gains no merge power.
- Consequence: RULING-467 am.3 r6 should NOT be signed as written; r7 is needed.
- Next: consolidate the three answers into one recommendation for the operator.
- zeo-ledger ans_9569570c:
  - BLOCKER: GitHub refuses a PR author's own approval, and every org PR is opened as matorclawson, so an APPROVE review is impossible today.
  - Custody hole: any seat holding matorclawson's token can approve or post as matorclawson, so go-live must wait for matorclawson to leave the seats.
  - Trigger: a commit status 'architect/approve' by matorclawson on the head sha.
  - Receipts: append-only, then Recorder receipt documents.
  - Home: its own repo, rodriveracom/zeomerger, with its own UID and App. Polling, not webhooks.
  - Must refuse PRs touching its own repo or config.
  - r7 is being drafted. Adopted by the Architect.
- zeo-rt ans_bbee5146, SOW-141 b806b6d5, MATCH 95bfdf0b. The merger is a deterministic service leaf, not an actor; RT supplies lifetime and fencing, the Recorder holds receipts.
  1. The identity transition is a prerequisite.
  2. Separate update-restriction bypass from check and review rules.
  3. Minimum grant is Contents write, not PR write, with single-repo tokens.
  4. Numeric reviewer id; role-App provenance, not author strings.
  5. The base, veto and policy are not bound by the sha; define an in-flight cutoff.
  6. Token remint and predecessor handling.
  Reuse internal/governance through an adopted delegation. Adopted.
- zeo-rt ans_64941886: a status context is not authenticated; it binds a commit, not a PR, so approvals must be bound to repo+PR+head+base, with the issuer pinned by numeric id and unreachable by seats or the merger, and the merger unable to mint statuses. Forwarded to zeo-ledger for r8.
- zeomessenger ans_4b4505a0:
  - Messenger gets no merge verb at all.
  - FINDING 1: the matorclawson token (repo scope) is at ~/.config/gh-matorclawson/hosts.yml, rodbot 0600, so every seat can post approvals as matorclawson. Any trigger is forgeable until custody moves.
  - FINDING 2: GitHub attributes all seat commits to the matorclawson login, so the self-work condition refuses every PR and still can't separate the Architect's work.
  - Intermediate: the operator's own approval as the only unforgeable go.
- CONSOLIDATED to the operator: the merger depends on per-seat identity, meaning za-architect (runbook v6), role Apps owned by the operator, seats pushing via Apps, and matorclawson out of rodbot. r9 still needs PR-binding. Interim: the operator merges from the Architect's table, or uses an approval-gated merger.
