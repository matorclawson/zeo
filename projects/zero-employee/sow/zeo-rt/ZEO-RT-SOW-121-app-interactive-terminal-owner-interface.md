---
sow: zeo-rt
rev: a
n: 121
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-120-hard-mail-identity-and-custody-binding.md
requested_by: "App msg-zeoapp-zeoapp-terminal-supported-actor-attach-20261010-v1 asks for the supported catalog/attach/input contract or the specific missing owner interface, plus any concrete shared-host conflict."
status: FINDING
lifecycle: DECISION-RECORD
issue_first: false
done_when: "Existing observation and geometry routes are pinned, the missing actor input interface is identified without inventing grants, and a fresh window-free host observation is returned."
restaufwand: "RT owns the authority-bearing actor attachment interface with Pomar's owned transport; App proceeds on its independent ordinary-shell PTY. No actor input grant or live attachment is issued by this review."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: 346daa6b15a15adfb228927a1c37656463e05a9b
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: Runtime's inspected console routes expose observation and separately leased geometry but no generic authenticated actor attach input route
    state: FINDING
    commit: zero-employee@0532f4ec80dca6857e62a8f799aeb06722f00f65
    check: "Read service/console_view.go, console_geometry.go, terminal.go, seat_socket.go; consoleview/view.go/publication.go and consolegeometry/geometry.go; search production and fixture attach-session/send-keys/console.input routes. Actual attach/input calls found in dedicated live fixtures and historical bridge, not a supported generic attach API. Source-only bounded absence."
  - claim: Fresh ENG-UK host readback observes a live shared verify lock and acceptable measured load and disk availability
    state: FINDING
    commit: org-zeroemployeeorg@346daa6b15a15adfb228927a1c37656463e05a9b
    check: "SSH metadata only as zeobuild UID504, ENG-UK-0006. 2026-10-10T03:31:59.466Z verified helper9c21b2f3/node27db838b status, filtered to held=true ownerAlive=true pid10121 job verify load7.09/5.82/4.63 cores16. Data volume62%,343GiB available at03:31. No job launched, lock acquired/released or process signalled."
---

# ZEO-RT-SOW-121: App interactive terminal owner interface

App is implementing an ordinary local-shell PTY and asks for the supported actor attach/input route, or the exact missing interface. The answer is **a missing Runtime-owned authenticated actor attachment and input-ownership interface**, with the owning provider/Pomar transport behind it. There is no qualified generic actor-input RPC in the inspected Runtime source at0532f4ec80dca6857e62a8f799aeb06722f00f65. This is a bounded source finding, not an assertion about every provider's external attach capability or an installed host route.

## What already exists

`console.catalog` returns admitted read-only rows plus repair markers and the kernel observer identity; `console.list` preserves the older rows shape; `console.snapshot` returns a bounded captured screen/geometry/time for an exact admitted ID. Pin internal/service/console_view.go, internal/consoleview/view.go and publication.go at the stated commit. A console Admission contains ID, organisation/project, display seat, evidence and entitlement, exact tmux/socket/pane, retained server/process births and expiry. The row's Access is READ_ONLY_SNAPSHOT. Its seat label is explicitly not actor authority; this catalog is not an all-actor session discovery/admission route. Withdrawal/expiry removes the observation entitlement without stopping the actor.

`console.geometry.catalog/claim/resize/release` and explicit geometry grant/revoke are separate. Pin internal/service/console_geometry.go and internal/consolegeometry/geometry.go. The grant binds the exact admission/session/window and exclusive geometry authority. Claim holds one kernel-observed process with a15-second lease, geometry generation and monotonic sequence; resize checks expiry, birth, grant and ownership and confirms source dimensions. This is a resize lease, not an actor generation or input capability. It must not be reused as permission to type. The separate shared-UID seat.sock serves only console.catalog and explicitly refuses terminal contents/actions.

`terminal.launch/challenge/activate/status/cancel-pending/stop/recover` are console creation and lifecycle controls, not attach/input. Activation pins spec/workspace/profile/release and child/server identity; it does not authorise a UI to inject into an arbitrary retained session. Dedicated live fixtures demonstrate tmux control attachment and canary input to their own disposable test pane. Those test calls are not a production attach contract or a grant to App. Historical unattendedbridge raw input must not be restored as the missing interface.

## Smallest owner interface to supply

RT owns the actor-session projection and current-authority/custody checks; Pomar or the owning provider supplies only its supported transport. App owns the ordinary PTY, renderer and interaction client. The next agreed contract must expose opaque owner-derived session handles rather than private socket/pane paths. Catalog distinguishes observable, attachable, input-capable and unsupported/headless sessions and includes canonical host, endpoint/provider session, current generation/incarnation and supported capabilities. It cannot silently turn managed stdio protocol bytes into terminal input.

Attach must authenticate the actual Operator/client identity and an existing scoped capability, resolve the exact current actor/session, and bind a separate revocable expiring attachment/input owner. Observer attachment does not confer input. Concurrent input owners refuse rather than stealing ownership. Every write rechecks the caller, capability and exact generation/incarnation under the owner's fence; successor/replacement, expiry, revoke or an unobservable target blocks input. UI resize uses an explicitly compatible geometry capability, not an incidental side effect of attachment.

Detach releases only this attachment/input ownership and stream resources. It does not send EOF to provider stdin, end a lifecycle session, stop a process, reseat an actor or change its generation. Transport interruption reports its known versus uncertain submission state; it never replays an original unknown actor/provider operation or buffered input into a successor. A reconnect must reconcile retained session identity and input ownership explicitly. The UI must not bypass the owner with a private socket relay, tmux send-keys or arbitrary stdin injection.

This outlines the missing owner contract and acceptance constraints; it issues no capability and names no invented session, UID, grant or socket. RT will coordinate the exact typed interface and provider capability with App/Pomar rather than ask App to create a lifecycle service. The ordinary local-shell PTY is independent and need not wait for the complete Runtime transaction migration. It should be labelled as an ordinary shell until an actual actor attach contract is adopted and qualified.

## Fresh shared-host observation

At2026-10-10T03:31:59.466Z, metadata-only SSH confirms ENG-UK-0006/zeobuild UID504 and the pinned shared host-lock helper9c21b2f3e3afbe9fa91d7e5aa6ef293a6e6eb644611ee0dee551c9ca06f7559b with node27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1. The supported status command reports a live holder PID10121, job verify. Its seat is not established by that output and RT does not guess it. This is the concrete conflict with starting App's window-free gate immediately; queue through the shared mechanism and re-admit after release. RT has no current heavy job holding that lock and changed no holder.

Five-minute load5.82 across16cores is about0.364/core, below the earlier0.67/core admission threshold; Data volume at03:31 is62% full with343GiB available. These are dated observations, not a reserved slot or permission to bypass fresh admission. No current disk/load conflict was observed beyond the occupied lock. No window, test, candidate, service or VM was launched, and no process was stopped. Return this exact pin and owner-interface gap to App through zmsg. All findings and decisions are filed in the SOW chain: yes.
