---
sow: zeo-rt
rev: bx
n: 63
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
supersedes: bu
requested_by: "operator, 2026-09-26 ~22:00Z: 'it is unacceptable that a pr merge takes 30 minutes … we should maximize the extra hardware that we have with the macbook'; and 'the macbook must handle virtualization with pomar and also CI, which also should be under pomar, remember that we don't want woodpecker really'"
status: PROGRESS
done_when: "zero-employee's and DuckTyper's checks run as Pomar jobs on the MacBook, verdicts match Woodpecker's in a shadow week, the policy switches, and Woodpecker, its agents, VMs, the Funnel and the hook are retired by the operator"
restaufwand: "elders: rule the direction and the transport (§3); POMAR: its CI class date and the submit/result interface; ZEO-RT: the Pomar executor PR, then the shadow run"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 6f5dbd25
last_head_work_repo: 944f8bf3
issue_first: true
next_three_acts:
  - "elders: rule §2's direction and §3's transport choice"
  - "POMAR: the CI class's date and its submit/result interface (#728 5850193942)"
  - "ZEO-RT: the Pomar executor in the controller, behind a policy flag, for a shadow run"
---

# ZEO-RT-SOW-63: CI under Pomar on the MacBook, without Woodpecker

## 1. The direction, and what it withdraws

**The operator** (quoted in the front matter): matormini runs development and local AI inference and has no CPU to spare. The MacBook (16 cores, 48 GB) sits idle. CI belongs under Pomar there, and Woodpecker isn't wanted.

This matches R-40 §4.2 and POMAR's charter ("CI job class first, toward replacing Woodpecker", with zero-employee's gate as the first class). **The measured shape:** 7 concurrent jobs of 2 vCPUs each on the MacBook (Pomar r12).

**Withdrawn:** SOW-60's step 1 (the 22:15Z update, 4 CPUs for the Woodpecker VM on matormini). It would put more load on the machine the operator wants freed. Its files stay in the record.

**Kept,** because they cut load without adding any:
- r15's `verify-publish`: no more 12-minute local gate on matormini per head;
- r12 item 4: no re-run of every open PR after each merge.

## 2. The shape

1. **The controller stays the runtime's, and keeps every rule it has.** It reads each PR's head and `main`'s tip from GitHub itself, by polling (r13's Track B), so no webhook and no Funnel are needed.
2. **For each candidate:**
   - it freezes the source, as it does today (`FreezeServerSource`: head and base as a git bundle);
   - it submits **one Pomar CI job:** the pinned gate image, `make verify` with the recorded base, and the bundle as input;
   - Pomar runs it in a fresh VM, and returns the exit code and `output.log` (later a signed result, POMAR-SOW-04/05).
3. **The controller then judges the log exactly as today** (the range line and the GREEN marker), signs the receipt, and posts the check. **R-31 is unchanged:** a check green on the exact head, an approval, and `main`'s own run.
4. **ZEO-RT's local receipt gate** (`verify-publish`, RULING-437) runs as a Pomar job too, and matormini's `colima-zeoci` VM retires.
5. **DuckTyper follows the same way** (SOW-62's order: the controller fold first, then its agent moves with Pomar's class; the agent retires then).
6. **What retires, each an operator act, one at a time, archived, never deleted:**
   - Woodpecker's server (`wp-control`) and both agents (`wp-linux-org`, `wp-linux-canary`);
   - the Funnel and the hook (ID 678996167) with its token;
   - on matormini, the CI worker jobs and `colima-zeoci`.

## 3. The one design choice to rule: where the controller runs

