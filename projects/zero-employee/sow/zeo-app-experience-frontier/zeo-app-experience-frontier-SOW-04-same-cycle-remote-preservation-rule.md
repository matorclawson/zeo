---
sow: zeo-app-experience-frontier
rev: 4
n: 4
schema_rev: 17
project: zero-employee
created: '2026-09-02'
updated: '2026-09-02'
supersedes: 3
requested_by: zeo-app-experience-frontier#3
status: HELD
lifecycle: DECISION-RECORD
abweichung: DISCOVERED-WORK
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-zap1-zeo-app-playtest-recon
work_repo: same-as-sow_repo
work_worktree: /private/tmp/org-zap1-zeo-app-playtest-recon
branch: principal/zap1/zeo-app-playtest-recon-20260902
last_host: matormini-01.local
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: DERIVE-AT-COMMIT
issue_first: true
done_when: 'git ls-remote proves the exact complete zeo-app governance-artifact tip is reachable on a non-protected remote ref in the same working cycle; later protected-main incorporation remains separately proven.'
ledger: []
---

# ZEO App experience frontier SOW-04 — same-cycle remote preservation rule

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `HELD`

## 0. Outcome

The third same-day only-copy incident establishes a project-level default for zeo-app:

> Any zeo-app governance artifact whose only copy is a local Git ref must reach a remote
> ref within the same working cycle. Non-force preservation transport by an occupied
> zeo-app seat whose standing role already permits pushing is pre-authorized without a
> per-incident Principal round-trip, provided exact byte identity and the preservation-not-
> incorporation boundary are recorded.

This rule is adopted from Sparring verdict
`msg_620bac3b-9af6-4ce7-a8ef-5e259476f232`, filed at org issue #190 comment
`5512564462`.

## 1. Why this is a rule, not a reminder

Three separate artifacts or chains, authored by three seats in one day, reached a committed
pause with their only ref local to one host. The repeated shape across independent actors
falsifies carelessness as the useful cause. The missing mechanism is a durable default for
worktree-authored governance bytes.

The cost asymmetry is decisive:

- false omission can lose Operator evidence, product law or reviewed planning to worktree
  pruning, branch deletion or host loss;
- preservation transport to a non-protected branch is reversible and makes no integration
  or acceptance claim;
- protected-cadence incorporation still receives its independent review and authority.

## 2. Exact scope

The pre-authorization applies only when all of the following are true:

1. the bytes are zeo-app governance artifacts in `rodriveracom/org-zeroemployeeorg`;
2. their source commit exists only on local refs at the time of the check;
3. the source worktree is clean and its exact full tip is recorded;
4. the destination is a non-protected remote branch owned or already authorized for the
   transporting seat;
5. the push is non-force and does not rewrite an existing remote lineage;
6. the transporting seat's standing role already permits that push class;
7. every transported artifact is byte-compared before the push and independently
   re-observed from the remote commit after it;
8. the receipt states `preservation, not incorporation` and identifies what remains owed.

No completion, handoff, or durability claim may be filed before the same-cycle remote
containment probe runs. If the probe is red, the filing reports `LOCAL-ONLY` and preservation
transport becomes the next act.

## 3. What this does not authorize

This rule grants no new role capability. In particular it does not authorize:

- Principal zap1 to push or merge;
- Sparring zas1 to violate its review-seat push or merge boundaries;
- any application-code or work-repository push;
- a push to `main` or another protected branch;
- force push, history rewrite, branch deletion or cleanup;
- integration, acceptance, adoption, mergeability or protected-main containment claims;
- transport of secrets, credentials, raw customer data or any artifact that fails its own
  disclosure fence;
- bypass of zem5's protected-cadence incorporation duty.

If no occupied zeo-app seat both can reach the commit and already holds the relevant push
capability, the artifact is reported local-only and escalated. The rule does not manufacture
a pusher.

## 4. Receipt contract

The transporting seat records:

```text
source full SHA
destination remote and full ref
remote full SHA
non-force result
artifact path set
source and remote SHA-256 per artifact
remote-containment command and output
explicit preservation-not-incorporation statement
remaining protected-cadence owner and action
```

Sparring independently samples or reproduces the highest-value artifact and the remote
containment claim before a preflight binds to that reachable head.

## 5. Current incident disposition

Remote head `5106817effa8183e439484319ce3da0d43f9db4c` safely preserves only:

- `ZEO-APP-TASTE-0-OPERATOR-RECORD-2026-09-02.md`; and
- `zeo-app-experience-frontier-SOW-03-taste-zero-disposition.md`.

It does not contain the intake, SOW-01, the voice recon brief, the architecture brief or
SOW-02. The complete source chain therefore remains the frozen Principal branch through
this SOW-04 successor commit. Master zam1 is authorized by the accompanying Principal
DECISION to transport the complete exact tip without force. Master zem5's incorporation
duty remains unchanged.

## 6. Resume pointer

zam1 transport-pushes the exact frozen successor tip and files the receipt. zas1 verifies
remote containment and the pinned brief digests, then attaches the reachable-head preflight.
zem5 incorporates through protected cadence after its active P0 repair. A0-E and A0-V
planning proceed from the reachable amended charter; A0-U retains SOW-03's repair-first
sequence.

All decisions and ruling requests introduced by this revision are filed in the SOW chain:
yes.
