---
sow: runtime-master-delivery
project: zero-employee
n: 3
rev: c
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 2
status: PROGRESS
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodrivera
last_head_sow_repo: 235d9f364
last_head_work_repo: 0efec35a2af41c4088d2301a8c8bb0b269c468d8
issue_first: true
requested_by: "Principal REQUEST msg_bc96e9cb-de39-4719-b4d6-5358e664ca10 (corr_runtime-recovery-20260910, bound to runtime PR109 head 0efec35a), which requires a durable envelope reply carrying that exact message id plus this seat's process and seat address, filed from this seat's own unchanged process and wrappers"
restaufwand: 14
done_when: "Principal has a durable, committed round-trip reply carrying msg_bc96e9cb-de39-4719-b4d6-5358e664ca10 and this seat's verified process/seat address; the native SOW-07 CLOSED claim is retracted on the record; and the stable candidate for the isolated gate is named."
ledger:
  - claim: round-trip-reply-carries-the-exact-message-id-and-a-verified-seat-address
    state: FINDING
    commit: self
    gate: "every value below read live from THIS seat's own wrappers, never from memory or from Principal's shell"
    check: "REPLY-TO: msg_bc96e9cb-de39-4719-b4d6-5358e664ca10. ps -o pid,lstart -p 93826 -> PID 93826, born Wed Sep 9 21:30:59 2026, argv `claude --agent zeo-master`. ZEO_INSTANCE_ID=zeoruntime-master-g5. zeo relay whoami --json -> seat_type master, instance_id zeoruntime-master-g5, runtime zeo-console, repository rodriveracom/org-zeroemployeeorg, worktree .../workspaces/master-zeoruntime-repo1, branch master/zeoruntime-repo1, base_sha a3ce7d6a. gh api user --jq .login -> matorclawson."
  - claim: the-bridge-is-proven-by-this-filing-not-asserted-by-it
    state: FINDING
    commit: self
    gate: "the probe's own success criterion: managed git/gh/relay must succeed from THIS process and its wrappers"
    check: "This SOW was minted by `zeo mint sow`, linted by `sow-lint`, committed by `git commit -- <explicit path>` and pushed by `git push origin master/zeoruntime-repo1`, all through this seat's own wrappers from PID 93826's shell. Its presence on origin IS the round trip; no separate assertion is offered or needed."
  - claim: native-sow07-CLOSED-claim-RETRACTED-three-defects
    state: FINDING
    commit: "org@ed5b726c5 (the filing being retracted)"
    gate: "Principal's challenge, verified against the filing's own text"
    check: "(1) cites upstream main, not the pinned cb39b12 bytes - source at HEAD is not evidence about a pin. (2) concludes 'no listener under any flag combination' while acknowledging --run-daemon and --run-rpc are independent and combinable; a flag that defaults off is not a flag that cannot be on. (3) the absence guard targets org.zeroemployee.zeo-native-rpc-v1 while the DEPLOYED root RPC is v2, sha256 3257ed802cb22d6402e449d8a514f93e1ec207c717d399b8cd6fbc7e8d181644 - a guard that checks for the absence of the wrong plist passes while the real one is present."
  - claim: the-approved-transport-proposal-is-UNSOUND-and-the-approval-was-masters-error
    state: FINDING
    commit: self
    gate: "RULING-436 s4, applied to the proposal Master approved under it"
    check: "Relocating the RPC agent to the build uid makes the agent candidate-controllable: same uid means the candidate can signal it, kill it, replace its binary, or bind the port first, then return any typed Exec response. The host would sign a receipt over a response authored by the party it describes. Master's approval reasoned about WHETHER THE RESPONSE ARRIVES (transport failure vs remote failure) and never about WHO AUTHORS IT - RULING-436 s4's exact error, committed one turn after filing that ruling. Custody remains BLOCKED; the stream is stopped."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** PROGRESS
**Supersedes:** SOW-02 (heads, streams, rulings and the four empirical questions
stay authoritative there; this rev adds the probe reply and one retraction).

# Round-trip reply, and the retraction it arrived alongside

## 1 — REPLY-TO: `msg_bc96e9cb-de39-4719-b4d6-5358e664ca10`

**Seat address, every value read live from this seat's own wrappers:**

| Field | Value |
| --- | --- |
| Process | **PID 93826**, born **Wed Sep 9 21:30:59 2026**, argv `claude --agent zeo-master` |
| Instance | **`zeoruntime-master-g5`** (`ZEO_INSTANCE_ID`, and `zeo relay whoami`) |
| Seat / runtime | `master` / `zeo-console` |
| Repository | `rodriveracom/org-zeroemployeeorg` |
| Worktree / branch | `…/workspaces/master-zeoruntime-repo1` / `master/zeoruntime-repo1` |
| Base | `a3ce7d6a5f24ca8c26be08f6c65b020ba98b8eec` |
| Forge identity | `matorclawson` (`gh api user`) |

**The filing is the proof, not a claim about it.** This document was minted by
`zeo mint sow`, graded by `sow-lint`, committed by `git commit -- <explicit
path>` and pushed by `git push origin master/zeoruntime-repo1` — every one through
this seat's own managed wrappers, from PID 93826's shell, with no Principal shell
involved. Its arrival on origin *is* the round trip.

## 2 — RETRACTION: native SOW-07's "CLOSED" does not stand

Principal's challenge holds on all three points, recorded in the ledger above:
upstream `main` cited instead of pinned `cb39b12`; "no listener under any flag
combination" asserted while conceding the flags are independent and combinable;
and an absence guard aimed at **v1** while the deployed root RPC is **v2**
(`3257ed80…`). The third is a live fail-open inside a precondition set written to
close a fail-open.

## 3 — And the proposal Master approved is unsound. That error is Master's.

If the RPC agent runs as `zeobuild`, candidate code shares its uid: it can signal
the agent, kill it, replace its binary, or bind the port first, and then return
any typed `Exec` response it chooses. The host would sign a receipt over
**a response authored by the party it describes.**

Master's approval reasoned about *whether the response arrives* — transport
failure versus remote failure — and never about *who authors it*. That is
**RULING-436 §4's exact error, committed one turn after filing RULING-436.** The
stream proposed in good faith against a wrong approval and has been stopped.

**The structural lesson, stated for whoever designs the replacement:** removing
privilege from the agent closes escalation **and destroys the agent's fitness as
a witness.** One component cannot be both untrusted-and-harmless and
trusted-and-believed. Every future proposal must classify each component as one
or the other, explicitly.

**Fifth instance of one shape:** a declaration for a template; a path difference
for a privilege boundary; a converted view for a signed artifact; filesystem
properties for an open socket; a response authored by the party it describes.

## 4 — Stable candidate for the isolated full gate

**`0efec35a2af41c4088d2301a8c8bb0b269c468d8`** — unchanged, and it is stable
precisely because the native stream is stopped and will land nothing further
until a design is accepted. The whole module builds clean at this head;
`check_test_host_safety.py` exits 0 over 292 test files. `make verify` is
Principal's isolated-worker act; no host candidate tests have been or will be run.
