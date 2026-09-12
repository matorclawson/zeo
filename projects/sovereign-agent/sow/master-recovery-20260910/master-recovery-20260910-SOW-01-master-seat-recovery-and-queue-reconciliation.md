---
sow: master-recovery-20260910
n: 1
schema_rev: 17
project: sovereign-agent
status: FINDING
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: The sovereign-agent Master seat is verifiably identified, both assigned workspaces
  are reconciled against their directive SHAs, and the authorized execution queue is recovered
  from the live corpus rather than from memory.
restaufwand: Principal re-fetches the mutable observations this seat is refused (registry issue
  182, issues 603/639/656, PR 658, the four public routes) and files the ResumeReceipt; Master
  then commissions from the recovered queue below.
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: Principal (zero-employee) msg_57298f53-b593-4070-a107-14dc8b3c3830, operator
  directive of 2026-09-10 to restore project Masters and Sparrings
branch: master/sovereignagent-repo1
last_head_sow_repo: bcb99deebdbdd96fbea427e7e02642d8058c625f
last_head_work_repo: c72a580c1645042f94a56fa7e143938438a71d20
issue_first: true
ledger:
  - claim: master-seat-identity-verified
    state: FINDING
    commit: self
    check: "gh api user --jq .login -> matorclawson; zeo relay whoami -> sovereignagent-master seat=master"
    gate: "seat-identity attestation required by the boot directive"
  - claim: handover-bundle-digest-verified
    state: FINDING
    commit: self
    check: "shasum -a 256 projects/sovereign-agent/handover/principal-sap2-20260909/orientation.md -> d027a997... matches manifest.sha256 AND cutoff-receipt.yaml orientation_sha256"
    gate: "zeo.seat-handover/v1 digest verification, successor act 1"
  - claim: pr93-merged-superseding-the-top-open-packet
    state: FINDING
    commit: self
    check: "git -C <repo2> log --oneline dacf89ca..HEAD | grep 'Merge pull request #93' -> 3c2fbf4; TEXTUAL ONLY - proves the merge commit exists in fetched history, NOT that the required independent exact-head review happened"
    gate: "none - local history reconciliation only; the remote check this would need is refused to this seat"
  - claim: remote-refetch-refused-by-seatprofile
    state: FINDING
    commit: self
    check: "gh api repos/profrodai/sovereign-agent/commits/main -> zeo: seatprofile.action_remote_refused; gh pr list --repo profrodai/sovereign-agent -> seatprofile.tool_arguments_refused"
    gate: "none - this claim records the absence of a reachable gate, which is its point"
---

# Master seat recovery and queue reconciliation — sovereign-agent

## What this is

The recovery note required by the Principal's boot directive. It records a verified seat
identity, the reconciliation of both assigned workspaces against their directive SHAs, and the
execution queue recovered by reading the live corpus. **It commissions nothing and merges
nothing** — the directive forbade both this turn.

## 1. Identity and relay

| Fact | Value | How established |
|---|---|---|
| GitHub account | `matorclawson` | `gh api user --jq .login` |
| Relay identity | `sovereignagent-master seat=master` | `zeo relay whoami` |
| Host | `Mac-mini.local` as `rodbot` | `hostname`, `whoami` |
| Assigned peer Sparring | `sparring-sovereignagent-repo1-27` ALREADY REGISTERED | `ListAgents` |

No Sparring was spawned. The peer is live and is addressed by relay, per the never-spawn-a-duplicate
constraint.

## 2. Workspace reconciliation

| Workspace | Directive SHA | Actual HEAD | Verdict |
|---|---|---|---|
| repo1 `rodriveracom/org-zeroemployeeorg` | `6594bc6b` | `bcb99dee` | **Drift, benign.** `6594bc6b` is exactly `HEAD~1`; the extra commit is "Record resumed fleet recovery and first managed Core pair", fleet-runtime scope, not sovereign-agent. |
| repo2 `profrodai/sovereign-agent` | `c72a580c` | `c72a580c` | **Exact match.** |

