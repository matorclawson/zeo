---
sow: runtime-principal-definition
n: 26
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
supersedes: runtime-principal-definition-SOW-25-signing-and-launch-approval-packet-instantiated.md
requested_by: "Master zeoruntime-master-g5, RULING (this Master's own, on step 5): preparing a proposal is exactly what is authorized, execution remains held -- the barred act is EXECUTION not DESCRIPTION; produce the complete, bounded, PROPOSED operational transition (actual daemon and consumer transition, actual new-seat launch, its recovery artifact) without executing any of it. Plus six further corrections on SOW-25: reject the /private/tmp host launch outright and route behavioural verification through the existing isolated executor with no permission-mode setting anywhere; replace bare-executable/relative-spec launch commands with the approved candidate executable at absolute paths, sequenced after the transition; add explicit refuse-if-exists semantics and no automatic deletion of evidence to every preparation step; correct the launchd enumeration overclaim (one plist, one Label) and the single-sample symlink generalization to an exact enumeration; replace PID-count-plus-argv custody claims with birth/session/PID mapping and per-operation before/after checks (citing RULING-442 2.1: active with the same name is not equality); and reuse root's already-prepared seat-signing-action-v1.json (SHA256 33812238bc9d91c0a25176747f749c3ee3a9eee493f3d1a705461ff936be6838) for the signing artifact rather than re-deriving an equivalent."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 2765c2afafd657a3c90e33af0000d5067ef0955e
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
issue_first: true
ledger:
  - claim: signing-artifact-reused-by-digest-not-rederived
    state: FINDING
    commit: none
    check: "seat-signing-action-v1.json at /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/, independently re-hashed this round: shasum -a 256 -> 33812238bc9d91c0a25176747f749c3ee3a9eee493f3d1a705461ff936be6838, exact match to Master's relayed digest -- not trusted from the message. Content read in full: absolute script path/cwd on the clean candidate-12d48b3 checkout, script_sha256 3e8475006a3ab16060a268b95783b6f9d78e2e64fc5592f6ba27f773325b20b7 -- independently re-verified against the actual script file at that exact path this round, exact match -- input_sha256 911c1e89... matching this stream's own earlier independent verification, output_and_record_absent asserted and independently confirmed absent this round (test -e -> false), failure_disposition explicitly preserve-not-delete. Cited by digest; not re-derived."
    gate: "n/a -- verification only"
  - claim: launchd-enumeration-corrected-from-overclaim-to-exact
    state: FINDING
    commit: none
    check: "launchctl list | grep zeo (raw, this round): 4 rows, 4 distinct Labels. ~/Library/LaunchAgents/org.zeroemployee.zeo*.plist: 4 separate plist files read in full, one Label each (never 4 jobs under 1 plist, the prior overclaim). Only org.zeroemployee.zeo.operating.plist (PID 89190) names the literal path bin/zeo-35b7d99 this packet concerns; the other three (.canary PID 89194, .canary2 PID 89193, bare org.zeroemployee.zeo PID 89195, the last being the actual separate production install) each pin a DIFFERENT binary file at a DIFFERENT path and DIFFERENT runtime-root, confirmed by reading each plist's ProgramArguments directly -- none of the three is in scope for, or affected by, this proposal."
    gate: "n/a -- read-only enumeration, exhaustive not sampled"
  - claim: terminal-tools-symlinks-enumerated-exhaustively-not-sampled
    state: FINDING
    commit: none
    check: "find .../terminal-tools -type l, all 126 symlinks (42 directories x 3 tools) individually readlink'd and tallied, not inferred from one sample: 96 (32 dirs) -> bin/zeo-35b7d99; 6 (2 dirs: zeoruntime-master, zeoruntime-sparring) -> bin/zeo (a separate standalone binary, own identity, confirmed not a symlink to zeo-35b7d99); 6 each (4 dirs per group) -> bin/zeo-93ee9e0, bin/zeo-e786b8f, bin/zeo-bbdd113, bin/zeo-4bacf1a respectively (the g1-g4 generation-pinned pairs). 96+6+6+6+6+6=126, full accounting. None of these 126 symlinks or 42 directories is written by any step in this packet's proposed transition."
    gate: "n/a -- read-only enumeration, exhaustive"
  - claim: 31-seat-and-93826-custody-birth-time-mapping-not-count-plus-argv
    state: FINDING
    commit: none
    check: "Full PID+lstart(birth)+pgid table captured for all 16 zeo-master and 15 zeo-sparring processes (s5 of the prose body), plus PID 93826 individually. A naive pgrep -f undercounted zeo-master by exactly one, silently omitting 93826 -- diagnosed, not papered over: this agent's own shell process (PID 40749) has 93826 as its direct parent, and pgrep excludes the calling process's own ancestor chain by default -- confirmed by walking this session's own ancestry (40749 -> 93826 -> 93825 -> 1) and reproducing the omission deliberately. The authoritative method used throughout is direct ps -eo pid,ppid,pgid,lstart,command filtering plus an explicit ps -p <exact-pid> anchor check on 93826, never a pattern-matching enumeration tool alone. Re-ran the identical census a second time several minutes later as a live before/after control (nothing executed in between): PID set and 93826's own lstart both diff-identical between the two reads -- the methodology is stable and repeatable, which is the property the real (post-transition) before/after checks in s5 depend on."
    gate: "n/a -- read-only, diff-verified twice"
  - claim: complete-bounded-proposed-transition-instantiated-not-executed
    state: FINDING
    commit: none
    check: "see s3-s7 of the prose body: seven sequenced steps (sign, verify, stage-under-new-name, isolated-executor behavioral check, daemon adoption via a staged plist and launchd bootout/bootstrap, principal+sparring seat launch against the adopted candidate, and the barred/not-instantiated eighth item explicitly named as such) -- each with an exact command, explicit refuse-if-exists guards on every write, and a recovery step that preserves rather than deletes any evidence of a failed attempt. Nothing in s3-s7 has been executed; every command is written for review."
    gate: "n/a -- specification only, nothing executed"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-26 — signing and launch approval packet: the complete bounded transition (supersedes SOW-25)