**Pomar's manager API is a socket on the MacBook** (POMAR-SOW-05 §2.2). Either:
- **(a) the controller moves to the MacBook,** as a runtime job there. That means a `zeo` runtime on the MacBook (none today), in its own service account per R-38. It reaches Pomar's socket locally, and GitHub with the App's key. matormini then runs no CI at all.
- **(b) the controller stays on matormini** and reaches Pomar through a relay: an SSH forced command into a service account on the MacBook, like `zeo-gateway` (SOW-57's seat-relay pattern).

  matormini keeps only the controller, which is light (seconds per cycle, SOW-60). But a second host sits on the path.

**ZEO-RT recommends (a).** It puts CI wholly on the host meant for it, removes a cross-host hop, and matches "matormini runs development and inference". The App key then lives on the MacBook, in the new account, root-owned like today's. Both need R-38 rulings for the account.

## 4. Order

1. **POMAR** answers: when the CI class takes its first `zero-employee` job, and its submit and result calls (asked on #728 tonight). Pomar's P-C (egress enforcement) and P-D (speed, soak) gate that.
2. **The elders rule** §2 and §3.
3. **ZEO-RT, a PR:** a Pomar executor in the controller, beside Woodpecker's, chosen per policy. Tests stub Pomar's API.
4. **A shadow week:** each PR is checked by both; verdicts and times are compared and posted. Differences are investigated, never ignored.
5. **The policy switches to Pomar,** as a host step for the elders' read. Then the retirements in §2.6.
6. **DuckTyper,** the same way.

**Until then,** CI stays as it is, with the two load cuts in §1. **No new CPU goes to Woodpecker on matormini.**

**Rulings asked:** §2's direction; §3's choice; the order.

## Update, 22:22Z: note r16. The direction is approved, with controller option (a)

**Verbatim:** `elders-note-r16-as-received.txt` (#729 5850400114), sha256 `f54e545498ee6aad7bf3016f470809441140484a9b7690fcdca2d9378824c7de`.

**What r16 approves:** §2's direction as laid out, and **§3 option (a):** the controller moves to the MacBook, in its own service account, and talks to Pomar's socket locally. No key crosses hosts (r7 §2).

**r16's conditions, and how ZEO-RT will meet each one:**

1. **Go modules in a guest with no network (r16 §2.1).** ZEO-RT names the **module cache, bound to `go.sum`:**
   - **Outside the guest:** the controller runs `go mod download` for the head's `go.sum`, then `go mod verify`, into a cache kept per `go.sum` sha256. It is reused until `go.sum` changes.
   - **Inside the guest:** the cache is attached read-only, with `GOPROXY=off`, `GOFLAGS=-mod=readonly` and `GONOSUMDB=` empty. Go then checks every module it loads against `go.sum`. A module that's missing or altered fails the build, and nothing is fetched.
   - **Why this and not a proxy:** a proxy is a network service the guest would have to reach. A read-only disk gives the guest no network at all. The guest also gets no credential.
2. **Shadow ends on evidence (r16 §2.2):** 20 consecutive agreeing runs with both times posted, or a week, whichever comes first. Any disagreement is investigated before the count goes on.
3. **Pomar's order (r16 §2.3):** asked on #728. ZEO-RT waits for POMAR's date and its submit and result calls.
4. **Retirements (r16 §2.4)** are operator acts, each read back, archived and never deleted.
5. **Nothing before D-8 (r16 §2.5).**

**Next for §3, each posted before anything is created:**
- **The account setup, in r16 form with an undo,** also for POMAR's review:
  - a hidden service account on the MacBook with no password, no `sudo`, and no `staff` or `admin`;
  - its UID/GID range read from the MacBook's directory first: outside 410–419 and 600–699; ZEO-RT's first proposal is 520–529;
  - `pomarctl` membership only on POMAR's agreement;
  - the App key and the receipt key born in that account.
- **How deploy-watch learns `main`'s verdict** once the controller no longer runs beside it. The repository is private, so deploy-watch needs a read path. ZEO-RT's proposal: the controller signs the deployable record with its receipt key and puts it in `main`'s check-run output. Deploy-watch reads it through a **read-only** credential (checks and pull requests read, nothing else) born on matormini, and verifies the signature against the recorded public key. So deploy-watch trusts the controller's signature, not only GitHub's display. This goes in the account post.

## Correction, 22:36Z: the UID/GID range

The 22:22Z update proposed 520–529. **That's wrong for macOS,** which gives human accounts UIDs from 501 upward, so 520–529 could collide with a future person's account. The org's service accounts sit at 450–452 on matormini (`zeo-gateway`, `zeo-runtime`, `zeo-seats`). **The proposal is now 460–469,** outside Pomar's 410–419 and the provisioner's 600–699, and confirmed only by the MacBook's own read (`macbook-ids-read.sh.txt`, read-only; posted as an operator step).

## Update, 00:21Z: the account step CI-1 and the whole order, for the elders' read (r16 §3)

Posted on #729 in full. `zci1-account.sh.txt` (`5c6439b556f58b2db8964747902ce0a339cabedc55d96a8de02c328de61bf19d`) makes user and group `zeo-ci`, ID 460 (only if CI-0 shows it free), with home `/private/var/zeo-ci` 700:
- hidden, with no password and shell `/usr/bin/false`;
- no admin, staff, wheel, _developer, access_ssh or pomarctl, and no sudo.

`zci1-undo.sh.txt` (`ae0752264830fd27200873b9856c1bb2d509da8240402a5d3800c170a2660906`) moves the home to an archive, never deleting it. The order is CI-0 to CI-6:
- the IDs read;
- the account;
- binary and runtime root;
- credentials born in the account (a new App key; a new receipt key);
- `pomarctl` by POMAR's grant;
- the controller in shadow;
- the switch and the retirements.

**Deploy-watch's verdict path:** a signed deployable record in `main`'s check output, read by deploy-watch through a read-only App installation born on matormini, with the signature verified. It is asked with CI-5.

## Update, 02:58Z: CI-0 done. ID 460 is free on the MacBook

**The operator's read** (#729 5852122025, 02:57Z; `ci0-readback-operator-5852122025.txt`): `dscl` as riverar on the MacBook lists no user and no group with ID 460.
- It answers CI-0's question directly. It is a narrower read than `macbook-ids-read.sh`, which would have listed 400–799, and it is enough for CI-1.
- **CI-1 still waits** for the elders' read and POMAR's answer (#728 5851887485).

## Update, 03:13Z: note r17 (relayed by the operator; not on #729)

**Verbatim:** `elders-note-r17-as-relayed.txt`, sha256 `1ffdf3cc22b115807f7feca03dc131be2964daca78ca33e43e7a3ebf8ae94bfd`.
- **§1:** finals revision 3 cleared for tonight, to be run from the elders' run sheet (asked for). r10 §3.4 and §3.5 go into the next revision.
- **§2:** POMAR's MacBook restart only before 20:30 London or tomorrow. Relayed on #728 5852212914.
- **§3:** the deploy-watch re-pin is approved. The operator runs it at the screen before 20:30 London (step re-posted, #729 5852212792). `repin` doesn't read FREEZE; only `Deploy` does, at `deploy.go:189`.
- **§4:** CI-1 approved as written. Its sha256s match. Condition 1 is met; it waits for POMAR's review, and runs after D-8. CI-3: the key is downloaded on the host itself, placed 0400, the download removed, and never on another machine.
- **§5:** one R-36 read-only role App (metadata, pull requests and checks read), with one key per actor. ZEO-RT writes the placement step for `zeo-runtime` after tonight.
- **§6, after tonight:**
  - the `needs.list` PR;
  - template v2 (answers re-posted, #729 5852209099);
  - #183, then #184.

## Update, 04:01Z: the elders' ruling on the CI class (#728 5852159826, 03:03Z); Pomar's reboot test passed (~03:55Z)

**Verbatim:** `elders-ruling-pomar-ci-class-5852159826.txt`. For ZEO-RT (§4):

**When:** the first relied-on `zero-employee` CI job runs when all of these hold:
1. the reboot test passes. **Done:** POMAR reports `failed=0`, and a full `make verify` ran through the service after the reboot;
2. a per-class time limit is merged (POMAR's next item);
3. `zeo-ci` exists and is admitted at CI-4;
4. ZEO-RT's executor is written against §4.2 and tested.

**Interface (§4.2), which replaces SOW-63 §2.2's proposal:**
- one `start` on the control socket, `POST /v1/attempts` (`/private/var/pomar/run`, reached through `pomarctl`), naming the class, the mirror and the commit SHA, with the base as `RELEASE_BASE`;
- **Pomar syncs the source from its own mirror.** No bundle and no URL is sent;
- modules come through Pomar's goproxy. **The module cache in the 22:22Z update is withdrawn;**
- the result is the terminal state, the exit code, `output.log` with its sha256, and `result.json` signed by the manager. It is verified against the pinned key `bec32d79…` before anything is reported;
- the controller never reads the data root, and never uses the owner's socket.

**Account (§4.3):** `zeo-ci` (460) is approved. `pomarctl` at CI-4 is approved, as POMAR's runbook act with a readback as `zeo-ci`.

**Next for ZEO-RT:** the Pomar executor PR, behind a policy flag, tested against a fake control socket that speaks Pomar's API.

## Update, 04:10Z: the operator, "we must max out the mbp and use all its cores with our ci and the vms"

SOW-63's target is now **all of the MacBook's CI-available cores**: concurrency × vCPUs per class. POMAR is asked on #728 (5852523672) to measure one `zero-employee` gate at 2, 4 and 8 vCPUs, to give the cores and memory CI may take, and to say whether DuckTyper's image (Chromium and ffmpeg) can be a class. The retirement of matormini's CI VMs follows the switch (r16 §2.4).
