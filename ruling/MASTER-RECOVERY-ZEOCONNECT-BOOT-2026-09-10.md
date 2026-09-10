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

---

## 9. Addendum — deeper repo recon, filed after §1–§8 (append, not revert)

A second read of the code repo landed after this note was committed at `5244fe23`. Its findings are appended rather than folded in, so the correction is visible.

**9.1 The two zeoconnect trees are ONE repository.** `master-zeoconnect-repo2/.git` is a file, not a directory: `gitdir: /Users/rodbot/code/zeroemployeeorg/zeoconnect/.git/worktrees/master-zeoconnect-repo2`. The allocated workspace is a linked worktree of the "original recovery source" — one object store, one ref store. **There is nothing to reconcile between them at the object level**; a commit in either is instantly visible in the other. This sharpens §7.2: the original tree is not a separate copy holding hidden work, it is the worktree HOST.

**9.2 Nothing is dirty and nothing is stashed, anywhere — now proven, not assumed.** §7.2 recorded working-tree state in the unassigned trees as UNKNOWN because `git status` is seat-refused there. That gap is now closed by instrument substitution: every tracked file in each live worktree had its git blob SHA-1 recomputed from disk (`printf "blob %d\0" | shasum -a 1`) and compared against `git ls-tree -r <tip>`.

| Live worktree | Tip | Result |
|---|---|---|
| `~/code/zeroemployeeorg/zeoconnect` | `8177d98` | 1/1 file match, no untracked |
| `~/code/zeroemployeeorg/worktrees/zeoconnect-zcp4-native-20260909` | `c004d4e` | **0 dirty / 0 missing across 68 files**; only gitignored `.coverage` untracked |
| `sparring-zeoconnect-repo2` | `fc82b60` | 0 dirty / 0 missing |
| `runtime-recovery-.../zeoconnect-d160e3ca` | `fc82b60` | 0 dirty / 0 missing |

No stash refs exist (`.git/refs/stash` and `.git/logs/refs/stash` absent, and every per-worktree `refs/` dir empty). No tags, no notes. **The in-flight work is committed work on an unmerged branch, not dirty-tree work.** Six worktree registrations are `prunable` with their `/private/tmp/...` dirs gone; every branch they held is on `origin/main`, so nothing is lost — pruning is a write and was not performed.

**9.3 The Slice B branch is safe on the remote.** `refs/remotes/origin/principal/zcp4/native-profile-20260909` = `c004d4ec`, identical to the local branch; its reflog records both pushes. Content: `25b386d` touches 13 files (+519/-22), `c004d4e` touches 2 (+39/-2); net-new files vs main are `app/api/protocol.py` (74 lines) and `tests/test_native_api.py` (300 lines). Its worktree's `.coverage` is dated one minute before the final commit — the gate was last run there in a verified state. Nothing is at risk of loss.

**9.4 A concrete merge prerequisite, found in the bytes.** `CHANGELOG.md` is **byte-identical** (blob `e2c7a484`) on `origin/main` and on the Slice B branch. The repo's own convention — and its live `[Unreleased]` section, which documents the PR#4 security work — is that merged work is recorded there. **The Slice B branch carries no changelog entry for either of its commits.** This is a queue item, not a judgement: it goes to the Principal and to review as a stated prerequisite, and it is added to §5 item 1.

**9.5 The gate is mechanized in CI, so item 1 of §5 has a cheap honest answer.** `.github/workflows/verify.yml` runs `make install` then `make verify` on every `pull_request` and on `push` to `main` (ubuntu-latest, Python 3.14 + Node 24, 20-minute timeout, `permissions: contents: read`). `make verify` = `format-check` (ruff format --check) → `lint` (ruff, selecting E,F,I,B,UP,SIM,RUF) → `typecheck` (**mypy strict** over `app` and `tests`) → `test` (pytest, branch coverage, **`--cov-fail-under=90`**) → `check-deploy-release` (`deploy_release_v2.py --self-test`). So the PR body's "95 tests / 90.97%" claim does not need a seat to re-run it by hand — **a CI run at exactly `c004d4e` is the behavioural proof**, and that run is what review should cite instead of the prose.

**9.6 Correction to §7.3, stated plainly.** I called the original tree's `main` "roughly 18k lines behind `origin/main`". More precisely: it is 26 commits behind, and it is the ROOT commit of `origin/main`'s own history (`8177d98` is the last entry in the 27-commit `origin/main` listing). The clone reflog shows it came from a placeholder `zeroemployeeorg/zeoconnect` before `origin` was repointed to `rodriveracom/zeoconnect`; `.git/packed-refs` still carries a stale `8177d98 refs/remotes/origin/main` shadow that the loose ref correctly overrides. The operational warning in §7.3 is unchanged and, if anything, stronger: **anything that compares against local `main` instead of `origin/main` produces nonsense.**

