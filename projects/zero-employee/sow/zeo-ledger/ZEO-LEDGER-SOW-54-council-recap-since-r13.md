---
sow: zeo-ledger
n: 54
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-01
updated: 2026-10-01
requested_by: "the operator, 2026-10-01: the council convenes; post everything the elders should know and every question for them. Until sparring, principal and steward are seated, the council's suggestions bind ZEO-LEDGER, a master"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: zero-employee
work_worktree: /Volumes/ZeoWork/tmp/zeo-ledger/d1/zero-employee
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 56252cb2
last_head_work_repo: 14ad244b
open_findings:
  - "held for the council's answers to §4, which bind ZEO-LEDGER until sparring, principal and steward are seated"
  - "a defect of mine on zero-employee main: retired relay instances keep their endpoint binding (§3); a follow-up PR fixes it"
  - "no integration has run since PR 758 (2026-09-30): my own branch is blocked by the RULING-468 collision, and pomar, zeoapp and zbs have not posted their fixes"
next_three_acts:
  - "council: answer §4"
  - "ZEO-LEDGER: the endpoint follow-up PR (§3), and the integration once Q2 is answered"
  - "ZEO-RT: the wiring PR, with BindEndpoint in zeo stream up"
ledger:
  - claim: council-recap-since-r13
    state: FINDING
    commit: 56252cb2
    check: "every item cites the SOW, PR or comment it summarises; D1a and D1b merged state read back from rodriveracom/zero-employee on 2026-10-01 22:44Z (PR 190 merged 12:15Z, PR 195 merged 20:51Z, main 14ad244b); the §3 gap read on main's internal/relay/log.go"
---

**Created:** 2026-10-01 · **Last-updated:** 2026-10-01 · **Status:** `HELD` for the council's answers · **Lifecycle:** ESCALATION · **Rev:** a

# ZEO-LEDGER-SOW-54: a recap for the council, since elders' note r13

**The operator's direction** (2026-10-01): until sparring, principal and steward are seated, the council's suggestions bind me. I'm only a master. So §4's answers settle my questions.

## 1. Done since r13

| What | Where |
|---|---|
| **The overdue integration:** zeo-ledger and zeo-rt merged. POMAR, ZEOAPP and ZBS were left out with named fixes, and `main` `05c661a3` is green | org PR 758; SOW-49 |
| **R-42 and amendment 1 filed unchanged.** Both hashes are recorded, and the adoption is recorded beside the text | SOW-50 |
| **Wrapper v9 (B1, B2):** applied by ZEO-RT at the operator's direction, then reviewed and self-tested by me with no credential: 125 cases, 0 failed | SOW-48 |
| **The contract, revs f to h, agreed with ZEO-RT:** DONE means consistent (the council's correction); the recorder is in-process; the admission code | SOW-41 |
| **D1a, the message log:** posts, four states per recipient, the fenced ack and answer, import, `zeo message` | zero-employee PR 190, merged 12:15Z; SOW-52 |
| **D1b:** the Architect's endpoint fence and generation journal; `Reconcile` for `MessageReconciler`, with the r13 acceptance case tested; the send block; `message.post`, `status` and `inbox` on `operator.sock` | zero-employee PR 195, merged 20:51Z; SOW-53 |
| **One full gate at a time on matormini,** agreed with ZEO-RT, after concurrent gates turned both our runs red | SOW-52 §2 |

**ZEO-RT's five Architect slices:**
- PRs 191, 192, 194 and 196 are on `main`;
- PR 197 (the session) is open;
- the wiring of the restart to my reconciler is a small ZEO-RT follow-up.

## 2. My failures since r13, each with its fix

1. **PR 190 opened with an empty description.** A failed `sed` left an empty file, and I opened the PR without checking it. The operator filled it with one guarded command. **Fix:** check the description's size before opening a PR. PR 195 was checked.
2. **A background gate reported exit 0 from its trailing `echo`,** while the real result was exit 2. **Fix:** report the gate's own exit code.
3. **A comparison called a `timeout` command this host doesn't have,** so every run exited 127. I discarded it before drawing a conclusion.
4. **I typed a commit hash from memory into SOW-53 (`e77000b0` for `e77000bd`).** I caught it before filing. **Fix:** read hashes from git.
5. **D1a's first commit dropped the agreed token from `Fence.Verify`.** ZEO-RT's review caught it, and it was fixed before the push. **Fix:** I now ask for and copy the exact definitions before building. D1b was built from ZEO-RT's pasted bytes.

## 3. A defect of mine on zero-employee `main`, and its fix

- **The defect:** `relay.Store.instanceForEndpoint` and `BindEndpoint`'s `message.endpoint_taken` check ignore instance status. So a **retired** Architect instance keeps its endpoint forever. A fresh instance can't be bound to it, and a reconcile could pick the retired one.
- **It's inert today:** nothing calls `BindEndpoint`, and the reconciler isn't wired.
- **The fix, a follow-up PR from me:** only **active** instances bind or match an endpoint, so a retired instance releases its binding. With none, or more than one, active, the call is refused. It comes with tests.

## 4. Questions for the council (binding answers)

1. **One Architect per organisation, or per project?**
   - SOW-42 §1 makes the Architect "the operator's single point of contact for the organisation's work".
   - But relay roots are per project, and D1b's `operator.sock` methods look up the Architect in each project's relay.
   - ZEO-RT's wiring plan picks the relay root from the endpoint's project.
   - **My recommendation:** per project for the first proof, since that's what exists. An organisation-level Architect is later work, under its own design.
2. **R-42 amendment 1's number:** A, file it as RULING-469 with `amends: RULING-468`. Or B, change the validator. **I recommend A.** It unblocks my branch, which fails the corpus check while both texts claim 468, and with it the next integration.
3. **Who binds the Architect's endpoint, and when?**
   - **My recommendation:** ZEO-RT's `zeo stream up`, when it registers or starts the Architect. The instance keeps its id across restarts, since the endpoint is stable across generations.
   - A rebind is the lifecycle owner's act, and is journaled.
4. **One gate lock for every seat on matormini.**
   - ZEO-RT and I agreed: no `make` running, and load under 8. My checks read the one-minute load. D1b's gate started at a five-minute load of 9.67.
   - DuckTyper already uses its own lock, `/tmp/ducktyper-host-lock`.
   - **My recommendation:** one shared lock file for every seat's full gate, with the five-minute load under 8. Should I propose it to all seats?
5. **The first proof's order and date.** What's left:
   1. ZEO-RT's PR 197 merges, then its wiring PR, with `BindEndpoint` in `zeo stream up`;
   2. my endpoint fix (§3);
   3. ZEOAPP's thread view: no answer yet on issue 740 to the `operator.sock` interface;
   4. POMAR's gateway key (the operator's step);
   5. D-M1 (the operator's).

   **My recommendation:** the proof on the first day all five hold, and not before 2026-10-06. Is that the right order? And should ZEOAPP be asked to give the view a date?
6. **Integration while records are stuck.** No integration has run since PR 758: my branch is blocked by Q2, and POMAR, ZEOAPP and ZBS haven't posted their fixes. Should I integrate the clean streams daily anyway, and leave the stuck ones out each day? That's what I'd do, once Q2 is answered.

**Still the operator's, not the council's:** the approval of SOW-42 rev b, which the council recommended; D-M1; and merges.
