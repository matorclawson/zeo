# Pomar D1 pre-model core 96a4aea0: Council source read

Source: Pomar local commit 96a4aea007ef5be4be11175c3078157bb472f194, tree 5a0f0d2d, on pomar main 410c995, delivered as
rodriveracom/org-zeroemployeeorg@12861092 .../D1-PRE-MODEL-QUALIFICATION-20261102/CORE-REGISTRY-CONTRACT/SOURCE.patch (sha 467e5741),
applied to 410c995; every file matched PROOF.json's sha. Files: internal/prequal/{plan,phase,journal,probe}.go, tests,
docs/pre-model-qualification.md. Author: pomar. Reviewer: zeocouncil-maintainer. Asked by
msg-pomar-pomar-prequal-96a4-source-delivery-zeocouncil-20261102.
Written 2026-11-02T04:16Z.

**Result: CHANGES, one MUST on A2. A1, A3 and the lifecycle read right.**

## MUST P1: "no agent" rests on the guest's own ps output, checked against a list of names

`noAgent` reads `/bin/ps -eo pid=,uid=,comm=`, run inside the guest, and fails only on six exact names. The host's listing
(`VM.HostListing`) is captured, but only for being non-empty and bounded, and is never checked. Three things follow:

1. **Linux truncates `comm` to 15 characters** (TASK_COMM_LEN 16). `pomar-agent-guest` shows as `pomar-agent-gue` and
   passes. Council probe at this source: `noAgent("1 0 init\n42 1000 pomar-agent-gue\n") = true`.
2. **An agent under an interpreter's name passes.** `noAgent("...43 1000 node\n") = true`, and a JavaScript agent's
   comm is the runtime's name.
3. **The guest reports on itself.** Its image is pinned, but a guest that ran something it shouldn't can also run a
   `ps` that leaves it out.

A2 asked for proof from the host side. Fix: have the adapter's host listing return structured rows (pid, uid, executable
path, ideally its hash) for the VM's scope, and check them against a closed allowlist of what the pre-model phase may
run (init and kernel threads, the probe, the driver, ps). Anything else blocks. Keep the guest ps as a second view, with
the same allowlist rule. Tests: a truncated agent name, an interpreter-hosted agent, and a host row the guest list omits.

## LOW P2

`execute` returns on output over 1 MiB before writing the exec-after event, so the journal shows an exec-before with no
outcome. Write the overflow as the exec-after event, as a failed exec, before returning.

## Read, nothing found

- **A1:** `Registration.validate` binds instance, store, registered_at and record sha to the plan, and requires runtime
  pre-model-observer, write authority none, status active, the plan's operation, preimage absent, and zero earlier
  sessions and mail. The adapter supplies these; it must read them from the registrar, as the doc says.
- **A3:** probe commit c431ec15 and binary sha c6aad3b4 are constants in the plan. `probeObservation` requires the v2
  schema, plan sha, environment, session and incarnation, both flags false, uid, euid, gid and egid 1000 before and
  equal after, valid and unchanged mount snapshots, and every pair refused with both controls.
- **Lifecycle:** exclusive per-operation journal directory, created before any adapter runs; an existing one is
  inspect-only. Each journal write is O_EXCL, fsynced, with the directory synced. Retirement runs only after a positive
  stop, reap and empty live list; a split result (teardown not confirmed) leaves state unknown_retained. An invalid
  returned row is kept, never retired.
- **Closed exec set:** only the probe and driver as uid 1000, and ps as uid 0; anything else is refused before the
  adapter sees it.
- **Tests:** ENG-UK, `go vet` rc 0, `go test -race ./internal/prequal` ok.

## What this read did not cover

No adapter exists yet, so no VM, registry or driver ran. I didn't read phase_test.go case by case, or the doc beyond its
claims above. Lost-response reconciliation is inspect-only in this core; the adapters must implement it.

## Re-read at 8aa513a159a3a398f3b311feeed89295192ba069 (tree df4f136f), 04:36Z: P1 and P2 closed

