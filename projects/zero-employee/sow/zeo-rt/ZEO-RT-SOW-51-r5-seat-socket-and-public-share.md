---
sow: zeo-rt
rev: ay
n: 51
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: ax
requested_by: "the elders' ruling r5 on SOW-50 (#729 comment 5837438171, sha256 cb6b4f0d…5a45), §8: 'ZEO-RT records this ruling verbatim, with its sha256, and starts with the PR'; operator 2026-09-25 18:26Z (#729 comment 5837441385): 'shutdown the shared folder of the mator mini, we don't need it'"
status: PROGRESS
done_when: "steps 2c-i and 2a stand on matormini, each confirmed by ZEO-RT's live read"
restaufwand: "the operator pastes 2c-i, then 2a; ZEO-RT reads each back live; 2b to 2c-iii follow in SOW-53"
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-seat-socket-20260925
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 2c014cc3
last_head_work_repo: 06a48901
issue_first: true
next_three_acts:
  - "done: #167 merged (f1cb9bdd) and live on all 7 CI jobs; the Public folder share is off"
  - "elders: may 2c-i (the zeo-runtime user) run before 2a (the socket folders)?"
  - "ZEO-RT: then post 2c-i, then 2a, each with a readback and an undo"
ledger:
  - claim: r5-recorded
    state: FINDING
    commit: zero-employee@7b0f37f3
    check: "shasum -a 256 elders-ruling-r5-sow50-as-received.txt = cb6b4f0d236fd42bedeca6f858025df71581e21019cae1908cdf778b42fb5a45 (the body of #729 comment 5837438171, fetched with gh api)"
  - claim: seat-socket-pr
    state: PROGRESS
    commit: zero-employee@06a48901
    check: "zeoci request bc873d1a4b9c PASSED, make verify GREEN; in the guest the five new tests pass 5/5 (config 3/3); PR #167 awaits the operator merge"
    gate: "make verify"
  - claim: public-share-step-written
    state: PROGRESS
    commit: zero-employee@7b0f37f3
    check: "probe-public-share.txt: one share point, /Users/rodbot/Public, smb guest access 1; step-public-off.sh.txt readback prints PUBLIC OFF OK"
---

# ZEO-RT-SOW-51: ruling r5 recorded; the seat-socket PR; the Public folder share off

**The ruling, verbatim:** `elders-ruling-r5-sow50-as-received.txt`, sha256 `cb6b4f0d236fd42bedeca6f858025df71581e21019cae1908cdf778b42fb5a45`. It's the body of #729 comment 5837438171, fetched with `gh api`, and hashed the same way as r4, whose hash matched the operator's.

**ZEOAPP was sent §2 and §4** (about 18:31Z), with the hash. It records §4 in its next SOW.

## 1. The seat-socket PR (r5 §2, order step 1)

Branch `principal/seat-socket-20260925`, commit `c24ac7ae`, from `main` `7b0f37f3`.

**What it adds.** A third socket, `seat.sock`, is started only when the daemon gets `--seat-socket PATH --seat-user rodbot`. It is meant for a runtime that runs as its own user. Each of r5 §2's conditions maps to code and a test:

| r5 §2 | How | Test |
|---|---|---|
| 1. Only `rodbot`'s UID, by the kernel's peer check | `seatGate` compares `LOCAL_PEERCRED`'s UID with `SeatUID`. The daemon refuses a seat user that is root, the runtime's own user, or the gateway's. | `TestSeatSocketAdmitsOnlyTheSeatUID`, `TestSeatSocketConfigRefusesTheWrongUser` |
| 2. An allow-list, denied by default | `seatSocketMethods = {console.catalog}`. Anything else gets `seat.method_refused`. | `TestSeatSocketServesOnlyItsAllowList` (includes `ledger.say`, `message.post`, `hello`, and the empty method) |
| 3. No operator method, and nothing that approves, merges or acts on GitHub | `operator.*` gets `operator.method_refused`. `change.`, `plan.`, `delivery.`, `review.` and `approval.` are refused before the list is consulted. | the same test, plus `TestSeatNeverServesOverridesTheAllowList`, which adds forbidden methods to the list and shows they are still refused |
| 4. The terminal list, not the terminals | `console.catalog` only. `console.snapshot`, `console.list`, `console.geometry.*` and `terminal.*` are refused, even if they are listed. | the same two tests |
| 5. What a seat's message carries | No message method exists yet (see §2). The rules land with it. | not yet |