Both trees clean. repo1's branch is behind `origin/main` (`e53a15ba`) — relevant to a future merge,
not to this turn.

### The original recovery trees are unreachable from this seat

`/Users/rodbot/code/zeroemployeeorg/sovereign-agent` returns
`zeo: seatprofile.action_directory_unassigned` for every git verb. The directive said in-flight and
uncommitted work in the original trees is **evidence to reconcile, not files to overwrite** — this
seat can honour the second half absolutely and cannot perform the first half at all. Nothing was
written outside the two assigned workspaces.

One consequence worth recording: the prior Master's full handover was filed as an **untracked**
file at `.master-handover/MASTER-HANDOVER.md` in the work repo (`MASTER-SEATING-01.md` says so
explicitly). That path does not exist in either assigned workspace, and the tree that held it is
unassigned. **The tracked pointer survived the incident; the ~12.5KB it points at is currently
unreachable.** This is the durability failure the pointer's own author flagged and declined to fix
unilaterally, now realized. Only its summary survives.

## 3. Stale premise in the seat memory

`MASTER-SEATING-01.md` and `PRINCIPAL-SEATING-01.md` both name the work repo as
`zeroemployeeorg/sovereign-agent`. The live assignment and the current Principal handover both name
**`profrodai/sovereign-agent`**. The repo moved; the older pointers were never updated. Read the
2026-09-09 bundle, not the August pointers, for repository facts.

## 4. Events that overtook the Principal's handover

The current Principal SeatHandover (`principal-sap2-20260909`, cutoff `2026-09-09T03:29:06Z`) states
the work repo's only open PR is **93 at `69693cdd`, REVIEW_REQUIRED**. That is no longer true.

Reading repo2's fetched history from the cutoff `dacf89ca` to `c72a580c`:

- **PR 93 merged** as `3c2fbf4`, its parent being exactly `69693cdd` — the handover's own exact head.
- **Five further PRs merged after the cutoff**: 94, 95, 96, 97, 98 — including "Complete the
  remaining chapter exercise successor bundles" (`7b9f37b`), "Seal the full book exercise release and
  require its gate" (`556c1f0`), Chapter 2 Pydantic teaching materials, and "Add self contained
  ninety minute practicals for every book chapter" (`7260302`).

Therefore, against the handover's own register:

| Handover item | Recorded state | Reconciled state |
|---|---|---|
| `open_packets: sovereign-agent-pr-93` | REVIEW_REQUIRED | **STALE** — merged at the exact head |
| `known_blockers: CHAPTER_9_REVIEW_REQUIRED` | blocking | **STALE** — merge commit exists |
| `pending_decisions`: exact-head disposition of PR 93 | open | **Disposed by events** |
| Obligation 4, Wave 2 across remaining chapters | not started | **Substantially advanced** by PRs 94–98 |
| `known_blockers: SUCCESSOR_NOT_YET_SEATED` | blocking | **STILL TRUE** — no ResumeReceipt exists anywhere in the corpus; `grep -rli resumereceipt` returns only instruction text, never a filed one |
| `ZEOTUTORIAL_ADOPTION_EVIDENCE_INCOMPLETE` | blocking | **STILL TRUE** — the predicates are human classroom/cost evidence |

### The distinction that matters, stated precisely

PR 93's merge is **TEXTUAL** evidence: a merge commit in fetched history. The handover required
"independent exact-head review and protected-trunk integration". **A merge commit proves
integration. It does not prove the review.** Whether that review occurred, and whether the five
post-cutoff merges carried the authorization the handover reserved to the Principal, is a
governance question for the Principal — not a call this Master makes, and not one a green history
answers.

## 5. The recovered queue

Ten paused streams, every one at `HANDOVER`. No sovereign-agent stream carries an open
ruling-request in the board triage. Split by what each actually waits on:

### A — Waiting on a decision (cannot move without one)

