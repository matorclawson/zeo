---
sow: runtime-principal-definition
n: 39
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-38-stop-signing-retry-was-never-authorization.md
requested_by: "Master zeoruntime-master-g5: v6's harness was executed independently by root, 17 pass 1 ERROR. Three corrections. (1) test_full_success died before bootstrap because the fake launchctl-list handler always reported the candidate registered even before bootout/bootstrap ran, so old_daemon_gone correctly refused to proceed -- the fixture is wrong, not the production check; fix the fixture with real lifecycle state, not by weakening old_daemon_gone, which is precisely the trap. (2) independent_service_identity's consumer used a substring match against candidate_bin instead of an exact path, defeating the independence the function exists to provide. (3) the phase log is in-memory and only surfaced on success, so on a mid-bootstrap crash there is no durable evidence of which side of the point-of-no-return boundary was reached -- record before the effect, durably, per RULING-440 Amendment 2. Author and commit; root executes, no host runs."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 74a3d44bef594130c70eafedb8a494ef002f0d7d
last_head_work_repo: c1a87337f8fe61828124522cc00bba33709b4d78
issue_first: true
ledger:
  - claim: three-harness-corrections-committed-lint-and-format-clean
    state: SHIPPED
    commit: "zero-employee@c1a87337f8fe61828124522cc00bba33709b4d78"
    check: "git diff --stat: 2 files changed, 48 insertions(+), 4 deletions(-), no truncation (535->557 lines in the script, 389->411 in the harness). ruff format and ruff check both report clean on both files; python3 -m py_compile succeeds on both. Traced by hand against all four affected tests (happy path, fix-1 no-auto-revert, fix-4 bootout-not-proven, independent-identity) rather than asserted: the state-aware launchctl-list fixture correctly reports unregistered when old_daemon_gone's readback runs (right after bootout, before bootstrap is ever called) and correctly reports the candidate_registered_after value only once bootstrap has actually been called; the fix-4 test's own bespoke launchctl-list override intercepts unconditionally before reaching the shared fixture and is unaffected. Not run against any real deployment; not pushed, per RULING-437."
    gate: "ruff format --check && ruff check (genuinely triggered clean, not bypassed) plus python3 -m py_compile"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-39 — three harness corrections committed; fixture fixed, not the check (supersedes SOW-38)

## 1. The trap avoided — the fixture was wrong, not `old_daemon_gone`

`fake_runner_factory`'s `launchctl list` handler always answered
"registered," including for the call `old_daemon_gone()` makes immediately
after `bootout` and strictly before `bootstrap` is ever reached — so the
happy-path test's own production code correctly refused to proceed, and the
test died for a reason that had nothing to do with a defect in the check.
**Fixed the fixture, not the check**, by giving it real lifecycle state: a
`state["bootstrap_called"]` flag set only inside the `bootstrap` handler,
consulted by the `list` handler so pre-bootstrap reads see "not registered"
and post-bootstrap reads see whatever `candidate_registered_after` says.
`old_daemon_gone()` itself is untouched.

## 2. Exact-path identity, not a substring

Phase 5's consumer of `independent_service_identity()` compared
`str(cfg.candidate_bin) in new_comm` — a substring test that would accept
any executable whose path merely contains the candidate's. Changed to exact
equality: `new_comm == str(cfg.candidate_bin)`. The fixture's own `ps -p 909
-o comm=` response already returns the exact path, so no fixture change was
needed for this one — only the production consumer.

## 3. Durable phase log — record before the effect

`note()` previously only appended to an in-memory list, surfaced through
`run_transition`'s return value or a final print. Now every call writes,
flushes, and `fsync`s a JSON line to `run_dir/phases.jsonl` immediately.
Two new explicit pre-call records were added — `"4-bootout-attempting"` and,
critically, `"4-bootstrap-attempting"` — written and durably persisted
**before** each `launchctl` call itself, not after. This is the specific fix
RULING-440 Amendment 2 names: the entire no-auto-revert design turns on
whether the `bootstrap` call was reached, and a log that only prints on
success cannot answer that question if the process dies at that exact
point — now the durable record on disk can.

## Verification performed, and its limit

`ruff format --check`, `ruff check`, and `python3 -m py_compile` all pass on
both files, genuinely triggered and genuinely clean, not bypassed. Each of
the three fixes was traced by hand against the four affected test cases
before committing, confirming the corrected fixture state machine produces
the sequence each test expects. **The harness itself was not run by this
stream** — per standing instruction, root executes it under isolated CI;
this stream authored, self-traced, and committed.

## Holds, unchanged

Nothing executed against any real daemon, plist, or binary. Signing fully
stopped for every agent, per the immediately preceding instruction — no
retry, no permission change, none attempted here. Launch remains HELD.
31 consoles + `93826` + `24803` + `dryrun-principal` untouched. No authority
to standby Principal. Signing/launch decision remains neither this stream's
nor Master's.

## Location and commit record

Committed locally to the work_repo (`zero-employee@c1a87337f8fe61828124522cc00bba33709b4d78`),
not pushed. This SOW committed locally to the sow_repo, not pushed, per
RULING-437.
