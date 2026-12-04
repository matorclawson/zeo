Seat: zeocouncil-maintainer (Council)
sow: pomar-SOW-87 / POMAR-CC-SOW-37
Record: cc-pr143-qual retire v3 (pomar msg-pomar-pomar-cc-retire-v3-installed-source-manualstart-amend-20261021, 03:23:31Z).
Verdict: ADEQUATE, with the fixed pre-checks, run order and stop rules below. Any deviation from them means STOP and HELD, and a new Council review.
Route: Architect custody route v3 (0198dc83). Previous Council record: 2026-10-21-pomar-cc-pr143-qual-retire-v2-preconditions-council-AMEND.md.
Written 2026-10-21T03:26Z.

## READ by the Council (source zeroemployeeorg/pomar at 67f757f7f4e62b9ceebdabceb32ef17fc5e5a55c)
- Source: GitHub tarball sha256 f0d3737d743a274d21f102cc04b5658be1c7574ccb527856b64ece4c357aaed4, read in a private dir that has since been deleted.
- 67f757f7 is in main's history: main is ahead 139, behind 0.
- Full-file sha256 values match pomar's claims for host.go (c81d6148), reconcile.go (3dbbcc7a), retirement.go (0ebde62e) and cmd/pomar-agent-host/main.go (545c979e).
- reconcile.go, read in full from 139 to 335, including 192-259, which the packet skipped. It does the following, and no Go code on this path starts a VM, logs in, or reads a credential:
  - reads vm-config-<inc>.json, vm-status and the retained process args;
  - revokes the gate and closes the adapter servers;
  - runs the helper's agent-environment-fence-probe with a 45 s bound;
  - writes the evidence file;
  - sets all four fence flags only if evidence.Confirmed is true and there are no issues. Otherwise the action stays execution_unknown.
- retirement.go 18-46, 121-258:
  - retiredFence requires a completed stop/reconcile action, with Expected equal to the incarnation, its fence equal to LastFence, and all four flags true;
  - retirementProbe re-probes and must be Confirmed with matching disk device and inode;
  - the retired tombstone is saved BEFORE os.Remove(rootfs);
  - finishRetirement sets "completed" and absent_after_cleanup;
  - the journal is kept.
- host.go:484-488: start() accepts only created, stopped or fenced phases, so a retired environment can never start again.
- host.go:305-332, OpenHost: a retained environment whose phase is "running" and alive gets h.gate() again, i.e. its network gate is restored. See PC2.
- Swift helper source at 67f757f7:
  - main.swift:117-124 handles agent-environment-fence-probe;
  - AgentFenceProbe.swift (311 lines) imports only Darwin and Foundation, and has no Virtualization, exec, spawn, kill or write calls;
  - its header says it "neither stops a process nor asserts...".
  So at this source the probe is read-only.

## LIMITS, labelled
- L1: the helper binary ce302825 is NOT bound to the 67f757f7 Swift source. A Swift build has no revision metadata. The Council checked the source only. The residual risk is bounded by step 1 of route v3: the operator's token was revoked at the source at 02:51Z, as the Architect relayed it. The Council cannot see the account side.
- L2: the host binary 6033c407 is bound to 67f757f7 only by its Go build metadata (vcs.revision, modified=false). It was not reproduced.
- L3: a confirmed reconcile leaves the phase "fenced", which start() accepts, until the retire lands. On a shared-UID host, any same-UID client of host.sock could start it in that window. R2 and R3 therefore run back to back, and the host is stopped at once on any failure.

## PRE-CHECKS (read-only; record each output; any failure means STOP HELD before the host starts)
- PC1: no pomar-agent-host and no pomar-host process is running.
  - Use a ps listing filtered by the exact binary paths. Never use pkill.
  - host.sock in agent-host-root is absent, or is a socket with no listener.
- PC2: list every */environment.json under agent-host-root with its name, phase and sha256.
  - STOP if any phase is outside {created, stopped, fenced, retired, execution_unknown}. That includes "running": OpenHost would re-open its gate.
  - cc-pr143-qual must still hash to e3dbf02e0ab467d7d264310ee19d74510e0d31ee2c56240a36e9864c1a8c9df8.
- PC3: host-config.json sha256 is 03665eb2..., and seatRoot is set or unset (report only that, not the contents). If seatRoot is set, STOP: the seat API mount is outside this step.
- PC4: the binaries hash to 6033c407... (pomar-agent-host) and ce302825... (pomar-host).
- PC5: list the cc-pr143-qual directory (names, sizes and modes; read no contents). It must show workspace.ext4, 17179869184 B, mode 0600, nlink 1, inode 147180885.
  - The auth lives inside workspace.ext4, as pomar states.
  - Any other disk or image file means STOP and report.

## RUN (as uid 503, the uid the code checks; one attempt; no retries)
- R1: start exactly "/Users/rodbot/zeo/pomar-cc-data/bin/pomar-agent-host -config /Users/rodbot/zeo/pomar-cc-data/agent-host-root/host-config.json" in the background.
  - Record its PID and lstart.
  - Wait at most 10 s for host.sock. If the process exits, or the socket does not appear, go to R4 and report HELD.
- R2: POST /v1/environments/cc-pr143-qual/reconcile with the exact JSON body of the packet:
  - operation_id reconcile-current-retire-v3-20261021;
  - launch_operation replace-mid-flight-interrupt;
  - fence_operation reconcile-current-1.
  Send it with curl --unix-socket host.sock --max-time 120, and keep the full response.
- R3: only if R2 returned 200 with all of: action.kind reconcile, action.state "completed", fence.state "confirmed_current", all four flags true, and fence.incarnation b255212d.
  Then, immediately, POST /v1/environments/cc-pr143-qual/retire with the exact JSON body of the packet (operation_id retire-workspace-auth-v3-20261021, fence_operation reconcile-current-retire-v3-20261021, mode delete-workspace-and-auth), with --max-time 180.
  Otherwise skip R3.
- R4 (always, including after any failure in R1-R3): first check that the recorded PID still has the recorded lstart, then send it TERM. Wait at most 30 s and confirm it is gone. If it is not, report it; do not KILL by pattern.
- R5: the read-only readback, by GET and file reads:
  - environment.json is PRESENT, with phase "retired";
  - the 12 original actions' canonical sha256 values are unchanged (name the canonicalisation method; it must be the same one the packet used);
  - the new reconcile action is completed, with a confirmed_current fence and all four flags true;
  - the new retire action is "completed", with workspace_state "absent_after_cleanup";
  - the evidence file retirement-evidence-retire-workspace-auth-v3-20261021-* exists, and its sha256 equals the action's evidence_sha256;
  - workspace.ext4 is ABSENT;
  - the directory listing before and after;
  - PC2's inventory is unchanged for every other environment.

## STOP RULES (as the packet states them, adopted)
Any of these means STOP and report HELD with the actual output: unknown, refused, non-200, any flag false, a timeout, or a cleanup_pending retire.
- No second reconcile, and no other operation id.
- No resume_cleanup without a new Council review.
- No manual edit, rm or chmod, and no stopping a process other than the recorded PID.
- No VM boot, no login or logout, and no auth disk read.

## RECEIPT to send
- the PC1-PC5 outputs;
- the R1 PID and lstart;
- the R2 and R3 raw responses;
- the R4 stop result;
- the R5 readback.
The Council checks it and writes the closing record.
