---
sow: zeo-operator-dogfood
n: 1
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: '`cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify` →
  exit 0; From Zeo, the Operator completes one real zeroemployee.org work packet from
  orientation through assignment or resume, truthful live state, one genuine decision,
  authorized effect, and durable receipt without manually issuing tmux, relay, worktree,
  GitHub, or SOW-discovery commands.; The same app/runtime path completes a real profrod.ai
  work packet and shows organization isolation; no organization identity, repository
  path, seat binding, or effect destination is hard-coded to zeroemployee.org.; An
  existing tmux-backed attempt can be inspected and recovered contextually, while
  detaching or closing the Zeo surface does not terminate the work or lose its durable
  organizational state.; No raw provider reasoning, routine log stream, internal implementation
  vocabulary, unsupported action, stale authorization, or hidden external effect is
  presented as ordinary organizational state.; Initial dogfood evidence reports Zeo-versus-terminal
  coordination share, terminal escape rate, manual relay acts, interruptions by reason,
  median and p90 resolution time, avoided-question rate, and stale-surface count.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: intake:2026-09-06-make-zeo-the-first-consumer-operating-surface-for
---

# SOW-01: Make Zeo the first-consumer operating surface

_Promoted from intake `intake/2026-09-06-make-zeo-the-first-consumer-operating-surface-for.md` (grounded proposal)._

## Problem

The Operator currently spends the organization's highest-frequency coordination time in tmux, terminals, relay commands, GitHub, and manual cross-seat translation. Zeo therefore is not yet the product through which its own two organizations are operated, and the team cannot truthfully validate the zero-employee promise through continuous first-party use.

## Desired invariant

For both zeroemployee.org and profrod.ai, the Operator can open Zeo, understand what completed, what is underway, what genuinely needs judgment, and what is blocked; initiate or resume one bounded work packet; inspect its live execution only when needed; approve a named consequential effect; and retain the durable outcome and receipt without manually coordinating tmux, relay, worktrees, or GitHub. Runtime truth and authority remain canonical, tmux remains replaceable infrastructure, and no provider reasoning stream becomes product state.

## Approach

- Treat the existing meeting-to-department journey as an upstream source of confirmed WorkPackets and preserve its ordered implementation; do not replace it with a terminal project.
- Earn one Organization operating destination through the concrete Operator loop: concise outcome/underway/needs-me/blocked projection, work detail, ordinary-language instruction, governed action preview, and durable receipt.
- Expose runtime-owned ProjectOrganization, WorkPacket, DeliverySession, occupancy, message, decision, and receipt projections through the existing versioned local service boundary; add only the typed commands required by the first dogfood loop.
- Implement a narrow execution-session adapter whose first backend maps existing tmux sessions to runtime bindings for discovery, attach, detach, and truthful liveness; do not make tmux pane identity organizational identity.
- Provide an embedded or attached terminal only as contextual inspection, recovery, and explicit manual intervention. Any new rendering dependency requires a separate license, provenance, maintenance, App Sandbox, and App Store feasibility decision before installation.
- Forbid arbitrary model-generated shell injection from SurfaceSpec or SwiftUI. Consequential lifecycle actions such as restart, stop, re-seat, merge, publish, or send must be typed runtime actions with current authority, effect preview, stale-state refusal, and receipts.
- Dogfood one real zeroemployee.org work packet first, then repeat the same fixture with profrod.ai as the mandatory second-instance exposure before claiming multi-organization operation.
- Instrument Zeo-versus-terminal coordination share, terminal escape rate, manual relay acts, interruptions, resolution latency, avoided questions, stale surfaces, and open-only-to-find-nothing events from the first internal run.

## Files expected to change

- `contracts/`
- `internal/organization/`
- `internal/service/`
- `internal/lifecycle/`
- `cmd/zeo/`
- `app/`
- `tests/`

## Non-goals

- rebuilding tmux, inventing a proprietary terminal session format, or requiring migration of existing sessions
- a generic terminal or multiplexer destination
- an agent dashboard, internal reasoning stream, or routine activity feed
- arbitrary shell authority in SwiftUI or SurfaceSpec
- automatic merge, publish, send, delete, kill, restart, or re-seat effects
- empty Today, Attention, Work, History, or Organization destinations
- copying AGPL implementation from GhostHub or installing a new terminal dependency without the dependency checkpoint

## Grounded observations

- The adopted delivery-continuity direction already requires ZEO to present genuine Operator decisions without making the Operator the relay, scheduler, archaeologist, or worktree janitor. (`projects/zero-employee/sow/unit-2d/unit-2d-SOW-02-delivery-continuity-operator-control-plane.md:26-33`)
- The durable model already distinguishes organizational seats, work packets, delivery sessions, attempts, provider sessions, occupancy, messages, and Operator decision packets; tmux sessions are explicitly not organizational seats. (`projects/zero-employee/sow/unit-2d/unit-2d-SOW-02-delivery-continuity-operator-control-plane.md:70-145`)
- The existing command boundary is intended to manipulate durable organizational objects and refuse missing identity or authority, while the final Operator UI is intentionally left to a later owning unit. (`projects/zero-employee/sow/unit-2d/unit-2d-SOW-02-delivery-continuity-operator-control-plane.md:210-222`)
- The meeting-to-department dogfood already names manual Operator relay across terminals and actor sessions as the problem and zero terminal copy/paste as an acceptance condition. (`projects/zero-employee/sow/meeting-to-department-dogfood/meeting-to-department-dogfood-SOW-01-build-the-meeting-to-department.md:35-41`)
- The prior terminal-unplug recon already settled that the terminal remains a headless compatibility, recovery, and verification surface while ordinary operator work moves to runtime-owned projections in the app. (`projects/zero-employee/briefs/66-principal-zeo-app-terminal-unplug-and-governed-conversation-recon-2026-09-04.md:43-60`)
- The prior migration matrix identifies status briefing, presence, message delivery, cross-seat updates, decision handling, and artifact inspection as app outcomes, while branch, worktree, and CI mechanics remain technical drill-down. (`projects/zero-employee/briefs/66-principal-zeo-app-terminal-unplug-and-governed-conversation-recon-2026-09-04.md:367-386`)

## Interpretations

- The user's 24/7 first-consumer direction advances an already-defined Operator control plane; it does not justify a competing session model or a generic terminal product.
- A contextual pane can be useful as a compatibility and recovery surface, but organizational work and outcomes must remain the primary navigation and durable record.
- The meeting journey remains the first source of work, while the operating loop becomes the destination in which Zeo carries that work across seats and returns only for real judgment.

## Done when

- command: `cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify` expect exit 0
- inspection: From Zeo, the Operator completes one real zeroemployee.org work packet from orientation through assignment or resume, truthful live state, one genuine decision, authorized effect, and durable receipt without manually issuing tmux, relay, worktree, GitHub, or SOW-discovery commands.
- inspection: The same app/runtime path completes a real profrod.ai work packet and shows organization isolation; no organization identity, repository path, seat binding, or effect destination is hard-coded to zeroemployee.org.
- inspection: An existing tmux-backed attempt can be inspected and recovered contextually, while detaching or closing the Zeo surface does not terminate the work or lose its durable organizational state.
- inspection: No raw provider reasoning, routine log stream, internal implementation vocabulary, unsupported action, stale authorization, or hidden external effect is presented as ordinary organizational state.
- inspection: Initial dogfood evidence reports Zeo-versus-terminal coordination share, terminal escape rate, manual relay acts, interruptions by reason, median and p90 resolution time, avoided-question rate, and stale-surface count.
