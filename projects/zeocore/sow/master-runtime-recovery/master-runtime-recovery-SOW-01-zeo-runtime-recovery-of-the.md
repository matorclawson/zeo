---
sow: master-runtime-recovery
n: 1
schema_rev: 17
project: zeocore
status: RULING-REQUESTED
lifecycle: ESCALATION
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
requested_by: "Operator directive of 2026-09-10 to restore project Masters and Sparrings through ZEO Runtime, relayed by Principal (zero-employee) as msg_97deb03c-c061-4a9a-8da0-9917ff55886f, correlation corr_runtime-recovery-20260910"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeocore-repo1
work_repo: profrodai/zeocore
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeocore-repo2
branch: master/zeocore-repo1
last_head_sow_repo: 6594bc6b2164a81200bb2efae2b27b8d771e0787
last_head_work_repo: 75c0270396aaf1489396406d81f9e1159e88e048
last_host: matormini-01
issue_first: true
restaufwand: 3
done_when: "Principal answers q1-q4 below. Until then the Core Master seat is BOOTED-not-READY: it holds no claimed handle, dispatches no stream, and merges nothing. The seat is usable for reconciliation and reporting in the meantime."
open_questions:
  - id: q1-sparring-review-waiver
    question: "The 2026-09-04 boot capsule for this exact seating lists six launch_blockers. Runtime provisioning discharged four. One - independent Sparring review of the capsule, whose required_next_action was 'zcs4 files one canonical exact-head verdict' - was NEVER discharged: grep -rln 'BOOTCAPSULE' projects/ returns nothing, no verdict exists anywhere in the corpus. Does the 2026-09-10 Operator directive WAIVE that predicate, or is it still owed by zeocore-sparring before this seat is READY? This seat will not decide its own seating validity."
    owner: principal
    status: OPEN
  - id: q2-unmerged-zcp4-branch
    question: "Exactly one branch in profrodai/zeocore carries unmerged committed work: principal/zcp4/meeting-adapters-20260909 at 57df48b8, 'Add runtime admitted meeting operations and bounded provider adapters', one commit ahead of the local origin/main ref. It is the Principal's own branch, this seat holds no merge grant (workflow_grants: propose, advance), and the directive forbids merging this turn. What is its disposition?"
    owner: principal
    status: OPEN
  - id: q3-zc0-step-four
    question: "ZC0 step four has been NOT AUTHORIZED and held since 2026-09-03 (zcm6 handover s2; 2026-09-04 capsule s3 retained it as a hold). The chair has been empty since. Is the hold still correct, or does step four need a fresh Principal decision now?"
    owner: principal
    status: OPEN
  - id: q4-ruling-versus-lease-gate
    question: "zcm6 filed a REQUEST that no mechanical gate in this corpus checks whether a Master's ruling is CONSISTENT WITH a standing Principal authorization - only that its form is valid. He proved it against himself: he drafted a ruling accepting a risk his Principal's lease had explicitly forbidden, and only an unrelated ghost citation stopped it landing. He deliberately did not rule on it (a Master designing the gate that catches Masters grades himself). The 2026-09-04 capsule carried it forward as UNKNOWN, not decided. It has been open since 2026-09-03. Three shapes were proposed: a lease-citation frontmatter field, a Sparring precondition on lease-touching rulings, or nothing."
    owner: principal
    status: OPEN
  - id: q5-principal-succession-unjournaled
    question: "zcp1 and zcp2 are journaled; zcp2's handover packet recorded blocker ZC_SUCCESSOR_UNSEATED and it was never closed. zcp3 and zcp4 have ZERO corpus footprint (grep -rln 'zcp4' projects/zeocore/ -> no hits) yet git shows them continuously productive - eleven serial merges to main and the v0.10.0 tag, all under one git identity, Mator Clawson <mator@aiautomators.club>. roles/PRINCIPAL-SEATING-01.md s3 is still marked UNFILLED. Does the org backfill a ResumeReceipt for zcp3/zcp4 retroactively, or treat them as provisionally ratified by their shipped, gated work? A seat whose only durable trace is a branch name is one checkout from unattributable, and this seat will not decide the Principal's own seating record."
    owner: principal
    status: OPEN