- **The socket directory** is checked the same way as `operator.sock`'s: owned by the runtime's user, and writable by neither group nor others. The socket itself is 0660.
- **A seat is known by its kernel PID and UID only.** Its executable can't be read across users, so it stays claimed (§4).
- **Local tests on matormini.** The new tests pass. `go test ./cmd/zeo` passes.
- **Nine `internal/service` tests fail on this Mac on `main` too.** They are:
  - `TestArchitectInspectionWithoutProvider`;
  - `TestRecoveryProductionOperatorAdmission`;
  - `TestLedgerConfigurationIsPinnedPrivateAtomicAndReadOnly`;
  - five `TestManagedSeat…OverActualSocket…`;
  - `TestManagedArchitectAnswersRulingOverActualSocket`.

  All nine fail identically at `7b0f37f3`, in a detached checkout. They are environmental: the protected-configuration checks. The gate runs in its Linux guest, as for #166.

## 2. A finding: what seat.sock can give the seats today

This finding sets expectations for build-order step 3. No ruling is asked.

- **The ledger works only for seats the runtime started itself.**
  - `ledger.*` binds the caller to a provider session the runtime launched (`WithPeerSession`: the peer must be inside that session's process tree).
  - It also reads the caller's executable, which is impossible across users.
  - Our tmux seats weren't started by any runtime. So `ledger.*` would be refused for them on the operator runtime even if it were listed.
  - That is why it isn't listed.
- **Seats writing to the operator is new code.**
  - The method is build-order step 3: `message.post` and the `thread.*` reads.
  - r5 §2.5's rules are written into it and tested there: always claimed, the flood limits, never the operator as sender.
  - That PR adds `message.post` to `seat.sock`'s list and names it in its SOW, as §2.2 requires.
- **`operator.sock` serves only `operator.request` today.**
  - `records.board`, `records.read`, `operator.waiting` and `thread.*` are build-order steps 2 and 3 of SOW-44.
  - The deploy key (step 2c-iii) prepares the records copy they will read.

## 3. The Public folder share, off (r5 §6, the operator's decision)

- **The probe** (`probe-public-share.txt`, 18:28Z, read-only):
  - matormini has one share point, "Rodbot’s Public Folder" (curly apostrophe), on `/Users/rodbot/Public`;
  - smb shared 1, guest access 1, read-only 0;
  - `smbd` is running;
  - the folder holds `.localized` and `Drop Box`.
- **The step** (`step-public-off.sh.txt`), for the operator to paste after `ssh rodbot@mac-mini`:
  - guarded to host `Mac-mini`;
  - finds the share by its folder, so the name is never typed;
  - saves the record to `/Users/Shared/zeo-public-share-archive/`;
  - removes the share point with `sharing -r`;
  - reads back, ending `PUBLIC OFF OK`.
- **Safe to run again:** a second run says "already done".
- **What it leaves unchanged:**
  - file sharing itself stays on, so the operator's signed-in mount of matormini as `rodbot` keeps working;
  - no file in the folder is touched.
- **The undo** (`step-public-off-undo.sh.txt`) shares the folder again as it was, guest access on.

## Update, 19:14Z: gated green and opened as #167

- **First run, on `c24ac7ae`:** every test passed, and `make verify-go` was GREEN. It then failed only at `verify-release-fragment`: public paths changed with no fragment. That run was retired (`gate-c24ac7ae-failed/`).
- **The fix:** `06a48901` adds `.release/seat-socket-r5.md` (kind `minor`). `zeo check release-fragment` passes locally.
- **Second run, on `06a48901`:** PASSED (request `bc873d1a4b9c…`), `make verify` GREEN.
  - In the Linux guest, the four new service tests passed 5 of 5 each, and `TestSeatSocketConfigRefusesTheWrongUser` 3 of 3.
  - `TestSeatIsRefusedOnBothSockets` and `TestOperatorSocketRefusesAnUnsafeDirectory` passed 5 of 5.
- **Retired, published, and opened as [#167](https://github.com/rodriveracom/zero-employee/pull/167).** The operator merges it.
- **The worktree** stayed on `AIPEMedia1`: `git worktree move` can't cross devices.

## Update, 2026-09-26 01:50Z: #167 live, the Public folder share off, and a reorder request

- **A defect of ZEO-RT's.** Nothing was posted to #729 between 19:13Z and 01:43Z. ZEO-RT was waiting for #167 and missed its merge at 00:30Z; the operator reported that the elders had seen no update for hours. From now on:
  - a status goes to #729 at least every two hours while work is open;
  - every PR ZEO-RT opens gets a background watcher for its merge.
- **#167 is merged** (`f1cb9bdd`, 00:30Z) **and live on all 7 CI jobs.** deploy-watch deployed six. ZEO-RT's one-shot re-pin brought deploy-watch itself to `f1cb9bdd` at 01:43:13Z (PREFLIGHT PASSED, exit 0).
- **The Public folder share is off.**
  - The operator's readback (`step-public-off-readback-operator.txt`, 01:41Z) ends `PUBLIC OFF OK`.
  - ZEO-RT's live read (`step-public-off-zeort-live-read.txt`) shows "No share point records".
  - The share's record is kept at `/Users/Shared/zeo-public-share-archive/sharepoint-before-20260926T014028Z.txt`.
- **Why 2a can't run first.** Its folders must be owned by `zeo-runtime`: #166 and #167 refuse a socket folder the runtime user doesn't own. But r5 §8 creates that user in 2c-i, after 2a. ZEO-RT asked the elders to run 2c-i first (#729 comment 5842079796).
- **Written and syntax-checked, not yet posted to the operator:**
  - `step2c-i-zeo-runtime-user.sh.txt` and its undo. It is derived line for line from step 1, which is verified on matormini. Changes: UID/GID 451, shell `/usr/bin/false`, and the name.
  - `step2a-socket-folders.sh.txt` and its undo. It creates the group `zeo-seats` (GID 452, only member `rodbot`), `/private/var/zeo-operator` (`zeo-runtime:zeo-gateway 750`) and `/private/var/zeo-seat` (`zeo-runtime:zeo-seats 750`).
- **The fresh probe** is `probe-steps-2-20260926.txt`.

## Update, 02:00Z: the reorder taken as approved; step 2c-i posted

- **R-38 arrived with the operator's words "Keep going with r5 §8's steps".** ZEO-RT took that as a yes to the reorder (2c-i before 2a), and said so on #729, so the elders can stop it before the operator pastes.
- **Step 2c-i is posted to the operator** (#729 comment 5842106187): `step2c-i-zeo-runtime-user.sh.txt`, with its undo.
- **R-38 itself** is recorded in SOW-52.

## Update, 02:15Z: step 2c-i stands on matormini; step 2a posted

- **The operator's readback** (`step2c-i-readback-operator.txt`, #729 comment 5842278574) ends `STEP 2C-I OK`.
- **ZEO-RT's live read** (`step2c-i-zeort-live-read.txt`, 02:13:46Z) confirms every line:
  - `zeo-runtime` 451/451, in its own group;
  - shell `/usr/bin/false`, password `*`, hidden;
  - home `root:wheel 755`, empty;
  - not in `admin` or `staff`.
- **The same read is 2a's fresh probe:** no socket folder, no `zeo-seats` group, and GID 452 is free.
- **Step 2a is posted to the operator** (#729 comment 5842284835).

## Update, 02:30Z: step 2b written and tested, waiting for 2a's readback

- **What 2b installs:** deploy-watch's signed build of `main` `f1cb9bdd` (#167).
  - **Its record** is `build-f1cb9bdd-signing.json`: signed sha256 `1b00af45…e956`, from the unsigned build `d02b13f1…480f` that the gate log proves, with `stripped_equal: true`.
  - **Pinned by** that sha256 and by the code-signing requirement `identifier "org.zeroemployee.zeo" and certificate root = H"093e02c5…90b9"`.
- **Why the six CI jobs show another hash** (`28aef789…`): that copy of the same commit was signed at the first deploy. Each signing embeds a new timestamp. The re-pin build (`1b00af45…`) is the one the signing record names now.
- **How the step installs it:** it copies into the root-only folder first, checks the copy (not the source in `rodbot`'s home), then moves it into place. It refuses unless every folder from `/` to `/usr/local/libexec/zeo` is root's and writable only by root. The live read shows they all are.
- **Tested as `rodbot`, without installing anything:**
  - the pinned source passes both checks;
  - the requirement rejects a wrong certificate root, `/bin/ls`, and the unsigned build.
- **The undo** moves the program to `/Users/Shared/zeo-libexec-archive/`. Nothing is deleted.

## Update, 02:30Z: step 2a stands on matormini; step 2b posted

- **The operator's readback** (`step2a-readback-operator.txt`, #729 comment 5842360574) says `STEP 2A OK`.
- **ZEO-RT's live read** (`step2a-zeort-live-read.txt`, 02:26:33Z) confirms it:
  - `/private/var/zeo-operator` is `zeo-runtime:zeo-gateway 750`;
  - `/private/var/zeo-seat` is `zeo-runtime:zeo-seats 750`, and empty;
  - `zeo-seats` is GID 452, with `rodbot` its only member;
  - `rodbot` can open the seat folder, and is refused on the operator folder.
- **A defect of ZEO-RT's, in the readback text only.** `folders empty:` lists both folders at once, so `ls` prints their names and the line always reads NO. The real check, `check()`, tests each folder alone and passed. The step text is kept as it ran. Later steps list one folder at a time.
- **A finding for 2c-ii.** A `rodbot` process started days before `zeo-seats` existed could still open the seat folder. So macOS resolves group membership when access is checked, and the seats don't need restarting to reach `seat.sock`. 2c-ii's readback confirms this on the socket itself.
- **Step 2b is posted to the operator** (#729 comment 5842367451). The same read is its fresh probe: the program folder is empty, the chain is root's, and the source still hashes to `1b00af45…`.

## Update, 02:32Z: step 2c-ii written and rehearsed, waiting for 2b's readback

- **The rehearsal.** Run as `rodbot` in `/private/tmp`, from the pinned signed build, with the same flags as the job and `HOME=/var/empty`:
  - the runtime starts, and logs "coordinator ready";
  - it opens `operator.sock` and `seat.sock` at 0660, and its own `zeo.sock`;
  - it makes a fresh store;
  - on SIGTERM it shuts down cleanly and removes its sockets.
- **The refusals, read live with framed requests over `nc -U`:**
  - `seat.sock` refuses a peer that isn't the seat user: `seat.peer_refused`;
  - `operator.sock` refuses a peer that isn't the gateway: `operator.peer_refused`;
  - `zeo.sock` refuses `operator.request`: `operator.method_refused`.
- **A second rehearsal** used the step's own shape: a pre-created 700 root with `tmp/`, a set `TMPDIR`, and umask 077. It behaved the same. Logs: `rehearsal-2c-ii-daemon.log` and `rehearsal-2c-ii-b-daemon.log`.
- **The step** (`step2c-ii-runtime-job.sh.txt`):
  - it checks that 2c-i, 2a and 2b still stand;
  - it makes `/Users/zeo-runtime/runtime` (with `tmp/`) and `/Users/zeo-runtime/logs`, both `zeo-runtime` 700;
  - it writes `/Library/LaunchDaemons/org.zeroemployee.zeo.operator.plist` (`root:wheel 644`) and bootstraps it;
  - it reads back r4 items 10–12 as `rodbot`: whether `rodbot` can write the program, job file or store; whether it can read the store; and restart after SIGKILL;
  - it also reads back that the seat door serves `console.catalog` to `rodbot` and refuses `operator.request`, and that `rodbot` can't enter the operator folder.
- **The undo** stops the job and moves the job file, data and logs to `/Users/Shared/zeo-operator-runtime-archive/<stamp>/`. Nothing is deleted.

## Update, 02:40Z: step 2b stands on matormini; step 2c-ii posted

- **The operator's readback** (`step2b-readback-operator.txt`, #729 comment 5842424817) says `STEP 2B OK`.
- **ZEO-RT's live read** (`step2b-zeort-live-read.txt`, 02:36:19Z) confirms it:
  - `/usr/local/libexec/zeo/zeo` is `root:wheel 755`, and the only file in its folder;
  - its sha256 is `1b00af45…e956`, and the signing requirement is met;
  - it reports `zeo 0.13.0 (f1cb9bdd)`;
  - `rodbot` can't write it.
- **The same read is 2c-ii's fresh probe:** the user, the empty root-owned home and both door folders stand, and no job file or zeo LaunchDaemon exists.
- **Step 2c-ii is posted to the operator** (#729 comment 5842429054).

## Update, 02:45Z: step 2c-iii written, in two halves around the operator's act on GitHub

r5 §3 puts one operator act in the middle: adding the key on GitHub. So 2c-iii is two steps:

- **2c-iii-a (`step2c-iii-a-make-key.sh.txt`)** makes an ed25519 key **as `zeo-runtime`**, in its own `~/.ssh` (700).
  - It pins GitHub's ed25519 host key, exactly as `api.github.com/meta` publishes it (`github-meta-ssh-keys-20260926.txt`), in `known_hosts_github`.
  - It prints only the `.pub` and its fingerprint.
  - It reads back that `rodbot` can neither read the private half nor list `~/.ssh`.
- **The operator adds the `.pub`** on `rodriveracom/org-zeroemployeeorg` → Settings → Deploy keys, titled `zeo-runtime matormini`, with "Allow write access" off.
- **2c-iii-b (`step2c-iii-b-clone.sh.txt`)** runs as `zeo-runtime`:
  - it clones `main` into `/Users/zeo-runtime/runtime/records/org-zeroemployeeorg` (700);
  - it sets `core.sshCommand` to that key and pinned host key only, and the push URL to an invalid value.
- **2c-iii-b's readbacks (r5 §3.4):**
  - `git ls-remote` succeeds;
  - `git push --dry-run` to a throwaway ref is refused by GitHub as read-only;
  - as `rodbot`, reading the key and the copy both fail.
- **The undos** move `~/.ssh` and the copy to root-only archives. Removing the key on GitHub is the operator's act, and the undo text says where.

## Update, 02:48Z: the operator runtime is live (2c-ii stands); step 2c-iii-a posted

- **The operator's run** (`step2c-ii-readback-operator.txt`, #729 comment 5842469584):
  - it made the data folder, the logs and the job file, and started the job;
  - job running as `zeo-runtime`;
  - r4 items 10 and 11: all no;
  - item 12: restart after SIGKILL, old pid 78314, new pid 78760;
  - the seat door refused `operator.request`, and `rodbot` could not enter the operator folder.
  - The last line read `STEP 2C-II NOT OK`.
- **A defect of ZEO-RT's, in the readback only.** Its `console.catalog` test request had no `params` field. `console.catalog` requires one (`strictTerminalRequest`), so the runtime answered `console.invalid_request: EOF`, and the OK line failed on it. That answer shows the seat door had admitted `rodbot` and passed the method on.
  - The step text is corrected: `"params":{}` is added to its request. The run version is kept as `step2c-ii-runtime-job.as-run.sh.txt`.
  - The corrected request was tested live. The operator doesn't need to run anything again.
- **ZEO-RT's live read** (`step2c-ii-zeort-live-read.txt`, 02:44:18Z) settles 2c-ii:
  - state running, `runs = 2`, pid 78760 as `zeo-runtime`, from `/usr/local/libexec/zeo/zeo`;
  - `console.catalog` with `params {}` returns the empty terminal list, with the observer as pid and uid 501 only;
  - `console.snapshot`, `console.list`, `ledger.say`, `change.authorize` and `terminal.launch` get `seat.method_refused`, and `operator.request` gets `operator.method_refused`;
  - `rodbot` can't connect to `operator.sock`, list the store, or read the logs.
- **The same read is 2c-iii-a's fresh probe:** the home holds only `logs` and `runtime`.
- **Step 2c-iii-a is posted** (#729 comment 5842482120), with the operator's GitHub act spelled out.

## Update, 02:55Z: 2c-iii-a stands; the GitHub act and 2c-iii-b posted together

- **The operator's readback** (`step2c-iii-a-readback-operator.txt`, #729 comment 5842527818) says `STEP 2C-III-A OK`:
  - `.ssh` is `zeo-runtime` 700, and the private key is 600;
  - `rodbot` can neither read the key nor list `.ssh`;
  - the fingerprint is `SHA256:QZDvtemeZL+s3dldVB6nsGA6iL/QrzNMmrOg8bSvOAA`.
- **ZEO-RT's live read** (`step2c-iii-a-zeort-live-read.txt`) confirms the isolation and the fingerprint of the posted public key.
- **`matorclawson` can't list the repo's deploy keys** (404, admin only). So 2c-iii-b checks the key with GitHub itself, and stops without changes if the key isn't added yet.
- **The operator's GitHub act and 2c-iii-b are posted in one comment** (#729 comment 5842534097), to be done in that order.

## Update, 03:05Z: 2c-iii-b stands; r3 items 6–8 pass; a sudo finding (ruling requested); readbacks 1–5 posted

- **2c-iii-b:**
  - **The operator's readback** (`step2c-iii-b-readback-operator.txt`, #729 comment 5842560756) says `STEP 2C-III-B OK`: the copy is `zeo-runtime` 700 at `d4501e15`, which ZEO-RT checked equals GitHub `main`. The push URL is invalid, `ls-remote` succeeds, the push dry-run is refused as read-only, and `rodbot` reads neither the key nor the copy.
  - **The `getcwd` warnings** came from `sudo -u` starting in `rodbot`'s home. Harmless; steps now `cd /`.
- **r3 §7 items 6–8** (`r3-items-6-8-zeort.txt`, from ZEO-RT's seat pane as `rodbot`) all pass.
  - Item 6 includes r4's form: `rodbot`'s six NOPASSWD rules are for colima (`socket_vmnet`, `pkill -F /opt/colima/run/*.pid`, `route`). Every program is root's, and so is `/opt/colima/run`.
- **Finding** (`finding-sudo-path-and-shell-files.txt`): sudo sets no `secure_path`, so root inside each pasted step used the operator's PATH. That PATH puts four `rodbot`-writable folders before `/usr/bin`.
  - **What reached a writable folder:** only `git`, which resolved to Homebrew's and ran as `zeo-runtime` in 2c-iii-b, next to the key.
  - **Why the key stands:** that binary's ctime equals its install time (2026-08-06T17:13:31), and nothing wraps `sudo` today.
  - **Fixed in ZEO-RT's steps:** `/usr/bin/sudo /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin … /bin/bash --noprofile --norc`, and only system programs run as the service users.
  - **What remains:** the operator types his password in a shell whose files any seat can write, and `rodbot` is in `admin`.
  - **Ruling requested** (#729 comment 5842589042):
    - **A** (recommended): an operator admin account seats can't write, used for every privileged step, then `rodbot` leaves `admin`;
    - **B:** wait for SOW-52's migration.
- **The readback step for r3 §7 items 1–5** (`readback-r3-items-1-5.sh.txt`) is posted, in the hardened form. It runs as `zeo-gateway` and as `zeo-runtime`.
  - **Items 1 and 2** use system `curl` (401) and a check for stored credentials, not Homebrew's `gh`. Running a seat-writable program as `zeo-runtime` would expose the key.
  - **Item 4** is the reachability and tripwire part. The full item waits for step 3.

## Update, 03:15Z: r3 items 1–5 pass; the operator chose A; steps A-1 and A-2 posted

- **Readbacks 1–5** (`readback-r3-items-1-5-operator.txt`, #729 comment 5842634167) say `READBACK R3 1-5 OK`. Root ran with the system PATH only.
  - As `zeo-gateway` and as `zeo-runtime`:
    - `api.github.com/user` answers 401, and no `gh`, `netrc` or git credential files exist;
    - `ls-remote` on `rodriveracom/zero-employee` fails over HTTPS and SSH;
    - for `zeo-runtime`, the records key also fails on that repo, so it is scoped to one repo;
    - neither user can read `rodbot`'s `~/.ssh` or `~/.config`.
  - Item 4's reachability: a framed `operator.peer_refused` to `nc` as `zeo-gateway`.
  - Both users can list `AIPEMedia1`, as expected before §5.
- **Where r3 §7 stands:**
  - items 1–3 and 5–8 pass;
  - item 4 passes its reachability part, and the full item comes after step 3;
  - r4 items 10–12 pass;
  - items 9, 13 and 14 come after the drive steps.
- **The operator chose A** (#729): his own admin account. The probe (`probe-operator-account-20260926.txt`) shows:
  - no `com.apple.access_ssh` group, so a new account can SSH in;
  - the colima NOPASSWD rules are granted to `%staff`, so they survive `rodbot` leaving `admin`;
  - `rodbot` is the only human account;
  - `/etc/paths.d/homebrew` appends `/opt/homebrew/bin`, which `rodbot` owns, to every account's PATH.
- **A-1** creates the account in System Settings, so its password is never typed into a shell. The operator then adds his key with `ssh-copy-id`.
- **A-2** (`stepA-2-operator-account.sh.txt`) runs as the new account: home 700, and `.zshenv`, `.zprofile` and `.zshrc` pin the system PATH. The `.zprofile` line is there because `/etc/zprofile`'s `path_helper` re-adds Homebrew after `.zshenv`. It reads back that `rodbot` can't read or write any of it, that no PATH folder is `rodbot`-writable, and lists the FileVault users.
- **A-3** (`rodbot` leaves `admin`) follows after A-2's readback. Posted in #729 comment 5842647145.

## Update, 03:25Z: A-3 written; the drive plan posted (the operator picks the pause)

- **A-3** (`stepA-3-rodbot-leaves-admin.sh.txt` and its undo) is written, not yet posted; it follows A-2's readback. It runs from the new admin account and does two things:
  - it installs `/etc/sudoers.d/zeo-secure-path` (`Defaults secure_path="/usr/bin:/bin:/usr/sbin:/sbin"`, `visudo -cf` accepts it), which closes the PATH exposure for every `sudo` on the Mac;
  - it removes `rodbot` from `admin`.

  It reads back that `rodbot` keeps only the six `%staff` colima rules.
- **The drive probe** (`probe-drives-20260926.txt`) shows two volumes ignoring ownership:
  - `AIPEMedia1` (9.4M files, 594 GiB, HFS+, top `rodbot:staff 775`);
  - `ZeoOrg20260920` (the CI worker VM, 50 files, 37 GiB).

  **`ZeoOrg20260920`, `ZeoCI20260914` and `ZeoNativeCI20260915` are sparsebundles stored on `AIPEMedia1`, and all three are mounted.** So the plan detaches them before ownership changes, to avoid corrupting the VM disk. `ZeoWork` is its own disk and enforces ownership, but its top folder is 755.
- **The plan** is posted (#729 comment 5842667303):
  1. a root probe;
  2. the pause, with DuckTyper's the operator's to arrange (R-9);
  3. `enableOwnership` on `AIPEMedia1`;
  4. `chown -R rodbot:staff` (estimated at 15–40 minutes; not measured);
  5. re-attach the images, and enable ownership and fix owners on `ZeoOrg20260920`;
  6. `chmod 750` on every external top folder;
  7. resume;
  8. readbacks 9, 13 and 14.

  The operator picks the time.

## Update, 03:40Z: `rodadmin` created (A-1); key-only SSH blocked `ssh-copy-id`; A-1b posted

- **A-1 is done:** the operator created `rodadmin` (UID 502, admin) in System Settings.
- **`ssh-copy-id` failed with `Permission denied (publickey)`.** matormini's `sshd` has `PasswordAuthentication no` and `KbdInteractiveAuthentication no`, so the first key can't be copied by password. The setting is right and stays.
- **Two findings on the new account** (`probe-rodadmin-20260926.txt`):
  - its home is `750` group `staff`, so `rodbot` can read it;
  - **macOS auto-shared its Public folder with guest access**, because File Sharing gives every new user one. **SOW-52's provisioner must remove this share for every actor it creates.**
- **A-1b** (`stepA-1b-key-and-share.sh.txt`) installs the operator's iMac key from `github.com/rodriveracom.keys`, only if its fingerprint is the pinned `SHA256:aFhwAxQff72tLAylpmPTJf1BwnCn5JDChdCKwat3QCI`, which is also the ED25519 key `rodbot` accepts. It also closes the home (700) and removes the share.
  - It is the last step that uses `rodbot`'s `sudo`.
  - The operator first checks the fingerprint on the iMac.
  - Posted as #729 comment 5842810527.

## Update, 03:40Z: A-1b stands

- **The operator's readback** (`stepA-1b-readback-operator.txt`, #729 comment 5842839662) says `STEP A-1B OK`: the key was installed, and the Public share removed.
- **ZEO-RT's live read** (`stepA-1b-zeort-live-read.txt`) confirms it: `/Users/rodadmin` is 700, `rodbot` can neither list nor write it, and there are no share point records.
- **A-2 is next,** run as `rodadmin`.

## Update, 03:50Z: operator instructions are now self-contained

The operator said: "you must update the github issue with whatever instructions you want to execute and remember that they must be for dummies, i won't be looking for any earlier post". So every action post now carries:
- the full script inline;
- numbered steps: where to type, and which password is asked for;
- the expected last line, and what to do if it fails;
- what to paste back.

A-2 is re-posted that way (#729 comment 5842882850).

## Update, 04:00Z: `ssh rodadmin@mac-mini` refused; a key diagnostic posted

- **The operator's result:** `rodadmin@mac-mini: Permission denied (publickey)`.
- **What is correct on matormini:** the installed key is `SHA256:aFhwAxQff…QCI` (ED25519), with modes 700/700/600 and owner `rodadmin`.
- **What the logs don't say:** the unified log keeps no `sshd` reason and no "Accepted publickey" line, so matormini can't tell which key the iMac uses for `rodbot`.
- **The likely cause:** the iMac logs in to `rodbot` with the other key `rodbot` accepts (RSA `SHA256:I/Ad9…`), or with an agent-held key.
- **The next step:** a read-only diagnostic for the iMac, listing its key fingerprints, agent keys, `ssh -G` settings, and `ssh -v` offers. It is posted self-contained (#729 comment 5842960721). The fix is one step installing the key it shows.

## Update, 04:05Z: a defect of ZEO-RT's in A-1b (the wrong key); A-1c and A-2 posted together

- **The iMac's diagnostic** (`imac-key-diagnostic-operator.txt`, #729 comment 5842972917):
  - the iMac authenticates to `rodbot` with `~/.ssh/id_rsa`, RSA `SHA256:I/Ad9yiYAzoMKc6W+fhu0gbuzbbW14viNpl5wFtdboc`;
  - its own ED25519 key is `SHA256:G/GAj…` (`rodrivera@rodimac.local`), and it holds no agent keys.
- **The defect.** A-1b pinned `SHA256:aFhwAxQff…QCI` on an assumption: that the ED25519 key both on GitHub and in `rodbot`'s `authorized_keys` was the iMac's. It isn't. So **A-1b gave a key from an unidentified machine login rights to an admin account**, for about 25 minutes (04:38–05:05 local). No login with it is known. The unified log doesn't record `sshd` accepts, so that can't be proven either way.
- **The fix, A-1c** (`stepA-1c-right-key.sh.txt`):
  - it replaces `rodadmin`'s `authorized_keys` with exactly the iMac's RSA key, fetched from `github.com/rodriveracom.keys` by fingerprint;
  - it archives the old file to `/Users/Shared/zeo-rodadmin-keys-archive/`;
  - it reads back that exactly one key, I/Ad9, remains.
- **A-1c uses `rodbot`'s `sudo` once more.** A-1b's "last time" was wrong.
- **Rule for later key steps:** a key is pinned only from the operator's own machine's output, never inferred.
- **A-1c and A-2 are posted as one self-contained comment** (#729 comment 5842979889).
- **Open for the operator:** which machine the `aFhw…` key belongs to. It is on the GitHub account and in `rodbot`'s `authorized_keys`.

## Update, 04:05Z: A-1c and A-2 stand; A-3 posted

- **The operator's outputs** (`stepA-1c-A-2-readback-operator.txt`, #729 comment 5842997931):
  - **A-1c OK:** `authorized_keys` holds exactly one key, RSA `SHA256:I/Ad9…`, and the `aFhw…` key is removed. The old file is archived in `/Users/Shared/zeo-rodadmin-keys-archive/`.
  - **Key-only login as `rodadmin` works.**
  - **A-2 OK:**
    - home 700, and `rodbot` can't read or write the home, the shell files or `.ssh`;
    - one key;
    - the login-shell PATH is `/usr/bin:/bin:/usr/sbin:/sbin`;
    - FileVault users are `rodbot` and `rodadmin`;
    - `admin` holds root, rodbot, _mbsetupuser and rodadmin.
- **ZEO-RT's live read** (`stepA-2-zeort-live-read.txt`): `/Users/rodadmin` is 700, and `rodbot` can't list it.
- **A-3 is posted self-contained** (#729 comment 5843001831), run as `rodadmin`, with a spare `rodadmin` session kept open. It installs `sudoers.d/zeo-secure-path`, checked by visudo, and removes `rodbot` from `admin`.
- **From here, every root step is written for `ssh rodadmin@mac-mini`.**

## Update, 04:12Z: A-3 v1 stopped safely; v2 posted

- **What v1 did** (`stepA-3-v1-readback-operator.txt`, #729 comment 5843020964): run by `rodadmin`, it stopped with `/private/etc/sudoers.d/colima: bad permissions, should be mode 0440` and `STOP: visudo refused the file; nothing changed`.
  - The whole-configuration `visudo -c` fails on colima's own file, which is `root:wheel 0644`.
  - ZEO-RT's live read shows nothing changed: `sudoers.d` holds only `colima`, and `rodbot` is still in `admin`.
- **Why colima's file is left as it is.** Colima reads it as `rodbot` to decide whether its network setup is installed. If it became unreadable, colima would try to reinstall it with `sudo`, which `rodbot` won't have after A-3. `sudo` itself accepts 0644, since the `%staff` rules are active today.
- **What v2 changes** (`stepA-3-rodbot-leaves-admin.sh.txt`; v1 is kept as `.v1-as-run`):
  - it checks only the new file (`visudo -cf`);
  - it installs the file from a dot-prefixed temporary file in the root-only `sudoers.d`;
  - it then requires `sudo -l -U rodadmin` to still show `(ALL) ALL` and the `secure_path` (either colon form), or it takes the file back out and stops.
- **Posted self-contained** (#729 comment 5843028442).

## Update, 04:15Z: A-3 stands; the operator's own admin account is complete

- **The operator's readback** (`stepA-3-readback-operator.txt`, #729 comment 5843037889):
  - `zeo-secure-path` is installed, and `sudo` still works with it;
  - `rodbot` is removed from `admin`, which now holds root, `_mbsetupuser` and `rodadmin`;
  - `rodbot`'s rules are the six colima `%staff` lines only;
  - the last line is `STEP A-3 OK`.
- **ZEO-RT's live read** (`stepA-3-zeort-live-read.txt`, 04:09Z, from its seat pane as `rodbot`) confirms it:
  - `rodbot` is not in `admin`, and `sudo -n true` wants a password;
  - `secure_path=/usr/bin\:/bin\:/usr/sbin\:/sbin` is in effect;
  - all 7 CI jobs are running, and so is the operator runtime (`runs = 2`, unchanged);
  - the colima VM's host agent is up.
- **The finding's ruling (A) is carried out:**
  - the seats' account has no general `sudo`;
  - every `sudo` uses a fixed system PATH;
  - the operator's privileged steps run from `rodadmin`, whose home, shell files and keys no seat can read or write.
- **Still open:** which machine the `aFhw…` key belongs to. It is in `rodbot`'s `authorized_keys` and on the GitHub account.
