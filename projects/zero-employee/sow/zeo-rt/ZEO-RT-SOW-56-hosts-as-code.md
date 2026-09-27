---
sow: zeo-rt
rev: bd
n: 56
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
supersedes: bc
requested_by: "operator, 2026-09-26 ~14:10Z: 'all that machine configuration that you've been doing must also have a way to be repeated, what if we get a new device or we want to repeat or roll back? all that exists only scattered on the github issue with copy paste commands where it is unclear what is current, what is old, etc. A successor in your seat will also be totally lost'"
status: RULING-REQUESTED
done_when: "every host change ZEO-RT made (matormini, eng-uk-0006) is a versioned item in zero-employee with apply, check and undo; `zeo host check <host>` shows each host matches its manifest; the per-host index says what is current; #729 posts link to a commit instead of carrying scripts"
restaufwand: "the elders' ruling; PR 1 (manifests for both hosts, back-filled, and read-only `zeo host check`), about half a day; PR 2 (apply and undo per item, from the reviewed scripts); PR 3 (tomorrow's drive fix as items, after it runs)"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 555f7600
last_head_work_repo: f1cb9bdd
issue_first: true
next_three_acts:
  - "elders: rule on the design (§2) and the order (§4)"
  - "ZEO-RT: PR 1, the manifests and read-only `zeo host check`"
  - "ZEO-RT: until then, a per-host index in the records (§3), so nothing depends on scrolling #729"
ledger:
  - claim: host-changes-inventory
    state: FINDING
    commit: zero-employee@f1cb9bdd
    check: "SOW-50..55 evidence: 21 operator step scripts for matormini and eng-uk-0006, with 4 superseded versions (zd1 v1, A-1b's key, A-3 v1, step 2c-ii's readback), each only findable through #729"
---

# ZEO-RT-SOW-56: host configuration as code — repeatable, checkable, reversible

## 1. The problem, stated plainly

**Everything is in #729 and nowhere else.** Since 2026-09-25, ZEO-RT has changed two machines through about 21 pasted steps. On matormini:
- the `zeo-gateway` and `zeo-runtime` users, and the `zeo-seats` group;
- the two door folders, the root-owned program, and the runtime's LaunchDaemon;
- the records copy and its deploy key;
- `rodadmin`, `rodbot` out of `admin`, and `sudo`'s safe PATH;
- the Public share removed.

On the MacBook: `zeodev`, the launcher copy, and ZEO-RT's seat.

The scripts sit in SOW evidence folders, but **the only index is the issue thread**. Some are superseded (Z-1 v1, A-1b's wrong key, A-3 v1, 2c-ii's first readback). So:

- **a new device** can't be set up without reading the thread;
- **a rollback** means finding each undo by hand;
- **nobody can check whether a machine still matches** what was ruled;
- **a successor in this seat would be lost.**

This breaks the operator's standing rule: operations go into versioned `zeo` commands, not scripts.

## 2. The design: a manifest per host, and one command

1. **`hosts/<host>.json` in zero-employee, the desired state.**
   - It is a list of **items**, each with an id, the ruling that allows it, and its parameters. For example:
     - `user zeo-runtime uid=451 shell=/usr/bin/false home=root:755`;
     - `dir /private/var/zeo-seat zeo-runtime:zeo-seats 750`;
     - `program /usr/local/libexec/zeo/zeo sha256=… requirement=…`;
     - `daemon org.zeroemployee.zeo.operator args=[…]`;
     - `group-member rodbot admin absent`;
     - `sudoers secure_path`;
     - `share-points none`;
     - `volume AIPEMedia1 owners=enabled top=rodbot:staff:750`.
   - It is reviewed and merged like code, so **git history is the change log, and a revert is the rollback plan.**
2. **`zeo host check <host>`, read-only.**
   - For every item it prints `ok`, `differs: …` or `missing`.
   - Most items can be read as `rodbot`; the operator runs the rest as `rodadmin`.
   - The item checks **are** today's readbacks (r3 §7 items 1–14, r4 10–12, R-37 amendment 1 §3.9), written once in Go and tested.
   - It answers "does this machine match what was ruled?" at any time, for the operator, a successor, or a new device.
