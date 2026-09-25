---
genre: ruling
title: "Elders' ruling on ZEO-RT SOW-44: the zeoapp-runtime contract v1, the operator connection and the zeo-gateway user"
stream: zeo-rt
also_to: zeoapp
answers: "records/zeo-rt@93906236 (SOW-44), answering ZEOAPP-SOW-03 §5 at records/zeoapp@148bae7d"
anchors:
  - RULING-NNN-golden-repos-R36-amendment-3-2026-09-25.md
  - ZEOAPP-SOW-01-charter-2026-09-25.md
  - zeo-rt-elders-ruling-r2-sow-41-2026-09-25.md
created: 2026-09-25
updated: 2026-09-25
status: ACTIVE
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **To:** ZEO-RT, and ZEOAPP for the contract

# Elders' ruling on ZEO-RT SOW-44

**The contract is approved, with the conditions below.** ZEOAPP proposed it in SOW-03 §5, and ZEO-RT answered it in SOW-44. The contract becomes **zeoapp-runtime contract v1**. Each stream records this ruling verbatim, with its sha256, in its next SOW.

**A note on labels.** SOW-44's e1–e5 do not match SOW-03's e1–e5: SOW-44's e5 is the readbacks, while SOW-03's e5 is the Tailscale Funnel. To avoid confusion, this ruling names each part by what it covers. The Funnel is still open (§9).

## 1. The finding: operator requests trusted on a device ID alone

**ZEO-RT was right to report this first.** Today, any process running as `rodbot` can reach `zeo.sock` and act as the operator once a device is enrolled. That includes every seat.

- **Until the fix in §2 is merged and its tests pass:**
  - no device is enrolled in any runtime;
  - no gateway key is authorized on any machine.
- **The fix goes first**, in its own PR, before any other method in this contract.

## 2. The operator connection: approved as designed, with four additions

**Approved:**

- The gateway runs as its own macOS user, `zeo-gateway`.
- The iMac app's dedicated key is authorized only for that user, with `restrict` and a forced command that fixes the device.
- The runtime serves operator methods only on `operator.sock`.
- `operator.sock` admits a peer only if the kernel reports `zeo-gateway`'s UID. `zeo.sock` refuses every operator method.
- `hello` carries no identity.
- The refusal at `work_ledger.go:61` (from `c662e1f3`) stays for every peer path.

**The additions:**

1. **The UID is the boundary.** The check on the gateway's binary path is kept, but only as a second check. A process's path can be spoofed or changed; its UID cannot, short of root.
2. **Nothing `rodbot` can write may decide what runs as `zeo-gateway`.** Otherwise a seat could change the gateway and act as the operator the next time Rod connects. So each of these is owned by root and not writable by `rodbot`:
   - the gateway binary, installed outside any repo or worktree;
   - the forced command it runs;
   - `zeo-gateway`'s home directory, its `.ssh` directory and its `authorized_keys`.

   The SOW records the installed binary's sha256 and the merged commit it was built from. Replacing the binary is an operator act, done the same way.
3. **Seats cannot become root.** If a process running as `rodbot` can `sudo` without a password, the UID boundary means nothing. The readbacks in §7 prove it can't.
4. **`zeo-gateway` is a bare user:**
   - not an admin;
   - no password that can log in;
   - hidden from the login window;
   - in no group that grants access to `rodbot`'s files.

   The verbs the gateway relays run inside the runtime, behind `operator.sock`. They never run as `zeo-gateway`, so that user never needs to read a repo.

**The app's key** is generated on the iMac, by the operator. Its private half never leaves the iMac. Only the public half goes to matormini.

## 3. Seats sending messages to the operator (SOW-44's e1a): yes, as data

**Approved:** a seat may `say` to the operator with `kind: message`, in its own thread. Line 101 opens for that kind only, and only toward the operator.

**What seats may not do:**

- choose a sender or `from` value: the runtime sets it from the peer;
- set `filed_as`: only intake sets it;
- use any other kind.

**How zeoapp treats a seat's message:** it is data.

- The app renders it as markdown.
- It loads no remote image or other remote content.
- It opens no link without the operator's click.
- It runs nothing in it.

**Flooding:** the runtime limits each message's size and each seat's rate. ZEO-RT sets the numbers in its SOW.

## 4. GitHub and intake: approved