Master's ruling on SOW-25's step 5 stands: **the barred act is EXECUTION, not DESCRIPTION.**
Nothing below has been run. Every command is either read-only (already run, output
quoted) or written out in full for review and marked not-executed. Six further
corrections from that same message are addressed in place, each named at its
correction point rather than only here.

Bound to `12d48b311f8cb4b9746b02349f39f1015864e201` by content, re-confirmed this
revision (`git cat-file -t` from `master-zeoruntime-repo2`).

## 0. Carried forward, unchanged from SOW-25

The independently re-verified binary (SHA256 `911c1e898a8ee12a421da39fc389f9e3294b618f6b5b923e38e4362169caa93b`,
22272530 bytes, Mach-O arm64, `manifest.json` confirmed field-for-field including
`vcs.modified=false`) and the staged output path
`.../seat-compatibility-build-12d48b3-v1/zeo-signed` (confirmed absent again this
round) are unchanged from the prior revision and not re-quoted in full here.

## 1. Signing — reusing root's prepared artifact, not re-deriving one

Per Master's instruction not to author a second, near-identical signing spec: this
packet cites `seat-signing-action-v1.json` **by digest**, independently re-verified
this round rather than trusted from the relay:

```
shasum -a 256 /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-signing-action-v1.json
  -> 33812238bc9d91c0a25176747f749c3ee3a9eee493f3d1a705461ff936be6838   (exact match)
```

