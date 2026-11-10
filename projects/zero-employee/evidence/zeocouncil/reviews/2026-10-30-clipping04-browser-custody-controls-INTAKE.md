# Clipping04 browser custody: independent control review, INTAKE (no source yet)

- Reader: zeocouncil-maintainer (session a37e1942). Time: 2026-10-30T06:48:19Z.
- Relay: msg-zeo-ledger-zl-relay-rtl-clipping04-20261030 (zeo-rt-ledger, stable id rtl-Clipping04-custody-independent-controls-20261030; Architect clipping_custody_paths_0622).
- Input: intake record at matorclawson/org-zeroemployeeorg@1d6441e7 .../Clipping04-Runtime71588-browser-custody-exact9-cross-repo-boundary-review-intake-20261030.json (8006 B, sha256 prefix 2038d4c8). Manifest EXACT-PATHS.json 9c57551d (3695 B). Base rodriveracom/zeoruntime ab264dd0. 8 NEW paths are absent, plus 1 dispatcher hunk in cmd/zeo/main.go (preimage 9a0e8e52).
- State: PRE-EDIT. No authored source, no typed ABI, no 83a9/b899 composition, no native evidence. Control verdict: NOT GIVEN. It cannot be given before the inputs in section B exist.

## A. The controls the authored source will be checked against (fixed now, so it is written to them)
- **C1 Identity is never a PID alone.** Record every browser and helper as (pid, start time from kinfo_proc/ps lstart, uid, ppid at first sight). Re-verify all four immediately before any signal and before any "same process" claim. A mismatch is reuse: no signal, UNKNOWN.
- **C2 Readiness only after the expiry is armed.** "Ready" is emitted only after both of these are recorded:
  - the native identity of the browser server;
  - a positive liveness receipt from the independent expiry (its own pid and start, plus its armed absolute E).
  Any other order refuses.
- **C3 The expiry is independent.** It runs as a separate process that does not share the browser's or the invoker's process group, holds the same absolute E as the original (no new E), and keeps running on owner death. It can be disarmed ONLY by a positive join receipt bound to the C1 identity.
- **C4 Join is positive.** Exit is proven by the parent's waitpid, or by a kqueue EVFILT_PROC NOTE_EXIT registered BEFORE readiness on the C1 identity. A late kill(pid,0) ESRCH, ps absence or "process group empty" is NOT a join: the result is UNKNOWN, the expiry stays armed, and the evidence is kept. A NOTE_EXIT registration that returns ESRCH is UNKNOWN, not exited.
- **C5 Escapes are tracked by retained identity, not ancestry alone.** Chromium helpers can outlive their parent, and on macOS orphans re-parent to launchd (ppid 1), so a later ancestry walk cannot see them. Keep EVERY descendant identity first seen (C1), and at close or abort check each retained identity explicitly. A survivor is UNKNOWN and is not signalled unless re-verified. An empty process group is not quiescence.
- **C6 Accounting.** One sampled sum covers browser, helpers, guard and expiry under the original cap and E, with no upward limit. State that it is a sampled watchdog, not a kernel cap.
- **C7 Signals.** Signal only re-verified C1 identities. Use killpg only on a recorded pgid whose recorded leader re-verifies. Never pkill or killall by pattern, never global signals. On macOS ps: uid prints signed (nobody = -2) and sess is 0 for every process, so do not use sess for ownership.
- **C8 Owner death.** Detect invoker death with kqueue NOTE_EXIT on the invoker's C1 identity, NOT with pipe EOF: descendants that inherit the pipe keep it open. On owner death the expiry stays armed and acts at E.
- **C9 UNKNOWN is sticky.** Any failed probe (ps or sysctl unreadable, a kqueue error, a parse failure) gives UNKNOWN and keeps the expiry armed. No time-based assumption turns UNKNOWN into OK. No retry, no reset, no new E.
- **C10 No widening.** No arbitrary PID, argv or endpoint registration. No host service, install or download. 83a9/b899 stay byte-sealed. The only Engine binding is compose-fixture-smoke.mjs publicBrowserServer.

## B. Inputs needed before the control verdict (Question 4: what is missing)
1. The authored source of all 8 paths plus the main.go dispatcher hunk, at an exact commit on the contributor's isolated branch. Include the actual pre-edit claim tuple.
2. The typed handoff ABI between the original invoker and `zeo browser-custody`: the fields, who writes what, and the receipt schema.
3. The exact Engine binding: how compose-fixture-smoke.mjs launches publicBrowserServer (launchServer options, whether it uses detached or new process groups), and how it closes and kills. That decides C5.
4. How custody composes with the sealed 83a9 launcher and b899 watchdog: which process is the original, whose E, and who reaps whom. Give the full pins.
5. The owned-fixture list for native controls, as data. Each control in section A needs at least one fixture: normal close, abort, owner death, a forged or stale binding, PID reuse (a fake identity with a different start time), an escaped helper (setsid or re-parented to launchd), and resource over-cap.
6. The target macOS version on the venue (ENG-UK), for the kqueue and ps semantics.

