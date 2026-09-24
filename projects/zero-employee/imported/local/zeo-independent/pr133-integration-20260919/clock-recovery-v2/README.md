# Executor clock diagnosis and proposed bounded correction

Issue #717, resumed 2026-09-19. PR133 publication worktree is clean at
c76c985e483d308640ab33f8b1dc93968e2aded0. Failed gate and diagnostic receipts,
original dispatch claim and retired failed-head script remain unchanged.

The predecessor's trace ended without a completion record after 645.55 seconds.
It is not a completed 15-minute observation. Its 63 realtime regressions range
from 126.55 to 772.75 ms, with no observed monotonic regressions. Median spacing
is 10.192 monotonic seconds. The original sampler process is no longer present.

Fresh read-only export of lima-guestagent's journal identifies all 63 changes:
each recorded regression has a SyncTime adjustment within 2.882 ms, and its
measured clock step differs from logged drift by at most 0.040 ms. See
correlation.json and its raw-input hashes. Guest-agent adjustment entries also
exist throughout the original failed-gate interval. The earlier inspection of
timesyncd and kernel journals missed this service. Individual failed assertions
lack timestamps, so exact causation of those assertions remains unproven.

Installed Lima and guest-agent version: 2.2.0. The upstream tagged source sets
host sync cadence to ten seconds and calls settimeofday when guest/host drift
exceeds 100 ms. These files explain the observed service behavior:

- https://github.com/lima-vm/lima/blob/v2.2.0/pkg/hostagent/timesync.go
- https://github.com/lima-vm/lima/blob/v2.2.0/pkg/guestagent/api/server/server.go
- https://github.com/lima-vm/lima/blob/v2.2.0/pkg/guestagent/timesync/timesync_linux.go

The guest clocksource is arch_sys_counter (the only advertised source).
systemd-timesyncd is active; its current correction is +500 ppm. Why the guest
and host continually disagree, including transport-delay contribution, has not
been established. No clocksource, NTP or application change has been made.

## Concrete operator maintenance act, prepared but NOT executed

The latest issue ruling assigns clock configuration changes to the Operator
after shared-job coordination. Proposed correction: retain normal NTP, but deny
CAP_SYS_TIME to lima-guestagent through one service drop-in, then restart only
that agent. This prevents its settimeofday calls; those calls will log denied
adjustments. No VM/Docker/NTP restart, package install, candidate code change or
production-guard relaxation. Other guest-agent features and NTP stability still
need the post-change readback; this is a proposed remedy, not a qualified one.

operator-clock-maintenance.sh is the exact bounded invocation. Running it
declares the Operator's maintenance window; shared CI submissions must remain
paused during it. Its idle checks are observations, not a universal scheduling
fence. It pins the Colima binary, guest unit and guest-agent bytes, refuses any
preexisting service drop-in, running Docker container or observed compiler/worker
process, retains a dispatch claim, performs the change once and collects a
complete 900-second trace. The claim survives failure; never delete it to retry.
The script also reads current GitHub identity, main, PR133 and effective rules
through the working Operator terminal. It never reads or copies tokens.

Rollback, only after reconciling state and confirming an idle maintenance venue:
remove exactly /etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf
after verifying its two expected lines, systemctl daemon-reload, restart only
lima-guestagent and read back its status/capabilities. Do not automatically roll
back an uncertain restart or overwrite a changed drop-in. Rollback restores the
known backward-step behavior; CI remains held until separately resolved.

Next: review completed stability evidence, then prepare a NEW full-gate sequence
on the final candidate against freshly read main, followed by the already
authorized workspace-bound R8 policy, fast-forward publication, ready transition
and App check. A stable sampled interval alone is not a full-gate receipt.
Worker-v2 fourth-head ruling and standing-controller activation remain separate.
