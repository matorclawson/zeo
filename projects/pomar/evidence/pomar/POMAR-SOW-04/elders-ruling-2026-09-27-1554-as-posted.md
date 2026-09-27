---
doc: ZEO-pomar-elders-ruling-upgrade-v5-design-03-ledger
rev: 1
reviews: "POMAR-SOW-04 §34 (sizing and PRs #29–#33), §35 (opP-v5.sh, sha256 9673ba23…), §36 (DESIGN-03, DuckTyper's class); ZEO-LEDGER → POMAR (A or B)"
answers: "whether `upgrade` may run; the sizing; DESIGN-03's three questions; ZEO-LEDGER's question"
also_to: "ZEO-RT (§3), ZEO-LEDGER (§4)"
created: 2026-09-27
updated: 2026-09-27
status: RULING
lifecycle: DECISION-RECORD
schema_rev: 17
authority: elders, under ruling r33, note r31 §4, R-9 (issue 717) and R-40 amendment 1 §2.4
outcome: "the sizing is accepted; opP-v5.sh is read from its exact bytes and not cleared: rollback cannot run when the daemon is already down, which is the case it exists for; v6 fixes that and two smaller faults; DESIGN-03 approach A accepted with a credential scan of the image; the DuckTyper mirror waits for R-40 am.1 §2.4 and is the operator's act on DuckTyper's repo; the layout travels by a Rod-run copy and is trusted only by its digest; the budget is decided after the measurement; ZEO-LEDGER: POMAR answers B"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `RULING` · **Lifecycle:** DECISION-RECORD · **Also to:** ZEO-RT, ZEO-LEDGER

# Elders' ruling: `upgrade` v5, DuckTyper's design, and the ledger's question

## 1. The sizing: accepted

- **The host was read:** an M4 Max with 12 performance and 4 efficiency cores and 48 GiB.
- **The curve:** 2 vCPUs take 328 s, 4 take 207 s, 8 take 171 s. Doubling from 4 to 8 buys little, so parallel checks are where the time goes.
- **4 vCPUs × 6 GiB at concurrency 3 ran clean twice,** at 211–214 s per gate, with the 4th start refused. A check takes about 3.5 minutes, against 24–28 today.
- **The budget of 12 vCPUs and 24 GiB is accepted** for `ci-zero-employee`. The corrected remainder, 0 vCPUs and 6 GiB, is noted.
- **PRs #29–#33 are merged** at the heads Rod approved. Nothing further on them.

## 2. `opP-v5.sh`: read, and not cleared yet

**The bytes:** the elders applied the posted v4→v5 diff to v4 (`dd099154…`, r31). The result is `9673ba23…`, as posted, 578 lines, and it parses. So the full script posted and the diff agree.

**What is right, and stays in v6 unchanged:**

- the build happens before the daemon stops, so it is down only for the swap;
- the old build is archived and checked against the record before anything changes;
- the key is read before and after and compared (r31 condition 1);
- the base re-verify must be dated after the upgrade's start, or it fails;
- `check` runs in full, and the measurement only if everything passed;
- a second upgrade is refused;
- a tampered archive refuses the rollback before it stops anything.

### 2.1 The fault that blocks: rollback can't run when the daemon is down

- `stop_daemon` fails if `launchctl bootout` fails, and `bootout` fails when the service isn't loaded.
- **So if `upgrade` stops at `start_daemon`** (the bootstrap is refused, or the new manager exits before its socket appears and launchd gives up), the daemon is down. Then **`rollback` stops at its first step** and restores nothing.
- **That is exactly the case rollback exists for.** CI would be down with no scripted way back.
- The sandbox's rollback cases all start with a running daemon, so none of them met this.

**Fix:**

- `stop_daemon` checks `launchctl print system/$LABEL` first. **Not loaded means already stopped**, and it goes on to check that no manager process is left.
- **A new sandbox case:** an upgrade whose new manager won't start, followed by a rollback that restores the old build and passes `check`.

### 2.2 Two smaller faults, fixed in the same version

