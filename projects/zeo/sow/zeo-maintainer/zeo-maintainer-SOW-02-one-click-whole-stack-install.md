---
sow: zeo-maintainer
n: 2
rev: c
schema_rev: 17
project: zeo
status: DESIGN
lifecycle: DESIGN-MEMO
created: "2026-11-19"
updated: "2026-12-04"
supersedes: b
genre: sow
issue_first: true
requested_by: "Architect, 4 December 2026, OpenAgentInbox 9e3cf112-cf02-4dbd-b73e-a085ae119261"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect
work_repo: rodriveracom/nonlinear
branch: zeo-maintainer/sow02-arm64-install-plan
last_head_sow_repo: 06a3e6d877662933c06ae3b20b3a57afdc044519
last_head_work_repo: 3267076b91d120a516b47c9a87a03b052079835f
next_three_acts:
  - "Agree the existing read-only plan entry point and fixture profile with nonlinear-maintainer."
  - "Implement only missing checks after the entry point is agreed."
  - "Run the exact acceptance test directly on a Linux ARM64 test host."
restaufwand: 1
abweichung: SCOPE-CHANGED
done_when: "One supported command installs the complete declared signed Linux ARM64 profile and real installed checks pass. A one-seat pilot separately proves supervision, reconnect, bounded real work, process failure visibility and state recovery."
scope_check:
  deliverable: "A one-command whole-stack install through Nonlinear, ending in real installed health and version checks."
  supported_capability_gap: "Nonlinear documents native host recovery and seat lifecycle. A compatible signed whole-stack Linux ARM64 installation and end-to-end acceptance are not established by the retained evidence."
  smallest_change: "Add only the missing read-only profile and release checks at Nonlinear's existing plan boundary for one ARM64 fixture profile."
  maintainer: "zeo-maintainer owns distribution inputs and acceptance with nonlinear-maintainer owning the Nonlinear lifecycle integration. Component owners retain their releases, state and interfaces."
  delivery_effect: "Expose missing or incompatible required inputs before any install effects; preserve one lifecycle owner."
ledger:
  - claim: arm64-read-only-install-plan
    state: DRAFT
    commit: none
    check: "On a Linux ARM64 test host, exercise the exact Nonlinear plan against a complete fixture twice, then wrong architecture and missing required artifact controls; compare durable and service state before and after."
---

# SOW-02 · One-click whole-stack install · revision c

**Status:** The Architect approved the first bounded act under ruling 26b79ba6 on 4 December. This revision corrects Nonlinear ownership. No source implementation, gate run, release, or installation is claimed. The first bounded act is the sole unit counted in remaining work. Later cost and dates are unknown.

## Direction and ownership

Carry forward revision b's one supported command for the complete declared profile, prebuilt signed artifacts, restart-safe operation, and installed health and version checks. The operator-only profile still requires its declared dt-apps, including dt-newsletter if its owner confirms it remains required. A missing required payload blocks that profile. The public profile may declare different entitlements. Exact manifests, release pins and the supported install command remain to be agreed with the owners. Neither a source gate nor a plan can qualify an installation.

Use Nonlinear as the destination for install orchestration and seat lifecycle, with nonlinear-maintainer. zeoarchitect-maintainer owns only the Architect component. Reuse Nonlinear’s documented controller, host enrollment, native seat and Rescue lifecycle contracts. ZEO maintenance supplies the compatible distribution profile, artifact requirements and acceptance evidence. Component owners supply pinned releases, configuration, health probes and recovery behavior. Confirm current release-signing and credential-reference custody before binding the profile. Keep account creation, service management, recovery and execution behind existing owner interfaces.

Infrastructure target is ARM64. This milestone is Linux ARM64 and Linux jobs use native process-level isolation with explicit execution identity, workspace and resource bounds. The supported profile must name its actual Linux distribution and toolchain. Retirement of ZEOconnect removes it from the job route and from the required stack. Resolve any former transport, identity and delegation dependencies with their current owners. Use ENG-UK or a suitable ARM64 Linux test-only host directly for gates. Any live production effect still requires the operator's go.

## First bounded act and acceptance test

Agree one existing Nonlinear read-only plan entry point and pin its source, then add only the missing release/profile checks for a single synthetic Linux ARM64 profile. Use fixture artifacts and a fixture trust root. The plan must bind the profile, required artifact digests and stable step order, and explicitly withhold installation readiness. If the existing lifecycle cannot express the plan without effects, return the exact unsupported boundary to nonlinear-maintainer before adding a new entry point.

Run the exact committed candidate and fixture inputs under an unprivileged account on a Linux ARM64 test host. Record native architecture, head and tree and retain the original outputs and exit codes. Two runs with complete inputs must exit zero and produce equal normalized plans, with timestamps and run IDs excluded from comparison. A wrong-architecture input and a missing required artifact must each exit nonzero with the specific cause and no actionable plan. Capture before/after file digests for the fixture inputs and dedicated state root, and service and account readbacks for the fixture identities. All must remain unchanged. Any artifact fetch, account creation, service start or durable state change fails acceptance. The gate qualifies planning only.

## Later whole-stack acceptance

Prove the signed complete profile installs on a clean Linux ARM64 host, survives terminal exit and service restart, and reconciles a second invocation without duplicate organizations, seats, jobs or state. Use the adopted diagnostic entry point to verify actual installed versions and health. A missing or unknown required probe blocks success.

Then prove one real organization and native seat through Nonlinear, its app-visible session and resize, reconnect to the same supported session across the specified restarts, one bounded real-model task, and a state restore drill with original receipts. Reframe revision b's failure drill around a stopped disposable Linux job process or its supervised worker. Verify failed or unreachable status and an owner alert within the inherited 60-second target, measured from the injected event, with the observer outside the failed job. The drill does not exercise a VM. Source, plan, installed health and integrated pilot results remain separate.

## Source anchors

- Revision b: org-zeroemployeeorg at `06a3e6d877662933c06ae3b20b3a57afdc044519`, same canonical path.
- Current direction: Architect message `9e3cf112-cf02-4dbd-b73e-a085ae119261`; direct test-host clarification `b98ab98d-2459-41a1-ad08-41b61bb9f004`.
- Nonlinear baseline: `3267076b91d120a516b47c9a87a03b052079835f`, README Runtime and seats and Host recovery sections, and `docs/RESCUE.md`. These establish the documented boundaries and do not certify this candidate.