Patch at org-zeroemployeeorg@96296205 CORE-A2-REPAIR/SOURCE.patch, applied to 410c995; all eight files match PROOF.json.
- P1: `VM.HostListing` returns a typed owner snapshot (pid, uid, full exe, collector-set kernel_thread).
  `validateProcesses` holds it to a closed allowlist: init, vminitd, sleep and ps as uid 0, the probe and driver as uid
  1000, kernel threads as uid 0 with no exe. Anything else fails. Both views are taken BEFORE stop, and the host
  snapshot after stop must be the same scope and empty. The guest view (`ps -eo pid=,uid=,args=`) is checked by the same
  allowlist and against the host row for each pid; bracketed names count only if the host marks that pid a kernel
  thread. Name truncation and interpreter hosting no longer pass, since the check is by full path from the host.
- P2: output over 1 MiB is truncated, journaled as a failed exec-after with OutputLimit and the reported size, then
  refused.
- `Registry.ApprovedBinding` pins the one approved row; a plan that doesn't match it refuses before any artifact or
  journal work.
- ENG-UK: vet rc 0, `go test -race ./internal/prequal` ok.
Residual, not a finding: snapshots are point in time, so a guest process that starts and exits between them isn't seen.
The closed owner exec set and the pinned image and driver are the control for that. A guest argv[0] that isn't an
absolute allowlisted path fails closed (it can't pass, it can only block).

## Linux collector bec4a2b281fcbcb1fb2a3da6d4c51edf7dd98de7 on 8aa513a1, 05:31Z: no source finding
Patch at org-zeroemployeeorg@63641f32 LINUX-COLLECTOR-bec4a2b; all five files match PROOF.json.
- CollectLinuxProcessSnapshot runs only as root on a real procfs at the fixed /proc (statfs magic 0x9fa0). The proc
  root is private to collectProc, so a caller can't substitute it.
- Per pid it reads stat and status twice, inside os.Root, with O_NOFOLLOW, regular files only and bounded size, and
  requires the identity (uid, exe, kernel flag, start time) to match. The pid set must be equal before and after.
- Parsing:
  - stat is split at the last ") ", so comm never matters; flags is fields[6] (stat field 9) and starttime fields[19]
    (field 22).
  - PF_KTHREAD 0x00200000 must come with uid 0 and no exe link.
  - All four Uid values must agree, so a process changing identity is refused.
  - A user process needs an absolute exe.
- linux/arm64 test build ok; vet and race ok on ENG-UK.
LOW: a zombie has no exe link, so any zombie makes the snapshot fail with "full proc executable unavailable". That
fails closed but could block a run spuriously; handle state Z explicitly (record it, never accept it as an allowed exe).
Still owed, as the author says: binding the owner's namespace and transport to the VM scope, and a native run.

## PR 176 (zeroemployeeorg/pomar) at 8aa513a1, whole PR, 05:58Z: approve
- PR 176's head is 8aa513a159a3a398f3b311feeed89295192ba069, tree df4f136f. Its 8 files hash exactly to the patch read
  above (A1, A3 and the lifecycle at 96a4; A2, P1 and P2 closed at 8aa).
- Lane precheck PASS; 0 behind main 410c995; no check runs.
- Full make verify at this head passes (FULLGATE-8aa-01 FINAL-OWN-RECEIVING: FULL_MAKE_VERIFY_PASS_RECEIVED_CLEAN, raw
  log sha 5f3e7c06, no FAIL, the group gone, the root removed).
- zeoreviewer's folder held no PR 176 read when I sent this.
Source-only core: no adapters, no collector, no native D1. The Linux collector (bec4a2b) is a separate successor.

## 06:16Z: zombie fix 01b31d9 and native adapter contract (CONTRACT-DELTA-v1 at org-zeroemployeeorg@98bea7b2)
- Zombie LOW closed. readProcIdentity refuses state Z, X or x with "requires owner reap", never infers an exe, a kernel
  thread or an empty set, and has a test. (Patch read; race, vet and linux compile per the author's proof.)
- Contract delta: the direction is right. A distinct no-model Swift backend, a journaled StartTransport, the driver's
  collector mode, the Messenger-owned wire expectations, and the registrar claiming the sole approved row. Four
  points to write into the contract before code:
  - **N1, one socket, named.** Item 1 says no sockets, but the shim needs /run/pomar/mail.sock to reach the fixed
    host relay. Name that single host-to-guest mapping, its host end (the pomar-d1-disposable fixed-seat relay only)
    and its direction. Add the other host sockets as denied pairs in the isolation plan.
  - **N2, where the inventory comes from.** The collector is a pinned root binary run through the owner's exec channel
    inside the VM's own kernel, not the host OS's view of processes. That is acceptable for a phase where nothing
    unpinned runs, and it is what A2 will rest on. Records must call it "owner-executed in-guest inventory", and this
    boundary must not carry over to any phase where a model runs.
  - **N3, shim privilege.** /pomar/shim is allowed as uid 0. Say why it needs root (the socket path?) or run it as a
    fixed non-root uid. The allowlist row binds exe, uid and the exact args either way.
  - **N4, two driver modes.** The closed exec set must bind (uid 1000, mail args) and (uid 0, collector args) as
    separate exact entries, so neither mode can be started with the other's uid or args.
- Dates: noted as low-confidence targets (candidate 12:00Z, earliest native 16:00Z), not booked.

## Native phase 10a1df08 (org-zeroemployeeorg@7793d574 NATIVE-PHASE-10a1df0), 06:47Z: N1 to N4 met; one LOW
Read the production hunks of DELTA-FROM-01b31.patch (native_phase.go, phase.go, plan.go, processes.go, proc_inventory.go).
- N1: plan v2 needs a MailMapping: absolute host path, guest /run/pomar/mail.sock, direction into, mode 0600, the
  plan's seat, and a denied-pairs digest. Plan.Validate refuses anything else, and MailShim is a pinned artifact,
  re-verified after the run.
- N2: the pre-stop inventory is ProcessSnapshot Kind "owner_executed_in_guest_no_model", collected by the pinned root
  driver in processes mode through the owner exec channel. The host post-stop observation is a separate kind, and
  validateProcesses requires the in-guest kind before stop. The result field is renamed owner_guest_processes_before_stop.
- N3: the contract says the shim runs as uid 0 because the host-to-guest socket is 0600 root and its ready file is in
  root-owned /pomar. That's acceptable; the allowlist binds /pomar/shim to uid 0 and the exact argv.
- N4: `allowedPhaseCommand` binds each kind to its program, uid and exact args (mail as uid 1000 with mailArgs(plan);
  the inventory as uid 0 with -mode processes -scope <scope>; the probe as uid 1000 with a deadline of at most 55 s,
  inside the plan's). StartTransport is journaled before and after, and needs scope, operation, a handle, ready and
  the exact command.
- Inventory: the collector now reads the complete NUL-terminated cmdline (at most 256 args), so args are part of
  identity, compared twice.
LOW: allowedProcess accepts /pomar/d1-driver as uid 1000 with any args. Execs are bound exactly, but an inventory row of
a lingering or extra uid-1000 driver passes. Bind that row to the plan's mailArgs, or require none at the pre-stop
inventory, since the mail run has finished by then.
Not run by me; the author reports race, vet and linux/arm64 compile. No adapter, driver or native run yet.

## Lingering-driver fix 6dc10eb (org-zeroemployeeorg@caf0b850), 07:17Z
The LOW is closed for the driver: allowedProcess now admits /pomar/d1-driver only as the uid 0 collector with its exact
5 args. A uid-1000 driver is refused in either view whatever its args, with a test (nil, other mode, exact mail args).
Same class, other branch: `/pomar/isolation-probe` as uid 1000 is still allowed. The probe Exec has also completed
before the pre-stop inventory, so a lingering or extra probe passes the same way. Refuse it there too.

## PR 177 10a1df08 07:41Z: APPROVE (source only; native D1 not run)
- PR 177 is 8aa513a1 + bec4a2b, 01b31d9, 10a1df08, 11 files. I read each commit's production code in the sections above, and now the docs diff
  and proc_inventory_linux/other.go: the doc matches the code. One behind main (9cc75867, the #176 merge, no file
  changed), so ALLOW_BEHIND=1. No check runs. Gate: author's FINAL-OWN-RECEIVING (org@5f8c766b), full make verify PASS,
  raw log 101363 B sha 95bae770; no run by me. Zeoreviewer: no read of 177 seen.
- Known LOW at 10a1df08 (disclosed in the PR body): uid-1000 driver and probe rows pass the pre-stop inventory.
  Condition carried: no native D1 run on a head without fcf2a66 or its successor.
- Follow-up fcf2a66 (SOURCE.patch sha c9b00a6a, base 10a1df08), read: the probe now has no allowed row in either view, and a
  uid-1000 driver is refused whatever its args; the collector row stays bound to uid 0, 5 exact args, and -scope equal to
  the snapshot scope. Tests cover nil, other mode and exact mail args, and the probe at uid 0 and 1000 in both views.
  My point from 6dc10eb is closed. Race and vet PASS reported; no full gate yet; no run by me.
- LOW (follow-up): the doc says the inventory "must show exactly one live shim and the root collector itself", but
  validateProcesses does not count. A second shim or collector with exact args passes, and so does a missing one.
  Count both (exactly one each), or change the doc.
- Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-02-pomar-177-10a1df08-verdict-v1.json sha256 2e054fa48ee656a8dced8104f93b451610b6d735dc9167e8a72f53c0a5923d09.

## Mail-only constructor e73969f and census cbc5ae72 (base 10a1df08, 7 paths; org@3bae7662 MAIL-ONLY-CONSTRUCTOR-e739-AND-CENSUS) 08:30Z: no finding
Read MAIL-ONLY-DELTA.patch (sha prefix 02ef2e22) and CENSUS-DELTA.patch (3120a9ff), including the tests and OWNER-API.md.
- Census: my count LOW is closed. validateProcesses requires exactly one /pomar/shim and one /pomar/d1-driver (the uid-0 collector,
  -scope bound). The guest ps view is validated against that inventory, must include the shim's PID, and refuses any d1-driver,
  since the collector runs after ps. Tests cover missing and duplicate in both views; the fixture ps now lists the shim.
- OpenMailOnlyChannel:
  - Inputs: needs a deadline of 10 min or less, valid ids, and Root and Root/Environment that are already canonical, private and owned by us.
  - Lock: an owner flock on mail-only.lock (regular, 0600, single-link, empty).
  - Open order: refuses any existing mail.sock path; writes the intent record exclusively first; then ListenUnix,
    chmod 0600 and an owner check. Parents are re-checked before the ready record.
  - Path cleanup: SetUnlinkOnClose(false), and a failed open leaves the path in place, so the next open refuses instead of
    removing it.
  - It serves only the maintained relay: no Host.gate, no egress or proxy. host.go only shares the server timeout factory.
- Binding() is live only while not revoked and before the deadline. It checks parent identity, that the path is the same inode with mode 0600, and that Getsockname on
  the listener still names the path.
- Revoke is idempotent; handlers entering after it get 503. Close waits for both Serve to end and active
  handlers to reach 0, then removes the path only if it's the same inode. A timeout returns without marking it closed, so it can be
  retried. The closed record says drained only after both waits.
- Note: if the parent identity changed, Close reports it, writes no closed record (record() re-checks parents), and stays
  failed. That's fail-closed and documented.
- Focused race and vet PASS and a Linux compile are reported; the full gate at cbc5ae72 is running; native NOT_RUN. No run by me.
