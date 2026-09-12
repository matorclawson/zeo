---
sow: runtime-principal-definition
n: 77
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-11'
updated: '2026-09-11'
done_when: "A clearance decision on the standby-registration wrapper (accept/further-amend/refuse) is recorded, citable by path. This SOW authorizes no execution -- no register() call, in either mode, by this stream."
restaufwand: "Root's isolated-CI run against standby-register-g1-wrapper-v1.py (fixture mode: a disposable replica relay root, a fresh registration, a re-registration/update, and the two before-state refusal cases) is still outstanding. --mode live requires the separate, still-outstanding operator-reserved execution hold this filing does not grant. The forward-pointer named in Ruling B (a genuine third-seat project-provisioning migration touching internal/terminalactivation/project.go's seat-count and positional-array checks together) is explicitly out of scope and not tracked further by this stream unless separately chartered."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- filing a ruling already made elsewhere and encoding the wrapper it authorizes; not itself a ruling"
supersedes: runtime-principal-definition-SOW-76-principal-json-schema-question-escalated.md
requested_by: "Master zeoruntime-master-g5, relaying the Principal's ruling on SOW-76's escalation: Reading B confirmed correct, found in source rather than inferred. internal/terminalactivation/project.go:41, ProjectPlan.Validate hard-refuses unless len(p.Seats) == 2 exactly; :51 enforces the exact positional order seat.Seat == []string{\"master\",\"sparring\"}[i]; :177-209's write loop, which produces each seat's <seat>.json and allocations directory, iterates p.Seats, structurally incapable of a third entry. Not an incomplete rollout and not a bug -- principal was deliberately excluded from project-level provisioning by the same design decision NATIVE_SESSION_BINDABLE_SEAT_TYPES made one layer up; the other half of the same boundary, confirmed in a second, independent piece of code. Consequence stated explicitly: do not wait for principal.json to appear and do not have the wrapper create it -- there is no project-provisioning step that will ever produce it under the current schema, so its absence is not a precondition failing, it is the schema working as designed. register()'s own signature does not require a project-level file to pre-exist; it writes an instance record by instance_id into instances/, exactly like p-second.json and test-1.json already there. Standby registration does not need principal.json at all -- encode it now, exactly as designed in SOW-75: write_authority: none, instance_id=zeoruntime-principal-g1, seat=principal, no promote_principal_authority() call. One thing carried forward, not solved here: if project-level Principal provisioning is ever wanted for real, a genuine third seat, ProjectPlan.Validate's len(p.Seats) != 2 check and the positional [\"master\",\"sparring\"] array are both load-bearing and would both need to change together -- a schema migration, not a fix, explicitly not part of this commission, noted as a forward pointer and stopped there. File this ruling in this stream's own chain and proceed to encode the standby wrapper. Source only, local commits, git status --short first. Master publishes."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: b51318ff45eb468aee2d414b7fdb722d243523af
last_head_work_repo: 91f1090e5bddc78a906ff9d21090fe3158acb9ac
issue_first: true
ledger:
  - claim: ruling-b-filed-in-chain-forward-pointer-recorded-not-pursued
    state: FINDING
    commit: none
    check: "The Principal's ruling on SOW-76 recorded verbatim in requested_by above: Reading B (principal was deliberately excluded from project-level provisioning, the same design boundary NATIVE_SESSION_BINDABLE_SEAT_TYPES enforces one layer up) is correct, found in internal/terminalactivation/project.go (a Go source file this stream has not itself read -- the citation is Master's own, relayed and filed here, not independently re-verified against Go source by this Python/relay-focused stream, which has no standing access path to that repo location established this session). The forward pointer -- a genuine third-seat migration would need ProjectPlan.Validate's exact-two-seats check and its positional master/sparring array changed together -- is recorded here as a pointer only, per explicit instruction not to pursue it further absent a separate charter."
    gate: "n/a -- filing a ruling relayed from Master/Principal, not independently re-derived by this stream against Go source this session"
  - claim: standby-registration-wrapper-encoded-exactly-as-designed-in-sow-75
    state: SHIPPED
    commit: "5b22e17ddd2a5176ff8e00657795c3a294854bad"
    check: "Read register()'s full pinned body this round (relay.py:1015-1459 in the already-verified bundle) to ground the wrapper precisely rather than from memory: EXCLUSIVE_SEATS = frozenset({'master', 'sparring'}) (line 49) confirms 'principal' skips the whole reconcile-window peer-wait loop entirely. The write_authority validation block (relative lines ~1295-1313) confirmed independently: `if write_authority is not None: if seat_type == 'principal' and write_authority != 'none': raise RelayError(...)` -- the pinned function itself refuses any write_authority other than 'none' for a principal seat, fresh id or existing, naming bootstrap_principal_authority()/promote_principal_authority() as the only doors authority walks through. This is a safety property independent of the wrapper's own correctness, cited in the wrapper's own docstring. The existing-instance branch (`elif existing is not None: authority = existing.write_authority`) confirms register() legitimately UPDATES a pre-existing row rather than erroring on a second call -- the basis for this wrapper deliberately NOT carrying forward Packet 1's unconditional double-run refusal. standby-register-g1-wrapper-v1.py (655 lines, sha256 0b92f1151de706fb5aeebc4a580a3da439b5d4605cc794874455b29a490050cb) plus standby-g1-source-bundle-v1.tar.gz and standby-g1-source-manifest-v1.json (both byte-identical to Packet 1's already-verified bundle -- same pinned commit, same 38-file package, cross-checked by digest this round, no re-extraction needed) reuse the proven pinned-bundle/environ-copy-plus-override/whole-relay-surface-proof machinery from retire-test1-wrapper-v6, calling register(corpus, seat='principal', instance_id='zeoruntime-principal-g1', runtime=<CLI-supplied>, thread_id=<CLI-supplied>, write_authority='none') with no provisioning-module involvement anywhere (register() never imports provisioning). Before-state refusals: an existing row already retired/faulted (mirroring register()'s own principal-specific refusal, caught early here with a named reason), or an existing row whose write_authority is not already 'none'. After-state proof: the whole relay root is enumerated before/after; only instances/zeoruntime-principal-g1.json may change; principal-authority.json must stay byte-identical; live-mode volatile paths (messages/**, principal.lock, another instance's own row) are observed, never attributed. python3 -m py_compile and ruff check/format --check exit 0. Not executed by this stream in either mode."
    gate: "sed -n on the pinned relay.py's EXCLUSIVE_SEATS definition and register()'s write_authority validation block (read this round, already-verified bundle, no re-extraction), plus python3 -m py_compile and ruff check/format --check on the finished wrapper, all run this round, no code executed"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-77 — Ruling B filed; the standby-registration wrapper encoded (supersedes SOW-76)

