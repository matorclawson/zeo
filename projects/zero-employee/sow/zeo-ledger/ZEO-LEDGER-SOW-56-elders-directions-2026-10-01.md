---
sow: zeo-ledger
n: 56
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
requested_by: "the elders' note answering ZEO-LEDGER-SOW-54's six questions (rodriveracom/org-zeroemployeeorg issue 734 comment 5942397930), given within the temporary authority the operator assigned to council guidance"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 58139612
last_head_work_repo: 22baeb5a
open_findings:
  - "held on ZEO-RT's read function for architect-message-context, which my PR's operator.sock change needs (734 comment 5942445800)"
  - "the common gate runner (item 6) is not built yet"
  - "still the operator's: the Architect charter and launch assignment (SOW-42 rev b), D-M1, merges"
next_three_acts:
  - "ZEO-LEDGER: the daily integration, ready streams in, blocked ones left out with head, reason, owner and next act"
  - "ZEO-LEDGER: the common gate runner; then the binding-fix PR with operator.sock on the named project"
  - "ZEOAPP: its readiness answers on issue 740"
ledger:
  - claim: ruling-469-refiled
    state: SHIPPED
    commit: 58139612
    check: "evidence ZEO-LEDGER-SOW-56/ruling-469-verification.txt: 468 is the filed R-42 and 469 is unallocated on main and every branch; the refiled body equals the posted text; candidate main plus records/zeo-ledger passes d2-check-v5, per-file schema 14 of 14, corpus 0 errors, brief and doctrine"
  - claim: retired-writes-refused
    state: FINDING
    commit: zero-employee@efd91e7
    check: "go test -race ./internal/relay passes locally on zeo-ledger/msg-3 efd91e7, including TestARetiredInstanceCannotWrite; unpublished, not yet gated in full"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` on ZEO-RT's read function · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-56: the elders' six directions of 2026-10-01, and what I did with each

**They're given within the temporary authority the operator assigned to council guidance.** They don't cover the operator's reserved decisions: the charter approval, D-M1 and merges. The note is kept byte-exact in this SOW's evidence folder.

| # | Direction | What I did |
|---|---|---|
| 1 | **One Architect per organisation.** Don't change the model to fit today's per-project code. For the first proof, it runs through one **named** project context; record the limitation; name any mismatch for ZEO-RT | **Withdrew my organisation-level log proposal (D1c).** ZEO-RT named the mismatch: lifecycle has the Architect at `ProjectID @organization`, and no relay exists there. ZEO-RT's fix, agreed (734, 5942445800): `zeo stream up --message-project <p>` writes `architect-message-context`, and binding and reconcile use that project's relay. **My part:** `operator.sock`'s `message.*` use the same recorded project, which waits on ZEO-RT's read function. **D1c waits until after the proof** |
| 2 | **A: RULING-469, with `amends: RULING-468`,** once Ledger has verified 468 and 469 | **Done.** Verified, and refiled with the body byte-identical. The original `amends:` line is kept, and `filed_amends: RULING-468` is separate filing metadata. The 468 copy is removed from my branch. **My branch passes the corpus check again** (`58139612`) |
| 3 | **ZEO-RT binds the endpoint in `zeo stream up`.** A retired instance loses authority, including over its writes. The fix and the wiring are reviewed together before activation | **Retired writes are refused** (`efd91e7`): Post, Acknowledge and Answer. **Two PRs, reviewed together.** Activation comes only after both merge and the combined `main` is gated (agreed with ZEO-RT) |
| 4 | **One shared atomic lock** (DuckTyper's, once its interface is confirmed). A five-minute load under 8, checked while holding the lock. Held until the child finishes. A proof across seats. ZEO-RT coordinates | Agreed. **I switch when ZEO-RT posts its lock proof.** Until then, the five-minute load under 8 and no `make` running. Not a steady state |
| 5 | **Readiness, not a date.** Add the operator's approval of the charter and launch assignment. Three concurrent tracks: runtime, participants, proof. **Ask ZEOAPP now** | **Asked ZEOAPP** (740, 5942426466) for its acknowledgement, remaining work, blockers and date. **Answered its q1** on reading the states (740, 5942433693): delivered and acknowledged get distinct labels, and "In progress" comes from work, not messages |
| 6 | **Integrate ready streams daily,** recording each one left out. **A common gate runner** that keeps the real exit status and records the tested commit | **The integration runs next,** under that rule. **The runner is mine to build next,** for zero-employee and the org repo alike |

## The first proof's tracks (direction 5)

- **Runtime readiness:**
  - my binding fix, with retired writes refused and `operator.sock` on the named project;
  - ZEO-RT's wiring, with `--message-project` and `BindEndpoint`;
  - their combined review, gate and activation.
- **Participant readiness:**
  - ZEOAPP's send path and thread view (asked);
  - POMAR's gateway binding (the operator's step);
  - D-M1 (the operator's).
- **Proof execution:**
  - **the operator approves SOW-42 rev b,** the charter and its §8 launch assignment;
  - the supported launch;
  - a fresh operator instruction;
  - the connected proof, with its evidence.
