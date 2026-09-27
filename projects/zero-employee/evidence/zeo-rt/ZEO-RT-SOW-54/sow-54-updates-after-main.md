# ZEO-RT-SOW-54, updates after it reached org main

These updates were first appended to `sow/zeo-rt/ZEO-RT-SOW-54-r6-zeodev-setup.md` after that file had merged to `main`. They are filed here as a new file, and the SOW is restored to its merged bytes (add-only records; operator decision A, 2026-09-27). The text is unchanged.


## Update, 05:20Z: ZEO-LEDGER verified the fix

- **What ZEO-LEDGER checked** (SOW-32, `records/zeo-ledger@bf2b6e00`): `records/zeo-rt@3abe3acd` against `main` `8e4a66b5`.
  - 225 files changed, all of them additions;
  - `ZEO-RT-SOW-36/SHA256SUMS` is byte-identical to `main`, and `SHA256SUMS-2` verifies;
  - the lane, the other sums, credentials and size all pass.
- **When it merges:** #743 had already merged without this branch, so it goes into the next integration. That is tomorrow's by default, or a same-day `-2` if the operator asks (#734 comment 5843375124).

## Update, 05:30Z: Z-1 (v2) passed; `zeodev` exists; Z-3a, a read-only probe, written

- **The operator's run** (`zd1-v2-readback-operator.txt`): he copied the script by `scp` after checking its sha256 on the iMac, checked it again on the MacBook, and ran `sudo bash zd1-account-v2.sh` (05:20:36Z). It created `zeodev`:
  - 505/505, zsh, hidden, password `*`;
  - its only group giving rights is `com.apple.access_ssh`, and it is in no Pomar group;
  - home and `.ssh` 700, and `.ssh` holds only `authorized_keys`, with the iMac RSA key `I/Ad9…`;
  - it can list none of `/Users/rodbot`, `/Users/zeobuild`, `/Users/riverar` or `/private/var/pomar`.
- **The iMac login check passed:** `ssh zeodev@100.125.183.112 whoami` printed `zeodev` (r7 §3).
- **The one `NOT OK: sudo` was ZEO-RT's defect, in the readback.** `$(… 2>&1 >/dev/null && echo SUCCEEDS || echo fails)` captured sudo's message together with `fails`, so the comparison could never match. The line above it shows sudo refused, which is the pass condition. **The operator and the elders record Z-1 as passed, and it is not run again.**
  - From Z-3 on, checks test exit status only (`if … >/dev/null 2>&1; then`).
  - Disk is read from `/System/Volumes/Data`. `/` is the sealed system volume, and it showed 4%.
- **From the readback:**
  - the MacBook's LAN address is 10.136.146.104;
  - `zeodev` is in `com.apple.sharepoint.group.1`–`.4`, which suggests the MacBook has network share points (Z-3a lists them for the operator);
  - **no zclaude launcher was found** in the four places Z-1 looked.
- **The launcher.** POMAR's records show it at `/Users/rodbot/zeo/bin/zclaude`, run as `/bin/sh … zclaude <stream> <worktree> <seat> [claude args]` (`POMAR-SOW-04/resume-and-tailnet/host-reads.txt`). It sits in `rodbot`'s home, which `zeodev` can't read.
- **Z-3a** (`zd3a-probe.sh`, sha256 `41cae13b8ff3ffa8d10dc3702450fc47f5547c1b0afd176584f38b21b42fc623`) is read-only, run by `sudo`. It prints:
  - that launcher's sha256 and full text, so Z-3 is written from it (R-39 §3.5);
  - whether `zeodev` can run claude, gh, tmux, go, git and make;
  - the data volume's fill;
  - the MacBook's share points.

## Update, 05:40Z: Z-3a read; Z-3 and Z-5 written, Z-4 planned, all for the elders to read

**Z-3a's output** (`zd3a-probe-output-operator.txt`, #729 comment 5843523555):
- **Pomar's launcher, `/Users/rodbot/zeo/bin/zclaude`:**
  - `rodbot:staff 755`, 2273 bytes, sha256 `d8647736…6ebc`;
  - zclaude-mbp v2, fully generic: it uses `$HOME/zeo/{run,tmp}` and the seat folder `$HOME/.config/zeo-seats/<seat>` as `GH_CONFIG_DIR`;
  - it refuses a non-git folder or a second live session, and runs `claude --permission-mode auto`.