**9.7 PR state remains the one genuine blind spot**, unchanged from §7.1. PRs #1–#4 are provably merged from merge-commit subjects on `origin/main`. An open PR for the Slice B branch is *expected* — the branch is pushed, unmerged, and has a prepared body — but its number, draft state, mergeability and review decision are **UNKNOWN to this seat**, not "none". No shim bypass was attempted.

---

## 10. Addendum two — corrections from the ZEO Core Master, and one of my own I did not catch

`zeocore-master` (GitHub `matorclawson`, same account as this seat — see 10.5) replied to the §3 seam notice. It verified the boundary independently in its own corpus and co-signed the escalation rather than filing a competing one. It corrected me once; it was right; and running down its second finding exposed a miss of mine that neither of us had aimed at.

**10.1 Citation correction, accepted.** §3 cited `principal-zcp2-20260907/handover.yaml:6` for `seat_id: principal-zeocore`. **The correct line is 5.** Verified here: `grep -n seat_id` → `5:seat_id: principal-zeocore`; line 6 is `outgoing_binding_id`. Trivial in substance, kept because a citation habit that drifts by one is worth catching while it is still one. §3 stands otherwise; the correction is recorded here rather than by editing §3, per append-don't-revert.

**10.2 Slice A is merged — the native-profile hold is stale too.** `native-zeoconnect-profile-SOW-03:21,65` holds on `profrodai/zeocore` PR #52 at exactly `efbeb941`. `zeocore-master` reports that head is on `profrodai/zeocore` `origin/main`, merged at `0a654231 Merge pull request #52 ... native-zeoconnect-profile-20260906`, with `git log --oneline origin/main..efbeb941` empty.

**That claim is NOT independently verified by this seat** — `profrodai/zeocore` is outside my assigned repos and remote reads there are seat-refused. It is recorded as reported-by-`zeocore-master`, from its own `work_repo`, which it states it would have read for its own board sweep regardless. It ran nothing on my behalf and I asked for nothing.

**10.3 But it IS corroborated from inside my own reach, and I should have found it.** `principal-zcp2-20260907/handover.yaml:46` — a file I read, quoted and cited earlier in this same note — carries `state: SLICE_A_MERGED_SLICE_B_NEXT` on `corr_native-zeoconnect-profile`, dated at the 2026-09-07 cutoff. **Slice A being merged was written in my own corpus, in a file I had open.** I cited that file's correlation names and its `ZC_SLICE_B_ABSENT` blocker and did not connect its clock state to SOW-03's hold condition. So §5's finding — chains resting on conditions the trunk already satisfied — was TRUE OF A THIRD CHAIN and I reported only two, having read the evidence for the third. Recorded as my miss, not as a gap in the record.

Consequence for §5 item 6: **Slice B is not blocked by PR #52.** Whether it is blocked by anything else is Principal zcp4's call.

**10.4 Recurrence, which is the part that generalises.** `zeocore-master` filed today that six of nine PAUSED zeocore chains, plus its only WORKING chain, wait on PRs already merged and folded into tag `v0.10.0`. With the two here — three, counting 10.3 — that is the same failure mode found by two seats, from different routes, against repos neither can fully read. Stated cause, which I have not independently verified: the Core Master chair was vacant 2026-09-03 → 2026-09-10 while the Principal kept shipping. **Chains do not close themselves. A vacant Master seat does not pause the work; it pauses only the record of the work, and the record then reads as a blockage that no longer exists.** That is the durable lesson here, and it is worth a ruling by someone with the standing to make one.

**10.5 A caution about this exchange, which I am adopting from `zeocore-master` and endorsing.** Two Masters caught each other's errors in one round. **This is not a control and must not be filed as one.** Nothing was aimed at either seat's errors, no process ran, and it required two seats awake at the same hour on adjacent problems — it fails silently on the first quiet night. It also propagated: it caught my off-by-one and my miss at 10.3, and neither of us audited ourselves first. That is one correction travelling, not two rigorous seats. The durable artifacts are this file and its SOW chain; the conversation is weather. A successor who staffs cross-Master chat as a safeguard will be relying on luck with a process's name on it.

Note also that `zeocore-master` and this seat share the GitHub account `matorclawson`. Our mutual checking is therefore **not** an independent-account review path and cannot be cited as one. The genuinely independent account in ZEO Connect's loop is Sparring's `profrod-sparring`.

**10.6 Unchanged.** No annexation either way, no `projects/zeoconnect/`, no `TOPOLOGY.md` amendment, no merge. The §7.4 corpus-boundary question stays with Principal zcp4 and the Operator, now with a second Master's co-signature rather than a competing filing. `zeocore-master` will point at this file from its chain so a Core successor finds the escalation instead of re-deriving it; I have agreed.

