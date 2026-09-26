---
sow: zeo-rt
rev: bb
n: 54
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
supersedes: ba
requested_by: "operator, 2026-09-26 ~04:40Z: 'Elders' ruling r6 on SOW-53, sha256 aec8132d…9964, is attached with R-37 amendment 1 (a5599b0f…b028) and R-39 (c7d13a85…f5d0), which you hadn't read. Record all three verbatim. Post zeodev's setup today, in r16 form, from the MacBook check, including a dedicated move key. The elders review it before the operator runs anything. Tomorrow you move first as the pilot. Resume from your HELD SOW, and copy a transcript only after the secret scan.'"
status: RULING-REQUESTED
done_when: "the elders have read Z-1; the operator has run it and ZEO-RT has checked its readback; Z-2 to Z-5 posted and read; zeodev passes R-37 amendment 1 §3.9's readbacks before the 2026-09-27 21:00Z move"
restaufwand: "elders' read of Z-1; operator runs Z-1 (1 min); ZEO-RT writes Z-2..Z-5 from its readback; operator runs them (token, /login); readbacks"
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 85f3875b
last_head_work_repo: f1cb9bdd
issue_first: true
next_three_acts:
  - "elders: read Z-1 (zd1-account.sh, sha256 1ca81694…2a96) before the operator runs it"
  - "operator: run Z-1 on the MacBook; decide the aFhw… key (r6 §1)"
  - "ZEO-RT: Z-2 (move key on matormini), Z-3 (seat folder, token, checkouts, launcher), Z-4 (/login), Z-5 (readbacks), from Z-1's readback"
ledger:
  - claim: r6-r37a1-r39-recorded
    state: FINDING
    commit: zero-employee@f1cb9bdd
    check: "shasum -a 256: elders-ruling-r6-sow53-as-received.txt aec8132d…9964, R-37-amendment-1-as-received.txt a5599b0f…b028, R-39-as-received.txt c7d13a85…f5d0 — each equal to the operator's (bodies of #729 comments 5843203354, 5843206748, 5843208216 via gh api)"
  - claim: zeodev-z1-written
    state: PROGRESS
    commit: zero-employee@f1cb9bdd
    check: "zd1-account.sh sha256 1ca81694e4a6a4a489242f388d383b732b8748fceffdb72d9698fe07e2392a96: bash -n ok, ASCII only, ends in a newline; its iMac-key and matormini-host-key fingerprint checks pass run alone"
---

# ZEO-RT-SOW-54: rulings r6, R-37 amendment 1 and R-39 recorded; `zeodev`'s setup (Z-1) for the elders to read

## 0. Recorded, verbatim

| Document | File | sha256 |
|---|---|---|
| Elders' ruling r6 on SOW-53 | `elders-ruling-r6-sow53-as-received.txt` | `aec8132dde3788e61c24ab2f809928811a9a1a9b0cb4da070568ffce6feb9964` |
| R-37 amendment 1 | `R-37-amendment-1-as-received.txt` | `a5599b0face145dc1b3a434d55542fdde275b6f0c55eac5fa776f7ccd166b028` |
| R-39 | `R-39-as-received.txt` | `c7d13a85c5f4465e08bfd5211f0028260ac066b80b0e0276655334f6ac91f5d0` |

Each matches the operator's hash exactly. They are the bodies of #729 comments 5843203354, 5843206748 and 5843208216, fetched with `gh api`. POMAR's answer to R-38 §3.7 is kept as `pomar-answer-r38-3.7-on-729.txt`.

**The operator's words, 2026-09-26:** "we have pomar running on rodbot and also zeoapp does its builds there, but zeoapp zclaude runs here in matormini". So on the MacBook, `rodbot` is Pomar's (R-37 amendment 1 §2), and `zeobuild` is zeoapp's builds. The seats go to `zeodev`, as r6 §2.3 rules.

## 1. What r6 changes for ZEO-RT

- **The move tomorrow:**
  - ZEO-RT moves first, as the pilot;
  - the other seats pause, unless the operator chooses at 21:30 to move them;
  - a moved seat resumes **from its HELD SOW**;
  - a transcript is copied only as an aid, **after a secret scan**, over SSH, into `zeodev` with mode 600, and never into a repo.