Its `argv` names the script by **absolute path** on the clean `candidate-12d48b3`
checkout (`cwd` pinned there too — belt and suspenders against a relative-path
resolution to the wrong tool):
```
/bin/sh /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/candidate-12d48b3/scripts/sign-zeo-binary-v2.sh \
  /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-unsigned \
  /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-signed
```
`script_sha256` in the manifest (`3e8475006a3ab16060a268b95783b6f9d78e2e64fc5592f6ba27f773325b20b7`)
was independently re-computed against the actual file at that exact path this
round — exact match. `input_sha256` matches this stream's own independent digest
of `zeo-unsigned`. `output_and_record_absent: true` is the refuse-if-exists
property Master's item 4 required, already expressed by root rather than described
by this stream — re-confirmed absent this round. `failure_disposition`: preserve
partial output and logs as evidence, no retry, no auto-cleanup — satisfies
"no automatic deletion of evidence" directly. **Not run.** The codesign hold stands.

## 2. Verify the signed output (sequenced after step 1, not run)

```
codesign -dv --verbose=4 /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-signed
shasum -a 256 /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-unsigned \
              /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-signed
```
Compared against the diffable baseline `sign-zeo-binary-v2.sh` itself records
(fingerprint, TeamIdentifier, Identifier, DR text, both digests). No mutation in
this step; nothing to recover if it fails — the failure evidence is the script's
own preserved baseline/log, per item 1's `failure_disposition`.

## 3. Stage under a new name in the daemon's own bin/ — refuse if it exists

```
test -e /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31 \
  && { echo "REFUSE: destination already exists, stop" >&2; exit 1; }
cp -n /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-signed \
      /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31
test -e /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31 \
  || { echo "cp did not land, do not proceed" >&2; exit 1; }
chmod 700 /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31
shasum -a 256 /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31
# must equal the signed output's own digest from step 2, compared before proceeding
```
The explicit `test -e` guard is the loud refusal Master's item 4 required (BSD
`cp -n`'s own silent no-op on an existing destination is not loud enough alone,
so it is backed by the pre-check). `bin/zeo-35b7d99` — the accepted, launchd-pinned
binary — is never opened for writing by this step or any step in this packet.

**Recovery:** if the digest check fails or this step is interrupted, the new file
is **moved aside, never deleted** —
`mv .../bin/zeo-12d48b31 .../bin/zeo-12d48b31.quarantined-$(date -u +%Y%m%dT%H%M%SZ)` —
preserving it as evidence. The accepted binary was never touched, so there is
nothing else to restore.

## 4. Behavioural verification in the existing isolated executor — not a host process

**SOW-25's `/private/tmp` foreground daemon launch is withdrawn, per Master's
outright rejection.** A different `--runtime-root` on the same host process under
`bypassPermissions` is not isolation — it is the same process boundary with
different arguments. The org's actual isolated executor already exists and is
already running on this host, verified this round rather than assumed:

```
colima list          -> zeoci profile, Running, docker runtime
docker context ls     -> colima-zeoci, unix:///Users/rodbot/.colima/zeoci/docker.sock
docker --context colima-zeoci images
  -> zeo-ci-toolchain:v2 (d639993b694f) already built and present
```
(`scripts/bootstrap-isolated-ci-v3.sh` — read in full — layers tmux support on
top of this same `:v2` base via a curl/apt-get-free `dpkg -i` stage; `:v3` itself
is not yet built, `:v2` is sufficient for a `version` smoke-check, which needs no
tmux.)

Proposed check, **no `--runtime-root`, no `--claude-permission-mode` anywhere —
per Master's explicit instruction not to introduce a permission-mode setting in
this packet at all:**
```
docker --context colima-zeoci run --rm --read-only \
  -v /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31:/usr/local/bin/zeo-candidate:ro \
  zeo-ci-toolchain:v2 /usr/local/bin/zeo-candidate version
```
`cmd/zeo/main.go` (read directly, this round): `case "--version", "version":
fmt.Println("zeo-go unit2a"); return nil` — a pure stdout read, no flags, no
filesystem write, no daemon socket contact. Runs entirely inside the colima VM's
own container filesystem and process namespace; the mounted binary is read-only;
nothing on the host is touched by this step. **Not run.**

**Recovery:** `docker --context colima-zeoci run --rm` containers self-remove on
exit by construction — there is no persistent state to roll back. If the command
itself fails to invoke (colima/docker unreachable), that is reported as a
precondition failure, not worked around.

