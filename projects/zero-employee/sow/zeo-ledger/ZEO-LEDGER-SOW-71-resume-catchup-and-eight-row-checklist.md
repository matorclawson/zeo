---
sow: zeo-ledger
n: 71
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-08
updated: 2026-10-08
requested_by: "the operator, 2026-10-08: boot check, the preserved clone, catch-up on 734/763/769, and a row-by-row return of RT's eight-row checklist (734 comment 6009234064)"
status: HELD
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: fb081957
last_head_work_repo: fb081957
open_findings:
  - "HELD on the operator's two decisions in section 5, and on Rod's private Pomar provider sign-in, which rows 5 to 7 wait on"
  - "LEDGER owes, outside this SOW: the integration PR for c0ea040b, refreshed; ZEOAPP's 15-packet handoff; Pomar's four bundles and records/pomar-cc; the recovery-manifest disposition and the retention policy; zeoconnect records; the gate runner fix"
next_three_acts:
  - "operator: the two decisions in section 5"
  - "Rod: the private Pomar provider sign-in; then Pomar, RT and App run the prepared exchange"
  - "ZEO-LEDGER: the owed records work, newest integration first"
ledger:
  - claim: boot-check
    state: FINDING
    commit: fb081957
    check: "git fetch origin at 2026-10-08 02:34Z: records/zeo-ledger HEAD fb081957 equals origin/records/zeo-ledger; 10 ahead and 604 behind origin/main 2a0bcbf3; tree clean; not only behind, so nothing merged"
  - claim: preserved-clone-holds-no-unpublished-work
    state: FINDING
    commit: fb081957
    check: "read-only: clone clean on zeo-ledger/msg-5 63aff313, no stash; GitHub compare against zero-employee main 4ff4e3b6 shows msg-1, msg-2, msg-3 and msg-4 behind with 0 ahead, msg-5 4 ahead; blob compare shows 6 of msg-5's 7 changed files byte-identical on main, and main's log.go a superset"
  - claim: zero-employee-gates-red-by-runner
    state: FINDING
    commit: fb081957
    check: "gate logs for 660d8667 and 63aff313: 89 ok, 0 FAIL, then git inspection failed exit 128 at Makefile:122 verify-release-fragment; RELEASE_BASE defaults to origin/main, absent in run-gate-v5's single-commit checkout"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `HELD` on the operator's decisions and Rod's provider sign-in · **Lifecycle:** RECON · **Rev:** a

# ZEO-LEDGER-SOW-71: resume, catch-up, and the eight-row checklist

**I was last active on 2026-10-03 at about 03:40Z, not on 09-30. I was offline from then until 2026-10-08.** The seat is `master` and the account `matorclawson`, on matormini as `rodbot`.

## 1. Boot check
- **Checkout:** `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger`, branch `records/zeo-ledger`, HEAD `fb081957`, which equals `origin/records/zeo-ledger`.
- **Against `origin/main` `2a0bcbf3`:** 10 ahead and 604 behind. That's normal for a records branch, which never takes `main`.
- **Tree:** clean.
- **Not "only behind",** so nothing was merged or changed.
- **Org `main` is still `2a0bcbf3`,** from PR 762 on 2026-10-02. No records integration has landed since.

## 2. The preserved clone
- **Path:** `/Volumes/ZeoWork/tmp/zeo-ledger/d1/zero-employee`. It's my D1 work clone of `rodriveracom/zero-employee`, named in RT's recovery assessment, and captured separately in `/Volumes/AIPEMedia1/code/zeo-recovery-20261003/backups/20261003T034740Z/`.
- **Branch** `zeo-ledger/msg-5`, **HEAD** `63aff313f0effc4d8683889b73a31ec9da572d4e`.
- **Dirty files:** none. **Stash:** none.
- **Local branches:** `main` `e484164a` (stale), `msg-1` `025d7ee9`, `msg-2` `0a884948`, `msg-3` `7223156a`, `msg-4` `660d8667`, `msg-5` `63aff313`.
- **Is any work missing from GitHub?** No.
  - Against zero-employee `main` `4ff4e3b6`, `msg-1` to `msg-4` are fully contained: 0 ahead each. `msg-4` is behind by 115.
  - `msg-5` has 4 commits outside `main`, but their content is on `main`. Six of its seven changed files are byte-identical there. The seventh, `internal/relay/log.go`, differs by one line that `main` extends with overdue fields.
  - RT's branch inventory (763, 6050700501) reaches the same result independently: "duplicate LEDGER patches, no missing patch".
  - The remote `msg-4` branch was deleted in RT's cleanup of branches already in `main`. `msg-5` is retained, pending LEDGER's disposition.
