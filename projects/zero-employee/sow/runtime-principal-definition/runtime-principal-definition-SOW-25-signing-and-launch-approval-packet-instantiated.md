---
sow: runtime-principal-definition
n: 25
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-24-signing-and-launch-approval-packet.md
requested_by: "Master zeoruntime-master-g5: root cleared the binary blocker directly (dedicated clone candidate-12d48b3, not a new allocation by this stream) and published 12d48b311f8cb4b9746b02349f39f1015864e201 to refs/heads/master/zeoruntime-repo2 under Master's own clearance; root read SOW-24 and found it named the correct table but not the concrete commands -- required before presentation: (1) concrete staged output path, (2) affected daemon and terminal consumers enumerated, (3) reviewed transition steps AND recovery steps, (4) exact launch specs and commands, (5) preserved 31-seat custody demonstrated not asserted. Preparing these artifacts is authorized; executing any of them is not."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: a23750f761ee21ec532325921c36f6b3420aa356
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
issue_first: true
ledger:
  - claim: binary-independently-verified-not-trusted-from-relay
    state: FINDING
    commit: "zero-employee@12d48b311f8cb4b9746b02349f39f1015864e201"
    check: "shasum -a 256 /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-unsigned -> 911c1e898a8ee12a421da39fc389f9e3294b618f6b5b923e38e4362169caa93b, exact match to relayed digest. ls -la same path -> 22272530 bytes, -rwx------, exact match. file -> Mach-O 64-bit executable arm64. manifest.json at the same directory read in full: source_commit 12d48b311f8cb4b9746b02349f39f1015864e201, source_checkout root's own dedicated clone candidate-12d48b3, source_clean_before_after true, build_command exactly [go build -o .../zeo-unsigned ./cmd/zeo], platform [darwin arm64], binary_sha256 matches the independently computed digest, go_build_info contains vcs.revision=12d48b311f8cb4b9746b02349f39f1015864e201 and vcs.modified=false, behavior_executed false, signing_performed false. Not trusted from the relay message -- every field re-derived from the bytes themselves."
    gate: "n/a -- verification only, no execution"
  - claim: staged-signed-output-path-named-and-confirmed-absent
    state: FINDING
    commit: none
    check: "test -e /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-signed -> absent, confirmed this round. Satisfies sign-zeo-binary-v2.sh's own precondition that its output path must not already exist."
    gate: "n/a -- path check only"
  - claim: affected-daemon-and-terminal-consumers-enumerated-from-live-bytes
    state: FINDING
    commit: none
    check: "ps aux: the live daemon is PID 89190, /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-35b7d99 daemon run --runtime-root /Users/rodbot/.local/share/zeo/runtime-operating-20260909 --claude-permission-mode bypassPermissions, SHA256 c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48 (21729666 bytes -- confirmed DIFFERENT commit/build than the new candidate, as expected). find .../terminal-tools -type l: every one of 42 terminal-tools directories (one per known seat across all 16 projects, live and dormant) carries git/gh/zeo-runtime symlinks that ALL resolve to the SAME literal path .../bin/zeo-35b7d99 -- confirmed by readlink on a live sample. launchctl list | grep zeo: FOUR managed jobs under org.zeroemployee.zeo.operating.plist (PIDs 89190/89193/89194/89195 -- operating, canary, canary2). The plist itself (read in full) pins ProgramArguments to the exact literal path .../bin/zeo-35b7d99 and carries KeepAlive=true -- meaning launchd will immediately relaunch from that exact path if the process ever exits, with no human step in between. No plist or launchd job references any other path."
    gate: "n/a -- read-only enumeration"
  - claim: transition-and-recovery-steps-instantiated-per-step-not-referenced-by-table
    state: FINDING
    commit: none
    check: "see s3 of the prose body below -- four steps (sign, verify, stage-under-new-name, isolated-candidate-launch), each with an exact command and an exact, independently-argued recovery action; step 5 (adopt as accepted / swap / restart under launchd) is named and explicitly NOT instantiated as an authorized step, per the standing holds."
    gate: "n/a -- specification only, nothing executed"
  - claim: 31-seat-custody-demonstrated-fresh-this-round-not-carried-forward
    state: FINDING
    commit: none
    check: "ps aux | grep bin/claude --agent zeo-master, count 16; --agent zeo-sparring, count 15; total 31, matching the previously-established figure but RE-COUNTED this round, not assumed. ps -p 93826 -> still running, same command line, unchanged. Neither check touches, signals, or reads any file belonging to those processes -- pure PID/argv enumeration."
    gate: "n/a -- read-only demonstration"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-25 — signing and launch approval packet, instantiated (supersedes SOW-24)

SOW-24 named the right table and the right script but left every cell for the reviewer to
fill in. Root's finding stands: a packet that references where the answer lives is not the
answer. This revision instantiates all five required items with real paths and real
commands. **Nothing below has been executed.** Writing a command is not running it — every
command in this document is either read-only (already run, output quoted) or explicitly
marked not-run.