ledger:
  - claim: seat-identity-and-both-worktrees-verified-against-the-directive
    state: FINDING
    commit: self
    gate: "CLAUDE.md s15 - a stream orients from declared identity, never from memory of what it was told"
    check: "zeo relay whoami --json -> instance zeocore-master, seat_type master, status active. gh api user -> matorclawson, matching zeocore/.zeo/seats.toml [seats.master].account_login. git rev-parse HEAD in work_worktree -> 75c0270396aaf1489396406d81f9e1159e88e048, matching the directive's BOUND TO exactly. projects/zeocore/master.json -> workflow_grants ['propose','advance'], NO merge grant; both workspace status_digest values are e3b0c442... (sha256 of empty string, i.e. clean), confirmed by git status."
  - claim: principal-ci-evidence-independently-reverified-and-one-omission-found
    state: FINDING
    commit: self
    gate: "CLAUDE.md s6 - suspect the instrument, then ask WHY it lied; second-instance exposure"
    check: "local-ci/requests/5c9729ca.../receipt.json -> plan zeocore-py314-proof-v2, profrodai/zeocore, head_sha 75c02703..., state PASSED, exit_code 0, executor woodpecker-local-colima-zeoci, signed. Cross-checked against the copy committed on trunk at projects/zero-employee/recon/runtime-host-incident-20260909-v1/zeocore-py314-proof-receipt-v2.json: python3 json load of both -> semantically IDENTICAL including signature. OMISSION FOUND: local-ci/requests/abd0ba95.../receipt.json is the SAME commit under plan v1, state FAILED exit 1, five minutes earlier; diff of the two plan files shows v2 adds exactly two lines, a PATH pin and 'unset VIRTUAL_ENV CONDA_PREFIX'. The v1 red is host env leaking into the container, NOT zeocore code."
  - claim: incident-mechanism-grounded-from-primary-evidence-not-the-unreachable-citation
    state: FINDING
    commit: 6594bc6b
    gate: "CLAUDE.md s3 - live bytes win over a summary; a cited source that cannot be read is not evidence"
    check: "The directive cites org-zeroemployeeorg/issues/602#issuecomment-5609863590; WebFetch returns HTTP 404 (private repo) and every gh api repos/... call returns seatprofile.action_remote_refused, so THAT CITATION WAS NOT READ. Grounded instead from evidence committed on trunk in 6594bc6b: projects/zero-employee/recon/runtime-host-incident-20260909-v1/{master-incident-notice-v1.txt,native-test-causal-record-v1.json}. Mechanism read from the causal record's own tool_use entries: a test substituted os.Getuid()=501 (the HOST user) into guestProcessBarrierTemplate's __BUILD_UID__ and ran pkill -u 501 via /bin/sh -c on the host OUTSIDE Tart; the 22:18:54Z run returned exit 143 (SIGTERM) - it killed its own runner - and host logs record 11 SSH children terminated by signal 15 plus ZEO services killed and restarted."
  - claim: master-chair-vacant-since-2026-09-03-zcm7-never-sat
    state: FINDING
    commit: self
    gate: "content-addressed enumeration over remembered lineage (CLAUDE.md s15 SHARED-MAIN)"
    check: "grep -roh 'zcm[0-9]\\+' projects/zeocore/ | sort | uniq -c -> zcm1..zcm7. grep -rn 'zcm7' projects/zeocore/ -> all five hits are zcm6's handover addressing an INCOMING seat, or the 2026-09-04 packet noting that 'incoming zcm7' is historical prose. Corroborated independently by that packet s2: zcm6 released master-zeocore-zcm6-20260903-0140 and no later ACTIVE claim exists through a complete registry cutoff. Consequence, read from git log in work_worktree: principal/zcp3/... and principal/zcp4/... branches merged straight into main during the vacancy, including the current head 75c02703 (PR #64)."
  - claim: boot-capsule-source-digest-verified-and-must-not-restart-list-regraded
    state: FINDING
    commit: f1e68a4b
    gate: "the 2026-09-04 capsule's own required_first_actions[1], verify_source_handover_digest"
    check: "shasum -a 256 projects/zeocore/handover/MASTER-HANDOVER-FOR-INCOMING-zcm7-2026-09-03.md -> cfd96a075bdf471b7f594857fda3ece321ecfe7315482105dcfa307d4d2e36a0, matching the capsule's recorded sha256; wc -c -> 14047 matching recorded size; wc -l -> 240 matching recorded read depth. must_not_restart re-graded at today's ground: org PR #384 / RULING-423 is LANDED (git log -- projects/zeocore/ruling/RULING-423-...md -> f1e68a4b), so zcm6's REQUIRED NEXT ACTION is DISCHARGED and must not be restarted."
  - claim: one-unmerged-branch-retained-all-others-contained
    state: FINDING
    commit: "zeocore@57df48b8"
    gate: "git log origin/main..<branch> per branch, from the assigned worktree; local remote-tracking ref only, could not re-fetch"
    check: "Eight branches measured. Only principal/zcp4/meeting-adapters-20260909 (57df48b8) is ahead, by one commit. principal/zcp4/runtime-host-20260909 and recovery/zeocore/source-20260910 are AT 75c02703; principal/zcp3/hubspot-marketing-20260907 (1d7a9670), principal/authoring-receipts-20260908 (a542afe4), principal/authoring-reference-20260909 (bc7b3d73), principal/ducktyper-images-20260908 (ec3fbd44) and principal/notebook-execution-20260909 (4fc56b46) all return EMPTY, i.e. contained in trunk. Not touched: this seat holds no merge grant and the Principal's worktrees are fenced (seatprofile.action_directory_unassigned)."
  - claim: sparring-review-launch-blocker-still-undischarged
    state: FINDING
    commit: self
    gate: "adversarial self-review - the starting hypothesis is that this seating is invalid until the capsule's own predicates say otherwise"
    check: "The 2026-09-04 capsule's required_next_action is 'zcs4 files one canonical exact-head verdict on this packet.' grep -rln 'BOOTCAPSULE' projects/ -> NO MATCHES. No verdict on that packet exists anywhere in the corpus. Four of six launch_blockers are discharged by Runtime provisioning (relay endpoint live, binding allocated, delivery proven by msg_3b29e961607c4dcc reaching zeocore-sparring, worktree fencing enforced); independent Sparring review is OPEN and rotation token is UNKNOWN to this seat."
  - claim: seat-cannot-see-its-own-projects-open-prs
    state: FINDING
    commit: self
    gate: "presence-vs-behaviour - naming a limit beats a confident partial answer (CLAUDE.md s6, abstain and say so)"
    check: "gh api repos/profrodai/zeocore/pulls -> seatprofile.action_remote_refused; gh pr list -> seatprofile.tool_arguments_refused; only gh api user is permitted. Issue #180 (the Master mailbox) and #182 (the seat registry), both named as first acts by zcm6's handover and by the capsule's required_first_actions, are UNREACHABLE from this seat. Every PR/branch statement in this SOW is therefore derived from LOCAL refs at last fetch and is labelled as such. This is an explicit non-completion of the capsule's paginate_issues_180_and_182 and the open-PR half of reconcile_every_discrepancy_and_open_pr."
  - claim: zeocore-board-is-materially-stale-against-git-ground
    state: FINDING
    commit: self
    gate: "RULING-337 / RULING-340 s1 precedent - the board describing as unlanded what has actually landed is a failure this org has paid for twice"
    check: "Delegated read-only recon over all 32 chains in projects/zeocore/sow/, cross-checked against origin/main in the code worktree. SIX of the nine PAUSED zeocore chains cite PRs that are ALREADY MERGED: authresult-credential-repair (71160099, PR #40), execution-resilience (7b924a94, PR #44), native-zeoconnect-profile (0a654231, PR #52), integration-environments (807b5adb, PR #61), hubspot-marketing (PRs #63/#64), kit-marketing (same zcp3 branch chain). The one WORKING chain, authoring-substrate SOW-5, cites PRs A/B/C which are also merged (e630cc5c, 4fc56b46, bc7b3d73). Every 'waiting on' line on the zeocore board is graded against stale ground."
  - claim: release-v0-10-0-is-tagged-with-no-release-sow-and-the-tag-trails-main
    state: FINDING
    commit: "zeocore@dc25e906"
    gate: "second-instance exposure - the gap is invisible from the SOW chain alone and only appears when the tag list is read beside it"
    check: "git for-each-ref refs/tags in the code worktree -> annotated tag v0.10.0 at dc25e9063dcef268f0209e8953e44904d1d18cda, tagger Mator Clawson, message 'Release zeocore 0.10.0', pointing at commit c5b0de97. The newest release chain in the corpus is zeocore-release-v0.4.0 SOW-02 dated 2026-08-21; NO chain exists for v0.6.0, v0.8.0, v0.9.0 or v0.10.0. The tag also trails origin/main (75c02703) by two commits - cbb875e4 and the MkDocs-publish commit are on main but NOT in the tagged content. Whether v0.10.0 reached PyPI is UNVERIFIED: this seat's remote access is refused (see the seat-limits claim)."
  - claim: principal-succession-zcp3-and-zcp4-was-never-journaled
    state: FINDING
    commit: self
    gate: "CLAUDE.md s9 - the SOW chain and committed files are the state, not anyone's memory of who was sitting"
    check: "zcp1 and zcp2 are journaled (zcp2 filed the org's only formal Principal SeatHandover packet, projects/zeocore/handover/principal-zcp2-20260907/handover.yaml, outgoing_binding_id principal-zeocore-zcp2-20260906-0458). That packet records blocker ZC_SUCCESSOR_UNSEATED - 'no Principal relay address exists and no zcp3 registry claim exists at cutoff' - and that condition was NEVER CLOSED. grep -rln 'zcp4' projects/zeocore/ -> NO HITS; zcp3 filed no seating SOW either. Yet git shows the seat continuously productive through zcp3 and zcp4: eleven serial merges to main (PRs #54,55,56,57,59,61,63,64) and the v0.10.0 tag. git log --format='%an <%ae>' -> Mator Clawson <mator@aiautomators.club> on every zcp1/zcp3/zcp4 commit AND on the tag - one continuous execution identity across handle increments, not a different actor. roles/PRINCIPAL-SEATING-01.md s3 is still marked UNFILLED. The code shipped; the paperwork did not."
  - claim: the-one-unmerged-branch-is-pushed-and-not-at-loss-risk
    state: FINDING
    commit: "zeocore@57df48b8"
    gate: "CLAUDE.md s15 durability tripwire - is the work contained on a remote, or one checkout from lost"
    check: "git rev-parse origin/principal/zcp4/meeting-adapters-20260909 == local 57df48b8b361a71..., so the branch IS pushed to its own remote ref and is NOT at local-loss risk; it is unmerged, not stranded. Diff is 12 files, a full zeo_core.integrations.meetings module plus tests (adapters/contracts/runner/runtime, ~1700 lines). grep -rln 'meeting-adapters|zcp4' across the corpus -> no hits: a real, tested, pushed deliverable with zero governance trail."
  - claim: zeocore-has-zero-open-ruling-requests-and-the-two-open-board-questions-are-ducktypers
    state: FINDING
    commit: self
    gate: "first-act discipline - the triage's open questions are read to EOF before anything else, and routed by owner not by proximity"
    check: "sow-lint --triage . NEEDS MASTER -> exactly two open questions org-wide: ci-font-delivery SOW-1 (asked 2026-09-03) and cover-containment SOW-2 (asked 2026-09-01). Both read in full. BOTH ARE DUCKTYPER: projects/ducktyper/sow/..., owner 'principal' on cover-containment's q1/q2, and ci-font-delivery's done_when names Master dtm6. Neither is this seat's to rule. projects/zeocore/ruling-request/ does not exist as a directory; zeocore's newest rulings are RULING-423/425 (2026-09-03), closed by zc0-kernel-seam SOW-09."
