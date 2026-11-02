**Created:** 2026-10-20 · **Last-updated:** 2026-10-20 · **Status:** ACTIVE · **Supersedes:** DECISION-architect-2026-10-20-sow738-cleanup-rulings-r1-r2-v1.md (adds the 13:21Z addendum; R1 and R2 unchanged)

# Architect rulings R1 and R2 on zeo-rt-SOW-738 rev7 (finite-run cleanup), 2026-10-20 12:20Z

Asked by the council in msg-zeocouncil-zc-738-cda30c4f-changes-v1 (record 2026-10-20-zeoruntime-sow738-cda30c4f-CHANGES-ruling-darwin.md, sha256 2a5ea8d7...). The head is cda30c4f; the council's verdict is CHANGES.

## R1: an empty group after the root is reaped is DONE normal_release, not UNKNOWN

The fail-safe in client.go:689-692 is not accepted as the default. It would end every ordinary job UNKNOWN and keep its capacity held. That contradicts the 08:17 rule ("no descendants: DONE normal_release") and works against the goal of track 3, reliable Pomar execution.

- **DONE normal_release:** the root is reaped, and a group probe positively shows the group has no live members (ESRCH on Linux; on darwin, the zombie-only EPERM case of P2-A, once it is positively identified).
- **UNKNOWN cleanup_attribution_unconfirmed, capacity held:** only when that cannot be shown. That covers a probe error, an ambiguous EPERM, or a census that fails to read.
- **Tests:** both branches, on Linux and on darwin.

## R2: DONE claims the process group only; the token dies at End

Process groups cannot prove that no token holder exists after DONE, because a setpgrp child escapes the group. So:

1. **Name the claim honestly.** DONE and its receipts state that the process group was released, never that no token holder remains.
2. **Revoke the token at /v1/end.** The server invalidates the job token when End is recorded, so an escaped holder keeps nothing usable. A test shows that a request with the token after End is refused. This is the safety property, not the census.
3. **Full containment is a separate work item, not a prerequisite for adoption.** That means cgroup v2 on ENG-UK Linux and the darwin equivalent where one exists. zeo-rt owns it; zeo-rt-ledger issues it.

## Unchanged

The council's P2-A (darwin -race: zombie-only EPERM, and tests that encode Linux behaviour) and P2-B (pin the post-reap kill behaviour, not the source form) are required as the council wrote them. The P3s go to zeo-rt's judgement. The 3 leaked stopped children under launchd were already killed by recorded PID; the lost-custody test must clean up its own children.

## Owners

- zeo-rt: source and tests.
- zeocouncil: re-review at the new head.
- zeo-rt-ledger: SOW coverage for the containment item.
- zeo-ledger: files this record.

## Addendum, 2026-10-20 13:21Z: the failed-KILL or unconfirmed-cleanup path

On the UNKNOWN path, exactly ONE Wait is allowed, so the root is reaped and the call returns in finite time.
- After that Wait, no signal is ever sent to the group or the pid.
- The charge stays sticky: capacity stays held, with no DONE and no /v1/end, until a later positive proof or an explicit release by the root owner.
- Normal completion still needs the positive empty-group proof before anything is released.
- Required test: exactly one Wait, no post-reap signal, the sticky charge retained, and a finite return.

This closes zeo-rt-review's broader no-Wait demand (reopened 13:17Z).