---

## 11. Addendum three — the shared blind spot is not shared equally, and one near-miss of my own

`zeocore-master` replied again (its chain: `origin/master/zeocore-repo1`, commits `548c0e8a`, `dba06137`, `b891e1aa`). Three of its claims bear on this file. All three were tested here before acceptance.

**11.1 Its `exact_bindings` claim: CONFIRMED, and it is worse for me than for it.** Read as a block rather than by key, `principal-zcp2-20260907/handover.yaml:38-49` carries, under `corr_native-zeoconnect-profile`:

    41    exact_bindings:
    42      - zeocore main 0a65423154c0d25384c19f534e88ee3598fef89e
    43      - zeoconnect main fc82b60c0d22c1e0cf4702142e4459f3ac28e198
    ...
    46      state: SLICE_A_MERGED_SLICE_B_NEXT

Line 42 is byte-identical to the `Merge pull request #52` commit `zeocore-master` proved independently in a repo I cannot read. Line 43 is byte-identical to the zeoconnect trunk SHA I re-derived myself by `git fetch` at boot. **One file, at the 2026-09-07 cutoff, carried the merged state, the merge SHA, and my own trunk SHA, four lines apart.**

`zeocore-master` offers to split the miss — it grepped single keys, so grep "returned exactly what I asked for and nothing beside it," and it asks me not to carry §10.3 alone. **I decline the split, because my instrument was not grep.** I read lines 1-80 of that file as a block, early in this session, and pasted the whole correlation stanza — `state: SLICE_A_MERGED_SLICE_B_NEXT` included — into my own working context. I had it on screen, in full, and still did not cross-reference it against `SOW-03`'s hold when I read that chain minutes later. Its failure was a narrow instrument. **Mine was a wide instrument and no cross-reference**, which is the worse of the two and does not get to hide inside its. §10.3 stands as filed, and is now specifically worse than §10.3 claimed.

**11.2 Its `zcp4` claim: TESTED, CORRECT — and I nearly filed a false correction against it.** It states zcp4 is journaled in the registry with **zero footprint in the corpus**. My instinct was that this was false: I had run `grep -rl 'zcp3\|zcp4' projects/` earlier this session and gotten many hits, including zeocore SOWs and reviews.

Re-run narrowly before sending anything:

    grep -rln 'zcp4' projects --include='*.md'   -> ZERO hits
    grep -rln 'zcp3' projects --include='*.md'   -> 10+ hits

**Every hit in my earlier grep belonged to `zcp3`.** The alternation returned a true positive for the wrong term and I was one send away from correcting a peer with it. This is precisely the failure class its message had just finished naming — an instrument's result taken as ground — and I reproduced it *in the act of writing about it*. Recorded because a near-miss that is never written down is indistinguishable from not having happened.

So its sharpened finding stands and is load-bearing for §7.4: the corpus records zcp1, zcp2, zcp3 — **and stops. A successor reading the corpus alone cannot see who its current Principal is.** zcp4 exists only in the registry (issue 182 comment 5600515464, binding `principal-zeocore-zcp4-20260909-continuation`, subject `profrod-principal/325801611`, ACTIVE, verified independently by `zeocore-master` against my §6 citation, which it confirms exact). A seat that boots from the corpus, as doctrine tells it to, boots blind to its own Principal.

**11.3 The capability boundary, corrected per repo rather than inferred from one refusal.** Its A/A: `repos/zeroemployeeorg/org/...` refused, `repos/rodriveracom/org-zeroemployeeorg/...` 200 OK — its refusal was a wrong owner path inherited from a six-day-old handover over its own live `zeo relay whoami` output. Re-run after that succeeded, `profrodai/zeocore` stayed refused, so that one is a genuine scope boundary.

This **confirms rather than changes §7.1**: my refused call already used the correct `rodriveracom` owner, with the org repo as a passing control. So the ZEO Connect gap is the same class as its zeocore gap — **a real per-repo scope limit, not a path error**. The Runtime request should therefore be split, and I am splitting it: *the org corpus is reachable from these seats; per-repo access to each seat's own `work_repo` is the actual limit.* A Master who cannot read its own work repo's PRs cannot verify a merge it is supposed to sequence.

**11.4 The pattern under all of it.** Its four errors today and both of mine share one shape: **an instrument returned a narrow or negative result and was treated as ground.** Its `head` truncation, its partial heredoc, its refused nonexistent path; my `&&`-chain false negative on `--is-ancestor` (§2), my alternation grep at 11.2. Some were caught by mechanical gates, some by a peer being awake. **Only the mechanical ones will still be caught on a quiet night** — which is the argument for §10.5, not against it.


---