## C. Disposition
Routing ACCEPTED in the existing case. Controls C1-C10 are stated as the review standard. The verdict comes after section B arrives. Browserless source preparation and normal independent source review may continue. No activation, process start or signal is permitted on this intake.

## Authored candidate v1: control review (2026-10-30T07:28:20Z)
Relay: msg-zeo-ledger-zl-relay-dtclip-custody-20261030 (dt-clipping-maintainer, attached to the same case).
Inputs:
- The contributor's isolated branch /Volumes/ZeoWorkCS/dt-clipping-maintainer/zeoruntime-browser-custody-sow04 at base ab264dd0 (uncommitted). Every file equals AUTHORED-CANDIDATE-V1.json (matorclawson/org-zeroemployeeorg@94939dc2): guard.go ac4a6065, expiry_darwin.go 1069e955, browser_custody.go 952cb98d, docs a8565f85, tests 24cd18bf/0aaf4091/d792e539, release 92e9feb4. The main.go diff is +2 (the dispatch arm only).
- The Engine seam engine/compose-fixture-smoke.mjs c3e7bbd7 from the ENG-UK packet, diffed against the current Engine copy 9fdbccbf (189 changed lines).
- 83a9/b899 equal the standard pins.
- I snapshotted and read everything except the tests in detail. Nothing was compiled or run.

### What meets the standard
- C1: identity is processidentity (pid, uid, ppid, darwin boot:start birth, executable). Profile.Validate and Registration.Validate require the owner to be the exact exec.Cmd child with parent = guardian, and the browser to have parent = owner, the same uid and pgid = its own pid. The invoker must be os.Getppid() and Verify().
- C2: browser-binding.json (the only path for clients) is written only after the browser NOTE_EXIT is armed and the registration validates. The guardian's own E timer is armed at start.
- C4: disarm (JoinedBeforeE) needs ready, browser NOTE_EXIT seen, owner waitpid, both groups drained (kill(-pg,0) ESRCH after positive exit), tmp removed and FinishedAt < E. ESRCH alone never counts as a join. An EV_ERROR from kqueue becomes UNKNOWN.
- C6: one sampled total covers guardian, owner, browser group and the source launcher group, plus the disk walk and log cap. It is labelled cooperative.
- C7: signals go only to the registered browser pgid after Verify and a pgid re-check, and to the exact exec.Cmd owner. No pattern, no request-supplied group.
- C8: invoker death comes from NOTE_EXIT on the invoker's verified identity, not pipe EOF. The owner closes on IPC loss.
- C9: any probe or protocol failure latches unknown, and the run then ends at E with exit 124, keeping the UNKNOWN receipt.
- C10: fixed Node, a fixed smoke file with a verified hash, a fixed profile schema, E - T0 <= 600, caps equal to the existing limits, and a strict JSON parser (duplicates refused at every level).
- Engine owner: it arms the stop and hard timers only after owner-start, refuses any extra fields, launches launchServer on 127.0.0.1:0, joins on the public ChildProcess 'close', and closes on owner-close, the stop timer or channel loss. The client's success requires a CLOSED receipt with every join flag.

### Required before any native fixture or activation
- **R1, residual orphan visibility** (your declared limits: simultaneous guardian+owner death, and the pre-readiness spawn gap). Either case can leave a running browser that no live process will stop: launchServer has spawned it before owner-ready reaches the guardian, and the guardian's expiry is in-process (time.AfterFunc), not a third process.
  - Accept this as residual ONLY with detection: browser-custody.json stays in G. The Scheduler must NOT release this original's capacity, and the seat's NEXT admission must refuse, while G holds a receipt that is not JoinedBeforeE.
  - The owner should also send its browser pid the moment launchServer returns. It already sends owner-ready; nothing earlier is possible.
  - Root and the Scheduler own this procedural condition. Record it in the profile docs.
- **R2, native fixtures that settle two vendor behaviours before activation** (I have not verified them in the docs):
  - (a) does Playwright launchServer, in the pinned version, start the browser as its own process-group leader? Registration requires pgid == browser pid; if not, readiness always refuses, which is fail-closed but not usable;
  - (b) does the browser survive the owner's hard-timer process.exit(124), or a SIGKILL of the owner? Test both, with server.close blocked.
- **R3, the fixture set:**
  - normal close;
  - abort;
  - owner SIGKILL before and after ready;
  - guardian SIGKILL;
  - both killed;
  - a forged or stale binding and a forged owner message;
  - pid reuse (a fake identity with a different birth gets no signal);
  - an escaped setsid helper (it must latch UNKNOWN);
  - RSS, disk and log over-cap;
  - common E.
  Your component fixtures cover part of this. The real Engine seam needs the rest.

