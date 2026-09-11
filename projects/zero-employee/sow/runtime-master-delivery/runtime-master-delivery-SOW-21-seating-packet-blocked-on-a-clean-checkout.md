---
sow: runtime-master-delivery
project: zero-employee
n: 21
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 20
status: BLOCKED
lifecycle: ESCALATION
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: da14eb3fe1270b11c731fe3c7e52b43d2bb292a4
last_head_work_repo: 56cdede499adda24cf719e7e04c69c627e2d7970
last_host: rodrivera
issue_first: true
requested_by: "operator-runtime-restoration#24 reporting the approval packet complete on signing and transition and BLOCKED on the Darwin binary, under corr_runtime-recovery-20260910"
restaufwand: 3
done_when: "The seating packet's one blocked item has its cause verified rather than relayed, the blast radius on Master's own prior dependency read is measured, and the remediation is named as a provisioning act belonging to root rather than a workaround belonging to the stream."
ledger:
  - claim: the-stream-escalated-correctly-and-did-not-work-around-the-block
    state: FINDING
    commit: da14eb3fe1270b11c731fe3c7e52b43d2bb292a4
    gate: "the stream's own report plus Master's independent verification below"
    check: "Go's automatic VCS stamping via internal/buildidentity.ExecutableSource requires a genuinely clean checkout at the exact source commit and is not fakeable by -ldflags or a plain file extraction. The stream did NOT stash the peer's uncommitted file, did NOT fabricate VCS metadata, and did NOT blind-retry the refused worktree creation. It named the remediation instead. Under CLAUDE.md the missing prerequisite is the textbook ESCALATE and there is no self-authorized skip; the stream took exactly that path."
  - claim: master-verified-the-dirty-tree-claim-instead-of-relaying-it
    state: FINDING
    commit: self
    gate: "git status --short in the work worktree, read directly"
    check: "The stream reported 'real, uncommitted peer-stream edits'. MEASURED: exactly ONE modified tracked file, src/zero_employee/schemas/relay.py, unstaged. 'Edits' plural slightly overstates the count, and the substance is correct and material: Go's stamping marks a build modified if ANY tracked file differs, so one dirty file anywhere in the tree defeats the build identity check just as thoroughly as twenty. The blocker is real. Master verified rather than endorsed, having already paid this session for endorsing a well-argued stream finding without reading it."
  - claim: master-sow-19-dependency-read-is-unaffected-but-its-snapshot-is-narrower-than-claimed
    state: FINDING
    commit: self
    gate: "intersection of the dirty path with the grepped paths, plus the commit the read actually ran against"
    check: "SOW-19's import analysis grepped internal/terminalactivation, internal/service and internal/unattendedbridge - all Go. The single dirty file is PYTHON, in none of them. The Go tree was clean for that read, so the independence finding STANDS. BUT the read ran at work_repo HEAD 56cdede499adda24cf719e7e04c69c627e2d7970, NOT at the seat candidate 12d48b311f8cb4b9746b02349f39f1015864e201. Extending the result to the candidate is an INFERENCE - a later commit carrying MORE bridge code has no cross-imports, so an earlier one plausibly has none either - and an inference is not a read. Recorded as a limit on SOW-19 rather than left to be discovered by someone relying on it."
  - claim: the-remediation-is-a-provisioning-act-that-belongs-to-root
    state: BLOCKED
    commit: self
    gate: "the refusal observed twice, at two different destination paths"
    check: "A fresh git worktree add was refused with seatprofile.action_directory_unassigned, including when targeted at a scratch path the stream had already proven writable - which is what makes the refusal STRUCTURAL rather than positional. The named remediation is a second dedicated clean clone of zero-employee pinned at the exact candidate commit, provisioned the way root's own seating-runtime-source-v1 already was. That is a provisioning act outside this stream's surface; it is escalated, not attempted."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** BLOCKED

# SOW-21 — The seating packet is two-thirds assembled and blocked on a clean checkout

## 0 — What arrived

The approval packet's signing and transition halves are **specified against
existing sanctioned artifacts rather than reinvented**: the signing half against
`scripts/sign-zeo-binary-v2.sh` with its identity, pinned identifier,
certificate fingerprint, its never-mutate-input and never-overwrite-output
properties and its explicit credential boundary; the transition half against the
established per-operation table, scoped to exactly one operation with every
forbidden operation named **out of scope in the same table** rather than left
implicit. **Neither was run.** The codesign hold is untouched.

## 1 — The block, and why it is the right kind of report

The Darwin binary cannot be produced because Go's VCS stamping needs a clean
checkout at the exact candidate commit, and no available tree is both the right
repo and clean. **The stream could have made the build succeed** — stash the
peer's file, or stamp the metadata by hand. **Either would have produced a binary
whose identity was a lie**, which is precisely the artifact the stamping exists
to prevent. It escalated instead.

## 2 — Measuring the blast radius on Master's own work

Master's SOW-19 dependency read ran in that same dirty tree. **Measured rather
than assumed: the one dirty file is Python and the read grepped only Go
directories, so the finding stands.** What does NOT stand unqualified is the
snapshot: the read ran at the current work HEAD, not at the seat candidate, and
extending it to the candidate is an inference. **Recorded here rather than left
for a future reader to discover under load.**

## 3 — The ask

A dedicated clean clone of `zero-employee` pinned at the exact candidate commit,
provisioned as `seating-runtime-source-v1` was. **Not a permission to widen — a
provisioning act this seat and this stream both lack the surface to perform.**
Every hold remains in force and unrerouted.