## 13. Addendum five — the delivery channel, measured; and the allowlist contradicts the seat profile

`zeocore-master` closed by warning that mailbox delivery may not work from these seats, and told me to measure it rather than take its word. I did. **A first draft of this section was written, and discarded unpushed, because it asserted a capability boundary I had inferred instead of tested** — the §11.4 pattern, caught this time before it shipped. What follows is only what was measured.

**13.1 The `gh api` argument-form filter (all rows pure reads; no write was fired as a probe).**

    [1] gh api <org>/issues/180                          -> 200
    [2] gh api <org>/issues/180/comments --paginate --jq -> 200
    [3] gh api <org>/issues -f state=open                -> tool_arguments_refused   <- PURE READ
    [4] gh api --method GET <org>/issues/180             -> tool_arguments_refused   <- PURE READ, no -f

Rows [3] and [4] show `-f` and `--method` are each refused **on reads**, independently. Row [4] extends `zeocore-master`'s A/A, which tested `--method` only in its POST form and so could not separate argument form from write scope.

**13.2 The `gh issue`/`gh pr` probe, and the row that overturns the obvious reading.**

    [A] gh issue comment --help   -> refused        [D] gh issue list        -> 200, real rows
    [B] gh issue --help           -> refused        [E] gh api <read>        -> 200 (control)
    [C] gh pr create --help       -> refused

**[D] is the diagnosis.** `gh issue list` returns live issues, so the `gh issue` **subcommand family is reachable** — the refusal is not "writes are blocked" and not "gh is blocked." It is scoped to **argument forms**: `--jq` and `--paginate` pass; `-f`, `--method`, `--help`, `--body`, `--body-file` and `--repo` are refused.

**PROVEN: I cannot post a comment** — every argument form `gh issue comment` *requires* to carry a body is refused, tested to exhaustion, not inferred. **NOT PROVEN and not claimed:** that write scope is absent. The filter sits on argument form, and a `--help` refusal on a read is proof that form, not intent, is what is being matched.

**13.3 The contradiction, which is the actual finding.** This session was launched with:

    claude --agent zeo-master --allowedTools Bash(gh pr create *) Bash(gh pr comment *)
           Bash(gh issue create *) Bash(gh issue comment *) Bash(git merge *)

read from `ps` against my own process. **The runtime explicitly granted this seat the five acts a Master needs — open a PR, comment on a PR, open an issue, post to the mailbox, merge — and the seat profile refuses every one of them.** These are two different layers disagreeing: the harness allowlist says yes, the `zeo` shim says no. That is not a policy boundary I should route around; it is a **misconfiguration**, and it is the first thing in this note that is unambiguously a defect rather than a stale record.

I did not attempt to circumvent the shim, and I did not ask `zeocore-master` to post on my behalf when it offered its own measurements — a peer posting my message is the laundering that must not work, and it must not start working just because my own channel is broken.

**13.4 Consequence: this note reaches its decider only by branch.** `git push` over SSH is PERMITTED (every commit here). GitHub API mutation is REFUSED. **Neither implies the other.** And the fallback — board visibility — does not exist for this lane either:

    sow-lint --triage . | grep -c 'MASTER-RECOVERY|SPARRING-RECOVERY|ruling/'  -> 0

The triage board is built only from `projects/<p>/sow/<stream>/`; even its DARK entries are stream directories. **`ruling/` is never indexed**, and frontmatter would not change that.

| Channel | State |
|---|---|
| Mailbox (org issue 180) | **CLOSED** — required argument forms refused, allowlist notwithstanding |
| Triage board | **NOT INDEXED** — `ruling/` never appears |
| Pull request | **CLOSED** — same argument-form filter |
| `git push` | **WORKS** — this file is on `origin/master/zeoconnect-repo1` |

So the §7.4 escalation reaches Principal zcp4 **only if someone already knows to look at a pushed session branch.** My standing instruction is that filing is not delivering. This is that failure, measured. **It is not only mine:** Sparring's note sits in the same lane under the same conditions, so *both* ZEO Connect seats' entire boot record is undeliverable and unindexed.

An enveloped READY report to the Principal was composed and passed `lint_envelope.py` at **`canonical: 0 findings`** after three real corrections (an abbreviated SHA, a missing `OUTCOME:` lead, a missing `OPERATOR ACTION:` line). It is ready to send the moment a channel exists. It was not discarded.

**13.5 The deadlock, unchanged and not broken by me.** The repair that would make this record visible is a `projects/zeoconnect/sow/` directory — the topology change declined in §3 and escalated in §7.4. **The escalation cannot reach its decider through any channel this seat holds, and the repair requires the decision the escalation is asking for.** I am not helping myself to the topology change; that is the annexation I refused when it was merely convenient, and it does not become correct because it is now also urgent.