---

# SOW-01 — ZEO Runtime recovery of the Core Master seat

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** `RULING-REQUESTED`

**RE-RUN EVERY NUMBER BELOW BEFORE ACTING ON IT.** That instruction reached this
seat through zcm4 → zcm5 → zcm6 and caught errors in every generation that carried
it. It caught two in this one, recorded at §7.

## 0 — Outcome

The ZeoCore Master seat is **BOOTED and ORIENTED, not READY**, and the honest reason
is §5: two of this seating's own boot-capsule launch blockers are undischarged and
this seat cannot discharge them itself.

No commission was invented. No merge, push, claim, rotation, or credential use
occurred. No duplicate peer was spawned. The two open board questions were read and
routed, not answered — both belong to ducktyper.

## 1 — Identity, verified rather than accepted

| Fact | Value |
| --- | --- |
| Relay instance | `zeocore-master`, seat_type `master`, runtime `zeo-console`, `active` |
| Console mode | `OPERATOR_CONSOLE`, `workflow_grants: ["propose","advance"]` |
| GitHub identity | `matorclawson`, matching `zeocore/.zeo/seats.toml` `[seats.master]` |
| Report worktree | `master-zeocore-repo1`, `master/zeocore-repo1`, `6594bc6b`, clean |
| Code worktree | `master-zeocore-repo2`, `profrodai/zeocore`, `75c02703…`, clean |
| Runtime release | `35b7d99f…`, matching `restoration.json` |
| Peer | `zeocore-sparring`, active, same base `6594bc6b` |

