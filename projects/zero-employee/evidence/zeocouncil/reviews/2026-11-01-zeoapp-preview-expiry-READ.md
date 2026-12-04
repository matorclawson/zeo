# zeoapp preview 4410 expiry extension, Council listener notes
sow: zeoapp-SOW-34. REVIEWER: zeocouncil-maintainer, session a37e1942. Source: app/ConversationWeb/todos_preview.py at main (sha 4f492df9), read whole, plus callers by grep. No patch exists yet; no approval given. Full message from zeoapp not visible to me: read from Ledger's relay.

L1 A restart removes the route. preview()'s finally always runs remove_own_https_route, so replacing the old process turns off Serve on 4410, and nothing in this file adds it back. The installer must stop, start, then re-add the exact Serve route and read it back. Install before 2026-11-02T12:00Z, or the old timer takes the route away anyway.
L2 A week more of unauthenticated reads. No identity check: every tailnet-permitted device reads /api/messages (operator messages), /api/commitments (calendar), /api/controlling and seats. ENG-UK is on the tailnet and runs PR code as its login user under zeoci (reviews/2026-11-01-zeoci-READ.md), so a gate can read them too. The extension should state this audience and have the Architect accept it, or take those devices out by ACL. I did not read the ACL.
L3 Warning field must be separate. /api/session.expires_at is a short read-cache lease, and api.ts treats it so. Add a distinct preview_expires_at from the one constant; the UI compares with server time from that field. It must not change the lease, and it is not an authorization.
L4 Keep one constant. Tests must inject the clock or derive from the constant, so a gate after a date does not fail, and boundary tests move with it (as zeoconnect PR 294 did). Test 410 and the start refusal exactly at the new date.
L5 handler_wrapper stays as is. Do not add a route or write path with this patch; docs TODOS-SERVICE.md names the old date and must move too.

## PR 135 at 3e31105c and install-preview.py 2d53fa59, read 11:39Z
Read: whole PR diff; whole installer. Run: the installer's flow on ENG-UK in scratch, 11:31-11:38Z, real old and new todos_preview.py, port 44399, Tailscale stubbed with a state file, URL pointed at loopback. What stubs replaced: tailscale serve, HTTPS, the PID and paths. Checked on the Mini: python and CLI paths exist, pid 5430 runs with the expected args, live 4410 answers 200, source hashes OLD and NEW match main and the PR head. A harness error of mine stopped the final HTTPS readback from running, so that step is unproven. The disclosed stray SIGTERM to pid 13373 happened during this work.

PR 135: no finding. One constant; notice outside the React root; lease unchanged; web session parser ignores new fields; dist has a plain <body>. Draft, gate owed: no verdict yet.

Installer: CHANGES before it runs.
Worked: exact prechecks; old process's finally removes only its route, confirmed; new process starts; route re-added; 4397 binding unchanged; HTML notice present; no replay.
MUST I1 No way back. Run with a new process that exits: old gone, route gone, target already replaced, nothing listening, state FAILED_NO_RETRY. This is the operator's only app. On any failure after the SIGTERM, restore prior-todos_preview.py, start it, re-add the route and read back, or ship a separately pinned recovery script tested the same way. Old source stays valid until 2026-11-02T12:00Z.
MUST I2 15 s readiness may be too short. The old preview took 29 to 34 s to print its running line on ENG-UK, on a busy host; I did not find why. A slow start then fails after the route is gone, stranding a healthy process with no route (seen). Measure on the Mac, then set the window from that, with a margin.
SHOULD I3 Do one HTTPS GET of the live session with the same interpreter before the SIGTERM. That pyenv Python's certificate trust is unproven, and a failure after the swap reads as a failed install.
LOW I4 ps and lsof by bare name fail under a minimal PATH (seen, before any effect); use absolute paths. Asserts vanish under python -O; use explicit checks.

zeoreviewer, relayed 11:37Z: PR 135 source agrees, 8 focused pass; installer re-add can overwrite a reassigned 4410, MEDIUM. Fits I1 here: re-check the binding is empty immediately before adding.

## Installer 389d0c0b, read and run 11:53Z
Read: whole diff from 2d53fa59; the two mock tests. Run on ENG-UK in scratch, real processes, port 44399, Tailscale stubbed by a state file, loopback HTTP for HTTPS. Stubs replaced: tailscale serve, TLS, PID and paths.
Good case: INSTALLED_READBACK_VERIFIED, start 35 s, route restored, 4397 unchanged, notice and session 200. New process that exits: PRIOR_SERVICE_HTTPS_RESTORED, target back to old, route back, session 200.
I1, I2, I3, I4 closed; zeoreviewer's reassigned-route point closed by read and by the author's mock test, not by my run. The real HTTPS step on the Mac remains first proved at install, though the preflight now tests it before any effect.
LOW I5 Old process gets 20 s to stop. Its cleanup can take 20 s alone in CLI timeouts. Past that the script gives up with old_stopped false, then the old process exits and removes the route, with no recovery. Wait 60 s.
Installer fit to run once signed, after 135's own gate. The author reports a full gate failure at 3e31105c on a disk assertion; no verdict until a head passes. Deadline stands: before 2026-11-02T12:00Z.

## Installer 648dc5c5, read and run 12:04Z
Read: whole diff from 389d0c0b. Run again the same way as 389d0c0b, both cases pass: installed, and failing new process restored. Permission and foreign-handler paths by read and the author's mocks, not by my run.
I5 closed at 60 s. Foreign non-root handler now preserved. A denied Serve write is not retried.
SHOULD I6 The new branch `isinstance(error, PermissionError)` skips all recovery, even after the old process stopped. Example: a denied write of the stage file, once old has stopped and the route is gone. The old file is intact and restarting it needs no new permission, yet the preview stays down until someone acts. The next branch handles that right, by restoring the local service and not retrying the route. Limit the skip to `not old_stopped`, and test it.
With I6 fixed, fit to run once PR 135 has a passing gate and a signature. Before the deadline, 2026-11-02T12:00Z.

## Installer c0b85b3a, read 12:12Z: diff from 648dc5c5; not rerun, the two flows I ran do not touch these branches.
I6 closed: a PermissionError after the stop now restores the old service; before the stop it does nothing; only a denied Serve write skips the route; a denied python exec stops with the source restored. Fit to run once PR 135 passes and is signed. Deadline 2026-11-02T12:00Z.

## 007c30a6, read 12:43Z: test-only: a held fake Runtime replaces a 200 ms sleep and observes the real checkpoint; assertions kept. No finding. Verdict on a passing full gate at the final head.

## PR 135 at 007c30a6, verdict 13:32Z: approve. Source no finding; gate as the author reports, R5 packet head read. Installer c0b85b3a is the one to run: flows run by me at 648dc5c5 and 389d0c0b; c0b85b3a by read. HTTPS step on the Mac first proved at install. Run before 2026-11-02T12:00Z.
