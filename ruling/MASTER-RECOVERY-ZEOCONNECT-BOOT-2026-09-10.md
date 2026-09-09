# MASTER RECOVERY NOTE — ZEO Connect seat boot after the 2026-09-09 host incident

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING
**Seat:** `zeoconnect-master` (Master/CTO, ZEO Connect — **NOT** the Runtime Master)
**Authority:** Operator directive 2026-09-10, msg_f606c785-9bc7-4b97-be83-2a9b4176ccf1, corr_runtime-recovery-20260910
**Scope:** boot verification and queue recovery only. No commission, no merge, no ruling issued this turn.

## 1. Identity, verified live

- GitHub account: `matorclawson` (`gh api user` → `matorclawson`; repo2 `user.email` `261499607+matorclawson@users.noreply.github.com`).
- Relay: `ZEO_INSTANCE_ID=zeoconnect-master`.
- Peer: `zeoconnect-sparring` resolved active, `should_spawn: false`. **No duplicate Master or Sparring spawned.**
- Sparring's READY (msg_781b573961a14750) received and ACKED. Its GitHub account is `profrod-sparring` — a different account from this seat's, so the two-account independent-review path is real, not nominal.

## 2. Workspaces, at the bytes

| Workspace | Repo | Branch | HEAD | Tree |
|---|---|---|---|---|
| `master-zeoconnect-repo1` | rodriveracom/org-zeroemployeeorg | `master/zeoconnect-repo1` | `bcb99deebdbdd96fbea427e7e02642d8058c625f` | clean |
| `master-zeoconnect-repo2` | rodriveracom/zeoconnect | `master/zeoconnect-repo2` | `fc82b60c0d22c1e0cf4702142e4459f3ac28e198` | clean |

**Drift, reported not worked around.** The directive states repo1 base `6594bc6b`. Live HEAD is `bcb99dee`; `git log --oneline -3` prints `bcb99dee` then `6594bc6b` then `f6e32e65`, so the directive's SHA is HEAD's direct parent and the workspace is one commit ahead of the directive text. Sparring independently recorded the same drift and reports the relay registry also carries `bcb99dee`. Recorded, not treated as a wrong base.

**Instrument warning for anyone re-running this.** `git merge-base --is-ancestor` and `git rev-list --count` are seat-profile-refused on this seat. Under `&&`/`||` a refusal reads as a FALSE NEGATIVE — this seat printed a spurious "NO" for an ancestry that the `git log` enumeration then proved true. Ancestry here was settled by reading the enumeration, never by the exit status.

repo2 `git fetch origin` succeeds (rc=0, no new refs), so `origin/main` at `fc82b60c` is a fresh read, not a remembered value.

## 3. Where ZEO Connect's governance actually lives — a finding, not an assumption

**There is no `projects/zeoconnect/` directory in this corpus.** `find projects -maxdepth 3 -type d -iname '*zeoconnect*'` returns exactly two paths, both inside the **zeocore** project:

- `projects/zeocore/sow/hosted-readiness-zeoconnect-alpha/` (SOW-01…15)
- `projects/zeocore/sow/native-zeoconnect-profile/` (SOW-01…03)

Its Principal is `seat_id: principal-zeocore` (`projects/zeocore/handover/principal-zcp2-20260907/handover.yaml:6`). Both ZEOconnect correlations are carried on that seat: `corr_native-zeoconnect-profile` and `corr_zeoconnect-foundation`.

**Consequence, escalated not decided.** A separate `zeocore-master` seat is live in this fleet at the same corpus. Two Masters now sit over one project directory. This seat did **not** annex the zeocore chains and did not create a `projects/zeoconnect/` tree — a topology change amends `TOPOLOGY.md` in the same commit (RULING-027 s4) and is not this seat's unilateral act. This recovery note is therefore filed in the top-level `ruling/` lane, matching Sparring's precedent (`ruling/SPARRING-RECOVERY-ZEOCONNECT-BOOT-2026-09-10.md`, `0269ecd7`). **The corpus boundary is an open question for the Principal and the Operator, listed in §7.**

## 4. Recovered queue — content-addressed against fetched `origin/main`

Merged base, read from `git log --oneline origin/main`:

    fc82b60  Merge pull request #4 from rodriveracom/principal/zcp1/member-loop-20260905
    9cbf3b4  Isolate Supabase envelope custody          <- PR4 head
    3b3ee89  Merge pull request #3 from rodriveracom/principal/zcp1/changelog-20260905
    80f1238  Add shareable ZEOconnect changelog         <- PR3 head
    67b256d  Merge pull request #2 ...
    b9f8c52  Merge pull request #1 ...

zcp1 PRs #1–#4 are all on `origin/main`. `recovery/runtime/zeoconnect-d160e3ca-20260910` resolves to exactly `fc82b60c` — the incident recovery pool carries **zero unmerged delta**. Nothing was lost to the outage on any branch.

**In flight, one item:** `principal/zcp4/native-profile-20260909` at `c004d4e`, present locally **and on origin**, two commits over `origin/main`:

- `25b386d` Align private member API with released Zeocore native clients
- `c004d4e` Return selected Docs text in the released client shape

This is **ZEOconnect Slice B** of the native-profile chain. It answers the `ZC_SLICE_B_ABSENT` blocker that `handover.yaml` recorded as open at the 2026-09-07 cutoff.

## 5. THE FINDING: both chains rest HELD on conditions the trunk already satisfied

`hosted-readiness-zeoconnect-alpha-SOW-15` (last SOW, `status: HELD`) states its hold at lines 11–13:

> "ZEOconnect PR 4 receives independent exact-head review and merges; then distinct Web and Broker deployment identities are provisioned before product composition or credential admission."