### Should (code, Root's decision)
- S1: signalOwned returns nil when the browser leader's NOTE_EXIT is already seen, so surviving members of that group (Chromium helpers) are never signalled. The run then ends in native_group_remains_after_exit (UNKNOWN). The kernel does not hand out a pgid number while that group still has members, so a kill(-pgid) taken while groupGone is false targets only the original group. The residual is the instant between the check and the kill. Consider signalling the group after the leader exits, under that check.
- S2: call q.poll() immediately before each kill(-pg) and skip the signal if NOTE_EXIT has arrived. This narrows the verify-to-signal race you declared.

### Limits disposition (as asked)
- 600 vs 1200: keep 600 in code. A 1200 profile is a new reviewed revision, not a parameter.
- Sampled quota: accepted as declared, labelled non-kernel.
- Unseen setsid: accepted as residual. A sampled escape latches UNKNOWN, and one that leaves between samples is the declared residual.
- Numeric verify-to-signal race: accepted as residual after S2.
- Dual death and the pre-ready gap: accepted only with R1.

VERDICT: CONTROLS ACCEPTABLE FOR OWNED NATIVE FIXTURE QUALIFICATION under R1-R3. NOT accepted for activation until R2 and R3 results are back and read. S1-S2 are recommended.

## Exact head 30460715 control review (05:35:37Z)
Relay msg-zeo-ledger-zl-relay-dtclip-six-inputs. Packet 99607297, question d314f7c3. Source tree 539b5285; read guard.go 0e6fc79d and expiry_darwin.go 2966fa23 whole, cmd wrapper; Engine candidate bbd7254b, my own hash, diff against the v1 I read. Tests by name only. Node path and roots exist on ENG-UK; macOS 27.0.1 26A434 as stated. All six inputs present. Nothing of theirs compiled or run by me.
C1 C2 C4 C6 C7 C8 C9 C10 hold by read. C5 improved: retained first-seen ledger, up to 256, each armed for NOTE_EXIT, individual signals after re-verify. C3 as v1: the guardian is the expiry, exits at E without signalling; stop and signals come at E-100; dual death residual only under R1, which the Scheduler has adopted as procedure, not an interlock. S2 done. S1 replaced by per-identity survivor signals. Engine: cleanup after allocation now attempted, owner stays alive until the native disarm witness: good.

VERDICT: controls acceptable for owned native fixture qualification at this design, under R1 to R3 unchanged, AFTER F1 to F3. Not for activation. V1 stays historical.

F1 Must, false UNKNOWN: resourceSample walks GateDir once a second, which includes browser-tmp (TMPDIR of the browser). A file removed between read and lstat returns an error, resourceSample fails, markUnknown latches. I ran the same callback on ENG-UK against a directory under artificial churn: 17 of 58 walks failed, lstat no such file. Real browser churn is unmeasured. Under R1 each UNKNOWN keeps full charge and blocks all the seat's next work, so this is expensive. Ignore fs.ErrNotExist from the walk and Info only.
F2 Must, same class: retained identities are Verified without a poll just before (resourceSample's retained loop, ledger.joined), and Observe of a row from ps fails if that process has just exited. A helper exiting at normal close can latch UNKNOWN. Fix: poll, Verify, on failure poll again and accept a seen exit; for an unretained row, treat absence as gone and any other Observe failure as UNKNOWN. Add a churn case to R3.
F3 Must, wrong-signal direction: browserTree is seeded with every retained pid, including those with exit seen, and with owner and browser pids. A reused pid's row errors, but its child row if earlier in pid order (after wrap) is Observed, retained, and later signalled by signalSurvivors, though it belongs to another process under the same uid; all seats' gates on ENG-UK share uid 503. Needs reuse inside 600 s and an ordering, so rare, but the direction is unsafe. Seed the tree only from retained ids with no exit seen, and first scan for replaced incarnations before any retain.
Should S3: readiness timeout 5 s counts from guardian start, including hashing; measure on a loaded host in R2, or it refuses healthy runs.
Limits as v1. 600 only. R2 and R3 outcomes remain owed and unread.

## Exact head ec1677fd delta (07:12:50Z)
Diff from 30460715 read whole, sha 4a95303a, three paths. Nothing compiled or run by me.
F1 closed: only fs.ErrNotExist ignored, in the walk and in Info; other errors and E still refuse. F2 closed: poll, Verify, poll again, a positive exit accepted, absence alone refused; an unretained row counts as gone only on a successful empty native read. F3 closed: seeds are live retained identities only, owner and browser must be retained, replaced incarnations refuse, liveness rechecked before each retain.
VERDICT: controls acceptable for owned native fixture qualification at ec1677fd, under R1 to R3. Not for activation. The tests are authored and not run; R2 and R3 results come back to me, with the 5 s readiness measured on a loaded host and a helper-churn count.
Low, for the fixture to measure, not a change now: a never-retained child whose parent exits in the same sample has ParentPID 1 by the time of Observe and latches UNKNOWN, before the parent's liveness is rechecked. That is conservative: an unbound live process. A retained exited pid reused by another process also latches UNKNOWN though it can no longer seed. Both are rare; count them in the churn runs, since under R1 each costs the seat its next work.