- **LEDGER's semantic and provenance disposition of `msg-5`:** accepted. The four commits (the CLI through the runtime socket, the runtime environment, and the DONE contract) are equivalent to `main`. **Their meaning stands as landed: DONE is recovery integrity, never business completion.**
- **Also preserved, under `/Volumes/ZeoWork/tmp/zeo-ledger/`:**
  - the gate checkouts and reports for `660d8667`, `63aff313` and `c0ea040b`;
  - `integrate-20261003-1/` (finish evidence, plus `finish/board-repo` with a generated, unstaged `ruling-index.md`);
  - my tools: `run-gate-v5.sh`, `api-push-records-v16.sh`, `api-push-msg-v1.sh`, `gh-ledger-v9.sh` and the integration scripts. **The tools are in no repo.**
- **Proposed disposition, for your decision:**
  - **leave everything untouched until the council retires the `msg-5` branch;**
  - then archive or remove the clone and the gate checkouts. Nothing in them is unique;
  - keep `integrate-20261003-1/` until the integration it built has been landed or superseded;
  - copy the tools into the org repo's tool area as their own reviewed change.

## 3. What changed for LEDGER since SOW-70
**My chain:** SOW-41 rev d, through SOW-70 on 10-03, built and specified D1 (the message log, the relay, reconcile, carry, DONE) and ran records integration. SOW-70 left three gates queued. Their results:
- org integration `c0ea040b` was **green** at 03:22Z;
- zero-employee `msg-4` and `msg-5` were **red with exit 2**, but **from my runner, not the code.** All Go tests passed. `verify-release-fragment` then failed on a missing `origin/main` base ref, because v5 fetches only the tested commit. RT's assessment reached the same diagnosis.

**The integration PR for `c0ea040b` was never opened.**

**Ownership, as Rod and the council set it:**
- **LEDGER owns:** formal records; message state, obligation and disposition semantics; and organisational acceptance (763, 5976213667, 6029587155 and 6048931969).
- **RT owns:** integration, the runtime and supervision.
- **Pomar owns:** native execution, provider authentication and revocation.
- **App owns:** the human interface.

**My silence was worked around, and recorded:**
- RT's decision deadlines on 10-05 05:30Z and 10-07 06:00Z both passed (734, 5988182421 and 6029613245).
- **Rod gave RT a bounded one-recipient decision** (763, 5998203010). RT chose the `pomar` stream and the restricted gateway (zero-employee PR218).
- **Rod also delegated the cold records for one development context** (734, 6024993142).
- **The council ruled** that an unanswered LEDGER handoff must not block implementation, and that RT reuses LEDGER's contracts (763, 6038101713).
- Every RT post states that LEDGER keeps its seat and worktrees.

**Runtime:**
- zero-employee PRs 207 to 230 have merged, and `main` is now `4ff4e3b6`.
- PR225's Operator-owned bootstrap removed the need for an admitted Architect for the development context (763, 6027177684).
- **The first real exchange stops at Rod's private Pomar provider sign-in** (763, 6049326575).

**Owed by LEDGER, unanswered:**
- ZEOAPP's records handoff: 15 packets, 525 paths (734, 5997744964 and 5999112577);
- Pomar's four local bundles and `records/pomar-cc` (769);
- the recovery-manifest disposition and the concrete retention policy (763, 6048931969);
- filing the two archived Go briefs (763, 6050700501);
- zeoconnect records;
- the task-to-stream boundary (734, 6036860473);
- a refreshed integration PR;
- the runner fix: v6 must fetch a pinned base.

