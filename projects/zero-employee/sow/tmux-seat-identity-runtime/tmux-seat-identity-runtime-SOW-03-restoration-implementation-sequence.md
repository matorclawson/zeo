---
sow: tmux-seat-identity-runtime
n: 3
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: The full SOW-01 acceptance criteria pass with maintained runtime source,
  complete make verify, live canary, independent review evidence and controlled seat
  restoration receipts.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07 solo implementation and external review
---

# Restoration implementation sequence

Created 2026-09-07. Continues SOW-02; the full SOW-01 charter remains open.
The Operator authorizes Principal to implement, test and publish directly while
Master and Sparring are unavailable. No independent review is self-issued.

## Decision

Expose the recovered terminal inventory first, then implement configured child
identity and journaled launch/recovery. Terminal activation and managed actor
admission retain separate evidence. A pane label, account check or activation
receipt cannot register an authority-bearing ActorEndpoint. Preserve the active
Principal and unrelated project sessions through implementation and canary tests.
The existing lifecycle admission and process-incarnation fences are reused.

## Current evidence

Runtime base: 9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7. Org base:
c70808534828749b14ec9000212b935b4b20b523. Recovery is already merged; do not repeat it.
The installed production binary actor endpoint list returned an empty array on
2026-09-07. This does not establish that historical bindings/reservations are absent.
internal/lifecycle/controller.go rejects unmanaged endpoint registration.
internal/terminal supplies observation/planning and no CLI at this base.

The first implementation now adds CLI inspect/plan/status and behavioral tests:
explicit selected socket, no non-terminal journal writes, changed-pane refusal,
invalid-input refusal before query, and dirty-build refusal. Focused Go tests passed.
It remains uncommitted pending the full runtime gate and is not a restoration claim.

## Review and remaining work

Self-contained external review packet:
https://github.com/rodriveracom/org-zeroemployeeorg/issues/602
The runtime repository has issues disabled; the packet is in org by necessity.
The maintained design is docs/terminal-restoration-design-20260907.md in the runtime
Principal worktree. Continue with host credential profiles, child environment,
activation receipts, durable provisioning, fault tests, lifecycle integration,
real canary, source-to-install provenance and controlled cutover. Do not claim
Master/Sparring restored or retire the bridge before the relevant evidence passes.