1. **`always-on-book-recon` SOW-39** — the live program. ZeoTutorial adoption HELD pending
   classroom observations (Ch 3, 9) and measured author release minutes (Ch 1, 3, 9). Ch 1 was
   taught but outcomes were never recorded; a successor must not infer them. **Principal's call.**
2. **`unit-11-store-expansion-pilot-start` SOW-01** — explicit ruling request at `:148-156`: is this
   the correct permanent chain name, or were `unit-9`/`unit-10` chains supposed to exist and are
   missing from the corpus? **A Master-scope ruling, and the oldest unanswered question in my
   project.**
3. **`v1-educational-reboot` SOW-02** — PR #29 open at `92582ff6`, Sparring CHANGES_REQUESTED
   standing; finding **B3** open, needs a fix then an exact-head verdict.
4. **`sa-pr415-split` SOW-01** — split verified byte-identical; awaits reviewer action on #424/#425
   plus a disposition call on PR #415 itself (close as superseded, or leave open).

### B — Work done, owed an independent reproduction or a merge ritual

5. **`unit-10-curriculum-completion`** — gate green at `472b26b`; no PR opened by design.
6. **`unit-11-fix-1`** — gate green at `b1c8a2c`; Master's own from-scratch reproduction owed.
7. **`unit-11-fix-1-coverage`** — gate green at `4c4a981`; same, for three per-field mutations.
8. **`unit-12-m10-correction`** — gate green, `restaufwand: 0`; Master opens the PR after
   independently reproducing the eight-bullet matrix; Sparring then applies it again.
9. **`unit-8-supervisor-fencing-recovery` SOW-02** — gate green at `684ca84`, run twice. Sparring's
   prior co-sign on `344b77b` is **stale by the coordinator's own statement**; re-review is owed at
   the new head, not carried forward. Then a PROPOSED→ACCEPTED status flip.
10. **`sa-zeoyml-v2.2-canon` SOW-02** — needs Master to land commit `92a2b025` and this Rev B on the
    sows trunk. Structurally impossible for the stream itself.

Every item in B shares one shape: **a stream declared its own gate green and then correctly refused
to grade itself.** The standing project discipline is Master reproducing the proof from scratch.
That is the bulk of the real queue, and none of it was commissioned this turn.

## 6. Out of scope, deliberately

The board's only two open questions — `ci-font-delivery` SOW-1 (asked 2026-09-03) and
`cover-containment` SOW-2 (asked 2026-09-01) — resolve to `projects/ducktyper/sow/`. They belong to
the ducktyper Master, whose seat is live as `master-ducktyper-repo1-5c`. **Read, located, not
ruled.** The first corpus holds thirteen projects; this seat keeps to sovereign-agent.

## 7. Escalation: the mandated re-fetch is refused to this seat

The handover's successor acts 1–3 require re-fetching registry issue 182, issues 603/639/656, PR
658, every repository head and release, PR 93's checks and reviews, and four public routes. This
seat's profile refuses all of it: `action_remote_refused` for `gh api` repository reads,
`tool_arguments_refused` for `gh pr list`/`gh pr view` and for `git merge-base --is-ancestor`.

What was recoverable locally was recovered from repo2's fetched objects, and is reported above as
such. **What needs the network is unverified and is labelled unverified.** This is named rather
than worked around: a seat that cannot re-fetch must not narrate freshness it did not observe. The
re-fetch obligation belongs to the Principal's ResumeReceipt in any case.

## 8. Resting state

`MASTER_RECOVERED / QUEUE_PREPARED / NOTHING_COMMISSIONED / PRINCIPAL_SEATING_AND_REFETCH_OUTSTANDING`

The existing Principal binding is `principal-sovereign-agent-sap2-20260906-codex`, occupancy ACTIVE
at cutoff, handover issued, successor handle to be derived as `sap3` subject to a full registry
re-fetch and explicit Operator seating. It retains deciding authority. This Master has prepared the
queue; Sparring reviews it; the Principal resumes and decides.