- **The account:** `zeodev`, R-37 amendment 1's shared account, which doesn't exist yet. ZEO-RT writes its setup (this SOW), and the elders read it before anything runs.
- **GitHub:** one classic token, `zeodev-mbp-interim` (`repo` scope, 30 days), for `matorclawson`, for the repos `rodriveracom` owns. The operator creates it, and enters it at a hidden prompt into `gh` in the seat folder. Device flow is refused.
- **Claude Code:** the operator runs `/login` once inside `zeodev`.
- **A recommendation:** a dedicated **move key**, made in `zeodev` and restricted on matormini (`from=` the MacBook, no forwarding). Then remove `riverar`'s `aFhw…` key from `rodbot@matormini`, unless the operator uses it. The operator decides.

## 2. The setup, in r16 form (each script alone, carried by `pbpaste` and `scp`, checked by sha256 on the MacBook, one iMac line per step)

| Step | Where, as whom | What | State |
|---|---|---|---|
| **Z-1** | MacBook, `riverar` + sudo | the account `zeodev` (UID/GID 505, own group, hidden, `*`, zsh, home 700), the iMac key (RSA `I/Ad9…`), matormini's host key pinned (`2OOW15f6…JFI`), an SSH config entry `matormini` that only uses the move key, **the move key made as `zeodev`**, readbacks | **written: `zd1-account.sh`, sha256 `1ca81694…2a96`; undo `zd1-undo.sh`, `bf7f4ca0…ce0c`** |
| **Z-2** | matormini, `rodbot` (no sudo) | the move key's public half added to `rodbot`'s `authorized_keys` as `from="100.125.183.112,<LAN>",no-agent-forwarding,no-port-forwarding,no-X11-forwarding,no-pty`; readback from the MacBook that `ssh matormini true` works | after Z-1 (it needs the key and the LAN address Z-1 prints) |
| **Z-3** | MacBook, `riverar` + sudo | the seat folder `/Users/zeodev/seats/zeo-rt` (`gh` config, tmp); **the token at a hidden prompt** (r6 §3); the launcher zclaude-mbp v2 for `zeodev` (read from where Z-1 finds it); ZEO-RT's checkouts cloned (zero-employee; org records, `records/zeo-rt`); disk read against Pomar's 85% floor | after Z-1 |
| **Z-4** | MacBook, `zeodev` | the operator runs `/login` once in Claude Code (r6 §4) | after Z-3 |
| **Z-5** | MacBook, `zeodev` | R-37 amendment 1 §3.9's readbacks: `sudo -n true` fails; can't read `rodbot`'s, `zeobuild`'s home or `/private/var/pomar`; not in Pomar's socket group; the seat's `gh api user` = `matorclawson`; `tmux` and `claude` start | after Z-4 |

**Z-1's design choices, for the elders:**
- **UID/GID 505:** the next after the MacBook's 501–504, outside Pomar's 410–419 and the provisioner's 600–699.
- **Its own group, not `staff`,** so it can't read other users' `750` homes.
- **Shell `zsh`,** because Claude Code runs its tools through it. With password `*` it still can't sign in.
- **`com.apple.access_ssh`:** it joins only if the Mac limits SSH to that group.
- **Nothing of Pomar's is touched.**

## Update, 05:05Z: Z-1 posted for the elders; the run line was refused by ZEO-RT's permission guard