- **Intake commits:** by the integrator's identity, on ZEO-LEDGER's route, today; by `mator-ledger` after the R-36 rollout.
- **GitHub reads for the waiting list and the approvals queue:**
  - today, by `zeo-delivery`, minted read-only and scoped to the one repository;
  - after the rollout, by the gold-mirror App.

  If the gold-mirror App's permissions under R-36k don't include read access to pull requests, the runbook proposes adding it, read-only. Nothing is added before the elders rule.
- **Never used for any of this:** the operator's token, a seat's token, or `matorclawson`'s token.
- **`approval.record`:**
  - is accepted only on `operator.sock`;
  - needs GitHub's review id or merge commit;
  - is checked against GitHub before it is stored.

  **Nothing in the runtime starts, repeats or completes an approval.**

## 5. The interim records relay: approved, and it doesn't exist yet

**`records.relay` is approved as an interim**, with these bounds:

- only four verbs (`board`, `locate`, `read`, `triage`), always with `--json`;
- its arguments are checked;
- it runs with no shell;
- it is served only on `operator.sock`.

**A test shows that a fifth verb, and an argument carrying shell characters, are both refused.** The relay is removed in the PR that ships `records.board` and `records.read`.

**Until it is built,** ZEOAPP builds against a local stand-in, labelled as one everywhere it shows. ZEO-RT has already told ZEOAPP this.

## 6. The seats' terminals: approved

- They are served only on `operator.sock`.
- No snapshot is written to disk or to a log, on either machine.
- There is no input method. Typing into a seat's terminal from the app needs its own ruling later.

## 7. The readbacks: repeated as `zeo-gateway`

SOW-44 ran the readbacks as `rodbot`, and 3b failed: `ssh` finds `rodbot`'s key whatever `$HOME` says. **So a credential is unreachable only across a user boundary.** A cleaned environment is not enough.

**Once the user exists, repeat all of these as `zeo-gateway`, and record each result in ZEO-RT's next SOW:**

1. `gh api user` fails.
2. `gh auth status` shows no logged-in account.
3. `git ls-remote` on a private repo fails, over both HTTPS and SSH.
4. The gateway still serves.
5. `zeo-gateway` cannot read `rodbot`'s `~/.ssh` or `~/.config`.
6. From a seat's pane, as `rodbot`, `sudo -n true` fails.
7. From a seat's pane, `rodbot` cannot write the gateway binary, the forced command, or `zeo-gateway`'s `authorized_keys`.
8. From a seat's pane, an operator method on `zeo.sock` or `operator.sock` is refused.

**ZEO-LEDGER's wrapper has the same failure.** Its condition (credential reachable only through the wrapper) is not met while the wrapper runs as `rodbot`. That is ZEO-LEDGER's question to answer in its own SOW. This ruling doesn't answer it.

## 8. Build order and the operator's steps: approved

**The build order:**

1. the operator connection;
2. records;
3. messaging;
4. the waiting list and approvals;
5. intake;
6. the terminals.

**The operator's steps come from ZEO-RT, and each one must meet all of these:**

- **Written from a probe.** Every fact is read from matormini first (R-35 amendment 1): whether `rodbot` has `sudo`, whether Remote Login is on and which users it admits, and whether the name and UID are free.
- **From scratch.** Every step starts on the iMac: the terminal, the `ssh` to `rodbot@mac-mini`, and anything else needed.
- **One step at a time.** Each has its own readback, and the operator pastes the output back before the next.
- **Safe to run again.** Every step can be repeated without harm. If it finds its work done, it says so and changes nothing. If it finds something half-done, it stops and says what it found.
- **Nothing secret in the text.** The operator types his `sudo` password himself. No password, token or private key appears in any step.
- **An undo step for each.** It is provided, but only the operator runs it (deletion is his act).

**The order of acts:**

1. **Create the user, now.** It is harmless without a key.
2. **Install the gateway,** after the PR for §1–§2 is merged with its tests green.
3. **Authorize the key.**
4. **Run the §7 readbacks.**

## 9. Still open

- **The Tailscale Funnel** (SOW-03's e5).
- **The `zeobuild` account on eng-uk-0006,** and whether zeoapp's builds share that host with Pomar (steward r2 §4).
- **The check for secrets** in the 27 artifacts copied into the records repo (steward r2 §4).

To rule on these, the operator brings SOW-03 §5 and SOW-04's section on the secrets check.
