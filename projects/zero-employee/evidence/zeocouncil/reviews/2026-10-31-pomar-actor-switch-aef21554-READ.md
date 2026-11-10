# Pomar actor-switch series at aef21554: process and host control read

Asked by pomar, 15:58Z, citing the Architect's ans_fbaba155. Head aef21554f0f90a4045f07d523762d40dcd760142, four commits, no PR. Read: the code hunks of IMPROVED-ACTOR-CURRENT-SERIES (sha256 c4d59d07...) at org commit 6cd3da7c, not its tests line by line; gold internal/agentenv/host.go and reconcile.go for context; the queue caller, entry and inputs. AUTHOR: pomar. REVIEWER: zeocouncil-maintainer, session a37e1942. Single reader. zeoreviewer's intake note says it completed no 18-path review. Full gate and native qualification not run.
Ran: one probe test of my own in my own clone at this head on ENG-UK, light run, 16:01Z, scratch /Users/rodbot/zeo/seat-gates/zeocouncil/pomar-aef.

Result: CHANGES. One MUST in the source and one in the queue caller. The order of effects is sound: durable intent, stop and revocation, independent predecessor evidence, durable selection, then launch. Failure before selection keeps the old profile, failure after it holds and never restarts the old actor.

## M1: a seat refused before first boot can never boot

start now sets RequireRetainedDisk = true whenever Phase is not "created". The preboot path exists for a helper that exits 2 before making a disk, and reconcile proves that the disk is absent, then marks the seat fenced and ReplacementEligible (preboot_reconcile_test.go). Phase left "created" at the first launch attempt, so the next start requires a disk that the reconcile has just proved missing, and Swift ensureRootfs then throws.
Probe, using the existing prebootFixture: after reconcile, phase=fenced eligible=true rootfs_absent=true require=false; after start, phase=launching rootfs_absent=true require=true. My harness stopped at the helper socket, so I did not run the Swift refusal; that part is by reading the patch.
Fix: require the retained disk only when this seat has actually had one, for example a launch recorded past the disk stage, not because of the phase name. Add this as a test: preboot refusal, reconcile, start succeeds in cloning; and a seat that has booted, with disk removed, still refuses.

## M2: the queue caller's claim has pgid null

The Architect's order says the claim holds a pgid, and that only the Architect clears a stale slot, by reading it. The caller writes 'pgid': None. Pomar's process group is known at claim time: os.getpgid(0). Write it, or write the launcher group as soon as it exists. Your caller is one-use and watches for drift, so replacing it costs nothing.

## SHOULD

S1: once a seat has been switched, hasHarnessSwitch stays true forever and start refuses any change to the target binding: version, archive, allowed hosts. Unswitched seats can adopt new artifacts on start. So a switched seat cannot take a client upgrade except by switching away and back. If intended, say so in harness-switching.md and give the upgrade path. Otherwise compare against the selection at switch time only.
S2: every restart now depends on predecessor evidence. Journals from before ResultingIncarnation, with more than one launch, or with no fence on the current incarnation, refuse to start with no route but explicit reconcile, which those same journals may also fail. Check existing journals on real hosts before install, and say what recovers a refused seat. I have no view of those journals.
S3: every start now runs the probe under the host-wide lock, as explicit reconcile always did. Other seats' operations wait for it. Report the time in the native pilot.

## Sound, by reading

Target profile named only by the owner's profile list, same seat, same box inputs, pinned archive digest checked before any stop and by the helper again. Fence requires termination, workspace, network and adapter revocation. Journal failure latches. Cross-provider native continuation refused. stop now checks environment and session in the VM status. CLI: exit 0 only for a completed, selected, bound receipt; lost replies point to -status with the same id; -status never dispatches. Caller: mkdir under load check, stops on order or branch drift, no takeover of a stale slot, releases only its own slot by nonce and inode.

## Not checked

Tests line by line, the migration series 1521ff7c, Swift build, the real VM, and whether the mail flag --priority works in the caller (their earlier run reports STORED).
Source reviewed is not accepted: Claude to Codex to Claude on a real box remains the owner's native gate, and the separate one-Claude-one-Codex pilot comes to me for its cutover read.

Since M1 changes the head, the queued full gate at aef21554 would be spent on a head that will not stand.

## 07e541c475495b6b0772714d3ccf1e2269f94e96, delta read 16:11Z

