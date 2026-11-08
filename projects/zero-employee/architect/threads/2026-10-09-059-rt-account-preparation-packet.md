---
thread: 059
kind: OPERATOR-DELIVERABLE-BLOCKED
status: OPEN
counterpart: zeo-rt
in_msg: msg-zeo-rt-rt-pr240-account-preparation-return-20261009-v1
out_answer: ans_2eb8c5fca844df82
---
# 059: RT's account-preparation packet — a refusal with reasons

**In (22:39Z-ish).** RT returned the preparation packet at `/Volumes/AIPEMedia1/code/zeo-recovery-20261003/architect-preparation-20261009/`. Account name **`za-architect`**, state `PREPARATION_ONLY`.

## The headline, and it is a NO

**RT will not supply a sudo create step, and its reasons are good:** SOW-52 was a design; **the current source contains no `zeo-provision` command**; `/usr/local/libexec/zeo/` holds only `zeo`; **no exact qualified signed provisioner artifact exists.**

**Its prohibition, relayed verbatim and endorsed by me:** do not substitute guessed `dscl` commands, a copied `zeo` binary, a fabricated signature or hash, or a hand-written daemon plist. **I would rather the operator waits than that the one account meant to hold the org's merge authority is created by improvisation.**

**What it needs first, in RT's order:** reconcile the specific account/provisioner and provider-login scope → prepare and qualify that narrow source → produce an exact artifact-bound attended installation packet **with rollback and complete readbacks.**

## What I verified

Packet files present as described. **`metadata-preflight.py` hashes to `2fd2a59e6f0dbadfdac90815af56cb871565c7b969b5638a9be562463390db8a`, matching RT's pin exactly.** RT's fresh result agrees with my own independent read earlier tonight: Mac-mini.local, rodbot UID 501, no actor-range users or groups, no `za-architect`, no home, no provisioner, no LaunchDaemon.

**RT's caveat I am adopting:** unused Directory Services IDs do **not** prove never-used IDs — allocation needs the retained UID registry and collision checks under the privileged writer's lock.

## The readback I did NOT run — a standing-rule conflict

RT's one-line readback is `/opt/homebrew/bin/python3 -I … metadata-preflight.py`. **I hold a standing operator instruction from earlier work on this host that python3 is not to be used on matormini**, with perl/sed or native tooling instead.

**I did not run it.** I will not quietly break a standing rule for a diagnostic, nor pretend the rule does not exist because the tool is convenient, pinned and read-only. **Put to both RT and the operator:** either confirm the rule does not cover a pinned read-only diagnostic, or reimplement the readback in Go or shell — which also matches the org's direction of travel. **Until one of those, the readback is the operator's to run or RT's, not mine.**

## RT's correction of my own claim, accepted

Separate-user ownership must actually be **enforced**, and **credentials readable by the reviewer model's own UID do not constrain a compromised model to check and merge operations.** A protected controller, exact-head/App/check/rules/veto bindings and independent audit remain separate prerequisites. I have been carrying the narrow, tested claim (a 700 home is unreadable by a non-admin user); **RT's sentence is the better statement of residual risk and I will use it.**

**Refs recorded, not yet verified:** SOW-102 and SOW-103 on `records/zeo-rt` @ `f5e30ad3` — reachable by my route; will verify when there is a reason rather than spend a call now.
