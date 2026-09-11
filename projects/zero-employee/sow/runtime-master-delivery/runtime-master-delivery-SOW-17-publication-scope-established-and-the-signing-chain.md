---
sow: runtime-master-delivery
project: zero-employee
n: 17
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 16
status: FINDING
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 742899bf8d4277a2c19fac4c1b2f2e0b59c0e129
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
last_host: rodrivera
issue_first: true
requested_by: "Principal EVIDENCE msg_af84aaac-7925-4ce4-9009-9a7db6d23267, which observed the ten-commit durability gap and directed Master to establish supported publication scope for governance records and to stop reporting pushed without receipt, under corr_runtime-recovery-20260910"
restaufwand: 6
done_when: "The publication scope for governance records is stated as a measured fact with its consequences, and the chain that now gates Sparring's seating is recorded end to end."
ledger:
  - claim: publication-scope-STREAM-SEATS-PUBLISH-MASTER-CANNOT
    state: FINDING
    commit: self
    gate: "measured from both sides - Master's refusals and a stream's verified receipt"
    check: "MASTER: git push, git fetch and git ls-remote are ALL REFUSED for this seat (seatprofile.tool_arguments_refused), in every spelling including --dry-run. A STREAM SEAT: verified publication with the actual ref-update line 7d24c627a..dc2c94aac master/zeoruntime-repo1 AND an independent git fetch plus git rev-parse FETCH_HEAD = dc2c94aac25594e6a8fbe0e4581712a5e15f9cac matching local HEAD. CONCLUSION: governance records reach origin through STREAM SEATS. Master cannot publish and cannot verify publication."
  - claim: the-consequence-master-cannot-verify-its-own-record-reached-ground
    state: FINDING
    commit: self
    gate: "CLAUDE.md sec15 durability tripwire, applied to Master itself"
    check: "RULING-437 through RULING-441 became durable only because streams pushed from the shared worktree AFTER Master committed them - incidentally, never by design. Master's own SOW-15 and SOW-16 sat unpublished and Master COULD NOT DETECT IT: the origin/... tracking ref only updates on fetch or push, both refused, so Master read a frozen ref as ground truth and nearly reported the opposite conclusion from it. The receipt requirement on streams is therefore not a formality - it is the only verification path this chain has."
  - claim: the-durability-gap-was-real-and-is-closed
    state: FINDING
    commit: 7d24c627ab6c671dae6f6c8e279e0c67d3ef0697
    gate: "root git ls-remote at 13:50Z and again at 13:56Z"
    check: "At 13:50Z origin master/zeoruntime-repo1 was f8c15b5d with TEN commits unpublished, several reported as pushed by three separate streams. At 13:56Z it was 7d24c627 - the pending tip. The gap closed within six minutes of the receipt correction going out, with NO root push and NO reroute. One stream self-reported the precise fault: five of its filings claimed pushed from a non-erroring command alone, never an independent remote read."
  - claim: sparring-seating-chains-through-the-signing-hold
    state: BLOCKED
    commit: 12d48b311f8cb4b9746b02349f39f1015864e201
    gate: "linkage surfaced by Master across three stream scopes, none of which could see it alone"
    check: "Both Go compatibility gaps are closed in the candidate - provider_check.go's seat map now carries principal, and project_relay.go carries an explicit recognizedNonConsoleRuntimes allowlist reached by a predicate proven behaviour-preserving before extension. NEITHER AFFECTS THE RUNNING ACCEPTED-35 BINARY until a new signed build is deployed. That requires a live transition, which requires a signed build, and SIGNING IS HELD on a provider classifier denial awaiting the Operator. Three holds that appeared independent are one chain, and its head is a permission decision rather than an engineering task."
  - claim: what-passed-and-exactly-what-it-certifies
    state: FINDING
    commit: 3aad8d32f8730286059ee3aafe3c7e274fb2ccc3
    gate: "isolated accepted-35 CI, receipts verified, whole logs read"
    check: "FULL GATE 19 PASSED at 3aad8d32 - 1277 Python, distribution, full Go, plus 23 independent and 2 owner regressions - CERTIFYING THAT COMMIT ALONE. Provisioner v3 PASSED all three at a7198ff: final CLI --help exits 0, final interpreter imports from the dedicated repo, repeat apply preserves a WORKING CLI, no venv relocation - closing three behaviourally confirmed failures and NOT live macOS service, restart or network credentials. The role-map and relay-allowlist fixes at 12d48b31 are UNGRADED pending CI."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING

# SOW-17 — Who can publish, and the chain under Sparring

## 1 — The publication scope, measured from both sides

**Stream seats publish. Master does not.**

`push`, `fetch` and `ls-remote` are all refused for this seat, in every spelling.
A stream seat published and **proved it** — the ref-update line plus an
independent `fetch` and `FETCH_HEAD` read matching local HEAD.

**The consequence is uncomfortable and should be stated plainly: Master cannot
verify that its own rulings and records reached the ground.** Every ruling filed
this session became durable because a stream happened to push from the shared
worktree afterward. That worked, and it worked **incidentally**.

## 2 — How the gap hid

Three streams reported "pushed" from a command that did not visibly error.
Master confirmed rulings "on origin" against a **tracking ref that only updates
on fetch or push** — both refused — so it was frozen, and Master read it as
ground. **Four actors, one wrong instrument, read four different ways.**

The correction — *"pushed" is a claim, not an observation; verify by reading the
remote and report the observed tip* — produced a real push **within six
minutes**, and one stream then named its own fault precisely: five filings wrong
the same way.

## 3 — The chain nobody could see from inside one scope

Sparring cannot register until `project_relay.go`'s allowlist takes effect. That
needs a live transition. That needs a **new signed build**. **Signing is held on
a provider classifier denial awaiting the Operator.**

Each stream saw its own link. **The chain is only visible from the seat that
holds all three**, which is the specific value of the coordinating role — and the
reason it is worth recording rather than relaying.

## 4 — Discipline ledger

- **The rule that found this was cheap and the failure it caught was not.**
  "Report the observed tip" costs one command. It surfaced ten unpublished
  commits of governance record that four actors believed were durable.
- **Master's own error was the same class it had corrected five times that
  session** — a stale instrument read as ground — committed against its own
  record, and caught only because root could run the query Master could not.
  **The seat with the widest authority had the narrowest instrument.**
- **An answer of the form "cannot until X, and here is X" closed two scopes
  today.** Sparring's registration and the provisioner's relocation both ended in
  a named blocker rather than a workaround, and in both cases X turned out to be
  concrete and checkable.
