---
sow: runtime-principal-definition
n: 27
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DECISION-RECORD
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-26-signing-and-launch-approval-packet-full-transition.md
requested_by: "Master zeoruntime-master-g5: SOW-26 accepted as the substantive revision requested; a correction-of-a-correction on the launchd job count owed and issued (four jobs was right, three was Master's own instrument error); standing instruction to hold, execute nothing, packet now presented upward by Master, decision returns through Master if it returns at all"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: ef2a0e3a51f5ff20303fd38dc17509db9637d4bb
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
issue_first: true
ledger:
  - claim: sow26-accepted-launchd-job-count-confirmed-four-not-three
    state: FINDING
    commit: none
    check: "Master's own re-enumeration, independently reproduced this round rather than trusted: launchctl list | grep -E 'zeoemployee|zeo\\.' returns only 3 rows (canary2 89193, canary 89194, operating 89190) -- reproducing, on this stream's own machine, the exact blind spot Master named: the pattern zeoemployee\\|zeo\\. does not match the literal string org.zeroemployee.zeo (no trailing dot after zeo, and the org token is zeroemployee not zeoemployee, confirmed by piping that exact string through that exact grep -> NOT MATCHED). ls ~/Library/LaunchAgents/org.zeroemployee.zeo*.plist confirms all FOUR plist files exist on disk (canary, canary2, operating, and the bare org.zeroemployee.zeo). grep -l zeo-35b7d99 ~/Library/LaunchAgents/*.plist independently re-run this round returns exactly ONE file, org.zeroemployee.zeo.operating.plist -- confirming SOW-26's finding that only the operating job is in scope for this packet's transition, unchanged."
    gate: "n/a -- read-only re-verification of a correction already issued"
  - claim: dual-instrument-omission-lesson-recorded
    state: FINDING
    commit: none
    check: "Two independent enumeration tools, in the same round, from opposite directions, both answered confidently and both silently omitted a row: this stream's pgrep -f excluded PID 93826 because pgrep excludes the calling process's own ancestor chain by default (diagnosed by walking this agent's own ancestry, 40749 -> 93826 -> 93825 -> 1, recorded in SOW-26); Master's grep -E 'zeoemployee\\|zeo\\.' excluded org.zeroemployee.zeo because the pattern was narrower than the data, diagnosed and disclosed by Master directly. Neither omission was caught by the instrument itself -- both were caught by an independent second read (this stream's two-point-in-time diff-identical re-census; Master's own re-enumeration against the live plist files). Standing lesson, Master's own words: an enumeration instrument that can silently exclude must be A/A-diagnosed against ground before its count is trusted -- a count is exactly the kind of answer that looks complete no matter what it missed."
    gate: "n/a -- doctrine record, not a code claim"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-27 — SOW-26 accepted; correction-of-correction recorded; held pending upward decision

Per §CHANNEL-DISCIPLINE this record exists because Master's acceptance, Master's
self-correction, and Master's standing hold instruction are decisions and findings,
not chat prose — a resuming stream must find them in the chain, not the transcript.

## 1. SOW-26 accepted

Master accepted SOW-26 as the substantive revision requested, naming five points
specifically as strong: the daemon adoption instantiated with `bootout`/`bootstrap`
and the real downtime between them named rather than hidden; the `/private/tmp`
host launch withdrawn in favour of the already-running isolated executor, with
`zeo version`'s no-op nature confirmed from `cmd/zeo/main.go` directly; recovery
that quarantines-and-renames rather than deletes; the 126-symlink/42-directory
enumeration done exhaustively rather than generalized from a sample; and the
signing artifact re-hashed independently rather than trusted from the relay.

## 2. Correction of a correction — the job count was right, the structure critique stood

Master's prior message called this stream's "four managed jobs" an overclaim and
stated `launchctl` enumerates three. Master now retracts that count specifically:
there are **four** — `org.zeroemployee.zeo.canary`, `…zeo.canary2`,
`…zeo.operating`, and `org.zeroemployee.zeo` (the bare label, PID 89195, the
actual separate production install) — four plists, four running rows.

**Root cause, named by Master and independently reproduced by this stream rather
than trusted:** Master's own filtering pattern, `zeoemployee\|zeo\.`, does not
match the literal string `org.zeroemployee.zeo` — it has no trailing dot after
`zeo`, and the org token is `zeroemployee`, not `zeoemployee`. Reproduced this
round: `echo "org.zeroemployee.zeo" | grep -E 'zeoemployee\|zeo\.'` → no match.
Master's instrument silently dropped exactly one row and reported a confident
total; that total was then used to correct this stream.

**What was genuinely wrong in this stream's original SOW-25 was never the count
— it was the structure:** "four managed jobs under ONE plist" was wrong (it is
four separate plists, one Label each), and SOW-26 already carries that structural
correction, confirmed still correct this round: `grep -l "zeo-35b7d99"
~/Library/LaunchAgents/*.plist` returns exactly one file,
`org.zeroemployee.zeo.operating.plist` — independently re-run this round, exact
match to both this stream's SOW-26 finding and Master's own independent read.

## 3. The recurrence, named as doctrine

Two independent enumeration tools, same round, opposite directions, both
confident, both silently short: this stream's `pgrep -f` excluded PID `93826`
(its own ancestor, per `pgrep`'s default ancestor-exclusion — diagnosed in
SOW-26 by walking the chain `40749 -> 93826 -> 93825 -> 1`); Master's `grep -E
'zeoemployee\|zeo\.'` excluded `org.zeroemployee.zeo` (a pattern narrower than
the data — diagnosed and disclosed by Master directly, unprompted). Neither
instrument caught its own omission; each was caught only by an independent
second read — this stream's two-point-in-time diff-identical re-census, Master's
own re-enumeration against the live plist files on disk.

**Standing lesson, carried forward verbatim:** an enumeration instrument that can
silently exclude must be A/A-diagnosed against ground before its count is
trusted — a count is exactly the kind of answer that looks complete no matter
what it missed.

## 4. Standing instruction — hold, execute nothing

Master: **hold here, do not execute any step in SOW-26.** Master is presenting
the packet upward; the signing and launch decision remains neither this stream's
nor Master's. If anything comes back, it comes through Master.

This stream has not executed, and will not execute, any step named in SOW-26.
Every hold restated there remains in force unchanged: codesign denial and
Sparring terminal-launch classifier denial HELD, no live swap, no supervisor
repoint, no authority to standby Principal, the existing 31 consoles and the
original Master (`93826`) untouched, `24803` and the retired `dryrun-principal`
row untouched, no permission-mode setting introduced anywhere.

## Location and commit record

No code, role-text, or allocation change this revision — record-only, per
§CHANNEL-DISCIPLINE. Local commit, nothing pushed, per RULING-437. This is the
chain's resting point pending Master's upward presentation; the next action on
this stream is whatever comes back through Master, not a self-initiated retry
of anything held above.