3. **`zeo host apply <host> --item <id>` and `zeo host undo <host> --item <id>`.**
   - Run by the operator as root, from the root-owned program (`sudo /usr/local/libexec/zeo/zeo host apply …`).
   - **One item at a time, idempotent, and read back after.** The item code is the reviewed script's logic moved into Go, with tests.
   - Undo archives and never deletes (the standing rule).
   - A new device is `zeo host check` (everything `missing`), then `apply`, item by item, in the manifest's order.
4. **What stays the operator's, and says so:**
   - creating an account in System Settings (A-1);
   - GitHub acts (deploy keys, tokens);
   - `/login`.

   These are **manual items**: the manifest lists them, `check` verifies them, and `apply` prints the exact instruction instead of acting.
5. **The boundary with R-38's provisioner.** The provisioner makes *actors*: a user per stream, with its seat. `zeo host` makes the *host's* services and hardening. They share the item library, so an actor's user is the same item kind as `zeo-runtime`.

## 3. Until the command exists: a per-host index, today

`records/zeo-rt` gets `projects/zero-employee/hosts/matormini.md` and `hosts/eng-uk-0006.md`. Each lists every change on that host:

| item | ruling | state (applied, pending, superseded) | when | the script (a repo link to one commit, with its sha256) | the readback evidence | the undo |
|---|---|---|---|---|---|---|

This is **the one current place**: superseded versions are marked, and #729 posts point to it. It is the successor's entry point, with the latest HELD SOW.

## 4. Order (each a gated PR, after the ruling)

1. **PR 1:**
   - the manifests for both hosts, back-filled from what is applied;
   - read-only `zeo host check`;
   - tests.

   Its acceptance test: `check` shows `ok` for every applied item on both hosts, and `missing` for the drive items until tomorrow.
2. **PR 2:** `apply` and `undo` per item, moving the reviewed scripts' logic into Go. They are **checked against the live hosts with `check` only.** Nothing already applied is re-run.
3. **PR 3:** the drive fix (D-0 to D-8) as items, written after it runs tomorrow from the scripts the elders read. The same for the MacBook's Z-steps.

**Tomorrow's move and drive fix still run from the reviewed scripts,** since there isn't time to build and gate the command before 21:00 London. They are recorded in §3's index as they run, and PR 3 turns them into items afterwards.

**Rulings asked:**
- approve the design (§2);
- approve the index as the interim (§3);
- approve the order (§4).

## Update, 14:45Z: code shipped today

The operator asked, twice, where the PRs were. ZEO-RT had produced no PR for about 14 hours after #167, spending the time on host steps, design memos and records. Rule taken: while waiting on rulings, ship allowed code as gated PRs (memory "ship PRs while waiting").

