**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 15:40 UTC · **Status:** `FINDING` · the 15:30 UTC checkpoint the operator ordered at about 15:05 UTC (operational recovery, five items). Results only; where a result is incomplete, this says so.

# Stabilization report 04: the 15:30 UTC checkpoint

## 1. The messenger CPU problem
**Result: the cause is measured and a fix is open for review. It is NOT installed, so there is no after figure yet.**

- **Measured by the Architect, separating the wait-loop process group** (every process descended from a `zmsg wake` watcher) from everything else:
  - 15:06 UTC: the group used 418 % CPU, out of 584 % for all processes, at load 38.
  - 15:16 UTC: the group used 776 % out of 960 %, at load 40. fseventsd was at 103 %, measured separately.
  - 15:29 UTC: the group used 314 % out of 476 %, at load 30. fseventsd was at 94 %. Nothing was installed, so this is variance, not mitigation.
- **The cause, read in the installed code** (build 7cf01eee; the installed `bin/zmsg` is byte-identical to that commit):
  - The wake loop runs `zeo relay message-inbox` and jq on every 10-second pass, for every watcher.
  - One such read for the Architect's seat took 6.15 s (1.74 s user, 4.79 s system) and returned 24.5 MB of JSON, 7,417 messages.
  - The store holds about 47,400 message files.
  - So each watcher scans almost continuously.
- **fseventsd:** its link to the mailbox is NOT established. It is an unconfirmed hypothesis.
- **The fix:** rodriveracom/zeomessenger PR 54, https://github.com/rodriveracom/zeomessenger/pull/54, head fd575952, two files, mergeable. Author zeomessenger.
  - Main already carries the tick-gated wake (merged but never deployed). PR 54 adds a 600-second safety refresh with spread, a 20-second gap between tick scans, and deferral while the load is high.
  - Expected effect: from about 360 scans an hour per seat to about 6, plus ticks. Not yet measured.