The code head matches the directive's `BOUND TO` exactly. **`workflow_grants`
contains no merge grant** — the instruction not to merge is also a mechanical fact.

## 2 — The Principal's CI evidence: TRUE, with one omission a successor must know

Verified from the receipt, not the summary: `local-ci/requests/5c9729ca…/receipt.json`
— plan `zeocore-py314-proof-v2`, `head_sha 75c02703…`, **`state: PASSED`, `exit_code: 0`**,
executor `woodpecker-local-colima-zeoci`, signed. Cross-checked byte-for-byte against
the copy committed on trunk in `6594bc6b`: **semantically identical including the
signature.**

**The omission:** the same commit FAILED five minutes earlier under plan **v1**
(`abd0ba95…`, exit 1). `diff` of the plans shows v2 adds exactly two lines — a `PATH`
pin and `unset VIRTUAL_ENV CONDA_PREFIX`. **The v1 red was host environment leaking
into the container, not zeocore code.** Anyone re-running v1 will report a regression
that does not exist. The zeocore isolated-CI path is `zeocore-py314-proof-v2`, check
`ci/zeo/zeocore-py314-proof`, commands `make setup PYTHON_VERSION=3.14 && make verify`.

## 3 — The incident, grounded from primary evidence because the citation was unreachable

The directive cites `issues/602#issuecomment-5609863590`. **This seat could not read
it** — private repo, `WebFetch` 404, all remote `gh` refused. Grounded instead from
evidence committed on trunk in `6594bc6b`.