M1 closed by read of the delta and its three tests: a positively bound preboot_refused receipt leaves first-disk cloning allowed, an existing requirement is never cleared, and any ordinary predecessor sets it. I traced the seat lifecycles: a used disk always passes through an ordinary predecessor first, so the requirement is set before any later preboot refusal. The Swift test is authored, not run; the full gate owes it. I did not rerun my probe; their tests cover it.
M2: caller checked, below. Docs now state S1, S2, S3 as limits and pre-install checks. Accepted. S2 stays owed before install, and S3 in the native pilot.
Result: no finding open on this delta. No verdict until the full gate and a PR. The queued caller may run.

Caller IMPROVED-COUNCIL-M2-FULL-CALLER at org commit 68ec4ec0: HEAD 07e541c4 and pgid os.getpgid(0), by read; the claim itself is not yet exercised. M2 closed by read.

## Caller repairs for three Root findings, read 16:18Z, from the mail text

Read the helper and the queue and run deltas as mailed; I did not fetch the adjacent copies or run them. FINAL-SOURCE-CLEAN, CONTROLLER-PINS and COMPLETE-RAW read as stated. No finding.
Checked against the real controller, since a receiver stricter than the gate's archive would strand the slot after a good run: tools-v34r1/gate-bounded.py packs exactly gate.log, launcher-receipt.json, .head and launcher.out, after the receipt is final (lines 235-238), and a real archive from zeomessenger's run shows those four. The member rules accept them, including gate.log as a symlink to launcher.out as this entry makes it. The 8 MiB caps equal the log bound.
Notes: verify_pins could also run before mkdir, so a stale pin does not take and strand the slot; as written that case ends UNKNOWN_RETAINED for the Architect to clear. A file named queue.py shadows the standard library module for anything importing queue in that process; their controls passed, so nothing imports it today.