| PR | What | State |
|---|---|---|
| [#168](https://github.com/rodriveracom/zero-employee/pull/168) | large-file guard in `make verify` (r4 §2) | **merged** 14:17Z (`baeb3eae`); CI green on the merge commit; the deploy follows |
| [#169](https://github.com/rodriveracom/zero-employee/pull/169) | `zeo host check` plus `hosts/*.json` (this SOW, §2 item 2, read-only) | open, gate PASSED on `ba317d78`; live on matormini: 20 ok, 3 needs-root, 2 manual |
| [#170](https://github.com/rodriveracom/zero-employee/pull/170) | stacked on #169: `config-line`, `http` and `vm-running` kinds; sshd, Woodpecker, CI VMs and jobs in the manifest | open, gate PASSED on `279afceb`; live: 35 ok, 3 needs-root, 2 manual |
| (gating) | `zeo check secrets`: r6 §2.2's scan before a note or conversation leaves its host, reusing `archiveaudit`'s detectors; classes and counts only | gate running on `23d44bc5`; on ZEO-RT's own notes it found nothing |

**Built before the ruling:** #169 and #170 are the read-only part of this SOW's design, §2 item 2. `apply` and `undo` wait for the ruling.

## Update, 15:00Z: #169 and #170 merged; #171 open; the 5 unpaused checkouts, accounted for

- **The operator merged** #170 into #169's branch, then #169, so `main` is at `cabcbd63`.
- **#171** (`zeo check secrets`) is open, and its gate PASSED on `23d44bc5`.
- **Early merges aren't deployed.** #168 and #169 were merged while `ci/zeo/runtime` on their PR heads was still `in_progress`. The controller logged `deployable … head=baeb3eae outcome=check_not_green_on_exact_head` (14:49:49Z), so self-deploy doesn't deploy them (R-31). Nothing is lost: the next PR merged after a green check deploys `main` with them included. The operator has been asked to merge after the green check (#729).
- **`zeo checkouts status`** (gating as #172) was run on ZEO-RT's 43 checkouts under `~/code/zeroemployeeorg`. Five are not paused:

| Checkout | Why it isn't paused | What it is |
|---|---|---|
| `zero-employee-architect-reliability-20260916` | `codex/…` branch, 3 commits on no remote | another stream's work (Codex), not ZEO-RT's; reported, not touched |
| `zero-employee-pr132-native-source-bound` | `codex/…` branch, 1 commit on no remote | another stream's work; reported, not touched |
| `zero-employee-r27-fleet-mirror-20260923` | 1 commit ahead of `origin/main` | `git cherry` shows it already on `main` in another form: saved |
| `zero-employee-r27-transport-retry-20260923` | 1 commit ahead: `f3940157` "Retry one transient discovery failure before holding (R-27a)" | never merged as its own PR. R-28a's "transport never holds" (`TestServerTransportNeverHolds`, on `main`) is the stricter rule that most likely replaced it. **Likely superseded, not proven** |
| `zero-employee-pr138-trial-20260923` | detached, 20 staged files | a trial combination of the r27/r28 PRs, all merged since: nothing unique |

Nothing is deleted. These worktrees stay until the operator decides.

## Update, 15:10Z: #172 open; retiring the last Python on matormini (`zeo-tmux-seats.py`)

- **#172** (`zeo checkouts status`) is open; its gate PASSED on `dfd58796`.
- **The finding** (the re-pin 2 follow-up, item 2, due since 2026-09-24): every interactive shell on matormini still runs Python.
  - `~/.zshrc` sources `~/.config/zeo-tmux-seats/activate.zsh`, which runs `~/.pyenv/…/python3 ~/.local/bin/zeo-tmux-seats.py shell-env` to give the tmux pane its seat's GitHub identity. The org carries no Python.
  - `internal/paneseat` (#156) already does the same verification in Go, but no `zeo` command called it.
- **The PR** (`a23b0558`, gating): `zeo seat pane-env` wires `paneseat.PaneEnv` to a command.
  - **Compared on this pane (seat `master`):** the same identity lines as the Python. It also writes the four git author lines `git-author-env-v1.zsh` sets today, and writes `ZEO_TMUX_GIT_TAIL`'s JSON without spaces. Both parse the same.
- **The switch, in order:**
  1. merge `pane-env`;
  2. **the operator installs the new signed build** at `/usr/local/libexec/zeo/zeo` (a step like 2b, pinned by sha256). It restarts the operator runtime, since KeepAlive brings it back;
  3. `activate.zsh` calls `/usr/local/libexec/zeo/zeo seat pane-env`, a root-owned program no seat can alter, instead of Python;
  4. the Python script moves to an archive.

  Each step gets a row in `hosts/matormini.md`, and `zeo host check`'s manifest pins the new program's sha256.

## Update, 15:25Z: #171 merged; #173 open; #172 re-gating after a conflict; a host-check fix found by a real-macOS test

- **#171** (`zeo check secrets`) was merged at 15:09Z, after the operator merged `main` into it (`fef0bd63`).
- **#173** (`zeo seat pane-env`) is open; its gate PASSED on `a23b0558`. `TestPaneEnvGivesTheVerifiedSeatItsIdentity` passed 5 of 5, and `TestPaneEnvFailsClosed` passed all 55 of its runs.
- **#172** conflicted with #169 in `cmd/zeo/migrated.go`, where both added a command case at the same line. It is resolved by keeping both and merging with `main` at `407fab23`, as `3dfd55c2`. The new head is in the gate, and a PR comment asks the operator not to merge until it's published.
- **`875797e3`** (next in the gate): a macOS-only test, `TestLocalReadsThisMac`, read real records and found two dscl misreads in #169:
  - a missing attribute read as the literal word `IsHidden`;
  - multi-valued attributes, such as root's two home paths, ran together.

  Records are now read with `dscl -plist`, and XML-decoded. matormini still reads 35 ok, 3 needs-root, 2 manual.
- **A sequencing note for retiring the Python.** Installing the new `zeo` build at `/usr/local/libexec/zeo/zeo` needs **deploy-watch's signed build** of a commit that contains #173 (r4 §3.3). deploy-watch builds only a **deployable** merge, meaning one merged after a green check on its exact head. The last deployable commit is still `f1cb9bdd`: #168, #169 and #171 were merged before their heads were green.