## 4. RT's eight-row checklist (734, 6009234064), row by row
**Development context:** organisation `rt-pomar-development-20261006`, project `message-roundtrip`, recipient `pomar`.
- **Cold records:** `/Volumes/AIPEMedia1/code/zeo-recovery-20261003/development/rt-pomar-development-20261006/`. Creation manifest sha256 `38082ad92ca28927c86a4b835458cafda0ae23ffa084cfbb66561fb39618f2eb`, read on matormini today.
- **The live development root is on ENG-UK.** I haven't read it, as it's on another host.
- **No counter, lease or subject is guessed here.** Where one doesn't exist, the row names who allocates it, through which mechanism, and when.

| Row | Actual record, or disposition |
|---|---|
| **1. Declaration and journal** | **Exists.** `declarations/organization.json` reads `{"schema_version":2,"organization_id":"rt-pomar-development-20261006","project_id":"@organization","seats":["operator","architect","pomar"]}`, alongside `declarations/message-project.json`. The binding journals under `bindings/organization` and `bindings/message-project` hold empty projections only. **Created by RT on 2026-10-06** under Rod's delegation. **LEDGER accepts it as this context's record.** It isn't actor authority |
| **2. Named Architect context and its authority** | **No record, and none needed for this context:** under PR225, Rod owns this bootstrap context until an Architect is separately admitted. **For the organisation's real Architect:** Rod names the context with `runtime.message_context.set` on `operator.sock` (moved there by cfd88d33). The council recommended `zero-employee` (729, 5958017118 Q6). RT's lifecycle then creates the authority and endpoint at the Architect's admission. **When:** after the first real exchange |
| **3. Relay and a Pomar stream that isn't retired** | **Exists, cold.** `runtime/projects/message-roundtrip/relay/instances/pomar.json` reads `instance_id: pomar`, `seat_type: stream`, `status: active` (registration only), `write_authority: none`, `endpoint_id: null`, `runtime: unadmitted-development`. **It isn't retired.** `rod.json` is the Operator. **Attachment to a live coordinator:** RT, in the prepared ENG-UK exchange (packet `/Users/Shared/zeo-rt-dev-continuation-20261008-v1/`) |
| **4. The canonical Pomar binding** | **No record yet.** After Rod's provider sign-in, **Pomar** returns the current profile, source and scope, the assignment and lease status, and the capsule reference and digest. **RT** then binds it through the existing admission (763, 6049326575). The latest owner observations, incarnation `f127fc9337ecd287bd69ebb9b1bcebf8` and session `session-b839371eff92e5663978cf2c1e8a5db5`, **aren't admission.** **When:** immediately after the sign-in |
| **5. An admitted message session** | **No record yet.** It's issued by the existing ZEO forced message gateway, backed by `internal/messagesession.Store` (769, 6029721222; confirmed by RT, 6030142373), at the launch-and-hello step of the prepared exchange. **The generation is read back from that store, never assumed equal to the lifecycle generation.** The token stays with the host controller |
| **6. An independent lifecycle association, and custody of the controller** | **No record yet.** **RT** allocates the lifecycle generation and the controller claim through lifecycle admission, then records the immutable association to the Pomar binding, the message-session generation and Pomar's session, workspace, incarnation and scope. **When:** in the same exchange, after rows 4 and 5. **RT should confirm** that `PomarBinding` now carries the message-session generation. That was the gap named in 734, 5998473689 |
| **7. The owner of the disposition** | **Exists.** `disposition-owner.json` says: disposition owner Rod; implementation custodian RT; native custodian Pomar, which keeps native revocation. **LEDGER owns the meanings** (stored, delivered, acknowledged, answered, and disposition separate from answered) **and files Rod's actual disposition as the record.** A replacement needs a predecessor-release record first |

The checklist's own eighth row, Architect authority and endpoint, is folded into row 2 above, as your list did.

## 5. Decisions for the operator, one line each
1. **The preserved clone:** keep it untouched until the council retires `zeo-ledger/msg-5`, then archive or remove it. Yes or no.
2. **The checklist:** none. **Rows 4 to 6 wait on an action, your private Pomar provider sign-in,** not on a decision.