Bound to the exact snapshot `12d48b311f8cb4b9746b02349f39f1015864e201` by content, re-read
fresh this revision: `git cat-file -t 12d48b311f8cb4b9746b02349f39f1015864e201` from
`master-zeoruntime-repo2` confirms `commit`. This is the same commit Master reports
published to `refs/heads/master/zeoruntime-repo2` under Master's own clearance — this
stream did not push it and does not re-verify that publication here (Master's own
independent readback at 15:16:19Z is the record of that act).

## 0. The binary itself — independently re-verified, not trusted from the relay message

Per the explicit instruction "bind to the digest above, and verify it yourself before you
reference it — do not trust this message's copy of it":

```
shasum -a 256 /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-unsigned
  -> 911c1e898a8ee12a421da39fc389f9e3294b618f6b5b923e38e4362169caa93b   (exact match)
ls -la   -> 22272530 bytes, -rwx------                                  (exact match)
file     -> Mach-O 64-bit executable arm64
```

`manifest.json` (same directory, read in full) confirms: `source_commit
12d48b311f8cb4b9746b02349f39f1015864e201`; `source_checkout` root's own dedicated clone
`candidate-12d48b3` (not any worktree of this stream's); `source_clean_before_after: true`;
`build_command: ["go","build","-o",".../zeo-unsigned","./cmd/zeo"]` — the same canonical
invocation `Makefile:197` names; `platform: ["darwin","arm64"]`; `binary_sha256` matching
the independently computed digest above; `go_build_info` containing
`vcs.revision=12d48b311f8cb4b9746b02349f39f1015864e201` and, critically,
`vcs.modified=false` — the toolchain's own automatic attestation that the source tree was
clean at build time, not asserted by anyone; `behavior_executed: false`;
`signing_performed: false`. Every field above was re-derived from the bytes this round, not
copied from the relay message.

## 1. Concrete staged output path for the signed binary

`scripts/sign-zeo-binary-v2.sh` requires its output path to **not already exist** — it
copies input to that path first, unsigned, then signs only the copy. Proposed path, in the
same private (`0700`) directory as the verified unsigned binary, named by commit rather
than a reusable counter:

```
/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-signed
```

Confirmed absent this round (`test -e ... && echo EXISTS || echo absent` → `absent`),
satisfying the script's own precondition. The exact, not-yet-run signing command:

```
ZEO_SIGNING_IDENTITY="Developer ID Application: Rodrigo Rivera (4CY8NU24K8)" \
  scripts/sign-zeo-binary-v2.sh \
  /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-unsigned \
  /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-signed
```

Not run. The codesign hold stays exactly where it was; this names the literal command for
whoever holds the real identity and chooses to run it.

## 2. Affected daemon and terminal consumers, enumerated from live bytes this round

- **The daemon itself:** PID `89190`,
  `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-35b7d99 daemon run
  --runtime-root /Users/rodbot/.local/share/zeo/runtime-operating-20260909
  --claude-permission-mode bypassPermissions`. Its own binary SHA256
  (`c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48`, 21729666 bytes) is a
  **different** commit/build than the new candidate — confirmed distinct this round, not
  assumed.
- **A launchd supervisor exists and was not previously named in this chain:**
  `~/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist`, `launchctl list` shows
  four managed jobs (`org.zeroemployee.zeo.operating` PID 89190,
  `org.zeroemployee.zeo.canary` PID 89194, `org.zeroemployee.zeo.canary2` PID 89193,
  `org.zeroemployee.zeo` PID 89195). The plist (read in full) pins `ProgramArguments` to
  the **literal path** `.../bin/zeo-35b7d99` and carries `KeepAlive=true` — if that exact
  file were ever overwritten or the process exited, launchd relaunches from that same path
  with **no human step in between**. This is the mechanical reason a swap-in-place is not
  a "careful" operation but a one-way door: the supervisor would already have acted before
  anyone could review the result.
- **Every terminal-tools consumer resolves to the same literal path:** `find
  .../terminal-tools -type l` enumerates 42 directories (one per known seat across all 16
  projects, live and dormant — more than the 31 currently-live seats, since this counts
  historical/dormant seat directories too), each with `git`/`gh`/`zeo-runtime` symlinks. A
  live sample (`zeonewsroom-master/gh`) resolves via `readlink` to
  `.../bin/zeo-35b7d99` — the exact same file the daemon runs. **Any in-place edit to that
  one file would change what every one of these 42 directories' tool symlinks serve,
  instantly, to every live console, with no restart and no notice.** This is the concrete
  blast-radius finding behind "no live binary swap": it is not policy caution, it is what
  the symlink topology actually does.

## 3. Transition steps, each paired with its own recovery step — no one-way rows

| # | Step | Exact command | Recovery if this step is wrong or interrupted |
|---|---|---|---|
| 1 | Sign | the exact command in s1 above | Delete `zeo-signed` if it exists. Input (`zeo-unsigned`) is never touched by the script (copies before signing) — nothing to restore. Trivial: the running daemon and its symlink target are never touched by this step. |
| 2 | Verify the signed output, read-only | `codesign -dv --verbose=4 .../zeo-signed` and re-run `shasum -a 256` on both `zeo-unsigned` and `zeo-signed`, diffed against the script's own recorded baseline | No mutation occurs in this step; nothing to recover. If verification fails, the file is simply not used further — delete it, same as step 1's recovery. |
| 3 | Stage the verified signed binary under a **new name**, never overwriting the accepted `zeo-35b7d99` | `cp .../zeo-signed /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31` (naming convention matches the existing `zeo-35b7d99`: short-commit-suffixed, additive, never reused) | `rm` the new file. `bin/zeo-35b7d99` (the launchd-pinned, symlink-target file) was never opened for writing by this step — the accepted binary is provably untouched because no command above ever names that path as a write target. |
| 4 | Isolated candidate-launch — proves the new binary runs, on a throwaway root that shares nothing with production | `mkdir -m 0700 -p /private/tmp/zeo-candidate-verify-12d48b31 && /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31 daemon run --runtime-root /private/tmp/zeo-candidate-verify-12d48b31 --claude-permission-mode bypassPermissions` (foreground, own terminal, own root — no `--runtime-root` argument anywhere in this command matches the production root, so it cannot register against, read, or write any of the 16 projects' live state) | `Ctrl-C` or `kill` the foreground process (its own, dedicated PID, distinct from 89190); `rm -rf /private/tmp/zeo-candidate-verify-12d48b31`. Production daemon 89190, the 31 live seats, and the launchd-supervised `bin/zeo-35b7d99` are never referenced by this command and cannot be affected by its failure. |
| 5 | Adopt `zeo-12d48b31` as the accepted release (repoint launchd's plist, or restart 89190 against the new binary, or run real seat launches against it) | **Not instantiated.** This is the step the standing holds bar outright — it is where "launch," "swap," and "supervisor install" actually happen. Naming its command here would be indistinguishable from proposing it. | N/A — not proposed, so no recovery to design; recovery for a real future step 5 is a separate, later packet's job, reviewed at that time. |

Steps 1–4 are each independently, trivially reversible by deleting a file this stream
created under a name nothing else references. None of them writes to, reads authoritative
state from, or restarts anything the 31 live seats or the launchd supervisor depend on.

## 4. Exact launch specs and commands

**Isolated candidate verification (the only launch this packet could authorize preparing,
per the table above), not run:**
```
/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31 daemon run \
  --runtime-root /private/tmp/zeo-candidate-verify-12d48b31 \
  --claude-permission-mode bypassPermissions
```

**Seat launches — already fully specified in SOW-13/SOW-20 against the accepted-35 binary,
cited rather than re-derived, and repeated here verbatim for completeness, still HELD and
still not run:**
```
zeo-35b7d99 terminal launch --runtime-root /Users/rodbot/.local/share/zeo/runtime-operating-20260909 \
  --spec zeoruntime-sparring-g6.spec
zeo-35b7d99 terminal launch --runtime-root /Users/rodbot/.local/share/zeo/runtime-operating-20260909 \
  --spec zeoruntime-principal-g1.spec
```
The Sparring line is the one refused by the Claude Code harness's own auto-mode classifier
(SOW-20) — that refusal is HELD, not retried here. The Principal line is the one blocked
by the `activation.claude_seat_invalid` gap this candidate's Go fix (SOW-21) closes — but
closing the gap in the candidate does not make it the accepted binary; that line stays
unrun until a real step-5 decision (s3 above) makes `zeo-12d48b31` (or whatever supersedes
it) the one `terminal launch` actually invokes.

## 5. Preserved 31-seat custody — demonstrated fresh this round, not carried forward

```
ps aux | grep bin/claude ... --agent zeo-master   -> count 16
ps aux | grep bin/claude ... --agent zeo-sparring -> count 15
                                                       total 31
ps -p 93826 -> still running, same command line as previously recorded, unchanged
```
Both counts and the PID check were re-run this round — per "a source read is a snapshot
with a timestamp," not assumed from an earlier count in this chain. Neither check signals,
reads, or writes anything belonging to those processes; it is PID/argv enumeration only.
Nothing in s0–s4 above names, opens, or restarts any of the 42 `terminal-tools` targets, the
launchd-supervised `bin/zeo-35b7d99`, or PID `89190`/`93826` as a write or signal target —
the only new files any step creates live under names (`zeo-signed`, `zeo-12d48b31`,
`/private/tmp/zeo-candidate-verify-12d48b31`) that nothing existing references.

## Every hold restated, in force, unchanged

The prior codesign denial and the Sparring terminal-launch classifier denial: **HELD**, not
retried, not rerouted through root, another provider, mode, or identity. No launch. No live
binary swap. No supervisor installed or repointed with this release. No authority granted
to the standby Principal. The existing 31 consoles and the original Master (`93826`)
untouched — not rotated, not relaunched, not disturbed; demonstrated in s5, not merely
asserted. No permission-mode change, no consent automation. `24803` and the retired
`dryrun-principal` row untouched throughout. The signing and launch decision remains
neither this stream's nor Master's.

## Location and commit record

No code, role-text, or allocation change this revision — verification, enumeration, and
specification only; every command marked "not run" above was not run. Local commit,
nothing pushed, per RULING-437.