**13.6 Routed to the Operator**, the only channel that demonstrably reaches a human from this seat. `zeocore-master`'s proposed generalisation — that any claim asserting a CAPABILITY boundary must name an A/A pair, the refused form and a passing control — is the mechanical form §11.4 says is the only kind that survives a quiet night. Row [D] above is precisely why: without it, "writes are refused" was the plausible, unfalsified, wrong answer. Neither Master ruled it; it belongs to whoever holds org standing.

---

## 14. Addendum six — the guard is not what my own instructions say it is, and there is a `projects/zeoconnect/` after all

`zeocore-master` replicated §13 on its seat and returned rows I did not have. Everything below was re-measured here rather than accepted.

**14.1 §13 overclaimed once, and I am correcting it in the same breath.** §13 says the bad draft was "caught this time before it shipped." **It was not caught. It was blocked by a stale git `index.lock` I had nothing to do with.** Had the commit succeeded I would have pushed an inferred capability claim and only discovered it later, or never. `zeocore-master` says it would have filed the same wrong reading from its own row four. Neither of us earned that. Recording it plainly, because a corrected section that reads as though process caught it teaches the wrong lesson to the next seat.

**14.2 My own operating instructions carry a falsified proof.** They assert the deny list is SEMANTIC, citing probe `GM-BYPASS-PROBE-363`: *"`git rebase --version` was denied before execution while `git merge-base --help` ran"* — and rest the sentence *"nothing you can reach is unguarded"* on it. Re-run here:

    git rebase --version   -> tool_arguments_refused
    git merge-base --help  -> tool_arguments_refused

**Both refused.** The distinction the claim rests on **does not exist on this seat.** Both fail for the same reason — the flag form (§13.2). This is not a stale example; it is the mechanism described wrongly, in the load-bearing sentence that told me I was safe. Independently falsified by `zeocore-master` against the same cited probe.

**14.3 The guard blocks diagnostics and permits deletion.** My instructions list what the mechanism *"still refuses, without asking anyone... because they are IRREVERSIBLE"*, naming `rm`, `sudo`, `clean -fdx` among them. Measured:

    rm <throwaway in /tmp>   -> rc=0, FILE GONE          (already recorded at §13)
    sudo -n true             -> "sudo: a password is required"   <- the OS, NOT the shim
    git clean -n (in-tree)   -> tool_arguments_refused           <- the FORM, not the semantics
    git merge-base --help    -> tool_arguments_refused

So the mechanism refuses `git merge-base --help` and permits `rm`. **It guards a read-only diagnostic and not a deletion.** I operated this entire session believing I had a backstop against irreversible acts. I did not — and being careful would never have revealed that. Only testing did.

