# SPARRING RECOVERY NOTE — ZEO Newsroom seat, 2026-09-10

> **Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** DONE

**Seat:** zeonewsroom-sparring (Sparring, ZEO Newsroom — NOT Runtime Sparring)
**Authority:** Operator directive 2026-09-10 (msg_8fd1f3e7-1a06-4ac9-a12f-c0f68f19fc25,
corr_runtime-recovery-20260910). Existing project Principal retains deciding authority.
**Scope of this note:** boot verification + queue recovery only. No commission, no merge,
no verdict on any open work is issued here. Attestation scope as always: consistency
with doctrine, not that bytes are what a stream says they are.

## 1. Verified identity

- GitHub account: `profrod-sparring` (ground: `gh api user --jq .login`; `gh auth status`
  itself is seat-refused — the API read is the instrument that ran).
- Relay identity: `zeonewsroom-sparring`, seat_type `sparring`, runtime `zeo-console`,
  status active, write_authority none (ground: `zeo relay whoami --json`).
- Assigned peer: `zeonewsroom-master` registered and active on the relay;
  `should_spawn: false` — no duplicate seats spawned, none will be.

## 2. Verified workspaces (all clean trees)

| Workspace | Repo | Assigned SHA | Actual HEAD | Verdict |
| --- | --- | --- | --- | --- |
| sparring-zeonewsroom-repo1 | rodriveracom/org-zeroemployeeorg | 6594bc6b | bcb99dee | assigned SHA is a proven ancestor; drift is exactly one recovery-trunk commit ("Record resumed fleet recovery and first managed Core pair"). Noted, not fought. |
| sparring-zeonewsroom-repo2 | rodriveracom/zeonewsroom | 62266f3a | 62266f3a | exact match |
| sparring-zeonewsroom-repo3 | rodriveracom/org-ducktyper-ai | 5fe1e12d | 5fe1e12d | exact match (= directive BOUND TO) |

Original recovery-source trees (`/Users/rodbot/code/zeroemployeeorg/zeonewsroom`,
`/Users/rodbot/code/ducktyper-ai/org`) are mechanically unassigned to this seat
(`seatprofile.action_directory_unassigned`) — they cannot be overwritten from here, which
is the directive's constraint enforced at the mechanism layer. Reconciliation used
already-fetched remote refs instead. Remote GitHub API for the project repos is also
seat-refused (`action_remote_refused`); PR-state claims below rest on local
remote-tracking refs, which are the fetched ground.

## 3. Existing Principal and seat lineage (from the bytes)

The zeonewsroom Principal's record is the SOW chain in org-ducktyper-ai under
`projects/zeonewsroom/sow/`. Chain walked to its tail:

- Merged tail on org main (5fe1e12): `zeoconnect-integration-SOW-03` — status HANDOVER,
  relieved by operator 2026-09-06, authoritative work head
  `zeonewsroom@293d2200`, bound by RULING-202 + three relay messages, fail-closed
  production boundary explicit.
- **True resting tail, UNMERGED:** branch `stream/zeonewsroom-deployment-handover`
  (tip 3276dad, a merge of org main into it) carrying SOW-04 (deployment proof:
  scoped Postgres identities, privilege matrix, signed fake canary), SOW-05 (private
  network exposure), SOW-06 (HANDOVER, 2026-09-07, relieved by operator after the
  matormini deployment became remotely reachable) plus the ZEOconnect envelope-custody
  verdict. This branch is EVIDENCE TO RECONCILE — it is the stream's latest governance
  record and must not be treated as superseded by the recovery workspaces.
- Principal is not currently a live relay instance (relay shows exactly master +
  sparring). Per the directive, Master prepares the queue and Sparring reviews it for
  the existing Principal to resume; Principal's deciding authority is intact.

## 4. Record-vs-bytes reconciliation (one material delta)

SOW-06 states Newsroom PR #4 "is open at handover; its two commits must not be
described as merged until GitHub says so." GitHub has since said so: fetched
`origin/main` of rodriveracom/zeonewsroom is `62266f3a` = "Merge pull request #4",
and SOW-03's head `293d2200` is a proven ancestor (empty `HEAD..293d2200` range).
So work-repo main = SOW-03 head + PR #4 (scoped Postgres roles, private-network API).
The record lags the bytes by one merge; the recovered queue below is stated against
the bytes.

## 5. Recovered authorized queue (for Master to prepare; Sparring will review)

From SOW-06 `next_three_acts` + SOW-03 "Exact remaining work", reconciled with PR #4
merged:

1. Verify the live matormini private-network deployment against the now-merged main
   (health/ready/docs endpoints named in SOW-06); confirm deployed image revision
   `zeo-newsroom:a301bc9` vs merged `62266f3a` — deployment may lag the merge commit.
2. Reconcile current Zeocore and ZEOconnect main BEFORE implementing any hosted
   contract (SOW-06 act 2; SOW-03 items 3–4: production Runtime verifier, typed hosted
   ZEOconnect gateway only against canonical upstream contracts).
3. Implement only the next upstream-grounded production slice, keeping the fake local
   service available (SOW-06 act 3; SOW-03 items 5–7 remain gated: Storage adapter,
   outbox/staged capabilities, GHCR publication only after approval).
4. Governance housekeeping: merge `stream/zeonewsroom-deployment-handover`
   (SOW-04/05/06) into org-ducktyper-ai main so the chain's resting tail is on trunk —
   Master's act, not started this boot turn.

Standing bindings unchanged: RULING-202, msg_232c9b49, msg_f5a7fe02, msg_fc7c9275;
Runtime owns authority, ZEOconnect owns credentials/providers, Newsroom owns editorial
state; production never accepts local provider credentials or Supabase service_role;
no live provider read/write, no public image or PyPI publication authorized.

Per the operator's incident directive: no process-killing or account-mutating templates
run on this host; candidate verification goes through Runtime's isolated CI.

## 6. Status

READY. No implementation commissioned, nothing merged, no duplicate seat spawned.
Awaiting Master's prepared execution queue for review on behalf of the existing
Principal.
