---
sow: pomar
project: pomar
n: 60
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 59
requested_by: "Architect operator directive msg-architect-20261012T121924Z-fd0307: agentic experience standard v1, audit due 16:00 UTC"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-agentic-audit-20261012/source
branch: records/continuation-runner-lifecycle-20261007
last_host: ENG-UK-0006
last_head_sow_repo: ce060473a1fbbb07111fa741de4133db14c4f266
last_head_work_repo: 8077806dbd2d53f2ffc31bed5eae3589334a5f55
restaufwand: 7
abweichung: DISCOVERED-WORK
next_three_acts:
  - "Complete only the existing operator signing and CC controlled-install handoff when actual signed bytes arrive; original npm cause and artifact still held"
  - "Publish this ten-rule audit for Council and Ledger with the exact observed source; coordinate one active source PR and seat/wait ownership with CC"
  - "Close high-value no-prompt, JSON/catalogue and bounded-wait gaps one per PR; ship reviewed AGENTS/guides and qualify the cold-agent end-to-end loop"
ledger:
  - claim: operator-health-cli-source
    state: SHIPPED
    commit: 8077806dbd2d53f2ffc31bed5eae3589334a5f55
    check: "124 then125 merged at their approved heads; inspected combined main, source only, no production update inferred"
  - claim: agentic-experience-ten-rule-audit
    state: HELD
    check: "Ten rules audited from exact standard/source plus offline compiled CLI observations; compliance gaps remain"
  - claim: fresh-profrod-artifact-and-production-rollout
    state: HELD
    check: "Installed manager remains0d88; operator-only Part2 signing precedes CC install; original cb25 npm cause unknown/no artifact"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** HELD

# Agentic experience: the ten-rule audit

Audit against rodriveracom/org-zeroemployeeorg@36cd21b9ebaf781f4956b05c5bc2bcb7360210d2, projects/zero-employee/design/STANDARD-agentic-experience-v1-2026-10-12.md. Pomar source is exact golden main 8077806dbd2d53f2ffc31bed5eae3589334a5f55 after approved source PR124 at546eb7624fdfb1174382abe20a6b8bd10a60b96d merged12:09:40UTC, then125 atbb84becf7befe3389f7b757962feec165eb624b3 merged12:10:39UTC. Those individual source qualifications are retained. This audit does not assert a fresh combined native gate, a binary release, installation or signed execution.

A fresh independent source checkout was read with its root AGENTS.md and CONTRIBUTING.md. A two-worker, readonly-module Go build stamped the exact audit source; offline help --json, doctor --json without a manager, health --json without a manager and version were recorded. No new backend request, CI attempt, provider login, process signal, host-service change or source-original mutation was needed. The catalogue has12 command entries and schema pomar.help/v1; health and result verify are absent. Version reports the exact audit source. The audit is observational, not an implementation verdict or fake guest qualification.

| Rule | Verdict | One-line evidence and remaining gap |
| --- | --- | --- |
| 1. No prompts by default | PARTLY | cmd/pomar/main.go:173 enables interactive seats from terminal detection; seats.go:94 reads stdin for an automatic menu, without explicit --interactive. Routine job commands otherwise require no prompt. |
| 2. Complete versioned JSON reports | PARTLY | health.go supplies pomar.health/v1 and helpCatalogue supplies pomar.help/v1, but doctor emits an unversioned array at experience.go:279, seats.go:78 prints a table even without a TTY, and several commands have no --json/schema mode. |
| 3. Stable distinct exit codes | PARTLY | agentx.go:17 defines75/124/125/143 and preserves job exits; main.go:835 maps many distinct transport/authorization/not-found/refusal failures to1, without per-command typed outcomes. |
| 4. Complete machine catalogue | PARTLY | Offline pomar help --json returns12 entries; agentx.go:116 omits health, result verify, owner/distribution commands and structured flag/output-schema metadata. |
| 5. Wait instead of agent polling | PARTLY | main.go:678 supports run -wait and agentx.go:32 inspects the original ID, but Client.Do at manager/server.go:299/313 has no HTTP timeout/context, so a blocked request can exceed waitFor's deadline. |
| 6. Doctor prerequisites and next steps | PARTLY | experience.go:246-274 checks client/sibling existence and socket connection, with skipped/next fields; it does not establish usable class authorization, installed daemon identity, image/executor readiness or successful execution. Missing capability coverage must remain explicit. |
| 7. Actionable errors | PARTLY | agentx.go:28 gives the manager-selection remedy and notEnded explains waiting; main.go:835 and server.go:331 still propagate many errors without a named next action/owner or structured reason. |
| 8. Idempotent and resumable operations | PARTLY | serviceupgrade/transaction.go:69 saves intent before effects and fails with an archive/journal; admission uncertainty lacks a CLI continuation protocol, and AGENTS.md's reuse-ID guidance must distinguish a new job from inspecting an uncertain original. Never silently resubmit with a new ID. |
| 9. Root AGENTS.md | MEETS (source) | AGENTS.md is present, describes the five-command job loop, trust/permission boundaries and make verify; distribution/bundle.go:22 does not yet ship it or the new health/progress guides, so released cold-agent usability remains separately held. |
| 10. One committed gate/hook | MEETS (source) | Makefile:50 includes go test -race; .githooks/pre-push calls make verify and CONTRIBUTING.md requires explicit make hooks per clone. The hook is not automatically active merely because its file exists. |