- **The tools:** `zeodev` can run claude 2.1.280, gh 2.96.0, tmux 3.7c, go 1.27.0, git and make. `/opt/homebrew` is `riverar:admin 755`.
- **The data volume:** 64% used, 331 GiB free.
- **Share points:** four Public-folder shares (Security Team, `rodbot`, `zeobuild`, Rod Rivera), but **File Sharing (smbd) is not loaded**, so none is reachable today. They are the operator's call.

**Z-3** (`zd3-seat.sh`, sha256 `79c7a8ee089918a1cfd4ca40b6529710cee5cc1129e851aeb3e26ddbf9db1252`; undo `zd3-undo.sh`, `a0170052…a769b`). Run by `riverar` with `sudo`, interactively:
1. **The launcher:** `/usr/local/bin/zclaude-mbp`, a root-owned `755` copy of zclaude-mbp v2, installed only if the source still hashes to `d8647736…`. So no stream in `zeodev` can change it. It checks first that `/usr` and `/usr/local` are root's and not group- or world-writable.
2. **The seat:** `~zeodev/.config/zeo-seats/matorclawson-rodriveracom` (700).
   - The token `zeodev-mbp-interim` is read at a hidden prompt from `/dev/tty`, checked to be `ghp_…`, and passed once on stdin (never on a command line) to `gh auth login … --with-token --insecure-storage`, as `zeodev`, with that folder as `GH_CONFIG_DIR`.
   - Then the variable is cleared, and `gh auth setup-git` runs.
3. **The checkouts,** cloned as `zeodev` over HTTPS:
   - `zero-employee` at `main`, committing as Mator Clawson;
   - `org-zeo-rt` at `records/zeo-rt`, committing as `matorclawson`'s noreply address;

   both as on matormini.
4. **The disk:** `/System/Volumes/Data` is read before and after, and the step stops at 85% or above.
5. **The readback:**
   - the launcher's sha256 and owner;
   - the seat folder's files and modes;
   - `gh api user` must answer `matorclawson`;
   - the token's scopes, from the `X-OAuth-Scopes` header, which should be `repo`;
   - each checkout's branch and head.

   **Every check tests exit status only.**
6. **The undo** moves the seat, the checkouts and the launcher to `/Users/Shared/zeodev-archive/`. The operator revokes the token on GitHub.

**Z-4 (the operator):**
1. Run `ssh -t zeodev@…`, then `claude`, then `/login` (open the URL on the iMac, paste the code back), then `/exit`.
2. Z-5 then reports where the sign-in landed.
3. **If Claude Code says it needs a keychain, or refuses, stop and report. No password is added (r7 §4).**

**Z-5** (`zd5-readback.sh`, sha256 `d45bb1d5346a9cb14a1a5e0f9a71b2ce289ceade8f2625f735ac497eee2e321b`). Run **as `zeodev`**, with no sudo, it checks R-37 amendment 1 §3.9:
- `sudo -n true` fails;
- it can't list `rodbot`'s, `zeobuild`'s or `riverar`'s home, or `/private/var/pomar`;
- it is in no pomar, admin, staff or wheel group;
- the seat's `gh api user` is `matorclawson`;
- tmux starts, and `claude --version` answers within 20 s;
- it shows where Claude's sign-in is stored;
- the launcher refuses a non-git folder;
- it reads the checkouts and the disk.

## Update, 05:50Z: ZEOAPP's contract additions reviewed (ZEOAPP-SOW-14 §5)

ZEOAPP asked for corrections before the elders rule (`records/zeoapp@68333c81`). ZEO-RT's review is on #740 (comment 5843610540), and ZEOAPP has been sent it.