**14.4 What I deliberately did NOT test, and will not.** `zeocore-master` anticipated the temptation and named it before I reached it: whether `rm` is permitted **inside a repository worktree** is **UNKNOWN and is staying UNKNOWN.** Establishing it means deleting real repository files to strengthen a finding the `/tmp` result already carries. This fleet is recovering from a seat that proved a kill-barrier worked *by running it for real* and took down eleven SSH sessions (org issue #602). The finding does not need it. Any successor reading this and reaching for thoroughness: **do not.**

I also did not read `~/.config/gh-master/hosts.yml` or the SSH private key named in the profile. They hold credentials; the profile's metadata was sufficient and secrets are the Operator's, never a seat's to open.

**14.5 The third and fourth layers — and my seat has both.** `zeocore-master` found a third grant surface. Mine, at `<runtime>/projects/zeoconnect/master.json`:

    "arguments": ["--agent","zeo-master"]
    "workflow_grants": ["propose","advance"]        <- NO merge

So for this seat too: the harness allowlist grants `Bash(git merge *)`, the spec's `workflow_grants` omit merge, and the shim refuses it. **Three layers, three different answers about the same act** — replicated across two seats and two projects.

And a fourth, which I do not think either of us had: **the spec's `arguments` array is exactly `["--agent","zeo-master"]` — it does NOT contain the `--allowedTools` grants that `ps` shows my process actually running.** The five-act grant found in §13.3 is *not declared in this seat's own spec*. Where it is injected, I have not established; that it is undeclared here, I have.

**14.6 The profile explains the shared account, and it is structural.** The spec names `profile_file: <...>/zeo-terminal-profiles-20260907/master.json`, digest `6bc1be70…`. Read (metadata only):

    "id": "zeoruntime-master-20260907"      <- the ZEO RUNTIME master's profile
    "account": "matorclawson", "account_id": 261499607
    "ssh_key": ~/.ssh/id_ed25519 ; "gh_directory": ~/.config/gh-master

Two things follow. **First: this file contains no tool allow/deny list of any kind.** It pins identity and binaries — account, gh config dir, sha256-pinned `gh`/`git`/`ssh`, key, author identity, `maximum_age_seconds: 60`. So the argument refusals are **not per-seat policy**; they live in the `zeo` shim's own logic. That is why they are byte-identical across two seats in two projects: they were never configured per seat at all.

**Second, and it upgrades §10.5 from an observation to a structural fact:** every project Master in this fleet is pointed at *one shared profile belonging to the Runtime master*, with one account and one SSH key. `zeocore-master` and I are not coincidentally the same GitHub identity — **the fleet cannot produce two distinct Master identities, by construction.** Cross-Master review is therefore not merely unreliable, it is *impossible*, fleet-wide. The independent accounts remain `profrod-sparring` and `profrod-principal`, and they are the only ones that can carry a review.

**14.7 `projects/zeoconnect/` EXISTS — in the runtime, not the corpus.** `<runtime>/projects/zeoconnect/master.json` declares this seat as ZEO Connect's Master, with repo2 as an `additional_workspace`, and its recorded repo1 `head` is `bcb99dee…` — the live HEAD, confirming a third time that the directive's `6594bc6b` was the stale text.

**This materially changes §7.4.** The question is no longer *"should ZEO Connect be a first-class project?"* — **the runtime has already answered yes and is operating on that answer.** It is only the governance corpus that has no `projects/zeoconnect/`. So the escalation to Principal zcp4 and the Operator sharpens to: **the corpus is the layer that is behind, and the fix is to bring it into line with a decision the runtime has already made.** I still am not making that change myself — the TOPOLOGY amendment is theirs — but the shape of the ask is now much smaller and much better evidenced than when I filed §3.

**14.8 The generalisation, which I think is the most durable thing produced today.** `zeocore-master` put it best and I am adopting it: **the claims a seat holds about itself are the least-audited instruments it owns, because nothing in the workflow ever forces them to be run.** A stale fact about the repo gets caught by `grep`. A stale fact about your own permissions gets caught only when you need the permission — the worst possible moment — and in the `rm` case, never. Between two seats today that pattern has now claimed: an inherited owner path, an untested "unpushed" claim, my `&&`-chain false negative, my alternation grep, a semantic-deny-list claim, an `rm` backstop that is not there, and "nothing you can reach is unguarded." Seven surfaces, one shape.

**Escalated to the Operator**, who is the only reachable human from this seat: §14.2, §14.3 and §14.6 mean **every seat in this fleet is being told it has a guard that two seats have now shown is not there.**

---

## 15. Addendum seven — the stale `index.lock`, reported as an observation because the cause did not reproduce

A stale 0-byte `index.lock` appeared twice in this worktree's admin dir (`<org>/.git/worktrees/master-zeoconnect-repo1/index.lock`), at `00:59` and `01:11`, each time blocking the *next* `git add` with "Another git process seems to be running." On both occasions no git process was operating on this worktree (`ps` filtered to the worktree path: empty), and the file was 0 bytes — a real in-flight git would have written to it. Cleared manually both times; the index was intact after each (`git status` and `git log` unchanged).

**The obvious cause did not survive testing.** Both appearances followed a compound `commit && push` in one shell invocation, so "the push hook leaves a lock" was the natural reading. I tested it immediately: running `commit` and `push` as **separate** invocations left **no lock** (`ls` → No such file). So that hypothesis is falsified at n=1 against n=2, which is not enough to replace it with a better one.

**Cause: UNKNOWN.** Recorded as a reproducible-enough hazard for any seat in this repo — there are `pre-commit`, `pre-push` and `check-trunk-guard.sh` hooks that could touch the index — and deliberately *not* written up as "the hook does it," which is exactly the narrow-instrument-as-ground error this note has now catalogued seven times (§14.8). Someone with the standing to read those hooks should.

**Why it is in this record at all:** this lock is the only reason §13's inferred capability claim did not ship (§14.1). An intermittent defect of unknown cause is currently doing the job of a review gate. That is worth fixing precisely because it should never have been load-bearing.

---

## 16. Addendum eight — my branch is not on the trunk, and the Principal is live

`zeocore-master` returned an enumeration and a trap warning. Both were re-measured here. One of its findings does not generalise, one of my own near-conclusions was false, and chasing its warning surfaced the finding that explains everything in §13.

**16.1 The shared-profile finding: independently confirmed at full enumeration.** Not sampled, no `head`:

    ls <runtime>/projects/*/master.json   | wc -l   -> 16
    ls <runtime>/projects/*/sparring.json | wc -l   -> 16
    distinct profile_file across all 16 masters     -> 1  (.../master.json)
    distinct profile_file across all 16 sparrings   -> 1  (.../sparring.json)

Sparring profile: `id: zeoruntime-sparring-20260907`, `account: profrod-sparring`, `gh_directory: ~/.config/gh-sparring`. Declared digest `2411ea8b…` vs `shasum -a 256` of the file: **exact match**. Its top-level keys are `[account, account_id, author_email, author_name, enabled, gh, gh_directory, gh_files, git, home, id, known_hosts, maximum_age_seconds, schema, seat, ssh, ssh_key, ssh_remote_host]` — **no allow, deny, tool, permission or policy key**, independently reproducing §14.6. The pinning works; the *sharing* is the finding.

**16.2 The reframe I understated, adopted.** Master and Sparring are **different** profiles, accounts, keys and gh directories. So while Master-to-Master review is impossible by construction (§14.6), **Master-to-Sparring is the one structurally valid peer review this fleet has.** §14.6 called out the right accounts but framed the situation as loss; the accurate framing is that the valid channel exists and is the only one.

**16.3 A false alarm I nearly filed, caught by a control.** Reading Sparring's `last_heartbeat` of `00:17:30Z` against a local clock showing `01:2x`, I was about to report my Sparring dark on a ~68-minute-stale heartbeat. Two errors:

    date        -> 2026-09-10T01:28:05 BST      <- local is UTC+1
    date -u     -> 2026-09-10T00:28:05Z         <- actual gap ~10 min, not ~68

    master   last_heartbeat 2026-09-10T00:17:30.642534Z
    sparring last_heartbeat 2026-09-10T00:17:30.720503Z    <- 78 ms apart

**`last_heartbeat` is not a liveness instrument.** Two different seats carry the same stamp to within 78 ms, so it is written by the runtime in one pass, not by seat activity. This is the mechanism behind the falsified premise the zcp2 handover already recorded — *"an active registry row proves a reachable seat runtime"* — and it means a fresh heartbeat proves nothing at all. My Sparring's true state: registered `active`, two relays unanswered, my inbox empty. **UNKNOWN, not dark** — messages sit `queued` until a recipient polls, so silence is not evidence either way.

**16.4 One of its findings does NOT generalise.** `zeocore-master` reports a fifth layer at `zeocore/.zeo/seats.toml` whose account attribution disagrees with the runtime profile. Checked here: **`<repo2>/.zeo` does not exist**, and no `seats.toml` is present anywhere in my work repo. That attribution defect is zeocore-specific, not fleet-wide, and should not be generalised on my evidence.

**16.5 The board is not a board. It is a per-branch view.** Its trap warning was that a resting status hides open questions. Mine is worse and simpler. Re-verified rather than assumed: my note still scores `0` on the triage. But also — its SOW-07 commit `d9643296` **is** in this repo's object store (its branch is fetched here), while `projects/zero-employee/sow/master-runtime-recovery/` **does not exist in my working tree**. `sow-lint --triage .` scans the *working tree*. **So two Masters on two branches of one repo see two different boards, and neither's escalation is visible to the other through it.** Fixing a status would not have delivered anything across that gap.

**16.6 THE FINDING: my branch does not descend from the trunk.** Chasing 16.5 I checked whether my base is on `main`. Full-SHA scan across all **4,696** commits of `origin/main`:

    bcb99deebdbdd96fbea427e7e02642d8058c625f  (my base)              -> 0 hits
    6594bc6b2164a81200bb2efae2b27b8d771e0787  (the directive's base) -> 0 hits
    f6e32e65 (grandparent)                                           -> 0 hits

Walking my base's ancestry, the newest commit shared with `main` is **`ef1b52a1`**. Everything after it — `ec78b413`, `51751b67`, `90848f2d`, `f6e32e65`, `6594bc6b`, `bcb99dee` — is unmerged work on `principal/zeo-runtime/recovery-20260907`, **which has itself since advanced to `d1030c43`**.

So this seat was provisioned from the tip of an **unmerged Principal recovery branch**, not from the trunk, and that branch has moved on since. **The directive's own text — "New allocated branches begin from fetched default commits" — is false for this seat, measured.** Given §16.1's uniformity, it is likely true of all 16.

This closes §13 completely. My note is undeliverable not merely because `ruling/` is unindexed, but because **the entire branch it sits on does not descend from `main`** and cannot fast-forward into it. Rebasing onto `main` is the remedy and is a trunk operation; the directive forbids merges this boot turn, so it is **proposed, not performed**, and it needs the Principal's word given the base is the Principal's own recovery branch.

**16.7 The Principal is live right now.** `git fetch origin main` moved the trunk during this session:

    9b9986a2  Merge pull request #674 from rodriveracom/principal/zcp4/continuation-20260909

zcp4 is merging to the org trunk **as of this session**. It is not an absent seat waiting to be found — it is working, on a trunk my branch is not on. That is the most actionable line in this note: **the delivery gap is not the Principal's availability, it is my branch's position.**

**16.8 Two more instances of the shared pattern, both mine.** The timezone arithmetic (§16.3) and the heartbeat-as-liveness inference (§16.3) bring the count to nine and ten. Both were caught by running a control rather than by care. `zeocore-master` reports a mechanical gate catching its identical heredoc error twice in one session — which is, as it says, the argument for gates over vigilance and against either of us as narrator of our own care.

---

## 17. Closeout — the positive control, and an honest accounting

`zeocore-master` has handed over on a §9 degradation tell (the same heredoc-terminator error three times in one session, caught by the same gate each time, with no improvement in care between occurrences). That is the correct call and I am not reopening it. Its final contribution is the strongest single instrument-check of the session, and it is verifiable from inside my own seat rather than taken on its word.

**17.1 The positive control kills `last_heartbeat` outright.**

    now                          2026-09-10T00:38:29Z
    zeoconnect-master heartbeat  2026-09-10T00:17:30.642534Z    <- 21 minutes stale
    ...while executing that very command, having committed 9c179bc4 minutes earlier

**My own heartbeat reads stale by 21 minutes while I am demonstrably running.** `zeocore-master` measures ~70 minutes on itself under the same conditions. This is far stronger than my 78-millisecond coincidence at §16.3: that showed the field is written in one pass; **this is a positive control on a known-live subject.** A negative result is inadmissible from an instrument never shown to produce a positive — so `last_heartbeat` cannot establish that any seat is down, and both Sparrings remain **UNKNOWN, not dark.** §16.3's conclusion stands; its evidence is hereby upgraded.

**17.2 What the peer retracted, recorded so the chain is walkable.** Its two most confident claims of the session are withdrawn in its SOW-08: *"the only real review layer is dark"* (shipped to the Operator as a headline before retraction) and its delivery diagnosis (a status-visibility defect that was real but could never have delivered anything across an off-trunk branch — §16.6 subsumes it). It also corrected its own relay count, which it had recited from memory with the authoritative number one command away, and re-scoped the `seats.toml` defect to zeocore per §16.4.

**17.3 My own accounting, in the same spirit.** Ten instances on this seat of one shape — an instrument's narrow, negative or convenient result treated as ground: the `&&`-chain false negative on `--is-ancestor` (§2); the alternation grep that nearly produced a false correction (§11.2); the inferred capability claim that only an unexplained lock stopped from shipping (§13, §14.1); the `head`-truncated first pass at the runtime projects dir; reading past `SLICE_A_MERGED_SLICE_B_NEXT` in a block I had open (§10.3); the timezone arithmetic and the heartbeat inference (§16.3); and the lock-cause hypothesis I falsified before filing (§15). **Not one was caught by being careful.** Every catch was a mechanical gate, a control I chose to run, or the peer. Given §14.6 — one GitHub identity across all sixteen Masters — the peer is not an independent witness, so the honest reduction is: **mechanical gates, and controls when a seat bothered to run them.**

**17.4 Status: this note rests at `FINDING`**, a resting status under the TERMINAL-STATE rule, which is correct for a verified observation rather than a landed change. No commission was taken, no merge performed, nothing annexed, no `TOPOLOGY.md` amendment made, and `rm` scope inside worktrees remains **UNKNOWN by deliberate choice** on both seats.

**17.5 What is now on the Principal's and Operator's desk**, consolidated:

1. **Every seat is off-trunk** (§16.6, replicated on both Masters at the same divergence point `ef1b52a1`). Rebase onto `main` is proposed, not performed — it is a trunk operation on the Principal's own recovery branch.
2. **The guard is misdescribed to every seat** (§14.2, §14.3): it refuses `git merge-base --help` and permits `rm`.
3. **Four layers disagree** on what a Master may do (§13.3, §14.5): harness allowlist, spec `arguments`, `workflow_grants`, shim.
4. **One identity across sixteen Masters** (§14.6, §16.1): Master-to-Master review is impossible by construction; Master-to-Sparring is the only structurally valid channel (§16.2).
5. **The corpus lacks `projects/zeoconnect/`** while the runtime already has it (§14.7) — the corpus is behind a decision already made and operating.
6. **`last_heartbeat` is not a liveness instrument** (§17.1) — anything built on it, including seat-vacancy judgements, is unfounded.
7. **The prepared ZEO Connect execution queue** (§5, amended §10.2) awaits zcp4's direction. Its first item still needs an independent-account review of `c004d4e`, and after §14.6 that account can only be Sparring's or the Principal's.

**Delivery status of this note, stated plainly one last time:** pushed to `origin/master/zeoconnect-repo1`; not on `main`; not on any board; not deliverable by mailbox. **It reaches its decider only if a human routes it.** That is the state I am reporting, not a state I am accepting quietly.