Two source rules meet and eight partly meet; none is claimed fully missing because supporting interfaces exist. A rule's source verdict does not establish installed compliance. The advertised AGENTS/catalogue statement that every relevant command emits JSON is broader than actual seats behavior; record this discrepancy rather than soften the criterion.

## Ordered implementation and ownership

PR124 is the first agentic-experience increment and is already merged. PR125 health is separately approved/merged. Do not open competing source PRs. POMAR-CC owns the seat/menu and wait/session experience; it has been asked to coordinate explicit --interactive/noninteractive JSON and a real shared deadline for stalled reads. This seat owns the complete machine catalogue, health report contract/lows, user-bundle AGENTS/current guides and release/distribution integration. One small PR per gap follows the standard, with Council review and exact qualified heads; inherited owner/security controls remain unchanged. The catalogue's missing health/result verification should be resolved before a cold agent is told it can discover the full main-job loop from that catalogue alone. A caller timeout does not stop a backend job or authorize a duplicate.

Council source125 lows remain assigned: change the oversized-response case to valid JSON padded beyond1MiB, and use health-owned schema types or pin the complete nested key sets. Its infos about missing key-read coverage, raw device names, unescaped strings and untested guards are retained for the health contract increment. Health's legacy capacity coverage string is absent while admission is explicitlyUNKNOWN; improve human presentation in the same follow-up without rewriting old qualification evidence. Private record spacing and stale Architect_first_review metadata lows are corrected in new communications; frozen records remain unchanged.

POMAR-CC proposes one per-user sessiond on the host and the same pomar-terminal/v2 protocol in future guest seats. It fits one Pomar product and avoids a second release. This seat's scoping reply accepts the shape only: native host execution is not guest isolation; a shared OS UID is not a distinct organisational seat principal; private sockets, write-time grant fencing, ambiguous-operation lookup, explicit restart limitations and metadata-only audit must be retained. The Codex TUI as a second app-server client remains NOT_QUALIFIED. CC owns termstate/framing/CLI/guest implementation and Architect/RT own principal binding and actual provisioning. No old tmux is stopped, new service installed or runtime actor admitted by this audit.

## Deployment dependency and acceptance

The installed Go hash was rechecked as0d88e3a8c446d8d98d425f2b6eb5c9a6508510b639a35b2366f55780326729e7. Architect's reported disposition is operator-only signing of the exact frozen6e13 artifact in Part2 guide v1 at4d5be531 step3, using the internal Runtime certificate leaf093E02C5, followed by CC controlled installation. The input hashf1b9 is unsigned preparation, never the post-sign pin. No other seat may perform that signing. CC confirms no direct approved owner-data route; only the reviewed caller-authorized progress reader after rollout is intended. ProfRod's earlier blocker question is explicitly superseded by its13:09 disposition message; another generic status reply adds nothing. Return actual signed bytes/readbacks when they exist, compare original cb25/117 registry evidence, qualify the measured repair and only then admit one justified fresh artifact build. Website discovery and rollback repair do not supply an artifact or fix npm.

The done criterion stays HELD: an agent with no prior context completes the main Pomar job using only shipped AGENTS.md, help --json and commands on an already provisioned approved binding. Acceptance includes discovery, admitted-original wait, artifact/signature verification against independent pins, timeout/denial/no-duplicate controls and explicit ownership of setup failures. It must be measured in the qualified execution environment; a mock response or source compilation is not real end-to-end evidence. The product release API still has zero releases at this observation. No speculative signer, service account, grant or new council gate is substituted for the already named attended step.