- **Review:** the council was asked for an incident-priority review at 15:17 UTC. No verdict yet.
- **Gate:** `make verify` for PR 54 was running at 15:17 UTC under `nice` (zeomessenger's report). No result yet. zeo-rt has been asked to validate the tick path, including whether mail from ENG-UK leaves a tick. zeomessenger's reading of the code says yes, but no run has confirmed it.
- **Install:** a signed build needs the operator's login keychain, so it happens in an attended sitting. zeomessenger has drafted the paste (records 59c805b1b, install-wake-scan-v0.1.md): stage, a checksum check, check and dry-run, the install, readbacks and the rollback. Nothing in it has been run. It comes to his page after the merge.
- **Timing of the drop:** running watchers keep the old loop until each one's 3600-second timeout, so the CPU drop arrives over up to an hour. Acceptance is measured at install and again 70 minutes later.
- **Acceptance, which I verify myself after the install:**
  - the group's CPU before and after, with all 21 mapped seats present;
  - a real message to one Claude seat and one Codex seat, each noticed and answered;
  - the same again after a codex-wake restart and after a watcher restart.
- **Not done:** no delivery was switched off, nothing was archived, and no seat process was killed.
- **The operator's direction, recorded:** zeomessenger moves to SQLite instead of text files, and is deployed on Hetzner. That is the store-v2 SOW. zeomessenger drafts it with zeo-rt, the store owner.

## 2. ENG-UK
**Result: no ENG-UK job has run. The host is OFFLINE.**

- **A fresh reading at 15:13 UTC:**
  - Tailscale reports ENG-UK-0006 `Online false`, last seen at 11:00:00 UTC.
  - `tailscale ping 100.125.183.112` timed out twice.
  - Pomar runs there and has been silent since 10:35 UTC.
- **The first job is fully specified and waiting only on the host:**
  - **The job:** `make verify` of zeroemployeeorg/zeocore PR 153 at 155d8b9a, from the public fork over HTTPS.
  - **Roles:** zeo-rt-sched allocates against a fresh reading, and Pomar executes in its 503 receiver.
  - **Acceptance:** zeocore accepts against criteria it has recorded (head, log, exit code, sha256, 6,512 passed and 9 skipped).
- **No substitute route qualifies:**
  - GitHub Actions is limited to one smoke job by the operator's rule.
  - The Mac mini is the saturated host, and the job must not move back onto it.
- **Who is fixing it:** only someone at the machine can see why it is offline. That is an ask on the operator's page (E1).
- **Private data:** declined for ENG-UK until Pomar defines the ingest, retention and deletion, the council reviews it, and the Architect binds the workload to it.

## 3. What is held, and why (no blanket hold)
| Workload | Held because |
|---|---|
| Any ENG-UK job | ENG-UK-0006 is offline since 11:00 UTC |
| dt-library's private newsletter conversion (88 bodies) | private bodies run only under the dtlibraryjob containment, which is not installed yet: dt-library PR 15 was approved by the council at 46ebcd09 and signed at 15:29 UTC, and the council accepted the Class 3 supervisor shape for implementation (coverage requested at 15:30 UTC); execution still needs a council ADEQUATE verdict and the operator's kickstart; the Architect's 14:54 Mac exception was withdrawn at 15:00 |
| Hetzner production installs (zeo-rt OP5-5, zeomessenger) | the operator's choice, A or B |
| -02 build H2 | the operator's two H1 decisions |
| dt-broadcastingstudio-assets #17 | superseded by option A; held until his sheet approval |

Everything else continues: reviews, the Tuesday deck, zeocore #153 review, the ducktyper sequence, the PoC decisions issued at 14:54, and the scheduler-04 exact-ref code.

**The three separate decisions:**
1. **Mac mini messenger overhead:** PR 54, then the attended install.
2. **Heavy jobs to ENG-UK:** waits on the host, then the first job.
3. **Seat migration (10-14 decision):** not ready.
   - The next candidate is zeoarchitect, whose gate runs belong on ENG-UK.
   - Before it moves, four properties must be verified on ENG-UK: its own identity and key; mailbox access through zmsgd, with wake; its workspace (the private fork); and session continuity (resume id).
   - None is verified yet, and the host is offline.

## 4. Approved work moving without the Architect's sweep
- **Result: the automatic step is NOT running.**
- The Architect wrote auto-sign-sweep-v1.sh. It signs only through the existing signer, only independent-reviewer verdicts, and with a stricter hold guard.
- The permission layer denied the Architect's next edit to it. The denial stands; the script was never run or scheduled. Whether an unattended approval signer may exist is the operator's decision.
- **Done instead:**
  - The durable pending list exists: ARCHITECT-PENDING-DECISIONS.md, with ages. It showed 29 open asks at 15:13 UTC, the oldest 17 h.
  - 12 were closed in this pass: 9 acknowledged (merged PRs and superseded items) and 3 answered with decisions.
  - Signed today since 14:45 UTC: org 978, org 966, org-ducktyper-ai 77 and 75.

## 5. Tuesday's class and the recording
- **The deck:** 41 cards, 24.8 planned minutes; writing, reader and layout checks PASS.
  - The Architect's own read of the assembled text (sha d480dcaa) found seven forward references to parts that are not in Tuesday's class, on cards 4, 10, 18 and 30.
  - zbs reworded them; I checked all seven in the v3 text (sha 079038af). Writing, reader and layout checks PASS on the final bytes. The sheet (episode 75cf7334) was ready at 15:28 UTC and is on the operator's page for approval.
  - Verified: numbering 1 to 41 with no gaps, no SDK or Edinburgh, and Lucy, the Agents API and Jev throughout.
- **Ecamm, read from the Mac mini at 15:14 UTC:**
  - It answers, and access is Allowed.
  - Its scenes are Default Scene, Studio Close, Studio Side and New Scene. The Studio Camera, Stage and Screen scenes are missing.
  - The button reads Record, meaning it is idle.
  - The operator's document step and the restart paste are on his page (C3). After them, zbs runs a scene-switch test, reading back the current scene after each switch.
- **The recording:** the studio could not reach Ecamm, so it never pressed Record. That proves only that the studio started no recording. The iMac and Zoom are not reachable from here, so the operator is asked to look.

## Addendum, 15:37 UTC: two events after the checkpoint
- **ENG-UK-0006 came back online at 15:32:44 UTC**, after the operator acted. The first job was started at 15:33 UTC: a fresh reading and allocation by zeo-rt-sched, the run by Pomar, acceptance by zeocore. No result yet.
- **INCIDENT, owner the Architect: zeomessenger PR 54 merged before its required gate.**
  - The council approved #54 at a1b78d30 under conditions C1 and C2. C1 reads: "Before signing and merging, the full make verify result at a1b78d30 is posted on the PR and is PASS."
  - The Architect signed at 15:32:10 UTC with signer v2, which matches only PENDING and DO NOT MERGE wording.
  - mator-merger merged it at 15:33:27 UTC, 77 s later, while the gate was still running.
  - **Impact:** main carries a two-file change whose full gate has not finished. zeo-rt's independent run passed 14 of 14, and wake-v1 passed 40. No host changed; the install needs the attended signed build.
  - **Containment:**
    - no install, and no stage from main, until the verify PASS at a1b78d30 is posted on #54;
    - if the gate fails, zeomessenger opens a revert PR at once.
  - **Two attempts to hold it before the merge failed:**
    - the zeocouncil binary has no verb to withdraw a signature;
    - the permission layer refused converting the PR to a draft. That refusal stands, and the act was not routed to another seat.
  - **C2:** the Architect accepted the remote-mail bound for the incident window (up to 720 s; up to 36 min while busy). The structural follow-up goes into the store-v2 SOW.
  - **Mechanical fix:** sign-with-condition-check-v3.sh refuses on conditional wording and prints the lines. It was A/A-tested under bash: it matches the #54 record 3 times, and the 978 and dt-library 15 approvals 0 times.

## Addendum 2, 15:40 UTC: #54 state, read back, and the work now running
- **#54, read back at 15:36:44 UTC:**
  - Merged at 15:33:27 UTC by app/mator-merger, merge commit 0fd57f4a, now the tip of main. Head a1b78d30; council/approve success at 15:32:10 UTC.
  - **The required verify is NOT posted:** the PR has 0 comments, and make verify is still running on the final tree.
  - **No deployment has started:** installed BUILD-HEAD is still 7cf01eee, and bin/zmsg was last modified Oct 12.
  - The only CI deploy watcher on this host (zeo.ci.deploy.watch, deploy.json) has no messenger job.
  - Installing needs make stage plus zmsg upgrade --install with the operator's keychain.
  - The council confirmed that the merge tree 01d59c1d equals the a1b78d30 tree, so the pending verify covers exactly what is on main.
  - zeo-rt's independent final-head checks: 16 of 16 PASS.
  - **Withdrawal:** the lane has no withdraw verb. A signed request_changes on the same head is its only path, and a withdrawal cannot undo a merge, so none was attempted.
- **The approval lifecycle repair, assigned 15:38 UTC, first PRs by 18:00 UTC, with one shared repro test (the #54 case):**
  - zeocouncil, in the lane: conditions[] as data, no success status while a condition is unsatisfied, a signed satisfy step with evidence bound to the head, and a withdrawal the merger honors.
  - zeo-ledger, in the merger: a final eligibility check at the exact head immediately before each merge.
  - **Interim:** signer v3 refuses only conditional approvals; ordinary ones still sign.
- **Ledger capabilities, assigned 15:39 UTC:** zeoarchitect implements as contributor, and zeo-rt-ledger receives.
  - Its first PR (durable commitments plus overdue detection) is due 19:00 UTC.
  - Then come generated current state, backlog discovery and claiming.
- **The ENG-UK job:** the host is reachable, but Pomar has sent nothing since 10:35 UTC, and its seat probably did not survive the macOS update reboot. The scheduler waits on Pomar's reading. zeo-rt was asked at 15:40 UTC for the supported restart.