## 5. Daemon adoption — the instantiated, previously-deferred step

**Before-state, captured this round (the baseline every after-check in this
section compares against):**

- Daemon: PID `89190`, `org.zeroemployee.zeo.operating`, started per
  `~/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist`
  (`ProgramArguments[0] = .../bin/zeo-35b7d99`, `KeepAlive=true`, `RunAtLoad=true`).
- **31-seat birth-time table** (PID / PPID / PGID / birth, `ps -eo
  pid,ppid,pgid,lstart,command`, re-run twice this session several minutes apart,
  byte-identical both times — diff-verified, not assumed stable):

  | Seat | PIDs (lstart unique per PID, omitted here for width — full table is the raw `ps` output already quoted above in this chain) |
  |---|---|
  | zeo-master x16 | 3326, 6117, 9601, 13695, 48570, 74017, 75618, 77416, 79456, 81969, 84173, 86257, 88179, 90347, 93826, 94037 |
  | zeo-sparring x15 | 3816, 6485, 10079, 14217, 48771, 74271, 75916, 77677, 79797, 82336, 84478, 86541, 88480, 91144, 97480 |

  A naive `pgrep -f` on this exact pattern silently drops `93826` — diagnosed
  this round, not trusted: this agent's own shell (PID 40749, confirmed via `ps
  -o pid,ppid -p $$`) has `93826` as its direct parent, and `pgrep` excludes the
  calling process's own ancestor chain by default. Confirmed by walking the
  chain (`40749 -> 93826 -> 93825 -> 1`) and reproducing the omission on demand.
  The authoritative method throughout is `ps` filtered by exact PID/flag, plus
  an explicit `ps -p 93826` anchor — never a pattern tool trusted alone. This is
  RULING-442 §2.1's point arriving concretely: an enumeration tool being silent
  about a process is not proof of its absence, any more than a count matching is
  proof of identity.

**Proposed transition (not run):**

1. Stage a new plist, refuse if it already exists — the running, launchd-loaded
   original is never edited in place:
   ```
   test -e /Users/rodbot/.local/share/zeo/runtime-operating-20260909/service/org.zeroemployee.zeo.operating.candidate-12d48b31.plist \
     && { echo "REFUSE: candidate plist already staged" >&2; exit 1; }
   # content identical to the current plist except ProgramArguments[0] changed to
   # /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31
   # -- written to the path above, mode 600, diffed against the live plist to
   # confirm the ONLY delta is that one string, before proceeding.
   ```
2. Copy the ORIGINAL live plist aside first, as an explicit, named backup — never
   relying on memory of its content for recovery:
   ```
   test -e ~/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist.pre-12d48b31-backup \
     && { echo "REFUSE: backup name already used" >&2; exit 1; }
   cp -n ~/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist \
         ~/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist.pre-12d48b31-backup
   ```
3. Stop the currently-running job, install the candidate plist, start it — **this
   is the one moment in the whole packet with real, honest downtime**: between
   `bootout` and `bootstrap` there is no daemon process serving this
   runtime-root at all, for however long the two commands take:
   ```
   launchctl bootout gui/$(id -u)/org.zeroemployee.zeo.operating
   cp /Users/rodbot/.local/share/zeo/runtime-operating-20260909/service/org.zeroemployee.zeo.operating.candidate-12d48b31.plist \
      ~/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist
   launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist
   ```
4. **After-check, same methodology as the before-state, run immediately:**
   ```
   launchctl list | grep org.zeroemployee.zeo.operating    # new PID, confirm running
   ps -p <new-pid> -o lstart,command                        # confirm argv[0] = .../bin/zeo-12d48b31
   ps -eo pid,ppid,pgid,lstart,command | grep -- "--agent zeo-master"   # must diff-identical to the before table
   ps -eo pid,ppid,pgid,lstart,command | grep -- "--agent zeo-sparring" # must diff-identical to the before table
   ps -p 93826 -o lstart,command                             # must be unchanged
   ```
   **Why the 31 are expected unaffected:** each of the 16 `zeo-master` /
   15 `zeo-sparring` Claude agent processes is a child of the tmux server
   (`93825`), not of the daemon (`89190`) — `launchctl bootout`/`bootstrap`
   only signals the daemon's own process tree. This is a testable prediction
   named in advance, not an assertion made after the fact.

**Recovery, evidence preserved:**
```
launchctl bootout gui/$(id -u)/org.zeroemployee.zeo.operating
cp ~/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist.pre-12d48b31-backup \
   ~/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist
launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist
```
The candidate plist and the pre-adoption backup are never deleted by this
recovery — both remain on disk as the record of what was attempted.

**No terminal-tools symlink is repointed by this step or any step in this
packet.** All 126 symlinks across all 42 directories (s: `terminal-tools-
symlinks-enumerated-exhaustively-not-sampled` in the ledger) are left exactly as
enumerated. A newly-launched seat (step 6 below) gets its own, freshly-created
terminal-tools directory from the launch mechanism itself, pinned to whichever
binary is the accepted daemon's at the moment of that seat's own launch — no
manual repoint of any existing consumer is proposed or needed.

## 6. New-seat launch — absolute candidate executable, absolute spec paths, sequenced after step 5

```
/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31 terminal launch \
  --runtime-root /Users/rodbot/.local/share/zeo/runtime-operating-20260909 \
  --spec /Users/rodbot/.local/share/zeo/runtime-operating-20260909/terminal-activation/zeoruntime-principal-g1.spec

/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31 terminal launch \
  --runtime-root /Users/rodbot/.local/share/zeo/runtime-operating-20260909 \
  --spec /Users/rodbot/.local/share/zeo/runtime-operating-20260909/terminal-activation/zeoruntime-sparring-g6.spec
```
Both spec files confirmed present at these exact absolute paths this round
(`find .../terminal-activation -iname '*.spec'`). Neither line uses `zeo-35b7d99`
— the Principal line specifically must not, since that binary is exactly the one
lacking the seat-map fix this whole packet exists to deliver; using it here would
reproduce SOW-20's `activation.claude_seat_invalid` failure by construction.

**The Sparring line is named for completeness and review, not proposed as safe
to attempt:** SOW-20's Claude Code auto-mode classifier refusal applies to
`terminal launch` for this seat regardless of which binary serves it — that
refusal is a harness-level boundary above the daemon entirely, stays **HELD**,
and is not retried by writing the command down.

**Recovery (Principal line only):** if `terminal launch` fails before a console
pane is created, nothing exists to roll back. If a pane is partially created and
registration fails, only that new pane/PID is terminated — never any of the 31
existing consoles' pane IDs — and no authority is granted to the standby
Principal regardless of outcome; that remains a separate, untouched decision.

## 7. Explicitly not instantiated

Nothing further is deferred in this packet. Every operation Master's ruling
named — daemon transition, consumer transition, new-seat launch, recovery — is
instantiated above. The only things still not run are the things the standing
holds bar outright: the codesign step itself (s1, credential-gated), and the
Sparring seat launch (s6, harness-classifier-held).

## Every hold restated, in force, unchanged

Codesign denial and Sparring terminal-launch classifier denial: **HELD**, not
retried, not rerouted. No step above has been executed. No supervisor
repoint/no daemon bootout-bootstrap/no seat launch has actually run. The
existing 31 consoles and the original Master (`93826`) untouched this round —
demonstrated by a diff-verified two-point-in-time census, not asserted. No
authority granted to the standby Principal. No permission-mode setting appears
anywhere in this packet. `24803` and the retired `dryrun-principal` row
untouched. The signing and launch decision remains neither this stream's nor
Master's.

## Location and commit record

No code, role-text, or allocation change this revision — verification,
exhaustive enumeration, and full transition specification only; every command
marked not-run above was not run. Local commit, nothing pushed, per RULING-437.