## 0. The ruling, filed

Reading B from SOW-76 is confirmed correct: `principal` was deliberately
excluded from project-level provisioning by the same design boundary
that excludes it from `NATIVE_SESSION_BINDABLE_SEAT_TYPES` one layer up.
`principal.json`/`principal-allocations/` will never exist under the
current schema — not a bug, not an incomplete rollout. This is Master's
own citation of `internal/terminalactivation/project.go`, relayed and
filed here; this stream has no established read access to that Go
repository this session and does not independently re-verify it — the
ruling is recorded as delivered. A genuine third-seat migration (should
one ever be wanted) would need `ProjectPlan.Validate`'s exact-two-seats
check and its positional `master`/`sparring` array changed together —
recorded as a forward pointer only, not pursued further.

## 1. The standby wrapper, encoded

`standby-register-g1-wrapper-v1.py` calls `register()` — never
`promote_principal_authority()` — with `seat="principal"`,
`instance_id="zeoruntime-principal-g1"`, `write_authority="none"`,
`runtime=`/`thread_id=` supplied only at real launch time. Grounded this
round against the pinned function's own body, not assumption: `register()`
itself hard-refuses any `write_authority` other than `"none"` for a
principal seat (fresh id or existing), naming
`bootstrap_principal_authority()`/`promote_principal_authority()` as the
only real doors — an independent safety property this wrapper's own
correctness does not have to carry alone. `principal` sits outside
`EXCLUSIVE_SEATS`, so the reconcile-window peer-wait never applies.
Re-registration is the normal, supported path (`register()`'s own
existing-instance branch updates rather than errors), so unlike Packet
1's retirement wrapper, there is no unconditional double-run refusal —
only two before-state refusals (an existing row already
retired/faulted, or one already carrying more than standby authority)
and a full whole-relay-surface AFTER proof, reusing the same pinned-
bundle/environ-copy/no-CLI machinery proven across `retire-test1-wrapper-v1`
through `v6`.

## 2. Holds, unchanged

No execution, no `register()`/`promote_principal_authority()`/
`bootstrap_principal_authority()` call outside the wrapper's own
unexecuted source, no `zeo relay`/`zeo seat` invocation, no registry
write, by this stream, under any disposition of this SOW. Packet 1's
wrapper v6 is unaffected. The third-seat provisioning migration named in
s0 is not tracked further absent a separate charter.
