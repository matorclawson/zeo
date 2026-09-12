---
sow: runtime-principal-definition
n: 76
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-11'
updated: '2026-09-11'
done_when: "A ruling or a routing to the project-provisioning schema owner resolves which reading is correct -- register()/project-provisioning EXPECTS to create principal.json/principal-allocations/ on first use, or principal registration was never wired into project provisioning at all -- recorded citable by path. Until then this stream builds nothing that assumes either reading."
restaufwand: "The standby-registration wrapper for zeoruntime-principal-g1 stays exactly where SOW-75 left it: designed (register()'s pinned signature, corpus/environment construction, write_authority: none, no promote_principal_authority() call, no stale SOW-18 CLI-relay calls, all accepted), not finalized, not filed as a runnable artifact, pending this one question. Wrapper v6 (Packet 1) is unaffected and awaits Root's isolated-CI run, unrelated to this escalation."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- filing the escalation; not itself resolving it"
supersedes: runtime-principal-definition-SOW-75-wrapper-v6-and-principal-json-discrepancy.md
requested_by: "Master zeoruntime-master-g5: independently verified this stream's principal.json finding by direct listing of projects/zeoruntime/ rather than taking it on report, and confirmed it exact -- master.json (2057 bytes) and master-allocations/ exist, sparring.json (2076 bytes) and sparring-allocations/ exist, principal.json and principal-allocations/ do not exist anywhere. Explicit instruction: this is not a blocker to design around, and not necessarily a bug either -- it may be that principal was never given the same project-level scaffolding as master/sparring because no seat needed it until this correlation. This stream does not decide which reading is correct; escalate it explicitly as a schema question naming both readings, route to whoever owns the project-provisioning schema or state it as an open question in this stream's own chain, and hold the standby-registration wrapper exactly where it is until it resolves. The rest of the commission accepted as designed, to be encoded the moment this one fact is confirmed either way. Source only, local commits, git status --short first. Master publishes."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 09f167c6c671940d27385d3ed3c1355d0bdec466
last_head_work_repo: 91f1090e5bddc78a906ff9d21090fe3158acb9ac
issue_first: true
ledger:
  - claim: principal-json-absence-escalated-as-schema-question-two-readings-named-neither-decided
    state: FINDING
    commit: none
    check: "This stream's own SOW-75 finding (unbounded host-wide search, zero matches for principal.json) independently reconfirmed by Master via direct listing of projects/zeoruntime/, not search: master.json 2057 bytes plus master-allocations/ exist; sparring.json 2076 bytes plus sparring-allocations/ exist; principal.json and principal-allocations/ do not exist, confirmed by direct listing. Two readings named, neither adopted by this stream: (A) register() or a project-provisioning step EXPECTS to create principal.json/principal-allocations/ on first use, the same way master/sparring's own project-level scaffolding presumably came into existence, and its absence is simply because no principal seat has ever registered before -- in which case the standby-registration wrapper's ACT may be exactly the step that creates it, and the wrapper's AFTER proof needs to account for that creation as a reviewed effect, the same shape as SOW-75's own ancestor-directory allowance for test-1's receipts. (B) principal registration was never wired into project provisioning at all -- seat_type principal was added to the relay schema (NATIVE_SESSION_BINDABLE_SEAT_TYPES excludes it per RULING-442 Amendment 1, confirmed earlier this session) without a corresponding project-provisioning step ever being built for it, in which case a standby register() call may either fail on a missing provisioning assumption this stream has not yet located, or succeed while leaving the project-level scaffolding gap exactly as it is today -- neither outcome should be assumed without reading whatever code or design actually governs master.json/sparring.json's own creation, which this stream has not yet located or read. This stream deliberately does not decide between (A) and (B): it owns the wrapper design, not the project-provisioning schema, and a wrong guess under time pressure is exactly the failure mode named in the instruction accompanying this escalation."
    gate: "n/a -- an escalation naming two readings from already-established facts (this round's and the prior round's direct listings), no new code read or executed, no build performed"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-76 — the principal.json/principal-allocations/ absence, escalated as a schema question (supersedes SOW-75)

## 0. What this filing is

Not a build. Not a decision. Master independently re-verified this
stream's finding by direct listing rather than taking it on report, and
confirmed the asymmetry is exact: `master` and `sparring` each have a
project-level registration file and an allocations directory;
`principal` has neither. Per explicit instruction, this stream escalates
the question rather than answering it, and holds the standby-registration
wrapper exactly where SOW-75 left it — designed, not finalized.

## 1. The question, both readings named

**Reading A — expected-but-not-yet-created.** `register()` or some
project-provisioning step that runs alongside it is meant to create
`principal.json`/`principal-allocations/` on a seat's first registration,
the same way `master.json`/`sparring.json` and their allocation
directories presumably came into being at those seats' own first use.
Under this reading, a standby `register()` call for
`zeoruntime-principal-g1` may itself be the step that creates this
scaffolding — and the standby wrapper's AFTER proof would need to treat
that creation as a reviewed effect, the same shape SOW-75's whole-subtree
check already applies to `test-1`'s receipt-directory ancestors.

**Reading B — never wired in.** `seat_type: "principal"` exists in the
relay schema (confirmed earlier this session:
`NATIVE_SESSION_BINDABLE_SEAT_TYPES` excludes it per RULING-442
Amendment 1, a deliberate exclusion, not an oversight) without a
corresponding project-provisioning step ever having been built for it —
because until this correlation, no `principal` seat had ever registered.
Under this reading, a standby `register()` call might fail against a
provisioning assumption this stream has not located, or might succeed
while leaving the project-level gap exactly as it is today; neither
outcome should be assumed.

This stream has not located or read whatever code or design actually
governs `master.json`/`sparring.json`'s own creation, and does not decide
between A and B here. That decision belongs to whoever owns the
project-provisioning schema, or to a ruling this stream's own chain can
cite.

## 2. What stays exactly where it was

The standby-registration wrapper: `register()`'s pinned signature,
`instance_id="zeoruntime-principal-g1"`, `seat="principal"`,
`write_authority="none"`, `runtime=`/`thread_id=` supplied only at real
launch time, no `promote_principal_authority()` call, no stale SOW-18
CLI-relay calls, the same pinned-bundle/environ-copy/non-mutating-
preflight/whole-subtree-proof machinery already proven in Packet 1's
wrapper — all accepted as designed, held unfiled pending this question.

Wrapper v6 (Packet 1, `test-1` retirement) is unaffected — it awaits
Root's isolated-CI run, unrelated to this escalation.

## 3. Holds, unchanged

No execution, no `register()`/`retire()`/`promote_principal_authority()`,
no `zeo relay`/`zeo seat` invocation, no registry write, no project-
provisioning file created or assumed, by this stream, under any
disposition of this SOW. Packet 2 stays held.