From the causal record's own `tool_use` entries: a test substituted `os.Getuid()` —
**501, the host user** — into `guestProcessBarrierTemplate`'s `__BUILD_UID__` and ran
`pkill -u 501` through `/bin/sh -c` **on the host, outside Tart**. The run returned
**exit 143 — it killed its own runner.** Host logs record 11 SSH children terminated
by signal 15 and ZEO services killed and restarted.

The rule that binds: **a uid-scoped kill is only safe when the uid is actually scoped
to the candidate.** This seat executes no process-killing, account-mutating, or
host/guest lifecycle operation on the Mini, and routes verification to §2's plan.

## 4 — The chair has been empty for six days, and the board did not notice

`grep -roh 'zcm[0-9]\+'` returns zcm1–zcm7, but **every `zcm7` mention is zcm6's
handover addressing an incoming seat.** zcm7 never sat. The 2026-09-04 capsule
confirms it: zcm6 released `master-zeocore-zcm6-20260903-0140`, no later ACTIVE claim.

**The Master chair has been vacant since 2026-09-03.** The Principal executed directly
against trunk throughout — that is what a project does when its Master is gone. It is
also why the queue below is a **reconciliation** queue, not a continuation of zcm6's.

**The cost is now measurable.** Six of nine PAUSED zeocore chains, and the single
WORKING chain, are waiting on PRs that already merged; a `v0.10.0` release is tagged
with no release SOW anywhere; and the Principal's own succession through zcp3 and zcp4
was never journaled. See the ledger. **None of this is a code defect. It is six days
of an unstaffed governance seat, showing up all at once.**