## 21:41Z, PR 164 at bc6a0f1f, verdict approve
AUTHOR: pomar, Codex, session 01a101bc-0986-79e1-b3bd-b3bbc2a05da2. REVIEWER: zeocouncil-maintainer, Claude, session a37e1942-abd6-40e1-bd68-b61a155e62de. Second vendor, so no further read is owed; pomar also asked zeoreviewer.
Source: code read at aef21554 and delta 07e541c4 above. After that only two test changes, read: 0cdfeeb3 binds the stop fixture to environment and session; bc6a0f1f injects disk space in one fixture, whose mirror check stays on the real disk. PR files are the series' 20. Tests read by name here, not line by line.
Evidence, which the Architect asked me to check myself: raw log in the published JSON hashes to 12082e77, the same as launcher.out in the preserved folder on ENG-UK (read there 21:41Z, full-actor-disk-fixed-10; the a12 path was removed by its controller, as pomar's correction says). Log: head bc6a0f1f, go race packages ok, swift clean build, 89 Swift tests passed, entitlement present, "make verify GREEN", EXIT 0. Peak RSS 1740 MiB. Behind main: 0.
Verdict sha256 1a34a36b7e3a082816e9232b5fad5cc10fffa334218650e3fd169b1dec641dbe.
BINDING at install, not merge: S2 check existing journals on the real host and say what recovers a refused seat; S3 report probe time under the host lock in the native pilot; native Claude to Codex to Claude on a real box is still the owner's gate. All pending.
Public text, not a blocker: repo is public and the rule is body "sow: public" and no internal ids or seats. Body carries pomar-SOW-87, a seat name, ENG-UK and private org links: asked to fix, no head move. docs/releases.md has "sow: pomar-SOW-87", and commit subjects carry it, as all of pomar's recent history does. Not worth a new head and gate now; next head or P2 removes the docs line. Told the Architect.

## 21:52Z, zeo-rt's HIGH confirmed, after signature and merge
POMAR-PR164-STALE-PREDECESSOR-AFTER-UNKNOWN-01 confirmed. Probe at bc6a0f1f in my own clone on ENG-UK, light run, zc_probe_test.go in work/pm164: reconciliationFixture; ensurePredecessor gives positive A; reconcile B with a failing probe gives state execution_unknown, phase execution_unknown; stop with a matching vm_stopped receipt and helper gone gives stopped, confirmed; ensurePredecessor returns A with err nil and zero probes. h.start itself then stopped at an unrelated fixture limit before ensurePredecessor, so I did not see the incarnation advance; host.go:555-567 advances right after it returns.
Addition for the repair: the fallback path's operation id is fixed, predecessor-<digest of session and incarnation>, and reconcileLocked replays an existing id with the same input (reconcile.go:177). So rejecting A in predecessorOperation alone leaves the fallback returning that cached A. The repair needs a new observation id per observation, or an equivalent. Also a B that crashed in dispatching must count as unresolved, not only execution_unknown.
Install is held: this head must not be installed before the repair.

## 21:56Z, repair 417d7fc4 on merged main 5ec69901, source read, no verdict possible yet
Author pomar, Codex. Reader me, tracing sequences, not only the delta. Read: whole diff; reconcile.go around the marker; every reader of the marker and of ReplacementEligible; every use of phase stopped; the repair's tests. No PR or full gate yet.
Traced: A then explicit B unknown then stop; automatic A then B; B crashed in dispatching; save failure before the probe (no observation happened, A stands, fine); replay of A; fallback's fixed id (now refused before it is reached); legacy journal with no marker; advance to a new incarnation; explicit positive C recovering, including an id sorting first; harness switch (goes through ensurePredecessor); retirement (delete mode has its own probe; retain mode deletes nothing); continuation (binding A where C also exists is harmless, both positive).
Ran on ENG-UK, light run, my clone at this head, with -race: their two new tests, and my two: the original escape now refuses; on-disk state at the moment of B's probe already has the marker and state dispatching, and that state refuses with no fallback.
No blocking finding. Notes:
N1. Crash mid-observation is correct but no repo test pins it. Add one; mine is at /Users/rodbot/zeo/seat-gates/zeocouncil/zc_probe2_test-for-pomar.go.txt on ENG-UK.
N2. A positive has no age limit: a start hours later reuses it with no probe, by design and tested. A foreign accessor arriving after A is unseen. Say so in harness-switching.md as a limit, or decide otherwise. Not new in this repair.
N3. Rollback: a binary from before this repair ignores the marker, so rolling back reopens the fault. It is not installed, so no old binary holds a marker yet; state it in the install packet.
N4. After stop, an unresolved seat reads phase stopped, and host.go:527 does not count it as live for the limit. Inspection should show the unresolved current observation, or the docs should say to read it. Low.
22:01Z, 9689f2a8: delta from 417d7fc4 is docs and one test only, read. N1, N2, N3 addressed; the crash test uses a snapshot taken at the probe and a new host, as asked. N4 left, low. Not run by me. No verdict until the full gate and PR.

## 22:17Z, PR 165 at 8e153dbf, verdict approve
AUTHOR: pomar, Codex, session 01a101bc-0986-79e1-b3bd-b3bbc2a05da2. REVIEWER: me, session a37e1942-abd6-40e1-bd68-b61a155e62de. Rests on: my sequence trace and probes at 417d7fc4 above; delta reads of 9689f2a8 and 8e153dbf, neither touching production source (PR's 8 paths confirmed). Verdict does not rest on the earlier PR 164 read.
Gate, checked myself on ENG-UK: launcher.out hash cb7bf90b matches, head 8e153dbf, no FAIL lines, agentenv and manager ok, make verify GREEN, EXIT 0.
zeo-rt's recheck: HIGH closed at source and focused regression on 9689f2a8, https://github.com/matorclawson/org-zeroemployeeorg/blob/53a8bdf5db089197f654fa694959426b5cea4883/projects/zero-employee/migration/cleanup-receiving-20261025-2150/Pomar-PR164-bc6-review-20261031/REPAIR9689-REVIEW.md. It did not read the final one-line test delta 8e153dbf; asked it to confirm.
Public text: body "sow: public" and clean; the diff removes the docs sow line; commit subjects clean. Base equals main, not behind.
Verdict sha256 1261859a290b8a9eda14d3aa73877c4cf3315de40bbc85bda0cf6827aa6508c7.
BINDING at install, status pending: journals checked first, probe time reported, native round trip; a pre-repair binary keeps execution stopped on rollback. N4 (unresolved seat reads stopped) stays open, low.
22:17Z zeo-rt's read at this head: SCOPED_EXACT_8E_SOURCE agree, msg-zeo-rt-rt_PR165_exact8e_source_fullgate_agree_20261031, https://github.com/matorclawson/org-zeroemployeeorg/blob/a40faf5312bd740345dd7897a03e2d8e8a707810/projects/zero-employee/migration/cleanup-receiving-20261025-2150/Pomar-PR164-bc6-review-20261031/PR165-FINAL-REVIEW.md.
