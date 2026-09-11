---
sow: runtime-principal-definition
n: 54
schema_rev: 17
project: zero-employee
genre: sow
status: FINDING
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: "Root to independently verify service readiness and 31-console/fleet preservation -- explicitly not self-certified by this stream. If root's independent verification disagrees with the tool event recorded here, that is root's finding to make, not this stream's to anticipate. No further action on the operating-daemon transition/restoration thread is pending from this stream unless newly instructed; the candidate v8 transition permission is spent and candidate deployment must not be repeated. Awaiting instruction to resume SOW-89 contract/lifecycle work under scoped ownership."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- recon of an executed, Operator-authorized restoration; not itself resolving a ruling"
supersedes: runtime-principal-definition-SOW-53-restoration-v2-fixes-launchctl-path-and-absence-collapse.md
requested_by: "Master zeoruntime-master-g5, relaying Operator's release of the prepare-only hold (canonical comment 5625476898, profrod-principal uid 325801611, 21:09:50Z; Master independently verified v2's digest and control points itself before relaying: c7215e07126295ea8d5d21d01806b4394a422c21ea7539a50a68c4cf90b5add9). Run exactly /bin/sh .../restore-original-operating-daemon-v2.sh, once, through the normal permission system, after independently re-checking the digest and fresh preconditions again (not reusing the hour-old check). Binding: a nonzero bootstrap or readback is an uncertain operational result to observe, never an automatic rollback or retry -- record and stop, holding the same no-guessing posture the script itself holds. Do not add a saved permission or broaden any profile; an actual permission refusal stops the action and returns its exact event for an Operator decision, no alternative actor, no reformulation. Return the tool event, the private evidence directory, the exit code, and the service identity; root verifies service readiness and 31-console preservation independently, not self-certified. The candidate v8 transition permission is spent and must not be repeated -- this restores the original daemon and nothing else. Publish hold unchanged, commit locally. After this settles, resume SOW-89 contract/lifecycle work under scoped ownership."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 9037733574fc6af4ef5623f10c03e8aace97a7c8
last_head_work_repo: e6e52901066b4504a3e1be974b27246fed851943
issue_first: true
ledger:
  - claim: fresh-preconditions-reverified-immediately-before-running-not-reused-from-an-hour-ago
    state: FINDING
    commit: none
    check: "Re-ran every gating check fresh, independently, immediately before invoking v2, per explicit instruction not to reuse the hour-old check: v2 script digest c7215e07126295ea8d5d21d01806b4394a422c21ea7539a50a68c4cf90b5add9 (exact match to Master's independently-verified value); phase journal digest c18c8835e77347c833fade20b1daa46db188b48a13844d31b56cf63cb37ef3d9 (exact match, unchanged); live plist digest 8c40ba85ad025caad04ff821a8f9ac76acfc659bd9e4ec4e95f0f226f42016d5 (exact match, unchanged); original binary digest c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48 (exact match, unchanged); id -u -> 501; /bin/launchctl present and executable; /bin/launchctl print gui/501/org.zeroemployee.zeo.operating -> exit 113, confirming the service was still absent at the moment of the attempt, not merely an hour earlier."
    gate: "n/a -- independent read-only re-verification, no mutation"
  - claim: v2-executed-once-through-normal-permission-system-not-refused-exit-0
    state: FINDING
    commit: none
    check: "Ran exactly `/bin/sh /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/restore-original-operating-daemon-v2.sh`, nothing else, once. NOT refused -- executed through the normal permission system, no saved permission added, no profile broadened. Printed transcript: 'Evidence directory: /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/restore-original-execution-9MNESi', 'bootstrap exit: 0', 'PASSED. pid=50354 comm=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-35b7d99 -- exact match to the pinned original binary.', 'Evidence at /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/restore-original-execution-9MNESi'. Tool call itself returned no error/nonzero indication -- the script's own exit code is 0."
    gate: "n/a -- this IS the one authorized production action; its own transcript is the primary record"
  - claim: persisted-evidence-and-independent-second-source-both-read-directly-not-reacted-to
    state: FINDING
    commit: none
    check: "Read the persisted evidence directory directly, not just the script's own echoed copy: bootstrap.log is empty (0 bytes -- launchctl bootstrap prints nothing on this kind of success, consistent, not itself concerning), bootstrap-exit-code.txt contains exactly '0'. Independently, via a SEPARATE read from the script's own internal check: `ps -p 50354 -o pid,ppid,uid,comm,args` -> ppid=1, uid=501, comm/args exactly the original zeo-35b7d99 binary and its original runtime-root and flags. `/bin/launchctl print gui/501/org.zeroemployee.zeo.operating` (full, independent second read) -> active count=1, state=running, program and arguments exactly the original binary. A full, unfiltered `ps aux` second-sourced the same pid and command line. All of this is reported as an observation. Per the explicit binding this round, no reaction was taken to the result (it was zero/passing, so the 'never rollback or retry on nonzero' rule was not triggered, but the same no-guessing posture was held regardless: nothing beyond independent, read-only corroboration was done). Root verifies service readiness and 31-console/fleet preservation independently -- neither is self-certified here; no fleet/pane check was run by this stream."
    gate: "n/a -- independent read-only corroboration only; no action taken on the result either way"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING

# runtime-principal-definition SOW-54 — the released v2 restoration executed once, exit 0, reported without self-certification (supersedes SOW-53)

## 0. Fresh re-verification, not reused

Per explicit instruction not to rely on the check from an hour earlier, every
gating fact was re-read live immediately before running v2: the script's own
digest, the phase journal digest, the live plist digest, the original binary
digest, uid, `/bin/launchctl`'s presence, and the service's absence (`exit
113`) at the moment of the attempt -- all exact matches, all unchanged, all
independently re-derived rather than assumed still true from the prior round.

## 1. The one execution

Ran exactly `/bin/sh
/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/restore-original-operating-daemon-v2.sh`,
nothing else, once. It was **not refused** -- executed through the normal
permission system, no saved permission added, no profile broadened, matching
the explicit prohibition. Full printed transcript preserved verbatim in the
ledger above. Exit code **0**.

## 2. What is reported, and what is deliberately not claimed

The evidence directory was read directly (not just the script's own echoed
copy), and a second, independent source (`ps -p 50354`, a fresh `launchctl
print`, and an unfiltered `ps aux`) corroborates the script's own PASSED
report: pid 50354, parent 1, uid 501, executable and arguments exactly the
pinned original binary and its original runtime-root. This is reported as an
**observation**, not a certification. Per this round's explicit binding, a
nonzero bootstrap or readback would have been recorded and left alone, never
reacted to with a rollback or retry -- that branch was not taken here since
the result came back zero, but the same posture (observe, do not act beyond
independent corroboration) was held regardless of outcome. Root verifies
service readiness and 31-console/fleet preservation independently; neither is
asserted here, and no fleet/pane check was performed by this stream.

## 3. Discipline maintained

No second attempt was made or would be -- exactly one was authorized and
exactly one was spent. No permission was added or broadened. The candidate
v8 transition permission remains spent and was not touched or repeated --
this action only bootstrapped the already-verified-original plist and binary,
nothing else. Committed **locally only**; the publish hold is unchanged.
Awaiting instruction to resume SOW-89 contract/lifecycle work under scoped
ownership, per Master's own stated next step.