**The shapes are accepted, with four corrections:**
1. **No GitHub read identity exists for `zeo-runtime`** (only r5's one-repo deploy key). So the fields derived from PRs and CI are `unavailable: "no_read_identity"` until the elders name one: an R-36 read App, or an interim read-only token.
2. **The runtime can't run `git` in seats' checkouts** (r4 and r5 wall it out). Seats report through a new `seat.sock` method, `work.report`, marked claimed.
3. **Seats are known only by what they report:** a `seat.heartbeat` on `seat.sock` gives state, `last_output_at` and `stuck`, all claimed.
4. **There is one runtime, on matormini,** so MacBook rows wait for SOW-53 §6.

**Agreed:** `needs.list`, `intake.*`, and the session protocol's shape (`operator.sock` only; the session host admits `zeo-runtime`'s UID only).

**Proposed build order:**
1. `seat.heartbeat` and `work.report`;
2. `seats.list` and `intake.*`;
3. `work.get` and `needs.list`;
4. the GitHub fields, after the ruling;
5. the session host, with R-38.

## Update, 13:45Z: ZEO-RT's pilot move for tomorrow, as steps M-0 to M-3 (for the elders to read)

**What the move must carry, and how:**
- **Code and records:** through GitHub.
- **Where ZEO-RT resumes:** from its HELD SOW (r6 §2.2).
- **No transcript is copied** (r7 §2).
- **Two things git doesn't carry:**
  - **ZEO-RT's Claude Code settings.** `.claude/` is git-ignored. So M-0 writes them into the MacBook clone:
    - the same deny rules as matormini;
    - allow rules only for that host's paths;
    - **no `launchctl`, and a `sudo` deny,** because the MacBook is Pomar's host;
    - a deny on reading `~/.config/zeo-seats/**`, where the token lives;
    - the `git stash` guard hook.
  - **ZEO-RT's working memory.** It lives in `rodbot`'s `~/.claude/projects/…/memory/` (18 files), keyed by the folder path, so the new session won't see it.
    - At the pause, the memory files are secret-scanned with r6 §2.2's patterns (the scan passes today) and copied **into SOW-56's evidence, through git**. The new session reads them there.
    - Nothing is pulled from matormini.

**One setting to note.** matormini's `.claude/settings.json` pins `"model": "sonnet"`, and Pomar's launcher passes no model. So M-0's `settings.json` leaves the model out, and M-2 passes `--model` explicitly. **The operator chooses which one;** ZEO-RT runs on Opus today.

**The steps:**

| Step | Who, where | What |
|---|---|---|
| M-0 | operator, as `zeodev` on the MacBook, after Z-5 | `stepM0-zeort-settings.sh.txt`: writes the two settings files (valid JSON, 600, still git-ignored); checks `jq` for the hook |
| M-1 | ZEO-RT, on matormini, 21:00 London | the committed pause: it finishes its act, stops its watchers, pushes everything, and files **SOW-56 (HELD)** with every checkout's head, the open items, the next act and the memory copy. It posts "ready to move" with the SOW link. The operator then ends ZEO-RT's matormini session, for one active location |
| M-2 | operator, on the MacBook, as `zeodev` | runs `tmux new -s zeo-rt`, then `zclaude-mbp zeo-rt ~/code/zeroemployeeorg/zero-employee matorclawson-rodriveracom --model <chosen>`, then pastes the first message (below) |
| M-3 | ZEO-RT, on the MacBook | confirms every head from live reads, and posts "live on the MacBook" to #729, then goes on with SOW-56's next act, which is to follow the drive fix |

**The first message for M-2** (the operator pastes it into the new session):

> You are ZEO-RT, the zero-employee runtime stream, now on the MacBook Pro (eng-uk-0006) as zeodev, moved as the pilot under the elders' ruling r6. Resume from your SOW chain, not from memory: read the latest SOW on records/zeo-rt (SOW-56, HELD) in ~/code/zeroemployeeorg/org-zeo-rt, and the memory copy in its evidence folder. Confirm every head from live reads, post to issue #729 that you are live on the MacBook, then continue with SOW-56's next act.

## Update, 13:55Z: the model for the MacBook

- **The operator:** "we are using opus 5.5 throughout all our seats currently".
- **So M-2's launch line passes `--model 'claude-opus-5-5[1m]'`,** the exact ID ZEO-RT runs on today (Opus 5.5, 1M context). It is quoted, because zsh would otherwise read the brackets as a pattern.