- **Posted in full for the elders to read** (#729 comment 5843255920): `zd1-account.sh` and its undo, with their sha256s and the Z-1 to Z-5 table.
- **Refused:** when ZEO-RT composed the r16 "iMac line" (wait for the clipboard, check the sha256, send over SSH, and run with `sudo` on the MacBook), its Claude Code auto-mode classifier denied the action. ZEO-RT does not route around a denial. So **no run line is posted.**
- **The operator's choice:**
  - (a) allow ZEO-RT to compose r16 run lines;
  - (b) copy the script to the MacBook by hand, check its sha256, run it with `sudo`, and paste the output.

  The elders' read comes first either way.
- **POMAR's full answer** (the operator relayed it) adds L2 fields to SOW-52 §7: class, image and package pins, lifetime (attempts or a session), network from a fixed set, copy-in and copy-out, credentials empty in a guest, and the boundary at Pomar's manager API. SOW-52 will be updated with them.

## Update, 05:10Z: elders' note r7 recorded; Z-1 v2; the Z-3 and Z-4 plan; ZEO-LEDGER's fix

**r7, verbatim:** `elders-note-r7-sow54-as-received.txt`, sha256 `a34ed9f905aa16db107086467a4c03c5ec6cbe335d6f36e98ebbdeba8f33acae`. It is the body of #729 comment 5843327119, and matches the operator's hash.

**What r7 decides:**
- Z-1 is accepted as written, except for the move key.
- **The move key comes out.** `zeodev` will hold several streams, and any of them could use a key that logs in as `rodbot@matormini`. r6 §1's recommendation is withdrawn, and Z-2 is dropped.
- **Copying a transcript waits** for `zeo stream move`'s push-into-inbox channel.
- **The guard stands:** the elders give the run line.
- **The iMac login check** goes into the readback.
- **Z-3** uses `gh`'s file storage, and **Z-4** stops if Claude Code needs a keychain.

**`zd1-account-v2.sh`,** a new file (v1 is kept as it was), sha256 `f424d4438cd2e10d0815b846c39bc84a7897944bad0ba47a9a9d01c7bd21d596`:
- **Removed from v1:** the move key, matormini's pinned host key, and the `matormini` SSH entry. The header says so.
- **Added:** the readback lists `~/.ssh`, and fails unless it holds only `authorized_keys`. The last line tells the operator to run `ssh zeodev@eng-uk-0006.tail29b7b0.ts.net whoami` from the iMac, which must print `zeodev` (r7 §3).
- **Everything else is byte-for-byte v1** (`diff` in the post).
- **Checks:** `bash -n` is clean, it is ASCII only, and it ends in a newline.

**`zd1-undo.sh` is unchanged** (r7 §5).

**Z-3, planned** (`zd3-seat.sh`, written after Z-1 runs, from its readback; MacBook, `riverar` + sudo):
1. **The seat folder:** `/Users/zeodev/seats/zeo-rt/` (`zeodev` 700), holding `gh/` (its `GH_CONFIG_DIR`) and `tmp/`.
2. **The token (r6 §3):**
   - the operator creates the classic token `zeodev-mbp-interim` (`repo` scope, 30 days, as `matorclawson`) in the browser;
   - the script reads it at a hidden prompt (`read -s`), and passes it once on stdin to `gh auth login --hostname github.com --with-token --insecure-storage`, run as `zeodev` with that `GH_CONFIG_DIR`;
   - it then clears the variable;
   - it checks first, from the MacBook's own `gh --help`, that `--insecure-storage` exists. ZEO-RT's guard refused reading `gh`'s sign-in help on matormini.
   - **Readback:** `hosts.yml` is `zeodev` 600; `gh api user --jq .login` answers `matorclawson` (R-37 amendment 1 §3.9).
3. **Git through that seat:** `gh auth setup-git` in the seat's config.
4. **The launcher:** zclaude-mbp v2, taken from where Z-1's readback finds it. If it isn't readable by `zeodev`, the operator installs a root-owned copy; nothing is written from memory (R-39 §3.5).
5. **ZEO-RT's checkouts,** cloned as `zeodev` over HTTPS: `rodriveracom/zero-employee`, and `rodriveracom/org-zeroemployeeorg` at `records/zeo-rt`.
6. **The disk:** read before and after, and it stops above Pomar's 85% floor.

**Z-4, planned** (the operator, as `zeodev`):
1. Run `ssh -t zeodev@eng-uk-0006.tail29b7b0.ts.net`, then `claude` in the seat folder, then `/login` (the headless flow: open the URL on the iMac, paste the code).
2. Then read where the sign-in landed. Per Claude Code's documentation it should be `~/.claude/.credentials.json`, 600, when no keychain is unlocked.
3. **If Claude Code reports that it needs a keychain, or refuses: stop and report.** No password is added to `zeodev` without a ruling (r7 §4).

**ZEO-LEDGER's fix (r7 §6)** is done at `34d7cdcf`:
- `ZEO-RT-SOW-36/SHA256SUMS` is restored byte-for-byte to `main`;
- the two new sums are in `SHA256SUMS-2`, and both verify;
- `git diff origin/main...records/zeo-rt -- projects/` now shows additions only;
- ZEO-LEDGER has been told.

From now on, a `SHA256SUMS` already on `main` is never regenerated; new sums go in a new file.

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