### The 2026-09-04 boot capsule, re-graded at today's ground

`verify_source_handover_digest` — **PASS, run here.** `shasum -a 256` of
`MASTER-HANDOVER-FOR-INCOMING-zcm7-2026-09-03.md` =
`cfd96a075bdf471b7f594857fda3ece321ecfe7315482105dcfa307d4d2e36a0`, 14,047 bytes, 240
lines — matching the capsule on all three.

`must_not_restart`: org PR #384 / RULING-423 is **LANDED** (`f1e68a4b`) — zcm6's
required next action is **discharged**. AuthResult is recorded **repaired** by the
09-04 packet — *carried, not re-derived here* (§7). ZC0 steps one–three on trunk.
ZC0 step four **still not authorized** → q3.

## 5 — Why this seat says BOOTED and not READY

Runtime provisioning discharged four of six launch blockers: provider launch, binding
allocation, delivery (`msg_3b29e961607c4dcc` reached `zeocore-sparring`), and
activity ownership in part (the seat profile fences this seat to its two worktrees).

**Two remain.** `rotation token` is UNKNOWN to this seat. And the capsule's
`required_next_action` — *"zcs4 files one canonical exact-head verdict on this
packet"* — was **never done**: `grep -rln 'BOOTCAPSULE' projects/` returns nothing.

So this seat was seated while one of its own capsule's stated launch blockers was
never discharged. That may be intended — an Operator directive outranks a capsule
predicate. But **a Master that quietly treats an undischarged blocker as discharged
because it was convenient is the exact failure this corpus keeps paying for.** Hence
q1. This seat does not rule on its own seating validity.

Per `derive_a_never_used_handle_only_at_the_authorized_claim_boundary`, **no handle
was claimed. This seat is not "zcm8"** — it is the runtime instance `zeocore-master`,
and stays so until a claim is authorized at a boundary it can reach.

## 6 — Seat limits a reviewer must know before trusting anything above