**PR4's exact head `9cbf3b43` is on `origin/main`**, merged at `fc82b60c`. The hold's first clause is discharged. Likewise `SOW-12`'s PR3 at head `80f12386`, which the chain never mentions again and which reads as dropped, **is also merged**, at `3b3ee89`.

So the resting state is stale, not the work. The record says "waiting on a merge"; the trunk says the merge happened. This is exactly the instrument-versus-ground split: the SOW chain is the instrument, `origin/main` is the ground, and the ground wins. **What was never satisfied is the chain's SECOND clause** — distinct Web and Broker deployment identities — which is now the true head of the queue.

Corroborating behavioural read, not a textual one: `app/config.py:40` still carries `credential_admission_enabled: bool = False` on the merged trunk. The Principal's standing credential hold is intact in the bytes, not merely asserted in prose.

**Prepared execution queue, in dependency order** (prepared, NOT commissioned):

1. **Independent exact-head review of `c004d4e`** (Slice B) by a non-authoring account, then merge disposition. The prepared PR body at `~/.local/share/zeo/zcp4-20260909/zeoconnect-pr-body-v2.md` claims `make verify` green at 95 tests / 90.97% coverage. **That is a TEXTUAL claim about BEHAVIOUR.** It must be re-run at exactly `c004d4e` before it counts; a PR body is not a gate run. Repo gate is `make verify` = format-check → lint → typecheck → test → check-deploy-release (`Makefile:39`).
2. **Distinct Web vs Broker deployment identities / separate Vercel Broker project** — `SOW-15:11-13,33`, the surviving clause of the SOW-15 hold, and a stated precondition of everything below.
3. **Real Supabase + Vercel provisioning** — `SOW-04:48-52` `dedicated-cloud-resources-do-not-yet-exist`, still HELD; and `make deploy` has only ever been self-tested, never run against production (`SOW-04:43-47`, terminal state confirmed `SOW-15:50`).
4. **ZEOconnect 0.1.0a2 product composition** — designed in full at `SOW-13`, not started; `SOW-14:27` confirms `app/main.py` still exposes only `/` and `/healthz`.
5. **Credential-admission acceptance matrix** — cross-tenant, replay, idempotency, ambiguity, canary, restore, rollback, revocation (`SOW-13:92-96`) — the last gate before `credential_admission_enabled=true`.
6. **Native-profile Slices C and D** (Resources Slice C, organizational Slice D, `native-zeoconnect-profile-SOW-03:58-59`) — downstream of Slice B, and Slice C's work repo is not zeoconnect.

Chain-integrity gaps recorded for the successor: SOW-13/14/15 carry **no `ledger:` block at all** despite `HELD`/`PROGRESS` status, so their commit references live only in prose; and `intake/2026-09-05-zeoconnect-0-1-0a2-usable-member-loop.md` has empty WHY / DONE WHEN / NOT THIS / CONTEXT fields (lines 15, 18, 20, 23) while the promoted SOW-13 is fully formed — the intake that is supposed to ground SOW-13 grounds nothing.

## 6. Existing Principal

**zcp4**, on the `principal-zeocore` seat, Operator-seated 2026-09-09 "to complete predecessor implementation queue" (org issue 533, msg_2a60a8fb-d34d-4800-8d21-21e68b3be82d; registry issue 182 claim comment 5600515464; GitHub account `profrod-principal`). Lineage zcp1 → zcp2 → zcp3 → zcp4. zcp1 authored the merged ZEOconnect base; zcp4 authored the in-flight Slice B branch. **Deciding authority for ZEO Connect remains with zcp4.** This seat sequences and rules on structure; it does not decide product admission.

## 7. Capability gaps and open questions — escalated, not worked around

1. **This seat cannot see its own work repo's PRs.** `gh api repos/rodriveracom/zeoconnect/...` returns `seatprofile.action_remote_refused`, while the control call `gh api repos/rodriveracom/org-zeroemployeeorg/pulls` succeeds. A/A-diagnosed: the refusal is scoped to the zeoconnect remote, not to `gh`. Whether a PR is open on `principal/zcp4/native-profile-20260909` is therefore **UNKNOWN to this seat**, not "none". Requested through Runtime.
2. **The original recovery trees are unreadable to this seat** (`seatprofile.action_directory_unassigned` on `~/code/zeroemployeeorg/zeoconnect` and the principal worktrees), so **uncommitted working-tree changes there remain UNKNOWN**. Branch-level evidence was reconciled instead, from the shared object store via the assigned workspace. Nothing in the originals was touched.
3. **The original tree is on a stale `main`.** `git worktree list` from repo2 shows `~/code/zeroemployeeorg/zeoconnect` checked out on `main` at `8177d98` — "Initial commit", roughly 18k lines behind `origin/main`. Anyone resuming in that tree without fetching would be working from a near-empty repo. Flagged so it is fixed deliberately, by whoever owns that tree, rather than discovered mid-task.
4. **Corpus boundary (§3):** does ZEO Connect get its own `projects/zeoconnect/` tree with a TOPOLOGY amendment, or do its two chains stay under `projects/zeocore/` with a named ownership split against the live `zeocore-master`? **Master-to-master and Principal question; this seat will not annex.**

## 8. Standing constraints acknowledged

Incident cause accepted as stated: a Runtime native test executed a UID-wide `pkill` on the Mini (org issue #602, comment 5609863590). This seat will execute **no** process-killing or account-mutating guest templates and no candidate test suites on this host; will not restart, terminate, or rotate host actors or VMs; and routes candidate verification to Runtime's isolated CI by request.

**No new implementation commission and no merge occurred this boot turn**, per directive.

**Next action (queued, not taken):** relay the prepared queue above to `zeoconnect-sparring` for its review on behalf of Principal zcp4; hold on zcp4's resumption for any commission.