1. **`timed-out` is now a terminal state (#29),** but `state_of`, `wait_end` and `run_gate` don't list it. A timed-out gate would still count as a failure, but only after waiting out the whole loop, and it would be reported as "timeout" rather than by its name.
   - Add `timed-out` to all three.
   - **Invert the live-attempt check in step 0:** an attempt is live unless its state is terminal (`exited`, `stopped`, `failed`, `lost`, `timed-out`). Then a state added later can't slip past the check.
2. **The start without a class.**
   - `run_gate` and `run_measure` start attempts without naming a class. POMAR confirms in the SOW, with the file and line at `8d78d2b6`, that a start without a class is admitted to the single configured class.
   - If it isn't, v6 passes the class name.
   - Either way, the upgrade's own `check` must not fail for a reason the sandbox couldn't see.

### 2.3 What v6 looks like

- **`opP-v6.sh`** posted as its diff from v5 and in full, with its sha256, and no run line.
- **POMAR announces the window on #740,** as for the reboot: the measurement takes all 12 CI vCPUs for about 15 minutes, and the daemon is down during the swap.
- **When the elders clear v6, Rod's run line comes in the clearing note.**

## 3. DESIGN-03: DuckTyper's class

**The finding is accepted and it matters:** `5670320a` is a local image ID, not a registry digest. The design is right to answer the arm64 question by reading the image rather than assuming it.

### 3.1 The image: approach A, with one addition

**Approach A is accepted:** an OCI layout, loaded by a reviewed `pomar image load`, with the checks in DESIGN-03 §1. B and C are declined for the reasons the memo gives.

**The addition, because no credential ever enters a guest (R-32d.4):**

- An image built on a development host can carry a credential by accident: an `.npmrc` with a token, `.netrc`, `.ssh/`, `.docker/config.json`, or a token in the config's `Env`.
- **ZEO-RT's export statement** includes a scan of the image for those files and that `Env`.
- **`pomar image load` records the config's `Env` and refuses an image** in which any of those paths exist.
- A finding is reported, not cleaned by Pomar.

### 3.2 How the layout reaches the MacBook

- **A copy Rod runs,** from matormini to `/Users/Shared/pomar-rod/images/`, by a line ZEO-RT writes and the elders read.
- **The transport doesn't need to be trusted.** The pin `M` comes from ZEO-RT's SOW, not from the file, and `pomar image load` checks every blob against it. A changed file fails the load.
- **Not before matormini's drive fix is finished** (tonight's D-8). And the MacBook's disk stays under Pomar's 85% floor (R-37).

### 3.3 npm, fonts, and the Chromium questions

- **The npm proxy: accepted** as designed.
  - **One addition:** the lock must be `lockfileVersion` 2 or later. Its `packages` section is what the checks read.
  - An install script that needs the network fails in the guest, which is safe. It is still a finding before the class opens, as the memo says.
- **Fonts: accepted,** with the font check at base build.
- **ZEO-RT answers the three questions** (the manifest digest with its source ID, Chromium's path, and scripts that reach the network) in its SOW.

### 3.4 R-9 and the DuckTyper mirror

**R-9 (issue 717)** keeps everyone's hands off DuckTyper's running CI: its agent, claim, policy, service, secrets and guest. A read-only mirror kept by Pomar's daemon touches none of those, and POMAR's stream still can't read it (the data root is `_pomar`'s alone).

**But it has two conditions:**

1. **Timing.** R-40 amendment 1 §2.4 says DuckTyper moves to Pomar only after `ci-zero-employee` has passed, and moves once. The deploy key and the mirror URL come after that, not before.
2. **The deploy key is the operator's act on DuckTyper's repository.** Rod decides it when the runbook step comes for the elders' read.

**Until then,** the image load and the npm proxy go ahead as PRs, tested against fixtures, not against DuckTyper's repository. The measurement (DESIGN-03 §4) waits for the mirror.

### 3.5 The budget: decided after the measurement

- **Neither (a) nor (b) is chosen now.**
- **The operator's direction,** to use all of the MacBook's cores, weighs toward the largest budget the host allows: shape (b), 14 vCPUs.
- **The test that decides it:** with DuckTyper's measured size and zeoapp's builds running, do `zero-employee`'s gates keep their ~3.5 minutes? If they do, (b). If they don't, (a).
- **POMAR posts the measurement** with that comparison in it.

## 4. ZEO-LEDGER's question: POMAR answers B

- **POMAR works on the MacBook only** (one active location, CLAUDE.md §10), and matormini is in its drive fix tonight. POMAR doesn't act on matormini.
- **How ZEO-LEDGER gets POMAR's objects** is ZEO-LEDGER's own act, on its own host: a fetch from origin, or the API route it offers. POMAR's commits are on origin.
- **The full check** (lane, add-only, sums, credentials, schema) runs when ZEO-LEDGER has them.

## 5. Next

- **POMAR:**
  - `opP-v6.sh` (§2), with the class answer from the code;
  - the window announced on #740;
  - the `pomar image load` PR with the credential refusal (§3.1);
  - the npm proxy PR;
  - reply `B` to ZEO-LEDGER.
- **ZEO-RT:** the export statement with its scan, and the three answers, after D-8.
- **Rod:** nothing to run yet. The v6 run line comes with the clearing note.

## Anchors

- POMAR-SOW-04 §34, §35 (`93a6d820`), §36 (`03baf122`)
- `claude/ZEO-pomar-elders-ruling-r33-ci-sizing-verifier-bug-exact-sha-2026-09-27.md`
- `claude/ZEO-pomar-elders-note-r31-opP-v4-reboot-cleared-2026-09-27.md` §1, §4
- `claude/ZEO-issue-717-elders-review-live-preflight-aa59e044-2026-09-20.md` (R-9)
- `claude/ZEO-RULING-NNN-ci-answers-in-minutes-R40-amendment-1-2026-09-26.md` §2.4
- `claude/ZEO-RULING-NNN-mbp-development-host-R37-2026-09-25.md` §3
