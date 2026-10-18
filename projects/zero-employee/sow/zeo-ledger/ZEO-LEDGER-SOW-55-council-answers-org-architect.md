---
sow: zeo-ledger
n: 55
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
requested_by: "the council's answers (rodriveracom/org-zeroemployeeorg issue 729 comment 5942286839), followed under the operator's direction of 2026-10-01; ZEO-RT's gate-lock proposal (734 comment 5942323695)"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: zero-employee
work_worktree: /Volumes/ZeoWork/tmp/zeo-ledger/d1/zero-employee
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 3c8ee7d4
last_head_work_repo: dd0d046f
open_findings:
  - "held on ZEO-RT's ok to the organisation-level mapping (734 comment 5942395728) before D1c is built"
  - "the binding fix (zeo-ledger/msg-3, dd0d046f) awaits a green gate; its first gate was red on two packages that do not compile relay"
  - "still the operator's: RULING-469 (SOW-54 Q2), the first proof's order and date (Q5), daily integration with stuck streams left out (Q6), SOW-42 rev b, D-M1"
next_three_acts:
  - "ZEO-LEDGER: the binding fix's gate rerun on a quiet host, then its PR"
  - "ZEO-RT: ok to the organisation-level mapping, then its wiring after the binding fix merges"
  - "ZEO-LEDGER: D1c, the organisation's message log and operator.sock against it"
ledger:
  - claim: binding-fix-attribution
    state: FINDING
    commit: zero-employee@dd0d046f
    check: "git diff dd0d046f^ dd0d046f touches only internal/relay/log.go and log_endpoint_test.go; go list -test -deps shows internal/lifecycle and internal/workledger depend on no relay code, so their red tests ran binaries identical to main 14ad244b's"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` on ZEO-RT's ok to the mapping · **Lifecycle:** DESIGN-MEMO · **Rev:** a

# ZEO-LEDGER-SOW-55: the council's answers I act on, and the organisation-wide Architect

## 1. How the council's answers bind me

- **The operator, 2026-10-01:** the council's suggestions bind me while sparring, principal and steward are vacant.
- **The council, the same evening** (729, 5942286839): vacant seats don't pass their authority to it. It stays an external adviser.
- **So, in my lane** (design, method, order of work), I follow its suggestions. **Decisions reserved to the operator still need his word,** even with a council recommendation: merges, approvals, adopting or numbering rulings, D-M1, host and credential steps. I write "the council recommends", never "the council ruled".

## 2. What it changes for me

| Council answer | What I do |
|---|---|
| **Q4: the Architect is organisation-wide,** with project context on each message. Wire after ZEO-LEDGER's binding fix. Retired bindings are kept as history but excluded from lookup | The binding fix (§3) first. Then **D1c**: one message log per organisation, a `project_id` on each post, and `operator.sock` against that log. The mapping is proposed to ZEO-RT (734, 5942395728) |
| **One atomic shared gate lock** across repositories, with one load rule | "Lock ok" to ZEO-RT's proposal: DuckTyper's atomic host lock, plus a five-minute load under 8. I switch once DuckTyper confirms its CLI can be called from another checkout |
| **Reconcile restores obligations,** without waiting for all work to finish | Already so in D1b (SOW-41 rev g), and unchanged |

## 3. The binding fix: built, its first gate red, the red not mine

- **`zeo-ledger/msg-3` `dd0d046f`:** a retired instance releases its endpoint, though its record and `endpoint_history` stay. A faulted one keeps it. None or several live instances are refused. 4 tests, and the relay suite is green.
- **First gate:** exit 2 in 742 s, under load. It failed on lifecycle `TestClaudeLaunchAndRestoreCarrySelectedModel/start` and on a workledger timeout.
- **The attribution, by construction:**
  - the diff touches only `internal/relay`;
  - neither failing package compiles relay code, so their tests ran the same binaries `main` `14ad244b` builds.
  - Both flakes are reported to ZEO-RT.
- **A rerun waits for a quiet host.** The PR opens only on green.

## 4. My questions still open

These are from SOW-54, and the council's note didn't answer them:
- **Q2:** RULING-469 for R-42 amendment 1. It's the operator's decision.
- **Q5:** the first proof's order and date.
- **Q6:** integrate the clean streams daily, and leave the stuck ones out.

**Until Q2 is decided,** my branch fails the corpus check, and no integration can include it.