- **Remote GitHub is refused** (`seatprofile.action_remote_refused`); only
  `gh api user` works. This seat **cannot enumerate its own project's open PRs**,
  cannot read the mailbox (#180) or the seat registry (#182) — both named as first
  acts by zcm6 and by the capsule — and could not read the cited incident comment.
  **Every PR/branch statement here comes from local refs at last fetch.**
- **Other actors' worktrees are fenced** (`seatprofile.action_directory_unassigned`).
  "Preserve other actors' work" is enforced mechanically, not by restraint — and it
  means **uncommitted** work in those trees is invisible to this reconciliation.
- **Doctrine drift, reported not designed around.** This seat's boot brief says
  `.claude/settings.json` denies `push`/`merge`/`rebase`/`reset --hard`. **It does
  not** — that file holds two keys, and no hook is wired in either project or user
  settings, so `.claude/hooks/check-trunk-guard.sh` is present but **inactive** here.
  The live guard is the `zeo` seat profile, which is stronger and is demonstrated
  throughout. The repo gate is real and wired: `core.hooksPath = .githooks` →
  `.githooks/pre-push` → `tools/hooks/pre-push-batch-v3.sh` (present). The seat is not
  unguarded; the guard is not where the brief says.

## 7 — This seat's own errors, self-caught, recorded

**One.** Checking gate wiring, this seat ran `ls -la tools/hooks/ | head`, read a
**truncated** listing, concluded `pre-push-batch-v3.sh` was missing, and was one step
from filing "the org pre-push gate is broken." Re-listing in full showed it present.
The instrument (`head`) lied and the claim would have been a ghost.

**Two.** The first write of this SOW closed its heredoc before the frontmatter
terminator, producing an 80-line file whose YAML never closed. `zeo sow doctor` caught
it as `no frontmatter`. **The self-lint gate did its job on the seat that is supposed
to enforce it.**

Both are recorded because zcm6 put it exactly right: the filings are accurate because
they were checked, not because the seat is a reliable narrator of its own state.

**Deliberately not claimed:** the AuthResult repair (§4) is carried from the 09-04
packet and was **not** re-derived at today's bytes here. Inherited, not verified.

## 8 — Pending execution queue (prepared for Sparring review, NOT dispatched)

Per the directive: Master may prepare; Sparring reviews; the Principal resumes it.
Nothing below has been dispatched.

| # | Item | Ready? | Why it sits here |
| --- | --- | --- | --- |
| 1 | **Board-reconciliation sweep, zeocore-scope.** Re-run each chain's own `done_when` against fresh `origin/main`; file closeout revs citing real merge commits. | READY | Six PAUSED chains + the one WORKING chain cite already-merged PRs. **This runs first, because every other item's "waiting on" line is graded against the board this sweep corrects.** RULING-337/340 precedent covers the shape. |
| 2 | **File the missing `zeocore-release-v0.10.0` chain.** | READY | Tag `dc25e906` exists; newest release SOW is v0.4.0 (2026-08-21). Must also resolve the tag trailing main by two commits, and confirm PyPI — which **this seat cannot check** (§6). |
| 3 | **Bring `57df48b8` under governance.** File its SOW, then normal review/merge. | READY | Real, tested, pushed, ~1700 lines, zero governance trail. Merge itself needs a grant this seat lacks → q2. |
| 4 | **Formalize Principal succession zcp2→zcp3→zcp4.** | **RULING** | q5. `PRINCIPAL-SEATING-01.md` §3 is `UNFILLED`; `ZC_SUCCESSOR_UNSEATED` never closed. Backfill a ResumeReceipt, or treat zcp3/zcp4 as ratified by their shipped gated work? Not a stream's call. |
| 5 | `hosted-readiness-zeoconnect-alpha` SOW-15 | OPERATOR | Waits on exact-head review of ZEOconnect PR #4 in `rodriveracom/zeoconnect` — a repo in neither worktree. |
| 6 | `zeocore-resources-integration-showcase` SOW-3 | OPERATOR | Resources PR #16 / #14 in `profrodai/sovereign-agent-resources` — also not present here. |
| 7 | Close `session-handover-2026-08-21-zeocore-security` SOW-1 | READY, low | Its two open questions belong to other, since-resolved streams; three weeks and a v0.4→v0.10 cycle have passed. |

## 9 — What this seat did NOT do

Did not merge, push, rebase, or reset. Did not claim a handle. Did not spawn a peer
(`zeocore-sparring` was already registered — messaged, not duplicated). Did not open a
commission. Did not dispatch any queue item. Did not touch `AuthResult`, ZC0 step
four, or any credential. Did not execute any process-killing, account-mutating, or
host/guest lifecycle operation. Did not touch another actor's worktree — and could not
have. Did not answer ducktyper's two open questions, which are not this seat's.

Did not soften §5 or §7 to make this recovery read cleaner than it is.

## 10 — Done when

Principal answers q1–q5. Until then this seat is BOOTED-not-READY: it holds no claimed
handle, dispatches no stream, and merges nothing — while remaining usable for
reconciliation and reporting.

**Operator action:** none required by this SOW.
